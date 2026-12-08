import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_model.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_editor_document.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_encoding_candidate.dart';
import 'package:meshcore_open/screens/mcoimg_editor_screen.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_editor_geometry.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_editor_size.dart';

const _profile = PaletteProfile.master16;
final int _white = MCOImagePalette.whiteIndexFor(_profile);
final int _black = MCOImagePalette.blackIndexFor(_profile);

const _sendContext = McoimgSendContext(
  transport: McoimgTransportKind.channelBinary,
  connected: true,
  senderName: 'Test',
  textBudgetBytes: 140,
);

class _Editor {
  _Editor(this.tester);

  final WidgetTester tester;

  McoimgEditorScreenState get state =>
      tester.state<McoimgEditorScreenState>(find.byType(McoimgEditorScreen));

  McoimgEditorDocument get document => state.document;

  /// Screen position of the centre of cell ([x], [y]).
  Offset cell(num x, num y) {
    final rect = tester.getRect(find.byKey(const ValueKey('mcoimg-canvas')));
    final doc = document;
    final scale = (rect.width / doc.width) < (rect.height / doc.height)
        ? rect.width / doc.width
        : rect.height / doc.height;
    final origin =
        rect.topLeft +
        Offset(
          (rect.width - doc.width * scale) / 2,
          (rect.height - doc.height * scale) / 2,
        );
    return origin + Offset((x + 0.5) * scale, (y + 0.5) * scale);
  }

  Future<void> key(LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pump();
  }

  Future<void> tapCell(num x, num y) async {
    await tester.tapAt(cell(x, y));
    await tester.pump();
  }

  Future<void> drag(List<Offset> cells) async {
    final gesture = await tester.startGesture(
      cell(cells.first.dx, cells.first.dy),
    );
    for (final c in cells.skip(1)) {
      await gesture.moveTo(cell(c.dx, c.dy));
      await tester.pump();
    }
    await gesture.up();
    await tester.pump();
  }
}

Future<_Editor> _pumpEditor(
  WidgetTester tester, {
  McoimgEditorDocument? document,
  int size = 16,
}) async {
  tester.view.physicalSize = const Size(800, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: McoimgEditorScreen(
        initialDocument: document,
        initialWidth: size,
        initialHeight: size,
        initialProfile: _profile,
        sendContext: _sendContext,
      ),
    ),
  );
  await tester.pump();
  return _Editor(tester);
}

