import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/services/notification_service.dart';

import 'fake_web_notifications_plugin.dart';

class _NoopNotificationsPlatform extends FlutterLocalNotificationsPlatform {
  @override
  Future<void> cancelAll() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final service = NotificationService();
  late List<int> badges;

  Future<void> useBrowser(WebNotificationPermission status) async {
    service.webPluginForTest = FakeWebNotificationsPlugin(status: status);
    await service.initialize();
  }

  setUp(() {
    service.resetForTest();
    FlutterLocalNotificationsPlatform.instance = _NoopNotificationsPlatform();
    badges = [];
    service.webAppBadgeForTest = (count) async => badges.add(count);
  });

  tearDown(service.resetForTest);

  test('sets the unread total while notifications are allowed', () async {
    await useBrowser(WebNotificationPermission.granted);

    await service.setAppBadge(4);
    await service.clearChannelNotification(1, 2);
    await service.clearContactNotification('abc', 1);
    await service.cancelAll();

    expect(badges, [4, 2, 1, 0]);
  });

  test('clears the badge when notifications are not allowed', () async {
    await useBrowser(WebNotificationPermission.defaultPermissions);

    await service.setAppBadge(4);

    expect(badges, [0]);
  });

  test('clears the badge once permission is revoked', () async {
    final browser = FakeWebNotificationsPlugin(
      status: WebNotificationPermission.granted,
    );
    service.webPluginForTest = browser;
    await service.initialize();

    await service.setAppBadge(4);
    browser.status = WebNotificationPermission.denied;
    await service.clearChannelNotification(1, 2);

    expect(badges, [4, 0]);
  });

  test('a badge error is ignored', () async {
    await useBrowser(WebNotificationPermission.granted);
    service.webAppBadgeForTest = (_) async => throw StateError('no badge');

    await service.setAppBadge(4);
  });

  testWidgets('a message notification sets its badge count', (tester) async {
    await useBrowser(WebNotificationPermission.granted);

    await service.showChannelMessageNotification(
      channelName: 'Public',
      senderName: 'Alice',
      message: 'Hello',
      urlImagesEnabled: false,
      channelIndex: 0,
      badgeCount: 5,
    );
    expect(badges, isEmpty);

    await tester.pump(const Duration(milliseconds: 800));
    expect(badges, [5]);
  });

  test('without the web plugin, no web badge is set', () async {
    await service.setAppBadge(4);
    await service.cancelAll();

    expect(badges, isEmpty);
  });
}
