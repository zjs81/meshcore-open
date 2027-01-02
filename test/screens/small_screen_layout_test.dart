import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/chats/chats_screen.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/games/chess/chess_game.dart';
import 'package:meshcore_open/games/chess/chess_link.dart';
import 'package:meshcore_open/games/chess/chess_packets.dart';
import 'package:meshcore_open/games/chess/chess_service.dart';
import 'package:meshcore_open/games/chess/ui/chess_game_screen.dart';
import 'package:meshcore_open/games/chess/ui/chess_games_sheet.dart';
import 'package:meshcore_open/games/hash_chain.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message_filter.dart';
import 'package:meshcore_open/models/telemetry_reply.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/screens/about_screen.dart';
import 'package:meshcore_open/screens/add_contact_screen.dart';
import 'package:meshcore_open/screens/app_debug_log_screen.dart';
import 'package:meshcore_open/screens/app_settings_screen.dart';
import 'package:meshcore_open/screens/backup_create_screen.dart';
import 'package:meshcore_open/screens/backup_restore_screen.dart';
import 'package:meshcore_open/screens/ble_debug_log_screen.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
import 'package:meshcore_open/screens/channel_message_path_screen.dart';
import 'package:meshcore_open/screens/channels_screen.dart';
import 'package:meshcore_open/screens/chat_screen.dart';
import 'package:meshcore_open/models/companion_radio_stats.dart';
import 'package:meshcore_open/screens/companion_radio_stats_screen.dart';
import 'package:meshcore_open/screens/packets_heard_screen.dart';
import 'package:meshcore_open/screens/repeaters_heard_screen.dart';
import 'package:meshcore_open/screens/contact_settings_screen.dart';
import 'package:meshcore_open/screens/contacts_screen.dart';
import 'package:meshcore_open/screens/coordinate_map_screen.dart';
import 'package:meshcore_open/screens/device_info_screen.dart';
import 'package:meshcore_open/screens/discovery_screen.dart';
import 'package:meshcore_open/screens/filtered_messages_screen.dart';
import 'package:meshcore_open/screens/line_of_sight_map_screen.dart';
import 'package:meshcore_open/screens/location_picker_screen.dart';
import 'package:meshcore_open/screens/location_settings_screen.dart';
import 'package:meshcore_open/screens/map_cache_screen.dart';
import 'package:meshcore_open/screens/map_screen.dart';
import 'package:meshcore_open/screens/message_filter_rules_screen.dart';
import 'package:meshcore_open/screens/message_filter_settings_screen.dart';
import 'package:meshcore_open/screens/neighbors_screen.dart';
import 'package:meshcore_open/screens/node_name_screen.dart';
import 'package:meshcore_open/screens/path_trace_map.dart';
import 'package:meshcore_open/screens/privacy_settings_screen.dart';
import 'package:meshcore_open/screens/radio_settings_screen.dart';
import 'package:meshcore_open/screens/region_management_screen.dart';
import 'package:meshcore_open/screens/repeater_cli_screen.dart';
import 'package:meshcore_open/screens/node_location_screen.dart';
import 'package:meshcore_open/screens/repeater_device_info_screen.dart';
import 'package:meshcore_open/screens/repeater_hub_screen.dart';
import 'package:meshcore_open/screens/repeater_settings_screen.dart';
import 'package:meshcore_open/screens/repeater_status_screen.dart';
import 'package:meshcore_open/screens/connect_screen.dart';
import 'package:meshcore_open/screens/scanner_screen.dart';
import 'package:meshcore_open/screens/settings_screen.dart';
import 'package:meshcore_open/screens/share_channel_screen.dart';
import 'package:meshcore_open/screens/share_contact_screen.dart';
import 'package:meshcore_open/screens/tcp_screen.dart';
import 'package:meshcore_open/screens/telemetry_screen.dart';
import 'package:meshcore_open/screens/telemetry_history_screen.dart';
import 'package:meshcore_open/services/telemetry_session.dart';
import 'package:meshcore_open/screens/usb_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/backup_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/services/image_codec_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/message_filter/message_filter_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/network_map/network_map_upload_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/received_image_store.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/timeout_prediction_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/telemetry_history_store.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/routing_sheet.dart';
import 'package:meshcore_open/widgets/telemetry_location_map.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../support/accessibility_problems.dart';

