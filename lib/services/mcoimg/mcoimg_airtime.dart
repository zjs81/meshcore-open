import '../../utils/lora_airtime.dart';

/// Estimated on-air size and airtime of ONE MCOimg packet.
///
/// This models the local transmitter occupancy of a single MeshCore packet; it
/// is not total mesh occupancy and is not a delivery time. When the radio
/// parameters are missing or invalid [airtime] is null and the UI must show
/// "unknown" rather than fabricate a value.
class McoimgAirtimeEstimate {
  final Duration? airtime;

  /// Estimated on-air bytes of the single packet (payload only; MeshCore
  /// routing/scope overhead is included only when [scopeBytes] is supplied).
  final int wireBytes;

  const McoimgAirtimeEstimate({required this.airtime, required this.wireBytes});

  bool get hasAirtime => airtime != null;
}

/// MeshCore per-packet transport overhead that is independent of the payload:
/// one source-hash and one destination-hash byte plus the two-byte MAC that
/// wraps the encrypted application region.
///
/// These values are NOT derivable from this repository and may drift with
/// firmware; callers should treat the result as a lower bound and verify on
/// hardware (see documentation/image-messages.md).
const int kMcoimgGrpRoutingOverheadBytes = 4;

/// AES-128 block size firmware pads the encrypted application region to.
const int _cipherBlockBytes = 16;

/// Estimates the on-air bytes and airtime of one MCOimg packet.
///
/// [appPayloadBytes] is the application payload carried inside the encrypted
/// region: `dataType(2) + app payload` for a binary channel image, or the UTF-8
/// text token length for a text/DM image. [scopeBytes] is the optional
/// flood-scope/path prefix length, when known.
McoimgAirtimeEstimate estimateMcoimgPacketAirtime({
  required int appPayloadBytes,
  required bool isBinaryChannel,
  required int? spreadingFactor,
  required int? bandwidthHz,
  required int? codingRate,
  int scopeBytes = 0,
}) {
  // Binary channel GRP_DATA carries a leading 16-bit data type that the text
  // transports do not.
  final dataTypeBytes = isBinaryChannel ? 2 : 0;
  final rawPlaintext = appPayloadBytes + dataTypeBytes;
  final plaintext = rawPlaintext < 0 ? 0 : rawPlaintext;
  final padded =
      ((plaintext + _cipherBlockBytes - 1) ~/ _cipherBlockBytes) *
      _cipherBlockBytes;
  final scope = scopeBytes < 0 ? 0 : scopeBytes;
  final wireBytes = kMcoimgGrpRoutingOverheadBytes + scope + padded;

  final cr = codingRate == null ? null : normalizeCodingRate(codingRate);
  if (!areLoRaParamsValid(
    spreadingFactor: spreadingFactor,
    bandwidthHz: bandwidthHz,
    codingRate: cr,
  )) {
    return McoimgAirtimeEstimate(airtime: null, wireBytes: wireBytes);
  }

  final airtime = loraTimeOnAir(
    payloadBytes: wireBytes,
    spreadingFactor: spreadingFactor!,
    bandwidthHz: bandwidthHz!,
    codingRate: cr!,
  );
  return McoimgAirtimeEstimate(airtime: airtime, wireBytes: wireBytes);
}
