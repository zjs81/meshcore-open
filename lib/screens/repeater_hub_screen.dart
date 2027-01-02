import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:provider/provider.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../l10n/contact_localization.dart';
import '../services/app_settings_service.dart';
import '../services/repeater_version_probe.dart';
import '../theme/mesh_theme.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/radio_disconnected_banner.dart';
import 'repeater_device_info_screen.dart';
import 'repeater_status_screen.dart';
import 'repeater_cli_screen.dart';
import 'repeater_settings_screen.dart';
import 'telemetry_screen.dart';
import 'neighbors_screen.dart';

class RepeaterHubScreen extends StatelessWidget {
  final Contact repeater;
  final String password;
  final bool isAdmin;

  const RepeaterHubScreen({
    super.key,
    required this.repeater,
    required this.password,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final settingsService = context.watch<AppSettingsService>();
    final connector = context.watch<MeshCoreConnector>();
    final liveRepeater =
        connector.getContactByPubKeyHex(repeater.publicKeyHex) ?? repeater;
    final chemistry = settingsService.batteryChemistryForRepeater(
      liveRepeater.publicKeyHex,
    );
    final showDeviceInfo = liveRepeater.type != advTypeRoom || isAdmin;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          liveRepeater.type == advTypeRepeater
              ? (isAdmin ? l10n.repeater_management : l10n.repeater_guest)
              : (isAdmin ? l10n.room_management : l10n.room_guest),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            const RadioDisconnectedBanner(),
            // Reads 'ver' once so telemetry label profiles can auto-apply.
            if (isAdmin && liveRepeater.type == advTypeRepeater)
              RepeaterVersionProbeOnOpen(repeater: liveRepeater),
            // ── Identity card ─────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
              child: MeshCard(
                margin: EdgeInsets.zero,
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    AvatarCircle(
                      name: liveRepeater.name,
                      size: 52,
                      color: MeshPalette.warn,
                      icon: Icons.cell_tower,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            liveRepeater.name,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            liveRepeater.shortPubKeyHex,
                            style: MeshTheme.mono(
                              fontSize: 13,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            liveRepeater.pathLabel(
                              l10n,
                              pathHashByteWidth: connector.pathHashByteWidth,
                            ),
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                          if (liveRepeater.hasLocation) ...[
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 16,
                                  color: scheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 3),
                                Expanded(
                                  child: Text(
                                    '${liveRepeater.latitude?.toStringAsFixed(4)}, '
                                    '${liveRepeater.longitude?.toStringAsFixed(4)}',
                                    style: MeshTheme.mono(
                                      fontSize: 13,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                    StatusChip(
                      label: isAdmin
                          ? l10n.repeater_roleAdmin
                          : l10n.repeater_roleGuest,
                      color: isAdmin ? scheme.primary : scheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),

            // ── Battery chemistry (admin only) ─────────────────────────────
            if (isAdmin) ...[
              SectionHeader(l10n.appSettings_batteryChemistry),
              MeshCard(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                child: DropdownButtonFormField<String>(
                  initialValue: chemistry,
                  isExpanded: true,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.battery_full, size: 18),
                    labelText: l10n.appSettings_batteryChemistry,
                  ),
                  onChanged: (value) {
                    if (value == null) return;
                    settingsService.setBatteryChemistryForRepeater(
                      liveRepeater.publicKeyHex,
                      value,
                    );
                  },
                  items: [
                    DropdownMenuItem(
                      value: 'nmc',
                      child: Text(l10n.appSettings_batteryNmc),
                    ),
                    DropdownMenuItem(
                      value: 'lifepo4',
                      child: Text(l10n.appSettings_batteryLifepo4),
                    ),
                    DropdownMenuItem(
                      value: 'lipo',
                      child: Text(l10n.appSettings_batteryLipo),
                    ),
                    DropdownMenuItem(
                      value: 'lipo_hv',
                      child: Text(l10n.appSettings_batteryLipoHv),
                    ),
                  ],
                ),
              ),
            ],

            // ── Tools ──────────────────────────────────────────────────────
            SectionHeader(
              isAdmin
                  ? l10n.repeater_managementTools
                  : l10n.repeater_guestTools,
            ),

            // Rooms share their firmware and operator info only with admins.
            if (showDeviceInfo)
              _HubActionTile(
                index: 0,
                icon: Icons.info_outline,
                title: l10n.settings_deviceInfo,
                subtitle: l10n.repeater_deviceInfoSubtitle,
                accentColor: scheme.onSurfaceVariant,
                onTap: () {
                  HapticFeedback.selectionClick();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RepeaterDeviceInfoScreen(
                        repeater: liveRepeater,
                        isAdmin: isAdmin,
                      ),
                    ),
                  );
                },
              ),

            _HubActionTile(
              index: 1,
              icon: Icons.analytics,
              title: l10n.repeater_status,
              subtitle: l10n.repeater_statusSubtitle,
              accentColor: MeshPalette.blue,
              onTap: () {
                HapticFeedback.selectionClick();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RepeaterStatusScreen(
                      repeater: liveRepeater,
                      password: password,
                    ),
                  ),
                );
              },
            ),

            _HubActionTile(
              index: 2,
              icon: Icons.bar_chart_sharp,
              title: l10n.repeater_telemetry,
              subtitle: l10n.repeater_telemetrySubtitle,
              accentColor: MeshPalette.magenta,
              onTap: () {
                HapticFeedback.selectionClick();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        TelemetryScreen(contact: liveRepeater),
                  ),
                );
              },
            ),

            if (liveRepeater.type != advTypeRoom)
              _HubActionTile(
                index: 3,
                icon: Icons.group,
                title: l10n.repeater_neighbors,
                subtitle: l10n.repeater_neighborsSubtitle,
                accentColor: MeshPalette.signal,
                onTap: () {
                  HapticFeedback.selectionClick();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NeighborsScreen(
                        repeater: liveRepeater,
                        password: password,
                      ),
                    ),
                  );
                },
              ),

            if (isAdmin) ...[
              _HubActionTile(
                index: 4,
                icon: Icons.terminal,
                title: l10n.repeater_cli,
                subtitle: l10n.repeater_cliSubtitle,
                accentColor: MeshPalette.warn,
                onTap: () {
                  HapticFeedback.selectionClick();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RepeaterCliScreen(
                        repeater: liveRepeater,
                        password: password,
                      ),
                    ),
                  );
                },
              ),
              _HubActionTile(
                index: 5,
                icon: Icons.settings,
                title: l10n.repeater_settings,
                subtitle: l10n.repeater_settingsSubtitle,
                accentColor: MeshPalette.alert,
                onTap: () {
                  HapticFeedback.selectionClick();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RepeaterSettingsScreen(
                        repeater: liveRepeater,
                        password: password,
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _HubActionTile extends StatelessWidget {
  final int index;
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;

  const _HubActionTile({
    required this.index,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return ListEntrance(
      index: index,
      child: Semantics(
        button: true,
        child: MeshCard(
          onTap: onTap,
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(MeshRadii.md),
                  border: Border.all(color: accentColor.withValues(alpha: 0.3)),
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 22, color: accentColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: scheme.onSurfaceVariant,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
