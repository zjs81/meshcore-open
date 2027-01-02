import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/map_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _UnusedCacheManager implements BaseCacheManager {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _SilentTiles extends MapTileCacheService {
  _SilentTiles(AppSettingsService settings)
    : super(appSettingsService: settings, cacheManager: _UnusedCacheManager());

  @override
  Widget buildTileLayer(BuildContext context, {double opacity = 1}) =>
      const SizedBox.shrink();
}

/// A repeater as the server sends it, in a cell named after its position.
Map<String, Object?> _repeater(String key, String name, double lat) => {
  'key': key * 32,
  'name': name,
  'type': 2,
  'cell': {
    'cell': 'cell$lat',
    'lat': lat,
    'lon': 8.1,
    'boundary': [
      [lat + 0.01, 8.1],
      [lat, 8.115],
      [lat - 0.01, 8.1],
      [lat, 8.085],
    ],
  },
  'locationSource': 'advert',
  'status': 'active',
  'confirmed': true,
};

void main() {
  late MeshCoreConnector connector;
  late AppSettingsService settings;
  late UiViewStateService viewState;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    connector = MeshCoreConnector();
    settings = AppSettingsService();
    viewState = UiViewStateService()..setMapSource(MapSourceOption.online);
  });

  Future<void> openMap(WidgetTester tester, {required double zoom}) async {
    final client = MockClient(
      (request) async => http.Response(
        jsonEncode({
          'repeaters': [
            _repeater('aa', 'Church', 48.8),
            _repeater('bb', 'Water Tower', 48.8),
            _repeater('cc', 'Hilltop', 48.83),
          ],
          'links': <Object>[],
        }),
        200,
      ),
    );
    await http.runWithClient(() async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: connector),
            ChangeNotifierProvider.value(value: settings),
            ChangeNotifierProvider.value(
              value: PathHistoryService(StorageService()),
            ),
            ChangeNotifierProvider.value(value: viewState),
            ChangeNotifierProvider<MapTileCacheService>(
              create: (_) => _SilentTiles(settings),
            ),
          ],
          child: MaterialApp(
            theme: MeshTheme.light(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: MapScreen(
              highlightPosition: const LatLng(48.815, 8.1),
              highlightZoom: zoom,
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pumpAndSettle();
    }, () => client);
  }

  testWidgets('repeaters in one cell share a marker that lists them', (
    tester,
  ) async {
    await openMap(tester, zoom: 13);
    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();
    expect(find.text('Church'), findsOneWidget);
    expect(find.text('Water Tower'), findsOneWidget);
    expect(find.text('Hilltop'), findsNothing);

    await tester.tap(find.text('Water Tower'));
    await tester.pumpAndSettle();
    expect(find.text('Church'), findsNothing);
    expect(find.text('Water Tower'), findsOneWidget);
    expect(find.text('Manage'), findsOneWidget);
  });

  testWidgets('zoomed out, nearby cells are grouped and a tap zooms in', (
    tester,
  ) async {
    await openMap(tester, zoom: 8);
    expect(find.text('3'), findsOneWidget);
    final number = tester.widget<Text>(find.text('3')).style!.color;
    expect(number, Colors.black, reason: 'white is too faint on green');

    await tester.tap(find.text('3'));
    await tester.pumpAndSettle();
    expect(find.text('3'), findsNothing);
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('with grouping off, only one cell shares a marker', (
    tester,
  ) async {
    await settings.setMapClusterNodes(false);
    await openMap(tester, zoom: 8);
    expect(find.text('3'), findsNothing);
    expect(find.text('2'), findsOneWidget);
  });
}
