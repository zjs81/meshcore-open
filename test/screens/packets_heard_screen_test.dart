import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/connector/raw_packet.dart';
import 'package:meshcore_open/helpers/path_helper.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/screens/channel_message_path_screen.dart';
import 'package:meshcore_open/screens/packets_heard_screen.dart';
import 'package:meshcore_open/screens/region_management_screen.dart';
import 'package:meshcore_open/screens/repeaters_heard_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/image_chunk_transport.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/region_store.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';
import 'package:meshcore_open/widgets/node_scan_sheet.dart';

final _selfKey = Uint8List.fromList(List<int>.generate(32, (i) => 0x4F + i));

/// A repeater contact whose name must never show for a hop.
final _ridge = Contact(
  publicKey: Uint8List.fromList([0x19, ...List<int>.filled(31, 1)]),
  name: 'Ridge Repeater',
  type: advTypeRepeater,
  pathLength: 0,
  path: Uint8List(0),
  lastSeen: DateTime(2026, 12, 10),
);

const _ownScanTag = 0x1F2E3D4C;
const _ownTraceTag = 7;

class _FakeRadio extends MeshCoreConnector {
  _FakeRadio({this.connected = true, this.others = const []});

  final bool connected;

  /// Other known nodes (discovered contacts).
  final List<Contact> others;

  /// The radio's discovered list, which names nodes besides the contacts.
  List<Contact> discovered = [];

  bool nodeDiscover = true;
  int scans = 0;

  /// How often the page decrypted a channel packet, and read the contacts
  /// (only when it reads and groups the packets again).
  int channelReads = 0;
  int contactReads = 0;
  int channelsGetterCalls = 0;
  int channelRegionCalls = 0;
  int _readConfigRevision = 0;

  @override
  int get packetReadConfigRevision => _readConfigRevision;

  /// Channels the page watches for changes.
  List<Channel> _channelList = const [];
  List<Channel> get channelList => _channelList;
  set channelList(List<Channel> value) {
    _channelList = value;
    _readConfigRevision++;
  }

  @override
  bool get isConnected => connected;
  @override
  bool get supportsNodeDiscover => nodeDiscover;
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
  List<Channel> get channels {
    channelsGetterCalls++;
    return _channelList;
  }

  @override
  Region getChannelRegion(int channelIndex) {
    channelRegionCalls++;
    return super.getChannelRegion(channelIndex);
  }

  @override
  List<Contact> get discoveredContacts => discovered;
  @override
  List<Contact> get allContactsUnfiltered => [
    if (++contactReads > 0) _ridge,
    ...others,
  ];

  /// Whether the app knows this radio's key while offline (the last
  /// connected radio).
  bool remembered = true;

  @override
  Uint8List? get selfPublicKey => connected ? _selfKey : null;
  @override
  String get selfPublicKeyHex => connected ? pubKeyToHex(_selfKey) : '';
  @override
  String get storageKeyHex =>
      connected || remembered ? pubKeyToHex(_selfKey) : '';
  @override
  LastRadio? get lastRadio => remembered
      ? LastRadio(
          publicKeyHex: pubKeyToHex(_selfKey),
          name: 'Me',
          transport: LastRadio.transportBle,
          savedAt: DateTime(2026, 12, 10),
        )
      : null;
  @override
  String? get selfName => connected ? 'Me' : null;
  @override
  List<Contact> get contacts => [_ridge, ...saved];

  /// Contacts saved on the radio besides [_ridge].
  List<Contact> saved = [];

  /// The radio's default region, which region floods are read against.
  String? _scope;
  String? get scope => _scope;
  set scope(String? value) {
    if (_scope != value) {
      _scope = value;
      _readConfigRevision++;
    }
  }

  /// LoRa settings, for the airtime.
  int? sf;
  int? bwHz;
  int? cr;
  @override
  int? get currentSf => sf;
  @override
  int? get currentBwHz => bwHz;
  @override
  int? get currentCr => cr;
  @override
  String? get defaultFloodScopeName => _scope;
  @override
  List<Contact> get allContacts => [_ridge];
  @override
  bool isOwnScanTag(int tag) => tag == _ownScanTag;
  @override
  bool isOwnTraceTag(int tag) => tag == _ownTraceTag;
  @override
  String? resolveTransportRegion(RawPacket packet) =>
      switch (packet.transportCodes?.first) {
        0x41 => 'lisboa',
        0x43 => scope,
        _ => null,
      };

  /// Channel 0x8B is #public; byte 1 picks the sender (2 is you).
  @override
  ChannelPacketRead? readChannelPacket(int payloadType, Uint8List payload) {
    channelReads++;
    if (payload.length < 2 || payload[0] != 0x8B) return null;
    final channel = Channel(index: 0, name: '#public', psk: Uint8List(16));
    if (payloadType == payloadTypeGRPDATA) {
      return (
        channel: channel,
        dataType: dataTypeAeicImage,
        // Sender 4F50, image 9, part 3 of 8.
        data: Uint8List.fromList([0x4F, 0x50, 9, 2 << 4 | 8, 0]),
        sender: null,
        text: null,
        sentAt: null,
        compressed: false,
      );
    }
    return (
      channel: channel,
      dataType: null,
      data: null,
      sender: payload[1] == 2 ? 'Me' : 'Dave',
      text: 'Testing an antenna',
      sentAt: DateTime(2026, 12, 10, 12, 40, 58),
      // Byte 2 is 2: sent SMAZ compressed.
      compressed: payload.length > 2 && payload[2] == 2,
    );
  }
}

/// Kept packets with fixed times instead of the time they were logged.
class _Log extends BleDebugLogService {
  _Log(this.kept, {this.current = 0});

  final List<BleRawLogRxEntry> kept;
  int current;

  @override
  List<BleRawLogRxEntry> get rawLogRxEntries => kept;
  @override
  int get link => current;

  /// Any other frame: the service notifies with no new heard packet.
  void otherFrame() => notifyListeners();
}

BleRawLogRxEntry _entry(
  int minute,
  int second, {
  required int type,
  int route = 1,
  List<int> path = const [],
  int? pathLenRaw,
  List<int> transport = const [],
  required List<int> payload,
  double snr = 4,
  int copy = 1,
  int link = 0,
  DateTime? at,
  int? noise,
}) => BleRawLogRxEntry(
  timestamp: at ?? DateTime(2026, 12, 10, 12, minute, second),
  link: link,
  noiseFloorDbm: noise,
  payload: Uint8List.fromList([
    (type << 2) | route,
    ...transport,
    pathLenRaw ?? path.length,
    ...path,
    ...payload,
  ]),
  snr: snr,
  rssi: -101,
  copy: copy,
);

const _channelPayload = [0x8B, 0x01, 0x02, 0x03, 0x04];

/// Oldest first, as the service keeps them: an ACK, then one channel
/// message heard twice.
final _kept = [
  _entry(40, 59, type: payloadTypeACK, route: 2, payload: [1, 2, 3, 4]),
  _entry(
    41,
    2,
    type: payloadTypeGRPTXT,
    path: [0xC4],
    payload: _channelPayload,
    snr: -3,
  ),
  _entry(
    41,
    6,
    type: payloadTypeGRPTXT,
    path: [0xA3, 0x19],
    payload: _channelPayload,
  ),
];

/// Confirms every ACK as one of yours.
class _OwnAcks extends MessageRetryService {
  @override
  bool isOwnAck(int ackHash) => true;
}

Widget _app(
  MeshCoreConnector connector,
  BleDebugLogService log, {
  MessageRetryService? retry,
  NavigatorObserver? observer,
  ThemeData? theme,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
      ChangeNotifierProvider<BleDebugLogService>.value(value: log),
      ChangeNotifierProvider(create: (_) => AppSettingsService()),
      ChangeNotifierProvider<MessageRetryService>.value(
        value: retry ?? MessageRetryService(),
      ),
    ],
    child: MaterialApp(
      navigatorObservers: [?observer],
      theme: theme ?? MeshTheme.light(),
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const PacketsHeardScreen(),
    ),
  );
}

/// The time of 12:[minute]:[second] on the test day, as the details show it.
String _hms(int minute, int second) =>
    DateFormat.jms('en').format(DateTime(2026, 12, 10, 12, minute, second));

/// As a card shows it: not today, so with the date.
String _t(int minute, int second) => 'Dec 10 ${_hms(minute, second)}';

Finder _rich(String text) => find.textContaining(text, findRichText: true);

/// Where a pill (a widget inside the text) sits in a card's line 2.
const _pill = '\uFFFC';

Future<void> _show(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    100,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pump();
}

