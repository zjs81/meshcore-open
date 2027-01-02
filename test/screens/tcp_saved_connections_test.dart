import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/models/tcp_connection.dart';
import 'package:meshcore_open/screens/tcp_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';

final _l10n = AppLocalizationsEn();
const _home = TcpConnection(host: '192.168.1.40', port: 5000, name: 'Home');
const _boat = TcpConnection(host: 'boat.example', port: 5001);

/// Connects without telling its listeners, so the page stays open.
class _FakeRadio extends MeshCoreConnector {
  bool fail = false;
  String? _endpoint;

  @override
  MeshCoreConnectionState get state => MeshCoreConnectionState.disconnected;
  @override
  bool get isTcpTransportConnected => _endpoint != null;
  @override
  String? get activeTcpEndpoint => _endpoint;

  @override
  Future<void> connectTcp({required String host, required int port}) async {
    if (fail) throw StateError('no route');
    _endpoint = '$host:$port';
  }
}

Future<AppSettingsService> _pump(
  WidgetTester tester,
  _FakeRadio radio, [
  List<TcpConnection> saved = const [],
]) async {
  final settings = AppSettingsService();
  await settings.setSavedTcpConnections(saved);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
        ChangeNotifierProvider.value(value: settings),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: TcpScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return settings;
}

Future<void> _menu(WidgetTester tester, String row, String action) async {
  await tester.tap(
    find.descendant(
      of: find.widgetWithText(ListTile, row),
      matching: find.byIcon(Icons.more_vert),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text(action));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  test('settings keep the list and drop entries that make no sense', () {
    final settings = AppSettings(savedTcpConnections: const [_home, _boat]);
    expect(AppSettings.fromJson(settings.toJson()).savedTcpConnections, const [
      _home,
      _boat,
    ]);
    expect(AppSettings.fromJson(const {}).savedTcpConnections, isEmpty);
    expect(TcpConnection.listFromJson('x'), isEmpty);
    expect(
      TcpConnection.listFromJson([
        null,
        {'host': '', 'port': 5000},
        {'host': 'a', 'port': 0},
        {'host': 'a', 'port': 70000},
        {'host': 'a', 'port': '5000'},
        {'host': ' boat.example ', 'port': 5001, 'name': 3},
      ]),
      const [_boat],
    );
  });

  test('an IPv6 endpoint has brackets', () {
    expect(
      const TcpConnection(host: 'fd00::1', port: 5000).endpoint,
      '[fd00::1]:5000',
    );
    expect(_boat.endpoint, 'boat.example:5001');
  });

  testWidgets('a connection is saved only after it worked', (tester) async {
    final radio = _FakeRadio()..fail = true;
    final settings = await _pump(tester, radio);
    expect(find.byType(ListTile), findsNothing);

    await tester.enterText(find.byType(TextField).first, '192.168.1.40');
    await tester.enterText(find.byType(TextField).last, '5000');
    await tester.tap(find.byKey(const Key('tcp_connect_button')));
    await tester.pumpAndSettle();
    expect(settings.settings.savedTcpConnections, isEmpty);

    radio.fail = false;
    await tester.tap(find.byKey(const Key('tcp_connect_button')));
    await tester.pumpAndSettle();
    expect(settings.settings.savedTcpConnections, const [
      TcpConnection(host: '192.168.1.40', port: 5000),
    ]);
    expect(find.widgetWithText(ListTile, '192.168.1.40:5000'), findsOneWidget);
  });

  testWidgets('a tap connects, fills the fields and moves the row up', (
    tester,
  ) async {
    final radio = _FakeRadio();
    final settings = await _pump(tester, radio, const [_boat, _home]);
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(radio.activeTcpEndpoint, _home.endpoint);
    expect(find.widgetWithText(TextField, _home.host), findsOneWidget);
    // The name stays.
    expect(settings.settings.savedTcpConnections, const [_home, _boat]);
  });

  testWidgets('edit checks the endpoint and merges the same one', (
    tester,
  ) async {
    final settings = await _pump(tester, _FakeRadio(), const [_home, _boat]);
    await _menu(tester, 'boat.example:5001', _l10n.common_edit);
    final fields = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(TextField),
    );
    await tester.enterText(fields.at(0), 'Boat');
    await tester.enterText(fields.at(2), '99999');
    await tester.tap(find.text(_l10n.common_save));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.tcpErrorPortInvalid), findsOneWidget);

    await tester.enterText(fields.at(1), _home.host);
    await tester.enterText(fields.at(2), '${_home.port}');
    await tester.tap(find.text(_l10n.common_save));
    await tester.pumpAndSettle();
    expect(settings.settings.savedTcpConnections, [
      TcpConnection(host: _home.host, port: _home.port, name: 'Boat'),
    ]);
  });

  testWidgets('remove can be undone', (tester) async {
    final settings = await _pump(tester, _FakeRadio(), const [_home, _boat]);
    await _menu(tester, 'Home', _l10n.common_remove);
    expect(settings.settings.savedTcpConnections, const [_boat]);
    expect(find.text(_l10n.tcpSaved_removed('Home')), findsOneWidget);
    await tester.tap(find.text(_l10n.common_undo));
    await tester.pumpAndSettle();
    expect(settings.settings.savedTcpConnections, const [_home, _boat]);
  });
}
