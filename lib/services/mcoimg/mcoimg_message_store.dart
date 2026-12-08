import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter/foundation.dart';

import '../../models/mcoimg/mcoimg_message.dart';
import '../../storage/history_store.dart';
import 'mcoimg_decode_worker.dart';
import 'mcoimg_incoming.dart';
import 'mcoimg_transport.dart';

/// [unconfirmed]: the radio did not answer the send, so the image may or may
/// not have gone out.
enum McoimgMessageStatus { received, pending, sent, failed, unconfirmed }

/// A persisted MCOimg binary channel image, independent of the AEIC pipeline.
class McoimgStoredMessage {
  final String channelId;
  final int channelIndex;
  final String senderName;
  final bool isOutgoing;
  final DateTime timestamp;
  final DateTime receivedAt;

  /// Application payload as carried on the wire (`subtypeVersion | body`).
  /// The low nibble of the first byte is the format version, kept even when
  /// this build cannot decode it.
  final Uint8List payload;

  final int? snrRaw;

  /// Packed path-length byte of the received frame (0xFF: direct/known path,
  /// otherwise flood hop count in the low 6 bits). Null for outgoing rows.
  final int? pathLenByte;

  final McoimgMessageStatus status;

  /// Unique, persisted identity of this row. Two copies of one image sent
  /// or received at different times are separate rows with separate ids.
  final String rowId;

  McoimgStoredMessage({
    String? rowId,
    required this.channelId,
    required this.channelIndex,
    required this.senderName,
    required this.isOutgoing,
    required this.timestamp,
    required this.receivedAt,
    required this.payload,
    this.snrRaw,
    this.pathLenByte,
    this.status = McoimgMessageStatus.received,
  }) : rowId = rowId ?? _newRowId(isOutgoing, payload, receivedAt);

  static int _rowSequence = 0;

  static String _newRowId(bool isOutgoing, Uint8List payload, DateTime at) =>
      '${_legacyRowId(isOutgoing, payload, at)}:${_rowSequence++}';

  /// Id of a row saved before ids were stored: content plus arrival time.
  static String _legacyRowId(bool isOutgoing, Uint8List payload, DateTime at) =>
      '${isOutgoing ? 'o' : 'i'}:${_hashOf(payload)}:'
      '${at.millisecondsSinceEpoch}';

  static String _hashOf(Uint8List payload) =>
      crypto.sha1.convert(payload).toString().substring(0, 16);

  /// Raw format version from the payload (3 and 4 are supported).
  int get formatVersion => payload.isEmpty ? 0 : payload[0] & 0x0f;

  /// Supported codec version, or null for a format this build cannot decode.
  McoimgVersion? get version => McoimgVersion.fromNumber(formatVersion);

  /// Flood hop count, or null when the frame came over a direct/known path
  /// or carried no path information.
  int? get hopCount {
    final byte = pathLenByte;
    if (byte == null || byte == 0xFF) return null;
    return byte & 0x3F;
  }

  /// Stable identity of the packet content (not the transport), so deliberate
  /// identical resends are distinct rows while repeater echoes collapse.
  String get contentHash => _hashOf(payload);

  Map<String, dynamic> toJson() => {
    'id': rowId,
    'channelId': channelId,
    'channelIndex': channelIndex,
    'senderName': senderName,
    'isOutgoing': isOutgoing,
    'timestamp': timestamp.millisecondsSinceEpoch,
    'receivedAt': receivedAt.millisecondsSinceEpoch,
    'payload': base64Encode(payload),
    'version': formatVersion,
    'snr': snrRaw,
    if (pathLenByte != null) 'pathLen': pathLenByte,
    'status': status.name,
  };

