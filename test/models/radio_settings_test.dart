import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/radio_settings.dart';

void main() {
  test('India preset is the WPC community standard', () {
    final names = RadioSettings.presets.map((preset) => preset.$1).toList();
    final index = names.indexOf('India');
    expect(index, greaterThanOrEqualTo(0));
    expect(names.where((name) => name == 'India'), ['India']);
    // Regional names stay in alphabetical order. Off-grid presets are a
    // separate group after them, and they are hidden from the picker.
    expect(names[index - 1], 'EU/UK (Narrow)');
    expect(names[index + 1], 'New Zealand');
    expect(names[index].startsWith('Off-Grid '), isFalse);

    final india = RadioSettings.presets[index].$2;
    expect(india.frequencyMHz, 867.200);
    expect(india.frequencyHz, 867200);
    expect(india.bandwidth, LoRaBandwidth.bw62_5);
    expect(india.bandwidthHz, 62500);
    expect(india.spreadingFactor, LoRaSpreadingFactor.sf7);
    expect(india.sf, 7);
    expect(india.codingRate, LoRaCodingRate.cr4_5);
    expect(india.cr, 5);
    expect(india.txPowerDbm, 22);

    expect(
      buildSetRadioParamsFrame(
        india.frequencyHz,
        india.bandwidthHz,
        india.sf,
        india.cr,
        clientRepeat: false,
      ),
      buildSetRadioParamsFrame(867200, 62500, 7, 5, clientRepeat: false),
    );
    expect(
      buildSetRadioTxPowerFrame(india.txPowerDbm),
      buildSetRadioTxPowerFrame(22),
    );
  });
}
