import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/storage/channel_message_store.dart';
import 'package:meshcore_open/storage/history_archive.dart';
import 'package:meshcore_open/storage/history_store.dart';
import 'package:meshcore_open/storage/message_store.dart';

const _device = 'abcdef012345';

/// Keeps entries in memory and, like the web store, reports how far it is
/// over [limit] once it passes it.
class _LimitedHistory extends HistoryStore {
  final data = <String, List<String>>{};
  final broken = <String, String>{};
  bool failWrites = false;
  int otherSize = 0;
  int keyReads = 0;
  Completer<void>? gate;
  Completer<void>? paused;
  int limit = 1 << 30;
  int target = 1 << 30;

  int get size => data.values.fold(
    broken.values.fold(otherSize, (total, value) => total + value.length),
    (total, entries) => total + '[${entries.join(',')}]'.length,
  );

  @override
  int get excessLength => size > limit ? size - target : 0;

  @override
  Future<String?> getString(String key) async {
    if (broken.containsKey(key)) return broken[key];
    final entries = data[key];
    return entries == null ? null : '[${entries.join(',')}]';
  }

  @override
  Future<bool> setString(String key, String value) async {
    data[key] = (jsonDecode(value) as List).map(jsonEncode).toList();
    return true;
  }

  @override
  Future<bool> remove(String key) async {
    data.remove(key);
    return true;
  }

  @override
  Future<Set<String>> getKeys() async {
    keyReads++;
    return {...data.keys, ...broken.keys};
  }

  @override
  Future<int> entryCount(String key) async => data[key]?.length ?? 0;

  @override
  Future<List<String>> readEntries(
    String key, {
    int offset = 0,
    int? limit,
  }) async {
    final entries = (data[key] ?? []).skip(offset);
    return (limit == null ? entries : entries.take(limit)).toList();
  }

  @override
  Future<int> replaceTail(
    String key,
    int preservedCount,
    List<String> entries, {
    int maxEntries = 1000,
  }) async {
    if (failWrites) throw StateError('Disk full');
    final prefix = (data[key] ?? []).take(preservedCount).toList();
    final pause = gate;
    gate = null;
    if (pause != null) {
      paused?.complete();
      await pause.future;
    }
    final all = [...prefix, ...entries];
    final dropped = (all.length - maxEntries).clamp(0, all.length);
    data[key] = all.skip(dropped).toList();
    return (prefix.length - dropped).clamp(0, prefix.length);
  }

  List<String> texts(String key) => [
    for (final entry in data[key] ?? [])
      (jsonDecode(entry) as Map)['text'] as String,
  ];
}

Message _dm(int i, {int? at}) => Message(
  senderKey: Uint8List.fromList([1, 2, 3]),
  text: 'm$i',
  timestamp: DateTime.fromMillisecondsSinceEpoch(at ?? 1000 * i),
  isOutgoing: false,
  messageId: 'id$i',
);

ChannelMessage _ch(int i) => ChannelMessage(
  senderKey: null,
  senderName: 'Bob',
  text: 'c$i',
  timestamp: DateTime.fromMillisecondsSinceEpoch(1000 * i),
  isOutgoing: false,
  status: ChannelMessageStatus.sent,
  channelIndex: 0,
  messageId: 'cid$i',
);

