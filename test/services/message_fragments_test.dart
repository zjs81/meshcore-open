import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/smaz.dart';
import 'package:meshcore_open/services/message_fragments.dart';

const _packet = 156;
final _start = DateTime(2026, 7, 1, 12);

/// English long enough to need two packets even when compressed.
final _english =
    'The river is high this morning and the lower trail is under water, so '
    'take the ridge path from the north car park and meet us at the old '
    'bridge at half past ten. Bring food for the day, a warm coat and the '
    'spare battery, because the weather is going to change.';

int _bytes(String text) => utf8.encode(text).length;

void main() {
  late MessageFragments fragments;
  setUp(() => fragments = MessageFragments());

  JoinedMessage? accept(
    String text, {
    String conversation = 'chat',
    String sender = 'maya',
    int sentAt = 0,
    Duration after = Duration.zero,
  }) => fragments.accept(
    conversation: conversation,
    sender: sender,
    text: text,
    timestamp: _start.add(Duration(seconds: sentAt)),
    messageId: '$sender$sentAt$text',
    now: _start.add(after),
  );

  test('a compressed message is cut into the documented format', () {
    final payload = Smaz.encodeIfSmaller(_english);
    expect(payload, startsWith('s:'));
    final packets = MessageFragments.split(payload, _packet)!;
    expect(packets, hasLength(2));
    expect(packets[0], startsWith('1:s:'));
    expect(packets[1], startsWith('2:'));
    expect(MessageFragments.isCompressedStart(packets[0]), isTrue);
    expect(_bytes(packets[0]), _packet);
    expect(_bytes(packets[1]), lessThanOrEqualTo(_packet));
    expect(
      packets[0].substring(packets[0].length - 4),
      base64Encode(sha256.convert(utf8.encode(packets[1])).bytes.sublist(0, 3)),
    );

    expect(accept(packets[0]), isNull);
    final joined = accept(packets[1], sentAt: 5)!;
    expect(joined.payload, payload);
    expect(Smaz.tryDecodePrefixed(joined.payload), _english);
    expect(joined.timestamp, _start);
    expect(joined.isRepeat, isFalse);
    expect(joined.replaces, {'maya0${packets[0]}'});
  });

  test('one packet stays as it is, and more than two is refused', () {
    expect(MessageFragments.split('a' * _packet, _packet), ['a' * _packet]);
    final most = MessageFragments.maxPayloadBytes(_packet);
    expect(MessageFragments.split('a' * most, _packet), hasLength(2));
    expect(MessageFragments.split('a' * (most + 1), _packet), isNull);
  });

  test('text at the limit fits and survives, whatever its characters', () {
    for (final packet in [127, 128, 150, _packet]) {
      final most = MessageFragments.maxPayloadBytes(packet);
      for (final char in ['a', 'é', '漢', '😀', '👩‍👩‍👧']) {
        for (final lead in ['', 'x', 'xy', 'xyz']) {
          final text = lead + char * ((most - lead.length) ~/ _bytes(char));
          fragments.clear();
          final packets = MessageFragments.split(text, packet)!;
          expect(packets.map(_bytes), everyElement(lessThanOrEqualTo(packet)));
          expect(accept(packets[0]), isNull);
          expect(accept(packets[1])!.payload, text);
        }
      }
    }
  });

  test('the second fragment may arrive first', () {
    final packets = MessageFragments.split('b' * 200, _packet)!;
    expect(accept(packets[1], sentAt: 1), isNull);
    final joined = accept(packets[0])!;
    expect(joined.payload, 'b' * 200);
    expect(joined.timestamp, _start);
    expect(joined.replaces, {'maya1${packets[1]}'});
  });

  test('another sender, conversation or a late fragment does not match', () {
    final packets = MessageFragments.split('b' * 200, _packet)!;
    accept(packets[0]);
    expect(accept(packets[1], sender: 'sam'), isNull);
    expect(accept(packets[1], conversation: 'other'), isNull);
    expect(
      accept(
        packets[1],
        after: MessageFragments.window + const Duration(seconds: 1),
      ),
      isNull,
    );
  });

  test('two different starts for one second fragment are not combined', () {
    final a = MessageFragments.split('${'a' * 150}same end${'c' * 20}', 156)!;
    final b = MessageFragments.split('${'b' * 150}same end${'c' * 20}', 156)!;
    expect(a[1], b[1]);
    accept(a[0]);
    accept(b[0], sentAt: 1);
    expect(accept(a[1], sentAt: 2), isNull);
  });

  test('a message sent again after a lost half replaces the old half', () {
    final packets = MessageFragments.split('b' * 200, _packet)!;
    accept(packets[0]);
    accept(packets[0], sentAt: 30);
    final joined = accept(packets[1], sentAt: 30)!;
    expect(joined.timestamp, _start.add(const Duration(seconds: 30)));
    expect(joined.replaces, hasLength(2));
  });

  test('later copies of either fragment are repeats', () {
    final packets = MessageFragments.split('b' * 200, _packet)!;
    accept(packets[0]);
    accept(packets[1]);
    for (final packet in packets) {
      final repeat = accept(packet)!;
      expect(repeat.isRepeat, isTrue);
      expect(repeat.payload, 'b' * 200);
      expect(repeat.replaces, isEmpty);
    }
  });

  test('a new message ending like an earlier one still joins, in any '
      'order', () {
    final old = MessageFragments.split('${'a' * 150}${'c' * 40}', _packet)!;
    final next = MessageFragments.split('${'b' * 150}${'c' * 40}', _packet)!;
    expect(old[1], next[1]);
    accept(old[0]);
    accept(old[1]);
    expect(accept(next[1], sentAt: 60), isNull);
    expect(accept(next[0], sentAt: 60)!.payload, '${'b' * 150}${'c' * 40}');
  });

  test('a second half resent after an older copy completed the message is a '
      'repeat', () {
    final packets = MessageFragments.split('b' * 200, _packet)!;
    accept(packets[1]);
    expect(accept(packets[0], sentAt: 30)!.isRepeat, isFalse);
    expect(accept(packets[1], sentAt: 30)!.isRepeat, isTrue);
  });

  test('ordinary text starting like a fragment is left alone', () {
    for (final text in [
      '1:',
      '1: bring food',
      '1:s:test',
      '2:30 works for me',
      '2:',
      'hello',
    ]) {
      expect(accept(text), isNull, reason: text);
      expect(MessageFragments.isCompressedStart(text), isFalse, reason: text);
    }
  });
}
