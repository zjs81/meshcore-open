import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_message_store.dart';

ChannelMessage _text(String id, int minute, {bool outgoing = false}) =>
    ChannelMessage(
      senderName: outgoing ? 'Me' : 'Ann',
      text: id,
      timestamp: DateTime(2026, 1, 1, 12, minute),
      isOutgoing: outgoing,
      messageId: id,
    );

McoimgStoredMessage _image(
  String id,
  int minute, {
  bool outgoing = false,
  String sender = 'Ann',
}) {
  final at = DateTime(2026, 1, 1, 12, minute);
  return McoimgStoredMessage(
    rowId: id,
    channelId: 'chan-1',
    channelIndex: 0,
    senderName: sender,
    isOutgoing: outgoing,
    timestamp: at,
    receivedAt: at,
    payload: Uint8List.fromList([0x13, 1, 2, 3]),
  );
}

String? _anchor(
  List<ChannelMessage> messages,
  List<McoimgStoredMessage> images,
  int unread,
) => oldestUnreadChannelAnchorId(
  messages: messages,
  images: images,
  unreadCount: unread,
  countsAsUnread: (m) => !m.isOutgoing,
  imageCountsAsUnread: (image) =>
      !image.isOutgoing && image.senderName != 'Blocked',
);

void main() {
  test('text and images count together, in arrival order', () {
    final messages = [_text('t1', 1), _text('t2', 3), _text('t3', 5)];
    final images = [_image('i1', 2), _image('i2', 4)];
    // Newest first: t3, i2, t2, i1, t1.
    expect(_anchor(messages, images, 1), 't3');
    expect(_anchor(messages, images, 2), 'mcoimg:i2');
    expect(_anchor(messages, images, 4), 'mcoimg:i1');
    expect(_anchor(messages, images, 5), 't1');
  });

  test('images alone place the divider above the first unread image', () {
    final images = [_image('i1', 1), _image('i2', 2), _image('i3', 3)];
    expect(_anchor(const [], images, 2), 'mcoimg:i2');
  });

  test('outgoing and hidden images do not count', () {
    final messages = [_text('t1', 1), _text('mine', 4, outgoing: true)];
    final images = [
      _image('i1', 2),
      _image('sent', 3, outgoing: true),
      _image('hidden', 5, sender: 'Blocked'),
    ];
    expect(_anchor(messages, images, 1), 'mcoimg:i1');
    expect(_anchor(messages, images, 2), 't1');
  });

  test('more unread than items anchors at the oldest unread item', () {
    expect(_anchor([_text('t1', 1)], [_image('i1', 2)], 9), 't1');
    expect(_anchor(const [], const [], 3), isNull);
    expect(_anchor([_text('t1', 1)], const [], 0), isNull);
  });
}
