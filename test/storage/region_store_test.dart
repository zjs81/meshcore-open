import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/region_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  tearDown(PrefsManager.reset);

  test('revision bumps only when saved regions actually change', () async {
    final store = RegionStore();
    var notifications = 0;
    void listener() => notifications++;
    RegionStore.revisionListenable.addListener(listener);
    addTearDown(() => RegionStore.revisionListenable.removeListener(listener));

    final initial = RegionStore.revision;

    // Saving empty over empty is a no-op.
    store.saveRegions(const []);
    expect(RegionStore.revision, initial);
    expect(notifications, 0);

    // Adding a region bumps revision and notifies listeners.
    store.addRegion('porto');
    expect(RegionStore.revision, initial + 1);
    expect(notifications, 1);
    expect(store.loadRegions(), ['porto']);

    // Adding a duplicate region is a no-op.
    store.addRegion('porto');
    expect(RegionStore.revision, initial + 1);
    expect(notifications, 1);

    // Saving the same set in different order / with duplicates is a no-op.
    store.saveRegions(['porto', 'porto']);
    expect(RegionStore.revision, initial + 1);
    expect(notifications, 1);

    // Adding another region bumps revision.
    store.saveRegions(['lisboa', 'porto']);
    expect(RegionStore.revision, initial + 2);
    expect(notifications, 2);
    expect(store.loadRegions(), ['lisboa', 'porto']);

    // Removing a non-existent region is a no-op.
    await store.removeRegion('faro');
    expect(RegionStore.revision, initial + 2);
    expect(notifications, 2);

    // Removing an existing region bumps revision.
    await store.removeRegion('porto');
    expect(RegionStore.revision, initial + 3);
    expect(notifications, 3);
    expect(store.loadRegions(), ['lisboa']);

    // Explicit notifyChanged() (used by backup restore) bumps revision.
    RegionStore.notifyChanged();
    expect(RegionStore.revision, initial + 4);
    expect(notifications, 4);
  });

  test('PrefsManager.reset bumps RegionStore.revision', () async {
    final before = RegionStore.revision;
    PrefsManager.reset();
    expect(RegionStore.revision, before + 1);
    await PrefsManager.initialize();
  });
}
