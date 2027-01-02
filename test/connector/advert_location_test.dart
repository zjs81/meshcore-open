import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef _LatLon = (double, double);

const _LatLon _home = (45.5, -122.6);
const _LatLon _mountain = (45.37, -121.7);
const _t1 = 1700000000;
const _t2 = _t1 + 3600;

final _algo = Ed25519();
late SimpleKeyPair _keys;
late List<int> _pub;

void _writeLatLon(ByteData data, int offset, _LatLon at) {
  data.setInt32(offset, (at.$1 * 1e6).round(), Endian.little);
  data.setInt32(offset + 4, (at.$2 * 1e6).round(), Endian.little);
}

/// A PUSH_CODE_LOG_RX_DATA frame around the repeater's signed flood advert.
Future<List<int>> _advert(int timestamp, _LatLon? at) async {
  final ts = ByteData(4)..setUint32(0, timestamp, Endian.little);
  final loc = ByteData(at == null ? 0 : 8);
  if (at != null) _writeLatLon(loc, 0, at);
  final signed = [..._pub, ...ts.buffer.asUint8List()];
  final appData = [
    0x80 | (at == null ? 0 : 0x10) | advTypeRepeater,
    ...loc.buffer.asUint8List(),
    ...'Rpt'.codeUnits,
  ];
  final sig = await _algo.sign([...signed, ...appData], keyPair: _keys);
  return [
    pushCodeLogRxData,
    0, // snr
    0, // rssi
    (payloadTypeADVERT << 2) | 0x01, // flood
    0, // path length
    ...signed,
    ...sig.bytes,
    ...appData,
  ];
}

/// The radio's own record of the repeater; [code] is RESP_CODE_CONTACT for a
/// stored contact, PUSH_CODE_NEW_ADVERT for one it did not store.
List<int> _record(int code, int timestamp, _LatLon at) {
  final data = ByteData(1 + 32 + 3 + 64 + 32 + 4 + 12);
  final bytes = data.buffer.asUint8List();
  bytes[0] = code;
  bytes.setRange(1, 33, _pub);
  bytes[33] = advTypeRepeater;
  bytes[35] = 0xFF; // path unknown
  bytes.setRange(100, 103, 'Rpt'.codeUnits);
  data.setUint32(132, timestamp, Endian.little);
  _writeLatLon(data, 136, at);
  return bytes;
}

/// A connected radio that answers CMD_GET_CONTACT_BY_KEY with [stored].
class _RadioConnector extends MeshCoreConnector {
  List<int>? stored;

  @override
  bool get isConnected => true;

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    if (data.first == cmdGetContactByKey && stored != null) {
      handleFrameForTest(stored!);
    }
  }
}

