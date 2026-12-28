import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/path_selection.dart';
import 'package:meshcore_open/screens/telemetry_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/telemetry_profile_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fixtures/telemetry_profiles.dart';

const rakVersion =
    'MeshCore RAK LTE Repeater 1.0.0-beta.1 build ce3cb097 (2026-12-14) '
    'based on MeshCore v1.19.0';

/// Admin telemetry from the RAK LTE repeater: battery and MCU temperature on
/// ch 1, an INA219 that landed on ch 3, and LTE channels 110-114.
const List<int> rakTelemetry = [
  1, 116, 0x01, 0x9C, // 4.12 V
  1, 103, 0x00, 0xEB, // 23.5 °C
  3, 116, 0x01, 0x83, // 3.87 V
  3, 117, 0x00, 0x6A, // 0.106 A
  3, 128, 0x00, 0x00, // 0 W (whole watts)
  110, 2, 0xE4, 0x44, // -71.00 dBm
  111, 0, 2, // modem running
  112, 100, 0x00, 0x00, 0x0F, 0x3C, // 3900 s since check-in
  113, 0, 0, // no failures
  114, 0, 0, // battery OK
];

Uint8List _sent(int tag) {
  final data = ByteData(10);
  data.setUint8(0, respCodeSent);
  data.setUint32(2, tag, Endian.little);
  data.setUint32(6, 5000, Endian.little);
  return data.buffer.asUint8List();
}

Uint8List _reply(int tag, List<int> lpp) {
  final tagBytes = ByteData(4)..setUint32(0, tag, Endian.little);
  return Uint8List.fromList([
    pushCodeBinaryResponse,
    0,
    ...tagBytes.buffer.asUint8List(),
    ...lpp,
  ]);
}

/// Answers every telemetry request with [lpp].
class TelemetryReplayConnector extends MeshCoreConnector {
  TelemetryReplayConnector(this.lpp);
  final List<int> lpp;

  @override
  bool get isConnected => true;

  @override
  Future<PathSelection> preparePathForContactSend(Contact contact) async =>
      const PathSelection(pathBytes: [], hopCount: -1, useFlood: true);

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    Future<void>.delayed(Duration.zero, () {
      handleFrameForTest(_sent(77));
      handleFrameForTest(_reply(77, lpp));
    });
  }
}

final Contact rakRepeater = Contact(
  publicKey: Uint8List.fromList(List<int>.generate(32, (i) => 0xA0 + i)),
  name: 'LTE-RAK-TEST',
  type: advTypeRepeater,
  pathLength: 0,
  path: Uint8List(0),
  lastSeen: DateTime(2026, 12, 14),
);

Widget telemetryApp(MeshCoreConnector connector) => MultiProvider(
  providers: [
    ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
    ChangeNotifierProvider.value(value: AppSettingsService()),
  ],
  child: MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: TelemetryScreen(contact: rakRepeater),
  ),
);

void tallView(WidgetTester tester) {
  tester.view.physicalSize = const Size(900, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    await TelemetryProfileService.instance.importJson(
      rakLteRepeaterProfileJson(),
    );
  });

  testWidgets('without a profile the stock channel cards show', (tester) async {
    tallView(tester);
    await tester.pumpWidget(
      telemetryApp(TelemetryReplayConnector(rakTelemetry)),
    );
    await tester.pumpAndSettle();
    expect(find.text('CHANNEL 111'), findsOneWidget);
    expect(find.text('Modem'), findsNothing);
    // V×I is the shown power; voltage and current keep full precision.
    expect(find.text('410 mW'), findsOneWidget);
    expect(find.text('3.87V'), findsOneWidget);
    expect(find.text('0.106A'), findsOneWidget);
    expect(find.textContaining('sensor sent'), findsNothing);
  });

  testWidgets('the RAK profile applies by cached firmware version', (
    tester,
  ) async {
    tallView(tester);
    final key = rakRepeater.publicKeyHex;
    await TelemetryProfileService.instance.saveFirmwareVersion(key, rakVersion);
    await tester.pumpWidget(
      telemetryApp(TelemetryReplayConnector(rakTelemetry)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Labels: RAK LTE Repeater'), findsOneWidget);
    expect(find.text('CHANNEL 111'), findsNothing);
    for (final text in [
      'LTE',
      'Modem',
      'Running',
      'Last check-in',
      '1 h 5 m ago',
      'LTE signal',
      '-71 dBm',
      'Check-in failures',
      'None',
      'POWER SENSOR (INA219)',
      'Bus voltage',
      '410 mW',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }

    // Pick "None" for this contact in the label sheet.
    await tester.tap(find.text('Labels: RAK LTE Repeater'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Plain channel labels'));
    await tester.pumpAndSettle();
    expect(
      TelemetryProfileService.instance.overrideFor(key),
      TelemetryProfileService.noneId,
    );
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('CHANNEL 111'), findsOneWidget);
    await TelemetryProfileService.instance.setOverride(key, null);
  });

  testWidgets('a pasted profile imports and can be picked', (tester) async {
    tallView(tester);
    await tester.pumpWidget(
      telemetryApp(TelemetryReplayConnector(rakTelemetry)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.label_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Paste JSON'));
    await tester.pumpAndSettle();
    final dialogField = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(TextField),
    );

    await tester.enterText(dialogField, '{"schemaVersion": 1}');
    await tester.tap(find.widgetWithText(FilledButton, 'Paste JSON'));
    await tester.pumpAndSettle();
    expect(find.textContaining('"id"'), findsOneWidget);

    await tester.enterText(
      dialogField,
      '{"schemaVersion": 1, "id": "door.node", "name": "Door node", '
      '"channels": [{"channel": 111, "lppType": "digitalInput", '
      '"group": "Doors", "name": "Front door", '
      '"valueWords": {"2": "Ajar"}}]}',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Paste JSON'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Door node'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(find.text('Front door'), findsOneWidget);
    expect(find.text('Ajar'), findsOneWidget);
    expect(find.text('DOORS'), findsOneWidget);
    await TelemetryProfileService.instance.removeImported('door.node');
    await TelemetryProfileService.instance.setOverride(
      rakRepeater.publicKeyHex,
      null,
    );
  });

  testWidgets('with nothing imported the label sheet says how to add one', (
    tester,
  ) async {
    tallView(tester);
    final service = TelemetryProfileService.instance;
    for (final profile in [...service.imported]) {
      await service.removeImported(profile.id);
    }
    await service.saveFirmwareVersion(rakRepeater.publicKeyHex, rakVersion);
    await tester.pumpWidget(
      telemetryApp(TelemetryReplayConnector(rakTelemetry)),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Labels:'), findsNothing);
    await tester.tap(find.byIcon(Icons.label_outline));
    await tester.pumpAndSettle();
    expect(
      find.text('No label profiles yet: Open file or Paste JSON'),
      findsOneWidget,
    );
    expect(find.text('No profile matches this firmware'), findsOneWidget);
    expect(find.text('Open file'), findsOneWidget);
    expect(find.text('Paste JSON'), findsOneWidget);
  });
}
