import 'dart:async';
import 'dart:convert';

import '../utils/app_logger.dart';
import 'legacy_key_migration.dart';
import 'prefs_manager.dart';

/// Storage for unread message tracking with debounced writes to reduce I/O.
class UnreadStore {
  UnreadStore({Duration saveDebounceDuration = _defaultSaveDebounceDuration})
    : _saveDebounceDuration = saveDebounceDuration;

  static const String _keyPrefix = 'contact_unread_count';
  static const Duration _defaultSaveDebounceDuration = Duration(
    milliseconds: 500,
  );

  final Duration _saveDebounceDuration;

  String publicKeyHex = '';
  set setPublicKeyHex(String value) =>
      publicKeyHex = value.length >= 10 ? value.substring(0, 10) : '';

  String get keyFor => '$_keyPrefix$publicKeyHex';

  // Debounce timer to batch rapid writes
  Timer? _contactUnreadSaveTimer;

  // Pending write data keyed by captured storage key so radio switches cannot
  // redirect a queued write to the new radio's key.
  final Map<String, Map<String, int>> _pendingContactUnreadCounts = {};
  Future<void>? _inFlightFlush;

  /// Dispose timers when no longer needed
  void dispose() {
    _contactUnreadSaveTimer?.cancel();
    _contactUnreadSaveTimer = null;
  }

  Future<Map<String, int>> loadContactUnreadCount() async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot load unread counts.');
      return {};
    }
    final prefs = PrefsManager.instance;
    String? jsonString = prefs.getString(keyFor);
    if ((jsonString == null || jsonString.isEmpty) &&
        canMigrateLegacyKeys(publicKeyHex)) {
      jsonString = await migrateLegacyStringPreference(_keyPrefix, keyFor);
    }
    if (jsonString == null || jsonString.isEmpty) {
      jsonString = prefs.getString(keyFor);
    }
    if (jsonString == null || jsonString.isEmpty) {
      return {};
    }

    final Map<String, dynamic> json;
    try {
      json = jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      appLogger.warn('Stored unread counts are unreadable: $e');
      return {};
    }
    final counts = <String, int>{};
    json.forEach((key, value) {
      if (value is int) {
        counts[key] = value;
      } else if (value is num) {
        counts[key] = value.toInt();
      }
    });
    return counts;
  }

  void saveContactUnreadCount(Map<String, int> counts) {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot save unread counts.');
      return;
    }
    _pendingContactUnreadCounts[keyFor] = Map<String, int>.from(counts);

    _contactUnreadSaveTimer?.cancel();

    _contactUnreadSaveTimer = Timer(_saveDebounceDuration, () {
      if (_pendingContactUnreadCounts.isNotEmpty) {
        unawaited(_flushContactUnreadCount());
      }
    });
  }

  Future<void> _flushContactUnreadCount() {
    final inFlight = _inFlightFlush;
    if (_pendingContactUnreadCounts.isEmpty) {
      return inFlight ?? Future<void>.value();
    }

    Future<void> run() async {
      if (inFlight != null) {
        try {
          await inFlight;
        } catch (_) {
          // A previous failed flush must not block newer pending writes.
        }
      }
      await _writePendingContactUnreadCounts();
    }

    late final Future<void> flushFuture;
    flushFuture = run().whenComplete(() {
      if (identical(_inFlightFlush, flushFuture)) {
        _inFlightFlush = null;
      }
    });
    _inFlightFlush = flushFuture;
    return flushFuture;
  }

  Future<void> _writePendingContactUnreadCounts() async {
    if (_pendingContactUnreadCounts.isEmpty) return;

    _contactUnreadSaveTimer?.cancel();
    _contactUnreadSaveTimer = null;

    final pending = _pendingContactUnreadCounts.entries.toList();
    _pendingContactUnreadCounts.clear();

    final prefs = PrefsManager.instance;
    for (final entry in pending) {
      final jsonStr = jsonEncode(entry.value);
      await prefs.setString(entry.key, jsonStr);
    }
  }

  /// Immediately flush pending writes (call before app termination or disposal)
  Future<void> flush() {
    _contactUnreadSaveTimer?.cancel();
    _contactUnreadSaveTimer = null;
    return _flushContactUnreadCount();
  }
}
