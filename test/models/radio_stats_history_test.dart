import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/companion_radio_stats.dart';
import 'package:meshcore_open/models/radio_stats_history.dart';

CompanionRadioStats _stats({int noise = -112, int tx = 0, int rx = 0}) =>
    CompanionRadioStats(
      noiseFloorDbm: noise,
      lastRssiDbm: -90,
      lastSnrDb: 5,
      txAirSecs: tx,
      rxAirSecs: rx,
      receivedAt: DateTime(2026),
    );

void main() {
  final t0 = DateTime.utc(2026, 12, 10, 12, 0, 0);

  test('packets go into their 30 s slot, with each RSSI kept', () {
    final h = RadioStatsHistory();
    for (final rssi in [-100, -90, -95]) {
      h.recordPacket(rssi: rssi, now: t0.add(const Duration(seconds: 5)));
    }
    h.recordPacket(rssi: -80, now: t0.add(const Duration(seconds: 40)));

    final w = h.window(t0.add(const Duration(seconds: 40)));
    expect(w, hasLength(RadioStatsHistory.slotCount));
    expect(w[w.length - 2]!.packets, 3);
    expect(w.last!.packets, 1);
    expect(h.recentRssi.map((r) => r.dbm), [-100, -90, -95, -80]);
    expect(w.first, isNull);
  });

  test('a packet with an RSSI of 0 or more counts but has no RSSI point', () {
    final h = RadioStatsHistory();
    // 99 is what SX127x radios give before a reading.
    for (final rssi in [0, 99, -1]) {
      h.recordPacket(rssi: rssi, now: t0);
    }
    expect(h.window(t0).last!.packets, 3);
    expect(h.recentRssi.map((r) => r.dbm), [-1]);
    expect(h.lastPacketAt, t0);
  });

  test('airtime is the change between replies, skipping gaps and restarts', () {
    final h = RadioStatsHistory()
      ..recordStats(_stats(tx: 10, rx: 100), now: t0)
      ..recordStats(
        _stats(tx: 12, rx: 105),
        now: t0.add(const Duration(seconds: 30)),
      )
      // Two minutes without a reply: not counted.
      ..recordStats(
        _stats(tx: 40, rx: 200),
        now: t0.add(const Duration(seconds: 150)),
      )
      // Radio restarted: totals went back down.
      ..recordStats(
        _stats(tx: 1, rx: 2),
        now: t0.add(const Duration(seconds: 180)),
      );
    final w = h.window(t0.add(const Duration(seconds: 180)));
    final slots = w.whereType<RadioStatsSlot>().toList();
    expect(slots.map((s) => s.txSecs), [0, 2, 0, 0]);
    expect(slots.map((s) => s.rxSecs), [0, 5, 0, 0]);
    // Only the time between counted replies, for the Time on Air average.
    expect(slots.map((s) => s.airMs), [0, 30000, 0, 0]);
  });

  test('replies about 1 s apart count their time to the millisecond', () {
    final h = RadioStatsHistory();
    var at = t0;
    for (final gap in [0, 999, 1001, 998, 1002]) {
      at = at.add(Duration(milliseconds: gap));
      h.recordStats(_stats(), now: at);
    }
    // The phone clock going back adds no time.
    h.recordStats(_stats(), now: at.subtract(const Duration(seconds: 1)));
    expect(h.window(t0).last!.airMs, 4000);
  });

  test('a noise floor of 0 is not kept', () {
    final h = RadioStatsHistory()..recordStats(_stats(noise: 0), now: t0);
    expect(h.window(t0).last!.noiseFloorDbm, isNull);
    h.recordStats(_stats(noise: -110), now: t0);
    expect(h.window(t0).last!.noiseFloorDbm, -110);
  });

  test('noise and RSSI readings older than 3 minutes drop out', () {
    final h = RadioStatsHistory();
    for (final (s, noise) in [(0, -110), (30, 0), (60, -111), (181, -112)]) {
      final at = t0.add(Duration(seconds: s));
      h
        ..recordStats(_stats(noise: noise), now: at)
        ..recordPacket(rssi: -90 - s, now: at);
    }
    // The 0 s ones are 181 s older than the last, the 30 s ones 151 s; a
    // noise floor of 0 is never kept.
    expect(h.recentNoise.map((r) => r.dbm), [-111, -112]);
    expect(h.recentRssi.map((r) => r.dbm), [-120, -150, -271]);
    h
      ..useRadio('b')
      ..recordStats(_stats(), now: t0);
    expect(h.recentNoise.map((r) => r.dbm), [-112]);
    expect(h.recentRssi, isEmpty);
  });

  test('readings dated later, left by a clock set back, drop out', () {
    final h = RadioStatsHistory()
      ..recordStats(
        _stats(noise: -110),
        now: t0.add(const Duration(minutes: 1)),
      )
      ..recordStats(_stats(noise: -111), now: t0);
    expect(h.recentNoise.map((r) => r.dbm), [-111]);
  });

  test('slots older than 30 minutes drop out', () {
    final h = RadioStatsHistory()
      ..recordStats(_stats(), now: t0)
      ..recordStats(_stats(), now: t0.add(const Duration(minutes: 30)));
    final w = h.window(t0.add(const Duration(minutes: 30)));
    expect(w.whereType<RadioStatsSlot>(), hasLength(1));
  });

  test('the same radio keeps its history, another one clears it all', () {
    final at = t0.add(const Duration(seconds: 5));
    final h = RadioStatsHistory()
      ..useRadio('a')
      ..recordStats(_stats(), now: at)
      ..recordPacket(rssi: -90, now: at)
      ..useRadio('a');
    expect(h.window(at).nonNulls, hasLength(1));
    expect(h.recentNoise, hasLength(1));
    expect(h.recentRssi, hasLength(1));
    expect(h.lastPacketAt, at);

    h.useRadio('b');
    expect(h.window(at).nonNulls, isEmpty);
    expect(h.recentNoise, isEmpty);
    expect(h.recentRssi, isEmpty);
    expect(h.lastPacketAt, isNull);
  });

  test('a stats reply dated earlier drops the slots after it', () {
    final later = t0.add(const Duration(minutes: 5));
    final h = RadioStatsHistory()
      ..recordStats(_stats(), now: later)
      ..recordPacket(rssi: -90, now: later)
      // The phone clock went back 5 minutes.
      ..recordStats(_stats(), now: t0);
    expect(h.window(later).last, isNull);
    expect(h.window(t0).last, isNotNull);
    // Its packet would read as just heard until the clock caught up.
    expect(h.lastPacketAt, isNull);
  });
}
