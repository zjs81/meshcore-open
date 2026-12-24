import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message_reply.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/screens/chat_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/services/image_codec_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/received_image_store.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/timeout_prediction_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/chat_composer.dart';
import 'package:meshcore_open/widgets/message_bubble_frame.dart';
import 'package:meshcore_open/widgets/message_reply_quote.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

/// Reply in direct and room chats: menu, swipe, composer quote, byte counter
/// and the quote in the bubble.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('room_scroll_test');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  setUp(() {
    PlatformInfo.debugIsDesktopOverride = false;
    addTearDown(() => PlatformInfo.debugIsDesktopOverride = null);
    final view =
        TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    view.physicalSize = const Size(400, 800);
    view.devicePixelRatio = 1.0;
  });
  tearDown(
    () => TestWidgetsFlutterBinding.instance.platformDispatcher.views.first
        .reset(),
  );

  testWidgets('the menu starts a reply that is counted, sent and quoted', (
    tester,
  ) async {
    final (connector, contact) = await _open(tester, advTypeChat);
    _receive(connector, contact, 'lunch today?');
    await _settle(tester);

    await tester.longPress(_bubble('lunch today?'));
    await _settle(tester);
    await tester.tap(find.widgetWithText(ListTile, _l10n.chat_reply));
    await _settle(tester);
    final composerQuote = find.byType(ChatComposerQuote);
    expect(composerQuote, findsOne);
    expect(find.text(_l10n.chat_replyingTo(contact.name)), findsOne);

    await tester.tap(find.byTooltip(_l10n.chat_cancelReply));
    await _settle(tester);
    expect(composerQuote, findsNothing);

    await tester.longPress(_bubble('lunch today?'));
    await _settle(tester);
    await tester.tap(find.widgetWithText(ListTile, _l10n.chat_reply));
    await _settle(tester);

    final prefix = '@[${contact.name}] ';
    final limit = maxContactMessageBytes();
    await tester.enterText(find.byType(TextField), 'x' * 300);
    await _settle(tester);
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.text, hasLength(limit - prefix.length));
    expect(find.text('$limit / $limit'), findsOne);

    await tester.enterText(find.byType(TextField), 'sounds good');
    await _settle(tester);
    await tester.tap(find.byTooltip(_l10n.chat_sendMessageTo(contact.name)));
    await _settle(tester);
    expect(composerQuote, findsNothing);
    final sent = connector.getMessages(contact).last;
    expect(sent.text, '${prefix}sounds good');
    expect(sent.bodyText, 'sounds good');
    expect(_quoteIn(_bubble('sounds good')), findsOne);
    expect(find.textContaining(prefix, findRichText: true), findsNothing);
    await _tearDown(tester);
  });

  testWidgets('a swipe replies and tapping the quote goes to the original', (
    tester,
  ) async {
    final (connector, room) = await _open(tester, advTypeRoom);
    _receive(connector, room, 'the original');
    for (var i = 0; i < 25; i++) {
      _receive(connector, room, 'filler $i');
    }
    _receive(connector, room, '@[${room.name}] early reply');
    await _settle(tester);

    final last = connector.getMessages(room).last;
    expect(last.replyTo?.text, 'filler 24');
    await tester.drag(_bubble('filler 24'), const Offset(-120, 0));
    await _settle(tester);
    expect(find.text(_l10n.chat_replyingTo(room.name)), findsOne);

    final original = connector
        .getMessages(room)
        .firstWhere((m) => m.text == 'the original');
    await connector.sendMessage(
      room,
      '@[${room.name}] late answer',
      replyTo: MessageReply(
        messageId: original.messageId,
        senderName: room.name,
        text: original.text,
      ),
    );
    await _settle(tester);
    expect(_text('the original').evaluate(), hasLength(1));
    await tester.tap(_quoteIn(_bubble('late answer')));
    await _settle(tester);
    await _settle(tester);
    expect(_bubble('the original').hitTestable(), findsOne);
    await _tearDown(tester);
  });

  testWidgets('the quote wraps at the largest text sizes', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MeshTheme.dark(),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(2)),
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 180,
              child: MessageReplyQuote(
                reply: MessageReply(
                  messageId: 'a',
                  senderName: 'A rather long node name' * 2,
                  text: 'm:47.6,-122.3|Trailhead|',
                ),
                textScale: 1.8,
              ),
            ),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text(_l10n.chat_location), findsOne);
  });
}

Finder _text(String text) => find.textContaining(text, findRichText: true);

Finder _bubble(String text) => find
    .ancestor(of: _text(text), matching: find.byType(MessageBubbleFrame))
    .last;

Finder _quoteIn(Finder bubble) =>
    find.descendant(of: bubble, matching: find.byType(MessageReplyQuote));

var _timestamp = 1700000000;

void _receive(MeshCoreConnector connector, Contact from, String text) {
  connector.handleFrameForTest(
    ReviewFrames.contactMessage(
      senderPublicKey: from.publicKey,
      text: text,
      timestampSecs: _timestamp++,
    ),
  );
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _tearDown(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(minutes: 1));
}

Future<(MeshCoreConnector, Contact)> _open(
  WidgetTester tester,
  int type,
) async {
  final (connector, providers, _) = _shared ??= await _connect(tester);
  final contact = connector.contacts.firstWhere((c) => c.type == type);
  connector.clearMessagesForContact(contact);
  await tester.runAsync(() async {
    await connector.flushPendingWrites();
    // Lets a batched notify started outside the fake clock go out.
    await Future<void>.delayed(const Duration(milliseconds: 200));
  });
  await tester.pumpWidget(
    MultiProvider(
      providers: providers,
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
        home: ChatScreen(contact: contact),
      ),
    ),
  );
  await _settle(tester);
  return (connector, contact);
}

/// One review-radio connection shared by the tests: reconnecting it in the
/// same run does not resend the contact list.
(MeshCoreConnector, List<SingleChildWidget>, AppSettingsService)? _shared;

Future<(MeshCoreConnector, List<SingleChildWidget>, AppSettingsService)>
_connect(WidgetTester tester) async {
  final storage = StorageService();
  final connector = MeshCoreConnector();
  final retry = MessageRetryService();
  final settings = AppSettingsService();
  final translation = TranslationService(settings);
  await tester.runAsync(() async {
    await settings.loadSettings();
    connector.initialize(
      retryService: retry,
      pathHistoryService: PathHistoryService(storage),
      appSettingsService: settings,
      translationService: translation,
    );
    connector.reviewRadioFactoryForTest = () => ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      ackDelay: const Duration(milliseconds: 50),
      replyDelay: const Duration(seconds: 20),
    );
    await connector.connectReview();
    final end = DateTime.now().add(const Duration(seconds: 8));
    while (!connector.contacts.any((c) => c.type == advTypeRoom) &&
        DateTime.now().isBefore(end)) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
    // Let the connect-time message sync finish so test frames are not held.
    await Future<void>.delayed(const Duration(milliseconds: 500));
  });
  expect(connector.contacts.any((c) => c.type == advTypeRoom), isTrue);

  return (
    connector,
    <SingleChildWidget>[
      ChangeNotifierProvider.value(value: connector),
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
    ],
    settings,
  );
}
