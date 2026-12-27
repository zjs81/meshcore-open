import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

import '../l10n/l10n.dart';
import '../utils/platform_info.dart';
import 'empty_state.dart';

/// How the last Bluetooth scan ended without a radio to show.
enum ScanOutcome { noRadios, failed, notAllowed, locationOff }

ScanOutcome scanFailureOutcome(
  Object error,
  BluetoothAdapterState bluetoothState,
) {
  final message = error.toString().toLowerCase();
  // Android 11 and older cannot scan while Location is off.
  if (message.contains('location services')) return ScanOutcome.locationOff;
  // Apple reports a missing permission as the adapter state, Android in the
  // scan error.
  return bluetoothState == BluetoothAdapterState.unauthorized ||
          message.contains('permission')
      ? ScanOutcome.notAllowed
      : ScanOutcome.failed;
}

class ScanOutcomeState extends StatelessWidget {
  final ScanOutcome outcome;

  const ScanOutcomeState({super.key, required this.outcome});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (icon, title, hints) = switch (outcome) {
      ScanOutcome.noRadios => (
        Icons.search_off,
        l10n.scanner_noRadiosTitle,
        [
          (Icons.power_settings_new, l10n.scanner_checkRadioOn),
          (Icons.phonelink, l10n.scanner_checkNotInUse),
          (Icons.bluetooth, l10n.scanner_checkBluetoothAllowed),
        ],
      ),
      ScanOutcome.failed => (
        Icons.error_outline,
        l10n.scanner_scanFailedTitle,
        [(Icons.bluetooth, l10n.scanner_scanFailedMessage)],
      ),
      ScanOutcome.locationOff => (
        Icons.location_off_outlined,
        l10n.scanner_scanFailedTitle,
        [(Icons.location_on_outlined, l10n.scanner_locationOffMessage)],
      ),
      ScanOutcome.notAllowed => (
        Icons.lock_outline,
        l10n.scanner_notAllowedTitle,
        [
          (
            Icons.settings,
            PlatformInfo.isAndroid
                ? l10n.scanner_notAllowedAndroidMessage
                : l10n.scanner_notAllowedMessage,
          ),
        ],
      ),
    };
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: EmptyState(
        icon: icon,
        title: title,
        action: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            children: [
              for (final (hintIcon, hint) in hints)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(hintIcon, size: 24, color: scheme.onSurfaceVariant),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          hint,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ),
              // Lets the last line scroll clear of the Scan button.
              const SizedBox(height: 72),
            ],
          ),
        ),
      ),
    );
  }
}
