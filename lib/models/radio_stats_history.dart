import 'companion_radio_stats.dart';

/// What the radio reported and heard in one 30 s slot.
class RadioStatsSlot {
  RadioStatsSlot(this.index);

  /// Slot number since the epoch ([RadioStatsHistory.slotLength] each).
  final int index;

  /// Last noise floor reported in the slot; null when no stats reply came
  /// (or only 0, which means not measured yet).
  int? noiseFloorDbm;

  int packets = 0;
  int txSecs = 0;
  int rxSecs = 0;

  /// Time between the replies [txSecs] and [rxSecs] were counted over, in
  /// milliseconds (replies come about 1 s apart while the page is on
  /// screen).
  int airMs = 0;
}

/// The last 30 minutes of radio stats replies and heard packets, in
/// 30 s slots, plus every noise floor reading and packet RSSI of the last
/// 3 minutes, for the Radio Stats charts. Fed from replies and pushes the
/// app already gets; cleared when another radio connects.
class RadioStatsHistory {
  static const slotLength = Duration(seconds: 30);
  static const slotCount = 60;

  /// How far back [recentNoise] and [recentRssi] go.
  static const recentSpan = Duration(minutes: 3);

  /// Longer gaps between replies don't count towards airtime, since the
  /// radio's totals moved while the app wasn't asking.
  static const _maxReplyGap = Duration(seconds: 90);

  final Map<int, RadioStatsSlot> _slots = {};

  /// Noise floor readings, oldest first.
  final List<({DateTime at, int dbm})> recentNoise = [];

  /// The RSSI of each packet heard, oldest first.
  final List<({DateTime at, int dbm})> recentRssi = [];

  /// When the last packet was heard; null before the first.
  DateTime? lastPacketAt;
  String? _radioKey;
  CompanionRadioStats? _lastStats;
  DateTime? _lastStatsAt;

  static int slotIndex(DateTime time) =>
      time.millisecondsSinceEpoch ~/ slotLength.inMilliseconds;

  /// Forgets everything when [radioKey] is another radio.
  void useRadio(String radioKey) {
    if (radioKey == _radioKey) return;
    _radioKey = radioKey;
    _slots.clear();
    recentNoise.clear();
    recentRssi.clear();
    _lastStats = null;
    _lastStatsAt = null;
    lastPacketAt = null;
  }

  void recordStats(CompanionRadioStats stats, {DateTime? now}) {
    final at = now ?? DateTime.now();
    final lastAt = _lastStatsAt;
    // The phone clock went back: slots dated later would count twice, and
    // a packet dated later would read as just heard.
    if (lastAt != null && at.isBefore(lastAt)) {
      final index = slotIndex(at);
      _slots.removeWhere((i, _) => i > index);
    }
    if (lastPacketAt?.isAfter(at) ?? false) lastPacketAt = null;
    final slot = _slotFor(at);
    if (stats.measuredNoiseFloorDbm case final noise?) {
      slot.noiseFloorDbm = noise;
      _addRecent(recentNoise, at, noise);
    }
    final last = _lastStats;
    final gap = switch (_lastStatsAt) {
      final lastAt? => at.difference(lastAt),
      null => null,
    };
    if (last != null && gap != null && !gap.isNegative && gap <= _maxReplyGap) {
      final tx = stats.txAirSecs - last.txAirSecs;
      final rx = stats.rxAirSecs - last.rxAirSecs;
      // Totals go back to 0 when the radio restarts.
      if (tx >= 0 && rx >= 0) {
        slot.txSecs += tx;
        slot.rxSecs += rx;
        slot.airMs += gap.inMilliseconds;
      }
    }
    _lastStats = stats;
    _lastStatsAt = at;
  }

  void recordPacket({required int rssi, DateTime? now}) {
    final at = now ?? DateTime.now();
    _slotFor(at).packets++;
    // 0 or more is no reading (SX127x radios give about 99 before a packet).
    if (rssi < 0) _addRecent(recentRssi, at, rssi);
    lastPacketAt = at;
  }

  /// The [slotCount] slots up to [now], oldest first; null where nothing
  /// was recorded.
  List<RadioStatsSlot?> window([DateTime? now]) {
    final last = slotIndex(now ?? DateTime.now());
    return [for (var i = last - slotCount + 1; i <= last; i++) _slots[i]];
  }

  static void _addRecent(
    List<({DateTime at, int dbm})> list,
    DateTime at,
    int dbm,
  ) {
    list
      // Also readings dated after [at], left by a clock set back.
      ..removeWhere((r) => r.at.isAfter(at) || at.difference(r.at) > recentSpan)
      ..add((at: at, dbm: dbm));
  }

  RadioStatsSlot _slotFor(DateTime at) {
    final index = slotIndex(at);
    _slots.removeWhere((i, _) => i <= index - slotCount);
    return _slots.putIfAbsent(index, () => RadioStatsSlot(index));
  }
}
