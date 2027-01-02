import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/mesh_theme.dart';

/// Line chart of telemetry replies, one point per reply from left to right,
/// on an axis with round ticks. [values] has null where a reply didn't carry
/// the value. A visit start in [breaks] gets a dashed line and no line joins
/// across it.
class TelemetryChart extends StatelessWidget {
  final List<double?> values;

  /// Smallest range the axis shows, so one step (0.01 V) doesn't fill the
  /// chart.
  final double minSpan;
  final Set<int> breaks;
  final String startLabel;
  final String endLabel;
  final String semanticsLabel;

  const TelemetryChart({
    super.key,
    required this.values,
    required this.startLabel,
    required this.endLabel,
    required this.semanticsLabel,
    this.minSpan = 0,
    this.breaks = const {},
  });

  @override
  Widget build(BuildContext context) {
    final textScaler = MediaQuery.textScalerOf(context);
    return Semantics(
      label: semanticsLabel,
      image: true,
      child: LayoutBuilder(
        builder: (context, constraints) => CustomPaint(
          size: Size(constraints.maxWidth, 168 + textScaler.scale(12) * 2),
          painter: _TelemetryChartPainter(
            chart: this,
            scheme: Theme.of(context).colorScheme,
            textScaler: textScaler,
            textDirection: Directionality.of(context),
          ),
        ),
      ),
    );
  }
}

/// Round ticks around [lo]..[hi]: 1, 2 or 5 times a power of ten.
({double lo, double hi, List<double> ticks, int decimals}) niceScale(
  double lo,
  double hi, {
  double minSpan = 0,
  int maxTicks = 5,
}) {
  if (hi - lo < minSpan) {
    final mid = (lo + hi) / 2;
    lo = mid - minSpan / 2;
    hi = mid + minSpan / 2;
  }
  if (hi - lo < 1e-9) {
    final pad = math.max(hi.abs() * 0.01, 0.5);
    lo -= pad;
    hi += pad;
  }
  final raw = (hi - lo) / 4;
  final magnitude = math
      .pow(10, (math.log(raw) / math.ln10).floor())
      .toDouble();
  final candidates = [1, 2, 5, 10, 20].map((k) => k * magnitude).toList();
  var i = candidates.indexWhere((c) => c >= raw);
  if (i < 0) i = candidates.length - 1;
  late double step;
  late double start;
  late double end;
  for (; i < candidates.length; i++) {
    step = candidates[i];
    start = (lo / step + 1e-9).floorToDouble() * step;
    end = (hi / step - 1e-9).ceilToDouble() * step;
    if ((end - start) / step <= maxTicks) break;
  }
  final ticks = <double>[];
  for (var v = start; v <= end + step / 2; v += step) {
    ticks.add(double.parse(v.toStringAsFixed(6)));
  }
  final stepText = double.parse(step.toStringAsFixed(6)).toString();
  final decimals = stepText.contains('.') && !stepText.endsWith('.0')
      ? stepText.split('.')[1].length
      : 0;
  return (lo: start, hi: end, ticks: ticks, decimals: decimals);
}

class _TelemetryChartPainter extends CustomPainter {
  final TelemetryChart chart;
  final ColorScheme scheme;
  final TextScaler textScaler;
  final TextDirection textDirection;

  _TelemetryChartPainter({
    required this.chart,
    required this.scheme,
    required this.textScaler,
    required this.textDirection,
  });

  TextPainter _text(String text, {double maxWidth = double.infinity}) =>
      TextPainter(
        text: TextSpan(
          text: text,
          style: MeshTheme.mono(fontSize: 12, color: scheme.onSurfaceVariant),
        ),
        textDirection: textDirection,
        textScaler: textScaler,
        maxLines: 1,
        ellipsis: '…',
      )..layout(maxWidth: maxWidth);

