import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/models/chat_background.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/screens/line_of_sight_map_screen.dart';
import 'package:meshcore_open/screens/map_cache_screen.dart';
import 'package:meshcore_open/screens/map_screen.dart';
import 'package:meshcore_open/screens/repeater_settings_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/chat_background.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

class _UnusedCacheManager implements BaseCacheManager {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoTiles extends MapTileCacheService {
  _NoTiles(AppSettingsService settings)
    : super(appSettingsService: settings, cacheManager: _UnusedCacheManager());

  @override
  Widget buildTileLayer(BuildContext context, {double opacity = 1}) =>
      const SizedBox.shrink();

  @override
  Future<CachedTileInventory> getCachedTileInventory() async =>
      const CachedTileInventory(tiles: [], totalBytes: 0);
}

List<SemanticsNode> _sliders() => find.semantics
    .byPredicate((node) => node.flagsCollection.isSlider)
    .evaluate()
    .toList();

// Without semanticFormatterCallback a slider's value is read as a percentage
// of its range, not the text shown for it.
void main() {
  late AppSettingsService settings;
  late MeshCoreConnector connector;
  late _NoTiles tiles;
  late PathHistoryService paths;
  late UiViewStateService viewState;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    settings = AppSettingsService();
    connector = MeshCoreConnector();
    tiles = _NoTiles(settings);
    paths = PathHistoryService(StorageService());
    viewState = UiViewStateService();
  });

  tearDown(() {
    viewState.dispose();
    paths.dispose();
    tiles.dispose();
    connector.dispose();
    settings.dispose();
  });

  Future<void> pumpScreen(WidgetTester tester, Widget home) async {
    tester.view.physicalSize = const Size(1080, 6000);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: connector),
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider<MapTileCacheService>.value(value: tiles),
          ChangeNotifierProvider.value(value: paths),
          ChangeNotifierProvider.value(value: viewState),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: home,
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('chat background fade reads the percentage shown', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    Future<SemanticsNode> pumpFade(double fade) async {
      await pumpScreen(
        tester,
        Scaffold(
          body: ChatBackgroundPicker(
            value: ChatBackground.color(const Color(0xFF166534), fade: fade),
            onChanged: (_) {},
          ),
        ),
      );
      return _sliders().single;
    }

    var node = await pumpFade(0.3);
    expect(node.value, '30%');
    expect(node.increasedValue, '40%');
    expect(node.decreasedValue, '20%');

    // Holiday presets use 0.35, between two steps of the slider.
    node = await pumpFade(0.35);
    expect(node.value, '35%');
    expect(node.increasedValue, '40%');
    expect(node.decreasedValue, '20%');

    node = await pumpFade(0.75);
    expect(node.value, '75%');
    expect(node.increasedValue, '90%');
    expect(node.decreasedValue, '70%');
    semantics.dispose();
  });

  testWidgets('map cache zoom range reads the zoom levels', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpScreen(tester, const MapCacheScreen());

    final thumbs = _sliders();
    expect(thumbs.map((node) => node.value), ['10', '15']);
    expect(thumbs.first.increasedValue, '11');
    expect(thumbs.last.decreasedValue, '14');
    semantics.dispose();
  });

  testWidgets('map last seen filter reads the time shown', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpScreen(tester, const MapScreen());
    await tester.tap(find.byTooltip(_l10n.map_filterNodes));
    await tester.pumpAndSettle();

    // The default filter is 168 hours.
    final node = _sliders().single;
    expect(node.value, '1 ${_l10n.time_week}');
    expect(node.increasedValue, '1 ${_l10n.time_week}');
    expect(node.decreasedValue, '7 ${_l10n.time_days}');
    await tester.pumpWidget(const SizedBox.shrink());
    semantics.dispose();
  });

  // The default 5 m is 16.4 ft, between two steps of the feet slider.
  for (final (units, unit, shown, up, down) in [
    (UnitSystem.metric, 'm', '5.0', '6.0', '4.0'),
    (UnitSystem.imperial, 'ft', '16.4', '17.0', '15.0'),
  ]) {
    testWidgets('line of sight antenna heights read the height shown in '
        '${units.name}', (tester) async {
      final semantics = tester.ensureSemantics();
      await settings.setUnitSystem(units);
      await pumpScreen(
        tester,
        const LineOfSightMapScreen(title: 'LOS', candidates: []),
      );
      await tester.tap(find.text(_l10n.losMenuTitle));
      await tester.pumpAndSettle();

      final sliders = _sliders();
      expect(sliders.map((node) => node.value), [
        _l10n.losAntennaA(shown, unit),
        _l10n.losAntennaB(shown, unit),
      ]);
      expect(sliders.first.increasedValue, _l10n.losAntennaA(up, unit));
      expect(sliders.last.decreasedValue, _l10n.losAntennaB(down, unit));
      semantics.dispose();
    });
  }

  testWidgets('line of sight antenna height set in feet reads in meters', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await settings.setUnitSystem(UnitSystem.imperial);
    await pumpScreen(
      tester,
      const LineOfSightMapScreen(title: 'LOS', candidates: []),
    );
    await tester.tap(find.text(_l10n.losMenuTitle));
    await tester.pumpAndSettle();
    tester.widget<Slider>(find.byType(Slider).first).onChanged!(100);
    await settings.setUnitSystem(UnitSystem.metric);
    await tester.pump();

    // 100 ft is 30.48 m, halfway between two steps of the meters slider.
    expect(find.text(_l10n.losAntennaA('30.5', 'm')), findsOneWidget);
    expect(_sliders().first.value, _l10n.losAntennaA('30.5', 'm'));
    semantics.dispose();
  });

  testWidgets('repeater settings sliders read the value shown', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpScreen(
      tester,
      RepeaterSettingsScreen(
        repeater: Contact(
          publicKey: Uint8List(32),
          name: 'Repeater',
          type: 2,
          pathLength: 0,
          path: Uint8List(0),
          lastSeen: DateTime(2026),
        ),
        password: 'x',
      ),
    );

    // Not loaded yet: the dash shown for unknown values.
    final dutyCycle = _sliders().first;
    expect(dutyCycle.value, '—');
    expect(dutyCycle.increasedValue, _l10n.repeater_dutyCyclePercent(2));

    dutyCycle.owner!.performAction(dutyCycle.id, SemanticsAction.increase);
    await tester.pump();

    final changed = _sliders().first;
    expect(changed.value, _l10n.repeater_dutyCyclePercent(2));
    expect(changed.increasedValue, _l10n.repeater_dutyCyclePercent(3));
    expect(changed.decreasedValue, _l10n.repeater_dutyCyclePercent(1));
    semantics.dispose();
  });
}
