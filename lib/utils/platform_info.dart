import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;
import 'browser_detection.dart';

/// Utility class to safely check the current platform across web and native.
///
/// Using `Platform` from `dart:io` directly on Web causes a crash.
/// This class handles the `kIsWeb` check first to avoid those crashes.
class PlatformInfo {
  /// Whether the app is running in a web browser.
  static bool get isWeb => debugIsWebOverride ?? kIsWeb;

  /// Lets VM tests exercise web-only code paths.
  @visibleForTesting
  static bool? debugIsWebOverride;

  /// Whether the app is running on Android.
  static bool get isAndroid =>
      debugIsAndroidOverride ?? (!isWeb && Platform.isAndroid);

  /// Lets widget tests exercise Android-only UI on a non-Android test host.
  @visibleForTesting
  static bool? debugIsAndroidOverride;

  /// Whether the app is running on iOS.
  static bool get isIOS => !isWeb && Platform.isIOS;

  /// Whether the app is running on macOS.
  static bool get isMacOS => !isWeb && Platform.isMacOS;

  /// Whether the app is running on Windows.
  static bool get isWindows => !isWeb && Platform.isWindows;

  /// Whether the app is running on Linux.
  static bool get isLinux => !isWeb && Platform.isLinux;

  /// Whether the app is running on a mobile platform (Android or iOS).
  static bool get isMobile => isAndroid || isIOS;

  /// Whether the app is running on a desktop platform (macOS, Windows, or Linux).
  static bool get isDesktop =>
      debugIsDesktopOverride ?? (isMacOS || isWindows || isLinux);

  /// Lets widget tests exercise the mobile layout on a desktop test host.
  @visibleForTesting
  static bool? debugIsDesktopOverride;

  /// Whether the app runs in a browser on macOS, Windows or Linux with a
  /// mouse or trackpad as the main pointer. Android tablets showing the
  /// desktop site report Linux but have a coarse pointer, so they do not.
  static bool get isDesktopBrowser =>
      isWeb &&
      (defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux) &&
      (debugFinePointerOverride ?? BrowserDetection.hasFinePointer);

  /// Lets VM tests pick whether the browser's main pointer is fine.
  @visibleForTesting
  static bool? debugFinePointerOverride;

  /// Desktop apps and desktop browsers: right-click menus and selectable
  /// message text.
  static bool get usesDesktopInput => isDesktop || isDesktopBrowser;

  /// Whether the current platform supports a native USB serial backend.
  static bool get supportsNativeUsbSerial =>
      isAndroid || isWindows || isLinux || isMacOS;

  /// Whether the browser offers Web Serial (`navigator.serial`).
  static bool get supportsWebSerial =>
      isWeb && (debugHasWebSerialOverride ?? BrowserDetection.hasWebSerial);

  /// Lets VM tests pick whether the browser offers Web Serial.
  @visibleForTesting
  static bool? debugHasWebSerialOverride;

  /// Whether the browser offers Web Bluetooth (`navigator.bluetooth`), even
  /// when a flag switches it off or there is no adapter.
  static bool get supportsWebBluetooth =>
      isWeb &&
      (debugHasWebBluetoothOverride ?? BrowserDetection.hasWebBluetooth);

  /// Lets VM tests pick whether the browser offers Web Bluetooth.
  @visibleForTesting
  static bool? debugHasWebBluetoothOverride;

  /// Whether USB serial is expected to be available on the current platform.
  static bool get supportsUsbSerial =>
      supportsNativeUsbSerial || supportsWebSerial;
}
