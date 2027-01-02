import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_blue_plus_platform_interface/flutter_blue_plus_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/connector/meshcore_uuids.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/screens/scanner_screen.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/utils/platform_info.dart';

const _gattDisconnected =
    'NetworkError: GATT Server is disconnected. Cannot perform GATT '
    'operations. (Re)connect first with `device.gatt.connect`.';
// What Chrome answers once it has dropped the radio from its device list.
const _forgotten = 'NetworkError: Bluetooth Device is no longer in range.';
final _remoteId = DeviceIdentifier('hXk3m9Qd2TzL7bWf0aN5cA==');
final _service = Guid(MeshCoreUuids.service);
final _rx = Guid(MeshCoreUuids.rxCharacteristic);
final _tx = Guid(MeshCoreUuids.txCharacteristic);

/// Behaves like flutter_blue_plus_web on current Chromium: the chooser returns
/// the one radio the user picked, connect() waits for the browser and is
/// cancelled by a disconnect, setNotifyValue() returns false, and a lost link
/// is reported as a disconnect; later GATT calls fail.
final class _FakeWebBluetooth extends FlutterBluePlusPlatform {
  final _scan = StreamController<BmScanResponse>.broadcast();
  final _connection = StreamController<BmConnectionStateResponse>.broadcast();
  final _services = StreamController<BmDiscoverServicesResult>.broadcast();
  final _received = StreamController<BmCharacteristicData>.broadcast();
  final _written = StreamController<BmCharacteristicData>.broadcast();

  bool supported = true;

  /// Null: the user picks the radio.
  String? chooserError;

  /// The browser connect waits until a disconnect cancels it.
  bool connectHangs = false;
  Completer<void>? _pendingConnect;
  Object? connectError;
  Object? notifyError;

  /// How long the browser takes to disconnect.
  Duration? disconnectDelay;

  /// startNotifications() waits, as for a pairing prompt nobody answers.
  bool notifyHangs = false;

  /// The next link drops as soon as it is up, before service discovery.
  bool dropAfterConnect = false;

  /// The next service discovery waits until a disconnect ends it.
  bool discoverHangs = false;
  Completer<void>? _pendingDiscovery;
  int startScanCalls = 0;
  int connectCalls = 0;
  int disconnectCalls = 0;
  int notifyCalls = 0;

  /// Resets of the region on the radio.
  int regionResets = 0;
  bool linkUp = false;
  ReviewRadio? _radio;

  void reset() {
    supported = true;
    chooserError = null;
    connectHangs = false;
    notifyHangs = false;
    dropAfterConnect = false;
    discoverHangs = false;
    connectError = null;
    notifyError = null;
    disconnectDelay = null;
    startScanCalls = connectCalls = disconnectCalls = notifyCalls = 0;
    regionResets = 0;
    loseLink(reported: false);
  }

  /// The radio goes out of range. Without [reported], before the plugin has
  /// said so.
  void loseLink({bool reported = true}) {
    linkUp = false;
    _radio?.dispose();
    _radio = null;
    if (reported) _connection.add(_state(BmConnectionStateEnum.disconnected));
  }

  BmConnectionStateResponse _state(BmConnectionStateEnum state) =>
      BmConnectionStateResponse(
        remoteId: _remoteId,
        connectionState: state,
        disconnectReasonCode: null,
        disconnectReasonString: null,
      );

  BmCharacteristicData _data(Guid uuid, List<int> value, {String? error}) =>
      BmCharacteristicData(
        remoteId: _remoteId,
        primaryServiceUuid: null,
        serviceUuid: _service,
        characteristicUuid: uuid,
        instanceId: 0,
        value: value,
        success: error == null,
        errorCode: 0,
        errorString: error ?? '',
      );

  BmBluetoothCharacteristic _characteristic(Guid uuid, {bool tx = false}) =>
      BmBluetoothCharacteristic(
        remoteId: _remoteId,
        primaryServiceUuid: null,
        serviceUuid: _service,
        characteristicUuid: uuid,
        instanceId: 0,
        descriptors: const [],
        properties: BmCharacteristicProperties(
          broadcast: false,
          read: false,
          writeWithoutResponse: !tx,
          write: !tx,
          notify: tx,
          indicate: false,
          authenticatedSignedWrites: false,
          extendedProperties: false,
          notifyEncryptionRequired: false,
          indicateEncryptionRequired: false,
        ),
      );

  @override
  Stream<BmScanResponse> get onScanResponse => _scan.stream;

