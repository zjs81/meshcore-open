import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:meshcore_open/utils/message_split.dart';

void main() {
  group('splitMessageForMeshCore', () {
    test('short message is a single part with no suffix', () {
      final r = splitMessageForMeshCore('hello world');
      expect(r.parts.length, 1);
      expect(r.parts.first, 'hello world');
      expect(parsePartSuffix(r.parts.first), isNull);
    });

    test('long message splits with [x/y #hh] suffixes', () {
      final long = List.generate(200, (i) => 'a').join();
      final r = splitMessageForMeshCore(long);
      expect(r.parts.length, greaterThan(1));
      // Every part ends with a valid suffix sharing the same msgId.
      final ids = <String>{};
      for (var i = 0; i < r.parts.length; i++) {
        final p = parsePartSuffix(r.parts[i]);
        expect(p, isNotNull);
        expect(p!.index, i + 1);
        expect(p.total, r.parts.length);
        ids.add(p.msgId);
      }
      expect(ids.length, 1);
      expect(ids.first.length, 2);
    });

    test('parts respect the byte limit', () {
      // Build a 400-char ASCII message; each part must be <= limit bytes.
      final long = 'b' * 400;
      final r = splitMessageForMeshCore(long, limit: 156);
      for (final p in r.parts) {
        expect(utf8.encode(p).length, lessThanOrEqualTo(156));
      }
    });

    test('uses a provided msgId', () {
      final r = splitMessageForMeshCore('x' * 400, msgId: 'ab');
      expect(r.msgId, 'ab');
      for (final p in r.parts) {
        expect(parsePartSuffix(p)!.msgId, 'ab');
      }
    });

    test('reassembling parts recovers the original words', () {
      final original = 'The quick brown fox jumps over the lazy dog. ' * 8;
      final r = splitMessageForMeshCore(original);
      final reassembled = r.parts.map(stripPartSuffix).join('\n\n');
      // The splitter breaks on word boundaries, so re-joining with '\n\n'
      // (as the app does) should preserve all words in order once whitespace
      // is normalized.
      String norm(String s) =>
          s.replaceAll('\n\n', ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
      expect(norm(reassembled), norm(original));
    });
  });

  group('control / parse helpers', () {
    test('parsePartSuffix rejects plain text', () {
      expect(parsePartSuffix('just chatting'), isNull);
    });
    test('parsePartSuffix accepts [1/3 #a1]', () {
      final p = parsePartSuffix('hi there [1/3 #a1]');
      expect(p, isNotNull);
      expect(p!.index, 1);
      expect(p.total, 3);
      expect(p.msgId, 'a1');
    });
    test('isMultipartControl detects MR', () {
      expect(isMultipartControl('MR:a1:2'), isTrue);
      expect(isMultipartControl('hey MR:a1:2'), isFalse);
      expect(isMultipartControl('normal message'), isFalse);
      expect(isMultipartControl('MR:a1'), isFalse);
    });
    test('crafted suffixes are rejected', () {
      // Huge totals and out-of-range indices must not be accepted — a peer
      // controls the suffix and could otherwise exhaust memory.
      expect(parsePartSuffix('x [1/100000000 #ab]'), isNull);
      expect(parsePartSuffix('x [5/3 #ab]'), isNull);
      expect(parsePartSuffix('x [0/3 #ab]'), isNull);
      expect(parsePartSuffix('x [2/2 #ab]'), isNotNull);
    });

    test('buildPartRequest formats correctly', () {
      expect(buildPartRequest('a1', 2), 'MR:a1:2');
    });
    test('generateMessageId is 2 lowercase hex chars', () {
      final id = generateMessageId();
      expect(id.length, 2);
      expect(int.tryParse(id, radix: 16), isNotNull);
    });
  });
}
