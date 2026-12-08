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

  /// Builds a binary-channel candidate from a canonical [body].
  McoimgEncodingCandidate binaryCandidate({
    required McoimgVersion version,
    required Uint8List body,
    required String senderName,
    required int? spreadingFactor,
    required int? bandwidthHz,
    required int? codingRate,
    int effectiveLimit = mcoimgSpecChannelDataLimit,
    bool equivalent = true,
  }) {
    final appPayload = ChannelAppDataHelper.appPayloadWithoutSender(
      subtypeId: mcoimgImageSubtype,
      version: version.number,
      body: body,
    );
    final budget = mcoimgBinaryBudget(
      senderName: senderName,
      effectiveLimit: effectiveLimit,
    );
    final airtime = estimateMcoimgPacketAirtime(
      appPayloadBytes: appPayload.length,
      isBinaryChannel: true,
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
      onTransportSize: budget.usedBytes(body.length),
      budget: budget.limit,
      airtime: airtime.airtime,
      wireBytes: airtime.wireBytes,
      preview: decodeBody(version: version, body: body),
      equivalent: equivalent,
    );
  }

  /// Builds a text candidate (channel fallback or DM) from a canonical [body].
  McoimgEncodingCandidate textCandidate({
    required McoimgVersion version,
    required Uint8List body,
    required McoimgTransportKind transport,
    required int budgetBytes,
    required int? spreadingFactor,
    required int? bandwidthHz,
    required int? codingRate,
    bool equivalent = true,
  }) {
    assert(transport.isText);
    final token = _textTokenFor(version, body);
    final tokenBytes = mcoimgTextTokenBytes(token);
    final airtime = estimateMcoimgPacketAirtime(
      appPayloadBytes: tokenBytes,
      isBinaryChannel: false,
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
    );
  }

  String _textTokenFor(McoimgVersion version, Uint8List body) {
    return switch (version) {
      McoimgVersion.v3 => MCOImageV3Codec.textFromBody(body),
      McoimgVersion.v4 => _v4.textFromBody(body),
    };
  }

  /// Builds the v3 and v4 candidates for a finished editor [document] on
  /// [transport]. v3 flattens vector figures away, so it is only marked
  /// equivalent for pure raster documents; v4 always preserves the document.
  List<McoimgEncodingCandidate> candidatesForDocument({
    required McoimgEditorDocument document,
    required McoimgTransportKind transport,
    required String senderName,
    required int effectiveLimit,
    required int textBudgetBytes,
    int? spreadingFactor,
    int? bandwidthHz,
    int? codingRate,
    int compressionLevel = mcoImageCompressionLevelHigh,
  }) {
    final candidates = <McoimgEncodingCandidate>[];
    final v3Body = encodeV3Body(
      document.toV3Image(),
      compressionLevel: compressionLevel,
    );
    candidates.add(
      _wrapDocumentCandidate(
        version: McoimgVersion.v3,
        body: v3Body,
        transport: transport,
        senderName: senderName,
        effectiveLimit: effectiveLimit,
        textBudgetBytes: textBudgetBytes,
        spreadingFactor: spreadingFactor,
        bandwidthHz: bandwidthHz,
        codingRate: codingRate,
        equivalent: !document.hasVectorContent,
      ),
    );
    final v4Body = encodeV4Body(
      document.toV4Document(),
      compressionLevel: compressionLevel,
    );
    candidates.add(
      _wrapDocumentCandidate(
        version: McoimgVersion.v4,
        body: v4Body,
        transport: transport,
        senderName: senderName,
        effectiveLimit: effectiveLimit,
        textBudgetBytes: textBudgetBytes,
        spreadingFactor: spreadingFactor,
        bandwidthHz: bandwidthHz,
        codingRate: codingRate,
      ),
    );
    return candidates;
  }

  McoimgEncodingCandidate _wrapDocumentCandidate({
    required McoimgVersion version,
    required Uint8List body,
    required McoimgTransportKind transport,
    required String senderName,
    required int effectiveLimit,
    required int textBudgetBytes,
    required int? spreadingFactor,
    required int? bandwidthHz,
    required int? codingRate,
    bool equivalent = true,
  }) {
    if (transport.isBinary) {
      return binaryCandidate(
        version: version,
        body: body,
        senderName: senderName,
        effectiveLimit: effectiveLimit,
        spreadingFactor: spreadingFactor,
        bandwidthHz: bandwidthHz,
        codingRate: codingRate,
        equivalent: equivalent,
      );
    }
    return textCandidate(
      version: version,
      body: body,
      transport: transport,
      budgetBytes: textBudgetBytes,
      spreadingFactor: spreadingFactor,
      bandwidthHz: bandwidthHz,
      codingRate: codingRate,
      equivalent: equivalent,
    );
  }
}
