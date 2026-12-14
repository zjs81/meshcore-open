import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/path_selection.dart';
import 'package:meshcore_open/services/repeater_version_probe.dart';
import 'package:meshcore_open/services/telemetry_profile_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fixtures/telemetry_profiles.dart';

const _rakVersion =
    'MeshCore RAK LTE Repeater 1.0.0-beta.1 build ce3cb097 (2026-12-14) '
    'based on MeshCore v1.19.0';

final _repeater = Contact(
  publicKey: Uint8List.fromList(List<int>.generate(32, (i) => 0x50 + i)),
  name: 'LTE-RAK-TEST',
  type: advTypeRepeater,
  pathLength: 0,
  path: Uint8List(0),
  lastSeen: DateTime(2026, 12, 14),
);

/// Answers each CLI command with [reply], echoing its XX| tag.
class _CliConnector extends MeshCoreConnector {
  _CliConnector(this.reply);
  final String? reply;
  final List<String> commands = [];

  @override
  bool get isConnected => true;

  @override
  int calculateTimeout({
    required int pathLength,
    int messageBytes = 100,
    String? contactKey,
    int? deviceTimeoutMs,
  }) => 50;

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
    final match = RegExp(
      r'([0-9A-F]{2}\|)(\w+)',
    ).firstMatch(latin1.decode(data));
    if (match == null) return;
    commands.add(match.group(2)!);
    final text = reply;
    if (text == null) return;
    Future<void>.delayed(Duration.zero, () {
      handleFrameForTest([
        respCodeContactMsgRecv,
        ..._repeater.publicKey.sublist(0, 6),
        0, // path length
        txtTypeCliData << 2,
        0, 0, 0, 0, // timestamp
        ...utf8.encode('${match.group(1)}$text'),
        0,
      ]);
    });
  }
}

void main() {
  late TelemetryProfileService profiles;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    RepeaterVersionProbe.resetForTesting();
    profiles = TelemetryProfileService.forTesting();
    await profiles.importJson(rakLteRepeaterProfileJson());
  });

  test('cleanVerReply keeps the first line without a prompt', () {
    expect(cleanVerReply('> $_rakVersion\n'), _rakVersion);
    expect(
      cleanVerReply('v1.19.0 (Build: 14-Dec-2026)\nmore'),
      'v1.19.0 (Build: 14-Dec-2026)',
    );
    expect(cleanVerReply('Unknown command'), isNull);
    expect(cleanVerReply('  '), isNull);
  });

  test('ver once per session, cached, and the RAK profile applies', () async {
    final connector = _CliConnector('> $_rakVersion');
    final version = await RepeaterVersionProbe.probeOnce(
      connector,
      _repeater,
      profiles: profiles,
    );
    expect(version, _rakVersion);
    expect(connector.commands, ['ver']);
    expect(profiles.firmwareVersionFor(_repeater.publicKeyHex), _rakVersion);
    expect(
      profiles.profileFor(_repeater.publicKeyHex)?.id,
      'mesh-utility.rak-lte-repeater',
    );

    // A second admin login in the same session does not ask again.
    await RepeaterVersionProbe.probeOnce(
      connector,
      _repeater,
      profiles: profiles,
    );
    expect(connector.commands, ['ver']);
  });

  test('a failed ver is retried on the next login', () async {
    final silent = _CliConnector(null);
    expect(
      await RepeaterVersionProbe.probeOnce(
        silent,
        _repeater,
        profiles: profiles,
      ),
      isNull,
    );
    expect(profiles.firmwareVersionFor(_repeater.publicKeyHex), isNull);
    final answering = _CliConnector(_rakVersion);
    expect(
      await RepeaterVersionProbe.probeOnce(
        answering,
        _repeater,
        profiles: profiles,
      ),
      _rakVersion,
    );
  });
}