  @override
  Stream<BmConnectionStateResponse> get onConnectionStateChanged =>
      _connection.stream;

  @override
  Stream<BmDiscoverServicesResult> get onDiscoveredServices => _services.stream;

  @override
  Stream<BmCharacteristicData> get onCharacteristicReceived => _received.stream;

  @override
  Stream<BmCharacteristicData> get onCharacteristicWritten => _written.stream;

  @override
  Future<bool> isSupported(BmIsSupportedRequest request) async => supported;

  @override
  Future<BmBluetoothAdapterState> getAdapterState(
    BmBluetoothAdapterStateRequest request,
  ) async => BmBluetoothAdapterState(adapterState: BmAdapterStateEnum.on);

  @override
  Future<bool> startScan(BmScanSettings request) async {
    startScanCalls++;
    final error = chooserError;
    _scan.add(
      BmScanResponse(
        advertisements: [
          if (error == null)
            BmScanAdvertisement(
              remoteId: _remoteId,
              platformName: 'MeshCore-HX01',
              advName: null,
              connectable: true,
              txPowerLevel: null,
              appearance: null,
              manufacturerData: const {},
              serviceData: const {},
              serviceUuids: const [],
              rssi: 0,
            ),
        ],
        success: error == null,
        errorCode: 0,
        errorString: error ?? '',
      ),
    );
    return error == null;
  }

  @override
  Future<bool> connect(BmConnectRequest request) async {
    connectCalls++;
    if (connectError != null) throw connectError!;
    if (connectHangs) await (_pendingConnect = Completer<void>()).future;
    linkUp = true;
    final radio = _radio = ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      replyDelay: const Duration(hours: 1),
    );
    radio.frames.listen((frame) => _received.add(_data(_tx, frame)));
    _connection.add(_state(BmConnectionStateEnum.connected));
    if (dropAfterConnect) {
      dropAfterConnect = false;
      loseLink();
    }
    return true;
  }

  @override
  Future<bool> disconnect(BmDisconnectRequest request) async {
    disconnectCalls++;
    final delay = disconnectDelay;
    if (delay != null) await Future<void>.delayed(delay);
    // Current Chromium cancels a pending connect on disconnect.
    final pending = _pendingConnect;
    _pendingConnect = null;
    if (pending != null && !pending.isCompleted) {
      pending.completeError(
        Exception('AbortError: The GATT connect attempt was cancelled.'),
      );
    }
    loseLink();
    final discovery = _pendingDiscovery;
    _pendingDiscovery = null;
    if (discovery != null && !discovery.isCompleted) {
      discovery.completeError(
        Exception('NetworkError: GATT Server is disconnected.'),
      );
    }
    return true;
  }

  @override
  Future<bool> discoverServices(BmDiscoverServicesRequest request) async {
    if (discoverHangs) {
      discoverHangs = false;
      await (_pendingDiscovery = Completer<void>()).future;
    }
    _services.add(
      BmDiscoverServicesResult(
        remoteId: _remoteId,
        services: [
          BmBluetoothService(
            remoteId: _remoteId,
            primaryServiceUuid: null,
            serviceUuid: _service,
            characteristics: [
              _characteristic(_rx),
              _characteristic(_tx, tx: true),
            ],
          ),
        ],
        success: true,
        errorCode: 0,
        errorString: '',
      ),
    );
    return true;
  }

  @override
  Future<bool> setNotifyValue(BmSetNotifyValueRequest request) async {
    notifyCalls++;
    if (!linkUp) throw Exception(_gattDisconnected);
    if (notifyError != null) throw notifyError!;
    if (notifyHangs) await Completer<void>().future;
    return false;
  }

  @override
  Future<bool> writeCharacteristic(BmWriteCharacteristicRequest request) async {
    final radio = _radio;
    if (linkUp && radio != null) {
      if (request.value[0] == cmdSetFloodScope) regionResets++;
      radio.handle(Uint8List.fromList(request.value));
      _written.add(_data(_rx, request.value));
      return true;
    }
    _written.add(_data(_rx, request.value, error: _gattDisconnected));
    return false;
  }
}

final _fake = _FakeWebBluetooth();
late MeshCoreConnector _connector;

BluetoothDevice get _device => BluetoothDevice(remoteId: _remoteId);

