import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/widgets/telemetry_table.dart';

void main() {
  Future<void> pumpTable(WidgetTester tester, {int replies = 3}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(
            children: [
              const SizedBox(height: 200),
              TelemetryTable(
                timeHeader: 'Time',
                headers: const [
                  'Battery',
                  'MCU Temperature',
                  'Humidity',
                  'Pressure',
                  'Altitude',
                ],
                rows: [
                  const TelemetryTableRow.day('Today'),
                  for (var i = 0; i < replies; i++)
                    TelemetryTableRow('14:32:${10 + i}', [
                      '3.9${i}V',
                      '31.$i°C',
                      '6$i%',
                      '1012.$i hPa',
                      '41$i m',
                    ]),
                ],
              ),
              const SizedBox(height: 900),
            ],
          ),
        ),
      ),
    );
  }

  testWidgets('shows a day heading, the times and every value', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpTable(tester);
    expect(tester.takeException(), isNull);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('14:32:10'), findsOneWidget);
    expect(find.text('3.90V'), findsOneWidget);
    expect(find.text('412 m'), findsOneWidget);
  });

  testWidgets('the column names follow the values sideways, the time stays', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpTable(tester);
    final header = tester.getTopLeft(find.text('Humidity')).dx;
    final value = tester.getTopLeft(find.text('60%')).dx;
    final time = tester.getTopLeft(find.text('14:32:10')).dx;

    // A drag on the values, under the pinned header.
    await tester.dragFrom(const Offset(220, 330), const Offset(-80, 0));
    await tester.pump();
    expect(tester.getTopLeft(find.text('60%')).dx, lessThan(value));
    expect(
      tester.getTopLeft(find.text('Humidity')).dx - header,
      tester.getTopLeft(find.text('60%')).dx - value,
    );
    expect(tester.getTopLeft(find.text('14:32:10')).dx, time);
  });

  testWidgets('the scrollbar under the rows moves the values', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpTable(tester);
    final value = tester.getTopLeft(find.text('60%')).dx;
    await tester.drag(find.byType(Scrollbar), const Offset(-80, 0));
    await tester.pump();
    expect(tester.getTopLeft(find.text('60%')).dx, lessThan(value));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a table that fits has no scrollbar', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpTable(tester);
    expect(find.byType(Scrollbar), findsNothing);
  });

  testWidgets('a drag past the last row scrolls the page', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpTable(tester, replies: 40);
    final page = tester.state<ScrollableState>(find.byType(Scrollable).first);
    expect(page.position.pixels, 0);
    // The rows scroll first; once they end, the page takes the rest.
    for (var i = 0; i < 12; i++) {
      await tester.dragFrom(const Offset(220, 330), const Offset(0, -300));
      await tester.pump();
    }
    expect(page.position.pixels, greaterThan(0));
  });
}
