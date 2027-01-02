import 'dart:convert';

import '../utils/app_logger.dart';
import 'prefs_manager.dart';

/// Names the user gave contacts, keyed by contact public key hex. App-side
/// only, and kept when the contact is removed so it has its name again once
/// it is added back.
class ContactNameStore {
  static const String _keyPrefix = 'contact_names_';

  String publicKeyHex = '';
  set setPublicKeyHex(String value) =>
      publicKeyHex = value.length > 10 ? value.substring(0, 10) : '';

  String get keyFor => '$_keyPrefix$publicKeyHex';

  Map<String, String> load() {
    if (publicKeyHex.isEmpty) return {};
    final jsonString = PrefsManager.instance.getString(keyFor);
    if (jsonString == null || jsonString.isEmpty) return {};
    try {
      final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
      return {
        for (final entry in decoded.entries)
          if (entry.value case final String name when name.trim().isNotEmpty)
            entry.key: name,
      };
    } catch (e) {
      appLogger.warn('Stored contact names are unreadable: $e');
      return {};
    }
  }

  Future<void> save(Map<String, String> names) async {
    if (publicKeyHex.isEmpty) return;
    if (names.isEmpty) {
      await PrefsManager.instance.remove(keyFor);
      return;
    }
    await PrefsManager.instance.setString(keyFor, jsonEncode(names));
  }
}
