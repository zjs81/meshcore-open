import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/image_codec_support.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
import 'package:meshcore_open/screens/chat_screen.dart';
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
import 'package:meshcore_open/storage/contact_store.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/message_bubble_frame.dart';
import 'package:meshcore_open/widgets/message_hover_actions.dart';
import 'package:meshcore_open/widgets/received_image_message.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));
final _radioKey = Uint8List.fromList(List<int>.generate(32, (i) => 0xA0 + i));
final _radioHex = pubKeyToHex(_radioKey);
final _aliceKey = Uint8List.fromList(List<int>.generate(32, (i) => 0x10 + i));
final _roomKey = Uint8List.fromList(List<int>.generate(32, (i) => 0x30 + i));
final _psk = Uint8List.fromList(List<int>.generate(16, (i) => 0x40 + i));
const _png1x1 =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8DwHwAFAAH/q842iQAAAABJRU5ErkJggg==';

const _incoming = 'The ridge trail is washed out past the second bridge';
const _outgoing = 'Heard it here with two hops';
const _room = 'Net check at nine tonight';
const _short = 'Copy';

class _ConnectedConnector extends MeshCoreConnector {
  @override
  bool get isConnected => true;
}

enum _Platform { desktopApp, desktopBrowser, androidApp, mobileBrowser }

void _usePlatform(_Platform platform) {
  final web =
      platform == _Platform.desktopBrowser ||
      platform == _Platform.mobileBrowser;
  final desktopTarget =
      platform == _Platform.desktopApp || platform == _Platform.desktopBrowser;
  PlatformInfo.debugIsWebOverride = web;
  PlatformInfo.debugIsDesktopOverride = platform == _Platform.desktopApp;
  PlatformInfo.debugFinePointerOverride = platform != _Platform.mobileBrowser;
  debugDefaultTargetPlatformOverride = desktopTarget
      ? TargetPlatform.macOS
      : TargetPlatform.android;
  addTearDown(() {
    PlatformInfo.debugIsWebOverride = null;
    PlatformInfo.debugIsDesktopOverride = null;
    PlatformInfo.debugFinePointerOverride = null;
    debugDefaultTargetPlatformOverride = null;
  });
}

Future<void> _seed() async {
  final at = DateTime(2023, 11, 14, 22, 13);
  final alice = Contact(
    publicKey: _aliceKey,
    name: 'Alice',
    type: advTypeChat,
    pathLength: 1,
    path: Uint8List.fromList([0x22]),
    lastSeen: at,
  );
  final room = Contact(
    publicKey: _roomKey,
    name: 'Hilltop',
    type: advTypeRoom,
    pathLength: 1,
    path: Uint8List.fromList([0x33]),
    lastSeen: at,
  );
  await (ContactStore()..setPublicKeyHex = _radioHex).saveContacts([
    alice,
    room,
  ]);
  final channel = Channel(index: 0, name: 'Base Camp', psk: _psk);
  final channelStore = ChannelStore()..setPublicKeyHex = _radioHex;
  await channelStore.saveChannels([channel]);
  await channelStore.saveSlotChannelIds({0: channel.storageId!});
  await (ChannelMessageStore()..setPublicKeyHex = _radioHex)
      .saveChannelMessages(channel.storageId!, [
        ChannelMessage(
          senderName: 'Cy',
          text: _short,
          timestamp: at.subtract(const Duration(minutes: 1)),
          isOutgoing: false,
          status: ChannelMessageStatus.sent,
          channelIndex: 0,
        ),
        ChannelMessage(
          senderName: 'Bob',
          text: _incoming,
          timestamp: at,
          isOutgoing: false,
          status: ChannelMessageStatus.sent,
          channelIndex: 0,
        ),
        ChannelMessage(
          senderName: 'Base',
          text: _outgoing,
          timestamp: at.add(const Duration(minutes: 1)),
          isOutgoing: true,
          status: ChannelMessageStatus.sent,
          channelIndex: 0,
        ),
      ]);
  final messages = MessageStore()..setPublicKeyHex = _radioHex;
  await messages.saveMessages(alice.publicKeyHex, [
    Message(
      senderKey: _aliceKey,
      text: _incoming,
      timestamp: at,
      isOutgoing: false,
      status: MessageStatus.delivered,
    ),
  ]);
  await messages.saveMessages(room.publicKeyHex, [
    Message(
      senderKey: _roomKey,
      text: _room,
      timestamp: at,
      isOutgoing: false,
      status: MessageStatus.delivered,
    ),
  ]);
  await LastRadioStore().save(
    LastRadio(
      publicKeyHex: _radioHex,
      name: 'Base',
      transport: LastRadio.transportBle,
      bleRemoteId: 'AA:BB:CC:DD:EE:FF',
      savedAt: at,
    ),
  );
  ChannelMessageStore().forgetArchive();
  MessageStore().forgetArchive();
}

