import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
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
import 'package:meshcore_open/widgets/empty_state.dart';
import 'package:meshcore_open/widgets/mesh_nav_tile.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';
import 'package:meshcore_open/widgets/node_scan_sheet.dart';
import 'package:meshcore_open/widgets/radio_disconnected_banner.dart';
import 'package:meshcore_open/widgets/repeater_login_dialog.dart';
import 'package:meshcore_open/widgets/room_login_dialog.dart';
import 'package:meshcore_open/widgets/snr_indicator.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

Contact _contact(
  List<int> start,
  String name,
  int type, {
  bool onRadio = true,
  int seenMinutesAgo = 0,
}) => Contact(
  publicKey: Uint8List.fromList([
    ...start,
    ...List.filled(32 - start.length, 7),
  ]),
  name: name,
  type: type,
  pathLength: 0,
  path: Uint8List(0),
  lastSeen: DateTime(2026, 12, 10).subtract(Duration(minutes: seenMinutesAgo)),
  isActive: onRadio,
);

class _FakeRadio extends MeshCoreConnector {
  bool connected = true;
  List<Contact> knownContacts = [];
  final List<Contact> imported = [];
  Object? importError;
  Duration importDelay = Duration.zero;
  final Set<Contact> heardDirectly = {};
  bool nodeDiscover = true;
  int? verCode = 8;
  int scans = 0;

  @override
  bool get isConnected => connected;
  @override
  bool get supportsNodeDiscover => nodeDiscover;
  @override
  int? get firmwareVerCode => verCode;
  @override
  Stream<NodeDiscoverResponse> discoverNearbyNodes({
    int typeMask = nodeDiscoverScanTypeMask,
    Duration timeout = const Duration(seconds: 12),
  }) =>
      // Counted when listened to, as the connector only sends then.
      Stream.multi((c) {
        scans++;
        c.close();
      });

  @override
  int? get currentSf => 10;
  @override
  List<Contact> get allContacts => knownContacts;
  @override
  bool wasHeardDirectly(Contact contact) => heardDirectly.contains(contact);
  @override
  Future<bool> importDiscoveredContact(Contact contact) async {
    if (importDelay > Duration.zero) await Future<void>.delayed(importDelay);
    if (importError case final error?) throw error;
    imported.add(contact);
    return true;
  }

  /// [count] packets from [idHex] heard [ago] (oldest first, as the radio
  /// pushes them).
  void hear(
    String idHex,
    int count, {
    Duration ago = Duration.zero,
    double snr = -3,
  }) {
    final at = DateTime.now().subtract(ago);
    for (var i = 0; i < count; i++) {
      heardRepeaters.record(idHex: idHex, snr: snr, now: at);
    }
  }
}

Future<void> _open(
  WidgetTester tester,
  _FakeRadio radio, {
  Widget home = const RepeatersHeardScreen(),
}) async {
  tester.view.physicalSize = const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final storage = StorageService();
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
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
    ),
  );
  await tester.pump(const Duration(milliseconds: 100));
}

Future<void> _close(WidgetTester tester) => tester.pumpWidget(const SizedBox());

double _y(WidgetTester tester, String text) =>
    tester.getTopLeft(find.text(text)).dy;

final _sortByPackets = find.textContaining(
  _l10n.repeatersHeard_sortButton(_l10n.repeatersHeard_sortPackets),
);

/// The list's label, with how many repeaters it shows.
Finder _listLabel(int count) =>
    find.text(_l10n.repeatersHeard_listTitle(count).toUpperCase());
final _identifyTitle = find.text(
  _l10n.repeatersHeard_identifyTitle.toUpperCase(),
);

/// The sort menu row labelled [label] (its text ignores taps).
Finder _menuItem(String label) => find.ancestor(
  of: find.text(label),
  matching: find.byWidgetPredicate((w) => w is CheckedPopupMenuItem),
);

