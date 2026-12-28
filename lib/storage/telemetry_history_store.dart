import 'dart:convert';

import '../models/telemetry_reply.dart';
import '../utils/app_logger.dart';
import 'history_store.dart';

/// Telemetry replies the user chose to remember for a node (History,
/// Remember Replies), per radio. A saved record, even an empty one, means
/// remembering is on; no record means off.
///
/// Native apps keep it in the history database, web in preferences
/// ([HistoryStore.isHistoryKey]).
class TelemetryHistoryStore {
  static const String keyPrefix = 'telemetry_history_';

  /// Replies kept per node; the oldest go first.
  static const int maxReplies = 100;

  final String key;

  /// [radioKeyHex] is the connected radio's public key, [nodeKeyHex] the
  /// node the replies come from.
  TelemetryHistoryStore({
    required String radioKeyHex,
    required String nodeKeyHex,
  }) : key = '${_radioPrefix(radioKeyHex)}$nodeKeyHex';

  TelemetryHistoryStore._(this.key);

  /// Keys of one radio start with the first 10 hex characters of its key.
  static String _radioPrefix(String radioKeyHex) =>
      '$keyPrefix${radioKeyHex.length > 10 ? radioKeyHex.substring(0, 10) : radioKeyHex}_';

  // Per key, so a page reopened at once reads after the last page's writes.
  static final Map<String, Future<void>> _pendingWrites = {};

  /// The saved replies, oldest first, or null when remembering is off.
  Future<List<TelemetryReply>?> load() async {
    await _pendingWrites[key];
    final raw = await HistoryStore.instance.getString(key);
    if (raw == null) return null;
    try {
      final decoded = jsonDecode(raw);
      final replies = <TelemetryReply>[];
      if (decoded is Map && decoded['replies'] is List) {
        for (final entry in decoded['replies'] as List) {
          if (entry is! Map) continue;
          final time = entry['t'];
          final data = entry['d'];
          if (time is! int || data is! String) continue;
          try {
            replies.add(
              TelemetryReply(
                DateTime.fromMillisecondsSinceEpoch(time),
                base64Decode(data),
              ),
            );
          } on FormatException {
            continue;
          }
        }
      }
      return replies;
    } on Object catch (error) {
      appLogger.warn('Unreadable saved telemetry: $error');
      return <TelemetryReply>[];
    }
  }

  /// Saves [replies] (the newest [maxReplies]) and turns remembering on.
  Future<void> save(List<TelemetryReply> replies) {
    final kept = replies.length > maxReplies
        ? replies.sublist(replies.length - maxReplies)
        : replies;
    final json = jsonEncode({
      'v': 1,
      'replies': [
        for (final reply in kept)
          {
            't': reply.time.millisecondsSinceEpoch,
            'd': base64Encode(reply.lpp),
          },
      ],
    });
    return _queue(() => HistoryStore.instance.setString(key, json));
  }

  /// Deletes the saved replies and turns remembering off.
  Future<void> remove() => _queue(() => HistoryStore.instance.remove(key));

  /// Empties the saved replies of every node of [radioKeyHex] (of every
  /// radio when it is empty). Nodes that remember replies go on doing so, as
  /// after Clear Saved Replies.
  static Future<void> clearAll(String radioKeyHex) async {
    final prefix = radioKeyHex.isEmpty ? keyPrefix : _radioPrefix(radioKeyHex);
    for (final key in await HistoryStore.instance.getKeys()) {
      if (key.startsWith(prefix)) {
        await TelemetryHistoryStore._(key).save(const []);
      }
    }
  }

  Future<void> _queue(Future<bool> Function() write) {
    final previous = _pendingWrites[key] ?? Future<void>.value();
    final next = previous.then((_) async {
      try {
        await write();
      } on Object catch (error) {
        appLogger.warn('Could not save telemetry history: $error');
      }
    });
    _pendingWrites[key] = next;
    next.whenComplete(() {
      if (identical(_pendingWrites[key], next)) _pendingWrites.remove(key);
    });
    return next;
  }
}
