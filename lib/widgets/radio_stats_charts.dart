import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/mesh_theme.dart';
import 'mesh_ui.dart';

/// Axis text, grid colour and time labels shared by the Radio Stats charts.
class RadioStatsChartStyle {
  final TextStyle axis;
  final Color grid;

  /// What the values on the left are, shown above them.
  final String unit;
  final String start;
  final String middle;
  final String end;

  const RadioStatsChartStyle({
    required this.axis,
    required this.grid,
    required this.unit,
    required this.start,
    required this.middle,
    required this.end,
  });

  /// Axis text mono 12 (scaled with the text) in `onSurfaceVariant`, a
  /// recessive `outlineVariant` grid, and time labels from [span] back to
  /// now: "30min · 15min · now".
  factory RadioStatsChartStyle.of(
    BuildContext context, {
    required String unit,
    required Duration span,
  }) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    // Half of 3 min is "90s".
    String time(Duration d) => d.inSeconds % 60 != 0
        ? l10n.radioStats_axisSeconds(d.inSeconds)
        : l10n.radioStats_axisMinutes(d.inMinutes);
    return RadioStatsChartStyle(
      axis: MeshTheme.mono(
        fontSize: MediaQuery.textScalerOf(context).scale(12),
        color: scheme.onSurfaceVariant,
      ),
      grid: scheme.outlineVariant,
      unit: unit,
      start: time(span),
      middle: time(span ~/ 2),
      end: l10n.radioStats_axisNow,
    );
  }
}

/// A chart in a [MeshCard]: one semantics label for the whole chart, then
/// "Waiting for data" under it while [waiting], else the legend; [tail]
/// (a link row) ends the card after a divider.
class RadioStatsChartCard extends StatelessWidget {
  final CustomPainter painter;
  final double height;
  final String semanticLabel;
  final bool waiting;
  final List<RadioStatsLegendItem> legend;
  final Widget? tail;

  const RadioStatsChartCard({
    super.key,
    required this.painter,
    required this.height,
    required this.semanticLabel,
    this.waiting = false,
    this.legend = const [],
    this.tail,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    // Taller at large text, so the bigger axis labels leave room for data.
    final scale = MediaQuery.textScalerOf(context).scale(1);
    final chartHeight =
        height *
        (scale >= 2
            ? 1.5
            : scale > 1
            ? 1.15
            : 1);
    final chart = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          label: semanticLabel,
          image: true,
          child: SizedBox(
            height: chartHeight,
            child: CustomPaint(painter: painter),
          ),
        ),
        if (waiting || legend.isNotEmpty) const SizedBox(height: 8),
        if (waiting)
          Text(
            context.l10n.radioStats_waiting,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          )
        else if (legend.isNotEmpty)
          ExcludeSemantics(
            child: Wrap(
              spacing: 14,
              runSpacing: 4,
              children: [for (final item in legend) item],
            ),
          ),
      ],
    );
    final row = tail;
    if (row == null) return MeshCard(child: chart);
    return MeshCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(padding: const EdgeInsets.all(14), child: chart),
          const Divider(height: 1),
          row,
        ],
      ),
    );
  }
}

/// A coloured key and its label under a chart.
class RadioStatsLegendItem extends StatelessWidget {
  final Color color;
  final Size swatch;
  final double radius;
  final String label;

