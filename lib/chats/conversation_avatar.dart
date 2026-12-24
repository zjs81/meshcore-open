import 'package:flutter/material.dart';

import '../connector/meshcore_protocol.dart';
import '../models/channel.dart';
import '../models/contact.dart';
import '../theme/mesh_theme.dart';
import '../utils/emoji_utils.dart';
import '../widgets/contact_visuals.dart';
import '../widgets/mesh_ui.dart';

const double _size = 42;

/// List picture of a contact: the emoji in its name, else its initials or
/// node-type icon.
class ContactAvatar extends StatelessWidget {
  final Contact contact;

  const ContactAvatar({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final emoji = firstEmoji(contact.displayName);
    if (emoji != null) {
      return Container(
        width: _size,
        height: _size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: scheme.surfaceContainerHigh,
          border: Border.all(color: scheme.outlineVariant),
        ),
        alignment: Alignment.center,
        child: Text(emoji, style: const TextStyle(fontSize: 20)),
      );
    }
    return AvatarCircle(
      name: contact.displayName,
      size: _size,
      color: contact.type == advTypeChat
          ? null
          : contactTypeColor(contact.type),
      iconSlot: contactTypeIconSlot(contact.type),
    );
  }
}

/// List icon of a channel, by its type.
class ChannelAvatar extends StatelessWidget {
  final String name;
  final ChannelType type;

  const ChannelAvatar({super.key, required this.name, required this.type});

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (type) {
      ChannelType.communityPublic ||
      ChannelType.communityHashtag => (Icons.groups, MeshPalette.magenta),
      ChannelType.public => (Icons.public, MeshPalette.signal),
      ChannelType.hashtag => (Icons.tag, MeshPalette.warn),
      ChannelType.private => (Icons.lock, MeshPalette.blue),
    };
    final avatar = AvatarCircle(
      name: name,
      size: _size,
      color: color,
      icon: icon,
    );
    if (!Channel.isCommunityChannel(type)) return avatar;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        avatar,
        Positioned(
          right: -2,
          bottom: -2,
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: MeshPalette.magenta,
              shape: BoxShape.circle,
              border: Border.all(
                color: Theme.of(context).colorScheme.surfaceContainerLow,
                width: 2,
              ),
            ),
            child: const Icon(Icons.people, size: 8, color: MeshPalette.ink),
          ),
        ),
      ],
    );
  }
}
