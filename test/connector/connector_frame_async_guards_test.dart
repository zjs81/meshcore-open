import 'dart:async';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _StubConnectedConnector extends MeshCoreConnector {
  final List<Uint8List> sentFrames = <Uint8List>[];

  @override
  bool get isConnected => true;

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    sentFrames.add(Uint8List.fromList(data));
  }
}

class _RecordingPathHistoryService extends PathHistoryService {
  _RecordingPathHistoryService() : super(StorageService());

  final List<String> boundKeys = <String>[];

  @override
  void setDevicePublicKey(String publicKeyHex) {
    boundKeys.add(publicKeyHex);
    super.setDevicePublicKey(publicKeyHex);
  }
}

Future<Uint8List> _signedAdvert(
  int seedByte, {
  required int type,
  required String name,
  int timestamp = 1700000000,
}) async {
  final algo = Ed25519();
  final keys = await algo.newKeyPairFromSeed(List<int>.filled(32, seedByte));
  final pub = (await keys.extractPublicKey()).bytes;
  final ts = Uint8List(4)
    ..buffer.asByteData().setUint32(0, timestamp, Endian.little);
  final appData = [0x80 | type, ...name.codeUnits];
  final sig = await algo.sign([...pub, ...ts, ...appData], keyPair: keys);
  return Uint8List.fromList([...pub, ...ts, ...sig.bytes, ...appData]);
}

List<int> _rxAdvertFrame(Uint8List payload) => [
  pushCodeLogRxData,
  0,
  0,
  (payloadTypeADVERT << 2) | 0x01,
  0,
  ...payload,
];

Uint8List _selfInfoFrame({
  required List<int> publicKey,
  required String name,
  int txPowerDbm = 17,
  int maxTxPowerDbm = 22,
  int latitudeE6 = 45500000,
  int longitudeE6 = -122600000,
  int frequencyHz = 906875000,
  int bandwidthHz = 250000,
  int spreadingFactor = 11,
  int codingRate = 5,
}) {
  return ReviewFrames.selfInfo(
    publicKey: Uint8List.fromList(publicKey),
    name: name,
    latitudeE6: latitudeE6,
    longitudeE6: longitudeE6,
    frequencyHz: frequencyHz,
    bandwidthHz: bandwidthHz,
    spreadingFactor: spreadingFactor,
    codingRate: codingRate,
    txPowerDbm: txPowerDbm,
    maxTxPowerDbm: maxTxPowerDbm,
  );
}

MeshCoreConnector _reviewConnector() =>
    MeshCoreConnector()
      ..reviewRadioFactoryForTest = () => ReviewRadio(
        scheduledMessageInterval: const Duration(hours: 1),
        ackDelay: const Duration(milliseconds: 50),
        replyDelay: const Duration(hours: 1),
      );