/// Pumps fake time in small steps so timers and replies interleave. The
/// plugin's static streams were made outside the fake zone, so each step also
/// lets the real event loop run.
Future<void> _run(WidgetTester tester, Duration duration) async {
  final end = tester.binding.clock.now().add(duration);
  while (tester.binding.clock.now().isBefore(end)) {
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Connects to the fake radio and waits for its SELF_INFO.
Future<void> _connect(WidgetTester tester) async {
  final connecting = _connector.connect(_device, displayName: 'MeshCore-HX01');
  await _run(tester, const Duration(seconds: 1));
  await connecting;
  expect(_connector.isConnected, isTrue);
  expect(_connector.selfPublicKeyHex, isNotEmpty);
}

/// Ends with no link, no pending reconnect and no live timers.
Future<void> _cleanUp(WidgetTester tester) async {
  unawaited(_connector.disconnect());
  // A connect still waiting gives up after 15 s.
  await _run(tester, const Duration(seconds: 16));
  _fake.reset();
}

/// Cleans up even when an expectation fails, so a reconnect cannot run into
/// the next test.
void _webTest(String description, Future<void> Function(WidgetTester) body) {
  testWidgets(description, (tester) async {
    try {
      await body(tester);
    } finally {
      await _cleanUp(tester);
    }
  });
}

Widget _scanner() => ChangeNotifierProvider<MeshCoreConnector>.value(
  value: _connector,
  child: MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const ScannerScreen(),
  ),
);

/// Opens the Bluetooth tab and waits until the browser has said whether
/// Bluetooth works, which is when Scan shows.
Future<void> _openScanner(WidgetTester tester) async {
  await tester.pumpWidget(_scanner());
  await _run(tester, const Duration(milliseconds: 300));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    PlatformInfo.debugIsWebOverride = true;
    // A browser with both APIs, like Chrome, unless a test says otherwise.
    PlatformInfo.debugHasWebSerialOverride = true;
    FlutterBluePlusPlatform.instance = _fake;
    // The plugin starts its listeners on its first call; in the app that is
    // the Bluetooth tab's check, before any connect.
    await FlutterBluePlus.isSupported;
    _connector = MeshCoreConnector();
    final retryService = MessageRetryService();
    _connector.initialize(
      retryService: retryService,
      pathHistoryService: PathHistoryService(StorageService()),
    );
    addTearDown(() {
      PlatformInfo.debugIsWebOverride = null;
      PlatformInfo.debugHasWebSerialOverride = null;
      _connector.dispose();
      retryService.dispose();
    });
  });

  _webTest('a browser with both APIs gets Scan once it has answered, with no '
      'message first', (tester) async {
    const unavailable =
        "Bluetooth isn't available in this browser or on this device. "
        'Connect over USB instead.';
    // First in the file: no radio is listed yet, so the list does not hide
    // the empty state.
    expect(_connector.scanResults, isEmpty);
    await tester.pumpWidget(_scanner());

    expect(find.text('Scan'), findsNothing);
    expect(find.text(unavailable), findsNothing);
    expect(find.text("This browser can't connect to a radio"), findsNothing);
    expect(find.text('Tap Scan to find MeshCore devices'), findsNothing);
    await _run(tester, const Duration(milliseconds: 300));

    expect(find.text('Scan'), findsOneWidget);
    expect(find.text(unavailable), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  _webTest('the radio picked in the chooser connects without a second '
      'tap', (tester) async {
    _fake.connectHangs = true;
    await _openScanner(tester);

    await tester.tap(find.text('Scan'));
    await _run(tester, const Duration(milliseconds: 300));

    expect(_fake.startScanCalls, 1);
    expect(_fake.connectCalls, 1);
    expect(_connector.state, MeshCoreConnectionState.connecting);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  _webTest('closing the chooser is silent and Scan works again', (
    tester,
  ) async {
    _fake.chooserError =
        'NotFoundError: User cancelled the requestDevice() chooser.';
    await _openScanner(tester);

    await tester.tap(find.text('Scan'));
    await _run(tester, const Duration(milliseconds: 300));

    expect(tester.takeException(), isNull);
    expect(find.byType(SnackBar), findsNothing);
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    expect(_fake.connectCalls, 0);

    _fake
      ..chooserError = null
      ..connectHangs = true;
    await tester.tap(find.text('Scan'));
    await _run(tester, const Duration(milliseconds: 300));

    expect(_fake.startScanCalls, 2);
    expect(_fake.connectCalls, 1);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  _webTest('a browser whose Web Bluetooth cannot be used, with Web Serial, '
      'says so and offers no Scan', (tester) async {
    _fake.supported = false;
    await tester.pumpWidget(_scanner());

    // Not even before the browser has answered.
    expect(find.text('Scan'), findsNothing);
    await _run(tester, const Duration(milliseconds: 300));

    expect(
      find.text(
        "Bluetooth isn't available in this browser or on this device. "
        'Connect over USB instead.',
      ),
      findsOneWidget,
    );
    expect(find.text('Scan'), findsNothing);
    expect(find.text("This browser can't connect to a radio"), findsNothing);
    expect(_fake.startScanCalls, 0);
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  _webTest('a browser with Web Bluetooth switched off and no Web Serial says '
      'it cannot connect and offers no Scan', (tester) async {
    PlatformInfo.debugHasWebSerialOverride = false;
    addTearDown(() => PlatformInfo.debugHasWebSerialOverride = true);
    _fake.supported = false;
    await tester.pumpWidget(_scanner());

    // Not even before the browser has answered.
    expect(find.text('Scan'), findsNothing);
    await _run(tester, const Duration(seconds: 1));

    expect(find.text("This browser can't connect to a radio"), findsOneWidget);
    expect(
      find.text(
        'Open this page over HTTPS in Chrome or Edge on a computer, or in '
        'Chrome on Android. Or use the MeshCore Open app.',
      ),
      findsOneWidget,
    );
    expect(find.text('Scan'), findsNothing);
    expect(find.textContaining('Connect over USB instead'), findsNothing);
    expect(_fake.startScanCalls, 0);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  _webTest('a browser with Web Bluetooth but without Web Serial never says it '
      'cannot connect, and gets Scan once it has answered', (tester) async {
    PlatformInfo.debugHasWebSerialOverride = false;
    addTearDown(() => PlatformInfo.debugHasWebSerialOverride = true);
    await tester.pumpWidget(_scanner());

    expect(find.text("This browser can't connect to a radio"), findsNothing);
    expect(find.text('Scan'), findsNothing);
    await _run(tester, const Duration(milliseconds: 300));

    expect(find.text("This browser can't connect to a radio"), findsNothing);
    expect(find.text('Scan'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  _webTest('another chooser failure shows Connection failed', (tester) async {
    _fake.chooserError = 'SecurityError: Must be handling a user gesture.';
    await _openScanner(tester);

    await tester.tap(find.text('Scan'));
    await _run(tester, const Duration(milliseconds: 300));

    expect(find.textContaining('Connection failed:'), findsOneWidget);
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  _webTest('a first connect that never finishes gives up after 15 s and '
      'is not retried', (tester) async {
    _fake.connectHangs = true;
    Object? error;
    unawaited(
      _connector
          .connect(_device, displayName: 'MeshCore-HX01')
          .catchError((Object e) => error = e),
    );

    await _run(tester, const Duration(seconds: 14));
    expect(_connector.state, MeshCoreConnectionState.connecting);
    await _run(tester, const Duration(seconds: 1, milliseconds: 200));
    expect(
      error,
      isA<WebBluetoothConnectException>().having(
        (e) => e.failure,
        'failure',
        WebBluetoothFailure.noAnswer,
      ),
    );
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    expect(_connector.isAutoReconnectScheduled, isFalse);
    // The teardown cancelled the browser connect.
    expect(_fake.disconnectCalls, 1);

    await _run(tester, const Duration(seconds: 20));
    expect(_fake.connectCalls, 1);

    // The user tries again: a fresh browser connect.
    _fake.connectHangs = false;
    await _connect(tester);
    expect(_fake.connectCalls, 2);
  });

  _webTest('no answer shows what to check, and the radio can be tapped '
      'again', (tester) async {
    _fake.connectHangs = true;
    await _openScanner(tester);

    await tester.tap(find.text('Scan'));
    await _run(tester, const Duration(seconds: 15, milliseconds: 500));

    expect(find.textContaining('No answer from the radio.'), findsOneWidget);
    expect(find.textContaining('Connection failed:'), findsNothing);
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    // The picked radio stays listed by name only: the browser gives no
    // address and no signal reading.
    expect(find.text(_remoteId.str), findsNothing);
    expect(find.textContaining('dBm'), findsNothing);

    await tester.tap(find.text('MeshCore-HX01'));
    await _run(tester, const Duration(milliseconds: 300));
    expect(_fake.connectCalls, 2);
    expect(_connector.state, MeshCoreConnectionState.connecting);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  _webTest('a failed pairing shows the pairing message', (tester) async {
    _fake.notifyError = Exception('NotAllowedError: Pairing cancelled.');
    await _openScanner(tester);

    await tester.tap(find.text('Scan'));
    await _run(tester, const Duration(milliseconds: 500));

    expect(find.textContaining("Pairing didn't finish."), findsOneWidget);
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    expect(_connector.isAutoReconnectScheduled, isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  _webTest('a failing startNotifications fails the connect and is not '
      'retried', (tester) async {
    _fake.notifyError = Exception('NotAllowedError: Pairing cancelled.');
    Object? error;
    unawaited(
      _connector
          .connect(_device, displayName: 'MeshCore-HX01')
          .catchError((Object e) => error = e),
    );
    await _run(tester, const Duration(milliseconds: 500));

    expect(error, isNotNull);
    expect(_connector.isConnected, isFalse);
    expect(_connector.isAutoReconnectScheduled, isFalse);

    // A retry would reopen the pairing prompt the user just closed.
    await _run(tester, const Duration(seconds: 40));
    expect(_fake.notifyCalls, 1);
    expect(_fake.connectCalls, 1);
  });

  _webTest('after a lost link, a failed attempt keeps the reconnect going', (
    tester,
  ) async {
    await _connect(tester);
    _fake
      ..loseLink()
      ..connectHangs = true;
    // First attempt 1 s later, given up 15 s after that.
    await _run(tester, const Duration(seconds: 22));
    expect(_fake.connectCalls, greaterThanOrEqualTo(2));
    expect(
      _connector.isAutoReconnectScheduled ||
          _connector.state == MeshCoreConnectionState.connecting,
      isTrue,
    );

    _fake.connectHangs = false;
    // A pending attempt may still be waiting out its 15 s.
    await _run(tester, const Duration(seconds: 20));
    expect(_connector.isConnected, isTrue);
  });

  _webTest('a connect started by hand during a reconnect is not retried', (
    tester,
  ) async {
    await _connect(tester);
    _fake
      ..loseLink()
      ..connectHangs = true;
    while (!_connector.isAutoReconnectScheduled) {
      await _run(tester, const Duration(milliseconds: 100));
    }

    // What a tap on the listed radio does.
    unawaited(
      _connector
          .connect(_device, displayName: 'MeshCore-HX01')
          .catchError((Object _) {}),
    );
    await _run(tester, const Duration(seconds: 16));
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    expect(_connector.isAutoReconnectScheduled, isFalse);

    final connectCalls = _fake.connectCalls;
    await _run(tester, const Duration(seconds: 40));
    expect(_fake.connectCalls, connectCalls);
  });

  _webTest('after a lost link, a failed pairing stops the reconnect', (
    tester,
  ) async {
    await _connect(tester);
    _fake
      ..loseLink()
      ..notifyError = Exception('NotAllowedError: Pairing cancelled.');
    await _run(tester, const Duration(seconds: 8));
    expect(_fake.connectCalls, 2);
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    expect(_connector.isAutoReconnectScheduled, isFalse);
  });

  _webTest('after a lost link, a radio the browser forgot ends the '
      'reconnect and leaves the list', (tester) async {
    final scanning = _connector.startScan();
    await _run(tester, const Duration(milliseconds: 300));
    await scanning;
    expect(_connector.scanResults, isNotEmpty);
    await _connect(tester);
    _fake
      ..loseLink()
      ..connectError = Exception(_forgotten);
    await _run(tester, const Duration(seconds: 8));
    expect(_fake.connectCalls, 2);
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    expect(_connector.isAutoReconnectScheduled, isFalse);
    expect(_connector.scanResults, isEmpty);

    await _run(tester, const Duration(seconds: 40));
    expect(_fake.connectCalls, 2);
  });

  _webTest('tapping a radio the browser forgot asks for a new Scan', (
    tester,
  ) async {
    _fake.connectHangs = true;
    await _openScanner(tester);
    await tester.tap(find.text('Scan'));
    await _run(tester, const Duration(seconds: 15, milliseconds: 500));
    expect(find.text('MeshCore-HX01'), findsOneWidget);

    // Minutes later the browser no longer knows the radio.
    _fake
      ..connectHangs = false
      ..connectError = Exception(_forgotten)
      // A frame during the teardown removes the list entry first.
      ..disconnectDelay = const Duration(milliseconds: 150);
    await tester.tap(find.text('MeshCore-HX01'));
    // The earlier message leaves before the new one shows.
    await _run(tester, const Duration(seconds: 1));

    expect(
      find.text(
        'The browser lost track of the radio. Tap Scan and pick it again.',
      ),
      findsOneWidget,
    );
    expect(find.text('MeshCore-HX01'), findsNothing);
    expect(_connector.isAutoReconnectScheduled, isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  _webTest('a startNotifications that never answers fails the connect '
      'after 60 s', (tester) async {
    _fake.notifyHangs = true;
    Object? error;
    unawaited(
      _connector
          .connect(_device, displayName: 'MeshCore-HX01')
          .catchError((Object e) => error = e),
    );

    await _run(tester, const Duration(seconds: 59));
    expect(_connector.state, MeshCoreConnectionState.connecting);
    await _run(tester, const Duration(seconds: 1, milliseconds: 200));
    expect(
      error,
      isA<WebBluetoothConnectException>().having(
        (e) => e.failure,
        'failure',
        WebBluetoothFailure.pairing,
      ),
    );
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    expect(_connector.isAutoReconnectScheduled, isFalse);
  });

  _webTest('a lost link reported by the plugin ends the link and the radio '
      'reconnects without a tap', (tester) async {
    await _connect(tester);
    expect(_fake.connectCalls, 1);

    _fake.loseLink();
    await _run(tester, const Duration(milliseconds: 100));
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    expect(_connector.isAutoReconnectScheduled, isTrue);

    await _run(tester, const Duration(seconds: 2));
    expect(_connector.isConnected, isTrue);
    expect(_fake.connectCalls, 2);
  });

  _webTest('a link that drops before service discovery is retried once', (
    tester,
  ) async {
    _fake.dropAfterConnect = true;
    await _connect(tester);
    expect(_connector.isConnected, isTrue);
    expect(_fake.connectCalls, 2);
  });

  _webTest('a disconnect during service discovery is not retried', (
    tester,
  ) async {
    _fake.discoverHangs = true;
    Object? error;
    unawaited(
      _connector
          .connect(_device, displayName: 'MeshCore-HX01')
          .catchError((Object e) => error = e),
    );
    await _run(tester, const Duration(milliseconds: 300));
    unawaited(_connector.disconnect());
    await _run(tester, const Duration(seconds: 3));
    expect(error, isNotNull);
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    expect(_fake.connectCalls, 1);
  });

  _webTest('a write that fails on a lost link drops it at once', (
    tester,
  ) async {
    await _connect(tester);

    _fake.loseLink(reported: false);
    await expectLater(
      _connector.sendFrame(buildGetBattAndStorageFrame()),
      throwsA(isA<FlutterBluePlusException>()),
    );
    expect(_connector.state, MeshCoreConnectionState.disconnected);
    expect(_connector.isAutoReconnectScheduled, isTrue);
  });

  _webTest('a region left on the radio is cleared after a lost link', (
    tester,
  ) async {
    await _connect(tester);
    expect(_fake.regionResets, 1);
    _fake.loseLink();
    await _run(tester, const Duration(seconds: 10));
    expect(_connector.isConnected, isTrue, reason: 'reconnected by itself');
    expect(_fake.regionResets, 2);
  });

  test('the web override hides the host platform', () {
    expect(PlatformInfo.isWeb, isTrue);
    expect(PlatformInfo.isAndroid, isFalse);
    expect(PlatformInfo.isIOS, isFalse);
    expect(PlatformInfo.isMacOS, isFalse);
    expect(PlatformInfo.isWindows, isFalse);
    expect(PlatformInfo.isLinux, isFalse);
    expect(PlatformInfo.isDesktop, isFalse);
  });

  _webTest('battery chemistry is keyed by the public key', (tester) async {
    await _connect(tester);

    expect(_connector.deviceId, _remoteId.str);
    expect(_connector.batteryDeviceKey, _connector.selfPublicKeyHex);
  });

  _webTest('a renamed radio that still advertises its old name is listed and '
      'connects under its node name', (tester) async {
    await _connect(tester);
    await _connector.setNodeName('Hilltop');
    await _connector.refreshDeviceInfo();
    await _run(tester, const Duration(milliseconds: 300));
    expect(_connector.lastRadio?.name, 'Hilltop');
    unawaited(_connector.disconnect());
    await _run(tester, const Duration(seconds: 1));

    _fake.connectHangs = true;
    await _openScanner(tester);
    await tester.tap(find.text('Scan'));
    await _run(tester, const Duration(milliseconds: 300));

    expect(find.text('Hilltop'), findsOneWidget);
    expect(find.text('MeshCore-HX01'), findsOneWidget);
    expect(_connector.state, MeshCoreConnectionState.connecting);
    expect(_connector.deviceDisplayName, 'Hilltop');
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
