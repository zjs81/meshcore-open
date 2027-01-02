import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';

import '../utils/app_logger.dart';
import 'prefs_manager.dart';

/// Unsent text of each chat, kept per radio so it survives leaving the chat
/// and restarting the app.
class DraftStore {
  static const String keyPrefix = 'chat_drafts_';

  final String radioKeyHex;

  const DraftStore(this.radioKeyHex);

  static String contactId(String publicKeyHex) => 'contact:$publicKeyHex';
  static String channelId(String storageId) => 'channel:$storageId';

  /// Null until a radio is known: then drafts are not kept.
  String? get _key => radioKeyHex.length >= 10
      ? '$keyPrefix${radioKeyHex.substring(0, 10)}'
      : null;

  Map<String, String> _load(String key) {
    final raw = PrefsManager.instance.getString(key);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final MapEntry(:key, :value) in decoded.entries)
          if (value is String) key: value,
      };
    } catch (e) {
      appLogger.warn('Stored drafts are unreadable: $e', tag: 'Storage');
      return {};
    }
  }

  String read(String chatId) {
    final key = _key;
    return key == null ? '' : _load(key)[chatId] ?? '';
  }

  /// Saves [text] for [chatId]; blank text removes the draft.
  Future<void> write(String chatId, String text) async {
    final key = _key;
    if (key == null) return;
    final drafts = _load(key);
    final draft = text.trim().isEmpty ? null : text;
    if (drafts[chatId] == draft) return;
    if (draft == null) {
      drafts.remove(chatId);
    } else {
      drafts[chatId] = draft;
    }
    if (drafts.isEmpty) {
      await PrefsManager.instance.remove(key);
    } else {
      await PrefsManager.instance.setString(key, jsonEncode(drafts));
    }
  }
}

/// Puts the saved draft of [chatId] into [controller] and saves it again as
/// the user types.
class ChatDraft {
  static const Duration saveDelay = Duration(milliseconds: 500);

  final DraftStore store;
  final String chatId;
  final TextEditingController controller;
  Timer? _timer;
  late String _saved;

  ChatDraft({
    required this.store,
    required this.chatId,
    required this.controller,
  }) {
    _saved = store.read(chatId);
    if (_saved.isNotEmpty) {
      controller.value = TextEditingValue(
        text: _saved,
        selection: TextSelection.collapsed(offset: _saved.length),
      );
    }
    controller.addListener(_onChanged);
  }

  void _onChanged() {
    if (controller.text == _saved) return;
    // A sent message must not come back as a draft if the app is killed.
    if (controller.text.isEmpty) return save();
    _timer ??= Timer(saveDelay, save);
  }

  void save() {
    _timer?.cancel();
    _timer = null;
    final text = controller.text;
    if (text == _saved) return;
    _saved = text;
    unawaited(store.write(chatId, text));
  }

  /// Call before [controller] is disposed.
  void dispose() {
    save();
    controller.removeListener(_onChanged);
  }
}
