import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/chats/channel_pin_store.dart';
import 'package:meshcore_open/chats/chats_screen.dart';
import 'package:meshcore_open/chats/conversation_tile.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
import 'package:meshcore_open/screens/chat_screen.dart';
import 'package:meshcore_open/screens/contacts_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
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
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/utils/main_navigation.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/chat_search_results.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';
import 'package:meshcore_open/widgets/message_bubble_frame.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));
final _now = DateTime.now();

Uint8List _key(int seed) =>
    Uint8List.fromList(List.generate(32, (i) => (seed + i) & 0xff));

/// A connected radio whose contacts, channels and histories are set directly.
class _Connector extends MeshCoreConnector {
  final List<Contact> people = [];
  final List<Channel> slots = [];
  final Map<String, List<Message>> direct = {};
  final Map<int, List<ChannelMessage>> inChannel = {};
  final Map<String, int> unread = {};
  int historyReads = 0;
  bool loadingContacts = false;

  @override
  bool get isLoadingContacts => loadingContacts;
  @override
  bool get isConnected => true;
  @override
  bool get hasLoadedChannels => true;
  @override
  bool get hasLoadedContacts => true;
  @override
  String get storageKeyHex => 'a0a1a2a3a4a5a6a7';
  @override
  List<Contact> get contacts => List.unmodifiable(people);
  @override
  List<Contact> get allContactsUnfiltered => contacts;
  @override
  List<Channel> get channels => List.unmodifiable(slots);
  @override
  List<Message> getMessages(Contact contact) =>
      direct[contact.publicKeyHex] ?? const [];
  @override
  List<ChannelMessage> getChannelMessages(Channel channel) =>
      inChannel[channel.index] ?? const [];
  @override
  int getUnreadCountForContact(Contact contact) =>
      getUnreadCountForContactKey(contact.publicKeyHex);
  @override
  int getUnreadCountForContactKey(String contactKeyHex) =>
      unread[contactKeyHex] ?? 0;
  @override
  int getUnreadCountForChannel(Channel channel) => channel.unreadCount;
  @override
  int getUnreadCountForChannelIndex(int channelIndex) =>
      slots.firstWhere((c) => c.index == channelIndex).unreadCount;
  @override
  int getTotalUnreadCount() =>
      unread.values.fold(0, (a, b) => a + b) +
      slots.fold(0, (a, c) => a + c.unreadCount);
  @override
  void markAllRead() {
    unread.clear();
    for (final slot in slots) {
      slot.unreadCount = 0;
    }
    notifyListeners();
  }

  @override
  void markContactRead(String contactKeyHex) {
    unread.remove(contactKeyHex);
    notifyListeners();
  }

  @override
  void markChannelRead(int channelIndex) {
    slots.firstWhere((c) => c.index == channelIndex).unreadCount = 0;
    notifyListeners();
  }

  @override
  Future<List<Message>> allMessagesForSearch(String contactKeyHex) async {
    historyReads++;
    return direct[contactKeyHex] ?? const [];
  }

  @override
  Future<List<ChannelMessage>> allChannelMessagesForSearch(int index) async =>
      inChannel[index] ?? const [];
  @override
  Future<List<Message>> loadOlderMessages(
    String contactKeyHex, {
    int count = 50,
  }) async => const [];
  @override
  Future<void> getChannels({int? maxChannels, bool force = false}) async {}

  final added = <Channel>[];

  @override
  Future<void> setChannel(int index, String name, Uint8List psk) async {
    added.add(Channel(index: index, name: name, psk: psk));
    slots.add(added.last);
    notifyListeners();
  }

  Contact addContact(
    int seed,
    String name, {
    int type = advTypeChat,
    bool favorite = false,
    List<(int, String)> messages = const [],
    int unreadCount = 0,
  }) {
    final contact = Contact(
      publicKey: _key(seed),
      name: name,
      type: type,
      flags: favorite ? contactFlagFavorite : 0,
      pathLength: 1,
      path: Uint8List.fromList([0x22]),
      lastSeen: _now,
    );
    people.add(contact);
    for (final (minutesAgo, text) in messages) {
      receive(contact, text, minutesAgo: minutesAgo);
    }
    if (unreadCount > 0) unread[contact.publicKeyHex] = unreadCount;
    return contact;
  }

