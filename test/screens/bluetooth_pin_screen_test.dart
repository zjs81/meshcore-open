import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/connector/pending_command_replies.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/screens/bluetooth_pin_screen.dart';
import 'package:meshcore_open/widgets/reboot_to_apply_card.dart';

final _l10n = AppLocalizationsEn();

/// Records the frames sent; answers OK, or ERR when [reject] is set.
class _FakeRadio extends MeshCoreConnector {
  _FakeRadio(this.pinOnConnect);

  final int pinOnConnect;
  bool connected = true;
  bool reject = false;
  final List<Uint8List> sent = [];
  int? _savedPin;

  @override
  bool get isConnected => connected;
  @override
  int? get blePin => _savedPin ?? pinOnConnect;

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    sent.add(data);
    if (reject) throw const FirmwareCommandException(6);
    if (data[0] == cmdSetDevicePin) _savedPin = readUint32LE(data, 1);
    if (data[0] == cmdReboot) {
      connected = false;
      notifyListeners();
    }
  }
}

Future<void> _pump(WidgetTester tester, MeshCoreConnector radio) async {
  await tester.pumpWidget(
    ChangeNotifierProvider<MeshCoreConnector>.value(
      value: radio,
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BluetoothPinScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder get _save => find.widgetWithText(TextButton, _l10n.common_save);

bool _canSave(WidgetTester tester) =>
    tester.widget<TextButton>(_save).onPressed != null;

void main() {
  test('SET_DEVICE_PIN carries the PIN as uint32 LE', () {
    expect(buildSetDevicePinFrame(482913), [37, 0x61, 0x5E, 0x07, 0]);
    expect(buildSetDevicePinFrame(0), [37, 0, 0, 0, 0]);
    for (final bad in [1, 99999, 1000000, -1]) {
      expect(() => buildSetDevicePinFrame(bad), throwsArgumentError);
    }
  });

  test(
    'setDevicePin updates the known PIN only when the radio agrees',
    () async {
      final radio = _PlainRadio();
      await radio.setDevicePin(482913);
      expect(radio.blePin, 482913);
      radio.reject = true;
      await expectLater(
        radio.setDevicePin(0),
        throwsA(isA<FirmwareCommandException>()),
      );
      expect(radio.blePin, 482913);
    },
  );

  testWidgets('a new PIN is hidden, checked, saved, and offers a reboot', (
    tester,
  ) async {
    final radio = _FakeRadio(0);
    await _pump(tester, radio);
    expect(_save, findsNothing);
    expect(find.byType(TextField), findsNothing);

    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byType(TextField)).obscureText, true);
    expect(_canSave(tester), isFalse);

    await tester.enterText(find.byType(TextField), '012345');
    await tester.pump();
    expect(_canSave(tester), isFalse);
    await tester.enterText(find.byType(TextField), '482913');
    await tester.pump();
    expect(_canSave(tester), isTrue);

    await tester.tap(_save);
    await tester.pumpAndSettle();
    expect(radio.sent.single, buildSetDevicePinFrame(482913));
    expect(_save, findsNothing);
    expect(find.text(_l10n.blePin_saved), findsOneWidget);

    await tester.tap(find.text(_l10n.settings_rebootDevice));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, _l10n.common_reboot));
    await tester.pumpAndSettle();
    expect(radio.sent.last[0], cmdReboot);
    expect(find.byType(RebootToApplyCard), findsNothing);
  });

  testWidgets('turning Fixed PIN off sends 0', (tester) async {
    final radio = _FakeRadio(482913);
    await _pump(tester, radio);
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    await tester.tap(_save);
    await tester.pumpAndSettle();
    expect(radio.sent.single, buildSetDevicePinFrame(0));
  });

  testWidgets('a rejected PIN keeps the edit', (tester) async {
    final radio = _FakeRadio(482913)..reject = true;
    await _pump(tester, radio);
    await tester.enterText(find.byType(TextField), '555555');
    await tester.pump();
    await tester.tap(_save);
    await tester.pumpAndSettle();
    expect(find.text(_l10n.blePin_saved), findsNothing);
    expect(_canSave(tester), isTrue);
  });

  testWidgets('nothing can be saved while disconnected', (tester) async {
    final radio = _FakeRadio(482913)..connected = false;
    await _pump(tester, radio);
    await tester.enterText(find.byType(TextField), '555555');
    await tester.pump();
    expect(_canSave(tester), isFalse);
  });
}

/// Keeps the connector's own [blePin].
class _PlainRadio extends MeshCoreConnector {
  bool reject = false;

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    if (reject) throw const FirmwareCommandException(6);
  }
}