void main() {
  WidgetController.hitTestWarningShouldBeFatal = true;
  String? copied;

  setUpAll(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String?;
          }
          return null;
        });
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  testWidgets('a later copy stacks on its first copy and opens in place', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(_app(_FakeRadio(), _Log(_kept)));
    await tester.pump();

    // Stats over the 3 packets heard in 7 seconds, two to a row.
    expect(find.text('PACKETS (3)'), findsOneWidget);
    expect(find.text('3 in 1\u00a0min'), findsOneWidget);
    expect(find.text('3.0 avg'), findsOneWidget);
    // 1 later copy of the 3 packets.
    expect(find.text('1 33% of 3'), findsOneWidget);
    // The floods' 1 and 2 hops; the direct ACK doesn't count.
    expect(find.text('1.5 max 2'), findsOneWidget);
    expect(find.text('BEST SNR'), findsNothing);
    Offset at(String label) => tester.getTopLeft(find.text(label));
    expect(at('PER MINUTE').dy, at('PACKETS').dy);
    expect(at('PER MINUTE').dx, greaterThan(at('PACKETS').dx));
    expect(at('DUPLICATES').dy, greaterThan(at('PACKETS').dy));
    expect(at('DUPLICATES').dx, at('PACKETS').dx);
    expect(at('AVG HOPS').dy, at('DUPLICATES').dy);
    expect(at('AVG HOPS').dx, at('PER MINUTE').dx);

    // One card for the message, its later copy on top, the ACK under it.
    final copy = find.text('#2 · +4s');
    final lead = find.text(_t(41, 2));
    final ack = find.text(_t(40, 59));
    expect(copy, findsOneWidget);
    expect(find.text(_t(41, 6)), findsNothing);
    expect(find.text('Channel Message'), findsOneWidget);
    expect(find.text('1/2'), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('1/2')).semanticsLabel,
      'Heard 1 of 2',
    );
    expect(tester.getTopLeft(copy).dy, lessThan(tester.getTopLeft(lead).dy));
    expect(tester.getTopLeft(lead).dy, lessThan(tester.getTopLeft(ack).dy));

    // The message in full, the route by ID only, units with no space.
    expect(_rich('Dave: Testing an antenna'), findsOneWidget);
    expect(find.text('#public'), findsOneWidget);
    // Sent compressed: a pill with the chats' icon, read out by name.
    expect(find.byIcon(Icons.compress), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('SMAZ compressed')), findsWidgets);
    expect(find.text('1 hop'), findsOneWidget);
    expect(find.text('C4'), findsOneWidget);
    expect(find.text('19'), findsOneWidget);
    expect(find.text('-3.0dB'), findsOneWidget);
    expect(find.text('-101dBm'), findsNWidgets(2));
    expect(_rich('04030201'), findsOneWidget);
    expect(find.text('Direct · 0 hops to go'), findsOneWidget);
    expect(find.textContaining('Ridge'), findsNothing);

    final copyButton = find.ancestor(of: copy, matching: find.byType(InkWell));
    expect(
      tester.getSemantics(copyButton),
      isSemantics(
        isButton: true,
        hasExpandedState: true,
        isExpanded: false,
        hasTapAction: true,
      ),
    );

    await tester.tap(copy);
    await tester.pump();
    expect(
      tester.getSemantics(copyButton),
      isSemantics(
        isButton: true,
        hasExpandedState: true,
        isExpanded: true,
        hasTapAction: true,
      ),
    );
    // The message first, then the details, hops by ID ending with You.
    expect(_rich('Dave: Testing an antenna'), findsNWidgets(2));
    expect(find.text('A3'), findsOneWidget);
    expect(find.text('19'), findsNWidgets(2));
    expect(find.text('You'), findsOneWidget);
    expect(find.text('Flood · 2 hops · all regions'), findsOneWidget);
    expect(find.text('SNR 4.0dB · RSSI -101dBm'), findsOneWidget);
    expect(find.text('First Heard'), findsOneWidget);
    expect(find.text(_t(41, 2)), findsOneWidget);
    expect(find.text(_hms(41, 2)), findsOneWidget);
    expect(find.text('-3.0dB'), findsNWidgets(2));
    expect(find.text('Sent At'), findsOneWidget);
    expect(find.textContaining(_hms(40, 58)), findsOneWidget);
    expect(find.text('Compression'), findsOneWidget);
    expect(find.text('SMAZ'), findsOneWidget);
    expect(find.text('Open Chat'), findsOneWidget);
    expect(find.text('View Path'), findsOneWidget);
    expect(find.textContaining('Ridge'), findsNothing);
    expect(find.byIcon(Icons.expand_less), findsOneWidget);

    await tester.tap(find.byTooltip('Copy Path'));
    await tester.pump();
    expect(copied, 'A3,19');
    expect(find.text('Path copied'), findsOneWidget);

    // The folded bytes: size and airtime, then every field.
    final bytes = find.text('Bytes');
    expect(find.text('9B'), findsOneWidget);
    expect(
      tester.getSemantics(
        find.ancestor(of: bytes, matching: find.byType(InkWell)),
      ),
      isSemantics(
        isButton: true,
        hasExpandedState: true,
        isExpanded: false,
        hasTapAction: true,
        label: 'Bytes, 9 bytes',
      ),
    );
    await tester.tap(bytes);
    await tester.pump();
    expect(_rich('Header  15'), findsOneWidget);
    expect(find.text('Flood · Channel Message · v1'), findsOneWidget);
    expect(_rich('Path Length  02'), findsOneWidget);
    expect(find.text('2 x 1 byte'), findsOneWidget);
    expect(find.text('A3 › 19'), findsOneWidget);
    expect(find.text('#public'), findsNWidgets(3));
    expect(find.text('2 bytes · decrypted · SMAZ compressed'), findsOneWidget);
    await tester.tap(find.text('Copy All'));
    await tester.pump();
    expect(copied, '1502A3198B01020304');
    expect(find.text('Packet bytes copied'), findsOneWidget);

    // A tap on the details closes the card too.
    await tester.tap(find.text('First Heard'));
    await tester.pump();
    expect(find.text('First Heard'), findsNothing);
    expect(find.text('Bytes'), findsNothing);
    semantics.dispose();
  });

  testWidgets('the Duplicates tile and the type legend filter the list', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(_app(_FakeRadio(), _Log(_kept)));
    await tester.pump();

    await tester.tap(find.text('DUPLICATES'));
    await tester.pump();
    expect(find.text('PACKETS (2 OF 3)'), findsOneWidget);
    expect(find.text('#2 · +4s'), findsOneWidget);
    expect(find.text(_t(40, 59)), findsNothing);
    expect(
      tester.getSemantics(
        find.ancestor(
          of: find.text('DUPLICATES'),
          matching: find.byType(InkWell),
        ),
      ),
      isSemantics(
        isButton: true,
        isSelected: true,
        hasSelectedState: true,
        hint: 'Show only packets heard more than once',
      ),
    );

    // The clear button shows every packet again.
    await tester.tap(find.text('Clear Filter'));
    await tester.pump();
    expect(find.text('PACKETS (3)'), findsOneWidget);
    expect(find.text('Clear Filter'), findsNothing);
    expect(find.text(_t(40, 59)), findsOneWidget);

    final legendAck = find.bySemanticsLabel('ACK, 1 packet');
    expect(legendAck, findsOneWidget);
    await tester.tap(legendAck);
    await tester.pump();
    expect(find.text('PACKETS (1 OF 3)'), findsOneWidget);
    expect(find.text('Channel Message'), findsNothing);
    expect(find.text(_t(40, 59)), findsOneWidget);
    // A second tap on the same type clears it.
    await tester.tap(legendAck);
    await tester.pump();
    expect(find.text('PACKETS (3)'), findsOneWidget);
    expect(find.text('Channel Message'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('the picked type is underlined in the text colour, any theme', (
    tester,
  ) async {
    for (final theme in [MeshTheme.light(), MeshTheme.dark()]) {
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(_app(_FakeRadio(), _Log(_kept), theme: theme));
      await tester.pump();
      await tester.tap(find.bySemanticsLabel('ACK, 1 packet'));
      await tester.pump();
      TextStyle style(String code) => tester
          .renderObject<RenderParagraph>(
            find.descendant(
              of: find.bySemanticsLabel(RegExp('^.*, \\d+ packets?\$')),
              matching: find.text(code),
            ),
          )
          .text
          .style!;
      final ack = style('ACK');
      expect(ack.decoration, TextDecoration.underline);
      expect(ack.decorationColor, ack.color);
      expect(ack.decorationColor, theme.colorScheme.onSurface);
      expect(style('GRP').decoration, isNot(TextDecoration.underline));
    }
  });

  testWidgets('the copy mark ends line 3; a later copy is one line', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(_app(_FakeRadio(), _Log(_kept)));
    await tester.pump();

    // Line 1 is the time, the type and the SNR; the mark sits on line 3,
    // beside the RSSI, just before the chevron.
    final card = find
        .ancestor(of: find.text(_t(41, 2)), matching: find.byType(Material))
        .first;
    Rect rect(Finder f) =>
        tester.getRect(find.descendant(of: card, matching: f));
    final mark = rect(find.text('1/2'));
    final time = rect(find.text(_t(41, 2)));
    final snr = rect(find.text('-3.0dB'));
    final rssi = rect(find.text('-101dBm'));
    final chevron = rect(find.byIcon(Icons.expand_more));
    expect(mark.top, greaterThan(time.bottom + 20));
    expect(snr.center.dy, closeTo(time.center.dy, 2));
    expect(mark.center.dy, closeTo(rssi.center.dy, 2));
    expect(mark.right, lessThanOrEqualTo(chevron.left));
    expect(chevron.left - mark.right, lessThan(12));

    // The later copy: number, delay, via and its ID, then the signal, all on
    // one line; screen readers hear "Duplicate 2".
    final label = find.text('#2 · +4s');
    expect(tester.widget<Text>(label).semanticsLabel, 'Duplicate 2 · +4s');
    expect(
      find.bySemanticsLabel(RegExp('^Duplicate 2 · \\+4s')),
      findsOneWidget,
    );
    final row = find.ancestor(of: label, matching: find.byType(InkWell));
    expect(tester.getSize(row).height, 48);
    final line = tester.getCenter(label).dy;
    for (final part in [find.text('via'), find.text('4.0dB')]) {
      expect(
        tester.getCenter(find.descendant(of: row, matching: part)).dy,
        closeTo(line, 2),
      );
    }
    semantics.dispose();
  });

  testWidgets('a group whose first copy is gone keeps its real numbers', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(
            41,
            2,
            type: payloadTypeGRPTXT,
            path: [0xC4],
            payload: _channelPayload,
            copy: 2,
          ),
          _entry(
            41,
            3,
            type: payloadTypeGRPTXT,
            path: [0xA3],
            payload: _channelPayload,
            copy: 3,
          ),
        ]),
      ),
    );
    await tester.pump();
    expect(find.text('2/3'), findsOneWidget);
    expect(find.text('#3 · +1s'), findsOneWidget);
    // 2 later copies: the kept one numbered 2 and the one on top.
    expect(find.text('2 100% of 2'), findsOneWidget);
    await tester.tap(find.text('#3 · +1s'));
    await tester.pump();
    expect(find.text('First Heard'), findsNothing);
  });

  testWidgets('every packet type reads as the design says, with marks', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final key = List<int>.generate(32, (i) => 0x77 + i);
    List<int> le32(int v) => [v & 0xFF, v >> 8 & 0xFF, v >> 16 & 0xFF, v >> 24];
    final kept = [
      // Yours: a channel message sent under your name, heard back.
      _entry(
        30,
        1,
        type: payloadTypeGRPTXT,
        path: [0xA3],
        payload: [0x8B, 2, 1],
      ),
      _entry(30, 2, type: payloadTypeGRPTXT, payload: [0x9C, 1, 2, 3, 4]),
      _entry(30, 3, type: payloadTypeGRPDATA, payload: [0x8B, 1, 2, 3]),
      _entry(
        30,
        4,
        type: payloadTypeADVERT,
        path: [0xE1],
        payload: [
          ...key,
          ...le32(1000),
          ...List<int>.filled(64, 0),
          0x80 | advTypeChat,
          ...'Pedro'.codeUnits,
        ],
      ),
      _entry(
        30,
        5,
        type: payloadTypeTXTMSG,
        route: 2,
        path: [0xE1, 0x7C],
        payload: [0x2B, 0x4F, 0, 0, 1, 2],
      ),
      _entry(
        30,
        6,
        type: payloadTypeREQ,
        route: 2,
        payload: [0x4F, 0x91, 0, 0],
      ),
      _entry(
        30,
        7,
        type: payloadTypeMULTIPART,
        route: 2,
        path: [0xA3],
        payload: [0x13, 1, 2, 3, 4],
      ),
      _entry(
        30,
        8,
        type: payloadTypeTRACE,
        route: 2,
        path: [34, 24],
        payload: [...le32(_ownTraceTag), 0, 0, 0, 0, 0, 0xA3, 0x19, 0xB2],
      ),
      _entry(
        30,
        9,
        type: payloadTypeCONTROL,
        route: 2,
        payload: [0x80, 1 << advTypeRepeater, ...le32(_ownScanTag), 0, 0, 0, 0],
      ),
      _entry(
        30,
        10,
        type: payloadTypeCONTROL,
        route: 2,
        payload: [
          0x90 | advTypeRepeater,
          -10 & 0xFF,
          ...le32(_ownScanTag),
          0x7C,
          0x11,
          0xA0,
          0xF3,
          1,
          2,
          3,
          4,
        ],
      ),
      _entry(
        30,
        11,
        type: payloadTypeRawCustom,
        payload: List.filled(10, 0xAB),
      ),
      _entry(30, 12, type: 12, path: [0xE1], payload: [1, 2, 3]),
      // Shorter than its path: kept as unreadable.
      _entry(30, 13, type: payloadTypeACK, pathLenRaw: 5, payload: [1]),
      _entry(
        30,
        14,
        type: payloadTypeGRPTXT,
        route: 0,
        transport: [0x41, 0x9C, 0, 0],
        path: [0x5E, 0x10, 0xA3, 0x7F],
        pathLenRaw: 0x40 | 2,
        payload: _channelPayload,
      ),
      _entry(
        30,
        15,
        type: payloadTypeGRPTXT,
        route: 0,
        transport: [0x42, 0x9C, 0, 0],
        path: List<int>.generate(63, (i) => i),
        payload: [0x9C, 1, 2],
      ),
    ];
    await tester.pumpWidget(_app(_FakeRadio(), _Log(kept)));
    await tester.pump();
    // The signature check runs once, then marks the advert.
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();

    expect(find.text('Yours'), findsNWidgets(4));
    expect(_rich('Me: Testing an antenna'), findsOneWidget);
    expect(_rich('Channel 9C · 2B'), findsOneWidget);
    expect(_rich('#public · Picture from 4F50 · part 3 of 8'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(find.text('Bad Signature'), findsOneWidget);
    // New and Bad Signature pills, then the advert's own name.
    expect(find.text('$_pill${_pill}Chat 7778797A (Pedro)'), findsOneWidget);
    expect(_rich('You, 2B · '), findsOneWidget);
    expect(find.text('E1'), findsNWidgets(3));
    expect(find.text('7C'), findsOneWidget);
    expect(_rich('91, You'), findsOneWidget);
    expect(_rich('ACK 04030201 · 1 more part'), findsOneWidget);
    expect(
      _rich('A3 SNR 8.5 dB, 19 SNR 6.0 dB, B2 · 2 of 3 hops'),
      findsOneWidget,
    );
    expect(_rich('Discover Request · Repeater · tag 1F2E3D4C'), findsOneWidget);
    expect(find.text('Your Scan'), findsOneWidget);
    // An unknown node: no name.
    expect(
      find.text(
        '${_pill}Discover Answer · Repeater 7C11A0F3 · heard you at -2.5dB',
      ),
      findsOneWidget,
    );
    expect(_rich('AB AB AB AB AB AB AB AB … · 10B'), findsOneWidget);
    expect(find.text('Type 12'), findsOneWidget);
    expect(_rich('01 02 03 · 3B'), findsOneWidget);
    expect(find.text('Unreadable'), findsOneWidget);
    expect(_rich('0D 05 01 · 3B'), findsOneWidget);
    // A saved region by name, an unknown one by its code; long paths as
    // first and last ID.
    expect(find.text('lisboa'), findsOneWidget);
    expect(find.text('5E10'), findsOneWidget);
    expect(find.text('A37F'), findsOneWidget);
    expect(find.text('Unknown region'), findsOneWidget);
    expect(find.text('9C42'), findsNothing);
    expect(find.text('Direct · 2 hops to go'), findsOneWidget);
    // A trace past 2 of its 3 hops.
    expect(find.text('Direct · 1 hop to go'), findsNWidgets(2));
    expect(find.text('63 hops'), findsOneWidget);
    expect(find.text('00'), findsOneWidget);
    expect(find.text('3E'), findsOneWidget);
    expect(find.text('…'), findsOneWidget);
    expect(find.textContaining('Ridge'), findsNothing);

    // Open: the whole long path, every ID in order, then You.
    await tester.tap(find.text('63 hops'));
    await tester.pump();
    expect(find.text('3E'), findsNWidgets(2));
    expect(find.text('1F'), findsOneWidget);
    expect(find.text('You'), findsWidgets);
  });

  testWidgets('every type opens without overflow at 2x text on 320 dp', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final key = List<int>.generate(32, (i) => 0x19 + i);
    final types = [
      _entry(
        41,
        1,
        type: payloadTypeTXTMSG,
        route: 2,
        payload: [0x4F, 0x19, 0, 0],
      ),
      _entry(
        41,
        2,
        type: payloadTypeANONREQ,
        payload: [0x19, ..._selfKey, 0, 0],
      ),
      _entry(
        41,
        3,
        type: payloadTypeMULTIPART,
        route: 2,
        payload: [0x03, 1, 2, 3, 4],
      ),
      _entry(
        41,
        4,
        type: payloadTypeTRACE,
        route: 2,
        path: [34, 24],
        payload: [1, 2, 3, 4, 5, 6, 7, 8, 0, 0xA3, 0x19, 0xB2],
      ),
      _entry(
        41,
        5,
        type: payloadTypeADVERT,
        payload: [
          ...key,
          0x10,
          0x27,
          0,
          0,
          ...List<int>.filled(64, 0),
          0x80 | advTypeChat,
          ...'A very long node name here'.codeUnits,
        ],
      ),
      _entry(41, 6, type: payloadTypeGRPDATA, path: [0x19], payload: [1, 2, 3]),
      _entry(
        41,
        7,
        type: payloadTypeGRPTXT,
        route: 0,
        transport: [0x41, 0x9C, 0, 0],
        path: [0x5E, 0x10, 0xA2, 0xA3, 0x7F, 0x01, 0x11, 0x22, 0x33],
        pathLenRaw: 0x80 | 3,
        payload: _channelPayload,
      ),
      _entry(41, 8, type: payloadTypeACK, pathLenRaw: 5, payload: [1]),
      _entry(
        41,
        9,
        type: payloadTypeCONTROL,
        route: 2,
        payload: [
          0x90 | advTypeRepeater,
          8,
          1,
          2,
          3,
          4,
          0x7C,
          0x11,
          0xA0,
          0xF3,
        ],
      ),
    ];
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(_app(_FakeRadio(), _Log(types)));
    await tester.pump();
    // Open each card and its bytes, newest first.
    for (var second = 9; second >= 1; second--) {
      final time = find.text(_t(41, second));
      await _show(tester, time);
      await tester.tap(time);
      await tester.pump();
      final bytes = find.text('Bytes');
      await _show(tester, bytes);
      await tester.tap(bytes);
      await tester.pump();
      await _show(tester, find.text('Copy All'));
      expect(tester.takeException(), isNull, reason: '$second');
      // Close it again so only one card is open.
      await _show(tester, time);
      await tester.tap(time);
      await tester.pump();
    }
    expect(find.textContaining('Ridge'), findsNothing);
  });

  testWidgets('while connected, only this link\'s packets, whatever the clock', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(41, 1, type: payloadTypeACK, route: 2, payload: [1, 2, 3, 4]),
          // Logged later on this link, with the clock set back an hour.
          _entry(
            41,
            2,
            type: payloadTypeACK,
            route: 2,
            payload: [5, 6, 7, 8],
            link: 3,
            at: DateTime(2026, 12, 10, 11, 41, 2),
          ),
        ], current: 3),
      ),
    );
    await tester.pump();
    expect(find.text(_t(41, 1)), findsNothing);
    expect(
      find.text(
        'Dec 10 ${DateFormat.jms('en').format(DateTime(2026, 12, 10, 11, 41, 2))}',
      ),
      findsOneWidget,
    );
    expect(find.text('PACKETS (1)'), findsOneWidget);
  });

  testWidgets('offline shows everything kept under the banner', (tester) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(_FakeRadio(connected: false), _Log(_kept, current: 3)),
    );
    await tester.pump();
    expect(find.text('PACKETS (3)'), findsOneWidget);
    expect(_rich('3 in 1 min'), findsOneWidget);
    expect(find.text(_t(40, 59)), findsOneWidget);
    expect(find.byIcon(Icons.link_off), findsOneWidget);
  });

  testWidgets('the rate counts each link from first to last packet', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    List<BleRawLogRxEntry> packets(int link, int start, int minutes) => [
      for (var m = 0; m <= minutes; m++)
        _entry(
          start + m,
          0,
          type: payloadTypeACK,
          route: 2,
          payload: [link, start, m, 0],
          link: link,
        ),
    ];
    // 2 min on link 1 (3 packets), 1 min on link 2 (2 packets); the 28 min
    // between the links don't count.
    await tester.pumpWidget(
      _app(
        _FakeRadio(connected: false),
        _Log([...packets(1, 0, 2), ...packets(2, 30, 1)]),
      ),
    );
    await tester.pump();
    expect(_rich('5 in 3 min'), findsOneWidget);
    expect(_rich('1.7 avg'), findsOneWidget);
  });

  testWidgets('from an hour up, the time reads in hours', (tester) async {
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(0, 0, type: payloadTypeACK, route: 2, payload: [1, 2, 3, 4]),
          _entry(
            28,
            0,
            type: payloadTypeACK,
            route: 2,
            payload: [5, 6, 7, 8],
            at: DateTime(2026, 12, 10, 14, 28),
          ),
        ]),
      ),
    );
    await tester.pump();
    expect(_rich('2 in 2h 28m'), findsOneWidget);
  });

  testWidgets('reads each packet once, and rebuilds for new packets only', (
    tester,
  ) async {
    final radio = _FakeRadio();
    final kept = [
      _entry(41, 1, type: payloadTypeGRPTXT, payload: _channelPayload),
    ];
    final log = _Log(kept);
    await tester.pumpWidget(_app(radio, log));
    await tester.pump();
    expect(radio.channelReads, 1);
    final contactReads = radio.contactReads;

    // Opening a card or another frame reads and groups nothing again.
    await tester.tap(find.text(_t(41, 1)));
    await tester.pump();
    log.otherFrame();
    await tester.pump();
    expect(radio.channelReads, 1);
    expect(radio.contactReads, contactReads);
    // Closed again, so new packets show at once.
    await tester.tap(find.text(_t(41, 1)));
    await tester.pump();

    kept.add(
      _entry(41, 2, type: payloadTypeGRPTXT, payload: [0x8B, 2, 3, 4, 5]),
    );
    log.otherFrame();
    await tester.pump();
    expect(find.text(_t(41, 2)), findsOneWidget);
    expect(radio.channelReads, 2);
    expect(radio.contactReads, contactReads + 1);

    // New channel keys: every packet is read again.
    radio.channelList = [
      Channel(index: 1, name: '#hike', psk: Uint8List(16)..[0] = 1),
    ];
    radio.notifyListeners();
    await tester.pump(const Duration(seconds: 1));
    expect(radio.channelReads, 4);

    // A new contact changes marks only: nothing is read again.
    radio.saved = [
      Contact(
        publicKey: Uint8List.fromList(List<int>.filled(32, 0x33)),
        name: 'New',
        type: advTypeChat,
        pathLength: 0,
        path: Uint8List(0),
        lastSeen: DateTime(2026, 12, 10),
      ),
    ];
    radio.notifyListeners();
    await tester.pump(const Duration(seconds: 1));
    expect(radio.channelReads, 4);
    expect(radio.contactReads, contactReads + 3);
  });

  testWidgets('a region flood is read again once the radio\'s scope arrives', (
    tester,
  ) async {
    final radio = _FakeRadio();
    await tester.pumpWidget(
      _app(
        radio,
        _Log([
          _entry(
            30,
            1,
            type: payloadTypeGRPTXT,
            route: 0,
            transport: [0x43, 0, 0, 0],
            payload: [0x9C, 1, 2],
          ),
        ]),
      ),
    );
    await tester.pump();
    expect(find.text('Unknown region'), findsOneWidget);
    radio.scope = 'porto';
    radio.notifyListeners();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('porto'), findsOneWidget);
    expect(find.text('Unknown region'), findsNothing);

    // Open: the region named in the route, the fallback never as a name.
    await tester.tap(find.text(_t(30, 1)));
    await tester.pump();
    expect(find.text('Flood · 0 hops · region porto'), findsOneWidget);
  });

  testWidgets('packets that firmware drops show as unreadable, no crash', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final trace = [1, 0, 0, 0, 0, 0, 0, 0, 0, 0xA3];
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          // Path length 0xFF, reserved mode 3, and 65 bytes of path.
          _entry(30, 1, type: payloadTypeACK, pathLenRaw: 0xFF, payload: [1]),
          _entry(
            30,
            2,
            type: payloadTypeACK,
            pathLenRaw: 0xC1,
            payload: [1, 2],
          ),
          _entry(
            30,
            3,
            type: payloadTypeACK,
            pathLenRaw: 0x40 | 33,
            path: List.filled(66, 1),
            payload: [1],
          ),
          // A trace sent as a flood: its path holds SNRs, so no hop IDs.
          _entry(30, 4, type: payloadTypeTRACE, path: [8], payload: trace),
          _entry(30, 5, type: payloadTypeTRACE, path: [9], payload: trace),
        ]),
      ),
    );
    await tester.pump();
    expect(find.text('Unreadable'), findsNWidgets(3));
    expect(find.text('#2 · +1s'), findsOneWidget);
    expect(find.text('1 hop'), findsNWidgets(2));
    await tester.tap(find.text('#2 · +1s'));
    await tester.pump();
    expect(find.text('First Heard'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('regions: unknown, sent to nowhere', (tester) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(
            30,
            1,
            type: payloadTypeADVERT,
            route: 3,
            transport: [0, 0, 0, 0],
            payload: [1],
          ),
          _entry(
            30,
            2,
            type: payloadTypeGRPTXT,
            route: 0,
            transport: [0x42, 0x9C, 1, 0],
            payload: [0x9C, 1, 2],
          ),
        ]),
      ),
    );
    await tester.pump();
    expect(find.text('Not passed on'), findsOneWidget);
    expect(find.text('Unknown region'), findsOneWidget);
    // The card's screen reader label too.
    final card = tester.getSemantics(
      find.ancestor(of: find.text(_t(30, 2)), matching: find.byType(InkWell)),
    );
    expect(card.label, contains('\nUnknown region\n'));
    expect(card.label, isNot(contains('region Unknown')));

    // Open: no "region Unknown region".
    await tester.tap(find.text(_t(30, 2)));
    await tester.pump();
    expect(find.text('Flood · 0 hops · Unknown region'), findsOneWidget);
    await tester.tap(find.text(_t(30, 1)));
    await tester.pump();
    expect(find.text('Direct · 0 hops · Not passed on'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('a 1-byte hash another known node shares is not "You"', (
    tester,
  ) async {
    final twin = Contact(
      publicKey: Uint8List.fromList([0x4F, ...List<int>.filled(31, 9)]),
      name: 'Twin',
      type: advTypeChat,
      pathLength: 0,
      path: Uint8List(0),
      lastSeen: DateTime(2026, 12, 10),
    );
    final dm = _entry(
      30,
      1,
      type: payloadTypeTXTMSG,
      route: 2,
      payload: [0x2B, 0x4F, 0, 0, 1, 2],
    );
    await tester.pumpWidget(_app(_FakeRadio(others: [twin]), _Log([dm])));
    await tester.pump();
    expect(_rich('4F, 2B'), findsOneWidget);
    expect(find.text('Yours'), findsNothing);
  });

  testWidgets('own ACK, Open Contact, and View Path by ID only', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final pushed = <Route<dynamic>>[];
    final observer = _Observer(pushed.add);
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(30, 1, type: payloadTypeACK, route: 2, payload: [1, 2, 3, 4]),
          _entry(
            30,
            2,
            type: payloadTypeADVERT,
            path: [0xA3],
            payload: [
              ..._ridge.publicKey,
              ...List<int>.filled(68, 0),
              advTypeRepeater,
            ],
          ),
        ]),
        retry: _OwnAcks(),
        observer: observer,
      ),
    );
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
    expect(_rich('Confirms your message · 04030201'), findsOneWidget);
    // A contact's advert with no name of its own: the contact's isn't used.
    expect(find.text('${_pill}Repeater 19010101'), findsOneWidget);

    await tester.tap(find.text(_t(30, 2)));
    await tester.pump();
    expect(find.text('Name'), findsNothing);
    expect(find.text('Open Contact'), findsOneWidget);
    pushed.clear();
    await tester.tap(find.text('View Path'));
    final route = pushed.single as MaterialPageRoute<dynamic>;
    final map = route.builder(tester.element(find.text('View Path')));
    expect((map as ChannelMessagePathMapScreen).idsOnly, isTrue);
    // Don't build the map: drop the route again.
    route.navigator!.removeRoute(route);
    await tester.pump();
  });

  testWidgets('a packet heard today shows no date', (tester) async {
    final now = DateTime.now();
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(
            0,
            0,
            type: payloadTypeACK,
            route: 2,
            payload: [1, 2, 3, 4],
            at: now,
          ),
        ]),
      ),
    );
    await tester.pump();
    expect(find.text(DateFormat.jms('en').format(now)), findsOneWidget);
  });

  testWidgets('the signal shows the noise floor the packet was heard with', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(
            41,
            1,
            type: payloadTypeACK,
            route: 2,
            payload: [1, 2, 3, 4],
            noise: -112,
          ),
        ]),
      ),
    );
    await tester.pump();
    await tester.tap(find.text(_t(41, 1)));
    await tester.pump();
    expect(
      find.text('SNR 4.0dB · RSSI -101dBm · noise floor -112dBm'),
      findsOneWidget,
    );
  });

  testWidgets('Duplicates rounds its share; Avg Hops counts floods', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(
            30,
            1,
            type: payloadTypeGRPTXT,
            path: [0xA3, 0x19],
            payload: [0x9C, 1, 2],
          ),
          // Its later copy, heard zero-hop.
          _entry(30, 2, type: payloadTypeGRPTXT, payload: [0x9C, 1, 2]),
          _entry(
            30,
            3,
            type: payloadTypeGRPTXT,
            path: [0xC4, 0x19],
            payload: [0x9C, 3, 4],
          ),
          // A direct packet's path is the hops still to go: not counted.
          _entry(
            30,
            4,
            type: payloadTypeTXTMSG,
            route: 2,
            path: [0xE1, 0x7C, 0x22],
            payload: [0x2B, 0x19, 0, 0, 1, 2],
          ),
          _entry(30, 5, type: payloadTypeACK, route: 2, payload: [1, 2, 3, 4]),
          _entry(30, 6, type: payloadTypeACK, route: 2, payload: [5, 6, 7, 8]),
        ]),
      ),
    );
    await tester.pump();
    // 1 of 6 is 16.7%.
    expect(find.text('1 17% of 6'), findsOneWidget);
    // 2, 0 and 2 hops.
    expect(find.text('1.3 max 2'), findsOneWidget);
  });

  testWidgets('Avg Hops shows a dash with no flood packets', (tester) async {
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(30, 1, type: payloadTypeACK, route: 2, payload: [1, 2, 3, 4]),
          _entry(30, 2, type: payloadTypeACK, route: 2, payload: [5, 6, 7, 8]),
          _entry(30, 3, type: payloadTypeACK, route: 2, payload: [9, 1, 2, 3]),
        ]),
      ),
    );
    await tester.pump();
    expect(find.text('AVG HOPS'), findsOneWidget);
    expect(find.text('—'), findsOneWidget);
    expect(find.text('0 0% of 3'), findsOneWidget);
  });

  testWidgets('names a node only where its key is certain', (tester) async {
    tester.view.physicalSize = const Size(400, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Contact node(List<int> start, String name, {int fill = 1}) => Contact(
      publicKey: Uint8List.fromList([
        ...start,
        ...List<int>.filled(32 - start.length, fill),
      ]),
      name: name,
      type: advTypeRepeater,
      pathLength: 0,
      path: Uint8List(0),
      lastSeen: DateTime(2026, 12, 10),
    );
    final hilltop = node([0xAA, 0xBB, 0xCC, 0xDD], 'Hilltop');
    final valley = node([0xD0, 0xD1, 0xD2, 0xD3], 'Valley');
    // The same first 8 bytes.
    final twin = [0xE0, 0xE1, 0xE2, 0xE3, 0xE4, 0xE5, 0xE6, 0xE7];
    final twinA = node(twin, 'Twin A', fill: 2);
    final twinB = node(twin, 'Twin B', fill: 3);
    // Named by its key, as a node added from a scan answer is.
    final placeholder = node([0xF0, 0xF1, 0xF2, 0xF3], 'F0F1F2F3');
    final walker = node([0xB5, 0xB6], 'Walker');
    final radio = _FakeRadio()
      ..saved = [hilltop, placeholder, walker]
      ..discovered = [
        // The contact's name wins.
        node([0xAA, 0xBB, 0xCC, 0xDD], 'Old Hilltop'),
        valley,
        twinA,
        twinB,
        Contact(
          publicKey: _selfKey,
          name: 'My Radio',
          type: advTypeChat,
          pathLength: 0,
          path: Uint8List(0),
          lastSeen: DateTime(2026, 12, 10),
        ),
      ];
    List<int> le32(int v) => [v & 0xFF, v >> 8 & 0xFF, v >> 16 & 0xFF, v >> 24];
    BleRawLogRxEntry answer(
      int second,
      List<int> key, {
      int tag = 0x01020304,
      int type = advTypeRepeater,
    }) => _entry(
      30,
      second,
      type: payloadTypeCONTROL,
      route: 2,
      payload: [0x90 | type, 8, ...le32(tag), ...key],
    );
    final kept = [
      answer(1, hilltop.publicKey, tag: _ownScanTag),
      // 8-byte prefixes: one node, then two.
      answer(2, valley.publicKey.take(8).toList()),
      answer(3, twinA.publicKey.take(8).toList()),
      answer(4, placeholder.publicKey, type: advTypeSensor),
      answer(5, List<int>.filled(32, 0x12)),
      // Anonymous requests carry the whole key: Walker's, then yours.
      _entry(
        30,
        6,
        type: payloadTypeANONREQ,
        route: 2,
        payload: [0x19, ...walker.publicKey, 1, 2],
      ),
      _entry(
        30,
        7,
        type: payloadTypeANONREQ,
        route: 2,
        payload: [0x19, ..._selfKey, 1, 2],
      ),
      // A 1-byte ID matches Ridge alone, yet isn't named.
      _entry(
        30,
        8,
        type: payloadTypeTXTMSG,
        route: 2,
        payload: [0x2B, 0x19, 0, 0, 1, 2],
      ),
      _entry(
        30,
        9,
        type: payloadTypeADVERT,
        payload: [
          ...List<int>.generate(32, (i) => 0x60 + i),
          ...le32(1000),
          ...List<int>.filled(64, 0),
          0x80 | advTypeChat,
          ...'Pedro'.codeUnits,
        ],
      ),
    ];
    await tester.pumpWidget(_app(radio, _Log(kept)));
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();

    expect(
      find.text(
        '${_pill}Discover Answer · Repeater AABBCCDD (Hilltop) · '
        'heard you at 2.0dB',
      ),
      findsOneWidget,
    );
    expect(
      find.text('Discover Answer · Repeater D0D1D2D3 (Valley)'),
      findsOneWidget,
    );
    expect(find.text('Discover Answer · Repeater E0E1E2E3'), findsOneWidget);
    expect(find.text('Discover Answer · Sensor F0F1F2F3'), findsOneWidget);
    expect(find.text('Discover Answer · Repeater 12121212'), findsOneWidget);
    expect(find.text('$_pill${_pill}Chat 60616263 (Pedro)'), findsOneWidget);
    expect(find.textContaining('Old Hilltop'), findsNothing);
    expect(find.textContaining('Ridge'), findsNothing);

    String hex(Iterable<int> bytes) => PathHelper.formatHopHex(bytes.toList());
    // Each card open alone: its Name row, if any, and its Key row.
    final cases = <int, (String?, String?)>{
      1: ('Hilltop', hex(hilltop.publicKey)),
      2: ('Valley', hex(valley.publicKey.take(8))),
      3: (null, hex(twinA.publicKey.take(8))),
      4: (null, hex(placeholder.publicKey)),
      5: (null, hex(List<int>.filled(32, 0x12))),
      6: ('Walker', hex(walker.publicKey)),
      7: (null, hex(_selfKey)),
      8: (null, null),
      9: ('Pedro', hex(List<int>.generate(32, (i) => 0x60 + i))),
    };
    for (final MapEntry(key: second, value: (name, key)) in cases.entries) {
      final card = find.text(_t(30, second));
      await tester.tap(card);
      await tester.pump();
      expect(find.text('Name'), name == null ? findsNothing : findsOneWidget);
      if (name != null) expect(find.text(name), findsOneWidget);
      expect(find.text('Key'), key == null ? findsNothing : findsOneWidget);
      if (key != null) expect(find.text(key), findsOneWidget);
      expect(find.text('My Radio'), findsNothing);
      expect(find.textContaining('Ridge'), findsNothing);
      await tester.tap(card);
      await tester.pump();
    }
  });

  testWidgets('the menu scans for nodes and opens Repeaters Heard', (
    tester,
  ) async {
    final radio = _FakeRadio();
    await tester.pumpWidget(_app(radio, _Log(_kept)));
    await tester.pump();
    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    expect(find.text('Scan for nearby nodes'), findsOneWidget);
    await tester.tap(find.text('Scan for nearby nodes'));
    await tester.pumpAndSettle();
    expect(find.byType(NodeScanSheet), findsOneWidget);
    expect(radio.scans, 1);
    Navigator.pop(tester.element(find.byType(NodeScanSheet)));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Repeaters Heard'));
    await tester.pumpAndSettle();
    expect(find.byType(RepeatersHeardScreen), findsOneWidget);
    expect(radio.scans, 1);
    // Stop its ticker.
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the menu disables the scan offline and on older firmware', (
    tester,
  ) async {
    for (final radio in [
      _FakeRadio(connected: false),
      _FakeRadio()..nodeDiscover = false,
    ]) {
      await tester.pumpWidget(_app(radio, _Log(_kept)));
      await tester.pump();
      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
      final scan = find.ancestor(
        of: find.text('Scan for nearby nodes'),
        matching: find.byType(PopupMenuItem<void>),
      );
      expect(tester.widget<PopupMenuItem<void>>(scan).enabled, isFalse);
      await tester.tap(scan, warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.byType(NodeScanSheet), findsNothing);
      expect(radio.scans, 0);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('a filter that hides every packet says so and stays on', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(30, 1, type: payloadTypeACK, route: 2, payload: [1, 2, 3, 4]),
        ]),
      ),
    );
    await tester.pump();
    expect(find.text('No packets match your filter'), findsNothing);
    await tester.tap(find.text('DUPLICATES'));
    await tester.pump();
    expect(find.text('PACKETS (0 OF 1)'), findsOneWidget);
    expect(find.text('No packets match your filter'), findsOneWidget);
    expect(find.byIcon(Icons.search_off), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Clear Filter')),
      isSemantics(isButton: true, hasTapAction: true, label: 'Clear Filter'),
    );
    await tester.tap(find.text('Clear Filter'));
    await tester.pump();
    expect(find.text('No packets match your filter'), findsNothing);
    expect(find.text(_t(30, 1)), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('under another page nothing is read until it shows again', (
    tester,
  ) async {
    final radio = _FakeRadio();
    final kept = [
      _entry(30, 1, type: payloadTypeACK, route: 2, payload: [1, 2, 3, 4]),
    ];
    final log = _Log(kept);
    await tester.pumpWidget(_app(radio, log));
    await tester.pump();
    final reads = radio.contactReads;
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(
      MaterialPageRoute<void>(
        builder: (_) => const Scaffold(body: Text('On top')),
      ),
    );
    await tester.pumpAndSettle();

    kept.add(
      _entry(30, 2, type: payloadTypeACK, route: 2, payload: [5, 6, 7, 8]),
    );
    log.otherFrame();
    await tester.pump();
    kept.add(
      _entry(30, 3, type: payloadTypeACK, route: 2, payload: [9, 1, 2, 3]),
    );
    log.otherFrame();
    await tester.pump();
    expect(radio.contactReads, reads);

    // Once on top again: one catch-up.
    navigator.pop();
    await tester.pumpAndSettle();
    expect(radio.contactReads, reads + 1);
    expect(find.text(_t(30, 3)), findsOneWidget);

    // Under a dialog it still follows the packets.
    showDialog<void>(
      context: tester.element(find.byType(PacketsHeardScreen)),
      builder: (_) => const AlertDialog(title: Text('Dialog')),
    );
    await tester.pumpAndSettle();
    kept.add(
      _entry(30, 4, type: payloadTypeACK, route: 2, payload: [4, 5, 6, 7]),
    );
    log.otherFrame();
    await tester.pump();
    expect(radio.contactReads, reads + 2);
  });

  testWidgets('offline, the last radio\'s key keeps Yours, You and New', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    List<int> advert(List<int> key) => [
      ...key,
      1,
      0,
      0,
      0,
      ...List<int>.filled(64, 0),
      0x80 | advTypeChat,
      ...'Node'.codeUnits,
    ];
    final kept = [
      // Your advert and channel message heard back, another node's advert,
      // and a direct message from your 1-byte hash.
      _entry(
        30,
        1,
        type: payloadTypeADVERT,
        path: [0x19],
        payload: advert(_selfKey),
      ),
      _entry(
        30,
        2,
        type: payloadTypeADVERT,
        path: [0x19],
        payload: advert(List<int>.filled(32, 0x33)),
      ),
      _entry(
        30,
        3,
        type: payloadTypeGRPTXT,
        path: [0x19],
        payload: [0x8B, 2, 3, 4],
      ),
      _entry(
        30,
        4,
        type: payloadTypeTXTMSG,
        route: 2,
        payload: [0x2B, 0x4F, 0, 0, 1, 2],
      ),
    ];
    await tester.pumpWidget(_app(_FakeRadio(connected: false), _Log(kept)));
    await tester.pump();
    expect(find.text('Yours'), findsNWidgets(3));
    expect(find.text('New'), findsOneWidget);
    expect(_rich('You, 2B · '), findsOneWidget);

    // No radio known at all: nothing is yours, and nothing is new.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      _app(_FakeRadio(connected: false)..remembered = false, _Log(kept)),
    );
    await tester.pump();
    expect(find.text('Yours'), findsNothing);
    expect(find.text('New'), findsNothing);
    expect(_rich('You, '), findsNothing);
  });

  testWidgets('an unreadable packet heard twice is not a duplicate', (
    tester,
  ) async {
    // Payload version 2: the service still counts it as copy 2.
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(
            30,
            1,
            type: payloadTypeACK,
            route: 0x40 | 2,
            payload: [1, 2, 3, 4],
            copy: 2,
          ),
        ]),
      ),
    );
    await tester.pump();
    expect(find.text('Unreadable'), findsOneWidget);
    expect(find.text('2/2'), findsNothing);
    expect(find.text('0 0% of 1'), findsOneWidget);
  });

  testWidgets('an advert too short for its signature is not Bad Signature', (
    tester,
  ) async {
    List<int> advert(int length) => [
      ...List<int>.filled(32, 0x33),
      1,
      0,
      0,
      0,
      ...List<int>.filled(length - 36, 0),
    ];
    await tester.pumpWidget(
      _app(
        _FakeRadio(),
        _Log([
          _entry(30, 1, type: payloadTypeADVERT, payload: advert(99)),
          // From 100 bytes firmware checks it.
          _entry(30, 2, type: payloadTypeADVERT, payload: advert(100)),
        ]),
      ),
    );
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
    expect(find.text('Bad Signature'), findsOneWidget);
    expect(
      find.descendant(
        of: find
            .ancestor(of: find.text(_t(30, 1)), matching: find.byType(Material))
            .first,
        matching: find.text('Bad Signature'),
      ),
      findsNothing,
    );
  });

  testWidgets('field colours are readable on the dump and on the table', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final theme in [MeshTheme.light(), MeshTheme.dark()]) {
      final scheme = theme.colorScheme;
      await tester.pumpWidget(
        _app(
          _FakeRadio(),
          _Log([
            // Every colour: header, codes, path, channel hash, MAC.
            _entry(
              30,
              1,
              type: payloadTypeGRPTXT,
              route: 0,
              transport: [0x41, 0x9C, 0, 0],
              path: [0x5E],
              payload: [0x9C, 1, 2, 3, 4],
            ),
          ]),
          theme: theme,
        ),
      );
      await tester.pump();
      await tester.tap(find.text(_t(30, 1)));
      await tester.pump();
      await tester.tap(find.text('Bytes'));
      await tester.pump();
      for (final background in [scheme.surface, scheme.surfaceContainerLow]) {
        final on = find.byWidgetPredicate(
          (w) =>
              w is Container &&
              w.decoration is BoxDecoration &&
              (w.decoration! as BoxDecoration).color == background,
        );
        expect(on, findsOneWidget);
        final colors = <Color>{};
        for (final text in tester.widgetList<RichText>(
          find.descendant(of: on, matching: find.byType(RichText)),
        )) {
          text.text.visitChildren((span) {
            if (span.style?.color case final color?) colors.add(color);
            return true;
          });
        }
        expect(colors.length, greaterThan(3));
        for (final color in colors) {
          expect(
            meshContrastRatio(color, background),
            greaterThanOrEqualTo(4.5),
            reason: '$color on $background',
          );
        }
      }
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('the Bytes chevron lines up with the card\'s', (tester) async {
    tester.view.physicalSize = const Size(360, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final radio = _FakeRadio()
      ..sf = 10
      ..bwHz = 250000
      ..cr = 5;
    await tester.pumpWidget(
      _app(
        radio,
        _Log([
          _entry(
            30,
            1,
            type: payloadTypeGRPTXT,
            path: [0x19],
            payload: [0x9C, ...List<int>.filled(51, 1)],
          ),
        ]),
      ),
    );
    await tester.pump();
    await tester.tap(find.text(_t(30, 1)));
    await tester.pump();
    expect(find.textContaining('55B · '), findsOneWidget);
    expect(
      tester.getRect(find.byIcon(Icons.expand_more)).right,
      tester.getRect(find.byIcon(Icons.expand_less)).right,
    );
  });

  testWidgets('with no card open, new packets show at once', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kept = [
      for (var i = 0; i < 30; i++)
        _entry(20, i, type: payloadTypeACK, route: 2, payload: [i, 1, 2, 3]),
    ];
    final log = _Log(kept);
    await tester.pumpWidget(_app(_FakeRadio(), log));
    await tester.pump();
    // Scrolled down too.
    await _show(tester, find.text(_t(20, 5)));
    kept.add(
      _entry(21, 0, type: payloadTypeACK, route: 2, payload: [9, 9, 9, 9]),
    );
    log.otherFrame();
    await tester.pump();
    expect(find.text('PACKETS (31)', skipOffstage: false), findsOneWidget);
    expect(find.byType(ActionChip, skipOffstage: false), findsNothing);
    await tester.scrollUntilVisible(
      find.text(_t(21, 0)),
      -100,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(_t(21, 0)), findsOneWidget);
  });

  testWidgets('while a card is open, new packets wait under a chip', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final semantics = tester.ensureSemantics();
    final kept = [..._kept];
    final log = _Log(kept);
    await tester.pumpWidget(_app(_FakeRadio(), log));
    await tester.pump();
    final ackLegend = find.bySemanticsLabel('ACK, 1 packet');
    final chip = find.byType(ActionChip);
    // Two ACKs and a third copy of the channel message.
    void arrive() {
      kept.addAll([
        _entry(42, 1, type: payloadTypeACK, route: 2, payload: [5, 6, 7, 8]),
        _entry(
          42,
          2,
          type: payloadTypeGRPTXT,
          path: [0x7F],
          payload: _channelPayload,
          copy: 3,
        ),
        _entry(42, 3, type: payloadTypeACK, route: 2, payload: [9, 1, 2, 3]),
      ]);
      log.otherFrame();
    }

    await tester.tap(find.text(_t(40, 59)));
    await tester.pump();
    arrive();
    await tester.pump();
    // The list, the tiles and the type bar stay as they were.
    expect(find.text(_t(42, 1)), findsNothing);
    expect(find.textContaining('#3 · '), findsNothing);
    expect(find.text('PACKETS (3)'), findsOneWidget);
    expect(ackLegend, findsOneWidget);
    expect(find.text('3 new'), findsOneWidget);
    expect(
      tester.getSemantics(chip),
      isSemantics(
        label: 'Show 3 new packets',
        isButton: true,
        hasTapAction: true,
      ),
    );
    expect(tester.getSize(chip).height, greaterThanOrEqualTo(48));
    // Opening its Bytes keeps them waiting.
    await tester.tap(find.text('Bytes'));
    await tester.pump();
    expect(find.text('3 new'), findsOneWidget);
    expect(find.text(_t(42, 1)), findsNothing);

    // The chip shows them; the card stays open.
    await tester.tap(chip);
    await tester.pump();
    expect(chip, findsNothing);
    expect(find.text(_t(42, 1)), findsOneWidget);
    expect(find.text(_t(42, 3)), findsOneWidget);
    expect(find.textContaining('#3 · '), findsOneWidget);
    expect(find.text('PACKETS (6)'), findsOneWidget);
    expect(find.bySemanticsLabel('ACK, 3 packets'), findsOneWidget);
    expect(find.byIcon(Icons.expand_less), findsWidgets);

    // From then on the list stays live, card open or not.
    kept.add(
      _entry(43, 0, type: payloadTypeACK, route: 2, payload: [4, 4, 4, 4]),
    );
    log.otherFrame();
    await tester.pump();
    expect(chip, findsNothing);
    expect(find.text(_t(43, 0)), findsOneWidget);
    expect(find.text('PACKETS (7)'), findsOneWidget);

    // Until a card is opened again: the next ones wait, until it closes.
    await tester.tap(find.text(_t(42, 1)));
    await tester.pump();
    kept.add(
      _entry(44, 0, type: payloadTypeACK, route: 2, payload: [3, 3, 3, 3]),
    );
    log.otherFrame();
    await tester.pump();
    expect(find.text('1 new'), findsOneWidget);
    expect(find.text(_t(44, 0)), findsNothing);
    // The first card is still open.
    await tester.tap(find.text(_t(42, 1)));
    await tester.pump();
    kept.add(
      _entry(45, 0, type: payloadTypeACK, route: 2, payload: [2, 2, 2, 2]),
    );
    log.otherFrame();
    await tester.pump();
    expect(find.text('2 new'), findsOneWidget);
    await tester.tap(find.text(_t(40, 59)));
    await tester.pump();
    expect(chip, findsNothing);
    expect(find.text(_t(44, 0)), findsOneWidget);
    expect(find.text(_t(45, 0)), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('the new packets chip floats over a scrolled list', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kept = [
      for (var i = 0; i < 30; i++)
        _entry(20, i, type: payloadTypeACK, route: 2, payload: [i, 1, 2, 3]),
    ];
    final log = _Log(kept);
    await tester.pumpWidget(_app(_FakeRadio(), log));
    await tester.pump();
    // Scrolled well down, with a card open there.
    await _show(tester, find.text(_t(20, 5)));
    await tester.tap(find.text(_t(20, 5)));
    await tester.pump();
    final list = tester.state<ScrollableState>(find.byType(Scrollable).first);
    final scrolled = list.position.pixels;
    expect(scrolled, greaterThan(500));
    kept.add(
      _entry(21, 0, type: payloadTypeACK, route: 2, payload: [9, 9, 9, 9]),
    );
    log.otherFrame();
    await tester.pump();

    // At the top of the list's viewport, over the cards, which don't move.
    final chip = find.byType(ActionChip);
    expect(chip, findsOneWidget);
    expect(list.position.pixels, scrolled);
    final listTop = tester.getTopLeft(find.byType(CustomScrollView)).dy;
    final chipRect = tester.getRect(chip);
    expect(chipRect.top - listTop, inInclusiveRange(0, 16));
    expect(chipRect.center.dx, 200);
    expect(
      find.descendant(of: chip, matching: find.byIcon(Icons.arrow_upward)),
      findsOneWidget,
    );
    expect(tester.getSize(find.byIcon(Icons.arrow_upward)).width, 18);
    // Drawn over the list, with a shadow.
    expect(tester.widget<ActionChip>(chip).elevation, greaterThan(0));

    // A tap scrolls to the top first, with the list as it was, so nothing
    // jumps; then it shows them, and the card stays open.
    await tester.tap(chip);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(list.position.pixels, inExclusiveRange(0, scrolled));
    expect(find.text(_t(21, 0), skipOffstage: false), findsNothing);
    expect(find.text('PACKETS (30)', skipOffstage: false), findsOneWidget);
    await tester.pumpAndSettle();
    expect(list.position.pixels, 0);
    expect(find.text('PACKETS (31)'), findsOneWidget);
    expect(chip, findsNothing);
    expect(find.text(_t(21, 0)), findsOneWidget);
    await _show(tester, find.text(_t(20, 5)));
    expect(find.byIcon(Icons.expand_less), findsOneWidget);
  });

  testWidgets('a cleared log or a new link shows at once, card open or not', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kept = [..._kept];
    final log = _Log(kept);
    await tester.pumpWidget(_app(_FakeRadio(), log));
    await tester.pump();
    await tester.tap(find.text(_t(40, 59)));
    await tester.pump();
    // A new link: its packet shows, not a chip over the old link's list.
    log.current = 1;
    kept.add(
      _entry(
        42,
        1,
        type: payloadTypeACK,
        route: 2,
        payload: [5, 6, 7, 8],
        link: 1,
      ),
    );
    log.otherFrame();
    await tester.pump();
    expect(find.byType(ActionChip), findsNothing);
    expect(find.text('PACKETS (1)'), findsOneWidget);
    expect(find.text(_t(42, 1)), findsOneWidget);
    // Open it, then clear the log: the list empties at once.
    await tester.tap(find.text(_t(42, 1)));
    await tester.pump();
    kept.clear();
    log.otherFrame();
    await tester.pump();
    expect(find.text(_t(42, 1)), findsNothing);
    expect(find.byType(ActionChip), findsNothing);
  });

  testWidgets('the chip counts only what the filter shows', (tester) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final semantics = tester.ensureSemantics();
    final kept = [..._kept];
    final log = _Log(kept);
    await tester.pumpWidget(_app(_FakeRadio(), log));
    await tester.pump();
    // Only ACKs, with one open.
    await tester.tap(find.bySemanticsLabel('ACK, 1 packet'));
    await tester.pump();
    await tester.tap(find.text(_t(40, 59)));
    await tester.pump();
    kept.addAll([
      _entry(42, 1, type: payloadTypeACK, route: 2, payload: [5, 6, 7, 8]),
      _entry(
        42,
        2,
        type: payloadTypeGRPTXT,
        path: [0x7F],
        payload: _channelPayload,
        copy: 3,
      ),
      _entry(42, 3, type: payloadTypeACK, route: 2, payload: [9, 1, 2, 3]),
      // Another link's, while connected to this one.
      _entry(
        42,
        4,
        type: payloadTypeACK,
        route: 2,
        payload: [9, 9, 2, 3],
        link: 1,
      ),
    ]);
    log.otherFrame();
    await tester.pump();
    expect(find.text('2 new'), findsOneWidget);
    await tester.tap(find.byType(ActionChip));
    await tester.pumpAndSettle();
    expect(find.text('PACKETS (3 OF 6)'), findsOneWidget);

    // Only duplicates, with the channel message open.
    await tester.tap(find.text('Clear Filter'));
    await tester.pump();
    await tester.tap(find.text('DUPLICATES'));
    await tester.pump();
    await tester.tap(find.text(_t(41, 2)));
    await tester.pump();
    kept.addAll([
      // Heard once: hidden.
      _entry(43, 0, type: payloadTypeACK, route: 2, payload: [4, 4, 4, 4]),
      // A copy of one shown, and a new packet heard twice: shown.
      _entry(
        43,
        1,
        type: payloadTypeGRPTXT,
        path: [0x2B],
        payload: _channelPayload,
        copy: 4,
      ),
      _entry(43, 2, type: payloadTypeACK, route: 2, payload: [3, 3, 3, 3]),
      _entry(
        43,
        3,
        type: payloadTypeACK,
        route: 1,
        path: [0xA3],
        payload: [3, 3, 3, 3],
        copy: 2,
      ),
    ]);
    log.otherFrame();
    await tester.pump();
    expect(find.text('3 new'), findsOneWidget);
    expect(find.bySemanticsLabel('Show 3 new packets'), findsOneWidget);
    await tester.tap(find.byType(ActionChip));
    await tester.pumpAndSettle();
    expect(find.text('PACKETS (6 OF 10)'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('a filter that hides the open card shows what waited', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final semantics = tester.ensureSemantics();
    final kept = [..._kept];
    final log = _Log(kept);
    await tester.pumpWidget(_app(_FakeRadio(), log));
    await tester.pump();
    await tester.tap(find.text(_t(40, 59)));
    await tester.pump();
    kept.add(
      _entry(42, 1, type: payloadTypeACK, route: 2, payload: [5, 6, 7, 8]),
    );
    log.otherFrame();
    await tester.pump();
    expect(find.text('1 new'), findsOneWidget);
    // Only ACKs: the open card still shows, so they keep waiting.
    await tester.tap(find.bySemanticsLabel('ACK, 1 packet'));
    await tester.pump();
    expect(find.text('PACKETS (1 OF 3)'), findsOneWidget);
    expect(find.text('1 new'), findsOneWidget);
    // Only channel messages: no card open shows, so they show.
    await tester.tap(find.bySemanticsLabel('Channel Message, 2 packets'));
    await tester.pump();
    expect(find.text('PACKETS (2 OF 4)'), findsOneWidget);
    expect(find.byType(ActionChip), findsNothing);
    semantics.dispose();
  });

  testWidgets('empty list says what will appear', (tester) async {
    await tester.pumpWidget(_app(_FakeRadio(), _Log(const [])));
    await tester.pump();
    expect(find.text('Packets your radio hears appear here'), findsOneWidget);
    expect(find.text('PACKETS'), findsOneWidget);
    expect(find.text('DUPLICATES'), findsNothing);
  });

  testWidgets(
    'unrelated connector notifications avoid scanning channels or re-decoding',
    (tester) async {
      final radio = _FakeRadio()
        ..channelList = [
          Channel(index: 0, name: '#public', psk: Uint8List(16)..[0] = 1),
          Channel(index: 1, name: '#hike', psk: Uint8List(16)..[0] = 2),
        ];
      final log = _Log([
        _entry(41, 1, type: payloadTypeGRPTXT, payload: _channelPayload),
      ]);
      await tester.pumpWidget(_app(radio, log));
      await tester.pump();

      final initialChannelReads = radio.channelReads;
      final initialContactReads = radio.contactReads;
      radio.channelsGetterCalls = 0;
      radio.channelRegionCalls = 0;

      for (var i = 0; i < 10; i++) {
        radio.notifyListeners();
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(radio.channelsGetterCalls, 0);
      expect(radio.channelRegionCalls, 0);
      expect(radio.channelReads, initialChannelReads);
      expect(radio.contactReads, initialContactReads);
    },
  );

  testWidgets(
    'saved regions added, removed, or restored via RegionStore refresh reads',
    (tester) async {
      RegionStore().saveRegions(const []);
      addTearDown(() => RegionStore().saveRegions(const []));

      final connector = _RealRegionConnector();
      addTearDown(connector.dispose);
      final payload = const [0x9C, 1, 2, 3];
      final code = floodTransportCode(
        scopeKey: floodScopeKeyForRegion('porto'),
        payloadType: payloadTypeGRPTXT,
        payload: Uint8List.fromList(payload),
      );
      final log = _Log([
        _entry(
          30,
          1,
          type: payloadTypeGRPTXT,
          route: 0,
          transport: [code[0], code[1], 0, 0],
          payload: payload,
        ),
      ]);

      await tester.pumpWidget(_app(connector, log));
      await tester.pump();
      expect(find.text('Unknown region'), findsOneWidget);

      // Adding a region via RegionStore immediately refreshes reads without
      // needing a connector notification.
      RegionStore().addRegion('porto');
      await tester.pump();
      expect(find.text('porto'), findsOneWidget);
      expect(find.text('Unknown region'), findsNothing);

      // Removing it invalidates _reads again.
      await RegionStore().removeRegion('porto');
      await tester.pump();
      expect(find.text('Unknown region'), findsOneWidget);
      expect(find.text('porto'), findsNothing);

      // Restoring regions outside RegionStore (e.g. BackupService) triggers
      // invalidation via RegionStore.notifyChanged().
      await PrefsManager.instance.setStringList(RegionStore.key, ['porto']);
      RegionStore.notifyChanged();
      await tester.pump();
      expect(find.text('porto'), findsOneWidget);
      expect(find.text('Unknown region'), findsNothing);
    },
  );

  testWidgets(
    'regions added or removed in RegionManagementScreen refresh reads on return',
    (tester) async {
      RegionStore().saveRegions(const []);
      addTearDown(() => RegionStore().saveRegions(const []));

      final connector = _RealRegionConnector();
      addTearDown(connector.dispose);
      final payload = const [0x9C, 1, 2, 3];
      final code = floodTransportCode(
        scopeKey: floodScopeKeyForRegion('porto'),
        payloadType: payloadTypeGRPTXT,
        payload: Uint8List.fromList(payload),
      );
      final log = _Log([
        _entry(
          30,
          1,
          type: payloadTypeGRPTXT,
          route: 0,
          transport: [code[0], code[1], 0, 0],
          payload: payload,
        ),
      ]);

      await tester.pumpWidget(_app(connector, log));
      await tester.pump();
      expect(find.text('Unknown region'), findsOneWidget);
      expect(connector.regionResolveCalls, 1);

      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      navigator.push(
        MaterialPageRoute<void>(builder: (_) => const RegionManagementScreen()),
      );
      await tester.pumpAndSettle();

      // Add 'porto' via RegionManagementScreen while PacketsHeardScreen is
      // hidden (TickerMode disabled).
      await tester.tap(find.byIcon(Icons.add).first);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'porto');
      await tester.pump();
      await tester.tap(find.widgetWithText(TextButton, 'Add'));
      await tester.pumpAndSettle();

      // Still hidden: no re-decode happened yet.
      expect(connector.regionResolveCalls, 1);

      // Pop back to PacketsHeardScreen: immediately invalidates _reads and
      // re-decodes the packet as 'porto'.
      navigator.pop();
      await tester.pumpAndSettle();
      expect(connector.regionResolveCalls, 2);
      expect(find.text('porto'), findsOneWidget);
      expect(find.text('Unknown region'), findsNothing);

      // Navigate back to RegionManagementScreen and delete 'porto'.
      navigator.push(
        MaterialPageRoute<void>(builder: (_) => const RegionManagementScreen()),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Delete'));
      await tester.pumpAndSettle();

      // Still hidden while on RegionManagementScreen.
      expect(connector.regionResolveCalls, 2);

      // Returning refreshes _reads and falls back to Unknown region.
      navigator.pop();
      await tester.pumpAndSettle();
      expect(connector.regionResolveCalls, 3);
      expect(find.text('Unknown region'), findsOneWidget);
      expect(find.text('porto'), findsNothing);
    },
  );

  testWidgets(
    'real connector channel, region, default region, and scope changes refresh reads',
    (tester) async {
      tester.view.physicalSize = const Size(400, 2000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      RegionStore().saveRegions(const []);
      addTearDown(() => RegionStore().saveRegions(const []));

      final connector = _RealRegionConnector();
      addTearDown(connector.dispose);
      const payloadBraga = [0x9C, 1, 2, 1];
      const payloadCoimbra = [0x9C, 1, 2, 2];
      const payloadFaro = [0x9C, 1, 2, 3];
      Uint8List transportFor(String region, List<int> payload) {
        final code = floodTransportCode(
          scopeKey: floodScopeKeyForRegion(region),
          payloadType: payloadTypeGRPTXT,
          payload: Uint8List.fromList(payload),
        );
        return Uint8List.fromList([code[0], code[1], 0, 0]);
      }

      Uint8List channelInfoFrame(int index, String name, Uint8List psk) {
        final frame = Uint8List(50);
        frame[0] = respCodeChannelInfo;
        frame[1] = index;
        final nameBytes = name.codeUnits;
        frame.setRange(2, 2 + nameBytes.length, nameBytes);
        frame.setRange(34, 50, psk);
        return frame;
      }

      Uint8List defaultScopeFrame(String name) {
        final frame = Uint8List(
          1 + defaultFloodScopeNameSize + floodScopeKeySize,
        );
        frame[0] = respCodeDefaultFloodScope;
        final nameBytes = name.codeUnits;
        frame.setRange(1, 1 + nameBytes.length, nameBytes);
        final key = floodScopeKeyForRegion(name);
        frame.setRange(
          1 + defaultFloodScopeNameSize,
          1 + defaultFloodScopeNameSize + floodScopeKeySize,
          key,
        );
        return frame;
      }

      final log = _Log([
        _entry(
          30,
          1,
          type: payloadTypeGRPTXT,
          route: 0,
          transport: transportFor('braga', payloadBraga),
          payload: payloadBraga,
        ),
        _entry(
          30,
          2,
          type: payloadTypeGRPTXT,
          route: 0,
          transport: transportFor('coimbra', payloadCoimbra),
          payload: payloadCoimbra,
        ),
        _entry(
          30,
          3,
          type: payloadTypeGRPTXT,
          route: 0,
          transport: transportFor('faro', payloadFaro),
          payload: payloadFaro,
        ),
      ]);

      await tester.pumpWidget(_app(connector, log));
      await tester.pump();
      expect(find.text('Unknown region'), findsNWidgets(3));
      final initialChannelReads = connector.channelReadCalls;
      final initialRegionReads = connector.regionResolveCalls;

      // Unrelated notification does not bump revision or re-decode.
      final rev0 = connector.packetReadConfigRevision;
      connector.notifyListeners();
      await tester.pump(const Duration(milliseconds: 100));
      expect(connector.packetReadConfigRevision, rev0);
      expect(connector.channelReadCalls, initialChannelReads);
      expect(connector.regionResolveCalls, initialRegionReads);

      // Adding a channel via protocol frame invalidates _reads.
      final psk = Uint8List(16)..[0] = 7;
      connector.handleFrameForTest(channelInfoFrame(0, '#alpha', psk));
      await tester.pump(const Duration(milliseconds: 100));
      expect(connector.packetReadConfigRevision, greaterThan(rev0));
      expect(connector.channelReadCalls, greaterThan(initialChannelReads));

      // Duplicate identical channel info does not invalidate _reads again.
      final revAfterAdd = connector.packetReadConfigRevision;
      final channelReadsAfterAdd = connector.channelReadCalls;
      connector.handleFrameForTest(channelInfoFrame(0, '#alpha', psk));
      await tester.pump(const Duration(milliseconds: 100));
      expect(connector.packetReadConfigRevision, revAfterAdd);
      expect(connector.channelReadCalls, channelReadsAfterAdd);

      // Renaming the channel invalidates _reads.
      connector.handleFrameForTest(channelInfoFrame(0, '#beta', psk));
      await tester.pump(const Duration(milliseconds: 100));
      expect(connector.packetReadConfigRevision, greaterThan(revAfterAdd));
      expect(connector.channelReadCalls, greaterThan(channelReadsAfterAdd));

      // Per-channel region change resolves the 'braga' packet.
      await connector.setChannelRegion(0, 'braga');
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('braga'), findsOneWidget);

      // App default region change resolves the 'coimbra' packet.
      await connector.setDefaultRegion('coimbra');
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('coimbra'), findsOneWidget);

      // Radio default flood scope frame resolves the 'faro' packet.
      connector.handleFrameForTest(defaultScopeFrame('faro'));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('faro'), findsOneWidget);
      expect(find.text('Unknown region'), findsNothing);
    },
  );
}

class _RealRegionConnector extends MeshCoreConnector {
  int regionResolveCalls = 0;
  int channelReadCalls = 0;

  @override
  String? resolveTransportRegion(RawPacket packet) {
    regionResolveCalls++;
    return super.resolveTransportRegion(packet);
  }

  @override
  ChannelPacketRead? readChannelPacket(int payloadType, Uint8List payload) {
    channelReadCalls++;
    return super.readChannelPacket(payloadType, payload);
  }
}

class _Observer extends NavigatorObserver {
  _Observer(this.onPush);

  final void Function(Route<dynamic>) onPush;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      onPush(route);
}
