import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_renderer.dart';

// Goldens use the test font, so text renders as boxes; they pin the text
// area, alignment and line boxes, not glyph shapes.
const _profile = PaletteProfile.master16;

Future<void> _pump(WidgetTester tester, CustomPainter painter) async {
  await tester.pumpWidget(
    Center(
      child: RepaintBoundary(
        key: const ValueKey('golden'),
        child: CustomPaint(size: const Size(256, 256), painter: painter),
      ),
    ),
  );
}

void main() {
  final white = MCOImagePalette.whiteIndexFor(_profile);
  final black = MCOImagePalette.blackIndexFor(_profile);

  testWidgets('raster keeps colors and transparency', (tester) async {
    const transparent = 15;
    final pixels = [
      for (var y = 0; y < 8; y++)
        for (var x = 0; x < 8; x++)
          (x + y).isEven ? transparent : (x * 2 + y) % 15,
    ];
    await _pump(
      tester,
      McoimgRasterPainter(
        image: MCOImage(
          width: 8,
          height: 8,
          paletteProfile: _profile,
          pixels: pixels,
          transparentColor: transparent,
          encodingVersion: MCOImageEncodingVersion.v3,
        ),
      ),
    );
    await expectLater(
      find.byKey(const ValueKey('golden')),
      matchesGoldenFile('mcoimg_raster_transparency.png'),
    );
  });

  testWidgets('vector shapes keep order and clip to the canvas', (
    tester,
  ) async {
    final palette = [white, black, 3, 5, 9];
    final document = MCOImageV4Document(
      mode: MCOImageV4Mode.mixed,
      width: 32,
      height: 32,
      paletteProfile: _profile,
      palette: palette,
      backgroundColor: 0,
      figures: [
        MCOImageV4RasterLayer(
          x: 0,
          y: 24,
          width: 4,
          height: 4,
          pixels: List<int>.filled(16, 9),
        ),
        const MCOImageV4Rect(
          first: MCOImageV4Point(2, 2),
          second: MCOImageV4Point(18, 14),
          third: MCOImageV4Point(18, 2),
          style: MCOImageV4Style(fillColor: 2, strokeColor: 1, strokeWidth: 2),
        ),
        const MCOImageV4Ellipse(
          first: MCOImageV4Point(10, 12),
          second: MCOImageV4Point(30, 12),
          third: MCOImageV4Point(20, 18),
          style: MCOImageV4Style(fillColor: 3, strokeColor: 1),
        ),
        const MCOImageV4Line(
          start: MCOImageV4Point(-3, 30),
          end: MCOImageV4Point(34, 20),
          style: MCOImageV4Style(strokeColor: 4, strokeWidth: 3),
        ),
        const MCOImageV4Wave(
          start: MCOImageV4Point(2, 22),
          end: MCOImageV4Point(28, 22),
          depth: 4,
          closed: false,
          style: MCOImageV4Style(strokeColor: 1, strokeWidth: 1),
        ),
        MCOImageV4Path(
          points: const [
            MCOImageV4Point(24, 2),
            MCOImageV4Point(30, 2),
            MCOImageV4Point(27, 8),
          ],
          closed: true,
          style: const MCOImageV4Style(fillColor: 4, strokeColor: 1),
        ),
        const MCOImageV4Dot(
          point: MCOImageV4Point(6, 28),
          style: MCOImageV4Style(strokeColor: 1, strokeWidth: 3),
        ),
      ],
    );
    await _pump(
      tester,
      McoimgVectorPainter(document: document, antiAlias: false),
    );
    await expectLater(
      find.byKey(const ValueKey('golden')),
      matchesGoldenFile('mcoimg_vector_shapes.png'),
    );
  });

  testWidgets('text sits in its box', (tester) async {
    final document = MCOImageV4Document(
      width: 32,
      height: 32,
      paletteProfile: _profile,
      palette: [white, black, 5],
      backgroundColor: 0,
      figures: const [
        MCOImageV4Text(
          origin: MCOImageV4Point(2, 2),
          width: 28,
          fontSize: 4,
          align: MCOImageV4TextAlign.center,
          text: 'AB\nC',
          style: MCOImageV4Style(strokeColor: 1, fillColor: 2),
        ),
        MCOImageV4Text(
          origin: MCOImageV4Point(4, 20),
          fontSize: 5,
          align: MCOImageV4TextAlign.right,
          text: 'XY',
          style: MCOImageV4Style(strokeColor: 1),
        ),
      ],
    );
    await _pump(
      tester,
      McoimgVectorPainter(document: document, antiAlias: false),
    );
    await expectLater(
      find.byKey(const ValueKey('golden')),
      matchesGoldenFile('mcoimg_text_placement.png'),
    );
  });
}
