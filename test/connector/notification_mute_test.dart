import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/notification_reply.dart';
import 'package:meshcore_open/services/notification_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _NoopNotificationsPlatform extends FlutterLocalNotificationsPlatform {}

NotificationReply _mute(int slot) => NotificationReply.parse(
  actionId: notificationMuteActionId,
  payload: 'channel:$slot',
)!;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('dexterous.com/flutter/local_notifications');
  final cancelled = <int>[];
  final settings = AppSettingsService();
  // NotificationService is a singleton whose reply stream can be listened
  // to once, so all tests share one connector.
  late MeshCoreConnector connector;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'initialize') return true;
          if (call.method == 'cancel') {
            cancelled.add((call.arguments as Map)['id'] as int);
          }
          return null;
        });
    NotificationService().resetForTest();
    await NotificationService().initialize();
    connector = MeshCoreConnector();
    final retryService = MessageRetryService();
    connector.initialize(
      retryService: retryService,
      pathHistoryService: PathHistoryService(StorageService()),
      appSettingsService: settings,
    );
    connector.handleFrameForTest(
      ReviewFrames.channelInfo(
        index: 2,
        name: '#hiking',
        psk: Uint8List.fromList(List.filled(16, 7)),
      ),
    );
    connector.handleFrameForTest(
      ReviewFrames.channelInfo(
        index: 4,
        name: '',
        psk: Uint8List.fromList(List.filled(16, 9)),
      ),
    );
    addTearDown(() {
      connector.dispose();
      retryService.dispose();
    });
  });

  tearDownAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    FlutterLocalNotificationsPlatform.instance = _NoopNotificationsPlatform();
    debugDefaultTargetPlatformOverride = null;
    NotificationService().resetForTest();
  });

  setUp(() async {
    cancelled.clear();
    await settings.updateSettings(
      settings.settings.copyWith(channelNotificationModes: {}),
    );
  });

  test('Mute for a slot the app no longer knows saves nothing and still '
      'closes the notification', () async {
    await connector.handleNotificationReply(_mute(5));
    expect(settings.settings.channelNotificationModes, isEmpty);
    expect(cancelled, [5.hashCode]);
  });

  test('Mute for a known channel saves it as muted under its name', () async {
    await connector.handleNotificationReply(_mute(2));
    expect(settings.settings.channelNotificationModes, {
      '#hiking': ChannelNotificationMode.muted,
    });
    expect(cancelled, [2.hashCode]);
  });

  test('Mute for a known unnamed channel saves it under its slot', () async {
    await connector.handleNotificationReply(_mute(4));
    expect(settings.settings.channelNotificationModes, {
      'Channel 4': ChannelNotificationMode.muted,
    });
    expect(cancelled, [4.hashCode]);
  });
}
