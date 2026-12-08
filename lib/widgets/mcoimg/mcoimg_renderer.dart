import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';

import '../../helpers/mcoimg/mcoimg_palette.dart';
import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../helpers/mcoimg/mcoimg_v4_model.dart';
import '../../models/mcoimg/mcoimg_message.dart';

/// Shared rendering maths for MCOimg v3 rasters and v4 vector/mixed documents.
///
/// The painter consumes decoded reference models and draws in logical canvas
/// coordinates, clipped to the canvas, honouring paint order and non-zero fill.
/// Text glyph shapes are not transmitted: visual layout may vary by client, so
/// no exact cross-client appearance is promised.
class McoimgRender extends StatelessWidget {
  final McoimgDecodeResult result;
  final double maxSize;
  final bool showCheckerboard;
  final Color? rasterBackground;
  final bool antiAlias;

  const McoimgRender({
    super.key,
    required this.result,
    this.maxSize = 200,
    this.showCheckerboard = true,
    this.rasterBackground,
    this.antiAlias = true,
  });

  @override
  Widget build(BuildContext context) {
    switch (result) {
      case McoimgRasterResult(:final image):
        final double aspect = image.height == 0
            ? 1
            : image.width / image.height;
        final double width = aspect >= 1 ? maxSize : maxSize * aspect;
        final double height = aspect >= 1 ? maxSize / aspect : maxSize;
        return CustomPaint(
          size: Size(width, height),
          painter: McoimgRasterPainter(
            image: image,
            showCheckerboard: showCheckerboard,
            background: rasterBackground,
          ),
        );
      case McoimgVectorResult(:final decoded):
        final document = decoded.document;
        final double aspect = document.height == 0
            ? 1
            : document.width / document.height;
        final double width = aspect >= 1 ? maxSize : maxSize * aspect;
        final double height = aspect >= 1 ? maxSize / aspect : maxSize;
        return CustomPaint(
          size: Size(width, height),
          painter: McoimgVectorPainter(
            document: document,
            antiAlias: antiAlias,
          ),
        );
      case McoimgUnsupportedResult():
      case McoimgInvalidResult():
        return const SizedBox.shrink();
    }
  }

  /// Renders [result] to a PNG at [scale]× the logical canvas size. Returns
  /// null for non-renderable results.
  static Future<Uint8List?> renderPng(
    McoimgDecodeResult result, {
    int scale = 8,
  }) async {
    final Size logical;
    final CustomPainter painter;
    switch (result) {
      case McoimgRasterResult(:final image):
        logical = Size(image.width.toDouble(), image.height.toDouble());
        painter = McoimgRasterPainter(image: image, showCheckerboard: false);
      case McoimgVectorResult(:final decoded):
        final document = decoded.document;
        logical = Size(document.width.toDouble(), document.height.toDouble());
        painter = McoimgVectorPainter(document: document);
      case McoimgUnsupportedResult():
      case McoimgInvalidResult():
        return null;
    }
    final pxWidth = math.max(1, (logical.width * scale).round());
    final pxHeight = math.max(1, (logical.height * scale).round());
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.scale(pxWidth / logical.width, pxHeight / logical.height);
    painter.paint(canvas, logical);
    final picture = recorder.endRecording();
    final ui.Image image;
    try {
      image = await picture.toImage(pxWidth, pxHeight);
    } finally {
      picture.dispose();
    }
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      if (data == null) return null;
      return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    } finally {
      image.dispose();
    }
  }
}

/// Draws a v3 indexed raster with nearest-neighbour sampling.
class McoimgRasterPainter extends CustomPainter {
  final MCOImage image;
  final bool showCheckerboard;
  final Color? background;

