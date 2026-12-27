import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/storage/history_store.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _CountingConnector extends MeshCoreConnector {
  int notifyListenersCallCount = 0;

  @override
  void notifyListeners() {
    notifyListenersCallCount++;
    super.notifyListeners();
  }
}

Uint8List _keyFor(int index) {
  final key = Uint8List(pubKeySize);
  key[0] = (index + 1) & 0xFF;
  key[1] = ((index + 1) >> 8) & 0xFF;
  key[2] = 0xA5;
  for (var i = 3; i < pubKeySize; i++) {
    key[i] = (i * 7 + index) & 0xFF;
  }
  return key;
}

Uint8List _contactFrame(
  int code,
  Uint8List key,
  String name, {
  int lastSeenSec = 1700000000,
  double? latitude,
  double? longitude,
}) {
  final data = ByteData(1 + 32 + 3 + 64 + 32 + 4 + 12);
  final bytes = data.buffer.asUint8List();
  bytes[0] = code;
  bytes.setRange(1, 33, key);
  bytes[33] = advTypeChat;
  bytes[35] = 0xFF; // path unknown
  final nameBytes = name.codeUnits;
  bytes.setRange(100, 100 + nameBytes.length, nameBytes);
  data.setUint32(132, lastSeenSec, Endian.little);
  if (latitude != null && longitude != null) {
    data.setInt32(136, (latitude * 1e6).round(), Endian.little);
    data.setInt32(140, (longitude * 1e6).round(), Endian.little);
  }
  return bytes;
}