Future<void> _hear(MeshCoreConnector connector, List<int> frame) async {
  connector.handleFrameForTest(frame);
  // The advert is applied once its signature has been checked.
  for (var i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

/// The one entry the map draws for the repeater.
Contact _onMap(MeshCoreConnector connector) => connector.allContacts.single;

Matcher _isAt(_LatLon at) => isA<Contact>()
    .having((c) => c.latitude, 'latitude', closeTo(at.$1, 1e-6))
    .having((c) => c.longitude, 'longitude', closeTo(at.$2, 1e-6));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    _keys = await _algo.newKeyPairFromSeed(List<int>.filled(32, 48));
    _pub = (await _keys.extractPublicKey()).bytes;
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  group('saved contact', () {
    test('moves when its advert is heard', () async {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(_record(respCodeContact, _t1, _home));
      await _hear(connector, await _advert(_t2, _mountain));
      expect(_onMap(connector), _isAt(_mountain));

      connector.handleFrameForTest(_record(respCodeContact, _t2, _mountain));
      expect(_onMap(connector), _isAt(_mountain));
    });

    test('moves when the radio only reports that it advertised', () async {
      final connector = _RadioConnector()
        ..stored = _record(respCodeContact, _t2, _mountain);
      connector.handleFrameForTest(_record(respCodeContact, _t1, _home));
      await _hear(connector, [pushCodeAdvert, ..._pub]);
      expect(_onMap(connector), _isAt(_mountain));
    });

    test('a newer advert replaces an older telemetry fix', () async {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(_record(respCodeContact, _t1, _home));
      connector.updateContactLocationFromTelemetry(
        _onMap(connector).publicKeyHex,
        45.6,
        -122.5,
      );
      await _hear(connector, await _advert(_t2, _mountain));
      expect(_onMap(connector), _isAt(_mountain));

      connector.handleFrameForTest(_record(respCodeContact, _t2, _mountain));
      expect(_onMap(connector), _isAt(_mountain));
    });

    test('another copy of the same advert keeps the telemetry fix', () async {
      final connector = MeshCoreConnector();
      final advert = await _advert(_t1, _home);
      connector.handleFrameForTest(_record(respCodeContact, _t1, _home));
      connector.updateContactLocationFromTelemetry(
        _onMap(connector).publicKeyHex,
        _mountain.$1,
        _mountain.$2,
      );
      await _hear(connector, advert);
      expect(_onMap(connector), _isAt(_mountain));
    });

    // An earlier time also comes from a repeater whose clock reset when it
    // was moved, so the advert still moves it. The radio ignores such adverts,
    // so its record puts the newer location back.
    test('an advert with an earlier time gives way to the radio', () async {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(_record(respCodeContact, _t2, _mountain));
      await _hear(connector, await _advert(_t1, _home));
      expect(_onMap(connector), _isAt(_home));

      connector.handleFrameForTest(_record(respCodeContact, _t2, _mountain));
      expect(_onMap(connector), _isAt(_mountain));
    });

    test('the radio also corrects it after a telemetry fix', () async {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(_record(respCodeContact, _t2, _mountain));
      connector.updateContactLocationFromTelemetry(
        _onMap(connector).publicKeyHex,
        45.6,
        -122.5,
      );
      await _hear(connector, await _advert(_t1, _home));
      connector.handleFrameForTest(_record(respCodeContact, _t2, _mountain));
      expect(_onMap(connector), _isAt(_mountain));
    });

    test('an advert with an earlier time keeps the newer time', () async {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(_record(respCodeContact, _t2, _mountain));
      await _hear(connector, await _advert(_t1, _home));
      expect(
        connector.contacts.single.lastSeen,
        DateTime.fromMillisecondsSinceEpoch(_t2 * 1000),
      );

      await _hear(connector, await _advert(_t2 + 60, _home));
      expect(
        connector.contacts.single.lastSeen,
        DateTime.fromMillisecondsSinceEpoch((_t2 + 60) * 1000),
      );
    });
  });

  group('discovered-only node', () {
    test('appears and moves with its adverts', () async {
      final connector = MeshCoreConnector();
      await _hear(connector, await _advert(_t1, _home));
      expect(_onMap(connector), _isAt(_home));

      await _hear(connector, await _advert(_t2, _mountain));
      expect(_onMap(connector), _isAt(_mountain));

      connector.handleFrameForTest(_record(pushCodeNewAdvert, _t2, _mountain));
      expect(connector.contacts, isEmpty);
      expect(_onMap(connector), _isAt(_mountain));
    });

    for (final (name, at) in [
      ('no location', null),
      ('location 0,0', (0.0, 0.0)),
    ]) {
      test('stays on the map after an advert with $name', () async {
        final connector = MeshCoreConnector();
        await _hear(connector, await _advert(_t1, _home));
        await _hear(connector, await _advert(_t2, at));
        connector.handleFrameForTest(
          _record(pushCodeNewAdvert, _t2, (0.0, 0.0)),
        );
        expect(_onMap(connector), _isAt(_home));
      });
    }
  });

  group('known key missing from contacts', () {
    // CONTACTS_START clears the list; a sync that never finishes leaves the
    // key known with no contact behind it.
    Future<_RadioConnector> interruptedSync() async {
      final connector = _RadioConnector();
      connector.handleFrameForTest(_record(respCodeContact, _t1, _home));
      connector.handleFrameForTest([respCodeContactsStart, 1, 0, 0, 0]);
      expect(connector.knownContactKeys, hasLength(1));
      expect(connector.allContacts, isEmpty);
      await _hear(connector, await _advert(_t2, _mountain));
      return connector;
    }

    test('returns at the new location if the radio stores it', () async {
      final connector = await interruptedSync();
      connector.stored = _record(respCodeContact, _t2, _mountain);
      await _hear(connector, [pushCodeAdvert, ..._pub]);
      expect(connector.contacts.single, _isAt(_mountain));
      expect(_onMap(connector), _isAt(_mountain));
    });

    test('is discovered again if the radio no longer stores it', () async {
      final connector = await interruptedSync();
      await _hear(connector, _record(pushCodeNewAdvert, _t2, _mountain));
      expect(connector.contacts, isEmpty);
      expect(_onMap(connector), _isAt(_mountain));
    });
  });
}
