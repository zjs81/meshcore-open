import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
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
import 'package:meshcore_open/widgets/mesh_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

class _Connector extends MeshCoreConnector {
  List<Contact> nodes = [];
  bool connected = true;
  bool failRemove = false;
  Contact? removed;
  bool? keptMessages;

  @override
  bool get isConnected => connected;

  @override
  List<Contact> get allContacts => List.unmodifiable(nodes);

  @override
  List<Contact> get contacts => List.unmodifiable(nodes);

  @override
  Future<void> getChannels({int? maxChannels, bool force = false}) async {}

  @override
  Future<void> removeContact(
    Contact contact, {
    bool keepMessages = false,
  }) async {
    if (failRemove) throw StateError('radio rejected');
    removed = contact;
    keptMessages = keepMessages;
    nodes = [
      for (final node in nodes)
        if (node.publicKeyHex == contact.publicKeyHex)
          node.copyWith(isActive: false)
        else
          node,
    ];
    notifyListeners();
  }
}

class _UnusedCacheManager implements BaseCacheManager {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _SilentTiles extends MapTileCacheService {
  _SilentTiles(AppSettingsService settings)
    : super(appSettingsService: settings, cacheManager: _UnusedCacheManager());

  @override
  Widget buildTileLayer(BuildContext context, {double opacity = 1}) {
    return const SizedBox.shrink();
  }
}

Contact _node({
  int type = advTypeRepeater,
  bool active = true,
  String name = 'Hilltop',
}) {
  return Contact(
    publicKey: Uint8List.fromList(List.filled(32, 7)),
    name: name,
    type: type,
    pathLength: 0,
    path: Uint8List(0),
    latitude: 45.53,
    longitude: -122.7,
    lastSeen: DateTime.now(),
    isActive: active,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Connector connector;
  late AppSettingsService settings;
  late _SilentTiles tiles;
  late PathHistoryService paths;
  late UiViewStateService viewState;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    connector = _Connector();
    settings = AppSettingsService();
    tiles = _SilentTiles(settings);
    paths = PathHistoryService(StorageService());
    viewState = UiViewStateService();
  });

  tearDown(() {
    connector.dispose();
    settings.dispose();
    tiles.dispose();
    paths.dispose();
    viewState.dispose();
  });

