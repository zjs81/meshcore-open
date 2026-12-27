import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';
import 'package:meshcore_open/models/chat_compression_mode.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/models/message_reply.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition) async {
  final end = DateTime.now().add(const Duration(seconds: 20));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// Direct and room replies: the wire text is what gets sent, hashed and
/// retried, and incoming mentions link up the way channel replies do.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MeshCoreConnector connector;
  late Contact chat;
  late Contact room;
  var timestamp = 1700000000;

  // The connector's frame streams can only be listened to once per process.
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    connector = MeshCoreConnector();
    final retryService = MessageRetryService();
    connector.initialize(
      retryService: retryService,
      pathHistoryService: PathHistoryService(StorageService()),
    );
    // The simulated radio hashes the text of the frame it was handed, so a
    // delivered message proves the expected ACK hash used the same text.
    connector.reviewRadioFactoryForTest = () => ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      ackDelay: const Duration(milliseconds: 50),
      replyDelay: const Duration(hours: 1),
    );
    await connector.connectReview();
    await _waitFor(() => connector.channelMapConfirmed);
    await _waitFor(() => connector.contacts.any((c) => c.type == advTypeRoom));
    chat = connector.contacts.firstWhere((c) => c.type == advTypeChat);
    room = connector.contacts.firstWhere((c) => c.type == advTypeRoom);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    addTearDown(() async {
      await connector.disconnect();
      connector.dispose();
      retryService.dispose();
    });
  });

  Message receive(Contact from, String text) {
    connector.handleFrameForTest(
      ReviewFrames.contactMessage(
        senderPublicKey: from.publicKey,
        text: text,
        timestampSecs: timestamp++,
      ),
    );
    return connector.getMessages(from).last;
  }

  /// A room post: a signed text message whose first bytes name the author.
  Message post(Uint8List author, String text) {
    final writer = BufferWriter()
      ..writeByte(respCodeContactMsgRecvV3)
      ..writeBytes(Uint8List(3))
      ..writeBytes(Uint8List.fromList(room.publicKey.sublist(0, 6)))
      ..writeByte(0xFF)
      ..writeByte(txtTypeSigned)
      ..writeUInt32LE(timestamp++)
      ..writeBytes(Uint8List.fromList(author.sublist(0, 4)))
      ..writeString(text)
      ..writeByte(0);
    connector.handleFrameForTest(writer.toBytes());
    return connector.getMessages(room).last;
  }

  for (final mode in ChatCompressionMode.values) {
    test('a reply is delivered and stored with $mode', () async {
      await connector.setContactCompressionMode(chat.publicKeyHex, mode);
      addTearDown(
        () => connector.setContactCompressionMode(
          chat.publicKeyHex,
          ChatCompressionMode.off,
        ),
      );
      final original = receive(chat, 'shall we meet at the bridge?');
      final reply = MessageReply(
        messageId: original.messageId,
        senderName: chat.name,
        text: original.bodyText,
      );
      final wire = '${reply.wirePrefix}yes, see you there at noon';
      await connector.sendMessage(chat, wire, replyTo: reply);
      final id = connector.getMessages(chat).last.messageId;
      Message sent() =>
          connector.getMessages(chat).firstWhere((m) => m.messageId == id);
      await _waitFor(() => sent().status == MessageStatus.delivered);

      expect(sent().text, wire);
      expect(sent().bodyText, 'yes, see you there at noon');
      expect(sent().replyTo?.messageId, original.messageId);

      await connector.flushPendingWrites();
      final store = MessageStore()
        ..setPublicKeyHex = ReviewRadio.selfPublicKeyHex;
      final stored = (await store.loadMessages(
        chat.publicKeyHex,
      )).firstWhere((m) => m.messageId == id);
      expect(stored.text, wire);
      expect(stored.replyTo?.text, 'shall we meet at the bridge?');
    });
  }

  test('resending keeps the prefix and the quote', () async {
    final original = receive(chat, 'question');
    final reply = MessageReply(
      messageId: original.messageId,
      senderName: chat.name,
      text: 'question',
    );
    await connector.sendMessage(
      chat,
      '${reply.wirePrefix}answer',
      replyTo: reply,
    );
    final first = connector.getMessages(chat).last;
    await connector.resendMessage(chat, first);
    final second = connector.getMessages(chat).last;
    expect(second.messageId, isNot(first.messageId));
    expect(second.text, first.text);
    expect(second.replyTo?.messageId, original.messageId);
  });

  test('an incoming reply quotes the latest message of the named sender', () {
    receive(chat, 'older');
    final latest = receive(chat, 'latest');
    final reply = receive(chat, '@[${chat.name}] adding to that');
    expect(reply.replyTo?.messageId, latest.messageId);
    expect(reply.replyTo?.text, 'latest');
    expect(reply.bodyText, 'adding to that');
  });

  test('a mention of anyone else stays plain text', () {
    receive(chat, 'hello');
    final message = receive(chat, '@[Nobody] hi');
    expect(message.replyTo, isNull);
    expect(message.bodyText, '@[Nobody] hi');
  });

  test('an incoming reply to us quotes our latest message', () async {
    await connector.sendMessage(chat, 'are you there?');
    final mine = connector.getMessages(chat).lastWhere((m) => m.isOutgoing);
    receive(chat, 'hello');
    final reply = receive(chat, '@[${connector.selfName}] yes');
    expect(reply.replyTo?.messageId, mine.messageId);
    expect(reply.replyTo?.text, 'are you there?');
    expect(reply.bodyText, 'yes');
  });

  test('a room reply finds the author of the post, not the room', () {
    final post1 = post(chat.publicKey, 'river is high');
    final other = connector.contacts.lastWhere((c) => c.type == advTypeChat);
    expect(other.name, isNot(chat.name));
    post(other.publicKey, 'thanks');
    final reply = post(other.publicKey, '@[${chat.name}] how high?');
    expect(reply.replyTo?.messageId, post1.messageId);
    expect(reply.replyTo?.senderName, chat.name);
  });

  test('reactions still find a reply', () async {
    final original = receive(chat, 'ping');
    final reply = MessageReply(
      messageId: original.messageId,
      senderName: chat.name,
      text: 'ping',
    );
    await connector.sendMessage(
      chat,
      '${reply.wirePrefix}pong',
      replyTo: reply,
    );
    final sent = connector.getMessages(chat).last;
    // The other side hashes the text it received, prefix included.
    final hash = ReactionHelper.computeReactionHash(
      sent.timestamp.millisecondsSinceEpoch ~/ 1000,
      null,
      '${reply.wirePrefix}pong',
    );
    receive(chat, ReactionHelper.encodeReaction(hash, '00'));
    final reacted = connector
        .getMessages(chat)
        .firstWhere((m) => m.messageId == sent.messageId);
    expect(reacted.reactions, isNotEmpty);
    expect(reacted.replyTo, isNotNull);
  });
}
