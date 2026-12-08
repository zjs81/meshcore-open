import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
import 'package:meshcore_open/screens/channels_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/services/image_codec_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/network_map/network_map_upload_service.dart';
import 'package:meshcore_open/services/notification_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/received_image_store.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/timeout_prediction_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/channel_store.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';

import '../services/fake_web_notifications_plugin.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));
final _radioKey = Uint8List.fromList(List<int>.generate(32, (i) => 0xA0 + i));
final _radioHex = pubKeyToHex(_radioKey);

/// Saves an offline radio with one muted channel.
Future<Channel> _seedMutedChannel(AppSettingsService settings) async {
  final channel = Channel(
    index: 0,
    name: 'Alpha',
    psk: Uint8List.fromList(List<int>.generate(16, (i) => i)),
  );
  final store = ChannelStore()..setPublicKeyHex = _radioHex;
  await store.saveChannels([channel]);
  await store.saveSlotChannelIds({0: channel.storageId!});
  await LastRadioStore().save(
    LastRadio(
      publicKeyHex: _radioHex,
      name: 'Base',
      transport: LastRadio.transportBle,
      bleRemoteId: 'AA:BB:CC:DD:EE:FF',
      savedAt: DateTime.fromMillisecondsSinceEpoch(1700000000000),
    ),
  );
  await settings.loadSettings();
  await settings.setChannelNotificationMode(
    channel.muteKey,
    ChannelNotificationMode.muted,
  );
  return channel;
}

Future<MeshCoreConnector> _pump(
  WidgetTester tester,
  Widget Function(MeshCoreConnector connector) home,
) async {
  final connector = MeshCoreConnector();
  addTearDown(connector.dispose);
  final storage = StorageService();
  final settings = AppSettingsService();
  await tester.runAsync(() async {
    await _seedMutedChannel(settings);
    await connector.restoreLastRadio();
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
  return connector;
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('channel_notify_ctrls');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    NotificationService().resetForTest();
  });

  tearDown(() => NotificationService().resetForTest());

  // Null plugin: the apps. Blocked keeps the controls, as App Settings
  // explains it there.
  final cases = <String, FakeWebNotificationsPlugin? Function()>{
    'in the apps': () => null,
    'on web when the browser can notify': () => FakeWebNotificationsPlugin(),
    'on web when notifications are blocked': () =>
        FakeWebNotificationsPlugin(status: WebNotificationPermission.denied),
    'on web when the browser cannot notify': () =>
        FakeWebNotificationsPlugin(supported: false),
  };

  for (final MapEntry(key: name, value: plugin) in cases.entries) {
    Future<bool> setUpPlugin(WidgetTester tester) async {
      final web = plugin();
      if (web != null) {
        NotificationService().webPluginForTest = web;
        await tester.runAsync(NotificationService().initialize);
      }
      return web?.supported ?? true;
    }

    testWidgets('channels list mode icon $name', (tester) async {
      final shown = await setUpPlugin(tester);
      await _pump(tester, (_) => const ChannelsScreen());

      expect(find.text('Alpha'), findsOneWidget);
      expect(
        find.byIcon(Icons.notifications_off),
        shown ? findsOneWidget : findsNothing,
      );
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('channel long-press notification row $name', (tester) async {
      final shown = await setUpPlugin(tester);
      await _pump(tester, (_) => const ChannelsScreen());

      await tester.longPress(find.text('Alpha'));
      await _settle(tester);
      expect(find.text(_l10n.channels_markRead), findsOneWidget);
      expect(
        find.text(_l10n.channels_notificationSettings),
        shown ? findsOneWidget : findsNothing,
      );
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('channel chat menu notification item $name', (tester) async {
      final shown = await setUpPlugin(tester);
      await _pump(
        tester,
        (connector) => ChannelChatScreen(channel: connector.channels.single),
      );

      await tester.tap(find.byIcon(Icons.more_vert));
      await _settle(tester);
      expect(find.text(_l10n.channels_editChannel), findsOneWidget);
      expect(
        find.text(
          _l10n.channels_notificationModeTooltip(_l10n.channels_notifyNone),
        ),
        shown ? findsOneWidget : findsNothing,
      );
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 1));
    });
  }
}
