import 'dart:typed_data';

import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../helpers/mcoimg/mcoimg_v4_model.dart';
import '../../services/mcoimg/mcoimg_transport.dart';

/// Metadata describing a decoded or inspected MCOimg body.
class McoimgPayloadInfo {
  final McoimgVersion version;
  final String algorithm;
  final int binaryLength;

  const McoimgPayloadInfo({
    required this.version,
    required this.algorithm,
    required this.binaryLength,
  });
}

/// A typed MCOimg decode result. A failure never returns a partially decoded
/// image: [McoimgInvalidResult] carries no pixels.
sealed class McoimgDecodeResult {
  /// Original body bytes (nonce included), preserved for re-send/inspection.
  final Uint8List body;

  /// Codec version, or null when it could not be determined (invalid data).
  final McoimgVersion? version;

  const McoimgDecodeResult({required this.body, this.version});

  bool get isRenderable =>
      this is McoimgRasterResult || this is McoimgVectorResult;
}

/// A lossless indexed raster image (MCOimg v3).
class McoimgRasterResult extends McoimgDecodeResult {
  final MCOImage image;

  McoimgRasterResult({
    required this.image,
    required super.body,
    McoimgVersion version = McoimgVersion.v3,
  }) : super(version: version);
}

/// A vector/mixed document (MCOimg v4).
class McoimgVectorResult extends McoimgDecodeResult {
  final DecodedMCOImageV4 decoded;

  McoimgVectorResult({
    required this.decoded,
    required super.body,
    McoimgVersion version = McoimgVersion.v4,
  }) : super(version: version);
}

/// An image content subtype with a format version this build does not know.
class McoimgUnsupportedResult extends McoimgDecodeResult {
  final int receivedVersion;

  McoimgUnsupportedResult({required this.receivedVersion, required super.body})
    : super(version: null);
}

/// Malformed or reserved data. [message] is for diagnostics only.
class McoimgInvalidResult extends McoimgDecodeResult {
  final String message;

  McoimgInvalidResult({required this.message, Uint8List? body})
    : super(body: body ?? Uint8List(0), version: null);
}
