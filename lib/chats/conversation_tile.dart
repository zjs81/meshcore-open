import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/app_settings_service.dart' show ChannelNotificationMode;
import '../services/notification_service.dart';
import '../theme/mesh_theme.dart';
import '../utils/platform_info.dart';
import '../widgets/channel_notification_mode_sheet.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/unread_badge.dart';
import 'conversation.dart';
import 'conversation_avatar.dart';

/// Name, picture, last message, its age and the unread count.
class ConversationTile extends StatelessWidget {
  final Conversation conversation;

  /// Age of the last message. Passed in because it changes while the
  /// conversation does not.
  final String? timeLabel;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const ConversationTile({
    super.key,
    required this.conversation,
    required this.timeLabel,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final contact = conversation.contact;
    final unread = conversation.unread;
    final showMode =
        conversation.notificationMode != ChannelNotificationMode.all &&
        NotificationService().isSupported;
    return MeshCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      onTap: onTap,
      onLongPress: onLongPress,
      onSecondaryTap: PlatformInfo.usesDesktopInput ? onLongPress : null,
      child: Row(
        children: [
          if (contact != null)
            ContactAvatar(contact: contact)
          else
            ChannelAvatar(
              name: conversation.name,
              type: conversation.channelType!,
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        conversation.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: unread > 0
                              ? FontWeight.w700
                              : FontWeight.w600,
                        ),
                      ),
                    ),
                    if (conversation.pinned) ...[
                      const SizedBox(width: 6),
                      Icon(
                        Icons.push_pin,
                        size: 18,
                        color: scheme.onSurfaceVariant,
                        semanticLabel: context.l10n.chats_pinned,
                      ),
                    ],
                    if (timeLabel != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        timeLabel!,
                        style: MeshTheme.mono(
                          fontSize: 13,
                          fontWeight: unread > 0 ? FontWeight.w700 : null,
                          color: unread > 0
                              ? scheme.onSurface
                              : scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        conversation.preview,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: unread > 0
                              ? scheme.onSurface
                              : scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    if (showMode) ...[
                      const SizedBox(width: 8),
                      Icon(
                        channelNotificationModeIcon(
                          conversation.notificationMode,
                        ),
                        size: 18,
                        color: scheme.onSurfaceVariant,
                        semanticLabel: channelNotificationModeLabel(
                          context,
                          conversation.notificationMode,
                        ),
                      ),
                    ],
                    if (unread > 0) ...[
                      const SizedBox(width: 8),
                      UnreadBadge(count: unread),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