Future<MeshCoreConnector> _pump(
  WidgetTester tester,
  Widget Function(MeshCoreConnector connector) home, {
  bool connected = true,
  ReceivedImageStore? imageStore,
}) async {
  final connector = connected ? _ConnectedConnector() : MeshCoreConnector();
  addTearDown(connector.dispose);
  await tester.runAsync(connector.restoreLastRadio);
  final storage = StorageService();
  final settings = AppSettingsService();
  await tester.runAsync(settings.loadSettings);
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
        ChangeNotifierProvider.value(value: imageStore ?? ReceivedImageStore()),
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
  return connector;
}

Future<void> _pumpChannel(
  WidgetTester tester, {
  bool connected = true,
  ReceivedImageStore? imageStore,
}) => _pump(
  tester,
  (connector) => ChannelChatScreen(channel: connector.channels.single),
  connected: connected,
  imageStore: imageStore,
);

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _clear(WidgetTester tester) async {
  debugDefaultTargetPlatformOverride = null;
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

Finder _text(String text) => find.textContaining(text, findRichText: true);

/// The hover actions of the message that shows [content].
Finder _actionsOf(Finder content) =>
    find.ancestor(of: content, matching: find.byType(MessageHoverActions));

bool _shown(WidgetTester tester, Finder content) => tester
    .widgetList<AnimatedOpacity>(
      find.descendant(
        of: _actionsOf(content),
        matching: find.byType(AnimatedOpacity),
      ),
    )
    .every((widget) => widget.opacity == 1);

/// A button beside the message: built and placed (it fits).
Finder _button(Finder content, String tooltip) => find
    .descendant(of: _actionsOf(content), matching: find.byTooltip(tooltip))
    .hitTestable();

Rect _bubbleRect(WidgetTester tester, Finder content) => tester.getRect(
  find.ancestor(of: content, matching: find.byType(MessageBubbleFrame)).first,
);

Future<TestGesture> _mouse(WidgetTester tester) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await mouse.addPointer(location: Offset.zero);
  addTearDown(mouse.removePointer);
  return mouse;
}

Future<void> _hover(WidgetTester tester, TestGesture mouse, Finder at) async {
  await mouse.moveTo(tester.getCenter(at.first));
  await _settle(tester);
}

