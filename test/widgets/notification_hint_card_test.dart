import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/app_settings_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/notification_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/notification_hint_card.dart';
import 'package:meshcore_open/widgets/settings_reveal.dart';

import '../services/fake_web_notifications_plugin.dart';

class _FakeConnector extends MeshCoreConnector {
  bool connected = true;

  @override
  bool get isConnected => connected;

  void setConnected(bool value) {
    connected = value;
    notifyListeners();
  }
}

void main() {
  late _FakeConnector connector;
  late AppSettingsService settings;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    settings = AppSettingsService();
    await settings.loadSettings();
    connector = _FakeConnector();
    NotificationService().resetForTest();
  });

  tearDown(() {
    connector.dispose();
    NotificationService().resetForTest();
  });

  Future<FakeWebNotificationsPlugin> useWebPlugin(
    WebNotificationPermission status, {
    WebNotificationPermission answer = WebNotificationPermission.granted,
  }) async {
    final web = FakeWebNotificationsPlugin(status: status, answer: answer);
    NotificationService().webPluginForTest = web;
    await NotificationService().initialize();
    return web;
  }

  Future<void> pumpCard(
    WidgetTester tester, {
    Size size = const Size(390, 844),
    double textScale = 1,
    Locale locale = const Locale('en'),
    bool dark = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
          ChangeNotifierProvider.value(value: settings),
        ],
        child: MaterialApp(
          theme: dark ? MeshTheme.dark() : MeshTheme.light(),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: const Scaffold(
            body: Column(
              children: [
                NotificationHintCard(),
                Expanded(child: SizedBox()),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final title = find.text('Get notified of new messages');
  bool closedSaved() =>
      PrefsManager.instance.getBool(NotificationHintCard.closedPrefsKey) ??
      false;

  testWidgets('shows on web while never asked, connected and turned on', (
    tester,
  ) async {
    await useWebPlugin(WebNotificationPermission.defaultPermissions);
    await pumpCard(tester);

    expect(title, findsOneWidget);
    expect(
      find.text('Your browser will ask you to allow notifications'),
      findsOneWidget,
    );
    expect(find.byTooltip('Close'), findsOneWidget);

    connector.setConnected(false);
    await tester.pumpAndSettle();
    expect(title, findsNothing);

    connector.setConnected(true);
    await settings.setNotificationsEnabled(false);
    await tester.pumpAndSettle();
    expect(title, findsNothing);
  });

  testWidgets('Turn on asks the browser, then hides for good', (tester) async {
    final web = await useWebPlugin(
      WebNotificationPermission.defaultPermissions,
    );
    await pumpCard(tester);

    await tester.tap(find.text('Turn on'));
    await tester.pumpAndSettle();

    expect(web.requests, 1);
    expect(web.status, WebNotificationPermission.granted);
    expect(title, findsNothing);
    expect(closedSaved(), isTrue);
  });

  testWidgets('Turn on asks the browser before any frame', (tester) async {
    final web = await useWebPlugin(
      WebNotificationPermission.defaultPermissions,
    );
    await pumpCard(tester);

    // Some browsers show the prompt only while the tap still counts, so
    // nothing may be awaited before the request.
    final pointer = TestPointer(7, PointerDeviceKind.touch);
    tester.binding.handlePointerEvent(
      pointer.down(tester.getCenter(find.text('Turn on'))),
    );
    await tester.pump(const Duration(milliseconds: 50));
    tester.binding.handlePointerEvent(pointer.up());
    expect(web.requests, 1);
    await tester.pumpAndSettle();
  });

  for (final answer in [
    WebNotificationPermission.granted,
    WebNotificationPermission.denied,
  ]) {
    testWidgets('goes after an answer on another screen (${answer.name})', (
      tester,
    ) async {
      await useWebPlugin(
        WebNotificationPermission.defaultPermissions,
        answer: answer,
      );
      await pumpCard(tester);
      expect(title, findsOneWidget);

      // App Settings asks while the card's page is covered.
      final navigator = Navigator.of(
        tester.element(find.byType(NotificationHintCard)),
      );
      navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold()));
      await tester.pumpAndSettle();
      await NotificationService().requestPermissions();
      navigator.pop();
      await tester.pumpAndSettle();

      expect(title, findsNothing);
      expect(closedSaved(), isFalse);
    });
  }

  for (final status in [
    WebNotificationPermission.granted,
    WebNotificationPermission.denied,
  ]) {
    testWidgets('goes after a change in the browser seen by App Settings '
        '(${status.name})', (tester) async {
      final web = await useWebPlugin(
        WebNotificationPermission.defaultPermissions,
      );
      await pumpCard(tester);
      expect(title, findsOneWidget);

      // Changed in the browser's site settings; App Settings reads it while
      // its page is being built.
      web.status = status;
      final navigator = Navigator.of(
        tester.element(find.byType(NotificationHintCard)),
      );
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => const Scaffold(
            body: SingleChildScrollView(child: NotificationsSettingsSection()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      navigator.pop();
      await tester.pumpAndSettle();

      expect(title, findsNothing);
    });
  }

  testWidgets('a declined prompt hides it for good', (tester) async {
    // A dismissed prompt leaves the browser at "never asked".
    final web = await useWebPlugin(
      WebNotificationPermission.defaultPermissions,
      answer: WebNotificationPermission.defaultPermissions,
    );
    await pumpCard(tester);

    await tester.tap(find.text('Turn on'));
    await tester.pumpAndSettle();

    expect(web.requests, 1);
    expect(title, findsNothing);
    expect(closedSaved(), isTrue);

    await tester.pumpWidget(const SizedBox());
    await pumpCard(tester);
    expect(title, findsNothing);
  });

  testWidgets('close hides it for good without asking', (tester) async {
    final web = await useWebPlugin(
      WebNotificationPermission.defaultPermissions,
    );
    await pumpCard(tester);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    expect(title, findsNothing);
    expect(web.requests, 0);
    expect(closedSaved(), isTrue);

    // The other main tab builds its own card: it stays hidden too.
    await tester.pumpWidget(const SizedBox());
    await pumpCard(tester);
    expect(title, findsNothing);
  });

  testWidgets('hidden once the browser has answered', (tester) async {
    for (final status in [
      WebNotificationPermission.granted,
      WebNotificationPermission.denied,
    ]) {
      NotificationService().resetForTest();
      await useWebPlugin(status);
      await tester.pumpWidget(const SizedBox());
      await pumpCard(tester);
      expect(title, findsNothing, reason: status.name);
    }
  });

  testWidgets('never shows on native platforms', (tester) async {
    await pumpCard(tester);
    expect(title, findsNothing);
    expect(find.byType(RevealOnEnable), findsNothing);
  });

  testWidgets('hidden on screens under 480 dp tall', (tester) async {
    await useWebPlugin(WebNotificationPermission.defaultPermissions);
    await pumpCard(tester, size: const Size(844, 390));
    expect(title, findsNothing);
  });

  for (final dark in [false, true]) {
    testWidgets(
      'fits 320 dp at 2.0x text in German, ${dark ? 'dark' : 'light'}',
      (tester) async {
        await useWebPlugin(WebNotificationPermission.defaultPermissions);
        await pumpCard(
          tester,
          size: const Size(320, 568),
          textScale: 2,
          locale: const Locale('de'),
          dark: dark,
        );

        expect(tester.takeException(), isNull);
        expect(find.text('Einschalten'), findsOneWidget);
        expect(
          tester.getSize(find.byType(NotificationHintCard)).height,
          lessThanOrEqualTo(568 * 0.4 + 12),
        );
      },
    );
  }
}
