import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meshcore_open/widgets/mesh_ui.dart';

void main() {
  Widget dot({required bool animate, bool ticking = true}) => MaterialApp(
    home: TickerMode(
      enabled: ticking,
      child: PulseDot(color: Colors.blue, animate: animate),
    ),
  );

  /// The dot's opacity at each frame drawn in two seconds at 60 Hz.
  Future<List<double>> frames(WidgetTester tester) async {
    final result = <double>[];
    var counting = true;
    void record(Duration _) {
      if (!counting) return;
      result.add(tester.widget<Opacity>(find.byType(Opacity)).opacity);
      tester.binding.addPostFrameCallback(record);
    }

    tester.binding.addPostFrameCallback(record);
    for (var i = 0; i < 120; i++) {
      await tester.pump(const Duration(microseconds: 16667));
    }
    counting = false;
    return result;
  }

  testWidgets('breathes in a few small steps a second', (tester) async {
    await tester.pumpWidget(dot(animate: true));
    final opacities = await frames(tester);

    expect(opacities.length, inInclusiveRange(18, 22));
    expect(opacities.reduce((a, b) => a < b ? a : b), lessThan(0.5));
    expect(opacities.reduce((a, b) => a > b ? a : b), 1.0);
    for (var i = 1; i < opacities.length; i++) {
      expect((opacities[i] - opacities[i - 1]).abs(), lessThan(0.12));
    }
  });

  testWidgets('draws nothing while still or on a hidden tab', (tester) async {
    await tester.pumpWidget(dot(animate: true));
    await tester.pumpWidget(dot(animate: true, ticking: false));
    expect(await frames(tester), isEmpty);

    await tester.pumpWidget(dot(animate: true));
    expect(await frames(tester), isNotEmpty);

    await tester.pumpWidget(dot(animate: false));
    expect(await frames(tester), isEmpty);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 1.0);
  });
}
