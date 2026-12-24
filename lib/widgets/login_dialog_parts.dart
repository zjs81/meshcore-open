import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/contact_localization.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../theme/mesh_theme.dart';
import 'mesh_ui.dart';
import 'routing_sheet.dart';

/// Why a repeater or room login did not go through.
enum LoginProblem { passwordRejected, noAnswer, notSent }

/// The reason a login failed, with the routing controls when nothing answered.
class LoginProblemMessage extends StatelessWidget {
  final LoginProblem problem;
  final Contact contact;

  const LoginProblemMessage({
    super.key,
    required this.problem,
    required this.contact,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final error = theme.colorScheme.error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          liveRegion: true,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error, size: 20, color: error),
              const SizedBox(width: 8),
              Expanded(
                child: Text(switch (problem) {
                  LoginProblem.passwordRejected => l10n.login_passwordRejected,
                  LoginProblem.noAnswer => l10n.login_noAnswer,
                  LoginProblem.notSent => l10n.login_notSent,
                }, style: theme.textTheme.bodyMedium?.copyWith(color: error)),
              ),
            ],
          ),
        ),
        if (problem == LoginProblem.noAnswer) ...[
          const SizedBox(height: 8),
          LoginRoutingControls(contact: contact),
        ],
      ],
    );
  }
}

/// Auto or flood routing for [contact], its current path, and Manage Paths.
class LoginRoutingControls extends StatelessWidget {
  final Contact contact;

  const LoginRoutingControls({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final connector = context.watch<MeshCoreConnector>();
    final isFloodMode = contact.pathOverride == -1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.login_routing,
                style: MeshTheme.accentLabel(
                  color: scheme.onSurfaceVariant,
                  fontSize: 13,
                ),
              ),
            ),
            PopupMenuButton<String>(
              icon: Icon(isFloodMode ? Icons.waves : Icons.route),
              tooltip: l10n.login_routingMode,
              onSelected: (mode) => connector.setPathOverride(
                contact,
                pathLen: mode == 'flood' ? -1 : null,
              ),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'auto',
                  child: MeshMenuItemRow(
                    icon: Icons.auto_mode,
                    label: l10n.login_autoUseSavedPath,
                    iconColor: !isFloodMode ? scheme.primary : null,
                    selected: !isFloodMode,
                  ),
                ),
                PopupMenuItem(
                  value: 'flood',
                  child: MeshMenuItemRow(
                    icon: Icons.waves,
                    label: l10n.login_forceFloodMode,
                    iconColor: isFloodMode ? scheme.primary : null,
                    selected: isFloodMode,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          contact.pathLabel(
            l10n,
            pathHashByteWidth: connector.pathHashByteWidth,
          ),
          style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: () => ContactRoutingSheet.show(context, contact: contact),
          icon: const Icon(Icons.timeline, size: 18),
          label: Text(l10n.login_managePaths),
        ),
      ],
    );
  }
}

/// Shown instead of the form while the saved password is being tried.
class SavedPasswordLoginProgress extends StatelessWidget {
  final int attempt;
  final int maxAttempts;

  const SavedPasswordLoginProgress({
    super.key,
    required this.attempt,
    required this.maxAttempts,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return SingleChildScrollView(
      child: Row(
        children: [
          const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  liveRegion: true,
                  child: Text(
                    l10n.login_usingSavedPassword,
                    style: textTheme.bodyLarge,
                  ),
                ),
                if (attempt > 0)
                  Text(
                    l10n.login_attempt(attempt, maxAttempts),
                    style: textTheme.bodyMedium,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
