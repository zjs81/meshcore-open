import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v3_codec.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_codec.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_decode_worker.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_message_store.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_message_bubble.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_renderer.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_viewer_screen.dart';

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';
const String _coffeeV4 =
    r'''im4:dZI@@X"S[JQAAABAAA:CE"AA5F:CCAAA%F:CAAAAAAAAnz%Z3B6y%Z>MBAa$O=(ZaSN=dbS"Emb$&F0Eb$;GyWb$O=TDQ$O=lDC"%Z>MuW>Moz%ZAAA''';

Widget _wrap(Widget child) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

Uint8List _v3Payload() =>
    Uint8List.fromList([0x13, ...MCOImageV3Codec.bodyFromText(_coffeeV3)]);

/// Fails the first decode as a timeout, then decodes normally.
class _FlakyWorker extends McoimgDecodeWorker {
  _FlakyWorker() : super(useIsolate: false);

  int calls = 0;

  @override
  Future<McoimgDecodeResult> decode({
    required McoimgVersion version,
    required Uint8List body,
  }) {
    calls++;
    if (calls == 1) {
      return Future.value(
        McoimgDecodeIncomplete(message: 'Decode timed out', body: body),
      );
    }
    return super.decode(version: version, body: body);
  }
}

void main() {
  // Runs first: nothing has decoded this body yet in this file.
  testWidgets('saved history decodes off the UI isolate, then renders', (
    tester,
  ) async {
    final body = const MCOImageV4Codec().bodyFromText(_coffeeV4);
    // Real async, so the worker isolate can run and report back.
    await tester.runAsync(() async {
      await tester.pumpWidget(
        _wrap(
          McoimgMessageBubble(
            binaryPayload: Uint8List.fromList([0x14, ...body]),
          ),
        ),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      final end = DateTime.now().add(const Duration(seconds: 10));
      while (McoimgDecodeWorker.instance.cached(
                version: McoimgVersion.v4,
                body: body,
              ) ==
              null &&
          DateTime.now().isBefore(end)) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
    });
    await tester.pump();
    expect(find.byType(McoimgRender), findsOneWidget);
  });

  testWidgets('a timed-out decode is not remembered and can be retried', (
    tester,
  ) async {
    // A body no other test decodes, so no cache already holds it.
    final body = Uint8List.fromList(MCOImageV3Codec.bodyFromText(_coffeeV3))
      ..[0] ^= 0x5A;
    final worker = _FlakyWorker();
    await tester.pumpWidget(
      _wrap(
        McoimgMessageBubble(
          binaryPayload: Uint8List.fromList([0x13, ...body]),
          decodeWorker: worker,
        ),
      ),
    );
    await tester.pump();
    expect(find.text("Couldn't show this image"), findsOneWidget);
    expect(find.byType(McoimgRender), findsNothing);
    expect(cachedMcoimgDecode(version: McoimgVersion.v3, body: body), isNull);
    expect(worker.cached(version: McoimgVersion.v3, body: body), isNull);

    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();
    expect(worker.calls, 2);
    expect(find.text("Couldn't show this image"), findsNothing);
    expect(find.byType(McoimgRender), findsOneWidget);
  });

  group('decoded images', () {
    // Received images are decoded (and cached) when they arrive.
    setUpAll(
      () => decodeMcoimgBodyCached(
        version: McoimgVersion.v3,
        body: MCOImageV3Codec.bodyFromText(_coffeeV3),
      ),
    );

    testWidgets('a binary image renders over a checkerboard', (tester) async {
      await tester.pumpWidget(
        _wrap(McoimgMessageBubble(binaryPayload: _v3Payload())),
      );
      expect(find.byType(McoimgRender), findsOneWidget);
      expect(find.byType(McoimgCheckerboardFrame), findsOneWidget);
    });

    testWidgets('copying a binary image copies the standard im3: token', (
      tester,
    ) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await tester.pumpWidget(
        _wrap(McoimgMessageBubble(binaryPayload: _v3Payload())),
      );
      await tester.tap(find.byTooltip('Copy payload'));
      await tester.pump();
      expect(copied, _coffeeV3);
    });

    testWidgets('an unknown binary version shows the unsupported placeholder '
        'with its time', (tester) async {
      await tester.pumpWidget(
        _wrap(
          McoimgMessageBubble(
            binaryPayload: Uint8List.fromList([0x19, 1, 2, 3]),
            timestamp: DateTime(2026, 1, 1, 9, 30),
          ),
        ),
      );
      expect(find.text('Unsupported image format'), findsOneWidget);
      expect(find.byType(McoimgRender), findsNothing);
      expect(find.textContaining('9:30'), findsOneWidget);
    });

    testWidgets('a token this build cannot show keeps its original text', (
      tester,
    ) async {
      const text = 'im3:not-valid-base91!!';
      await tester.pumpWidget(
        _wrap(const McoimgMessageBubble(textToken: text)),
      );
      expect(find.text('Unsupported image format'), findsOneWidget);
      expect(find.text(text), findsOneWidget);
    });

    testWidgets('a v4 reply shows who it replies to', (tester) async {
      final coffee = tryParseMcoimgTextToken(_coffeeV4)!.decoded;
      final document = (coffee as McoimgVectorResult).decoded.document;
      final body = const McoimgCodecService().encodeV4Body(
        document,
        targetName: 'Bob',
        replyTimestamp: 1767225600,
      );
      final token = mcoimgTextTokenForBody(McoimgVersion.v4, body);
      await tester.pumpWidget(_wrap(McoimgMessageBubble(textToken: token)));
      expect(find.text('Reply to Bob'), findsOneWidget);
    });

    testWidgets('received images show hops and SNR', (tester) async {
      await tester.pumpWidget(
        _wrap(
          McoimgMessageBubble(
            binaryPayload: _v3Payload(),
            timestamp: DateTime(2026, 1, 1, 9, 30),
            hopCount: 2,
            snrRaw: 26,
          ),
        ),
      );
      expect(find.text('2 HOPS'), findsOneWidget);
      expect(find.text('SNR 6.5 dB'), findsOneWidget);
    });

    testWidgets('a failed send shows Not sent and offers Retry', (
      tester,
    ) async {
      var retried = 0;
      await tester.pumpWidget(
        _wrap(
          McoimgMessageBubble(
            binaryPayload: _v3Payload(),
            isOutgoing: true,
            timestamp: DateTime(2026, 1, 1, 9, 30),
            status: McoimgMessageStatus.failed,
            onRetry: () => retried++,
          ),
        ),
      );
      expect(find.text('Not sent'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      expect(retried, 1);
    });

    testWidgets('tapping the image opens a zoomable full-screen viewer', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(McoimgMessageBubble(binaryPayload: _v3Payload(), title: 'Ann')),
      );
      await tester.tap(find.byType(McoimgRender));
      await tester.pumpAndSettle();
      expect(find.byType(McoimgViewerScreen), findsOneWidget);
      expect(find.byType(InteractiveViewer), findsOneWidget);
      expect(find.text('Ann'), findsOneWidget);
    });
  });
}
