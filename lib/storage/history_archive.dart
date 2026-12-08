import 'dart:async';
import 'dart:convert';
import 'dart:math';

import '../models/message.dart';
import '../utils/app_logger.dart';
import 'history_store.dart';

typedef HistoryPage<T> = ({List<T> messages, int start, int end, int total});

/// Archive bookkeeping, ordered writes and paging shared by the direct and
/// channel message stores. Entries are JSON-encoded messages; the stored
/// prefix older than the in-memory window stays in the [HistoryStore].
class HistoryArchive {
  HistoryArchive({required this.mergeKey, required this.maxEntries});

  /// Identifies a stored entry so an unreconciled save can drop overlaps.
  final String Function(Map<String, dynamic> json) mergeKey;
  final int maxEntries;

  // Shared by the direct and channel archives, whose keys never collide, so
  // a trim is ordered with the saves of every history.
  static final Expando<Map<String, _ArchiveState>> _archives = Expando();
  static final Expando<Map<String, Future<void>>> _writes = Expando();
  // Bookkeeping queued saves still hold, which a trim adjusts too after
  // [forget] or a new count replaced it.
  static final Expando<Map<String, List<_ArchiveState>>> _queued = Expando();
  static Future<void>? _trim;

  /// Counts histories a trim removed entries from, so a page read can tell
  /// that one landed while it ran.
  static int trims = 0;

  static _ArchiveState _stateFor(HistoryStore store, String key) =>
      (_archives[store] ??= {}).putIfAbsent(key, () => _ArchiveState());

  static Future<void> _serialize(
    HistoryStore store,
    String key,
    Future<void> Function() operation,
  ) {
    final writes = _writes[store] ??= {};
    final previous = writes[key] ?? Future<void>.value();
    final result = previous.then((_) => operation());
    final completion = result.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    writes[key] = completion;
    unawaited(
      completion.whenComplete(() {
        if (identical(writes[key], completion)) writes.remove(key);
      }),
    );
    return result;
  }

  /// Saves the [visible] window after the archived prefix. [readStored]
  /// supplies the stored JSON when the prefix is not reconciled yet; it
  /// defaults to the value under [key].
  Future<void> save(
    String key,
    List<String> visible, {
    Future<String?> Function(HistoryStore store)? readStored,
  }) {
    final store = HistoryStore.instance;
    final state = _stateFor(store, key);
    final queued = (_queued[store] ??= {}).putIfAbsent(key, () => [])
      ..add(state);
    final pendingBefore = state.nextId;
    final result = _serialize(store, key, () async {
      final pending = state.pending
          .where((entry) => entry.$1 < pendingBefore)
          .toList();
      var tail = [...pending.map((entry) => entry.$2), ...visible];
      var pendingCount = pending.length;
      final cutoff = state.cutoff;
      if (cutoff != null) {
        var older = 0;
        while (older < tail.length &&
            _entryTime(jsonDecode(tail[older])) < cutoff) {
          older++;
        }
        if (older > 0) {
          // A direct chat sorts its window, so an older message the trim
          // kept can be among these; only what storage lost is left out.
          final stored = {
            for (final entry in await store.readEntries(key)) _keyOf(entry),
          };
          bool removed(String entry) => !stored.contains(_keyOf(entry));
          pendingCount -= tail
              .take(min(older, pendingCount))
              .where(removed)
              .length;
          tail = [
            ...tail.take(older).where((entry) => !removed(entry)),
            ...tail.skip(older),
          ];
        }
      }
      final visibleCount = tail.length - pendingCount;
      final room = (maxEntries - visibleCount).clamp(0, maxEntries);
      int? preserved = state.persistedCount;
      if (preserved != null && state.unverified) {
        // A count read before a trim leaves window entries inside it.
        final keys = {for (final entry in tail) _keyOf(entry)};
        final before = await store.readEntries(key, limit: preserved);
        if (before.any((entry) => keys.contains(_keyOf(entry)))) {
          preserved = null;
        }
      }
      if (preserved == null) {
        final raw = await (readStored?.call(store) ?? store.getString(key));
        final prefix = _unreconciledPrefix(key, raw, tail);
        await store.replaceTail(key, 0, [
          ...prefix,
          ...tail,
        ], maxEntries: maxEntries);
        preserved = (prefix.length + pendingCount).clamp(0, room);
      } else {
        final remaining = await store.replaceTail(
          key,
          preserved,
          tail,
          maxEntries: maxEntries,
        );
        preserved = remaining + pendingCount.clamp(0, room);
      }
      state.persistedCount = preserved;
      state.unverified = false;
      state.pending.removeWhere((entry) => entry.$1 < pendingBefore);
    });
    result.whenComplete(() {
      queued.remove(state);
      if (queued.isEmpty) _queued[store]?.remove(key);
      return trimOldest(store);
    }).ignore();
    return result;
  }

