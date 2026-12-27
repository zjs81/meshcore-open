import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/bookmarked_message.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/models/message_reply.dart';

Message _reply(String name, String text) => Message(
  senderKey: Uint8List(32),
  text: text,
  replyTo: MessageReply(messageId: '1', senderName: name, text: 'question'),
  timestamp: DateTime(2026),
  isOutgoing: true,
);

void main() {
  test('the reply prefix is removed whatever the name contains', () {
    for (final name in ['Bob', '[TAG] Bob', 'Bob [W7ABC]', 'a] b']) {
      expect(_reply(name, '@[$name] hello').bodyText, 'hello');
    }
    // Sent with the name transliterated.
    expect(_reply('Боб', '@[Bob] hello').bodyText, 'hello');
  });

  test('a bookmarked reply is saved as the chat shows it', () {
    final bookmark = BookmarkedMessage.fromContact(
      message: _reply('Bob', '@[Bob] ok'),
      contactKey: 'key',
      contactName: 'Bob',
      senderName: 'You',
    );
    expect(bookmark.text, 'ok');
  });
}
