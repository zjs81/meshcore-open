import '../../utils/lora_airtime.dart';
import 'mcoimg_transport.dart';

/// Estimated on-air size and airtime of ONE MCOimg packet.
///
/// This is the local transmitter's time for a single MeshCore packet; it is
/// not total mesh occupancy and not a delivery time. When the radio parameters
/// are missing or invalid [airtime] is null and the UI shows "unknown".
class McoimgAirtimeEstimate {
  final Duration? airtime;

  /// Estimated bytes of the whole packet on air.
  final int wireBytes;

  const McoimgAirtimeEstimate({required this.airtime, required this.wireBytes});

  bool get hasAirtime => airtime != null;
}

/// AES-128 block size the firmware zero-pads the encrypted region to.
const int _cipherBlockBytes = 16;

/// Two-byte MAC firmware puts in front of the ciphertext (CIPHER_MAC_SIZE).
const int _macBytes = 2;

/// Packet header byte plus the path-length byte (Packet::writeTo).
const int _packetHeaderBytes = 2;

/// Transport codes a scoped flood carries (two uint16, Packet::writeTo).
const int _transportCodeBytes = 4;

/// Name prefix assumed for channel text when the radio name is unknown: the
/// longest name firmware keeps (31 bytes), as `maxChannelMessageBytes(null)`.
const int mcoimgUnknownSenderNameBytes = 31;

/// Plaintext firmware encrypts for one MCOimg packet:
///
/// - binary channel (`BaseChatMesh::sendGroupData`): `dataType(2) | len(1) |
///   appPayload`, where [payloadBytes] is the full app payload including the
///   sender-name prefix;
/// - channel text (`sendGroupMessage`): `timestamp(4) | flags(1) | name |
///   ": " | token`;
/// - direct text (`composeMsgPacket`): `timestamp(4) | flags(1) | token`.
int mcoimgPacketPlaintextBytes({
  required McoimgTransportKind transport,
  required int payloadBytes,
  int senderNameBytes = mcoimgUnknownSenderNameBytes,
}) {
  final payload = payloadBytes < 0 ? 0 : payloadBytes;
  return switch (transport) {
    McoimgTransportKind.channelBinary => 3 + payload,
    McoimgTransportKind.channelText => 5 + senderNameBytes + 2 + payload,
    McoimgTransportKind.directText => 5 + payload,
  };
}

/// Estimates the on-air bytes and airtime of one MCOimg packet.
///
/// [payloadBytes] is the full binary app payload (sender-name prefix included)
/// or the UTF-8 token length. On air the packet is header and path length (2),
/// transport codes when [scoped] (4), [pathBytes] on a direct route, the
/// channel hash (1) or destination and source hashes (2 for DMs), the MAC (2)
/// and the plaintext zero-padded to 16-byte AES blocks.
McoimgAirtimeEstimate estimateMcoimgPacketAirtime({
  required McoimgTransportKind transport,
  required int payloadBytes,
  int senderNameBytes = mcoimgUnknownSenderNameBytes,
  bool scoped = false,
  int pathBytes = 0,
  required int? spreadingFactor,
  required int? bandwidthHz,
  required int? codingRate,
}) {
  final plaintext = mcoimgPacketPlaintextBytes(
    transport: transport,
    payloadBytes: payloadBytes,
    senderNameBytes: senderNameBytes,
  );
  final padded =
      ((plaintext + _cipherBlockBytes - 1) ~/ _cipherBlockBytes) *
      _cipherBlockBytes;
  final hashBytes = transport == McoimgTransportKind.directText ? 2 : 1;
  final wireBytes =
      _packetHeaderBytes +
      (scoped ? _transportCodeBytes : 0) +
      (pathBytes < 0 ? 0 : pathBytes) +
      hashBytes +
      _macBytes +
      padded;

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
