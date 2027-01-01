import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/network_map/network_map_records.dart';
import 'package:meshcore_open/services/network_map/network_map_upload_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Uint8List> _signedAdvertFrame() async {
  final keyPair = await Ed25519().newKeyPair();
  final publicKey = (await keyPair.extractPublicKey()).bytes;
  final timestamp = [0x10, 0x20, 0x30, 0x40];
  final appData = <int>[0x81, ...utf8.encode('Node')];
  final signature = await Ed25519().sign([
    ...publicKey,
    ...timestamp,
    ...appData,
  ], keyPair: keyPair);
  return Uint8List.fromList([
    pushCodeLogRxData,
    24,
    -90 & 0xFF,
    (payloadTypeADVERT << 2) | 1,
    0,
    ...publicKey,
    ...timestamp,
    ...signature.bytes,
    ...appData,
  ]);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'meshcore-open',
      packageName: 'com.meshcore.open',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  test('off by default and never listens without a connected radio', () async {
    final connector = MeshCoreConnector();
    final settings = AppSettingsService();
    await settings.loadSettings();
    var requests = 0;
    final service = NetworkMapUploadService(
      connector: connector,
      settings: settings,
      client: MockClient((_) async {
        requests++;
        return http.Response('{}', 202);
      }),
    );
    addTearDown(() {
      service.dispose();
      connector.dispose();
    });

    expect(service.enabled, isFalse);
    expect(service.isActive, isFalse);

    await service.setEnabled(true);
    expect(service.enabled, isTrue);
    expect(settings.settings.networkMapUploadEnabled, isTrue);
    expect(service.isActive, isFalse);
    expect(service.lastUploadAt, isNull);
    expect(service.packetsSentToday, 0);
    expect(requests, 0);
  });

  group('withdrawing consent mid-upload', () {
    NetworkMapPacketRecord packet() => NetworkMapPacketRecord(
      t: DateTime.now().millisecondsSinceEpoch ~/ 60000 * 60,
      pt: 5,
      rt: 1,
      hw: 1,
      path: 'aa',
      snr: 6.5,
      rssi: -90,
      size: 48,
      h: '0011223344556677',
      scoped: false,
    );

    Future<(NetworkMapUploadService, AppSettingsService)> setUpService(
      MockClient client,
    ) async {
      final connector = _ConnectedConnector();
      final settings = AppSettingsService();
      await settings.loadSettings();
      await settings.setNetworkMapUploadEnabled(true);
      final service = NetworkMapUploadService(
        connector: connector,
        settings: settings,
        client: client,
      );
      addTearDown(() {
        service.dispose();
        connector.dispose();
      });
      return (service, settings);
    }

    test(
      'nothing is sent when sharing is turned off before the POST',
      () async {
        var requests = 0;
        final (service, settings) = await setUpService(
          MockClient((_) async {
            requests++;
            return http.Response('{}', 202);
          }),
        );
        service.queuePacketForTest(packet());
        final upload = service.uploadNowForTest();
        await settings.setNetworkMapUploadEnabled(false);
        await upload;

        expect(requests, 0);
        expect(service.queuedPacketCount, 0);
        expect(service.lastUploadAt, isNull);
      },
    );

    test('a late response never touches the refilled queue', () async {
      final response = Completer<http.Response>();
      final posted = Completer<void>();
      final (service, settings) = await setUpService(
        MockClient((_) {
          posted.complete();
          return response.future;
        }),
      );
      service.queuePacketForTest(packet());
      final upload = service.uploadNowForTest();
      await posted.future;

      // Off and on again while the first POST is in flight, then new records.
      await settings.setNetworkMapUploadEnabled(false);
      await settings.setNetworkMapUploadEnabled(true);
      service.queuePacketForTest(packet());
      service.queuePacketForTest(packet());

      response.complete(http.Response('{}', 202));
      await upload;

      expect(service.queuedPacketCount, 2);
      expect(service.lastUploadAt, isNull);
      expect(service.packetsSentToday, 0);
    });
  });

  group('disposal during in-flight async work', () {
    NetworkMapPacketRecord packet() => NetworkMapPacketRecord(
      t: DateTime.now().millisecondsSinceEpoch ~/ 60000 * 60,
      pt: 5,
      rt: 1,
      hw: 1,
      path: 'aa',
      snr: 6.5,
      rssi: -90,
      size: 48,
      h: '0011223344556677',
      scoped: false,
    );

    testWidgets(
      'disposing during a tick upload does not throw or re-arm timers',
      (tester) async {
        final connector = _ConnectedConnector();
        final settings = AppSettingsService();
        await settings.loadSettings();
        await settings.setNetworkMapUploadEnabled(true);

        final posted = Completer<void>();
        final response = Completer<http.Response>();
        final service = NetworkMapUploadService(
          connector: connector,
          settings: settings,
          client: MockClient((_) {
            if (!posted.isCompleted) posted.complete();
            return response.future;
          }),
        );
        addTearDown(connector.dispose);

        var notifications = 0;
        service.addListener(() => notifications++);
        service.queuePacketForTest(packet());

        // Advance past uploadInterval + max jitter so _tick() invokes _upload().
        await tester.pump(const Duration(seconds: 75));
        await tester.pump();
        expect(posted.isCompleted, isTrue);

        service.dispose();
        expect(service.isActive, isFalse);

        response.complete(http.Response('{}', 202));
        await tester.pump();

        expect(tester.takeException(), isNull);
        expect(notifications, 0);
        expect(service.lastUploadAt, isNull);
        expect(service.queuedPacketCount, 0);
      },
    );

    test(
      'disposing during an upload error does not notify a disposed notifier',
      () async {
        final connector = _ConnectedConnector();
        final settings = AppSettingsService();
        await settings.loadSettings();
        await settings.setNetworkMapUploadEnabled(true);

        final posted = Completer<void>();
        final response = Completer<http.Response>();
        final service = NetworkMapUploadService(
          connector: connector,
          settings: settings,
          client: MockClient((_) {
            posted.complete();
            return response.future;
          }),
        );
        addTearDown(connector.dispose);

        service.queuePacketForTest(packet());
        final upload = service.uploadNowForTest();
        await posted.future;

        service.dispose();
        expect(service.isActive, isFalse);

        response.completeError(http.ClientException('connection closed'));
        await expectLater(upload, completes);
        expect(service.queuedPacketCount, 0);
      },
    );

    test(
      'disposing before async advert decoding completes does not mutate queue',
      () async {
        final connector = _ConnectedConnector();
        final settings = AppSettingsService();
        await settings.loadSettings();
        await settings.setNetworkMapUploadEnabled(true);

        final service = NetworkMapUploadService(
          connector: connector,
          settings: settings,
          client: MockClient((_) async => http.Response('{}', 202)),
        );
        addTearDown(connector.dispose);

        final advertFrame = await _signedAdvertFrame();
        connector.emitFrame(advertFrame);
        expect(service.queuedPacketCount, 1);
        expect(service.queuedAdvertCount, 0);

        service.dispose();
        await pumpEventQueue();

        expect(service.isActive, isFalse);
        expect(service.queuedPacketCount, 0);
        expect(service.queuedAdvertCount, 0);
      },
    );
  });
}

class _ConnectedConnector extends MeshCoreConnector {
  final StreamController<Uint8List> _frames =
      StreamController<Uint8List>.broadcast(sync: true);

  @override
  bool get isConnected => true;

  @override
  Stream<Uint8List> get receivedFrames => _frames.stream;

  void emitFrame(Uint8List frame) => _frames.add(frame);

  @override
  void dispose() {
    unawaited(_frames.close());
    super.dispose();
  }
}
