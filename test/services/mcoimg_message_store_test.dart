import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v3_codec.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_incoming.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_message_store.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/storage/history_store.dart';

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';

McoimgIncomingChannelData _incoming() {
  final payload = encodeMcoimgAppPayload(
    senderName: 'Zach',
    version: McoimgVersion.v3,
    body: MCOImageV3Codec.bodyFromText(_coffeeV3),
  );
  return McoimgIncomingChannelData(
    channelIndex: 0,
    channelId: 'chan-1',
    snrRaw: 40,
    senderName: 'Zach',
    envelope: decodeMcoimgEnvelope(payload)!,
    receivedAt: DateTime(2026, 1, 1),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    HistoryStore.use(_InMemoryHistoryStore());
  });

  test('stores and deduplicates an incoming image within the window', () {
    final store = McoimgMessageStore();
    final first = store.addIncoming(_incoming());
    expect(first, isNotNull);
    expect(store.entriesForChannel('chan-1'), hasLength(1));
    // A repeater echo of the same packet within the window is dropped.
    final echo = store.addIncoming(_incoming());
    expect(echo, isNull);
    expect(store.entriesForChannel('chan-1'), hasLength(1));
  });

  test('a locally sent image suppresses the matching echo', () {
    final store = McoimgMessageStore();
    final data = _incoming();
    final payload = Uint8List.fromList([
      (mcoimgImageSubtype << 4) | 3,
      ...data.envelope.body,
    ]);
    store.addOutgoing(
      channelId: 'chan-1',
      channelIndex: 0,
      senderName: 'Zach',
      payload: payload,
      version: McoimgVersion.v3,
    );
    expect(store.entriesForChannel('chan-1'), hasLength(1));
    final echo = store.addIncoming(data);
    expect(echo, isNull);
    expect(store.entriesForChannel('chan-1'), hasLength(1));
  });

  test('decoded payload is renderable', () {
    final store = McoimgMessageStore();
    store.addIncoming(_incoming());
    final entry = store.entriesForChannel('chan-1').single;
    final result = const McoimgCodecService().decodeBody(
      version: entry.version!,
      body: Uint8List.fromList(entry.payload.sublist(1)),
    );
    expect(result, isA<McoimgRasterResult>());
  });

  McoimgIncomingChannelData rawIncoming(
    int subtypeVersion,
    List<int> body, {
    int? pathLenByte,
  }) {
    final payload = Uint8List.fromList([
      3,
      ...'Ann'.codeUnits,
      subtypeVersion,
      ...body,
    ]);
    return McoimgIncomingChannelData(
      channelIndex: 0,
      channelId: 'chan-1',
      snrRaw: -8,
      pathLenByte: pathLenByte,
      senderName: 'Ann',
      envelope: decodeMcoimgEnvelope(payload)!,
      receivedAt: DateTime(2026, 1, 1),
    );
  }

  test('an unknown image version is kept and shown as unsupported', () {
    final store = McoimgMessageStore();
    final stored = store.addIncoming(rawIncoming(0x19, [1, 2, 3]));
    expect(stored, isNotNull);
    expect(stored!.formatVersion, 9);
    expect(stored.version, isNull);
    expect(stored.senderName, 'Ann');
    expect(
      decodeMcoimgStoredPayload(stored.payload),
      isA<McoimgUnsupportedResult>(),
    );
  });

  test('a malformed v3 body is dropped', () {
    final store = McoimgMessageStore();
    expect(store.addIncoming(rawIncoming(0x13, [0xFF, 0x00, 0x7A])), isNull);
    expect(store.entriesForChannel('chan-1'), isEmpty);
  });

  test('hop metadata is stored and survives a reload', () async {
    final first = McoimgMessageStore();
    final data = _incoming();
    final withPath = McoimgIncomingChannelData(
      channelIndex: data.channelIndex,
      channelId: data.channelId,
      snrRaw: data.snrRaw,
      pathLenByte: 0x43,
      senderName: data.senderName,
      envelope: data.envelope,
      receivedAt: data.receivedAt,
    );
    final stored = first.addIncoming(withPath)!;
    expect(stored.pathLenByte, 0x43);
    expect(stored.hopCount, 3);
    await Future<void>.delayed(const Duration(milliseconds: 10));

    final second = McoimgMessageStore();
    await second.ensureChannelLoaded('chan-1');
    final loaded = second.entriesForChannel('chan-1').single;
    expect(loaded.pathLenByte, 0x43);
    expect(loaded.snrRaw, 40);
    expect(loaded.version, McoimgVersion.v3);
  });

  test('a direct-path image has no hop count', () {
    final store = McoimgMessageStore();
    final stored = store.addIncoming(
      rawIncoming(
        0x13,
        MCOImageV3Codec.bodyFromText(_coffeeV3),
        pathLenByte: 0xFF,
      ),
    )!;
    expect(stored.hopCount, isNull);
  });

  test('rows saved by the previous format still load', () async {
    final body = MCOImageV3Codec.bodyFromText(_coffeeV3);
    await HistoryStore.instance.setString(
      '${McoimgMessageStore.keyPrefix}_chan-1',
      jsonEncode([
        {
          'channelId': 'chan-1',
          'channelIndex': 0,
          'senderName': 'Old',
          'isOutgoing': false,
          'timestamp': 1000,
          'receivedAt': 1000,
          'payload': base64Encode([0x13, ...body]),
          'version': 3,
          'snr': 12,
          'status': 'received',
        },
      ]),
    );
    final store = McoimgMessageStore();
    await store.ensureChannelLoaded('chan-1');
    final loaded = store.entriesForChannel('chan-1').single;
    expect(loaded.senderName, 'Old');
    expect(loaded.version, McoimgVersion.v3);
    expect(loaded.pathLenByte, isNull);
  });

  test('outgoing status changes persist, and an interrupted send loads as '
      'failed', () async {
    final first = McoimgMessageStore();
    final body = MCOImageV3Codec.bodyFromText(_coffeeV3);
    final pending = first.addOutgoing(
      channelId: 'chan-1',
      channelIndex: 0,
      senderName: 'Me',
      payload: Uint8List.fromList([0x13, ...body]),
      version: McoimgVersion.v3,
    )!;
    expect(pending.status, McoimgMessageStatus.pending);
    final revision = first.revision;
    first.markOutgoingStatus(pending.rowId, McoimgMessageStatus.failed);
    expect(first.revision, greaterThan(revision));
    expect(
      first.entriesForChannel('chan-1').single.status,
      McoimgMessageStatus.failed,
    );
    await Future<void>.delayed(const Duration(milliseconds: 10));

    final second = McoimgMessageStore();
    await second.ensureChannelLoaded('chan-1');
    expect(
      second.entriesForChannel('chan-1').single.status,
      McoimgMessageStatus.failed,
    );

    // A pending row left behind by a crash is a failed send on reload.
    final third = McoimgMessageStore();
    third.addOutgoing(
      channelId: 'chan-2',
      channelIndex: 1,
      senderName: 'Me',
      payload: Uint8List.fromList([0x13, ...body]),
      version: McoimgVersion.v3,
    );
    await Future<void>.delayed(const Duration(milliseconds: 10));
    final fourth = McoimgMessageStore();
    await fourth.ensureChannelLoaded('chan-2');
    expect(
      fourth.entriesForChannel('chan-2').single.status,
      McoimgMessageStatus.failed,
    );
  });

  Map<String, Object?> savedRow({
    required int at,
    bool isOutgoing = true,
    String? id,
    String status = 'sent',
  }) => {
    'id': ?id,
    'channelId': 'chan-1',
    'channelIndex': 0,
    'senderName': 'Me',
    'isOutgoing': isOutgoing,
    'timestamp': at,
    'receivedAt': at,
    'payload': base64Encode([0x13, ...MCOImageV3Codec.bodyFromText(_coffeeV3)]),
    'version': 3,
    'status': status,
  };

  test('identical images sent at different times are separate rows', () async {
    await HistoryStore.instance.setString(
      '${McoimgMessageStore.keyPrefix}_chan-1',
      jsonEncode([
        savedRow(at: 1000, status: 'failed'),
        savedRow(at: 120000, status: 'failed'),
      ]),
    );
    final store = McoimgMessageStore();
    await store.ensureChannelLoaded('chan-1');
    final rows = store.entriesForChannel('chan-1');
    expect(rows, hasLength(2));
    expect(rows[0].contentHash, rows[1].contentHash);
    expect(rows[0].rowId, isNot(rows[1].rowId));

    store.markOutgoingStatus(rows[1].rowId, McoimgMessageStatus.sent);
    expect(store.entriesForChannel('chan-1').map((m) => m.status), [
      McoimgMessageStatus.failed,
      McoimgMessageStatus.sent,
    ]);

    // The same image sent again now is a third, distinct row.
    final again = store.addOutgoing(
      channelId: 'chan-1',
      channelIndex: 0,
      senderName: 'Me',
      payload: rows[0].payload,
      version: McoimgVersion.v3,
    )!;
    expect({rows[0].rowId, rows[1].rowId, again.rowId}, hasLength(3));

    store.remove(rows[0].rowId);
    expect(store.entriesForChannel('chan-1').map((m) => m.rowId), [
      rows[1].rowId,
      again.rowId,
    ]);
    await pumpEventQueue();

    // Ids are saved, so they survive a restart.
    final reloaded = McoimgMessageStore();
    await reloaded.ensureChannelLoaded('chan-1');
    expect(reloaded.entriesForChannel('chan-1').map((m) => m.rowId), [
      rows[1].rowId,
      again.rowId,
    ]);
  });

  test('an unreadable saved row is skipped, not the whole history', () async {
    final key = '${McoimgMessageStore.keyPrefix}_chan-1';
    await HistoryStore.instance.setString(
      key,
      jsonEncode([
        savedRow(at: 1000, id: 'a'),
        {'channelId': 'chan-1', 'payload': 5},
        'not a row',
        {...savedRow(at: 2000, id: 'bad'), 'payload': '%%%'},
        savedRow(at: 3000, id: 'b'),
      ]),
    );
    final store = McoimgMessageStore();
    await store.ensureChannelLoaded('chan-1');
    expect(store.entriesForChannel('chan-1').map((m) => m.rowId), ['a', 'b']);

    // The next save keeps the readable history.
    store.addIncoming(_incoming());
    await pumpEventQueue();
    final saved = jsonDecode((await HistoryStore.instance.getString(key))!);
    expect(saved, hasLength(3));
  });

  test('clearing one channel does not drop another channel\'s load', () async {
    final history = _GatedHistoryStore();
    HistoryStore.use(history);
    final keyB = '${McoimgMessageStore.keyPrefix}_chan-2';
    history.values[keyB] = jsonEncode([
      {...savedRow(at: 1000, id: 'b1'), 'channelId': 'chan-2'},
    ]);
    final store = McoimgMessageStore();
    final loadB = store.ensureChannelLoaded('chan-2');
    await store.clearChannel('chan-1');
    history.gate.complete();
    await loadB;
    expect(store.entriesForChannel('chan-2').map((m) => m.rowId), ['b1']);

    // A new image in B is saved beside its history, not over it.
    store.addIncoming(
      McoimgIncomingChannelData(
        channelIndex: 1,
        channelId: 'chan-2',
        snrRaw: 0,
        senderName: 'Zach',
        envelope: _incoming().envelope,
        receivedAt: DateTime(2026, 1, 2),
      ),
    );
    await pumpEventQueue();
    expect(jsonDecode(history.values[keyB]!), hasLength(2));
  });

  test('reload drops what is in memory and reads storage again', () async {
    final key = '${McoimgMessageStore.keyPrefix}_chan-1';
    final store = McoimgMessageStore();
    store.addIncoming(_incoming());
    await store.ensureChannelLoaded('chan-1');
    await pumpEventQueue();

    // A backup restore writes the history underneath the store.
    await HistoryStore.instance.setString(
      key,
      jsonEncode([savedRow(at: 1000, id: 'r1'), savedRow(at: 2000, id: 'r2')]),
    );
    var notified = false;
    store.addListener(() => notified = true);
    store.reload();
    expect(notified, isTrue);
    expect(store.entriesForChannel('chan-1'), isEmpty);
    await store.ensureChannelLoaded('chan-1');
    expect(store.entriesForChannel('chan-1').map((m) => m.rowId), ['r1', 'r2']);

    // The image seen before the restore is new again, and a save extends
    // the restored history instead of writing the old one back.
    expect(store.addIncoming(_incoming()), isNotNull);
    await pumpEventQueue();
    final saved = jsonDecode((await HistoryStore.instance.getString(key))!);
    expect([for (final row in saved) row['id']].take(2), ['r1', 'r2']);
    expect(saved, hasLength(3));
  });

  test('a save waiting on a read from before reload does not overwrite the '
      'restored history', () async {
    final history = _GatedHistoryStore();
    HistoryStore.use(history);
    final key = '${McoimgMessageStore.keyPrefix}_chan-1';
    final store = McoimgMessageStore();
    // The insert's save waits on the (gated) first read.
    store.addIncoming(_incoming());
    history.values[key] = jsonEncode([savedRow(at: 1000, id: 'r1')]);
    store.reload();
    store.addOutgoing(
      channelId: 'chan-1',
      channelIndex: 0,
      senderName: 'Me',
      payload: Uint8List.fromList([0x13, 1, 2, 3]),
      version: McoimgVersion.v3,
    );
    history.gate.complete();
    await pumpEventQueue();
    final saved = jsonDecode(history.values[key]!) as List;
    expect(saved.first['id'], 'r1');
    expect(saved, hasLength(2));
  });

  test('remove deletes a row', () {
    final store = McoimgMessageStore();
    final stored = store.addIncoming(_incoming())!;
    store.remove(stored.rowId);
    expect(store.entriesForChannel('chan-1'), isEmpty);
  });
}

/// Holds every read until [gate] completes.
class _GatedHistoryStore extends _InMemoryHistoryStore {
  final Completer<void> gate = Completer<void>();

  Map<String, String> get values => _values;

  @override
  Future<String?> getString(String key) async {
    await gate.future;
    return super.getString(key);
  }
}

class _InMemoryHistoryStore extends HistoryStore {
  final Map<String, String> _values = {};

  @override
  Future<String?> getString(String key) async => _values[key];

  @override
  Future<bool> setString(String key, String value) async {
    _values[key] = value;
    return true;
  }

  @override
  Future<bool> remove(String key) async {
    _values.remove(key);
    return true;
  }

  @override
  Future<Set<String>> getKeys() async => _values.keys.toSet();

  @override
  Future<int> entryCount(String key) async => 1;

  @override
  Future<List<String>> readEntries(
    String key, {
    int offset = 0,
    int? limit,
  }) async => const [];

  @override
  Future<int> replaceTail(
    String key,
    int preservedCount,
    List<String> entries, {
    int maxEntries = 1000,
  }) async => 0;
}
