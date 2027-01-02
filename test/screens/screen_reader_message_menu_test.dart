import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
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
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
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

final _l10n = lookupAppLocalizations(const Locale('en'));

/// With a screen reader, a message is one element as large as its bubble, and
/// holding it opens the menu.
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

  // TalkBack and VoiceOver turn "double tap and hold" into a touch in the
  // middle of what they just read.
  Future<void> holdWhatIsRead(WidgetTester tester, String text) async {
    final read = find.semantics.byPredicate(
      (node) => node.label.contains(text),
    );
    final node = read.evaluate().single;
    var rect = node.rect;
    for (SemanticsNode? n = node; n != null; n = n.parent) {
      if (n.transform case final transform?) {
        rect = MatrixUtils.transformRect(transform, rect);
      }
    }
    await tester.longPressAt(rect.center);
    await _settle(tester);
  }

  for (final text in ['ok', 'see https://example.org']) {
    testWidgets('a screen reader opens the menu of a message: $text', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      final (connector, contact) = await _open(tester, advTypeChat);
      _receive(connector, contact, text);
      await _settle(tester);

      await holdWhatIsRead(tester, text.split(' ').first);
      expect(find.widgetWithText(ListTile, _l10n.chat_reply), findsOne);
      semantics.dispose();
      await _tearDown(tester);
    });
  }

  testWidgets('a screen reader opens the menu of a channel message', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final (connector, _) = await _open(tester, advTypeChat);
    final channel = connector.channels.first;
    await _show(tester, ChannelChatScreen(channel: channel));
    connector.handleFrameForTest(
      ReviewFrames.channelMessage(
        channelIndex: channel.index,
        sender: 'Maya',
        message: 'ok',
        timestampSecs: _timestamp++,
      ),
    );
    await _settle(tester);

    await holdWhatIsRead(tester, 'ok');
    expect(find.widgetWithText(ListTile, _l10n.chat_reply), findsOne);
    semantics.dispose();
    await _tearDown(tester);
  });
}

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
  final (connector, _, _) = _shared ??= await _connect(tester);
  final contact = connector.contacts.firstWhere((c) => c.type == type);
  connector.clearMessagesForContact(contact);
  await tester.runAsync(() async {
    await connector.flushPendingWrites();
    // Lets a batched notify started outside the fake clock go out.
    await Future<void>.delayed(const Duration(milliseconds: 200));
  });
  await _show(tester, ChatScreen(contact: contact));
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

Future<void> _show(WidgetTester tester, Widget screen) async {
  await tester.pumpWidget(
    MultiProvider(
      providers: _shared!.$2,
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
        home: screen,
      ),
    ),
  );
  await _settle(tester);
}
