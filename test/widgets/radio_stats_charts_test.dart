import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/widgets/radio_stats_charts.dart';

/// Keeps the bars a painter draws; the rest (grid, labels) is ignored.
class _Canvas implements Canvas {
  final bars = <Rect>[];

  @override
  void drawRRect(RRect rrect, Paint paint) => bars.add(rrect.outerRect);

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

List<Rect> _paint(List<List<int>?> groups) {
  final canvas = _Canvas();
  RadioStatsBarPainter(
    groups: groups,
    colors: const [Colors.blue, Colors.orange],
    minTop: 2,
    style: const RadioStatsChartStyle(
      axis: TextStyle(fontSize: 12),
      grid: Colors.grey,
      unit: 'u',
      start: 'a',
      middle: 'b',
      end: 'c',
    ),
    waiting: false,
  ).paint(canvas, const Size(240, 160));
  return canvas.bars;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a stack is as tall as a single bar of the same total', () {
    final bars = _paint([
      [1, 1],
      [2, 0],
    ]);
    expect(bars, hasLength(3));
    final [lower, upper, single] = bars;
    expect(upper.top, moreOrLessEquals(single.top));
    expect(lower.bottom, moreOrLessEquals(single.bottom));
    // The 2 px gap comes out of both parts alike.
    expect(lower.top - upper.bottom, moreOrLessEquals(2));
    expect(lower.height, moreOrLessEquals(upper.height));
  });

  test('a stack at most twice as tall as its gaps drops them', () {
    // About 3 px for two parts and one 2 px gap.
    final bars = _paint([
      [1, 1],
      [80, 0],
    ]);
    expect(bars, hasLength(3));
    final [lower, upper, single] = bars;
    expect(lower.top, moreOrLessEquals(upper.bottom));
    expect(lower.height, moreOrLessEquals(single.height / 80));
    expect(upper.height, moreOrLessEquals(single.height / 80));
  });

  test('an empty minute draws nothing', () {
    expect(
      _paint([
        [0, 0],
        null,
      ]),
      isEmpty,
    );
  });

  test('a small part keeps its share instead of vanishing', () {
    final bars = _paint([
      [40, 1],
    ]);
    expect(bars, hasLength(2));
    expect(bars[1].height, greaterThan(1));
    expect(bars[0].height / bars[1].height, moreOrLessEquals(40, epsilon: 1));
  });
}
