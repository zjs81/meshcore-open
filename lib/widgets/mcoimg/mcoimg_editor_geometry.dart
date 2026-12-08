import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

import '../../helpers/mcoimg/mcoimg_v4_codec.dart';
import '../../helpers/mcoimg/mcoimg_v4_model.dart';
import 'mcoimg_renderer.dart';

/// Editor geometry in logical canvas units (one unit per cell, a point at
/// `(x + 0.5, y + 0.5)`), matching [McoimgVectorPainter].
abstract final class McoimgEditorGeometry {
  static Offset center(MCOImageV4Point point) =>
      Offset(point.x + 0.5, point.y + 0.5);

  /// Control points of [figure], for moving and range checks.
  static List<MCOImageV4Point> pointsOf(MCOImageV4Figure figure) =>
      switch (figure) {
        MCOImageV4Dot(:final point) => [point],
        MCOImageV4Line(:final start, :final end) => [start, end],
        MCOImageV4AreaFigure(:final first, :final second, :final third) => [
          first,
          second,
          third,
        ],
        MCOImageV4Path(:final points) => points,
        MCOImageV4Wave(:final start, :final end) => [start, end],
        MCOImageV4Text(:final origin) => [origin],
        MCOImageV4Group(:final figures) => [
          for (final child in figures) ...pointsOf(child),
        ],
        MCOImageV4RasterLayer(:final x, :final y) => [MCOImageV4Point(x, y)],
      };

  /// Clamps a move of [figure] by ([dx], [dy]) so every control point stays
  /// in the coordinate range the v4 codec accepts.
  static (int, int) clampMove(
    MCOImageV4Figure figure,
    int dx,
    int dy, {
    required int width,
    required int height,
  }) {
    final mx = MCOImageV4Codec.coordinateMarginForCanvasSize(width);
    final my = MCOImageV4Codec.coordinateMarginForCanvasSize(height);
    final points = pointsOf(figure);
    if (points.isEmpty) return (dx, dy);
    final minX = points.map((p) => p.x).reduce(math.min);
    final maxX = points.map((p) => p.x).reduce(math.max);
    final minY = points.map((p) => p.y).reduce(math.min);
    final maxY = points.map((p) => p.y).reduce(math.max);
    return (
      dx.clamp(-mx - minX, width - 1 + mx - maxX),
      dy.clamp(-my - minY, height - 1 + my - maxY),
    );
  }

  /// Clamps a cell to the coordinate range.
  static MCOImageV4Point clampPoint(
    int x,
    int y, {
    required int width,
    required int height,
  }) {
    final mx = MCOImageV4Codec.coordinateMarginForCanvasSize(width);
    final my = MCOImageV4Codec.coordinateMarginForCanvasSize(height);
    return MCOImageV4Point(
      x.clamp(-mx, width - 1 + mx),
      y.clamp(-my, height - 1 + my),
    );
  }

  /// Ellipse through the centres of the cells [a] to [b]. The renderer (like
  /// upstream's) takes first → second as one axis and the third point's
  /// distance from that axis as the other semi-axis. The axis ends sit on
  /// cell centres, so the semi-axis across them is whole cells: the axis runs
  /// across the box's even span, which then fits exactly. When both spans are
  /// odd the ellipse reaches one cell above the box. Null when the box has no
  /// width or height.
  static MCOImageV4Ellipse? ellipseFromBox(
    MCOImageV4Point a,
    MCOImageV4Point b,
    MCOImageV4Style style,
  ) {
    final minX = math.min(a.x, b.x);
    final maxX = math.max(a.x, b.x);
    final minY = math.min(a.y, b.y);
    final maxY = math.max(a.y, b.y);
    final spanX = maxX - minX;
    final spanY = maxY - minY;
    if (spanX < 1 || spanY < 1) return null;
    final cx = (minX + maxX) ~/ 2;
    final cy = (minY + maxY) ~/ 2;
    final vertical = spanY.isOdd && spanX.isEven;
    return MCOImageV4Ellipse(
      first: vertical ? MCOImageV4Point(cx, minY) : MCOImageV4Point(minX, cy),
      second: vertical ? MCOImageV4Point(cx, maxY) : MCOImageV4Point(maxX, cy),
      third: vertical
          ? MCOImageV4Point(cx + spanX ~/ 2, cy)
          : MCOImageV4Point(cx, cy + (spanY + 1) ~/ 2),
      style: style,
    );
  }