  const McoimgRasterPainter({
    required this.image,
    this.showCheckerboard = true,
    this.background,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (image.width == 0 || image.height == 0) return;
    final cellWidth = size.width / image.width;
    final cellHeight = size.height / image.height;
    final transparent = image.transparentColor;
    final palette = MCOImagePalette.colorsFor(image.paletteProfile);

    if (showCheckerboard && transparent != null) {
      _paintCheckerboard(canvas, size);
    }
    if (background != null) {
      canvas.drawRect(Offset.zero & size, Paint()..color = background!);
    }

    final picture = McoimgRasterPictureCache.pictureFor(
      width: image.width,
      height: image.height,
      pixels: image.pixels,
      transparentColor: transparent,
      colorFor: (pixel) => _colorForPixel(image.paletteProfile, pixel, palette),
      key: image.paletteProfile,
    );
    canvas.save();
    canvas.scale(cellWidth, cellHeight);
    canvas.drawPicture(picture);
    canvas.restore();
  }

  static Color _colorForPixel(
    PaletteProfile profile,
    int colorValue,
    List<Color> palette,
  ) {
    if (profile.isDynamic) {
      if (colorValue < 0 ||
          colorValue >= MCOImageDynamicPalette.global512.length ||
          MCOImageDynamicPalette.profileColorIdForGlobalIndex(
                profile,
                colorValue,
              ) ==
              null) {
        return MCOImageDynamicPalette.global512[MCOImagePalette.whiteIndexFor(
          profile,
        )];
      }
      return MCOImageDynamicPalette.global512[colorValue];
    }
    final index = colorValue < 0
        ? 0
        : (colorValue >= palette.length ? palette.length - 1 : colorValue);
    return palette[index];
  }

  @override
  bool shouldRepaint(covariant McoimgRasterPainter oldDelegate) =>
      oldDelegate.image != image ||
      oldDelegate.showCheckerboard != showCheckerboard ||
      oldDelegate.background != background;
}

/// Draws a v4 vector/mixed document in logical canvas coordinates.
class McoimgVectorPainter extends CustomPainter {
  final MCOImageV4Document document;
  final bool antiAlias;

  const McoimgVectorPainter({required this.document, this.antiAlias = true});

  @override
  void paint(Canvas canvas, Size size) {
    if (document.width == 0 || document.height == 0) return;
    canvas.save();
    canvas.scale(size.width / document.width, size.height / document.height);
    canvas.clipRect(
      Rect.fromLTWH(
        0,
        0,
        document.width.toDouble(),
        document.height.toDouble(),
      ),
    );
    if (document.backgroundColor != null) {
      canvas.drawRect(
        Rect.fromLTWH(
          0,
          0,
          document.width.toDouble(),
          document.height.toDouble(),
        ),
        Paint()..color = _color(document.backgroundColor!),
      );
    }
    for (final figure in document.figures) {
      if (!figure.visible) continue;
      _drawFigure(canvas, figure);
    }
    canvas.restore();
  }

