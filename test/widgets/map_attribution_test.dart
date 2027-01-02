import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/coordinate_map_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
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

void main() {
  late AppSettingsService settings;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    settings = AppSettingsService();
  });

  Future<void> openMap(WidgetTester tester, {double textScale = 1}) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider<MapTileCacheService>(
            create: (_) => _SilentTiles(settings),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery.withClampedTextScaling(
            minScaleFactor: textScale,
            child: child!,
          ),
          home: const CoordinateMapScreen(latitude: 48.8, longitude: 8.1),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('a map credits OpenStreetMap', (tester) async {
    await openMap(tester);
    expect(find.text('© OpenStreetMap contributors'), findsOneWidget);
  });

  testWidgets('a Stadia map credits every provider', (tester) async {
    await openMap(tester);
    await settings.setMapRasterSourceId('stamen_terrain');
    await tester.pump();

    for (final name in [
      'Stadia Maps',
      'Stamen Design',
      'OpenMapTiles',
      'OpenStreetMap',
    ]) {
      expect(find.text('© $name'), findsOneWidget);
    }

    await settings.setMapRasterSourceId('outdoors');
    await tester.pump();
    expect(find.text('© Stamen Design'), findsNothing);
    expect(find.text('© Stadia Maps'), findsOneWidget);
  });

  testWidgets('large text does not grow the credit under the panel', (
    tester,
  ) async {
    await openMap(tester, textScale: 2);
    final credit = tester.getRect(find.text('© OpenStreetMap contributors'));
    expect(credit.bottom, closeTo(568, 0.1));
    // The coordinates panel ends 16 above the edge.
    expect(credit.height, lessThan(16.1));
  });

  test('every map with tiles shows the credit', () {
    final missing = [
      for (final file in Directory('lib').listSync(recursive: true))
        if (file is File && file.path.endsWith('.dart'))
          if (file.readAsStringSync() case final source
              when source.contains('tileCache.buildTileLayer(') &&
                  !source.contains('const MapAttribution()'))
            file.path,
    ];
    expect(missing, isEmpty);
  });
}