  Future<void> openMap(WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider.value(value: paths),
          ChangeNotifierProvider.value(value: viewState),
          ChangeNotifierProvider<MapTileCacheService>.value(value: tiles),
        ],
        child: MaterialApp(
          theme: MeshTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const MapScreen(
            highlightPosition: LatLng(45.53, -122.7),
            highlightZoom: 15,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
  }

  Future<void> openNode(WidgetTester tester, String name) async {
    final marker = find.byWidgetPredicate((widget) {
      return widget is Semantics &&
          (widget.properties.label?.startsWith('$name,') ?? false);
    });
    expect(marker, findsOneWidget);
    final gesture = tester.widget<GestureDetector>(
      find.descendant(of: marker, matching: find.byType(GestureDetector)),
    );
    gesture.onTap!.call();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
  }

  int pinsAtNode(WidgetTester tester) {
    const node = LatLng(45.53, -122.7);
    return tester
        .widgetList<MarkerLayer>(find.byType(MarkerLayer))
        .expand((layer) => layer.markers)
        .where((marker) => marker.point == node)
        .length;
  }

  Finder removeButton() =>
      find.widgetWithIcon(TextButton, Icons.delete_outline);

  Future<void> openCardMenu(WidgetTester tester) async {
    final icons = find.byIcon(Icons.more_vert);
    expect(icons, findsNWidgets(2));
    final first = tester.getCenter(icons.at(0));
    final second = tester.getCenter(icons.at(1));
    await tester.tapAt(first.dy >= second.dy ? first : second);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('saved contacts of every type can be removed from the map', (
    tester,
  ) async {
    connector.nodes = [_node()];
    await openMap(tester);
    final pinsBefore = pinsAtNode(tester);
    expect(pinsBefore, greaterThan(1));

    await openNode(tester, 'Hilltop');
    expect(find.byTooltip(_l10n.map_centerOnNode), findsOneWidget);
    expect(find.text(_l10n.map_manageRepeater), findsOneWidget);

    for (final type in [
      advTypeChat,
      advTypeRoom,
      advTypeSensor,
      advTypeRepeater,
    ]) {
      connector.nodes = [_node(type: type)];
      connector.notifyListeners();
      await tester.pump();
      expect(find.byIcon(Icons.more_vert), findsNWidgets(2));
      expect(removeButton(), findsOneWidget);
    }

    final details = tester.getRect(
      find.widgetWithText(TextButton, _l10n.map_details),
    );
    final buttonRect = tester.getRect(removeButton());
    expect(buttonRect.top, greaterThan(details.center.dy));
    expect(buttonRect.right, closeTo(details.right, 1));
    final enabledButton = tester.widget<TextButton>(removeButton());
    expect(enabledButton.onPressed, isNotNull);
    expect(
      enabledButton.style?.foregroundColor?.resolve(const {}),
      Theme.of(tester.element(removeButton())).colorScheme.error,
    );

    await openCardMenu(tester);

    final row = tester.widget<MeshMenuItemRow>(find.byType(MeshMenuItemRow));
    expect(row.label, _l10n.contacts_removeFromContacts);
    expect(
      row.color,
      Theme.of(tester.element(find.byType(MeshMenuItemRow))).colorScheme.error,
    );

    await tester.tap(find.byType(MeshMenuItemRow));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text(_l10n.contacts_removeFromContacts), findsWidgets);
    expect(
      find.text(_l10n.contacts_removeFromContactsConfirm('Hilltop')),
      findsOneWidget,
    );
    expect(find.text(_l10n.contacts_keepChatHistory), findsOneWidget);

    await tester.tap(find.text(_l10n.contacts_remove));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(connector.removed?.name, 'Hilltop');
    expect(connector.keptMessages, isFalse);
    expect(connector.nodes.single.isActive, isFalse);
    // The highlight pin stays. The node marker and its label leave.
    expect(pinsAtNode(tester), lessThan(pinsBefore));
    expect(find.text(_l10n.map_contactRemoved('Hilltop')), findsOneWidget);
    expect(find.byTooltip(_l10n.map_centerOnNode), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('discovered contacts have no delete action', (tester) async {
    connector.nodes = [_node(active: false, name: 'Heard')];
    await openMap(tester);
    await openNode(tester, 'Heard');

    expect(find.byTooltip(_l10n.common_close), findsOneWidget);
    expect(find.byIcon(Icons.more_vert), findsOneWidget);
    expect(find.text(_l10n.contacts_removeFromContacts), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('delete is disabled while the radio is disconnected', (
    tester,
  ) async {
    connector.connected = false;
    connector.nodes = [_node()];
    await openMap(tester);
    await openNode(tester, 'Hilltop');

    final button = tester.widget<TextButton>(removeButton());
    expect(button.onPressed, isNull);
    expect(
      button.style?.foregroundColor?.resolve({WidgetState.disabled}),
      isNot(Theme.of(tester.element(removeButton())).colorScheme.error),
    );

    await tester.tap(removeButton());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(
      find.text(_l10n.contacts_removeFromContactsConfirm('Hilltop')),
      findsNothing,
    );

    await openCardMenu(tester);

    final item = tester.widget<PopupMenuItem<String>>(
      find.widgetWithText(
        PopupMenuItem<String>,
        _l10n.contacts_removeFromContacts,
      ),
    );
    expect(item.enabled, isFalse);
    final row = tester.widget<MeshMenuItemRow>(find.byType(MeshMenuItemRow));
    expect(row.color, isNull);

    await tester.tap(find.byType(MeshMenuItemRow));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(connector.removed, isNull);
    expect(
      find.text(_l10n.contacts_removeFromContactsConfirm('Hilltop')),
      findsNothing,
    );
    expect(pinsAtNode(tester), greaterThan(1));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the button under Details removes the contact', (tester) async {
    connector.nodes = [_node()];
    await openMap(tester);
    final pinsBefore = pinsAtNode(tester);
    await openNode(tester, 'Hilltop');

    await tester.tap(removeButton());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(
      find.text(_l10n.contacts_removeFromContactsConfirm('Hilltop')),
      findsOneWidget,
    );
    expect(find.text(_l10n.contacts_keepChatHistory), findsOneWidget);

    await tester.tap(find.text(_l10n.contacts_remove));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(connector.removed?.name, 'Hilltop');
    expect(connector.keptMessages, isFalse);
    expect(pinsAtNode(tester), lessThan(pinsBefore));
    expect(find.text(_l10n.map_contactRemoved('Hilltop')), findsOneWidget);
    expect(find.byTooltip(_l10n.map_centerOnNode), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a failed remove keeps the card and the marker', (tester) async {
    connector.failRemove = true;
    connector.nodes = [_node()];
    await openMap(tester);
    final pinsBefore = pinsAtNode(tester);
    await openNode(tester, 'Hilltop');
    await openCardMenu(tester);

    await tester.tap(find.byType(MeshMenuItemRow));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(_l10n.contacts_remove));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(connector.removed, isNull);
    expect(connector.nodes.single.isActive, isTrue);
    expect(find.text(_l10n.contacts_removeFailed), findsOneWidget);
    expect(find.text(_l10n.map_contactRemoved('Hilltop')), findsNothing);
    expect(find.byTooltip(_l10n.map_centerOnNode), findsOneWidget);
    expect(pinsAtNode(tester), pinsBefore);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
