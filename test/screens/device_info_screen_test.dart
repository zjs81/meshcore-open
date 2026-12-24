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
import 'package:meshcore_open/helpers/cayenne_lpp.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/companion_radio_stats.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/review_mode/review_script.dart';
import 'package:meshcore_open/screens/bluetooth_pin_screen.dart';
import 'package:meshcore_open/screens/channels_screen.dart';
import 'package:meshcore_open/screens/companion_radio_stats_screen.dart';
import 'package:meshcore_open/screens/contacts_screen.dart';
import 'package:meshcore_open/screens/device_info_screen.dart';
import 'package:meshcore_open/screens/node_name_screen.dart';
import 'package:meshcore_open/screens/privacy_settings_screen.dart';
import 'package:meshcore_open/screens/settings_screen.dart';
import 'package:meshcore_open/screens/share_contact_screen.dart';
import 'package:meshcore_open/screens/telemetry_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/mesh_nav_tile.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';
import 'package:meshcore_open/widgets/qr_code_display.dart';
import 'package:meshcore_open/widgets/sync_progress_overlay.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));
final _key = Uint8List.fromList(List<int>.generate(32, (i) => 0x7F - i));
const _pin = 482913;

/// A radio on a Bluetooth link (or the one last connected) with fixed
/// values. Records what the page asks for instead of sending it.
class _FakeRadio extends MeshCoreConnector {
  final bool connected;
  final bool stats;
  final int? pin;
  final LastRadio? fakeLastRadio;

  /// When the link was made; a new value is a new link.
  DateTime since;
  final bool answersStats;
  final DateTime _started = DateTime.now().subtract(
    const Duration(days: 3, hours: 4),
  );

  /// Command codes of the frames sent, and the page's own requests.
  final List<int> sent = [];
  final List<String> asked = [];

  /// Changes after the page opens; see the text page test.
  int battery = 82;

  /// How often the page read the signal and redrew its times.
  int rssiReads = 0;
  int clockReads = 0;

  _FakeRadio({
    this.connected = true,
    this.stats = true,
    this.answersStats = true,
    this.pin,
    this.fakeLastRadio,
    Duration linkAge = const Duration(hours: 2, minutes: 28),
  }) : since = DateTime.now().subtract(linkAge);

  @override
  bool get isConnected => connected;
  @override
  MeshCoreTransportType get activeTransport => MeshCoreTransportType.bluetooth;
  @override
  String? get deviceId => connected ? 'D4:3A:2C:91:7E:05' : null;
  @override
  int? get blePin => connected ? pin : null;
  @override
  Uint8List? get selfPublicKey => connected ? _key : null;
  @override
  String get selfPublicKeyHex => connected ? pubKeyToHex(_key) : '';
  @override
  String get deviceDisplayName => connected ? 'Harbour Node' : 'Unknown';
  @override
  LastRadio? get lastRadio => fakeLastRadio;
  @override
  String? get lastRadioName => fakeLastRadio?.name;
  @override
  DateTime? get connectedAt => connected ? since : null;
  @override
  Duration? get radioClockOffset {
    clockReads++;
    return connected ? const Duration(seconds: -2) : null;
  }

  @override
  // Offline the connector still holds the last session's values, which may
  // be another radio's.
  String? get manufacturerName => connected ? 'Heltec V3' : 'Leftover V1';
  @override
  String? get firmwareVersionString => connected ? 'v1.18.0' : 'v0.0.1';
  @override
  String? get firmwareBuildDate => connected ? '15 Oct 2026' : '1 Jan 2020';
  @override
  int? get storageUsedKb => 1180;
  @override
  int? get storageTotalKb => 3072;
  @override
  bool get supportsCompanionRadioStats => connected && stats;
  @override
  double? get selfLatitude => connected ? 52.37021 : null;
  @override
  double? get selfLongitude => connected ? 4.89517 : null;
  @override
  CompanionRadioStats? get latestRadioStats => !answersStats
      ? null
      : CompanionRadioStats(
          noiseFloorDbm: -112,
          lastRssiDbm: -90,
          lastSnrDb: 6.5,
          txAirSecs: 12,
          rxAirSecs: 48,
          receivedAt: DateTime.now(),
        );
  @override
  int? get batteryMillivolts => connected ? 3940 : null;
  @override
  int? get batteryPercent => connected ? battery : null;
  @override
  // Uptime comes from the same stats command.
  DateTime? get radioStartedAt => connected && stats ? _started : null;
  @override
  int? get firmwareVerCode => connected ? 12 : null;
  @override
  int? get maxTxPower => connected ? 22 : null;
  @override
  Map<String, String>? get currentCustomVars =>
      connected ? const {'gps': '1'} : null;
  @override
  bool get supportsDefaultFloodScope => connected;
  @override
  String? get defaultFloodScopeName => connected ? 'nl' : null;
  @override
  bool get supportsAutoAddConfig => connected;
  @override
  bool? get autoAddUsers => true;
  @override
  bool? get autoAddSensors => true;
  @override
  Future<void> refreshDeviceInfo() async => asked.add('deviceInfo');
  @override
  Future<void> requestCoreStats() async => asked.add('coreStats');
  @override
  Future<void> requestDeviceTime() async => asked.add('deviceTime');
  @override
  Future<void> requestRadioStats() async => asked.add('radioStats');
  @override
  Future<int?> readBleRssi() async {
    rssiReads++;
    return connected ? -64 : null;
  }

