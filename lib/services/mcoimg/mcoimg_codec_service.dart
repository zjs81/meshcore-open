import 'dart:convert';
import 'dart:typed_data';

import '../../helpers/mcoimg/channel_app_data_helper.dart';
import '../../helpers/mcoimg/mcoimg_palette.dart';
import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../helpers/mcoimg/mcoimg_v3_codec.dart';
import '../../helpers/mcoimg/mcoimg_v4_codec.dart';
import '../../helpers/mcoimg/mcoimg_v4_model.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../models/mcoimg/mcoimg_encoding_candidate.dart';
import '../../models/mcoimg/mcoimg_message.dart';
import 'mcoimg_airtime.dart';
import 'mcoimg_transport.dart';

/// Pure encode/decode logic for MCOimg v3 and v4. It performs no I/O, no
/// Flutter work and never sends.
class McoimgCodecService {
  const McoimgCodecService();

  MCOImageV3Codec get _v3 => MCOImageV3Codec();
  MCOImageV4Codec get _v4 => const MCOImageV4Codec();

  // ---- decoding -----------------------------------------------------------

  McoimgDecodeResult decodeTextToken(String token) {
    final parsed = tryParseMcoimgTextToken(token);
    if (parsed == null) {
      return McoimgInvalidResult(message: 'Not an MCOimg token');
    }
    return decodeBody(version: parsed.version, body: parsed.body);
  }

  McoimgDecodeResult decodeChannelEnvelope(McoimgEnvelope envelope) {
    switch (envelope.dispatch) {
      case McoimgChannelDispatch.imageV3:
        return decodeBody(version: McoimgVersion.v3, body: envelope.body);
      case McoimgChannelDispatch.imageV4:
        return decodeBody(version: McoimgVersion.v4, body: envelope.body);
      case McoimgChannelDispatch.unsupportedImageVersion:
        return McoimgUnsupportedResult(
          receivedVersion: envelope.version,
          body: envelope.body,
        );
      case McoimgChannelDispatch.notApplicable:
      case McoimgChannelDispatch.notAnImage:
        return McoimgInvalidResult(
          message: 'Not an MCOimg payload',
          body: envelope.body,
        );
    }
  }

  McoimgDecodeResult decodeBody({
    required McoimgVersion version,
    required Uint8List body,
  }) {
    try {
      switch (version) {
        case McoimgVersion.v3:
          return McoimgRasterResult(image: _v3.decodeBody(body), body: body);
        case McoimgVersion.v4:
          return McoimgVectorResult(decoded: _v4.decodeBody(body), body: body);
      }
    } on MCOImageUnsupportedFormatException {
      return McoimgUnsupportedResult(
        receivedVersion: version.number,
        body: body,
      );
    } on MCOImageCodecException catch (error) {
      return McoimgInvalidResult(message: error.message, body: body);
    } on Object catch (error) {
      return McoimgInvalidResult(message: '$error', body: body);
    }
  }

  /// Lightweight inspection that never fully decodes: used to label a message.
  McoimgPayloadInfo? inspectTextToken(String token) {
    final parsed = tryParseMcoimgTextToken(token);
    if (parsed == null) return null;
    return McoimgPayloadInfo(
      version: parsed.version,
      algorithm: parsed.version == McoimgVersion.v3 ? 'v3' : 'v4',
      binaryLength: parsed.body.length,
    );
  }

  // ---- encoding -----------------------------------------------------------

  /// Encodes a v3 raster body (nonce included).
  Uint8List encodeV3Body(
    MCOImage image, {
    int compressionLevel = mcoImageCompressionLevelHigh,
  }) {
    return _v3
        .encode(
          image,
          compressionLevel: compressionLevel,
          includePacketNonce: true,
        )
        .body;
  }

  /// Encodes a v4 document body (nonce included).
  Uint8List encodeV4Body(
    MCOImageV4Document document, {
    int compressionLevel = mcoImageCompressionLevelHigh,
    int? nonce,
    String? targetName,
    int? replyTimestamp,
  }) {
    return _v4
        .encode(
          document,
          compressionLevel: compressionLevel,
          nonce: nonce,
          targetName: targetName,
          replyTimestamp: replyTimestamp,
        )
        .body;
  }

  /// Builds a v4 mixed document that embeds [image] as a single raster layer,
  /// or null when the raster uses more than the 64 distinct document colors v4
  /// permits.
  MCOImageV4Document? v4DocumentFromRaster(MCOImage image) {
    final palette = _distinctProfileColors(image);
    if (palette == null) return null;
    return MCOImageV4Document(
      mode: MCOImageV4Mode.mixed,
      width: image.width,
      height: image.height,
      paletteProfile: image.paletteProfile,
      palette: palette,
      figures: <MCOImageV4Figure>[
        MCOImageV4RasterLayer(
          x: 0,
          y: 0,
          width: image.width,
          height: image.height,
          pixels: image.pixels,
          transparentColor: image.transparentColor,
        ),
      ],
    );
  }

