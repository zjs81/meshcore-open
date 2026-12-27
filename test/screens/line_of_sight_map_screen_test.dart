import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/screens/line_of_sight_map_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _l10n = AppLocalizationsEn();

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

void main() {
  late AppSettingsService settings;
  late MeshCoreConnector connector;
  late _NoTiles tiles;
  late UiViewStateService viewState;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    settings = AppSettingsService();
    connector = MeshCoreConnector();
    tiles = _NoTiles(settings);
    viewState = UiViewStateService();
  });

  tearDown(() {
    viewState.dispose();
    tiles.dispose();
    connector.dispose();
    settings.dispose();
  });

  testWidgets(
    'disposing LineOfSightMapScreen while rename dialog is open does not throw on save',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 2000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final showScreen = ValueNotifier<bool>(true);
      addTearDown(showScreen.dispose);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: connector),
            ChangeNotifierProvider.value(value: settings),
            ChangeNotifierProvider<MapTileCacheService>.value(value: tiles),
            ChangeNotifierProvider.value(value: viewState),
          ],
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ValueListenableBuilder<bool>(
              valueListenable: showScreen,
              builder: (_, visible, _) => visible
                  ? const LineOfSightMapScreen(title: 'LOS', candidates: [])
                  : const Scaffold(body: SizedBox.shrink()),
            ),
          ),
        ),
      );

      // Add a custom point via the map callback.
      final map = tester.widget<FlutterMap>(find.byType(FlutterMap));
      map.options.onSecondaryTap!(
        TapPosition(Offset.zero, Offset.zero),
        const LatLng(37.7749, -122.4194),
      );
      await tester.pump();

      // Open the LOS menu and start renaming the custom point.
      await tester.tap(find.text(_l10n.losMenuTitle));
      await tester.pumpAndSettle();

      final editButton = find.byTooltip(_l10n.common_edit);
      await tester.ensureVisible(editButton);
      await tester.tap(editButton);
      await tester.pumpAndSettle();
      expect(find.text(_l10n.losRenameCustomPoint), findsOneWidget);

      // Dispose the underlying LineOfSightMapScreen while the dialog is open.
      showScreen.value = false;
      await tester.pump();
      expect(find.byType(LineOfSightMapScreen), findsNothing);
      expect(find.text(_l10n.losRenameCustomPoint), findsOneWidget);

      // Save the new label; should return cleanly without calling setState.
      await tester.enterText(find.byType(TextField), 'Ridge');
      await tester.tap(find.text(_l10n.common_save));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    },
  );
}
