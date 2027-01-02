import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/platform_info.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../helpers/radio_name.dart';
import '../l10n/l10n.dart';
import '../services/linux_ble_error_classifier.dart';
import '../utils/app_logger.dart';
import '../widgets/device_tile.dart';
import '../widgets/empty_state.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/scan_outcome_state.dart';
import '../widgets/settings_reveal.dart';
import '../helpers/snack_bar_builder.dart';
import '../utils/main_navigation.dart';

/// Bluetooth tab of the connect screen: scans for and connects to MeshCore
/// devices.
class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool _changedNavigation = false;
  String? _connectingDeviceId;
  late final MeshCoreConnector _connector;
  late final VoidCallback _connectionListener;
  BluetoothAdapterState _bluetoothState = BluetoothAdapterState.unknown;
  late StreamSubscription<BluetoothAdapterState> _bluetoothStateSubscription;

  // A started scan the user has not stopped; its end sets [_scanOutcome].
  bool _awaitingScanEnd = false;
  ScanOutcome? _scanOutcome;

  // Web: null until the browser says whether Bluetooth works. Scan shows only
  // once it does, so a Scan that cannot work never appears.
  bool? _webBluetoothSupported;

  @override
  void initState() {
    super.initState();
    _connector = Provider.of<MeshCoreConnector>(context, listen: false);

    if (PlatformInfo.isWeb) {
      unawaited(
        FlutterBluePlus.isSupported.catchError((Object _) => false).then((
          supported,
        ) {
          if (mounted) setState(() => _webBluetoothSupported = supported);
        }),
      );
    }

    _connectionListener = () {
      // ModalRoute.of needs a live element, so bail out before touching it.
      if (!mounted) return;
      if (_awaitingScanEnd &&
          _connector.state != MeshCoreConnectionState.scanning) {
        setState(() {
          _awaitingScanEnd = false;
          final error = _connector.lastScanError;
          _scanOutcome = error == null
              ? ScanOutcome.noRadios
              : scanFailureOutcome(error, _bluetoothState);
        });
      }
      final isCurrentRoute = ModalRoute.of(context)?.isCurrent ?? true;
      if (_connector.state == MeshCoreConnectionState.disconnected) {
        _changedNavigation = false;
      } else if (_connector.state == MeshCoreConnectionState.connected &&
          // A TCP auto-reconnect can finish while this tab is shown.
          (_connector.activeTransport == MeshCoreTransportType.bluetooth ||
              _connector.activeTransport == MeshCoreTransportType.tcp) &&
          isCurrentRoute &&
          !_changedNavigation) {
        _changedNavigation = true;
        navigateToMainAfterConnect(context);
      }
    };

    _connector.addListener(_connectionListener);

    _bluetoothStateSubscription = FlutterBluePlus.adapterState.listen(
      (state) {
        if (mounted) {
          setState(() {
            _bluetoothState = state;
          });
          // Cancel scan if Bluetooth turns off while scanning
          if (state != BluetoothAdapterState.on) {
            _awaitingScanEnd = false;
            unawaited(_connector.stopScan());
          }
        }
      },
      onError: (Object e) {
        appLogger.warn('Adapter state stream error: $e', tag: 'ScannerScreen');
      },
    );
  }

  @override
  void dispose() {
    _connector.removeListener(_connectionListener);
    unawaited(_bluetoothStateSubscription.cancel());
    // Only cancel a Bluetooth connection this screen started; a pending
    // auto-reconnect (state disconnected) or a USB/TCP/review link is left
    // alone, so peeking at the scanner from the main screens is harmless.
    final state = _connector.state;
    if (!_changedNavigation &&
        _connector.activeTransport == MeshCoreTransportType.bluetooth &&
        (state == MeshCoreConnectionState.connecting ||
            state == MeshCoreConnectionState.connected)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        unawaited(_connector.disconnect(manual: true));
      });
    }
    // A scan would keep the other tabs from connecting until it times out.
    if (state == MeshCoreConnectionState.scanning) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_connector.state == MeshCoreConnectionState.scanning) {
          unawaited(_connector.stopScan());
        }
      });
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Consumer<MeshCoreConnector>(
          builder: (context, connector, child) {
            return Column(
              children: [
                RevealOnEnable(
                  visible: _bluetoothState == BluetoothAdapterState.off,
                  child: _BluetoothOffBanner(
                    onEnable: PlatformInfo.isAndroid
                        ? () => FlutterBluePlus.turnOn()
                        : null,
                  ),
                ),

                // Device list
                Expanded(child: _buildDeviceList(context, connector)),
              ],
            );
          },
        ),
      ),
      floatingActionButton: PlatformInfo.isWeb && _webBluetoothSupported != true
          ? null
          : Consumer<MeshCoreConnector>(
              builder: (context, connector, child) {
                final isScanning =
                    connector.state == MeshCoreConnectionState.scanning;
                final isBluetoothOff =
                    _bluetoothState == BluetoothAdapterState.off;

                return FloatingActionButton.extended(
                  heroTag: 'scanner_ble_action',
                  onPressed: isBluetoothOff
                      ? null
                      : () {
                          HapticFeedback.lightImpact();
                          _toggleScan(connector);
                        },
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    transitionBuilder: (child, anim) =>
                        ScaleTransition(scale: anim, child: child),
                    child: isScanning
                        // Not a spinner: it would redraw the window on every
                        // screen refresh. The status chip shows activity.
                        ? const Icon(Icons.stop, key: ValueKey('scanning'))
                        : const Icon(
                            Icons.bluetooth_searching,
                            key: ValueKey('idle'),
                          ),
                  ),
                  label: Text(
                    isScanning
                        ? context.l10n.scanner_stop
                        : context.l10n.scanner_scan,
                  ),
                );
              },
            ),
    );
  }

  void _toggleScan(MeshCoreConnector connector) {
    if (connector.state == MeshCoreConnectionState.scanning) {
      _awaitingScanEnd = false;
      connector.stopScan();
    } else if (PlatformInfo.isWeb) {
      unawaited(_pickWebRadio(connector));
    } else {
      unawaited(_startScan(connector));
    }
  }

  Future<void> _startScan(MeshCoreConnector connector) async {
    setState(() => _scanOutcome = null);
    try {
      await connector.startScan();
      _awaitingScanEnd = connector.state == MeshCoreConnectionState.scanning;
    } catch (e) {
      appLogger.warn('startScan error: $e', tag: 'ScannerScreen');
      if (!mounted) return;
      setState(() => _scanOutcome = scanFailureOutcome(e, _bluetoothState));
    }
  }

  Future<void> _pickWebRadio(MeshCoreConnector connector) async {
    if (connector.state != MeshCoreConnectionState.disconnected) return;
    try {
      await connector.startScan();
    } catch (e) {
      if (mounted) {
        showDismissibleSnackBar(
          context,
          content: Text(context.l10n.scanner_connectionFailed(e.toString())),
          backgroundColor: Theme.of(context).colorScheme.error,
        );
      }
      return;
    }
    if (mounted && connector.scanResults.isNotEmpty) {
      await _connectToDevice(context, connector, connector.scanResults.first);
    }
  }

  Widget _buildDeviceList(BuildContext context, MeshCoreConnector connector) {
    // Web: the browser has Web Bluetooth but cannot use it (a flag or a policy
    // switches it off, or there is no adapter).
    if (PlatformInfo.isWeb && _webBluetoothSupported == false) {
      return PlatformInfo.supportsWebSerial
          ? EmptyState(
              icon: Icons.bluetooth_disabled,
              title: context.l10n.scanner_bluetoothWebUnsupported,
            )
          : EmptyState(
              icon: Icons.browser_not_supported_rounded,
              title: context.l10n.scanner_browserCannotConnect,
              subtitle: context.l10n.scanner_browserCannotConnectMessage,
            );
    }
    if (connector.scanResults.isEmpty) {
      // "Tap Scan" would be wrong while the browser has not answered.
      if (PlatformInfo.isWeb && _webBluetoothSupported == null) {
        return const SizedBox.shrink();
      }
      final isBluetoothOff = _bluetoothState == BluetoothAdapterState.off;
      final isScanning = connector.state == MeshCoreConnectionState.scanning;
      final outcome = _scanOutcome;
      if (outcome != null && !isBluetoothOff && !isScanning) {
        return ScanOutcomeState(key: ValueKey(outcome), outcome: outcome);
      }
      return EmptyState(
        icon: isBluetoothOff ? Icons.bluetooth_disabled : Icons.bluetooth,
        title: isBluetoothOff
            ? context.l10n.scanner_bluetoothOff
            : isScanning
            ? context.l10n.scanner_searchingDevices
            : context.l10n.scanner_tapToScan,
        subtitle: isBluetoothOff
            ? context.l10n.scanner_bluetoothOffMessage
            : null,
      );
    }

    final isConnecting = connector.state == MeshCoreConnectionState.connecting;
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(0, 8, 0, 96),
      itemCount: connector.scanResults.length,
      itemBuilder: (context, index) {
        final result = connector.scanResults[index];
        final deviceId = result.device.remoteId.toString();
        final (:name, :advertised) = scannedRadioName(
          result,
          connector.lastRadio,
        );
        return Builder(
          builder: (context) => ListEntrance(
            index: index,
            child: DeviceTile(
              name: name.isNotEmpty ? name : context.l10n.common_unknownDevice,
              advertisedName: advertised,
              // Web Bluetooth gives an opaque per-site id and no signal reading.
              id: PlatformInfo.isWeb ? null : deviceId,
              icon: Icons.router,
              rssi: PlatformInfo.isWeb ? null : result.rssi,
              isConnecting: isConnecting && _connectingDeviceId == deviceId,
              onTap: isConnecting
                  ? null
                  // The page's context: on web a failed connect can remove
                  // this entry before the message is shown.
                  : () => _connectToDevice(this.context, connector, result),
            ),
          ),
        );
      },
    );
  }

  Future<void> _connectToDevice(
    BuildContext context,
    MeshCoreConnector connector,
    ScanResult result,
  ) async {
    final name = scannedRadioName(result, connector.lastRadio).name;
    setState(() {
      _connectingDeviceId = result.device.remoteId.toString();
    });
    try {
      await connector.connect(
        result.device,
        displayName: name,
        linuxPairingPinProvider: PlatformInfo.isLinux
            ? () async {
                if (!context.mounted) return null;
                return _promptLinuxPairingPin(context, name);
              }
            : null,
      );
    } catch (e) {
      final errorText = e.toString();
      final suppressTransientLinuxConnectError =
          PlatformInfo.isLinux &&
          connector.isAutoReconnectScheduled &&
          isLinuxBleConnectFailureText(errorText);
      if (suppressTransientLinuxConnectError) {
        appLogger.info(
          'Suppressing transient Linux connect error while auto-reconnect is active: $e',
          tag: 'ScannerScreen',
        );
        return;
      }
      if (context.mounted) {
        final l10n = context.l10n;
        showDismissibleSnackBar(
          context,
          content: Text(switch (e) {
            WebBluetoothConnectException(
              failure: WebBluetoothFailure.noAnswer,
            ) =>
              l10n.scanner_webNoAnswer,
            WebBluetoothConnectException(
              failure: WebBluetoothFailure.forgotten,
            ) =>
              l10n.scanner_webPickAgain,
            WebBluetoothConnectException() => l10n.scanner_webPairingFailed,
            _ => l10n.scanner_connectionFailed(e.toString()),
          }),
          backgroundColor: Theme.of(context).colorScheme.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _connectingDeviceId = null;
        });
      }
    }
  }

  Future<String?> _promptLinuxPairingPin(
    BuildContext context,
    String deviceName,
  ) async {
    final l10n = context.l10n;
    var pinValue = '';
    var obscure = true;
    appLogger.info(
      'Showing Linux BLE pairing PIN prompt for $deviceName',
      tag: 'ScannerScreen',
    );
    final pin = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            return AlertDialog(
              title: Text(l10n.scanner_linuxPairingPinTitle),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.scanner_linuxPairingPinPrompt(deviceName)),
                    const SizedBox(height: 12),
                    TextField(
                      autofocus: true,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      obscureText: obscure,
                      enableSuggestions: false,
                      autocorrect: false,
                      onChanged: (value) {
                        pinValue = value.trim();
                      },
                      onSubmitted: (value) {
                        Navigator.of(dialogContext).pop(value.trim());
                      },
                      decoration: InputDecoration(
                        suffixIcon: IconButton(
                          onPressed: () {
                            setDialogState(() {
                              obscure = !obscure;
                            });
                          },
                          icon: Icon(
                            obscure ? Icons.visibility : Icons.visibility_off,
                          ),
                          tooltip: obscure
                              ? l10n.scanner_linuxPairingShowPin
                              : l10n.scanner_linuxPairingHidePin,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(null),
                  child: Text(l10n.common_cancel),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(dialogContext).pop(pinValue),
                  child: Text(l10n.common_connect),
                ),
              ],
            );
          },
        );
      },
    );
    if (pin == null) {
      appLogger.info(
        'Linux BLE pairing PIN prompt cancelled for $deviceName',
        tag: 'ScannerScreen',
      );
      return null;
    }
    appLogger.info(
      'Linux BLE pairing PIN prompt completed for $deviceName',
      tag: 'ScannerScreen',
    );
    return pin;
  }
}

// ── Private sub-widgets ────────────────────────────────────────────────────

/// Bluetooth-off warning banner — styled as an alert MeshCard.
class _BluetoothOffBanner extends StatelessWidget {
  final VoidCallback? onEnable;

  const _BluetoothOffBanner({this.onEnable});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return MeshCard(
      color: scheme.error.withValues(alpha: 0.08),
      borderColor: scheme.error.withValues(alpha: 0.35),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(Icons.bluetooth_disabled, size: 20, color: scheme.error),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.l10n.scanner_bluetoothOff,
                  style: TextStyle(
                    color: scheme.error,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.l10n.scanner_bluetoothOffMessage,
                  style: TextStyle(color: scheme.error, fontSize: 14),
                ),
              ],
            ),
          ),
          if (onEnable != null) ...[
            const SizedBox(width: 8),
            TextButton(
              onPressed: onEnable,
              child: Text(context.l10n.scanner_enableBluetooth),
            ),
          ],
        ],
      ),
    );
  }
}
