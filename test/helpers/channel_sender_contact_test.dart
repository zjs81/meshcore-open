import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/channel_sender_contact.dart';
import 'package:meshcore_open/models/contact.dart';

Contact _node(
  int id,
  String name, {
  int type = advTypeChat,
  int flags = 0,
  DateTime? lastSeen,
  DateTime? lastMessageAt,
}) {
  return Contact(
    publicKey: Uint8List(32)..[0] = id,
    name: name,
    type: type,
    flags: flags,
    pathLength: -1,
    path: Uint8List(0),
    lastSeen: lastSeen ?? DateTime(2026, 1, 1),
    lastMessageAt: lastMessageAt,
  );
}

void main() {
  group('matchChannelSender', () {
    test('matches saved chat contacts by trimmed, case-insensitive name', () {
      final alice = _node(1, ' Alice ');
      final matches = matchChannelSender(
        senderName: 'alice',
        contacts: [alice, _node(2, 'Bob')],
        discovered: const [],
      );
      expect(matches.saved, [alice]);
      expect(matches.heard, isEmpty);
    });

    test('ignores repeaters, rooms and the radio itself', () {
      final self = _node(9, 'Alice');
      final matches = matchChannelSender(
        senderName: 'Alice',
        contacts: [
          _node(1, 'Alice', type: advTypeRepeater),
          _node(2, 'Alice', type: advTypeRoom),
        ],
        discovered: [self],
        selfKeyHex: self.publicKeyHex,
      );
      expect(matches.isEmpty, isTrue);
    });

    test('heard nodes exclude saved ones and sort newest advert first', () {
      final saved = _node(1, 'Alice');
      final older = _node(2, 'Alice', lastSeen: DateTime(2026, 1, 1));
      final newer = _node(3, 'Alice', lastSeen: DateTime(2026, 2, 1));
      final matches = matchChannelSender(
        senderName: 'Alice',
        contacts: [saved],
        discovered: [saved, older, newer],
      );
      expect(matches.saved, [saved]);
      expect(matches.heard, [newer, older]);
    });

    test('heard nodes exclude stored keys saved under another name', () {
      final renamed = _node(1, 'Alice B');
      final staleAdvert = _node(1, 'Alice');
      final matches = matchChannelSender(
        senderName: 'Alice',
        contacts: [renamed],
        discovered: [staleAdvert],
      );
      expect(matches.isEmpty, isTrue);
    });

    test('offers saved and heard namesakes together, saved first', () {
      final saved = _node(1, 'Alice');
      final heard = _node(2, 'Alice');
      final matches = matchChannelSender(
        senderName: 'Alice',
        contacts: [saved],
        discovered: [heard],
      );
      expect(matches.all, [saved, heard]);
      expect(matches.isSaved(saved), isTrue);
      expect(matches.isSaved(heard), isFalse);
    });

    test('a message without a sender name has no sender', () {
      expect(hasChannelSender('Ana'), isTrue);
      expect(hasChannelSender('Unknown'), isFalse);
      expect(hasChannelSender('  '), isFalse);
    });

    test('blank sender matches nothing', () {
      final matches = matchChannelSender(
        senderName: '  ',
        contacts: [_node(1, '')],
        discovered: const [],
      );
      expect(matches.isEmpty, isTrue);
    });
  });

  group('replacementCandidates', () {
    test('orders least recently active first and skips favorites', () {
      final quiet = _node(1, 'Quiet', lastSeen: DateTime(2026, 1, 1));
      final chatty = _node(
        2,
        'Chatty',
        lastSeen: DateTime(2026, 1, 1),
        lastMessageAt: DateTime(2026, 3, 1),
      );
      final recent = _node(3, 'Recent', lastSeen: DateTime(2026, 2, 1));
      final fav = _node(
        4,
        'Fav',
        flags: contactFlagFavorite,
        lastSeen: DateTime(2025, 1, 1),
      );
      expect(replacementCandidates([chatty, fav, recent, quiet]), [
        quiet,
        recent,
        chatty,
      ]);
    });
  });
}
