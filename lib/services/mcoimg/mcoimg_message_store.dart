import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter/foundation.dart';

import '../../storage/history_store.dart';
import 'mcoimg_codec_service.dart';
import 'mcoimg_incoming.dart';
import 'mcoimg_transport.dart';

enum McoimgMessageStatus { received, pending, sent, failed }

/// A persisted MCOimg binary channel image, independent of the AEIC pipeline.
class McoimgStoredMessage {
  final String channelId;
  final int channelIndex;
  final String senderName;
  final bool isOutgoing;
  final DateTime timestamp;
  final DateTime receivedAt;

  /// Application payload as carried on the wire (`subtypeVersion | body`).
  final Uint8List payload;

  final McoimgVersion version;
  final int? snrRaw;
  final McoimgMessageStatus status;

  const McoimgStoredMessage({
    required this.channelId,
    required this.channelIndex,
    required this.senderName,
    required this.isOutgoing,
    required this.timestamp,
    required this.receivedAt,
    required this.payload,
    required this.version,
    this.snrRaw,
    this.status = McoimgMessageStatus.received,
  });

  /// Stable identity of the packet content (not the transport), so deliberate
  /// identical resends are distinct rows while repeater echoes collapse.
  String get contentHash =>
      crypto.sha1.convert(payload).toString().substring(0, 16);

  String get rowId => '${isOutgoing ? 'o' : 'i'}:$contentHash';

  Map<String, dynamic> toJson() => {
    'channelId': channelId,
    'channelIndex': channelIndex,
    'senderName': senderName,
    'isOutgoing': isOutgoing,
    'timestamp': timestamp.millisecondsSinceEpoch,
    'receivedAt': receivedAt.millisecondsSinceEpoch,
    'payload': base64Encode(payload),
    'version': version.number,
    'snr': snrRaw,
    'status': status.name,
  };

  static McoimgStoredMessage fromJson(Map<String, dynamic> json) {
    return McoimgStoredMessage(
      channelId: json['channelId'] as String? ?? '',
      channelIndex: json['channelIndex'] as int? ?? 0,
      senderName: json['senderName'] as String? ?? '',
      isOutgoing: json['isOutgoing'] as bool? ?? false,
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        json['timestamp'] as int? ?? 0,
      ),
      receivedAt: DateTime.fromMillisecondsSinceEpoch(
        json['receivedAt'] as int? ?? 0,
      ),
      payload: Uint8List.fromList(base64Decode(json['payload'] as String)),
      version:
          McoimgVersion.fromNumber(json['version'] as int? ?? 3) ??
          McoimgVersion.v3,
      snrRaw: json['snr'] as int?,
      status: McoimgMessageStatus.values.firstWhere(
        (s) => s.name == json['status'],
        orElse: () => McoimgMessageStatus.received,
      ),
    );
  }
}

/// Stores received/sent MCOimg binary channel images, keyed by canonical
/// channel identity. Text images ride on the existing channel message store and
/// are not duplicated here.
class McoimgMessageStore extends ChangeNotifier {
  McoimgMessageStore({this.selfNameProvider});

  /// Supplies the local node name so incoming echoes of our own packets can be
  /// recognised without importing the connector.
  final String? Function()? selfNameProvider;

  static const String _keyPrefix = 'mcoimg_messages_';
  static const int _maxPerChannel = 200;
  static const Duration _dedupWindow = Duration(seconds: 45);
  static const int _maxTrackedHashes = 512;

  final Map<String, List<McoimgStoredMessage>> _byChannel = {};
  final List<(String, String, DateTime)> _recentHashes = [];
  final McoimgCodecService _codec = const McoimgCodecService();
  final Set<String> _loadedChannels = {};

  static String _keyFor(String channelId) => '$_keyPrefix$channelId';

  List<McoimgStoredMessage> entriesForChannel(String? channelId) {
    if (channelId == null || channelId.isEmpty) {
      return const <McoimgStoredMessage>[];
    }
    return List<McoimgStoredMessage>.unmodifiable(
      _byChannel[channelId] ?? const <McoimgStoredMessage>[],
    );
  }