  @override
  void paint(Canvas canvas, Size size) {
    final background = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(MeshRadii.sm),
    );
    canvas.drawRRect(background, Paint()..color = scheme.surfaceContainerHigh);
    final values = chart.values;
    final present = values.whereType<double>();
    final labelHeight = textScaler.scale(12) * 1.4;
    final scale = present.isEmpty
        ? null
        : niceScale(
            present.reduce(math.min),
            present.reduce(math.max),
            minSpan: chart.minSpan,
            maxTicks: math.max(
              2,
              ((size.height - 40) / (labelHeight + 14)).floor(),
            ),
          );
    final tickLabels = [
      for (final t in scale?.ticks ?? const <double>[])
        _text(t.toStringAsFixed(scale!.decimals)),
    ];
    final left = tickLabels.map((l) => l.width).fold(0.0, math.max);
    final bottom = _text(chart.startLabel).height + 10;
    final plot = Rect.fromLTRB(
      left + 18,
      12,
      size.width - 12,
      size.height - bottom,
    );

    double y(double v) => scale == null
        ? plot.center.dy
        : plot.bottom - plot.height * (v - scale.lo) / (scale.hi - scale.lo);
    final grid = Paint()
      ..color = scheme.outlineVariant
      ..strokeWidth = 1;
    for (final (i, t) in (scale?.ticks ?? const <double>[]).indexed) {
      final ty = y(t);
      canvas.drawLine(Offset(plot.left, ty), Offset(plot.right, ty), grid);
      final label = tickLabels[i];
      label.paint(
        canvas,
        Offset(plot.left - 8 - label.width, ty - label.height / 2),
      );
    }

    final count = values.length;
    double x(int i) =>
        count < 2 ? plot.center.dx : plot.left + plot.width * i / (count - 1);

    // Visit starts: a dashed line between the two replies.
    final separator = Paint()
      ..color = scheme.outline
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    for (final i in chart.breaks) {
      if (i <= 0 || i >= count) continue;
      final bx = (x(i - 1) + x(i)) / 2;
      for (var dy = plot.top; dy < plot.bottom; dy += 6) {
        canvas.drawLine(
          Offset(bx, dy),
          Offset(bx, math.min(dy + 3, plot.bottom)),
          separator,
        );
      }
    }

    // Segments: replies in a row that carry the value, within one visit.
    final segments = <List<Offset>>[];
    var current = <Offset>[];
    for (var i = 0; i < count; i++) {
      final v = values[i];
      if (v == null || chart.breaks.contains(i)) {
        if (current.isNotEmpty) segments.add(current);
        current = <Offset>[];
      }
      if (v != null) current.add(Offset(x(i), y(v)));
    }
    if (current.isNotEmpty) segments.add(current);

    final stroke = Paint()
      ..color = scheme.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    for (final points in segments) {
      if (points.length == 1) {
        _dot(canvas, points.first);
        continue;
      }
      final area = Path()..moveTo(points.first.dx, plot.bottom);
      for (final p in points) {
        area.lineTo(p.dx, p.dy);
      }
      area
        ..lineTo(points.last.dx, plot.bottom)
        ..close();
      canvas.drawPath(
        area,
        Paint()..color = scheme.primary.withValues(alpha: 0.14),
      );
      final path = Path()..moveTo(points.first.dx, points.first.dy);
      for (final p in points.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(path, stroke);
    }
    // The newest reply gets a dot.
    final last = count == 0 ? null : values[count - 1];
    if (last != null) _dot(canvas, Offset(x(count - 1), y(last)));

    // On a narrow chart the start time is cut short, not drawn past the edge.
    final start = _text(chart.startLabel, maxWidth: plot.width);
    final end = _text(chart.endLabel);
    final labelY = size.height - start.height - 4;
    start.paint(canvas, Offset(plot.left, labelY));
    if (plot.left + start.width + 12 < plot.right - end.width) {
      end.paint(canvas, Offset(plot.right - end.width, labelY));
    }
  }

  void _dot(Canvas canvas, Offset p) {
    canvas.drawCircle(p, 3.6, Paint()..color = scheme.primary);
    canvas.drawCircle(
      p,
      3.6,
      Paint()
        ..color = scheme.surfaceContainerHigh
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
  }

  @override
  bool shouldRepaint(_TelemetryChartPainter old) =>
      old.chart != chart ||
      old.scheme != scheme ||
      old.textScaler != textScaler;
}
