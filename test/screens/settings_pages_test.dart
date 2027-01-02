import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/screens/about_screen.dart';
import 'package:meshcore_open/screens/contact_settings_screen.dart';
import 'package:meshcore_open/screens/location_picker_screen.dart';
import 'package:meshcore_open/screens/location_settings_screen.dart';
import 'package:meshcore_open/screens/node_name_screen.dart';
import 'package:meshcore_open/screens/privacy_settings_screen.dart';
import 'package:meshcore_open/screens/radio_settings_screen.dart';
import 'package:meshcore_open/screens/settings_screen.dart';
import 'package:meshcore_open/screens/telemetry_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/mesh_nav_tile.dart';
import 'package:meshcore_open/widgets/sync_progress_overlay.dart';
import 'package:meshcore_open/widgets/unsaved_changes_guard.dart';
import 'package:meshcore_open/models/telemetry_reply.dart';
import 'package:meshcore_open/storage/telemetry_history_store.dart';

final _l10n = AppLocalizationsEn();

MeshCoreConnector? _sharedConnector;
AppSettingsService? _sharedSettings;
final _frameLog = BleDebugLogService();

Future<MeshCoreConnector> _connectedConnector(WidgetTester tester) async {
  if (_sharedConnector != null) return _sharedConnector!;
  final storage = StorageService();
  final connector = MeshCoreConnector();
  final settings = AppSettingsService();
  final translation = TranslationService(settings);
  await tester.runAsync(() async {
    await settings.loadSettings();
    connector.initialize(
      retryService: MessageRetryService(),
      pathHistoryService: PathHistoryService(storage),
      appSettingsService: settings,
      translationService: translation,
      bleDebugLogService: _frameLog,
    );
    connector.reviewRadioFactoryForTest = () => ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      ackDelay: const Duration(milliseconds: 50),
      replyDelay: const Duration(hours: 1),
    );
    await connector.connectReview();
    final end = DateTime.now().add(const Duration(seconds: 8));
    while (connector.selfName == null && DateTime.now().isBefore(end)) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
  });
  _sharedSettings = settings;
  return _sharedConnector = connector;
}

Widget _app(MeshCoreConnector connector, Widget home) {
  final settings = _sharedSettings ?? AppSettingsService();
  final storage = StorageService();
  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: connector),
      ChangeNotifierProvider.value(value: settings),
      ChangeNotifierProvider(create: (_) => PathHistoryService(storage)),
      ChangeNotifierProvider(create: (_) => BleDebugLogService()),
      ChangeNotifierProvider(create: (_) => AppDebugLogService()),
      ChangeNotifierProvider(create: (_) => UiViewStateService()),
      Provider.value(value: storage),
      ChangeNotifierProvider(
        create: (_) => MapTileCacheService(appSettingsService: settings),
      ),
    ],
    child: MaterialApp(
      theme: MeshTheme.light(),
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  );
}

/// A home screen with one button that pushes [page], so tests can check
/// whether leaving the page really closes it.
Widget _launcher(Widget page) => Builder(
  builder: (context) => Scaffold(
    body: Center(
      child: TextButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute<void>(builder: (_) => page),
        ),
        child: const Text('open'),
      ),
    ),
  ),
);

