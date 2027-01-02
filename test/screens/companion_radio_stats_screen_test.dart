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
import 'package:meshcore_open/models/companion_radio_stats.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/custom_theme.dart';
import 'package:meshcore_open/models/radio_stats_history.dart';
import 'package:meshcore_open/screens/companion_radio_stats_screen.dart';
import 'package:meshcore_open/screens/packets_heard_screen.dart';
import 'package:meshcore_open/screens/repeaters_heard_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/mesh_nav_tile.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';
import 'package:meshcore_open/widgets/radio_disconnected_banner.dart';
import 'package:meshcore_open/widgets/radio_stats_charts.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

Contact _contact(int first, String name, int type, {bool onRadio = true}) =>
    Contact(
      publicKey: Uint8List.fromList([first, ...List.filled(31, 7)]),
      name: name,
      type: type,
      pathLength: 0,
      path: Uint8List(0),
      lastSeen: DateTime.now(),
      isActive: onRadio,
    );

final _ridge = _contact(0xA3, 'Ridge Repeater', advTypeRepeater);
final _harbour = _contact(0x7F, 'Harbour Room', advTypeRoom);

/// A connected radio with fixed stats and two known repeaters. Records
/// polling instead of sending.
class _FakeRadio extends MeshCoreConnector {
  bool connected = true;
  CompanionRadioStats? stats;
  final List<String> polling = [];
  DateTime? startedAt;
  int uptimeAsks = 0;
  DateTime link = DateTime(2026);
  List<Contact> knownContacts = [_ridge, _harbour];

  _FakeRadio({int noiseFloor = -112, int lastRssi = -90, bool answers = true})
    : stats = answers
          ? CompanionRadioStats(
              noiseFloorDbm: noiseFloor,
              lastRssiDbm: lastRssi,
              lastSnrDb: 6.5,
              txAirSecs: 3600 + 12 * 60,
              rxAirSecs: 6 * 3600 + 41 * 60,
              receivedAt: DateTime.now(),
            )
          : null;

  void dropLink() {
    connected = false;
    stats = null;
    notifyListeners();
  }

  void reconnect() {
    connected = true;
    link = DateTime.now();
    notifyListeners();
  }

  void notify() => notifyListeners();

  @override
  bool get isConnected => connected;
  @override
  int? get currentSf => 10;
  @override
  bool get supportsCompanionRadioStats => connected;
  @override
  CompanionRadioStats? get latestRadioStats => connected ? stats : null;
  @override
  List<Contact> get allContacts => knownContacts;
  @override
  void setPollingInterval(int i) => polling.add('every $i s');
  @override
  DateTime? get radioStartedAt => connected ? startedAt : null;
  @override
  Future<void> requestCoreStats() async => uptimeAsks++;
  @override
  DateTime? get connectedAt => connected ? link : null;
  @override
  Uint8List? get selfPublicKey => connected ? Uint8List(32) : null;
}

/// 30 minutes of slots: noise -113..-110, packets every slot, flood packets
/// through A3 (20), 7F (10), C1 (7) and 2B (5), and 8 zero hop.
void _fill(_FakeRadio radio) {
  final now = DateTime.now();
  final history = radio.radioStatsHistory;
  for (var i = 59; i >= 0; i--) {
    final at = now.subtract(Duration(seconds: 30 * i));
    history.recordStats(
      CompanionRadioStats(
        noiseFloorDbm: -110 - i % 4,
        lastRssiDbm: -90,
        lastSnrDb: 6.5,
        txAirSecs: 60 - i,
        rxAirSecs: 2 * (60 - i),
        receivedAt: at,
      ),
      now: at,
    );
  }
  // The last one 4.5 s ago, for Last Packet.
  void packet(String? via, {int rssi = -95, int ago = 0}) {
    final at = now.subtract(Duration(seconds: ago, milliseconds: 4500));
    history.recordPacket(rssi: rssi, now: at);
    if (via == null) return;
    radio.heardRepeaters.record(idHex: via, snr: 4, now: at);
  }

  // Oldest first, as the radio pushes them.
  final packets = [
    for (var i = 0; i < 20; i++) ('A3', -95, i * 60),
    for (var i = 0; i < 10; i++) ('7F', -104, i * 60),
    for (var i = 0; i < 5; i++) ('2B', -112, i * 60),
    for (var i = 0; i < 8; i++) (null, -85, i * 60),
    for (var i = 0; i < 7; i++) ('C1', -95, i * 60),
  ]..sort((a, b) => b.$3.compareTo(a.$3));
  for (final (via, rssi, ago) in packets) {
    packet(via, rssi: rssi, ago: ago);
  }
}

