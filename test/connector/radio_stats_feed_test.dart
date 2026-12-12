import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/smaz.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/heard_repeaters.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/review_mode/review_script.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:pointycastle/export.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition, {int seconds = 8}) async {
  final end = DateTime.now().add(Duration(seconds: seconds));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// PUSH_CODE_LOG_RX_DATA as firmware MyMesh::logRxRaw writes it.
Uint8List _logRx({
  required int snrX4,
  required int rssi,
  required int header,
  required List<int> path,
  int hashWidth = 1,
  List<int> transportCodes = const [],
  List<int> payload = const [1, 2, 3, 4],
}) => Uint8List.fromList([
  pushCodeLogRxData,
  snrX4 & 0xFF,
  rssi & 0xFF,
  header,
  ...transportCodes,
  ((hashWidth - 1) << 6) | (path.length ~/ hashWidth),
  ...path,
  ...payload,
]);

/// GRP_TXT payload for [psk]: channel hash, MAC, then
/// [timestamp x4][txt_type]["sender: text"] encrypted.
Uint8List _groupText(Uint8List psk, String text) =>
    _channelPacket(psk, [0, 0, 0, 0, 0, ...utf8.encode(text), 0]);

/// A channel packet payload: channel hash, MAC, then [plain] encrypted as
/// MeshCore does.
Uint8List _channelPacket(Uint8List psk, List<int> plain) {
  final padded = Uint8List(((plain.length + 15) ~/ 16) * 16)
    ..setRange(0, plain.length, plain);
  final cipher = ECBBlockCipher(AESEngine())..init(true, KeyParameter(psk));
  final encrypted = Uint8List(padded.length);
  for (var i = 0; i < padded.length; i += 16) {
    cipher.processBlock(padded, i, encrypted, i);
  }
  final key32 = Uint8List(32)..setRange(0, 16, psk);
  final mac = crypto.Hmac(crypto.sha256, key32).convert(encrypted).bytes;
  return Uint8List.fromList([
    crypto.sha256.convert(psk).bytes[0],
    mac[0],
    mac[1],
    ...encrypted,
  ]);
}

/// A repeater advert payload signed as MeshCore's Mesh::createAdvert does,
/// from the first seed from [seedByte] whose key doesn't start with a path
/// hash these tests hear (it would merge with that repeater).
Future<Uint8List> _signedAdvert(
  int seedByte,
  String name, {
  int type = advTypeRepeater,
}) async {
  const heardFirstBytes = {0x2B, 0x5E, 0xA3, 0xC4, 0xD3, 0xE6};
  final algo = Ed25519();
  var seed = seedByte;
  late SimpleKeyPair keys;
  late List<int> pub;
  do {
    keys = await algo.newKeyPairFromSeed(List<int>.filled(32, seed++));
    pub = (await keys.extractPublicKey()).bytes;
  } while (heardFirstBytes.contains(pub[0]));
  final ts = Uint8List(4)
    ..buffer.asByteData().setUint32(0, 1700000000, Endian.little);
  final appData = [0x80 | type, ...name.codeUnits];
  final sig = await algo.sign([...pub, ...ts, ...appData], keyPair: keys);
  return Uint8List.fromList([...pub, ...ts, ...sig.bytes, ...appData]);
}

String _hex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

/// Remembers the tag of its last nearby node scan and counts radio stats
/// requests.
class _ScanTagRadio extends ReviewRadio {
  _ScanTagRadio()
    : super(
        scheduledMessageInterval: const Duration(hours: 1),
        ackDelay: const Duration(milliseconds: 50),
        replyDelay: const Duration(hours: 1),
      );

  int? scanTag;
  int statsAsks = 0;

  @override
  void handle(Uint8List frame) {
    super.handle(frame);
    if (frame.isNotEmpty && frame[0] == cmdSendControlData) {
      scanTag = ByteData.sublistView(frame, 3, 7).getUint32(0, Endian.little);
    }
    if (frame.length >= 2 &&
        frame[0] == cmdGetStats &&
        frame[1] == statsTypeRadio) {
      statsAsks++;
    }
  }
}

HeardRepeater? _heard(MeshCoreConnector c, String idHex) => c.heardRepeaters
    .repeaters()
    .where((r) => r.idHex == idHex || r.keyHex == idHex)
    .firstOrNull;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MeshCoreConnector connector;
  late _ScanTagRadio radio;
  final log = BleDebugLogService();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    connector = MeshCoreConnector();
    connector.initialize(
      retryService: MessageRetryService(),
      pathHistoryService: PathHistoryService(StorageService()),
      bleDebugLogService: log,
    );
    connector.reviewRadioFactoryForTest = () => radio = _ScanTagRadio();
    await connector.connectReview();
    await _waitFor(() => connector.channelMapConfirmed);
  });

  tearDownAll(() async {
    await connector.disconnect();
    connector.dispose();
  });

  test('radio stats are asked for from connect, with no screen open', () {
    expect(connector.pollingRadioStatsForTest, isTrue);
  });

  test('heard packets are kept with their RSSI', () {
    connector.handleFrameForTest(
      _logRx(snrX4: 34, rssi: -97, header: 0x15, path: [0x5E, 0xA3]),
    );
    connector.handleFrameForTest(
      _logRx(snrX4: -10, rssi: -111, header: 0x15, path: []),
    );
    expect(
      connector.radioStatsHistory.recentRssi.reversed.take(2).map((r) => r.dbm),
      [-111, -97],
    );
    expect(connector.radioStatsHistory.lastPacketAt, isNotNull);
  });

  test('a heard packet keeps the noise floor read before it', () {
    Uint8List noise(int dbm) => Uint8List.fromList([
      respCodeStats,
      statsTypeRadio,
      dbm & 0xFF, (dbm >> 8) & 0xFF, // int16 LE
      0xB2, // rssi -78
      28, // snr x4
      ...List.filled(8, 0), // tx and rx
    ]);
    connector.handleFrameForTest(noise(-105));
    connector.handleFrameForTest(
      _logRx(snrX4: 34, rssi: -97, header: 0x15, path: []),
    );
    // A later reading, in the same 30 s, doesn't change it.
    connector.handleFrameForTest(noise(-100));
    expect(log.rawLogRxEntries.last.noiseFloorDbm, -105);
  });

  test('a flood packet\'s last hop is heard with its SNR', () {
    final before = _heard(connector, 'C4')?.packets ?? 0;
    connector.handleFrameForTest(
      // Flood (route 1), GRP_TXT (type 5), two 1-byte hops.
      _logRx(snrX4: 34, rssi: -97, header: 0x15, path: [0x5E, 0xC4]),
    );
    // Direct (route 2): the repeater that sent it isn't in the path.
    connector.handleFrameForTest(
      _logRx(snrX4: 20, rssi: -97, header: 0x16, path: [0xC4]),
    );
    final c4 = _heard(connector, 'C4')!;
    expect(c4.packets, before + 1);
    expect(c4.lastSnr, 8.5);
    expect(_heard(connector, '5E'), isNull);
    final repeater = connector.directRepeaters.singleWhere(
      (r) => r.pubkeyPrefixHex == 'C4',
    );
    expect(repeater.snr, 8.5);
    expect(repeater.contactKeyHex, isNull);
  });

  test('the connector notifies when a repeater ID is new', () async {
    // Notices are batched over 50 ms.
    Future<int> noticesAfter(Uint8List frame) async {
      var notices = 0;
      void count() => notices++;
      connector.addListener(count);
      connector.handleFrameForTest(frame);
      await Future<void>.delayed(const Duration(milliseconds: 150));
      connector.removeListener(count);
      return notices;
    }

    final frame = _logRx(snrX4: 8, rssi: -97, header: 0x15, path: [0x2B]);
    expect(await noticesAfter(frame), 1);
    expect(await noticesAfter(frame), 0);
  });

  test('an ID shared by wider ones is marked for the signal icon', () {
    for (final (width, path) in [
      (2, [0x9A, 0x7F]),
      (2, [0x9A, 0xC0]),
      (1, [0x9A]),
    ]) {
      connector.handleFrameForTest(
        _logRx(
          snrX4: 20,
          rssi: -97,
          header: 0x15,
          hashWidth: width,
          path: path,
        ),
      );
    }
    final shared = connector.directRepeaters.singleWhere(
      (r) => r.pubkeyPrefixHex == '9A',
    );
    expect(shared.shared, isTrue);
  });

  test('transport codes are skipped and wide hashes kept whole', () {
    connector.handleFrameForTest(
      // Transport flood (route 0), GRP_TXT, two 2-byte hops.
      _logRx(
        snrX4: 20,
        rssi: -101,
        header: 0x14,
        transportCodes: [0x11, 0x22, 0x33, 0x44],
        hashWidth: 2,
        path: [0x5E, 0x01, 0xD3, 0x7F],
      ),
    );
    expect(_heard(connector, 'D37F')?.packets, 1);
  });

  test('a repeater advert heard with no path is heard by its key', () async {
    final zeroHop = await _signedAdvert(91, 'Ridge');
    final key = _hex(zeroHop.sublist(0, 32)).toUpperCase();
    connector.handleFrameForTest(
      _logRx(
        snrX4: 26,
        rssi: -90,
        header: (payloadTypeADVERT << 2) | 0x02,
        path: [],
        payload: zeroHop,
      ),
    );
    await _waitFor(() => _heard(connector, key) != null);
    final heard = _heard(connector, key)!;
    expect(heard.packets, 1);
    expect(heard.lastSnr, 6.5);
    expect(
      connector.directRepeaters
          .singleWhere((r) => r.contactKeyHex == key.toLowerCase())
          .snr,
      6.5,
    );

    // Relayed: counted once, for the repeater it came through.
    final relayed = await _signedAdvert(92, 'Hilltop');
    connector.handleFrameForTest(
      _logRx(
        snrX4: 8,
        rssi: -90,
        header: (payloadTypeADVERT << 2) | 0x01,
        path: [0x5E, 0xE6],
        payload: relayed,
      ),
    );
    await _waitFor(() => connector.allContacts.any((c) => c.name == 'Hilltop'));
    expect(_heard(connector, 'E6')?.packets, 1);
    final ridge = connector.allContacts.singleWhere((c) => c.name == 'Ridge');
    final hilltop = connector.allContacts.singleWhere(
      (c) => c.name == 'Hilltop',
    );
    expect(connector.wasHeardDirectly(ridge), isTrue);
    expect(connector.wasHeardDirectly(hilltop), isFalse);
    expect(
      _heard(connector, _hex(relayed.sublist(0, 32)).toUpperCase()),
      isNull,
    );
  });

  test('a chat advert heard with no path is not a repeater', () async {
    final chat = await _signedAdvert(94, 'Walker', type: advTypeChat);
    connector.handleFrameForTest(
      _logRx(
        snrX4: 26,
        rssi: -90,
        header: (payloadTypeADVERT << 2) | 0x02,
        path: [],
        payload: chat,
      ),
    );
    await _waitFor(() => connector.allContacts.any((c) => c.name == 'Walker'));
    expect(_heard(connector, _hex(chat.sublist(0, 32)).toUpperCase()), isNull);
  });

  test(
    'a repeater heard by advert, flood and scan answer is one entry',
    () async {
      final advert = await _signedAdvert(93, 'Summit');
      final key = advert.sublist(0, 32);
      final keyHex = _hex(key).toUpperCase();
      final hopHex = keyHex.substring(0, 2);
      connector.handleFrameForTest(
        _logRx(
          snrX4: 20,
          rssi: -90,
          header: (payloadTypeADVERT << 2) | 0x02,
          path: [],
          payload: advert,
        ),
      );
      await _waitFor(() => _heard(connector, keyHex) != null);
      connector.handleFrameForTest(
        _logRx(snrX4: 20, rssi: -97, header: 0x15, path: [key[0]]),
      );
      radio.scanTag = null;
      final scan = connector
          .discoverNearbyNodes(timeout: const Duration(milliseconds: 300))
          .toList();
      await _waitFor(() => radio.scanTag != null);
      final tag = ByteData(4)..setUint32(0, radio.scanTag!, Endian.little);
      connector.handleFrameForTest([
        pushCodeControlData,
        20,
        (-70) & 0xFF,
        0,
        (controlSubtypeDiscoverResp << 4) | advTypeRepeater,
        20,
        ...tag.buffer.asUint8List(),
        ...key,
      ]);
      await scan;
      final entries = connector.heardRepeaters
          .repeaters()
          .where((r) => r.idHex == hopHex || r.keyHex?.toUpperCase() == keyHex)
          .toList();
      expect(entries, hasLength(1));
      expect(entries.single.keyHex, keyHex);
      expect(entries.single.packets, 3);
    },
  );

  test('a radio restart on the same link asks for the uptime again', () async {
    Uint8List u32(int v) =>
        Uint8List(4)..buffer.asByteData().setUint32(0, v, Endian.little);
    Uint8List radioStats(int tx, int rx) => Uint8List.fromList([
      respCodeStats,
      statsTypeRadio,
      0x90, 0xFF, // noise -112
      0xB2, // rssi -78
      28, // snr x4
      ...u32(tx),
      ...u32(rx),
    ]);
    connector.handleFrameForTest(
      Uint8List.fromList([
        respCodeStats,
        statsTypeCore,
        0x8C, 0x0F, // 3980 mV
        ...u32(10 * 86400),
      ]),
    );
    expect(DateTime.now().difference(connector.radioStartedAt!).inDays, 10);
    connector.handleFrameForTest(radioStats(100000, 200000));
    expect(connector.radioStartedAt, isNotNull);

    // Totals back near 0: the old start time is dropped and asked again
    // (the review radio answers with its own uptime, 3 days).
    connector.handleFrameForTest(radioStats(5, 5));
    expect(connector.radioStartedAt, isNull);
    await _waitFor(() => connector.radioStartedAt != null);
    expect(DateTime.now().difference(connector.radioStartedAt!).inDays, 3);
  });

  test('readChannelPacket reads text on own channels only', () {
    final psk = Channel.parsePskHex(ReviewScript.channels[0].pskHex);
    final own = connector.readChannelPacket(
      payloadTypeGRPTXT,
      _groupText(psk, 'Dave: Anyone near the harbour?'),
    );
    expect(own?.channel.name, ReviewScript.channels[0].name);
    expect(own?.sender, 'Dave');
    expect(own?.text, 'Anyone near the harbour?');
    // The sender's clock: 0 in this packet.
    expect(own?.sentAt, DateTime.fromMillisecondsSinceEpoch(0));
    expect(own?.data, isNull);
    expect(own?.compressed, isFalse);

    // Sent SMAZ compressed: the text decoded, as in the chat, and flagged.
    const plain = 'Anyone near the harbour? The weather is fine today';
    final packed = Smaz.encodeIfSmaller(plain);
    expect(packed, isNot(plain));
    final compressed = connector.readChannelPacket(
      payloadTypeGRPTXT,
      _groupText(psk, 'Dave: $packed'),
    );
    expect(compressed?.sender, 'Dave');
    expect(compressed?.text, plain);
    expect(compressed?.compressed, isTrue);

    // No "name: " in front: no sender.
    final bare = connector.readChannelPacket(
      payloadTypeGRPTXT,
      _groupText(psk, 'Anyone near the harbour?'),
    );
    expect(bare?.sender, isNull);
    expect(bare?.text, 'Anyone near the harbour?');

    // Channel data: type (uint16 LE), length, then the data.
    final data = connector.readChannelPacket(
      payloadTypeGRPDATA,
      _channelPacket(psk, [0x1C, 0xAE, 3, 7, 8, 9, 0xFF]),
    );
    expect(data?.dataType, 0xAE1C);
    expect(data?.data, [7, 8, 9]);
    expect(data?.text, isNull);

    final other = connector.readChannelPacket(
      payloadTypeGRPTXT,
      _groupText(Uint8List.fromList(List.filled(16, 7)), 'Eve: hi'),
    );
    expect(other, isNull);
  });

  test('a new link with the same radio keeps the stats history', () async {
    connector.handleFrameForTest(
      _logRx(snrX4: 20, rssi: -97, header: 0x15, path: [0x5E]),
    );
    final heard = connector.radioStatsHistory.lastPacketAt;
    expect(heard, isNotNull);
    await connector.disconnect();
    await connector.connectReview();
    await _waitFor(() => connector.channelMapConfirmed);
    expect(connector.radioStatsHistory.lastPacketAt, heard);
    expect(connector.radioStatsHistory.window().nonNulls, isNotEmpty);
  });

  // Near the end, as another radio answers on the shared link.
  test('another radio clears the repeaters heard and the stats', () async {
    connector.handleFrameForTest(
      _logRx(snrX4: 20, rssi: -97, header: 0x15, path: [0x5E]),
    );
    await _waitFor(
      () => connector.radioStatsHistory.window().nonNulls.isNotEmpty,
    );
    expect(connector.heardRepeaters.repeaters(), isNotEmpty);
    expect(connector.radioStatsHistory.window().nonNulls, isNotEmpty);
    unawaited(connector.refreshDeviceInfo());
    connector.handleFrameForTest(
      ReviewFrames.selfInfo(
        publicKey: Uint8List.fromList(List.filled(32, 0x42)),
        name: 'Other',
        latitudeE6: 0,
        longitudeE6: 0,
        frequencyHz: 869525000,
        bandwidthHz: 250000,
        spreadingFactor: 11,
        codingRate: 5,
        txPowerDbm: 20,
        maxTxPowerDbm: 22,
      ),
    );
    expect(connector.heardRepeaters.repeaters(), isEmpty);
    expect(connector.directRepeaters, isEmpty);
    expect(connector.radioStatsHistory.window().nonNulls, isEmpty);
    expect(connector.radioStatsHistory.recentRssi, isEmpty);
    expect(connector.radioStatsHistory.lastPacketAt, isNull);
  });

  // Last, as it ends the link the other tests share.
  test('disconnecting stops the poll', () async {
    await connector.disconnect();
    expect(connector.pollingRadioStatsForTest, isFalse);
  });

  test('a heard repeater matches a path start by any width of its ID', () {
    final byPath = DirectRepeater(pubkeyPrefix: [0xA3, 0x7F], snr: 0);
    expect(byPath.matchesPathStart([0xA3, 0x01], 1), isTrue);
    expect(byPath.matchesPathStart([0xA3, 0x7F, 0x01], 2), isTrue);
    expect(
      byPath.matchesPathStart([0xA3, 0x7F, 0x01, 0x02, 0x03, 0x04], 3),
      isTrue,
    );
    expect(byPath.matchesPathStart([0xA3, 0x80], 2), isFalse);
    expect(byPath.matchesPathStart([0x5E, 0xA3], 1), isFalse);
    expect(byPath.matchesPathStart([0xA3], 2), isFalse);
    // The full key from its advert matches every width.
    final byKey = DirectRepeater(
      pubkeyPrefix: [0xA3],
      contactKeyHex: 'a37f21${'0' * 58}',
      snr: 0,
    );
    expect(byKey.matchesPathStart([0xA3, 0x7F, 0x21], 3), isTrue);
    expect(byKey.matchesPathStart([0xA3, 0x7E], 2), isFalse);
  });

  test('ranking puts a better average SNR before a later packet', () {
    final now = DateTime.now();
    DirectRepeater at(double snr, int minutesAgo) => DirectRepeater(
      pubkeyPrefix: [0xA3],
      snr: snr,
      lastUpdated: now.subtract(Duration(minutes: minutesAgo)),
    );
    expect(at(-3, 29).ranking, greaterThan(at(-4, 0).ranking));
    expect(at(5.01, 29).ranking, greaterThan(at(5, 0).ranking));
    expect(at(5, 1).ranking, greaterThan(at(5, 20).ranking));
  });

  testWidgets('the poll asks at the rate set, also one set offline', (
    tester,
  ) async {
    // Offline here, after the test above. As Radio Stats does when it
    // opens while offline.
    connector.setPollingInterval(1);
    // Connected in fake time, so its poll runs on it.
    var connected = false;
    unawaited(connector.connectReview().then((_) => connected = true));
    for (var i = 0; i < 100 && !connected; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    Future<int> asksOver(int seconds) async {
      final from = radio.statsAsks;
      await tester.pump(Duration(seconds: seconds));
      return radio.statsAsks - from;
    }

    expect(await asksOver(5), 5);
    connector.setPollingInterval(30);
    expect(await asksOver(29), 0);
    expect(await asksOver(1), 1);
    await tester.runAsync(connector.disconnect);
    // Lets the delayed saves the new link started run.
    await tester.pump(const Duration(seconds: 6));
  });

  test('a new rate only changes a running poll, never starts one', () {
    final other = _ConnectedWithoutPoll();
    other.setPollingInterval(1);
    expect(other.pollingRadioStatsForTest, isFalse);
    other.dispose();
  });
}

/// Connected as far as screens can tell, but no connect path ran.
class _ConnectedWithoutPoll extends MeshCoreConnector {
  @override
  bool get isConnected => true;
}