  @override
  List<Contact> get discoveredContacts => [
    for (final (i, saved) in [false, false, true].indexed)
      Contact(
        publicKey: Uint8List.fromList(List<int>.filled(32, i + 1)),
        name: 'Node $i',
        type: advTypeChat,
        pathLength: 0,
        path: Uint8List(0),
        lastSeen: DateTime.now(),
        isActive: saved,
      ),
  ];
  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async => sent.add(data.first);
}

bool _barActive(WidgetTester tester) =>
    tester.widget<MeshProgressBar>(find.byType(MeshProgressBar)).active;

VoidCallback? _reloadButton(WidgetTester tester) => tester
    .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.refresh))
    .onPressed;

LastRadio _lastRadio({bool withDevice = true}) => LastRadio(
  publicKeyHex: pubKeyToHex(_key),
  name: 'Harbour Node',
  transport: LastRadio.transportBle,
  bleRemoteId: 'D4:3A:2C:91:7E:05',
  savedAt: DateTime.now().subtract(const Duration(days: 1, hours: 1)),
  model: withDevice ? 'Heltec V3' : null,
  firmware: withDevice ? 'v1.18.0' : null,
  firmwareBuildDate: withDevice ? '15 Oct 2026' : null,
);

Widget _app(MeshCoreConnector connector, Widget home) {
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
      theme: MeshTheme.light(),
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  );
}

