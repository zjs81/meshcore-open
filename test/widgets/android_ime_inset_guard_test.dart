import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/android_ime_inset_guard.dart';

const _screen = Size(400, 800);
const _keyboard = 300.0;
const _navBar = 48.0;

void main() {
  // FocusManager decides, once, at construction whether a resume restores
  // focus. Android and iOS do not. The override has to be set before the
  // test binding creates that manager, then cleared so each test starts
  // from the framework's default. The android variant sets it again before
  // [TestWidgetsFlutterBinding.reset], which is what would otherwise attach
  // the desktop listener.
  debugDefaultTargetPlatformOverride = TargetPlatform.android;
  TestWidgetsFlutterBinding.ensureInitialized();
  debugDefaultTargetPlatformOverride = null;

  setUp(() {
    PlatformInfo.debugIsAndroidOverride = true;
  });

  tearDown(() {
    PlatformInfo.debugIsAndroidOverride = null;
  });

  testWidgets('stopped activity drops focus and a stale keyboard inset', (
    tester,
  ) async {
    tester.view.physicalSize = _screen;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final focus = FocusNode();
    final controller = TextEditingController();
    addTearDown(focus.dispose);
    addTearDown(controller.dispose);

    await tester.pumpWidget(_harness(focus, controller));
    await tester.tap(find.byType(TextField));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'draft');
    _showKeyboard(tester);
    await tester.pump();

    expect(focus.hasFocus, isTrue);
    expect(_fieldBottom(tester), closeTo(_screen.height - _keyboard, 1));

    // A shade or a transient IME pause is `inactive` and must not dismiss.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump();
    expect(focus.hasFocus, isTrue);
    expect(_fieldBottom(tester), closeTo(_screen.height - _keyboard, 1));

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    expect(focus.hasFocus, isFalse);

    // Home / Recents. The engine reports the keyboard gone, then puts the
    // old keyboard height back with no IME on screen. Clearing the guard on
    // the zero frame would let that second report open the hole again.
    _goForeground(tester);
    tester.view.viewPadding = const FakeViewPadding(bottom: _navBar);
    tester.view.padding = const FakeViewPadding(bottom: _navBar);
    tester.view.viewInsets = FakeViewPadding.zero;
    await tester.pump();
    _showKeyboard(tester);
    await tester.pump();

    expect(focus.hasFocus, isFalse);
    expect(controller.text, 'draft');
    // SafeArea consumed the restored navigation-bar padding, so the field
    // sits on that bar rather than on a keyboard-sized hole or under it.
    expect(MediaQuery.viewInsetsOf(_field(tester)).bottom, 0);
    expect(_fieldBottom(tester), closeTo(_screen.height - _navBar, 1));

    await tester.tap(find.byType(TextField));
    await tester.pump();
    _showKeyboard(tester);
    await tester.pump();
    expect(focus.hasFocus, isTrue);
    expect(controller.text, 'draft');
    expect(_fieldBottom(tester), closeTo(_screen.height - _keyboard, 1));
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets(
    'closing the keyboard in the foreground still follows the inset',
    (tester) async {
      tester.view.physicalSize = _screen;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final focus = FocusNode();
      final controller = TextEditingController();
      addTearDown(focus.dispose);
      addTearDown(controller.dispose);

      await tester.pumpWidget(_harness(focus, controller));
      await tester.tap(find.byType(TextField));
      await tester.pump();
      tester.view.viewInsets = const FakeViewPadding(bottom: _keyboard);
      await tester.pump();

      focus.unfocus();
      await tester.pump();
      expect(focus.hasFocus, isFalse);
      expect(_fieldBottom(tester), closeTo(_screen.height - _keyboard, 1));

      tester.view.viewInsets = FakeViewPadding.zero;
      await tester.pump();
      expect(_fieldBottom(tester), closeTo(_screen.height, 1));
    },
    variant: TargetPlatformVariant.only(TargetPlatform.android),
  );
}

Widget _harness(FocusNode focus, TextEditingController controller) {
  return MaterialApp(
    builder: (context, child) => AndroidImeInsetGuard(child: child),
    home: Scaffold(
      body: Column(
        children: [
          const Expanded(child: SizedBox.expand()),
          SafeArea(
            top: false,
            child: TextField(focusNode: focus, controller: controller),
          ),
        ],
      ),
    ),
  );
}

void _goForeground(WidgetTester tester) {
  for (final state in const [
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
}

void _showKeyboard(WidgetTester tester) {
  // The open keyboard consumes the navigation bar, which is what Android
  // reports. The stale resume keeps that same report after the IME is gone.
  tester.view.viewPadding = const FakeViewPadding(bottom: _navBar);
  tester.view.padding = FakeViewPadding.zero;
  tester.view.viewInsets = const FakeViewPadding(bottom: _keyboard);
}

BuildContext _field(WidgetTester tester) =>
    tester.element(find.byType(TextField));

double _fieldBottom(WidgetTester tester) =>
    tester.getBottomLeft(find.byType(TextField)).dy;