  Future<void> ensureChannelLoaded(String? channelId) async {
    if (channelId == null || channelId.isEmpty) return;
    if (!_loadedChannels.add(channelId)) return;
    final raw = await HistoryStore.instance.getString(_keyFor(channelId));
    if (raw == null || raw.isEmpty) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return;
      _byChannel[channelId] = decoded
          .whereType<Map<String, dynamic>>()
          .map(McoimgStoredMessage.fromJson)
          .toList(growable: true);
      notifyListeners();
    } on Object catch (error) {
      debugPrint('MCOimg store: ignoring unreadable $channelId: $error');
    }
  }

  /// Records an incoming binary channel image, deduplicating scoped to the
  /// channel and packet content within a bounded window so repeater echoes and
  /// local echoes collapse while deliberate resends remain distinct.
  McoimgStoredMessage? addIncoming(McoimgIncomingChannelData data) {
    final result = _codec.decodeChannelEnvelope(data.envelope);
    if (!result.isRenderable) return null;
    final version = result.version ?? McoimgVersion.v3;
    final payload = Uint8List.fromList([
      (mcoimgImageSubtype << 4) | version.number,
      ...data.envelope.body,
    ]);
    final stored = McoimgStoredMessage(
      channelId: data.channelId ?? 'slot:${data.channelIndex}',
      channelIndex: data.channelIndex,
      senderName: data.senderName,
      isOutgoing: false,
      timestamp: data.receivedAt,
      receivedAt: data.receivedAt,
      payload: payload,
      version: version,
      snrRaw: data.snrRaw,
      status: McoimgMessageStatus.received,
    );
    return _insert(stored);
  }

  /// Records a locally sent binary channel image so it appears in the chat
  /// immediately. Uses the same content identity as an incoming echo so the
  /// repeater copy is dropped rather than double-inserted.
  McoimgStoredMessage? addOutgoing({
    required String channelId,
    required int channelIndex,
    required String senderName,
    required Uint8List payload,
    required McoimgVersion version,
    McoimgMessageStatus status = McoimgMessageStatus.pending,
  }) {
    final stored = McoimgStoredMessage(
      channelId: channelId,
      channelIndex: channelIndex,
      senderName: senderName,
      isOutgoing: true,
      timestamp: DateTime.now(),
      receivedAt: DateTime.now(),
      payload: payload,
      version: version,
      status: status,
    );
    return _insert(stored);
  }

  void markOutgoingStatus(String rowId, McoimgMessageStatus status) {
    var changed = false;
    for (final entry in _byChannel.entries) {
      final list = entry.value;
      for (var i = 0; i < list.length; i++) {
        if (list[i].rowId == rowId) {
          list[i] = _copyWithStatus(list[i], status);
          changed = true;
        }
      }
    }
    if (changed) notifyListeners();
  }

  McoimgStoredMessage? _insert(McoimgStoredMessage message) {
    final self = selfNameProvider?.call();
    if (self != null &&
        !message.isOutgoing &&
        message.senderName == self &&
        _hasRecent(message.channelId, message.contentHash)) {
      // A repeater/local echo of our own just-sent packet.
      return null;
    }
    if (_hasRecent(message.channelId, message.contentHash)) {
      return null;
    }
    final list = _byChannel.putIfAbsent(
      message.channelId,
      () => <McoimgStoredMessage>[],
    );
    list.add(message);
    if (list.length > _maxPerChannel) {
      list.removeRange(0, list.length - _maxPerChannel);
    }
    _rememberHash(message.channelId, message.contentHash, DateTime.now());
    notifyListeners();
    unawaited(_persist(message.channelId));
    return message;
  }

  bool _hasRecent(String channelId, String hash) {
    final now = DateTime.now();
    for (final entry in _recentHashes) {
      if (entry.$1 == channelId &&
          entry.$2 == hash &&
          now.difference(entry.$3) < _dedupWindow) {
        return true;
      }
    }
    return false;
  }

  void _rememberHash(String channelId, String hash, DateTime at) {
    _recentHashes.add((channelId, hash, at));
    if (_recentHashes.length > _maxTrackedHashes) {
      _recentHashes.removeRange(0, _recentHashes.length - _maxTrackedHashes);
    }
  }

  Future<void> _persist(String channelId) async {
    final list = _byChannel[channelId];
    if (list == null) return;
    final encoded = jsonEncode(list.map((m) => m.toJson()).toList());
    await HistoryStore.instance.setString(_keyFor(channelId), encoded);
  }

  void clearChannel(String channelId) {
    _byChannel.remove(channelId);
    _loadedChannels.remove(channelId);
    unawaited(HistoryStore.instance.remove(_keyFor(channelId)));
    notifyListeners();
  }
}

McoimgStoredMessage _copyWithStatus(
  McoimgStoredMessage message,
  McoimgMessageStatus status,
) {
  return McoimgStoredMessage(
    channelId: message.channelId,
    channelIndex: message.channelIndex,
    senderName: message.senderName,
    isOutgoing: message.isOutgoing,
    timestamp: message.timestamp,
    receivedAt: message.receivedAt,
    payload: message.payload,
    version: message.version,
    snrRaw: message.snrRaw,
    status: status,
  );
}