  List<int>? _distinctProfileColors(MCOImage image) {
    final seen = <int>{};
    for (final pixel in image.pixels) {
      seen.add(pixel);
      if (seen.length > 64) return null;
    }
    if (seen.isEmpty) {
      seen.add(
        image.paletteProfile.isDynamic
            ? MCOImageDynamicPalette.indicesFor(image.paletteProfile).first
            : 0,
      );
    }
    return seen.toList(growable: false);
  }

  // ---- candidate construction --------------------------------------------

  /// Binary budget for [senderName]; an unknown name assumes the longest name
  /// firmware keeps, like `maxChannelMessageBytes(null)`.
  static McoimgBinaryBudget binaryBudgetFor(
    String? senderName, {
    int effectiveLimit = mcoimgEffectiveChannelDataLimit,
  }) {
    if (senderName == null || senderName.isEmpty) {
      return McoimgBinaryBudget(
        limit: effectiveLimit,
        namePrefixBytes: 1,
        senderBytes: mcoimgUnknownSenderNameBytes,
      );
    }
    return mcoimgBinaryBudget(
      senderName: senderName,
      effectiveLimit: effectiveLimit,
    );
  }

  static int _senderNameBytes(String? senderName) {
    if (senderName == null || senderName.isEmpty) {
      return mcoimgUnknownSenderNameBytes;
    }
    final bytes = utf8.encode(senderName).length;
    return bytes > mcoimgUnknownSenderNameBytes
        ? mcoimgUnknownSenderNameBytes
        : bytes;
  }

  /// A copy of [body] with packet nonce [nonce]. Both v3 and v4 bodies start
  /// with the one-byte nonce, outside the compressed image.
  static Uint8List withNonce(Uint8List body, int nonce) {
    final copy = Uint8List.fromList(body);
    copy[0] = nonce & 0xff;
    return copy;
  }

  /// Builds a binary-channel candidate from a canonical [body]. A null or
  /// empty [senderName] is measured against the conservative unknown-name
  /// budget.
  McoimgEncodingCandidate binaryCandidate({
    required McoimgVersion version,
    required Uint8List body,
    required String? senderName,
    required int? spreadingFactor,
    required int? bandwidthHz,
    required int? codingRate,
    int effectiveLimit = mcoimgEffectiveChannelDataLimit,
    bool scoped = false,
    bool equivalent = true,
    bool flattened = false,
  }) {
    final appPayload = ChannelAppDataHelper.appPayloadWithoutSender(
      subtypeId: mcoimgImageSubtype,
      version: version.number,
      body: body,
    );
    final budget = binaryBudgetFor(senderName, effectiveLimit: effectiveLimit);
    final used = budget.usedBytes(body.length);
    final airtime = estimateMcoimgPacketAirtime(
      transport: McoimgTransportKind.channelBinary,
      payloadBytes: used,
      scoped: scoped,
      spreadingFactor: spreadingFactor,
      bandwidthHz: bandwidthHz,
      codingRate: codingRate,
    );
    return McoimgEncodingCandidate(
      version: version,
      transport: McoimgTransportKind.channelBinary,
      body: body,
      appPayload: appPayload,
      textToken: null,
      onTransportSize: used,
      budget: budget.limit,
      airtime: airtime.airtime,
      wireBytes: airtime.wireBytes,
      preview: decodeBody(version: version, body: body),
      equivalent: equivalent,
      flattened: flattened,
    );
  }

  /// Builds a text candidate (channel fallback or DM) from a canonical [body].
  /// [senderName] only affects the channel-text airtime estimate (firmware
  /// prefixes `"<name>: "`); null assumes the longest name.
  McoimgEncodingCandidate textCandidate({
    required McoimgVersion version,
    required Uint8List body,
    required McoimgTransportKind transport,
    required int budgetBytes,
    required int? spreadingFactor,
    required int? bandwidthHz,
    required int? codingRate,
    String? senderName,
    bool scoped = false,
    int pathBytes = 0,
    bool equivalent = true,
    bool flattened = false,
  }) {
    assert(transport.isText);
    final token = textTokenFor(version, body);
    final tokenBytes = mcoimgTextTokenBytes(token);
    final airtime = estimateMcoimgPacketAirtime(
      transport: transport,
      payloadBytes: tokenBytes,
      senderNameBytes: _senderNameBytes(senderName),
      scoped: scoped,
      pathBytes: pathBytes,
      spreadingFactor: spreadingFactor,
      bandwidthHz: bandwidthHz,
      codingRate: codingRate,
    );
    return McoimgEncodingCandidate(
      version: version,
      transport: transport,
      body: body,
      appPayload: null,
      textToken: token,
      onTransportSize: tokenBytes,
      budget: budgetBytes,
      airtime: airtime.airtime,
      wireBytes: airtime.wireBytes,
      preview: decodeBody(version: version, body: body),
      equivalent: equivalent,
      flattened: flattened,
    );
  }

