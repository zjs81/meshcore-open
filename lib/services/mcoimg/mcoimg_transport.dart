import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show visibleForTesting;

import '../../connector/meshcore_protocol.dart';
import '../../helpers/mcoimg/channel_app_data_helper.dart';
import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../helpers/mcoimg/mcoimg_v3_codec.dart';
import '../../helpers/mcoimg/mcoimg_v4_codec.dart';
import '../../models/mcoimg/mcoimg_message.dart';
import 'mcoimg_decode_worker.dart';

/// Registered MCO Advanced application data type carried in GRP_DATA packets.
const int mcoimgAppDataType = 0x0120;

/// MCOimg content subtype (high nibble of the packed subtype/version byte).
const int mcoimgImageSubtype = 0x01;

/// Conservative maximum channel application payload from the MCOimg reference
/// spec, including the sender-name length prefix, sender-name bytes and the
/// subtype byte.
const int mcoimgSpecChannelDataLimit = 165;

/// Largest channel application payload every current companion firmware both
/// sends and delivers. v1.15 radios (172-byte frames) refuse to send, and
/// silently drop on receive, anything over 163 bytes, so an image up to the
/// spec's 165 bytes would never reach them. Used as the budget everywhere.
const int mcoimgEffectiveChannelDataLimit = 163;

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

  /// The decoded body, or empty when the token uses a format this build does
  /// not support (see [decoded]).
  final Uint8List body;

  /// The decode result: a raster/vector image, or [McoimgUnsupportedResult]
  /// for a well-formed token using an unsupported feature. Never
  /// [McoimgInvalidResult]: malformed tokens are not tokens.
  final McoimgDecodeResult decoded;

  const McoimgTextToken({
    required this.version,
    required this.token,
    required this.body,
    required this.decoded,
  });

  bool get isRenderable => decoded.isRenderable;
}

/// Longest text the token parser looks at. One packet carries far less, so
/// anything longer is ordinary text and never reaches the decoder.
const int _maxTokenChars = 512;

// Bounded by memory as well as count: a decoded image can hold a few MB of
// pixels. Together with McoimgDecodeWorker's cache this stays near 16 MB.
final _McoimgLru<String, McoimgTextToken?> _tokenCache = _McoimgLru(
  256,
  maxWeight: 2 * 1024 * 1024,
  weigh: (token) =>
      token == null ? 64 : 64 + mcoimgDecodeResultBytes(token.decoded),
);
final _McoimgLru<String, McoimgDecodeResult> _decodeCache = _McoimgLru(
  128,
  maxWeight: 6 * 1024 * 1024,
  weigh: mcoimgDecodeResultBytes,
);

/// Approximate memory held by the decode and token caches.
@visibleForTesting
int get mcoimgDecodeCacheBytes => _decodeCache.weight + _tokenCache.weight;

/// Recognises an entire message as a standalone MCOimg text token.
///
/// Recognition is strict: the message must be exactly `im3:`/`im4:` followed
/// by a Base91 body that fully decodes. Surrounding whitespace, captions,
/// links, extra words and malformed bodies leave the message as ordinary
/// text. A well-formed token that uses an unsupported codec feature is
/// returned with an [McoimgUnsupportedResult]. Results are cached by token,
/// so calling this from `build` does not decode again.
McoimgTextToken? tryParseMcoimgTextToken(String text) {
  final McoimgVersion version;
  if (text.startsWith(McoimgVersion.v3.textPrefix)) {
    version = McoimgVersion.v3;
  } else if (text.startsWith(McoimgVersion.v4.textPrefix)) {
    version = McoimgVersion.v4;
  } else {
    return null;
  }
  if (text.length > _maxTokenChars) return null;
  if (_tokenCache.containsKey(text)) return _tokenCache.get(text);
  final parsed = _parseToken(text, version);
  _tokenCache.put(text, parsed);
  return parsed;
}

McoimgTextToken? _parseToken(String text, McoimgVersion version) {
  final Uint8List body;
  try {
    body = switch (version) {
      McoimgVersion.v3 => MCOImageV3Codec.bodyFromText(text),
      McoimgVersion.v4 => const MCOImageV4Codec().bodyFromText(text),
    };
  } on MCOImageUnsupportedFormatException catch (error) {
    return McoimgTextToken(
      version: version,
      token: text,
      body: Uint8List(0),
      decoded: McoimgUnsupportedResult(
        receivedVersion: error.receivedVersion,
        body: Uint8List(0),
      ),
    );
  } on Object {
    return null;
  }
  final decoded = decodeMcoimgBodyCached(version: version, body: body);
  if (decoded is McoimgInvalidResult) return null;
  return McoimgTextToken(
    version: version,
    token: text,
    body: body,
    decoded: decoded,
  );
}

