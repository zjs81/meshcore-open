import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/connect_screen.dart';
import 'package:meshcore_open/screens/usb_screen.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/device_tile.dart';

class _FakeMeshCoreConnector extends MeshCoreConnector {
  _FakeMeshCoreConnector({
    this.initialState = MeshCoreConnectionState.disconnected,
    List<String>? ports,
  }) : _ports = ports ?? <String>[];

  final MeshCoreConnectionState initialState;
  final List<String> _ports;

  String? requestPortLabel;
  String? fallbackDeviceName;
  int connectUsbCalls = 0;
  String? lastConnectPortName;
  String? fakeActiveUsbPort;
  String? fakeActiveUsbPortDisplayLabel;
  bool fakeUsbTransportConnected = false;
  Future<List<String>> Function()? listUsbPortsImpl;
  Future<void> Function({required String portName})? connectUsbImpl;

  MeshCoreConnectionState? currentState;

  @override
  MeshCoreConnectionState get state => currentState ?? initialState;

  void setState(MeshCoreConnectionState state) {
    currentState = state;
    notifyListeners();
  }

  @override
  MeshCoreTransportType get activeTransport => MeshCoreTransportType.usb;

  @override
  String? get activeUsbPort => fakeActiveUsbPort;

  @override
  String? get activeUsbPortDisplayLabel =>
      fakeActiveUsbPortDisplayLabel ?? fakeActiveUsbPort;

  @override
  bool get isUsbTransportConnected => fakeUsbTransportConnected;

  @override
  Future<List<String>> listUsbPorts() async {
    if (listUsbPortsImpl != null) {
      return listUsbPortsImpl!();
    }
    return List<String>.from(_ports);
  }

  @override
  Future<void> connectUsb({
    required String portName,
    int baudRate = 115200,
  }) async {
    if (connectUsbImpl != null) {
      return connectUsbImpl!(portName: portName);
    }
    connectUsbCalls += 1;
    lastConnectPortName = portName;
  }

  @override
  void setUsbRequestPortLabel(String label) {
    requestPortLabel = label;
  }

  @override
  void setUsbFallbackDeviceName(String label) {
    fallbackDeviceName = label;
  }
}

/// Stands in for a browser DOMException, whose text is "Name: message".
class _FakeDomException {
  const _FakeDomException(this.text);

  final String text;

  @override
  String toString() => text;
}

