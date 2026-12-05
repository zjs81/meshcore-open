import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition, {int seconds = 8}) async {
  final end = DateTime.now().add(Duration(seconds: seconds));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 25));
  }
}

/// Review radio that answers GET_CUSTOM_VARS with [vars], or never when null,
/// and reports [publicKey] in SELF_INFO when given.
class _VarsRadio extends ReviewRadio {
  _VarsRadio(this.vars, {this.publicKey})
    : super(
        scheduledMessageInterval: const Duration(hours: 1),
        replyDelay: const Duration(hours: 1),
      );

  final String? vars;
  final Uint8List? publicKey;
  bool askedForVars = false;

  @override
  void handle(Uint8List frame) {
    final key = publicKey;
    if (key != null && frame.isNotEmpty && frame[0] == cmdAppStart) {
      emitForTest(
        ReviewFrames.selfInfo(
          publicKey: key,
          name: 'Other',
          latitudeE6: 0,
          longitudeE6: 0,
          frequencyHz: 869525000,
          bandwidthHz: 250000,
          spreadingFactor: 11,
          codingRate: 5,
          txPowerDbm: 20,
          maxTxPowerDbm: 22,
        ),
      );
      return;
    }
    if (frame.isNotEmpty && frame[0] == cmdGetCustomVar) {
      askedForVars = true;
      final reply = vars;
      if (reply != null) emitForTest(ReviewFrames.customVars(reply));
      return;
    }
    super.handle(frame);
  }
}

/// Loses the first SELF_INFO, as a dropped web Bluetooth notification, and
/// answers GET_CUSTOM_VARS only once: web Bluetooth does not ask again.
class _LostSelfInfoRadio extends _VarsRadio {
  _LostSelfInfoRadio(super.vars);

  bool _lostSelfInfo = false;

  @override
  void handle(Uint8List frame) {
    if (frame.isNotEmpty && frame[0] == cmdAppStart && !_lostSelfInfo) {
      _lostSelfInfo = true;
      return;
    }
    if (frame.isNotEmpty && frame[0] == cmdGetCustomVar && askedForVars) {
      return;
    }
    super.handle(frame);
  }
}

/// Connects [first], which answers with GPS variables, then [second].
Future<MeshCoreConnector> _connectTwice(_VarsRadio second) async {
  final connector = MeshCoreConnector();
  addTearDown(connector.dispose);

  connector.reviewRadioFactoryForTest = () =>
      _VarsRadio('gps:1,gps_interval:900');
  await connector.connectReview();
  await _waitFor(() => connector.currentCustomVars?['gps'] == '1');
  await connector.disconnect();
  expect(connector.currentCustomVars, isNull);

  connector.reviewRadioFactoryForTest = () => second;
  await connector.connectReview();
  addTearDown(connector.disconnect);
  final key = pubKeyToHex(
    second.publicKey ?? hexToPubKey(ReviewRadio.selfPublicKeyHex),
  );
  await _waitFor(
    () => connector.selfPublicKeyHex == key && second.askedForVars,
  );
  return connector;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  test("a different radio that never answers does not show the last radio's "
      'custom variables', () async {
    final otherKey = Uint8List.fromList(List<int>.generate(32, (i) => i + 1));
    final connector = await _connectTwice(
      _VarsRadio(null, publicKey: otherKey),
    );
    expect(connector.currentCustomVars, isNull);
  });

  test('a radio that answers shows its own custom variables', () async {
    final otherKey = Uint8List.fromList(List<int>.generate(32, (i) => i + 1));
    final connector = await _connectTwice(
      _VarsRadio('gps:0,gps_interval:300', publicKey: otherKey),
    );
    await _waitFor(() => connector.currentCustomVars != null);
    expect(connector.currentCustomVars, {'gps': '0', 'gps_interval': '300'});
  });

  test(
    'custom variables stay hidden until the radio answers on this link',
    () async {
      final connector = await _connectTwice(_VarsRadio(null));
      expect(connector.currentCustomVars, isNull);
    },
  );

  test("custom variables that arrive before the link's first SELF_INFO are "
      'shown', () async {
    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);
    final radio = _LostSelfInfoRadio('gps:0,gps_interval:300');
    connector.reviewRadioFactoryForTest = () => radio;
    await connector.connectReview();
    addTearDown(connector.disconnect);
    await _waitFor(() => connector.selfPublicKey != null && radio.askedForVars);

    expect(connector.currentCustomVars, {'gps': '0', 'gps_interval': '300'});
  });
}
