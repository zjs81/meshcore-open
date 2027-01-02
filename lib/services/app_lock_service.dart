import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:local_auth/local_auth.dart';

import '../l10n/app_localizations.dart';
import '../utils/app_logger.dart';
import '../utils/platform_info.dart';
import 'app_settings_service.dart';

/// Result of asking for the fingerprint, face or device code.
enum AppLockAnswer { accepted, refused, tooManyAttempts, noScreenLock }

/// Asks the system who is holding the device.
abstract interface class AppLockAuthenticator {
  Future<AppLockAnswer> authenticate(AppLocalizations l10n);
}

class _SystemAuthenticator implements AppLockAuthenticator {
  final LocalAuthentication _auth = LocalAuthentication();

  @override
  Future<AppLockAnswer> authenticate(AppLocalizations l10n) async {
    try {
      final accepted = await _auth.authenticate(
        localizedReason: l10n.appLock_reason,
        // Opening the app needs no extra "Confirm" after the face was seen.
        sensitiveTransaction: false,
        // Waiting for the app to come back would block every later check when
        // it was closed instead.
        persistAcrossBackgrounding: false,
      );
      return accepted ? AppLockAnswer.accepted : AppLockAnswer.refused;
    } on LocalAuthException catch (e) {
      return switch (e.code) {
        LocalAuthExceptionCode.noCredentialsSet => AppLockAnswer.noScreenLock,
        LocalAuthExceptionCode.temporaryLockout ||
        LocalAuthExceptionCode.biometricLockout =>
          AppLockAnswer.tooManyAttempts,
        _ => AppLockAnswer.refused,
      };
    } catch (e) {
      appLogger.warn('App lock: authentication failed: $e', tag: 'AppLock');
      return AppLockAnswer.refused;
    }
  }
}

/// Locks the app behind the device's fingerprint, face or code.
///
/// It hides the app's pages, nothing more: the radio link and notifications
/// go on, and stored data is not encrypted by it.
///
/// Create it before `runApp`, so that it sees the system Back button before
/// the navigator below the lock does.
class AppLockService extends ChangeNotifier with WidgetsBindingObserver {
  static const MethodChannel _channel = MethodChannel('meshcore_open/app_lock');

  /// Choices for how long the app may be left before it locks.
  static const List<Duration> delays = [
    Duration.zero,
    Duration(minutes: 1),
    Duration(minutes: 5),
    Duration(minutes: 15),
    Duration(hours: 1),
  ];

  final AppSettingsService _settings;
  final AppLockAuthenticator _authenticator;
  final DateTime Function() _clock;

  bool _supported = false;
  bool _systemLock = false;
  bool _locked = false;
  bool _asking = false;
  bool _covered = false;
  bool? _previewHidden;
  bool _inBackground = false;
  DateTime? _leftAt;

  /// Swiped away or closed, while Android kept the app running for the radio.
  bool _closed = false;
  AppLockAnswer? _lastAnswer;

  AppLockService(
    this._settings, {
    AppLockAuthenticator? authenticator,
    DateTime Function()? clock,
  }) : _authenticator = authenticator ?? _SystemAuthenticator(),
       _clock = clock ?? DateTime.now;

  /// Whether this device can lock the app at all.
  bool get isSupported => _supported;

  /// Whether the system can lock apps itself: iOS 18, Android 17 QPR2.
  ///
  /// It covers more than this lock can, such as notifications, so Settings
  /// points to it instead. An app can't turn it on or see whether it is on.
  bool get hasSystemLock => _systemLock;

  /// Whether Settings offers this lock. One that is on can always be turned
  /// off, also after an update brought the system's own.
  bool get isOffered => _supported && (!_systemLock || isEnabled);

  bool get isEnabled => _supported && _settings.settings.appLockEnabled;

  /// Whether the lock screen covers the app.
  bool get isLocked => _locked;

  /// Whether the app is covered for the app switcher, without being locked.
  bool get isCovered => _covered;

  /// Why the last try did not unlock, or null.
  AppLockAnswer? get lastAnswer => _lastAnswer;

  Future<void> initialize() async {
    _supported = await _checkSupport();
    _systemLock = _supported && await _checkSystemLock();
    _locked = isEnabled;
    WidgetsBinding.instance.addObserver(this);
    _settings.addListener(_hidePreview);
    _hidePreview();
  }

  Future<bool> _checkSupport() async {
    if (PlatformInfo.isIOS) return true;
    if (!PlatformInfo.isAndroid) return false;
    try {
      return await _channel.invokeMethod<bool>('isSupported') ?? false;
    } catch (e) {
      appLogger.warn('App lock is unavailable: $e', tag: 'AppLock');
      return false;
    }
  }

