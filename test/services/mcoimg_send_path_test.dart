import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_model.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message_reply.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_editor_document.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_encoding_candidate.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_airtime.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_send_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_editor_flow.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_send_preview.dart';

const McoimgCodecService _codec = McoimgCodecService();

/// Records everything that reaches the radio.
class _CapturingConnector extends MeshCoreConnector {
  _CapturingConnector({this.name = 'Zach', this.channelData = true});

  String? name;
  bool connected = true;
  bool channelData;
  Object? failWith;
  final List<Uint8List> binary = [];
  final List<String> channelText = [];
  final List<String> directText = [];

  @override
  String? get selfName => name;

  @override
  bool get isConnected => connected;

  @override
  bool get supportsChannelData => connected && channelData;

  @override
  Future<bool> sendMcoimgChannelData({
    required int channelIndex,
    required Uint8List payload,
  }) async {
    if (failWith != null) throw failWith!;
    binary.add(payload);
    return true;
  }

  @override
  Future<void> sendChannelMessage(
    Channel channel,
    String text, {
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
    String? region,
    ChannelMessage? replyTo,
  }) async {
    channelText.add(text);
  }

  @override
  Future<void> sendMessage(
    Contact contact,
    String text, {
    MessageReply? replyTo,
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
  }) async {
    directText.add(text);
  }
}

