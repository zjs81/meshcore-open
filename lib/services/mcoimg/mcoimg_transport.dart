import 'dart:convert';
import 'dart:typed_data';

import '../../connector/meshcore_protocol.dart';
import '../../helpers/mcoimg/channel_app_data_helper.dart';
import '../../helpers/mcoimg/mcoimg_v3_codec.dart';
import '../../helpers/mcoimg/mcoimg_v4_codec.dart';

/// Registered MCO Advanced application data type carried in GRP_DATA packets.
const int mcoimgAppDataType = 0x0120;

/// MCOimg content subtype (high nibble of the packed subtype/version byte).
const int mcoimgImageSubtype = 0x01;

/// Conservative maximum channel application payload from the MCOimg reference
/// spec, including the sender-name length prefix, sender-name bytes and the
/// subtype byte.
const int mcoimgSpecChannelDataLimit = 165;

/// App data types that share command/response 62/27. Anything that is not one
/// of these must fall through to its existing handler.
const int _dataTypeAeicImage = 0xAE1C;

enum McoimgVersion {
  v3,
  v4;

  int get number => this == McoimgVersion.v3 ? 3 : 4;

  int get subtypeVersion => (mcoimgImageSubtype << 4) | number;

  String get textPrefix => this == McoimgVersion.v3 ? 'im3:' : 'im4:';

  static McoimgVersion? fromNumber(int version) => switch (version) {
    3 => McoimgVersion.v3,
    4 => McoimgVersion.v4,
    _ => null,
  };
}

/// Transport a valid MCOimg payload can travel over.
enum McoimgTransportKind {
  /// Binary channel application data ([mcoimgAppDataType]).
  channelBinary,

  /// Base91 text fallback on a channel (`im3:` / `im4:`).
  channelText,

  /// Base91 text in a direct message (`im3:` / `im4:`).
  directText,
}

extension McoimgTransportKindX on McoimgTransportKind {
  bool get isBinary => this == McoimgTransportKind.channelBinary;
  bool get isText => !isBinary;
}

/// Confirms a parsed response-27 frame belongs to the MCO Advanced app type and
/// not AEIC/channel-text.
bool isMcoimgChannelDataType(int dataType) => dataType == mcoimgAppDataType;

/// Legacy AEIC app type, kept here only so callers can forward it untouched.
bool isAeicChannelDataType(int dataType) => dataType == _dataTypeAeicImage;

/// Classification of a decoded MCO Advanced channel envelope.
enum McoimgChannelDispatch {
  /// Not an MCO Advanced payload at all.
  notApplicable,

  /// Content subtype is not an image (MCMP/MCOtxt/unknown). Do not render.
  notAnImage,

  /// MCOimg v3 image body.
  imageV3,

  /// MCOimg v4 document body.
  imageV4,

  /// Image content subtype with an unknown format version.
  unsupportedImageVersion,
}

/// Result of peeling the MCO Advanced envelope off a response-27 payload.
class McoimgEnvelope {
  final String senderName;
  final int subtypeId;
  final int version;
  final Uint8List body;
  final McoimgChannelDispatch dispatch;

  const McoimgEnvelope({
    required this.senderName,
    required this.subtypeId,
    required this.version,
    required this.body,
    required this.dispatch,
  });

  McoimgVersion? get imageVersion =>
      dispatch == McoimgChannelDispatch.imageV3 ||
          dispatch == McoimgChannelDispatch.imageV4
      ? McoimgVersion.fromNumber(version)
      : null;
}

McoimgChannelDispatch _dispatchForSubtypeVersion(int subtypeId, int version) {
  if (subtypeId != mcoimgImageSubtype) {
    return McoimgChannelDispatch.notAnImage;
  }
  return switch (version) {
    3 => McoimgChannelDispatch.imageV3,
    4 => McoimgChannelDispatch.imageV4,
    _ => McoimgChannelDispatch.unsupportedImageVersion,
  };
}

/// Decodes the MCO Advanced envelope from a raw application payload (the bytes
/// after the 16-bit data type in a response-27 frame). Returns null for a
/// malformed envelope; callers treat that as ordinary/unknown data.
McoimgEnvelope? decodeMcoimgEnvelope(Uint8List payload) {
  final decoded = ChannelAppDataHelper.tryDecodeEnvelope(payload);
  if (decoded == null) return null;
  return McoimgEnvelope(
    senderName: decoded.senderName,
    subtypeId: decoded.subtypeId,
    version: decoded.version,
    body: decoded.body,
    dispatch: _dispatchForSubtypeVersion(decoded.subtypeId, decoded.version),
  );
}