/// Renders every screen on a small phone (320x568, the narrowest common
/// width) at several text scales, plus a desktop window, and fails on any
/// layout overflow.
const _layouts = [
  (Size(320, 568), [1.0, 1.3, 2.0]),
  (Size(1280, 800), [1.0]),
];

class _Env {
  final MeshCoreConnector connector;
  final List<SingleChildWidget> providers;
  _Env(this.connector, this.providers);
}

Future<_Env> _connect(WidgetTester tester) async {
  final storage = StorageService();
  final connector = MeshCoreConnector();
  final retry = MessageRetryService();
  final settings = AppSettingsService();
  final translation = TranslationService(settings);
  final filter = MessageFilterService(
    trainer: MessageFilterService.trainInline,
  );
  final chess = ChessService(
    link: ConnectorChessLink(connector, settings: settings),
    startHousekeeping: false,
  );
  final env = _Env(connector, [
    ChangeNotifierProvider.value(value: connector),
    ChangeNotifierProvider.value(value: chess),
    ChangeNotifierProvider.value(value: retry),
    ChangeNotifierProvider.value(value: PathHistoryService(storage)),
    ChangeNotifierProvider.value(value: settings),
    ChangeNotifierProvider.value(value: BleDebugLogService()),
    ChangeNotifierProvider.value(value: AppDebugLogService()),
    ChangeNotifierProvider.value(value: ChatTextScaleService()),
    ChangeNotifierProvider.value(value: translation),
    ChangeNotifierProvider.value(value: UiViewStateService()),
    Provider.value(value: storage),
    ChangeNotifierProvider.value(
      value: MapTileCacheService(appSettingsService: settings),
    ),
    ChangeNotifierProvider.value(value: TimeoutPredictionService(storage)),
    ChangeNotifierProvider.value(value: ImageCodecService(settings)),
    ChangeNotifierProvider.value(value: ReceivedImageStore()),
    ChangeNotifierProvider.value(
      value: NetworkMapUploadService(connector: connector, settings: settings),
    ),
    ChangeNotifierProvider.value(value: filter),
  ]);
  await tester.runAsync(() async {
    await settings.loadSettings();
    await filter.load();
    // A long rule and a sender rule for the Rules page.
    await filter.addRule(
      const FilterRule(
        id: 'long',
        pattern: 'Buy cheap radios now at the best price anywhere on the mesh',
        field: FilterRuleField.both,
        match: FilterRuleMatch.wholeWord,
      ),
    );
    await filter.addRule(
      const FilterRule(
        id: 'sender',
        pattern: 'Spam Bot',
        field: FilterRuleField.sender,
        match: FilterRuleMatch.exact,
      ),
    );
    connector.initialize(
      retryService: retry,
      pathHistoryService: PathHistoryService(storage),
      appSettingsService: settings,
      translationService: translation,
    );
    connector.reviewRadioFactoryForTest = () => ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      ackDelay: const Duration(hours: 1),
      replyDelay: const Duration(hours: 1),
    );
    await connector.connectReview();
    final end = DateTime.now().add(const Duration(seconds: 8));
    while ((connector.contacts.isEmpty || connector.channels.isEmpty) &&
        DateTime.now().isBefore(end)) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
  });
  _seedChessGames(chess, connector.channels.first.storageId!);
  return env;
}

