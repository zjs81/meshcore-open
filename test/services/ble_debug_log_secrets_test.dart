import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';

Uint8List _cliReply(String text) =>
    Uint8List.fromList([respCodeCliReply, ...utf8.encode(text)]);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late BleDebugLogService log;
  setUp(() => log = BleDebugLogService());

  test('a command that sets the PIN is logged without it', () {
    log.logFrame(
      Uint8List.fromList([cmdSetDevicePin, 0x61, 0x5E, 0x07, 0]),
      outgoing: true,
    );
    expect(log.entries.single.payload, [cmdSetDevicePin]);
    expect(log.entries.single.description, contains('secret hidden'));
  });

  test('DEVICE_INFO is logged without the saved PIN', () {
    final frame = Uint8List(82)
      ..[0] = respCodeDeviceInfo
      ..[1] = 14;
    log.logFrame(frame, outgoing: false);
    expect(log.entries.last.payload, frame);

    final withPin = Uint8List.fromList(frame);
    ByteData.sublistView(withPin).setUint32(4, 482913, Endian.little);
    log.logFrame(withPin, outgoing: false);
    final logged = log.entries.last.payload;
    expect(logged.sublist(4, 8), [0xFF, 0xFF, 0xFF, 0xFF]);
    expect(logged[1], 14);
    // The frame itself, which the app still parses, is not changed.
    expect(readUint32LE(withPin, 4), 482913);
  });

  test('CLI commands with a secret and their replies are hidden', () {
    log.logFrame(
      buildRunCliCommandFrame('set wifi.pwd correct horse'),
      outgoing: true,
    );
    log.logFrame(_cliReply('> wifi.pwd updated'), outgoing: false);
    log.logFrame(buildRunCliCommandFrame('get wifi.pwd'), outgoing: true);
    log.logFrame(_cliReply('> correct horse'), outgoing: false);
    log.logFrame(buildRunCliCommandFrame('set pin 482913'), outgoing: true);
    log.logFrame(_cliReply('> pin is now 482913'), outgoing: false);
    expect(log.entries.map((e) => e.payload), [
      for (var i = 0; i < 3; i++) ...[
        [cmdRunCliCommand],
        [respCodeCliReply],
      ],
    ]);
  });

  test('other CLI traffic is logged as it is', () {
    final command = buildRunCliCommandFrame('get wifi.ssid');
    final reply = _cliReply('> Home');
    log.logFrame(command, outgoing: true);
    log.logFrame(reply, outgoing: false);
    expect(log.entries.map((e) => e.payload), [command, reply]);
  });
}
