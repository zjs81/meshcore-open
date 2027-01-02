import 'package:flutter_test/flutter_test.dart';

/// Controls that can't follow the guidelines, as they appear in the report.
final _exceptions = [
  // flutter_map's own gestures; the markers on the map have names.
  RegExp(r'scrollDown, scrollLeft, scrollRight, scrollUp'),
  // Eight squares have to fit next to each other.
  RegExp(r'label: "[a-h][1-8]'),
  // Buttons that only appear under a mouse pointer.
  RegExp(r'label: "More options".*sortKey'),
  // Hidden long press on a title.
  RegExp(r'actions: \[longPress\], flags: \[isHeader'),
];

/// What a screen reader, a large finger or weak eyes would stumble over on the
/// current screen: controls without a name, smaller than 48 x 48, or text with
/// too little contrast.
Future<List<String>> accessibilityProblems(WidgetTester tester) async {
  final problems = <String>[];
  for (final guideline in [
    labeledTapTargetGuideline,
    androidTapTargetGuideline,
    textContrastGuideline,
  ]) {
    final result = await guideline.evaluate(tester);
    for (final problem in (result.reason ?? '').split(
      RegExp(r'(?=SemanticsNode#)'),
    )) {
      if (problem.trim().isEmpty) continue;
      if (_exceptions.any((exception) => exception.hasMatch(problem))) continue;
      problems.add(problem.trim());
    }
  }
  return problems;
}