  const RadioStatsLegendItem({
    super.key,
    required this.color,
    required this.swatch,
    this.radius = 2,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: swatch.width,
          height: swatch.height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}

TextPainter _label(String text, TextStyle style) => TextPainter(
  text: TextSpan(text: text, style: style),
  textDirection: TextDirection.ltr,
)..layout();

/// Draws the unit, the grid with values from [hi] down to [lo] on the left
/// (left out while [waiting]) and the time labels under it; returns the
/// plot area.
Rect _paintFrame(
  Canvas canvas,
  Size size,
  RadioStatsChartStyle style, {
  required double lo,
  required double hi,
  required int steps,
  required bool waiting,
}) {
  final values = [
    for (var g = 0; g <= steps; g++)
      _label('${(hi - (hi - lo) * g / steps).round()}', style.axis),
  ];
  // Measured even while waiting, so the plot doesn't move when data comes.
  final labelWidth = values.map((t) => t.width).reduce(math.max) + 6;
  final start = _label(style.start, style.axis);
  final middle = _label(style.middle, style.axis);
  final end = _label(style.end, style.axis);
  final fontSize = style.axis.fontSize ?? 12;
  final unit = TextPainter(
    text: TextSpan(text: style.unit, style: style.axis),
    textDirection: TextDirection.ltr,
    maxLines: 2,
    ellipsis: '…',
  )..layout(maxWidth: size.width);
  unit.paint(canvas, Offset.zero);
  final plot = Rect.fromLTRB(
    labelWidth,
    unit.height + 4 + fontSize / 2,
    size.width - 2,
    size.height - end.height - 4,
  );
  final grid = Paint()
    ..color = style.grid
    ..strokeWidth = 1;
  for (var g = 0; g <= steps; g++) {
    final y = plot.top + plot.height * g / steps;
    canvas.drawLine(Offset(plot.left, y), Offset(plot.right, y), grid);
    if (!waiting) {
      final t = values[g];
      t.paint(canvas, Offset(plot.left - 6 - t.width, y - t.height / 2));
    }
  }
  final textTop = size.height - end.height;
  start.paint(canvas, Offset(plot.left, textTop));
  end.paint(canvas, Offset(plot.right - end.width, textTop));
  // The middle label only when it clears the other two.
  final middleLeft = plot.center.dx - middle.width / 2;
  if (middleLeft >= plot.left + start.width + 12 &&
      middleLeft + middle.width + 12 <= plot.right - end.width) {
    middle.paint(canvas, Offset(middleLeft, textTop));
  }
  for (final t in [...values, start, middle, end, unit]) {
    t.dispose();
  }
  return plot;
}

/// Noise floor readings as a line (broken where readings stop) and a dot
/// per packet at its RSSI, placed by time from [span] ago to [now].
class RadioStatsSignalPainter extends CustomPainter {
  final List<({DateTime at, int dbm})> noise;
  final List<({DateTime at, int dbm})> packets;
  final DateTime now;
  final Duration span;
  final Color noiseColor;
  final Color rssiColor;
  final RadioStatsChartStyle style;
  final bool waiting;

  /// Fewer grid lines, for large text.
  final bool sparse;

  RadioStatsSignalPainter({
    required this.noise,
    required this.packets,
    required this.now,
    required this.span,
    required this.noiseColor,
    required this.rssiColor,
    required this.style,
    required this.waiting,
    required this.sparse,
  });

  /// Readings come every second with Radio Stats on screen and every 30 s
  /// otherwise; a longer wait is missing data, not joined across.
  static const _maxGap = Duration(seconds: 45);

  @override
  void paint(Canvas canvas, Size size) {
    var minV = -120.0;
    var maxV = -80.0;
    for (final r in [...noise, ...packets]) {
      minV = math.min(minV, r.dbm.toDouble());
      maxV = math.max(maxV, r.dbm.toDouble());
    }
    var step = maxV - minV <= 40 ? 10.0 : 20.0;
    if (sparse) step *= 2;
    final lo = (minV / step).floorToDouble() * step;
    final hi = (maxV / step).ceilToDouble() * step;
    final plot = _paintFrame(
      canvas,
      size,
      style,
      lo: lo,
      hi: hi,
      steps: ((hi - lo) / step).round(),
      waiting: waiting,
    );
    if (waiting) return;
    double x(DateTime at) =>
        plot.right -
        now.difference(at).inMilliseconds / span.inMilliseconds * plot.width;
    double y(num v) => plot.bottom - (v - lo) / (hi - lo) * plot.height;

    final dot = Paint()..color = rssiColor;
    for (final p in packets) {
      canvas.drawCircle(Offset(x(p.at), y(p.dbm)), 3, dot);
    }

    final line = Paint()
      ..color = noiseColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final path = Path();
    for (var i = 0; i < noise.length; i++) {
      final r = noise[i];
      final joinsBefore = i > 0 && r.at.difference(noise[i - 1].at) <= _maxGap;
      final joinsAfter =
          i + 1 < noise.length && noise[i + 1].at.difference(r.at) <= _maxGap;
      if (joinsBefore) {
        path.lineTo(x(r.at), y(r.dbm));
      } else {
        path.moveTo(x(r.at), y(r.dbm));
        // A lone reading is a dot, as it has no line to draw.
        if (!joinsAfter) {
          canvas.drawCircle(
            Offset(x(r.at), y(r.dbm)),
            1.5,
            Paint()..color = noiseColor,
          );
        }
      }
    }
    canvas.drawPath(path, line);
  }

  // Rebuilt every second, and drawing the readings is cheap.
  @override
  bool shouldRepaint(RadioStatsSignalPainter oldDelegate) => true;
}

/// Bars, one per entry of [groups] (null for no data), each a stack of
/// [colors].length values from the bottom with a 2 px gap between them.
class RadioStatsBarPainter extends CustomPainter {
  final List<List<int>?> groups;
  final List<Color> colors;

  /// Smallest top of the scale, so a quiet chart isn't all full bars.
  final int minTop;

  final RadioStatsChartStyle style;
  final bool waiting;

  RadioStatsBarPainter({
    required this.groups,
    required this.colors,
    required this.minTop,
    required this.style,
    required this.waiting,
  });

  static const _niceTops = [2, 4, 6, 8, 10, 12, 16, 20, 30, 40, 50, 60, 80];

  static int _top(int value) {
    for (final t in _niceTops) {
      if (t >= value) return t;
    }
    return (value + 99) ~/ 100 * 100;
  }

  @override
  void paint(Canvas canvas, Size size) {
    var most = minTop;
    for (final g in groups) {
      if (g != null) most = math.max(most, g.fold(0, (a, b) => a + b));
    }
    final top = _top(most);
    final plot = _paintFrame(
      canvas,
      size,
      style,
      lo: 0,
      hi: top.toDouble(),
      steps: 2,
      waiting: waiting,
    );
    if (waiting) return;
    final barWidth = plot.width / groups.length;
    // Capped so the few bars of a short chart stay thin.
    final width = (barWidth - 2).clamp(1.0, 16.0);
    final radius = Radius.circular(math.min(2, width / 2));
    for (var i = 0; i < groups.length; i++) {
      final g = groups[i];
      if (g == null) continue;
      final left = plot.left + barWidth * i + (barWidth - width) / 2;
      // The gaps come out of every part in proportion, so a stack is as tall
      // as a single bar of the same total.
      final shown = g.take(colors.length).where((v) => v > 0);
      final total = shown.fold(0, (a, b) => a + b) / top * plot.height;
      final gaps = 2.0 * (shown.length - 1);
      final scale = gaps > 0 && total > gaps * 2 ? (total - gaps) / total : 1.0;
      final gap = scale == 1.0 ? 0.0 : 2.0;
      var base = plot.bottom;
      for (var j = 0; j < g.length && j < colors.length; j++) {
        final height = g[j] / top * plot.height * scale;
        if (height <= 0) continue;
        if (base < plot.bottom) base -= gap;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(left, base - height, width, height),
            radius,
          ),
          Paint()..color = colors[j],
        );
        base -= height;
      }
    }
  }

  @override
  bool shouldRepaint(RadioStatsBarPainter oldDelegate) => true;
}
