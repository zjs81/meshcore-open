import 'dart:ui' show SemanticsFlag;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/services/app_lock_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/app_lock_gate.dart';
import 'package:meshcore_open/widgets/app_lock_settings_section.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAuthenticator implements AppLockAuthenticator {
  AppLockAnswer answer = AppLockAnswer.accepted;
  int asked = 0;

  /// Runs while the system's prompt is open.
  VoidCallback? whileOpen;

  @override
  Future<AppLockAnswer> authenticate(AppLocalizations l10n) async {
    asked++;
    whileOpen?.call();
    return answer;
  }
}

final _l10n = lookupAppLocalizations(const Locale('en'));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('meshcore_open/app_lock');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final previewHidden = <bool>[];
  var supported = true;
  var systemLock = false;
  var systemLockOpened = 0;

  late AppSettingsService settings;
  late _FakeAuthenticator system;
  late AppLockService lock;
  late DateTime now;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    PlatformInfo.debugIsAndroidOverride = true;
    supported = true;
    systemLock = false;
    systemLockOpened = 0;
    previewHidden.clear();
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'isSupported':
          return supported;
        case 'hasSystemLock':
          return systemLock;
        case 'openSystemLock':
          systemLockOpened++;
        case 'hidePreview':
          previewHidden.add(call.arguments as bool);
      }
      return null;
    });
    settings = AppSettingsService();
    await settings.loadSettings();
    system = _FakeAuthenticator();
    now = DateTime(2027, 1, 2, 12);
  });

  tearDown(() {
    lock.dispose();
    messenger.setMockMethodCallHandler(channel, null);
    PlatformInfo.debugIsAndroidOverride = null;
  });

  /// Starts the app as after a cold start.
  Future<void> start({bool enabled = true, Duration? delay}) async {
    await settings.setAppLockEnabled(enabled);
    if (delay != null) await settings.setAppLockDelay(delay);
    lock = AppLockService(settings, authenticator: system, clock: () => now);
    await lock.initialize();
  }

  void leave() {
    lock.didChangeAppLifecycleState(AppLifecycleState.inactive);
    lock.didChangeAppLifecycleState(AppLifecycleState.hidden);
    lock.didChangeAppLifecycleState(AppLifecycleState.paused);
  }

  void comeBack() {
    lock.didChangeAppLifecycleState(AppLifecycleState.hidden);
    lock.didChangeAppLifecycleState(AppLifecycleState.inactive);
    lock.didChangeAppLifecycleState(AppLifecycleState.resumed);
  }

  test('is off by default and then never locks', () async {
    expect(AppSettingsService().settings.appLockEnabled, isFalse);
    await start(enabled: false);
    expect(lock.isLocked, isFalse);
    leave();
    now = now.add(const Duration(days: 1));
    comeBack();
    expect(lock.isLocked, isFalse);
  });

  test('is locked after a start and opens with the right person', () async {
    await start();
    expect(lock.isLocked, isTrue);
    system.answer = AppLockAnswer.refused;
    await lock.unlock(_l10n);
    expect(lock.isLocked, isTrue);
    system.answer = AppLockAnswer.tooManyAttempts;
    await lock.unlock(_l10n);
    expect(lock.isLocked, isTrue);
    expect(lock.lastAnswer, AppLockAnswer.tooManyAttempts);
    system.answer = AppLockAnswer.accepted;
    await lock.unlock(_l10n);
    expect(lock.isLocked, isFalse);
  });

  test('locks once the app was left for the chosen time', () async {
    await start(delay: const Duration(minutes: 5));
    await lock.unlock(_l10n);
    leave();
    now = now.add(const Duration(minutes: 4, seconds: 59));
    comeBack();
    expect(lock.isLocked, isFalse);
    leave();
    now = now.add(const Duration(minutes: 5));
    comeBack();
    expect(lock.isLocked, isTrue);
  });

  test('locks at once with no delay, and when the clock went back', () async {
    await start(delay: Duration.zero);
    await lock.unlock(_l10n);
    leave();
    comeBack();
    expect(lock.isLocked, isTrue);

    await settings.setAppLockDelay(const Duration(hours: 1));
    await lock.unlock(_l10n);
    leave();
    now = now.subtract(const Duration(minutes: 1));
    comeBack();
    expect(lock.isLocked, isTrue);
  });

  test('locks when it was closed while Android kept it running', () async {
    await start(delay: const Duration(hours: 1));
    await lock.unlock(_l10n);
    leave();
    lock.didChangeAppLifecycleState(AppLifecycleState.detached);
    comeBack();
    expect(lock.isLocked, isTrue);

    await lock.unlock(_l10n);
    leave();
    comeBack();
    expect(lock.isLocked, isFalse, reason: 'only left, within the delay');
  });

  test('the prompt itself does not count as leaving the app', () async {
    await start(delay: Duration.zero);
    system.whileOpen = leave;
    await lock.unlock(_l10n);
    comeBack();
    expect(lock.isLocked, isFalse);
  });

  test('a glance at the notification shade does not lock', () async {
    await start(delay: Duration.zero);
    await lock.unlock(_l10n);
    lock.didChangeAppLifecycleState(AppLifecycleState.inactive);
    now = now.add(const Duration(minutes: 1));
    lock.didChangeAppLifecycleState(AppLifecycleState.resumed);
    expect(lock.isLocked, isFalse);
  });

  test('opens when the device no longer has a screen lock', () async {
    await start();
    system.answer = AppLockAnswer.noScreenLock;
    await lock.unlock(_l10n);
    expect(lock.isLocked, isFalse);
  });

  test('turning it on needs one successful check', () async {
    await start(enabled: false);
    for (final answer in [
      AppLockAnswer.refused,
      AppLockAnswer.tooManyAttempts,
      AppLockAnswer.noScreenLock,
    ]) {
      system.answer = answer;
      expect(await lock.enable(_l10n), answer);
      expect(settings.settings.appLockEnabled, isFalse);
    }
    system.answer = AppLockAnswer.accepted;
    await lock.enable(_l10n);
    expect(settings.settings.appLockEnabled, isTrue);
    expect(lock.isLocked, isFalse);
    expect(previewHidden, [false, true]);
    await lock.disable();
    expect(previewHidden, [false, true, false]);
  });

  test('a device that cannot ask never locks', () async {
    supported = false;
    await start();
    expect(lock.isSupported, isFalse);
    expect(lock.isLocked, isFalse);
  });

  test('reads from the version whether iOS can lock apps', () async {
    await start(enabled: false);
    for (final (version, locks) in [
      ('Version 17.7.2 (Build 21H221)', false),
      ('Version 18.0 (Build 22A3354)', true),
      ('Version 27.2 (Build 24C50)', true),
      ('', false),
    ]) {
      expect(AppLockService.iosLocksApps(version), locks, reason: version);
    }
  });

  testWidgets('points to the system lock, but one that is on can go off', (
    tester,
  ) async {
    systemLock = true;
    await tester.runAsync(start);
    await tester.runAsync(() => lock.unlock(_l10n));
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider.value(value: lock),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: AppLockSettingsSection()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(settings.settings.appLockEnabled, isFalse);
    expect(find.byType(Switch), findsNothing);
    await tester.tap(find.text(_l10n.appLock_systemAndroid));
    expect(systemLockOpened, 1);
  });

  test('Back is caught only while locked', () async {
    await start();
    expect(await lock.didPopRoute(), isTrue);
    await lock.unlock(_l10n);
    expect(await lock.didPopRoute(), isFalse);
  });

  testWidgets('hides the page and brings it back as it was', (tester) async {
    await tester.runAsync(start);
    system.answer = AppLockAnswer.refused;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (_, child) => AppLockGate(service: lock, child: child!),
        home: const Scaffold(body: TextField()),
      ),
    );
    await tester.pumpAndSettle();
    expect(system.asked, 1, reason: 'asks by itself once');
    expect(find.byType(TextField).hitTestable(), findsNothing);
    final handle = tester.ensureSemantics();
    expect(find.semantics.byLabel('Unlock'), findsOne);
    expect(find.semantics.byFlag(SemanticsFlag.isTextField), findsNothing);
    handle.dispose();

    system.answer = AppLockAnswer.accepted;
    await tester.tap(find.text('Unlock'));
    await tester.pumpAndSettle();
    expect(system.asked, 2);
    await tester.enterText(find.byType(TextField), 'half a message');

    leave();
    now = now.add(const Duration(hours: 1));
    comeBack();
    await tester.pumpAndSettle();
    expect(system.asked, 3);
    expect(find.text('Unlock'), findsNothing);
    expect(find.text('half a message'), findsOneWidget);
  });
}
