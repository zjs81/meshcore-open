import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:meshcore_open/helpers/mcoimg/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_model.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_editor_document.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_encoding_candidate.dart';
import 'package:meshcore_open/screens/mcoimg_editor_screen.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_optimizer.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_canvas.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_import_crop_view.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_layers_panel.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_renderer.dart';

const _optimizer = McoimgOptimizer();

const _sendContext = McoimgSendContext(
  transport: McoimgTransportKind.channelBinary,
  connected: true,
  senderName: 'Test',
  textBudgetBytes: 140,
);

int _black(PaletteProfile p) => MCOImagePalette.blackIndexFor(p);
int _white(PaletteProfile p) => MCOImagePalette.whiteIndexFor(p);

/// [size]² picture: a black square in the middle on full transparency, with
/// an optional white square in the top-left corner.
img.Image _logo(int size, {bool withWhite = false}) {
  final image = img.Image(width: size, height: size, numChannels: 4);
  for (var y = 0; y < size; y++) {
    for (var x = 0; x < size; x++) {
      final inner = x >= size ~/ 4 && x < size * 3 ~/ 4;
      final innerY = y >= size ~/ 4 && y < size * 3 ~/ 4;
      if (inner && innerY) {
        image.setPixelRgba(x, y, 0, 0, 0, 255);
      } else if (withWhite && x == 0 && y == 0) {
        image.setPixelRgba(x, y, 255, 255, 255, 255);
      } else {
        image.setPixelRgba(x, y, 0, 0, 0, 0);
      }
    }
  }
  return image;
}

McoimgEditorDocument _rasterize(img.Image source, PaletteProfile profile) =>
    _optimizer.rasterize(
      source,
      McoimgImportSettings(
        width: source.width,
        height: source.height,
        profile: profile,
      ),
    );

class _Editor {
  _Editor(this.tester);

  final WidgetTester tester;

  McoimgEditorScreenState get state =>
      tester.state<McoimgEditorScreenState>(find.byType(McoimgEditorScreen));

  McoimgEditorDocument get document => state.document;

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

  Future<void> pickProfile(String name) async {
    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Palette'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(name));
    await tester.pumpAndSettle();
  }
}

Future<_Editor> _pumpEditor(
  WidgetTester tester, {
  McoimgEditorDocument? document,
  PaletteProfile profile = PaletteProfile.master16,
  Size size = const Size(800, 1400),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: McoimgEditorScreen(
        initialDocument: document,
        initialProfile: profile,
        sendContext: _sendContext,
      ),
    ),
  );
  await tester.pump();
  return _Editor(tester);
}

