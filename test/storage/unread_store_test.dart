import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/unread_store.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

const _radioA = 'aaaaaaaaaa012345';
const _radioB = 'bbbbbbbbbb6789ab';
const _scopeA = 'aaaaaaaaaa';
const _scopeB = 'bbbbbbbbbb';
const _keyA = 'contact_unread_count$_scopeA';
const _keyB = 'contact_unread_count$_scopeB';

class _RecordingPreferences extends InMemorySharedPreferencesStore {
  _RecordingPreferences(Map<String, Object> values)
    : super.withData({
        for (final e in values.entries) 'flutter.${e.key}': e.value,
      });

  final writes = <(String, Object)>[];
  Completer<void>? writeGate;
  Completer<void>? nextWriteStarted;
  bool failNextWrite = false;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    writes.add((key, value));
    final started = nextWriteStarted;
    if (started != null && !started.isCompleted) {
      started.complete();
    }
    if (failNextWrite) {
      failNextWrite = false;
      throw StateError('Simulated write failure');
    }
    final gate = writeGate;
    if (gate != null) {
      await gate.future;
    }
    return super.setValue(valueType, key, value);
  }
}

Future<_RecordingPreferences> _init([
  Map<String, Object> values = const {},
]) async {
  SharedPreferences.setMockInitialValues({});
  final platform = _RecordingPreferences(values);
  SharedPreferencesStorePlatform.instance = platform;
  PrefsManager.reset();
  await PrefsManager.initialize();
  return platform;
}

void main() {
  tearDown(() {
    PrefsManager.reset();
    SharedPreferences.setMockInitialValues({});
  });

  test('a newer save arriving during an in-flight flush is not lost', () async {
    final platform = await _init();
    final store = UnreadStore(
      saveDebounceDuration: const Duration(milliseconds: 30),
    )..setPublicKeyHex = _radioA;
    addTearDown(store.dispose);

    final gate = Completer<void>();
    final firstWriteStarted = Completer<void>();
    platform.writeGate = gate;
    platform.nextWriteStarted = firstWriteStarted;

    store.saveContactUnreadCount({'alice': 1});
    final firstFlush = store.flush();
    await firstWriteStarted.future;

    // A newer unread update arrives while the first write is still in flight.
    store.saveContactUnreadCount({'alice': 2});

    platform.writeGate = null;
    gate.complete();
    await firstFlush;

    // Wait for the debounce timer scheduled by the newer save to flush.
    await Future<void>.delayed(const Duration(milliseconds: 80));
    await store.flush();

    expect(platform.writes, [
      ('flutter.$_keyA', jsonEncode({'alice': 1})),
      ('flutter.$_keyA', jsonEncode({'alice': 2})),
    ]);
    expect(await store.loadContactUnreadCount(), {'alice': 2});
  });

  test(
    'overlapping flush waits for the in-flight write and persists newer counts in order',
    () async {
      final platform = await _init();
      final store = UnreadStore(
        saveDebounceDuration: const Duration(milliseconds: 500),
      )..setPublicKeyHex = _radioA;
      addTearDown(store.dispose);

      final gate = Completer<void>();
      final firstWriteStarted = Completer<void>();
      platform.writeGate = gate;
      platform.nextWriteStarted = firstWriteStarted;

      store.saveContactUnreadCount({'alice': 1});
      final firstFlush = store.flush();
      await firstWriteStarted.future;

      store.saveContactUnreadCount({'alice': 2});
      var secondFlushDone = false;
      final secondFlush = store.flush().then((_) => secondFlushDone = true);
      // Coalesce an even newer snapshot before the in-flight write completes.
      store.saveContactUnreadCount({'alice': 3});

      await Future<void>.delayed(Duration.zero);
      expect(secondFlushDone, isFalse);
      expect(platform.writes, hasLength(1));

      platform.writeGate = null;
      gate.complete();
      await Future.wait([firstFlush, secondFlush]);

      expect(secondFlushDone, isTrue);
      expect(platform.writes, [
        ('flutter.$_keyA', jsonEncode({'alice': 1})),
        ('flutter.$_keyA', jsonEncode({'alice': 3})),
      ]);
      expect(await store.loadContactUnreadCount(), {'alice': 3});
    },
  );

  test(
    'switching setPublicKeyHex after scheduling a save persists under the original radio key',
    () async {
      final platform = await _init();
      final store = UnreadStore(
        saveDebounceDuration: const Duration(milliseconds: 30),
      )..setPublicKeyHex = _radioA;
      addTearDown(store.dispose);

      store.saveContactUnreadCount({'alice': 4});
      store.setPublicKeyHex = _radioB;

      await Future<void>.delayed(const Duration(milliseconds: 80));
      await store.flush();

      expect(platform.writes, [
        ('flutter.$_keyA', jsonEncode({'alice': 4})),
      ]);
      expect(PrefsManager.instance.getString(_keyA), jsonEncode({'alice': 4}));
      expect(PrefsManager.instance.getString(_keyB), isNull);
    },
  );

  test(
    'radio switch during an in-flight flush preserves both radios under their own keys',
    () async {
      final platform = await _init();
      final store = UnreadStore(
        saveDebounceDuration: const Duration(milliseconds: 30),
      )..setPublicKeyHex = _radioA;
      addTearDown(store.dispose);

      final gate = Completer<void>();
      final firstWriteStarted = Completer<void>();
      platform.writeGate = gate;
      platform.nextWriteStarted = firstWriteStarted;

      store.saveContactUnreadCount({'alice': 2});
      // Mirrors MeshCoreConnector._bindStorageScope: flush then rebind scope.
      final previousFlush = store.flush();
      store.setPublicKeyHex = _radioB;
      await firstWriteStarted.future;

      // New radio writes while the previous radio's flush is still in flight.
      store.saveContactUnreadCount({'bob': 5});

      platform.writeGate = null;
      gate.complete();
      await previousFlush;

      await Future<void>.delayed(const Duration(milliseconds: 80));
      await store.flush();

      expect(platform.writes, [
        ('flutter.$_keyA', jsonEncode({'alice': 2})),
        ('flutter.$_keyB', jsonEncode({'bob': 5})),
      ]);
      expect(PrefsManager.instance.getString(_keyA), jsonEncode({'alice': 2}));
      expect(PrefsManager.instance.getString(_keyB), jsonEncode({'bob': 5}));
    },
  );

  test('a failed flush does not block subsequent unread writes', () async {
    final platform = await _init();
    final store = UnreadStore(
      saveDebounceDuration: const Duration(milliseconds: 30),
    )..setPublicKeyHex = _radioA;
    addTearDown(store.dispose);

    platform.failNextWrite = true;
    store.saveContactUnreadCount({'alice': 1});
    await expectLater(store.flush(), throwsStateError);

    store.saveContactUnreadCount({'alice': 2});
    await store.flush();
    expect(await store.loadContactUnreadCount(), {'alice': 2});
  });

  test('mutating the input map does not alter the queued snapshot', () async {
    await _init();
    final store = UnreadStore()..setPublicKeyHex = _radioA;
    addTearDown(store.dispose);

    final counts = {'alice': 1};
    store.saveContactUnreadCount(counts);
    counts['alice'] = 99;

    await store.flush();
    expect(await store.loadContactUnreadCount(), {'alice': 1});
  });
}