Widget _buildTestApp({
  required MeshCoreConnector connector,
  required Widget child,
}) {
  return ChangeNotifierProvider<MeshCoreConnector>.value(
    value: connector,
    child: MaterialApp(
      darkTheme: MeshTheme.dark(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  testWidgets('UsbScreen passes localized chooser label to connector', (
    tester,
  ) async {
    final connector = _FakeMeshCoreConnector();

    await tester.pumpWidget(
      _buildTestApp(connector: connector, child: const UsbScreen()),
    );
    await tester.pumpAndSettle();

    expect(connector.requestPortLabel, 'Select a USB device');
  });

  testWidgets(
    'UsbScreen does not call connectUsb when connector is not disconnected',
    (tester) async {
      final connector = _FakeMeshCoreConnector(
        initialState: MeshCoreConnectionState.connected,
        ports: <String>['COM6 - USB Serial Device (COM6)'],
      );

      await tester.pumpWidget(
        _buildTestApp(connector: connector, child: const UsbScreen()),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(DeviceTile).first);
      await tester.pump();

      expect(connector.connectUsbCalls, 0);

      // UsbScreen.dispose() schedules disconnect work that debounces notify.
      // Drain that debounce timer before test teardown.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 60));
    },
  );

  testWidgets('UsbScreen sends raw port name when tapping Connect', (
    tester,
  ) async {
    final connector = _FakeMeshCoreConnector(
      ports: <String>['COM6 - USB Serial Device (COM6)'],
    );

    await tester.pumpWidget(
      _buildTestApp(connector: connector, child: const UsbScreen()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(DeviceTile).first);
    await tester.pump();

    expect(connector.connectUsbCalls, 1);
    expect(connector.lastConnectPortName, 'COM6');
  });

  testWidgets('Connect screen has a USB tab only where USB works', (
    tester,
  ) async {
    final connector = _FakeMeshCoreConnector();

    await tester.pumpWidget(
      _buildTestApp(connector: connector, child: const ConnectScreen()),
    );
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(ConnectScreen));
    final l10n = AppLocalizations.of(context);
    expect(
      find.widgetWithText(Tab, l10n.connectionChoiceUsbLabel),
      PlatformInfo.supportsUsbSerial ? findsOneWidget : findsNothing,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 60));
  });

  testWidgets('Connect screen narrow width keeps its tabs without overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final connector = _FakeMeshCoreConnector();

    await tester.pumpWidget(
      _buildTestApp(connector: connector, child: const ConnectScreen()),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);

    final context = tester.element(find.byType(ConnectScreen));
    final l10n = AppLocalizations.of(context);
    expect(find.text(l10n.scanner_scan), findsWidgets);
    expect(
      find.widgetWithText(Tab, l10n.connectionChoiceBluetoothLabel),
      findsOneWidget,
    );
    expect(
      find.widgetWithText(Tab, l10n.connectionChoiceTcpLabel),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 60));
  });

  testWidgets('Connect screen fits a long USB port label at narrow width', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final connector =
        _FakeMeshCoreConnector(initialState: MeshCoreConnectionState.connected)
          ..fakeUsbTransportConnected = true
          ..fakeActiveUsbPortDisplayLabel =
              '/dev/bus/usb/001/002 - KD3CGK mesh-utility.org very long label';

    await tester.pumpWidget(
      _buildTestApp(
        connector: connector,
        child: const ConnectScreen(initialTransport: MeshCoreTransportType.usb),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);

    final context = tester.element(find.byType(ConnectScreen));
    final l10n = AppLocalizations.of(context);
    expect(
      find.text(
        l10n.scanner_connectedTo(connector.fakeActiveUsbPortDisplayLabel!),
      ),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 60));
  });

  testWidgets('UsbScreen shows a progress ring on the port being connected', (
    tester,
  ) async {
    final connector = _FakeMeshCoreConnector(
      ports: <String>['COM6 - USB Serial Device (COM6)'],
    );
    final done = Completer<void>();
    connector.connectUsbImpl = ({required String portName}) async {
      connector.setState(MeshCoreConnectionState.connecting);
      await done.future;
      connector.setState(MeshCoreConnectionState.disconnected);
    };
    Finder ring() => find.descendant(
      of: find.byType(DeviceTile),
      matching: find.byType(CircularProgressIndicator),
    );

    await tester.pumpWidget(
      _buildTestApp(connector: connector, child: const UsbScreen()),
    );
    await tester.pumpAndSettle();
    expect(ring(), findsNothing);

    await tester.tap(find.byType(DeviceTile).first);
    await tester.pump();
    expect(ring(), findsOneWidget);

    done.complete();
    await tester.pump();
    await tester.pump();
    expect(ring(), findsNothing);

    // The connector debounces notifications; drain that timer.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 60));
  });

  testWidgets('UsbScreen port icons follow a system light/dark switch', (
    tester,
  ) async {
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    final connector = _FakeMeshCoreConnector(
      ports: <String>['COM6 - USB Serial Device (COM6)'],
    );

    await tester.pumpWidget(
      _buildTestApp(connector: connector, child: const UsbScreen()),
    );
    await tester.pumpAndSettle();

    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    await tester.pumpAndSettle();
    expect(
      tester.widget<DeviceTile>(find.byType(DeviceTile)).color,
      MeshTheme.dark().colorScheme.primary,
    );
  });

  group('Error Handling', () {
    testWidgets('shows error SnackBar when listing ports fails', (
      tester,
    ) async {
      final connector = _FakeMeshCoreConnector();
      connector.listUsbPortsImpl = () async {
        throw PlatformException(
          code: 'usb_permission_denied',
          message: 'Permission denied',
        );
      };

      await tester.pumpWidget(
        _buildTestApp(connector: connector, child: const UsbScreen()),
      );
      await tester.pumpAndSettle();

      expect(find.text('USB permission was denied.'), findsOneWidget);
    });

    testWidgets('connection failure shows SnackBar error', (tester) async {
      final connector = _FakeMeshCoreConnector(ports: <String>['COM1']);
      var connectAttempted = false;
      connector.connectUsbImpl = ({required String portName}) async {
        connectAttempted = true;
        throw PlatformException(code: 'usb_busy', message: 'Device is busy');
      };

      await tester.pumpWidget(
        _buildTestApp(connector: connector, child: const UsbScreen()),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(DeviceTile).first);
      await tester.pumpAndSettle();

      expect(connectAttempted, isTrue);
      expect(
        find.text('Another USB connection request is already in progress.'),
        findsOneWidget,
      );
    });
  });

  group('Web Serial', () {
    const requestEntry = 'web:request - Select a USB device';
    const radioEntry = 'web:port:1 - Web Serial Device (VID:239A PID:8029)';
    final chooseButton = find.byKey(const Key('usb_choose_serial_port_button'));

    setUp(() => PlatformInfo.debugIsWebOverride = true);
    tearDown(() => PlatformInfo.debugIsWebOverride = null);

    testWidgets('the port list follows ports plugged in and unplugged', (
      tester,
    ) async {
      var ports = <String>[requestEntry];
      final connector = _FakeMeshCoreConnector()
        ..listUsbPortsImpl = () async => ports;

      await tester.pumpWidget(
        _buildTestApp(connector: connector, child: const UsbScreen()),
      );
      await tester.pumpAndSettle();
      expect(find.byType(DeviceTile), findsNothing);

      // The list is read again every 2 s, as on desktop.
      ports = <String>[requestEntry, radioEntry];
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(
        find.text('Web Serial Device (VID:239A PID:8029)'),
        findsOneWidget,
      );

      ports = <String>[requestEntry];
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(find.byType(DeviceTile), findsNothing);
    });

    for (final (browser, text) in <(String, String)>[
      (
        'Chrome',
        "NotFoundError: Failed to execute 'requestPort' on 'Serial': "
            'No port selected by the user.',
      ),
      ('Firefox', 'NotFoundError: No port selected'),
    ]) {
      testWidgets('closing the port list in $browser shows no error', (
        tester,
      ) async {
        final connector = _FakeMeshCoreConnector(ports: <String>[requestEntry])
          ..connectUsbImpl = ({required String portName}) async {
            throw _FakeDomException(text);
          };

        await tester.pumpWidget(
          _buildTestApp(connector: connector, child: const UsbScreen()),
        );
        await tester.pumpAndSettle();
        await tester.tap(chooseButton);
        await tester.pumpAndSettle();

        expect(find.byType(SnackBar), findsNothing);
      });
    }

    for (final (text, message) in <(String, String)>[
      (
        "SecurityError: Failed to execute 'requestPort' on 'Serial': "
            'Must be handling a user gesture to show a permission request.',
        'USB permission was denied.',
      ),
      (
        'SecurityError: requestPort() requires user activation',
        'USB permission was denied.',
      ),
      (
        "NetworkError: Failed to execute 'open' on 'SerialPort': "
            'Failed to open serial port.',
        'Failed to open the selected USB device.',
      ),
      (
        "InvalidStateError: Failed to execute 'open' on 'SerialPort': "
            'The port is already open.',
        'Failed to open the selected USB device.',
      ),
    ]) {
      testWidgets('shows "$message" for "$text"', (tester) async {
        final connector = _FakeMeshCoreConnector(ports: <String>[requestEntry])
          ..connectUsbImpl = ({required String portName}) async {
            throw _FakeDomException(text);
          };

        await tester.pumpWidget(
          _buildTestApp(connector: connector, child: const UsbScreen()),
        );
        await tester.pumpAndSettle();
        await tester.tap(chooseButton);
        await tester.pumpAndSettle();

        expect(find.text(message), findsOneWidget);
        expect(find.text(text), findsNothing);
      });
    }
  });
}
