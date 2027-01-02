import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/heard_packet.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';

/// Raw packet as the radio pushes it after the push code, SNR and RSSI:
/// `[header][transport codes?][path_len][path][payload]`.
HeardPacket? _packet({
  required int payloadType,
  int routeType = 1,
  int pathLenRaw = 0,
  List<int> path = const [],
  required List<int> payload,
}) {
  return HeardPacket.of(
    BleRawLogRxEntry(
      timestamp: DateTime(2026, 12, 10, 12, 41, 6),
      snr: 4,
      rssi: -101,
      payload: Uint8List.fromList([
        (payloadType << 2) | routeType,
        if (routeType == 0 || routeType == 3) ...[0xDE, 0xAD, 0xBE, 0xEF],
        pathLenRaw,
        ...path,
        ...payload,
      ]),
    ),
  );
}

List<int> _le32(int v) => [v & 0xFF, v >> 8 & 0xFF, v >> 16 & 0xFF, v >> 24];

final _key = List<int>.generate(32, (i) => 0xA0 + i);

void main() {
  group('route', () {
    test('flood with hops lists them first to last', () {
      final p = _packet(
        payloadType: payloadTypeGRPTXT,
        pathLenRaw: 3,
        path: [0xC4, 0x19, 0xA3],
        payload: [0x11, 0x22, 0x33],
      )!;
      expect(p.route, HeardRoute.flood);
      expect(p.hops.map((h) => h.first), [0xC4, 0x19, 0xA3]);
      expect(p.regionScoped, isFalse);
      expect(p.payload, [0x11, 0x22, 0x33]);
    });

    test('2-byte hashes are split by width', () {
      final p = _packet(
        payloadType: payloadTypeGRPTXT,
        pathLenRaw: 0x40 | 2,
        path: [0xC4, 0x01, 0xA3, 0x02],
        payload: [0x11],
      )!;
      expect(p.hops.map((h) => h.toList()), [
        [0xC4, 0x01],
        [0xA3, 0x02],
      ]);
    });

    test('flood with no hops is Zero Hop; transport flood is scoped', () {
      final p = _packet(
        payloadType: payloadTypeADVERT,
        routeType: 0,
        payload: [0x11],
      )!;
      expect(p.route, HeardRoute.zeroHop);
      expect(p.regionScoped, isTrue);
      expect(p.hops, isEmpty);
    });

    test('direct packets list the hops still to go, the next one first', () {
      final p = _packet(
        payloadType: payloadTypeTXTMSG,
        routeType: 2,
        pathLenRaw: 2,
        path: [0x55, 0x66],
        payload: [0x4F, 0x9C, 0, 0],
      )!;
      expect(p.route, HeardRoute.direct);
      expect(p.hops.map((h) => h.toList()), [
        [0x55],
        [0x66],
      ]);
    });

    test('a direct advert with no path is a zero-hop send', () {
      final p = _packet(
        payloadType: payloadTypeADVERT,
        routeType: 2,
        payload: [0x11],
      )!;
      expect(p.route, HeardRoute.directZeroHop);
      expect(p.hops, isEmpty);
      final control = _packet(
        payloadType: payloadTypeCONTROL,
        routeType: 2,
        payload: [0x80],
      )!;
      expect(control.route, HeardRoute.directZeroHop);
      // Other direct packets with no path may come from the last repeater.
      final ack = _packet(
        payloadType: payloadTypeACK,
        routeType: 2,
        payload: [1, 2, 3, 4],
      )!;
      expect(ack.route, HeardRoute.direct);
    });

    test('a packet shorter than its path is kept as unreadable', () {
      final p = _packet(
        payloadType: payloadTypeACK,
        pathLenRaw: 4,
        payload: [1],
      )!;
      expect(p.packet, isNull);
      expect(p.type, HeardPacket.unreadable);
      expect(p.route, isNull);
      expect(p.hops, isEmpty);
      expect(p.hash, isNull);
      expect(p.payload, isEmpty);
      expect(p.fields, [(kind: HeardFieldKind.data, start: 0, end: 3)]);
    });
  });

  test(
    'copies through other repeaters share the hash; trace stages do not',
    () {
      final a = _packet(
        payloadType: payloadTypeGRPTXT,
        pathLenRaw: 1,
        path: [0xA3],
        payload: [1, 2, 3],
      )!;
      final b = _packet(
        payloadType: payloadTypeGRPTXT,
        pathLenRaw: 2,
        path: [0xC4, 0x19],
        payload: [1, 2, 3],
      )!;
      expect(a.hash, b.hash);
      // SHA-256 of type 5 then the payload, first 8 bytes.
      expect(a.hash, '9cde9054b5b1b34d');

      final trace = [1, 2, 3, 4, 5, 6, 7, 8, 0, 0xA3, 0x19];
      final t1 = _packet(
        payloadType: payloadTypeTRACE,
        routeType: 2,
        pathLenRaw: 1,
        path: [20],
        payload: trace,
      )!;
      final t2 = _packet(
        payloadType: payloadTypeTRACE,
        routeType: 2,
        pathLenRaw: 2,
        path: [20, 24],
        payload: trace,
      )!;
      expect(t1.hash, isNot(t2.hash));
      // As firmware: type 9, the path length as a uint16 (little endian),
      // then the payload.
      expect(t1.hash, '40fbcd3f86dfcb78');
    },
  );

  group('ACK', () {
    test('reads the 4-byte code little endian', () {
      final p = _packet(
        payloadType: payloadTypeACK,
        routeType: 2,
        payload: _le32(0x11223344),
      )!;
      expect(p.ackCode, 0x11223344);
    });

    test('multipart ACK skips the remaining/type byte', () {
      final p = _packet(
        payloadType: payloadTypeMULTIPART,
        routeType: 2,
        payload: [(2 << 4) | payloadTypeACK, ..._le32(0xCAFEF00D)],
      )!;
      expect(p.ackCode, 0xCAFEF00D);
    });

    test('other packets have none', () {
      final p = _packet(payloadType: payloadTypeGRPTXT, payload: [1, 2, 3, 4]);
      expect(p!.ackCode, isNull);
    });
  });

  group('addresses', () {
    test('direct message: destination then source hash', () {
      final p = _packet(
        payloadType: payloadTypeTXTMSG,
        routeType: 2,
        payload: [0x4F, 0x9C, 0xAA, 0xBB, 1, 2, 3],
      )!;
      final a = p.addresses!;
      expect(a.to, 0x4F);
      expect(a.from, [0x9C]);
    });

    for (final type in [payloadTypeREQ, payloadTypeRESPONSE, payloadTypePATH]) {
      test('type $type has the same layout', () {
        final p = _packet(payloadType: type, payload: [0x01, 0x02, 0, 0])!;
        expect(p.addresses?.to, 0x01);
        expect(p.addresses?.from, [0x02]);
      });
    }

    test('anonymous request: destination hash then the full sender key', () {
      final p = _packet(
        payloadType: payloadTypeANONREQ,
        payload: [0x4F, ..._key, 0xAA, 0xBB, 1],
      )!;
      expect(p.addresses!.to, 0x4F);
      expect(p.addresses!.from, _key);
    });

    test('channel messages have none', () {
      final p = _packet(payloadType: payloadTypeGRPTXT, payload: [1, 2, 3, 4]);
      expect(p!.addresses, isNull);
    });
  });

  group('advert', () {
    List<int> advert(List<int> appData) => [
      ..._key,
      ..._le32(1765370000),
      ...List<int>.filled(64, 0x5A),
      ...appData,
    ];

    test('reads key, time, type, location and name', () {
      final p = _packet(
        payloadType: payloadTypeADVERT,
        payload: advert([
          0x80 | 0x10 | advTypeRepeater,
          ..._le32(51507400),
          ..._le32(-127800 & 0xFFFFFFFF),
          ...utf8.encode('Ridge'),
        ]),
      )!;
      final a = p.advert!;
      expect(a.publicKey, _key);
      expect(
        a.signedAt,
        DateTime.fromMillisecondsSinceEpoch(1765370000 * 1000),
      );
      expect(a.type, advTypeRepeater);
      expect(a.latitude, closeTo(51.5074, 1e-6));
      expect(a.longitude, closeTo(-0.1278, 1e-6));
      expect(a.name, 'Ridge');
    });

    test('skips feature fields and stops at 32 app data bytes', () {
      final p = _packet(
        payloadType: payloadTypeADVERT,
        payload: advert([
          0x80 | 0x20 | advTypeChat,
          0x01,
          0x02,
          ...utf8.encode('A' * 40),
        ]),
      )!;
      final a = p.advert!;
      expect(a.latitude, isNull);
      expect(a.name, 'A' * 29);
    });

    test('no location at 0,0 and no name without the flag', () {
      final p = _packet(
        payloadType: payloadTypeADVERT,
        payload: advert([0x10 | advTypeSensor, ..._le32(0), ..._le32(0)]),
      )!;
      expect(p.advert!.latitude, isNull);
      expect(p.advert!.name, isNull);
    });
  });

  group('trace', () {
    test('pairs route hashes with the SNRs collected so far', () {
      final p = _packet(
        payloadType: payloadTypeTRACE,
        routeType: 2,
        pathLenRaw: 2,
        path: [34, (-6 * 4) & 0xFF],
        payload: [1, 2, 3, 4, 5, 6, 7, 8, 0x00, 0xA3, 0x19, 0xB2],
      )!;
      final t = p.trace!;
      expect(t.route.map((h) => h.toList()), [
        [0xA3],
        [0x19],
        [0xB2],
      ]);
      expect(t.snrs, [8.5, -6.0]);
      expect(t.tag, 0x04030201);
      expect(t.done, isFalse);
      expect(p.route, HeardRoute.direct);
      // The path holds SNRs, not repeater IDs.
      expect(p.hops, isEmpty);
    });

    test('flags 1 means 2-byte route hashes', () {
      final p = _packet(
        payloadType: payloadTypeTRACE,
        routeType: 2,
        payload: [1, 2, 3, 4, 5, 6, 7, 8, 0x01, 0xA3, 0x01, 0x19, 0x02],
      )!;
      expect(p.trace!.route.map((h) => h.toList()), [
        [0xA3, 0x01],
        [0x19, 0x02],
      ]);
      expect(p.trace!.snrs, isEmpty);
    });
  });

  group('dropped like firmware', () {
    BleRawLogRxEntry raw(List<int> bytes) => BleRawLogRxEntry(
      timestamp: DateTime(2026),
      snr: 0,
      rssi: 0,
      payload: Uint8List.fromList(bytes),
    );

    test('path mode 3 and paths over 64 bytes are unreadable', () {
      for (final pathLen in [0xFF, 0xC1, 0xC0]) {
        final p = HeardPacket.of(raw([0x0D, pathLen, 1, 2, 3, 4]));
        expect(p.type, HeardPacket.unreadable, reason: '$pathLen');
      }
      // 33 x 2 bytes is 66; 32 x 2 is the most firmware takes.
      final long = HeardPacket.of(
        raw([0x0D, 0x40 | 33, ...List.filled(70, 1)]),
      );
      expect(long.type, HeardPacket.unreadable);
      final most = HeardPacket.of(
        raw([0x0D, 0x40 | 32, ...List.filled(70, 1)]),
      );
      expect(most.type, payloadTypeACK);
      expect(most.hops, hasLength(32));
    });

    test('payload versions above 1 are unreadable', () {
      // Header 0x4D: version 2 (bits 6-7 = 1), ACK, flood.
      final v2 = HeardPacket.of(raw([0x4D, 0, 1, 2, 3, 4]));
      expect(v2.type, HeardPacket.unreadable);
      expect(v2.hash, isNull);
    });
  });

  group('plain fields', () {
    test('transport codes give the region code, flood or direct', () {
      final flood = _packet(
        payloadType: payloadTypeGRPTXT,
        routeType: 0,
        payload: [1, 2, 3],
      )!;
      expect(flood.transportCode, 0xADDE);
      expect(flood.regionScoped, isTrue);
      final direct = _packet(
        payloadType: payloadTypeACK,
        routeType: 3,
        payload: _le32(1),
      )!;
      expect(direct.transportCode, 0xADDE);
      expect(direct.regionScoped, isFalse);
      expect(
        _packet(payloadType: payloadTypeACK, payload: _le32(1))!.transportCode,
        isNull,
      );
    });

    test('channel hash and the size of the encrypted part', () {
      final channel = _packet(
        payloadType: payloadTypeGRPDATA,
        payload: [0x9C, 0xAA, 0xBB, 1, 2, 3, 4, 5],
      )!;
      expect(channel.channelHash, 0x9C);
      expect(channel.encryptedSize, 5);
      final dm = _packet(
        payloadType: payloadTypeTXTMSG,
        payload: [1, 2, 0xAA, 0xBB, 1, 2, 3],
      )!;
      expect(dm.channelHash, isNull);
      expect(dm.encryptedSize, 3);
      final anon = _packet(
        payloadType: payloadTypeANONREQ,
        payload: [1, ..._key, 0xAA, 0xBB, 1, 2],
      )!;
      expect(anon.encryptedSize, 2);
      expect(
        _packet(payloadType: payloadTypeACK, payload: _le32(1))!.encryptedSize,
        isNull,
      );
    });

    test('multipart: inner type and parts left', () {
      final p = _packet(
        payloadType: payloadTypeMULTIPART,
        routeType: 2,
        payload: [(2 << 4) | payloadTypeACK, ..._le32(1)],
      )!;
      expect(p.multipart, (innerType: payloadTypeACK, remaining: 2));
    });

    test('a trace is done once every repeater added its SNR', () {
      final p = _packet(
        payloadType: payloadTypeTRACE,
        routeType: 2,
        pathLenRaw: 2,
        path: [34, 24],
        payload: [..._le32(9), 0, 0, 0, 0, 0x00, 0xA3, 0x19],
      )!;
      expect(p.trace!.done, isTrue);
    });

    test('discovery request: type filter and tag', () {
      final p = _packet(
        payloadType: payloadTypeCONTROL,
        routeType: 2,
        payload: [0x81, 1 << advTypeRepeater, ..._le32(0x1F2E3D4C), 0, 0],
      )!;
      expect(p.discoverRequest, (
        typeFilter: 1 << advTypeRepeater,
        tag: 0x1F2E3D4C,
      ));
      expect(p.discoverAnswer, isNull);
    });

    test('discovery answer: node type, SNR, tag and key', () {
      final p = _packet(
        payloadType: payloadTypeCONTROL,
        routeType: 2,
        payload: [
          0x90 | advTypeSensor,
          (-10) & 0xFF,
          ..._le32(0x01020304),
          ..._key.take(8),
        ],
      )!;
      final a = p.discoverAnswer!;
      expect(a.nodeType, advTypeSensor);
      expect(a.snr, -2.5);
      expect(a.tag, 0x01020304);
      expect(a.key, _key.take(8));
      expect(p.discoverRequest, isNull);
      // Other control packets are neither.
      final other = _packet(
        payloadType: payloadTypeCONTROL,
        routeType: 2,
        payload: [0xA0, 1, 2, 3, 4, 5, 6],
      )!;
      expect(other.discoverRequest, isNull);
      expect(other.discoverAnswer, isNull);
    });

    test('only the first 32 app data bytes are signed', () async {
      final algo = Ed25519();
      final keys = await algo.newKeyPairFromSeed(List<int>.filled(32, 3));
      final pub = (await keys.extractPublicKey()).bytes;
      final appData = [0x80 | advTypeChat, ...List<int>.filled(31, 0x41)];
      final signature = await algo.sign([
        ...pub,
        ..._le32(1),
        ...appData,
      ], keyPair: keys);
      final p = _packet(
        payloadType: payloadTypeADVERT,
        payload: [
          ...pub,
          ..._le32(1),
          ...signature.bytes,
          ...appData,
          // Not signed, and firmware ignores them.
          1, 2, 3,
        ],
      )!;
      expect(await p.checkSignature(), isTrue);
    });

    test(
      'a signature over more than 32 app data bytes fails, as in firmware',
      () async {
        final algo = Ed25519();
        final keys = await algo.newKeyPairFromSeed(List<int>.filled(32, 4));
        final pub = (await keys.extractPublicKey()).bytes;
        final appData = [0x80 | advTypeChat, ...List<int>.filled(40, 0x42)];
        final signature = await algo.sign([
          ...pub,
          ..._le32(1),
          ...appData,
        ], keyPair: keys);
        final p = _packet(
          payloadType: payloadTypeADVERT,
          payload: [...pub, ..._le32(1), ...signature.bytes, ...appData],
        )!;
        expect(await p.checkSignature(), isFalse);
      },
    );

    test('a changed byte in the first 32 app data bytes fails', () async {
      final algo = Ed25519();
      final keys = await algo.newKeyPairFromSeed(List<int>.filled(32, 5));
      final pub = (await keys.extractPublicKey()).bytes;
      final appData = [0x80 | advTypeChat, ...List<int>.filled(31, 0x43)];
      final signature = await algo.sign([
        ...pub,
        ..._le32(1),
        ...appData,
      ], keyPair: keys);
      HeardPacket advert(List<int> data, List<int> extra) => _packet(
        payloadType: payloadTypeADVERT,
        payload: [...pub, ..._le32(1), ...signature.bytes, ...data, ...extra],
      )!;
      // Unsigned bytes after the first 32 don't matter, as in firmware.
      expect(await advert(appData, [1, 2, 3]).checkSignature(), isTrue);
      final changed = [...appData]..[5] = 0x44;
      expect(await advert(changed, [1, 2, 3]).checkSignature(), isFalse);
    });

    test('a forged advert fails the signature check, once', () async {
      final p = _packet(
        payloadType: payloadTypeADVERT,
        payload: [..._key, ..._le32(1), ...List<int>.filled(64, 0), 0x81],
      )!;
      expect(p.signatureValid, isNull);
      final check = p.checkSignature();
      expect(identical(check, p.checkSignature()), isTrue);
      expect(await check, isFalse);
      expect(p.signatureValid, isFalse);
    });
  });

  group('fields', () {
    List<(HeardFieldKind, int, int)> fields(HeardPacket p) => [
      for (final f in p.fields) (f.kind, f.start, f.end),
    ];

    test('a region flood channel message, every byte by field', () {
      final p = _packet(
        payloadType: payloadTypeGRPTXT,
        routeType: 0,
        pathLenRaw: 0x40 | 1,
        path: [0x5E, 0x10],
        payload: [0x9C, 0xAA, 0xBB, 1, 2, 3],
      )!;
      expect(fields(p), [
        (HeardFieldKind.header, 0, 1),
        (HeardFieldKind.transportCodes, 1, 5),
        (HeardFieldKind.pathLength, 5, 6),
        (HeardFieldKind.path, 6, 8),
        (HeardFieldKind.channelHash, 8, 9),
        (HeardFieldKind.mac, 9, 11),
        (HeardFieldKind.encrypted, 11, 14),
      ]);
    });

    test('an advert with a location and a name', () {
      final p = _packet(
        payloadType: payloadTypeADVERT,
        payload: [
          ..._key,
          ..._le32(1),
          ...List<int>.filled(64, 0),
          0x80 | 0x40 | 0x10 | advTypeChat,
          ...List<int>.filled(8, 1),
          0,
          0,
          ...utf8.encode('Al'),
        ],
      )!;
      expect(fields(p), [
        (HeardFieldKind.header, 0, 1),
        (HeardFieldKind.pathLength, 1, 2),
        (HeardFieldKind.publicKey, 2, 34),
        (HeardFieldKind.timestamp, 34, 38),
        (HeardFieldKind.signature, 38, 102),
        (HeardFieldKind.flags, 102, 103),
        (HeardFieldKind.location, 103, 111),
        (HeardFieldKind.features, 111, 113),
        (HeardFieldKind.name, 113, 115),
      ]);
    });

    test('an advert name ends at 32 app data bytes, the rest is data', () {
      final p = _packet(
        payloadType: payloadTypeADVERT,
        payload: [
          ..._key,
          ..._le32(1),
          ...List<int>.filled(64, 0),
          0x80 | advTypeChat,
          ...utf8.encode('A' * 40),
        ],
      )!;
      expect(fields(p).skip(5), [
        (HeardFieldKind.flags, 102, 103),
        (HeardFieldKind.name, 103, 134),
        (HeardFieldKind.data, 134, 143),
      ]);
    });

    test('a trace: SNRs as the path, then tag, auth, flags and route', () {
      final p = _packet(
        payloadType: payloadTypeTRACE,
        routeType: 2,
        pathLenRaw: 1,
        path: [34],
        payload: [1, 2, 3, 4, 5, 6, 7, 8, 0, 0xA3, 0x19],
      )!;
      expect(fields(p), [
        (HeardFieldKind.header, 0, 1),
        (HeardFieldKind.pathLength, 1, 2),
        (HeardFieldKind.snrs, 2, 3),
        (HeardFieldKind.tag, 3, 7),
        (HeardFieldKind.authCode, 7, 11),
        (HeardFieldKind.traceFlags, 11, 12),
        (HeardFieldKind.traceRoute, 12, 14),
      ]);
    });

    test('a discovery answer and a short ACK with trailing data', () {
      final answer = _packet(
        payloadType: payloadTypeCONTROL,
        routeType: 2,
        payload: [0x92, 8, ..._le32(1), ..._key.take(8)],
      )!;
      expect(fields(answer).skip(2), [
        (HeardFieldKind.controlType, 2, 3),
        (HeardFieldKind.snr, 3, 4),
        (HeardFieldKind.tag, 4, 8),
        (HeardFieldKind.key, 8, 16),
      ]);
      final ack = _packet(
        payloadType: payloadTypeACK,
        routeType: 2,
        payload: [1, 2, 3, 4, 5],
      )!;
      expect(fields(ack).skip(2), [
        (HeardFieldKind.ackCode, 2, 6),
        (HeardFieldKind.data, 6, 7),
      ]);
    });
  });
}
