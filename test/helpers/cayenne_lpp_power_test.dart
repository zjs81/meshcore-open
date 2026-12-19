import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/cayenne_lpp.dart';

void main() {
  group('LPP power (type 128)', () {
    test('is read as whole watts, as the spec and MeshCore send it', () {
      // ch 2: voltage 12.34 V, current 0.035 A, power 0 W (0.43 W truncated)
      final bytes = Uint8List.fromList([
        2, 116, 0x04, 0xD2, //
        2, 117, 0x00, 0x23, //
        2, 128, 0x00, 0x00, //
        3, 128, 0x00, 0x05, //
      ]);
      final parsed = CayenneLpp.parseByChannel(bytes);
      expect(parsed[0]['values']['voltage'], 12.34);
      expect(parsed[0]['values']['current'], 0.035);
      expect(parsed[0]['values']['power'], 0);
      expect(parsed[1]['values']['power'], 5);
    });

    test('V×I is the real reading', () {
      final watts = CayenneLpp.powerFromVoltageCurrent({
        'voltage': 12.34,
        'current': 0.035,
        'power': 0,
      });
      expect(watts, closeTo(0.4319, 1e-9));
      expect(CayenneLpp.powerFromVoltageCurrent({'voltage': 5.0}), isNull);
      expect(CayenneLpp.powerFromVoltageCurrent({'current': 0.1}), isNull);
    });

    test('shows mW under 1 W and W with 2 decimals from 1 W', () {
      expect(CayenneLpp.formatPower(0.4119), '412 mW');
      expect(CayenneLpp.formatPower(0.0), '0 mW');
      expect(CayenneLpp.formatPower(0.9994), '999 mW');
      expect(CayenneLpp.formatPower(1.0), '1.00 W');
      expect(CayenneLpp.formatPower(3.456), '3.46 W');
    });

    test('the whole-watt value only counts as different past truncation', () {
      expect(CayenneLpp.reportedPowerDisagrees(0, 0.43), isFalse);
      expect(CayenneLpp.reportedPowerDisagrees(3, 3.99), isFalse);
      expect(CayenneLpp.reportedPowerDisagrees(1, 0.98), isFalse);
      expect(CayenneLpp.reportedPowerDisagrees(2, 0.41), isTrue);
      expect(CayenneLpp.reportedPowerDisagrees(0, 1.2), isTrue);
    });
  });
}