Future<void> _settle() async {
  for (var i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

Future<void> _waitFor(bool Function() condition) async {
  final end = DateTime.now().add(const Duration(seconds: 8));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  group('SELF_INFO truncated frame guard', () {
    test(
      'truncated initial SELF_INFO keeps awaiting state, retry timer, and unset fields',
      () async {
        final connector = _StubConnectedConnector();
        addTearDown(connector.dispose);

        await connector.refreshDeviceInfo();
        expect(connector.awaitingSelfInfoForTest, isTrue);
        expect(connector.selfInfoRetryTimerActiveForTest, isTrue);
        connector.sentFrames.clear();

        // Truncated before public key completes.
        connector.handleFrameForTest([respCodeSelfInfo, advTypeChat, 17, 22]);
        expect(connector.awaitingSelfInfoForTest, isTrue);
        expect(connector.selfInfoRetryTimerActiveForTest, isTrue);
        expect(connector.selfPublicKey, isNull);
        expect(connector.selfPublicKeyHex, isEmpty);
        expect(connector.currentTxPower, isNull);
        expect(connector.maxTxPower, isNull);
        expect(connector.selfName, isNull);
        expect(connector.sentFrames, isEmpty);

        // Truncated after public key and location, before radio params complete.
        final keyA = List<int>.filled(32, 0xAA);
        final validFrame = _selfInfoFrame(publicKey: keyA, name: 'Radio A');
        connector.handleFrameForTest(validFrame.sublist(0, 50));
        expect(connector.awaitingSelfInfoForTest, isTrue);
        expect(connector.selfInfoRetryTimerActiveForTest, isTrue);
        expect(connector.selfPublicKey, isNull);
        expect(connector.selfPublicKeyHex, isEmpty);
        expect(connector.currentTxPower, isNull);
        expect(connector.selfLatitude, isNull);
        expect(connector.selfLongitude, isNull);
        expect(connector.currentFreqHz, isNull);
        expect(connector.selfName, isNull);
        expect(connector.sentFrames, isEmpty);

        // Subsequent valid SELF_INFO still completes the handshake cleanly.
        connector.handleFrameForTest(validFrame);
        expect(connector.awaitingSelfInfoForTest, isFalse);
        expect(connector.selfInfoRetryTimerActiveForTest, isFalse);
        expect(
          connector.selfPublicKeyHex,
          pubKeyToHex(Uint8List.fromList(keyA)),
        );
        expect(connector.selfName, 'Radio A');
        expect(connector.currentFreqHz, 906875000);
      },
    );

    test(
      'truncated SELF_INFO during refresh preserves prior self info and storage scope',
      () async {
        final keyA = List<int>.filled(32, 0x11);
        final keyB = List<int>.filled(32, 0x22);
        final keyAHex = pubKeyToHex(Uint8List.fromList(keyA));
        final retryService = MessageRetryService();
        final pathHistory = _RecordingPathHistoryService();
        // initialize() listens to the process-wide single-subscription
        // notification stream, so only one connector in this file calls it.
        final connector = _StubConnectedConnector()
          ..initialize(
            retryService: retryService,
            pathHistoryService: pathHistory,
          );
        addTearDown(() {
          connector.dispose();
          retryService.dispose();
          pathHistory.dispose();
        });

        await connector.refreshDeviceInfo();
        connector.handleFrameForTest(
          _selfInfoFrame(
            publicKey: keyA,
            name: 'Radio A',
            txPowerDbm: 17,
            maxTxPowerDbm: 22,
            latitudeE6: 45500000,
            longitudeE6: -122600000,
            frequencyHz: 906875000,
            bandwidthHz: 250000,
            spreadingFactor: 11,
            codingRate: 5,
          ),
        );
        expect(connector.awaitingSelfInfoForTest, isFalse);
        expect(connector.selfPublicKeyHex, keyAHex);
        expect(connector.selfName, 'Radio A');
        expect(pathHistory.boundKeys, [keyAHex]);

        // Record a heard repeater for Radio A to verify per-radio state is untouched.
        connector.heardRepeaters.record(idHex: 'AB', snr: 5.0);
        expect(connector.heardRepeaters.repeaters(), hasLength(1));

        await connector.refreshDeviceInfo();
        expect(connector.awaitingSelfInfoForTest, isTrue);
        expect(connector.selfInfoRetryTimerActiveForTest, isTrue);
        connector.sentFrames.clear();

        // Deliver a truncated SELF_INFO carrying different radio bytes (Radio B),
        // cut off at byte 56 (missing SF/CR/name) so naive field writes would
        // have overwritten pubkey, tx power, lat/lon, and freq before throwing.
        final radioBTruncated = _selfInfoFrame(
          publicKey: keyB,
          name: 'Radio B',
          txPowerDbm: 5,
          maxTxPowerDbm: 10,
          latitudeE6: 12000000,
          longitudeE6: 34000000,
          frequencyHz: 869525000,
          bandwidthHz: 125000,
          spreadingFactor: 9,
          codingRate: 8,
        ).sublist(0, 56);
        connector.handleFrameForTest(radioBTruncated);

        expect(connector.awaitingSelfInfoForTest, isTrue);
        expect(connector.selfInfoRetryTimerActiveForTest, isTrue);
        expect(connector.selfPublicKeyHex, keyAHex);
        expect(connector.selfName, 'Radio A');
        expect(connector.currentTxPower, 17);
        expect(connector.maxTxPower, 22);
        expect(connector.selfLatitude, closeTo(45.5, 1e-6));
        expect(connector.selfLongitude, closeTo(-122.6, 1e-6));
        expect(connector.currentFreqHz, 906875000);
        expect(connector.currentBwHz, 250000);
        expect(connector.currentSf, 11);
        expect(connector.currentCr, 5);
        expect(connector.heardRepeaters.repeaters(), hasLength(1));
        expect(pathHistory.boundKeys, [keyAHex]);
        expect(connector.sentFrames, isEmpty);
      },
    );
  });

  group('async advert verification guards', () {
    test(
      'drops advert completing after dispose without mutating state or throwing',
      () async {
        final connector = MeshCoreConnector();
        var notificationsAfterDispose = 0;
        var disposed = false;
        connector.addListener(() {
          if (disposed) notificationsAfterDispose++;
        });
        final gate = Completer<bool>();
        connector.verifyAdvertSignatureForTest = (_) => gate.future;

        final advert = await _signedAdvert(
          41,
          type: advTypeRoom,
          name: 'DisposedRoom',
        );
        connector.handleFrameForTest(_rxAdvertFrame(advert));

        disposed = true;
        connector.dispose();
        gate.complete(true);
        await _settle();

        expect(notificationsAfterDispose, 0);
        expect(connector.discoveredContacts, isEmpty);
      },
    );

    test(
      'drops advert completing after disconnect without mutating state',
      () async {
        final connector = _reviewConnector();
        addTearDown(() async {
          await connector.disconnect();
          connector.dispose();
        });

        await connector.connectReview();
        await _waitFor(
          () => connector.isConnected && connector.selfName != null,
        );

        final gate = Completer<bool>();
        connector.verifyAdvertSignatureForTest = (_) => gate.future;

        final advert = await _signedAdvert(
          42,
          type: advTypeRepeater,
          name: 'AfterDisconnect',
        );
        connector.handleFrameForTest(_rxAdvertFrame(advert));

        await connector.disconnect();
        gate.complete(true);
        await _settle();

        expect(
          connector.discoveredContacts.map((c) => c.name),
          isNot(contains('AfterDisconnect')),
        );
        expect(
          connector.allContacts.map((c) => c.name),
          isNot(contains('AfterDisconnect')),
        );
      },
    );

    test(
      'drops advert from an earlier link after disconnect and reconnect to same radio',
      () async {
        final connector = _reviewConnector();
        addTearDown(() async {
          await connector.disconnect();
          connector.dispose();
        });

        await connector.connectReview();
        await _waitFor(
          () => connector.isConnected && connector.selfName != null,
        );

        final gate = Completer<bool>();
        connector.verifyAdvertSignatureForTest = (_) => gate.future;

        final advert = await _signedAdvert(
          43,
          type: advTypeRepeater,
          name: 'FromPriorLink',
        );
        connector.handleFrameForTest(_rxAdvertFrame(advert));

        await connector.disconnect();
        await connector.connectReview();
        await _waitFor(
          () => connector.isConnected && connector.selfName != null,
        );

        gate.complete(true);
        await _settle();

        expect(
          connector.discoveredContacts.map((c) => c.name),
          isNot(contains('FromPriorLink')),
        );
      },
    );

    test(
      'drops advert from Radio A when verification finishes after switching to Radio B',
      () async {
        final connector = _StubConnectedConnector();
        addTearDown(connector.dispose);

        final radioAKey = List<int>.filled(32, 0x44);
        final radioBKey = List<int>.filled(32, 0x55);
        final radioBKeyHex = pubKeyToHex(Uint8List.fromList(radioBKey));

        await connector.refreshDeviceInfo();
        connector.handleFrameForTest(
          _selfInfoFrame(publicKey: radioAKey, name: 'Radio A'),
        );
        expect(connector.selfName, 'Radio A');

        final gate = Completer<bool>();
        connector.verifyAdvertSignatureForTest = (_) => gate.future;

        final advert = await _signedAdvert(
          44,
          type: advTypeRoom,
          name: 'RadioAAdvert',
        );
        connector.handleFrameForTest(_rxAdvertFrame(advert));

        await connector.refreshDeviceInfo();
        connector.handleFrameForTest(
          _selfInfoFrame(publicKey: radioBKey, name: 'Radio B'),
        );
        expect(connector.selfPublicKeyHex, radioBKeyHex);

        gate.complete(true);
        await _settle();

        expect(connector.selfPublicKeyHex, radioBKeyHex);
        expect(
          connector.discoveredContacts.map((c) => c.name),
          isNot(contains('RadioAAdvert')),
        );
        expect(
          connector.allContacts.map((c) => c.name),
          isNot(contains('RadioAAdvert')),
        );
      },
    );

    test(
      'accepts advert when still connected to the same radio across a GPS SELF_INFO poll',
      () async {
        final connector = _reviewConnector();
        addTearDown(() async {
          await connector.disconnect();
          connector.dispose();
        });

        await connector.connectReview();
        await _waitFor(
          () => connector.isConnected && connector.selfName != null,
        );

        final gate = Completer<bool>();
        connector.verifyAdvertSignatureForTest = (_) => gate.future;

        final advert = await _signedAdvert(
          45,
          type: advTypeRoom,
          name: 'SameRadioAdvert',
        );
        connector.handleFrameForTest(_rxAdvertFrame(advert));

        // Same-radio GPS SELF_INFO update should not invalidate in-flight adverts.
        connector.handleFrameForTest(
          _selfInfoFrame(
            publicKey: connector.selfPublicKey!,
            name: connector.selfName!,
            latitudeE6: 45510000,
            longitudeE6: -122610000,
          ),
        );

        gate.complete(true);
        await _settle();

        expect(
          connector.discoveredContacts.map((c) => c.name),
          contains('SameRadioAdvert'),
        );
      },
    );
  });
}