  void _drawFigure(Canvas canvas, MCOImageV4Figure figure) {
    switch (figure) {
      case MCOImageV4Dot(:final point, :final style):
        final stroke = style.strokeColor;
        if (stroke == null) return;
        canvas.drawCircle(
          _point(point),
          style.strokeWidth / 2,
          Paint()
            ..isAntiAlias = antiAlias
            ..style = PaintingStyle.fill
            ..color = _color(stroke),
        );
      case MCOImageV4Line(:final start, :final end, :final style):
        final paint = _strokePaint(style);
        if (paint == null) return;
        canvas.drawLine(_point(start), _point(end), paint);
      case MCOImageV4Rect(
        :final first,
        :final second,
        :final third,
        :final style,
      ):
        final corners = _rectCorners(first, second, third);
        final path = Path()
          ..moveTo(corners[0].dx, corners[0].dy)
          ..lineTo(corners[1].dx, corners[1].dy)
          ..lineTo(corners[2].dx, corners[2].dy)
          ..lineTo(corners[3].dx, corners[3].dy);
        _drawPath(canvas, path, style, closedStroke: true);
      case MCOImageV4Ellipse(
        :final first,
        :final second,
        :final third,
        :final style,
      ):
        final metrics = _ellipseMetrics(first, second, third);
        if (metrics == null) return;
        if (metrics.semiMinor < 0.5) {
          final path = Path()
            ..moveTo(_point(first).dx, _point(first).dy)
            ..lineTo(_point(second).dx, _point(second).dy);
          _drawPath(canvas, path, style, closedStroke: false);
          return;
        }
        final path = Path()
          ..addOval(
            Rect.fromLTWH(
              -metrics.semiMajor,
              -metrics.semiMinor,
              metrics.semiMajor * 2,
              metrics.semiMinor * 2,
            ),
          );
        canvas.save();
        canvas
          ..translate(metrics.center.dx, metrics.center.dy)
          ..rotate(metrics.angle);
        _drawPath(canvas, path, style, closedStroke: true);
        canvas.restore();
      case MCOImageV4Path(:final points, :final closed, :final style):
        if (points.isEmpty) return;
        final path = Path()..moveTo(points.first.x + 0.5, points.first.y + 0.5);
        for (final point in points.skip(1)) {
          path.lineTo(point.x + 0.5, point.y + 0.5);
        }
        _drawPath(canvas, path, style, closedStroke: closed);
      case MCOImageV4Wave(
        :final start,
        :final end,
        :final depth,
        :final closed,
        :final style,
      ):
        final startOffset = _point(start);
        final endOffset = _point(end);
        final dx = endOffset.dx - startOffset.dx;
        final dy = endOffset.dy - startOffset.dy;
        final length = math.sqrt(dx * dx + dy * dy);
        if (length == 0) return;
        final midpoint = Offset(
          (startOffset.dx + endOffset.dx) / 2,
          (startOffset.dy + endOffset.dy) / 2,
        );
        final normal = Offset(-dy / length, dx / length);
        final control = midpoint + normal * (depth * 2);
        final path = Path()
          ..moveTo(startOffset.dx, startOffset.dy)
          ..quadraticBezierTo(
            control.dx,
            control.dy,
            endOffset.dx,
            endOffset.dy,
          );
        _drawPath(canvas, path, style, closedStroke: closed);
      case MCOImageV4Text() && final textFigure:
        final stroke = textFigure.style.strokeColor;
        final fill = textFigure.style.fillColor;
        if (stroke == null && fill == null) return;
        final origin = _point(textFigure.origin);
        final painter = _painterFor(
          textFigure,
          size: document.width,
          color: stroke == null ? const Color(0x00000000) : _color(stroke),
        );
        if (fill != null) {
          canvas.drawRect(
            Rect.fromLTWH(origin.dx, origin.dy, painter.width, painter.height),
            Paint()
              ..isAntiAlias = antiAlias
              ..style = PaintingStyle.fill
              ..color = _color(fill),
          );
        }
        if (stroke != null) painter.paint(canvas, origin);
      case MCOImageV4Group(:final figures):
        for (final child in figures) {
          if (!child.visible) continue;
          _drawFigure(canvas, child);
        }
      case MCOImageV4RasterLayer(
        :final x,
        :final y,
        :final width,
        :final height,
        :final pixels,
        :final transparentColor,
      ):
        final picture = McoimgRasterPictureCache.pictureFor(
          width: width,
          height: height,
          pixels: pixels,
          transparentColor: transparentColor,
          colorFor: _profileColor,
          key: document.paletteProfile,
        );
        canvas.save();
        canvas.translate(x.toDouble(), y.toDouble());
        canvas.drawPicture(picture);
        canvas.restore();
    }
  }

  void _drawPath(
    Canvas canvas,
    Path path,
    MCOImageV4Style style, {
    required bool closedStroke,
  }) {
    final fill = style.fillColor;
    if (fill != null) {
      final fillPath = Path.from(path)
        ..close()
        ..fillType = PathFillType.nonZero;
      canvas.drawPath(
        fillPath,
        Paint()
          ..isAntiAlias = antiAlias
          ..style = PaintingStyle.fill
          ..color = _color(fill),
      );
    }
    final strokePaint = _strokePaint(style);
    if (strokePaint != null) {
      final strokePath = closedStroke ? (Path.from(path)..close()) : path;
      canvas.drawPath(strokePath, strokePaint);
    }
  }