  /// Throws [FormatException] or [TypeError] for a row it cannot read.
  static McoimgStoredMessage fromJson(Map<String, dynamic> json) {
    final isOutgoing = json['isOutgoing'] as bool? ?? false;
    final receivedAt = DateTime.fromMillisecondsSinceEpoch(
      json['receivedAt'] as int? ?? 0,
    );
    final payload = Uint8List.fromList(base64Decode(json['payload'] as String));
    final id = json['id'];
    return McoimgStoredMessage(
      rowId: id is String && id.isNotEmpty
          ? id
          : _legacyRowId(isOutgoing, payload, receivedAt),
      channelId: json['channelId'] as String? ?? '',
      channelIndex: json['channelIndex'] as int? ?? 0,
      senderName: json['senderName'] as String? ?? '',
      isOutgoing: isOutgoing,
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        json['timestamp'] as int? ?? 0,
      ),
      receivedAt: receivedAt,
      payload: payload,
      snrRaw: json['snr'] as int?,
      pathLenByte: json['pathLen'] as int?,
      status: McoimgMessageStatus.values.firstWhere(
        (s) => s.name == json['status'],
        orElse: () => McoimgMessageStatus.received,
      ),
    );
  }

  McoimgStoredMessage copyWithStatus(McoimgMessageStatus status) {
    return McoimgStoredMessage(
      rowId: rowId,
      channelId: channelId,
      channelIndex: channelIndex,
      senderName: senderName,
      isOutgoing: isOutgoing,
      timestamp: timestamp,
      receivedAt: receivedAt,
      payload: payload,
      snrRaw: snrRaw,
      pathLenByte: pathLenByte,
      status: status,
    );
  }
}

/// Stores received/sent MCOimg binary channel images, keyed by canonical
/// channel identity and scoped to the radio, like channel message history.
/// Text images ride on the existing channel message store and are not
/// duplicated here.
class McoimgMessageStore extends ChangeNotifier {
  McoimgMessageStore({this.scopeProvider});

  /// Supplies the first 10 hex characters of the radio's public key, so each
  /// radio keeps its own images (and backup/review cleanup find them).
  final String Function()? scopeProvider;

  static const String keyPrefix = 'mcoimg_messages_';
  static const int _maxPerChannel = 200;
  static const Duration _dedupWindow = Duration(seconds: 45);
  static const int _maxTrackedHashes = 512;

  final Map<String, List<McoimgStoredMessage>> _byChannel = {};
  final List<(String, String, DateTime)> _recentHashes = [];
  final Map<String, Future<void>> _loads = {};

  int _revision = 0;

  /// Changes whenever any row is added, removed or changes status, so list
  /// layouts can tell when to rebuild.
  int get revision => _revision;

  /// Per storage key, bumped by [clearChannel], so a read of that channel
  /// that was already running does not bring its cleared history back.
  final Map<String, int> _clears = {};

  /// Bumped by [reload], so reads started before it are dropped.
  int _epoch = 0;

  String get _scope {
    final scope = scopeProvider?.call() ?? '';
    return scope.length > 10 ? scope.substring(0, 10) : scope;
  }

  /// Storage key, which is also the in-memory key, so radios never mix.
  String _keyFor(String channelId) => '$keyPrefix${_scope}_$channelId';

  List<McoimgStoredMessage> entriesForChannel(String? channelId) {
    if (channelId == null || channelId.isEmpty) {
      return const <McoimgStoredMessage>[];
    }
    return List<McoimgStoredMessage>.unmodifiable(
      _byChannel[_keyFor(channelId)] ?? const <McoimgStoredMessage>[],
    );
  }

  Future<void> ensureChannelLoaded(String? channelId) {
    if (channelId == null || channelId.isEmpty) return Future<void>.value();
    return _ensureLoaded(_keyFor(channelId));
  }

  Future<void> _ensureLoaded(String key) => _loads[key] ??= _load(key);

  /// Reads the saved history and merges it under anything inserted while the
  /// read was running, so neither side is lost.
  Future<void> _load(String key) async {
    final clears = _clears[key] ?? 0;
    final epoch = _epoch;
    final saved = <McoimgStoredMessage>[];
    try {
      final raw = await HistoryStore.instance.getString(key);
      if (raw == null || raw.isEmpty) return;
      final decoded = jsonDecode(raw);
      if (decoded is! List) return;
      final ids = <String>{};
      for (final row in decoded) {
        final McoimgStoredMessage message;
        try {
          message = McoimgStoredMessage.fromJson(row as Map<String, dynamic>);
        } on Object catch (error) {
          // One bad row must not cost the rest of the history.
          debugPrint('MCOimg store: skipping unreadable row in $key: $error');
          continue;
        }
        if (!ids.add(message.rowId)) continue;
        // A send still pending when the app stopped never completed.
        saved.add(
          message.status == McoimgMessageStatus.pending
              ? message.copyWithStatus(McoimgMessageStatus.failed)
              : message,
        );
      }
    } on Object catch (error) {
      debugPrint('MCOimg store: ignoring unreadable $key: $error');
      return;
    }
    if (saved.isEmpty || clears != (_clears[key] ?? 0) || epoch != _epoch) {
      return;
    }
    final merged = [...saved, ...?_byChannel[key]];
    if (merged.length > _maxPerChannel) {
      merged.removeRange(0, merged.length - _maxPerChannel);
    }
    _byChannel[key] = merged;
    _changed();
  }

