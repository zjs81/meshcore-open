import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/services/telemetry_profile_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _rakVersion =
    'MeshCore RAK LTE Repeater 1.0.0-beta.1 build ce3cb097 (2026-12-14) '
    'based on MeshCore v1.19.0';
const _a = 'aa11223344556677889900aabbccddeeff00112233445566778899aabbccddee';
const _b = 'bb11223344556677889900aabbccddeeff00112233445566778899aabbccddee';
const _rakId = 'mesh-utility.rak-lte-repeater';

Future<TelemetryProfileService> _service() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  PrefsManager.reset();
  await PrefsManager.initialize();
  final service = TelemetryProfileService.forTesting();
  await service.ensureLoaded();
  return service;
}

void main() {
  test('loads the bundled RAK profile from assets', () async {
    final service = await _service();
    expect(service.bundled.map((p) => p.id), contains(_rakId));
  });

  test('auto-applies by cached firmware version, per contact', () async {
    final service = await _service();
    expect(service.profileFor(_a), isNull);
    await service.saveFirmwareVersion(_a, '  $_rakVersion\n');
    expect(service.firmwareVersionFor(_a), _rakVersion);
    expect(service.profileFor(_a)?.id, _rakId);
    expect(service.profileFor(_b), isNull);
    await service.saveFirmwareVersion(_b, 'v1.19.0 (Build: 14-Dec-2026)');
    expect(service.profileFor(_b), isNull);
  });

  test('manual override: a profile, none, then back to automatic', () async {
    final service = await _service();
    await service.saveFirmwareVersion(_a, _rakVersion);

    await service.setOverride(_a, TelemetryProfileService.noneId);
    expect(service.profileFor(_a), isNull);
    expect(service.automaticProfileFor(_a)?.id, _rakId);

    // Contact B has stock firmware but is pinned to the RAK profile.
    await service.setOverride(_b, _rakId);
    expect(service.profileFor(_b)?.id, _rakId);
    expect(service.profileFor(_a), isNull, reason: 'overrides are per contact');

    await service.setOverride(_a, null);
    expect(service.overrideFor(_a), isNull);
    expect(service.profileFor(_a)?.id, _rakId);
  });

  test(
    'an override naming a missing profile falls back to automatic',
    () async {
      final service = await _service();
      await service.saveFirmwareVersion(_a, _rakVersion);
      await service.setOverride(_a, 'gone.profile');
      expect(service.profileFor(_a)?.id, _rakId);
      expect(service.profileFor(_b), isNull);
    },
  );

  test('choices survive a restart', () async {
    final service = await _service();
    await service.setOverride(_a, TelemetryProfileService.noneId);
    await service.saveFirmwareVersion(_b, _rakVersion);
    final again = TelemetryProfileService.forTesting();
    await again.ensureLoaded();
    expect(again.overrideFor(_a), TelemetryProfileService.noneId);
    expect(again.profileFor(_b)?.id, _rakId);
  });
}
