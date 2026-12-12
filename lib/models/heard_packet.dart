import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import '../connector/meshcore_protocol.dart';
import '../connector/raw_packet.dart';
import '../helpers/guessed_location_estimator.dart';
import '../helpers/path_helper.dart';
import '../services/ble_debug_log_service.dart';
import '../utils/advert_signature.dart';

/// How a heard packet reached the radio. [zeroHop] is a flood packet with no
/// hops; [directZeroHop] a zero-hop send (firmware `Mesh::sendZeroHop`: direct
/// with an empty path), known only for adverts and control packets, which are
/// never direct-routed through repeaters.
enum HeardRoute { flood, zeroHop, directZeroHop, direct }

/// The plain parts of an advert (firmware `Mesh::createAdvert`).
class HeardAdvert {
  final Uint8List publicKey;
  final DateTime signedAt;
  final int type;
  final double? latitude;
  final double? longitude;
  final String? name;

  const HeardAdvert({
    required this.publicKey,
    required this.signedAt,
    required this.type,
    this.latitude,
    this.longitude,
    this.name,
  });
}

/// A trace on its way: its tag, the hashes it must pass and the SNR each
/// repeater heard it with so far (firmware `Mesh::onRecvPacket`).
class HeardTrace {
  final int tag;
  final List<Uint8List> route;
  final List<double> snrs;

  const HeardTrace({
    required this.tag,
    required this.route,
    required this.snrs,
  });

  /// Every repeater on the route has passed it on.
  bool get done => snrs.length >= route.length;
}

/// A node discovery request (firmware `CTL_TYPE_NODE_DISCOVER_REQ`): the
/// node types asked for, as a bit mask of `advType*`, and the tag answers
/// carry back.
typedef HeardDiscoverRequest = ({int typeFilter, int tag});

/// An answer to a node discovery request (`CTL_TYPE_NODE_DISCOVER_RESP`):
/// the node's type, the SNR it heard the request with, the request's tag and
/// the node's key (8 bytes, or 32 when the request asked for full keys).
typedef HeardDiscoverAnswer = ({
  int nodeType,
  double snr,
  int tag,
  Uint8List key,
});

/// The parts of a packet's bytes, for the byte view.
enum HeardFieldKind {
  header,
  transportCodes,
  pathLength,
  path,
  snrs,
  destination,
  source,
  senderKey,
  mac,
  encrypted,
  channelHash,
  publicKey,
  timestamp,
  signature,
  flags,
  location,
  features,
  name,
  ackCode,
  multipart,
  tag,
  authCode,
  traceFlags,
  traceRoute,
  controlType,
  typeFilter,
  since,
  snr,
  key,
  data,
}

/// [start] and [end] index the entry's bytes.
typedef HeardField = ({HeardFieldKind kind, int start, int end});

/// A packet from the BLE debug log's heard packets, read only from what is
/// plain in it.
class HeardPacket {
  HeardPacket._(this.entry, this.packet);

  final BleRawLogRxEntry entry;

  /// Null when the bytes are too short or the radio drops the packet
  /// ([RawPacket.tryParse]).
  final RawPacket? packet;

  static final Expando<HeardPacket> _cache = Expando();

  static HeardPacket of(BleRawLogRxEntry entry) =>
      _cache[entry] ??= HeardPacket._(entry, RawPacket.tryParse(entry.payload));

  /// [type] of a packet that can't be read.
  static const int unreadable = -1;

  DateTime get time => entry.timestamp;
  int get type => packet?.payloadType ?? unreadable;
  Uint8List get payload => packet?.payload ?? Uint8List(0);

  /// Null for a packet that can't be read.
  HeardRoute? get route {
    final packet = this.packet;
    if (packet == null) return null;
    if (!packet.isFlood) {
      return packet.pathBytes.isEmpty &&
              (type == payloadTypeADVERT || type == payloadTypeCONTROL)
          ? HeardRoute.directZeroHop
          : HeardRoute.direct;
    }
    return packet.hopCount == 0 ? HeardRoute.zeroHop : HeardRoute.flood;
  }

  bool get regionScoped => packet?.routeType == RawPacket.routeTransportFlood;

  /// The first transport code: worked out by the sender from the region's
  /// key and this packet (firmware `TransportKey::calcTransportCode`), so it
  /// differs from packet to packet and names no region by itself. Null
  /// without transport codes.
  int? get transportCode {
    final codes = packet?.transportCodes;
    if (codes == null) return null;
    return codes[0] | codes[1] << 8;
  }

  /// The path's repeater IDs. A flood packet lists the repeaters it came
  /// through, first to last; a direct one the repeaters still to go, the next
  /// one first (each removes itself). A trace's path holds SNRs instead, so
  /// it has none.
  late final List<Uint8List> hops = packet == null || type == payloadTypeTRACE
      ? const []
      : PathHelper.splitPathBytes(packet!.pathBytes, packet!.pathHashWidth);

  /// Same for every copy of the packet; null when it can't be read.
  String? get hash => packet == null ? null : entry.packetHash;

