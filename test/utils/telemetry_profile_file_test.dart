import 'dart:convert';

import 'package:file_selector/file_selector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/services/telemetry_profile_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/utils/telemetry_profile_file.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fixtures/telemetry_profiles.dart';

const _door =
    '{"schemaVersion": 1, "id": "door.node", "name": "Door node", '
    '"channels": [{"channel": 4, "lppType": "digitalInput", "name": "Door"}]}';

void main() {
  late TelemetryProfileService service;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    service = TelemetryProfileService.forTesting();
  });

  XFile file(String text) => XFile.fromData(
    utf8.encode(text),
    name: 'p.json',
    mimeType: 'application/json',
  );

  test('a picked .json file imports', () async {
    final profile = await importTelemetryProfileFile(
      service,
      pick: () async => file(_door),
    );
    expect(profile?.id, 'door.node');
    expect(service.isImported('door.node'), isTrue);
  });

  test('cancelling the picker imports nothing', () async {
    expect(
      await importTelemetryProfileFile(service, pick: () async => null),
      isNull,
    );
    expect(service.imported, isEmpty);
  });

  test('an invalid file throws with the reason', () async {
    await expectLater(
      importTelemetryProfileFile(service, pick: () async => file('{"a": 1}')),
      throwsFormatException,
    );
    expect(service.imported, isEmpty);
  });

  test('export saves <id>.profile.json that imports back', () async {
    final rak = await service.importJson(rakLteRepeaterProfileJson());
    String? savedText;
    String? savedName;
    final where = await exportTelemetryProfileFile(
      service,
      rak,
      save: (text, name) async {
        savedText = text;
        savedName = name;
        return name;
      },
    );
    expect(where, 'mesh-utility.rak-lte-repeater.profile.json');
    expect(savedName, where);
    final back = await importTelemetryProfileFile(
      service,
      pick: () async => file(savedText!),
    );
    expect(back!.toJson(), rak.toJson());
  });
}