  /// Removes the oldest stored messages across every history until [store]
  /// is back under its size target (only web has one), unless other data
  /// alone is over it. A trimmed history gets a cutoff, so later saves leave
  /// out removed messages still held in memory, and the next save checks a
  /// count set after the trim against storage.
  static Future<void> trimOldest(HistoryStore store) {
    if (store.excessLength <= 0) return Future<void>.value();
    return _trim ??= _trimOldest(store).whenComplete(() => _trim = null);
  }

  static Future<void> _trimOldest(HistoryStore store) async {
    try {
      final excess = store.excessLength;
      final raw = {
        for (final key in await store.getKeys())
          if (HistoryStore.isSequenceKey(key)) key: await store.getString(key),
      };
      // Other preferences alone are over the target; removing every message
      // would not help.
      if (raw.values.fold(0, (total, value) => total + (value?.length ?? 0)) <=
          excess) {
        return;
      }
      final entries = <({int time, String key, int length})>[];
      for (final MapEntry(:key, :value) in raw.entries) {
        final List<Object?> stored;
        try {
          stored = jsonDecode(value ?? '[]') as List;
        } catch (_) {
          continue;
        }
        var time = 0;
        for (final entry in stored) {
          // Never older than an earlier entry, so each history loses a prefix.
          time = max(time, _entryTime(entry));
          entries.add((
            time: time,
            key: key,
            length: jsonEncode(entry).length + 1,
          ));
        }
      }
      if (entries.fold(0, (total, entry) => total + entry.length) < excess) {
        return;
      }
      entries.sort((a, b) => a.time.compareTo(b.time));
      final keys = <String>{};
      var removed = 0;
      var lastTime = 0;
      for (final entry in entries) {
        if (removed >= excess) break;
        keys.add(entry.key);
        removed += entry.length;
        lastTime = entry.time;
      }
      await Future.wait([
        for (final key in keys) _dropOlderThan(store, key, lastTime + 1),
      ]);
    } catch (error) {
      appLogger.warn('Could not trim message histories: $error');
    }
  }

  /// Removes the leading entries of [key] received before [cutoff].
  static Future<void> _dropOlderThan(
    HistoryStore store,
    String key,
    int cutoff,
  ) => _serialize(store, key, () async {
    final stored = await store.readEntries(key);
    var count = 0;
    while (count < stored.length &&
        _entryTime(jsonDecode(stored[count])) < cutoff) {
      count++;
    }
    if (count == 0) return;
    // The bookkeeping changes with the stored value, before other code runs.
    final write = store.setString(key, '[${stored.skip(count).join(',')}]');
    for (final state in {_stateFor(store, key), ...?_queued[store]?[key]}) {
      final persisted = state.persistedCount;
      state.cutoff = max(state.cutoff ?? 0, cutoff);
      if (persisted != null) state.persistedCount = max(0, persisted - count);
      state.trimmed = true;
    }
    trims++;
    if (!await write) throw StateError('Could not trim message history');
  });

  /// When a decoded message entry arrived; 0 for one that is not a message.
  static int _entryTime(Object? entry) {
    try {
      return legacyAwareReceivedAt(
        entry as Map<String, dynamic>,
      ).millisecondsSinceEpoch;
    } catch (_) {
      return 0;
    }
  }

  String _keyOf(String entry) {
    final json = jsonDecode(entry);
    return json is Map<String, dynamic> ? mergeKey(json) : entry;
  }

