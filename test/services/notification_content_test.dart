import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/services/notification_reply.dart';
import 'package:meshcore_open/services/notification_service.dart';

class _NoopNotificationsPlatform extends FlutterLocalNotificationsPlatform {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('dexterous.com/flutter/local_notifications');
  final service = NotificationService();
  final shown = <Map<Object?, Object?>>[];
  final cancelled = <Object?>[];
  var active = <Map<String, Object?>>[];

  setUp(() async {
    service.resetForTest();
    service.permissionCheckerForTest = () async => true;
    shown.clear();
    cancelled.clear();
    active = [];
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'show') shown.add(call.arguments as Map);
          if (call.method == 'cancel') {
            cancelled.add((call.arguments as Map)['id']);
          }
          if (call.method == 'getActiveNotifications') return active;
          return call.method == 'initialize' ? true : null;
        });
    await service.initialize();
  });

  tearDown(() async {
    service.setContent(NotificationContent.full);
    await service.cancelAll();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    FlutterLocalNotificationsPlatform.instance = _NoopNotificationsPlatform();
    debugDefaultTargetPlatformOverride = null;
    service.resetForTest();
  });

  Future<Map<Object?, Object?>> show({
    required bool inChannel,
    String message = 'the spare key is under the mat',
  }) async {
    final before = shown.length;
    if (inChannel) {
      await service.showChannelMessageNotification(
        channelName: 'Family',
        senderName: 'Alice',
        message: message,
        urlImagesEnabled: true,
        channelIndex: 4,
      );
    } else {
      await service.showMessageNotification(
        contactName: 'Alice',
        message: message,
        urlImagesEnabled: true,
        contactId: 'ab12cd',
      );
    }
    // Messages are posted once the coalescing window has passed.
    await Future<void>.delayed(const Duration(milliseconds: 1000));
    expect(shown, hasLength(before + 1));
    return shown.last;
  }

  List<Object?> actionIds(Map<Object?, Object?> notification) {
    final details = notification['platformSpecifics']! as Map;
    final actions = details['actions'] as List? ?? const [];
    return [for (final action in actions) (action as Map)['id']];
  }

  for (final inChannel in [false, true]) {
    final chat = inChannel ? 'channel' : 'contact';

    test('$chat: everything by default', () async {
      final full = await show(inChannel: inChannel);
      expect(full['title'], inChannel ? 'Family' : 'Alice');
      expect('$full', contains('spare key'));
      expect(actionIds(full), contains(notificationReplyActionId));
    });

    test('$chat: name only', () async {
      service.setContent(NotificationContent.nameOnly);
      final named = await show(inChannel: inChannel);
      expect(named['title'], inChannel ? 'Family' : 'Alice');
      expect(named['body'], 'Received new message');
      expect('$named', isNot(contains('spare key')));
      if (inChannel) expect('$named', isNot(contains('Alice')));
      expect(actionIds(named), contains(notificationReplyActionId));
    });

    test('$chat: neither name nor message', () async {
      service.setContent(NotificationContent.hidden);
      final hidden = await show(inChannel: inChannel);
      expect(hidden['title'], 'MeshCore Open');
      expect(hidden['body'], 'Received new message');
      for (final secret in ['spare key', 'Alice', 'Family']) {
        expect('$hidden', isNot(contains(secret)));
      }
      expect(actionIds(hidden), [notificationMarkReadActionId]);
    });
  }

  for (final (content, body) in [
    (NotificationContent.nameOnly, 'Alice'),
    (NotificationContent.hidden, null),
  ]) {
    test('a new node, ${content.name}', () async {
      service.setContent(content);
      // Within three seconds of another notification it is only counted.
      await Future<void>.delayed(const Duration(milliseconds: 3100));
      await service.showAdvertNotification(
        contactName: 'Alice',
        contactType: 'Repeater',
        contactId: 'ab',
      );
      await pumpEventQueue();
      expect('${shown.single['title']}', contains('Repeater'));
      expect(shown.single['body'], body);
    });
  }

  test('the low battery warning can leave out the radio', () async {
    Future<Object?> warn(int percent) async {
      await service.showLowBatteryNotification(
        deviceKey: 'ab',
        deviceName: 'Alice Trail',
        batteryPercent: percent,
        threshold: percent,
      );
      return shown.last['body'];
    }

    expect(await warn(20), contains('Alice Trail'));
    service.setContent(NotificationContent.hidden);
    expect(await warn(10), '10%');
  });

  test('an earlier message does not come back after switching', () async {
    await show(inChannel: false);
    service.setContent(NotificationContent.nameOnly);
    final next = await show(inChannel: false, message: 'hello');
    expect('$next', isNot(contains('spare key')));
  });

  test('showing less removes what is on the lock screen', () async {
    final posted = (await show(inChannel: false))['id'];
    service.setContent(NotificationContent.hidden);
    await pumpEventQueue();
    expect(cancelled, [posted]);

    await show(inChannel: false);
    cancelled.clear();
    service.setContent(NotificationContent.full);
    await pumpEventQueue();
    expect(cancelled, isEmpty, reason: 'showing more hides nothing');
  });

  test('showing less also removes messages from before a restart', () async {
    active = [
      {'id': 1, 'channelId': 'messages'},
      {'id': 2, 'channelId': 'channel_messages'},
      {'id': 3, 'payload': 'message:ab12cd'},
      {'id': 4, 'payload': 'channel:4'},
      {'id': 5, 'channelId': 'adverts', 'payload': 'advert:ab12cd'},
    ];
    service.setContent(NotificationContent.nameOnly);
    await pumpEventQueue();
    expect(cancelled, [1, 2, 3, 4]);
  });

  test('loading the saved choice removes nothing', () async {
    active = [
      {'id': 1, 'channelId': 'messages'},
    ];
    service.setContent(NotificationContent.nameOnly, atStartup: true);
    await pumpEventQueue();
    expect(cancelled, isEmpty);
    expect('${await show(inChannel: false)}', isNot(contains('spare key')));
  });

  test('your own reply is not repeated either', () async {
    service.setContent(NotificationContent.nameOnly);
    await show(inChannel: false);
    await service.showOwnReply(
      NotificationReply.parse(
        actionId: notificationReplyActionId,
        payload: 'message:ab12cd',
        input: 'I am on my way',
      )!,
      'I am on my way',
    );
    expect('${shown.last}', contains('Reply sent'));
    expect('${shown.last}', isNot(contains('on my way')));
  });

  test('a reply still updates the notification after showing more', () async {
    service.setContent(NotificationContent.nameOnly);
    await show(inChannel: false);
    service.setContent(NotificationContent.full);
    await service.showOwnReply(
      NotificationReply.parse(
        actionId: notificationReplyActionId,
        payload: 'message:ab12cd',
        input: 'I am on my way',
      )!,
      'I am on my way',
    );
    expect(cancelled, isEmpty);
    expect('${shown.last}', contains('on my way'));
    expect('${shown.last}', isNot(contains('spare key')));
  });

  test('the choice survives a restart and unknown values', () {
    final saved = AppSettings(
      notificationContent: NotificationContent.nameOnly,
    ).toJson();
    expect(
      AppSettings.fromJson(saved).notificationContent,
      NotificationContent.nameOnly,
    );
    expect(
      AppSettings.fromJson({
        ...saved,
        'notification_content': 'from the future',
      }).notificationContent,
      NotificationContent.full,
    );
  });
}
