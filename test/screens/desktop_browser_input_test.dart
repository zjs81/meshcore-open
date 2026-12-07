import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/link_handler.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
import 'package:meshcore_open/screens/channels_screen.dart';
import 'package:meshcore_open/screens/chat_screen.dart';
import 'package:meshcore_open/screens/contacts_screen.dart';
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
import 'package:meshcore_open/widgets/right_click_menu_area.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));
final _radioKey = Uint8List.fromList(List<int>.generate(32, (i) => 0xA0 + i));
final _radioHex = pubKeyToHex(_radioKey);
final _aliceKey = Uint8List.fromList(List<int>.generate(32, (i) => 0x10 + i));
final _psk = Uint8List.fromList(List<int>.generate(16, (i) => 0x40 + i));

const _text = 'The ridge trail is washed out past the second bridge';

class _ConnectedConnector extends MeshCoreConnector {
  @override
  bool get isConnected => true;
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
  await (ContactStore()..setPublicKeyHex = _radioHex).saveContacts([alice]);
  final channel = Channel(index: 0, name: 'Base Camp', psk: _psk);
  final channelStore = ChannelStore()..setPublicKeyHex = _radioHex;
  await channelStore.saveChannels([channel]);
  await channelStore.saveSlotChannelIds({0: channel.storageId!});
  await (ChannelMessageStore()..setPublicKeyHex = _radioHex)
      .saveChannelMessages(channel.storageId!, [
        ChannelMessage(
          senderName: 'Bob',
          text: _text,
          timestamp: at,
          isOutgoing: false,
          status: ChannelMessageStatus.sent,
          channelIndex: 0,
        ),
      ]);
  await (MessageStore()..setPublicKeyHex = _radioHex)
      .saveMessages(alice.publicKeyHex, [
        Message(
          senderKey: _aliceKey,
          text: _text,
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

Future<void> _pump(
  WidgetTester tester,
  Widget Function(MeshCoreConnector connector) home, {
  bool connected = false,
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

Future<void> _clear(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

Future<void> _rightClick(
  WidgetTester tester,
  Offset position, {
  Offset drift = Offset.zero,
}) async {
  final gesture = await tester.startGesture(
    position,
    buttons: kSecondaryMouseButton,
    kind: PointerDeviceKind.mouse,
  );
  await tester.pump();
  // A click can move the pointer a few pixels.
  if (drift != Offset.zero) {
    await gesture.moveTo(position + drift / 2);
    await gesture.moveTo(position + drift);
  }
  await gesture.up();
  await _settle(tester);
}

Future<void> _drag(
  WidgetTester tester,
  Offset from,
  PointerDeviceKind kind,
) async {
  final gesture = await tester.startGesture(from, kind: kind);
  for (var i = 1; i <= 6; i++) {
    await gesture.moveTo(from + Offset(-20.0 * i, 0));
    await tester.pump(const Duration(milliseconds: 16));
  }
  await gesture.up();
  await _settle(tester);
}

Offset _textCenter(WidgetTester tester) => tester.getCenter(
  find.textContaining('ridge trail', findRichText: true).first,
);

enum _Platform {
  desktopBrowser,
  desktopApp,
  mobileBrowser,
  androidApp,
  // A desktop target with a touch main pointer: Android tablets showing the
  // desktop site. It must behave like a mobile browser.
  touchDesktopBrowser,
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync(
    'desktop_browser_input_test',
  );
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

  void usePlatform(_Platform platform) {
    final web =
        platform == _Platform.desktopBrowser ||
        platform == _Platform.mobileBrowser ||
        platform == _Platform.touchDesktopBrowser;
    final desktopTarget =
        platform == _Platform.desktopBrowser ||
        platform == _Platform.desktopApp ||
        platform == _Platform.touchDesktopBrowser;
    PlatformInfo.debugIsWebOverride = web;
    PlatformInfo.debugIsDesktopOverride = platform == _Platform.desktopApp;
    PlatformInfo.debugFinePointerOverride =
        platform != _Platform.touchDesktopBrowser;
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

  for (final platform in _Platform.values) {
    final desktop =
        platform == _Platform.desktopBrowser ||
        platform == _Platform.desktopApp;
    final swipe = platform != _Platform.desktopApp;

    testWidgets(
      'channel message right-click and selection (${platform.name})',
      (tester) async {
        usePlatform(platform);
        await _pump(
          tester,
          (connector) => ChannelChatScreen(channel: connector.channels.single),
        );

        expect(
          find.byType(SelectableText),
          desktop ? findsOneWidget : findsNothing,
        );

        await _rightClick(tester, _textCenter(tester));
        expect(
          RightClickMenuArea.debugBrowserMenuOff,
          platform == _Platform.desktopBrowser,
        );
        expect(
          find.byType(BottomSheet),
          desktop ? findsOneWidget : findsNothing,
        );
        if (desktop) {
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await _settle(tester);
          expect(find.byType(BottomSheet), findsNothing);
        }

        await _rightClick(
          tester,
          tester.getCenter(find.text('Bob')),
          drift: const Offset(4, 3),
        );
        expect(
          RightClickMenuArea.debugBrowserMenuOff,
          platform == _Platform.desktopBrowser,
        );
        expect(
          find.byType(BottomSheet),
          desktop ? findsOneWidget : findsNothing,
        );

        debugDefaultTargetPlatformOverride = null;
        await _clear(tester);
      },
    );

    testWidgets('channel message swipe to reply (${platform.name})', (
      tester,
    ) async {
      usePlatform(platform);
      final replying = find.text(_l10n.chat_replyingTo('Bob'));
      Future<void> pumpChat() => _pump(
        tester,
        (connector) => ChannelChatScreen(channel: connector.channels.single),
        connected: true,
      );

      // A mouse drag on the text selects it in a desktop browser.
      await pumpChat();
      await _drag(tester, _textCenter(tester), PointerDeviceKind.mouse);
      expect(
        replying,
        swipe && platform != _Platform.desktopBrowser
            ? findsOneWidget
            : findsNothing,
      );

      await pumpChat();
      await _drag(
        tester,
        tester.getCenter(find.text('Bob')),
        PointerDeviceKind.mouse,
      );
      expect(replying, swipe ? findsOneWidget : findsNothing);

      await pumpChat();
      await _drag(tester, _textCenter(tester), PointerDeviceKind.touch);
      expect(replying, swipe ? findsOneWidget : findsNothing);

      debugDefaultTargetPlatformOverride = null;
      await _clear(tester);
    });

    testWidgets('touch long-press on message text (${platform.name})', (
      tester,
    ) async {
      usePlatform(platform);
      await _pump(
        tester,
        (connector) => ChannelChatScreen(channel: connector.channels.single),
      );

      // On desktop a touch long-press on selectable text selects a word, as
      // in the desktop apps; elsewhere it opens the message menu.
      await tester.longPressAt(_textCenter(tester));
      await _settle(tester);
      expect(find.byType(BottomSheet), desktop ? findsNothing : findsOneWidget);

      debugDefaultTargetPlatformOverride = null;
      await _clear(tester);
    });

    if (desktop) {
      testWidgets('right-click on selected message text (${platform.name})', (
        tester,
      ) async {
        // As in the running app: SelectableText clears its selection on
        // focus loss only while resumed.
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        usePlatform(platform);
        await _pump(
          tester,
          (connector) => ChannelChatScreen(channel: connector.channels.single),
        );
        final browser = platform == _Platform.desktopBrowser;
        final onWord =
            tester.getTopLeft(
              find.textContaining('ridge trail', findRichText: true).first,
            ) +
            const Offset(50, 8);
        Future<void> expectSheet() async {
          expect(find.byType(BottomSheet), findsOneWidget);
          expect(RightClickMenuArea.debugBrowserMenuOff, browser);
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await _settle(tester);
          expect(find.byType(BottomSheet), findsNothing);
        }

        // With nothing selected, every right-click opens the sheet, even
        // though a right-click selects the word under it.
        await _rightClick(tester, onWord);
        await expectSheet();
        await _rightClick(tester, onWord);
        await expectSheet();

        // The browser menu (with Copy) instead of the sheet; the desktop
        // app keeps the sheet.
        await _drag(
          tester,
          onWord + const Offset(100, 0),
          PointerDeviceKind.mouse,
        );
        await _rightClick(tester, onWord);
        if (browser) {
          expect(find.byType(BottomSheet), findsNothing);
          expect(RightClickMenuArea.debugBrowserMenuOff, isFalse);
        } else {
          await expectSheet();
        }

        // The sheet takes focus, which clears the selection.
        await _rightClick(tester, tester.getCenter(find.text('Bob')));
        await expectSheet();
        await _rightClick(tester, onWord);
        await expectSheet();

        // A selection made after a right-click counts.
        for (var i = 0; i < 3; i++) {
          await tester.tapAt(onWord, kind: PointerDeviceKind.mouse);
          await tester.pump(const Duration(milliseconds: 50));
        }
        await _settle(tester);
        await _rightClick(tester, onWord);
        if (browser) {
          expect(find.byType(BottomSheet), findsNothing);
        } else {
          await expectSheet();
        }

        debugDefaultTargetPlatformOverride = null;
        await _clear(tester);
      });
    }

    if (desktop) {
      testWidgets('Tab skips message text (${platform.name})', (tester) async {
        usePlatform(platform);
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => Column(
                  children: [
                    const TextField(key: Key('first'), autofocus: true),
                    LinkHandler.buildLinkifyText(
                      context: context,
                      text: _text,
                      style: const TextStyle(),
                      onSecondaryTap: () {},
                    ),
                    const TextField(key: Key('second')),
                  ],
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
        expect(
          tester
              .widget<EditableText>(
                find.descendant(
                  of: find.byKey(const Key('second')),
                  matching: find.byType(EditableText),
                ),
              )
              .focusNode
              .hasFocus,
          isTrue,
        );

        debugDefaultTargetPlatformOverride = null;
        await _clear(tester);
      });

      testWidgets(
        'a new text or style drops the selection (${platform.name})',
        (tester) async {
          usePlatform(platform);
          var menus = 0;
          Widget build(String text, {Color? color}) => MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => LinkHandler.buildLinkifyText(
                  context: context,
                  text: text,
                  style: TextStyle(color: color),
                  onSecondaryTap: () => menus++,
                ),
              ),
            ),
          );
          await tester.pumpWidget(build(_text));
          final onWord =
              tester.getTopLeft(find.byType(SelectableText)) +
              const Offset(50, 8);
          Future<void> select() => _drag(
            tester,
            onWord + const Offset(100, 0),
            PointerDeviceKind.mouse,
          );

          // For example a sent message that turns red when it fails.
          await select();
          await tester.pumpWidget(build(_text, color: Colors.red));
          await _rightClick(tester, onWord);
          expect(menus, 1);

          await select();
          await tester.pumpWidget(
            build('Another message about the ridge trail'),
          );
          await _rightClick(tester, onWord);
          expect(menus, 2);

          debugDefaultTargetPlatformOverride = null;
          await _clear(tester);
        },
      );
    }

    testWidgets('DM message right-click and selection (${platform.name})', (
      tester,
    ) async {
      usePlatform(platform);
      await _pump(
        tester,
        (connector) => ChatScreen(contact: connector.contacts.single),
      );

      expect(
        find.byType(SelectableText),
        desktop ? findsOneWidget : findsNothing,
      );
      await _rightClick(tester, _textCenter(tester));
      expect(
        RightClickMenuArea.debugBrowserMenuOff,
        platform == _Platform.desktopBrowser,
      );
      expect(find.byType(BottomSheet), desktop ? findsOneWidget : findsNothing);
      if (desktop) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _settle(tester);
        expect(find.byType(BottomSheet), findsNothing);
      }

      debugDefaultTargetPlatformOverride = null;
      await _clear(tester);
    });

    testWidgets('contact and channel row right-click (${platform.name})', (
      tester,
    ) async {
      usePlatform(platform);
      await _pump(tester, (_) => const ContactsScreen());
      await _rightClick(tester, tester.getCenter(find.text('Alice')));
      expect(
        RightClickMenuArea.debugBrowserMenuOff,
        platform == _Platform.desktopBrowser,
      );
      expect(find.byType(BottomSheet), desktop ? findsOneWidget : findsNothing);

      await _clear(tester);
      await _pump(tester, (_) => const ChannelsScreen());
      await _rightClick(tester, tester.getCenter(find.text('Base Camp')));
      expect(
        RightClickMenuArea.debugBrowserMenuOff,
        platform == _Platform.desktopBrowser,
      );
      expect(find.byType(BottomSheet), desktop ? findsOneWidget : findsNothing);

      debugDefaultTargetPlatformOverride = null;
      await _clear(tester);
    });
  }
}
