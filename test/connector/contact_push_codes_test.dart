import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/storage/contact_discovery_store.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Uint8List _contactFrame(int code, Uint8List key, String name) {
  final data = ByteData(1 + 32 + 3 + 64 + 32 + 4 + 12);
  final bytes = data.buffer.asUint8List();
  bytes[0] = code;
  bytes.setRange(1, 33, key);
  bytes[33] = advTypeChat;
  bytes[35] = 0xFF; // path unknown
  bytes.setRange(100, 100 + name.length, name.codeUnits);
  data.setUint32(132, 1700000000, Endian.little);
  return bytes;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  final key = Uint8List.fromList(List<int>.generate(32, (i) => i + 1));

  test('NEW_ADVERT is discovered only, not a firmware contact', () {
    final connector = MeshCoreConnector();
    connector.handleFrameForTest(_contactFrame(pushCodeNewAdvert, key, 'Bob'));

    expect(connector.contacts, isEmpty);
    expect(connector.discoveredContacts.map((c) => c.name), contains('Bob'));
  });

  test('CONTACT_DELETED removes the firmware contact', () {
    final connector = MeshCoreConnector();
    connector.handleFrameForTest(_contactFrame(respCodeContact, key, 'Bob'));
    expect(connector.contacts.length, 1);

    connector.handleFrameForTest([pushCodeContactDeleted, ...key]);
    expect(connector.contacts, isEmpty);
  });

  test('contact sync keeps discovery cache writes batched', () async {
    final radioKey = 'aa' * pubKeySize;
    await LastRadioStore().save(
      LastRadio(
        publicKeyHex: radioKey,
        name: 'Saved radio',
        transport: LastRadio.transportTcp,
        savedAt: DateTime.fromMillisecondsSinceEpoch(0),
      ),
    );
    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);
    await connector.restoreLastRadio();
    final discovery = ContactDiscoveryStore()..setPublicKeyHex = radioKey;
    const names = ['Alice', 'Bob', 'Carol'];

    connector.handleFrameForTest([
      respCodeContactsStart,
      names.length,
      0,
      0,
      0,
    ]);
    for (final (index, name) in names.indexed) {
      final key = Uint8List(pubKeySize)..fillRange(0, pubKeySize, index + 1);
      connector.handleFrameForTest(_contactFrame(respCodeContact, key, name));
    }

    expect(connector.discoveredContacts.map((contact) => contact.name), names);
    expect(PrefsManager.instance.getString(discovery.keyFor), isNull);

    connector.handleFrameForTest([respCodeEndOfContacts, 0, 0, 0, 0]);
    await connector.flushPendingWrites();
    expect(
      (await discovery.loadContacts()).map((contact) => contact.name),
      names,
    );
  });

  test('CONTACTS_FULL raises the storage-full signal', () async {
    final connector = MeshCoreConnector();
    final events = connector.contactsFullEvents.first;
    connector.handleFrameForTest([pushCodeContactsFull]);

    expect(connector.contactsStorageFull, isTrue);
    await events;
  });
}
