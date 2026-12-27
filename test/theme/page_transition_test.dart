import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/mcoimg_editor_screen.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/utils/route_transitions.dart';

const _page = Scaffold(body: Text('second'));

void main() {
  Future<void> pushRoute(WidgetTester tester, Route<void> route) async {
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        theme: MeshTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: Text('first')),
      ),
    );
    navigator.currentState!.push(route);
    await tester.pumpAndSettle();
    expect(find.text('first'), findsNothing);
  }

  Future<void> swipeFrom(WidgetTester tester, Offset start) async {
    await tester.timedDragFrom(
      start,
      const Offset(500, 0),
      const Duration(milliseconds: 300),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('an edge swipe goes back on iOS only', (tester) async {
    await pushRoute(tester, MaterialPageRoute(builder: (_) => _page));
    await swipeFrom(tester, const Offset(5, 300));
    final popped = debugDefaultTargetPlatformOverride == TargetPlatform.iOS;
    expect(find.text('first'), popped ? findsOneWidget : findsNothing);
    expect(find.text('second'), popped ? findsNothing : findsOneWidget);
  }, variant: TargetPlatformVariant.all());

  testWidgets('PopScope(canPop: false) blocks the edge swipe', (tester) async {
    await pushRoute(
      tester,
      MaterialPageRoute(
        builder: (_) => const PopScope(canPop: false, child: _page),
      ),
    );
    await swipeFrom(tester, const Offset(5, 300));
    expect(find.text('second'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('switching main tabs keeps its crossfade, without a swipe back', (
    tester,
  ) async {
    await pushRoute(tester, buildQuickSwitchRoute<void>(_page));
    await swipeFrom(tester, const Offset(5, 300));
    expect(find.text('second'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('a stroke from the left edge of the drawing canvas draws', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await pushRoute(
      tester,
      MaterialPageRoute(builder: (_) => const McoimgEditorScreen()),
    );
    final canvas = tester.getRect(find.byKey(const ValueKey('mcoimg-canvas')));
    expect(canvas.left, lessThan(18));
    final state = tester.state<McoimgEditorScreenState>(
      find.byType(McoimgEditorScreen),
    );
    final before = state.document;
    await tester.timedDragFrom(
      Offset(18, canvas.center.dy),
      const Offset(300, 0),
      const Duration(milliseconds: 300),
    );
    await tester.pumpAndSettle();
    expect(find.byType(McoimgEditorScreen), findsOneWidget);
    expect(state.document, isNot(same(before)));
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
