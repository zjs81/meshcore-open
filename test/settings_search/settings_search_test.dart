import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/screens/app_settings_screen.dart';
import 'package:meshcore_open/screens/contact_settings_screen.dart';
import 'package:meshcore_open/screens/location_settings_screen.dart';
import 'package:meshcore_open/screens/message_filter_settings_screen.dart';
import 'package:meshcore_open/screens/privacy_settings_screen.dart';
import 'package:meshcore_open/screens/radio_settings_screen.dart';
import 'package:meshcore_open/screens/settings_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_lock_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/message_filter/message_filter_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/network_map/network_map_upload_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/settings_search/settings_row_finder.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/settings_search/settings_search_index.dart';
import 'package:meshcore_open/settings_search/settings_search_match.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/mesh_nav_tile.dart';

final _l10n = AppLocalizationsEn();

class _Harness {
  final MeshCoreConnector connector;
  final AppSettingsService settings;
  final TranslationService translation;
  final NetworkMapUploadService uploads;
  final MessageFilterService filter;
  late final AppLockService appLock;
  final _storage = StorageService();

  _Harness._(
    this.connector,
    this.settings,
    this.translation,
    this.uploads,
    this.filter,
  );

  // One simulated radio for all connected tests, left connected: its link
  // runs on real time, so it can't be closed from a test's fake clock.
  static _Harness? _connected;

  static Future<_Harness> create(
    WidgetTester tester, {
    bool connect = true,
  }) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    if (connect && _connected != null) return _connected!;
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    final connector = MeshCoreConnector();
    final settings = AppSettingsService();
    final translation = TranslationService(settings);
    final filter = MessageFilterService();
    await tester.runAsync(() async {
      await PrefsManager.initialize();
      await settings.loadSettings();
      if (!connect) return;
      connector.initialize(
        retryService: MessageRetryService(),
        pathHistoryService: PathHistoryService(StorageService()),
        appSettingsService: settings,
        translationService: translation,
      );
      connector.reviewRadioFactoryForTest = () => ReviewRadio(
        scheduledMessageInterval: const Duration(hours: 1),
        ackDelay: const Duration(milliseconds: 50),
        replyDelay: const Duration(hours: 1),
      );
      await connector.connectReview();
      final end = DateTime.now().add(const Duration(seconds: 8));
      while ((connector.selfName == null ||
              !connector.hasLoadedContacts ||
              connector.isLoadingContacts ||
              connector.isLoadingChannels) &&
          DateTime.now().isBefore(end)) {
        await Future<void>.delayed(const Duration(milliseconds: 25));
      }
    });
    final uploads = NetworkMapUploadService(
      connector: connector,
      settings: settings,
    );
    final harness = _Harness._(
      connector,
      settings,
      translation,
      uploads,
      filter,
    );
    // Phones only, so the test stands in for one.
    PlatformInfo.debugIsAndroidOverride = true;
    await tester.runAsync(() async {
      const channel = MethodChannel('meshcore_open/app_lock');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            channel,
            (call) async => call.method == 'isSupported' ? true : null,
          );
      harness.appLock = AppLockService(settings);
      await harness.appLock.initialize();
    });
    PlatformInfo.debugIsAndroidOverride = null;
    if (connect) _connected = harness;
    return harness;
  }

  Widget app(Widget home) => MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: connector),
      ChangeNotifierProvider.value(value: settings),
      ChangeNotifierProvider.value(value: translation),
      ChangeNotifierProvider.value(value: uploads),
      ChangeNotifierProvider.value(value: filter),
      ChangeNotifierProvider.value(value: appLock),
      ChangeNotifierProvider(create: (_) => ChatTextScaleService()),
      ChangeNotifierProvider(create: (_) => PathHistoryService(_storage)),
      ChangeNotifierProvider(create: (_) => BleDebugLogService()),
      ChangeNotifierProvider(create: (_) => AppDebugLogService()),
      ChangeNotifierProvider(create: (_) => UiViewStateService()),
      Provider.value(value: _storage),
      ChangeNotifierProvider(
        create: (_) => MapTileCacheService(appSettingsService: settings),
      ),
    ],
    child: MaterialApp(
      theme: MeshTheme.light(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  );

  Future<List<SettingsSearchEntry>> entries(WidgetTester tester) async {
    late List<SettingsSearchEntry> entries;
    await tester.pumpWidget(
      app(
        Builder(
          builder: (context) {
            entries = settingsSearchEntries(context);
            return const SizedBox();
          },
        ),
      ),
    );
    return entries;
  }

  /// Turns on every switch that reveals more rows.
  Future<void> revealAll(WidgetTester tester) => tester.runAsync(() async {
    await settings.setNotificationsEnabled(true);
    await settings.setAppLockEnabled(true);
    await settings.setChannelMinHopsEnabled(true);
    await settings.setImageMessagesEnabled(true);
    await settings.setTranslationEnabled(true);
    await filter.updateSettings(
      filter.settings.copyWith(enabled: true, duplicates: true),
    );
  });
}