  /// Rectangle with corners at cells [a] and [b], or null when flat.
  static MCOImageV4Rect? rectFromBox(
    MCOImageV4Point a,
    MCOImageV4Point b,
    MCOImageV4Style style,
  ) {
    if (a.x == b.x || a.y == b.y) return null;
    return MCOImageV4Rect(
      first: a,
      second: b,
      third: MCOImageV4Point(b.x, a.y),
      style: style,
    );
  }

  /// Default wave depth for a chord from [a] to [b]: a quarter of its length.
  static int defaultWaveDepth(MCOImageV4Point a, MCOImageV4Point b) {
    final dx = (b.x - a.x).toDouble();
    final dy = (b.y - a.y).toDouble();
    return math.max(1, (math.sqrt(dx * dx + dy * dy) / 4).round());
  }

  /// Outline of [figure] as the renderer draws it, without stroke width.
  static Path? outline(MCOImageV4Figure figure) {
    switch (figure) {
      case MCOImageV4Line(:final start, :final end):
        final a = center(start);
        final b = center(end);
        return Path()
          ..moveTo(a.dx, a.dy)
          ..lineTo(b.dx, b.dy);
      case MCOImageV4Rect(:final first, :final second, :final third):
        final a = center(first);
        final b = center(third);
        final c = center(second);
        final d = Offset(a.dx + c.dx - b.dx, a.dy + c.dy - b.dy);
        return Path()
          ..moveTo(a.dx, a.dy)
          ..lineTo(b.dx, b.dy)
          ..lineTo(c.dx, c.dy)
          ..lineTo(d.dx, d.dy)
          ..close();
      case MCOImageV4Ellipse(:final first, :final second, :final third):
        final a = center(first);
        final b = center(second);
        final c = center(third);
        final dx = b.dx - a.dx;
        final dy = b.dy - a.dy;
        final length = math.sqrt(dx * dx + dy * dy);
        if (length == 0) return null;
        final mid = Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);
        final minor =
            ((c.dx - mid.dx) * -dy + (c.dy - mid.dy) * dx).abs() / length;
        final matrix = Matrix4.identity()
          ..translateByDouble(mid.dx, mid.dy, 0, 1)
          ..rotateZ(math.atan2(dy, dx));
        return (Path()
              ..addOval(Rect.fromLTRB(-length / 2, -minor, length / 2, minor)))
            .transform(matrix.storage);
      case MCOImageV4Path(:final points, :final closed):
        if (points.isEmpty) return null;
        final first = center(points.first);
        final path = Path()..moveTo(first.dx, first.dy);
        for (final point in points.skip(1)) {
          final p = center(point);
          path.lineTo(p.dx, p.dy);
        }
        if (closed) path.close();
        return path;
      case MCOImageV4Wave(
        :final start,
        :final end,
        :final depth,
        :final closed,
      ):
        final a = center(start);
        final b = center(end);
        final dx = b.dx - a.dx;
        final dy = b.dy - a.dy;
        final length = math.sqrt(dx * dx + dy * dy);
        if (length == 0) return null;
        final mid = Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);
        final control = mid + Offset(-dy / length, dx / length) * (depth * 2);
        final path = Path()
          ..moveTo(a.dx, a.dy)
          ..quadraticBezierTo(control.dx, control.dy, b.dx, b.dy);
        if (closed) path.close();
        return path;
      case MCOImageV4Dot():
      case MCOImageV4Text():
      case MCOImageV4Group():
      case MCOImageV4RasterLayer():
        return null;
    }
  }

  /// Bounds of [figure] on a canvas [canvasWidth] cells wide, stroke
  /// included.
  static Rect bounds(MCOImageV4Figure figure, {required int canvasWidth}) {
    final half = figure.style.strokeWidth / 2;
    switch (figure) {
      case MCOImageV4Dot(:final point):
        return Rect.fromCircle(
          center: center(point),
          radius: math.max(half, .5),
        );
      case MCOImageV4Text():
        final size = textSize(figure, canvasWidth: canvasWidth);
        return Offset(figure.origin.x + 0.5, figure.origin.y + 0.5) & size;
      case MCOImageV4Group(:final figures):
        Rect? out;
        for (final child in figures) {
          final r = bounds(child, canvasWidth: canvasWidth);
          out = out == null ? r : out.expandToInclude(r);
        }
        return out ?? Rect.zero;
      case MCOImageV4RasterLayer(
        :final x,
        :final y,
        :final width,
        :final height,
      ):
        return Rect.fromLTWH(
          x.toDouble(),
          y.toDouble(),
          width.toDouble(),
          height.toDouble(),
        );
      default:
        final path = outline(figure);
        if (path == null) return Rect.zero;
        return path.getBounds().inflate(half);
    }
  }

  /// Laid-out size of a text figure: the area width and one line box per
  /// line.
  static Size textSize(MCOImageV4Text figure, {required int canvasWidth}) {
    final width = figure.resolvedWidth(canvasWidth).toDouble();
    final painter = TextPainter(
      text: TextSpan(
        text: figure.text,
        style: McoimgTextRendering.styleFor(
          fontSize: figure.fontSize.toDouble(),
          color: const Color(0xff000000),
        ),
      ),
      textAlign: McoimgTextRendering.alignFor(figure.align),
      textDirection: TextDirection.ltr,
      strutStyle: McoimgTextRendering.strutFor(figure.fontSize),
    )..layout(minWidth: width, maxWidth: width);
    final size = Size(width, painter.height);
    painter.dispose();
    return size;
  }

  /// Whether [position] touches [figure], allowing [tolerance] cells.
  static bool hits(
    MCOImageV4Figure figure,
    Offset position, {
    required int canvasWidth,
    double tolerance = 0.75,
  }) {
    switch (figure) {
      case MCOImageV4Dot():
      case MCOImageV4Text():
      case MCOImageV4RasterLayer():
        return bounds(
          figure,
          canvasWidth: canvasWidth,
        ).inflate(tolerance).contains(position);
      case MCOImageV4Group(:final figures):
        return figures.any(
          (child) =>
              child.visible &&
              hits(
                child,
                position,
                canvasWidth: canvasWidth,
                tolerance: tolerance,
              ),
        );
      default:
        final path = outline(figure);
        if (path == null) return false;
        if (figure.style.fillColor != null) {
          final filled = Path.from(path)
            ..close()
            ..fillType = ui.PathFillType.nonZero;
          if (filled.contains(position)) return true;
        }
        final reach = figure.style.strokeWidth / 2 + tolerance;
        for (final metric in path.computeMetrics()) {
          for (var d = 0.0; d <= metric.length; d += 0.25) {
            final tangent = metric.getTangentForOffset(d);
            if (tangent != null &&
                (tangent.position - position).distance <= reach) {
              return true;
            }
          }
        }
        return false;
    }
  }

  /// Cells of a line from ([x0], [y0]) to ([x1], [y1]) (Bresenham), so a
  /// fast stroke leaves no gaps.
  static Iterable<(int, int)> lineCells(int x0, int y0, int x1, int y1) sync* {
    final dx = (x1 - x0).abs();
    final dy = -(y1 - y0).abs();
    final sx = x0 < x1 ? 1 : -1;
    final sy = y0 < y1 ? 1 : -1;
    var err = dx + dy;
    var x = x0;
    var y = y0;
    while (true) {
      yield (x, y);
      if (x == x1 && y == y1) return;
      final e2 = 2 * err;
      if (e2 >= dy) {
        err += dy;
        x += sx;
      }
      if (e2 <= dx) {
        err += dx;
        y += sy;
      }
    }
  }
}
