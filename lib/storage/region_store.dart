import 'package:flutter/foundation.dart';
import 'package:meshcore_open/storage/channel_region_store.dart';

import 'prefs_manager.dart';

typedef Region = String;

/// Stored region assignment meaning "explicitly no region": floods go out
/// unscoped even when an app or radio default region exists. '!' cannot occur
/// in a region name, so it never collides with a real region.
const Region kUnscopedRegion = '!unscoped';

class RegionStore {
  static const String key = 'regions';
  static final ValueNotifier<int> _revision = ValueNotifier<int>(0);

  /// Monotonically increasing revision bumped whenever the saved regions list
  /// changes.
  static int get revision => _revision.value;

  /// Listenable that notifies whenever [revision] increments.
  static ValueListenable<int> get revisionListenable => _revision;

  /// Marks the saved regions list as changed when updated outside
  /// [RegionStore] (for example, during backup restore).
  static void notifyChanged() {
    _revision.value++;
  }

  /// Bumps [revision] when preferences are reset (for example, in tests).
  static void reset() {
    _revision.value++;
  }

  String publicKeyHex = '';
  set setPublicKeyHex(String value) =>
      publicKeyHex = value.length >= 10 ? value.substring(0, 10) : '';

  List<Region> loadRegions() {
    final prefs = PrefsManager.instance;
    List<Region>? region = prefs.getStringList(key);
    return region ?? [];
  }

  void saveRegions(List<Region> regions) {
    final prefs = PrefsManager.instance;
    final previous = prefs.getStringList(key) ?? const <Region>[];

    var distinctRegions = [
      ...{...regions},
    ];

    distinctRegions.sort();
    prefs.setStringList(key, distinctRegions);
    if (!listEquals(previous, distinctRegions)) {
      _revision.value++;
    }
  }

  void addRegion(Region region) {
    final regions = loadRegions();
    regions.add(region);
    saveRegions(regions);
  }

  Future<void> removeRegion(Region region) async {
    final regions = loadRegions();
    await ChannelRegionStore.clearRegionEverywhere(region);
    regions.remove(region);
    saveRegions(regions);
  }
}
