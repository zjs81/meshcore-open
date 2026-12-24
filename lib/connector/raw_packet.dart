import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;

import 'meshcore_protocol.dart';

/// Decodes the firmware's encoded path_len byte into actual byte length.
/// Bits 0-5: hash count (0-63), Bits 6-7: hash size code (0=1byte ... 3=4bytes).
int decodePathByteLen(int pathLenRaw) {
  if (pathLenRaw == 0xFF || pathLenRaw == 0) return 0;
  final hashCount = pathLenRaw & 63;
  final hashSize = decodePathHashWidth(pathLenRaw);
  return hashCount * hashSize;
}

int decodePathHashWidth(int pathLenRaw) {
  if (pathLenRaw == 0xFF) return 1;
  return ((pathLenRaw >> 6) & 0x03) + 1;
}

/// Firmware-compatible packet hash: SHA256(payloadType + payload) -> first 8 bytes as hex.
String computePacketHash(int payloadType, Uint8List payload) {
  final input = Uint8List(1 + payload.length);
  input[0] = payloadType;
  input.setRange(1, input.length, payload);
  final digest = crypto.sha256.convert(input).bytes;
  return digest
      .sublist(0, 8)
      .map((b) => b.toRadixString(16).padLeft(2, '0'))
      .join();
}

/// A packet as the radio heard it: the raw bytes of PUSH_CODE_LOG_RX_DATA
/// after the push code, SNR and RSSI.
class RawPacket {
  static const int routeTransportFlood = 0x00;
  static const int routeFlood = 0x01;
  static const int routeDirect = 0x02;
  static const int routeTransportDirect = 0x03;

  final int header;
  final int routeType;
  final int payloadType;
  final int payloadVer;
  final int pathLenRaw;
  final Uint8List? transportCodes;
  final Uint8List pathBytes;
  final Uint8List payload;

  RawPacket({
    required this.header,
    required this.routeType,
    required this.payloadType,
    required this.payloadVer,
    required this.pathLenRaw,
    required this.transportCodes,
    required this.pathBytes,
    required this.payload,
  });

  /// Null when [raw] is too short for its header and path, or is a packet
  /// the radio logs and then drops (firmware `Dispatcher::tryParsePacket`):
  /// a payload version above 1, the reserved path mode 3 (0xFF included) or
  /// a path over 64 bytes.
  static RawPacket? tryParse(Uint8List raw) {
    if (raw.isEmpty) return null;
    final header = raw[0];
    if (header >> 6 > 0) return null;
    final routeType = header & 0x03;
    final hasTransport =
        routeType == routeTransportFlood || routeType == routeTransportDirect;
    var i = 1;
    final transportEnd = hasTransport ? i + 4 : i;
    if (raw.length < transportEnd + 1) return null;
    final transportCodes = hasTransport
        ? Uint8List.fromList(raw.sublist(i, transportEnd))
        : null;
    i = transportEnd;
    final pathLenRaw = raw[i++];
    if (pathLenRaw >> 6 == 3) return null;
    final pathByteLen = (pathLenRaw & 63) * ((pathLenRaw >> 6) + 1);
    final pathEnd = i + pathByteLen;
    if (pathByteLen > maxPathSize || raw.length < pathEnd) return null;
    return RawPacket(
      header: header,
      routeType: routeType,
      payloadType: (header >> 2) & 0x0F,
      payloadVer: (header >> 6) & 0x03,
      pathLenRaw: pathLenRaw,
      transportCodes: transportCodes,
      pathBytes: Uint8List.fromList(raw.sublist(i, pathEnd)),
      payload: Uint8List.fromList(raw.sublist(pathEnd)),
    );
  }

  bool get isFlood =>
      routeType == routeFlood || routeType == routeTransportFlood;

  int get hopCount => pathLenRaw & 63;
  int get pathHashWidth => ((pathLenRaw >> 6) & 0x03) + 1;

  /// Same for every copy of the packet, as repeaters change only the path.
  /// A trace also hashes its path length, as in firmware
  /// `Packet::calculatePacketHash`, so each stage differs; firmware keeps it
  /// as a uint16, so it is 2 bytes, little endian.
  String get hash => computePacketHash(
    payloadType,
    payloadType == payloadTypeTRACE
        ? Uint8List.fromList([pathLenRaw, 0, ...payload])
        : payload,
  );
}
