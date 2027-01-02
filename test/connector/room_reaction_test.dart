import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition) async {
  final end = DateTime.now().add(const Duration(seconds: 20));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// A room hands on the reactions of everybody in it.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MeshCoreConnector connector;
  late Contact room;
  late Contact author;
  var timestamp = 1700000000;
  final stranger = Uint8List.fromList([0xAB, 0xCD, 0xEF, 0x01]);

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
    connector.reviewRadioFactoryForTest = () => ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      ackDelay: const Duration(milliseconds: 50),
      replyDelay: const Duration(hours: 1),
    );
    await connector.connectReview();
    await _waitFor(() => connector.channelMapConfirmed);
    await _waitFor(
      () =>
          connector.contacts.any((c) => c.type == advTypeRoom) &&
          connector.contacts.any((c) => c.type == advTypeChat),
    );
    room = connector.contacts.firstWhere((c) => c.type == advTypeRoom);
    author = connector.contacts.firstWhere((c) => c.type == advTypeChat);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    addTearDown(() async {
      await connector.disconnect();
      connector.dispose();
      retryService.dispose();
    });
  });

  void receive(Uint8List from, String text) {
    final writer = BufferWriter()
      ..writeByte(respCodeContactMsgRecvV3)
      ..writeBytes(Uint8List(3))
      ..writeBytes(Uint8List.fromList(room.publicKey.sublist(0, 6)))
      ..writeByte(0xFF)
      ..writeByte(txtTypeSigned)
      ..writeUInt32LE(timestamp++)
      ..writeBytes(Uint8List.fromList(from.sublist(0, 4)))
      ..writeString(text)
      ..writeByte(0);
    connector.handleFrameForTest(writer.toBytes());
  }

  String reactionTo(Message post, String emoji) =>
      ReactionHelper.encodeReaction(
        ReactionHelper.computeReactionHash(
          post.timestamp.millisecondsSinceEpoch ~/ 1000,
          author.name,
          post.text,
        ),
        ReactionHelper.emojiToIndex(emoji)!,
      );

  Message last() => connector.getMessages(room).last;

  test('the same emoji counts once per person', () {
    receive(author.publicKey, 'who is coming tonight?');
    final reaction = reactionTo(last(), '👍');

    receive(author.publicKey, reaction);
    receive(stranger, reaction);
    receive(stranger, reaction);

    expect(last().reactions['👍'], [author.name, '[ABCDEF01]']);
  });

  test('two people with the same name both count', () {
    final namesake = Uint8List.fromList(
      List.generate(32, (i) => i == 0 ? 0x77 : i),
    );
    connector.handleFrameForTest(
      ReviewFrames.contact(
        publicKey: namesake,
        type: advTypeChat,
        path: Uint8List(0),
        name: author.name,
        lastAdvertSecs: timestamp,
        latitudeE6: 0,
        longitudeE6: 0,
        lastModSecs: timestamp,
      ),
    );
    expect(
      connector.contacts.where((c) => c.name == author.name),
      hasLength(2),
    );
    receive(author.publicKey, 'see you at noon');
    final reaction = reactionTo(last(), '👍');

    receive(author.publicKey, reaction);
    receive(namesake, reaction);

    expect(last().reactions['👍'], [author.name, author.name]);
  });

  test('my own reaction does not hide the same one from others', () async {
    receive(author.publicKey, 'meet at the bridge');
    final reaction = reactionTo(last(), '👍');

    await connector.sendMessage(room, reaction);
    expect(last().reactions['👍'], hasLength(1));
    receive(author.publicKey, reaction);

    expect(last().reactions['👍'], hasLength(2));
    expect(last().reactions['👍'], contains(author.name));
  });
}
