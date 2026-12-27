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
import 'package:meshcore_open/helpers/channel_sender_contact.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/community.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
import 'package:meshcore_open/screens/channels_screen.dart';
import 'package:meshcore_open/screens/chat_screen.dart';
import 'package:meshcore_open/screens/share_channel_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/services/image_codec_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/network_map/network_map_upload_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/received_image_store.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/timeout_prediction_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/channel_message_store.dart';
import 'package:meshcore_open/storage/channel_store.dart';
import 'package:meshcore_open/storage/community_store.dart';
import 'package:meshcore_open/storage/contact_store.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/utils/channel_qr.dart';
import 'package:meshcore_open/widgets/channel_sender_sheet.dart';
import 'package:meshcore_open/widgets/message_bubble_frame.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';
import 'package:meshcore_open/widgets/qr_code_display.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));
final _radioKey = Uint8List.fromList(List<int>.generate(32, (i) => 0xA0 + i));
final _radioHex = pubKeyToHex(_radioKey);
final _aliceKey = Uint8List.fromList(List<int>.generate(32, (i) => 0x10 + i));
final _psk = Uint8List.fromList(List<int>.generate(16, (i) => 0x40 + i));
final _at = DateTime(2023, 11, 14, 22, 13);
final _community = Community(
  id: 'c1',
  name: 'Hikers',
  secret: Uint8List.fromList(List<int>.generate(32, (i) => i)),
  createdAt: _at,
);
final _communityPsk = Channel.deriveCommunityPublicPsk(_community.secret);

/// An offline radio with a private, a public and a community channel. Alice
/// is a contact and Bob is not; both wrote in the private channel.
Future<void> _seed() async {
  await (ContactStore()..setPublicKeyHex = _radioHex).saveContacts([
    Contact(
      publicKey: _aliceKey,
      name: 'Alice',
      type: advTypeChat,
      pathLength: 1,
      path: Uint8List.fromList([0x22]),
      lastSeen: _at,
    ),
  ]);
  final channels = [
    Channel(index: 0, name: 'Base & Camp', psk: _psk),
    Channel(
      index: 1,
      name: 'Public',
      psk: Channel.parsePskHex(Channel.publicChannelPsk),
    ),
    Channel(index: 2, name: 'Hikers Public', psk: _communityPsk),
  ];
  final store = ChannelStore()..setPublicKeyHex = _radioHex;
  await store.saveChannels(channels);
  await store.saveSlotChannelIds({
    for (final c in channels) c.index: c.storageId!,
  });
  await (CommunityStore()..setPublicKeyHex = _radioHex).saveCommunities([
    _community,
  ]);
  await (ChannelMessageStore()..setPublicKeyHex = _radioHex)
      .saveChannelMessages(channels.first.storageId!, [
        for (final (i, name) in ['Alice', 'Bob'].indexed)
          ChannelMessage(
            senderName: name,
            text: 'Hello from the ridge $i',
            timestamp: _at.add(Duration(minutes: i)),
            isOutgoing: false,
            status: ChannelMessageStatus.sent,
            channelIndex: 0,
          ),
      ]);
  await LastRadioStore().save(
    LastRadio(
      publicKeyHex: _radioHex,
      name: 'Base',
      transport: LastRadio.transportBle,
      bleRemoteId: 'AA:BB:CC:DD:EE:FF',
      savedAt: _at,
    ),
  );
  ChannelMessageStore().forgetArchive();
}

class _ConnectedConnector extends MeshCoreConnector {
  final added = <Channel>[];

  @override
  bool get isConnected => true;

  @override
  bool get hasLoadedChannels => true;

  @override
  Future<void> getChannels({int? maxChannels, bool force = false}) async {}

  @override
  Future<void> setChannel(int index, String name, Uint8List psk) async =>
      added.add(Channel(index: index, name: name, psk: psk));
}

/// Offline, with Bob heard advertising.
class _HeardBobConnector extends MeshCoreConnector {
  @override
  List<Contact> get discoveredContacts => [
    Contact(
      publicKey: Uint8List(32)..[0] = 7,
      name: 'Bob',
      type: advTypeChat,
      pathLength: -1,
      path: Uint8List(0),
      lastSeen: _at,
    ),
  ];
}

/// Connected, with a full contact table holding Alice. Adding Bob fails.
class _FullTableConnector extends _HeardBobConnector {
  final calls = <String>[];

  @override
  bool get isConnected => true;

  @override
  int get maxContacts => 1;