  Paint? _strokePaint(MCOImageV4Style style) {
    final stroke = style.strokeColor;
    if (stroke == null) return null;
    return Paint()
      ..isAntiAlias = antiAlias
      ..style = PaintingStyle.stroke
      ..strokeWidth = style.strokeWidth.toDouble()
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter
      ..color = _color(stroke);
  }

  Color _color(int localIndex) {
    if (localIndex < 0 || localIndex >= document.palette.length) {
      return const Color(0xff000000);
    }
    return _profileColor(document.palette[localIndex]);
  }

  Color _profileColor(int color) {
    if (document.paletteProfile.isDynamic) {
      if (color < 0 || color >= MCOImageDynamicPalette.global512.length) {
        return const Color(0xff000000);
      }
      return MCOImageDynamicPalette.global512[color];
    }
    final palette = MCOImagePalette.colorsFor(document.paletteProfile);
    if (color < 0 || color >= palette.length) return const Color(0xff000000);
    return palette[color];
  }

  static Offset _point(MCOImageV4Point point) =>
      Offset(point.x + 0.5, point.y + 0.5);

  static List<Offset> _rectCorners(
    MCOImageV4Point first,
    MCOImageV4Point second,
    MCOImageV4Point third,
  ) {
    final a = _point(first);
    final b = _point(third);
    final c = _point(second);
    final d = Offset(a.dx + c.dx - b.dx, a.dy + c.dy - b.dy);
    return <Offset>[a, b, c, d];
  }

  static _EllipseMetrics? _ellipseMetrics(
    MCOImageV4Point first,
    MCOImageV4Point second,
    MCOImageV4Point third,
  ) {
    final a = _point(first);
    final b = _point(second);
    final c = _point(third);
    final dx = b.dx - a.dx;
    final dy = b.dy - a.dy;
    final length = math.sqrt(dx * dx + dy * dy);
    if (length == 0) return null;
    final center = Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);
    final ux = dx / length;
    final uy = dy / length;
    final vx = -uy;
    final vy = ux;
    final relX = c.dx - center.dx;
    final relY = c.dy - center.dy;
    return _EllipseMetrics(
      center: center,
      semiMajor: length / 2,
      semiMinor: (relX * vx + relY * vy).abs(),
      angle: math.atan2(dy, dx),
    );
  }

  static TextPainter _painterFor(
    MCOImageV4Text figure, {
    required int size,
    required Color color,
  }) {
    final width = figure.resolvedWidth(size).toDouble();
    return TextPainter(
      text: TextSpan(
        text: figure.text,
        style: McoimgTextRendering.styleFor(
          fontSize: figure.fontSize.toDouble(),
          color: color,
        ),
      ),
      textAlign: McoimgTextRendering.alignFor(figure.align),
      textDirection: TextDirection.ltr,
      strutStyle: McoimgTextRendering.strutFor(figure.fontSize),
    )..layout(minWidth: width, maxWidth: width);
  }

  @override
  bool shouldRepaint(covariant McoimgVectorPainter oldDelegate) =>
      oldDelegate.document != document || oldDelegate.antiAlias != antiAlias;
}

class _EllipseMetrics {
  final Offset center;
  final double semiMajor;
  final double semiMinor;
  final double angle;

  const _EllipseMetrics({
    required this.center,
    required this.semiMajor,
    required this.semiMinor,
    required this.angle,
  });
}

/// Recorded raster pictures, one rectangle per run of equal pixels in a row,
/// in pixel units. Painting a cached picture replaces one draw call per pixel
/// on every frame; the geometry is the same.
abstract final class McoimgRasterPictureCache {
  static const int _limit = 48;
  static final Map<int, _RasterPicture> _pictures = <int, _RasterPicture>{};

