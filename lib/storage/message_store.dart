import 'dart:convert';
import 'dart:typed_data';

import '../models/message.dart';
import '../models/message_reply.dart';
import '../models/translation_support.dart';
import '../helpers/smaz.dart';
import '../utils/app_logger.dart';
import 'legacy_key_migration.dart';
import 'history_archive.dart';
import 'history_store.dart';

class MessageStore {
  static const String _keyPrefix = 'messages_';

  String publicKeyHex = '';
  set setPublicKeyHex(String value) =>
      publicKeyHex = value.length > 10 ? value.substring(0, 10) : '';

  String get keyFor => '$_keyPrefix$publicKeyHex';

  /// Upper bound on persisted messages per conversation. The oldest entries
  /// beyond it are dropped on save.
  static const int maxStoredMessages = 1000;

  static final HistoryArchive _archive = HistoryArchive(
    mergeKey: _storedMergeKey,
    maxEntries: maxStoredMessages,
  );

  /// Per-[HistoryStore] cache of existing `messages_*` keys used to avoid
  /// redundant per-contact legacy (`messages_<contactKeyHex>`) and scope-only
  /// fallback (`messages_<scope>`) probes on empty conversations.
  static final Expando<_MigrationKeyCache> _migrationCache = Expando();

  Future<void> saveMessages(String contactKeyHex, List<Message> messages) {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot save messages.');
      return Future<void>.value();
    }
    if (contactKeyHex.isEmpty) {
      _migrationCache[HistoryStore.instance] = null;
    }
    final key = '$keyFor$contactKeyHex';
    final scope = publicKeyHex;
    return _archive.save(
      key,
      [for (final message in messages) jsonEncode(_messageToJson(message))],
      readStored: (store) =>
          _readStored(store, key, '$_keyPrefix$contactKeyHex', scope),
    );
  }

  /// The stored prefix stays in the database, rather than another JSON cache.
  void setArchivedCount(String contactKeyHex, int count) =>
      _archive.setArchivedCount('$keyFor$contactKeyHex', count);

  void archive(String contactKeyHex, List<Message> messages) =>
      _archive.archive(
        '$keyFor$contactKeyHex',
        messages.map((message) => jsonEncode(_messageToJson(message))),
      );

  int? archivedCount(String contactKeyHex) =>
      _archive.archivedCount('$keyFor$contactKeyHex');

  void forgetArchive([String? contactKeyHex]) {
    if (contactKeyHex == null) {
      _migrationCache[HistoryStore.instance] = null;
    }
    _archive.forget(contactKeyHex == null ? null : '$keyFor$contactKeyHex');
  }

  static String _storedMergeKey(Map<String, dynamic> json) {
    final messageId = json['messageId'];
    if (messageId is String && messageId.isNotEmpty) return 'id:$messageId';
    return 'fallback:${json['timestamp']}:${json['isOutgoing']}:${json['text']}';
  }

  Future<String?> _readStored(
    HistoryStore store,
    String key,
    String oldKey,
    String scope,
  ) async {
    final raw = await store.getString(key);
    if ((raw == null || raw.isEmpty) && canMigrateLegacyKeys(scope)) {
      final legacy = await store.getString(oldKey);
      if (legacy != null && legacy.isNotEmpty) {
        if (await store.setString(key, legacy) && await store.remove(oldKey)) {
          _migrationCache[store]?.remove(oldKey);
        }
      }
      return legacy;
    }
    return raw;
  }

  Future<({String key, int count})> _storedHistory(String contactKeyHex) async {
    final store = HistoryStore.instance;
    final scope = publicKeyHex;
    final key = '$keyFor$contactKeyHex';
    var count = await store.entryCount(key);
    if (count > 0 || !canMigrateLegacyKeys(scope)) {
      return (key: key, count: count);
    }

    final cache = _migrationCache[store] ??= _MigrationKeyCache();
    final candidates = cache.keys ?? await cache.load(store);
    final oldKey = '$_keyPrefix$contactKeyHex';
    final fallback = '$_keyPrefix$scope';
    final hasLegacyCandidate = oldKey != key && candidates.contains(oldKey);
    final hasFallbackCandidate =
        fallback != key && candidates.contains(fallback);
    if (!hasLegacyCandidate && !hasFallbackCandidate) {
      return (key: key, count: 0);
    }

    // Only inspect raw storage for `key` when a migration candidate actually
    // exists, so empty conversations without legacy data avoid a duplicate
    // lookup while still preserving explicit empty arrays (`[]`) at `key`.
    final raw = await store.getString(key);
    if (hasLegacyCandidate && (raw == null || raw.isEmpty)) {
      final legacy = await store.getString(oldKey);
      if (legacy != null && legacy.isNotEmpty) {
        if (await store.setString(key, legacy)) {
          if (await store.remove(oldKey)) {
            candidates.remove(oldKey);
          }
          count = await store.entryCount(key);
          return (key: key, count: count);
        } else {
          throw StateError('Could not migrate stored message history');
        }
      } else {
        candidates.remove(oldKey);
      }
    }
    if (hasFallbackCandidate && raw == null && count == 0) {
      final fallbackCount = await store.entryCount(fallback);
      if (fallbackCount > 0) {
        final fallbackJson = await store.getString(fallback);
        if (fallbackJson == null || !await store.setString(key, fallbackJson)) {
          throw StateError('Could not migrate fallback message history');
        }
        return (key: key, count: fallbackCount);
      } else {
        candidates.remove(fallback);
      }
    }
    return (key: key, count: count);
  }

  Future<List<Message>> loadMessages(
    String contactKeyHex, {
    int offset = 0,
    int? limit,
  }) async {
    if (publicKeyHex.isEmpty) return [];
    try {
      final history = await _storedHistory(contactKeyHex);
      if (history.count == 0) return [];
      final entries = await HistoryStore.instance.readEntries(
        history.key,
        offset: offset,
        limit: limit,
      );
      return _decodeMessages(entries);
    } catch (error) {
      appLogger.warn(
        'Stored messages for $contactKeyHex are unreadable: $error',
      );
      return [];
    }
  }

  /// Reads a page backwards using physical stored-row offsets. Malformed
  /// records are skipped without making earlier valid history unreachable.
  Future<({List<Message> messages, int start, int end, int total})>
  loadMessagePage(String contactKeyHex, {int? before, int limit = 50}) async {
    RangeError.checkNotNegative(limit, 'limit');
    if (publicKeyHex.isEmpty) {
      return (messages: <Message>[], start: 0, end: 0, total: 0);
    }
    try {
      final history = await _storedHistory(contactKeyHex);
      return await _archive.readPage(
        history.key,
        history.count,
        _decodeMessages,
        before: before,
        limit: limit,
      );
    } on FormatException catch (error) {
      appLogger.warn(
        'Stored messages for $contactKeyHex are unreadable: $error',
      );
      return (messages: <Message>[], start: 0, end: 0, total: 0);
    }
  }

  List<Message> _decodeMessages(List<String> entries) {
    final messages = <Message>[];
    for (final entry in entries) {
      try {
        messages.add(
          _messageFromJson(jsonDecode(entry) as Map<String, dynamic>),
        );
      } catch (error) {
        appLogger.warn('Skipping malformed stored message: $error');
      }
    }
    return messages;
  }

  Future<void> updateBookmarkFlag(
    String contactKeyHex,
    String messageId,
    bool isBookmarked,
  ) {
    if (publicKeyHex.isEmpty) return Future<void>.value();
    return _archive.updateBookmarkFlag(
      '$keyFor$contactKeyHex',
      messageId,
      isBookmarked,
    );
  }

  Future<void> clearMessages(String contactKeyHex) {
    if (publicKeyHex.isEmpty) return Future<void>.value();
    final store = HistoryStore.instance;
    if (contactKeyHex.isEmpty) {
      _migrationCache[store]?.remove(keyFor);
    }
    return _archive.clear(store, '$keyFor$contactKeyHex');
  }

  Map<String, dynamic> _messageToJson(Message msg) {
    return {
      'senderKey': base64Encode(msg.senderKey),
      'text': msg.text,
      'replyToMessageId': ?msg.replyTo?.messageId,
      'replyToSenderName': ?msg.replyTo?.senderName,
      'replyToText': ?msg.replyTo?.text,
      'timestamp': msg.timestamp.millisecondsSinceEpoch,
      'receivedAt': msg.receivedAt.millisecondsSinceEpoch,
      'isOutgoing': msg.isOutgoing,
      'isBookmarked': msg.isBookmarked,
      'isCli': msg.isCli,
      'isSmazCompressed': msg.isSmazCompressed,
      'status': msg.status.index,
      'messageId': msg.messageId,
      'originalText': msg.originalText,
      'translatedText': msg.translatedText,
      'translatedLanguageCode': msg.translatedLanguageCode,
      'translationStatus': msg.translationStatus.value,
      'translationModelId': msg.translationModelId,
      'retryCount': msg.retryCount,
      'estimatedTimeoutMs': msg.estimatedTimeoutMs,
      'expectedAckHash': msg.expectedAckHash,
      'sentAt': msg.sentAt?.millisecondsSinceEpoch,
      'deliveredAt': msg.deliveredAt?.millisecondsSinceEpoch,
      'tripTimeMs': msg.tripTimeMs,
      'pathLength': msg.pathLength,
      'pathBytes': msg.pathBytes.isNotEmpty
          ? base64Encode(msg.pathBytes)
          : null,
      'reactions': msg.reactions,
      'reactionStatuses': msg.reactionStatuses.map(
        (key, value) => MapEntry(key, value.index),
      ),
      'fourByteRoomContactKey': base64Encode(msg.fourByteRoomContactKey),
      // `text` is stored decoded; legacy records without this flag may still
      // hold a Smaz payload.
      'plainText': true,
    };
  }

  Message _messageFromJson(Map<String, dynamic> json) {
    final rawText = json['text'] as String;
    final isCli = json['isCli'] as bool? ?? false;
    final smazDecoded = (isCli || json['plainText'] == true)
        ? null
        : Smaz.tryDecodePrefixed(rawText);
    final decodedText = smazDecoded ?? rawText;
    final isSmazCompressed =
        json['isSmazCompressed'] as bool? ?? (smazDecoded != null);

    final rawPathLength = json['pathLength'] as int?;
    final rawPathBytes = json['pathBytes'] != null
        ? Uint8List.fromList(base64Decode(json['pathBytes'] as String))
        : Uint8List(0);

    int? decodedPathLength = rawPathLength;
    Uint8List decodedPathBytes = rawPathBytes;

    if (rawPathLength != null) {
      if (rawPathLength == 0xFF || rawPathLength < 0) {
        decodedPathLength = -1;
        decodedPathBytes = Uint8List(0);
      } else if (rawPathLength >= 64) {
        final mode = (rawPathLength & 0xC0) >> 6;
        final hopCount = rawPathLength & 0x3F;
        final width = mode + 1;
        final byteLen = hopCount * width;
        decodedPathLength = hopCount;
        if (byteLen <= rawPathBytes.length) {
          decodedPathBytes = rawPathBytes.sublist(0, byteLen);
        } else {
          decodedPathBytes = Uint8List(0);
        }
      } else if (rawPathLength == 0) {
        decodedPathBytes = Uint8List(0);
      }
    }

    return Message(
      senderKey: Uint8List.fromList(base64Decode(json['senderKey'] as String)),
      text: decodedText,
      replyTo: _replyFromJson(json),
      timestamp: DateTime.fromMillisecondsSinceEpoch(json['timestamp'] as int),
      receivedAt: legacyAwareReceivedAt(json),
      isOutgoing: json['isOutgoing'] as bool? ?? false,
      isBookmarked: json['isBookmarked'] as bool? ?? false,
      isCli: isCli,
      isSmazCompressed: isSmazCompressed,
      status: _statusAt(json['status']) ?? MessageStatus.failed,
      messageId: json['messageId'] as String?,
      originalText: json['originalText'] as String?,
      translatedText: json['translatedText'] as String?,
      translatedLanguageCode: json['translatedLanguageCode'] as String?,
      translationStatus: parseMessageTranslationStatus(
        json['translationStatus'],
      ),
      translationModelId: json['translationModelId'] as String?,
      retryCount: json['retryCount'] as int? ?? 0,
      estimatedTimeoutMs: json['estimatedTimeoutMs'] as int?,
      expectedAckHash: json['expectedAckHash'] as int? ?? 0,
      sentAt: json['sentAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['sentAt'] as int)
          : null,
      deliveredAt: json['deliveredAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['deliveredAt'] as int)
          : null,
      tripTimeMs: json['tripTimeMs'] as int?,
      pathLength: decodedPathLength,
      pathBytes: decodedPathBytes,
      reactions:
          (json['reactions'] as Map<String, dynamic>?)?.map(
            (key, value) => MapEntry(
              key,
              (value is int)
                  ? List<String?>.filled(value, null)
                  : List<String?>.from(value),
            ),
          ) ??
          {},
      reactionStatuses: <String, MessageStatus>{
        for (final entry
            in (json['reactionStatuses'] as Map<String, dynamic>? ??
                    const <String, dynamic>{})
                .entries)
          entry.key: ?_statusAt(entry.value),
      },
      fourByteRoomContactKey: json['fourByteRoomContactKey'] != null
          ? Uint8List.fromList(
              base64Decode(json['fourByteRoomContactKey'] as String),
            )
          : null,
    );
  }

  static MessageReply? _replyFromJson(Map<String, dynamic> json) {
    final messageId = json['replyToMessageId'];
    if (messageId is! String) return null;
    return MessageReply(
      messageId: messageId,
      senderName: json['replyToSenderName'] as String? ?? '',
      text: json['replyToText'] as String? ?? '',
    );
  }

  /// Out-of-range or non-int values yield null; `elementAtOrNull` throws on
  /// negative indexes.
  static MessageStatus? _statusAt(Object? value) {
    if (value is! int || value < 0 || value >= MessageStatus.values.length) {
      return null;
    }
    return MessageStatus.values[value];
  }
}

class _MigrationKeyCache {
  Future<Set<String>>? pending;
  Set<String>? keys;

  Future<Set<String>> load(HistoryStore store) {
    final resolved = keys;
    if (resolved != null) return Future<Set<String>>.value(resolved);
    final inFlight = pending;
    if (inFlight != null) return inFlight;
    final future = store.getKeys().then(
      (allKeys) {
        final filtered = <String>{
          for (final key in allKeys)
            if (key.startsWith(MessageStore._keyPrefix)) key,
        };
        keys = filtered;
        pending = null;
        return filtered;
      },
      onError: (Object error, StackTrace stackTrace) {
        pending = null;
        Error.throwWithStackTrace(error, stackTrace);
      },
    );
    pending = future;
    return future;
  }

  void remove(String key) => keys?.remove(key);
}