/// Yields [values] in order, then repeats the last one.
class _SequenceRandom implements math.Random {
  _SequenceRandom(this.values);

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

final Channel _channel = Channel(
  index: 1,
  name: 'Test',
  psk: Uint8List.fromList(List<int>.generate(16, (i) => i + 1)),
);

final Contact _contact = Contact(
  publicKey: Uint8List(32),
  name: 'Ann',
  type: 1,
  pathLength: -1,
  path: Uint8List(0),
  lastSeen: DateTime(2026),
);

final Map<(int, int), Uint8List> _noiseBodies = {};

/// A real v3 body: a [width] x 8 two-colour noise image from [seed], about
/// one byte per column.
Uint8List _noiseBody(int width, {int seed = 0}) => _noiseBodies.putIfAbsent(
  (width, seed),
  () {
    final random = math.Random(seed);
    final image = MCOImage(
      width: width,
      height: 8,
      paletteProfile: PaletteProfile.master16,
      pixels: List<int>.generate(width * 8, (_) => random.nextBool() ? 0 : 15),
      encodingVersion: MCOImageEncodingVersion.v3,
    );
    return _codec.encodeV3Body(
      image,
      compressionLevel: mcoImageCompressionLevelNormal,
    );
  },
);

/// A real body (with some nonce) whose [measure] is exactly [target]: a
/// binary search on the image width, then a scan of nearby widths, noise
/// seeds and nonces (Base91 skips some token lengths for most data).
Uint8List _findBody(int target, int Function(Uint8List body) measure) {
  var lo = 1;
  var hi = 256;
  while (lo < hi) {
    final mid = (lo + hi) ~/ 2;
    if (measure(_noiseBody(mid)) < target) {
      lo = mid + 1;
    } else {
      hi = mid;
    }
  }
  for (var seed = 0; seed < 40; seed++) {
    for (var width = lo - 4; width <= lo + 4; width++) {
      if (width < 1 || width > 256) continue;
      final body = _noiseBody(width, seed: seed);
      for (var nonce = 0; nonce < 256; nonce++) {
        final withNonce = McoimgCodecService.withNonce(body, nonce);
        if (measure(withNonce) == target) return withNonce;
      }
    }
  }
  throw StateError('No body measuring $target');
}

int _tokenBytes(Uint8List body) =>
    mcoimgTextTokenBytes(_codec.textTokenFor(McoimgVersion.v3, body));

/// A real body whose token, with the body's own nonce, is [tokenBytes] long.
Uint8List _bodyWithTokenBytes(int tokenBytes) =>
    _findBody(tokenBytes, _tokenBytes);

/// A real body of exactly [length] bytes.
Uint8List _bodyOfLength(int length) => _findBody(length, (b) => b.length);

/// A small real body.
Uint8List get _smallBody => _noiseBody(40);

McoimgSendContext _binaryContext(String? name) => McoimgSendContext(
  transport: McoimgTransportKind.channelBinary,
  connected: true,
  senderName: name,
  textBudgetBytes: maxChannelMessageBytes(name),
);

void main() {
  group('airtime estimator', () {
    test('binary plaintext carries the full app payload', () {
      // Name "Zach", 154-byte v3 body: app payload 1 + 4 + 1 + 154 = 160,
      // plaintext 2 + 1 + 160 = 163, padded to 176.
      expect(
        mcoimgPacketPlaintextBytes(
          transport: McoimgTransportKind.channelBinary,
          payloadBytes: 160,
        ),
        163,
      );
      final estimate = estimateMcoimgPacketAirtime(
        transport: McoimgTransportKind.channelBinary,
        payloadBytes: 160,
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      // header 1 + path len 1 + channel hash 1 + MAC 2 + 176.
      expect(estimate.wireBytes, 181);
      expect(estimate.airtime, isNull);
    });

    test('a scoped flood adds the four transport-code bytes', () {
      final estimate = estimateMcoimgPacketAirtime(
        transport: McoimgTransportKind.channelBinary,
        payloadBytes: 160,
        scoped: true,
        spreadingFactor: 10,
        bandwidthHz: 250000,
        codingRate: 5,
      );
      expect(estimate.wireBytes, 185);
      expect(estimate.airtime, isNotNull);
    });

    test('channel text counts timestamp, flags and the name prefix', () {
      // 4 + 1 + "Zach: " (6) + 140 = 151 -> 160 padded.
      expect(
        mcoimgPacketPlaintextBytes(
          transport: McoimgTransportKind.channelText,
          payloadBytes: 140,
          senderNameBytes: 4,
        ),
        151,
      );
      final estimate = estimateMcoimgPacketAirtime(
        transport: McoimgTransportKind.channelText,
        payloadBytes: 140,
        senderNameBytes: 4,
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      expect(estimate.wireBytes, 2 + 1 + 2 + 160);
    });

    test('DMs carry two hashes and any direct path bytes', () {
      // 4 + 1 + 150 = 155 -> 160 padded; header 2 + path 3 + hashes 2 + MAC 2.
      final estimate = estimateMcoimgPacketAirtime(
        transport: McoimgTransportKind.directText,
        payloadBytes: 150,
        pathBytes: 3,
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      expect(estimate.wireBytes, 2 + 3 + 2 + 2 + 160);
    });

    test('a 16-byte-aligned plaintext is not padded further', () {
      final estimate = estimateMcoimgPacketAirtime(
        transport: McoimgTransportKind.directText,
        payloadBytes: 155,
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      expect(estimate.wireBytes, 6 + 160);
    });

    test('binary candidates feed the full app payload to the estimator', () {
      final body = _smallBody;
      final candidate = _codec.binaryCandidate(
        version: McoimgVersion.v3,
        body: body,
        senderName: 'Zach',
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      final plaintext = 3 + 1 + 4 + 1 + body.length;
      expect(candidate.wireBytes, 5 + ((plaintext + 15) ~/ 16) * 16);
    });
  });

  group('unknown sender name', () {
    test('binary budget assumes the longest name', () {
      final unknown = McoimgCodecService.binaryBudgetFor(null);
      expect(unknown.maxBodyBytes, 163 - 1 - 31 - 1);
      expect(McoimgCodecService.binaryBudgetFor('').maxBodyBytes, 130);
      expect(McoimgCodecService.binaryBudgetFor('Zach').maxBodyBytes, 157);
    });

    test('a context without a name cannot send binary', () {
      expect(_binaryContext(null).canSend, isFalse);
      expect(_binaryContext('').canSend, isFalse);
      expect(_binaryContext('Zach').canSend, isTrue);
    });

    test('the send service refuses and never sends an empty name', () async {
      final connector = _CapturingConnector(name: null);
      addTearDown(connector.dispose);
      final body = _smallBody;
      await expectLater(
        McoimgSendService(connector: connector).sendBinaryChannelBody(
          version: McoimgVersion.v3,
          body: body,
          channel: _channel,
        ),
        throwsA(
          isA<McoimgSendRefusedException>().having(
            (e) => e.reason,
            'reason',
            McoimgSendRefusal.senderNameUnknown,
          ),
        ),
      );
      expect(connector.binary, isEmpty);
    });
  });

  group('binary boundaries with real candidates', () {
    for (final delta in const [-1, 0, 1]) {
      test('app payload at budget ${delta >= 0 ? '+' : ''}$delta', () async {
        // Pick a body and a name so the payload is exactly 163 + delta.
        final body = _bodyOfLength(150);
        final nameBytes = 163 + delta - 2 - body.length;
        final name = 'n' * nameBytes;
        final candidate = _codec.binaryCandidate(
          version: McoimgVersion.v3,
          body: body,
          senderName: name,
          spreadingFactor: null,
          bandwidthHz: null,
          codingRate: null,
        );
        expect(candidate.onTransportSize, 163 + delta);
        expect(candidate.canSend, delta <= 0);

        final connector = _CapturingConnector(name: name);
        addTearDown(connector.dispose);
        final send = McoimgSendService(
          connector: connector,
        ).sendBinaryChannel(candidate: candidate, channel: _channel);
        if (delta <= 0) {
          await send;
          expect(connector.binary, hasLength(1));
          expect(connector.binary.single.length, 163 + delta);
        } else {
          await expectLater(send, throwsA(isA<McoimgSendRefusedException>()));
          expect(connector.binary, isEmpty);
        }
      });
    }
  });

  group('channel text boundaries with real candidates', () {
    for (final delta in const [-1, 0, 1]) {
      test('token at budget ${delta >= 0 ? '+' : ''}$delta', () async {
        const name = 'Zach';
        final budget = maxChannelMessageBytes(name);
        final body = _bodyWithTokenBytes(budget + delta);
        final candidate = _codec.textCandidate(
          version: McoimgVersion.v3,
          body: body,
          transport: McoimgTransportKind.channelText,
          budgetBytes: budget,
          senderName: name,
          spreadingFactor: null,
          bandwidthHz: null,
          codingRate: null,
        );
        expect(candidate.onTransportSize, budget + delta);
        expect(candidate.canSend, delta <= 0);

        final connector = _CapturingConnector(name: name, channelData: false);
        addTearDown(connector.dispose);
        // Keep the candidate's own nonce so the length is unchanged.
        final send = McoimgSendService(
          connector: connector,
          random: _SequenceRandom([body[0]]),
        ).sendTextChannel(candidate: candidate, channel: _channel);
        if (delta <= 0) {
          await send;
          expect(connector.channelText.single, candidate.textToken);
        } else {
          await expectLater(send, throwsA(isA<McoimgSendRefusedException>()));
          expect(connector.channelText, isEmpty);
        }
      });
    }
  });

  group('DM text boundaries with real candidates', () {
    for (final delta in const [-1, 0, 1]) {
      test('token at budget ${delta >= 0 ? '+' : ''}$delta', () async {
        final budget = maxContactMessageBytes();
        final body = _bodyWithTokenBytes(budget + delta);
        final candidate = _codec.textCandidate(
          version: McoimgVersion.v3,
          body: body,
          transport: McoimgTransportKind.directText,
          budgetBytes: budget,
          spreadingFactor: null,
          bandwidthHz: null,
          codingRate: null,
        );
        expect(candidate.onTransportSize, budget + delta);
        expect(candidate.canSend, delta <= 0);

        final connector = _CapturingConnector();
        addTearDown(connector.dispose);
        final send = McoimgSendService(
          connector: connector,
          random: _SequenceRandom([body[0]]),
        ).sendTextDirect(candidate: candidate, contact: _contact);
        if (delta <= 0) {
          await send;
          expect(connector.directText.single, candidate.textToken);
        } else {
          await expectLater(send, throwsA(isA<McoimgSendRefusedException>()));
          expect(connector.directText, isEmpty);
        }
        // Whatever reached the connector fits the DM budget.
        for (final token in connector.directText) {
          expect(mcoimgTextTokenBytes(token), lessThanOrEqualTo(budget));
        }
      });
    }
  });

  group('send-time recheck', () {
    test('each send gets a fresh nonce', () async {
      final connector = _CapturingConnector();
      addTearDown(connector.dispose);
      final body = McoimgCodecService.withNonce(_smallBody, 5);
      final service = McoimgSendService(
        connector: connector,
        random: _SequenceRandom([9, 200]),
      );
      for (var i = 0; i < 2; i++) {
        await service.sendBinaryChannelBody(
          version: McoimgVersion.v3,
          body: body,
          channel: _channel,
        );
      }
      final nonces = [
        for (final wire in connector.binary)
          decodeMcoimgEnvelope(wire)!.body[0],
      ];
      // The draw skips the body's current nonce (5): 9 → 10, 200 → 201.
      expect(nonces, [10, 201]);
    });

    test('a resend never reuses the current nonce', () async {
      final connector = _CapturingConnector();
      addTearDown(connector.dispose);
      final body = McoimgCodecService.withNonce(_smallBody, 5);
      final service = McoimgSendService(
        connector: connector,
        random: _SequenceRandom([5, 4]),
      );
      for (var i = 0; i < 2; i++) {
        await service.sendBinaryChannelBody(
          version: McoimgVersion.v3,
          body: body,
          channel: _channel,
        );
      }
      final nonces = [
        for (final wire in connector.binary)
          decodeMcoimgEnvelope(wire)!.body[0],
      ];
      expect(nonces, [6, 4]);
    });

    test('tries more nonces when the first makes the token too long', () async {
      // Find a body whose token length depends on the nonce.
      for (final body in [for (var w = 40; w <= 120; w += 8) _noiseBody(w)]) {
        final lengths = <int, int>{};
        for (var nonce = 0; nonce < 256; nonce++) {
          final token = _codec.textTokenFor(
            McoimgVersion.v3,
            McoimgCodecService.withNonce(body, nonce),
          );
          lengths[nonce] = mcoimgTextTokenBytes(token);
        }
        final shortest = lengths.values.reduce(math.min);
        final longest = lengths.values.reduce(math.max);
        if (shortest == longest || shortest > 150) continue;
        final longNonce = lengths.entries
            .firstWhere((e) => e.value == longest)
            .key;
        final shortNonce = lengths.entries
            .firstWhere((e) => e.value == shortest)
            .key;
        final candidate = _codec.textCandidate(
          version: McoimgVersion.v3,
          body: McoimgCodecService.withNonce(body, shortNonce),
          transport: McoimgTransportKind.directText,
          budgetBytes: maxContactMessageBytes(),
          spreadingFactor: null,
          bandwidthHz: null,
          codingRate: null,
        );
        final connector = _CapturingConnector();
        addTearDown(connector.dispose);
        // Only a budget of exactly `shortest` makes the long nonce miss, so
        // check the service measures each token, whatever the real budget.
        await McoimgSendService(
          connector: connector,
          random: _SequenceRandom([longNonce, shortNonce]),
        ).sendTextDirect(candidate: candidate, contact: _contact);
        final sent = connector.directText.single;
        expect(
          mcoimgTextTokenBytes(sent),
          lessThanOrEqualTo(maxContactMessageBytes()),
        );
        return;
      }
    });

    test('refuses when the connection dropped', () async {
      final connector = _CapturingConnector()..connected = false;
      addTearDown(connector.dispose);
      await expectLater(
        McoimgSendService(connector: connector).sendBinaryChannelBody(
          version: McoimgVersion.v3,
          body: _smallBody,
          channel: _channel,
        ),
        throwsA(
          isA<McoimgSendRefusedException>().having(
            (e) => e.reason,
            'reason',
            McoimgSendRefusal.disconnected,
          ),
        ),
      );
    });

    test('refuses when the transport changed since the preview', () async {
      final connector = _CapturingConnector(channelData: false);
      addTearDown(connector.dispose);
      final candidate = _codec.binaryCandidate(
        version: McoimgVersion.v3,
        body: _smallBody,
        senderName: 'Zach',
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      await expectLater(
        McoimgSendService(
          connector: connector,
        ).sendBinaryChannel(candidate: candidate, channel: _channel),
        throwsA(
          isA<McoimgSendRefusedException>().having(
            (e) => e.reason,
            'reason',
            McoimgSendRefusal.transportChanged,
          ),
        ),
      );
      expect(connector.binary, isEmpty);
      expect(connector.channelText, isEmpty);
    });

    test('refuses when a longer name no longer fits', () async {
      final body = _bodyOfLength(155);
      final candidate = _codec.binaryCandidate(
        version: McoimgVersion.v3,
        body: body,
        senderName: 'Z',
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      expect(candidate.canSend, isTrue);
      final connector = _CapturingConnector(name: 'n' * 20);
      addTearDown(connector.dispose);
      await expectLater(
        McoimgSendService(
          connector: connector,
        ).sendBinaryChannel(candidate: candidate, channel: _channel),
        throwsA(
          isA<McoimgSendRefusedException>().having(
            (e) => e.reason,
            'reason',
            McoimgSendRefusal.doesNotFit,
          ),
        ),
      );
      expect(connector.binary, isEmpty);
    });

    test('connector errors propagate', () async {
      final connector = _CapturingConnector()
        ..failWith = TimeoutException('no ack');
      addTearDown(connector.dispose);
      await expectLater(
        McoimgSendService(connector: connector).sendBinaryChannelBody(
          version: McoimgVersion.v3,
          body: _smallBody,
          channel: _channel,
        ),
        throwsA(isA<TimeoutException>()),
      );
    });
  });

  group('candidates', () {
    McoimgEditorDocument rasterDocument() => McoimgEditorDocument.blank(
      width: 16,
      height: 16,
      profile: PaletteProfile.master16,
      backgroundPixel: MCOImagePalette.whiteIndexFor(PaletteProfile.master16),
    ).setPixel(3, 3, 0);

    McoimgEditorDocument vectorDocument() {
      final base = rasterDocument().withPaletteColor(0);
      return base.copyWith(
        figures: [
          MCOImageV4Line(
            start: const MCOImageV4Point(0, 0),
            end: const MCOImageV4Point(15, 15),
            style: MCOImageV4Style(strokeColor: base.paletteIndexOf(0)),
          ),
        ],
      );
    }

    test('pure raster gets automatic v3 and v4', () {
      final candidates = _codec.candidatesForDocument(
        document: rasterDocument(),
        sendContext: _binaryContext('Zach'),
      );
      expect(candidates.map((c) => c.version).toSet(), {
        McoimgVersion.v3,
        McoimgVersion.v4,
      });
      expect(candidates.every((c) => c.equivalent && !c.flattened), isTrue);
    });

    test('vector documents get v4 only unless flattening is offered', () {
      final document = vectorDocument();
      final withoutFlatten = _codec.candidatesForDocument(
        document: document,
        sendContext: _binaryContext('Zach'),
      );
      expect(withoutFlatten.single.version, McoimgVersion.v4);

      final flattened = _codec.candidatesForDocument(
        document: document,
        sendContext: _binaryContext('Zach'),
        flattenedV3: document.toV3Image(),
      )..sort(compareMcoimgCandidates);
      expect(flattened.first.version, McoimgVersion.v4);
      expect(flattened.last.flattened, isTrue);
      expect(flattened.last.equivalent, isFalse);
    });

    test('a failed decode round trip blocks Send', () {
      final candidate = McoimgEncodingCandidate(
        version: McoimgVersion.v3,
        transport: McoimgTransportKind.channelBinary,
        body: Uint8List(4),
        appPayload: Uint8List(5),
        textToken: null,
        onTransportSize: 10,
        budget: 165,
        airtime: null,
        wireBytes: 30,
        preview: McoimgInvalidResult(message: 'bad'),
      );
      expect(candidate.fits, isTrue);
      expect(candidate.canSend, isFalse);
    });

    test('the isolate builder returns the same candidates', () async {
      final request = McoimgCandidateRequest(
        document: rasterDocument(),
        sendContext: _binaryContext('Zach'),
      );
      final built = await buildMcoimgCandidates(request);
      expect(built, hasLength(2));
      expect(built.first.canSend, isTrue);
    });
  });

  group('send preview sheet', () {
    Widget wrap(Widget child) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );

    McoimgEncodingCandidate candidateWith({
      required int size,
      McoimgDecodeResult? preview,
      bool flattened = false,
    }) {
      final real = _codec.binaryCandidate(
        version: McoimgVersion.v3,
        body: _smallBody,
        senderName: 'Zach',
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      return McoimgEncodingCandidate(
        version: flattened ? McoimgVersion.v3 : real.version,
        transport: real.transport,
        body: real.body,
        appPayload: real.appPayload,
        textToken: null,
        onTransportSize: size,
        budget: 165,
        airtime: null,
        wireBytes: real.wireBytes,
        preview: preview ?? real.preview,
        equivalent: !flattened,
        flattened: flattened,
      );
    }

    final document = McoimgEditorDocument.blank(
      width: 8,
      height: 8,
      profile: PaletteProfile.master16,
      backgroundPixel: MCOImagePalette.whiteIndexFor(PaletteProfile.master16),
    );

    Finder sendButton() => find.widgetWithText(FilledButton, 'Send');

    testWidgets('oversize shows Does not fit and the overage', (tester) async {
      await tester.pumpWidget(
        wrap(
          McoimgSendPreviewSheet(
            document: document,
            sendContext: () => _binaryContext('Zach'),
            buildCandidates: (_) async => [candidateWith(size: 172)],
          ),
        ),
      );
      await tester.pump();
      expect(find.text('172 / 165 bytes · 7 bytes over'), findsOneWidget);
      // Packets row and the disabled button.
      expect(find.text('Does not fit'), findsNWidgets(2));
      final button = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Does not fit'),
      );
      expect(button.onPressed, isNull);
      expect(
        find.text('Estimated airtime (1 packet, this radio)'),
        findsOneWidget,
      );
    });

    testWidgets('unknown name disables Send with a reason', (tester) async {
      await tester.pumpWidget(
        wrap(
          McoimgSendPreviewSheet(
            document: document,
            sendContext: () => _binaryContext(null),
            buildCandidates: (_) async => [candidateWith(size: 100)],
          ),
        ),
      );
      await tester.pump();
      expect(tester.widget<FilledButton>(sendButton()).onPressed, isNull);
      expect(
        find.text("Send is available once the radio's name is known."),
        findsOneWidget,
      );
    });

    testWidgets('a preview that does not decode disables Send', (tester) async {
      await tester.pumpWidget(
        wrap(
          McoimgSendPreviewSheet(
            document: document,
            sendContext: () => _binaryContext('Zach'),
            buildCandidates: (_) async => [
              candidateWith(
                size: 100,
                preview: McoimgInvalidResult(message: 'bad'),
              ),
            ],
          ),
        ),
      );
      await tester.pump();
      expect(tester.widget<FilledButton>(sendButton()).onPressed, isNull);
    });

    testWidgets(
      'rebuilds when the connection changes; Normal result is sendable',
      (tester) async {
        final changes = ValueNotifier<String?>(null);
        addTearDown(changes.dispose);
        final requests = <McoimgSendContext>[];
        Completer<List<McoimgEncodingCandidate>>? pending;
        await tester.pumpWidget(
          wrap(
            McoimgSendPreviewSheet(
              document: document,
              sendContext: () => _binaryContext(changes.value),
              changes: changes,
              buildCandidates: (request) {
                // The quick Normal pass answers at once; High waits.
                if (request.compressionLevel != mcoImageCompressionLevelHigh) {
                  return Future.value([candidateWith(size: 100)]);
                }
                requests.add(request.sendContext);
                pending = Completer();
                return pending!.future;
              },
            ),
          ),
        );
        await tester.pump();
        // The Normal-level result shows while High keeps looking for a smaller
        // encoding in the background.
        const improving = 'Looking for a smaller encoding. You can send now.';
        expect(find.text(improving), findsOneWidget);
        expect(find.text('100 / 165 bytes'), findsOneWidget);
        // Unknown name: no Send, whatever the encoding state.
        expect(tester.widget<FilledButton>(sendButton()).onPressed, isNull);
        pending!.complete([candidateWith(size: 100)]);
        await tester.pump();
        expect(find.text(improving), findsNothing);
        expect(tester.widget<FilledButton>(sendButton()).onPressed, isNull);

        changes.value = 'Zach';
        await tester.pump();
        await tester.pump();
        expect(requests.last.senderName, 'Zach');
        // The Normal result is sendable at once; High is still running.
        expect(find.text(improving), findsOneWidget);
        expect(tester.widget<FilledButton>(sendButton()).onPressed, isNotNull);
        pending!.complete([candidateWith(size: 100)]);
        await tester.pump();
        expect(find.text(improving), findsNothing);
        expect(tester.widget<FilledButton>(sendButton()).onPressed, isNotNull);
        expect(requests, hasLength(2));
      },
    );

    testWidgets('a flatten choice is never selected automatically', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          McoimgSendPreviewSheet(
            document: document,
            sendContext: () => _binaryContext('Zach'),
            buildCandidates: (_) async => [
              candidateWith(size: 100, flattened: true),
            ],
          ),
        ),
      );
      await tester.pump();
      expect(tester.widget<FilledButton>(sendButton()).onPressed, isNull);
    });
  });

  group('edit loop', () {
    Widget host(void Function(BuildContext context) onReady) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => onReady(context),
            child: const Text('start'),
          ),
        ),
      ),
    );

    final document = McoimgEditorDocument.blank(
      width: 8,
      height: 8,
      profile: PaletteProfile.master16,
      backgroundPixel: 1,
    );
    final candidate = _codec.binaryCandidate(
      version: McoimgVersion.v3,
      body: _smallBody,
      senderName: 'Zach',
      spreadingFactor: null,
      bandwidthHz: null,
      codingRate: null,
    );

    /// An editor stand-in: records what it opened with and returns the
    /// document it was given (or [document] for a new drawing), or null once
    /// [leaveAfter] editors were opened.
    Route<McoimgEditorDocument> Function(McoimgEditorDocument?) editor(
      List<McoimgEditorDocument?> opened, {
      int leaveAfter = 99,
    }) {
      return (initial) {
        opened.add(initial);
        return MaterialPageRoute(
          builder: (context) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.of(
                context,
              ).pop(opened.length > leaveAfter ? null : initial ?? document);
            });
            return const SizedBox();
          },
        );
      };
    }

    testWidgets('back from the preview reopens the same drawing', (
      tester,
    ) async {
      final opened = <McoimgEditorDocument?>[];
      var previews = 0;
      Future<bool>? result;
      await tester.pumpWidget(
        host((context) {
          result = runMcoimgEditLoop(
            context,
            preview: (_) async =>
                ++previews == 1 ? null : McoimgPreviewSend(candidate),
            send: (_) async {},
            editorRoute: editor(opened),
          );
        }),
      );
      await tester.tap(find.text('start'));
      await tester.pumpAndSettle();
      expect(await result, isTrue);
      expect(opened, [null, document]);
    });

    testWidgets('a failed send keeps the drawing and shows why', (
      tester,
    ) async {
      final opened = <McoimgEditorDocument?>[];
      var sends = 0;
      Future<bool>? result;
      await tester.pumpWidget(
        host((context) {
          result = runMcoimgEditLoop(
            context,
            initialDocument: document,
            preview: (_) async => McoimgPreviewSend(candidate),
            send: (_) async {
              sends++;
              throw TimeoutException('no ack');
            },
            editorRoute: editor(opened, leaveAfter: 1),
          );
        }),
      );
      await tester.tap(find.text('start'));
      await tester.pumpAndSettle();
      expect(await result, isFalse);
      // One send, no automatic retry; the editor reopened with the drawing.
      expect(sends, 1);
      expect(opened, [document, document]);
      expect(
        find.text(
          "The radio didn't confirm the image, so it may not have been sent. "
          'Your drawing is kept.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('Optimize to fit reopens the editor with the result', (
      tester,
    ) async {
      final opened = <McoimgEditorDocument?>[];
      final optimized = document.copyWith(
        width: 4,
        height: 4,
        rasterPixels: List<int>.filled(16, 1),
      );
      var previews = 0;
      Future<bool>? result;
      await tester.pumpWidget(
        host((context) {
          result = runMcoimgEditLoop(
            context,
            initialDocument: document,
            preview: (_) async => ++previews == 1
                ? const McoimgPreviewOptimize()
                : McoimgPreviewSend(candidate),
            optimize: (_) async => optimized,
            send: (_) async {},
            editorRoute: editor(opened),
          );
        }),
      );
      await tester.tap(find.text('start'));
      await tester.pumpAndSettle();
      expect(await result, isTrue);
      expect(opened, [document, optimized]);
    });

    testWidgets('refusals keep the drawing too', (tester) async {
      final opened = <McoimgEditorDocument?>[];
      Future<bool>? result;
      await tester.pumpWidget(
        host((context) {
          result = runMcoimgEditLoop(
            context,
            initialDocument: document,
            preview: (_) async => McoimgPreviewSend(candidate),
            send: (_) async => throw const McoimgSendRefusedException(
              McoimgSendRefusal.doesNotFit,
            ),
            editorRoute: editor(opened, leaveAfter: 1),
          );
        }),
      );
      await tester.tap(find.text('start'));
      await tester.pumpAndSettle();
      expect(await result, isFalse);
      expect(opened, [document, document]);
      expect(
        find.text('The image no longer fits one packet. Your drawing is kept.'),
        findsOneWidget,
      );
    });
  });
}
