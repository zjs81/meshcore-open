import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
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

class _Connector extends MeshCoreConnector {
  List<Contact> nodes = [];

  @override
  List<Contact> get allContacts => nodes;
}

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

Contact _node(
  int key,
  String name, {
  required int daysAgo,
  int type = advTypeRepeater,
  double? latitude = 48.8,
}) => Contact(
  publicKey: Uint8List.fromList(List.filled(32, key)),
  name: name,
  type: type,
  pathLength: 0,
  path: Uint8List(0),
  latitude: latitude == null ? null : latitude + key / 1000,
  longitude: latitude == null ? null : 8.1,
  lastSeen: DateTime.now().subtract(Duration(days: daysAgo)),
);

void main() {
  late _Connector connector;
  late AppSettingsService settings;
  late UiViewStateService viewState;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    connector = _Connector();
    settings = AppSettingsService();
    viewState = UiViewStateService();
  });

  Future<void> openMap(WidgetTester tester) => tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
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
        home: const MapScreen(
          highlightPosition: LatLng(48.8, 8.1),
          highlightZoom: 15,
        ),
      ),
    ),
  );

  testWidgets('the map says how many quiet nodes it hides and shows them', (
    tester,
  ) async {
    connector.nodes = [
      _node(1, 'Hilltop', daysAgo: 0),
      _node(2, 'Church', daysAgo: 9),
      _node(3, 'Water Tower', daysAgo: 40),
      // Would stay off the map without the time filter too.
      _node(4, 'No location', daysAgo: 9, latitude: null),
    ];
    await openMap(tester);
    await tester.pumpAndSettle();
    expect(find.text('Church'), findsNothing);
    expect(find.text('2 nodes hidden, not heard lately'), findsOneWidget);

    await tester.tap(find.text('Show all nodes'));
    await tester.pumpAndSettle();
    expect(find.text('Church'), findsOneWidget);
    expect(find.textContaining('not heard lately'), findsNothing);
  });

  testWidgets('the note can be closed and the filter stays', (tester) async {
    connector.nodes = [_node(2, 'Church', daysAgo: 9)];
    await openMap(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.textContaining('not heard lately'), findsNothing);
    expect(find.text('Church'), findsNothing);
  });

  testWidgets('nodes hidden by another filter are not counted', (tester) async {
    connector.nodes = [
      _node(1, 'Hilltop', daysAgo: 0),
      _node(2, 'Church', daysAgo: 9),
      _node(3, 'Alice', daysAgo: 9, type: advTypeChat),
    ];
    await settings.setMapShowChatNodes(false);
    await openMap(tester);
    await tester.pumpAndSettle();
    expect(find.text('1 node hidden, not heard lately'), findsOneWidget);
  });

  testWidgets('a quiet contact on the online map counts once', (tester) async {
    connector.nodes = [_node(2, 'Church', daysAgo: 9)];
    viewState.setMapSource(MapSourceOption.both);
    final old = DateTime.now().subtract(const Duration(days: 9));
    Map<String, Object?> online(String key) => {
      'key': key * 32,
      'name': 'Online $key',
      'cell': {'cell': key, 'lat': 48.8, 'lon': 8.1},
      'lastSeen': old.toUtc().toIso8601String(),
    };
    final client = MockClient(
      (_) async => http.Response(
        jsonEncode({
          'repeaters': [online('02'), online('05')],
          'links': <Object>[],
        }),
        200,
      ),
    );
    await http.runWithClient(() async {
      await openMap(tester);
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pumpAndSettle();
    }, () => client);
    expect(find.text('2 nodes hidden, not heard lately'), findsOneWidget);
  });
}
