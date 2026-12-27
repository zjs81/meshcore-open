import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_blue_plus_platform_interface/flutter_blue_plus_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/scanner_screen.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

final class _FakeBluetooth extends FlutterBluePlusPlatform {
  final _scan = StreamController<BmScanResponse>.broadcast();
  Object? startError;

  /// Fails the running scan, as Android's onScanFailed does.
  void failScan(String error) => _scan.add(
    BmScanResponse(
      advertisements: const [],
      success: false,
      errorCode: 1,
      errorString: error,
    ),
  );

  @override
  Stream<BmScanResponse> get onScanResponse => _scan.stream;

  @override
  Future<bool> isSupported(BmIsSupportedRequest request) async => true;

  @override
  Future<BmBluetoothAdapterState> getAdapterState(
    BmBluetoothAdapterStateRequest request,
  ) async => BmBluetoothAdapterState(adapterState: BmAdapterStateEnum.on);

  @override
  Future<bool> startScan(BmScanSettings request) async {
    if (startError != null) throw startError!;
    return true;
  }

  @override
  Future<bool> stopScan(BmStopScanRequest request) async => true;

  @override
  Future<BmDevicesList> getSystemDevices(
    BmSystemDevicesRequest request,
  ) async => BmDevicesList(devices: const []);
}

final _fake = _FakeBluetooth();

Future<void> _run(WidgetTester tester, Duration duration) async {
  final end = tester.binding.clock.now().add(duration);
  while (tester.binding.clock.now().isBefore(end)) {
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _openAndScan(WidgetTester tester, {double textScale = 1}) async {
  final connector = MeshCoreConnector();
  addTearDown(connector.dispose);
  await tester.pumpWidget(
    ChangeNotifierProvider<MeshCoreConnector>.value(
      value: connector,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: const ScannerScreen(),
      ),
    ),
  );
  await _run(tester, const Duration(milliseconds: 300));
  expect(find.text(_l10n.scanner_tapToScan), findsOneWidget);
  await tester.tap(find.text(_l10n.scanner_scan));
  await _run(tester, const Duration(milliseconds: 500));
}

void main() {
  setUpAll(() async {
    FlutterBluePlusPlatform.instance = _fake;
    await FlutterBluePlus.isSupported;
  });
  setUp(() => _fake.startError = null);

  testWidgets('a finished scan with no radios says what to check', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _openAndScan(tester, textScale: 2);
    expect(find.text(_l10n.scanner_searchingDevices), findsOneWidget);

    await _run(tester, const Duration(seconds: 11));
    expect(find.text(_l10n.scanner_noRadiosTitle), findsOneWidget);
    expect(find.text(_l10n.scanner_checkRadioOn), findsOneWidget);
    expect(find.text(_l10n.scanner_checkNotInUse), findsOneWidget);
    expect(find.text(_l10n.scanner_checkBluetoothAllowed), findsOneWidget);

    // Scan stays available and clears the result.
    await tester.tap(find.text(_l10n.scanner_scan));
    await _run(tester, const Duration(milliseconds: 500));
    expect(find.text(_l10n.scanner_noRadiosTitle), findsNothing);
    expect(find.text(_l10n.scanner_searchingDevices), findsOneWidget);
    await _run(tester, const Duration(seconds: 11));
  });

  testWidgets('a scan the user stopped goes back to Tap Scan', (tester) async {
    await _openAndScan(tester);
    await tester.tap(find.text(_l10n.scanner_stop));
    await _run(tester, const Duration(milliseconds: 500));
    expect(find.text(_l10n.scanner_tapToScan), findsOneWidget);
    expect(find.text(_l10n.scanner_noRadiosTitle), findsNothing);
  });

  testWidgets('a missing permission is named', (tester) async {
    _fake.startError = Exception(
      'Permission android.permission.BLUETOOTH_SCAN required to scan devices',
    );
    await _openAndScan(tester);
    expect(find.text(_l10n.scanner_notAllowedTitle), findsOneWidget);
    expect(find.text(_l10n.scanner_notAllowedMessage), findsOneWidget);
    expect(find.text(_l10n.scanner_scan), findsOneWidget);
  });

  testWidgets('Location being off is named', (tester) async {
    _fake.startError = Exception(
      'Location services are required for Bluetooth scan',
    );
    await _openAndScan(tester);
    expect(find.text(_l10n.scanner_locationOffMessage), findsOneWidget);
    expect(find.text(_l10n.scanner_scanFailedMessage), findsNothing);
  });

  testWidgets('a scan the system ends with an error is a failed scan', (
    tester,
  ) async {
    await _openAndScan(tester);
    _fake.failScan('SCAN_FAILED_APPLICATION_REGISTRATION_FAILED');
    await _run(tester, const Duration(milliseconds: 500));
    expect(find.text(_l10n.scanner_scanFailedTitle), findsOneWidget);
    expect(find.text(_l10n.scanner_noRadiosTitle), findsNothing);
  });
}
