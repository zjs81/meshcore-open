import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/heard_repeaters.dart';

final _keyA3 = 'A37F21${'0' * 58}';
final _keyA3b = 'A3C0DE${'1' * 58}';

void main() {
  final t0 = DateTime(2026, 12, 10, 12);

  /// Packets oldest first, as the radio pushes them.
  HeardRepeaters heard(List<(String, double, int)> packets) {
    final h = HeardRepeaters();
    for (final (id, snr, ago) in packets) {
      h.record(
        idHex: id,
        snr: snr,
        now: t0.subtract(Duration(seconds: ago)),
      );
    }
    return h;
  }

  test('counts, average and last SNR per ID, most packets first', () {
    final list = heard([
      ('A3', 4, 30),
      ('5E', -8, 20),
      ('A3', 7, 15),
      ('A3', -2, 10),
    ]).repeaters(now: t0);
    expect(list.map((r) => r.idHex), ['A3', '5E']);
    final a3 = list.first;
    expect(a3.packets, 3);
    expect(a3.averageSnr, 3);
    expect(a3.lastSnr, -2);
    expect(a3.lastHeard, t0.subtract(const Duration(seconds: 10)));
    expect(a3.keyHex, isNull);
  });

  test('a short ID joins the one wider ID that starts with it', () {
    final list = heard([
      ('A3', 1, 10),
      ('A37F', 3, 5),
      ('5E', 0, 5),
    ]).repeaters(now: t0);
    expect(list.map((r) => (r.idHex, r.packets)), [('A37F', 2), ('5E', 1)]);
    expect(list.first.averageSnr, 2);
    expect(list.first.lastSnr, 3);
  });

  test('a full key from an advert merges every width of its ID', () {
    final list = heard([
      ('A3', 1, 30),
      ('A37F', 2, 20),
      (_keyA3, 6, 10),
    ]).repeaters(now: t0);
    expect(list, hasLength(1));
    final r = list.single;
    expect(r.keyHex, _keyA3);
    // Shown by the widest path hash, not the whole key.
    expect(r.idHex, 'A37F');
    expect(r.packets, 3);
    expect(r.lastSnr, 6);
  });

  test('a key heard alone is shown as wide as the widest path hash', () {
    final h = heard([(_keyA3, 6, 10)]);
    final r = h.repeaters(now: t0).single;
    expect(r.idHex, 'A3');
    expect(r.keyHex, _keyA3);
    expect(h.repeaters(now: t0, keyIdBytes: 2).single.idHex, 'A37F');
    // A wider path hash widens the keys' IDs too.
    final list = heard([
      (_keyA3, 6, 10),
      (_keyA3b, 6, 10),
      ('5E1907', 1, 5),
    ]).repeaters(now: t0);
    expect(
      list.map((r) => r.idHex),
      unorderedEquals(['A37F21', 'A3C0DE', '5E1907']),
    );
  });

  test('a short ID two repeaters share stays on its own', () {
    final list = heard([
      ('A3', 1, 30),
      ('A37F', 2, 20),
      ('A3C0', 2, 20),
    ]).repeaters(now: t0);
    expect(list.map((r) => r.idHex), unorderedEquals(['A3', 'A37F', 'A3C0']));
    expect(list.where((r) => r.shared).single.idHex, 'A3');
    final keys = heard([
      ('A3', 1, 30),
      (_keyA3, 2, 20),
      (_keyA3b, 2, 20),
    ]).repeaters(now: t0);
    expect(keys, hasLength(3));
    expect(keys.where((r) => r.keyHex == null).single.idHex, 'A3');
    expect(keys.where((r) => r.keyHex != null).map((r) => r.idHex), [
      'A3',
      'A3',
    ]);
  });

  test('equal counts: the last heard first', () {
    final list = heard([
      ('A3', 0, 30),
      ('5E', 0, 20),
      ('A3', 0, 15),
      ('5E', 0, 10),
    ]).repeaters(now: t0);
    expect(list.map((r) => r.idHex), ['5E', 'A3']);
  });

  test('packets older than 30 minutes drop out', () {
    final h = heard([
      ('5E', 0, 40 * 60),
      ('A3', 1, 31 * 60),
      ('A3', 2, 29 * 60),
    ]);
    final list = h.repeaters(now: t0);
    expect(list.map((r) => (r.idHex, r.packets)), [('A3', 1)]);
    expect(h.repeaters(now: t0.add(const Duration(minutes: 2))), isEmpty);
    // Dated after now, left by a clock set back.
    expect(h.repeaters(now: t0.subtract(const Duration(hours: 1))), isEmpty);
  });

  test('packets left in the future by a clock set back are dropped', () {
    final h = HeardRepeaters();
    h.record(idHex: 'A3', snr: 0, now: t0);
    // The clock goes back an hour, then a packet comes in.
    h.record(idHex: '5E', snr: 0, now: t0.subtract(const Duration(hours: 1)));
    // An hour and a minute later, the packet at t0 isn't fresh again.
    expect(h.repeaters(now: t0.add(const Duration(minutes: 1))), isEmpty);
  });

  test('record says when an ID is new in the window', () {
    final h = HeardRepeaters();
    bool add(String id, int ago) => h.record(
      idHex: id,
      snr: 0,
      now: t0.subtract(Duration(minutes: ago)),
    );
    expect(add('A3', 40), isTrue);
    expect(add('A3', 0), isTrue);
    expect(add('A3', 0), isFalse);
    expect(add('5E', 0), isTrue);
  });

  test('another radio clears what was heard', () {
    final h = HeardRepeaters()..useRadio('r');
    h.record(idHex: 'A3', snr: 1, now: t0);
    h.useRadio('r');
    expect(h.repeaters(now: t0), hasLength(1));
    var notices = 0;
    h.addListener(() => notices++);
    h.useRadio('other');
    expect(h.repeaters(now: t0), isEmpty);
    expect(notices, 1);
  });

  test('listeners hear of packets at most every 5 seconds', () {
    final h = HeardRepeaters();
    var notices = 0;
    h.addListener(() => notices++);
    for (var s = 0; s <= 12; s++) {
      h.record(
        idHex: 'A3',
        snr: 0,
        now: t0.add(Duration(seconds: s)),
      );
    }
    // At 0, 5 and 10 seconds.
    expect(notices, 3);
  });
}