/// Ten minutes of radio stats and heard packets, for the charts.
void _seedRadioStats(MeshCoreConnector c) {
  final now = DateTime.now();
  for (var i = 19; i >= 0; i--) {
    final at = now.subtract(Duration(seconds: 30 * i));
    c.radioStatsHistory.recordStats(
      CompanionRadioStats(
        noiseFloorDbm: -112,
        lastRssiDbm: -90,
        lastSnrDb: 6.5,
        txAirSecs: 20 - i,
        rxAirSecs: 3 * (20 - i),
        receivedAt: at,
      ),
      now: at,
    );
    c.radioStatsHistory.recordPacket(rssi: -100 + i, now: at);
  }
}

/// Twelve repeaters heard just now, one of them a named contact, so the app
/// bar signal icon shows its widest text. Packets age, so each test adds
/// them again.
void _seedHeardRepeaters(MeshCoreConnector c) {
  final named = _contactOfType(c, advTypeRepeater).publicKeyHex;
  final ids = [
    '5E19C2',
    named.substring(0, 4).toUpperCase(),
    'A3',
    for (var i = 0; i < 9; i++) (0x10 + i).toRadixString(16).toUpperCase(),
  ];
  for (final (i, id) in ids.indexed) {
    for (var n = 0; n < 3 - i.clamp(0, 2); n++) {
      c.heardRepeaters.record(idHex: id, snr: -6.25 - i);
    }
  }
}

/// Heard packets of several types: a channel message through two
/// repeaters, a named advert, a direct message, an ACK and a trace.
BleDebugLogService _heardLog() {
  final log = BleDebugLogService();
  void heard(int type, int route, List<int> path, List<int> payload) =>
      log.logFrame(
        Uint8List.fromList([
          pushCodeLogRxData,
          26,
          (-97) & 0xFF,
          (type << 2) | route,
          path.length,
          ...path,
          ...payload,
        ]),
        outgoing: false,
      );
  heard(payloadTypeGRPTXT, 1, [0xA3, 0x19], List<int>.filled(40, 7));
  heard(payloadTypeADVERT, 1, [], [
    ...List<int>.filled(32, 0x42),
    ...List<int>.filled(68, 0),
    0x80 | advTypeRepeater,
    ...'Ridge Repeater on the Long Hill'.codeUnits,
  ]);
  heard(payloadTypeTXTMSG, 2, [0x19], [0x4F, 0x9C, 0, 0, 1, 2]);
  heard(payloadTypeACK, 2, [], [1, 2, 3, 4]);
  heard(payloadTypeTRACE, 2, [34, 24], [1, 2, 3, 4, 5, 6, 7, 8, 0, 0xA3, 0x19]);
  return log;
}

const _chessGameId = 77;

/// A game in progress (long names, a few moves) and an open invite.
void _seedChessGames(ChessService chess, String channelId) {
  void feed(ChessPacket p) =>
      chess.handleIncoming(ChessIncoming(channelId, p.encode()));
  final white = HashChain(Uint8List(16));
  final black = HashChain(Uint8List(16)..[0] = 1);
  feed(
    ChessInfoPacket(
      gameId: _chessGameId,
      ply: 0,
      startedAtUnix: 1700000000,
      deadline: ChessDeadline.hour1,
      whiteCommitment: white.commitment,
      blackCommitment: black.commitment,
      inviterValue: white.valueAt(1),
      whiteName: 'Alexandra the Long-Named',
      blackName: 'Bartholomew Repeater Fan',
    ),
  );
  final game = chess.game(channelId, _chessGameId)!;
  for (final (i, uci) in ['e2e4', 'e7e5', 'g1f3'].indexed) {
    final probe = ChessGame.fromJson(game.toJson())!;
    final index = probe.legalUci().indexOf(uci);
    probe.applyUci(uci);
    feed(
      ChessMovePacket(
        gameId: _chessGameId,
        ply: i + 1,
        moveIndex: index,
        // White invited, so its value 1 belongs to the game info.
        chainValue: i.isEven
            ? white.valueAt(i ~/ 2 + 2)
            : black.valueAt(i ~/ 2 + 1),
        position: probe.packedPosition(),
      ),
    );
  }
  feed(
    ChessInvitePacket(
      gameId: 78,
      deadline: ChessDeadline.day1,
      colour: ChessColourPreference.random,
      commitment: HashChain(Uint8List(16)..[0] = 2).commitment,
      inviterName: 'Cornelius Openinvite',
    ),
  );
}

