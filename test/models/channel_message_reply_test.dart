import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/bookmarked_message.dart';
import 'package:meshcore_open/models/channel_message.dart';

Uint8List _buildChannelMsgFrame(String text) {
  final textBytes = utf8.encode(text);
  final data = ByteData(8 + textBytes.length);
  data.setUint8(0, respCodeChannelMsgRecv);
  data.setUint8(1, 0); // channel index
  data.setUint8(2, 0xFF); // direct path
  data.setUint8(3, txtTypePlain);
  data.setUint32(4, 1700000000, Endian.little);
  final bytes = data.buffer.asUint8List();
  bytes.setRange(8, 8 + textBytes.length, textBytes);
  return bytes;
}

void main() {
  test('outgoing reply keeps the selected target, not the latest post', () {
    final older = ChannelMessage.outgoing('first post', 'Alice', 0);
    ChannelMessage.outgoing('second post', 'Alice', 0);

    final reply = ChannelMessage.outgoing(
      '@[Alice] answer',
      'Me',
      0,
      replyTo: older,
    );

    expect(reply.replyToMessageId, older.messageId);
    expect(reply.replyToSenderName, 'Alice');
    expect(reply.replyToText, 'first post');
    expect(
      ChannelMessage.parseReplyMention(reply.text)?.actualMessage,
      'answer',
    );
  });

  test('outgoing message without reply has no reply target', () {
    final message = ChannelMessage.outgoing('hello', 'Me', 0);
    expect(message.replyToMessageId, isNull);
    expect(message.fullText, 'hello');
  });

  test('fullText restores @[username] prefix for stored replies', () {
    final storedReply = ChannelMessage(
      senderName: 'Me',
      text: 'answer',
      timestamp: DateTime(2026, 1, 1, 12),
      isOutgoing: true,
      replyToMessageId: 'msg-1',
      replyToSenderName: 'Alice',
      replyToText: 'question',
    );

    expect(storedReply.fullText, '@[Alice] answer');

    final bookmark = BookmarkedMessage.fromChannel(
      message: storedReply,
      channelId: 'ch-0',
      channelName: 'Public',
      senderName: 'Me',
    );
    expect(bookmark.text, '@[Alice] answer');
  });

  test('fullText preserves nested mention and special payloads in replies', () {
    final nestedReply = ChannelMessage(
      senderName: 'Bob',
      text: '@[Alice] nested',
      timestamp: DateTime(2026, 1, 1, 12),
      isOutgoing: false,
      replyToMessageId: 'msg-1',
      replyToSenderName: 'Alice',
      replyToText: 'original',
    );
    expect(nestedReply.fullText, '@[Alice] @[Alice] nested');

    final gifReply = ChannelMessage(
      senderName: 'Bob',
      text: 'g:abc123',
      timestamp: DateTime(2026, 1, 1, 12),
      isOutgoing: false,
      replyToMessageId: 'msg-1',
      replyToSenderName: 'Alice',
      replyToText: 'original',
    );
    expect(gifReply.fullText, '@[Alice] g:abc123');
  });

  test(
    'parseReplyMention preserves multiline messages and rejects invalid forms',
    () {
      final multiline = ChannelMessage.parseReplyMention(
        '@[Alice] line one\nline two',
      );
      expect(multiline, isNotNull);
      expect(multiline!.mentionedNode, 'Alice');
      expect(multiline.actualMessage, 'line one\nline two');

      final newlineSeparator = ChannelMessage.parseReplyMention(
        '@[Bob]\nsecond line',
      );
      expect(newlineSeparator, isNotNull);
      expect(newlineSeparator!.mentionedNode, 'Bob');
      expect(newlineSeparator.actualMessage, 'second line');

      expect(ChannelMessage.parseReplyMention('@[Alice]no-space'), isNull);
      expect(ChannelMessage.parseReplyMention('@[] empty'), isNull);
      expect(ChannelMessage.parseReplyMention('@[Alice] '), isNull);
      expect(ChannelMessage.parseReplyMention('hi @[Alice] there'), isNull);
      expect(ChannelMessage.parseReplyMention('plain text'), isNull);
    },
  );

  test(
    'fromFrame extracts valid senders and rejects bracketed sender names',
    () {
      final normal = ChannelMessage.fromFrame(
        _buildChannelMsgFrame('Alice: hello world'),
      );
      expect(normal, isNotNull);
      expect(normal!.senderName, 'Alice');
      expect(normal.text, 'hello world');

      final noSpace = ChannelMessage.fromFrame(
        _buildChannelMsgFrame('Alice:hello'),
      );
      expect(noSpace, isNotNull);
      expect(noSpace!.senderName, 'Alice');
      expect(noSpace.text, 'hello');

      final withLeftBracket = ChannelMessage.fromFrame(
        _buildChannelMsgFrame('[Alice]: hello'),
      );
      expect(withLeftBracket, isNotNull);
      expect(withLeftBracket!.senderName, 'Unknown');
      expect(withLeftBracket.text, '[Alice]: hello');

      final withRightBracket = ChannelMessage.fromFrame(
        _buildChannelMsgFrame('Alice]: hello'),
      );
      expect(withRightBracket, isNotNull);
      expect(withRightBracket!.senderName, 'Unknown');
      expect(withRightBracket.text, 'Alice]: hello');
    },
  );
}