  @override
  List<Contact> get contacts => [
    Contact(
      publicKey: _aliceKey,
      name: 'Alice',
      type: advTypeChat,
      pathLength: 1,
      path: Uint8List.fromList([0x22]),
      lastSeen: _at,
    ),
  ];

  @override
  Future<void> removeContact(
    Contact contact, {
    bool keepMessages = false,
  }) async => calls.add('remove ${contact.name}');

  @override
  Future<bool> importDiscoveredContact(Contact contact) async {
    calls.add('add ${contact.name}');
    if (contact.name == 'Bob') throw TimeoutException('no reply');
    return true;
  }
}

Future<void> _pump(
  WidgetTester tester,
  Widget Function(MeshCoreConnector connector) home, {
  MeshCoreConnector? connector,
}) async {
  connector ??= MeshCoreConnector();
  addTearDown(connector.dispose);
  await tester.runAsync(connector.restoreLastRadio);
  final storage = StorageService();
  final settings = AppSettingsService();
  await tester.runAsync(() async {
    await settings.loadSettings();
    // Connected tests would otherwise get the network map prompt.
    await settings.setNetworkMapPromptShown(true);
  });
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: connector),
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
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: home(connector),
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

Future<void> _pumpChat(WidgetTester tester, {MeshCoreConnector? connector}) =>
    _pump(
      tester,
      (c) => ChannelChatScreen(
        channel: c.channels.firstWhere((channel) => channel.index == 0),
      ),
      connector: connector,
    );

