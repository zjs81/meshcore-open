import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';

/// A heard flood channel packet pushed as PUSH_CODE_LOG_RX_DATA: [id] makes
/// the payload, [hop] the one repeater it came through.
Uint8List _heard(int id, {int hop = 0xA3}) => Uint8List.fromList([
  pushCodeLogRxData,
  16,
  -90 & 0xFF,
  (payloadTypeGRPTXT << 2) | 1,
  1,
  hop,
  id & 0xFF,
  id >> 8,
  1,
  2,
]);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('numbers the copies of a packet as they are heard', () {
    final log = BleDebugLogService();
    log.logFrame(_heard(1), outgoing: false);
    log.logFrame(_heard(2), outgoing: false);
    log.logFrame(_heard(1, hop: 0xC4), outgoing: false);
    log.logFrame(_heard(1, hop: 0x19), outgoing: false);
    expect(log.rawLogRxEntries.map((e) => e.copy), [1, 1, 2, 3]);
  });

  test('counts copies no longer kept, until none of the packet is', () {
    final log = BleDebugLogService();
    log.logFrame(_heard(1), outgoing: false);
    for (var id = 2; id <= BleDebugLogService.maxEntries; id++) {
      log.logFrame(_heard(id), outgoing: false);
    }
    // The first copy is dropped as the second arrives.
    log.logFrame(_heard(1, hop: 0xC4), outgoing: false);
    final kept = log.rawLogRxEntries;
    expect(kept.length, BleDebugLogService.maxEntries);
    expect(kept.first.payload[3], 2);
    expect(kept.last.copy, 2);

    // Once no copy is kept, the packet counts from 1 again.
    for (var id = 1000; id < 1000 + BleDebugLogService.maxEntries; id++) {
      log.logFrame(_heard(id), outgoing: false);
    }
    log.logFrame(_heard(1, hop: 0x19), outgoing: false);
    expect(log.rawLogRxEntries.last.copy, 1);
  });

  test('a copy heard after the first was dropped still counts it', () {
    final log = BleDebugLogService();
    log.logFrame(_heard(1), outgoing: false);
    log.logFrame(_heard(2), outgoing: false);
    log.logFrame(_heard(1, hop: 0xC4), outgoing: false);
    for (var id = 3; id <= BleDebugLogService.maxEntries; id++) {
      log.logFrame(_heard(id), outgoing: false);
    }
    // The first copy is gone; the second is still kept.
    expect(log.rawLogRxEntries.first.payload[3], 2);
    expect(log.rawLogRxEntries[1].copy, 2);
    log.logFrame(_heard(1, hop: 0x19), outgoing: false);
    expect(log.rawLogRxEntries.last.copy, 3);
  });

  test('a new link counts copies from 1 and marks its packets', () {
    final log = BleDebugLogService();
    log.logFrame(_heard(1), outgoing: false);
    log.startLink();
    log.logFrame(_heard(1, hop: 0xC4), outgoing: false);
    expect(log.rawLogRxEntries.map((e) => (e.link, e.copy)), [(0, 1), (1, 1)]);
    expect(log.link, 1);
  });

  test('clear starts the count again', () {
    final log = BleDebugLogService();
    log.logFrame(_heard(1), outgoing: false);
    log.clear();
    log.logFrame(_heard(1, hop: 0xC4), outgoing: false);
    expect(log.rawLogRxEntries.single.copy, 1);
  });

  testWidgets(
    'disposing with a queued post-frame notification does not throw',
    (tester) async {
      final log = BleDebugLogService();
      var notifications = 0;
      log.addListener(() => notifications++);

      await tester.pumpWidget(
        Builder(
          builder: (context) {
            // During build (persistentCallbacks), _notifyListenersSafely queues
            // a post-frame callback rather than notifying synchronously.
            log.logFrame(_heard(1), outgoing: false);
            log.dispose();
            return const SizedBox.shrink();
          },
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(notifications, 0);

      // Subsequent calls after dispose remain safe no-ops for notifications.
      log.logFrame(_heard(2), outgoing: false);
      log.startLink();
      log.clear();
      expect(notifications, 0);
    },
  );
}
