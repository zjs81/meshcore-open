import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/backup_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/channel_message_store.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition) async {
  final end = DateTime.now().add(const Duration(seconds: 20));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a message after a restore keeps the restored history', () async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    final connector = MeshCoreConnector();
    final retryService = MessageRetryService();
    connector.initialize(
      retryService: retryService,
      pathHistoryService: PathHistoryService(StorageService()),
    );
    connector.reviewRadioFactoryForTest = () => ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      replyDelay: const Duration(hours: 1),
    );
    await connector.connectReview();
    await _waitFor(() => connector.channelMapConfirmed);
    await _waitFor(() => connector.contacts.any((c) => c.type == advTypeRoom));
    final settings = AppSettingsService();
    addTearDown(() async {
      await connector.disconnect();
      connector.dispose();
      retryService.dispose();
      settings.dispose();
    });
    final chat = connector.contacts.firstWhere((c) => c.type == advTypeChat);
    final channel = connector.channels.firstWhere((c) => !c.isEmpty);
    var time = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    void receive(String text) {
      connector.handleFrameForTest(
        ReviewFrames.contactMessage(
          senderPublicKey: chat.publicKey,
          text: text,
          timestampSecs: ++time,
        ),
      );
      connector.handleFrameForTest(
        ReviewFrames.channelMessage(
          channelIndex: channel.index,
          sender: 'Sam',
          message: text,
          timestampSecs: time,
        ),
      );
    }

    final direct = MessageStore()
      ..setPublicKeyHex = ReviewRadio.selfPublicKeyHex;
    final channels = ChannelMessageStore()
      ..setPublicKeyHex = ReviewRadio.selfPublicKeyHex;
    Future<List<List<String>>> stored() async => [
      [
        for (final m in await direct.loadMessages(chat.publicKeyHex))
          if (m.text.startsWith('text')) m.text,
      ],
      [
        for (final m in await channels.loadChannelMessages(channel.storageId!))
          if (m.text.startsWith('text')) m.text,
      ],
    ];

    receive('text 1');
    receive('text 2');
    await connector.flushPendingWrites();
    const items = {BackupItem.contactHistory, BackupItem.channelHistory};
    final backup = await const BackupService().createBackup(
      items: items,
      connector: connector,
      settings: AppSettings(),
      password: '',
    );
    connector.clearMessagesForContact(chat);
    connector.clearMessagesForChannel(channel.index);
    await pumpEventQueue();
    expect(await stored(), [isEmpty, isEmpty]);

    await const BackupService().restoreBackup(
      contents: backup,
      password: '',
      items: items,
      connector: connector,
      appSettingsService: settings,
    );
    expect(
      connector.getMessages(chat).map((m) => m.text),
      containsAllInOrder(['text 1', 'text 2']),
      reason: 'the chat shows the restored messages',
    );
    receive('text 3');
    await connector.flushPendingWrites();

    const all = ['text 1', 'text 2', 'text 3'];
    expect(await stored(), [all, all]);

    receive('text 4');
    final reload = connector.reloadMessageHistory();
    receive('text 5');
    await reload;
    await connector.flushPendingWrites();
    expect(await stored(), [
      [...all, 'text 4', 'text 5'],
      [...all, 'text 4', 'text 5'],
    ], reason: 'messages that arrive during the reload');
  });
}