/// A few filtered messages with long names for the Filtered Messages list.
class _FilteredMessagesConnector extends MeshCoreConnector {
  @override
  bool get isConnected => true;

  @override
  List<(Channel, ChannelMessage)> recentFilteredChannelMessages({
    int limit = 200,
  }) => [
    for (final (i, reason) in ['textRule', 'duplicate', 'learned'].indexed)
      (
        Channel(
          index: i + 1,
          name: 'Regional Emergency Coordination Net $i',
          psk: Uint8List(16),
        ),
        ChannelMessage(
          senderName: 'Bartholomew Repeater Fan',
          text: 'Limited offer, visit the totally genuine site today',
          timestamp: DateTime.now().subtract(Duration(hours: i)),
          isOutgoing: false,
          channelIndex: i + 1,
          filterReason: reason,
          filterDetail: 'visit the totally genuine site today',
        ),
      ),
  ];
}

Contact _contactOfType(MeshCoreConnector c, int type) => c.contacts.firstWhere(
  (x) => x.type == type,
  orElse: () => c.contacts.first,
);

/// A telemetry reply with a position, a value that repeats, and a value
/// History only shows in a table.
List<int> _telemetryReply(int step) => [
  1, 116, 1, 142 + step, // battery
  1, 103, 0, 200 + step, // temperature
  1, 136, 7, 36, 44 + step, 1, 65, 81, 0, 0, 100, // position
  2, 103, 0, 180 + step, // temperature
  2, 103, 0, 190 + step, // a second temperature
  2, 104, 90 + step, // humidity
  2, 115, 39, 100 + step, // pressure
  2, 113, 0, 10, 0, 20, 3, 232, // accelerometer
];

/// Answers the telemetry request of the chat contact on screen.
void _answerTelemetry(MeshCoreConnector c, int step) => c.handleFrameForTest([
  pushCodeTelemetryResponse,
  0,
  ..._contactOfType(c, advTypeChat).publicKey.sublist(0, 6),
  ..._telemetryReply(step),
]);

_Env? _shared;

typedef _ScreenBuilder = Widget Function(MeshCoreConnector c);