void main() {
  group('transparent color reservation', () {
    test('a black logo on transparency stays black in mono', () {
      const profile = PaletteProfile.mono;
      final doc = _rasterize(_logo(8), profile);
      expect(doc.transparentColor, _white(profile));
      expect(doc.pixelAt(4, 4), _black(profile));
      expect(doc.pixelAt(0, 0), doc.transparentColor);
    });

    for (final profile in const [
      PaletteProfile.master4,
      PaletteProfile.grayscale8,
      PaletteProfile.grayscale16,
    ]) {
      test('$profile reserves neither black nor white', () {
        final doc = _rasterize(_logo(8, withWhite: true), profile);
        expect(doc.transparentColor, isNotNull);
        expect(doc.transparentColor, isNot(_black(profile)));
        expect(doc.transparentColor, isNot(_white(profile)));
        expect(doc.pixelAt(4, 4), _black(profile));
        expect(doc.pixelAt(0, 0), _white(profile));
        expect(doc.pixelAt(7, 7), doc.transparentColor);
      });
    }

    test('mono needing both colors composites onto white', () {
      const profile = PaletteProfile.mono;
      final doc = _rasterize(_logo(8, withWhite: true), profile);
      expect(doc.transparentColor, isNull);
      expect(doc.backgroundColor, _white(profile));
      expect(doc.pixelAt(4, 4), _black(profile));
      expect(doc.pixelAt(0, 0), _white(profile));
      expect(doc.pixelAt(7, 7), _white(profile));
    });

    test('a black logo on transparency has mono as its exact profile', () {
      final stats = _optimizer.analyze(_logo(8));
      expect(stats.exactProfile, PaletteProfile.mono);
    });

    testWidgets('the default ink is never the transparent color', (
      tester,
    ) async {
      const profile = PaletteProfile.mono;
      final doc = McoimgEditorDocument(
        width: 8,
        height: 8,
        profile: profile,
        rasterPixels: List<int>.filled(64, _black(profile)),
        transparentColor: _black(profile),
      );
      final editor = await _pumpEditor(tester, document: doc);
      await editor.tapCell(2, 2);
      expect(editor.document.pixelAt(2, 2), _white(profile));
    });
  });

  group('ink colors follow the document', () {
    testWidgets('undo across a palette change keeps the ink valid', (
      tester,
    ) async {
      final editor = await _pumpEditor(
        tester,
        document: McoimgEditorDocument.blank(
          width: 8,
          height: 8,
          profile: PaletteProfile.mono,
          backgroundPixel: _white(PaletteProfile.mono),
        ),
      );
      await editor.pickProfile('Master 16');
      expect(editor.document.profile, PaletteProfile.master16);
      await tester.tap(find.byKey(const ValueKey('mcoimg-swatch-15')));
      await tester.pump();

      editor.state.undo();
      await tester.pump();
      expect(editor.document.profile, PaletteProfile.mono);
      await editor.tapCell(3, 3);
      final monoValues = McoimgEditorDocument.profileValues(
        PaletteProfile.mono,
      );
      expect(monoValues, contains(editor.document.pixelAt(3, 3)));
      expect(
        const McoimgCodecService().encodeV3Body(editor.document.toV3Image()),
        isNotEmpty,
      );

      editor.state.undo();
      await tester.pump();
      editor.state.redo();
      editor.state.redo();
      await tester.pump();
      await editor.tapCell(5, 5);
      expect(monoValues, contains(editor.document.pixelAt(5, 5)));
    });
  });

  group('re-rasterising from the source', () {
    testWidgets('a stale transparent color is not kept', (tester) async {
      const profile = PaletteProfile.master16;
      final opaque = img.Image(width: 8, height: 8, numChannels: 4)
        ..clear(img.ColorRgba8(255, 0, 0, 255));
      final doc = McoimgEditorDocument(
        width: 8,
        height: 8,
        profile: profile,
        rasterPixels: List<int>.filled(64, _white(profile)),
        transparentColor: 14,
        source: McoimgEditorSource(image: opaque),
      );
      final editor = await _pumpEditor(tester, document: doc);
      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Canvas size'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('16 × 16').first);
      await tester.pumpAndSettle();
      expect(editor.document.width, 16);
      expect(editor.document.transparentColor, isNull);
    });
  });

  group('remap with erased pixels', () {
    McoimgEditorDocument erased(PaletteProfile profile, List<int> painted) {
      final values = McoimgEditorDocument.profileValues(profile);
      var doc = McoimgEditorDocument(
        width: 8,
        height: 1,
        profile: profile,
        rasterPixels: [...painted, ...List<int>.filled(8 - painted.length, 0)],
      );
      // Stale palette entries, as a long editing session leaves them.
      for (final value in values) {
        doc = doc.withPaletteColor(value);
      }
      doc = doc.withTransparency()!;
      return doc.setPixel(7, 0, doc.transparentColor!);
    }

    test('stale palette entries do not take the transparent color', () {
      const from = PaletteProfile.master16;
      final doc = erased(from, [_white(from), _black(from)]);
      final next = doc.remapToProfile(PaletteProfile.master4);
      expect(next.transparentColor, isNotNull);
      expect(next.pixelAt(7, 0), next.transparentColor);
      expect(next.pixelAt(1, 0), _black(PaletteProfile.master4));
      expect(doc.droppedTransparency(next), isFalse);
    });

    test('a full palette gives up its least-used color', () {
      const from = PaletteProfile.grayscale16;
      final to = PaletteProfile.master4;
      // White, light, dark and black all painted; the light gray least.
      final doc = erased(from, [0, 0, 0, 5, 10, 10, 15]);
      final next = doc.remapToProfile(to);
      expect(next.transparentColor, isNotNull);
      expect(next.transparentColor, isNot(_white(to)));
      expect(next.transparentColor, isNot(_black(to)));
      expect(next.pixelAt(7, 0), next.transparentColor);
      for (var x = 0; x < 7; x++) {
        expect(next.pixelAt(x, 0), isNot(next.transparentColor));
      }
    });

    test('mono with both colors painted fills erased pixels with white', () {
      const from = PaletteProfile.master16;
      final doc = erased(from, [_white(from), _black(from)]);
      final next = doc.remapToProfile(PaletteProfile.mono);
      expect(next.transparentColor, isNull);
      expect(next.pixelAt(7, 0), _white(PaletteProfile.mono));
      expect(next.backgroundColor, _white(PaletteProfile.mono));
      expect(doc.droppedTransparency(next), isTrue);
    });
  });

  group('v4 palette', () {
    test('raster colors take no palette entry and round-trip', () {
      const profile = PaletteProfile.master16;
      final values = McoimgEditorDocument.profileValues(profile);
      var doc = McoimgEditorDocument(
        width: 4,
        height: 4,
        profile: profile,
        rasterPixels: [for (var i = 0; i < 16; i++) values[i]],
      );
      doc = doc.withPaletteColor(values[3]);
      doc = doc.addFigure(
        MCOImageV4Line(
          start: const MCOImageV4Point(0, 0),
          end: const MCOImageV4Point(3, 3),
          style: MCOImageV4Style(strokeColor: doc.paletteIndexOf(values[3])),
        ),
      );
      final v4 = doc.toV4Document();
      expect(v4.palette, [values[3]]);
      const codec = McoimgCodecService();
      final decoded = codec.decodeBody(
        version: McoimgVersion.v4,
        body: codec.encodeV4Body(v4),
      );
      final figures =
          (decoded as dynamic).decoded.document.figures as List<Object?>;
      final raster = figures.whereType<MCOImageV4RasterLayer>().single;
      expect(raster.pixels, doc.rasterPixels);
      final line = figures.whereType<MCOImageV4Line>().single;
      final palette = (decoded as dynamic).decoded.document.palette as List;
      expect(palette[line.style.strokeColor!], values[3]);
    });

    test('a photo raster with many colors still takes figures', () {
      const profile = PaletteProfile.dynamicGlobal256;
      final values = McoimgEditorDocument.profileValues(profile);
      final doc = McoimgEditorDocument(
        width: 16,
        height: 16,
        profile: profile,
        rasterPixels: [for (var i = 0; i < 256; i++) values[i]],
      );
      expect(doc.canUseColor(values[7], addingFigure: true), isTrue);
    });
  });

  group('selection', () {
    testWidgets('follows the selected figure when another layer moves', (
      tester,
    ) async {
      final editor = await _pumpEditor(tester, size: const Size(1200, 1400));
      await editor.key(LogicalKeyboardKey.keyL);
      await editor.drag(const [Offset(1, 1), Offset(10, 1)]);
      await editor.drag(const [Offset(1, 8), Offset(10, 8)]);
      final lower = editor.document.figures[0];
      final upper = editor.document.figures[1];
      await editor.key(LogicalKeyboardKey.keyV);
      await editor.tapCell(5, 8);
      expect(
        tester
            .widget<McoimgLayersPanel>(find.byType(McoimgLayersPanel))
            .selectedPosition,
        2,
      );
      // Move the other figure above the selected one.
      tester
          .widget<McoimgLayersPanel>(find.byType(McoimgLayersPanel))
          .onMove(1, 2);
      await tester.pump();
      expect(
        tester
            .widget<McoimgLayersPanel>(find.byType(McoimgLayersPanel))
            .selectedPosition,
        1,
      );
      await editor.key(LogicalKeyboardKey.delete);
      expect(editor.document.figures, [same(lower)]);

      // Undo brings the figure back; the deleted selection is not revived
      // onto whatever now sits at its old position.
      editor.state.undo();
      await tester.pump();
      expect(editor.document.figures, contains(same(upper)));
      await editor.key(LogicalKeyboardKey.delete);
      expect(editor.document.figures, hasLength(2));
    });

    testWidgets('a select tap with sub-cell movement adds no undo step', (
      tester,
    ) async {
      final editor = await _pumpEditor(tester);
      await editor.key(LogicalKeyboardKey.keyL);
      await editor.drag(const [Offset(2, 2), Offset(10, 2)]);
      final before = editor.document;
      await editor.key(LogicalKeyboardKey.keyV);
      await editor.drag(const [Offset(5, 2), Offset(5.2, 2.1), Offset(5, 2)]);
      expect(identical(editor.document, before), isTrue);
      editor.state.undo();
      await tester.pump();
      expect(editor.document.figures, isEmpty);
    });
  });

  testWidgets('fits a landscape phone at large text without overflow', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _pumpEditor(tester, size: const Size(780, 360));
    expect(tester.takeException(), isNull);
    final canvas = tester.getSize(find.byKey(const ValueKey('mcoimg-canvas')));
    expect(canvas.height, greaterThan(80));
    // The controls scroll to the send button.
    final send = find.text('Preview & send');
    await tester.scrollUntilVisible(
      send,
      100,
      scrollable: find.ancestor(of: send, matching: find.byType(Scrollable)),
    );
    expect(tester.getRect(send).bottom, lessThanOrEqualTo(360));
    expect(tester.takeException(), isNull);
  });

  testWidgets('text on a one-pixel canvas stays within the codec limits', (
    tester,
  ) async {
    MCOImageV4Text? result;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showMcoimgTextSheet(
                context,
                canvasWidth: 1,
                maxFontSize: 1,
                initial: MCOImageV4Text(
                  origin: const MCOImageV4Point(0, 0),
                  fontSize: MCOImageV4Text.defaultFontSizeFor(1),
                  align: MCOImageV4TextAlign.left,
                  text: '',
                  style: const MCOImageV4Style(),
                ),
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(Slider), findsNothing);
    await tester.enterText(
      find.byKey(const ValueKey('mcoimg-text-field')),
      'A',
    );
    await tester.pump();
    await tester.ensureVisible(find.byKey(const ValueKey('mcoimg-text-save')));
    await tester.tap(find.byKey(const ValueKey('mcoimg-text-save')));
    await tester.pumpAndSettle();
    expect(result, isNotNull);
    expect(result!.fontSize, 1);

    const profile = PaletteProfile.master16;
    var doc = McoimgEditorDocument.blank(
      width: 1,
      height: 1,
      profile: profile,
      backgroundPixel: _white(profile),
    ).withPaletteColor(_black(profile));
    doc = doc.addFigure(
      result!.withStyle(
        MCOImageV4Style(strokeColor: doc.paletteIndexOf(_black(profile))),
      ),
    );
    expect(
      const McoimgCodecService().encodeV4Body(doc.toV4Document()),
      isNotEmpty,
    );
  });

  testWidgets('flatten keeps the color of partly covered edges', (
    tester,
  ) async {
    const profile = PaletteProfile.master16;
    final red = McoimgEditorDocument.nearestValue(
      profile,
      const Color(0xffff0000),
    );
    var doc = McoimgEditorDocument.blank(
      width: 32,
      height: 32,
      profile: profile,
      backgroundPixel: _white(profile),
    ).withTransparency()!.withPaletteColor(red);
    doc = doc.copyWith(
      rasterPixels: List<int>.filled(32 * 32, doc.transparentColor!),
    );
    doc = doc.addFigure(
      MCOImageV4Text(
        origin: const MCOImageV4Point(1, 1),
        fontSize: 7,
        align: MCOImageV4TextAlign.left,
        text: 'Wave',
        style: MCOImageV4Style(strokeColor: doc.paletteIndexOf(red)),
      ),
    );
    final image = (await tester.runAsync(doc.toFlattenedV3Image))!;
    final painted = image.pixels
        .where((p) => p != image.transparentColor)
        .toSet();
    expect(painted, {red});
  });

  test('raster pictures are matched on content, not only the hash', () {
    // Find two one-pixel rasters whose cache hashes collide.
    const key = PaletteProfile.master16;
    final seen = <int, int>{};
    int? a;
    int? b;
    for (var value = 0; value < 1 << 21; value++) {
      final hash = Object.hash(key, 1, 1, null, Object.hashAll([value]));
      final previous = seen[hash];
      if (previous != null) {
        a = previous;
        b = value;
        break;
      }
      seen[hash] = value;
    }
    if (a == null || b == null) {
      markTestSkipped('no hash collision found');
      return;
    }
    ui.Picture picture(int value) => McoimgRasterPictureCache.pictureFor(
      width: 1,
      height: 1,
      pixels: [value],
      transparentColor: null,
      colorFor: (_) => const Color(0xff000000),
      key: key,
    );
    final first = picture(a);
    expect(identical(picture(a), first), isTrue);
    expect(identical(picture(b), first), isFalse);
  });

  group('canvas trackpad and scroll', () {
    Future<McoimgCanvasController> pumpCanvas(WidgetTester tester) async {
      final controller = McoimgCanvasController();
      addTearDown(controller.dispose);
      final doc = McoimgEditorDocument.blank(
        width: 16,
        height: 16,
        profile: PaletteProfile.master16,
        backgroundPixel: 0,
      );
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SizedBox(
              width: 400,
              height: 400,
              child: McoimgCanvas(
                document: doc.toV4Document(paletteOverride: doc.palette),
                controller: controller,
                semanticLabel: 'canvas',
              ),
            ),
          ),
        ),
      );
      return controller;
    }

    testWidgets('a trackpad pinch zooms and a swipe pans', (tester) async {
      final controller = await pumpCanvas(tester);
      final centre = tester.getCenter(find.byType(McoimgCanvas));
      final pointer = TestPointer(1, PointerDeviceKind.trackpad);
      await tester.sendEventToBinding(pointer.panZoomStart(centre));
      await tester.sendEventToBinding(pointer.panZoomUpdate(centre, scale: 2));
      expect(controller.zoom, closeTo(2, 1e-9));
      await tester.sendEventToBinding(
        pointer.panZoomUpdate(centre, scale: 2, pan: const Offset(30, 0)),
      );
      expect(controller.pan.dx, closeTo(30, 1e-6));
      await tester.sendEventToBinding(pointer.panZoomEnd());
    });

    testWidgets('ctrl + scroll zooms in proportion; plain scroll pans', (
      tester,
    ) async {
      final controller = await pumpCanvas(tester);
      final centre = tester.getCenter(find.byType(McoimgCanvas));
      final pointer = TestPointer(1, PointerDeviceKind.mouse);
      await tester.sendEventToBinding(pointer.hover(centre));
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendEventToBinding(pointer.scroll(const Offset(0, -10)));
      final small = controller.zoom;
      expect(small, greaterThan(1));
      expect(small, lessThan(1.1));
      await tester.sendEventToBinding(pointer.scroll(const Offset(0, -200)));
      expect(controller.zoom, closeTo(small * 2, 1e-6));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);

      final zoom = controller.zoom;
      final pan = controller.pan;
      await tester.sendEventToBinding(pointer.scroll(const Offset(0, 40)));
      expect(controller.zoom, zoom);
      expect(controller.pan, pan - const Offset(0, 40));
    });
  });

  testWidgets('a vertical drag on the crop box moves it inside a list', (
    tester,
  ) async {
    final image = (await tester.runAsync(
      () => mcoimgUiImageFrom(img.Image(width: 100, height: 100)),
    ))!;
    addTearDown(image.dispose);
    var crop = const McoimgCropRect(x: 25, y: 10, width: 50, height: 50);
    final scroll = ScrollController();
    addTearDown(scroll.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => ListView(
              controller: scroll,
              children: [
                McoimgCropView(
                  key: const ValueKey('crop'),
                  image: image,
                  crop: crop,
                  maxHeight: 300,
                  semanticLabel: 'crop',
                  onChanged: (next) => setState(() => crop = next),
                ),
                const SizedBox(height: 2000),
              ],
            ),
          ),
        ),
      ),
    );
    final box = tester.getRect(
      find
          .descendant(
            of: find.byKey(const ValueKey('crop')),
            matching: find.byType(CustomPaint),
          )
          .first,
    );
    final scale = box.width / 100;
    final start = box.topLeft + Offset(50 * scale, 35 * scale);
    await tester.dragFrom(start, const Offset(0, 60));
    await tester.pump();
    expect(scroll.offset, 0);
    expect(crop.y, greaterThan(10));
    expect(crop.x, 25);
  });
}
