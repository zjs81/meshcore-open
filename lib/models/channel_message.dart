import 'dart:convert';
import 'dart:typed_data';

import '../connector/meshcore_protocol.dart';
import '../helpers/reaction_helper.dart';
import '../helpers/smaz.dart';
import 'message.dart' show futureTimestampTolerance;
import 'translation_support.dart';
import '../utils/app_logger.dart';

enum ChannelMessageStatus { pending, sent, failed }

class Repeat {
  final Uint8List? repeaterKey;
  final String repeaterName;
  final int tripTimeMs;
  final List<Uint8List>? path;

  Repeat({
    this.repeaterKey,
    required this.repeaterName,
    required this.tripTimeMs,
    this.path,
  });

  String? get repeaterKeyHex =>
      repeaterKey != null ? pubKeyToHex(repeaterKey!) : null;
}

class ChannelMessage {
  static const Object _unset = Object();
  static final RegExp _invalidSenderNamePattern = RegExp(r'[:\[\]]');
  static final RegExp _replyMentionPattern = RegExp(
    r'^@\[([^\]]+)\]\s+(.+)$',
    dotAll: true,
  );

  final Uint8List? senderKey;
  final String senderName;
  final String text;
  final String? originalText;
  final String? translatedText;
  final String? translatedLanguageCode;
  final MessageTranslationStatus translationStatus;
  final String? translationModelId;
  final DateTime timestamp;

  /// Local clock time when this message was added (received or sent). Feeds
  /// are ordered by it so a sender clock running ahead cannot pin a message
  /// to the bottom; [timestamp] stays the sender's identity time.
  final DateTime receivedAt;
  final bool isOutgoing;
  final bool isBookmarked;
  final bool isSmazCompressed;
  final ChannelMessageStatus status;
  final List<Repeat> repeats;
  final int repeatCount;
  final int? pathLength;
  final int? pathHashWidth;
  final Uint8List pathBytes;
  final List<Uint8List> pathVariants;
  final int? channelIndex;
  final String? region;
  final String messageId;
  final String? packetHash;
  final String? replyToMessageId;
  final String? replyToSenderName;
  final String? replyToText;
  final Map<String, List<String?>> reactions;

  /// Set when the message filter hid this message (a FilterReason JSON name).
  final String? filterReason;

  /// Extra context for [filterReason], e.g. the matching rule pattern.
  final String? filterDetail;

  ChannelMessage({
    this.senderKey,
    required this.senderName,
    required this.text,
    this.originalText,
    this.translatedText,
    this.translatedLanguageCode,
    this.translationStatus = MessageTranslationStatus.none,
    this.translationModelId,
    required this.timestamp,
    DateTime? receivedAt,
    required this.isOutgoing,
    this.isBookmarked = false,
    this.isSmazCompressed = false,
    this.status = ChannelMessageStatus.pending,
    this.repeats = const [],
    this.repeatCount = 0,
    this.pathLength,
    this.pathHashWidth,
    Uint8List? pathBytes,
    List<Uint8List>? pathVariants,
    this.channelIndex,
    this.region,
    String? messageId,
    this.packetHash,
    this.replyToMessageId,
    this.replyToSenderName,
    this.replyToText,
    Map<String, List<String?>>? reactions,
    this.filterReason,
    this.filterDetail,
  }) : messageId =
           messageId ??
           '${timestamp.millisecondsSinceEpoch}_${senderName.hashCode}_${text.hashCode}',
       receivedAt = receivedAt ?? timestamp,
       reactions = reactions ?? {},
       pathBytes = pathBytes ?? Uint8List(0),
       pathVariants = _mergePathVariants(
         pathBytes ?? Uint8List(0),
         pathVariants,
       );

  bool get isFiltered => filterReason != null;

  /// Full wire/sent text, restoring the `@[sender] ` reply prefix when it
  /// was split into [replyToSenderName] on storage.
  String get fullText {
    if (replyToMessageId != null &&
        replyToSenderName != null &&
        replyToSenderName!.isNotEmpty) {
      return '@[$replyToSenderName] $text';
    }
    return text;
  }

  /// True when this message came in a packet too big for the radio to pass on
  /// whole (`PUSH_CODE_LOG_RX_DATA` adds 3 bytes to it), which is the only
  /// place its hops are listed. False when the packet size is not known:
  /// compressed messages, and messages that came in two packets.
  bool get isTooLongForRoute {
    final hops = pathLength ?? 0;
    if (isOutgoing || isSmazCompressed || hops <= 0) return false;
    final textBytes = utf8.encode('$senderName: $fullText').length;
    if (textBytes > maxTextPayloadBytes) return false;
    // Timestamp and type, then the text, encrypted in 16-byte blocks.
    final encrypted = ((5 + textBytes) / 16).ceil() * 16;
    // Header, path length, path, channel hash and MAC come before it.
    final packet = 1 + 1 + hops * (pathHashWidth ?? 1) + 1 + 2 + encrypted;
    return packet + 3 > maxRxFrameSize;
  }

