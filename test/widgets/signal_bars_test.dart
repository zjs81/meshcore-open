import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meshcore_open/models/radio_settings.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';
import 'package:meshcore_open/widgets/snr_indicator.dart';

void main() {
  testWidgets('bars and colour follow the spreading factor', (tester) async {
    for (final (sf, snr, lit, color) in [
      (8, 4.0, 4, MeshPalette.signal),
      (8, 3.9, 3, MeshPalette.signal),
      (8, -5.0, 2, MeshPalette.warn),
      (8, -7.0, 1, MeshPalette.warn),
      (7, -9.0, 1, MeshPalette.alert),
      (8, -9.0, 1, MeshPalette.alert),
      (9, -9.0, 1, MeshPalette.warn),
      (10, -9.0, 2, MeshPalette.warn),
      (11, -9.0, 3, MeshPalette.signal),
      (12, -9.0, 3, MeshPalette.signal),
      (null, -9.0, 0, MeshPalette.ink3),
      (8, null, 0, MeshPalette.ink3),
    ]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SignalBars(snr: snr, spreadingFactor: sf),
          ),
        ),
      );
      final off = Theme.of(
        tester.element(find.byType(SignalBars)),
      ).colorScheme.outlineVariant;
      final bars = [
        for (final bar in tester.widgetList<Container>(find.byType(Container)))
          (bar.decoration! as BoxDecoration).color,
      ];
      expect(
        bars,
        List.generate(4, (i) => i < lit ? color : off),
        reason: 'SF$sf $snr',
      );
      expect(MeshTheme.snrColor(snr, sf), color);
    }
  });

  test('the limits of every spreading factor of Radio Settings', () {
    const limits = {
      5: [4.0, 2.5, 1.0, -0.5],
      6: [4.0, 1.0, -1.0, -3.0],
      7: [4.0, -2.0, -4.0, -6.0],
      8: [4.0, -4.0, -6.0, -8.0],
      9: [4.0, -6.0, -8.0, -10.0],
      10: [4.0, -8.0, -10.0, -13.0],
      11: [4.0, -10.0, -12.5, -15.0],
      12: [4.0, -12.5, -15.0, -18.0],
    };
    for (final sf in LoRaSpreadingFactor.values) {
      for (final (tier, limit) in limits[sf.value]!.indexed) {
        expect(MeshTheme.snrTier(limit, sf.value), tier, reason: sf.label);
        expect(
          MeshTheme.snrTier(limit - 0.25, sf.value),
          tier + 1,
          reason: sf.label,
        );
      }
      expect(snrUiFromSNR(3, sf.value).text, '3.0 dB');
    }
  });
}
