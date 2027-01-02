import 'dart:typed_data';

import '../helpers/cayenne_lpp.dart';
import '../helpers/telemetry_values.dart';

/// One telemetry reply as the node sent it: its time and the Cayenne LPP
/// bytes. The bytes are kept rather than the parsed values, so a later
/// parser change applies to saved replies too.
class TelemetryReply {
  final DateTime time;
  final Uint8List lpp;

  TelemetryReply(this.time, this.lpp);

  late final List<Map<String, dynamic>> channels = CayenneLpp.parseByChannel(
    lpp,
  );

  /// The values of [channel], or an empty map.
  Map<String, dynamic> valuesOf(int channel) {
    for (final entry in channels) {
      if (entry['channel'] == channel) {
        final values = entry['values'];
        if (values is Map<String, dynamic>) return values;
      }
    }
    return const {};
  }

  Object? valueOf(TelemetryKey key) => valuesOf(key.channel)[key.key];

  /// Every reading of the reply, channel by channel, in the order sent.
  Iterable<TelemetryKey> get keys sync* {
    for (final entry in channels) {
      final channel = entry['channel'];
      final values = entry['values'];
      if (channel is! int || values is! Map<String, dynamic>) continue;
      for (final key in values.keys) {
        yield (channel: channel, key: key);
      }
    }
  }

  /// The first valid GPS fix in the reply.
  ({double latitude, double longitude})? get gpsFix =>
      telemetryGpsFix(channels);
}

/// The position in a GPS value: inside the world's bounds and not the 0,0
/// a node without GPS sends.
({double latitude, double longitude})? telemetryPosition(Object? value) {
  if (value is! Map) return null;
  final lat = value['latitude'];
  final lon = value['longitude'];
  if (lat is! num || lon is! num) return null;
  const epsilon = 1e-6;
  final valid =
      (lat.abs() > epsilon || lon.abs() > epsilon) &&
      lat >= -90 &&
      lat <= 90 &&
      lon >= -180 &&
      lon <= 180;
  return valid ? (latitude: lat.toDouble(), longitude: lon.toDouble()) : null;
}

/// Replies further apart than this belong to different visits, and a chart
/// does not join them with a line.
const Duration telemetryVisitGap = Duration(minutes: 10);

/// Indexes of [replies] that start a new visit (never 0).
Set<int> telemetryVisitStarts(List<TelemetryReply> replies) => {
  for (var i = 1; i < replies.length; i++)
    if (replies[i].time.difference(replies[i - 1].time) > telemetryVisitGap) i,
};

/// [key]'s value in each reply, in the unit shown, or null. Repeated types
/// are named by their place in the channel, so where a channel carries a
/// different number of readings of that type than in the newest reply with
/// [key] (a sensor that didn't answer), `temperature` may be another sensor:
/// the value is left out there rather than mixed into the line.
List<double?> telemetrySeries(
  List<TelemetryReply> replies,
  TelemetryKey key,
  TelemetryFormat format,
) {
  final base = telemetryBaseKey(key.key);
  int sameType(TelemetryReply r) => r
      .valuesOf(key.channel)
      .keys
      .where((k) => telemetryBaseKey(k) == base)
      .length;
  final newest = replies.lastWhere(
    (r) => r.valuesOf(key.channel).containsKey(key.key),
    orElse: () => replies.last,
  );
  final count = sameType(newest);
  return [
    for (final r in replies)
      sameType(r) == count
          ? format.chartNumber(
              key.key,
              r.valueOf(key),
              channelValues: r.valuesOf(key.channel),
            )
          : null,
  ];
}

/// Returns the first valid GPS fix in parsed Cayenne LPP telemetry, or null.
/// A second fix in a channel is under `gps_2` (see `CayenneLpp`).
({double latitude, double longitude})? telemetryGpsFix(
  List<Map<String, dynamic>> entries,
) {
  for (final entry in entries) {
    final values = entry['values'];
    if (values is! Map) continue;
    for (final MapEntry(:key, :value) in values.entries) {
      if (key is! String || telemetryBaseKey(key) != 'gps') continue;
      final fix = telemetryPosition(value);
      if (fix != null) return fix;
    }
  }
  return null;
}
