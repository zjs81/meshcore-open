import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v3_codec.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_model.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_editor_document.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_encoding_candidate.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_incoming.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_message_store.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_optimizer.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_send_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/storage/history_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';

Uint8List get _coffeeBody => MCOImageV3Codec.bodyFromText(_coffeeV3);

class _CapturingConnector extends MeshCoreConnector {
  final List<Uint8List> sent = [];
  Object? failWith;
  int pendingRowsAtSend = 0;
  McoimgMessageStore? store;

  @override
  String? get selfName => 'Zach';

  @override
  bool get isConnected => true;

  @override
  bool get supportsChannelData => true;

  @override
  Future<bool> sendMcoimgChannelData({
    required int channelIndex,
    required Uint8List payload,
  }) async {
    pendingRowsAtSend = store == null
        ? 0
        : store!
              .entriesForChannel(_testChannel.storageId)
              .where((m) => m.status == McoimgMessageStatus.pending)
              .length;
    if (failWith != null) throw failWith!;
    sent.add(payload);
    return true;
  }
}

final Channel _testChannel = Channel(
  index: 1,
  name: 'Test',
  psk: Uint8List.fromList(List<int>.generate(16, (i) => i + 1)),
);

McoimgIncomingChannelData _incoming({String? channelId = 'chan-1'}) {
  final payload = encodeMcoimgAppPayload(
    senderName: 'Ann',
    version: McoimgVersion.v3,
    body: _coffeeBody,
  );
  return McoimgIncomingChannelData(
    channelIndex: 0,
    channelId: channelId,
    snrRaw: 40,
    senderName: 'Ann',
    envelope: decodeMcoimgEnvelope(payload)!,
    receivedAt: DateTime(2026, 1, 1),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _InMemoryHistoryStore history;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    history = _InMemoryHistoryStore();
    HistoryStore.use(history);
  });

  tearDown(HistoryStore.reset);

  group('binary send', () {
    test(
      'a repeat send never reuses a recent nonce and gets its own row',
      () async {
        final connector = _CapturingConnector();
        addTearDown(connector.dispose);
        final store = McoimgMessageStore();
        connector.store = store;
        // Every draw would give nonce 10 first; the second send must move on.
        final service = McoimgSendService(
          connector: connector,
          store: store,
          random: _FixedThenRandom([9, 9, 9, 50]),
        );
        final body = McoimgCodecService.withNonce(_coffeeBody, 5);
        for (var i = 0; i < 2; i++) {
          await service.sendBinaryChannelBody(
            version: McoimgVersion.v3,
            body: body,
            channel: _testChannel,
          );
        }
        final nonces = [
          for (final wire in connector.sent)
            decodeMcoimgEnvelope(wire)!.body[0],
        ];
        expect(nonces, [10, 51]);
        final rows = store.entriesForChannel(_testChannel.storageId);
        expect(rows, hasLength(2));
        expect(rows.every((r) => r.status == McoimgMessageStatus.sent), isTrue);
      },
    );

    test('identical outgoing bytes still get their own row', () {
      final store = McoimgMessageStore();
      final payload = Uint8List.fromList([0x13, 7, 1, 2, 3]);
      for (var i = 0; i < 2; i++) {
        expect(
          store.addOutgoing(
            channelId: 'chan-1',
            channelIndex: 0,
            senderName: 'Zach',
            payload: payload,
            version: McoimgVersion.v3,
          ),
          isNotNull,
        );
      }
      expect(store.entriesForChannel('chan-1'), hasLength(2));
      // A repeater echo of those bytes is still dropped.
      expect(
        store.hasRecentImage(channelId: 'chan-1', payload: payload),
        isTrue,
      );
    });

    test('puts the sender name on the wire so receivers can decode it', () {
      final connector = _CapturingConnector();
      addTearDown(connector.dispose);
      final store = McoimgMessageStore();
      final candidate = const McoimgCodecService().binaryCandidate(
        version: McoimgVersion.v3,
        body: _coffeeBody,
        senderName: 'Zach',
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      final channel = Channel(
        index: 1,
        name: 'Test',
        psk: Uint8List.fromList(List<int>.generate(16, (i) => i + 1)),
      );
      return McoimgSendService(
        connector: connector,
        store: store,
      ).sendBinaryChannel(candidate: candidate, channel: channel).then((_) {
        final wire = connector.sent.single;
        final envelope = decodeMcoimgEnvelope(wire)!;
        expect(envelope.senderName, 'Zach');
        expect(envelope.dispatch, McoimgChannelDispatch.imageV3);
        // Same image, fresh nonce.
        expect(envelope.body.sublist(1), _coffeeBody.sublist(1));
        expect(wire.length, candidate.onTransportSize);
        // The chat keeps `subtypeVersion | body`, as for received images.
        final row = store.entriesForChannel(channel.storageId).single;
        expect(row.payload, [0x13, ...envelope.body]);
        expect(row.status, McoimgMessageStatus.sent);
      });
    });
  });

  group('binary send status', () {
    test('records a pending row first and marks it failed on error', () async {
      final store = McoimgMessageStore();
      final connector = _CapturingConnector()
        ..store = store
        ..failWith = Exception('Command failed with error code 3');
      addTearDown(connector.dispose);
      await expectLater(
        McoimgSendService(
          connector: connector,
          store: store,
        ).sendBinaryChannelBody(
          version: McoimgVersion.v3,
          body: _coffeeBody,
          channel: _testChannel,
        ),
        throwsException,
      );
      expect(connector.pendingRowsAtSend, 1);
      final row = store.entriesForChannel(_testChannel.storageId).single;
      expect(row.status, McoimgMessageStatus.failed);
    });

    test('a retry resends the stored image with a fresh nonce', () async {
      final store = McoimgMessageStore();
      final connector = _CapturingConnector()..store = store;
      addTearDown(connector.dispose);
      final stored = Uint8List.fromList([0x13, ..._coffeeBody]);
      final service = McoimgSendService(
        connector: connector,
        store: store,
        random: math.Random(3),
      );
      await service.sendBinaryChannelBody(
        version: McoimgVersion.v3,
        body: Uint8List.sublistView(stored, 1),
        channel: _testChannel,
      );
      await service.sendBinaryChannelBody(
        version: McoimgVersion.v3,
        body: Uint8List.sublistView(stored, 1),
        channel: _testChannel,
      );
      final bodies = [
        for (final wire in connector.sent) decodeMcoimgEnvelope(wire)!.body,
      ];
      expect(bodies[0].sublist(1), bodies[1].sublist(1));
      expect(bodies[0][0], isNot(bodies[1][0]));
      expect(store.entriesForChannel(_testChannel.storageId), hasLength(2));
    });
  });

  group('message store', () {
    test(
      'an image arriving before the chat opens keeps saved history',
      () async {
        String scope() => 'abcdef0123';
        final first = McoimgMessageStore(scopeProvider: scope);
        first.addOutgoing(
          channelId: 'chan-1',
          channelIndex: 0,
          senderName: 'Zach',
          payload: Uint8List.fromList([0x13, 1, 2, 3]),
          version: McoimgVersion.v3,
        );
        await first.ensureChannelLoaded('chan-1');
        await pumpEventQueue();

        // A restart: the new store has not loaded chan-1 when an image lands.
        final second = McoimgMessageStore(scopeProvider: scope);
        expect(second.addIncoming(_incoming()), isNotNull);
        await second.ensureChannelLoaded('chan-1');
        await pumpEventQueue();

        expect(second.entriesForChannel('chan-1'), hasLength(2));
        final saved = jsonDecode(
          history.values['mcoimg_messages_abcdef0123_chan-1']!,
        );
        expect(saved, hasLength(2));
      },
    );

    test('keeps each radio separate and clears a deleted channel', () async {
      var scope = 'aaaaaaaaaa';
      final store = McoimgMessageStore(scopeProvider: () => scope);
      store.addIncoming(_incoming());
      await pumpEventQueue();
      expect(history.values.keys, ['mcoimg_messages_aaaaaaaaaa_chan-1']);
      expect(
        HistoryStore.isHistoryKey('mcoimg_messages_aaaaaaaaaa_chan-1'),
        isTrue,
      );

      scope = 'bbbbbbbbbb';
      expect(store.entriesForChannel('chan-1'), isEmpty);

      scope = 'aaaaaaaaaa';
      await store.clearChannel('chan-1');
      expect(store.entriesForChannel('chan-1'), isEmpty);
      expect(history.values, isEmpty);
    });

    test('drops an image whose slot has no channel', () {
      final store = McoimgMessageStore();
      expect(store.addIncoming(_incoming(channelId: null)), isNull);
    });
  });

  group('import optimizer', () {
    const optimizer = McoimgOptimizer();

    img.Image solid(int alpha) {
      final image = img.Image(width: 8, height: 8, numChannels: 4);
      for (var y = 0; y < 8; y++) {
        for (var x = 0; x < 8; x++) {
          // Left half white, right half the given alpha.
          image.setPixelRgba(x, y, 255, 255, 255, x < 4 ? 255 : alpha);
        }
      }
      return image;
    }

    const settings = McoimgImportSettings(
      width: 8,
      height: 8,
      profile: PaletteProfile.master16,
    );

    test('an opaque picture gets no transparent color', () {
      final document = optimizer.rasterize(solid(255), settings);
      expect(document.transparentColor, isNull);
    });

    test('opaque pixels never use the transparent color', () {
      final document = optimizer.rasterize(solid(0), settings);
      final transparent = document.transparentColor;
      expect(transparent, isNotNull);
      for (var y = 0; y < 8; y++) {
        for (var x = 0; x < 4; x++) {
          expect(document.pixelAt(x, y), isNot(transparent));
        }
        for (var x = 4; x < 8; x++) {
          expect(document.pixelAt(x, y), transparent);
        }
      }
    });

    img.Image gradient() {
      final image = img.Image(width: 16, height: 16, numChannels: 4);
      for (var y = 0; y < 16; y++) {
        for (var x = 0; x < 16; x++) {
          image.setPixelRgba(x, y, x * 16, y * 16, 100, 255);
        }
      }
      return image;
    }

    McoimgOptimizationResult run(McoimgImportSettings requested) =>
        optimizer.optimize(
          source: gradient(),
          requested: requested,
          transport: McoimgTransportKind.channelText,
          senderName: 'Zach',
          textBudgetBytes: 4000,
          compressionLevel: mcoImageCompressionLevelNormal,
        );

    test('keeps the chosen palette when it fits', () {
      final result = run(
        const McoimgImportSettings(
          width: 16,
          height: 16,
          profile: PaletteProfile.mono,
        ),
      );
      expect(result.document.profile, PaletteProfile.mono);
      expect(result.document.width, 16);
    });

    test('dither changes the result', () {
      const base = McoimgImportSettings(
        width: 16,
        height: 16,
        profile: PaletteProfile.master4,
      );
      final plain = run(base).document.rasterPixels;
      final dithered = run(base.copyWith(dither: true)).document.rasterPixels;
      expect(dithered, isNot(plain));
    });
  });

  group('editor document palette', () {
    McoimgEditorDocument blank() => McoimgEditorDocument.blank(
      width: 16,
      height: 16,
      profile: PaletteProfile.master16,
      backgroundPixel: MCOImagePalette.whiteIndexFor(PaletteProfile.master16),
    );

    test('a new ink color is added instead of falling back', () {
      final black = MCOImagePalette.blackIndexFor(PaletteProfile.master16);
      final document = blank().withPaletteColor(black);
      final index = document.paletteIndexOf(black);
      expect(index, greaterThanOrEqualTo(0));
      expect(document.palette[index], black);
    });

    test('figure palette indexes survive later raster edits', () {
      final black = MCOImagePalette.blackIndexFor(PaletteProfile.master16);
      var document = blank().withPaletteColor(black);
      final index = document.paletteIndexOf(black);
      document = document.copyWith(
        figures: [
          MCOImageV4Line(
            start: const MCOImageV4Point(0, 0),
            end: const MCOImageV4Point(15, 15),
            style: MCOImageV4Style(strokeColor: index),
          ),
        ],
      );
      // Paint every other profile color into the raster.
      for (var color = 0; color < 16; color++) {
        document = document.setPixel(color, 0, color);
      }
      expect(document.palette[index], black);

      final body = const McoimgCodecService().encodeV4Body(
        document.toV4Document(),
      );
      final decoded = const McoimgCodecService().decodeBody(
        version: McoimgVersion.v4,
        body: body,
      );
      expect(decoded.isRenderable, isTrue);
    });
  });

  group('send preview order', () {
    test('prefers the candidate that keeps vector content', () {
      const codec = McoimgCodecService();
      final document = McoimgEditorDocument.blank(
        width: 16,
        height: 16,
        profile: PaletteProfile.master16,
        backgroundPixel: MCOImagePalette.whiteIndexFor(PaletteProfile.master16),
      ).withPaletteColor(0);
      final withText = document.copyWith(
        figures: [
          MCOImageV4Line(
            start: const MCOImageV4Point(0, 0),
            end: const MCOImageV4Point(15, 15),
            style: MCOImageV4Style(strokeColor: document.paletteIndexOf(0)),
          ),
        ],
      );
      final candidates = codec.candidatesForDocument(
        document: withText,
        sendContext: const McoimgSendContext(
          transport: McoimgTransportKind.channelText,
          connected: true,
          senderName: 'Zach',
          textBudgetBytes: 4000,
        ),
      )..sort(compareMcoimgCandidates);
      expect(candidates.first.version, McoimgVersion.v4);
      expect(candidates.first.equivalent, isTrue);
    });
  });
}

class _InMemoryHistoryStore extends HistoryStore {
  final Map<String, String> values = {};

  @override
  Future<String?> getString(String key) async => values[key];

  @override
  Future<bool> setString(String key, String value) async {
    values[key] = value;
    return true;
  }

  @override
  Future<bool> remove(String key) async {
    values.remove(key);
    return true;
  }

  @override
  Future<Set<String>> getKeys() async => values.keys.toSet();

  @override
  Future<int> entryCount(String key) async => 0;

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

/// Returns [values] in order, then repeats the last one.
class _FixedThenRandom implements math.Random {
  _FixedThenRandom(this.values);

  final List<int> values;
  int _index = 0;

  @override
  int nextInt(int max) {
    final value = values[math.min(_index, values.length - 1)];
    _index++;
    return value % max;
  }

  @override
  bool nextBool() => false;

  @override
  double nextDouble() => 0;
}
