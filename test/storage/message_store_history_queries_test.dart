import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/storage/history_store.dart';
import 'package:meshcore_open/storage/history_store_io.dart';
import 'package:meshcore_open/storage/legacy_key_migration.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const _radioA = 'aaaaaaaaaa012345';
const _scopeA = 'aaaaaaaaaa';
const _radioB = 'bbbbbbbbbb012345';
const _scopeB = 'bbbbbbbbbb';

String _encodedMessages(List<String> texts) => jsonEncode([
  for (var i = 0; i < texts.length; i++)
    {
      'senderKey': base64Encode(Uint8List.fromList([1, 2, 3])),
      'text': texts[i],
      'timestamp': 1000 * (i + 1),
      'isOutgoing': false,
      'status': 2,
      'messageId': 'msg-$i-${texts[i]}',
      'plainText': true,
    },
]);

class _CountingHistoryStore extends HistoryStore {
  _CountingHistoryStore([Map<String, String>? initial]) {
    if (initial != null) data.addAll(initial);
  }

  final data = <String, String>{};
  final entryCountCalls = <String>[];
  final getStringCalls = <String>[];
  final readEntriesCalls = <String>[];
  final setStringCalls = <String>[];
  final removeCalls = <String>[];
  int getKeysCalls = 0;
  bool failNextSet = false;
  bool failNextGetKeys = false;
  Completer<void>? getKeysGate;

  void resetCounts() {
    entryCountCalls.clear();
    getStringCalls.clear();
    readEntriesCalls.clear();
    setStringCalls.clear();
    removeCalls.clear();
    getKeysCalls = 0;
  }

  List<String> _decodeList(String key) {
    final raw = data[key];
    if (raw == null || raw.isEmpty) return const [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) throw const FormatException('Expected message array');
    return decoded.map(jsonEncode).toList();
  }

  @override
  Future<String?> getString(String key) async {
    getStringCalls.add(key);
    return data[key];
  }

  @override
  Future<bool> setString(String key, String value) async {
    setStringCalls.add(key);
    if (failNextSet) {
      failNextSet = false;
      return false;
    }
    data[key] = value;
    return true;
  }

  @override
  Future<bool> remove(String key) async {
    removeCalls.add(key);
    data.remove(key);
    return true;
  }

  @override
  Future<Set<String>> getKeys() async {
    getKeysCalls++;
    if (failNextGetKeys) {
      failNextGetKeys = false;
      throw StateError('Temporary key index error');
    }
    await getKeysGate?.future;
    return data.keys.where(HistoryStore.isHistoryKey).toSet();
  }

  @override
  Future<int> entryCount(String key) async {
    entryCountCalls.add(key);
    return _decodeList(key).length;
  }

  @override
  Future<List<String>> readEntries(
    String key, {
    int offset = 0,
    int? limit,
  }) async {
    readEntriesCalls.add(key);
    final selected = _decodeList(key).skip(offset);
    return (limit == null ? selected : selected.take(limit)).toList();
  }

  @override
  Future<int> replaceTail(
    String key,
    int preservedCount,
    List<String> entries, {
    int maxEntries = 1000,
  }) async {
    final prefix = _decodeList(key).take(preservedCount).toList();
    final combined = [...prefix, ...entries];
    final overflow = (combined.length - maxEntries).clamp(0, combined.length);
    final kept = combined.sublist(overflow);
    data[key] = '[${kept.join(',')}]';
    return (prefix.length - overflow).clamp(0, prefix.length);
  }
}

