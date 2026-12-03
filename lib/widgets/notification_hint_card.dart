import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show WebNotificationPermission;
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../services/app_settings_service.dart';
import '../services/notification_service.dart';
import '../storage/prefs_manager.dart';
import '../theme/mesh_theme.dart';
import 'settings_reveal.dart';

/// Web only: a card on top of the Contacts and Channels lists offering to
/// turn on notifications. Some browsers show their permission prompt only
/// right after a tap, so the app cannot ask on connect as it does on Android.
/// Shown while the browser was never asked; Turn on or close hides it for
/// good.
class NotificationHintCard extends StatefulWidget {
  const NotificationHintCard({super.key});

  static const closedPrefsKey = 'notification_hint_closed';

  @override
  State<NotificationHintCard> createState() => _NotificationHintCardState();
}

class _NotificationHintCardState extends State<NotificationHintCard> {
  bool? _closed;

  Future<void> _close() async {
    setState(() => _closed = true);
    await PrefsManager.instance.setBool(
      NotificationHintCard.closedPrefsKey,
      true,
    );
  }

  Future<void> _turnOn() async {
    try {
      // The request comes first, so the browser still counts the tap.
      await NotificationService().requestPermissions();
    } finally {
      await PrefsManager.instance.setBool(
        NotificationHintCard.closedPrefsKey,
        true,
      );
      if (mounted) setState(() => _closed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Rebuilt when the permission changes, so an answer given in App
    // Settings hides it; the value is read live from the browser.
    return ValueListenableBuilder<WebNotificationPermission?>(
      valueListenable: NotificationService().webPermissionChanges,
      builder: (context, _, _) =>
          _buildHint(context, NotificationService().webPermission),
    );
  }

  Widget _buildHint(
    BuildContext context,
    WebNotificationPermission? permission,
  ) {
    // Null on native platforms and in a browser without notifications.
    if (permission == null) return const SizedBox.shrink();
    final closed = _closed ??=
        PrefsManager.instance.getBool(NotificationHintCard.closedPrefsKey) ??
        false;
    final connected = context.select<MeshCoreConnector, bool>(
      (connector) => connector.isConnected,
    );
    final enabled = context.select<AppSettingsService, bool>(
      (service) => service.settings.notificationsEnabled,
    );
    // A landscape phone has no room for it next to the list.
    final roomy = MediaQuery.sizeOf(context).height >= 480;
    return RevealOnEnable(
      visible:
          !closed &&
          permission == WebNotificationPermission.defaultPermissions &&
          connected &&
          enabled &&
          roomy,
      child: _buildCard(context),
    );
  }

  Widget _buildCard(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final ink = scheme.onPrimaryContainer;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.4,
        ),
        child: Material(
          color: scheme.primaryContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(MeshRadii.md),
            side: BorderSide(color: scheme.primary.withValues(alpha: 0.4)),
          ),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 2, 2, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(Icons.notifications_outlined, size: 24, color: ink),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.notificationHint_title,
                        style: textTheme.titleMedium?.copyWith(
                          color: ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: ink),
                      tooltip: l10n.common_close,
                      onPressed: _close,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.notificationHint_body,
                        style: textTheme.bodyMedium?.copyWith(
                          color: ink,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 10),
                      FilledButton.icon(
                        onPressed: _turnOn,
                        icon: const Icon(Icons.notifications_active_outlined),
                        label: Text(l10n.notificationHint_turnOn),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
