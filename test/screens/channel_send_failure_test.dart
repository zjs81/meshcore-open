import 'dart:async';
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
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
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
import 'package:meshcore_open/widgets/emoji_picker.dart';
import 'package:meshcore_open/widgets/message_bubble_frame.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

/// A channel send the radio never confirms is shown as failed on the
/// message and must not also escape as an uncaught error.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('channel_send_failure');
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

  testWidgets('channel sends the radio does not confirm show as failed '
      'and raise no uncaught error', (tester) async {
    final (connector, providers) = await _connect(tester);
    final channel = connector.channels[0];
    await _pump(tester, providers, ChannelChatScreen(channel: channel));
    List<ChannelMessage> sent() => connector
        .getChannelMessages(channel)
        .where((m) => m.isOutgoing && m.text == 'never confirmed')
        .toList();
    bool allFailed(int count) =>
        sent().length == count &&
        sent().every((m) => m.status == ChannelMessageStatus.failed);

    // Reaction
    final incoming = connector
        .getChannelMessages(channel)
        .lastWhere((m) => !m.isOutgoing);
    await tester.longPress(_bubble(incoming.text));
    await _settle(tester);
    await tester.tap(find.text(_l10n.chat_addReaction));
    await _settle(tester);
    await tester.tap(find.text(EmojiPicker.quickEmojis.first).first);
    await _pumpUntil(tester, () => connector.channelTextFrames == 1);
    expect(connector.channelTextFrames, 1);

    // Send
    await tester.enterText(find.byType(TextField), 'never confirmed');
    await _settle(tester);
    await tester.tap(find.byTooltip(_l10n.chat_sendMessage));
    await _pumpUntil(tester, () => allFailed(1));
    expect(allFailed(1), isTrue);
    expect(find.byTooltip(_l10n.messageStatus_failedChannel), findsOneWidget);

    // Resend; the send cooldown runs on wall-clock time.
    final cooledDown = DateTime.now().add(const Duration(seconds: 1));
    await _pumpUntil(tester, () => DateTime.now().isAfter(cooledDown));
    await tester.longPress(_bubble('never confirmed'));
    await _settle(tester);
    await tester.tap(find.text(_l10n.chat_resend));
    await _pumpUntil(tester, () => allFailed(2));
    expect(allFailed(2), isTrue);
    expect(find.byTooltip(_l10n.messageStatus_failedChannel), findsNWidgets(2));
    await _tearDown(tester);
  });
}

Finder _bubble(String text) => find.ancestor(
  of: find.textContaining(text, findRichText: true).first,
  matching: find.byType(MessageBubbleFrame),
);

/// Pumps until [done]. The connector waits up to 3 s of wall-clock time for
/// the radio to be quiet before it sends, so fake time alone is not enough.
Future<void> _pumpUntil(WidgetTester tester, bool Function() done) async {
  final end = DateTime.now().add(const Duration(seconds: 15));
  while (!done() && DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  await _settle(tester);
}

Future<void> _pump(
  WidgetTester tester,
  List<SingleChildWidget> providers,
  Widget home,
) async {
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
        home: home,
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

Future<void> _tearDown(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(minutes: 1));
}

/// A review radio that never confirms a channel text send, as when the
/// link drops or the firmware does not answer within its timeout.
class _UnconfirmedChannelSendConnector extends MeshCoreConnector {
  int channelTextFrames = 0;

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    if (data.isNotEmpty && data[0] == cmdSendChannelTxtMsg) {
      channelTextFrames++;
      throw TimeoutException('Timed out waiting for firmware acknowledgement');
    }
    return super.sendFrame(
      data,
      channelSendQueueId: channelSendQueueId,
      expectsGenericAck: expectsGenericAck,
      waitForGenericAck: waitForGenericAck,
    );
  }
}

Future<(_UnconfirmedChannelSendConnector, List<SingleChildWidget>)> _connect(
  WidgetTester tester,
) async {
  final storage = StorageService();
  final connector = _UnconfirmedChannelSendConnector();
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
      ackDelay: const Duration(hours: 1),
      replyDelay: const Duration(hours: 1),
    );
    await connector.connectReview();
    final end = DateTime.now().add(const Duration(seconds: 8));
    while ((connector.contacts.isEmpty || connector.channels.isEmpty) &&
        DateTime.now().isBefore(end)) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
    // Let the connector's debounced notify timer, created in the real zone,
    // fire here; fake pumps would never run it.
    await Future<void>.delayed(const Duration(milliseconds: 200));
  });
  expect(connector.channels, isNotEmpty);

  return (
    connector,
    <SingleChildWidget>[
      ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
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
  );
}