  /// The exact `im3:`/`im4:` token for [body].
  String textTokenFor(McoimgVersion version, Uint8List body) {
    return switch (version) {
      McoimgVersion.v3 => MCOImageV3Codec.textFromBody(body),
      McoimgVersion.v4 => _v4.textFromBody(body),
    };
  }

  /// Builds the candidates for a finished editor [document] measured against
  /// [sendContext].
  ///
  /// A pure raster document gets v3 and v4 (the same pixels), both equivalent.
  /// Any other document (visible lines, shapes or text) gets v4 only; v3 is added just when
  /// [flattenedV3] (the document flattened to pixels) is given, marked
  /// [McoimgEncodingCandidate.flattened] so it is never picked automatically.
  /// A version the codec cannot encode (e.g. v4 with more than 64 colors) is
  /// left out; an empty list means nothing could be encoded.
  List<McoimgEncodingCandidate> candidatesForDocument({
    required McoimgEditorDocument document,
    required McoimgSendContext sendContext,
    MCOImage? flattenedV3,
    int compressionLevel = mcoImageCompressionLevelHigh,
  }) {
    final candidates = <McoimgEncodingCandidate>[];
    final pureRaster = document.isPureRaster;
    final MCOImage? v3Image = pureRaster ? document.toV3Image() : flattenedV3;
    if (v3Image != null) {
      final v3Body = _tryEncode(
        () => encodeV3Body(v3Image, compressionLevel: compressionLevel),
      );
      if (v3Body != null) {
        candidates.add(
          _wrapDocumentCandidate(
            version: McoimgVersion.v3,
            body: v3Body,
            sendContext: sendContext,
            equivalent: pureRaster,
            flattened: !pureRaster,
          ),
        );
      }
    }
    final v4Body = _tryEncode(
      () => encodeV4Body(
        document.toV4Document(),
        compressionLevel: compressionLevel,
      ),
    );
    if (v4Body != null) {
      candidates.add(
        _wrapDocumentCandidate(
          version: McoimgVersion.v4,
          body: v4Body,
          sendContext: sendContext,
        ),
      );
    }
    return candidates;
  }

  static Uint8List? _tryEncode(Uint8List Function() encode) {
    try {
      return encode();
    } on MCOImageCodecException {
      return null;
    } on FormatException {
      return null;
    }
  }

  /// Wraps [body] as a candidate for [sendContext]'s transport.
  McoimgEncodingCandidate candidateForContext({
    required McoimgVersion version,
    required Uint8List body,
    required McoimgSendContext sendContext,
    bool equivalent = true,
    bool flattened = false,
  }) => _wrapDocumentCandidate(
    version: version,
    body: body,
    sendContext: sendContext,
    equivalent: equivalent,
    flattened: flattened,
  );

  McoimgEncodingCandidate _wrapDocumentCandidate({
    required McoimgVersion version,
    required Uint8List body,
    required McoimgSendContext sendContext,
    bool equivalent = true,
    bool flattened = false,
  }) {
    if (sendContext.transport.isBinary) {
      return binaryCandidate(
        version: version,
        body: body,
        senderName: sendContext.senderName,
        effectiveLimit: sendContext.binaryLimit,
        spreadingFactor: sendContext.spreadingFactor,
        bandwidthHz: sendContext.bandwidthHz,
        codingRate: sendContext.codingRate,
        scoped: sendContext.scoped,
        equivalent: equivalent,
        flattened: flattened,
      );
    }
    return textCandidate(
      version: version,
      body: body,
      transport: sendContext.transport,
      budgetBytes: sendContext.textBudgetBytes,
      spreadingFactor: sendContext.spreadingFactor,
      bandwidthHz: sendContext.bandwidthHz,
      codingRate: sendContext.codingRate,
      senderName: sendContext.senderName,
      scoped: sendContext.scoped,
      pathBytes: sendContext.pathBytes,
      equivalent: equivalent,
      flattened: flattened,
    );
  }
}

/// Send-preview order: explicit flatten choices last, then fitting candidates
/// that decode, then ones that keep the whole drawing, then the smallest,
/// tie-breaking on v3 for pure raster. The first entry is the automatic
/// choice.
int compareMcoimgCandidates(
  McoimgEncodingCandidate a,
  McoimgEncodingCandidate b,
) {
  if (a.flattened != b.flattened) return a.flattened ? 1 : -1;
  if (a.canSend != b.canSend) return a.canSend ? -1 : 1;
  if (a.equivalent != b.equivalent) return a.equivalent ? -1 : 1;
  final bySize = a.onTransportSize.compareTo(b.onTransportSize);
  if (bySize != 0) return bySize;
  if (a.version == b.version) return 0;
  return a.version == McoimgVersion.v3 ? -1 : 1;
}
