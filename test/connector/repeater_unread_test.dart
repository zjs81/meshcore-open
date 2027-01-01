import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class _RecordingPreferences extends InMemorySharedPreferencesStore {
  _RecordingPreferences(Map<String, Object> values)
    : super.withData({
        for (final e in values.entries) 'flutter.${e.key}': e.value,
      });

  final writes = <(String, Object)>[];

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    writes.add((key, value));
    return super.setValue(valueType, key, value);
  }
}

class _ConnectedConnector extends MeshCoreConnector {
  @override
  bool get isConnected => true;

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {}
}

Uint8List _contactFrame({
  required Uint8List key,
  required String name,
  required int type,
}) {
  final data = ByteData(1 + 32 + 3 + 64 + 32 + 4 + 12);
  final bytes = data.buffer.asUint8List();
  bytes[0] = respCodeContact;
  bytes.setRange(1, 33, key);
  bytes[33] = type;
  bytes[35] = 0xFF; // path unknown
  bytes.setRange(100, 100 + name.length, name.codeUnits);
  data.setUint32(132, 1700000000, Endian.little);
  return bytes;
}

Future<_RecordingPreferences> _initWithLastRadio({
  required String radioKey,
  Map<String, Object> initialPrefs = const {},
}) async {
  SharedPreferences.setMockInitialValues({});
  final platform = _RecordingPreferences(initialPrefs);
  SharedPreferencesStorePlatform.instance = platform;
  PrefsManager.reset();
  await PrefsManager.initialize();

  await LastRadioStore().save(
    LastRadio(
      publicKeyHex: radioKey,
      name: 'Base',
      transport: LastRadio.transportTcp,
      savedAt: DateTime.fromMillisecondsSinceEpoch(0),
    ),
  );
  platform.writes.clear();
  return platform;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final radioKey = 'aa' * pubKeySize;
  final unreadPrefKey =
      'flutter.contact_unread_count${radioKey.substring(0, 10)}';
  final repeaterKey = Uint8List.fromList(List<int>.generate(32, (i) => i + 1));
  final repeaterKeyHex = pubKeyToHex(repeaterKey);
  final chatKey = Uint8List.fromList(List<int>.generate(32, (i) => i + 40));
  final chatKeyHex = pubKeyToHex(chatKey);

  tearDown(() {
    PrefsManager.reset();
    SharedPreferences.setMockInitialValues({});
  });

  test(
    'handling a repeater contact with no unread entry skips unread store writes',
    () async {
      final platform = await _initWithLastRadio(radioKey: radioKey);
      final connector = MeshCoreConnector();
      addTearDown(connector.dispose);
      await connector.restoreLastRadio();
      platform.writes.clear();

      connector.handleFrameForTest(
        _contactFrame(key: repeaterKey, name: 'Hilltop', type: advTypeRepeater),
      );
      await connector.flushPendingWrites();

      expect(platform.writes.where((w) => w.$1 == unreadPrefKey), isEmpty);
    },
  );

  test(
    'handling a repeater contact with an existing unread entry removes and persists it',
    () async {
      final platform = await _initWithLastRadio(
        radioKey: radioKey,
        initialPrefs: {
          'contact_unread_count${radioKey.substring(0, 10)}': jsonEncode({
            repeaterKeyHex: 3,
            chatKeyHex: 2,
          }),
        },
      );
      final connector = MeshCoreConnector();
      addTearDown(connector.dispose);
      await connector.restoreLastRadio();
      platform.writes.clear();

      expect(connector.getUnreadCountForContactKey(repeaterKeyHex), 3);

      connector.handleFrameForTest(
        _contactFrame(key: repeaterKey, name: 'Hilltop', type: advTypeRepeater),
      );
      await connector.flushPendingWrites();

      expect(connector.getUnreadCountForContactKey(repeaterKeyHex), 0);
      expect(platform.writes.where((w) => w.$1 == unreadPrefKey), [
        (unreadPrefKey, jsonEncode({chatKeyHex: 2})),
      ]);
    },
  );

  test(
    'importing a discovered repeater contact with no unread entry skips unread store writes',
    () async {
      final platform = await _initWithLastRadio(radioKey: radioKey);
      final connector = _ConnectedConnector();
      addTearDown(connector.dispose);
      await connector.restoreLastRadio();
      platform.writes.clear();

      final repeater = Contact(
        publicKey: repeaterKey,
        name: 'Hilltop',
        type: advTypeRepeater,
        pathLength: -1,
        path: Uint8List(0),
        lastSeen: DateTime.fromMillisecondsSinceEpoch(1700000000000),
      );
      final imported = await connector.importDiscoveredContact(repeater);
      expect(imported, isTrue);
      await connector.flushPendingWrites();

      expect(platform.writes.where((w) => w.$1 == unreadPrefKey), isEmpty);
    },
  );

  test(
    'importing a discovered repeater contact with an existing unread entry removes and persists it',
    () async {
      final platform = await _initWithLastRadio(
        radioKey: radioKey,
        initialPrefs: {
          'contact_unread_count${radioKey.substring(0, 10)}': jsonEncode({
            repeaterKeyHex: 4,
            chatKeyHex: 1,
          }),
        },
      );
      final connector = _ConnectedConnector();
      addTearDown(connector.dispose);
      await connector.restoreLastRadio();
      platform.writes.clear();

      final repeater = Contact(
        publicKey: repeaterKey,
        name: 'Hilltop',
        type: advTypeRepeater,
        pathLength: -1,
        path: Uint8List(0),
        lastSeen: DateTime.fromMillisecondsSinceEpoch(1700000000000),
      );
      final imported = await connector.importDiscoveredContact(repeater);
      expect(imported, isTrue);
      await connector.flushPendingWrites();

      expect(connector.getUnreadCountForContactKey(repeaterKeyHex), 0);
      expect(platform.writes.where((w) => w.$1 == unreadPrefKey), [
        (unreadPrefKey, jsonEncode({chatKeyHex: 1})),
      ]);
    },
  );
}
