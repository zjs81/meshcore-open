import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';

final _key = Uint8List.fromList(List<int>.generate(32, (i) => 0x40 + i));

/// PUSH_CODE_LOGIN_SUCCESS as companion_radio/MyMesh.cpp writes it.
List<int> _login({int? level, bool legacy = false}) => [
  pushCodeLoginSuccess,
  1,
  ..._key.sublist(0, 6),
  if (!legacy) ...[0x10, 0x20, 0x30, 0x40, 3, ?level],
];

void main() {
  test('keeps the firmware level of each login', () async {
    final connector = MeshCoreConnector();
    expect(connector.repeaterLogin(_key), isNull);

    connector.handleFrameForTest(_login(level: 2));
    final first = connector.repeaterLogin(_key);
    expect(first?.firmwareLevel, 2);
    expect(connector.repeaterClockAtLogin(_key), isNotNull);

    await Future<void>.delayed(const Duration(milliseconds: 5));
    connector.handleFrameForTest(_login(level: 1));
    final second = connector.repeaterLogin(_key);
    expect(second?.firmwareLevel, 1);
    expect(second!.at.isAfter(first!.at), isTrue);
  });

  test('a reply without the level byte still counts as a login', () {
    final connector = MeshCoreConnector();
    connector.handleFrameForTest(_login(legacy: true));
    expect(connector.repeaterLogin(_key), isNotNull);
    expect(connector.repeaterLogin(_key)!.firmwareLevel, isNull);

    connector.handleFrameForTest(_login());
    expect(connector.repeaterLogin(_key)!.firmwareLevel, isNull);
  });
}
