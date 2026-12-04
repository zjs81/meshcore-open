import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// The web notifications plugin as a browser would answer it, for
/// `NotificationService.webPluginForTest`.
class FakeWebNotificationsPlugin extends WebFlutterLocalNotificationsPlugin {
  FakeWebNotificationsPlugin({
    this.status = WebNotificationPermission.defaultPermissions,
    this.supported = true,
    this.answer = WebNotificationPermission.granted,
  });

  WebNotificationPermission status;

  /// Whether the browser has the Notification API and service workers.
  final bool supported;

  /// What the user picks in the browser prompt; defaultPermissions means
  /// the prompt was dismissed.
  final WebNotificationPermission answer;
  int requests = 0;

  /// What the browser calls when a notification or one of its buttons is
  /// clicked while a tab is open.
  DidReceiveNotificationResponseCallback? onResponse;

  @override
  Future<bool?> initialize({
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
  }) async {
    onResponse = onDidReceiveNotificationResponse;
    return supported;
  }

  @override
  Future<bool?> requestNotificationsPermission() async {
    requests++;
    if (status == WebNotificationPermission.defaultPermissions) {
      status = answer;
    }
    return status == WebNotificationPermission.granted;
  }

  @override
  WebNotificationPermission get permissionStatus => status;
}
