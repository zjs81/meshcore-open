import 'package:flutter_blue_plus/flutter_blue_plus.dart';

import '../storage/last_radio_store.dart';

/// The name a scanned radio advertises, or empty when it has none.
///
/// The name in the advertisement comes first: `platformName` is the system's
/// copy and can be out of date. Linux and web report only `platformName`.
String advertisedRadioName(ScanResult result) {
  final names = [
    result.advertisementData.advName,
    // A later packet of the same scan can arrive without the name.
    result.device.advName,
    result.device.platformName,
  ];
  return names
      .map((n) => n.trim())
      .firstWhere((n) => n.isNotEmpty, orElse: () => '');
}

/// The node name of [device] when it is the remembered radio, else null.
///
/// Firmware reads its Bluetooth name at boot, so a renamed radio advertises
/// the old one ("MeshCore-" and four public key bytes by default) until it
/// restarts.
String? savedRadioName(BluetoothDevice device, LastRadio? lastRadio) {
  if (lastRadio == null || lastRadio.bleRemoteId != device.remoteId.str) {
    return null;
  }
  final name = lastRadio.name.trim();
  return name.isEmpty ? null : name;
}

/// What the scanner shows for [result]: the saved node name if there is one,
/// else the advertised name. `advertised` is set only when it says something
/// other than the node name with a firmware prefix ("MeshCore-Base").
({String name, String? advertised}) scannedRadioName(
  ScanResult result,
  LastRadio? lastRadio,
) {
  final advertised = advertisedRadioName(result);
  final saved = savedRadioName(result.device, lastRadio);
  if (saved == null) return (name: advertised, advertised: null);
  final differs = advertised.isNotEmpty && !advertised.endsWith(saved);
  return (name: saved, advertised: differs ? advertised : null);
}