  /// Stored entries not repeated in [tail]. Unreadable stored history counts
  /// as empty, so it cannot block every later save.
  List<String> _unreconciledPrefix(String key, String? raw, List<String> tail) {
    if (raw == null || raw.isEmpty) return [];
    final Object? stored;
    try {
      stored = jsonDecode(raw);
    } on FormatException catch (error) {
      appLogger.warn('Saving over unreadable history $key: $error');
      return [];
    }
    if (stored is! List) {
      appLogger.warn('Saving over history $key that is not a list');
      return [];
    }
    final overlaps = <String, int>{};
    for (final entry in tail) {
      final id = mergeKey(jsonDecode(entry) as Map<String, dynamic>);
      overlaps[id] = (overlaps[id] ?? 0) + 1;
    }
    final kept = <String>[];
    for (final entry in stored.reversed) {
      final id = entry is Map<String, dynamic> ? mergeKey(entry) : null;
      final remaining = id == null ? 0 : overlaps[id] ?? 0;
      if (remaining > 0) {
        overlaps[id!] = remaining - 1;
      } else {
        kept.add(jsonEncode(entry));
      }
    }
    return kept.reversed.toList();
  }

  void setArchivedCount(String key, int count) {
    RangeError.checkNotNegative(count, 'count');
    final states = _archives[HistoryStore.instance] ??= {};
    final previous = states[key];
    // After a trim, [count] may come from a read of the stored entries
    // before it, so the next save checks it first.
    final trimmed = previous?.trimmed ?? false;
    states[key] = _ArchiveState(count)
      ..cutoff = previous?.cutoff
      ..trimmed = trimmed
      ..unverified = trimmed;
  }

  Future<void> updateBookmarkFlag(
    String key,
    String messageId,
    bool isBookmarked,
  ) {
    final store = HistoryStore.instance;
    final state = _stateFor(store, key);
    return _serialize(store, key, () async {
      String? update(String raw) {
        try {
          final decoded = jsonDecode(raw);
          if (decoded is! Map<String, dynamic> ||
              mergeKey(decoded) != 'id:$messageId') {
            return null;
          }
          decoded['isBookmarked'] = isBookmarked;
          return jsonEncode(decoded);
        } on FormatException {
          return null;
        }
      }

      for (var i = 0; i < state.pending.length; i++) {
        final entry = state.pending[i];
        final replacement = update(entry.$2);
        if (replacement != null) state.pending[i] = (entry.$1, replacement);
      }
      final entries = await store.readEntries(key);
      var changed = false;
      final updated = <String>[];
      for (final entry in entries) {
        final replacement = update(entry);
        updated.add(replacement ?? entry);
        changed = changed || replacement != null;
      }
      if (changed &&
          !await store.setString(
            key,
            jsonEncode(updated.map(jsonDecode).toList()),
          )) {
        throw StateError('Could not update message bookmark flag');
      }
    });
  }

  /// Only entries trimmed since the last successful save need buffering.
  void archive(String key, Iterable<String> entries) {
    final state = _stateFor(HistoryStore.instance, key);
    for (final entry in entries) {
      state.pending.add((state.nextId++, entry));
    }
  }

  int? archivedCount(String key) {
    final state = _archives[HistoryStore.instance]?[key];
    final count = state?.persistedCount;
    return count == null ? null : count + state!.pending.length;
  }

  void forget([String? key]) {
    final states = _archives[HistoryStore.instance];
    if (key == null) {
      states?.clear();
    } else {
      states?.remove(key);
    }
  }

  Future<void> clear(HistoryStore store, String key) {
    final state = _ArchiveState(0);
    (_archives[store] ??= {})[key] = state;
    return _serialize(store, key, () async {
      if (!await store.remove(key)) {
        state.persistedCount = null;
        throw StateError('Could not clear message history');
      }
    });
  }

  /// Reads a page backwards using physical stored-row offsets, so entries
  /// [decode] skips do not make earlier valid history unreachable.
  Future<HistoryPage<T>> readPage<T>(
    String key,
    int total,
    List<T> Function(List<String> entries) decode, {
    int? before,
    required int limit,
  }) async {
    final store = HistoryStore.instance;
    final end = (before ?? total).clamp(0, total);
    var start = end;
    var messages = <T>[];
    while (start > 0 && messages.length < limit) {
      final batchSize = (limit - messages.length).clamp(0, start);
      final next = start - batchSize;
      final entries = await store.readEntries(
        key,
        offset: next,
        limit: batchSize,
      );
      messages = [...decode(entries), ...messages];
      start = next;
    }
    return (messages: messages, start: start, end: end, total: total);
  }
}

class _ArchiveState {
  _ArchiveState([this.persistedCount]);

  int? persistedCount;
  int? cutoff;
  bool trimmed = false;
  bool unverified = false;
  int nextId = 0;
  final List<(int, String)> pending = [];
}