Widget _app(
  MeshCoreConnector connector, {
  double textScale = 1,
  ThemeData? theme,
  Locale locale = const Locale('en'),
}) {
  final storage = StorageService();
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
      ChangeNotifierProvider(create: (_) => AppSettingsService()),
      ChangeNotifierProvider(create: (_) => PathHistoryService(storage)),
      ChangeNotifierProvider(create: (_) => BleDebugLogService()),
      ChangeNotifierProvider(create: (_) => AppDebugLogService()),
      ChangeNotifierProvider(create: (_) => UiViewStateService()),
      Provider.value(value: storage),
    ],
    child: MaterialApp(
      theme: theme ?? MeshTheme.light(),
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: const CompanionRadioStatsScreen(),
    ),
  );
}

Future<void> _open(
  WidgetTester tester,
  _FakeRadio radio, {
  ThemeData? theme,
  Locale locale = const Locale('en'),
}) async {
  tester.view.physicalSize = const Size(400, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(_app(radio, theme: theme, locale: locale));
  await tester.pump(const Duration(milliseconds: 100));
}

Future<void> _scrollTo(
  WidgetTester tester,
  Finder finder, {
  bool up = false,
}) async {
  await tester.scrollUntilVisible(
    finder,
    up ? -200 : 200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pump();
}

Future<void> _close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
}

/// The tiles whose label is [label].
Finder _tile(String label) => find.ancestor(
  of: find.text(label.toUpperCase()),
  matching: find.byType(MergeSemantics),
);

/// The value of the tile whose label is [label], when it is exactly
/// [value] ("3" doesn't match "13" or "/ 30 min").
Finder _tileValue(String label, String value) => find.descendant(
  of: _tile(label),
  matching: find.byWidgetPredicate(
    (w) =>
        w is RichText &&
        RegExp('^${RegExp.escape(value)}( |\$)').hasMatch(w.text.toPlainText()),
  ),
);

/// Text in the tile whose label is [label], such as its unit.
Finder _tileText(String label, String text) => find.descendant(
  of: _tile(label),
  matching: find.textContaining(text, findRichText: true),
);

/// [count] packets from [idHex], heard now.
void _hear(_FakeRadio radio, String idHex, int count) {
  for (var i = 0; i < count; i++) {
    radio.heardRepeaters.record(idHex: idHex, snr: 2);
  }
}

/// Waits for a fresh 30 s slot, so the filled window doesn't lose its
/// oldest slot while the test runs.
Future<void> _freshSlot(WidgetTester tester) async {
  final into =
      DateTime.now().millisecondsSinceEpoch %
      RadioStatsHistory.slotLength.inMilliseconds;
  if (into < 20000) return;
  await tester.runAsync(
    () => Future<void>.delayed(Duration(milliseconds: 30100 - into)),
  );
}

/// Waits until 1 to 27 s into a minute, when the window's oldest slot is
/// the second half of a minute that has no bar.
Future<void> _firstHalfOfMinute(WidgetTester tester) async {
  final into = DateTime.now().millisecondsSinceEpoch % 60000;
  if (into >= 1000 && into < 27000) return;
  await tester.runAsync(
    () => Future<void>.delayed(
      Duration(milliseconds: (61000 - into) % 60000 + 100),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  WidgetController.hitTestWarningShouldBeFatal = true;
  final tempDir = Directory.systemTemp.createTempSync('radio_stats_test');

  setUpAll(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => tempDir.path,
        );
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  testWidgets('connected with history shows values, charts and repeaters', (
    tester,
  ) async {
    await _freshSlot(tester);
    final radio = _FakeRadio();
    _fill(radio);
    await _open(tester, radio);

    expect(find.text('Radio Stats'), findsOneWidget);
    expect(
      find.text(
        _l10n.radioStats_signalDescription(_l10n.radioStats_lastMinutes(3)),
      ),
      findsOneWidget,
    );
    expect(find.textContaining(_l10n.radioStats_accuracyNote), findsOneWidget);
    expect(
      find.text(
        _l10n.radioStats_packetsDescription(_l10n.radioStats_lastMinutes(30)),
      ),
      findsOneWidget,
    );
    expect(_tileValue('Last SNR', '6.5 dB'), findsOneWidget);
    expect(_tileValue('Last RSSI', '-90 dBm'), findsOneWidget);
    expect(_tileValue('Noise Floor', '-112 dBm'), findsOneWidget);
    expect(
      // The last 3 minutes only: readings 30 s apart, packets 60 s apart
      // (the ones 180 s old may fall just outside, with the same values).
      find.bySemanticsLabel(
        RegExp('Noise floor -113 to -110 dBm. Packet RSSI -112 to -85 dBm'),
      ),
      findsOneWidget,
    );
    final signal = tester
        .widgetList<RadioStatsChartCard>(find.byType(RadioStatsChartCard))
        .map((c) => c.painter)
        .whereType<RadioStatsSignalPainter>()
        .single
        .style;
    expect([signal.start, signal.middle, signal.end], ['3min', '90s', 'now']);
    // 4.5 s before _fill returned; the first build can land later.
    expect([
      for (final s in [4, 5, 6])
        ..._tileValue('Last Packet', '${s}s ago').evaluate(),
    ], hasLength(1));
    expect(_tileValue('Heard', '50'), findsOneWidget);
    expect(find.text(_l10n.radioStats_waiting), findsNothing);

    // Most packets first, each with its count.
    await _scrollTo(
      tester,
      find.text(_l10n.radioStats_sectionRepeaters.toUpperCase()),
    );
    final names = ['Ridge Repeater', 'Harbour Room', 'Unknown repeater C1'];
    final ys = [
      for (final n in names)
        tester.getTopLeft(find.text(n, findRichText: true)).dy,
    ];
    expect(ys, orderedEquals([...ys]..sort()));
    for (final count in ['20', '10', '7', '5']) {
      expect(find.text(count), findsOneWidget);
    }

    // 1 s transmit and 2 s receive per 30 s over 59 counted replies.
    await _scrollTo(tester, find.text('TIME ON AIR').first);
    expect(_tileValue('Transmit', '59s'), findsOneWidget);
    expect(_tileValue('Receive', '1m 58s'), findsOneWidget);
    expect(_tileValue('Time on Air', '10.0%'), findsOneWidget);
    expect(
      // 59 replies 30 s apart: 29.5 minutes.
      _tileText('Time on Air', _l10n.radioStats_averageOver(30)),
      findsOneWidget,
    );

    // Since the radio started: totals at once, the average once the
    // uptime (asked for once) is known.
    await _scrollTo(tester, find.text('TIME ON AIR').last);
    expect(_tileValue('Transmit', '1h 12m'), findsOneWidget);
    expect(_tileValue('Receive', '6h 41m'), findsOneWidget);
    expect(radio.uptimeAsks, 1);
    // Once per link, not on every change.
    radio.notify();
    await tester.pump(const Duration(milliseconds: 100));
    expect(radio.uptimeAsks, 1);
    expect(
      find.textContaining(
        _l10n.radioStats_averageSinceStart,
        findRichText: true,
      ),
      findsNothing,
    );
    radio.startedAt = radio.stats!.receivedAt.subtract(const Duration(days: 3));
    await tester.pump(const Duration(seconds: 1));
    // (4320 + 24060) s on air over 3 days.
    expect(_tileValue('Time on Air', '10.9%'), findsOneWidget);
    expect(
      find.textContaining(
        _l10n.radioStats_averageSinceStart,
        findRichText: true,
      ),
      findsOneWidget,
    );
    expect(
      find.text(_l10n.radioStats_sinceStartDescription('3d 0h')),
      findsOneWidget,
    );
    expect(radio.uptimeAsks, 1);

    await _close(tester);
  });

  testWidgets('Repeaters Seen lists the top 5 with bars and opens the page', (
    tester,
  ) async {
    final radio = _FakeRadio();
    for (final (id, count) in [
      ('A3', 20),
      ('7F', 10),
      ('2B', 5),
      ('C1', 4),
      ('D2', 3),
      ('E3', 2),
      ('F4', 1),
    ]) {
      _hear(radio, id, count);
    }
    await _open(tester, radio);
    await _scrollTo(
      tester,
      find.text(_l10n.radioStats_sectionRepeaters.toUpperCase()),
    );
    await _scrollTo(tester, find.text(_l10n.radioStats_moreRepeaters(2)));
    for (final count in ['20', '10', '5', '4', '3']) {
      expect(find.text(count), findsOneWidget);
    }
    expect(
      find.text('Unknown repeater 2B', findRichText: true),
      findsOneWidget,
    );
    expect(find.text('Unknown repeater E3', findRichText: true), findsNothing);
    // Each bar against the top repeater's count.
    final card = find.ancestor(
      of: find.text('Ridge Repeater'),
      matching: find.byType(MeshCard),
    );
    expect(
      tester
          .widgetList<FractionallySizedBox>(
            find.descendant(
              of: card,
              matching: find.byType(FractionallySizedBox),
            ),
          )
          .map((b) => b.widthFactor),
      [1.0, 0.5, 0.25, 0.2, 0.15],
    );
    expect(
      tester.getSemantics(find.text('Ridge Repeater')),
      isSemantics(isButton: true, hint: _l10n.repeatersHeard_title),
    );

    // The rows open the page, as the row under them does.
    await _scrollTo(tester, find.text('Harbour Room'), up: true);
    await tester.tap(find.text('Harbour Room'));
    await tester.pumpAndSettle();
    expect(find.byType(RepeatersHeardScreen), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    await tester.tap(
      find.widgetWithText(MeshNavTile, _l10n.repeatersHeard_title),
    );
    await tester.pumpAndSettle();
    expect(find.byType(RepeatersHeardScreen), findsOneWidget);
    await _close(tester);
  });

  testWidgets('Repeaters Seen names a shared ID as its page does', (
    tester,
  ) async {
    Contact sharing(int second, String name, int minutesAgo) => Contact(
      publicKey: Uint8List.fromList([0xC5, second, ...List.filled(30, 7)]),
      name: name,
      type: advTypeRepeater,
      pathLength: 0,
      path: Uint8List(0),
      lastSeen: DateTime.now().subtract(Duration(minutes: minutesAgo)),
    );
    final radio = _FakeRadio()
      ..knownContacts = [sharing(1, 'Ridge', 0), sharing(2, 'Hilltop', 5)];
    _hear(radio, 'C5', 3);
    await _open(tester, radio);
    // By name, not by which was heard last.
    final both = find.text(
      _l10n.repeatersHeard_twoNames('Hilltop', 'Ridge'),
      findRichText: true,
    );
    await _scrollTo(tester, both);
    await tester.tap(both);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: find.byType(RepeatersHeardScreen), matching: both),
      findsOneWidget,
    );
    await _close(tester);
  });

  testWidgets('Repeaters Seen says when none were heard', (tester) async {
    final radio = _FakeRadio();
    radio.radioStatsHistory.recordPacket(rssi: -95);
    await _open(tester, radio);
    // Over the span its description names.
    final none = find.text(_l10n.radioStats_noRepeatersIn(6));
    await _scrollTo(tester, none);
    expect(
      find.text(
        _l10n.radioStats_repeatersDescription(_l10n.radioStats_lastMinutes(6)),
      ),
      findsOneWidget,
    );
    // A plain note: the only repeater icon is the link row's.
    expect(find.byIcon(Icons.cell_tower), findsOneWidget);
    await tester.tap(none);
    await tester.pumpAndSettle();
    expect(find.byType(RepeatersHeardScreen), findsOneWidget);
    await _close(tester);
  });

  test('minute bars follow clock minutes, whatever the window start', () {
    final history = RadioStatsHistory();
    // In the first half of a minute the window starts mid-minute.
    final base = DateTime.fromMillisecondsSinceEpoch(
      (DateTime.now().millisecondsSinceEpoch ~/ 60000) * 60000,
    );
    void heard(int second, int count) {
      for (var i = 0; i < count; i++) {
        history.recordPacket(
          rssi: -95,
          now: base.add(Duration(seconds: second)),
        );
      }
    }

    heard(-50, 4); // last minute, first half
    heard(-10, 6); // last minute, second half
    heard(5, 3); // this minute
    int packets(List<RadioStatsSlot>? m) =>
        m?.fold<int>(0, (sum, s) => sum + s.packets) ?? 0;
    for (final second in [15, 45]) {
      final now = base.add(Duration(seconds: second));
      final minutes = radioStatsMinutes(history.window(now), now);
      expect(minutes, hasLength(30));
      expect(packets(minutes.last), 3, reason: 'at :$second');
      expect(packets(minutes[28]), 10, reason: 'at :$second');
    }
  });

  test('the Signal chart grows from 30 s to 1, 2 and 3 minutes', () {
    final now = DateTime(2026, 12, 10, 12);
    for (final (age, span) in [
      (null, 30),
      (20, 30),
      (30, 30),
      (31, 60),
      (60, 60),
      (61, 120),
      (120, 120),
      (121, 180),
      (179, 180),
      (240, 30),
    ]) {
      final history = RadioStatsHistory();
      if (age != null) {
        history.recordPacket(
          rssi: -90,
          now: now.subtract(Duration(seconds: age)),
        );
      }
      expect(
        radioStatsSignalSpan(history, now),
        Duration(seconds: span),
        reason: 'oldest $age s ago',
      );
    }
    final noise = RadioStatsHistory()
      ..recordStats(
        CompanionRadioStats(
          noiseFloorDbm: -110,
          lastRssiDbm: -90,
          lastSnrDb: 5,
          txAirSecs: 0,
          rxAirSecs: 0,
          receivedAt: now,
        ),
        now: now.subtract(const Duration(seconds: 45)),
      );
    expect(radioStatsSignalSpan(noise, now), const Duration(minutes: 1));
    // Dated after now (a clock set back): not counted.
    final ahead = RadioStatsHistory()
      ..recordPacket(rssi: -90, now: now.add(const Duration(seconds: 50)));
    expect(radioStatsSignalSpan(ahead, now), const Duration(seconds: 30));
  });

  test('charts grow from 6 to 10, 20 and 30 minutes with the history', () {
    final empty = RadioStatsSlot(0);
    // The chart's minutes once the history covers this many 30 s slots.
    for (final (covered, minutes) in [
      (0, 6),
      (1, 6),
      // One slot to spare, for the oldest half minute with no bar.
      (11, 6),
      (12, 10),
      (19, 10),
      (20, 20),
      (39, 20),
      (40, 30),
      (60, 30),
    ]) {
      final window = [
        for (var i = 0; i < RadioStatsHistory.slotCount; i++)
          i >= RadioStatsHistory.slotCount - covered ? empty : null,
      ];
      final shown = radioStatsChartWindow(window);
      expect(shown, hasLength(minutes * 2), reason: '$covered slots');
      expect(shown.nonNulls, hasLength(covered), reason: '$covered slots');
    }
  });

  testWidgets('0s the radio reports before measuring are unknown', (
    tester,
  ) async {
    // No noise floor yet, and no packet heard.
    final radio = _FakeRadio(noiseFloor: 0, lastRssi: 0);
    await _open(tester, radio);
    for (final label in ['Last SNR', 'Last RSSI', 'Noise Floor']) {
      expect(_tileValue(label, _l10n.common_notAvailable), findsOneWidget);
    }
    expect(find.textContaining('dB'), findsNothing);
    await _close(tester);
  });

  testWidgets('a positive RSSI before any packet (SX127x) is unknown', (
    tester,
  ) async {
    final radio = _FakeRadio(lastRssi: 99);
    await _open(tester, radio);
    for (final label in ['Last SNR', 'Last RSSI']) {
      expect(_tileValue(label, _l10n.common_notAvailable), findsOneWidget);
    }
    expect(
      find.textContaining(RegExp(r'\b99\b'), findRichText: true),
      findsNothing,
    );
    await _close(tester);
  });

  testWidgets('Last Packet counts minutes from a minute up', (tester) async {
    final radio = _FakeRadio();
    radio.radioStatsHistory.recordPacket(
      rssi: -95,
      now: DateTime.now().subtract(const Duration(minutes: 3, seconds: 10)),
    );
    await _open(tester, radio);
    expect(_tileValue('Last Packet', _l10n.time_minutesAgo(3)), findsOneWidget);
    await _close(tester);
  });

  testWidgets('the SNR colour stays readable on its tile', (tester) async {
    final radio = _FakeRadio();
    await _open(tester, radio);
    final icon = tester.widget<Icon>(find.byIcon(Icons.signal_cellular_alt));
    final tile = MeshTheme.light().colorScheme.surfaceContainerLow;
    expect(meshContrastRatio(icon.color!, tile), greaterThanOrEqualTo(3));
    await _close(tester);
  });

  testWidgets('the Signal chart leaves out readings outside its span', (
    tester,
  ) async {
    final radio = _FakeRadio();
    final now = DateTime.now();
    // Older than the chart, and dated ahead (left by a clock set back).
    radio.radioStatsHistory.recentRssi.addAll([
      for (final seconds in [-240, 50])
        (at: now.add(Duration(seconds: seconds)), dbm: -95),
    ]);
    await _open(tester, radio);
    final signal = tester
        .widgetList<RadioStatsChartCard>(find.byType(RadioStatsChartCard))
        .map((c) => c.painter)
        .whereType<RadioStatsSignalPainter>()
        .single;
    expect(signal.packets, isEmpty);
    expect(signal.waiting, isTrue);
    await _close(tester);
  });

  testWidgets('waiting shows dashes, then the firmware note after 5 s', (
    tester,
  ) async {
    final radio = _FakeRadio(answers: false);
    await _open(tester, radio);
    expect(_tileValue('Last SNR', _l10n.common_notAvailable), findsOneWidget);
    expect(_tileValue('Heard', _l10n.common_notAvailable), findsOneWidget);
    // Under each chart, and not repeated in its label.
    void waitingOnce() {
      expect(find.byType(RadioStatsChartCard), findsWidgets);
      expect(
        find.text(_l10n.radioStats_waiting),
        findsNWidgets(find.byType(RadioStatsChartCard).evaluate().length),
      );
      expect(
        find.bySemanticsLabel(RegExp(r'\. Waiting for data')),
        findsNothing,
      );
    }

    waitingOnce();
    await _scrollTo(
      tester,
      find.text(_l10n.radioStats_sectionSinceStart.toUpperCase()),
    );
    waitingOnce();
    await _scrollTo(
      tester,
      find.textContaining(_l10n.radioStats_accuracyNote),
      up: true,
    );
    expect(find.text(_l10n.radioStats_noReply), findsNothing);

    await tester.pump(const Duration(seconds: 6));
    expect(find.text(_l10n.radioStats_noReply), findsOneWidget);
    await _close(tester);
  });

  testWidgets('packets without stats replies leave airtime unknown', (
    tester,
  ) async {
    // v1.10: packets pushed, stats never answered.
    final radio = _FakeRadio(answers: false);
    radio.radioStatsHistory.recordPacket(rssi: -95);
    await _open(tester, radio);
    expect(_tileValue('Heard', '1'), findsOneWidget);
    await _scrollTo(
      tester,
      find.text(_l10n.radioStats_sectionSinceStart.toUpperCase()),
    );
    // Airtime and Since Start alike.
    expect(_tileValue('Transmit', _l10n.common_notAvailable), findsNWidgets(2));
    expect(_tileValue('Receive', _l10n.common_notAvailable), findsNWidgets(2));
    expect(find.text(_l10n.radioStats_waiting), findsOneWidget);
    await _close(tester);
  });

  testWidgets('Heard counts only the slots the bars show', (tester) async {
    await _firstHalfOfMinute(tester);
    final radio = _FakeRadio();
    final now = DateTime.now();
    // The window's oldest slot, the second half of a minute with no bar.
    final oldest = DateTime.fromMillisecondsSinceEpoch(
      (RadioStatsHistory.slotIndex(now) - 59) * 30000 + 1000,
    );
    for (final (at, count) in [(oldest, 12), (now, 3)]) {
      for (var i = 0; i < count; i++) {
        radio.radioStatsHistory.recordPacket(rssi: -95, now: at);
      }
    }
    await _open(tester, radio);
    expect(_tileValue('Heard', '3'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('Time on Air waits for 5 minutes of replies', (tester) async {
    final radio = _FakeRadio();
    final now = DateTime.now();
    for (final (i, rx) in [100, 100, 100, 101].indexed) {
      final at = now.subtract(Duration(seconds: 3 - i));
      radio.radioStatsHistory.recordStats(
        CompanionRadioStats(
          noiseFloorDbm: -112,
          lastRssiDbm: -90,
          lastSnrDb: 6.5,
          txAirSecs: 0,
          rxAirSecs: rx,
          receivedAt: at,
        ),
        now: at,
      );
    }
    await _open(tester, radio);
    await _scrollTo(
      tester,
      find.text(_l10n.radioStats_sectionSinceStart.toUpperCase()),
    );
    expect(_tileValue('Receive', '1s'), findsOneWidget);
    // Unknown in both tiles: the uptime isn't known either.
    expect(
      _tileValue('Time on Air', _l10n.common_notAvailable),
      findsNWidgets(2),
    );
    expect(_tileText('Time on Air', 'average'), findsNothing);
    await _close(tester);
  });

  testWidgets('Since Start Time on Air is unknown past the uptime', (
    tester,
  ) async {
    final radio = _FakeRadio();
    // 28380 s on air in 10 minutes: the uptime is wrong.
    radio.startedAt = radio.stats!.receivedAt.subtract(
      const Duration(minutes: 10),
    );
    await _open(tester, radio);
    await _scrollTo(
      tester,
      find.text(_l10n.radioStats_sectionSinceStart.toUpperCase()),
    );
    expect(
      _tileValue('Time on Air', _l10n.common_notAvailable),
      findsNWidgets(2),
    );
    expect(
      _tileText('Time on Air', _l10n.radioStats_averageSinceStart),
      findsNothing,
    );
    await _close(tester);
  });

  testWidgets('descriptions name the charts\' span, tile units the data\'s', (
    tester,
  ) async {
    await _freshSlot(tester);
    final radio = _FakeRadio();
    final last = RadioStatsHistory.slotIndex(DateTime.now());
    // 7 minutes of slots, each from its start: a 10 minute chart.
    for (var i = 13; i >= 0; i--) {
      final at = DateTime.fromMillisecondsSinceEpoch((last - i) * 30000);
      radio.radioStatsHistory
        ..recordStats(
          CompanionRadioStats(
            noiseFloorDbm: -112,
            lastRssiDbm: -90,
            lastSnrDb: 6.5,
            txAirSecs: 14 - i,
            rxAirSecs: 2 * (14 - i),
            receivedAt: at,
          ),
          now: at,
        )
        ..recordPacket(rssi: -95, now: at);
    }
    await _open(tester, radio);
    final tenMinutes = _l10n.radioStats_lastMinutes(10);
    expect(
      find.text(_l10n.radioStats_packetsDescription(tenMinutes)),
      findsOneWidget,
    );
    expect(_tileValue('Heard', '14'), findsOneWidget);
    expect(_tileText('Heard', _l10n.radioStats_perMinutes(7)), findsOneWidget);
    for (final description in [
      _l10n.radioStats_repeatersDescription(tenMinutes),
      _l10n.radioStats_airtimeDescription(tenMinutes),
    ]) {
      await _scrollTo(tester, find.text(description));
      expect(find.text(description), findsOneWidget);
    }
    await _scrollTo(tester, find.text('TIME ON AIR').first);
    // The same minutes as Heard.
    expect(
      _tileText('Time on Air', _l10n.radioStats_averageOver(7)),
      findsOneWidget,
    );
    await _close(tester);
  });

  testWidgets('tile units leave out a gap between connections', (tester) async {
    await _freshSlot(tester);
    final radio = _FakeRadio();
    final last = RadioStatsHistory.slotIndex(DateTime.now());
    // 3 minutes about 20 minutes ago, then a new connection's last 3.
    for (final (n, i) in [45, 44, 43, 42, 41, 40, 5, 4, 3, 2, 1, 0].indexed) {
      final at = DateTime.fromMillisecondsSinceEpoch((last - i) * 30000);
      radio.radioStatsHistory
        ..recordStats(
          CompanionRadioStats(
            noiseFloorDbm: -112,
            lastRssiDbm: -90,
            lastSnrDb: 6.5,
            txAirSecs: n,
            rxAirSecs: 2 * n,
            receivedAt: at,
          ),
          now: at,
        )
        ..recordPacket(rssi: -95, now: at);
    }
    await _open(tester, radio);
    expect(
      find.text(
        _l10n.radioStats_packetsDescription(_l10n.radioStats_lastMinutes(30)),
      ),
      findsOneWidget,
    );
    expect(_tileText('Heard', _l10n.radioStats_perMinutes(6)), findsOneWidget);
    await _scrollTo(
      tester,
      find.text(_l10n.radioStats_sectionAirtime.toUpperCase()),
    );
    await _scrollTo(tester, find.text('TIME ON AIR').first);
    // The same minutes as Heard, though the average divides by the 5
    // minutes between the replies of each run.
    expect(
      _tileText('Time on Air', _l10n.radioStats_averageOver(6)),
      findsOneWidget,
    );
    await _close(tester);
  });

  testWidgets('Heard and Time on Air name the same minutes', (tester) async {
    await _freshSlot(tester);
    final radio = _FakeRadio();
    final last = RadioStatsHistory.slotIndex(DateTime.now());
    // 41 slots with a reply at each start: 21 minutes have data, with 20
    // minutes between the replies.
    for (var i = 40; i >= 0; i--) {
      final at = DateTime.fromMillisecondsSinceEpoch((last - i) * 30000);
      radio.radioStatsHistory
        ..recordStats(
          CompanionRadioStats(
            noiseFloorDbm: -112,
            lastRssiDbm: -90,
            lastSnrDb: 6.5,
            txAirSecs: 40 - i,
            rxAirSecs: 2 * (40 - i),
            receivedAt: at,
          ),
          now: at,
        )
        ..recordPacket(rssi: -95, now: at);
    }
    await _open(tester, radio);
    expect(_tileText('Heard', _l10n.radioStats_perMinutes(21)), findsOneWidget);
    await _scrollTo(
      tester,
      find.text(_l10n.radioStats_sectionAirtime.toUpperCase()),
    );
    await _scrollTo(tester, find.text('TIME ON AIR').first);
    expect(
      _tileText('Time on Air', _l10n.radioStats_averageOver(21)),
      findsOneWidget,
    );
    await _close(tester);
  });

  testWidgets('the second chart series keeps apart from an orange accent', (
    tester,
  ) async {
    Future<Color> second(ThemeData theme) async {
      final radio = _FakeRadio();
      _fill(radio);
      await _open(tester, radio, theme: theme);
      await _scrollTo(
        tester,
        find.text(_l10n.radioStats_sectionSinceStart.toUpperCase()),
      );
      final bars = tester
          .widgetList<RadioStatsChartCard>(find.byType(RadioStatsChartCard))
          .map((c) => c.painter)
          .whereType<RadioStatsBarPainter>()
          .last;
      await _close(tester);
      return bars.colors[1];
    }

    final stock = MeshTheme.light();
    expect(await second(stock), stock.colorScheme.tertiary);
    final ember = MeshTheme.fromCustom(
      CustomTheme.presets.firstWhere((t) => t.name == 'Ember'),
    );
    expect(await second(ember), ember.colorScheme.secondary);
  });

  testWidgets('the Signal tiles are named as on Device Info', (tester) async {
    final radio = _FakeRadio();
    final hu = lookupAppLocalizations(const Locale('hu'));
    await _open(tester, radio, locale: const Locale('hu'));
    expect(find.text(hu.deviceInfo_noiseFloor.toUpperCase()), findsOneWidget);
    await _close(tester);
  });

  testWidgets('offline shows only the banner, and the history comes back', (
    tester,
  ) async {
    await _freshSlot(tester);
    final radio = _FakeRadio();
    _fill(radio);
    radio.startedAt = radio.stats!.receivedAt.subtract(const Duration(days: 3));
    await _open(tester, radio);
    // Known already (as after Device Info): not asked again.
    expect(radio.uptimeAsks, 0);
    expect(find.byType(RadioDisconnectedBanner), findsNothing);

    radio.dropLink();
    // The connector batches its notifications.
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      find.descendant(
        of: find.byType(RadioDisconnectedBanner),
        matching: find.text(_l10n.repeater_radioDisconnected),
      ),
      findsOneWidget,
    );
    expect(find.byType(ListView), findsNothing);
    expect(find.text('SIGNAL'), findsNothing);
    expect(find.textContaining(_l10n.radioStats_accuracyNote), findsNothing);
    expect(
      tester
          .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.thermostat))
          .onPressed,
      isNull,
    );

    // A new link shows the kept history again and asks for the uptime once
    // the radio has identified itself.
    radio.startedAt = null;
    radio.reconnect();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(_l10n.repeater_radioDisconnected), findsNothing);
    expect(_tileValue('Heard', '50'), findsOneWidget);
    expect(radio.uptimeAsks, 1);
    await _close(tester);
  });

  testWidgets('repeater cards and charts fit 320dp at 2.0x text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final radio = _FakeRadio()..startedAt = DateTime(2026);
    _fill(radio);
    await tester.pumpWidget(_app(radio, textScale: 2));
    await tester.pump(const Duration(milliseconds: 100));
    // Overflows fail the test as layout errors.
    for (var i = 0; i < 40; i++) {
      await tester.drag(find.byType(ListView), const Offset(0, -200));
      await tester.pump();
    }
    expect(find.text(_l10n.radioStats_timeOnAir.toUpperCase()), findsWidgets);
    await _close(tester);
  });

  testWidgets('polls every 1 s while on screen and every 30 s after', (
    tester,
  ) async {
    final radio = _FakeRadio();
    await _open(tester, radio);
    expect(radio.polling, ['every 1 s']);

    // A second Radio Stats on top (reachable through a chat) keeps the
    // first one's 1 s polling when it closes.
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    unawaited(
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => const CompanionRadioStatsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    navigator.pop();
    await tester.pumpAndSettle();
    expect(radio.polling, ['every 1 s']);

    await _scrollTo(tester, find.text(_l10n.packetsHeard_title));
    // The last row of the packets chart's card.
    expect(
      find.descendant(
        of: find.ancestor(
          of: find.widgetWithText(MeshNavTile, _l10n.packetsHeard_title),
          matching: find.byType(MeshCard),
        ),
        matching: find.byWidgetPredicate(
          (w) => w is CustomPaint && w.painter is RadioStatsBarPainter,
        ),
      ),
      findsOneWidget,
    );
    await tester.tap(find.text(_l10n.packetsHeard_title));
    await tester.pumpAndSettle();
    expect(find.byType(PacketsHeardScreen), findsOneWidget);
    // Hidden under another page, then seen again; checked every second.
    await tester.pump(const Duration(seconds: 1));
    expect(radio.polling, ['every 1 s', 'every 30 s']);
    navigator.pop();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
    expect(radio.polling, ['every 1 s', 'every 30 s', 'every 1 s']);

    // The app in the background, then back.
    Future<void> lifecycle(List<AppLifecycleState> states) async {
      for (final state in states) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      await tester.pump(const Duration(seconds: 1));
    }

    await lifecycle([
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]);
    expect(radio.polling.last, 'every 30 s');
    await lifecycle([
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]);
    expect(radio.polling.last, 'every 1 s');

    await _close(tester);
    expect(radio.polling, [
      'every 1 s',
      'every 30 s',
      'every 1 s',
      'every 30 s',
      'every 1 s',
      'every 30 s',
    ]);
  });
}