  Future<bool> _checkSystemLock() async {
    if (PlatformInfo.isIOS) {
      return iosLocksApps(Platform.operatingSystemVersion);
    }
    try {
      return await _channel.invokeMethod<bool>('hasSystemLock') ?? false;
    } catch (e) {
      appLogger.warn('System app lock is unknown: $e', tag: 'AppLock');
      return false;
    }
  }

  /// Reads iOS's version text, such as "Version 18.1 (Build 22B83)".
  @visibleForTesting
  static bool iosLocksApps(String version) {
    final major = RegExp(r'\d+').firstMatch(version)?.group(0);
    return major != null && int.parse(major) >= 18;
  }

  /// Android: opens the system's list of locked apps.
  Future<void> openSystemLock() async {
    try {
      await _channel.invokeMethod<void>('openSystemLock');
    } catch (e) {
      appLogger.warn('System app lock did not open: $e', tag: 'AppLock');
    }
  }

  /// Android: keeps the app's picture out of the recent apps.
  void _hidePreview() {
    if (!PlatformInfo.isAndroid || _previewHidden == isEnabled) return;
    _previewHidden = isEnabled;
    unawaited(
      _channel
          .invokeMethod<void>('hidePreview', isEnabled)
          .catchError(
            (Object e) =>
                appLogger.warn('App preview not hidden: $e', tag: 'AppLock'),
          ),
    );
  }

  /// Turns the lock on after one successful check, so that nobody locks
  /// themselves out. Returns what the check said.
  Future<AppLockAnswer> enable(AppLocalizations l10n) async {
    final answer = await _ask(l10n);
    if (answer == AppLockAnswer.accepted) {
      await _settings.setAppLockEnabled(true);
    }
    return answer;
  }

  Future<void> disable() => _settings.setAppLockEnabled(false);

  Future<void> unlock(AppLocalizations l10n) async {
    if (!_locked || _asking) return;
    _lastAnswer = null;
    notifyListeners();
    final answer = await _ask(l10n);
    // Without a screen lock the system has nothing to ask for, and anyone
    // could set one up now. Staying locked would only shut the owner out.
    if (answer == AppLockAnswer.accepted ||
        answer == AppLockAnswer.noScreenLock) {
      _locked = false;
    } else {
      _lastAnswer = answer;
    }
    notifyListeners();
  }

  Future<AppLockAnswer> _ask(AppLocalizations l10n) async {
    if (_asking) return AppLockAnswer.refused;
    _asking = true;
    try {
      return await _authenticator.authenticate(l10n);
    } finally {
      _asking = false;
      // The system's prompt may have left the app in the background.
      _leftAt = null;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final wasInBackground = _inBackground;
    _inBackground = switch (state) {
      AppLifecycleState.hidden ||
      AppLifecycleState.paused ||
      AppLifecycleState.detached => true,
      AppLifecycleState.inactive || AppLifecycleState.resumed => false,
    };
    if (!isEnabled) {
      _setCovered(false);
      return;
    }
    switch (state) {
      case AppLifecycleState.resumed:
        final leftAt = _leftAt;
        _leftAt = null;
        final closed = _closed;
        _closed = false;
        if (!_locked && (closed || leftAt != null)) {
          final away = leftAt == null
              ? Duration.zero
              : _clock().difference(leftAt);
          // Negative after the clock was set back.
          if (closed ||
              away.isNegative ||
              away >= _settings.settings.appLockDelay) {
            _locked = true;
            _lastAnswer = null;
            notifyListeners();
          }
        }
        _setCovered(false);
      case AppLifecycleState.inactive:
        // iOS takes the app switcher's picture after this. On Android it also
        // happens under the notification shade, and hidePreview does the job.
        if (PlatformInfo.isIOS && !_asking) _setCovered(true);
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        if (state == AppLifecycleState.detached) _closed = true;
        // The system's own prompt can pause the app; that is not leaving it.
        // `hidden` also comes on the way back, after the prompt has answered.
        if (!wasInBackground && !_asking) _leftAt ??= _clock();
    }
  }

  void _setCovered(bool covered) {
    if (_covered == covered) return;
    _covered = covered;
    notifyListeners();
  }

  /// Back must not close pages under the lock screen.
  @override
  Future<bool> didPopRoute() async {
    if (!_locked) return false;
    await SystemNavigator.pop();
    return true;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _settings.removeListener(_hidePreview);
    super.dispose();
  }
}
