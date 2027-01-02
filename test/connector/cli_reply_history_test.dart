import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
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

/// A CLI text message, which repeaters and rooms answer commands with.
Uint8List _cliReply(Contact from, String text) =>
    (BufferWriter()
          ..writeByte(respCodeContactMsgRecvV3)
          ..writeBytes(Uint8List(3))
          ..writeBytes(Uint8List.fromList(from.publicKey.sublist(0, 6)))
          ..writeByte(0xFF)
          ..writeByte(txtTypeCliData)
          ..writeUInt32LE(DateTime.now().millisecondsSinceEpoch ~/ 1000)
          ..writeString(text)
          ..writeByte(0))
        .toBytes();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('replies to repeater commands are not saved as messages', () async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    final connector = MeshCoreConnector();
    final retryService = MessageRetryService();
    connector.initialize(
      retryService: retryService,
      pathHistoryService: PathHistoryService(StorageService()),
    );
    connector.reviewRadioFactoryForTest = () => ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      replyDelay: const Duration(hours: 1),
    );
    await connector.connectReview();
    await _waitFor(
      () => {
        for (final c in connector.contacts) c.type,
      }.containsAll([advTypeChat, advTypeRepeater, advTypeRoom]),
    );
    addTearDown(() async {
      await connector.disconnect();
      connector.dispose();
      retryService.dispose();
    });

    final store = MessageStore()
      ..setPublicKeyHex = ReviewRadio.selfPublicKeyHex;
    for (final (type, kept) in [
      (advTypeRepeater, false),
      (advTypeRoom, false),
      // Somebody sent us a command: that is shown in their chat.
      (advTypeChat, true),
    ]) {
      final contact = connector.contacts.firstWhere((c) => c.type == type);
      connector.handleFrameForTest(_cliReply(contact, 'password now: example'));
      await connector.flushPendingWrites();
      bool isReply(Message m) => m.text == 'password now: example';
      expect(connector.getMessages(contact).any(isReply), kept);
      expect(
        (await store.loadMessages(contact.publicKeyHex)).any(isReply),
        kept,
      );
    }
  });
}
