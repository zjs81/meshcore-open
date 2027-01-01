import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/services/message_retry_service.dart';

Contact _contact() => Contact(
  publicKey: Uint8List.fromList(List<int>.generate(32, (i) => 0xAA + i)),
  name: 'Test',
  type: 1,
  pathLength: -1,
  path: Uint8List(0),
  lastSeen: DateTime.now(),
);

void main() {
  late MessageRetryService service;
  late Map<String, Message> latest;
  late List<String> sentTexts;
  late bool failSends;
  Uint8List? selfKey;

  setUp(() {
    service = MessageRetryService();
    latest = {};
    sentTexts = [];
    failSends = false;
    selfKey = Uint8List(32);
    service.initialize(
      RetryServiceConfig(
        sendMessage: (_, text, _, _) async {
          if (failSends) throw StateError('Not connected');
          sentTexts.add(text);
        },
        addMessage: (_, m) => latest[m.messageId] = m,
        updateMessage: (m) => latest[m.messageId] = m,
        getSelfPublicKey: () => selfKey,
      ),
    );
  });

  tearDown(() => service.dispose());

  Message byText(String text) =>
      latest.values.firstWhere((m) => m.text == text);

  test('failed send fails the message and frees the contact slot', () async {
    failSends = true;
    final contact = _contact();
    await service.sendMessageWithRetry(contact: contact, text: 'a');
    await pumpEventQueue();
    expect(byText('a').status, MessageStatus.failed);

    failSends = false;
    await service.sendMessageWithRetry(contact: contact, text: 'b');
    await pumpEventQueue();
    expect(sentTexts, ['b']);
  });

  test('unknown self key fails instead of waiting forever', () async {
    selfKey = null;
    await service.sendMessageWithRetry(contact: _contact(), text: 'a');
    await pumpEventQueue();
    expect(byText('a').status, MessageStatus.failed);
    expect(sentTexts, isEmpty);
    expect(service.hasPendingMessages, isFalse);
  });

  test('failAllPending fails in-flight and queued messages', () async {
    final contact = _contact();
    await service.sendMessageWithRetry(contact: contact, text: 'a');
    await service.sendMessageWithRetry(contact: contact, text: 'b');
    await pumpEventQueue();
    expect(sentTexts, ['a']);

    service.failAllPending();
    await pumpEventQueue();

    expect(byText('a').status, MessageStatus.failed);
    expect(byText('b').status, MessageStatus.failed);
    expect(service.hasPendingMessages, isFalse);
    expect(sentTexts, ['a']);
  });

  group('disposal during in-flight async sends', () {
    testWidgets(
      'disposing while sendMessage is in flight does not arm a watchdog timer',
      (tester) async {
        final sendStarted = Completer<void>();
        final sendCompleter = Completer<void>();
        final retryService = MessageRetryService();
        retryService.initialize(
          RetryServiceConfig(
            sendMessage: (_, _, _, _) {
              sendStarted.complete();
              return sendCompleter.future;
            },
            addMessage: (_, _) {},
            updateMessage: (_) {},
            getSelfPublicKey: () => Uint8List(32),
          ),
        );

        await retryService.sendMessageWithRetry(
          contact: _contact(),
          text: 'hello',
        );
        await tester.pump();
        expect(sendStarted.isCompleted, isTrue);

        retryService.dispose();

        sendCompleter.complete();
        await tester.pump();

        expect(tester.takeException(), isNull);
        expect(retryService.hasPendingMessages, isFalse);
      },
    );

    testWidgets(
      'disposing before an in-flight sendMessage rejects does not notify or throw',
      (tester) async {
        final sendStarted = Completer<void>();
        final sendCompleter = Completer<void>();
        var updateCalls = 0;
        var notifications = 0;
        final retryService = MessageRetryService();
        retryService.addListener(() => notifications++);
        retryService.initialize(
          RetryServiceConfig(
            sendMessage: (_, _, _, _) {
              sendStarted.complete();
              return sendCompleter.future;
            },
            addMessage: (_, _) {},
            updateMessage: (_) => updateCalls++,
            getSelfPublicKey: () => Uint8List(32),
          ),
        );

        await retryService.sendMessageWithRetry(
          contact: _contact(),
          text: 'hello',
        );
        await tester.pump();
        expect(sendStarted.isCompleted, isTrue);

        retryService.dispose();

        sendCompleter.completeError(StateError('radio disconnected'));
        await tester.pump();

        expect(tester.takeException(), isNull);
        expect(updateCalls, 0);
        expect(notifications, 0);
      },
    );

    testWidgets(
      'disposing while path sync is in flight aborts before sending',
      (tester) async {
        final pathStarted = Completer<void>();
        final pathCompleter = Completer<void>();
        var sendCalls = 0;
        final retryService = MessageRetryService();
        retryService.initialize(
          RetryServiceConfig(
            sendMessage: (_, _, _, _) async {
              sendCalls++;
            },
            addMessage: (_, _) {},
            updateMessage: (_) {},
            clearContactPath: (_) {
              pathStarted.complete();
              return pathCompleter.future;
            },
            setContactPath: (_, _, _) async {},
            getSelfPublicKey: () => Uint8List(32),
          ),
        );

        await retryService.sendMessageWithRetry(
          contact: _contact(),
          text: 'hello',
        );
        await tester.pump();
        expect(pathStarted.isCompleted, isTrue);

        retryService.dispose();

        pathCompleter.complete();
        await tester.pump();

        expect(tester.takeException(), isNull);
        expect(sendCalls, 0);
        expect(retryService.hasPendingMessages, isFalse);
      },
    );
  });
}
