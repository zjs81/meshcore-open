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
    final store = McoimgMessageStore(selfNameProvider: () => 'Zach');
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
      version: entry.version,
      body: Uint8List.fromList(entry.payload.sublist(1)),
    );
    expect(result, isA<McoimgRasterResult>());
  });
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