Future<void> _open(WidgetTester tester) async {
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

Future<void> _waitFor(WidgetTester tester, bool Function() done) async {
  await tester.runAsync(() async {
    final end = DateTime.now().add(const Duration(seconds: 5));
    while (!done() && DateTime.now().isBefore(end)) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
  });
  await tester.pumpAndSettle();
}

Finder get _saveAction => find.widgetWithText(TextButton, _l10n.common_save);

/// A spinner in the app bar, where the top bar already shows the wait.
Finder get _appBarSpinner => find.descendant(
  of: find.byType(AppBar),
  matching: find.byType(CircularProgressIndicator),
);

Finder get _topBar => find.descendant(
  of: find.byType(AppBar),
  matching: find.byType(LinearProgressIndicator),
);

/// Lets a top bar run out its minimum time and fade out (the fade ends on
/// the first frame after MeshProgressBar.fadeOut).
Future<void> _pumpPastBar(WidgetTester tester) async {
  await tester.pump(MeshProgressBar.minVisible);
  await tester.pump(MeshProgressBar.fadeOut + const Duration(milliseconds: 50));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('settings_pages_test');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  group('UnsavedChangesGuard', () {
    Widget guarded({required Future<bool> Function() onSave}) =>
        UnsavedChangesGuard(
          hasChanges: true,
          canSave: true,
          message: 'msg',
          onSave: onSave,
          child: Scaffold(appBar: AppBar(), body: const Text('page')),
        );

    Future<void> pumpGuarded(
      WidgetTester tester,
      Future<bool> Function() onSave,
    ) async {
      await tester.pumpWidget(
        _app(MeshCoreConnector(), _launcher(guarded(onSave: onSave))),
      );
      await _open(tester);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text(_l10n.repeater_unsavedChangesTitle), findsOneWidget);
    }

    testWidgets('Cancel stays and Discard leaves', (tester) async {
      await pumpGuarded(tester, () async => true);
      await tester.tap(find.text(_l10n.common_cancel));
      await tester.pumpAndSettle();
      expect(find.text('page'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text(_l10n.repeater_discardChanges));
      await tester.pumpAndSettle();
      expect(find.text('page'), findsNothing);
      expect(find.text('open'), findsOneWidget);
    });

    testWidgets('Save leaves only when saving succeeds', (tester) async {
      var result = false;
      var saves = 0;
      await pumpGuarded(tester, () async {
        saves++;
        return result;
      });
      await tester.tap(find.widgetWithText(FilledButton, _l10n.common_save));
      await tester.pumpAndSettle();
      expect(saves, 1);
      expect(find.text('page'), findsOneWidget);

      result = true;
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, _l10n.common_save));
      await tester.pumpAndSettle();
      expect(saves, 2);
      expect(find.text('page'), findsNothing);
    });
  });

  testWidgets('SaveToRadioPage reports a failed save and keeps the page', (
    tester,
  ) async {
    final connector = await _connectedConnector(tester);
    await tester.pumpWidget(
      _app(
        connector,
        _launcher(
          SaveToRadioPage(
            title: 'Page',
            hasChanges: true,
            onSave: () async => throw StateError('rejected'),
            children: const [Text('field')],
          ),
        ),
      ),
    );
    await _open(tester);
    await tester.tap(_saveAction);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.text(_l10n.settings_error('Bad state: rejected')),
      findsOneWidget,
    );
    expect(find.text('field'), findsOneWidget);
    expect(tester.widget<TextButton>(_saveAction).onPressed, isNotNull);
  });

  testWidgets('SaveToRadioPage shows the top bar while saving', (tester) async {
    final connector = await _connectedConnector(tester);
    final reply = Completer<bool>();
    await tester.pumpWidget(
      _app(
        connector,
        _launcher(
          SaveToRadioPage(
            title: 'Page',
            hasChanges: true,
            onSave: () => reply.future,
            children: const [Text('field')],
          ),
        ),
      ),
    );
    await _open(tester);
    expect(_topBar, findsNothing);

    await tester.tap(_saveAction);
    await tester.pump();
    expect(_topBar, findsOneWidget);
    // The bar shows the wait: Save is only disabled, with no spinner.
    expect(tester.widget<TextButton>(_saveAction).onPressed, isNull);
    expect(_appBarSpinner, findsNothing);

    reply.complete(true);
    await tester.pump();
    await tester.pump();
    // A quick save still shows the bar for the minimum time.
    expect(_topBar, findsOneWidget);
    await _pumpPastBar(tester);
    expect(_topBar, findsNothing);
  });

  testWidgets(
    'SaveToRadioPage shows the top bar for a save that ends at once',
    (tester) async {
      final connector = await _connectedConnector(tester);
      await tester.pumpWidget(
        _app(
          connector,
          _launcher(
            SaveToRadioPage(
              title: 'Page',
              hasChanges: true,
              // Like Node Name: only sends frames, no reply awaited.
              onSave: () async => true,
              children: const [Text('field')],
            ),
          ),
        ),
      );
      await _open(tester);
      await tester.tap(_saveAction);
      await tester.pump();
      expect(_topBar, findsOneWidget);
      await _pumpPastBar(tester);
      expect(_topBar, findsNothing);
    },
  );

  testWidgets('Telemetry shows the top bar when the reply comes at once', (
    tester,
  ) async {
    final connector = await _connectedConnector(tester);
    await _waitFor(
      tester,
      () =>
          !connector.isLoadingContacts &&
          !connector.isSyncingChannels &&
          !connector.isShowingQueuedMessageSyncProgress,
    );
    await tester.pumpWidget(
      _app(
        connector,
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => pushSelfTelemetryScreen(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump();
    // The fetch on open is never answered here; let it time out first.
    await tester.pump(const Duration(seconds: 6));
    await _pumpPastBar(tester);
    expect(_topBar, findsNothing);

    // A real radio answers its own telemetry request at once: here the reply
    // arrives before the next frame.
    await tester.tap(find.widgetWithIcon(IconButton, Icons.refresh));
    connector.handleFrameForTest([
      pushCodeTelemetryResponse,
      0,
      ...connector.selfPublicKey!.sublist(0, 6),
    ]);
    await tester.pump();
    expect(_topBar, findsOneWidget);
    await _pumpPastBar(tester);
    expect(_topBar, findsNothing);
  });

  testWidgets('Telemetry moves the top bar for a fetch and for auto-refresh', (
    tester,
  ) async {
    final connector = await _connectedConnector(tester);
    // The connect-time sync shows the same bar, so let it finish first.
    await _waitFor(
      tester,
      () =>
          !connector.isLoadingContacts &&
          !connector.isSyncingChannels &&
          !connector.isShowingQueuedMessageSyncProgress,
    );
    await tester.pumpWidget(
      _app(
        connector,
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => pushSelfTelemetryScreen(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    // The fetch on open is a user request. The review radio doesn't answer
    // self requests, so it times out after 5s.
    expect(_topBar, findsOneWidget);
    // Refresh is only disabled while the bar moves, with no spinner.
    expect(
      tester
          .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.refresh))
          .onPressed,
      isNull,
    );
    expect(_appBarSpinner, findsNothing);
    // The spinner stands where the values will be, under the History row.
    final history = find.text(_l10n.telemetry_history);
    expect(
      tester.getTopLeft(find.text(_l10n.telemetry_loading)).dy,
      greaterThan(tester.getTopLeft(history).dy),
    );
    await tester.pump(const Duration(seconds: 6));
    await _pumpPastBar(tester);
    expect(_topBar, findsNothing);
    // So does "No reply".
    expect(
      tester.getTopLeft(find.text(_l10n.telemetry_noReplyTitle)).dy,
      greaterThan(tester.getTopLeft(history).dy),
    );
    // Refresh can be used again once the fetch has ended.
    expect(
      tester
          .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.refresh))
          .onPressed,
      isNotNull,
    );

    // The settings and Start are hidden until the Autorefresh row is opened.
    final enable = find.text(_l10n.telemetry_start);
    expect(enable, findsNothing);
    await tester.tap(find.text(_l10n.common_autoRefresh));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.ensureVisible(enable);
    await tester.tap(enable);
    await tester.pump();
    // They stay in view during the run, with Stop in place of Start.
    expect(find.text(_l10n.telemetry_stop), findsOneWidget);
    expect(find.text(_l10n.common_interval), findsOneWidget);
    // Auto-refresh was turned on by the user, so each request moves the bar,
    // for as long as the request waits (here until the 5s timeout).
    expect(_topBar, findsOneWidget);
    // Well past the minimum time and fade, the request still waits.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(_topBar, findsOneWidget);

    await tester.tap(find.text(_l10n.telemetry_stop));
    await tester.pump(const Duration(seconds: 6));
    expect(find.text(_l10n.telemetry_start), findsOneWidget);
  });

  testWidgets('Settings rows open pages, not dialogs', (tester) async {
    final connector = await _connectedConnector(tester);
    // The connected status dot pulses forever, so pump for a fixed time
    // instead of waiting for the screen to settle.
    Future<void> settle() async {
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await tester.pumpWidget(_app(connector, const SettingsScreen()));
    await settle();

    final rows = <String, Type>{
      _l10n.settings_nodeName: NodeNameScreen,
      _l10n.settings_radioSettings: RadioSettingsScreen,
      _l10n.settings_location: LocationSettingsScreen,
      _l10n.settings_contactSettings: ContactSettingsScreen,
      _l10n.settings_privacy: PrivacySettingsScreen,
      _l10n.settings_aboutTheApp: AboutScreen,
    };
    for (final MapEntry(key: title, value: page) in rows.entries) {
      await tester.scrollUntilVisible(
        find.text(title),
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await settle();
      await tester.tap(find.text(title));
      await settle();
      expect(find.byType(page), findsOneWidget, reason: title);
      expect(find.byType(AlertDialog), findsNothing, reason: title);
      await tester.pageBack();
      await settle();
      expect(find.byType(page), findsNothing, reason: title);
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Contact and privacy rows have their own section', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final connector = await _connectedConnector(tester);
    await tester.pumpWidget(_app(connector, const SettingsScreen()));
    await tester.pump();

    double top(Finder finder) => tester.getTopLeft(finder).dy;
    Finder row(String title) => find.widgetWithText(MeshNavTile, title);
    final header = top(
      find.text(_l10n.settings_contactsAndPrivacy.toUpperCase()),
    );
    expect(top(row(_l10n.settings_location)), lessThan(header));
    expect(top(row(_l10n.settings_contactSettings)), greaterThan(header));
    expect(top(row(_l10n.settings_privacy)), greaterThan(header));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Reboot and Delete All Paths use theme colours and confirm', (
    tester,
  ) async {
    final connector = await _connectedConnector(tester);
    Future<void> settle() async {
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await tester.pumpWidget(_app(connector, const SettingsScreen()));
    await settle();
    final scheme = Theme.of(
      tester.element(find.byType(SettingsScreen)),
    ).colorScheme;

    final rows = {
      _l10n.settings_rebootDevice: (_l10n.common_reboot, scheme.tertiary),
      _l10n.settings_deleteAllPaths: (_l10n.common_deleteAll, scheme.error),
    };
    for (final MapEntry(key: title, value: (label, color)) in rows.entries) {
      await tester.scrollUntilVisible(
        find.text(title),
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await settle();
      expect(tester.widget<Text>(find.text(title)).style?.color, color);

      await tester.tap(find.text(title));
      await settle();
      final confirm = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, label),
      );
      expect(confirm.style?.backgroundColor?.resolve({}), color, reason: title);

      // Cancel, so the review radio isn't rebooted.
      await tester.tap(find.text(_l10n.common_cancel));
      await settle();
      expect(find.byType(AlertDialog), findsNothing, reason: title);
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Reboot drops its colour while offline', (tester) async {
    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);
    await tester.pumpWidget(_app(connector, const SettingsScreen()));
    await tester.pump();
    final scheme = Theme.of(
      tester.element(find.byType(SettingsScreen)),
    ).colorScheme;
    final title = find.text(_l10n.settings_rebootDevice);
    await tester.scrollUntilVisible(
      title,
      200,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pump();

    final row = tester.widget<MeshNavTile>(
      find.widgetWithText(MeshNavTile, _l10n.settings_rebootDevice),
    );
    expect(row.onTap, isNull);
    expect(row.titleColor, isNull);
    expect(row.iconColor, isNull);
    expect(tester.widget<Text>(title).style?.color, isNot(scheme.tertiary));
    final icon = tester.widget<Icon>(
      find.descendant(
        of: find.widgetWithText(MeshNavTile, _l10n.settings_rebootDevice),
        matching: find.byIcon(Icons.restart_alt),
      ),
    );
    expect(icon.color, isNot(scheme.tertiary));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Sync Time and Refresh Contacts end with a message', (
    tester,
  ) async {
    final connector = await _connectedConnector(tester);
    await tester.pumpWidget(_app(connector, const SettingsScreen()));
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    // Refresh Contacts ends when the review radio sends END_OF_CONTACTS.
    final rows = {
      _l10n.settings_syncTime: _l10n.settings_timeSent,
      _l10n.settings_refreshContacts: _l10n.settings_contactsRefreshed,
    };
    for (final MapEntry(key: title, value: message) in rows.entries) {
      await tester.scrollUntilVisible(
        find.text(title),
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text(title));
      await tester.pump();
      // Real time lets the reply arrive; pump runs the code waiting for it.
      for (var i = 0; i < 200; i++) {
        if (find.text(message).evaluate().isNotEmpty) break;
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 25)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text(message), findsOneWidget, reason: title);
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Sync Time shows the top bar though it awaits no reply', (
    tester,
  ) async {
    final connector = await _connectedConnector(tester);
    // The connect-time sync shows the same bar, so let it finish first.
    await _waitFor(
      tester,
      () =>
          !connector.isLoadingContacts &&
          !connector.isSyncingChannels &&
          !connector.isShowingQueuedMessageSyncProgress,
    );
    await tester.pumpWidget(_app(connector, const SettingsScreen()));
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final syncTime = find.text(_l10n.settings_syncTime);
    await tester.scrollUntilVisible(
      syncTime,
      200,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(_topBar, findsNothing);

    await tester.tap(syncTime);
    await tester.pump();
    expect(_topBar, findsOneWidget);
    await tester.pump(MeshProgressBar.minVisible ~/ 2);
    // Sent at once, but the bar stays for the minimum time.
    expect(find.text(_l10n.settings_timeSent), findsOneWidget);
    expect(_topBar, findsOneWidget);
    await _pumpPastBar(tester);
    expect(_topBar, findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Delete All Paths confirms with a snackbar', (tester) async {
    final connector = await _connectedConnector(tester);
    Future<void> settle() async {
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await tester.pumpWidget(_app(connector, const SettingsScreen()));
    await settle();
    await tester.scrollUntilVisible(
      find.text(_l10n.settings_deleteAllPaths),
      200,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await settle();
    await tester.tap(find.text(_l10n.settings_deleteAllPaths));
    await settle();
    await tester.tap(find.widgetWithText(FilledButton, _l10n.common_deleteAll));
    await settle();
    expect(find.text(_l10n.settings_allPathsDeleted), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Radio Settings shows Save only while something differs', (
    tester,
  ) async {
    final connector = await _connectedConnector(tester);
    await tester.pumpWidget(
      _app(connector, RadioSettingsScreen(connector: connector)),
    );
    await tester.pumpAndSettle();
    expect(_saveAction, findsNothing);

    final txField = find.widgetWithText(TextField, _l10n.settings_txPower);
    final original = tester.widget<TextField>(txField).controller!.text;
    final changed = original == '10' ? '11' : '10';
    await tester.enterText(txField, changed);
    await tester.pump();
    expect(_saveAction, findsOneWidget);

    await tester.enterText(txField, original);
    await tester.pump();
    expect(_saveAction, findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('India preset fills frequency, bandwidth, SF and CR', (
    tester,
  ) async {
    final connector = await _connectedConnector(tester);
    await tester.pumpWidget(
      _app(connector, RadioSettingsScreen(connector: connector)),
    );
    await tester.pumpAndSettle();
    // Review radio matches USA/Canada, so the picker is showing another preset.
    expect(find.text('India'), findsNothing);

    await tester.tap(find.text('USA/Canada'));
    await tester.pumpAndSettle();
    final india = find.text('India');
    await tester.scrollUntilVisible(
      india,
      -48,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.tap(india.last);
    await tester.pumpAndSettle();

    expect(find.text('India'), findsOneWidget);
    expect(find.text('62.5 kHz'), findsOneWidget);
    expect(find.text('SF7'), findsOneWidget);
    expect(find.text('4/5'), findsOneWidget);
    final frequency = tester
        .widget<TextField>(
          find.widgetWithText(TextField, _l10n.settings_frequency),
        )
        .controller!
        .text;
    final txPower = tester
        .widget<TextField>(
          find.widgetWithText(TextField, _l10n.settings_txPower),
        )
        .controller!
        .text;
    expect(double.parse(frequency), closeTo(867.200, 0.0001));
    expect((double.parse(frequency) * 1000).round(), 867200);
    expect(txPower, '22');
    expect(_saveAction, findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Location picker fills the coordinate fields', (tester) async {
    final connector = await _connectedConnector(tester);
    await tester.pumpWidget(
      _app(connector, _launcher(const LocationSettingsScreen())),
    );
    await _open(tester);

    await tester.enterText(
      find.widgetWithText(TextField, _l10n.settings_latitude),
      '45.5',
    );
    await tester.enterText(
      find.widgetWithText(TextField, _l10n.settings_longitude),
      '-122.6',
    );
    await tester.tap(find.text(_l10n.location_pickOnMap));
    await tester.pumpAndSettle();
    expect(find.byType(LocationPickerScreen), findsOneWidget);
    expect(find.text('45.500000, -122.600000'), findsOneWidget);

    await tester.tap(find.text(_l10n.locationPicker_useLocation));
    await tester.pumpAndSettle();
    expect(find.byType(LocationPickerScreen), findsNothing);
    expect(find.text('45.500000'), findsOneWidget);
    expect(find.text('-122.600000'), findsOneWidget);
    expect(_saveAction, findsOneWidget);

    // Unsaved coordinates are not dropped silently.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text(_l10n.repeater_discardChanges));
    await tester.pumpAndSettle();
    expect(find.byType(LocationSettingsScreen), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Contact Settings sends the hop limit and reads it back', (
    tester,
  ) async {
    final connector = await _connectedConnector(tester);
    final original = connector.autoAddMaxHops;
    expect(original, isNotNull, reason: 'review radio reports the hop limit');
    await tester.pumpWidget(
      _app(connector, _launcher(const ContactSettingsScreen())),
    );
    await _open(tester);
    String option(int hops) => _l10n.contactsSettings_hopLimitOption(hops);
    expect(find.text(option(original!)), findsOneWidget);

    Future<void> setHops(int hops) async {
      final field = find.byType(DropdownButtonFormField<int>);
      await tester.ensureVisible(field);
      await tester.pumpAndSettle();
      await tester.tap(field);
      await tester.pumpAndSettle();
      // The open menu builds only the rows around the current value.
      final item = find.text(option(hops));
      await tester.scrollUntilVisible(
        item,
        hops < connector.autoAddMaxHops! ? -48 : 48,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      await tester.tap(item.last);
      await tester.pumpAndSettle();
      await tester.tap(_saveAction);
      await _waitFor(tester, () => connector.autoAddMaxHops == hops);
    }

    // The last frame of [code] the app sent to the radio.
    List<int> lastSent(int code) => _frameLog.entries
        .lastWhere((e) => e.outgoing && e.payload.first == code)
        .payload;
    int sentCount(int code) => _frameLog.entries
        .where((e) => e.outgoing && e.payload.first == code)
        .length;

    final fetchesBefore = sentCount(cmdGetAutoAddConfig);
    await setHops(8);
    expect(connector.autoAddMaxHops, 8);
    expect(find.text(option(8)), findsOneWidget);
    expect(_saveAction, findsNothing);
    // [CMD_SET_AUTOADD_CONFIG][flags][max hops], then a fetch to read it back.
    expect(lastSent(cmdSetAutoAddConfig), hasLength(3));
    expect(lastSent(cmdSetAutoAddConfig).last, 8);
    expect(sentCount(cmdGetAutoAddConfig), fetchesBefore + 1);

    // Changing only another setting sends the old two-byte frame.
    final overwrite = find.text(_l10n.contactsSettings_overwriteOldestTitle);
    for (var i = 0; i < 2; i++) {
      await tester.ensureVisible(overwrite);
      await tester.pumpAndSettle();
      await tester.tap(overwrite);
      await tester.pump();
      await tester.tap(_saveAction);
      await _waitFor(tester, () => _saveAction.evaluate().isEmpty);
      expect(lastSent(cmdSetAutoAddConfig), hasLength(2));
    }
    expect(connector.autoAddMaxHops, 8);

    await setHops(original);
    expect(connector.autoAddMaxHops, original);
    expect(lastSent(cmdSetAutoAddConfig), hasLength(3));
    expect(lastSent(cmdSetAutoAddConfig).last, original);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Node Name counts bytes and saves to the radio', (tester) async {
    final connector = await _connectedConnector(tester);
    final originalName = connector.selfName!;
    await tester.pumpWidget(_app(connector, _launcher(const NodeNameScreen())));
    await _open(tester);
    expect(_saveAction, findsNothing);
    expect(
      find.text(_l10n.nodeName_bytesAvailable(maxContactMessageBytes())),
      findsOneWidget,
    );

    // "Ab" is two bytes and the emoji four.
    const newName = 'Ab😀';
    await tester.enterText(find.byType(TextField), newName);
    await tester.pump();
    expect(find.text('6 / 31'), findsOneWidget);
    expect(
      find.text(_l10n.nodeName_bytesAvailable(maxChannelMessageBytes(newName))),
      findsOneWidget,
    );
    expect(maxChannelMessageBytes(newName), 158 - 6);
    expect(_saveAction, findsOneWidget);

    await tester.tap(_saveAction);
    await _waitFor(tester, () => connector.selfName == newName);
    expect(connector.selfName, newName);
    expect(find.text(_l10n.settings_nodeNameUpdated), findsOneWidget);
    expect(_saveAction, findsNothing);

    // Longer names are accepted but can't be saved, and say how far over
    // the limit they are.
    final longName = 'x' * 33;
    await tester.enterText(find.byType(TextField), longName);
    await tester.pump();
    expect(find.text(longName), findsOneWidget);
    expect(find.text('33 / 31'), findsOneWidget);
    expect(find.text(_l10n.nodeName_bytesOver(2)), findsOneWidget);
    expect(tester.widget<TextButton>(_saveAction).onPressed, isNull);

    // Saving from the leave dialog sends the edit, then closes the page.
    await tester.enterText(find.byType(TextField), originalName);
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, _l10n.common_save));
    await _waitFor(tester, () => connector.selfName == originalName);
    expect(connector.selfName, originalName);
    expect(find.byType(NodeNameScreen), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'Delete All Contacts is under the two rows that delete app data, confirms, and is disabled offline',
    (tester) async {
      // A second initialize() cannot listen to the shared notification stream
      // the other settings tests already own. This screen only needs a radio.
      final connector = MeshCoreConnector();
      addTearDown(connector.dispose);
      await tester.runAsync(() async {
        connector.reviewRadioFactoryForTest = () => ReviewRadio(
          scheduledMessageInterval: const Duration(hours: 1),
          ackDelay: const Duration(milliseconds: 50),
          replyDelay: const Duration(hours: 1),
        );
        await connector.connectReview();
        final end = DateTime.now().add(const Duration(seconds: 8));
        while ((!connector.hasLoadedContacts ||
                connector.contacts.length < 6) &&
            DateTime.now().isBefore(end)) {
          await Future<void>.delayed(const Duration(milliseconds: 25));
        }
      });
      final contactCount = connector.contacts.length;
      expect(contactCount, greaterThan(0));

      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      }

      Future<void> scrollTo(Finder finder) async {
        await tester.scrollUntilVisible(
          finder,
          200,
          scrollable: find
              .descendant(
                of: find.byType(ListView),
                matching: find.byType(Scrollable),
              )
              .first,
        );
        await settle();
      }

      await tester.pumpWidget(_app(connector, const SettingsScreen()));
      await settle();
      final scheme = Theme.of(
        tester.element(find.byType(SettingsScreen)),
      ).colorScheme;
      final title = find.text(_l10n.settings_deleteAllContacts);
      await scrollTo(title);

      final titles = tester
          .widgetList<MeshNavTile>(find.byType(MeshNavTile))
          .map((tile) => tile.title)
          .toList();
      final pathsIndex = titles.indexOf(_l10n.settings_deleteAllPaths);
      expect(pathsIndex, greaterThanOrEqualTo(0));
      expect(titles[pathsIndex + 1], _l10n.settings_deleteAllTelemetry);
      expect(titles[pathsIndex + 2], _l10n.settings_deleteAllContacts);
      expect(
        tester.getTopLeft(title).dy,
        greaterThan(
          tester.getTopLeft(find.text(_l10n.settings_deleteAllPaths)).dy,
        ),
      );

      // Delete All Telemetry History empties the saved replies of every node
      // and leaves the node remembering, as Clear Saved Replies does.
      final contactKey = connector.contacts.first.publicKeyHex;
      final telemetry = TelemetryHistoryStore(
        radioKeyHex: connector.storageKeyHex,
        nodeKeyHex: contactKey,
      );
      final reply = TelemetryReply(
        DateTime(2026, 12, 10, 9),
        Uint8List.fromList([1, 116, 1, 142]),
      );
      await tester.runAsync(() => telemetry.save([reply]));
      await tester.ensureVisible(find.text(_l10n.settings_deleteAllTelemetry));
      await settle();
      await tester.tap(find.text(_l10n.settings_deleteAllTelemetry));
      await settle();
      expect(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text(_l10n.settings_deleteAllTelemetrySubtitle),
        ),
        findsOneWidget,
      );
      await tester.tap(
        find.widgetWithText(FilledButton, _l10n.common_deleteAll),
      );
      for (var i = 0; i < 200; i++) {
        if (find
            .text(_l10n.settings_allTelemetryDeleted)
            .evaluate()
            .isNotEmpty) {
          break;
        }
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 25)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text(_l10n.settings_allTelemetryDeleted), findsOneWidget);
      expect(await tester.runAsync(telemetry.load), isEmpty);
      // Saved again: Delete All Contacts, below, takes it with the contact.
      await tester.runAsync(() => telemetry.save([reply]));
      await scrollTo(title);

      final row = tester.widget<MeshNavTile>(
        find.widgetWithText(MeshNavTile, _l10n.settings_deleteAllContacts),
      );
      expect(row.onTap, isNotNull);
      expect(row.titleColor, scheme.error);
      expect(row.iconColor, scheme.error);
      expect(tester.widget<Text>(title).style?.color, scheme.error);

      await tester.tap(title);
      await settle();
      expect(
        find.text(_l10n.settings_deleteAllContactsConfirm),
        findsOneWidget,
      );
      expect(find.text(_l10n.common_cancel), findsOneWidget);
      final confirm = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, _l10n.common_deleteAll),
      );
      expect(confirm.style?.backgroundColor?.resolve({}), scheme.error);
      await tester.tap(find.text(_l10n.common_cancel));
      await settle();
      expect(find.byType(AlertDialog), findsNothing);
      expect(connector.contacts, hasLength(contactCount));

      await tester.tap(title);
      await settle();
      await tester.tap(
        find.widgetWithText(FilledButton, _l10n.common_deleteAll),
      );
      final message = _l10n.settings_allContactsDeleted(contactCount);
      for (var i = 0; i < 200; i++) {
        if (find.text(message).evaluate().isNotEmpty) break;
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 25)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text(message), findsOneWidget);
      expect(connector.contacts, isEmpty);

      // Its saved telemetry went with the contact.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      expect(await tester.runAsync(telemetry.load), isNull);

      await tester.runAsync(() => connector.disconnect(manual: true));
      await settle();
      await scrollTo(title);
      // The row follows the connector a moment after the disconnect.
      for (var i = 0; i < 100; i++) {
        final tile = tester.widget<MeshNavTile>(
          find.widgetWithText(MeshNavTile, _l10n.settings_deleteAllContacts),
        );
        if (tile.onTap == null) break;
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 25)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      final offline = tester.widget<MeshNavTile>(
        find.widgetWithText(MeshNavTile, _l10n.settings_deleteAllContacts),
      );
      expect(offline.onTap, isNull);
      expect(offline.titleColor, isNull);
      expect(offline.iconColor, isNull);
      expect(offline.subtitle, _l10n.settings_requiresConnection);
      expect(tester.widget<Text>(title).style?.color, isNot(scheme.error));
      final icon = tester.widget<Icon>(
        find.descendant(
          of: find.widgetWithText(
            MeshNavTile,
            _l10n.settings_deleteAllContacts,
          ),
          matching: find.byIcon(Icons.group_remove_outlined),
        ),
      );
      expect(icon.color, isNot(scheme.error));
      await tester.pumpWidget(const SizedBox());
    },
  );
}