/// Screens that open a sheet after the first frame, keyed like [_screens].
final Map<String, Future<void> Function(WidgetTester t, MeshCoreConnector c)>
_interactions = {
  'Contacts options sheet': (t, _) async {
    // At large text the first contact can start below the fold.
    await t.drag(find.byType(RefreshIndicator), const Offset(0, -150));
    await t.pump(const Duration(milliseconds: 500));
    await t.longPress(
      find
          .byWidgetPredicate((w) => w.runtimeType.toString() == '_ContactTile')
          .first,
    );
  },
  'Contacts add page': (t, _) async {
    await t.tap(find.byType(FloatingActionButton));
  },
  'MessageFilterRules selection': (t, _) async {
    await t.longPress(find.byKey(const ValueKey('messageFilter_rule_long')));
  },
  // Four routing modes (Auto, Flood, Direct, Manual) share one row.
  'Chess games sheet': (t, c) async {
    unawaited(
      showChessGamesSheet(
        t.element(find.byType(ChannelChatScreen)),
        c.channels.first,
      ),
    );
  },
  // The Autorefresh settings opened, and the values with a map.
  'Telemetry values': (t, c) async {
    _answerTelemetry(c, 1);
    await t.pump(const Duration(milliseconds: 100));
    await t.tap(find.text(AppLocalizationsEn().common_autoRefresh));
    await t.pump(const Duration(milliseconds: 300));
    expect(find.text(AppLocalizationsEn().telemetry_start), findsOneWidget);
    await t.dragUntilVisible(
      find.byType(TelemetryLocationMap),
      find.byType(ListView),
      const Offset(0, -200),
    );
    await t.drag(find.byType(ListView), const Offset(0, -3000));
  },
  // The range chips, the charts, one section as a table, and the map.
  'TelemetryHistory values': (t, c) async {
    final l10n = AppLocalizationsEn();
    _answerTelemetry(c, 3);
    _answerTelemetry(c, 4);
    await t.pump(const Duration(milliseconds: 100));
    final history = find.text(l10n.telemetry_history);
    await t.dragUntilVisible(
      history,
      find.byType(ListView),
      const Offset(0, -100),
    );
    await t.pump(const Duration(milliseconds: 300));
    await t.tap(history);
    for (var i = 0; i < 5; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    final list = find.descendant(
      of: find.byType(TelemetryHistoryScreen),
      matching: find.byType(ListView),
    );
    // Scrolls until [finder] is built: the list builds what is in view.
    Future<void> reach(Finder finder) async {
      for (var i = 0; i < 30 && finder.evaluate().isEmpty; i++) {
        await t.drag(list, const Offset(0, -100));
        await t.pump(const Duration(milliseconds: 100));
      }
    }

    await reach(find.byType(ChoiceChip));
    expect(find.byType(ChoiceChip), findsNWidgets(4));
    final table = find.text(l10n.telemetry_table);
    await reach(table);
    await t.ensureVisible(table.first);
    await t.pump(const Duration(milliseconds: 300));
    await t.tap(table.first);
    await t.pump(const Duration(milliseconds: 300));
    expect(find.text(l10n.telemetry_charts), findsWidgets);
    await reach(find.byType(TelemetryLocationMap));
    expect(find.byType(TelemetryLocationMap), findsOneWidget);
    await t.drag(list, const Offset(0, -3000));
  },
  // Lays out the sections below the first screen.
  'DeviceInfo scrolled': (t, _) async {
    await t.drag(find.byType(ListView), const Offset(0, -3000));
  },
  'CompanionRadioStats scrolled': (t, _) async {
    await t.drag(find.byType(ListView), const Offset(0, -3000));
  },
  // Opens every packet in place.
  'PacketsHeard expanded': (t, _) async {
    for (var i = 0; i < 5; i++) {
      final row = find.byIcon(Icons.expand_more);
      if (row.evaluate().isEmpty) break;
      await t.ensureVisible(row.first);
      await t.pump();
      await t.tap(row.first);
      await t.pump();
    }
  },
  // Three contacts with one ID, one with a long name.
  'RepeatersHeard chooser': (t, _) async {
    Contact node(int b, String name, int type) => Contact(
      publicKey: Uint8List.fromList([0xC5, b, ...List.filled(30, 7)]),
      name: name,
      type: type,
      pathLength: 0,
      path: Uint8List(0),
      lastSeen: DateTime.now().subtract(const Duration(hours: 5)),
    );
    unawaited(
      showHeardRepeaterChooser(
        t.element(find.byType(RepeatersHeardScreen)),
        'C5',
        [
          node(1, 'Ridge Repeater on the Long Hill', advTypeRepeater),
          node(2, 'Hilltop', advTypeRepeater),
          node(3, 'Harbour', advTypeRoom),
        ],
      ),
    );
  },
  'Routing sheet': (t, c) async {
    unawaited(
      ContactRoutingSheet.show(
        t.element(find.byType(ChatScreen)),
        contact: _contactOfType(c, advTypeChat),
      ),
    );
  },
  // A backup with every item, so the list and the pinned button show.
  'BackupRestore with a file': (t, _) async {
    final dir = Directory.systemTemp.createTempSync('backup_layout');
    addTearDown(() => dir.deleteSync(recursive: true));
    final path = await t.runAsync(() async {
      final file = File('${dir.path}/backup.json');
      await file.writeAsString(
        await BackupService.encodeBackup({
          'format': 'meshcore-open-backup',
          'version': 1,
          'sourcePublicKey': '0011223344',
          'items': [for (final item in BackupItem.values) item.name],
          'sections': <String, Object?>{},
        }, password: ''),
      );
      return file.path;
    });
    const channel = MethodChannel('plugins.flutter.io/file_selector');
    final messenger = t.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (_) async => [path!]);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final chooseFile = find.byIcon(Icons.file_open_outlined);
    await t.scrollUntilVisible(
      chooseFile,
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await t.ensureVisible(chooseFile);
    await t.pump();
    await t.tap(chooseFile);
    // The file is read for real; the pinned button shows once it is.
    final button = find.byType(FilledButton);
    for (var i = 0; i < 400 && button.evaluate().isEmpty; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 25)),
      );
      await t.pump();
    }
    expect(button, findsOneWidget);
  },
};

