import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/cayenne_lpp.dart';
import 'package:meshcore_open/helpers/telemetry_values.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/models/telemetry_reply.dart';
import 'package:meshcore_open/storage/history_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/telemetry_history_store.dart';
import 'package:meshcore_open/widgets/telemetry_chart.dart';
import 'package:shared_preferences/shared_preferences.dart';

// LPP: [channel][type][data]. Voltage 116 (0.01 V), temperature 103
// (0.1 °C), luminosity 101, humidity 104 (0.5 %).
List<int> _voltage(int channel, int centivolts) => [
  channel,
  116,
  centivolts >> 8,
  centivolts & 0xff,
];
List<int> _temperature(int channel, int decidegrees) => [
  channel,
  103,
  (decidegrees >> 8) & 0xff,
  decidegrees & 0xff,
];
List<int> _luminosity(int channel, int value) => [
  channel,
  101,
  value >> 8,
  value & 0xff,
];

final _format = TelemetryFormat(
  l10n: AppLocalizationsEn(),
  imperial: false,
  batteryChemistry: 'nmc',
);

String _label(Uint8List lpp, int channel, String key) {
  final reply = TelemetryReply(DateTime(2026), lpp);
  return _format.label(channel, key, reply.valuesOf(channel));
}

void main() {
  test('a type that repeats in a channel keeps both values', () {
    // As on a T1000-E: two temperatures and the light sensor, all on
    // channel 1.
    final parsed = CayenneLpp.parseByChannel(
      Uint8List.fromList([
        ..._voltage(1, 398),
        ..._temperature(1, 245),
        ..._luminosity(1, 40),
        ..._temperature(1, 314),
      ]),
    );
    final values = parsed.single['values'] as Map<String, dynamic>;
    expect(values['temperature'], 24.5);
    expect(values['temperature_2'], 31.4);
    expect(values['voltage'], 3.98);
  });

  test('MCU Temperature only when channel 1 holds nothing else', () {
    final mcuOnly = Uint8List.fromList([
      ..._voltage(1, 398),
      ..._temperature(1, 314),
    ]);
    expect(_label(mcuOnly, 1, 'temperature'), 'MCU Temperature');
    expect(_label(mcuOnly, 1, 'voltage'), 'Battery');

    // A board sensor beside it (T1000-E light): plain labels, numbered.
    final board = Uint8List.fromList([
      ..._voltage(1, 398),
      ..._temperature(1, 245),
      ..._luminosity(1, 40),
      ..._temperature(1, 314),
    ]);
    expect(_label(board, 1, 'temperature'), 'Temperature');
    expect(_label(board, 1, 'temperature_2'), 'Temperature 2');

    // An external sensor on channel 2 is never the MCU.
    final external = Uint8List.fromList([
      ..._voltage(1, 398),
      ..._temperature(2, 186),
    ]);
    expect(_label(external, 2, 'temperature'), 'Temperature');
  });

  test('a GPS beside it keeps MCU Temperature; a third repeat is numbered', () {
    final withGps = Uint8List.fromList([
      ..._voltage(1, 398),
      ..._temperature(1, 314),
      1, 136, 7, 36, 44, 1, 65, 81, 0, 0, 100, //
    ]);
    expect(_label(withGps, 1, 'temperature'), 'MCU Temperature');

    final three = Uint8List.fromList([
      for (final tenths in [180, 190, 200]) ..._temperature(2, tenths),
    ]);
    expect(_label(three, 2, 'temperature_2'), 'Temperature 2');
    expect(_label(three, 2, 'temperature_3'), 'Temperature 3');
  });

  test('imperial units convert the text and the chart value', () {
    final imperial = TelemetryFormat(
      l10n: AppLocalizationsEn(),
      imperial: true,
      batteryChemistry: 'nmc',
    );
    expect(imperial.value(2, 'temperature', 20.0), '68.0°F');
    expect(imperial.chartNumber('temperature_2', 20.0), 68.0);
    expect(imperial.value(2, 'altitude', 100.0), '328.1 ft');
    expect(_format.value(2, 'temperature', 20.0), '20.0°C');
  });

  test('two temperatures in a channel stay two lines', () {
    final replies = [
      for (final (first, second) in [(245, 314), (246, 315), (247, 316)])
        TelemetryReply(
          DateTime(2026),
          Uint8List.fromList([
            ..._temperature(1, first),
            ..._luminosity(1, 40),
            ..._temperature(1, second),
          ]),
        ),
    ];
    expect(replies.first.keys, [
      (channel: 1, key: 'temperature'),
      (channel: 1, key: 'luminosity'),
      (channel: 1, key: 'temperature_2'),
    ]);
    List<double?> line(String key) => [
      for (final r in replies)
        _format.chartNumber(key, r.valueOf((channel: 1, key: key))),
    ];
    expect(line('temperature'), [24.5, 24.6, 24.7]);
    expect(line('temperature_2'), [31.4, 31.5, 31.6]);
  });

  test('a reply missing one of two temperatures adds to neither line', () {
    final replies = [
      for (final lpp in [
        [..._temperature(1, 245), ..._temperature(1, 314)],
        [..._temperature(1, 246), ..._temperature(1, 315)],
        // The first sensor didn't answer: its neighbour is now "temperature".
        _temperature(1, 316),
        [..._temperature(1, 247), ..._temperature(1, 317)],
      ])
        TelemetryReply(DateTime(2026), Uint8List.fromList(lpp)),
    ];
    expect(
      telemetrySeries(replies, (channel: 1, key: 'temperature'), _format),
      [24.5, 24.6, null, 24.7],
    );
    expect(
      telemetrySeries(replies, (channel: 1, key: 'temperature_2'), _format),
      [31.4, 31.5, null, 31.7],
    );
  });

  test('a valid second fix is found when the first is 0,0', () {
    List<int> gps(int lat, int lon) => [
      1, 136, //
      (lat >> 16) & 0xff, (lat >> 8) & 0xff, lat & 0xff,
      (lon >> 16) & 0xff, (lon >> 8) & 0xff, lon & 0xff,
      0, 0, 0,
    ];
    final reply = TelemetryReply(
      DateTime(2026),
      Uint8List.fromList([...gps(0, 0), ...gps(468012, 82257)]),
    );
    expect(reply.gpsFix, (latitude: 46.8012, longitude: 8.2257));
  });

  test('power charts and reads as V×I when the channel has both', () {
    List<int> current(int channel, int milliamps) => [
      channel,
      117,
      milliamps >> 8,
      milliamps & 0xff,
    ];
    List<int> power(int channel, int watts) => [channel, 128, 0, watts];
    final replies = [
      for (final ma in [104, 108])
        TelemetryReply(
          DateTime(2026),
          Uint8List.fromList([
            ..._voltage(2, 387),
            ...current(2, ma),
            ...power(2, 0),
          ]),
        ),
    ];
    const key = (channel: 2, key: 'power');
    expect(_format.hasChart(key.key), isTrue);
    final series = telemetrySeries(replies, key, _format);
    expect(series[0], closeTo(0.402, 0.001));
    expect(series[1], closeTo(0.418, 0.001));
    expect(
      _format.value(2, 'power', 0, channelValues: replies[1].valuesOf(2)),
      '418 mW',
    );
    expect(_format.numberText('current', 0.104), '0.104A');
  });

  test('chart ticks are round and cover the values', () {
    final scale = niceScale(3.96, 4.03, minSpan: 0.05);
    expect(scale.lo, lessThanOrEqualTo(3.96));
    expect(scale.hi, greaterThanOrEqualTo(4.03));
    expect(scale.ticks, [3.96, 3.98, 4.0, 4.02, 4.04]);
    expect(scale.decimals, 2);
    // One value: padded instead of a zero range.
    final flat = niceScale(20, 20, minSpan: 1);
    expect(flat.hi - flat.lo, greaterThanOrEqualTo(1));
  });

  test('replies far apart start a new visit', () {
    final start = DateTime(2026, 12, 10, 9);
    final replies = [
      for (final minutes in [0, 1, 2, 30, 31])
        TelemetryReply(
          start.add(Duration(minutes: minutes)),
          Uint8List.fromList(_voltage(1, 398)),
        ),
    ];
    expect(telemetryVisitStarts(replies), {3});
  });

  group('saved replies', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      PrefsManager.reset();
      await PrefsManager.initialize();
      HistoryStore.reset();
    });

    test('no record means off; saving keeps the newest 100', () async {
      final store = TelemetryHistoryStore(
        radioKeyHex: 'a' * 64,
        nodeKeyHex: 'b' * 64,
      );
      expect(store.key, 'telemetry_history_aaaaaaaaaa_${'b' * 64}');
      expect(HistoryStore.isHistoryKey(store.key), isTrue);
      expect(await store.load(), isNull);

      final start = DateTime(2026, 12, 10, 9);
      await store.save([
        for (var i = 0; i < TelemetryHistoryStore.maxReplies + 5; i++)
          TelemetryReply(
            start.add(Duration(seconds: i * 20)),
            Uint8List.fromList(_voltage(1, 300 + i)),
          ),
      ]);
      final loaded = await store.load();
      expect(TelemetryHistoryStore.maxReplies, 100);
      expect(loaded, hasLength(100));
      expect(loaded!.first.time, start.add(const Duration(seconds: 5 * 20)));
      expect(loaded.first.valuesOf(1)['voltage'], 3.05);

      await store.save(const []);
      expect(await store.load(), isEmpty);
      await store.remove();
      expect(await store.load(), isNull);
    });

    test('clearing all empties every node of one radio only', () async {
      List<TelemetryReply> one() => [
        TelemetryReply(
          DateTime(2026, 12, 10, 9),
          Uint8List.fromList(_voltage(1, 398)),
        ),
      ];
      final first = TelemetryHistoryStore(
        radioKeyHex: 'a' * 64,
        nodeKeyHex: 'b' * 64,
      );
      final second = TelemetryHistoryStore(
        radioKeyHex: 'a' * 64,
        nodeKeyHex: 'c' * 64,
      );
      final otherRadio = TelemetryHistoryStore(
        radioKeyHex: 'd' * 64,
        nodeKeyHex: 'b' * 64,
      );
      await first.save(one());
      await second.save(one());
      await otherRadio.save(one());

      await TelemetryHistoryStore.clearAll('a' * 64);
      // Emptied, and still remembering: a record is left, as after Clear.
      expect(await first.load(), isEmpty);
      expect(await second.load(), isEmpty);
      expect(await otherRadio.load(), hasLength(1));

      // With no radio to scope to, every radio's replies go.
      await TelemetryHistoryStore.clearAll('');
      expect(await otherRadio.load(), isEmpty);
    });
  });

  test('values a line says little about are listed, not charted', () {
    for (final key in [
      'digitalInput',
      'digitalOutput',
      'direction',
      'generic',
    ]) {
      expect(_format.hasChart(key), isFalse, reason: key);
    }
    for (final key in ['analogInput', 'temperature', 'temperature_2']) {
      expect(_format.hasChart(key), isTrue, reason: key);
    }
    final replies = [
      for (var i = 0; i < 2; i++)
        TelemetryReply(
          DateTime(2026, 12, 10, 9, 0, i * 20),
          // Direction 132 (1 degree), then a temperature.
          Uint8List.fromList([2, 132, 0, 180 + i, ..._temperature(2, 200)]),
        ),
    ];
    expect(
      [
        for (final key in replies.last.keys)
          if (_format.hasChart(key.key)) key,
      ],
      [(channel: 2, key: 'temperature')],
    );
    // Still shown, and with its unit.
    expect(
      _format.value(2, 'direction', replies.last.valuesOf(2)['direction']),
      '181°',
    );
  });
}