  static ui.Picture pictureFor({
    required int width,
    required int height,
    required List<int> pixels,
    required int? transparentColor,
    required Color Function(int pixel) colorFor,
    required Object key,
  }) {
    final cacheKey = Object.hash(
      key,
      width,
      height,
      transparentColor,
      Object.hashAll(pixels),
    );
    final cached = _pictures.remove(cacheKey);
    // The hash only finds the entry; the content decides, so a collision
    // never shows another picture.
    if (cached != null &&
        cached.key == key &&
        cached.width == width &&
        cached.height == height &&
        cached.transparentColor == transparentColor &&
        listEquals(cached.pixels, pixels)) {
      _pictures[cacheKey] = cached;
      return cached.picture;
    }
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final paint = Paint()
      ..isAntiAlias = false
      ..style = PaintingStyle.fill;
    for (var y = 0; y < height; y++) {
      var x = 0;
      while (x < width) {
        final pixel = pixels[y * width + x];
        var end = x + 1;
        while (end < width && pixels[y * width + end] == pixel) {
          end++;
        }
        if (transparentColor == null || pixel != transparentColor) {
          paint.color = colorFor(pixel);
          canvas.drawRect(
            Rect.fromLTWH(x.toDouble(), y.toDouble(), (end - x).toDouble(), 1),
            paint,
          );
        }
        x = end;
      }
    }
    final picture = recorder.endRecording();
    _pictures[cacheKey] = _RasterPicture(
      key: key,
      width: width,
      height: height,
      transparentColor: transparentColor,
      pixels: List<int>.unmodifiable(pixels),
      picture: picture,
    );
    while (_pictures.length > _limit) {
      _pictures.remove(_pictures.keys.first);
    }
    return picture;
  }
}

class _RasterPicture {
  final Object key;
  final int width;
  final int height;
  final int? transparentColor;
  final List<int> pixels;
  final ui.Picture picture;

  const _RasterPicture({
    required this.key,
    required this.width,
    required this.height,
    required this.transparentColor,
    required this.pixels,
    required this.picture,
  });
}

/// Text layout shared by the painter and the editor's on-canvas field.
abstract final class McoimgTextRendering {
  static const String fontFamily = 'Inter';
  static const double _ascent = 0.969;
  static const double _descent = 0.241;
  static const double _capHeight = 0.727;
  static const double _strutScale = _capHeight / (_ascent - _descent);

  static int lineBoxFor(int fontSize) =>
      (fontSize * (_capHeight + 2 * _descent)).ceil();

  static TextStyle styleFor({required double fontSize, required Color color}) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: fontSize,
      color: color,
      fontWeight: FontWeight.normal,
      fontStyle: FontStyle.normal,
      letterSpacing: 0,
      decoration: TextDecoration.none,
    );
  }

  static StrutStyle strutFor(int fontSize) {
    final strutFontSize = fontSize * _strutScale;
    return StrutStyle(
      fontFamily: fontFamily,
      fontSize: strutFontSize,
      height: lineBoxFor(fontSize) / strutFontSize,
      leading: 0,
      leadingDistribution: TextLeadingDistribution.even,
      forceStrutHeight: true,
    );
  }

  static TextAlign alignFor(MCOImageV4TextAlign align) => switch (align) {
    MCOImageV4TextAlign.left => TextAlign.left,
    MCOImageV4TextAlign.center => TextAlign.center,
    MCOImageV4TextAlign.right => TextAlign.right,
  };
}

void _paintCheckerboard(Canvas canvas, Size size) {
  const double cell = 8;
  final light = Paint()..color = const Color(0xFFFFFFFF);
  final dark = Paint()..color = const Color(0xFFCCCCCC);
  canvas.drawRect(Offset.zero & size, light);
  final cols = (size.width / cell).ceil();
  final rows = (size.height / cell).ceil();
  for (var y = 0; y < rows; y++) {
    for (var x = 0; x < cols; x++) {
      if ((x + y).isEven) continue;
      canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, cell, cell), dark);
    }
  }
}