void main() {
  tearDown(() {
    scopesWithoutLegacyMigration.clear();
    HistoryStore.reset();
    PrefsManager.reset();
  });

  group('MessageStore empty conversation query overhead', () {
    test(
      'loadMessagePage avoids redundant getString, legacy, and fallback lookups across empty contacts',
      () async {
        final history = _CountingHistoryStore({
          'messages_${_scopeA}active': _encodedMessages(['hello']),
        });
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        final contacts = ['c1', 'c2', 'c3', 'c4', 'c5'];
        for (final contact in contacts) {
          final page = await store.loadMessagePage(contact);
          expect(page.messages, isEmpty);
          expect(page.total, 0);
        }

        expect(history.entryCountCalls, [
          for (final c in contacts) 'messages_$_scopeA$c',
        ]);
        expect(history.getKeysCalls, 1);
        expect(history.getStringCalls, isEmpty);
        expect(history.readEntriesCalls, isEmpty);
      },
    );

    test(
      'loadMessages skips readEntries and redundant probes for empty conversations',
      () async {
        final history = _CountingHistoryStore();
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        for (final contact in ['c1', 'c2', 'c3']) {
          expect(await store.loadMessages(contact), isEmpty);
        }

        expect(history.entryCountCalls, [
          'messages_${_scopeA}c1',
          'messages_${_scopeA}c2',
          'messages_${_scopeA}c3',
        ]);
        expect(history.getKeysCalls, 1);
        expect(history.getStringCalls, isEmpty);
        expect(history.readEntriesCalls, isEmpty);
      },
    );

    test(
      'concurrent empty loads share a single in-flight getKeys lookup',
      () async {
        final history = _CountingHistoryStore();
        final gate = Completer<void>();
        history.getKeysGate = gate;
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        final futures = [
          store.loadMessagePage('c1'),
          store.loadMessagePage('c2'),
          store.loadMessagePage('c3'),
        ];
        await Future<void>.delayed(Duration.zero);
        expect(history.getKeysCalls, 1);
        gate.complete();
        final pages = await Future.wait(futures);

        expect(pages.every((page) => page.total == 0), isTrue);
        expect(history.getKeysCalls, 1);
        expect(history.getStringCalls, isEmpty);
      },
    );

    test(
      'retries getKeys and migrates after a transient key index error',
      () async {
        final history = _CountingHistoryStore({
          'messages_c1': _encodedMessages(['recovered']),
        })..failNextGetKeys = true;
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        expect(await store.loadMessages('c1'), isEmpty);
        expect(history.getKeysCalls, 1);

        final loaded = await store.loadMessages('c1');
        expect(loaded.map((m) => m.text), ['recovered']);
        expect(history.getKeysCalls, 2);
      },
    );

    test(
      'scopesWithoutLegacyMigration short-circuits after entryCount without getKeys or getString',
      () async {
        final history = _CountingHistoryStore({
          'messages_c1': _encodedMessages(['legacy']),
          'messages_$_scopeA': _encodedMessages(['fallback']),
        });
        HistoryStore.use(history);
        scopesWithoutLegacyMigration.add(_scopeA);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        for (final contact in ['c1', 'c2', 'c3']) {
          final page = await store.loadMessagePage(contact);
          expect(page.messages, isEmpty);
          expect(page.total, 0);
        }

        expect(history.entryCountCalls, [
          'messages_${_scopeA}c1',
          'messages_${_scopeA}c2',
          'messages_${_scopeA}c3',
        ]);
        expect(history.getKeysCalls, 0);
        expect(history.getStringCalls, isEmpty);
        expect(history.setStringCalls, isEmpty);
        expect(history.removeCalls, isEmpty);
      },
    );
  });

  group('MessageStore legacy unscoped key migration', () {
    test(
      'migrates legacy key when canMigrateLegacyKeys is true and skips other empty contacts',
      () async {
        final history = _CountingHistoryStore({
          'messages_c1': _encodedMessages(['old-1', 'old-2']),
        });
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        final migrated = await store.loadMessages('c1');
        expect(migrated.map((m) => m.text), ['old-1', 'old-2']);
        expect(history.data.containsKey('messages_c1'), isFalse);
        expect(history.data.containsKey('messages_${_scopeA}c1'), isTrue);

        history.resetCounts();
        expect(await store.loadMessages('c2'), isEmpty);
        expect(await store.loadMessages('c3'), isEmpty);
        expect(history.getKeysCalls, 0);
        expect(history.getStringCalls, isEmpty);
        expect(history.entryCountCalls, [
          'messages_${_scopeA}c2',
          'messages_${_scopeA}c3',
        ]);
      },
    );

    test(
      'does not overwrite explicit empty array at scoped key with legacy data',
      () async {
        final history = _CountingHistoryStore({
          'messages_${_scopeA}c1': '[]',
          'messages_c1': _encodedMessages(['legacy']),
        });
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        expect(await store.loadMessages('c1'), isEmpty);
        expect(history.data['messages_${_scopeA}c1'], '[]');
        expect(history.data['messages_c1'], isNotNull);
        expect(history.setStringCalls, isEmpty);
        expect(history.removeCalls, isEmpty);
      },
    );

    test(
      'migrating empty array from legacy key does not fall through to scope fallback or re-probe',
      () async {
        final history = _CountingHistoryStore({
          'messages_c1': '[]',
          'messages_$_scopeA': _encodedMessages(['fallback']),
        });
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        expect(await store.loadMessages('c1'), isEmpty);
        expect(history.data['messages_${_scopeA}c1'], '[]');
        expect(history.data.containsKey('messages_c1'), isFalse);

        history.resetCounts();
        expect(await store.loadMessages('c1'), isEmpty);
        expect(history.getStringCalls, ['messages_${_scopeA}c1']);
        expect(history.setStringCalls, isEmpty);
      },
    );

    test(
      'failed legacy migration keeps source key and candidate for retry',
      () async {
        final history = _CountingHistoryStore({
          'messages_c1': _encodedMessages(['retry-me']),
        });
        history.failNextSet = true;
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        expect(await store.loadMessages('c1'), isEmpty);
        expect(history.data.containsKey('messages_c1'), isTrue);
        expect(history.data.containsKey('messages_${_scopeA}c1'), isFalse);

        final retried = await store.loadMessages('c1');
        expect(retried.map((m) => m.text), ['retry-me']);
        expect(history.data.containsKey('messages_c1'), isFalse);
      },
    );

    test(
      'review scope leaves legacy keys intact for a subsequent real radio',
      () async {
        final history = _CountingHistoryStore({
          'messages_c1': _encodedMessages(['real-history']),
        });
        HistoryStore.use(history);
        scopesWithoutLegacyMigration.add(_scopeA);

        final reviewStore = MessageStore()..setPublicKeyHex = _radioA;
        expect(await reviewStore.loadMessages('c1'), isEmpty);
        expect(history.data.containsKey('messages_c1'), isTrue);

        final realStore = MessageStore()..setPublicKeyHex = _radioB;
        final migrated = await realStore.loadMessages('c1');
        expect(migrated.map((m) => m.text), ['real-history']);
        expect(history.data.containsKey('messages_c1'), isFalse);
        expect(history.data.containsKey('messages_${_scopeB}c1'), isTrue);
      },
    );

    test(
      'multi-radio switching migrates remaining unmigrated legacy keys without re-probing consumed ones',
      () async {
        final history = _CountingHistoryStore({
          'messages_c1': _encodedMessages(['radio-a-msg']),
          'messages_c2': _encodedMessages(['radio-b-msg']),
        });
        HistoryStore.use(history);

        final storeA = MessageStore()..setPublicKeyHex = _radioA;
        expect((await storeA.loadMessages('c1')).map((m) => m.text), [
          'radio-a-msg',
        ]);
        expect(history.data.containsKey('messages_c1'), isFalse);
        expect(history.data.containsKey('messages_c2'), isTrue);

        // Switching to Radio B without forgetting archive still sees messages_c2
        // and does not query messages_c1.
        history.resetCounts();
        final storeB = MessageStore()..setPublicKeyHex = _radioB;
        expect(await storeB.loadMessages('c1'), isEmpty);
        expect(history.getStringCalls, isEmpty);

        expect((await storeB.loadMessages('c2')).map((m) => m.text), [
          'radio-b-msg',
        ]);
        expect(history.data.containsKey('messages_c2'), isFalse);
        expect(history.data.containsKey('messages_${_scopeB}c2'), isTrue);
      },
    );
  });

  group('MessageStore scope-only fallback migration', () {
    test(
      'migrates messages_<scope> when canMigrateLegacyKeys is true and scoped key is absent',
      () async {
        final history = _CountingHistoryStore({
          'messages_$_scopeA': _encodedMessages(['fallback-1']),
        });
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        final messages = await store.loadMessages('c1');
        expect(messages.map((m) => m.text), ['fallback-1']);
        expect(
          history.data['messages_${_scopeA}c1'],
          history.data['messages_$_scopeA'],
        );
      },
    );

    test(
      'skips messages_<scope> fallback when scoped key holds empty array or empty string',
      () async {
        final history = _CountingHistoryStore({
          'messages_$_scopeA': _encodedMessages(['fallback-1']),
          'messages_${_scopeA}empty_list': '[]',
          'messages_${_scopeA}empty_str': '',
        });
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        expect(await store.loadMessages('empty_list'), isEmpty);
        expect(await store.loadMessages('empty_str'), isEmpty);
        expect(history.setStringCalls, isEmpty);
      },
    );

    test(
      'prunes empty messages_<scope> fallback after first probe so subsequent contacts skip it',
      () async {
        final history = _CountingHistoryStore({'messages_$_scopeA': '[]'});
        HistoryStore.use(history);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        final firstPage = await store.loadMessagePage('c1');
        expect(firstPage.messages, isEmpty);
        expect(firstPage.start, 0);
        expect(firstPage.end, 0);
        expect(firstPage.total, 0);
        expect(history.entryCountCalls, [
          'messages_${_scopeA}c1',
          'messages_$_scopeA',
        ]);

        history.resetCounts();
        expect((await store.loadMessagePage('c2')).total, 0);
        expect((await store.loadMessagePage('c3')).total, 0);
        expect(history.entryCountCalls, [
          'messages_${_scopeA}c2',
          'messages_${_scopeA}c3',
        ]);
        expect(history.getStringCalls, isEmpty);
      },
    );

    test(
      'does not migrate messages_<scope> when scope is in scopesWithoutLegacyMigration',
      () async {
        final history = _CountingHistoryStore({
          'messages_$_scopeA': _encodedMessages(['fallback-1']),
        });
        HistoryStore.use(history);
        scopesWithoutLegacyMigration.add(_scopeA);
        final store = MessageStore()..setPublicKeyHex = _radioA;

        expect(await store.loadMessages('c1'), isEmpty);
        expect(history.data.containsKey('messages_${_scopeA}c1'), isFalse);
        expect(history.getKeysCalls, 0);
        expect(history.getStringCalls, isEmpty);
      },
    );
  });

  group('MessageStore SQLite and Preferences backend parity', () {
    test(
      'legacy and fallback migrations work identically on SqliteHistoryStore',
      () async {
        sqfliteFfiInit();
        SharedPreferences.setMockInitialValues({});
        PrefsManager.reset();
        await PrefsManager.initialize();
        final sqliteStore = await SqliteHistoryStore.open(
          inMemoryDatabasePath,
          factory: databaseFactoryFfiNoIsolate,
        );
        addTearDown(sqliteStore.close);
        HistoryStore.use(sqliteStore);

        await sqliteStore.setString(
          'messages_legacy_contact',
          _encodedMessages(['from-legacy']),
        );
        await sqliteStore.setString(
          'messages_$_scopeA',
          _encodedMessages(['from-fallback']),
        );
        await sqliteStore.setString('messages_${_scopeA}explicit_empty', '[]');

        final store = MessageStore()..setPublicKeyHex = _radioA;

        expect(
          (await store.loadMessages('legacy_contact')).map((m) => m.text),
          ['from-legacy'],
        );
        expect(await sqliteStore.getString('messages_legacy_contact'), isNull);

        expect(await store.loadMessages('explicit_empty'), isEmpty);

        expect(
          (await store.loadMessages('fallback_contact')).map((m) => m.text),
          ['from-fallback'],
        );
      },
    );

    test(
      'legacy and fallback migrations work identically on PreferencesHistoryStore',
      () async {
        SharedPreferences.setMockInitialValues({
          'messages_legacy_contact': _encodedMessages(['from-legacy']),
          'messages_$_scopeA': _encodedMessages(['from-fallback']),
          'messages_${_scopeA}explicit_empty': '[]',
        });
        PrefsManager.reset();
        await PrefsManager.initialize();

        final store = MessageStore()..setPublicKeyHex = _radioA;

        expect(
          (await store.loadMessages('legacy_contact')).map((m) => m.text),
          ['from-legacy'],
        );
        expect(
          PrefsManager.instance.containsKey('messages_legacy_contact'),
          isFalse,
        );

        expect(await store.loadMessages('explicit_empty'), isEmpty);

        expect(
          (await store.loadMessages('fallback_contact')).map((m) => m.text),
          ['from-fallback'],
        );
      },
    );
  });
}
