import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/path_selection.dart';
import 'package:meshcore_open/models/telemetry_reply.dart';
import 'package:meshcore_open/screens/node_location_screen.dart';
import 'package:meshcore_open/screens/telemetry_history_screen.dart';
import 'package:meshcore_open/screens/telemetry_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/telemetry_profile_service.dart';
import 'package:meshcore_open/storage/history_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/telemetry_history_store.dart';
import 'package:meshcore_open/widgets/telemetry_location_map.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _l10n = AppLocalizationsEn();

List<int> _gps(int channel, double latitude, double longitude) {
  final lat = (latitude * 10000).round();
  final lon = (longitude * 10000).round();
  return [
    channel, 136, //
    (lat >> 16) & 0xff, (lat >> 8) & 0xff, lat & 0xff,
    (lon >> 16) & 0xff, (lon >> 8) & 0xff, lon & 0xff,
    0, 0, 0,
  ];
}

List<int> _temperature(int channel, int tenths) => [
  channel,
  103,
  tenths >> 8,
  tenths & 0xff,
];

/// A radio that confirms every telemetry request and answers it with the
/// next of [replies] after [replyDelay]; once they run out the request
/// times out after 5 s.
class _Radio extends MeshCoreConnector {
  _Radio(Iterable<List<int>> replies, {this.replyDelay = Duration.zero})
    : replies = replies.toList();

  final List<List<int>> replies;
  final Duration replyDelay;
  bool connected = true;
  bool failSend = false;
  int requests = 0;
  int pathResults = 0;

  @override
  void recordRepeaterPathResult(
    Contact contact,
    PathSelection selection,
    bool success,
    int? tripTimeMs,
  ) => pathResults++;

  void comeOnline() {
    connected = true;
    notifyListeners();
  }

  @override
  bool get isConnected => connected;

  @override
  String get storageKeyHex => 'c0' * 32;

  @override
  Future<PathSelection> preparePathForContactSend(Contact contact) async =>
      const PathSelection(pathBytes: [], hopCount: -1, useFlood: true);

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    if (failSend) throw StateError('not sent');
    requests++;
    final lpp = replies.isEmpty ? null : replies.removeAt(0);
    Future<void>.delayed(Duration.zero, () {
      final sent = ByteData(10)
        ..setUint8(0, respCodeSent)
        ..setUint32(2, 77, Endian.little)
        ..setUint32(6, 5000, Endian.little);
      handleFrameForTest(sent.buffer.asUint8List());
    });
    if (lpp == null) return;
    Future<void>.delayed(replyDelay, () {
      handleFrameForTest([pushCodeBinaryResponse, 0, 77, 0, 0, 0, ...lpp]);
    });
  }
}

final Contact _repeater = Contact(
  publicKey: Uint8List.fromList(List<int>.generate(32, (i) => 0x40 + i)),
  name: 'Ridge Repeater',
  type: advTypeRepeater,
  pathLength: 0,
  path: Uint8List(0),
  lastSeen: DateTime(2026, 12, 14),
);

Future<void> _open(
  WidgetTester tester,
  _Radio radio, {
  Size size = const Size(900, 3200),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final settings = AppSettingsService();
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider(
          create: (_) => MapTileCacheService(appSettingsService: settings),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: TelemetryScreen(contact: _repeater),
      ),
    ),
  );
  await _settle(tester);
}

// Not pumpAndSettle: the top bar and a map never settle.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _refresh(WidgetTester tester) async {
  await tester.tap(find.byIcon(Icons.refresh).last);
  await _settle(tester);
}

