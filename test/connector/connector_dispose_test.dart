import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/path_selection.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _SwallowingRadio extends ReviewRadio {
  _SwallowingRadio()
    : super(
        scheduledMessageInterval: const Duration(hours: 1),
        ackDelay: const Duration(milliseconds: 50),
        replyDelay: const Duration(hours: 1),
      );

  final Set<int> swallowCodes = {};
  final List<int> sentCodes = [];

  @override
  void handle(Uint8List frame) {
    if (frame.isNotEmpty) {
      sentCodes.add(frame[0]);
      if (swallowCodes.contains(frame[0])) return;
    }
    super.handle(frame);
  }
}

Future<({MeshCoreConnector connector, _SwallowingRadio radio})>
_connectReviewInFakeTime(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  PrefsManager.reset();
  await PrefsManager.initialize();

  final radio = _SwallowingRadio();
  final connector = MeshCoreConnector()
    ..reviewRadioFactoryForTest = () => radio;

  var connected = false;
  unawaited(connector.connectReview().then((_) => connected = true));
  for (var i = 0; i < 100 && !connected; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  expect(connected, isTrue, reason: 'review connect should complete');

  for (
    var i = 0;
    i < 100 &&
        (!connector.channelMapConfirmed ||
            !connector.hasLoadedContacts ||
            !connector.hasLoadedChannels ||
            connector.isSyncingQueuedMessages);
    i++
  ) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  // Let initial coalesced persistence writes flush cleanly.
  await tester.pump(const Duration(seconds: 2));

  expect(connector.isConnected, isTrue);
  expect(connector.channelMapConfirmed, isTrue);
  expect(connector.hasLoadedContacts, isTrue);
  expect(connector.hasLoadedChannels, isTrue);

  return (connector: connector, radio: radio);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'dispose cancels self-info retry timer while awaiting self-info',
    (tester) async {
      final (:connector, :radio) = await _connectReviewInFakeTime(tester);

      radio.swallowCodes.add(cmdAppStart);
      radio.sentCodes.clear();

      unawaited(connector.refreshDeviceInfo());
      await tester.pump(const Duration(milliseconds: 100));
      expect(radio.sentCodes, contains(cmdAppStart));

      radio.sentCodes.clear();
      connector.dispose();

      // Advance past multiple 3.5s periodic self-info retry intervals.
      await tester.pump(const Duration(seconds: 30));
      expect(radio.sentCodes, isEmpty);
    },
  );

  testWidgets('dispose cancels contact sync watchdog during active sync', (
    tester,
  ) async {
    final (:connector, :radio) = await _connectReviewInFakeTime(tester);

    radio.swallowCodes.add(cmdGetContacts);
    radio.sentCodes.clear();

    unawaited(connector.getContacts());
    await tester.pump(const Duration(milliseconds: 100));
    expect(connector.isLoadingContacts, isTrue);
    expect(radio.sentCodes, contains(cmdGetContacts));

    radio.sentCodes.clear();
    connector.dispose();

    // Advance past the 20s contact sync stall watchdog.
    await tester.pump(const Duration(seconds: 30));
    expect(connector.isLoadingContacts, isTrue);
    expect(radio.sentCodes, isEmpty);
  });

  testWidgets('dispose cancels queue sync timeout during active queue sync', (
    tester,
  ) async {
    final (:connector, :radio) = await _connectReviewInFakeTime(tester);

    radio.swallowCodes.add(cmdSyncNextMessage);
    radio.sentCodes.clear();

    unawaited(connector.syncQueuedMessages(force: true));
    await tester.pump(const Duration(milliseconds: 100));
    expect(connector.isSyncingQueuedMessages, isTrue);
    expect(radio.sentCodes, contains(cmdSyncNextMessage));

    radio.sentCodes.clear();
    connector.dispose();

    // Advance past the 5s queue sync timeout and retries.
    await tester.pump(const Duration(seconds: 30));
    expect(radio.sentCodes, isEmpty);
  });

  testWidgets(
    'dispose cancels channel sync timeout and completes pending channel sync',
    (tester) async {
      final (:connector, :radio) = await _connectReviewInFakeTime(tester);

      radio.swallowCodes.add(cmdGetChannel);
      radio.sentCodes.clear();

      var primaryDone = false;
      var queuedForcedDone = false;
      Object? primaryError;
      Object? queuedError;

      unawaited(
        connector
            .getChannels(force: true)
            .then(
              (_) => primaryDone = true,
              onError: (Object e) => primaryError = e,
            ),
      );
      unawaited(
        connector
            .getChannels(force: true)
            .then(
              (_) => queuedForcedDone = true,
              onError: (Object e) => queuedError = e,
            ),
      );

      await tester.pump(const Duration(milliseconds: 100));
      expect(primaryDone, isFalse);
      expect(queuedForcedDone, isFalse);
      expect(radio.sentCodes, contains(cmdGetChannel));

      radio.sentCodes.clear();
      connector.dispose();

      // Pending channel sync completer and queued waiter both resolve without
      // throwing and without starting a fresh channel sync post-dispose.
      await tester.pump();
      expect(primaryDone, isTrue);
      expect(queuedForcedDone, isTrue);
      expect(primaryError, isNull);
      expect(queuedError, isNull);
      expect(radio.sentCodes, isEmpty);

      // Advance past the 2s channel sync timeout and retries.
      await tester.pump(const Duration(seconds: 30));
      expect(radio.sentCodes, isEmpty);
    },
  );

  testWidgets('dispose cancels pending repeater ACK timeout', (tester) async {
    final (:connector, :radio) = await _connectReviewInFakeTime(tester);

    final contact = connector.contacts.first;
    final selfKey = connector.selfPublicKey!;
    const text = 'status';
    const timestamp = 1700000000;

    connector.trackRepeaterAck(
      contact: contact,
      selection: const PathSelection(
        pathBytes: [],
        hopCount: -1,
        useFlood: true,
      ),
      text: text,
      timestampSeconds: timestamp,
    );

    final ackHash = MessageRetryService.computeExpectedAckHash(
      timestamp,
      0,
      text,
      selfKey,
    );
    final sentFrame = BufferWriter()
      ..writeByte(respCodeSent)
      ..writeByte(1)
      ..writeUInt32LE(ackHash)
      ..writeUInt32LE(5000);
    connector.handleFrameForTest(sentFrame.toBytes());

    // Dispose before the 5s ACK timeout elapses; testWidgets fails if the
    // timer was not cancelled.
    connector.dispose();
    await tester.pump();
  });

  testWidgets(
    'dispose with all sync, retry, poll, and notify timers active leaves zero pending timers',
    (tester) async {
      final (:connector, :radio) = await _connectReviewInFakeTime(tester);

      // Start GPS poll timer alongside battery + radio stats poll timers.
      await connector.setCustomVar('gps:1');
      await tester.pump(const Duration(milliseconds: 50));

      radio.swallowCodes.addAll({
        cmdAppStart,
        cmdGetContacts,
        cmdSyncNextMessage,
        cmdGetChannel,
      });
      radio.sentCodes.clear();

      // Arm queue sync first (before channel/contact sync block it), then
      // channel sync, contact sync, self-info retry, and debounced notify.
      unawaited(connector.syncQueuedMessages(force: true));
      await tester.pump(const Duration(milliseconds: 50));

      var channelSyncCompleted = false;
      unawaited(
        connector
            .getChannels(force: true)
            .then((_) => channelSyncCompleted = true),
      );
      await tester.pump(const Duration(milliseconds: 50));

      unawaited(connector.getContacts());
      await tester.pump(const Duration(milliseconds: 50));

      unawaited(connector.refreshDeviceInfo());
      await tester.pump(const Duration(milliseconds: 50));

      connector.markNotifyDirty();

      radio.sentCodes.clear();
      connector.dispose();

      // End without advancing past any timeout so testWidgets' pending-timer
      // assertion strictly verifies every active timer was cancelled.
      await tester.pump();
      expect(channelSyncCompleted, isTrue);
      expect(radio.sentCodes, isEmpty);
    },
  );
}
