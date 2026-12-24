import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../utils/radio_actions.dart';
import 'mesh_nav_tile.dart';
import 'mesh_ui.dart';

/// Offers the reboot that saved settings need before the radio uses them.
/// Shown on a settings page after such a save; asks to confirm first.
class RebootToApplyCard extends StatefulWidget {
  /// The radio got the command and dropped the link.
  final VoidCallback onRebooted;

  const RebootToApplyCard({super.key, required this.onRebooted});

  @override
  State<RebootToApplyCard> createState() => _RebootToApplyCardState();
}

class _RebootToApplyCardState extends State<RebootToApplyCard> {
  bool _rebooting = false;

  Future<void> _reboot() async {
    final connector = context.read<MeshCoreConnector>();
    if (!await confirmRadioReboot(context, connector) || !mounted) return;
    // No reply comes; busy until the radio drops off, at most 15 s.
    setState(() => _rebooting = true);
    await waitForConnector(
      connector,
      () => !connector.isConnected,
      timeout: const Duration(seconds: 15),
    );
    if (!mounted) return;
    setState(() => _rebooting = false);
    widget.onRebooted();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final connected = context.select<MeshCoreConnector, bool>(
      (c) => c.isConnected,
    );
    final color = connected ? Theme.of(context).colorScheme.tertiary : null;
    return MeshCard(
      padding: EdgeInsets.zero,
      child: MeshNavTile(
        icon: Icons.restart_alt,
        title: l10n.settings_rebootDevice,
        subtitle: l10n.settings_rebootToApply,
        titleColor: color,
        iconColor: color,
        busy: _rebooting && connected,
        onTap: connected ? _reboot : null,
      ),
    );
  }
}