void main() {
  late _LimitedHistory history;
  late MessageStore direct;
  late ChannelMessageStore channel;
  late String directKey;
  late String channelKey;

  setUp(() {
    history = _LimitedHistory();
    HistoryStore.use(history);
    direct = MessageStore()..setPublicKeyHex = _device;
    channel = ChannelMessageStore()..setPublicKeyHex = _device;
    directKey = '${direct.keyFor}bob';
    channelKey = '${channel.keyFor}_public';
  });

  tearDown(HistoryStore.reset);

  /// Trims [remove] characters as if the store were over its limit.
  Future<void> trim(int remove) async {
    history.limit = history.size - 1;
    history.target = history.size - remove;
    await HistoryArchive.trimOldest(history);
    history.limit = 1 << 30;
  }

  int firstLength(String key) => history.data[key]!.first.length + 1;

  test('removes the oldest archived messages across loaded chats', () async {
    await direct.saveMessages('bob', [_dm(0), _dm(2), _dm(4)]);
    await channel.saveChannelMessages('public', [_ch(1), _ch(3), _ch(5)]);
    direct.setArchivedCount('bob', 2);
    channel.setArchivedCount('public', 2);

    await trim(firstLength(directKey) + firstLength(channelKey));

    expect(history.texts(directKey), ['m2', 'm4']);
    expect(history.texts(channelKey), ['c3', 'c5']);
    expect(direct.archivedCount('bob'), 1);
    expect(channel.archivedCount('public'), 1);
    await direct.saveMessages('bob', [_dm(4), _dm(6)]);
    expect(history.texts(directKey), ['m2', 'm4', 'm6']);
  });

  test('messages trimmed from memory stay out of later saves', () async {
    final messages = [for (var i = 0; i < 4; i++) _dm(i)];
    direct.setArchivedCount('bob', 0);
    await direct.saveMessages('bob', messages);

    await trim(2 * firstLength(directKey));
    expect(history.texts(directKey), ['m2', 'm3']);

    await direct.saveMessages('bob', [...messages, _dm(4)]);
    expect(history.texts(directKey), ['m2', 'm3', 'm4']);
    expect(direct.archivedCount('bob'), 0);
  });

  test('a save past the limit starts the trim', () async {
    direct.setArchivedCount('bob', 0);
    await direct.saveMessages('bob', [_dm(0), _dm(1)]);
    history.limit = history.size;
    history.target = history.size - firstLength(directKey);

    await direct.saveMessages('bob', [_dm(0), _dm(1), _dm(2)]);
    await pumpEventQueue();

    expect(history.texts(directKey), ['m2']);
  });

  test('chats that are not loaded are trimmed too', () async {
    final annKey = '${direct.keyFor}ann';
    await direct.saveMessages('ann', [_dm(0), _dm(1)]);
    direct.forgetArchive('ann');
    direct.setArchivedCount('bob', 0);
    await direct.saveMessages('bob', [_dm(2), _dm(3)]);

    await trim(2 * firstLength(annKey));
    expect(history.texts(annKey), isEmpty);
    expect(history.texts(directKey), ['m2', 'm3']);

    // A load that read the chat before the trim.
    direct.setArchivedCount('ann', 2);
    await direct.saveMessages('ann', [_dm(0), _dm(1), _dm(4)]);
    expect(history.texts(annKey), ['m4']);
  });

  test('a count read before a trim is not trusted after it', () async {
    await direct.saveMessages('bob', [for (var i = 0; i < 4; i++) _dm(i)]);
    direct.setArchivedCount('bob', 2);

    await trim(1);
    direct.setArchivedCount('bob', 2);

    await direct.saveMessages('bob', [_dm(2), _dm(3), _dm(4)]);
    expect(history.texts(directKey), ['m1', 'm2', 'm3', 'm4']);
  });

  test('a failed save that nobody awaits raises no uncaught error', () async {
    final errors = <Object>[];
    history.failWrites = true;
    await runZonedGuarded(() async {
      unawaited(direct.saveMessages('bob', [_dm(0)]));
      await pumpEventQueue();
    }, (error, _) => errors.add(error));

    expect(errors, isEmpty);
  });

  test('an unreadable history does not stop the trim', () async {
    history.broken['${direct.keyFor}ann'] = 'not json';
    direct.setArchivedCount('ann', 0);
    direct.setArchivedCount('bob', 0);
    await direct.saveMessages('bob', [_dm(0), _dm(1)]);

    await trim(firstLength(directKey));

    expect(history.texts(directKey), ['m1']);
    expect(history.broken['${direct.keyFor}ann'], 'not json');
  });

  test('messages received at the same time are trimmed together', () async {
    final messages = [_dm(1, at: 5000), _dm(2, at: 5000), _dm(3, at: 9000)];
    direct.setArchivedCount('bob', 0);
    await direct.saveMessages('bob', messages);

    await trim(1);
    expect(history.texts(directKey), ['m3']);

    await direct.saveMessages('bob', [...messages, _dm(4, at: 10000)]);
    expect(history.texts(directKey), ['m3', 'm4']);
  });

  test('queued older messages are counted after a trim', () async {
    direct.setArchivedCount('bob', 0);
    await direct.saveMessages('bob', [for (var i = 0; i < 4; i++) _dm(i)]);

    await trim(1);
    direct.archive('bob', [_dm(0), _dm(1)]);
    await direct.saveMessages('bob', [_dm(2), _dm(3), _dm(4)]);

    expect(history.texts(directKey), ['m1', 'm2', 'm3', 'm4']);
    expect(direct.archivedCount('bob'), 1);
  });

  test('the cutoff outlasts a new archived count', () async {
    final messages = [for (var i = 0; i < 4; i++) _dm(i)];
    direct.setArchivedCount('bob', 0);
    await direct.saveMessages('bob', messages);

    await trim(2 * firstLength(directKey));
    direct.setArchivedCount('bob', 0);
    await direct.saveMessages('bob', [...messages, _dm(4)]);

    expect(history.texts(directKey), ['m2', 'm3', 'm4']);
  });

  test('a history loses only a prefix when times are out of order', () async {
    final annKey = '${direct.keyFor}ann';
    await direct.saveMessages('ann', [
      _dm(0, at: 100),
      _dm(1, at: 300),
      _dm(2, at: 200),
    ]);
    await direct.saveMessages('bob', [_dm(3, at: 250)]);

    await trim(firstLength(annKey) + firstLength(directKey));

    expect(history.texts(annKey), ['m1', 'm2']);
    expect(history.texts(directKey), isEmpty);
  });

  test('a trim waits for a save already writing that chat', () async {
    final messages = [for (var i = 0; i < 1000; i++) _dm(i)];
    direct.setArchivedCount('bob', 0);
    await direct.saveMessages('bob', messages);
    final gate = history.gate = Completer<void>();
    final paused = history.paused = Completer<void>();
    // At the 1000 cap this save also drops m0.
    final saving = direct.saveMessages('bob', [...messages, _dm(1000)]);
    await paused.future;

    history.limit = history.size - 1;
    history.target = history.size - 2 * firstLength(directKey);
    final trimming = HistoryArchive.trimOldest(history);
    await pumpEventQueue();
    gate.complete();
    await Future.wait([saving, trimming]);

    expect(history.texts(directKey).first, 'm2');
    expect(history.texts(directKey), hasLength(999));
  });

  test(
    'a trim that keeps archived messages leaves later saves alone',
    () async {
      final annKey = '${direct.keyFor}ann';
      await direct.saveMessages('ann', [
        _dm(0, at: 100),
        _dm(1, at: 300),
        _dm(2, at: 200),
        _dm(3, at: 400),
      ]);
      direct.setArchivedCount('ann', 2);
      await direct.saveMessages('bob', [_dm(4, at: 250)]);

      await trim(firstLength(annKey) + firstLength(directKey));
      expect(history.texts(annKey), ['m1', 'm2', 'm3']);

      await direct.saveMessages('ann', [
        _dm(2, at: 200),
        _dm(3, at: 400),
        _dm(5, at: 500),
      ]);
      expect(history.texts(annKey), ['m1', 'm2', 'm3', 'm5']);
    },
  );

  test('saves past the limit share one trim', () async {
    direct.setArchivedCount('bob', 0);
    direct.setArchivedCount('ann', 0);
    await direct.saveMessages('bob', [_dm(0), _dm(1)]);
    await direct.saveMessages('ann', [_dm(2), _dm(3)]);
    history.limit = history.size;
    history.target = history.size - firstLength(directKey);
    history.keyReads = 0;

    await Future.wait([
      direct.saveMessages('bob', [_dm(0), _dm(1), _dm(4)]),
      direct.saveMessages('ann', [_dm(2), _dm(3), _dm(5)]),
    ]);
    await pumpEventQueue();

    expect(history.keyReads, 1);
  });

  test('messages are kept when other data alone is over the target', () async {
    direct.setArchivedCount('bob', 0);
    await direct.saveMessages('bob', [_dm(0), _dm(1)]);
    history.otherSize = 1000;
    history.limit = history.size - 1;
    history.target = 999;

    await HistoryArchive.trimOldest(history);

    expect(history.texts(directKey), ['m0', 'm1']);
  });

  group('direct chat window sorted by receive time', () {
    final annKey = 'messages_${_device.substring(0, 10)}ann';
    final stored = [
      _dm(0, at: 100),
      _dm(1, at: 500),
      _dm(2, at: 50),
      _dm(3, at: 600),
    ];
    final sorted = [stored[2], stored[1], stored[3]];

    test('keeps an older message the trim kept, chat not loaded', () async {
      await direct.saveMessages('ann', stored);
      direct.forgetArchive('ann');
      await trim(firstLength(annKey));
      direct.setArchivedCount('ann', 0);

      await direct.saveMessages('ann', [...sorted, _dm(4, at: 700)]);
      await direct.saveMessages('ann', [
        ...sorted,
        _dm(4, at: 700),
        _dm(5, at: 800),
      ]);

      expect(history.texts(annKey), ['m2', 'm1', 'm3', 'm4', 'm5']);
    });

    test('keeps an older message the trim kept, chat loaded', () async {
      await direct.saveMessages('ann', stored);
      direct.setArchivedCount('ann', 0);
      await trim(firstLength(annKey));

      await direct.saveMessages('ann', [...sorted, _dm(4, at: 700)]);

      expect(history.texts(annKey), ['m2', 'm1', 'm3', 'm4']);
    });
  });

  test('no count read before a trim is trusted after it', () async {
    await direct.saveMessages('bob', [for (var i = 0; i < 6; i++) _dm(i)]);
    direct.forgetArchive('bob');

    await trim(firstLength(directKey));
    direct.setArchivedCount('bob', 2);
    direct.setArchivedCount('bob', 2);
    await direct.saveMessages('bob', [for (var i = 2; i <= 6; i++) _dm(i)]);

    expect(history.texts(directKey), [for (var i = 1; i <= 6; i++) 'm$i']);
  });

  test('a message deleted after a trim stays deleted', () async {
    final annKey = '${direct.keyFor}ann';
    await direct.saveMessages('ann', [for (var i = 0; i < 6; i++) _dm(i)]);
    direct.forgetArchive('ann');
    await trim(firstLength(annKey));
    direct.setArchivedCount('ann', 2);

    await direct.saveMessages('ann', [_dm(3), _dm(5)]);

    expect(history.texts(annKey), ['m1', 'm2', 'm3', 'm5']);
  });

  test('a message deleted after older pages stays deleted', () async {
    final annKey = '${direct.keyFor}ann';
    direct.setArchivedCount('ann', 0);
    await direct.saveMessages('ann', [for (var i = 0; i < 8; i++) _dm(i)]);
    direct.setArchivedCount('ann', 5);
    await direct.saveMessages('ann', [_dm(5), _dm(6), _dm(7), _dm(8)]);
    await trim(firstLength(annKey));
    direct.setArchivedCount('ann', 3);
    await direct.saveMessages('ann', [for (var i = 4; i <= 9; i++) _dm(i)]);
    direct.setArchivedCount('ann', 2);

    await direct.saveMessages('ann', [
      _dm(3),
      for (var i = 5; i <= 9; i++) _dm(i),
    ]);

    expect(history.texts(annKey), [
      'm1',
      'm2',
      'm3',
      for (var i = 5; i <= 9; i++) 'm$i',
    ]);
  });

  test('queued messages the trim kept are still counted', () async {
    final annKey = '${direct.keyFor}ann';
    direct.setArchivedCount('ann', 0);
    await direct.saveMessages('ann', [
      _dm(0, at: 100),
      _dm(9, at: 100),
      _dm(1, at: 500),
      _dm(2, at: 50),
      _dm(3, at: 600),
    ]);
    await trim(2 * firstLength(annKey));
    direct.archive('ann', [_dm(2, at: 50), _dm(0, at: 100)]);

    await direct.saveMessages('ann', [
      _dm(9, at: 100),
      _dm(1, at: 500),
      _dm(3, at: 600),
      _dm(4, at: 700),
    ]);

    expect(history.texts(annKey), ['m2', 'm1', 'm3', 'm4']);
    expect(direct.archivedCount('ann'), 1);
  });

  test('a message deleted between two trims stays deleted', () async {
    final annKey = '${direct.keyFor}ann';
    await direct.saveMessages('ann', [for (var i = 0; i < 8; i++) _dm(i)]);
    direct.forgetArchive('ann');
    await trim(firstLength(annKey));
    direct.setArchivedCount('ann', 4);
    await trim(firstLength(annKey));

    await direct.saveMessages('ann', [_dm(5), _dm(7)]);

    expect(history.texts(annKey), ['m2', 'm3', 'm4', 'm5', 'm7']);
  });

  test('an older kept message in front keeps a removed one out', () async {
    final annKey = '${direct.keyFor}ann';
    final a = _dm(0, at: 100);
    final b = _dm(1, at: 300);
    final c = _dm(2, at: 50);
    final d = _dm(3, at: 400);
    direct.setArchivedCount('ann', 0);
    await direct.saveMessages('ann', [a, b, c]);
    await trim(firstLength(annKey));
    direct.archive('ann', [c]);
    await direct.saveMessages('ann', [a, b, d]);

    await direct.saveMessages('ann', [a, b]);

    expect(history.texts(annKey), ['m2', 'm1']);
  });

  test(
    'a count set after a trim stays known and follows later trims',
    () async {
      await direct.saveMessages('bob', [for (var i = 0; i < 6; i++) _dm(i)]);
      direct.setArchivedCount('bob', 3);
      await trim(firstLength(directKey));
      direct.setArchivedCount('bob', 2);
      expect(direct.archivedCount('bob'), 2);

      await trim(firstLength(directKey));

      expect(direct.archivedCount('bob'), 1);
    },
  );

  for (final switchRadio in [false, true]) {
    test(
      'a save queued behind a trim sees it, radio switch: $switchRadio',
      () async {
        await direct.saveMessages('bob', [for (var i = 0; i < 6; i++) _dm(i)]);
        direct.setArchivedCount('bob', 3);
        final gate = history.gate = Completer<void>();
        final paused = history.paused = Completer<void>();
        final first = direct.saveMessages('bob', [
          for (var i = 3; i <= 6; i++) _dm(i),
        ]);
        await paused.future;
        history.limit = history.size - 1;
        history.target = history.size - firstLength(directKey);
        final trimming = HistoryArchive.trimOldest(history);
        history.limit = 1 << 30;
        await pumpEventQueue();
        final second = direct.saveMessages('bob', [
          for (var i = 3; i <= 7; i++) _dm(i),
        ]);

        if (switchRadio) direct.forgetArchive();
        gate.complete();
        await Future.wait([first, trimming, second]);

        expect(history.texts(directKey), [for (var i = 1; i <= 7; i++) 'm$i']);
      },
    );
  }
}