  /// Records an incoming binary channel image, deduplicating scoped to the
  /// channel and packet content within a bounded window so repeater echoes and
  /// local echoes collapse while deliberate resends remain distinct. Frames
  /// whose slot has no known channel are dropped, as channel text is, and so
  /// are malformed bodies. An image format version this build does not know
  /// is kept and shown as unsupported. Returns null when nothing was stored.
  ///
  /// [cacheDecode] false (an image the message filter hides) checks the body
  /// without keeping the decoded image in memory.
  McoimgStoredMessage? addIncoming(
    McoimgIncomingChannelData data, {
    bool cacheDecode = true,
  }) {
    final channelId = data.channelId;
    if (channelId == null || channelId.isEmpty) return null;
    final envelope = data.envelope;
    final version = envelope.imageVersion;
    if (version != null) {
      final result = cacheDecode
          ? decodeMcoimgBodyCached(version: version, body: envelope.body)
          : cachedMcoimgDecode(version: version, body: envelope.body) ??
                mcoimgDecodeBodySync(version, envelope.body);
      if (result is McoimgInvalidResult) return null;
    } else if (envelope.dispatch !=
        McoimgChannelDispatch.unsupportedImageVersion) {
      return null;
    }
    final payload = Uint8List.fromList([
      (mcoimgImageSubtype << 4) | (envelope.version & 0x0f),
      ...envelope.body,
    ]);
    final stored = McoimgStoredMessage(
      channelId: channelId,
      channelIndex: data.channelIndex,
      senderName: data.senderName,
      isOutgoing: false,
      timestamp: data.receivedAt,
      receivedAt: data.receivedAt,
      payload: payload,
      snrRaw: data.snrRaw,
      pathLenByte: data.pathLenByte,
      status: McoimgMessageStatus.received,
    );
    return _insert(stored);
  }

  /// Records a locally sent binary channel image so it appears in the chat
  /// immediately, normally as [McoimgMessageStatus.pending] before the send
  /// and then updated with [markOutgoingStatus]. Uses the same content
  /// identity as an incoming echo so the repeater copy is dropped rather than
  /// double-inserted. [payload] is `subtypeVersion | body`, without the
  /// sender name; its first byte decides the version shown.
  McoimgStoredMessage? addOutgoing({
    required String channelId,
    required int channelIndex,
    required String senderName,
    required Uint8List payload,
    required McoimgVersion version,
    McoimgMessageStatus status = McoimgMessageStatus.pending,
  }) {
    final now = DateTime.now();
    final stored = McoimgStoredMessage(
      channelId: channelId,
      channelIndex: channelIndex,
      senderName: senderName,
      isOutgoing: true,
      timestamp: now,
      receivedAt: now,
      payload: payload,
      status: status,
    );
    return _insert(stored);
  }

  /// Updates the local send status of the outgoing row [rowId] (pending,
  /// sent or failed) and saves it.
  void markOutgoingStatus(String rowId, McoimgMessageStatus status) {
    final changedKeys = <String>{};
    for (final entry in _byChannel.entries) {
      final list = entry.value;
      for (var i = 0; i < list.length; i++) {
        if (list[i].isOutgoing &&
            list[i].rowId == rowId &&
            list[i].status != status) {
          list[i] = list[i].copyWithStatus(status);
          changedKeys.add(entry.key);
        }
      }
    }
    if (changedKeys.isEmpty) return;
    _changed();
    for (final key in changedKeys) {
      unawaited(_persist(key));
    }
  }