  void receive(
    Contact contact,
    String text, {
    int minutesAgo = 0,
    bool isOutgoing = false,
    Uint8List? author,
  }) => (direct[contact.publicKeyHex] ??= []).add(
    Message(
      senderKey: contact.publicKey,
      text: text,
      timestamp: _now.subtract(Duration(minutes: minutesAgo)),
      isOutgoing: isOutgoing,
      status: MessageStatus.delivered,
      fourByteRoomContactKey: author,
    ),
  );

  Channel addChannel(int index, String name, {int unread = 0}) {
    final channel = Channel(
      index: index,
      name: name,
      psk: Uint8List.fromList(List.filled(16, index + 1)),
      unreadCount: unread,
    );
    slots.add(channel);
    return channel;
  }

  void post(
    int index,
    String sender,
    String text, {
    int minutesAgo = 0,
    String? filterReason,
  }) => (inChannel[index] ??= []).add(
    ChannelMessage(
      senderName: sender,
      text: text,
      timestamp: _now.subtract(Duration(minutes: minutesAgo)),
      isOutgoing: false,
      status: ChannelMessageStatus.sent,
      channelIndex: index,
      filterReason: filterReason,
    ),
  );
}

Future<void> _open(WidgetTester tester, _Connector connector) async {
  final storage = StorageService();
  final settings = AppSettingsService();
  await tester.runAsync(() async {
    await settings.loadSettings();
    await settings.setNetworkMapPromptShown(true);
  });
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
        ChangeNotifierProvider.value(value: MessageRetryService()),
        ChangeNotifierProvider.value(value: PathHistoryService(storage)),
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: BleDebugLogService()),
        ChangeNotifierProvider.value(value: AppDebugLogService()),
        ChangeNotifierProvider.value(value: ChatTextScaleService()),
        ChangeNotifierProvider.value(value: TranslationService(settings)),
        ChangeNotifierProvider.value(value: UiViewStateService()),
        Provider.value(value: storage),
        ChangeNotifierProvider.value(
          value: MapTileCacheService(appSettingsService: settings),
        ),
        ChangeNotifierProvider.value(value: TimeoutPredictionService(storage)),
        ChangeNotifierProvider.value(value: ImageCodecService(settings)),
        ChangeNotifierProvider.value(value: ReceivedImageStore()),
        ChangeNotifierProvider.value(value: MessageFilterService()),
        ChangeNotifierProvider.value(
          value: NetworkMapUploadService(
            connector: connector,
            settings: settings,
          ),
        ),
      ],
      child: MaterialApp(
        theme: MeshTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ChatsScreen(),
      ),
    ),
  );
  await _settle(tester);
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _notify(WidgetTester tester, _Connector connector) async {
  connector.notifyListeners();
  await tester.pump(const Duration(milliseconds: 60));
  await tester.pump();
}

Future<void> _close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(minutes: 1));
}

