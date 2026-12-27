import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/storage/contact_discovery_store.dart';
import 'package:meshcore_open/storage/contact_store.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Uint8List _contactFrame(
  int code,
  Uint8List key,
  String name, {
  int type = advTypeChat,
}) {
  final data = ByteData(1 + 32 + 3 + 64 + 32 + 4 + 12);
  final bytes = data.buffer.asUint8List();
  bytes[0] = code;
  bytes.setRange(1, 33, key);
  bytes[33] = type;
  bytes[35] = 0xFF; // path unknown
  bytes.setRange(100, 100 + name.length, name.codeUnits);
  data.setUint32(132, 1700000000, Endian.little);
  return bytes;
}

Uint8List _signedRoomMsgFrame({
  required Uint8List roomKey,
  required Uint8List authorPrefix4,
  required int timestampSecs,
  required String text,
}) {
  final textBytes = utf8.encode(text);
  final data = ByteData(1 + 6 + 1 + 1 + 4 + 4 + textBytes.length + 1);
  final bytes = data.buffer.asUint8List();
  bytes[0] = respCodeContactMsgRecv;
  bytes.setRange(1, 7, roomKey.sublist(0, 6));
  bytes[7] = 0xFF;
  bytes[8] = txtTypeSigned;
  data.setUint32(9, timestampSecs, Endian.little);
  bytes.setRange(13, 17, authorPrefix4);
  bytes.setRange(17, 17 + textBytes.length, textBytes);
  return bytes;
}