/// [matching] inside the repeater card named [name].
Finder _inCard(String name, Finder matching) => find.descendant(
  of: find.ancestor(of: find.text(name), matching: find.byType(MeshCard)),
  matching: matching,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  WidgetController.hitTestWarningShouldBeFatal = true;
  final tempDir = Directory.systemTemp.createTempSync('repeaters_heard_test');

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
  setUp(() => RepeatersHeardScreen.identifySentAt = null);

  testWidgets('most packets first, or the last heard first', (tester) async {
    final radio = _FakeRadio()
      ..knownContacts = [
        _contact([0xA3], 'Ridge', advTypeRepeater),
        _contact([0x7F], 'Harbour', advTypeRoom),
      ]
      ..hear('A3', 6, ago: const Duration(minutes: 5))
      ..hear('7F', 2);
    await _open(tester, radio);
    expect(find.text(_l10n.repeatersHeard_title), findsOneWidget);
    expect(find.text(_l10n.repeatersHeard_info), findsOneWidget);
    expect(_y(tester, 'Ridge'), lessThan(_y(tester, 'Harbour')));
    // Shares of the 8 packets the listed repeaters passed on.
    expect(_inCard('Ridge', find.text('75%')), findsOneWidget);
    expect(_inCard('Ridge', find.text('6 of 8')), findsOneWidget);
    expect(_inCard('Harbour', find.text('25%')), findsOneWidget);
    expect(_inCard('Ridge', find.text('-3.0 dB')), findsOneWidget);
    expect(
      tester
          .widget<SignalBars>(_inCard('Ridge', find.byType(SignalBars)))
          .spreadingFactor,
      radio.currentSf,
    );
    final card = find.ancestor(
      of: find.text('Ridge'),
      matching: find.byType(MeshCard),
    );
    expect(tester.widget<MeshCard>(card).radius, MeshRadii.md);
    // The share bar's track, as in Repeaters Seen.
    expect(
      find.descendant(
        of: card,
        matching: find.byWidgetPredicate(
          (w) =>
              w is ColoredBox &&
              w.color == MeshTheme.light().colorScheme.surfaceContainerHighest,
        ),
      ),
      findsOneWidget,
    );
    // No coloured edge: the signal bars show the strength. The only
    // coloured boxes are the share bar's track and fill.
    expect(
      find.descendant(of: card, matching: find.byType(ColoredBox)),
      findsNWidgets(2),
    );
    expect(tester.widget<MeshCard>(card).borderColor, isNull);
    // The sort sits beside the list's label, not in the app bar.
    final byLastHeard = find.textContaining(
      _l10n.repeatersHeard_sortButton(_l10n.repeatersHeard_sortLastHeard),
    );
    // Wide enough that the label stays on one line (the test font is wider
    // than the app's; a longer label wraps).
    tester.view.physicalSize = const Size(900, 900);
    await tester.pumpAndSettle();
    final labelTop = tester.getTopLeft(_listLabel(2)).dy;
    expect(
      labelTop,
      moreOrLessEquals(tester.getCenter(_sortByPackets).dy, epsilon: 12),
    );
    // As far under the info card as a plain section header's label.
    expect(
      labelTop - tester.getBottomLeft(find.byType(MeshInfoCard)).dy,
      moreOrLessEquals(20, epsilon: 2),
    );
    expect(tester.getSemantics(_sortByPackets), isSemantics(isButton: true));
    // The label beside it is read on its own, not as part of the button.
    expect(
      tester.getSemantics(_listLabel(2)),
      isNot(isSemantics(isButton: true)),
    );
    // Read with its unit; the card shows just "6 of 8".
    expect(find.bySemanticsLabel(RegExp('6 of 8 packets')), findsOneWidget);
    // The sort arrow sits over the cards' chevrons.
    expect(
      tester.getCenter(find.byIcon(Icons.arrow_drop_down)).dx,
      moreOrLessEquals(
        tester.getCenter(find.byIcon(Icons.chevron_right).first).dx,
        epsilon: 0.5,
      ),
    );

    await tester.tap(_sortByPackets);
    await tester.pumpAndSettle();
    await tester.tap(_menuItem(_l10n.repeatersHeard_sortLastHeard));
    await tester.pumpAndSettle();
    expect(_y(tester, 'Harbour'), lessThan(_y(tester, 'Ridge')));

    await tester.tap(byLastHeard);
    await tester.pumpAndSettle();
    await tester.tap(_menuItem(_l10n.repeatersHeard_sortPackets));
    await tester.pumpAndSettle();
    expect(_y(tester, 'Ridge'), lessThan(_y(tester, 'Harbour')));
    await _close(tester);
  });

  testWidgets('a known repeater or room opens its login', (tester) async {
    final radio = _FakeRadio()
      ..knownContacts = [
        _contact([0xA3], 'Ridge', advTypeRepeater, onRadio: false),
        _contact([0x7F], 'Harbour', advTypeRoom),
      ]
      ..hear('A3', 2)
      ..hear('7F', 1);
    await _open(tester, radio);
    expect(
      tester.getSemantics(find.text('Ridge')),
      isSemantics(isButton: true, hint: _l10n.login_repeaterLogin),
    );
    expect(_inCard('Ridge', find.byIcon(Icons.chevron_right)), findsOneWidget);
    await tester.tap(find.text('Ridge'));
    await tester.pump();
    expect(find.byType(RepeaterLoginDialog), findsOneWidget);
    // From Discovered Contacts: added to the radio first.
    expect(radio.imported.map((c) => c.name), ['Ridge']);
    Navigator.of(tester.element(find.byType(RepeaterLoginDialog))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Harbour'));
    await tester.pump();
    expect(find.byType(RoomLoginDialog), findsOneWidget);
    expect(radio.imported, hasLength(1));
    await _close(tester);
  });

  testWidgets('a repeater the radio fails to add opens no login', (
    tester,
  ) async {
    final radio = _FakeRadio()
      ..knownContacts = [
        _contact([0xA3], 'Ridge', advTypeRepeater, onRadio: false),
      ]
      ..importError = TimeoutException('No answer')
      ..hear('A3', 2);
    await _open(tester, radio);
    await tester.tap(find.text('Ridge'));
    await tester.pump();
    expect(find.byType(RepeaterLoginDialog), findsNothing);
    expect(find.text(_l10n.contacts_contactImportFailed), findsOneWidget);
    await _close(tester);
  });

  testWidgets('a second tap while the radio adds a repeater opens no second '
      'login', (tester) async {
    final radio = _FakeRadio()
      ..knownContacts = [
        _contact([0xA3], 'Ridge', advTypeRepeater, onRadio: false),
      ]
      ..importDelay = const Duration(seconds: 1)
      ..hear('A3', 2);
    await _open(tester, radio);
    await tester.tap(find.text('Ridge'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Ridge'));
    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(RepeaterLoginDialog), findsOneWidget);
    expect(radio.imported, hasLength(1));
    Navigator.of(tester.element(find.byType(RepeaterLoginDialog))).pop();
    await tester.pumpAndSettle();
    await _close(tester);
  });

  testWidgets('an unknown repeater has nothing to log in to', (tester) async {
    final radio = _FakeRadio()..hear('2B', 3);
    await _open(tester, radio);
    final unknown = _l10n.snrIndicator_unknownRepeater;
    expect(
      _inCard(unknown, find.textContaining('2B', findRichText: true)),
      findsOneWidget,
    );
    expect(_inCard(unknown, find.byIcon(Icons.chevron_right)), findsNothing);
    await tester.tap(find.text(unknown));
    await tester.pump();
    expect(find.byType(RepeaterLoginDialog), findsNothing);
    await _close(tester);
  });

  testWidgets('offline, the list stays and nothing opens', (tester) async {
    final radio = _FakeRadio()
      ..connected = false
      ..knownContacts = [
        _contact([0xA3], 'Ridge', advTypeRepeater),
      ]
      ..hear('A3', 2);
    await _open(tester, radio);
    expect(
      find.descendant(
        of: find.byType(RadioDisconnectedBanner),
        matching: find.text(_l10n.repeater_radioDisconnected),
      ),
      findsOneWidget,
    );
    expect(_inCard('Ridge', find.byIcon(Icons.chevron_right)), findsNothing);
    await tester.tap(find.text('Ridge'));
    await tester.pump();
    expect(find.byType(RepeaterLoginDialog), findsNothing);
    await _close(tester);
  });

  testWidgets('contacts sharing a short ID are all named', (tester) async {
    // Only in Discovered Contacts: added to the radio once picked.
    final ridge = _contact(
      [0xC5, 0x01],
      'Ridge',
      advTypeRepeater,
      onRadio: false,
    );
    final hilltop = _contact(
      [0xC5, 0x02],
      'Hilltop',
      advTypeRepeater,
      seenMinutesAgo: 5,
    );
    final radio = _FakeRadio()
      ..knownContacts = [
        hilltop,
        ridge,
        // Only repeaters and rooms.
        _contact([0xC5, 0x03], 'Chat', advTypeChat),
      ]
      ..hear('C5', 3)
      ..hear('D6', 1);
    await _open(tester, radio);
    // By name, not by which was heard last.
    final both = _l10n.repeatersHeard_twoNames('Hilltop', 'Ridge');
    expect(find.text(both), findsOneWidget);
    // Which one to log in to is asked.
    expect(_inCard(both, find.byIcon(Icons.chevron_right)), findsOneWidget);
    await tester.tap(find.text(both));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    expect(
      find.descendant(
        of: sheet,
        matching: find.text(_l10n.repeatersHeard_chooserInfo('C5')),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(of: sheet, matching: find.text('Hilltop')),
      findsOne,
    );
    expect(
      find.descendant(of: sheet, matching: find.textContaining('C50207070707')),
      findsOne,
    );
    // Icons readable on the sheet.
    final tiles = tester.widgetList<MeshNavTile>(
      find.descendant(of: sheet, matching: find.byType(MeshNavTile)),
    );
    expect(tiles, hasLength(2));
    for (final tile in tiles) {
      expect(
        meshContrastRatio(
          tile.iconColor!,
          MeshTheme.light().colorScheme.surfaceContainerLow,
        ),
        greaterThanOrEqualTo(3),
      );
    }
    await tester.tap(find.descendant(of: sheet, matching: find.text('Ridge')));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    expect(
      find.byWidgetPredicate(
        (w) => w is RepeaterLoginDialog && w.repeater == ridge,
      ),
      findsOneWidget,
    );
    expect(radio.imported, [ridge]);
    await _close(tester);

    // The link drops while it asks: nothing opens, and the app says why.
    await _open(tester, radio);
    await tester.tap(find.text(both));
    await tester.pumpAndSettle();
    radio.connected = false;
    await tester.tap(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.text('Ridge'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(RepeaterLoginDialog), findsNothing);
    expect(find.byType(SnackBar), findsOneWidget);
    expect(radio.imported, hasLength(1));
    await _close(tester);

    // Offline, nothing to choose.
    radio.connected = false;
    await _open(tester, radio);
    expect(_inCard(both, find.byIcon(Icons.chevron_right)), findsNothing);
    await tester.tap(find.text(both));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    await _close(tester);
    radio.connected = true;

    radio.knownContacts = [
      ...radio.knownContacts,
      _contact([0xC5, 0x04], 'Bridge', advTypeRoom, seenMinutesAgo: 9),
    ];
    await _open(tester, radio);
    expect(
      find.text(_l10n.repeatersHeard_moreNames('Bridge', 2)),
      findsOneWidget,
    );
    await _close(tester);

    // The one of them this radio heard directly.
    radio.heardDirectly.add(ridge);
    await _open(tester, radio);
    expect(find.text('Ridge'), findsOneWidget);
    expect(_inCard('Ridge', find.byIcon(Icons.chevron_right)), findsOneWidget);
    await _close(tester);
    // Still unsure with two heard directly.
    radio.heardDirectly.add(hilltop);
    await _open(tester, radio);
    expect(
      find.text(_l10n.repeatersHeard_moreNames('Bridge', 2)),
      findsOneWidget,
    );
    await _close(tester);
    radio.heardDirectly.clear();

    // A full key names the one contact.
    radio.hear(hilltop.publicKeyHex.toUpperCase(), 1);
    await _open(tester, radio);
    expect(find.text('Hilltop'), findsOneWidget);
    expect(
      _inCard('Hilltop', find.byIcon(Icons.chevron_right)),
      findsOneWidget,
    );
    await _close(tester);
  });

  testWidgets('a pick opens its login though the card changed meanwhile', (
    tester,
  ) async {
    final hilltop = _contact([0xC5, 0x02], 'Hilltop', advTypeRoom);
    final radio = _FakeRadio()
      ..knownContacts = [
        _contact([0xC5, 0x01], 'Ridge', advTypeRepeater),
        hilltop,
      ]
      ..hear('C5', 3);
    await _open(tester, radio);
    await tester.tap(
      find.text(_l10n.repeatersHeard_twoNames('Hilltop', 'Ridge')),
    );
    await tester.pumpAndSettle();
    // C5 joins C501 at the next tick, so the card is rebuilt as Ridge.
    radio.hear('C501', 1);
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.text('Hilltop'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.byWidgetPredicate((w) => w is RoomLoginDialog && w.room == hilltop),
      findsOneWidget,
    );
    await _close(tester);
  });

  testWidgets('repeaters heard by advert keep apart from a shared ID', (
    tester,
  ) async {
    final ridge = _contact([0xA3, 0x7F], 'Ridge', advTypeRepeater);
    final hilltop = _contact([0xA3, 0xC0], 'Hilltop', advTypeRepeater);
    final radio = _FakeRadio()
      ..knownContacts = [ridge, hilltop]
      ..hear(ridge.publicKeyHex.toUpperCase(), 1)
      ..hear(hilltop.publicKeyHex.toUpperCase(), 1)
      ..hear('A3', 2);
    await _open(tester, radio);
    expect(find.text('Ridge'), findsOneWidget);
    expect(find.text('Hilltop'), findsOneWidget);
    expect(
      find.text(_l10n.repeatersHeard_twoNames('Hilltop', 'Ridge')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('A3')), findsOneWidget);
    await _close(tester);
  });

  testWidgets('an ID shared by wider ones names every match', (tester) async {
    final ridge = _contact([0xA3, 0xC0], 'Ridge', advTypeRepeater);
    final radio = _FakeRadio()
      ..knownContacts = [
        ridge,
        _contact([0xA3, 0x7F], 'Hilltop', advTypeRepeater),
      ]
      ..heardDirectly.add(ridge)
      ..hear(ridge.publicKeyHex.toUpperCase(), 1)
      ..hear('A37F', 2)
      ..hear('A3', 2);
    await _open(tester, radio);
    // A3 can be either, though only Ridge was heard directly.
    expect(find.text('Ridge'), findsOneWidget);
    expect(find.text('Hilltop'), findsOneWidget);
    expect(
      find.text(_l10n.repeatersHeard_twoNames('Hilltop', 'Ridge')),
      findsOneWidget,
    );
    await _close(tester);
  });

  testWidgets('the signal icon ranks and names them as the page does', (
    tester,
  ) async {
    final hilltop = _contact(
      [0xC5, 0x02],
      'Hilltop',
      advTypeRepeater,
      seenMinutesAgo: 5,
    );
    final ridge = _contact([0xC5, 0x01], 'Ridge', advTypeRepeater);
    final radio = _FakeRadio()
      ..knownContacts = [
        ridge,
        hilltop,
        _contact([0x7F], 'Harbour', advTypeRoom),
      ]
      // The better average, though heard longer ago.
      ..hear('C5', 1, ago: const Duration(minutes: 10), snr: 6)
      ..hear('C5', 1, ago: const Duration(minutes: 9), snr: 2)
      ..hear('7F', 3, ago: const Duration(minutes: 1), snr: 3);
    await _open(
      tester,
      radio,
      home: Scaffold(
        body: Center(child: SNRIndicator(connector: radio)),
      ),
    );
    expect(find.text('4.0 dB'), findsOneWidget);
    expect(find.text('2: C5: 9m'), findsOneWidget);

    // Redrawn as packets arrive, at most every 5 seconds.
    radio.hear('2B', 1, snr: -10);
    await tester.pump();
    expect(find.text('3: C5: 9m'), findsOneWidget);
    // Harbour would now lead, but the icon waits for the next redraw.
    radio.hear('7F', 3, snr: 20);
    await tester.pump();
    expect(find.text('3: C5: 9m'), findsOneWidget);

    radio
      ..hear('3C', 1, snr: -12)
      ..hear('3C', 1, snr: -4);

    // Opened with what was heard up to now.
    await tester.tap(find.byType(SNRIndicator));
    await tester.pumpAndSettle();
    final dialog = find.byType(AlertDialog);
    Finder row(String text) =>
        find.descendant(of: dialog, matching: find.text(text));
    final both = _l10n.repeatersHeard_twoNames('Hilltop', 'Ridge');
    expect(row(both), findsOneWidget);
    expect(row('4.0 dB • 9m'), findsOneWidget);
    expect(
      tester
          .widgetList<Icon>(
            find.descendant(of: dialog, matching: find.byIcon(Icons.circle)),
          )
          .map((dot) => dot.color),
      [
        MeshPalette.signal,
        MeshPalette.signal,
        MeshPalette.signal,
        MeshPalette.warn,
      ],
    );
    expect(row('3C'), findsWidgets);
    // Shared IDs get the hex ID as initials, not the names.
    expect(
      tester
          .widget<AvatarCircle>(
            find.descendant(
              of: find.ancestor(of: row(both), matching: find.byType(InkWell)),
              matching: find.byType(AvatarCircle),
            ),
          )
          .name,
      'C5',
    );
    expect(
      tester.getTopLeft(row('Harbour')).dy,
      lessThan(tester.getTopLeft(row(both)).dy),
    );
    expect(
      find.descendant(of: dialog, matching: find.byIcon(Icons.chevron_right)),
      findsNWidgets(4),
    );
    // Which one is asked, then its sheet opens.
    await tester.tap(row(both));
    await tester.pumpAndSettle();
    final chooser = find.ancestor(
      of: find.text(_l10n.repeatersHeard_chooserTitle),
      matching: find.byType(BottomSheet),
    );
    expect(
      find.descendant(of: chooser, matching: find.text('Hilltop')),
      findsOne,
    );
    // The second one, so the pick is what opens.
    await tester.tap(
      find.descendant(of: chooser, matching: find.text('Ridge')),
    );
    await tester.pumpAndSettle();
    expect(find.text(_l10n.repeatersHeard_chooserTitle), findsNothing);
    expect(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.text(_l10n.map_manageRepeater),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.text(ridge.publicKeyHex),
      ),
      findsOneWidget,
    );
    Navigator.of(tester.element(find.text(_l10n.map_manageRepeater))).pop();
    await tester.pumpAndSettle();

    // The row shows the average, the unknown repeater's sheet the last SNR.
    expect(
      find.descendant(of: dialog, matching: find.textContaining('-8.0 dB')),
      findsOneWidget,
    );
    await tester.tap(row('3C').first);
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.text('-4.0 dB'),
      ),
      findsOneWidget,
    );
    await _close(tester);
  });

  testWidgets('says when none were heard', (tester) async {
    await _open(tester, _FakeRadio());
    expect(
      find.descendant(
        of: find.byType(EmptyState),
        matching: find.text(_l10n.radioStats_noRepeaters),
      ),
      findsOneWidget,
    );
    // Nothing to sort.
    expect(_listLabel(0), findsNothing);
    expect(_sortByPackets, findsNothing);
    await _close(tester);
  });

  testWidgets('at large text the sort goes under the label', (tester) async {
    final radio = _FakeRadio()
      ..knownContacts = [
        _contact([0xA3], 'Ridge', advTypeRepeater),
      ]
      ..hear('A3', 2);
    await _open(
      tester,
      radio,
      home: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(2)),
          child: const RepeatersHeardScreen(),
        ),
      ),
    );
    // 2x text keeps it under the label below 512 dp; 400 because the test
    // font is wider than the app's.
    tester.view.physicalSize = const Size(400, 1200);
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(_sortByPackets).dy,
      greaterThanOrEqualTo(tester.getBottomLeft(_listLabel(1)).dy),
    );
    // The whole label fits on its line.
    final paragraph = tester.renderObject<RenderParagraph>(_listLabel(1));
    expect(paragraph.didExceedMaxLines, isFalse);
    expect(
      tester.getCenter(find.byIcon(Icons.arrow_drop_down)).dx,
      moreOrLessEquals(
        tester.getCenter(find.byIcon(Icons.chevron_right).first).dx,
        epsilon: 0.5,
      ),
    );
    await _close(tester);
  });

  testWidgets('the sort button is a 48 px tap target', (tester) async {
    await _open(tester, _FakeRadio()..hear('A3', 2));
    // Wide enough that the label stays on one line.
    tester.view.physicalSize = const Size(900, 900);
    await tester.pumpAndSettle();
    expect(
      tester
          .getSize(
            find.ancestor(
              of: _sortByPackets,
              matching: find.byWidgetPredicate((w) => w is PopupMenuButton),
            ),
          )
          .height,
      greaterThanOrEqualTo(48),
    );
    await _close(tester);
  });

  testWidgets('Identify Repeaters sends one request, then waits 30 s', (
    tester,
  ) async {
    final radio = _FakeRadio()..hear('A3', 2);
    await _open(tester, radio);
    final send = find.ancestor(
      of: find.text(_l10n.repeatersHeard_identifySend),
      matching: find.byWidgetPredicate((w) => w is FilledButton),
    );
    bool enabled() => tester.widget<FilledButton>(send).onPressed != null;
    expect(_identifyTitle, findsOneWidget);
    expect(enabled(), isTrue);
    await tester.ensureVisible(send);
    await tester.tap(send);
    await tester.pump();
    expect(radio.scans, 1);
    expect(find.text(_l10n.repeatersHeard_identifySent), findsOneWidget);
    expect(find.byType(NodeScanSheet), findsNothing);
    expect(enabled(), isFalse);
    await _close(tester);
    // Still waiting when the page is opened again.
    await _open(tester, radio);
    expect(enabled(), isFalse);
    // The page's ticker turns it back on after 30 seconds.
    RepeatersHeardScreen.identifySentAt = DateTime.now().subtract(
      const Duration(seconds: 29),
    );
    await tester.pump(const Duration(seconds: 1));
    expect(enabled(), isFalse);
    RepeatersHeardScreen.identifySentAt = DateTime.now().subtract(
      const Duration(seconds: 30),
    );
    await tester.pump(const Duration(seconds: 1));
    expect(enabled(), isTrue);
    expect(radio.scans, 1);
    await _close(tester);
  });

  testWidgets('the menu scans for nearby nodes and opens Packets Heard', (
    tester,
  ) async {
    final radio = _FakeRadio();
    await _open(tester, radio);
    // Identify Repeaters too, though nothing was heard yet.
    expect(_identifyTitle, findsOneWidget);
    await tester.tap(find.byTooltip(_l10n.contacts_moreOptions));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_l10n.discoveredContacts_scan));
    await tester.pumpAndSettle();
    expect(find.byType(NodeScanSheet), findsOneWidget);
    expect(radio.scans, 1);
    Navigator.pop(tester.element(find.byType(NodeScanSheet)));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip(_l10n.contacts_moreOptions));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_l10n.packetsHeard_title));
    await tester.pumpAndSettle();
    expect(find.byType(PacketsHeardScreen), findsOneWidget);
    expect(radio.scans, 1);
    await _close(tester);

    // Disabled where the scan can't run; on older firmware Identify
    // Repeaters says which firmware it needs (offline the banner says why).
    final requires = find.textContaining(
      _l10n.settings_requiresFirmware('v1.10'),
    );
    Future<void> expectNoScan(_FakeRadio radio) async {
      final send = find.ancestor(
        of: find.text(_l10n.repeatersHeard_identifySend),
        matching: find.byWidgetPredicate((w) => w is FilledButton),
      );
      expect(_identifyTitle, findsOneWidget);
      expect(tester.widget<FilledButton>(send).onPressed, isNull);
      await tester.tap(find.byTooltip(_l10n.contacts_moreOptions));
      await tester.pumpAndSettle();
      final scan = find.ancestor(
        of: find.text(_l10n.discoveredContacts_scan),
        matching: find.byType(PopupMenuItem<void>),
      );
      expect(tester.widget<PopupMenuItem<void>>(scan).enabled, isFalse);
      await tester.tap(scan, warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.byType(NodeScanSheet), findsNothing);
      expect(radio.scans, 0);
    }

    final old = _FakeRadio()
      ..nodeDiscover = false
      ..verCode = 7;
    await _open(tester, old);
    expect(requires, findsOneWidget);
    await expectNoScan(old);
    await _close(tester);
    // Right after a connect, before the radio says its version.
    final unknown = _FakeRadio()
      ..nodeDiscover = false
      ..verCode = null;
    await _open(tester, unknown);
    expect(requires, findsNothing);
    unknown
      ..verCode = 7
      ..notifyListeners();
    await tester.pump(const Duration(milliseconds: 100));
    expect(requires, findsOneWidget);
    await _close(tester);
    final offline = _FakeRadio();
    await _open(tester, offline);
    expect(requires, findsNothing);
    // Offline there is no scan; the banner says why, whatever the version.
    offline
      ..connected = false
      ..nodeDiscover = false
      ..verCode = 7
      ..notifyListeners();
    await tester.pump(const Duration(milliseconds: 100));
    expect(requires, findsNothing);
    await expectNoScan(offline);
    await _close(tester);
  });

  testWidgets('a share under 10% keeps one decimal, short of all never 100%', (
    tester,
  ) async {
    // Short of all, the big share keeps one decimal, at most 99.9%.
    for (final (ridge, others, share, big) in [
      (1, 30, '3.2%', '97%'),
      (249, 2251, '10%', '90%'),
      (1, 199, '0.5%', '99.5%'),
      (3, 997, '0.3%', '99.7%'),
      (1, 3000, '<0.1%', '99.9%'),
    ]) {
      final radio = _FakeRadio()
        ..knownContacts = [
          _contact([0xA3], 'Ridge', advTypeRepeater),
          _contact([0x7F], 'Harbour', advTypeRepeater),
        ]
        ..hear('A3', ridge)
        ..hear('7F', others);
      await _open(tester, radio);
      expect(_inCard('Ridge', find.text(share)), findsOneWidget);
      expect(_inCard('Harbour', find.text(big)), findsOneWidget);
      await _close(tester);
    }
    final alone = _FakeRadio()
      ..knownContacts = [
        _contact([0xA3], 'Ridge', advTypeRepeater),
      ]
      ..hear('A3', 5);
    await _open(tester, alone);
    expect(_inCard('Ridge', find.text('100%')), findsOneWidget);
    await _close(tester);
  });

  testWidgets('a card that is a repeater or a room has a neutral hint', (
    tester,
  ) async {
    final radio = _FakeRadio()
      ..knownContacts = [
        _contact([0xC5, 0x01], 'Ridge', advTypeRepeater),
        _contact([0xC5, 0x02], 'Harbour', advTypeRoom),
      ]
      ..hear('C5', 2);
    await _open(tester, radio);
    expect(
      tester.getSemantics(
        find.text(_l10n.repeatersHeard_twoNames('Harbour', 'Ridge')),
      ),
      isSemantics(isButton: true, hint: _l10n.login_login),
    );
    await _close(tester);
  });
}