/// Chat names, top to bottom.
List<String> _names(WidgetTester tester) {
  final tiles = find.byType(ConversationTile);
  final rows = [
    for (final element in tiles.evaluate())
      (
        (element.renderObject! as RenderBox).localToGlobal(Offset.zero).dy,
        (element.widget as ConversationTile).conversation.name,
      ),
  ]..sort((a, b) => a.$1.compareTo(b.$1));
  return [for (final row in rows) row.$2];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('chats_screen_test');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  late _Connector connector;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    PlatformInfo.debugIsDesktopOverride = false;
    connector = _Connector();
    final view =
        TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    view.physicalSize = const Size(400, 1000);
    view.devicePixelRatio = 1;
  });

  tearDown(() {
    PlatformInfo.debugIsDesktopOverride = null;
    TestWidgetsFlutterBinding.instance.platformDispatcher.views.first.reset();
    connector.dispose();
  });

  testWidgets('people, rooms and channels share one list, newest first, with '
      'pinned chats on top', (tester) async {
    connector.addContact(0x10, 'Alice', messages: [(5, 'hello')]);
    connector.addContact(0x30, 'Zoe', favorite: true, messages: [(900, 'old')]);
    connector.addContact(0x50, 'Silent');
    connector.addContact(
      0x70,
      'Hilltop',
      type: advTypeRepeater,
      messages: [(1, 'cli')],
    );
    final room = connector.addContact(0x90, 'Lodge', type: advTypeRoom);
    connector.receive(
      room,
      'soup is on',
      minutesAgo: 30,
      author: Uint8List.fromList(_key(0x10).sublist(0, 4)),
    );
    connector.addChannel(0, 'Public');
    connector.post(0, 'Bob', 'anyone there?', minutesAgo: 10);
    connector.addChannel(1, '#quiet');
    await _open(tester, connector);

    expect(_names(tester), ['Zoe', 'Alice', 'Public', 'Lodge', '#quiet']);
    expect(find.text('hello'), findsOneWidget);
    expect(find.text('Bob: anyone there?'), findsOneWidget);
    expect(find.text('Alice: soup is on'), findsOneWidget);
    expect(find.text(_l10n.channels_timeMinutes(5)), findsOneWidget);

    // Pin a channel from its long-press sheet; it is stored for this radio.
    await tester.longPress(find.text('#quiet'));
    await _settle(tester);
    expect(find.text(_l10n.channels_editChannel), findsOneWidget);
    expect(find.text(_l10n.channels_deleteChannel), findsOneWidget);
    await tester.tap(find.text(_l10n.chats_pin));
    await _settle(tester);
    expect(_names(tester).take(2), ['Zoe', '#quiet']);
    expect(ChannelPinStore(connector.storageKeyHex).load(), {
      connector.slots[1].storageId,
    });

    await tester.longPress(find.text('#quiet'));
    await _settle(tester);
    await tester.tap(find.text(_l10n.chats_unpin));
    await _settle(tester);
    expect(_names(tester).last, '#quiet');
    await _close(tester);
  });

  testWidgets('previews name what a message carries and skip filtered ones', (
    tester,
  ) async {
    final alice = connector.addContact(0x10, 'Alice', messages: [(9, 'g:abc')]);
    final bob = connector.addContact(0x30, 'Bob');
    connector.receive(bob, 'see\nyou', isOutgoing: true);
    connector.addContact(0x50, 'Cat', messages: [(8, 'm:47.6,-122.3|Trail|')]);
    connector.addContact(
      0x70,
      'Dan',
      messages: [(7, '<${alice.publicKeyHex}:1:Alice>')],
    );
    connector.addChannel(0, 'Public');
    connector.post(0, 'Eve', 'good morning', minutesAgo: 5);
    connector.post(0, 'Spam', 'buy now', minutesAgo: 1, filterReason: 'manual');
    final filter = MessageFilterService();
    final retry = MessageRetryService();
    addTearDown(filter.dispose);
    addTearDown(retry.dispose);
    await tester.runAsync(filter.load);
    connector.initialize(
      retryService: retry,
      pathHistoryService: PathHistoryService(StorageService()),
      messageFilterService: filter,
    );
    await _open(tester, connector);

    expect(find.text(_l10n.notification_sentGif), findsOneWidget);
    expect(find.text('You: see you'), findsOneWidget);
    expect(
      find.text(_l10n.notification_sharedLocationNamed('Trail')),
      findsOneWidget,
    );
    expect(find.text(_l10n.contactShare_notification('Alice')), findsOneWidget);
    expect(find.text('Eve: good morning'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('chips narrow the list and the badge counts every chat', (
    tester,
  ) async {
    connector.addContact(
      0x10,
      'Alice',
      messages: [(5, 'hello')],
      unreadCount: 2,
    );
    connector.addContact(
      0x30,
      'Lodge',
      type: advTypeRoom,
      messages: [(6, 'soup')],
      unreadCount: 1,
    );
    connector.addContact(0x50, 'Read', messages: [(7, 'seen')]);
    connector.addChannel(0, 'Public', unread: 4);
    await _open(tester, connector);
    expect(
      find.descendant(of: find.byType(Badge), matching: find.text('7')),
      findsOneWidget,
    );

    Future<List<String>> pick(String label) async {
      await tester.tap(find.widgetWithText(ChoiceChip, label));
      await _settle(tester);
      return _names(tester);
    }

    expect(await pick(_l10n.chats_filterPeople), ['Alice', 'Lodge', 'Read']);
    expect(await pick(_l10n.nav_channels), ['Public']);
    expect(await pick(_l10n.contacts_unread), ['Alice', 'Lodge', 'Public']);

    await tester.tap(find.byIcon(Icons.more_vert));
    await _settle(tester);
    await tester.tap(find.text(_l10n.channels_markAllRead));
    await _settle(tester);
    expect(find.text(_l10n.chats_markAllReadConfirm), findsOneWidget);
    await tester.tap(find.text(_l10n.channels_markRead));
    await _settle(tester);
    expect(connector.getTotalUnreadCount(), 0);
    expect(find.text(_l10n.chats_noUnread), findsOneWidget);
    await _close(tester);
  });

  testWidgets('the order holds while a finger is on the list', (tester) async {
    connector.addContact(0x10, 'Alice', messages: [(5, 'hello')]);
    final bob = connector.addContact(0x30, 'Bob', messages: [(50, 'hey')]);
    await _open(tester, connector);
    expect(_names(tester), ['Alice', 'Bob']);

    final finger = await tester.startGesture(
      tester.getCenter(find.text('Alice')),
    );
    connector.receive(bob, 'urgent');
    connector.addChannel(0, 'Public');
    await _notify(tester, connector);
    expect(_names(tester), ['Alice', 'Bob']);
    expect(find.text('urgent'), findsOneWidget);

    await finger.up();
    await _settle(tester);
    expect(find.byType(ChatScreen), findsOneWidget);
    expect(
      tester.widget<ChatScreen>(find.byType(ChatScreen)).contact.name,
      'Alice',
    );
    Navigator.of(tester.element(find.byType(ChatScreen))).pop();
    await _settle(tester);
    expect(_names(tester), ['Bob', 'Alice', 'Public']);

    // A long press opens a sheet over the finger, which must not leave the
    // order held.
    await tester.longPress(find.text('Alice'));
    await _settle(tester);
    expect(find.text(_l10n.contact_info), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await _settle(tester);
    connector.receive(connector.people.first, 'back again');
    connector.receive(connector.people.first, 'and again', minutesAgo: -1);
    await _notify(tester, connector);
    expect(_names(tester), ['Alice', 'Bob', 'Public']);
    await _close(tester);
  });

  testWidgets('search finds names and messages and opens the message', (
    tester,
  ) async {
    final alice = connector.addContact(0x10, 'Alice');
    connector.receive(alice, 'the red canoe', minutesAgo: 500);
    for (var i = 0; i < 40; i++) {
      connector.receive(alice, 'filler $i', minutesAgo: 400 - i);
    }
    connector.addContact(0x30, 'Canoe Club');
    connector.addContact(0x50, 'Canoe Repeater', type: advTypeRepeater);
    connector.addChannel(0, 'Public');
    connector.post(0, 'Bob', 'canoe race today', minutesAgo: 100);
    connector.post(0, 'Spam', 'canoe', minutesAgo: 90, filterReason: 'manual');
    for (var i = 0; i < 40; i++) {
      connector.post(0, 'Bob', 'chatter $i', minutesAgo: 60 - i);
    }
    await _open(tester, connector);

    await tester.enterText(find.byType(TextField), 'can');
    await tester.pump(const Duration(milliseconds: 100));
    expect(connector.historyReads, 0, reason: 'waits for typing to stop');
    await tester.enterText(find.byType(TextField), 'canoe');
    await _settle(tester);
    // One contact with messages, read once although the query changed.
    expect(connector.historyReads, 1);
    await tester.enterText(find.byType(TextField), 'cano');
    await _settle(tester);
    expect(connector.historyReads, 1);

    expect(_names(tester), ['Canoe Club']);
    final results = tester
        .widgetList<ChatSearchResultRow>(find.byType(ChatSearchResultRow))
        .map((row) => '${row.chatName}/${row.entry.sender}/${row.entry.text}');
    expect(results, [
      'Public/Bob/canoe race today',
      'Alice/Alice/the red canoe',
    ]);

    Finder bubble(String text) => find
        .ancestor(
          of: find.textContaining(text, findRichText: true),
          matching: find.byType(MessageBubbleFrame),
        )
        .hitTestable();

    await tester.tap(find.byType(ChatSearchResultRow).last);
    await _settle(tester);
    await _settle(tester);
    expect(find.byType(ChatScreen), findsOneWidget);
    expect(bubble('the red canoe'), findsWidgets);
    Navigator.of(tester.element(find.byType(ChatScreen))).pop();
    await _settle(tester);

    // The search is still there, for the next result.
    await tester.tap(find.byType(ChatSearchResultRow).first);
    await _settle(tester);
    await _settle(tester);
    expect(find.byType(ChannelChatScreen), findsOneWidget);
    expect(bubble('canoe race today'), findsWidgets);
    Navigator.of(tester.element(find.byType(ChannelChatScreen))).pop();
    await _settle(tester);

    await tester.enterText(find.byType(TextField), 'nothing like it');
    await _settle(tester);
    expect(find.text(_l10n.chats_nothingFound), findsOneWidget);
    await tester.tap(find.byTooltip(_l10n.common_clearSearch));
    await _settle(tester);
    expect(_names(tester), ['Public', 'Alice']);
    await _close(tester);
  });

  testWidgets('search results follow changes to the chats and messages', (
    tester,
  ) async {
    final alice = connector.addContact(
      0x10,
      'Alice',
      messages: [(9, 'old canoe')],
    );
    connector.addChannel(0, 'Public');
    connector.post(0, 'Bob', 'canoe race', minutesAgo: 20);
    await _open(tester, connector);
    List<String> results() => [
      for (final row in tester.widgetList<ChatSearchResultRow>(
        find.byType(ChatSearchResultRow),
      ))
        row.entry.text,
    ];

    await tester.enterText(find.byType(TextField), 'canoe');
    await _settle(tester);
    expect(results(), ['old canoe', 'canoe race']);

    // In the chat, one message is deleted and another one sent.
    await tester.tap(find.byType(ChatSearchResultRow).first);
    await _settle(tester);
    connector.direct[alice.publicKeyHex]!.clear();
    connector.receive(alice, 'new canoe', isOutgoing: true);
    Navigator.of(tester.element(find.byType(ChatScreen))).pop();
    await _settle(tester);
    expect(results(), ['new canoe', 'canoe race']);

    // A message arrives in a chat that was already there.
    connector.post(0, 'Bob', 'canoe found', minutesAgo: -1);
    await _notify(tester, connector);
    await tester.pump(const Duration(seconds: 2));
    await _settle(tester);
    expect(results(), ['canoe found', 'new canoe', 'canoe race']);

    // A busy channel reads the history once, not once per message.
    final reads = connector.historyReads;
    for (var i = 2; i < 12; i++) {
      connector.post(0, 'Bob', 'paddle $i', minutesAgo: -i);
      await _notify(tester, connector);
    }
    await tester.pump(const Duration(seconds: 2));
    await _settle(tester);
    expect(connector.historyReads - reads, lessThanOrEqualTo(4));
    expect(results(), ['canoe found', 'new canoe', 'canoe race']);

    // A chat arrives with a sync, and a channel is deleted.
    connector.addContact(0x30, 'Carl', messages: [(1, 'canoe for sale')]);
    connector.slots.clear();
    await _notify(tester, connector);
    await tester.tap(find.text('Public').first);
    await tester.pump();
    expect(find.byType(ChannelChatScreen, skipOffstage: false), findsNothing);
    await _settle(tester);
    expect(results(), ['new canoe', 'canoe for sale']);
    await _close(tester);
  });

  testWidgets('a contact sync is not mistaken for having no chats', (
    tester,
  ) async {
    connector.addChannel(0, 'Public');
    connector.loadingContacts = true;
    await _open(tester, connector);
    await tester.tap(find.widgetWithText(ChoiceChip, _l10n.chats_filterPeople));
    await _settle(tester);
    expect(find.text(_l10n.chats_noPeople), findsNothing);
    await tester.enterText(find.byType(TextField), 'canoe');
    await _settle(tester);
    expect(find.text(_l10n.chats_nothingFound), findsNothing);

    connector.loadingContacts = false;
    await _notify(tester, connector);
    expect(find.text(_l10n.chats_nothingFound), findsOneWidget);
    await tester.tap(find.byTooltip(_l10n.common_clearSearch));
    await _settle(tester);
    expect(find.text(_l10n.chats_noPeople), findsOneWidget);
    await _close(tester);
  });

  testWidgets('switching tabs from a page on top of Chats leaves one screen', (
    tester,
  ) async {
    connector.addContact(0x10, 'Alice');
    await _open(tester, connector);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    // Stands in for the map opened with "Show on map".
    navigator.push(
      MaterialPageRoute<void>(builder: (_) => const Text('map page')),
    );
    await _settle(tester);
    switchMainTab(
      tester.element(find.text('map page')),
      mainTabContacts,
      from: mainTabMap,
    );
    await _settle(tester);
    expect(find.byType(ContactsScreen), findsOneWidget);
    expect(find.byType(ChatsScreen, skipOffstage: false), findsNothing);
    expect(navigator.canPop(), isFalse);
    await _close(tester);
  });

  testWidgets('the + button writes to a contact, and an empty app says so', (
    tester,
  ) async {
    connector.addContact(0x10, 'Alice');
    connector.addContact(0x30, 'Hilltop', type: advTypeRepeater);
    await _open(tester, connector);
    expect(find.text(_l10n.chats_empty), findsOneWidget);
    expect(find.text(_l10n.chats_emptyHint), findsOneWidget);

    // A new user's only channel, with nothing in it yet.
    connector.addChannel(0, 'Public');
    await _notify(tester, connector);
    expect(_names(tester), ['Public']);
    expect(find.text(_l10n.chats_emptyHint), findsOneWidget);

    await tester.tap(find.byTooltip(_l10n.chats_new));
    await _settle(tester);
    expect(find.text(_l10n.channels_addChannel), findsOneWidget);
    expect(find.text(_l10n.addContact_title), findsOneWidget);
    await tester.tap(find.text(_l10n.chats_messageContact));
    await _settle(tester);
    expect(find.text('Hilltop'), findsNothing);
    await tester.tap(find.text('Alice'));
    await _settle(tester);
    expect(find.byType(ChatScreen), findsOneWidget);
    await _close(tester);
  });

  testWidgets('pinning from further down shows the pinned chat, and the sheet '
      'names it', (tester) async {
    for (var i = 0; i < 20; i++) {
      connector.addChannel(i, 'Channel ${i.toString().padLeft(2, '0')}');
    }
    await _open(tester, connector);
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await _settle(tester);
    await tester.longPress(find.text('Channel 12'));
    await _settle(tester);
    expect(
      find.descendant(
        of: find.byType(BottomSheetHeader),
        matching: find.text('Channel 12'),
      ),
      findsOneWidget,
    );
    await tester.tap(find.text(_l10n.chats_pin));
    await _settle(tester);
    expect(_names(tester).first, 'Channel 12');
    expect(find.text(_l10n.listFilter_all).hitTestable(), findsOneWidget);
    await _close(tester);
  });

  testWidgets('a channel added from Chats opens', (tester) async {
    connector.addChannel(0, 'Public');
    await _open(tester, connector);
    await tester.tap(find.byTooltip(_l10n.chats_new));
    await _settle(tester);
    await tester.tap(find.text(_l10n.channels_addChannel));
    await _settle(tester);
    await tester.tap(find.text(_l10n.channels_joinHashtagChannel));
    await _settle(tester);
    // The field is ready to type in.
    tester.testTextInput.enterText('weather');
    await _settle(tester);
    await tester.tap(find.text(_l10n.common_add));
    await _settle(tester);

    final chat = tester.widget<ChannelChatScreen>(
      find.byType(ChannelChatScreen),
    );
    expect(chat.channel.name, '#weather');
    expect(connector.added.single.name, '#weather');
    await _close(tester);
  });

  testWidgets('a search result shows the time its message was sent', (
    tester,
  ) async {
    final sent = DateTime(2023, 5, 6, 8, 33);
    connector.addChannel(0, 'Public');
    (connector.inChannel[0] ??= []).add(
      ChannelMessage(
        senderName: 'Bob',
        text: 'meet on the ridge',
        timestamp: sent,
        receivedAt: _now,
        isOutgoing: false,
        status: ChannelMessageStatus.sent,
        channelIndex: 0,
      ),
    );
    await _open(tester, connector);
    await tester.enterText(find.byType(TextField), 'ridge');
    await _settle(tester);
    final row = tester.widget<ChatSearchResultRow>(
      find.byType(ChatSearchResultRow),
    );
    expect(row.entry.time, sent);
    await _close(tester);
  });

  testWidgets('the Public channel header does not say Public twice', (
    tester,
  ) async {
    connector
        .addChannel(0, 'Public')
        .psk
        .setAll(0, Channel.parsePskHex(Channel.publicChannelPsk));
    await _open(tester, connector);
    await tester.tap(find.text('Public'));
    await _settle(tester);
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Public')),
      findsOneWidget,
    );
    await _close(tester);
  });

  test(
    'a pin follows its channel to a new key and is stored per radio',
    () async {
      final pins = ChannelPinStore('a0a1a2a3a4a5');
      await pins.setPinned('old', true);
      await pins.replace('old', 'new');
      await pins.replace('missing', 'other');
      expect(pins.load(), {'new'});
      expect(ChannelPinStore('b0b1b2b3b4b5').load(), isEmpty);
      await pins.setPinned('new', false);
      expect(pins.load(), isEmpty);
    },
  );
}
