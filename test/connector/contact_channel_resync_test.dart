import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/unread_store.dart';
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

  late MeshCoreConnector connector;

  // The connector's frame streams can only be listened to once per process.
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    connector = MeshCoreConnector();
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
    await _waitFor(
      () =>
          connector.channelMapConfirmed &&
          connector.hasLoadedContacts &&
          connector.hasLoadedChannels,
    );
    await Future<void>.delayed(const Duration(milliseconds: 500));
    addTearDown(() async {
      await connector.disconnect();
      connector.dispose();
      retryService.dispose();
    });
  });

  Set<String> keys(List<Contact> contacts) => {
    for (final c in contacts) c.publicKeyHex,
  };

  test('known contacts stay available during a full contact sync', () async {
    final before = keys(connector.contacts);
    expect(before, isNotEmpty);
    final sync = connector.getContacts();
    expect(connector.contacts, isEmpty);
    expect(keys(connector.contactsDuringSync), before);
    await sync;
    await _waitFor(() => connector.hasLoadedContacts);
    expect(keys(connector.contacts), before);
    expect(connector.contactsDuringSync.length, before.length);
  });

  test('a contact removed during a sync does not stay', () async {
    final gone = connector.contacts.first;
    await connector.getContacts();
    connector.handleFrameForTest([pushCodeContactDeleted, ...gone.publicKey]);
    expect(
      keys(connector.contactsDuringSync),
      isNot(contains(gone.publicKeyHex)),
    );
    await _waitFor(() => connector.hasLoadedContacts);
  });

  test('known channels stay available during a channel sync', () async {
    Set<int> slots(List<Channel> channels) => {
      for (final c in channels) c.index,
    };
    final before = slots(connector.channels);
    expect(before, isNotEmpty);
    final sync = connector.getChannels(force: true);
    expect(connector.channels, isEmpty);
    expect(slots(connector.channelsDuringSync), before);
    await sync;
    expect(slots(connector.channels), before);
    expect(connector.channelsDuringSync.length, before.length);
  });

  test('a contact the radio drops takes its unread count along', () {
    connector.markAllRead();
    final gone = connector.contacts.firstWhere((c) => c.type == advTypeChat);
    connector.setContactUnreadCount(gone.publicKeyHex, 3);
    expect(connector.getTotalUnreadCount(), 3);
    connector.handleFrameForTest([pushCodeContactDeleted, ...gone.publicKey]);
    expect(connector.getTotalUnreadCount(), 0);
  });

  test('mark all read covers channels and contacts not in the list', () async {
    connector.setContactUnreadCount('ab' * 32, 3);
    connector.setContactUnreadCount(connector.contacts.last.publicKeyHex, 2);
    connector.setChannelUnreadCount(connector.channels.first.index, 4);
    expect(connector.getTotalUnreadCount(), greaterThanOrEqualTo(7));

    connector.markAllRead();
    expect(connector.getTotalUnreadCount(), 0);
    expect(connector.channels.first.unreadCount, 0);

    await connector.flushPendingWrites();
    final store = UnreadStore()..setPublicKeyHex = ReviewRadio.selfPublicKeyHex;
    final saved = await store.loadContactUnreadCount();
    expect(saved.values.every((count) => count == 0), isTrue);
  });
}
