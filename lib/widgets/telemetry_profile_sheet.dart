import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/telemetry_label_profile.dart';
import '../services/telemetry_profile_service.dart';

/// Lets the user pick the telemetry label profile for one contact:
/// automatic (by firmware), none, or a specific profile.
Future<void> showTelemetryProfileSheet(
  BuildContext context, {
  required String contactKeyHex,
  TelemetryProfileService? service,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => TelemetryProfileSheet(
      contactKeyHex: contactKeyHex,
      service: service ?? TelemetryProfileService.instance,
    ),
  );
}

class TelemetryProfileSheet extends StatelessWidget {
  const TelemetryProfileSheet({
    super.key,
    required this.contactKeyHex,
    required this.service,
  });

  final String contactKeyHex;
  final TelemetryProfileService service;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: service,
      builder: (context, _) => _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final overrideId = service.overrideFor(contactKeyHex);
    final firmware = service.firmwareVersionFor(contactKeyHex);
    final automatic = service.automaticProfileFor(contactKeyHex);
    final profiles = service.profiles;
    // An override naming a profile that is gone acts as automatic.
    final selected =
        overrideId == null ||
            (overrideId != TelemetryProfileService.noneId &&
                !profiles.any((p) => p.id == overrideId))
        ? null
        : overrideId;

    Widget option({
      required String? value,
      required String title,
      String? subtitle,
      Widget? trailing,
    }) {
      final isSelected = selected == value;
      return ListTile(
        leading: Icon(
          isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
          color: isSelected ? theme.colorScheme.primary : null,
        ),
        title: Text(title),
        subtitle: subtitle == null
            ? null
            : Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: trailing,
        selected: isSelected,
        onTap: () => service.setOverride(contactKeyHex, value),
      );
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 4),
              child: Text(
                l10n.telemetryProfile_title,
                style: theme.textTheme.titleLarge,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                firmware == null
                    ? l10n.telemetryProfile_firmwareUnknown
                    : l10n.telemetryProfile_firmware(firmware),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            option(
              value: null,
              title: l10n.telemetryProfile_automatic,
              subtitle: automatic == null
                  ? l10n.telemetryProfile_automaticNoMatch
                  : l10n.telemetryProfile_automaticMatched(automatic.name),
            ),
            option(
              value: TelemetryProfileService.noneId,
              title: l10n.telemetryProfile_none,
              subtitle: l10n.telemetryProfile_noneSubtitle,
            ),
            for (final profile in profiles)
              option(
                value: profile.id,
                title: profile.name,
                subtitle: _profileSubtitle(profile),
              ),
          ],
        ),
      ),
    );
  }

  String? _profileSubtitle(TelemetryLabelProfile profile) {
    final parts = [
      if (profile.profileVersion != null) profile.profileVersion!,
      if (profile.description != null) profile.description!,
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }
}