/// The connected status dot pulses forever, so pump for a fixed time
/// instead of waiting for the screen to settle.
Future<void> _frames(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Lets the review radio answer: its replies use real and fake timers.
Future<void> _until(WidgetTester tester, bool Function() done) async {
  for (var i = 0; i < 200 && !done(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 20));
  }
}

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await _frames(tester);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  WidgetController.hitTestWarningShouldBeFatal = true;

  final tempDir = Directory.systemTemp.createTempSync('device_info_test');
  String? copied;

  setUpAll(() async {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => tempDir.path,
    );
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied = (call.arguments as Map<dynamic, dynamic>)['text'] as String?;
      }
      return null;
    });
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  setUp(() {
    copied = null;
  });

  testWidgets('connected review radio shows its values and the extra replies', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final storage = StorageService();
    final settings = AppSettingsService();
    final connector = MeshCoreConnector();
    await tester.runAsync(() async {
      await settings.loadSettings();
      connector.initialize(
        retryService: MessageRetryService(),
        pathHistoryService: PathHistoryService(storage),
        appSettingsService: settings,
        translationService: TranslationService(settings),
      );
      connector.reviewRadioFactoryForTest = () => ReviewRadio(
        scheduledMessageInterval: const Duration(hours: 1),
        ackDelay: const Duration(milliseconds: 50),
        replyDelay: const Duration(hours: 1),
      );
      await connector.connectReview();
      final end = DateTime.now().add(const Duration(seconds: 8));
      while (connector.selfName == null && DateTime.now().isBefore(end)) {
        await Future<void>.delayed(const Duration(milliseconds: 25));
      }
    });

    await tester.pumpWidget(_app(connector, const DeviceInfoScreen()));
    await _until(
      tester,
      () =>
          connector.radioStartedAt != null &&
          connector.radioClockOffset != null &&
          connector.latestRadioStats != null,
    );
    await _frames(tester);

    expect(find.text(connector.selfName!), findsOneWidget);
    expect(find.text(_l10n.common_connected), findsWidgets);
    // Review mode has no link to name.
    expect(find.text(_l10n.connectionChoiceBluetoothLabel), findsNothing);
    expect(find.text(connector.selfPublicKeyHex), findsOneWidget);
    expect(find.text('MeshCore Open Review'), findsOneWidget);
    expect(find.text(_l10n.repeater_uptime.toUpperCase()), findsOneWidget);
    expect(
      find.text(_l10n.deviceInfo_noiseFloor.toUpperCase()),
      findsOneWidget,
    );

    await _scrollTo(tester, find.text(_l10n.deviceInfo_radioClock));
    await _scrollTo(tester, find.text(_l10n.contact_telemetry));
    expect(find.text(_l10n.contact_telemetry), findsOneWidget);
    await _scrollTo(tester, find.text(_l10n.deviceInfo_frequency));
    expect(
      find.text(
        _l10n.losFrequencyValue(
          (ReviewScript.frequencyHz / 1000).toStringAsFixed(3),
        ),
      ),
      findsOneWidget,
    );
    expect(find.text('62.5 kHz'), findsOneWidget);
    await _scrollTo(tester, find.text(_l10n.deviceInfo_transmit));
    expect(find.text('12s'), findsOneWidget);
    expect(find.text('48s'), findsOneWidget);
    await _scrollTo(tester, find.text(_l10n.deviceInfo_viewAsText));
    expect(find.widgetWithText(MeshNavTile, _l10n.settings_privacy), findsOne);

    await tester.tap(find.text(_l10n.deviceInfo_viewAsText));
    await _frames(tester);
    final report = tester
        .widget<SelectableText>(find.byType(SelectableText))
        .data!;
    expect(report, contains(_l10n.radioStats_settingsTile.toUpperCase()));
    expect(
      report,
      contains(RegExp('${_l10n.deviceInfo_noiseFloor} +-?\\d+ dBm')),
    );
    expect(report, contains(_l10n.deviceInfo_radioClock));

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('PIN stays hidden until tapped and never reaches the text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final radio = _FakeRadio(pin: _pin);
    await tester.pumpWidget(_app(radio, const DeviceInfoScreen()));
    await _frames(tester);

    expect(find.text('Harbour Node'), findsOneWidget);
    expect(find.text('82% 3.94V'), findsOneWidget);
    expect(find.text('2h 28m'), findsOneWidget);
    expect(find.text(_l10n.connectionChoiceBluetoothLabel), findsWidgets);
    expect(find.text('2s behind'), findsOneWidget);
    expect(find.text('-112 dBm'), findsOneWidget);
    expect(find.text('1,180 / 3,072KB'), findsOneWidget);
    // The Uptime tile already says how long the radio has been on.
    expect(find.text(_l10n.deviceInfo_runningSince), findsNothing);

    await _scrollTo(tester, find.byTooltip(_l10n.deviceInfo_showPin));
    expect(find.text('2 hours'), findsOneWidget);
    expect(find.text('-64 dBm'), findsOneWidget);
    expect(find.text(_l10n.deviceInfo_signalUpdated), findsOneWidget);
    expect(find.text('D4:3A:2C:91:7E:05'), findsOneWidget);
    expect(find.text('••••••'), findsOneWidget);
    expect(find.text('$_pin'), findsNothing);
    expect(find.text(_l10n.deviceInfo_pinFixed), findsOneWidget);

    await tester.tap(find.byTooltip(_l10n.deviceInfo_showPin));
    await _frames(tester);
    expect(find.text('$_pin'), findsOneWidget);
    expect(find.byTooltip(_l10n.deviceInfo_hidePin), findsOneWidget);
    // Hidden again each time the page asks the radio again.
    await tester.tap(find.byTooltip(_l10n.repeater_refresh));
    await _frames(tester);
    expect(find.text('$_pin'), findsNothing);
    expect(find.text('••••••'), findsOneWidget);

    final pinRow = find.widgetWithText(MeshNavTile, _l10n.deviceInfo_blePin);
    await _scrollTo(tester, pinRow);
    await tester.tap(pinRow);
    await tester.pumpAndSettle();
    expect(find.byType(BluetoothPinScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await _scrollTo(tester, find.text(_l10n.deviceInfo_viewAsText));
    await tester.tap(find.text(_l10n.deviceInfo_viewAsText));
    await tester.pumpAndSettle();
    final report = tester
        .widget<SelectableText>(find.byType(SelectableText))
        .data!;
    // Name and key first; the sections below say how it is connected.
    final lines = report.split('\n');
    expect(lines[0], matches('^${_l10n.settings_infoName} +Harbour Node\$'));
    expect(
      lines[1],
      matches('^${_l10n.settings_infoPublicKey} +${pubKeyToHex(_key)}\$'),
    );
    expect(lines[2], startsWith(_l10n.deviceInfo_reportGenerated));
    expect(pubKeyToHex(_key).allMatches(report), hasLength(1));
    expect(lines, isNot(contains(_l10n.common_connected)));
    expect(report, isNot(contains('$_pin')));
    expect(report, isNot(contains('52.37')));
    expect(
      report,
      contains(
        RegExp('${_l10n.deviceInfo_blePin} +${_l10n.deviceInfo_pinFixed}'),
      ),
    );
    // Storage sits with the device values, as on the page.
    expect(
      report,
      contains(RegExp('${_l10n.deviceInfo_storage} +1,180 / 3,072KB')),
    );
    expect(
      report.indexOf(_l10n.deviceInfo_storage),
      greaterThan(report.indexOf(_l10n.deviceInfo_device.toUpperCase())),
    );
    // Two of the three heard nodes are not saved on the radio yet.
    expect(report, contains(RegExp('${_l10n.discoveredContacts_Title} +2\n')));
    for (final value in [
      _l10n.deviceInfo_reportGenerated,
      '-64 dBm',
      'Heltec V3',
      pubKeyToHex(_key),
      // Values the page itself doesn't show.
      RegExp('${_l10n.deviceInfo_protocolVersion} +12'),
      RegExp('${_l10n.deviceInfo_maxTxPower} +22 dBm'),
      RegExp('${_l10n.settings_location} +${_l10n.deviceInfo_locationSet}'),
      'gps=1',
      RegExp('${_l10n.settings_regionRadioDefault} +nl'),
      _l10n.settings_telemetryBaseMode,
      _l10n.discoveredContacts_Title,
      '${_l10n.contactsSettings_autoAddUsersTitle}, '
          '${_l10n.contactsSettings_autoAddSensorsTitle}',
    ]) {
      expect(report, contains(value));
    }
    // The text is made once, when the page opens: the app redrawing
    // (a settings change rebuilds MaterialApp) doesn't remake it.
    radio.battery = 40;
    radio.notifyListeners();
    await tester.pumpWidget(_app(radio, const DeviceInfoScreen()));
    await _frames(tester);
    expect(
      tester.widget<SelectableText>(find.byType(SelectableText)).data,
      report,
    );

    await _scrollTo(tester, find.text(_l10n.common_save));
    final buttons = find.ancestor(
      of: find.text(_l10n.common_copy),
      matching: find.byType(Wrap),
    );
    expect(tester.widget<Wrap>(buttons).alignment, WrapAlignment.center);
    double height(String label) => tester
        .getSize(
          find.ancestor(
            of: find.text(label),
            matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
          ),
        )
        .height;
    expect(height(_l10n.common_copy), height(_l10n.common_save));
    expect(find.text(_l10n.common_share), findsNothing);
    await tester.tap(find.text(_l10n.common_copy));
    await tester.pump();
    expect(copied, report);
    expect(find.text(_l10n.deviceInfo_copied), findsOneWidget);

    // Desktop (the test host) saves through the save dialog.
    final path = '${tempDir.path}/device-info.txt';
    String? suggested;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/file_selector'),
          (call) async {
            suggested = (call.arguments as Map)['suggestedName'] as String?;
            return path;
          },
        );
    await tester.tap(find.text(_l10n.common_save));
    // The dialog answers in test time, the file is written in real time.
    final saved = find.text(_l10n.deviceInfo_saved);
    await _until(tester, () => saved.evaluate().isNotEmpty);
    expect(suggested, startsWith('meshcore-open-device-info_'));
    expect(suggested, endsWith('.txt'));
    expect(File(path).readAsStringSync(), report);
    expect(saved, findsOneWidget);

    // A folder that does not exist: the write fails and only the message
    // shows, without the exception text.
    final error = _l10n.settings_gpxExportError;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/file_selector'),
          (call) async => '${tempDir.path}/missing/device-info.txt',
        );
    ScaffoldMessenger.of(
      tester.element(find.text(_l10n.common_save)),
    ).removeCurrentSnackBar();
    await tester.tap(find.text(_l10n.common_save));
    await _until(
      tester,
      () => find.textContaining(error).evaluate().isNotEmpty,
    );
    expect(find.text(error), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a PIN that is not fixed says so', (tester) async {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_app(_FakeRadio(pin: 0), const DeviceInfoScreen()));
    await _frames(tester);
    await _scrollTo(tester, find.text(_l10n.deviceInfo_pinNotFixed));
    expect(find.text(_l10n.deviceInfo_pinNotFixed), findsOneWidget);
    expect(find.text(_l10n.deviceInfo_pinNotFixedHint), findsOneWidget);
    expect(find.byTooltip(_l10n.deviceInfo_showPin), findsNothing);

    await _scrollTo(tester, find.text(_l10n.deviceInfo_viewAsText));
    await tester.tap(find.text(_l10n.deviceInfo_viewAsText));
    await tester.pumpAndSettle();
    final report = tester
        .widget<SelectableText>(find.byType(SelectableText))
        .data!;
    expect(report, contains(_l10n.deviceInfo_reportPinNotFixed));
    expect(report, isNot(contains('123456')));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('offline page shows the last radio and hides unknown values', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _app(
        _FakeRadio(connected: false, fakeLastRadio: _lastRadio()),
        const DeviceInfoScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(_l10n.repeater_radioDisconnected), findsOneWidget);
    expect(find.text('Harbour Node'), findsOneWidget);
    expect(
      find.text(_l10n.deviceInfo_lastConnectedAgo(_l10n.time_daysAgo(1))),
      findsOneWidget,
    );
    expect(find.text(_l10n.common_disconnected), findsOneWidget);
    expect(find.text(_l10n.connectionChoiceBluetoothLabel), findsNWidgets(2));
    expect(find.text(pubKeyToHex(_key)), findsOneWidget);
    expect(find.text(_l10n.deviceInfo_lastConnected), findsOneWidget);
    expect(find.text('D4:3A:2C:91:7E:05'), findsOneWidget);
    expect(find.text(_l10n.common_notAvailable), findsOneWidget);
    // The device values saved with this radio, not the connector's leftovers.
    expect(find.text('Heltec V3'), findsOneWidget);
    expect(find.text('v1.18.0'), findsOneWidget);
    expect(find.text('15 Oct 2026'), findsOneWidget);
    expect(find.text('Leftover V1'), findsNothing);
    // Live values stay hidden.
    expect(find.text(_l10n.deviceInfo_storage), findsNothing);
    expect(find.text(_l10n.deviceInfo_noiseFloor.toUpperCase()), findsNothing);
    expect(find.text(_l10n.repeater_uptime.toUpperCase()), findsNothing);
    expect(find.text(_l10n.deviceInfo_blePin), findsNothing);
    expect(find.text(_l10n.deviceInfo_frequency), findsNothing);
    expect(find.text(_l10n.deviceInfo_privacy.toUpperCase()), findsNothing);
    expect(find.text(_l10n.contact_telemetry), findsNothing);
    expect(find.text(_l10n.deviceInfo_viewAsText), findsOneWidget);
    expect(_reloadButton(tester), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('firmware without radio stats has no Noise Floor tile', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(_FakeRadio(pin: _pin, stats: false), const DeviceInfoScreen()),
    );
    await _frames(tester);
    expect(find.text(_l10n.deviceInfo_noiseFloor.toUpperCase()), findsNothing);
    expect(find.text(_l10n.repeater_uptime.toUpperCase()), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('offline, a radio saved without device values hides them', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _app(
        _FakeRadio(
          connected: false,
          fakeLastRadio: _lastRadio(withDevice: false),
        ),
        const DeviceInfoScreen(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(_l10n.deviceInfo_device.toUpperCase()), findsNothing);
    expect(find.text('Leftover V1'), findsNothing);
    expect(find.text('v0.0.1'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Reload asks the radio again for everything on the page', (
    tester,
  ) async {
    final radio = _FakeRadio(pin: _pin);
    await tester.pumpWidget(_app(radio, const DeviceInfoScreen()));
    await _frames(tester);
    expect(radio.asked, isNot(contains('deviceInfo')));
    radio.asked.clear();
    radio.sent.clear();

    await tester.tap(find.byTooltip(_l10n.repeater_refresh));
    await tester.pump();
    expect(_barActive(tester), isTrue);
    expect(_reloadButton(tester), isNull);
    await _frames(tester);

    expect(radio.asked, [
      'deviceInfo',
      'coreStats',
      'deviceTime',
      'radioStats',
    ]);
    expect(radio.sent, [cmdSendTelemetryReq]);
    expect(_reloadButton(tester), isNotNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Tapping the radio clock syncs it and reads it back', (
    tester,
  ) async {
    final radio = _FakeRadio(pin: _pin);
    await tester.pumpWidget(_app(radio, const DeviceInfoScreen()));
    await _frames(tester);
    radio.asked.clear();
    radio.sent.clear();

    await _scrollTo(tester, find.text('2s behind'));
    await tester.tap(find.text('2s behind'));
    await tester.pump();
    expect(_barActive(tester), isTrue);
    await _frames(tester);

    expect(radio.sent, [cmdSetDeviceTime]);
    expect(radio.asked, ['deviceTime']);
    expect(find.text(_l10n.settings_timeSent), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Tapping Uptime asks to confirm, then reboots the radio', (
    tester,
  ) async {
    final radio = _FakeRadio(pin: _pin);
    await tester.pumpWidget(_app(radio, const DeviceInfoScreen()));
    await _frames(tester);
    radio.sent.clear();
    final uptime = find.text(_l10n.repeater_uptime.toUpperCase());

    await tester.tap(uptime);
    await _frames(tester);
    expect(find.text(_l10n.settings_rebootDeviceConfirm), findsOneWidget);
    await tester.tap(find.text(_l10n.common_cancel));
    await _frames(tester);
    expect(radio.sent, isEmpty);

    await tester.tap(uptime);
    await _frames(tester);
    await tester.tap(find.text(_l10n.common_reboot));
    await tester.pump();
    expect(radio.sent, [cmdReboot]);
    await _frames(tester);
    expect(find.text(_l10n.settings_rebootSent), findsOneWidget);
    // Busy until the radio drops off, which this one never does.
    expect(_barActive(tester), isTrue);
    expect(_reloadButton(tester), isNull);
    final tile = find.ancestor(of: uptime, matching: find.byType(StatTile));
    Finder inTile(Finder f) => find.descendant(of: tile, matching: f);
    expect(inTile(find.byType(CircularProgressIndicator)), findsOneWidget);
    expect(inTile(find.byIcon(Icons.chevron_right)), findsNothing);
    // A screen reader hears it as unavailable while it waits.
    expect(
      tester.getSemantics(tile),
      isSemantics(isButton: true, hasEnabledState: true, isEnabled: false),
    );
    // One radio action at a time: the clock doesn't sync meanwhile.
    final clock = find.text('2s behind');
    await tester.ensureVisible(clock);
    await tester.pump();
    await tester.tap(clock);
    await tester.pump();
    expect(radio.sent, [cmdReboot]);
    await tester.scrollUntilVisible(
      uptime,
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(seconds: 16));
    expect(_reloadButton(tester), isNotNull);
    expect(inTile(find.byType(CircularProgressIndicator)), findsNothing);
    expect(inTile(find.byIcon(Icons.chevron_right)), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('sections run Connection, Telemetry, Radio Settings, Privacy', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _app(_FakeRadio(pin: _pin), const DeviceInfoScreen()),
    );
    await _frames(tester);
    double top(String header) =>
        tester.getTopLeft(find.text(header.toUpperCase())).dy;
    final order = [
      _l10n.deviceInfo_connection,
      _l10n.contact_telemetry,
      _l10n.settings_radioSettings,
      _l10n.deviceInfo_privacy,
    ].map(top).toList();
    expect(order, [...order]..sort());
    expect(find.text(_l10n.settings_advertLocation), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('name, Battery, Noise Floor and Privacy open their pages', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _app(_FakeRadio(pin: _pin), const DeviceInfoScreen()),
    );
    await _frames(tester);
    // The header opens Node Name, with no chevron.
    final name = find.ancestor(
      of: find.text('Harbour Node'),
      matching: find.byType(InkWell),
    );
    expect(
      find.descendant(
        of: name.first,
        matching: find.byIcon(Icons.chevron_right),
      ),
      findsNothing,
    );
    expect(
      tester.getSemantics(name.first),
      isSemantics(isButton: true, hint: _l10n.settings_nodeName),
    );
    await tester.tap(find.text('Harbour Node'));
    await _frames(tester);
    expect(find.byType(NodeNameScreen), findsOneWidget);
    Navigator.of(tester.element(find.byType(NodeNameScreen))).pop();
    await _frames(tester);

    final battery = find.ancestor(
      of: find.text(_l10n.settings_infoBattery.toUpperCase()),
      matching: find.byType(StatTile),
    );
    expect(
      tester.getSemantics(battery),
      isSemantics(isButton: true, hint: _l10n.contact_telemetry),
    );
    await tester.tap(battery);
    await _frames(tester);
    expect(find.byType(TelemetryScreen), findsOneWidget);

    Navigator.of(tester.element(find.byType(TelemetryScreen))).pop();
    await _frames(tester);
    final noise = find.ancestor(
      of: find.text(_l10n.deviceInfo_noiseFloor.toUpperCase()),
      matching: find.byType(StatTile),
    );
    expect(
      tester.getSemantics(noise),
      isSemantics(isButton: true, hint: _l10n.radioStats_settingsTile),
    );
    await tester.tap(noise);
    await _frames(tester);
    expect(find.byType(CompanionRadioStatsScreen), findsOneWidget);

    Navigator.of(tester.element(find.byType(CompanionRadioStatsScreen))).pop();
    await _frames(tester);
    final privacy = find.widgetWithText(MeshNavTile, _l10n.settings_privacy);
    await _scrollTo(tester, privacy);
    await tester.tap(privacy);
    await _frames(tester);
    expect(find.byType(PrivacySettingsScreen), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  // Contacts is a tab and replaces the stack, so Back can't return to Device
  // Info; Channels is a page on top of it.
  for (final (label, screen, isTab) in [
    (_l10n.contacts_title, ContactsScreen, true),
    (_l10n.channels_title, ChannelsScreen, false),
  ]) {
    testWidgets('$label tile opens its screen', (tester) async {
      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _app(
          _FakeRadio(connected: false, fakeLastRadio: _lastRadio()),
          const DeviceInfoScreen(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(label.toUpperCase()));
      await _frames(tester);
      expect(find.byType(screen), findsOneWidget);
      expect(
        find.byType(DeviceInfoScreen, skipOffstage: false),
        isTab ? findsNothing : findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('times redraw every second, signal and noise every 10 s', (
    tester,
  ) async {
    final radio = _FakeRadio(pin: _pin);
    await tester.pumpWidget(_app(radio, const DeviceInfoScreen()));
    await _frames(tester);
    final reads = radio.rssiReads;
    final draws = radio.clockReads;
    int noiseAsks() => radio.asked.where((a) => a == 'radioStats').length;
    final asks = noiseAsks();

    await tester.pump(const Duration(seconds: 1));
    expect(radio.clockReads, greaterThan(draws));
    await tester.pump(const Duration(seconds: 8));
    expect(radio.rssiReads, reads);
    expect(noiseAsks(), asks);
    await tester.pump(const Duration(seconds: 1));
    expect(radio.rssiReads, reads + 1);
    expect(noiseAsks(), asks + 1);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('hidden, the page asks nothing; back, it asks again once', (
    tester,
  ) async {
    final radio = _FakeRadio(pin: _pin);
    await tester.pumpWidget(_app(radio, const DeviceInfoScreen()));
    await _frames(tester);

    Future<void> hiddenFor20s([void Function()? meanwhile]) async {
      radio.asked.clear();
      radio.sent.clear();
      final reads = radio.rssiReads;
      final draws = radio.clockReads;
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(seconds: 1));
        if (i == 1) meanwhile?.call();
      }
      expect(radio.asked, isEmpty);
      expect(radio.sent, isEmpty);
      expect(radio.rssiReads, reads);
      // A connector change redraws the page; the timer alone doesn't.
      if (meanwhile == null) expect(radio.clockReads, draws);
    }

    Future<void> asksOnReturn() async {
      final reads = radio.rssiReads;
      await tester.pump(const Duration(seconds: 1));
      expect(radio.asked, ['coreStats', 'deviceTime', 'radioStats']);
      expect(radio.sent, [cmdSendTelemetryReq]);
      expect(radio.rssiReads, reads + 1);
    }

    // Another page on top.
    final navigator = Navigator.of(tester.element(find.byType(ListView)));
    unawaited(
      navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold())),
    );
    await _frames(tester);
    // The link drops and comes back meanwhile: the page waits until it is
    // seen again, then asks once.
    await hiddenFor20s(() {
      radio.since = DateTime.now();
      radio.notifyListeners();
    });
    navigator.pop();
    await tester.pump();
    await asksOnReturn();
    await _frames(tester);
    radio.asked.clear();
    radio.sent.clear();
    await tester.pump(const Duration(seconds: 1));
    expect(radio.asked, isEmpty, reason: 'already asked on return');

    // The app in the background, or still running after it was closed.
    for (final away in [AppLifecycleState.paused, AppLifecycleState.detached]) {
      tester.binding.handleAppLifecycleStateChanged(away);
      await tester.pump(const Duration(seconds: 1));
      await hiddenFor20s();
      radio.asked.clear();
      radio.sent.clear();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await asksOnReturn();
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a radio that never answered stats is not asked every 10 s', (
    tester,
  ) async {
    final radio = _FakeRadio(pin: _pin, answersStats: false);
    await tester.pumpWidget(_app(radio, const DeviceInfoScreen()));
    await _frames(tester);
    int asks() => radio.asked.where((a) => a == 'radioStats').length;
    expect(asks(), 1);
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(asks(), 1);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a link up for a whole day says just the days', (tester) async {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _app(
        _FakeRadio(linkAge: const Duration(days: 1, minutes: 5)),
        const DeviceInfoScreen(),
      ),
    );
    await _frames(tester);
    await _scrollTo(tester, find.text(_l10n.deviceInfo_connectedSince));
    expect(find.text(_l10n.deviceInfo_forDaysOnly(1)), findsOneWidget);
    expect(find.text(_l10n.deviceInfo_forDays(1, 0)), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('only telemetry from this radio shows', (tester) async {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final radio = _FakeRadio(pin: _pin);
    await tester.pumpWidget(_app(radio, const DeviceInfoScreen()));
    await _frames(tester);
    // [code][reserved][key prefix x6], then channel 2 temperature 21.5 C.
    List<int> frame(List<int> prefix) => [
      pushCodeTelemetryResponse,
      0,
      ...prefix,
      2,
      CayenneLpp.lppTemperature,
      0x00,
      0xD7,
    ];

    radio.handleFrameForTest(frame(List<int>.filled(6, 0x11)));
    await _frames(tester);
    expect(find.text('21.5°C'), findsNothing);

    radio.handleFrameForTest(frame(_key.sublist(0, 6)));
    await _frames(tester);
    await _scrollTo(tester, find.text('21.5°C'));
    expect(find.text(_l10n.telemetry_temperatureLabel), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('tappable tiles and cells end in a chevron and name the action', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _app(_FakeRadio(pin: _pin), const DeviceInfoScreen()),
    );
    await _frames(tester);
    Finder tile(String label) => find.ancestor(
      of: find.text(label.toUpperCase()),
      matching: find.byType(StatTile),
    );
    for (final label in [
      _l10n.settings_infoBattery,
      _l10n.deviceInfo_noiseFloor,
      _l10n.contacts_title,
      _l10n.channels_title,
      _l10n.repeater_uptime,
    ]) {
      expect(
        find.descendant(
          of: tile(label),
          matching: find.byIcon(Icons.chevron_right),
        ),
        findsOneWidget,
        reason: label,
      );
    }
    // Without an action, a tile or cell reads as one unit, the size of the
    // tile, not of the grid.
    expect(
      tester.getSemantics(tile(_l10n.common_connected)).rect.size,
      tester.getSize(tile(_l10n.common_connected)),
    );
    expect(
      tester.getSemantics(tile(_l10n.common_connected)).label,
      allOf(
        contains(_l10n.common_connected.toUpperCase()),
        contains('2h 28m'),
        isNot(contains(_l10n.settings_infoBattery.toUpperCase())),
      ),
    );
    expect(
      tester.getSemantics(find.text('Heltec V3')).label,
      allOf(
        contains(_l10n.deviceInfo_model),
        contains('Heltec V3'),
        isNot(contains(_l10n.settings_infoFirmware)),
      ),
    );
    // Connected only shows its value.
    expect(
      find.descendant(
        of: tile(_l10n.common_connected),
        matching: find.byIcon(Icons.chevron_right),
      ),
      findsNothing,
    );
    expect(
      tester.getSemantics(tile(_l10n.repeater_uptime)),
      isSemantics(isButton: true, hint: _l10n.settings_rebootDevice),
    );

    await _scrollTo(tester, find.text('2s behind'));
    final clock = find.ancestor(
      of: find.text('2s behind'),
      matching: find.byType(InkWell),
    );
    expect(
      find.descendant(of: clock, matching: find.byIcon(Icons.chevron_right)),
      findsOneWidget,
    );
    expect(
      tester.getSemantics(clock.first),
      isSemantics(isButton: true, hint: _l10n.settings_syncTime),
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('PIN and signal fit at 320dp with large text', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(
      _app(_FakeRadio(pin: _pin), const DeviceInfoScreen()),
    );
    await _frames(tester);
    await _scrollTo(tester, find.byTooltip(_l10n.deviceInfo_showPin));
    expect(find.text('-64 dBm'), findsOneWidget);
    expect(find.text(_l10n.deviceInfo_signalUpdated), findsOneWidget);
    await tester.tap(find.byTooltip(_l10n.deviceInfo_showPin));
    await _frames(tester);
    expect(find.text('$_pin'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the key row opens the share page with the info card', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _app(
        _FakeRadio(connected: false, fakeLastRadio: _lastRadio()),
        const DeviceInfoScreen(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(pubKeyToHex(_key)));
    await tester.pumpAndSettle();

    expect(find.byType(ShareContactScreen), findsOneWidget);
    expect(find.text(_l10n.shareContact_title), findsOneWidget);
    expect(find.byType(QrCodeDisplay), findsOneWidget);
    expect(find.text(_l10n.shareContact_scanHint), findsOneWidget);
    final hex = pubKeyToHex(_key);
    final grouped = [
      for (var i = 0; i < hex.length; i += 8) hex.substring(i, i + 8),
    ].join(' ');
    expect(find.text(grouped), findsOneWidget);

    await tester.scrollUntilVisible(
      find.byType(MeshInfoCard),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(_l10n.shareContact_info), findsOneWidget);

    double height(String label) => tester
        .getSize(
          find.ancestor(
            of: find.text(label),
            matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
          ),
        )
        .height;
    expect(height(_l10n.shareContact_copyKey), height(_l10n.common_share));

    await tester.tap(find.text(_l10n.shareContact_copyKey));
    await tester.pump();
    expect(copied, hex);
    expect(find.text(_l10n.settings_publicKeyCopied), findsOneWidget);

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('dev.fluttercommunity.plus/share'),
          (call) async => throw PlatformException(code: 'unavailable'),
        );
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('dev.fluttercommunity.plus/share'),
            null,
          ),
    );
    ScaffoldMessenger.of(
      tester.element(find.byType(ShareContactScreen)),
    ).removeCurrentSnackBar();
    await tester.tap(find.text(_l10n.common_share));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.shareContact_shareFailed), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Settings row shows the last radio and opens the page', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        _FakeRadio(connected: false, fakeLastRadio: _lastRadio()),
        const SettingsScreen(),
      ),
    );
    await tester.pumpAndSettle();

    final row = find.byType(DeviceInfoSettingsRow);
    expect(row, findsOneWidget);
    for (final text in [
      'Harbour Node',
      _l10n.deviceInfo_lastConnectedAgo(_l10n.time_daysAgo(1)),
      _l10n.common_disconnected,
      _l10n.connectionChoiceBluetoothLabel,
    ]) {
      expect(
        find.descendant(of: row, matching: find.text(text)),
        findsOneWidget,
        reason: text,
      );
    }

    expect(
      find.descendant(of: row, matching: find.byIcon(Icons.router_outlined)),
      findsOneWidget,
    );
    expect(
      tester.getSemantics(row),
      isSemantics(isButton: true, hint: _l10n.settings_deviceInfo),
    );
    WrapAlignment chips() => tester
        .widget<Wrap>(
          find
              .ancestor(
                of: find.text(_l10n.common_disconnected),
                matching: find.byType(Wrap),
              )
              .first,
        )
        .alignment;
    expect(chips(), WrapAlignment.start);
    double? nameSize() =>
        tester.widget<Text>(find.text('Harbour Node')).style?.fontSize;
    expect(nameSize(), 16);

    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(find.byType(DeviceInfoScreen), findsOneWidget);
    // The page header centres what the row keeps to the left.
    final name = find.text('Harbour Node');
    final middle = tester
        .getCenter(find.ancestor(of: name, matching: find.byType(MeshCard)))
        .dx;
    final status = find.text(
      _l10n.deviceInfo_lastConnectedAgo(_l10n.time_daysAgo(1)),
    );
    for (final line in [name, status]) {
      expect(tester.getCenter(line).dx, moreOrLessEquals(middle, epsilon: 1));
    }
    final pills = find.byType(StatusChip);
    expect(
      (tester.getTopLeft(pills.first).dx + tester.getTopRight(pills.last).dx) /
          2,
      moreOrLessEquals(middle, epsilon: 1),
    );
    expect(chips(), WrapAlignment.center);
    // As large as the tile values.
    expect(nameSize(), 20);
    // Offline, Node Name can't be changed, so the name opens nothing.
    await tester.tap(name);
    await tester.pumpAndSettle();
    expect(find.byType(NodeNameScreen), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });
}
