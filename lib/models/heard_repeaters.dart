import 'package:flutter/foundation.dart';

/// A repeater that passed packets on to the radio in the last 30 minutes,
/// merged from the IDs it was heard under (see [HeardRepeaters.repeaters]).
class HeardRepeater {
  const HeardRepeater({
    required this.idHex,
    required this.keyHex,
    required this.packets,
    required this.averageSnr,
    required this.lastSnr,
    required this.lastHeard,
    this.shared = false,
  });

  /// The widest path hash it was heard under (1 to 3 bytes, upper-case
  /// hex), or the start of [keyHex] when it was heard only by its advert
  /// or a scan answer (see [HeardRepeaters.repeaters]).
  final String idHex;

  /// Its full public key (upper-case hex), once its own advert or scan
  /// answer was heard.
  final String? keyHex;

  final int packets;
  final double averageSnr;
  final double lastSnr;
  final DateTime lastHeard;

  /// Kept on its own because several listed entries start with [idHex].
  final bool shared;
}

/// The time and SNR of each packet a repeater passed on to the radio, by
/// the ID it was heard under: the last path hash of a flood packet, or the
/// full key of a repeater's own advert heard with no path or its answer to
/// a nearby node scan. Keeps the last [window]; cleared when another radio
/// connects, kept while offline.
/// Listeners hear of new packets at most every 5 seconds.
class HeardRepeaters extends ChangeNotifier {
  static const window = Duration(minutes: 30);

  final Map<String, List<({DateTime at, double snr})>> _ids = {};
  String? _radioKey;
  DateTime? _notifiedAt;

  /// Forgets what was heard when [radioKey] is another radio.
  void useRadio(String radioKey) {
    if (radioKey == _radioKey) return;
    _radioKey = radioKey;
    _ids.clear();
    notifyListeners();
  }

  /// Adds one packet heard from [idHex], a path hash or a repeater's full
  /// key. True when [idHex] wasn't heard in the window yet.
  bool record({required String idHex, required double snr, DateTime? now}) {
    final at = now ?? DateTime.now();
    // Packets dated after [at] were left by a clock set back.
    for (final packets in _ids.values) {
      packets.removeWhere(
        (p) => p.at.isAfter(at) || at.difference(p.at) > window,
      );
    }
    _ids.removeWhere((_, packets) => packets.isEmpty);
    final isNew = !_ids.containsKey(idHex);
    (_ids[idHex] ??= []).add((at: at, snr: snr));
    final notifiedAt = _notifiedAt;
    if (notifiedAt == null ||
        at.difference(notifiedAt).abs() >= const Duration(seconds: 5)) {
      _notifiedAt = at;
      notifyListeners();
    }
    return isNew;
  }

  /// One entry per repeater, most packets first. IDs are taken longest
  /// first; a shorter one joins the one entry whose widest ID starts with
  /// it, and stays on its own when none or several do (two repeaters can
  /// share a short hash). A repeater heard only by its advert or a scan
  /// answer is shown by as much of its key as the widest path hash listed,
  /// or [keyIdBytes] when none is.
  List<HeardRepeater> repeaters({DateTime? now, int keyIdBytes = 1}) {
    final at = now ?? DateTime.now();
    final ids = <String, List<({DateTime at, double snr})>>{};
    for (final e in _ids.entries) {
      final packets = [
        for (final p in e.value)
          if (_inWindow(p.at, at)) p,
      ];
      if (packets.isNotEmpty) ids[e.key] = packets;
    }
    final groups = <_Group>[];
    String? widestPath;
    for (final id
        in ids.keys.toList()..sort((a, b) => b.length.compareTo(a.length))) {
      final matches = groups.where((g) => g.widest.startsWith(id)).toList();
      final group = matches.length == 1
          ? matches.single
          : _Group(id, shared: matches.length > 1);
      if (matches.length != 1) groups.add(group);
      if (_isKey(id)) {
        group.keyHex ??= id;
      } else {
        group.pathId ??= id;
        // Longest first: the first path hash is the widest.
        widestPath ??= id;
      }
      group.packets.addAll(ids[id]!);
    }
    final keyIdLength = widestPath?.length ?? keyIdBytes * 2;
    return [for (final g in groups) g.toRepeater(keyIdLength)]..sort(
      (a, b) => b.packets != a.packets
          ? b.packets.compareTo(a.packets)
          : b.lastHeard.compareTo(a.lastHeard),
    );
  }

  /// A full public key (32 bytes); path hashes are at most 4.
  static bool _isKey(String id) => id.length == 64;

  /// Also false for packets dated after [now], left by a clock set back.
  static bool _inWindow(DateTime at, DateTime now) =>
      !at.isAfter(now) && now.difference(at) <= window;
}

class _Group {
  _Group(this.widest, {this.shared = false});

  final String widest;
  final bool shared;
  String? keyHex;
  String? pathId;
  final List<({DateTime at, double snr})> packets = [];

  HeardRepeater toRepeater(int keyIdLength) {
    final last = packets.reduce((a, b) => b.at.isAfter(a.at) ? b : a);
    return HeardRepeater(
      idHex: pathId ?? keyHex!.substring(0, keyIdLength),
      keyHex: keyHex,
      packets: packets.length,
      averageSnr: packets.fold(0.0, (sum, p) => sum + p.snr) / packets.length,
      lastSnr: last.snr,
      lastHeard: last.at,
      shared: shared,
    );
  }
}
