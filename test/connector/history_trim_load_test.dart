import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/storage/channel_message_store.dart';
import 'package:meshcore_open/storage/channel_store.dart';
import 'package:meshcore_open/storage/contact_store.dart';
import 'package:meshcore_open/storage/history_archive.dart';
import 'package:meshcore_open/storage/history_store.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _radio =
    'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
final _contactKey = Uint8List.fromList(List.generate(32, (i) => i + 1));
final _contactHex = pubKeyToHex(_contactKey);
final _historyKey = 'messages_${_radio.substring(0, 10)}$_contactHex';

Map<String, Object?> _dm(int i, {String id = 'dm'}) => {
  'senderKey': base64Encode(_contactKey),
  'text': '$id-$i',
  'timestamp': 1000 * (i + 1),
  'isOutgoing': false,
  'status': 2,
  'messageId': '$id-$i',
};

/// Over its limit only while [armed], so a test decides when a trim runs,
/// and calls [onRead] whenever a direct history is read.
class _Store extends PreferencesHistoryStore {
  bool armed = false;
  void Function()? onRead;

  @override
  int get excessLength => armed ? 1 : 0;

  @override
  Future<int> entryCount(String key) {
    if (key.startsWith('messages_')) onRead?.call();
    return super.entryCount(key);
  }

  @override
  Future<List<String>> readEntries(String key, {int offset = 0, int? limit}) {
    if (key.startsWith('messages_')) onRead?.call();
    return super.readEntries(key, offset: offset, limit: limit);
  }
}

Future<(_Store, MeshCoreConnector)> _connector({int otherChats = 0}) async {
  SharedPreferences.setMockInitialValues({});
  PrefsManager.reset();
  await PrefsManager.initialize();
  final contact = Contact(
    publicKey: _contactKey,
    name: 'Alice',
    type: advTypeChat,
    pathLength: 0,
    path: Uint8List(0),
    lastSeen: DateTime.fromMillisecondsSinceEpoch(1000),
  );
  final first = Contact(
    publicKey: Uint8List.fromList(List.generate(32, (i) => 200 - i)),
    name: 'Zed',
    type: advTypeChat,
    pathLength: 0,
    path: Uint8List(0),
    lastSeen: DateTime.fromMillisecondsSinceEpoch(1000),
  );
  await (ContactStore()..setPublicKeyHex = _radio).saveContacts([
    first,
    contact,
  ]);
  final channel = Channel(
    index: 0,
    name: 'Test',
    psk: Uint8List.fromList(List.filled(16, 1)),
  );
  final channels = ChannelStore()..setPublicKeyHex = _radio;
  await channels.saveChannels([channel]);
  await channels.saveSlotChannelIds({0: channel.storageId!});
  await PrefsManager.instance.setBool(
    'channel_storage_v2_${_radio.substring(0, 10)}',
    true,
  );
  await LastRadioStore().save(
    LastRadio(
      publicKeyHex: _radio,
      name: 'Saved',
      transport: LastRadio.transportBle,
      bleRemoteId: 'AA:BB:CC:DD:EE:FF',
      savedAt: DateTime.fromMillisecondsSinceEpoch(1000),
    ),
  );
  await PrefsManager.instance.setString(
    _historyKey,
    jsonEncode([for (var i = 0; i < 620; i++) _dm(i)]),
  );
  for (var chat = 0; chat < otherChats; chat++) {
    await PrefsManager.instance.setString(
      'messages_${_radio.substring(0, 10)}other$chat',
      jsonEncode([
        for (var i = 0; i < 3; i++)
          {..._dm(i, id: 'o$chat'), 'timestamp': 99999999 + i},
      ]),
    );
  }
  final store = _Store();
  HistoryStore.use(store);
  MessageStore().forgetArchive();
  ChannelMessageStore().forgetArchive();
  return (store, MeshCoreConnector());
}

/// Starts a trim [turns] microtask turns after [store] first reads a direct
/// history.
void _trimDuringRead(_Store store, int turns) {
  var started = false;
  store.onRead = () {
    if (started) return;
    started = true;
    () async {
      for (var i = 0; i < turns; i++) {
        await Future<void>.value();
      }
      store.armed = true;
      unawaited(HistoryArchive.trimOldest(store));
      store.armed = false;
    }();
  };
}

List<String> _stored() => [
  for (final entry
      in jsonDecode(PrefsManager.instance.getString(_historyKey)!) as List)
    (entry as Map)['messageId'] as String,
];

void _expectWindowMatchesStorage(MeshCoreConnector connector) {
  final contact = connector.contacts.firstWhere(
    (c) => c.publicKeyHex == _contactHex,
  );
  final window = [
    for (final message in connector.getMessages(contact)) message.messageId,
  ];
  expect(window.toSet(), hasLength(window.length));
  expect(
    (MessageStore()..setPublicKeyHex = _radio).archivedCount(_contactHex),
    _stored().indexOf(window.first),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(PrefsManager.reset);

  test('a trim during a chat\'s first load leaves its count right', () async {
    for (var otherChats = 0; otherChats < 4; otherChats++) {
      for (var turns = 0; turns < 24; turns++) {
        final (store, connector) = await _connector(otherChats: otherChats);
        _trimDuringRead(store, turns);

        await connector.restoreLastRadio();
        await pumpEventQueue();
        store.onRead = null;

        _expectWindowMatchesStorage(connector);
        connector.dispose();
      }
    }
  });
}