Uint8List _contactsStartFrame(int total) {
  final data = ByteData(5);
  data.setUint8(0, respCodeContactsStart);
  data.setUint32(1, total, Endian.little);
  return data.buffer.asUint8List();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    HistoryStore.reset();
    MessageStore().forgetArchive();
  });

  group('contact sync notifications', () {
    test(
      'single contact frame for an already-discovered contact notifies once',
      () {
        final connector = _CountingConnector();
        addTearDown(connector.dispose);

        final key = _keyFor(0);
        connector.handleFrameForTest(
          _contactFrame(pushCodeNewAdvert, key, 'Alice'),
        );
        expect(connector.discoveredContacts.length, 1);

        connector.notifyListenersCallCount = 0;
        connector.handleFrameForTest(
          _contactFrame(respCodeContact, key, 'Alice'),
        );

        expect(connector.notifyListenersCallCount, 1);
        expect(connector.contacts.length, 1);
        expect(connector.discoveredContacts.single.isActive, isTrue);
      },
    );

    test('bulk syncing 100 already-discovered contacts coalesces notifications '
        'and preserves progress and results', () {
      final connector = _CountingConnector();
      addTearDown(connector.dispose);

      const count = 100;
      final keys = [for (var i = 0; i < count; i++) _keyFor(i)];

      // Pre-populate discovery cache (the common reconnect case).
      for (var i = 0; i < count; i++) {
        connector.handleFrameForTest(
          _contactFrame(pushCodeNewAdvert, keys[i], 'Node $i'),
        );
      }
      expect(connector.discoveredContacts.length, count);

      var listenerFires = 0;
      connector.addListener(() => listenerFires++);
      connector.notifyListenersCallCount = 0;

      connector.handleFrameForTest(_contactsStartFrame(count));
      expect(connector.isLoadingContacts, isTrue);
      expect(connector.contactSyncProgress, 0.0);

      for (var i = 0; i < count; i++) {
        connector.handleFrameForTest(
          _contactFrame(respCodeContact, keys[i], 'Synced $i'),
        );
        if (i == 49) {
          expect(connector.contactSyncProgress, closeTo(0.5, 0.001));
        }
      }
      expect(connector.contactSyncProgress, 1.0);
      // Only CONTACTS_START called notifyListeners during the synchronous burst.
      expect(connector.notifyListenersCallCount, 1);

      connector.handleFrameForTest([respCodeEndOfContacts, 0, 0, 0, 0]);

      expect(connector.isLoadingContacts, isFalse);
      expect(connector.hasLoadedContacts, isTrue);
      expect(connector.contactSyncProgress, isNull);
      expect(connector.contacts.length, count);
      expect(connector.discoveredContacts.length, count);
      for (var i = 0; i < count; i++) {
        final keyHex = pubKeyToHex(keys[i]);
        final contact = connector.getContactByPubKeyHex(keyHex);
        expect(contact, isNotNull);
        expect(contact!.name, 'Synced $i');
        expect(connector.discoveredContacts[i].name, 'Synced $i');
        expect(connector.discoveredContacts[i].isActive, isTrue);
      }

      // Coalesced into a single notify cycle (not 200+ storms).
      expect(connector.notifyListenersCallCount, 1);
      // Final state flushed immediately on END_OF_CONTACTS.
      expect(listenerFires, 1);
    });

    testWidgets(
      'paced bulk sync emits throttled progress updates and flushes on end',
      (tester) async {
        final connector = _CountingConnector();
        const count = 100;
        final keys = [for (var i = 0; i < count; i++) _keyFor(i)];

        for (var i = 0; i < count; i++) {
          connector.handleFrameForTest(
            _contactFrame(pushCodeNewAdvert, keys[i], 'Node $i'),
          );
        }
        await tester.pump(const Duration(milliseconds: 100));

        final observedProgress = <double?>[];
        var listenerFires = 0;
        connector.addListener(() {
          listenerFires++;
          observedProgress.add(connector.contactSyncProgress);
        });
        connector.notifyListenersCallCount = 0;

        connector.handleFrameForTest(_contactsStartFrame(count));
        for (var i = 0; i < count; i++) {
          await tester.pump(const Duration(milliseconds: 10));
          connector.handleFrameForTest(
            _contactFrame(respCodeContact, keys[i], 'Node $i'),
          );
        }
        connector.handleFrameForTest([respCodeEndOfContacts, 0, 0, 0, 0]);

        expect(connector.isLoadingContacts, isFalse);
        expect(connector.contacts.length, count);
        // Progress bar updated mid-sync and cleared on completion.
        expect(
          observedProgress.where((p) => p != null && p > 0 && p < 1),
          isNotEmpty,
        );
        expect(observedProgress.last, isNull);
        // Far fewer than 100-200 notifications across the 1-second sync.
        expect(connector.notifyListenersCallCount, lessThanOrEqualTo(10));
        expect(listenerFires, lessThanOrEqualTo(10));

        connector.dispose();
        await tester.pump(const Duration(seconds: 2));
      },
    );

    test('message loading during bulk contact sync does not cause per-contact '
        'notification storms', () async {
      final radioKey = 'bb' * pubKeySize;
      await LastRadioStore().save(
        LastRadio(
          publicKeyHex: radioKey,
          name: 'Test radio',
          transport: LastRadio.transportTcp,
          savedAt: DateTime.fromMillisecondsSinceEpoch(0),
        ),
      );

      const count = 20;
      final keys = [for (var i = 0; i < count; i++) _keyFor(i)];
      final messageStore = MessageStore()..setPublicKeyHex = radioKey;
      for (var i = 0; i < count; i++) {
        await messageStore.saveMessages(pubKeyToHex(keys[i]), [
          Message(
            senderKey: keys[i],
            text: 'Hello $i',
            timestamp: DateTime.fromMillisecondsSinceEpoch(1700000000000),
            isOutgoing: false,
          ),
        ]);
      }

      final connector = _CountingConnector();
      addTearDown(connector.dispose);
      await connector.restoreLastRadio();
      connector.notifyListenersCallCount = 0;

      connector.handleFrameForTest(_contactsStartFrame(count));
      for (var i = 0; i < count; i++) {
        connector.handleFrameForTest(
          _contactFrame(respCodeContact, keys[i], 'Chat $i'),
        );
      }
      // Let async message-page reads settle while still syncing contacts.
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(connector.notifyListenersCallCount, lessThanOrEqualTo(2));

      connector.handleFrameForTest([respCodeEndOfContacts, 0, 0, 0, 0]);
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(connector.contacts.length, count);
      for (var i = 0; i < count; i++) {
        final contact = connector.getContactByPubKeyHex(pubKeyToHex(keys[i]));
        expect(contact, isNotNull);
        expect(connector.getMessages(contact!).single.text, 'Hello $i');
      }
      expect(connector.notifyListenersCallCount, lessThanOrEqualTo(4));
    });
  });

  group('contact & discovered-contact index consistency', () {
    test(
      'add, update, remove, and clear keep contact lookups strictly consistent',
      () {
        final connector = MeshCoreConnector();
        addTearDown(connector.dispose);

        const count = 40;
        final keys = [for (var i = 0; i < count; i++) _keyFor(i)];

        connector.handleFrameForTest(_contactsStartFrame(count));
        for (var i = 0; i < count; i++) {
          connector.handleFrameForTest(
            _contactFrame(respCodeContact, keys[i], 'Initial $i'),
          );
        }
        connector.handleFrameForTest([respCodeEndOfContacts, 0, 0, 0, 0]);

        // Remove front, middle, and back entries.
        final removedIndices = {0, 19, count - 1};
        for (final idx in removedIndices) {
          connector.handleFrameForTest([pushCodeContactDeleted, ...keys[idx]]);
        }

        expect(connector.contacts.length, count - removedIndices.length);
        for (var i = 0; i < count; i++) {
          final found = connector.getContactByPubKeyHex(pubKeyToHex(keys[i]));
          if (removedIndices.contains(i)) {
            expect(found, isNull);
          } else {
            expect(found, isNotNull);
            expect(found!.name, 'Initial $i');
          }
        }

        // Update remaining contacts via frame, telemetry, and in-memory path
        // without creating duplicates or updating the wrong entry.
        for (var i = 0; i < count; i++) {
          if (removedIndices.contains(i)) continue;
          final keyHex = pubKeyToHex(keys[i]);
          connector.handleFrameForTest(
            _contactFrame(respCodeContact, keys[i], 'Updated $i'),
          );
          connector.updateContactLocationFromTelemetry(
            keyHex,
            10.0 + i * 0.01,
            20.0 + i * 0.01,
          );
          connector.updateContactInMemory(
            keyHex,
            pathLength: 1,
            pathBytes: Uint8List.fromList([i & 0xFF]),
          );
        }

        expect(connector.contacts.length, count - removedIndices.length);
        for (var i = 0; i < count; i++) {
          if (removedIndices.contains(i)) continue;
          final found = connector.getContactByPubKeyHex(pubKeyToHex(keys[i]))!;
          expect(found.name, 'Updated $i');
          expect(found.latitude, closeTo(10.0 + i * 0.01, 1e-6));
          expect(found.pathLength, 1);
          expect(found.path, [i & 0xFF]);
        }

        // Re-adding a previously deleted contact works cleanly.
        connector.handleFrameForTest(
          _contactFrame(respCodeContact, keys[0], 'Restored 0'),
        );
        expect(
          connector.getContactByPubKeyHex(pubKeyToHex(keys[0]))?.name,
          'Restored 0',
        );

        // Full sync clears old entries and re-indexes only the new subset.
        connector.handleFrameForTest(_contactsStartFrame(2));
        connector.handleFrameForTest(
          _contactFrame(respCodeContact, keys[5], 'Resynced 5'),
        );
        connector.handleFrameForTest(
          _contactFrame(respCodeContact, keys[10], 'Resynced 10'),
        );
        connector.handleFrameForTest([respCodeEndOfContacts, 0, 0, 0, 0]);

        expect(connector.contacts.length, 2);
        expect(
          connector.getContactByPubKeyHex(pubKeyToHex(keys[5]))?.name,
          'Resynced 5',
        );
        expect(
          connector.getContactByPubKeyHex(pubKeyToHex(keys[10]))?.name,
          'Resynced 10',
        );
        expect(connector.getContactByPubKeyHex(pubKeyToHex(keys[0])), isNull);
        expect(connector.getContactByPubKeyHex(pubKeyToHex(keys[1])), isNull);
      },
    );

    test(
      'discovered contacts eviction, updates, and clear keep index consistent',
      () {
        final connector = MeshCoreConnector();
        addTearDown(connector.dispose);

        const evictedCount = 25;
        const total = MeshCoreConnector.maxDiscoveredContacts + evictedCount;
        final keys = [for (var i = 0; i < total; i++) _keyFor(i)];

        for (var i = 0; i < total; i++) {
          connector.handleFrameForTest(
            _contactFrame(
              pushCodeNewAdvert,
              keys[i],
              'Disc $i',
              lastSeenSec: 1700000000 + i,
              latitude: 30.0 + (i % 10) * 0.1,
              longitude: -100.0 - (i % 10) * 0.1,
            ),
          );
        }

        expect(
          connector.discoveredContacts.length,
          MeshCoreConnector.maxDiscoveredContacts,
        );

        // Surviving entries update in-place (no duplicates) and resolve in
        // getFromDiscovered.
        for (var i = evictedCount; i < total; i += 25) {
          connector.handleFrameForTest(
            _contactFrame(
              pushCodeNewAdvert,
              keys[i],
              'Refreshed $i',
              lastSeenSec: 1700010000 + i,
              latitude: 45.0,
              longitude: -122.0,
            ),
          );
        }
        expect(
          connector.discoveredContacts.length,
          MeshCoreConnector.maxDiscoveredContacts,
        );

        for (var i = evictedCount; i < total; i += 25) {
          final probe = Contact(
            publicKey: keys[i],
            name: 'Probe',
            type: advTypeChat,
            pathLength: -1,
            path: Uint8List(0),
            lastSeen: DateTime.fromMillisecondsSinceEpoch(1700010000000),
          );
          final enriched = connector.getFromDiscovered(probe);
          expect(enriched.latitude, closeTo(45.0, 1e-5));
          expect(enriched.longitude, closeTo(-122.0, 1e-5));
        }

        // Evicted oldest entries are no longer in discovered contacts.
        final evictedProbe = Contact(
          publicKey: keys[0],
          name: 'Evicted',
          type: advTypeChat,
          pathLength: -1,
          path: Uint8List(0),
          lastSeen: DateTime.fromMillisecondsSinceEpoch(1700000000000),
        );
        expect(connector.getFromDiscovered(evictedProbe).latitude, isNull);

        // Clearing discovered contacts empties the index cleanly.
        connector.removeAllDiscoveredContacts();
        expect(connector.discoveredContacts, isEmpty);
        connector.handleFrameForTest(
          _contactFrame(pushCodeNewAdvert, keys[0], 'Fresh 0'),
        );
        expect(connector.discoveredContacts.length, 1);
        expect(connector.discoveredContacts.single.name, 'Fresh 0');
      },
    );
  });
}
