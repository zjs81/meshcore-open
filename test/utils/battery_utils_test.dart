import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/utils/battery_utils.dart';

void main() {
  group('battery utils', () {
    test('nmc range maps 3.0V to 0% and 4.2V to 100%', () {
      expect(estimateBatteryPercentFromVolts(3.0, 'nmc'), 0);
      expect(estimateBatteryPercentFromVolts(4.2, 'nmc'), 100);
    });

    test('lifepo4 range maps 2.6V to 0% and 3.65V to 100%', () {
      expect(estimateBatteryPercentFromVolts(2.6, 'lifepo4'), 0);
      expect(estimateBatteryPercentFromVolts(3.65, 'lifepo4'), 100);
    });

    test('unknown chemistry falls back to nmc mapping', () {
      expect(
        estimateBatteryPercentFromMillivolts(3600, 'unknown'),
        estimateBatteryPercentFromMillivolts(3600, 'nmc'),
      );
    });

    test('lipo_curve follows the discharge table and interpolates', () {
      expect(estimateBatteryPercentFromMillivolts(4200, 'lipo_curve'), 100);
      expect(estimateBatteryPercentFromMillivolts(3840, 'lipo_curve'), 50);
      // Halfway between 3850 (55%) and 3870 (60%).
      expect(estimateBatteryPercentFromMillivolts(3860, 'lipo_curve'), 58);
      expect(estimateBatteryPercentFromMillivolts(3270, 'lipo_curve'), 0);
      expect(estimateBatteryPercentFromMillivolts(3000, 'lipo_curve'), 0);
    });

    test('fullMv reference scales the reading up to the top voltage', () {
      // A board that reads 4080 mV when full shows 100% with the reference.
      expect(
        estimateBatteryPercentFromMillivolts(4080, 'lipo', fullMv: 4080),
        100,
      );
      expect(
        estimateBatteryPercentFromMillivolts(4080, 'lipo_curve', fullMv: 4080),
        100,
      );
      // Without the reference the same reading is 90% on the straight line.
      expect(estimateBatteryPercentFromMillivolts(4080, 'lipo'), 90);
    });
  });
}