Future<void> _clear(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

ScannedChannel? _shownCode(WidgetTester tester) => parseChannelQr(
  tester.widget<QrCodeDisplay>(find.byType(QrCodeDisplay)).data,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('share_channel_test');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    ChannelMessageStore().forgetArchive();
    await _seed();
  });

  testWidgets('the long-press sheet shares a private channel and copies its '
      'link', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    await _pump(tester, (_) => const ChannelsScreen());
    await tester.longPress(find.text('Base & Camp'));
    await _settle(tester);
    await tester.tap(find.text(_l10n.shareChannel_title));
    await _settle(tester);

    expect(find.text(_l10n.shareChannel_warning), findsOneWidget);
    expect(_shownCode(tester)?.name, 'Base & Camp');
    expect(_shownCode(tester)?.psk, _psk);
    await tester.tap(find.text(_l10n.shareChannel_copyLink));
    await _settle(tester);
    expect(parseChannelQr(copied!)?.psk, _psk);
    expect(find.text(_l10n.shareChannel_linkCopied), findsOneWidget);
    await _clear(tester);
  });

  for (final name in ['Public', 'Hikers Public']) {
    testWidgets('$name has no Share channel', (tester) async {
      await _pump(tester, (_) => const ChannelsScreen());
      await tester.longPress(find.text(name).first);
      await _settle(tester);
      expect(find.text(_l10n.channels_editChannel), findsOneWidget);
      expect(find.text(_l10n.shareChannel_title), findsNothing);
      await _clear(tester);
    });
  }

  testWidgets('creating a private channel offers to share it', (tester) async {
    final connector = _ConnectedConnector();
    await _pump(tester, (_) => const ChannelsScreen(), connector: connector);
    await tester.tap(find.byType(FloatingActionButton));
    await _settle(tester);
    await tester.ensureVisible(find.text(_l10n.channels_createPrivateChannel));
    await _settle(tester);
    await tester.tap(find.text(_l10n.channels_createPrivateChannel));
    await _settle(tester);
    await tester.drag(
      find.text(_l10n.channels_createPrivateChannel),
      const Offset(0, -300),
    );
    await _settle(tester);
    await tester.enterText(
      find.widgetWithText(TextField, _l10n.channels_channelName),
      'Night crew',
    );
    await tester.tap(find.text(_l10n.common_create));
    await _settle(tester);
    await tester.tap(find.text(_l10n.common_share));
    await _settle(tester);

    expect(find.byType(ShareChannelScreen), findsOneWidget);
    expect(_shownCode(tester)?.name, 'Night crew');
    expect(_shownCode(tester)?.psk, connector.added.single.psk);
    await _clear(tester);
  });

  testWidgets('an empty Manage Communities offers to scan or create one', (
    tester,
  ) async {
    await (CommunityStore()..setPublicKeyHex = _radioHex).saveCommunities([]);
    final connector = _ConnectedConnector();
    await _pump(tester, (_) => const ChannelsScreen(), connector: connector);
    await tester.tap(find.byIcon(Icons.more_vert).hitTestable().first);
    await _settle(tester);
    await tester.tap(find.text(_l10n.community_manageCommunities));
    await _settle(tester);
    expect(find.text(_l10n.channels_scanQrCode), findsOneWidget);
    await tester.ensureVisible(find.text(_l10n.community_create));
    await _settle(tester);
    await tester.tap(find.text(_l10n.community_create));
    await _settle(tester);
    // The Add Channel sheet, with Create Community already open.
    expect(find.text(_l10n.channels_addChannel), findsOneWidget);
    expect(
      find.widgetWithText(TextField, _l10n.community_name, skipOffstage: false),
      findsOneWidget,
    );
    await _clear(tester);
  });

  testWidgets('the channel chat menu opens Share channel', (tester) async {
    await _pumpChat(tester);
    await tester.tap(find.byIcon(Icons.more_vert).hitTestable().first);
    await _settle(tester);
    await tester.tap(find.text(_l10n.shareChannel_title));
    await _settle(tester);
    expect(_shownCode(tester)?.psk, _psk);
    await _clear(tester);
  });

  Finder avatar(String name) =>
      find.byWidgetPredicate((w) => w is AvatarCircle && w.name == name);

  testWidgets("tapping a contact's picture opens a direct chat", (
    tester,
  ) async {
    await _pumpChat(tester);
    await tester.tap(avatar('Alice'), warnIfMissed: false);
    await _settle(tester);
    expect(find.text(_l10n.chat_messagePrivately), findsOneWidget);
    expect(find.text(_l10n.discoveredContacts_addContact), findsNothing);
    await tester.tap(find.text(_l10n.chat_messagePrivately));
    await _settle(tester);
    expect(find.byType(ChatScreen), findsOneWidget);
    await _clear(tester);
  });

  testWidgets("tapping a heard sender's name offers Add to contacts, off "
      'while offline', (tester) async {
    await _pumpChat(tester, connector: _HeardBobConnector());
    await tester.tap(find.text('Bob'));
    await _settle(tester);
    final row = find.ancestor(
      of: find.text(_l10n.discoveredContacts_addContact),
      matching: find.byType(ListTile),
    );
    expect(tester.widget<ListTile>(row).enabled, isFalse);
    await _clear(tester);
  });

  testWidgets('a failed add on a full radio puts the replaced contact back', (
    tester,
  ) async {
    final connector = _FullTableConnector();
    await _pump(
      tester,
      (_) => Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => addChannelSenderToContacts(context, 'Bob'),
            child: const Text('add'),
          ),
        ),
      ),
      connector: connector,
    );
    await tester.tap(find.text('add'));
    await _settle(tester);
    await tester.tap(find.text('Alice'));
    await _settle(tester);
    await tester.tap(find.text(_l10n.chat_replaceContactConfirm));
    await _settle(tester);
    expect(connector.calls, ['remove Alice', 'add Bob', 'add Alice']);
    expect(find.text(_l10n.contacts_contactImportFailed), findsOneWidget);
    await _clear(tester);
  });

  testWidgets('the picture target is 48x48, moves nothing, and leaves long '
      'press to the bubble', (tester) async {
    await _pumpChat(tester);
    final picture = tester.getRect(avatar('Bob'));
    expect(picture.size, const Size.square(32));
    final bubble = tester.getRect(
      find.ancestor(
        of: find.text('Bob'),
        matching: find.byType(MessageBubbleFrame),
      ),
    );
    expect(bubble.left, picture.right + 6);

    // Below the drawn circle but inside the target.
    await tester.tapAt(picture.topLeft + const Offset(16, 46));
    await _settle(tester);
    expect(find.text(_l10n.chat_messagePrivately), findsOneWidget);
    Navigator.of(tester.element(find.text(_l10n.chat_messagePrivately))).pop();
    await _settle(tester);

    // The target overlaps the bubble's edge.
    await tester.longPressAt(bubble.topLeft + const Offset(6, 20));
    await _settle(tester);
    expect(find.text(_l10n.chat_selectMessages), findsOneWidget);

    // While selecting, a tap on the picture picks the message.
    await tester.tap(find.text(_l10n.chat_selectMessages));
    await _settle(tester);
    expect(
      tester
          .widgetList<ChannelSenderTapArea>(find.byType(ChannelSenderTapArea))
          .every((w) => w.onTap == null),
      isTrue,
    );
    await _clear(tester);
  });
}