Future<void> _openAutorefresh(WidgetTester tester) async {
  await tester.tap(find.text(_l10n.common_autoRefresh));
  await _settle(tester);
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    HistoryStore.reset();
  });

  testWidgets('each valid position gets a map under its row', (tester) async {
    final radio = _Radio([
      [..._gps(1, 46.8012, 8.2257), ..._gps(2, 46.9, 8.3), ..._gps(3, 0, 0)],
    ]);
    await _open(tester, radio);
    expect(find.byType(TelemetryLocationMap), findsNWidgets(2));
    // The 0,0 of a node without a fix is a plain row.
    expect(find.byIcon(Icons.chevron_right), findsNWidgets(3));
    // Each row opens its own position.
    await tester.tap(find.textContaining('46.90000'));
    await _settle(tester);
    expect(
      tester.widget<NodeLocationScreen>(find.byType(NodeLocationScreen)),
      isA<NodeLocationScreen>()
          .having((s) => s.latitude, 'latitude', 46.9)
          .having((s) => s.longitude, 'longitude', 8.3),
    );
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a request that is not sent says so and counts for no path', (
    tester,
  ) async {
    final radio = _Radio([])..failSend = true;
    await _open(tester, radio);
    expect(find.text(_l10n.telemetry_noReplyTitle), findsOneWidget);
    // Under the title, and in the snackbar.
    expect(find.text(_l10n.telemetry_error), findsNWidgets(2));
    expect(radio.pathResults, 0);
  });

  testWidgets('History follows one GPS source', (tester) async {
    final radio = _Radio([
      _gps(2, 46.9, 8.3),
      [..._gps(1, 46.8012, 8.2257), ..._gps(2, 46.9, 8.3)],
      [..._gps(1, 46.8100, 8.2257), ..._gps(2, 46.9, 8.3)],
    ]);
    await _open(tester, radio);
    await _refresh(tester);
    await tester.tap(find.text(_l10n.telemetry_history));
    await _settle(tester);
    final history = find.byType(TelemetryHistoryScreen);
    expect(
      find.descendant(of: history, matching: find.byType(TelemetryLocationMap)),
      findsOneWidget,
    );
    // The first reply's position came from the other GPS: it is no dot.
    expect(find.text(_l10n.telemetry_joinDots), findsNothing);

    await _refresh(tester);
    expect(find.text(_l10n.telemetry_joinDots), findsOneWidget);
    expect(find.text(_l10n.telemetry_positions(2)), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a GPS value the label profile hides is not on History', (
    tester,
  ) async {
    final profile = await TelemetryProfileService.instance.importJson('''
{
  "schemaVersion": 2,
  "id": "test.hidden-gps",
  "name": "Hidden GPS",
  "match": {"firmwareVersionRegex": "^never\$"},
  "channels": [
    {"channel": 1, "lppType": "gps", "name": "Position", "hide": true}
  ]
}''');
    await TelemetryProfileService.instance.setOverride(
      _repeater.publicKeyHex,
      profile.id,
    );
    final radio = _Radio([
      for (final tenths in [200, 210])
        [..._gps(1, 46.8012, 8.2257), ..._temperature(2, tenths)],
    ]);
    await _open(tester, radio);
    expect(find.byType(TelemetryLocationMap), findsNothing);
    await _refresh(tester);
    await tester.tap(find.text(_l10n.telemetry_history));
    await _settle(tester);
    expect(find.text('21.0°C'), findsOneWidget);
    expect(find.byType(TelemetryLocationMap), findsNothing);
    expect(find.text(_l10n.settings_location.toUpperCase()), findsNothing);
  });

  testWidgets('pulling down asks again while a request is out', (tester) async {
    final radio = _Radio([]);
    await _open(tester, radio, size: const Size(400, 800));
    expect(radio.requests, 1);
    expect(find.text(_l10n.telemetry_loading), findsOneWidget);
    await tester.fling(find.byType(ListView), const Offset(0, 400), 1200);
    await _settle(tester);
    await tester.pump(const Duration(seconds: 1));
    expect(radio.requests, 2);
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('opened offline, the page still says so after reconnecting', (
    tester,
  ) async {
    final radio = _Radio([])..connected = false;
    await _open(tester, radio);
    expect(find.text(_l10n.telemetry_noData), findsOneWidget);
    radio.comeOnline();
    await _settle(tester);
    // No request goes out on its own; the page is not left blank.
    expect(radio.requests, 0);
    expect(find.text(_l10n.telemetry_noData), findsOneWidget);
  });

  testWidgets('Autorefresh waits the interval after each reply, then stops', (
    tester,
  ) async {
    await PrefsManager.instance.setInt(
      'telemetry_auto_refresh_quantity_${_repeater.publicKeyHex}',
      2,
    );
    await PrefsManager.instance.setInt(
      'telemetry_auto_refresh_interval_${_repeater.publicKeyHex}',
      10,
    );
    final radio = _Radio([
      for (final tenths in [200, 210, 220]) _temperature(1, tenths),
    ], replyDelay: const Duration(seconds: 3));
    await _open(tester, radio);
    expect(radio.requests, 1);
    await tester.pump(const Duration(seconds: 3));
    await _openAutorefresh(tester);

    // The number opens the dialog for screen readers too.
    final semantics = tester.ensureSemantics();
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(
          '${_l10n.common_interval}: ${_l10n.telemetry_intervalValue(10)}',
        ),
      ),
      isSemantics(isButton: true, hasTapAction: true),
    );
    semantics.dispose();

    await tester.tap(find.text(_l10n.telemetry_start));
    await _settle(tester);
    expect(radio.requests, 2);
    // The reply takes 3 s; the 10 s start when it arrives.
    await tester.pump(const Duration(seconds: 12));
    expect(radio.requests, 2);
    await tester.pump(const Duration(seconds: 1));
    await _settle(tester);
    expect(radio.requests, 3);
    // Two requests were asked for: the run is over.
    await tester.pump(const Duration(seconds: 30));
    expect(radio.requests, 3);
    expect(find.text(_l10n.telemetry_start), findsOneWidget);
    expect(find.text(_l10n.telemetry_autoNoReply), findsNothing);
  });

  testWidgets('a run that ends without a reply keeps saying so', (
    tester,
  ) async {
    await PrefsManager.instance.setInt(
      'telemetry_auto_refresh_quantity_${_repeater.publicKeyHex}',
      1,
    );
    final radio = _Radio([_temperature(1, 200)]);
    await _open(tester, radio);
    await _openAutorefresh(tester);
    await tester.tap(find.text(_l10n.telemetry_start));
    await _settle(tester);
    expect(find.text(_l10n.telemetry_stop), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    await _settle(tester);
    // The run has ended, and the section is then closed.
    expect(find.text(_l10n.telemetry_start), findsOneWidget);
    expect(find.text(_l10n.telemetry_autoNoReply), findsOneWidget);
    await _openAutorefresh(tester);
    expect(find.text(_l10n.telemetry_start), findsNothing);
    expect(find.text(_l10n.telemetry_autoNoReply), findsOneWidget);
    // Until the next reply.
    radio.replies.add(_temperature(1, 210));
    await _refresh(tester);
    expect(find.text(_l10n.telemetry_autoNoReply), findsNothing);
  });

  testWidgets('the History row counts this visit after Clear Saved Replies', (
    tester,
  ) async {
    final store = TelemetryHistoryStore(
      radioKeyHex: 'c0' * 32,
      nodeKeyHex: _repeater.publicKeyHex,
    );
    await tester.runAsync(
      () => store.save([
        for (var day = 1; day <= 3; day++)
          TelemetryReply(
            DateTime(2026, 12, day, 9),
            Uint8List.fromList(_temperature(1, 180 + day)),
          ),
      ]),
    );
    final radio = _Radio([
      for (final tenths in [200, 210, 220]) _temperature(1, tenths),
    ]);
    await _open(tester, radio);
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await _settle(tester);
    expect(find.textContaining('4 replies since'), findsOneWidget);

    await tester.tap(find.text(_l10n.telemetry_history));
    await _settle(tester);
    await tester.tap(find.text(_l10n.telemetry_clearSaved));
    await _settle(tester);
    await tester.tap(find.text(_l10n.common_clear));
    await _settle(tester);
    await _refresh(tester);
    await _refresh(tester);
    await tester.pageBack();
    await _settle(tester);
    // Three replies this visit; two of them saved since the clear.
    expect(find.textContaining('3 replies since'), findsOneWidget);
    expect((await tester.runAsync(store.load))!.length, 2);
  });
}
