import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/contact_store.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition, {int seconds = 8}) async {
  final end = DateTime.now().add(Duration(seconds: seconds));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 25));
  }
}

class _RecordingReviewRadio extends ReviewRadio {
  final List<Uint8List> sent = [];

  _RecordingReviewRadio()
    : super(scheduledMessageInterval: const Duration(hours: 1));

  @override
  void handle(Uint8List frame) {
    sent.add(Uint8List.fromList(frame));
    super.handle(frame);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  test(
    'clearRadioContacts empties the radio and keeps local messages',
    () async {
      final connector = MeshCoreConnector();
      addTearDown(connector.dispose);
      final retryService = MessageRetryService();
      addTearDown(retryService.dispose);
      connector.initialize(
        retryService: retryService,
        pathHistoryService: PathHistoryService(StorageService()),
      );
      final radio = _RecordingReviewRadio();
      connector.reviewRadioFactoryForTest = () => radio;
      await connector.connectReview();
      addTearDown(() => connector.disconnect(manual: true));
      await _waitFor(
        () =>
            connector.hasLoadedContacts &&
            !connector.isLoadingContacts &&
            !connector.isSyncingQueuedMessages &&
            connector.contacts.length >= 6 &&
            connector
                .getMessages(
                  connector.contacts.firstWhere((c) => c.name == 'Maya'),
                )
                .isNotEmpty,
      );

      final maya = connector.contacts.firstWhere((c) => c.name == 'Maya');
      final before = connector.getMessages(maya).length;
      final keys = connector.contacts.map((c) => c.publicKeyHex).toList();
      radio.sent.clear();

      final removed = await connector.clearRadioContacts();

      expect(removed, keys.length);
      expect(connector.contacts.map((c) => c.publicKeyHex), keys);
      expect(connector.getMessages(maya), hasLength(before));
      final removeFrames = radio.sent.where((f) => f.first == cmdRemoveContact);
      expect(removeFrames, hasLength(keys.length));

      await connector.refreshContactsFromRadio();
      expect(connector.contacts, isEmpty);
      expect(connector.getMessages(maya), hasLength(before));
    },
  );

  test('deleteAllContacts removes every contact and its local state', () async {
    // initialize() listens to the process-wide notification stream, which the
    // other test in this file already owns. Contact removal does not need it.
    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);
    final radio = _RecordingReviewRadio();
    connector.reviewRadioFactoryForTest = () => radio;
    await connector.connectReview();
    addTearDown(() => connector.disconnect(manual: true));
    await _waitFor(
      () =>
          connector.hasLoadedContacts &&
          !connector.isLoadingContacts &&
          !connector.isSyncingQueuedMessages &&
          connector.contacts.length >= 6 &&
          connector
              .getMessages(
                connector.contacts.firstWhere((c) => c.name == 'Maya'),
              )
              .isNotEmpty,
    );

    final contacts = connector.contacts.toList();
    final maya = contacts.firstWhere((c) => c.name == 'Maya');
    expect(connector.getMessages(maya), isNotEmpty);
    final seenTotals = <int>[];
    final seenDone = <int>[];
    connector.addListener(() {
      if (!connector.isDeletingAllContacts) return;
      seenTotals.add(connector.deleteAllContactsTotal);
      seenDone.add(connector.deleteAllContactsDone);
    });
    radio.sent.clear();

    final removed = await connector.deleteAllContacts();

    expect(removed, contacts.length);
    expect(connector.contacts, isEmpty);
    expect(connector.isDeletingAllContacts, isFalse);
    expect(connector.getMessages(maya), isEmpty);
    expect(connector.getUnreadCountForContactKey(maya.publicKeyHex), 0);
    expect(connector.contactAddedAt(maya.publicKeyHex), isNull);
    expect(seenTotals, contains(contacts.length));
    expect(seenDone, contains(contacts.length));

    final removedKeys = radio.sent
        .where((f) => f.isNotEmpty && f.first == cmdRemoveContact)
        .map((f) => pubKeyToHex(f.sublist(1)))
        .toList();
    expect(removedKeys, contacts.map((c) => c.publicKeyHex));

    for (final contact in contacts) {
      final discovered = connector.discoveredContacts.where(
        (c) => c.publicKeyHex == contact.publicKeyHex,
      );
      expect(discovered, isNotEmpty, reason: contact.name);
      expect(discovered.single.isActive, isFalse, reason: contact.name);
    }

    await connector.getContacts();
    await _waitFor(
      () => connector.hasLoadedContacts && !connector.isLoadingContacts,
    );
    expect(connector.contacts, isEmpty);

    await connector.flushPendingWrites();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    final contactStore = ContactStore()
      ..setPublicKeyHex = connector.selfPublicKeyHex;
    expect(await contactStore.loadContacts(), isEmpty);
    final messageStore = MessageStore()
      ..setPublicKeyHex = connector.selfPublicKeyHex;
    expect(await messageStore.loadMessages(maya.publicKeyHex), isEmpty);

    expect(await connector.deleteAllContacts(), 0);

    await connector.disconnect(manual: true);
    expect(await connector.deleteAllContacts(), 0);
  });
}
