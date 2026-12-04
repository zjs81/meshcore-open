import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/services/notification_reply.dart';
import 'package:meshcore_open/services/notification_service.dart';

import 'fake_web_notifications_plugin.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final service = NotificationService();
  final replies = <NotificationReply>[];
  late FakeWebNotificationsPlugin web;

  // replies is single-subscription on a singleton: listen once.
  setUpAll(() => service.replies.listen(replies.add));

  setUp(() async {
    service.resetForTest();
    service.pendingTap.value = null;
    replies.clear();
    web = FakeWebNotificationsPlugin(status: WebNotificationPermission.granted);
    service.webPluginForTest = web;
    await service.initialize();
  });

  tearDown(() {
    service.pendingTap.value = null;
    service.resetForTest();
  });

  Future<void> click(String payload, {String? action}) async {
    web.onResponse!(
      NotificationResponse(
        notificationResponseType: action == null
            ? NotificationResponseType.selectedNotification
            : NotificationResponseType.selectedNotificationAction,
        actionId: action,
        payload: payload,
      ),
    );
    await Future<void>.delayed(Duration.zero);
  }

  test('Mark as read on a channel notification marks that channel', () async {
    await click('channel:3', action: notificationMarkReadActionId);
    expect(replies, hasLength(1));
    expect(replies.single.action, NotificationReplyAction.markRead);
    expect(replies.single.channelIndex, 3);
    expect(service.pendingTap.value, isNull);
  });

  test('Mark as read on a direct message marks that contact', () async {
    await click('message:ab12cd', action: notificationMarkReadActionId);
    expect(replies, hasLength(1));
    expect(replies.single.action, NotificationReplyAction.markRead);
    expect(replies.single.contactKeyHex, 'ab12cd');
    expect(service.pendingTap.value, isNull);
  });

  test('Mute on a channel notification mutes that channel', () async {
    await click('channel:2', action: notificationMuteActionId);
    expect(replies, hasLength(1));
    expect(replies.single.action, NotificationReplyAction.mute);
    expect(replies.single.channelIndex, 2);
  });

  test('Mute on a direct message does nothing', () async {
    await click('message:ab12cd', action: notificationMuteActionId);
    expect(replies, isEmpty);
    expect(service.pendingTap.value, isNull);
  });

  test('a click on the notification body opens the conversation', () async {
    await click('channel:3');
    expect(replies, isEmpty);
    expect(service.pendingTap.value, 'channel:3');
  });

  test('direct messages get Mark as read, channels also Mute', () {
    service.setLocale(const Locale('de'));
    addTearDown(() => service.setLocale(const Locale('en')));
    final l10n = lookupAppLocalizations(const Locale('de'));

    final dm = service.webConversationActions(false);
    expect(dm.map((a) => a.action), [notificationMarkReadActionId]);
    expect(dm.map((a) => a.title), [l10n.notification_actionMarkRead]);

    final channel = service.webConversationActions(true);
    expect(channel.map((a) => a.action), [
      notificationMarkReadActionId,
      notificationMuteActionId,
    ]);
    expect(channel.map((a) => a.title), [
      l10n.notification_actionMarkRead,
      l10n.notification_actionMuteChannel,
    ]);
  });
}