  /// Deletes the row [rowId] (for example a failed send the user retried).
  void remove(String rowId) {
    final changedKeys = <String>{};
    for (final entry in _byChannel.entries) {
      final before = entry.value.length;
      entry.value.removeWhere((m) => m.rowId == rowId);
      if (entry.value.length != before) changedKeys.add(entry.key);
    }
    if (changedKeys.isEmpty) return;
    _changed();
    for (final key in changedKeys) {
      unawaited(_persist(key));
    }
  }

  /// Newest row of [channelId] that [isHidden] does not hide, from what is
  /// loaded so far (see [ensureChannelLoaded]).
  McoimgStoredMessage? latestForChannel(
    String? channelId, {
    bool Function(McoimgStoredMessage message)? isHidden,
  }) {
    final entries = entriesForChannel(channelId);
    for (var i = entries.length - 1; i >= 0; i--) {
      if (isHidden == null || !isHidden(entries[i])) return entries[i];
    }
    return null;
  }

  void _changed() {
    _revision++;
    notifyListeners();
  }

  McoimgStoredMessage? _insert(McoimgStoredMessage message) {
    final key = _keyFor(message.channelId);
    // Only an incoming copy can be an echo (a repeater's, or of our own
    // just-sent packet). Every local send is recorded, so its status is
    // always tracked even if its bytes match a recent send.
    if (!message.isOutgoing && _hasRecent(key, message.contentHash)) {
      return null;
    }
    // Start reading the saved history now; the save below waits for it, so
    // a new image never overwrites history that was not loaded yet.
    unawaited(_ensureLoaded(key));
    final list = _byChannel.putIfAbsent(key, () => <McoimgStoredMessage>[]);
    list.add(message);
    if (list.length > _maxPerChannel) {
      list.removeRange(0, list.length - _maxPerChannel);
    }
    _rememberHash(key, message.contentHash, DateTime.now());
    _changed();
    unawaited(_persist(key));
    return message;
  }

  /// Whether an image with exactly these `subtypeVersion | body` bytes was
  /// recorded on [channelId] within the echo window. A receiver would drop
  /// such a repeat as an echo, so the sender picks another nonce.
  bool hasRecentImage({
    required String channelId,
    required Uint8List payload,
  }) => _hasRecent(_keyFor(channelId), McoimgStoredMessage._hashOf(payload));

  bool _hasRecent(String key, String hash) {
    final now = DateTime.now();
    for (final entry in _recentHashes) {
      if (entry.$1 == key &&
          entry.$2 == hash &&
          now.difference(entry.$3) < _dedupWindow) {
        return true;
      }
    }
    return false;
  }

  void _rememberHash(String key, String hash, DateTime at) {
    _recentHashes.add((key, hash, at));
    if (_recentHashes.length > _maxTrackedHashes) {
      _recentHashes.removeRange(0, _recentHashes.length - _maxTrackedHashes);
    }
  }

  Future<void> _persist(String key) async {
    // A clear or reload while waiting replaces the read; wait for the
    // current one, so a save never lands before the history it extends.
    while (true) {
      final load = _ensureLoaded(key);
      await load;
      if (identical(load, _loads[key])) break;
    }
    final list = _byChannel[key];
    if (list == null) return;
    final encoded = jsonEncode(list.map((m) => m.toJson()).toList());
    await HistoryStore.instance.setString(key, encoded);
  }

  /// Removes everything stored for [channelId] on the current radio.
  Future<void> clearChannel(String channelId) async {
    final key = _keyFor(channelId);
    _clears[key] = (_clears[key] ?? 0) + 1;
    _byChannel.remove(key);
    _recentHashes.removeWhere((entry) => entry.$1 == key);
    // A load still running finds nothing to merge into and is forgotten.
    _loads[key] = Future<void>.value();
    _changed();
    await HistoryStore.instance.remove(key);
  }

  /// Drops everything held in memory, so the next read of each channel comes
  /// from storage again. Call after storage was replaced underneath the store
  /// (a backup restore).
  void reload() {
    _epoch++;
    _byChannel.clear();
    _loads.clear();
    _recentHashes.clear();
    _changed();
  }
}