  String? get senderKeyHex =>
      senderKey != null ? pubKeyToHex(senderKey!) : null;

  /// True when the sender's clock put [timestamp] clearly ahead of the time
  /// this device received the message.
  bool get hasFutureTimestamp =>
      timestamp.difference(receivedAt) > futureTimestampTolerance;

  ChannelMessage copyWith({
    ChannelMessageStatus? status,
    bool? isBookmarked,
    bool? isSmazCompressed,
    List<Repeat>? repeats,
    int? repeatCount,
    int? pathLength,
    int? pathHashWidth,
    Uint8List? pathBytes,
    List<Uint8List>? pathVariants,
    Object? region = _unset,
    String? packetHash,
    String? replyToMessageId,
    String? replyToSenderName,
    String? replyToText,
    Object? originalText = _unset,
    Object? translatedText = _unset,
    Object? translatedLanguageCode = _unset,
    MessageTranslationStatus? translationStatus,
    Object? translationModelId = _unset,
    Map<String, List<String?>>? reactions,
    int? channelIndex,
    String? filterReason,
    String? filterDetail,
    bool clearFilter = false,
  }) {
    return ChannelMessage(
      senderKey: senderKey,
      senderName: senderName,
      text: text,
      originalText: originalText == _unset
          ? this.originalText
          : originalText as String?,
      translatedText: translatedText == _unset
          ? this.translatedText
          : translatedText as String?,
      translatedLanguageCode: translatedLanguageCode == _unset
          ? this.translatedLanguageCode
          : translatedLanguageCode as String?,
      translationStatus: translationStatus ?? this.translationStatus,
      translationModelId: translationModelId == _unset
          ? this.translationModelId
          : translationModelId as String?,
      timestamp: timestamp,
      receivedAt: receivedAt,
      isOutgoing: isOutgoing,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isSmazCompressed: isSmazCompressed ?? this.isSmazCompressed,
      status: status ?? this.status,
      repeats: repeats ?? this.repeats,
      repeatCount: repeatCount ?? this.repeatCount,
      pathLength: pathLength ?? this.pathLength,
      pathHashWidth: pathHashWidth ?? this.pathHashWidth,
      pathBytes: pathBytes ?? this.pathBytes,
      pathVariants: pathVariants ?? this.pathVariants,
      channelIndex: channelIndex ?? this.channelIndex,
      region: region == _unset ? this.region : region as String?,
      messageId: messageId,
      packetHash: packetHash ?? this.packetHash,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      replyToSenderName: replyToSenderName ?? this.replyToSenderName,
      replyToText: replyToText ?? this.replyToText,
      reactions: reactions ?? this.reactions,
      filterReason: clearFilter ? null : (filterReason ?? this.filterReason),
      filterDetail: clearFilter ? null : (filterDetail ?? this.filterDetail),
    );
  }

