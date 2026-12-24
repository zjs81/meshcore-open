import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/connector/raw_packet.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/review_mode/review_script.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/region_store.dart';
import 'package:meshcore_open/utils/app_logger.dart';
import 'package:pointycastle/export.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _groupText = 0x05;

Future<void> _waitFor(bool Function() condition) async {
  final end = DateTime.now().add(const Duration(seconds: 8));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// A PUSH_CODE_LOG_RX_DATA frame (SNR -5.5, RSSI -96) around [packet].
Uint8List _logRx(List<int> packet) =>
    Uint8List.fromList([pushCodeLogRxData, -22 & 0xFF, 0xA0, ...packet]);

/// An advert payload signed the way MeshCore's Mesh::createAdvert does.
Future<Uint8List> _signedAdvert(int seedByte, String name) async {
  final algo = Ed25519();
  final keys = await algo.newKeyPairFromSeed(List<int>.filled(32, seedByte));
  final pub = (await keys.extractPublicKey()).bytes;
  final ts = Uint8List(4)
    ..buffer.asByteData().setUint32(0, 1700000000, Endian.little);
  final appData = [0x80 | advTypeRepeater, ...name.codeUnits];
  final sig = await algo.sign([...pub, ...ts, ...appData], keyPair: keys);
  return Uint8List.fromList([...pub, ...ts, ...sig.bytes, ...appData]);
}

/// A GRP_TXT payload encrypted the way the firmware's createGroupDatagram does.
Uint8List _groupTextPayload(Uint8List psk, String text) {
  final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
  final time = ByteData(4)..setUint32(0, now, Endian.little);
  final plain = [...time.buffer.asUint8List(), 0, ...utf8.encode(text), 0];
  final padded = Uint8List(((plain.length + 15) ~/ 16) * 16)
    ..setRange(0, plain.length, plain);
  final cipher = ECBBlockCipher(AESEngine())..init(true, KeyParameter(psk));
  final encrypted = Uint8List(padded.length);
  for (var i = 0; i < padded.length; i += 16) {
    cipher.processBlock(padded, i, encrypted, i);
  }
  final key32 = Uint8List(32)..setRange(0, 16, psk);
  final mac = crypto.Hmac(crypto.sha256, key32).convert(encrypted).bytes;
  final channelHash = crypto.sha256.convert(psk).bytes[0];
  return Uint8List.fromList([channelHash, mac[0], mac[1], ...encrypted]);
}

/// A connector that knows its radio, as Radio Stats and Repeaters Heard
/// only count packets then.
MeshCoreConnector _withRadio() => MeshCoreConnector()
  ..handleFrameForTest(
    ReviewFrames.selfInfo(
      publicKey: Uint8List.fromList(List.filled(32, 0x42)),
      name: 'Self',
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

String _hex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

int _packetsCounted(MeshCoreConnector c) =>
    c.radioStatsHistory.window().nonNulls.fold(0, (n, s) => n + s.packets);

late MeshCoreConnector _connector;
final _log = AppDebugLogService();
final _psk = Channel.parsePskHex(ReviewScript.channels[2].pskHex);

ChannelMessage? _find(String text) => _connector
    .getChannelMessages(_connector.channels.firstWhere((c) => c.index == 2))
    .where((m) => m.text == text)
    .firstOrNull;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    appLogger.initialize(_log, enabled: true);
    _connector = MeshCoreConnector();
    final retryService = MessageRetryService();
    _connector.initialize(
      retryService: retryService,
      pathHistoryService: PathHistoryService(StorageService()),
    );
    addTearDown(() {
      appLogger.setEnabled(false);
      _connector.dispose();
      retryService.dispose();
    });
    _connector.reviewRadioFactoryForTest = () => ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      ackDelay: const Duration(milliseconds: 50),
      replyDelay: const Duration(hours: 1),
    );
    await _connector.connectReview();
    addTearDown(_connector.disconnect);
    await _waitFor(() => _connector.channelMapConfirmed);
    RegionStore().addRegion('trail');
  });

  // Every route type and path width, up to the 64-byte limit, is handled as
  // before: same contact, path, heard directly, SNR, message and region.
  var seed = 40;
  for (final (routeName, route) in [
    ('transport flood', 0),
    ('flood', 1),
    ('direct', 2),
    ('transport direct', 3),
  ]) {
    for (final (pathLen, path) in [
      (0x00, <int>[]),
      (0x40, <int>[]),
      (0x02, [0x11, 0x21]),
      (0x42, [0x11, 0x12, 0x21, 0x22]),
      (0x82, [0x11, 0x12, 0x13, 0x21, 0x22, 0x23]),
      (0x60, List.generate(64, (i) => i + 1)),
    ]) {
      final seedByte = seed++;
      final pathLenHex = pathLen.toRadixString(16).padLeft(2, '0');
      test('$routeName, path_len 0x$pathLenHex', () async {
        final width = (pathLen >> 6) + 1;
        final hops = path.length ~/ width;
        final scoped = route == 0 || route == 3;
        final connector = _withRadio();
        final advert = await _signedAdvert(seedByte, 'R');
        // The advert and the channel message share the route and path.
        List<int> packet(int type, List<int> transport, List<int> payload) => [
          (type << 2) | route,
          if (scoped) ...transport,
          pathLen,
          ...path,
          ...payload,
        ];
        final frame = _logRx(packet(payloadTypeADVERT, [1, 2, 3, 4], advert));
        connector.handleFrameForTest(frame);
        await _waitFor(() => connector.discoveredContacts.isNotEmpty);
        final contact = connector.discoveredContacts.single;
        expect(contact.name, 'R');
        expect(contact.publicKey, advert.sublist(0, 32));
        expect(contact.rawPacket, frame.sublist(3));
        expect(contact.pathHashWidth, width);
        expect(contact.pathLength, path.isEmpty ? -1 : hops);
        // Stored last hop first, bytes inside a hop kept in order.
        expect(contact.path, [
          for (var i = hops - 1; i >= 0; i--)
            ...path.sublist(i * width, (i + 1) * width),
        ]);
        expect(
          connector.routeContextFor(contact).contactHeardDirectly,
          path.isEmpty,
        );
        final heard = path.isEmpty
            ? advert.sublist(0, width)
            : path.sublist(path.length - width);
        expect(
          connector.routeContextFor(null).firstHopHeard(heard, width),
          isTrue,
        );
        // Repeaters Heard: the advert's own key with no path, else the last
        // hop of a flood packet (a direct one doesn't name it).
        if (path.isEmpty || route <= 1) {
          final repeater = connector.directRepeaters.single;
          expect(repeater.snr, -5.5);
          if (path.isEmpty) {
            expect(repeater.contactKeyHex, _hex(advert.sublist(0, 32)));
          } else {
            expect(repeater.pubkeyPrefix, heard);
          }
        } else {
          expect(connector.directRepeaters, isEmpty);
        }

        final text = 'valid $seedByte';
        final payload = _groupTextPayload(_psk, 'Ranger Pat: $text');
        final code = floodTransportCode(
          scopeKey: floodScopeKeyForRegion('trail'),
          payloadType: _groupText,
          payload: payload,
        );
        _connector.handleFrameForTest(
          _logRx(packet(_groupText, [...code, 0, 0], payload)),
        );
        final message = _find(text)!;
        expect(message.senderName, 'Ranger Pat');
        expect(message.pathLength, route <= 1 ? hops : 0);
        expect(message.pathHashWidth, width);
        expect(message.pathBytes, path);
        // Only a transport flood carries a region scope.
        expect(message.region, route == 0 ? 'trail' : isNull);
        expect(message.packetHash, computePacketHash(_groupText, payload));
      });
    }
  }

  // The radio passes these on, then Dispatcher::tryParsePacket drops them
  // (the last one runs past its end). None may add a contact or message.
  var badSeed = 80;
  for (final (name, version, pathLen, path, cutShort) in [
    ('path_len 0xFF', 0, 0xFF, <int>[], false),
    ('path mode 3', 0, 0xC1, [0x11, 0x12, 0x13, 0x14], false),
    ('a path over 64 bytes', 0, 0x61, List.generate(66, (i) => i + 1), false),
    ('payload version 1', 1, 0x00, <int>[], false),
    ('a path cut short', 0, 0x05, [0x11, 0x12], true),
  ]) {
    final seedByte = badSeed++;
    test('$name changes nothing', () async {
      final connector = _withRadio();
      final advert = await _signedAdvert(seedByte, 'Bad');
      final text = 'dropped $seedByte';
      final message = _groupTextPayload(_psk, 'Ranger Pat: $text');
      final warnings = <List<String>>[];
      final counted = _packetsCounted(_connector);
      final heardIds = [
        for (final r in _connector.heardRepeaters.repeaters()) r.idHex,
      ];
      for (final (target, type, payload) in [
        (connector, payloadTypeADVERT, advert),
        (_connector, _groupText, message),
      ]) {
        _log.clear();
        target.handleFrameForTest(
          _logRx([
            (version << 6) | (type << 2) | 1,
            pathLen,
            ...path,
            if (!cutShort) ...payload,
          ]),
        );
        warnings.add([
          for (final e in _log.entries)
            if (e.level == AppDebugLogLevel.warning) e.message,
        ]);
      }
      final marker = await _signedAdvert(seedByte + 100, 'Marker');
      connector.handleFrameForTest(
        _logRx([(payloadTypeADVERT << 2) | 1, 0, ...marker]),
      );
      await _waitFor(() => connector.discoveredContacts.isNotEmpty);
      for (var i = 0; i < 20; i++) {
        await Future<void>.delayed(Duration.zero);
      }

      expect(connector.discoveredContacts.map((c) => c.name), ['Marker']);
      expect(connector.directRepeaters, hasLength(1));
      final bad = Contact(
        publicKey: advert.sublist(0, 32),
        name: 'Bad',
        type: advTypeRepeater,
        pathLength: -1,
        path: Uint8List(0),
        lastSeen: DateTime(2026),
      );
      expect(connector.routeContextFor(bad).contactHeardDirectly, isFalse);
      expect(_find(text), isNull);
      // Still heard by the radio, so Radio Stats counts it, but no repeater
      // is taken from its path.
      expect(_packetsCounted(connector), 2);
      expect(_packetsCounted(_connector), counted + 1);
      expect(_connector.radioStatsHistory.recentRssi.last.dbm, -96);
      expect(connector.heardRepeaters.repeaters().single.keyHex, isNotNull);
      expect(
        _connector.heardRepeaters.repeaters().map((r) => r.idHex),
        heardIds,
      );
      // Parsed once per push, so one warning each.
      for (final pushWarnings in warnings) {
        expect(pushWarnings, [startsWith('Error parsing raw packet')]);
      }
    });
  }
}