/// Decodes [body] once per distinct body and version; later calls (rebuilds,
/// the full-screen viewer, a recycled list row) reuse the result. Runs on the
/// calling isolate, bounded by the codec's decode budgets; widgets that can
/// wait use [McoimgDecodeWorker] instead (see [cachedMcoimgDecode]).
McoimgDecodeResult decodeMcoimgBodyCached({
  required McoimgVersion version,
  required Uint8List body,
}) {
  final cached = cachedMcoimgDecode(version: version, body: body);
  if (cached != null) return cached;
  final result = mcoimgDecodeBodySync(version, body);
  rememberMcoimgDecode(version: version, body: body, result: result);
  return result;
}

/// A decode already done for [body], here or by [McoimgDecodeWorker], or
/// null. Never decodes.
McoimgDecodeResult? cachedMcoimgDecode({
  required McoimgVersion version,
  required Uint8List body,
}) {
  return _decodeCache.get(_decodeKey(version, body)) ??
      McoimgDecodeWorker.instance.cached(version: version, body: body);
}

/// Keeps [result] for later [cachedMcoimgDecode] calls. A decode that did
/// not finish ([McoimgDecodeIncomplete]) is not kept, so it can be retried.
void rememberMcoimgDecode({
  required McoimgVersion version,
  required Uint8List body,
  required McoimgDecodeResult result,
}) {
  if (result is McoimgDecodeIncomplete) return;
  _decodeCache.put(_decodeKey(version, body), result);
}

String _decodeKey(McoimgVersion version, Uint8List body) =>
    '${version.number}:${base64Encode(body)}';

/// Decodes a stored binary application payload (`subtypeVersion | body`).
/// An unknown format version gives [McoimgUnsupportedResult].
McoimgDecodeResult decodeMcoimgStoredPayload(Uint8List payload) {
  if (payload.isEmpty) {
    return McoimgInvalidResult(message: 'Empty MCOimg payload');
  }
  final body = Uint8List.sublistView(payload, 1);
  final version = McoimgVersion.fromNumber(payload[0] & 0x0f);
  if (version == null || payload[0] >> 4 != mcoimgImageSubtype) {
    return McoimgUnsupportedResult(
      receivedVersion: payload[0] & 0x0f,
      body: Uint8List.fromList(body),
    );
  }
  return decodeMcoimgBodyCached(
    version: version,
    body: Uint8List.fromList(body),
  );
}

/// The standard text token (`im3:` + Base91(0x13 | body) or `im4:` +
/// Base91(body)) for a decoded [body], as other MCOimg clients copy it.
String mcoimgTextTokenForBody(McoimgVersion version, Uint8List body) {
  return switch (version) {
    McoimgVersion.v3 => MCOImageV3Codec.textFromBody(body),
    McoimgVersion.v4 => const MCOImageV4Codec().textFromBody(body),
  };
}

/// True when [text] is exactly a standalone MCOimg token.
bool isMcoimgTextToken(String text) => tryParseMcoimgTextToken(text) != null;

/// Small least-recently-used map, bounded by entry count and, with [weigh],
/// by total weight.
class _McoimgLru<K, V> {
  _McoimgLru(this.capacity, {this.maxWeight = 0, this.weigh});

  final int capacity;
  final int maxWeight;
  final int Function(V value)? weigh;
  final LinkedHashMap<K, V> _map = LinkedHashMap<K, V>();
  final Map<K, int> _weights = <K, int>{};
  int weight = 0;

  bool containsKey(K key) => _map.containsKey(key);

  V? get(K key) {
    if (!_map.containsKey(key)) return null;
    final value = _map.remove(key) as V;
    _map[key] = value;
    return value;
  }

  void put(K key, V value) {
    final size = weigh?.call(value) ?? 0;
    _evict(key);
    if (weigh != null && size > maxWeight) return;
    _map[key] = value;
    _weights[key] = size;
    weight += size;
    while (_map.length > capacity || (weigh != null && weight > maxWeight)) {
      _evict(_map.keys.first);
    }
  }

  void _evict(K key) {
    _map.remove(key);
    weight -= _weights.remove(key) ?? 0;
  }
}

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
  int effectiveLimit = mcoimgEffectiveChannelDataLimit,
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