  /// The 1-byte hash of the channel of a channel message or data.
  int? get channelHash =>
      (type == payloadTypeGRPTXT || type == payloadTypeGRPDATA) &&
          payload.isNotEmpty
      ? payload[0]
      : null;

  /// Size of the encrypted part of a channel or two-node packet.
  int? get encryptedSize {
    final before = switch (type) {
      payloadTypeGRPTXT || payloadTypeGRPDATA => 3,
      payloadTypeTXTMSG ||
      payloadTypeREQ ||
      payloadTypeRESPONSE ||
      payloadTypePATH => 4,
      payloadTypeANONREQ => 35,
      _ => null,
    };
    if (before == null) return null;
    return max(0, payload.length - before);
  }

  /// The code an ACK (or multipart ACK) confirms; null for other packets.
  int? get ackCode {
    final view = ByteData.sublistView(payload);
    if (type == payloadTypeACK && payload.length >= 4) {
      return view.getUint32(0, Endian.little);
    }
    if (type == payloadTypeMULTIPART &&
        payload.length >= 5 &&
        payload[0] & 0x0F == payloadTypeACK) {
      return view.getUint32(1, Endian.little);
    }
    return null;
  }

  /// A multipart packet's inner payload type and how many parts follow it
  /// (firmware `Mesh::createMultiAck`).
  ({int innerType, int remaining})? get multipart =>
      type == payloadTypeMULTIPART && payload.isNotEmpty
      ? (innerType: payload[0] & 0x0F, remaining: payload[0] >> 4)
      : null;

  /// Destination hash and sender: a 1-byte hash for direct messages,
  /// requests, responses and paths; the full public key for anonymous
  /// requests (firmware `createDatagram`, `createAnonDatagram`).
  ({int to, Uint8List from})? get addresses {
    switch (type) {
      case payloadTypeTXTMSG:
      case payloadTypeREQ:
      case payloadTypeRESPONSE:
      case payloadTypePATH:
        if (payload.length < 4) return null;
        return (to: payload[0], from: Uint8List.sublistView(payload, 1, 2));
      case payloadTypeANONREQ:
        if (payload.length < 35) return null;
        return (to: payload[0], from: Uint8List.sublistView(payload, 1, 33));
    }
    return null;
  }

  late final HeardAdvert? advert = _advert();

  HeardAdvert? _advert() {
    const keySize = 32;
    const appDataStart = keySize + 4 + 64;
    if (type != payloadTypeADVERT || payload.length <= appDataStart) {
      return null;
    }
    final view = ByteData.sublistView(payload);
    // Only the first 32 app data bytes are signed and parsed by firmware.
    final appData = Uint8List.sublistView(
      payload,
      appDataStart,
      min(payload.length, appDataStart + 32),
    );
    final flags = appData[0];
    var i = 1;
    double? lat;
    double? lon;
    if (flags & 0x10 != 0 && appData.length >= i + 8) {
      final data = ByteData.sublistView(appData);
      final la = data.getInt32(i, Endian.little) / 1e6;
      final lo = data.getInt32(i + 4, Endian.little) / 1e6;
      if (isPlausibleLocation(la, lo)) {
        lat = la;
        lon = lo;
      }
      i += 8;
    }
    if (flags & 0x20 != 0) i += 2;
    if (flags & 0x40 != 0) i += 2;
    String? name;
    if (flags & 0x80 != 0 && appData.length > i) {
      var bytes = appData.sublist(i);
      final nul = bytes.indexOf(0);
      if (nul >= 0) bytes = bytes.sublist(0, nul);
      final text = utf8.decode(bytes, allowMalformed: true);
      if (text.isNotEmpty) name = text;
    }
    return HeardAdvert(
      publicKey: Uint8List.fromList(payload.sublist(0, keySize)),
      signedAt: DateTime.fromMillisecondsSinceEpoch(
        view.getUint32(keySize, Endian.little) * 1000,
      ),
      type: flags & 0x0F,
      latitude: lat,
      longitude: lon,
      name: name,
    );
  }

  /// Whether an advert's signature matches its key; null until
  /// [checkSignature] has finished.
  bool? signatureValid;
  Future<bool>? _signatureCheck;

  /// Checks an advert's signature once, however often it is called, over
  /// what firmware checks (`Mesh::onRecvPacket`): key, time, signature and
  /// the first 32 app data bytes.
  Future<bool> checkSignature() => _signatureCheck ??= () async {
    const signed = 32 + 4 + 64 + 32;
    return signatureValid = await verifyAdvertSignature(
      Uint8List.sublistView(payload, 0, min(payload.length, signed)),
    );
  }();

  /// Payload: tag (4), auth code (4), flags (1), then the route hashes of
  /// `1 << (flags & 3)` bytes each. The path holds one SNR x 4 per repeater
  /// that passed it on.
  HeardTrace? get trace {
    if (type != payloadTypeTRACE || payload.length < 9) return null;
    final width = 1 << (payload[8] & 0x03);
    final route = <Uint8List>[
      for (var i = 9; i + width <= payload.length; i += width)
        Uint8List.sublistView(payload, i, i + width),
    ];
    return HeardTrace(
      tag: ByteData.sublistView(payload).getUint32(0, Endian.little),
      route: route,
      snrs: [for (final b in packet!.pathBytes) b.toSigned(8) / 4],
    );
  }