/// Runs page transitions, scrolling and the highlight. Not pumpAndSettle: a
/// connected radio keeps some pages animating.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Finder get _field => find.widgetWithIcon(TextField, Icons.search);

String _titleOf(Widget row) => switch (row) {
  MeshNavTile(:final title) => title,
  ListTile(title: Text(:final data?)) => data,
  InputDecorator(:final decoration) => decoration.labelText ?? '',
  Text(:final data?) => data,
  _ => '',
};

/// Row titles on the page now, without the options inside dropdowns.
Set<String> _rowTitles(WidgetTester tester) => {
  for (final tile in tester.widgetList<MeshNavTile>(find.byType(MeshNavTile)))
    tile.title,
  for (final tile in tester.widgetList<ListTile>(find.byType(ListTile)))
    if (tile.title case Text(:final data?)) data,
};

void main() {
  testWidgets('every indexed row is found on its page', (tester) async {
    final harness = await _Harness.create(tester);
    await harness.revealAll(tester);
    final entries = await harness.entries(tester);
    final rows = entries.where((e) => e.page != null && !e.opensPage).toList();
    expect(rows.length, greaterThan(70));

    final problems = <String>[];
    for (final entry in rows) {
      await tester.pumpWidget(
        harness.app(
          SettingsRowFinder(
            key: UniqueKey(),
            // Advert Location is off on the simulated radio, which hides one row.
            titles: [
              entry.title,
              if (entry.shownBy == _l10n.settings_advertLocation)
                entry.shownBy!,
            ],
            child: entry.page!(),
          ),
        ),
      );
      await tester.pump();
      await _settle(tester);
      final row = tester
          .state<SettingsRowFinderState>(find.byType(SettingsRowFinder))
          .debugRow;
      if (row == null) {
        problems.add('${entry.section}: ${entry.title}');
      } else {
        final box = tester.renderObject<RenderBox>(find.byWidget(row).first);
        final top = box.localToGlobal(Offset.zero).dy;
        if (top < 0 || top > 915) {
          problems.add('off screen at $top: ${entry.title}');
        }
        expect(
          _titleOf(row),
          anyOf(entry.title, _l10n.settings_advertLocation),
        );
      }
    }
    expect(problems, isEmpty);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('every settings row is indexed', (tester) async {
    final harness = await _Harness.create(tester);
    await harness.revealAll(tester);
    final indexed = {for (final e in await harness.entries(tester)) e.title};

    tester.view.physicalSize = const Size(800, 9000);
    final pages = <Widget>[
      const SettingsScreen(),
      const AppSettingsScreen(),
      const LocationSettingsScreen(),
      const ContactSettingsScreen(),
      const PrivacySettingsScreen(),
      const MessageFilterSettingsScreen(),
      RadioSettingsScreen(connector: harness.connector),
    ];
    for (final page in pages) {
      await tester.pumpWidget(harness.app(page));
      await _settle(tester);
      final titles = _rowTitles(tester)
        // The Device Info row is titled with the radio's name.
        ..remove(harness.connector.deviceDisplayName)
        // A downloaded or downloadable model, not a setting.
        ..removeWhere((title) => title.startsWith('Model'));
      expect(titles, isNotEmpty, reason: '$page');
      expect(titles.difference(indexed), isEmpty, reason: '$page');
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('everyday words, misspellings and phrases find settings', (
    tester,
  ) async {
    final harness = await _Harness.create(tester);
    final entries = await harness.entries(tester);
    List<String> search(String query) => [
      for (final entry in searchSettings(entries, query)) entry.title,
    ];
    final textSize = _l10n.appSettings_chatTextSize(100);

    expect(search('font size').first, textSize);
    expect(search('bigger text').first, textSize);
    expect(search('dark mode').first, _l10n.appSettings_theme);
    expect(search('LANGUAGE').first, _l10n.appSettings_language);
    expect(search('langage').first, _l10n.appSettings_language);
    expect(
      search('notificatons'),
      contains(_l10n.appSettings_enableNotifications),
    );
    expect(search('gps').first, _l10n.settings_locationGPSEnable);
    expect(search('miles').first, _l10n.appSettings_unitsTitle);
    expect(search('spam').take(3), contains(_l10n.messageFilter_title));
    expect(search('restart').first, _l10n.settings_rebootDevice);
    expect(search('frequency').first, _l10n.settings_frequency);
    expect(search('offline map').first, _l10n.appSettings_offlineMapCache);
    expect(
      search('turn off notifications'),
      contains(_l10n.appSettings_enableNotifications),
    );
    expect(
      search('share my location'),
      contains(_l10n.settings_advertLocation),
    );
    expect(search('qzxv'), isEmpty);
    expect(search('   '), isEmpty);
    // A specific word stays specific.
    expect(search('spreading').length, lessThan(4));
  });

  testWidgets('a result opens its page at the row; Back keeps the search', (
    tester,
  ) async {
    final harness = await _Harness.create(tester, connect: false);
    await tester.pumpWidget(harness.app(const SettingsScreen()));
    await tester.enterText(_field, 'units');
    await tester.pump();
    await tester.tap(find.text(_l10n.appSettings_unitsTitle));
    await _settle(tester);

    expect(find.byType(AppSettingsScreen), findsOneWidget);
    expect(
      find.text(_l10n.appSettings_unitsTitle).hitTestable(),
      findsOneWidget,
    );

    await tester.pageBack();
    await _settle(tester);
    expect(find.byType(AppSettingsScreen), findsNothing);
    expect(find.text(_l10n.appSettings_unitsTitle), findsOneWidget);
  });

  testWidgets('a hidden row falls back to the switch that shows it', (
    tester,
  ) async {
    final harness = await _Harness.create(tester, connect: false);
    await tester.pumpWidget(harness.app(const SettingsScreen()));
    await tester.enterText(_field, _l10n.translation_composerTitle);
    await tester.pump();
    await tester.tap(
      find.widgetWithText(MeshNavTile, _l10n.translation_composerTitle),
    );
    await _settle(tester);
    expect(
      find.text(_l10n.translation_enableTitle).hitTestable(),
      findsOneWidget,
    );
  });

  testWidgets('an action is shown in the list, not run', (tester) async {
    final harness = await _Harness.create(tester);
    await tester.pumpWidget(harness.app(const SettingsScreen()));
    await tester.enterText(_field, 'erase');
    await tester.pump();
    await tester.tap(find.text(_l10n.settings_deleteAllContacts));
    await _settle(tester);

    expect(find.byType(AlertDialog), findsNothing);
    expect(tester.widget<TextField>(_field).controller!.text, isEmpty);
    expect(
      find.text(_l10n.settings_deleteAllContacts).hitTestable(),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a row above where the list was scrolled to is shown', (
    tester,
  ) async {
    final harness = await _Harness.create(tester);
    tester.view.physicalSize = const Size(412, 500);
    await tester.pumpWidget(harness.app(const SettingsScreen()));
    final list = tester.state<ScrollableState>(
      find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    // Extents are estimates until the last row is built.
    for (var i = 0; i < 5; i++) {
      list.position.jumpTo(list.position.maxScrollExtent);
      await tester.pump();
    }
    expect(find.text(_l10n.settings_syncTime), findsNothing);
    await tester.enterText(_field, _l10n.settings_syncTime);
    await tester.pump();
    await tester.tap(
      find.widgetWithText(MeshNavTile, _l10n.settings_syncTime).first,
    );
    await _settle(tester);
    expect(
      _titleOf(
        tester
            .state<SettingsRowFinderState>(find.byType(SettingsRowFinder))
            .debugRow!,
      ),
      _l10n.settings_syncTime,
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('offline, a radio setting is listed but disabled', (
    tester,
  ) async {
    final harness = await _Harness.create(tester, connect: false);
    await tester.pumpWidget(harness.app(const SettingsScreen()));
    await tester.enterText(_field, 'bandwidth');
    await tester.pump();
    final tile = tester.widget<MeshNavTile>(
      find.widgetWithText(MeshNavTile, _l10n.settings_bandwidth),
    );
    expect(tile.onTap, isNull);
    expect(tile.subtitle, contains(_l10n.settings_requiresConnection));
  });

  testWidgets('system Back clears the search before leaving', (tester) async {
    final harness = await _Harness.create(tester, connect: false);
    await tester.pumpWidget(harness.app(const SettingsScreen()));
    await tester.enterText(_field, 'qzxv');
    await tester.pump();
    expect(find.text(_l10n.settingsSearch_noResults), findsOneWidget);
    await tester.binding.handlePopRoute();
    await _settle(tester);
    expect(find.text(_l10n.settingsSearch_noResults), findsNothing);
    expect(find.byType(SettingsScreen), findsOneWidget);
  });
}