  static ChannelMessage? fromFrame(Uint8List frame) {
    // CHANNEL_MSG_RECV format varies by version:
    // V3: [0]=code [1]=SNR [2]=rsv1 [3]=rsv2 [4]=channel_idx [5]=path_len [path... optional] [txt_type] [timestamp x4] [text...]
    // Non-V3: [0]=code [1]=channel_idx [2]=path_len [3]=txt_type [4-7]=timestamp [8+]=text
    if (frame.length < 8) return null;
    try {
      final reader = BufferReader(frame);
      final code = reader.readByte();
      if (code != respCodeChannelMsgRecv && code != respCodeChannelMsgRecvV3) {
        return null;
      }

      int? pathLen;
      int txtType;
      int? packetPathHashWidth;
      Uint8List pathBytes = Uint8List(0);
      int channelIdx;
      if (code == respCodeChannelMsgRecvV3) {
        reader.skipBytes(1); // Skip SNR
        final flags = reader.readByte();
        final hasPath = (flags & 0x01) != 0;
        reader.skipBytes(1); // Skip reserved byte
        channelIdx = reader.readByte();
        final pathByte = reader.readUInt8();
        // 0xFF = direct-routed; hop count is not reported.
        if (pathByte != 0xFF) {
          // pathByte packs: top 2 bits = hash width mode, low 6 bits = hop count
          packetPathHashWidth = ((pathByte & 0xC0) >> 6) + 1;
          final hopCount = pathByte & 0x3F;
          pathLen = hopCount;
          // If a path is present, read hopCount * width bytes
          if (hasPath && hopCount > 0) {
            final totalPathBytes = hopCount * packetPathHashWidth;
            pathBytes = reader.readBytes(totalPathBytes);
          }
        }
        // After consuming optional path bytes, read the text type byte.
        txtType = reader.readByte();
      } else {
        channelIdx = reader.readByte();
        final pathByte = reader.readUInt8();
        pathLen = pathByte == 0xFF ? null : pathByte & 0x3F;
        txtType = reader.readByte();
      }
      final timestampRaw = reader.readUInt32LE();

      if (txtType != txtTypePlain) {
        return null;
      }

      final text = reader.readCString();

      // Extract sender name and actual message from "name: msg" format
      String senderName = 'Unknown';
      String actualText = text;

      final colonIndex = text.indexOf(':');
      if (colonIndex > 0 && colonIndex < text.length - 1 && colonIndex < 50) {
        final potentialSender = text.substring(0, colonIndex);
        if (!_invalidSenderNamePattern.hasMatch(potentialSender)) {
          senderName = potentialSender;
          final offset =
              (colonIndex + 1 < text.length && text[colonIndex + 1] == ' ')
              ? colonIndex + 2
              : colonIndex + 1;
          actualText = text.substring(offset);
        }
      }

      final smazDecoded = Smaz.tryDecodePrefixed(actualText);
      final decodedText = smazDecoded ?? actualText;

      return ChannelMessage(
        senderKey: null,
        senderName: senderName,
        text: decodedText,
        timestamp: DateTime.fromMillisecondsSinceEpoch(timestampRaw * 1000),
        receivedAt: DateTime.now(),
        isOutgoing: false,
        isSmazCompressed: smazDecoded != null,
        status: ChannelMessageStatus.sent,
        pathLength: pathLen,
        pathHashWidth: packetPathHashWidth,
        pathBytes: pathBytes,
        channelIndex: channelIdx,
      );
    } catch (e) {
      appLogger.error('Error parsing channel message frame: $e');
      // If parsing fails, return null to avoid crashes
      return null;
    }
  }

  static ChannelMessage outgoing(
    String text,
    String senderName,
    int channelIndex, {
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
    String? region,
    ChannelMessage? replyTo,
    bool isSmazCompressed = false,
  }) {
    return ChannelMessage(
      senderKey: null,
      senderName: senderName,
      text: text,
      originalText: originalText,
      translatedLanguageCode: translatedLanguageCode,
      translationModelId: translationModelId,
      replyToMessageId: replyTo?.messageId,
      replyToSenderName: replyTo?.senderName,
      replyToText: replyTo?.text,
      timestamp: DateTime.now(),
      isOutgoing: true,
      isSmazCompressed: isSmazCompressed,
      status: ChannelMessageStatus.pending,
      pathLength: null,
      pathBytes: Uint8List(0),
      pathVariants: const [],
      channelIndex: channelIndex,
      region: region,
    );
  }

  static List<Uint8List> _mergePathVariants(
    Uint8List pathBytes,
    List<Uint8List>? pathVariants,
  ) {
    final merged = <Uint8List>[];

    void addPath(Uint8List bytes) {
      if (bytes.isEmpty) return;
      for (final existing in merged) {
        if (_pathsEqual(existing, bytes)) return;
      }
      merged.add(bytes);
    }

    if (pathVariants != null) {
      for (final variant in pathVariants) {
        addPath(variant);
      }
    }
    addPath(pathBytes);
    return merged;
  }

  static bool _pathsEqual(Uint8List a, Uint8List b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  static ReplyInfo? parseReplyMention(String text) {
    final match = _replyMentionPattern.firstMatch(text);
    if (match == null) return null;
    return ReplyInfo(
      mentionedNode: match.group(1)!,
      actualMessage: match.group(2)!,
    );
  }

  ReactionInfo? parseReaction() {
    final reactionInfo = ReactionHelper.parseReaction(text);
    reactionInfo?.senderName = senderName;
    return reactionInfo;
  }

  String computeReactionHash() {
    return ReactionHelper.computeReactionHash(
      timestamp.millisecondsSinceEpoch ~/ 1000,
      senderName,
      text,
    );
  }

  List<ReactionInfo> reactionList() {
    final String hash = computeReactionHash();
    List<ReactionInfo> reactionList = [];
    for (final entry in reactions.entries) {
      final emoji = entry.key;
      for (final senderName in entry.value) {
        reactionList.add(
          ReactionInfo(
            targetHash: hash, // won't be used for anything
            emoji: emoji,
            senderName: senderName,
            hashType: HashType.ours, // also not used for anything
          ),
        );
      }
    }
    return reactionList;
  }
}

class ReplyInfo {
  final String mentionedNode;
  final String actualMessage;

  ReplyInfo({required this.mentionedNode, required this.actualMessage});
}
