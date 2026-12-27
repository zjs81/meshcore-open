import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition) async {
  final end = DateTime.now().add(const Duration(seconds: 8));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 25));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('each link starts a new set of heard packets', () async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    final log = BleDebugLogService();
    final retryService = MessageRetryService();
    final connector = MeshCoreConnector()
      ..initialize(
        retryService: retryService,
        pathHistoryService: PathHistoryService(StorageService()),
        bleDebugLogService: log,
      )
      ..reviewRadioFactoryForTest = () => ReviewRadio(
        scheduledMessageInterval: const Duration(hours: 1),
        ackDelay: const Duration(milliseconds: 50),
        replyDelay: const Duration(hours: 1),
      );
    addTearDown(() {
      connector.dispose();
      retryService.dispose();
    });
    await connector.connectReview();
    await _waitFor(() => connector.selfName != null);
    expect(log.link, 1);
    // Another radio answering on the same link: a new set.
    connector.refreshDeviceInfo().ignore();
    connector.handleFrameForTest(
      ReviewFrames.selfInfo(
        publicKey: Uint8List.fromList(List.filled(32, 0x42)),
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
    await _waitFor(() => connector.selfName == 'Other');
    expect(log.link, 2);
    await connector.disconnect();

    // Connecting to a different radio (the review one again): one link for
    // the connection, not a second one when its self info arrives.
    await connector.connectReview();
    await _waitFor(() => connector.isConnected);
    expect(log.link, 3);
    await _waitFor(
      () => connector.selfPublicKeyHex == ReviewRadio.selfPublicKeyHex,
    );
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(log.link, 3);
    await connector.disconnect();
  });
}
