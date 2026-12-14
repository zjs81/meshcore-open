import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/telemetry_label_profile.dart';

const _rakVersion =
    'MeshCore RAK LTE Repeater 1.0.0-beta.1 build ce3cb097 (2026-12-14) '
    'based on MeshCore v1.19.0';

TelemetryLabelProfile _rak() => TelemetryLabelProfile.parse(
  File(
    'assets/telemetry_profiles/rak-lte-repeater.profile.json',
  ).readAsStringSync(),
);

Map<String, dynamic> _minimal({int version = 2}) => {
  'schemaVersion': version,
  'id': 'test.profile',
  'name': 'Test',
  'channels': [
    {'channel': 5, 'lppType': 'digitalInput', 'name': 'Door'},
  ],
};

void main() {
  group('firmware regex match', () {
    final rak = _rak();

    test('matches the RAK LTE repeater ver reply', () {
      expect(rak.matchesFirmware(_rakVersion), isTrue);
      expect(rak.matchesFirmware('  $_rakVersion\n'), isTrue);
      expect(rak.matchesFirmware('MeshCore RAK LTE Repeater 1.2.3'), isTrue);
    });

    test('does not match stock or other firmware', () {
      expect(rak.matchesFirmware('v1.19.0 (Build: 14-Dec-2026)'), isFalse);
      expect(rak.matchesFirmware('MeshCore-LTE-Repeater 18.2'), isFalse);
      expect(rak.matchesFirmware('MeshCore RAK LTE Repeater 2.0.0'), isFalse);
      expect(rak.matchesFirmware(null), isFalse);
    });

    test('a profile without match never auto-applies', () {
      final p = TelemetryLabelProfile.fromJson(_minimal());
      expect(p.matchesFirmware(_rakVersion), isFalse);
    });
  });

  group('sensor rule (match by LPP types on any channel)', () {
    final rak = _rak();
    const ina = {'voltage': 12.1, 'current': 0.035, 'power': 0};

    test('claims the INA219 on whichever channel it lands', () {
      for (final ch in [2, 3, 9, 17]) {
        final label = rak.labelFor(ch, 'current', ina);
        expect(label?.group, 'Power sensor (INA219)', reason: 'ch $ch');
        expect(label?.field?.name, 'Current');
      }
    });

    test('ignores channels outside the range', () {
      expect(rak.labelFor(18, 'current', ina), isNull);
      expect(rak.labelFor(0, 'current', ina), isNull);
    });

    test('needs every required type on the channel', () {
      expect(rak.labelFor(3, 'voltage', {'voltage': 3.3}), isNull);
      expect(
        rak.labelFor(3, 'voltage', {'voltage': 3.3, 'current': 0.1}),
        isNull,
      );
    });

    test('explicit channel entries win over rules', () {
      final p = TelemetryLabelProfile.fromJson({
        ..._minimal(),
        'channels': [
          {'channel': 3, 'lppType': 'voltage', 'name': 'Solar'},
        ],
        'sensorRules': [
          {
            'channelRange': {'min': 2, 'max': 17},
            'requireTypes': ['voltage', 'current'],
            'group': 'Sensor {channel}',
            'labels': [
              {'lppType': 'voltage', 'name': 'Bus'},
            ],
          },
        ],
      });
      final values = {'voltage': 5.0, 'current': 0.2};
      expect(p.labelFor(3, 'voltage', values)?.field?.name, 'Solar');
      expect(p.labelFor(4, 'voltage', values)?.field?.name, 'Bus');
      expect(p.labelFor(4, 'voltage', values)?.group, 'Sensor 4');
      // A claimed channel's other fields join the group, stock label.
      final current = p.labelFor(4, 'current', values);
      expect(current?.group, 'Sensor 4');
      expect(current?.field, isNull);
    });
  });

  group('value text', () {
    final rak = _rak();
    String? text(int ch, String key, num v) =>
        rak.labelFor(ch, key, {key: v})?.field?.formatValue(v);

    test('value maps turn codes into words', () {
      expect(text(111, 'digitalInput', 0), 'Off');
      expect(text(111, 'digitalInput', 1), 'On (idle)');
      expect(text(111, 'digitalInput', 2), 'Running');
      expect(text(114, 'digitalInput', 1), 'Low (below lte.minv)');
      expect(text(113, 'digitalInput', 0), 'None');
      expect(text(113, 'digitalInput', 250), '250+');
    });

    test('unmapped codes fall back to the number', () {
      expect(text(113, 'digitalInput', 3), '3');
      expect(text(111, 'digitalInput', 7), '7');
    });

    test('units and decimals', () {
      expect(text(110, 'analogInput', -71), '-71 dBm');
      expect(text(110, 'analogInput', -70.6), '-71 dBm');
    });

    test('seconds since check-in read as a duration', () {
      expect(text(112, 'generic', 3900), '1 h 5 m ago');
    });

    test('a rename-only label keeps the app text', () {
      final battery = rak.labelFor(1, 'voltage', {'voltage': 4.1})!.field!;
      expect(battery.name, 'Battery');
      expect(battery.changesValue, isFalse);
      expect(battery.formatValue(4.1), isNull);
    });

    test('scale and boolean formats', () {
      const scaled = TelemetryFieldLabel(
        lppType: 'generic',
        scaleMultiply: 0.1,
        scaleOffset: -40,
        decimals: 1,
        unit: '°C',
      );
      expect(scaled.formatValue(650), '25.0 °C');
      const flag = TelemetryFieldLabel(
        lppType: 'digitalInput',
        format: TelemetryValueFormat.boolean,
      );
      expect(flag.formatValue(0), 'No');
      expect(flag.formatValue(1), 'Yes');
      expect(flag.formatValue('x'), isNull);
    });
  });

  group('formatTelemetryDuration', () {
    test('uses the two largest adjacent units', () {
      expect(formatTelemetryDuration(0), '0 s');
      expect(formatTelemetryDuration(45), '45 s');
      expect(formatTelemetryDuration(60), '1 m');
      expect(formatTelemetryDuration(125), '2 m 5 s');
      expect(formatTelemetryDuration(3600), '1 h');
      expect(formatTelemetryDuration(3605), '1 h');
      expect(formatTelemetryDuration(3900), '1 h 5 m');
      expect(formatTelemetryDuration(90061), '1 d 1 h');
      expect(formatTelemetryDuration(172800), '2 d');
      expect(formatTelemetryDuration(-90), '-1 m 30 s');
      expect(formatTelemetryDuration(59.6), '1 m');
    });
  });

  group('parsing and versions', () {
    test('a schemaVersion 1 profile loads unchanged', () {
      final p = TelemetryLabelProfile.fromJson(_minimal(version: 1));
      expect(p.schemaVersion, 1);
      expect(p.sensorRules, isEmpty);
      expect(p.toJson()['schemaVersion'], 1);
    });

    test('round-trips through JSON', () {
      final rak = _rak();
      final again = TelemetryLabelProfile.parse(rak.toPrettyJson());
      expect(again.toJson(), rak.toJson());
      final file = jsonDecode(
        File(
          'assets/telemetry_profiles/rak-lte-repeater.profile.json',
        ).readAsStringSync(),
      );
      // Same content as the file (key order aside).
      expect(again.toJson(), equals(file));
    });

    void rejects(Map<String, dynamic> json, String reason) {
      expect(
        () => TelemetryLabelProfile.fromJson(json),
        throwsA(
          isA<FormatException>().having(
            (e) => e.message,
            'message',
            contains(reason),
          ),
        ),
      );
    }

    test('rejects broken profiles with a reason', () {
      rejects({..._minimal(), 'schemaVersion': 3}, 'not supported');
      rejects({..._minimal(), 'id': 'Bad Id'}, '"id"');
      rejects({..._minimal(), 'extra': 1}, 'unknown field "extra"');
      rejects({
        ..._minimal(),
        'channels': [
          {'channel': 1, 'lppType': 'digital'},
        ],
      }, 'unknown lppType');
      rejects({
        ..._minimal(),
        'channels': [
          {'channel': 1, 'lppType': 'voltage'},
          {'channel': 1, 'lppType': 'voltage'},
        ],
      }, 'repeats channel 1');
      rejects({
        ..._minimal(),
        'match': {'firmwareVersionRegex': '('},
      }, 'firmwareVersionRegex');
      rejects({
        ..._minimal(version: 1),
        'sensorRules': [
          {
            'channelRange': {'min': 2, 'max': 3},
            'requireTypes': ['voltage'],
            'labels': [
              {'lppType': 'voltage'},
            ],
          },
        ],
      }, 'needs schemaVersion 2');
      rejects({
        ..._minimal(),
        'sensorRules': [
          {
            'channelRange': {'min': 9, 'max': 3},
            'requireTypes': ['voltage'],
            'labels': [
              {'lppType': 'voltage'},
            ],
          },
        ],
      }, 'above max');
      rejects({..._minimal(), 'channels': []}, 'no channels');
      rejects({..._minimal(version: 1), 'channels': []}, 'at least one');
    });
  });

  group('groupTelemetryForDisplay', () {
    final parsed = <Map<String, dynamic>>[
      {
        'channel': 1,
        'values': <String, dynamic>{'voltage': 4.1, 'temperature': 21.5},
      },
      {
        'channel': 3,
        'values': <String, dynamic>{
          'voltage': 12.1,
          'current': 0.035,
          'power': 0,
        },
      },
      {
        'channel': 110,
        'values': <String, dynamic>{'analogInput': -71.0},
      },
      {
        'channel': 111,
        'values': <String, dynamic>{'digitalInput': 2},
      },
      {
        'channel': 200,
        'values': <String, dynamic>{'digitalInput': 1},
      },
    ];
    String title(int ch) => 'Channel $ch';

    test('without a profile it is one card per channel', () {
      final groups = groupTelemetryForDisplay(parsed, null, title);
      expect(groups.map((g) => g.title), [
        'Channel 1',
        'Channel 3',
        'Channel 110',
        'Channel 111',
        'Channel 200',
      ]);
      expect(
        groups.every((g) => g.items.every((i) => i.label == null)),
        isTrue,
      );
    });

    test('with the RAK profile, groups merge and unknowns stay', () {
      final groups = groupTelemetryForDisplay(parsed, _rak(), title);
      expect(groups.map((g) => g.title), [
        'Repeater',
        'Power sensor (INA219)',
        'LTE',
        'Channel 200',
      ]);
      expect(groups[2].items.map((i) => i.label?.name), [
        'LTE signal',
        'Modem',
      ]);
    });

    test('hidden fields are dropped', () {
      final p = TelemetryLabelProfile.fromJson({
        ..._minimal(),
        'channels': [
          {'channel': 200, 'lppType': 'digitalInput', 'hide': true},
        ],
      });
      final groups = groupTelemetryForDisplay(parsed, p, title);
      expect(groups.map((g) => g.title), isNot(contains('Channel 200')));
    });
  });
}