void main() {
  group('raster tools', () {
    testWidgets('pencil interpolates a fast stroke and undoes as one step', (
      tester,
    ) async {
      final editor = await _pumpEditor(tester);
      await editor.drag(const [Offset(1, 1), Offset(10, 5)]);
      final doc = editor.document;
      for (final (x, y) in McoimgEditorGeometry.lineCells(1, 1, 10, 5)) {
        expect(doc.pixelAt(x, y), _black, reason: 'cell $x,$y');
      }
      expect(doc.pixelAt(0, 0), _white);

      editor.state.undo();
      await tester.pump();
      expect(editor.document.rasterPixels.every((p) => p == _white), isTrue);
      expect(find.byTooltip('Undo'), findsOneWidget);
      final undoButton = tester.widget<IconButton>(
        find.widgetWithIcon(IconButton, Icons.undo),
      );
      expect(undoButton.onPressed, isNull);
    });

    testWidgets('a pencil tap paints one pixel', (tester) async {
      final editor = await _pumpEditor(tester);
      await editor.tapCell(3, 4);
      final painted = [
        for (var i = 0; i < editor.document.rasterPixels.length; i++)
          if (editor.document.rasterPixels[i] == _black) i,
      ];
      expect(painted, [4 * 16 + 3]);
    });

    testWidgets('eraser makes pixels transparent', (tester) async {
      final editor = await _pumpEditor(tester);
      await editor.key(LogicalKeyboardKey.keyE);
      await editor.tapCell(2, 2);
      final doc = editor.document;
      expect(doc.transparentColor, isNotNull);
      expect(doc.pixelAt(2, 2), doc.transparentColor);
      expect(doc.pixelAt(3, 2), _white);
      // v3 has no background, so the erased pixel must not show one in v4.
      expect(doc.backgroundColor, isNull);
      expect(doc.transparentColor, isNot(_black));
    });

    testWidgets('fill bucket replaces the touching region', (tester) async {
      final editor = await _pumpEditor(tester);
      await editor.drag(const [Offset(0, 8), Offset(15, 8)]);
      await editor.key(LogicalKeyboardKey.keyG);
      await editor.tapCell(4, 2);
      final doc = editor.document;
      expect(doc.pixelAt(4, 2), _black);
      expect(doc.pixelAt(15, 7), _black);
      expect(doc.pixelAt(4, 12), _white);
    });
  });

  group('vector tools', () {
    testWidgets('line, rectangle and dot store the drawn cells', (
      tester,
    ) async {
      final editor = await _pumpEditor(tester);
      await editor.key(LogicalKeyboardKey.keyL);
      await editor.drag(const [Offset(2, 2), Offset(8, 5)]);
      final line = editor.document.figures.single as MCOImageV4Line;
      expect(line.start, const MCOImageV4Point(2, 2));
      expect(line.end, const MCOImageV4Point(8, 5));

      await editor.key(LogicalKeyboardKey.keyR);
      await editor.drag(const [Offset(2, 2), Offset(8, 6)]);
      final rect = editor.document.figures.last as MCOImageV4Rect;
      expect(rect.first, const MCOImageV4Point(2, 2));
      expect(rect.second, const MCOImageV4Point(8, 6));
      expect(rect.third, const MCOImageV4Point(8, 2));

      await editor.key(LogicalKeyboardKey.keyD);
      await editor.tapCell(5, 5);
      final dot = editor.document.figures.last as MCOImageV4Dot;
      expect(dot.point, const MCOImageV4Point(5, 5));
      expect(dot.style.strokeColor, isNotNull);
    });

    testWidgets('ellipse saves the shape shown while dragging', (tester) async {
      final editor = await _pumpEditor(tester);
      await editor.key(LogicalKeyboardKey.keyO);
      await editor.drag(const [Offset(2, 4), Offset(10, 8)]);
      final ellipse = editor.document.figures.single as MCOImageV4Ellipse;
      // First → second is the horizontal axis through the box centre, the
      // third point marks the vertical semi-axis.
      expect(ellipse.first, const MCOImageV4Point(2, 6));
      expect(ellipse.second, const MCOImageV4Point(10, 6));
      expect(ellipse.third.y - ellipse.first.y, 2);

      final bounds = McoimgEditorGeometry.outline(ellipse)!.getBounds();
      expect(bounds.left, closeTo(2.5, 1e-6));
      expect(bounds.right, closeTo(10.5, 1e-6));
      expect(bounds.top, closeTo(4.5, 1e-6));
      expect(bounds.bottom, closeTo(8.5, 1e-6));

      // The decoded figure keeps the same geometry.
      const codec = McoimgCodecService();
      final body = codec.encodeV4Body(editor.document.toV4Document());
      final decoded = codec.decodeBody(version: McoimgVersion.v4, body: body);
      final figures =
          (decoded as dynamic).decoded.document.figures
              as List<MCOImageV4Figure>;
      final roundTrip = figures.whereType<MCOImageV4Ellipse>().single;
      expect(
        McoimgEditorGeometry.outline(roundTrip)!.getBounds(),
        McoimgEditorGeometry.outline(ellipse)!.getBounds(),
      );
    });

    test('ellipse fits a box whenever one of its spans is even', () {
      const style = MCOImageV4Style(strokeColor: 0);
      Rect boundsFor(MCOImageV4Point a, MCOImageV4Point b) =>
          McoimgEditorGeometry.outline(
            McoimgEditorGeometry.ellipseFromBox(a, b, style)!,
          )!.getBounds();
      void expectBounds(Rect actual, Rect expected) {
        expect(actual.left, closeTo(expected.left, 1e-6));
        expect(actual.top, closeTo(expected.top, 1e-6));
        expect(actual.right, closeTo(expected.right, 1e-6));
        expect(actual.bottom, closeTo(expected.bottom, 1e-6));
      }

      // Odd height, even width: the axis runs vertically.
      expectBounds(
        boundsFor(const MCOImageV4Point(2, 4), const MCOImageV4Point(10, 7)),
        const Rect.fromLTRB(2.5, 4.5, 10.5, 7.5),
      );
      // Even height, odd width: the axis runs horizontally.
      expectBounds(
        boundsFor(const MCOImageV4Point(3, 1), const MCOImageV4Point(10, 7)),
        const Rect.fromLTRB(3.5, 1.5, 10.5, 7.5),
      );
      // Both odd: one cell above the box.
      expectBounds(
        boundsFor(const MCOImageV4Point(0, 0), const MCOImageV4Point(3, 3)),
        const Rect.fromLTRB(0.5, -0.5, 3.5, 3.5),
      );
    });

    testWidgets('path collects tapped corners and wave uses a depth', (
      tester,
    ) async {
      final editor = await _pumpEditor(tester);
      await editor.key(LogicalKeyboardKey.keyP);
      await editor.tapCell(1, 1);
      await editor.tapCell(8, 1);
      await editor.tapCell(8, 8);
      await editor.key(LogicalKeyboardKey.enter);
      final path = editor.document.figures.single as MCOImageV4Path;
      expect(path.points, const [
        MCOImageV4Point(1, 1),
        MCOImageV4Point(8, 1),
        MCOImageV4Point(8, 8),
      ]);
      expect(path.closed, isFalse);

      await editor.key(LogicalKeyboardKey.keyC);
      await editor.drag(const [Offset(0, 12), Offset(12, 12)]);
      final wave = editor.document.figures.last as MCOImageV4Wave;
      expect(wave.start, const MCOImageV4Point(0, 12));
      expect(wave.end, const MCOImageV4Point(12, 12));
      expect(wave.depth, 3);

      final body = const McoimgCodecService().encodeV4Body(
        editor.document.toV4Document(),
      );
      expect(body, isNotEmpty);
    });

    testWidgets('text tool adds and edits an MCOtxt figure', (tester) async {
      final editor = await _pumpEditor(tester);
      await editor.key(LogicalKeyboardKey.keyT);
      await editor.tapCell(1, 1);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('mcoimg-text-field')),
        'Hi',
      );
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('mcoimg-text-save')));
      await tester.pumpAndSettle();
      final text = editor.document.figures.single as MCOImageV4Text;
      expect(text.text, 'Hi');
      expect(text.origin, const MCOImageV4Point(1, 1));

      await editor.tapCell(1, 1);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('mcoimg-text-field')),
        'Hey',
      );
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('mcoimg-text-save')));
      await tester.pumpAndSettle();
      expect((editor.document.figures.single as MCOImageV4Text).text, 'Hey');
      expect(mcoimgTextEncodable('Hey'), isTrue);
    });
  });

  group('object editing', () {
    testWidgets('select, move, hide and delete a figure', (tester) async {
      final editor = await _pumpEditor(tester);
      await editor.key(LogicalKeyboardKey.keyL);
      await editor.drag(const [Offset(2, 2), Offset(8, 2)]);
      await editor.key(LogicalKeyboardKey.keyV);
      await editor.drag(const [Offset(5, 2), Offset(5, 4), Offset(6, 6)]);
      final moved = editor.document.figures.single as MCOImageV4Line;
      expect(moved.start, const MCOImageV4Point(3, 6));
      expect(moved.end, const MCOImageV4Point(9, 6));
      // The whole move is one undo step.
      editor.state.undo();
      await tester.pump();
      expect(
        (editor.document.figures.single as MCOImageV4Line).start,
        const MCOImageV4Point(2, 2),
      );
      editor.state.redo();
      await tester.pump();

      await editor.tapCell(5, 6);
      await tester.tap(find.byTooltip('Hide layer'));
      await tester.pump();
      expect(editor.document.figures.single.visible, isFalse);
      expect(editor.document.hasVectorContent, isFalse);
      expect(editor.document.toV4Document().figures, isEmpty);

      await editor.key(LogicalKeyboardKey.delete);
      expect(editor.document.figures, isEmpty);
    });

    testWidgets('leaving with changes asks first', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      const McoimgEditorScreen(sendContext: _sendContext),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      final editor = _Editor(tester);
      await editor.tapCell(1, 1);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Discard this drawing?'), findsOneWidget);
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.text('open'), findsOneWidget);
    });
  });

  group('document model', () {
    McoimgEditorDocument blank([int size = 16]) => McoimgEditorDocument.blank(
      width: size,
      height: size,
      profile: _profile,
      backgroundPixel: _white,
    );

    McoimgEditorDocument withLine(McoimgEditorDocument doc, int color) {
      final d = doc.withPaletteColor(color);
      return d.addFigure(
        MCOImageV4Line(
          start: const MCOImageV4Point(1, 1),
          end: const MCOImageV4Point(14, 14),
          style: MCOImageV4Style(strokeColor: d.paletteIndexOf(color)),
        ),
      );
    }

    test('the raster layer can sit above figures', () {
      var doc = withLine(blank().setPixel(0, 0, _black), _black);
      expect(doc.toV4Document().figures.first, isA<MCOImageV4RasterLayer>());
      doc = doc.moveLayer(0, 1);
      expect(doc.rasterIndex, 1);
      final figures = doc.toV4Document().figures;
      expect(figures[0], isA<MCOImageV4Line>());
      expect(figures[1], isA<MCOImageV4RasterLayer>());
      final body = const McoimgCodecService().encodeV4Body(doc.toV4Document());
      final decoded = const McoimgCodecService().decodeBody(
        version: McoimgVersion.v4,
        body: body,
      );
      final order = ((decoded as dynamic).decoded.document.figures as List)
          .map((f) => f.runtimeType)
          .toList();
      expect(order, [MCOImageV4Line, MCOImageV4RasterLayer]);
    });

    test('a background-only raster is left out of v4', () {
      final doc = withLine(blank(), _black);
      expect(doc.toV4Document().figures.single, isA<MCOImageV4Line>());
      expect(doc.isPureRaster, isFalse);
      expect(blank().isPureRaster, isTrue);
    });

    test('palette change remaps pixels and figure colors', () {
      final red = McoimgEditorDocument.nearestValue(
        _profile,
        const Color(0xffff0000),
      );
      final doc = withLine(blank().setPixel(3, 3, red), red);
      final mono = doc.remapToProfile(PaletteProfile.mono);
      expect(mono.profile, PaletteProfile.mono);
      expect(mono.figures, hasLength(1));
      final monoValues = McoimgEditorDocument.profileValues(
        PaletteProfile.mono,
      );
      expect(mono.rasterPixels.every(monoValues.contains), isTrue);
      final line = mono.figures.single;
      expect(mono.palette[line.style.strokeColor!], mono.pixelAt(3, 3));
      expect(mono.palette.toSet().length, mono.palette.length);
      expect(
        const McoimgCodecService().encodeV4Body(mono.toV4Document()),
        isNotEmpty,
      );
    });

    test('canvas size change keeps and scales figures', () {
      final doc = withLine(blank().setPixel(15, 15, _black), _black);
      final big = doc.resized(32, 24);
      expect(big.width, 32);
      expect(big.height, 24);
      expect(big.pixelAt(31, 23), _black);
      final line = big.figures.single as MCOImageV4Line;
      expect(line.start, const MCOImageV4Point(3, 2));
      expect(line.end, const MCOImageV4Point(29, 21));
      expect(big.palette, containsAll(doc.palette));
    });

    test('figure colors beyond 64 are refused; raster colors do not count', () {
      final dynamicProfile = PaletteProfile.dynamicGlobal256;
      final values = McoimgEditorDocument.profileValues(dynamicProfile);
      // A raster with 100 colors: a v4 raster layer is a v3 payload, so its
      // pixels take no palette entry.
      var doc = McoimgEditorDocument(
        width: 10,
        height: 10,
        profile: dynamicProfile,
        rasterPixels: [for (var i = 0; i < 100; i++) values[i]],
      );
      expect(doc.canUseColor(values[200], addingFigure: true), isTrue);
      for (var i = 0; i < 64; i++) {
        doc = doc.withPaletteColor(values[100 + i]);
        doc = doc.addFigure(
          MCOImageV4Dot(
            point: MCOImageV4Point(i % 10, i ~/ 10),
            style: MCOImageV4Style(
              strokeColor: doc.paletteIndexOf(values[100 + i]),
            ),
          ),
        );
      }
      expect(doc.usedColors.length, 64);
      expect(doc.canUseColor(values[200], addingFigure: true), isFalse);
      expect(doc.canUseColor(values[100], addingFigure: true), isTrue);
      expect(doc.canUseColor(values[5], addingFigure: true), isFalse);
      expect(
        const McoimgCodecService().encodeV4Body(doc.toV4Document()),
        isNotEmpty,
      );
    });

    testWidgets('flatten to v3 rasterizes visible figures', (tester) async {
      final base = blank().withPaletteColor(_black);
      final doc = base
          .addFigure(
            MCOImageV4Rect(
              first: const MCOImageV4Point(2, 2),
              second: const MCOImageV4Point(6, 6),
              third: const MCOImageV4Point(6, 2),
              style: MCOImageV4Style(
                strokeColor: base.paletteIndexOf(_black),
                fillColor: base.paletteIndexOf(_black),
              ),
            ),
          )
          .addFigure(
            MCOImageV4Dot(
              point: const MCOImageV4Point(12, 12),
              style: MCOImageV4Style(strokeColor: base.paletteIndexOf(_black)),
              visible: false,
            ),
          );
      final image = (await tester.runAsync(doc.toFlattenedV3Image))!;
      expect(image.width, 16);
      expect(image.encodingVersion, MCOImageEncodingVersion.v3);
      int at(int x, int y) => image.pixels[y * 16 + x];
      expect(at(4, 4), _black);
      expect(at(3, 3), _black);
      expect(at(0, 0), _white);
      expect(at(12, 12), _white, reason: 'hidden figures are not flattened');
      expect(const McoimgCodecService().encodeV3Body(image), isNotEmpty);
    });
  });

  group('live size', () {
    test('a stale result is dropped', () async {
      final completers = <Completer<McoimgLiveSize?>>[];
      final controller = McoimgLiveSizeController(
        sendContext: _sendContext,
        debounce: Duration.zero,
        runner: (request) {
          final completer = Completer<McoimgLiveSize?>();
          completers.add(completer);
          return completer.future;
        },
      );
      final first = McoimgEditorDocument.blank(
        width: 8,
        height: 8,
        profile: _profile,
        backgroundPixel: _white,
      );
      controller.update(first);
      await Future<void>.delayed(Duration.zero);
      final second = first.setPixel(1, 1, _black);
      controller.update(second);
      await Future<void>.delayed(Duration.zero);
      expect(completers, hasLength(2));

      completers[1].complete(
        const McoimgLiveSize(version: McoimgVersion.v3, bytes: 20, budget: 100),
      );
      await Future<void>.delayed(Duration.zero);
      completers[0].complete(
        const McoimgLiveSize(version: McoimgVersion.v3, bytes: 99, budget: 100),
      );
      await Future<void>.delayed(Duration.zero);
      expect(controller.pending, isFalse);
      expect(controller.result!.bytes, 20);
      controller.dispose();
    });

    test('measures a pure raster as v3 against the binary budget', () {
      final doc = McoimgEditorDocument.blank(
        width: 16,
        height: 16,
        profile: _profile,
        backgroundPixel: _white,
      ).setPixel(2, 2, _black);
      final size = measureMcoimgDocument(
        McoimgLiveSizeRequest(doc, _sendContext),
      )!;
      expect(size.budget, mcoimgEffectiveChannelDataLimit);
      final bodyOnly = measureMcoimgDocument(McoimgLiveSizeRequest(doc, null))!;
      expect(bodyOnly.budget, isNull);
      expect(bodyOnly.version, McoimgVersion.v3);
      expect(size.fits, isTrue);
      expect(size.bytes, greaterThan(0));
    });
  });
}
