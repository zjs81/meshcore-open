import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_blue_plus_platform_interface/flutter_blue_plus_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meshcore_open/helpers/radio_name.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';

/// Reports one connected system device, which is how the plugin learns a
/// `platformName` without a scan.
final class _FakeBluetooth extends FlutterBluePlusPlatform {
  @override
  Future<BmDevicesList> getSystemDevices(
    BmSystemDevicesRequest request,
  ) async => BmDevicesList(
    devices: [
      BmBluetoothDevice(
        remoteId: const DeviceIdentifier('AA:BB:CC:DD:EE:02'),
        platformName: 'MeshCore-Cached',
      ),
    ],
  );
}

ScanResult _result(String advName, {String id = 'AA:BB:CC:DD:EE:01'}) =>
    ScanResult(
      device: BluetoothDevice.fromId(id),
      advertisementData: AdvertisementData(
        advName: advName,
        txPowerLevel: null,
        appearance: null,
        connectable: true,
        manufacturerData: const {},
        serviceData: const {},
        serviceUuids: const [],
      ),
      rssi: -60,
      timeStamp: DateTime(2026),
    );

LastRadio _saved(String name, {String? id = 'AA:BB:CC:DD:EE:01'}) => LastRadio(
  publicKeyHex: '1a2b3c4d5e6f',
  name: name,
  transport: LastRadio.transportBle,
  bleRemoteId: id,
  savedAt: DateTime(2026),
);

void main() {
  group('advertisedRadioName', () {
    setUpAll(() async {
      FlutterBluePlusPlatform.instance = _FakeBluetooth();
      await FlutterBluePlus.systemDevices([]);
    });

    test('prefers the advertised name over the system copy', () {
      final result = _result('MeshCore-New', id: 'AA:BB:CC:DD:EE:02');
      expect(result.device.platformName, 'MeshCore-Cached');
      expect(advertisedRadioName(result), 'MeshCore-New');
    });

    test('uses the system copy when nothing is advertised, as on Linux and '
        'web', () {
      expect(
        advertisedRadioName(_result('', id: 'AA:BB:CC:DD:EE:02')),
        'MeshCore-Cached',
      );
    });

    test('is empty when there is no name', () {
      expect(advertisedRadioName(_result('')), '');
    });
  });

  group('scannedRadioName', () {
    test('an unknown radio shows its advertised name', () {
      final result = _result('MeshCore-1A2B3C4D');
      const expected = (name: 'MeshCore-1A2B3C4D', advertised: null);
      expect(scannedRadioName(result, null), expected);
      expect(
        scannedRadioName(result, _saved('Base', id: 'AA:BB:CC:DD:EE:09')),
        expected,
      );
      // Last connected over USB or TCP.
      expect(scannedRadioName(result, _saved('Base', id: null)), expected);
      expect(scannedRadioName(result, _saved(' ')), expected);
    });

    test('the remembered radio shows its node name and a different '
        'advertised name', () {
      expect(scannedRadioName(_result('MeshCore-1A2B3C4D'), _saved('Base')), (
        name: 'Base',
        advertised: 'MeshCore-1A2B3C4D',
      ));
    });

    test('an advertised name that only adds a prefix is not repeated', () {
      for (final advertised in ['MeshCore-Base', 'Whisper-Base', 'Base', '']) {
        expect(scannedRadioName(_result(advertised), _saved('Base')), (
          name: 'Base',
          advertised: null,
        ));
      }
    });
  });
}