  /// Control payload: subtype in the high 4 bits of byte 0, then for a
  /// request the type filter and tag (`MyMesh::onControlDataRecv`).
  HeardDiscoverRequest? get discoverRequest {
    if (type != payloadTypeCONTROL ||
        payload.length < 6 ||
        payload[0] >> 4 != controlSubtypeDiscoverReq) {
      return null;
    }
    return (
      typeFilter: payload[1],
      tag: ByteData.sublistView(payload).getUint32(2, Endian.little),
    );
  }

  /// For an answer: node type in the low 4 bits of byte 0, SNR x 4, the tag,
  /// then the key.
  HeardDiscoverAnswer? get discoverAnswer {
    if (type != payloadTypeCONTROL ||
        payload.length < 7 ||
        payload[0] >> 4 != controlSubtypeDiscoverResp) {
      return null;
    }
    return (
      nodeType: payload[0] & 0x0F,
      snr: payload[1].toSigned(8) / 4,
      tag: ByteData.sublistView(payload).getUint32(2, Endian.little),
      key: Uint8List.sublistView(payload, 6, min(payload.length, 6 + 32)),
    );
  }

  /// Every byte of the entry by field, in order. A packet that can't be read
  /// is all [HeardFieldKind.data].
  late final List<HeardField> fields = _fields();

  List<HeardField> _fields() {
    final bytes = entry.payload;
    final out = <HeardField>[];
    var i = 0;
    void add(HeardFieldKind kind, int length) {
      final end = min(bytes.length, i + length);
      if (end <= i) return;
      out.add((kind: kind, start: i, end: end));
      i = end;
    }

    void rest(HeardFieldKind kind) => add(kind, bytes.length - i);

    final packet = this.packet;
    if (packet == null) {
      rest(HeardFieldKind.data);
      return out;
    }
    add(HeardFieldKind.header, 1);
    if (packet.transportCodes != null) add(HeardFieldKind.transportCodes, 4);
    add(HeardFieldKind.pathLength, 1);
    add(
      type == payloadTypeTRACE ? HeardFieldKind.snrs : HeardFieldKind.path,
      packet.pathBytes.length,
    );
    switch (type) {
      case payloadTypeTXTMSG:
      case payloadTypeREQ:
      case payloadTypeRESPONSE:
      case payloadTypePATH:
        add(HeardFieldKind.destination, 1);
        add(HeardFieldKind.source, 1);
        add(HeardFieldKind.mac, 2);
        rest(HeardFieldKind.encrypted);
      case payloadTypeANONREQ:
        add(HeardFieldKind.destination, 1);
        add(HeardFieldKind.senderKey, 32);
        add(HeardFieldKind.mac, 2);
        rest(HeardFieldKind.encrypted);
      case payloadTypeGRPTXT:
      case payloadTypeGRPDATA:
        add(HeardFieldKind.channelHash, 1);
        add(HeardFieldKind.mac, 2);
        rest(HeardFieldKind.encrypted);
      case payloadTypeADVERT:
        add(HeardFieldKind.publicKey, 32);
        add(HeardFieldKind.timestamp, 4);
        add(HeardFieldKind.signature, 64);
        // Firmware reads only the first 32 app data bytes; the rest is data.
        final appDataEnd = i + 32;
        final flags = i < bytes.length ? bytes[i] : 0;
        add(HeardFieldKind.flags, 1);
        if (flags & 0x10 != 0) add(HeardFieldKind.location, 8);
        add(
          HeardFieldKind.features,
          (flags & 0x20 != 0 ? 2 : 0) + (flags & 0x40 != 0 ? 2 : 0),
        );
        if (flags & 0x80 != 0) add(HeardFieldKind.name, appDataEnd - i);
      case payloadTypeACK:
        add(HeardFieldKind.ackCode, 4);
      case payloadTypeMULTIPART:
        add(HeardFieldKind.multipart, 1);
        if (multipart?.innerType == payloadTypeACK) {
          add(HeardFieldKind.ackCode, 4);
        }
      case payloadTypeTRACE:
        add(HeardFieldKind.tag, 4);
        add(HeardFieldKind.authCode, 4);
        add(HeardFieldKind.traceFlags, 1);
        rest(HeardFieldKind.traceRoute);
      case payloadTypeCONTROL:
        add(HeardFieldKind.controlType, 1);
        if (discoverRequest != null) {
          add(HeardFieldKind.typeFilter, 1);
          add(HeardFieldKind.tag, 4);
          add(HeardFieldKind.since, 4);
        } else if (discoverAnswer != null) {
          add(HeardFieldKind.snr, 1);
          add(HeardFieldKind.tag, 4);
          rest(HeardFieldKind.key);
        }
    }
    rest(HeardFieldKind.data);
    return out;
  }
}
