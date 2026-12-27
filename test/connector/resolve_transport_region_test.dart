import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/connector/raw_packet.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/region_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

Uint8List _defaultScopeReply(String name, Uint8List key) {
  final frame = Uint8List(1 + defaultFloodScopeNameSize + floodScopeKeySize);
  frame[0] = respCodeDefaultFloodScope;
  final nameBytes = utf8.encode(name);
  frame.setRange(1, 1 + nameBytes.length, nameBytes);
  frame.setRange(1 + defaultFloodScopeNameSize, frame.length, key);
  return frame;
}

RawPacket _packet({
  int routeType = RawPacket.routeTransportFlood,
  int payloadType = 0x05,
  Uint8List? transportCodes,
  Uint8List? payload,
}) {
  final body = payload ?? Uint8List.fromList([0x10, 0x20, 0x30, 0x40]);
  return RawPacket(
    header: (payloadType << 2) | routeType,
    routeType: routeType,
    payloadType: payloadType,
    payloadVer: 0,
    pathLenRaw: 0,
    transportCodes: transportCodes,
    pathBytes: Uint8List(0),
    payload: body,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MeshCoreConnector connector;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    connector = MeshCoreConnector();
  });

  tearDown(() {
    connector.dispose();
  });

  group('floodScopeKeyForRegion', () {
    test('matches SHA-256(#region)[0..16], normalizes prefix, and caches', () {
      final expected = Uint8List.fromList(
        crypto.sha256.convert(utf8.encode('#eu-west')).bytes.sublist(0, 16),
      );
      final withoutHash = floodScopeKeyForRegion('eu-west');
      final withHash = floodScopeKeyForRegion('#eu-west');

      expect(withoutHash, expected);
      expect(withHash, expected);
      expect(identical(withoutHash, withHash), isTrue);
      expect(() => withoutHash[0] ^= 0xFF, throwsUnsupportedError);
    });

    test('stays consistent after cache overflow (>256 distinct regions)', () {
      final firstKey = Uint8List.fromList(floodScopeKeyForRegion('region-0'));
      for (var i = 0; i < 300; i++) {
        final region = 'region-$i';
        final expected = crypto.sha256
            .convert(utf8.encode('#$region'))
            .bytes
            .sublist(0, 16);
        expect(floodScopeKeyForRegion(region), expected);
      }
      expect(floodScopeKeyForRegion('region-0'), firstKey);
    });
  });

  group('resolveTransportRegion', () {
    test('resolves matching region and dedupes leading #', () {
      RegionStore().saveRegions(['trail', '#trail', 'eu-west']);
      final payload = Uint8List.fromList([0xAA, 0xBB, 0xCC]);
      final code = floodTransportCode(
        scopeKey: floodScopeKeyForRegion('trail'),
        payloadType: 0x05,
        payload: payload,
      );
      final packet = _packet(
        transportCodes: Uint8List.fromList([...code, 0x00, 0x00]),
        payload: payload,
      );

      expect(connector.resolveTransportRegion(packet), 'trail');
    });

    test('returns null for non-transport-flood or invalid transportCodes', () {
      RegionStore().addRegion('trail');
      final payload = Uint8List.fromList([0xAA, 0xBB, 0xCC]);
      final code = floodTransportCode(
        scopeKey: floodScopeKeyForRegion('trail'),
        payloadType: 0x05,
        payload: payload,
      );

      expect(
        connector.resolveTransportRegion(
          _packet(
            routeType: RawPacket.routeFlood,
            transportCodes: Uint8List.fromList([...code, 0, 0]),
            payload: payload,
          ),
        ),
        isNull,
      );
      expect(
        connector.resolveTransportRegion(
          _packet(
            routeType: RawPacket.routeTransportDirect,
            transportCodes: Uint8List.fromList([...code, 0, 0]),
            payload: payload,
          ),
        ),
        isNull,
      );
      expect(
        connector.resolveTransportRegion(
          _packet(transportCodes: null, payload: payload),
        ),
        isNull,
      );
      expect(
        connector.resolveTransportRegion(
          _packet(transportCodes: Uint8List(0), payload: payload),
        ),
        isNull,
      );
      expect(
        connector.resolveTransportRegion(
          _packet(
            transportCodes: Uint8List.fromList([code[0]]),
            payload: payload,
          ),
        ),
        isNull,
      );
    });

    test('returns null when two regions match the same transport code', () {
      RegionStore().addRegion('trail');
      // Give a different radio default region the exact same scope key so
      // both 'trail' and 'alias' match the same transport code.
      connector.handleFrameForTest(
        _defaultScopeReply('alias', floodScopeKeyForRegion('trail')),
      );
      final payload = Uint8List.fromList([0x01, 0x02, 0x03]);
      final code = floodTransportCode(
        scopeKey: floodScopeKeyForRegion('trail'),
        payloadType: 0x05,
        payload: payload,
      );
      final packet = _packet(
        transportCodes: Uint8List.fromList([...code, 0x00, 0x00]),
        payload: payload,
      );

      expect(connector.resolveTransportRegion(packet), isNull);
    });

    test('uses radio default scope key override over derived key', () {
      RegionStore().addRegion('trail');
      final customKey = Uint8List.fromList(
        List<int>.generate(16, (i) => i + 1),
      );
      connector.handleFrameForTest(_defaultScopeReply('trail', customKey));

      final payload = Uint8List.fromList([0xDE, 0xAD, 0xBE, 0xEF]);
      final customCode = floodTransportCode(
        scopeKey: customKey,
        payloadType: 0x05,
        payload: payload,
      );
      final derivedCode = floodTransportCode(
        scopeKey: floodScopeKeyForRegion('trail'),
        payloadType: 0x05,
        payload: payload,
      );

      expect(
        connector.resolveTransportRegion(
          _packet(
            transportCodes: Uint8List.fromList([...customCode, 0, 0]),
            payload: payload,
          ),
        ),
        'trail',
      );
      expect(
        connector.resolveTransportRegion(
          _packet(
            transportCodes: Uint8List.fromList([...derivedCode, 0, 0]),
            payload: payload,
          ),
        ),
        isNull,
      );
    });
  });
}