final Map<String, _ScreenBuilder> _screens = {
  'Contacts options sheet': (_) => const ContactsScreen(),
  'Contacts add page': (_) => const ContactsScreen(),
  'AddContact': (_) => const AddContactScreen(),
  'Routing sheet': (c) => ChatScreen(contact: _contactOfType(c, advTypeChat)),
  'Connect': (_) => const ConnectScreen(),
  'Scanner': (_) => const ScannerScreen(),
  'Tcp': (_) => const TcpScreen(),
  'Usb': (_) => const UsbScreen(),
  'Chats': (_) => const ChatsScreen(),
  'Contacts': (_) => const ContactsScreen(),
  'Channels': (_) => const ChannelsScreen(),
  'Settings': (_) => const SettingsScreen(),
  'DeviceInfo': (_) => const DeviceInfoScreen(),
  'DeviceInfo scrolled': (_) => const DeviceInfoScreen(),
  'ShareContact': (c) => ShareContactScreen(
    name: c.deviceDisplayName,
    publicKeyHex: c.selfPublicKeyHex,
  ),
  'ShareChannel': (c) => ShareChannelScreen(channel: c.channels.first),
  'AppSettings': (_) => const AppSettingsScreen(),
  'NodeName': (_) => const NodeNameScreen(),
  'RadioSettings': (c) => RadioSettingsScreen(connector: c),
  'LocationSettings': (_) => const LocationSettingsScreen(),
  'LocationPicker': (_) =>
      const LocationPickerScreen(initial: LatLng(45.515232, -122.678385)),
  'ContactSettings': (_) => const ContactSettingsScreen(),
  'PrivacySettings': (_) => const PrivacySettingsScreen(),
  'MessageFilter': (_) => const MessageFilterSettingsScreen(),
  'MessageFilterRules': (_) => const MessageFilterRulesScreen(),
  'MessageFilterRules selection': (_) => const MessageFilterRulesScreen(),
  'MessageFilterRulesEmpty': (_) => ChangeNotifierProvider(
    create: (_) => MessageFilterService(),
    child: const MessageFilterRulesScreen(),
  ),
  'BackupCreate': (_) => const BackupCreateScreen(),
  'BackupRestore': (_) => const BackupRestoreScreen(),
  'BackupRestore with a file': (_) => const BackupRestoreScreen(),
  'About': (_) => const AboutScreen(),
  'Discovery': (_) => const DiscoveryScreen(),
  'FilteredMessages': (_) => ChangeNotifierProvider<MeshCoreConnector>.value(
    value: _FilteredMessagesConnector(),
    child: const FilteredMessagesScreen(),
  ),
  'FilteredMessages empty': (_) => const FilteredMessagesScreen(),
  'RegionManagement': (_) => const RegionManagementScreen(),
  'MapCache': (_) => const MapCacheScreen(),
  'CompanionRadioStats': (_) => const CompanionRadioStatsScreen(),
  'CompanionRadioStats scrolled': (c) {
    _seedRadioStats(c);
    return const CompanionRadioStatsScreen();
  },
  'RepeatersHeard': (_) => const RepeatersHeardScreen(),
  'RepeatersHeard chooser': (_) => const RepeatersHeardScreen(),
  'PacketsHeard': (_) => ChangeNotifierProvider<BleDebugLogService>.value(
    value: _heardLog(),
    child: const PacketsHeardScreen(),
  ),
  'PacketsHeard expanded': (_) =>
      ChangeNotifierProvider<BleDebugLogService>.value(
        value: _heardLog(),
        child: const PacketsHeardScreen(),
      ),
  'AppDebugLog': (_) => const AppDebugLogScreen(),
  'BleDebugLog': (_) => const BleDebugLogScreen(),
  'Map': (_) => const MapScreen(),
  'Chat': (c) => ChatScreen(contact: _contactOfType(c, advTypeChat)),
  'ChannelChat': (c) => ChannelChatScreen(channel: c.channels.first),
  'Chess games sheet': (c) => ChannelChatScreen(channel: c.channels.first),
  'ChessGame': (c) => ChessGameScreen(
    channelId: c.channels.first.storageId!,
    gameId: _chessGameId,
  ),
  'ChannelMessagePath': (c) {
    final msgs = c.getChannelMessages(c.channels.first);
    return ChannelMessagePathScreen(message: msgs.last);
  },
  'Telemetry': (c) => TelemetryScreen(contact: _contactOfType(c, advTypeChat)),
  'TelemetryHistory': (c) => TelemetryHistoryScreen(
    session: TelemetrySession(
      connector: c,
      contact: _contactOfType(c, advTypeRepeater),
      isSelf: false,
    ),
  ),
  'Telemetry values': (c) =>
      TelemetryScreen(contact: _contactOfType(c, advTypeChat)),
  'TelemetryHistory values': (c) {
    final contact = _contactOfType(c, advTypeChat);
    // Replies of earlier days, so the range chips show.
    unawaited(
      TelemetryHistoryStore(
        radioKeyHex: c.storageKeyHex,
        nodeKeyHex: contact.publicKeyHex,
      ).save([
        for (var day = 1; day <= 2; day++)
          TelemetryReply(
            DateTime.now().subtract(Duration(days: day)),
            Uint8List.fromList(_telemetryReply(day)),
          ),
      ]),
    );
    // History is opened from Telemetry, which owns the session.
    return TelemetryScreen(contact: contact);
  },
  'RepeaterHub': (c) => RepeaterHubScreen(
    repeater: _contactOfType(c, advTypeRepeater),
    password: '',
    isAdmin: true,
  ),
  'RepeaterDeviceInfo': (c) => RepeaterDeviceInfoScreen(
    repeater: _contactOfType(c, advTypeRepeater),
    isAdmin: true,
  ),
  'NodeLocation': (c) => NodeLocationScreen(
    name: _contactOfType(c, advTypeRepeater).name,
    type: advTypeRepeater,
    latitude: 45.515232,
    longitude: -122.678385,
  ),
  'RepeaterStatus': (c) => RepeaterStatusScreen(
    repeater: _contactOfType(c, advTypeRepeater),
    password: '',
  ),
  'RepeaterSettings': (c) => RepeaterSettingsScreen(
    repeater: _contactOfType(c, advTypeRepeater),
    password: '',
  ),
  'RepeaterCli': (c) => RepeaterCliScreen(
    repeater: _contactOfType(c, advTypeRepeater),
    password: '',
  ),
  'Neighbors': (c) => NeighborsScreen(
    repeater: _contactOfType(c, advTypeRepeater),
    password: '',
  ),
  'PathTraceMap': (c) {
    final r = _contactOfType(c, advTypeRepeater);
    return PathTraceMapScreen(
      title: 'Trace',
      path: r.publicKey.sublist(0, 1),
      targetContact: r,
    );
  },
  'LineOfSightMap': (_) => const LineOfSightMapScreen(
    title: 'Line of sight',
    candidates: [
      LineOfSightEndpoint(label: 'A', point: LatLng(45.5, -122.6)),
      LineOfSightEndpoint(label: 'B', point: LatLng(45.6, -122.7)),
    ],
  ),
  'CoordinateMap': (_) => const CoordinateMapScreen(
    latitude: 45.515232,
    longitude: -122.678385,
    label: '45.515232, -122.678385',
  ),
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('small_screen_test');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  setUpAll(() async {
    PackageInfo.setMockInitialValues(
      appName: 'MeshCore Open',
      packageName: 'com.meshcore.meshcore_open',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    // A cached banner record, so the connect screen shows its banner.
    SharedPreferences.setMockInitialValues({
      'node_banner_txt': 'v=1;on=1;url=https://example.com/node',
      'node_banner_expires_ms': DateTime(2100).millisecondsSinceEpoch,
    });
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  final variants = [
    for (final entry in _screens.entries) (entry, false),
    // Repeater screens, the radio settings pages and the backup pages add a
    // banner while the companion radio is offline; the main and chat screens
    // swap in the Connect button and the read-only composer bar.
    for (final entry in _screens.entries)
      if (entry.key.startsWith('Repeater') ||
          const {
            'Neighbors',
            'Channels',
            'Contacts',
            'Map',
            'Chat',
            'ChannelChat',
            'ChessGame',
            'Settings',
            'DeviceInfo',
            'CompanionRadioStats',
            'PacketsHeard',
            'NodeName',
            'RadioSettings',
            'LocationSettings',
            'ContactSettings',
            'PrivacySettings',
            'BackupCreate',
            'BackupRestore',
          }.contains(entry.key))
        (entry, true),
  ];
  for (final (entry, offline) in variants) {
    for (final (size, scales) in _layouts) {
      for (final scale in scales) {
        final state = offline ? ' (radio offline)' : '';
        testWidgets('${entry.key}$state fits ${size.width.toInt()}dp at '
            '${scale}x', (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.reset);

          final shared = _shared ??= await _connect(tester);
          _seedHeardRepeaters(shared.connector);
          final env = offline
              ? _Env(shared.connector, [
                  ChangeNotifierProvider.value(value: MeshCoreConnector()),
                  ...shared.providers.skip(1),
                ])
              : shared;
          final overflows = <String>[];
          // Once per screen is enough: names, sizes and colours don't depend on
          // the text scale.
          final semantics = scale == 1.0 && size.width == 320
              ? tester.ensureSemantics()
              : null;
          final accessibility = <String>[];
          final previous = FlutterError.onError;
          FlutterError.onError = (details) {
            final text = details.exceptionAsString();
            if (!text.contains('overflowed')) {
              previous?.call(details);
              return;
            }
            // The creation location names the overflowing Flex in lib/.
            final where = RegExp(r'lib/[\w/]+\.dart:\d+')
                .allMatches(details.toString())
                .map((m) => m[0])
                .toSet()
                .join(', ');
            overflows.add('${text.split('\n').first} at $where');
          };
          addTearDown(() => FlutterError.onError = previous);

          await tester.pumpWidget(
            MultiProvider(
              providers: env.providers,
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
                builder: (context, child) => MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: TextScaler.linear(scale)),
                  child: child!,
                ),
                home: entry.value(env.connector),
              ),
            ),
          );
          for (var i = 0; i < 10; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
          final interaction = _interactions[entry.key];
          if (interaction != null) {
            await interaction(tester, env.connector);
            for (var i = 0; i < 10; i++) {
              await tester.pump(const Duration(milliseconds: 100));
            }
          }
          if (semantics != null) {
            accessibility.addAll(await accessibilityProblems(tester));
            semantics.dispose();
          }
          await tester.pumpWidget(const SizedBox());
          // Radio Stats sets the stats poll back to 30 s as it closes;
          // restart it on the real clock, as the poll runs while connected.
          await tester.runAsync(
            () async => shared.connector.setPollingInterval(30),
          );
          // Let one-shot timers (scan and request timeouts) run out.
          await tester.pump(const Duration(minutes: 1));

          FlutterError.onError = previous;
          expect(overflows, isEmpty, reason: overflows.join('\n---\n'));
          expect(accessibility, isEmpty, reason: accessibility.join('\n'));
        });
      }
    }
  }
}