/// Builds the MCO Advanced application payload (no channel/routing framing) for
/// one image [body] of [version]. Throws [FormatException] when the envelope
/// exceeds the spec limit.
Uint8List encodeMcoimgAppPayload({
  required String senderName,
  required McoimgVersion version,
  required Uint8List body,
}) {
  return ChannelAppDataHelper.encodeEnvelope(
    senderName: senderName,
    subtypeId: mcoimgImageSubtype,
    version: version.number,
    body: body,
  );
}

/// A standalone `im3:` / `im4:` text token recognised on a whole message.
class McoimgTextToken {
  final McoimgVersion version;
  final String token;
  final Uint8List body;

  const McoimgTextToken({
    required this.version,
    required this.token,
    required this.body,
  });
}

/// Recognises an entire message as a standalone MCOimg text token.
///
/// Recognition is strict: the message must be exactly `im3:`/`im4:` followed
/// by a valid Base91 body. Surrounding whitespace, captions, links or extra
/// words leave the message as ordinary text, and a malformed/invalid Base91
/// body is not an image.
McoimgTextToken? tryParseMcoimgTextToken(String text) {
  if (text.startsWith(McoimgVersion.v3.textPrefix)) {
    try {
      final body = MCOImageV3Codec.bodyFromText(text);
      return McoimgTextToken(
        version: McoimgVersion.v3,
        token: text,
        body: body,
      );
    } on Object {
      return null;
    }
  }
  if (text.startsWith(McoimgVersion.v4.textPrefix)) {
    try {
      final body = MCOImageV4Codec().bodyFromText(text);
      return McoimgTextToken(
        version: McoimgVersion.v4,
        token: text,
        body: body,
      );
    } on Object {
      return null;
    }
  }
  return null;
}

/// True when [text] is exactly a standalone MCOimg token.
bool isMcoimgTextToken(String text) => tryParseMcoimgTextToken(text) != null;

/// Exact UTF-8 byte length of a text token.
int mcoimgTextTokenBytes(String token) => utf8.encode(token).length;

/// Budget for one binary channel application payload.
///
/// The channel app payload is
/// `senderNameLength(uleb128) | senderName(utf8) | subtypeVersion(1) | body`,
/// and the whole thing must fit the effective radio limit.
class McoimgBinaryBudget {
  /// Effective channel application limit, in bytes.
  final int limit;

  /// Length of the ULEB128 sender-name length prefix.
  final int namePrefixBytes;

  /// UTF-8 byte length of the transmitted sender name.
  final int senderBytes;

  const McoimgBinaryBudget({
    required this.limit,
    required this.namePrefixBytes,
    required this.senderBytes,
  });

  /// Maximum body length (nonce included) that fits.
  int get maxBodyBytes => limit - namePrefixBytes - senderBytes - 1;

  /// Total app payload length used by a [bodyLength]-byte body.
  int usedBytes(int bodyLength) =>
      namePrefixBytes + senderBytes + 1 + bodyLength;

  bool fits(int bodyLength) =>
      bodyLength >= 0 && usedBytes(bodyLength) <= limit;

  int overageFor(int bodyLength) {
    final used = usedBytes(bodyLength);
    return used > limit ? used - limit : 0;
  }
}

int _uleb128Length(int value) {
  var length = 0;
  var remaining = value;
  do {
    remaining >>= 7;
    length++;
  } while (remaining != 0);
  return length;
}

/// Computes the binary channel budget for the actual transmitted [senderName].
///
/// [effectiveLimit] should be the verified firmware limit; callers pass the
/// smaller of the spec's 165 bytes and the radio's confirmed acceptance.
McoimgBinaryBudget mcoimgBinaryBudget({
  required String senderName,
  int effectiveLimit = mcoimgSpecChannelDataLimit,
}) {
  final senderBytes = utf8.encode(senderName).length;
  return McoimgBinaryBudget(
    limit: effectiveLimit,
    namePrefixBytes: _uleb128Length(senderBytes),
    senderBytes: senderBytes,
  );
}

/// Text budgets sourced from the shared protocol helpers so the editor never
/// hardcodes frame maths.
class McoimgTextBudget {
  final int channelTextBytes;
  final int directTextBytes;

  const McoimgTextBudget({
    required this.channelTextBytes,
    required this.directTextBytes,
  });

  int budgetFor(McoimgTransportKind kind) => switch (kind) {
    McoimgTransportKind.channelText => channelTextBytes,
    McoimgTransportKind.directText => directTextBytes,
    McoimgTransportKind.channelBinary => -1,
  };
}

/// Current text budgets for channel and direct messages.
McoimgTextBudget mcoimgTextBudget({String? selfName}) {
  return McoimgTextBudget(
    channelTextBytes: maxChannelMessageBytes(selfName),
    directTextBytes: maxContactMessageBytes(),
  );
}
