import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/main.dart' show ImageStreamReassembler;
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/image_chunk_transport.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/received_image_store.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/image_send_codec_binding.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A RESP_CODE_CHANNEL_DATA_RECV frame carrying one image chunk on [slot].
Uint8List _imageFrame(int slot, int imgId) {
  final blob = buildImageChunks(
    payload: Uint8List.fromList(List<int>.generate(120, (i) => i)),
    metadata: const ImageStreamMetadata(rate: ImageCodecRatePoint.standard),
    senderPrefix: 0xABCD,
    imgId: imgId,
  ).blobs.first;
  return Uint8List.fromList([
    respCodeChannelDataRecv,
    8, // SNR
    0,
    0,
    slot,
    0xFF,
    dataTypeAeicImage & 0xFF,
    dataTypeAeicImage >> 8,
    blob.length,
    ...blob,
  ]);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MeshCoreConnector connector;
  late ReceivedImageStore store;

  // One connector for the file: the notification service it starts accepts a
  // single listener per process.
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    final settings = AppSettingsService();
    await settings.loadSettings();
    await settings.setImageMessagesEnabled(true);
    store = ReceivedImageStore();
    connector = MeshCoreConnector();
    connector.initialize(
      retryService: MessageRetryService(),
      pathHistoryService: PathHistoryService(StorageService()),
      appSettingsService: settings,
      imageTransport: ImageChunkTransport(
        send: (_, _) async {},
        reassembler: ImageStreamReassembler(store: store),
        senderPrefix: 0x1234,
      ),
      receivedImageStore: store,
    );
    connector.reviewRadioFactoryForTest = () => ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      ackDelay: const Duration(hours: 1),
      replyDelay: const Duration(hours: 1),
    );
    await connector.connectReview();
    final end = DateTime.now().add(const Duration(seconds: 8));
    while (!connector.channelMapConfirmed && DateTime.now().isBefore(end)) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(connector.channelMapConfirmed, isTrue);
  });

  tearDownAll(() async {
    await connector.disconnect();
    connector.dispose();
  });

  tearDown(() => PlatformInfo.debugIsWebOverride = null);

  test('an image packet arrives in the apps', () async {
    PlatformInfo.debugIsWebOverride = false;
    connector.handleFrameForTest(_imageFrame(1, 1));
    await store.settle();
    expect(store.entries, hasLength(1));
  });

  test('an image packet is dropped on web, even with the setting on', () async {
    PlatformInfo.debugIsWebOverride = true;
    final before = store.entries.length;
    connector.handleFrameForTest(_imageFrame(1, 2));
    await store.settle();
    expect(store.entries, hasLength(before));
  });
}
