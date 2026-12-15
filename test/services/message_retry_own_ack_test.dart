import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/services/message_retry_service.dart';

void main() {
  test(
    'isOwnAck knows the ACK of a sent message, waiting and delivered',
    () async {
      final service = MessageRetryService();
      final latest = <String, Message>{};
      int? sentAt;
      var sentAttempt = 0;
      service.initialize(
        RetryServiceConfig(
          sendMessage: (_, _, attempt, timestamp) async {
            sentAttempt = attempt;
            sentAt = timestamp;
          },
          addMessage: (_, m) => latest[m.messageId] = m,
          updateMessage: (m) => latest[m.messageId] = m,
          getSelfPublicKey: () => Uint8List(32),
        ),
      );
      addTearDown(service.dispose);

      final contact = Contact(
        publicKey: Uint8List.fromList(List<int>.generate(32, (i) => 0xAA + i)),
        name: 'Alice',
        type: 1,
        pathLength: -1,
        path: Uint8List(0),
        lastSeen: DateTime.now(),
      );
      await service.sendMessageWithRetry(contact: contact, text: 'hello');
      await pumpEventQueue();
      final ack = MessageRetryService.computeExpectedAckHash(
        sentAt!,
        sentAttempt,
        'hello',
        Uint8List(32),
      );

      expect(service.isOwnAck(ack), isFalse);
      expect(service.updateMessageFromSent(ack, 5000), isTrue);
      expect(service.isOwnAck(ack), isTrue);
      expect(service.isOwnAck(ack ^ 1), isFalse);

      service.handleAckReceived(ack, 800);
      await pumpEventQueue();
      expect(latest.values.single.status, MessageStatus.delivered);
      expect(service.isOwnAck(ack), isTrue);
    },
  );
}
