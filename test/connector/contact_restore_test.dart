import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/backup_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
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

  // Clearing the radio queues a save of the then empty list.
  test('contacts come back together with their history', () async {
    const items = {BackupItem.contacts, BackupItem.contactHistory};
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
    await connector.flushPendingWrites();
    final backup = await const BackupService().createBackup(
      items: items,
      connector: connector,
      settings: AppSettings(),
      password: '',
    );
    await connector.removeContact(chat);
    bool hasContact() =>
        connector.contacts.any((c) => c.publicKeyHex == chat.publicKeyHex);
    await _waitFor(() => !hasContact());

    await const BackupService().restoreBackup(
      contents: backup,
      password: '',
      items: items,
      connector: connector,
      appSettingsService: settings,
    );
    expect(hasContact(), isTrue);
  });
}