Uint8List _keyWithPrefix(List<int> prefix4, {int tailByte = 0x55}) {
  final key = Uint8List(pubKeySize)..fillRange(0, pubKeySize, tailByte);
  key.setRange(0, 4, prefix4);
  return key;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  test('resolves saved contacts, falls back to discovered, and prefers saved '
      'when both match the same 4-byte prefix', () {
    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);

    final sharedPrefix = [0xAA, 0xBB, 0xCC, 0xDD];
    final discoveredOnlyPrefix = [0xFF, 0x80, 0x01, 0xFE];

    final discoveredSharedKey = _keyWithPrefix(sharedPrefix, tailByte: 0x01);
    final savedSharedKey = _keyWithPrefix(sharedPrefix, tailByte: 0x02);
    final discoveredOnlyKey = _keyWithPrefix(
      discoveredOnlyPrefix,
      tailByte: 0x03,
    );

    connector.handleFrameForTest(
      _contactFrame(pushCodeNewAdvert, discoveredSharedKey, 'DiscoveredAlice'),
    );
    connector.handleFrameForTest(
      _contactFrame(pushCodeNewAdvert, discoveredOnlyKey, 'DiscoveredBob'),
    );

    // Falls back to discovered contacts when not saved.
    expect(
      connector
          .findContactBy4BytePrefix(Uint8List.fromList(sharedPrefix))
          ?.name,
      'DiscoveredAlice',
    );
    expect(
      connector
          .findContactBy4BytePrefix(Uint8List.fromList(discoveredOnlyPrefix))
          ?.name,
      'DiscoveredBob',
    );

    // Adding a saved contact with the same 4-byte prefix wins over discovered.
    connector.handleFrameForTest(
      _contactFrame(respCodeContact, savedSharedKey, 'SavedAlice'),
    );
    expect(
      connector
          .findContactBy4BytePrefix(Uint8List.fromList(sharedPrefix))
          ?.name,
      'SavedAlice',
    );
    // Longer keys (>= 4 bytes) also match by their first 4 bytes.
    expect(
      connector.findContactBy4BytePrefix(savedSharedKey)?.name,
      'SavedAlice',
    );
    expect(
      connector
          .findContactBy4BytePrefix(Uint8List.fromList(discoveredOnlyPrefix))
          ?.name,
      'DiscoveredBob',
    );
  });

  test('short, empty, and malformed prefixes or contact keys return null '
      'without throwing RangeError', () async {
    final radioKey = '11' * pubKeySize;
    await LastRadioStore().save(
      LastRadio(
        publicKeyHex: radioKey,
        name: 'Test Radio',
        transport: LastRadio.transportTcp,
        savedAt: DateTime.fromMillisecondsSinceEpoch(0),
      ),
    );

    final zeroPrefixKey = _keyWithPrefix([0x00, 0x00, 0x00, 0x00]);
    final validDiscoveredKey = _keyWithPrefix([0x12, 0x34, 0x56, 0x78]);

    // Seed stored saved & discovered caches with short (< 4 byte) publicKeys
    // alongside valid 32-byte keys.
    final contactStore = ContactStore()..setPublicKeyHex = radioKey;
    final discoveryStore = ContactDiscoveryStore()..setPublicKeyHex = radioKey;
    await PrefsManager.instance.setString(
      contactStore.keyFor,
      jsonEncode([
        {
          'publicKey': base64Encode(Uint8List(0)),
          'name': 'EmptySaved',
          'type': advTypeChat,
          'pathLength': -1,
          'path': '',
          'lastSeen': 0,
        },
        {
          'publicKey': base64Encode(Uint8List.fromList([0xAA, 0xBB])),
          'name': 'ShortSaved',
          'type': advTypeChat,
          'pathLength': -1,
          'path': '',
          'lastSeen': 0,
        },
        {
          'publicKey': base64Encode(zeroPrefixKey),
          'name': 'ZeroPrefix',
          'type': advTypeChat,
          'pathLength': -1,
          'path': '',
          'lastSeen': 0,
        },
      ]),
    );
    await PrefsManager.instance.setString(
      discoveryStore.keyFor,
      jsonEncode([
        {
          'publicKey': base64Encode(Uint8List.fromList([0x01, 0x02, 0x03])),
          'name': 'ShortDiscovered',
          'type': advTypeChat,
          'pathLength': -1,
          'path': '',
          'lastSeen': 0,
        },
        {
          'publicKey': base64Encode(validDiscoveredKey),
          'name': 'ValidDiscovered',
          'type': advTypeChat,
          'pathLength': -1,
          'path': '',
          'lastSeen': 0,
        },
      ]),
    );

    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);
    await connector.restoreLastRadio();

    // Empty and 1..3 byte prefixes never throw and never falsely match 00000000.
    expect(connector.findContactBy4BytePrefix(Uint8List(0)), isNull);
    expect(
      connector.findContactBy4BytePrefix(Uint8List.fromList([0x00])),
      isNull,
    );
    expect(
      connector.findContactBy4BytePrefix(Uint8List.fromList([0xAA, 0xBB])),
      isNull,
    );
    expect(
      connector.findContactBy4BytePrefix(
        Uint8List.fromList([0x01, 0x02, 0x03]),
      ),
      isNull,
    );

    // Valid contacts alongside malformed ones still resolve cleanly.
    expect(
      connector
          .findContactBy4BytePrefix(
            Uint8List.fromList([0x00, 0x00, 0x00, 0x00]),
          )
          ?.name,
      'ZeroPrefix',
    );
    expect(
      connector
          .findContactBy4BytePrefix(
            Uint8List.fromList([0x12, 0x34, 0x56, 0x78]),
          )
          ?.name,
      'ValidDiscovered',
    );
  });

  test('cached 4-byte index invalidates on add, rename, delete, and clear', () {
    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);

    final prefix = Uint8List.fromList([0xCA, 0xFE, 0xBA, 0xBE]);
    final discoveredKey = _keyWithPrefix(prefix, tailByte: 0x01);
    final savedKey = _keyWithPrefix(prefix, tailByte: 0x02);

    // Prime the index with an empty cache.
    expect(connector.findContactBy4BytePrefix(prefix), isNull);

    // Add discovered contact -> cache updates.
    connector.handleFrameForTest(
      _contactFrame(pushCodeNewAdvert, discoveredKey, 'DiscoveredName'),
    );
    expect(connector.findContactBy4BytePrefix(prefix)?.name, 'DiscoveredName');

    // Add saved contact -> cache updates and prefers saved.
    connector.handleFrameForTest(
      _contactFrame(respCodeContact, savedKey, 'SavedV1'),
    );
    expect(connector.findContactBy4BytePrefix(prefix)?.name, 'SavedV1');

    // Update saved contact's name -> cache reflects new name.
    connector.handleFrameForTest(
      _contactFrame(respCodeContact, savedKey, 'SavedV2'),
    );
    expect(connector.findContactBy4BytePrefix(prefix)?.name, 'SavedV2');

    // Delete saved contact -> falls back to discovered contact.
    connector.handleFrameForTest([pushCodeContactDeleted, ...savedKey]);
    expect(connector.contacts, isEmpty);
    expect(connector.findContactBy4BytePrefix(prefix)?.name, 'DiscoveredName');

    // Clear discovered contacts -> resolves to null.
    connector.removeAllDiscoveredContacts();
    expect(connector.findContactBy4BytePrefix(prefix), isNull);
  });

  test('room reaction matching resolves author via cached 4-byte lookup '
      'for discovered and saved contacts', () async {
    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);

    final selfKey = _keyWithPrefix([0x01, 0x02, 0x03, 0x04], tailByte: 0x05);
    final roomKey = _keyWithPrefix([0x50, 0x51, 0x52, 0x53], tailByte: 0x10);
    final authorPrefix = Uint8List.fromList([0xDE, 0xAD, 0xBE, 0xEF]);
    final authorKey = _keyWithPrefix(authorPrefix, tailByte: 0x20);
    const ts = 1700000100;

    connector.handleFrameForTest(
      ReviewFrames.selfInfo(
        publicKey: selfKey,
        name: 'Me',
        latitudeE6: 0,
        longitudeE6: 0,
        frequencyHz: 915000000,
        bandwidthHz: 250000,
        spreadingFactor: 11,
        codingRate: 5,
        txPowerDbm: 20,
        maxTxPowerDbm: 22,
      ),
    );
    await pumpEventQueue();

    connector.handleFrameForTest(
      _contactFrame(respCodeContact, roomKey, 'TownSquare', type: advTypeRoom),
    );
    connector.handleFrameForTest(
      _contactFrame(pushCodeNewAdvert, authorKey, 'DiscoveredAuthor'),
    );

    // Receive room post from discovered-only author.
    connector.handleFrameForTest(
      _signedRoomMsgFrame(
        roomKey: roomKey,
        authorPrefix4: authorPrefix,
        timestampSecs: ts,
        text: 'hello room',
      ),
    );
    await pumpEventQueue();

    // Receive reaction computed with the discovered author's name.
    final hash = ReactionHelper.computeReactionHash(
      ts,
      'DiscoveredAuthor',
      'hello room',
    );
    connector.handleFrameForTest(
      _signedRoomMsgFrame(
        roomKey: roomKey,
        authorPrefix4: Uint8List.fromList([0x01, 0x02, 0x03, 0x04]),
        timestampSecs: ts + 1,
        text: 'r:$hash:00',
      ),
    );
    await pumpEventQueue();

    final room = connector.contacts.firstWhere((c) => c.type == advTypeRoom);
    final messages = connector.getMessages(room);
    expect(messages, hasLength(1));
    expect(messages.single.reactions, isNotEmpty);
  });
}