void _expectButtons(
  WidgetTester tester,
  Finder content, {
  required bool reply,
}) {
  expect(_shown(tester, content), isTrue);
  expect(_button(content, _l10n.chat_reply), reply ? findsOne : findsNothing);
  expect(_button(content, _l10n.contacts_moreOptions), findsOne);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('hover_actions_test');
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
    MessageStore().forgetArchive();
    await _seed();
  });

  for (final platform in _Platform.values) {
    testWidgets('mouse hover shows the buttons, touch does not '
        '(${platform.name})', (tester) async {
      _usePlatform(platform);
      await _pumpChannel(tester);
      final incoming = _text(_incoming);
      final outgoing = _text(_outgoing);
      expect(_shown(tester, incoming), isFalse);
      expect(_shown(tester, outgoing), isFalse);

      await tester.tapAt(tester.getCenter(incoming));
      await _settle(tester);
      expect(_shown(tester, incoming), isFalse);

      final mouse = await _mouse(tester);
      await _hover(tester, mouse, find.text('Bob'));
      _expectButtons(tester, incoming, reply: true);
      expect(_shown(tester, outgoing), isFalse);

      // Moving from the bubble to its buttons keeps them.
      await _hover(
        tester,
        mouse,
        _button(incoming, _l10n.contacts_moreOptions),
      );
      expect(_shown(tester, incoming), isTrue);

      await _hover(tester, mouse, outgoing);
      _expectButtons(tester, outgoing, reply: true);
      expect(_shown(tester, incoming), isFalse);

      await _clear(tester);
    });
  }

  testWidgets('offline hides Reply', (tester) async {
    _usePlatform(_Platform.desktopApp);
    await _pumpChannel(tester, connected: false);
    final mouse = await _mouse(tester);
    await _hover(tester, mouse, _text(_incoming));
    _expectButtons(tester, _text(_incoming), reply: false);
    await _hover(tester, mouse, _text(_outgoing));
    _expectButtons(tester, _text(_outgoing), reply: false);
    await _clear(tester);
  });

  testWidgets('direct chats and rooms show Reply and More options', (
    tester,
  ) async {
    _usePlatform(_Platform.desktopBrowser);
    await _pump(
      tester,
      (connector) => ChatScreen(
        contact: connector.contacts.firstWhere((c) => c.name == 'Alice'),
      ),
    );
    final mouse = await _mouse(tester);
    await _hover(tester, mouse, _text(_incoming));
    _expectButtons(tester, _text(_incoming), reply: true);

    await tester.tap(_button(_text(_incoming), _l10n.contacts_moreOptions));
    await _settle(tester);
    expect(find.byType(BottomSheet), findsOne);
    await _clear(tester);

    await _pump(
      tester,
      (connector) => ChatScreen(
        contact: connector.contacts.firstWhere((c) => c.name == 'Hilltop'),
      ),
    );
    await _hover(tester, mouse, _text(_room));
    _expectButtons(tester, _text(_room), reply: true);
    await _clear(tester);
  });

  testWidgets('image messages show More options only', (tester) async {
    _usePlatform(_Platform.desktopApp);
    final imageStore = ReceivedImageStore();
    final channel = Channel(index: 0, name: 'Base Camp', psk: _psk);
    await tester.runAsync(
      () => imageStore.registerOutgoing(
        channelIndex: 0,
        channelId: channel.storageId,
        senderPrefix: 0x1234,
        imgId: 1,
        previewPng: Uint8List.fromList(base64Decode(_png1x1)),
        rate: AeicRatePoint.ft32,
        chunkCount: 2,
        synthesized: true,
        payloadBytes: 156,
      ),
    );
    await _pumpChannel(tester, imageStore: imageStore);
    final image = find.byType(ReceivedImageMessage);
    expect(image, findsOne);

    final mouse = await _mouse(tester);
    await _hover(tester, mouse, image);
    _expectButtons(tester, image, reply: false);

    await tester.tap(_button(image, _l10n.contacts_moreOptions));
    await _settle(tester);
    expect(find.text(_l10n.receivedImage_packetInfo), findsOne);
    await _clear(tester);
  });

  testWidgets('Reply starts a reply and More options opens the menu', (
    tester,
  ) async {
    _usePlatform(_Platform.desktopApp);
    await _pumpChannel(tester);
    final incoming = _text(_incoming);
    final mouse = await _mouse(tester);
    await _hover(tester, mouse, incoming);
    await tester.tap(
      _button(incoming, _l10n.chat_reply),
      kind: PointerDeviceKind.mouse,
    );
    await _settle(tester);
    expect(find.text(_l10n.chat_replyingTo('Bob')), findsOne);

    await _hover(tester, mouse, incoming);
    await tester.tap(
      _button(incoming, _l10n.contacts_moreOptions),
      kind: PointerDeviceKind.mouse,
    );
    await _settle(tester);
    expect(find.byType(BottomSheet), findsOne);
    expect(find.text(_l10n.chat_selectMessages), findsOne);
    await _clear(tester);
  });

  testWidgets('the buttons are not Tab stops', (tester) async {
    _usePlatform(_Platform.desktopBrowser);
    await _pumpChannel(tester);
    final mouse = await _mouse(tester);
    await _hover(tester, mouse, _text(_incoming));
    expect(_shown(tester, _text(_incoming)), isTrue);

    final stops = FocusManager.instance.rootScope.traversalDescendants.where(
      (node) =>
          node.context?.findAncestorWidgetOfExactType<MessageHoverActions>() !=
          null,
    );
    expect(stops, isEmpty);
    await _clear(tester);
  });

  for (final platform in [_Platform.desktopApp, _Platform.desktopBrowser]) {
    testWidgets('screen readers reach the buttons (${platform.name})', (
      tester,
    ) async {
      _usePlatform(platform);
      final semantics = tester.ensureSemantics();
      await _pumpChannel(tester);
      final incoming = _text(_incoming);

      // macOS, Windows and Linux do not report a screen reader to Flutter:
      // the hidden buttons still work from the semantics tree.
      expect(_shown(tester, incoming), isFalse);
      expect(find.semantics.byLabel(_l10n.chat_reply), findsExactly(3));
      expect(
        find.semantics.byLabel(_l10n.contacts_moreOptions),
        findsExactly(3),
      );

      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(accessibleNavigation: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
      await _settle(tester);
      expect(_shown(tester, incoming), isTrue);
      expect(_shown(tester, _text(_outgoing)), isTrue);

      tester.semantics.tap(find.semantics.byLabel(_l10n.chat_reply).first);
      await _settle(tester);
      expect(find.text(_l10n.chat_replyingTo('Cy')), findsOne);

      tester.semantics.tap(
        find.semantics.byLabel(_l10n.contacts_moreOptions).first,
      );
      await _settle(tester);
      expect(find.byType(BottomSheet), findsOne);

      semantics.dispose();
      await _clear(tester);
    });
  }

  testWidgets('the Android app gets no new semantics nodes', (tester) async {
    _usePlatform(_Platform.androidApp);
    final semantics = tester.ensureSemantics();
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(accessibleNavigation: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await _pumpChannel(tester);

    expect(_shown(tester, _text(_incoming)), isFalse);
    expect(find.semantics.byLabel(_l10n.chat_reply), findsNothing);
    expect(find.semantics.byLabel(_l10n.contacts_moreOptions), findsNothing);

    // Shown to a mouse, still outside the semantics tree.
    final mouse = await _mouse(tester);
    await _hover(tester, mouse, _text(_incoming));
    expect(_shown(tester, _text(_incoming)), isTrue);
    expect(find.semantics.byLabel(_l10n.chat_reply), findsNothing);

    semantics.dispose();
    await _clear(tester);
  });

  testWidgets('a mobile browser screen reader gets the buttons', (
    tester,
  ) async {
    _usePlatform(_Platform.mobileBrowser);
    final semantics = tester.ensureSemantics();
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(accessibleNavigation: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await _pumpChannel(tester);

    expect(_shown(tester, _text(_incoming)), isTrue);
    expect(find.semantics.byLabel(_l10n.chat_reply), findsExactly(3));
    expect(find.semantics.byLabel(_l10n.contacts_moreOptions), findsExactly(3));

    tester.semantics.tap(
      find.semantics.byLabel(_l10n.contacts_moreOptions).first,
    );
    await _settle(tester);
    expect(find.byType(BottomSheet), findsOne);

    semantics.dispose();
    await _clear(tester);
  });

  testWidgets('accessibility focus on a button shows them (desktop app)', (
    tester,
  ) async {
    _usePlatform(_Platform.desktopApp);
    final semantics = tester.ensureSemantics();
    await _pumpChannel(tester);
    List<bool> shown() => [
      for (final text in [_short, _incoming, _outgoing])
        _shown(tester, _text(text)),
    ];
    expect(shown(), [false, false, false]);

    // The first message's buttons.
    final reply = find.semantics.byLabel(_l10n.chat_reply).evaluate().first;
    final more = find.semantics
        .byLabel(_l10n.contacts_moreOptions)
        .evaluate()
        .first;
    void act(SemanticsNode node, SemanticsAction action) =>
        node.owner!.performAction(node.id, action);

    act(reply, SemanticsAction.didGainAccessibilityFocus);
    await _settle(tester);
    expect(shown(), [true, false, false]);

    // Focus moving to the other button keeps them, whichever event is first.
    act(more, SemanticsAction.didGainAccessibilityFocus);
    act(reply, SemanticsAction.didLoseAccessibilityFocus);
    await _settle(tester);
    expect(shown(), [true, false, false]);

    act(more, SemanticsAction.didLoseAccessibilityFocus);
    await _settle(tester);
    expect(shown(), [false, false, false]);

    semantics.dispose();
    await _clear(tester);
  });

  testWidgets('More options from a screen reader does not leave them shown', (
    tester,
  ) async {
    _usePlatform(_Platform.desktopApp);
    final semantics = tester.ensureSemantics();
    await _pumpChannel(tester);
    final short = _text(_short);
    final more = find.semantics
        .byLabel(_l10n.contacts_moreOptions)
        .evaluate()
        .first;
    more.owner!.performAction(
      more.id,
      SemanticsAction.didGainAccessibilityFocus,
    );
    await _settle(tester);
    expect(_shown(tester, short), isTrue);

    // The sheet removes the button's node, so the desktop engines send no
    // lose focus event.
    more.owner!.performAction(more.id, SemanticsAction.tap);
    await _settle(tester);
    expect(find.byType(BottomSheet), findsOne);
    await tester.tap(find.text(_l10n.common_copy).last);
    await _settle(tester);
    expect(find.byType(BottomSheet), findsNothing);
    expect(_shown(tester, short), isFalse);

    semantics.dispose();
    await _clear(tester);
  });

  testWidgets('screen readers read a message before its buttons', (
    tester,
  ) async {
    _usePlatform(_Platform.desktopApp);
    final semantics = tester.ensureSemantics();
    await _pumpChannel(tester);

    final order = <String>[];
    for (final node in tester.semantics.simulatedAccessibilityTraversal()) {
      // Selectable message text is the node's value.
      final label = '${node.label}\n${node.value}';
      final token = node.label == _l10n.chat_reply
          ? 'reply'
          : node.label == _l10n.contacts_moreOptions
          ? 'more'
          : label.contains(_short)
          ? 'short'
          : label.contains(_incoming)
          ? 'incoming'
          : label.contains(_outgoing)
          ? 'outgoing'
          : null;
      if (token != null && (order.isEmpty || order.last != token)) {
        order.add(token);
      }
    }
    expect(order, [
      'short',
      'reply',
      'more',
      'incoming',
      'reply',
      'more',
      'outgoing',
      'reply',
      'more',
    ]);

    semantics.dispose();
    await _clear(tester);
  });

  testWidgets('each message gets the buttons that fit beside it', (
    tester,
  ) async {
    _usePlatform(_Platform.androidApp);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final mouse = await _mouse(tester);
    final short = _text(_short);
    final long = _text(_incoming);

    tester.view.physicalSize = const Size(320, 800);
    await _pumpChannel(tester);
    await _hover(tester, mouse, short);
    _expectButtons(tester, short, reply: true);
    await _hover(tester, mouse, long);
    _expectButtons(tester, long, reply: false);
    await _clear(tester);

    // No room for one: phones keep the bubble's width and show none.
    tester.view.physicalSize = const Size(300, 800);
    await _pumpChannel(tester);
    final phoneWidth = _bubbleRect(tester, long).width;
    await _hover(tester, mouse, short);
    _expectButtons(tester, short, reply: true);
    await _hover(tester, mouse, long);
    expect(_shown(tester, long), isTrue);
    expect(_button(long, _l10n.chat_reply), findsNothing);
    expect(_button(long, _l10n.contacts_moreOptions), findsNothing);
    await _clear(tester);

    // The desktop app narrows that bubble to keep More options.
    _usePlatform(_Platform.desktopApp);
    await _pumpChannel(tester);
    expect(_bubbleRect(tester, long).width, lessThan(phoneWidth));
    await _hover(tester, mouse, long);
    _expectButtons(tester, long, reply: false);
    await _clear(tester);
  });

  testWidgets('hover moves nothing and hidden buttons take no taps', (
    tester,
  ) async {
    _usePlatform(_Platform.desktopApp);
    tester.view.physicalSize = const Size(300, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpChannel(tester);
    final contents = [_text(_short), _text(_incoming), _text(_outgoing)];
    final before = [for (final c in contents) _bubbleRect(tester, c)];

    // Touch taps where the short message's hidden buttons are.
    final bubble = before.first;
    for (final x in [bubble.right + 24, bubble.right + 68]) {
      await tester.tapAt(Offset(x, bubble.top + 20));
      await _settle(tester);
    }
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text(_l10n.chat_replyingTo('Cy')), findsNothing);

    final mouse = await _mouse(tester);
    for (final content in contents) {
      await _hover(tester, mouse, content);
      expect(_shown(tester, content), isTrue);
      expect([for (final c in contents) _bubbleRect(tester, c)], before);
    }
    await _clear(tester);
  });

  testWidgets('a touch hover from a browser does not show them', (
    tester,
  ) async {
    _usePlatform(_Platform.mobileBrowser);
    await _pumpChannel(tester);
    final incoming = _text(_incoming);
    final touch = await tester.createGesture();
    await touch.addPointer(location: Offset.zero);
    addTearDown(touch.removePointer);
    // The web engine turns a touch's pointerleave into a touch hover.
    await touch.moveTo(tester.getCenter(incoming.first));
    await _settle(tester);
    expect(_shown(tester, incoming), isFalse);
    await _clear(tester);
  });

  for (final platform in [_Platform.mobileBrowser, _Platform.androidApp]) {
    testWidgets('a pen tap does not show them (${platform.name})', (
      tester,
    ) async {
      _usePlatform(platform);
      await _pumpChannel(tester);
      final incoming = _text(_incoming);
      final outgoing = _text(_outgoing);
      final pen = await tester.createGesture(kind: PointerDeviceKind.stylus);
      Future<void> tap(Offset at) async {
        await pen.down(at);
        await tester.pump();
        await pen.up();
        await tester.pump();
        // The web engine turns the pen's pointerleave into a hover where it
        // lifted.
        if (platform == _Platform.mobileBrowser) await pen.moveTo(at);
        await _settle(tester);
      }

      // The engines add the pen where it first touches down.
      final first = tester.getCenter(incoming.first);
      await pen.addPointer(location: first);
      addTearDown(pen.removePointer);
      await tap(first);
      expect(_shown(tester, incoming), isFalse);

      // On later taps, they send a synthesized hover where it touches down.
      final second = tester.getCenter(outgoing.first);
      await tester.sendEventToBinding(
        PointerHoverEvent(
          kind: PointerDeviceKind.stylus,
          position: second,
          synthesized: true,
        ),
      );
      await tap(second);
      expect(_shown(tester, outgoing), isFalse);

      await pen.moveTo(second + const Offset(5, 0));
      await _settle(tester);
      expect(_shown(tester, outgoing), isTrue);
      await _clear(tester);
    });
  }

  testWidgets('a pen drag that lifts over another message does not show them', (
    tester,
  ) async {
    _usePlatform(_Platform.mobileBrowser);
    await _pumpChannel(tester);
    final incoming = _text(_incoming);
    final outgoing = _text(_outgoing);
    final start = tester.getCenter(incoming.first);
    final end = tester.getCenter(outgoing.first);
    final pen = await tester.createGesture(kind: PointerDeviceKind.stylus);
    await pen.addPointer(location: start);
    addTearDown(pen.removePointer);
    await pen.down(start);
    await tester.pump();
    await pen.moveTo(end);
    await tester.pump();
    await pen.up();
    await tester.pump();
    // The browser's hover where the pen lifted.
    await pen.moveTo(end);
    await _settle(tester);
    expect(_shown(tester, outgoing), isFalse);

    await pen.moveTo(end + const Offset(5, 0));
    await _settle(tester);
    expect(_shown(tester, outgoing), isTrue);
    await _clear(tester);
  });

  testWidgets('a mouse entering with a button pressed does not show them', (
    tester,
  ) async {
    _usePlatform(_Platform.desktopApp);
    await _pumpChannel(tester);
    final incoming = _text(_incoming);
    final mouse = await _mouse(tester);
    final target = tester.getCenter(incoming.first);
    await mouse.down(Offset(target.dx, 4));
    await mouse.moveTo(target);
    await _settle(tester);
    expect(_shown(tester, incoming), isFalse);
    await mouse.up();
    await _clear(tester);
  });

  testWidgets('selecting messages hides the buttons', (tester) async {
    _usePlatform(_Platform.desktopApp);
    final semantics = tester.ensureSemantics();
    await _pumpChannel(tester);
    final incoming = _text(_incoming);
    final mouse = await _mouse(tester);
    await _hover(tester, mouse, incoming);
    await tester.tap(
      _button(incoming, _l10n.contacts_moreOptions),
      kind: PointerDeviceKind.mouse,
    );
    await _settle(tester);
    await tester.tap(find.text(_l10n.chat_selectMessages));
    await _settle(tester);
    expect(find.text(_l10n.chat_selectedCount(1)), findsOne);

    await _hover(tester, mouse, _text(_outgoing));
    expect(_shown(tester, _text(_outgoing)), isFalse);
    await _hover(tester, mouse, incoming);
    expect(_shown(tester, incoming), isFalse);

    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(accessibleNavigation: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await _settle(tester);
    expect(_shown(tester, incoming), isFalse);
    expect(find.semantics.byLabel(_l10n.chat_reply), findsNothing);
    expect(find.semantics.byLabel(_l10n.contacts_moreOptions), findsNothing);

    semantics.dispose();
    await _clear(tester);
  });

  testWidgets('a drag hides the buttons until the mouse moves again', (
    tester,
  ) async {
    // Android with a mouse, where a drag on the row can reply.
    _usePlatform(_Platform.androidApp);
    await _pumpChannel(tester);
    final incoming = _text(_incoming);
    final mouse = await _mouse(tester);
    await _hover(tester, mouse, incoming);
    expect(_shown(tester, incoming), isTrue);

    final start = tester.getCenter(incoming.first);
    await mouse.down(start);
    for (var i = 1; i <= 3; i++) {
      await mouse.moveTo(start + Offset(-10.0 * i, 0));
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(_shown(tester, incoming), isFalse);
    await mouse.up();
    await _settle(tester);
    expect(_shown(tester, incoming), isFalse);

    await mouse.moveBy(const Offset(4, 0));
    await _settle(tester);
    expect(_shown(tester, incoming), isTrue);
    await _clear(tester);
  });
}
