import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/mesh_theme.dart';
import 'mesh_ui.dart';

/// A row of a [TelemetryTable]: a reply (its time and one text per column),
/// or a day heading when [cells] is null.
class TelemetryTableRow {
  final String time;
  final List<String>? cells;

  const TelemetryTableRow(this.time, this.cells);
  const TelemetryTableRow.day(String day) : time = day, cells = null;
}

/// Replies as a table: the time column and the column names stay in view
/// while the values scroll, sideways and, past 320 px of rows, up and down.
class TelemetryTable extends StatefulWidget {
  final String timeHeader;
  final List<String> headers;
  final List<TelemetryTableRow> rows;

  const TelemetryTable({
    super.key,
    required this.timeHeader,
    required this.headers,
    required this.rows,
  });

  @override
  State<TelemetryTable> createState() => _TelemetryTableState();
}

class _TelemetryTableState extends State<TelemetryTable> {
  final ScrollController _head = ScrollController();
  final ScrollController _body = ScrollController();
  final ScrollController _bar = ScrollController();

  // Text widths, kept between builds: the page rebuilds for every request.
  final Map<(String, TextStyle), double> _widths = {};
  TextScaler? _widthsScaler;

  @override
  void initState() {
    super.initState();
    // The column names and the scrollbar follow the values sideways, and
    // the values follow the scrollbar.
    _body.addListener(() {
      if (_head.hasClients) _head.jumpTo(_body.offset);
      if (_bar.hasClients && _bar.offset != _body.offset) {
        _bar.jumpTo(_body.offset);
      }
    });
    _bar.addListener(() {
      if (_body.hasClients && _body.offset != _bar.offset) {
        _body.jumpTo(_bar.offset);
      }
    });
  }

  @override
  void dispose() {
    _head.dispose();
    _body.dispose();
    _bar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final textScaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    final headStyle = theme.textTheme.labelMedium!.copyWith(
      color: scheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );
    final cellStyle = MeshTheme.mono(fontSize: 13, color: scheme.onSurface);
    final dayStyle = headStyle.copyWith(color: scheme.primary);

    if (_widthsScaler != textScaler) {
      _widths.clear();
      _widthsScaler = textScaler;
    }
    double widthOf(String text, TextStyle style) =>
        _widths.putIfAbsent((text, style), () {
          final painter = TextPainter(
            text: TextSpan(text: text, style: style),
            textDirection: direction,
            textScaler: textScaler,
            maxLines: 1,
          )..layout();
          final width = painter.width;
          painter.dispose();
          return width;
        });

    const pad = 12.0;
    var timeWidth = widthOf(widget.timeHeader, headStyle);
    final widths = [for (final h in widget.headers) widthOf(h, headStyle)];
    for (final row in widget.rows) {
      final cells = row.cells;
      timeWidth = math.max(
        timeWidth,
        widthOf(row.time, cells == null ? dayStyle : cellStyle),
      );
      if (cells == null) continue;
      for (var i = 0; i < widths.length; i++) {
        widths[i] = math.max(widths[i], widthOf(cells[i], cellStyle));
      }
    }
    timeWidth += pad * 2;
    final rowHeight = textScaler.scale(13) * 1.5 + 16;
    final line = BorderSide(color: scheme.outlineVariant);

    Widget cell(String text, double width, TextStyle style, {bool end = true}) {
      return Container(
        width: width,
        height: rowHeight,
        padding: const EdgeInsets.symmetric(horizontal: pad),
        alignment: end
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        child: Text(text, maxLines: 1, softWrap: false, style: style),
      );
    }

    Widget values(List<String> texts, TextStyle style) => Row(
      children: [
        for (final (i, text) in texts.indexed)
          cell(text, widths[i] + pad * 2, style),
      ],
    );

    final dayFill = scheme.surfaceContainerHighest;
    final valuesWidth = widths.fold(0.0, (a, w) => a + w + pad * 2);
    final body = SingleChildScrollView(
      // Clamping, so a drag past either end is reported and can move the page.
      physics: const ClampingScrollPhysics(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(border: Border(right: line)),
            child: Column(
              children: [
                for (final row in widget.rows)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: row.cells == null ? dayFill : null,
                      border: Border(top: line),
                    ),
                    // A reply's time is read with its values; a day is a
                    // heading.
                    child: row.cells == null
                        ? Semantics(
                            header: true,
                            child: cell(
                              row.time,
                              timeWidth,
                              dayStyle,
                              end: false,
                            ),
                          )
                        : ExcludeSemantics(
                            child: cell(
                              row.time,
                              timeWidth,
                              cellStyle,
                              end: false,
                            ),
                          ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _body,
              scrollDirection: Axis.horizontal,
              // Clamping, so the column names never spring away from the
              // values.
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final row in widget.rows)
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: row.cells == null ? dayFill : null,
                        border: Border(top: line),
                      ),
                      child: switch (row.cells) {
                        null => SizedBox(width: valuesWidth, height: rowHeight),
                        // One sentence per reply for screen readers: the
                        // time, then each name with its value.
                        final cells => Semantics(
                          container: true,
                          label: [
                            row.time,
                            for (final (i, text) in cells.indexed)
                              if (text.isNotEmpty) '${widget.headers[i]} $text',
                          ].join(', '),
                          child: ExcludeSemantics(
                            child: values(cells, cellStyle),
                          ),
                        ),
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    return MeshCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(border: Border(right: line)),
                child: cell(
                  widget.timeHeader,
                  timeWidth,
                  headStyle,
                  end: false,
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: _head,
                  scrollDirection: Axis.horizontal,
                  // Moved by the values under it.
                  physics: const NeverScrollableScrollPhysics(),
                  child: ExcludeSemantics(
                    child: values(widget.headers, headStyle),
                  ),
                ),
              ),
            ],
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 320),
            // At either end of the rows, the rest of a drag scrolls the page
            // the table is in, so the table doesn't trap the finger.
            child: NotificationListener<OverscrollNotification>(
              onNotification: (notification) {
                final page = Scrollable.maybeOf(context)?.position;
                if (page != null &&
                    notification.metrics.axis == Axis.vertical &&
                    notification.dragDetails != null) {
                  page.jumpTo(
                    (page.pixels + notification.overscroll).clamp(
                      page.minScrollExtent,
                      page.maxScrollExtent,
                    ),
                  );
                }
                return false;
              },
              // No stretch or glow at the ends: the page moves there.
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(
                  context,
                ).copyWith(overscroll: false),
                child: body,
              ),
            ),
          ),
          // A scrollbar for the values, under the rows: the sideways scroll
          // view is inside the rows, so one there would sit under the last
          // row, out of view. With a mouse it is the way to scroll sideways.
          LayoutBuilder(
            builder: (context, constraints) {
              if (valuesWidth <= constraints.maxWidth - timeWidth) {
                return const SizedBox.shrink();
              }
              return Padding(
                padding: EdgeInsetsDirectional.only(start: timeWidth),
                child: DecoratedBox(
                  decoration: BoxDecoration(border: Border(top: line)),
                  child: ExcludeSemantics(
                    child: Scrollbar(
                      controller: _bar,
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        controller: _bar,
                        scrollDirection: Axis.horizontal,
                        physics: const ClampingScrollPhysics(),
                        child: SizedBox(width: valuesWidth, height: 12),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
