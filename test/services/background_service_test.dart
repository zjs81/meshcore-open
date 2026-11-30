import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/services/background_service.dart';

void main() {
  test('the foreground service does not stop when the app goes to the '
      'background', () {
    // flutter_foreground_task's stopWithTask option stops the service on the
    // first activity pause, not on task removal. Swipe-away is handled by
    // android:stopWithTask in the manifest instead.
    final options = BackgroundService.taskOptions;
    expect(options.stopWithTask, isNull);
    expect(options.toJson().containsKey('stopWithTask'), isFalse);
    expect(options.allowAutoRestart, isFalse);
  });

  test('the foreground service can start without a Bluetooth or USB '
      'permission', () {
    // From Android 14, a connectedDevice service needs this permission to
    // start without a Bluetooth or USB grant. No code uses it.
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();
    expect(
      manifest,
      contains('android:name="android.permission.CHANGE_NETWORK_STATE"'),
    );
  });
}
