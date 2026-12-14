import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../helpers/snack_bar_builder.dart';
import '../l10n/l10n.dart';
import '../models/telemetry_label_profile.dart';
import '../services/telemetry_profile_service.dart';
import '../utils/telemetry_profile_file.dart';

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
    final active = service.profileFor(contactKeyHex);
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
            if (profiles.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
                child: Text(
                  l10n.telemetryProfile_empty,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            for (final profile in profiles)
              option(
                value: profile.id,
                title: profile.name,
                subtitle: _profileSubtitle(
                  profile,
                  imported: service.isImported(profile.id),
                  importedTag: l10n.telemetryProfile_importedTag,
                ),
                trailing: service.isImported(profile.id)
                    ? IconButton(
                        icon: const Icon(Icons.delete_outline),
                        tooltip: l10n.telemetryProfile_remove,
                        onPressed: () => service.removeImported(profile.id),
                      )
                    : null,
              ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.end,
                children: [
                  OutlinedButton.icon(
                    icon: const Icon(Icons.content_paste),
                    label: Text(l10n.telemetryProfile_import),
                    onPressed: () => _import(context),
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.folder_open_outlined),
                    label: Text(l10n.telemetryProfile_importFile),
                    onPressed: () => _importFile(context),
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.copy),
                    label: Text(l10n.telemetryProfile_export),
                    onPressed: active == null
                        ? null
                        : () => _export(context, active),
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.save_alt),
                    label: Text(l10n.telemetryProfile_exportFile),
                    onPressed: active == null
                        ? null
                        : () => _exportFile(context, active),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _export(
    BuildContext context,
    TelemetryLabelProfile profile,
  ) async {
    final message = context.l10n.telemetryProfile_exported(profile.name);
    await Clipboard.setData(ClipboardData(text: service.exportJson(profile)));
    if (!context.mounted) return;
    showDismissibleSnackBar(context, content: Text(message));
  }

  Future<void> _importFile(BuildContext context) async {
    final l10n = context.l10n;
    try {
      final imported = await importTelemetryProfileFile(service);
      if (imported == null || !context.mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(l10n.telemetryProfile_imported(imported.name)),
      );
    } catch (e) {
      if (!context.mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(
          l10n.telemetryProfile_importFailed(
            e is FormatException ? e.message : e.toString(),
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }

  Future<void> _exportFile(
    BuildContext context,
    TelemetryLabelProfile profile,
  ) async {
    final l10n = context.l10n;
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null || !box.hasSize
        ? null
        : box.localToGlobal(Offset.zero) & box.size;
    try {
      final where = await exportTelemetryProfileFile(
        service,
        profile,
        sharePositionOrigin: origin,
      );
      if (where == null || !context.mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(l10n.telemetryProfile_saved(where)),
      );
    } catch (e) {
      if (!context.mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(l10n.telemetryProfile_saveFailed(e.toString())),
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }

  Future<void> _import(BuildContext context) async {
    final imported = await showDialog<TelemetryLabelProfile>(
      context: context,
      builder: (_) => _ImportProfileDialog(service: service),
    );
    if (imported == null || !context.mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.telemetryProfile_imported(imported.name)),
    );
  }

  String? _profileSubtitle(
    TelemetryLabelProfile profile, {
    required bool imported,
    required String importedTag,
  }) {
    final parts = [
      if (imported) importedTag,
      if (profile.profileVersion != null) profile.profileVersion!,
      if (profile.description != null) profile.description!,
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }
}

/// Paste box for a profile's JSON; pops the imported profile.
class _ImportProfileDialog extends StatefulWidget {
  const _ImportProfileDialog({required this.service});

  final TelemetryProfileService service;

  @override
  State<_ImportProfileDialog> createState() => _ImportProfileDialogState();
}

class _ImportProfileDialogState extends State<_ImportProfileDialog> {
  final TextEditingController _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    try {
      final profile = await widget.service.importJson(_controller.text);
      if (mounted) Navigator.of(context).pop(profile);
    } on FormatException catch (e) {
      setState(() => _error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.telemetryProfile_import),
      content: SizedBox(
        width: 480,
        child: TextField(
          controller: _controller,
          minLines: 6,
          maxLines: 12,
          style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
          decoration: InputDecoration(
            hintText: l10n.telemetryProfile_importHint,
            errorText: _error,
            errorMaxLines: 4,
            border: const OutlineInputBorder(),
          ),
          onChanged: (_) {
            if (_error != null) setState(() => _error = null);
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.common_cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l10n.telemetryProfile_import),
        ),
      ],
    );
  }
}
