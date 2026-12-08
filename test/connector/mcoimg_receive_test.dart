import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v3_codec.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/image_chunk_transport.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_incoming.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition, {int seconds = 8}) async {
  final end = DateTime.now().add(Duration(seconds: seconds));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// Builds a RESP_CODE_CHANNEL_DATA_RECV frame carrying [appPayload] under
/// [dataType] on [channelIndex].
Uint8List _channelDataFrame({
  required int dataType,
  required Uint8List appPayload,
  int channelIndex = 0,
}) {
  return Uint8List.fromList([
    respCodeChannelDataRecv,
    40, // snr
    0,
    0,
    channelIndex,
    outPathUnknown,
    dataType & 0xFF,
    (dataType >> 8) & 0xFF,
    appPayload.length,
    ...appPayload,
  ]);
}

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MeshCoreConnector connector;
  late List<McoimgIncomingChannelData> received;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    received = <McoimgIncomingChannelData>[];
    connector = MeshCoreConnector();
    connector.initialize(
      retryService: MessageRetryService(),
      pathHistoryService: PathHistoryService(StorageService()),
      onMcoimgChannelData: received.add,
    );
    final radio = ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      ackDelay: const Duration(milliseconds: 50),
      replyDelay: const Duration(hours: 1),
    );
    connector.reviewRadioFactoryForTest = () => radio;
    await connector.connectReview();
    await _waitFor(() => connector.channelMapConfirmed);
  });

  tearDownAll(() async {
    await connector.disconnect();
    connector.dispose();
  });

  Uint8List v3AppPayload() {
    final body = MCOImageV3Codec.bodyFromText(_coffeeV3);
    return encodeMcoimgAppPayload(
      senderName: 'Zach',
      version: McoimgVersion.v3,
      body: body,
    );
  }

  test(
    'response 27 with dataType 0x0120 dispatches to the MCOimg handler',
    () async {
      received.clear();
      final payload = v3AppPayload();
      connector.handleFrameForTest(
        _channelDataFrame(dataType: mcoimgAppDataType, appPayload: payload),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(received, hasLength(1));
      expect(received.single.senderName, 'Zach');
      expect(received.single.version, McoimgVersion.v3);
      expect(
        const McoimgCodecService().decodeChannelEnvelope(
          received.single.envelope,
        ),
        isA<McoimgRasterResult>(),
      );
    },
  );

  test('a non-image subtype in 0x0120 is not delivered as MCOimg', () async {
    received.clear();
    // MCMP subtype 0x20, body any bytes.
    final payload = Uint8List.fromList([4, 0x5A, 0x61, 0x63, 0x68, 0x20, 1]);
    connector.handleFrameForTest(
      _channelDataFrame(dataType: mcoimgAppDataType, appPayload: payload),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(received, isEmpty);
  });

  test('AEIC dataType is not delivered to the MCOimg handler', () async {
    received.clear();
    final payload = Uint8List.fromList([4, 0x5A, 0x61, 0x63, 0x68, 0x13, 1]);
    connector.handleFrameForTest(
      _channelDataFrame(dataType: dataTypeAeicImage, appPayload: payload),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(received, isEmpty);
  });

  test('decode of the delivered envelope yields a 16x16 raster', () {
    final payload = v3AppPayload();
    final envelope = decodeMcoimgEnvelope(payload)!;
    final result = const McoimgCodecService().decodeChannelEnvelope(envelope);
    expect(result, isA<McoimgRasterResult>());
    final raster = result as McoimgRasterResult;
    expect(raster.image.width, 16);
    expect(raster.image.height, 16);
  });
}
