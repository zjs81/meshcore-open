import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/services/telemetry_profile_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fixtures/telemetry_profiles.dart';

const _rakVersion =
    'MeshCore RAK LTE Repeater 1.0.0-beta.1 build ce3cb097 (2026-12-14) '
    'based on MeshCore v1.19.0';
const _a = 'aa11223344556677889900aabbccddeeff00112233445566778899aabbccddee';
const _b = 'bb11223344556677889900aabbccddeeff00112233445566778899aabbccddee';
const _rakId = 'mesh-utility.rak-lte-repeater';

/// A fresh service; [withRak] imports the example RAK profile first.
Future<TelemetryProfileService> _service({bool withRak = true}) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  PrefsManager.reset();
  await PrefsManager.initialize();
  final service = TelemetryProfileService.forTesting();
  if (withRak) await service.importJson(rakLteRepeaterProfileJson());
  return service;
}

void main() {
  test('no profile is built in; profiles come only from imports', () async {
    final service = await _service(withRak: false);
    expect(service.profiles, isEmpty);
    await service.saveFirmwareVersion(_a, _rakVersion);
    expect(service.profileFor(_a), isNull);

    // Importing the RAK profile makes the cached firmware match.
    await service.importJson(rakLteRepeaterProfileJson());
    expect(service.profiles.single.id, _rakId);
    expect(service.profileFor(_a)?.id, _rakId);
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

  test('import, export, replace and remove', () async {
    final service = await _service(withRak: false);
    final custom =
        '{"schemaVersion": 1, "id": "my.sensor", "name": "My sensor",'
        ' "channels": [{"channel": 4, "lppType": "digitalInput", "name": "Door",'
        ' "valueWords": {"0": "Closed", "1": "Open"}}]}';
    final imported = await service.importJson(custom);
    expect(imported.id, 'my.sensor');
    expect(service.isImported('my.sensor'), isTrue);
    expect(service.profiles.first.id, 'my.sensor');

    // Survives a restart.
    final again = TelemetryProfileService.forTesting();
    expect(again.imported.single.name, 'My sensor');

    // Export reads back to the same profile.
    final exported = service.exportJson(imported);
    expect((await service.importJson(exported)).toJson(), imported.toJson());
    expect(service.imported, hasLength(1));

    // An import with an id already there replaces that profile.
    final rak = await service.importJson(rakLteRepeaterProfileJson());
    final edited = rak.toJson()..['name'] = 'RAK (edited)';
    await service.importJson(jsonEncode(edited));
    final rakCopies = service.profiles.where((p) => p.id == _rakId);
    expect(rakCopies.single.name, 'RAK (edited)');

    await service.removeImported(_rakId);
    expect(service.profiles.where((p) => p.id == _rakId), isEmpty);

    expect(
      () => service.importJson('{"schemaVersion": 1}'),
      throwsFormatException,
    );
    expect(() => service.importJson('not json'), throwsFormatException);
  });

  test('choices survive a restart', () async {
    final service = await _service();
    await service.setOverride(_a, TelemetryProfileService.noneId);
    await service.saveFirmwareVersion(_b, _rakVersion);
    final again = TelemetryProfileService.forTesting();
    expect(again.overrideFor(_a), TelemetryProfileService.noneId);
    expect(again.profileFor(_b)?.id, _rakId);
  });
}
