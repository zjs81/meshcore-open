import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../helpers/snack_bar_builder.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../services/app_lock_service.dart';
import '../services/app_settings_service.dart';
import '../utils/platform_info.dart';
import 'mesh_nav_tile.dart';
import 'mesh_ui.dart';
import 'settings_reveal.dart';

/// App Settings card that turns the app lock on and sets its delay, or points
/// to the system's own lock where there is one.
class AppLockSettingsSection extends StatelessWidget {
  const AppLockSettingsSection({super.key});

  static String _delayLabel(AppLocalizations l10n, Duration delay) {
    if (delay == Duration.zero) return l10n.appLock_immediately;
    return delay.inMinutes < 60
        ? l10n.appLock_afterMinutes(delay.inMinutes)
        : l10n.appLock_afterHours(delay.inHours);
  }

  Future<void> _toggle(BuildContext context, bool value) async {
    final lock = context.read<AppLockService>();
    if (!value) return lock.disable();
    final answer = await lock.enable(context.l10n);
    if (!context.mounted) return;
    final problem = switch (answer) {
      AppLockAnswer.noScreenLock => context.l10n.appLock_noScreenLock,
      AppLockAnswer.tooManyAttempts => context.l10n.appLock_tooManyAttempts,
      AppLockAnswer.accepted || AppLockAnswer.refused => null,
    };
    if (problem != null) {
      showDismissibleSnackBar(context, content: Text(problem));
    }
  }

  void _pickDelay(BuildContext context) {
    final settings = context.read<AppSettingsService>();
    showMeshSheet<void>(
      context,
      builder: (sheetContext) {
        final l10n = sheetContext.l10n;
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BottomSheetHeader(title: l10n.appLock_delay),
              for (final delay in AppLockService.delays)
                MeshSheetOption(
                  label: _delayLabel(l10n, delay),
                  selected: delay == settings.settings.appLockDelay,
                  onTap: () {
                    settings.setAppLockDelay(delay);
                    Navigator.pop(sheetContext);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = context.watch<AppSettingsService>().settings;
    final lock = context.read<AppLockService>();
    if (!lock.isOffered) {
      if (PlatformInfo.isAndroid) {
        return MeshNavTile(
          icon: Icons.lock_outline,
          title: l10n.appLock_enable,
          subtitle: l10n.appLock_systemAndroid,
          onTap: lock.openSystemLock,
        );
      }
      // iOS has no page that an app could open for this.
      return ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        leading: const Icon(Icons.lock_outline, size: 24),
        title: Text(l10n.appLock_enable),
        subtitle: Text(l10n.appLock_systemIos),
      );
    }
    return Column(
      children: [
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          secondary: const Icon(Icons.lock_outline, size: 24),
          title: Text(l10n.appLock_enable),
          subtitle: Text(l10n.appLock_enableSubtitle),
          value: settings.appLockEnabled,
          onChanged: (value) => _toggle(context, value),
        ),
        SettingsReveal(
          visible: settings.appLockEnabled,
          children: [
            MeshNavTile(
              icon: Icons.timer_outlined,
              title: l10n.appLock_delay,
              subtitle: _delayLabel(l10n, settings.appLockDelay),
              onTap: () => _pickDelay(context),
            ),
          ],
        ),
      ],
    );
  }
}
