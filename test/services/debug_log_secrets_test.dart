import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';

final _node = Uint8List.fromList(List.generate(pubKeySize, (i) => i + 1));
final _other = Uint8List.fromList(List.generate(pubKeySize, (i) => i + 101));
final _psk = Uint8List.fromList(List.filled(16, 0xA5));

/// A CLI reply from [from], in the layout before and since firmware v3.
Uint8List _reply(
  Uint8List from,
  String text, {
  bool v3 = true,
  int type = txtTypeCliData,
}) => Uint8List.fromList([
  if (v3) ...[respCodeContactMsgRecvV3, 20, 0, 0] else respCodeContactMsgRecv,
  ...from.sublist(0, 6),
  0xFF,
  type,
  1,
  2,
  3,
  4,
  ...utf8.encode(text),
]);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late BleDebugLogService log;
  setUp(() => log = BleDebugLogService());

  List<int> logged(Uint8List frame, {required bool outgoing}) {
    final before = Uint8List.fromList(frame);
    log.logFrame(frame, outgoing: outgoing);
    expect(frame, before, reason: 'the frame itself must not change');
    return log.entries.last.payload;
  }

  test('a login is logged without the password', () {
    final payload = logged(
      buildSendLoginFrame(_node, 'hunter2'),
      outgoing: true,
    );
    expect(payload, [cmdSendLogin, ..._node]);
    expect(log.entries.single.description, contains('secret hidden'));
  });

  test('channels are logged without their key', () {
    final set = buildSetChannelFrame(1, 'Hikers', _psk);
    expect(logged(set, outgoing: true), set.sublist(0, 34));

    final info = Uint8List.fromList(set)..[0] = respCodeChannelInfo;
    expect(logged(info, outgoing: false), set.sublist(0, 34)..[0] = info[0]);
  });

  test('the private key is never logged', () {
    final key = Uint8List(64)..fillRange(0, 64, 7);
    expect(logged(buildImportPrivateKeyFrame(key), outgoing: true), [
      cmdImportPrivateKey,
    ]);
    expect(
      logged(Uint8List.fromList([respCodePrivateKey, ...key]), outgoing: false),
      [respCodePrivateKey],
    );
  });

  for (final v3 in [true, false]) {
    test('CLI secrets and their replies are hidden (v3: $v3)', () {
      for (final command in [
        'password hunter2',
        '01|set guest.password hunter2',
        'get guest.password',
        'set prv.key 0011',
        'set bridge.secret hunter2',
      ]) {
        final sent = buildSendCliCommandFrame(_node, command);
        expect(logged(sent, outgoing: true), sent.sublist(0, 13));
        final reply = _reply(_node, '> hunter2', v3: v3);
        final kept = logged(reply, outgoing: false);
        expect(kept, reply.sublist(0, v3 ? 16 : 13));
      }
    });
  }

  test('a reply with the legacy type byte is hidden too', () {
    log.logFrame(
      buildSendCliCommandFrame(_node, 'get guest.password'),
      outgoing: true,
    );
    final reply = _reply(_node, '> hunter2', type: txtTypeCliData << 2);
    expect(logged(reply, outgoing: false), reply.sublist(0, 16));
  });

  test('a late reply stays hidden when another command went out', () {
    for (final command in ['0A|get guest.password', '0B|get radio']) {
      log.logFrame(buildSendCliCommandFrame(_node, command), outgoing: true);
    }
    final radio = _reply(_node, '0B|> 869.618');
    expect(logged(radio, outgoing: false), radio);
    final secret = _reply(_node, '0A|> hunter2');
    expect(logged(secret, outgoing: false), secret.sublist(0, 16));
    // Old firmware may leave the tag out.
    final untagged = _reply(_node, '> hunter2');
    expect(logged(untagged, outgoing: false), untagged.sublist(0, 16));
  });

  test('a late reply stays hidden when another screen reuses its tag', () {
    // Every repeater screen counts its tags from 00.
    for (final command in ['00|get guest.password', '00|get radio']) {
      log.logFrame(buildSendCliCommandFrame(_node, command), outgoing: true);
    }
    final secret = _reply(_node, '00|> hunter2');
    expect(logged(secret, outgoing: false), secret.sublist(0, 16));
  });

  test('everything else is logged as it is', () {
    log.logFrame(
      buildSendCliCommandFrame(_node, 'get guest.password'),
      outgoing: true,
    );
    final otherReply = _reply(_other, '> 22');
    expect(logged(otherReply, outgoing: false), otherReply);
    final chat = _reply(_node, 'my password?', type: txtTypePlain);
    expect(logged(chat, outgoing: false), chat);

    final command = buildSendCliCommandFrame(_node, '01|get radio');
    expect(logged(command, outgoing: true), command);
    final reply = _reply(_node, '01|> 869.618');
    expect(logged(reply, outgoing: false), reply);
  });

  test('broken short frames are logged, not thrown on', () {
    for (final (frame, outgoing) in [
      ([cmdSendLogin], true),
      ([cmdSendTxtMsg, txtTypeCliData], true),
      ([respCodeChannelInfo, 1], false),
      ([respCodeContactMsgRecvV3, 1], false),
    ]) {
      expect(logged(Uint8List.fromList(frame), outgoing: outgoing), frame);
    }
  });
}
