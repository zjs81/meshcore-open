import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:meshcore_open/models/message.dart';

void main() {
  group('PartStatus + Message.partStatuses', () {
    test('defaults to null for single-part messages', () {
      final msg = Message.outgoing(Uint8List(32), 'hi');
      expect(msg.partCount, 1);
      expect(msg.partStatuses, isNull);
    });

    test('copyWith can set and update partStatuses', () {
      final base = Message.outgoing(Uint8List(32), 'long message')
          .copyWith(partCount: 3, partStatuses: List.filled(3, PartStatus.pending));
      expect(base.partStatuses, hasLength(3));
      expect(base.partStatuses, everyElement(PartStatus.pending));

      final updated = base.copyWith(
        partStatuses: [PartStatus.sent, PartStatus.sent, PartStatus.rerequested],
      );
      expect(updated.partStatuses![0], PartStatus.sent);
      expect(updated.partStatuses![2], PartStatus.rerequested);
      // copyWith leaves other fields intact.
      expect(updated.partCount, 3);
      expect(updated.text, 'long message');
    });

    test('partStatuses round-trips through index serialization', () {
      final statuses = [PartStatus.sent, PartStatus.failed, PartStatus.rerequested];
      final indices = statuses.map((s) => s.index).toList();
      final restored = indices.map((i) => PartStatus.values[i]).toList();
      expect(restored, statuses);
    });
  });
}
