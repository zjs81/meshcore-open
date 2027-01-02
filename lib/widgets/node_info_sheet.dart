import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../l10n/app_localizations.dart';
import '../l10n/contact_localization.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../screens/chat_screen.dart';
import '../screens/repeater_hub_screen.dart';
import '../theme/mesh_theme.dart';
import '../utils/radio_guard.dart';
import 'contact_actions.dart';
import 'contact_visuals.dart';
import 'mesh_ui.dart';
import 'repeater_login_dialog.dart';
import 'room_login_dialog.dart';
import '../theme/theme_icons.dart';

/// Map accent colour for a node type.
Color mapNodeTypeColor(int type) {
  switch (type) {
    case advTypeChat:
      return MapPalette.selected;
    case advTypeRepeater:
      return MapPalette.repeater;
    case advTypeRoom:
      return MapPalette.router;
    case advTypeSensor:
      return MapPalette.sensor;
    default:
      return MapPalette.offline;
  }
}

/// Map icon for a node type.
IconData mapNodeTypeIcon(int type) {
  switch (type) {
    case advTypeChat:
      return Icons.person;
    case advTypeRepeater:
      return Icons.router;
    case advTypeRoom:
      return Icons.meeting_room;
    case advTypeSensor:
      return Icons.sensors;
    default:
      return Icons.device_unknown;
  }
}

String formatNodeLastSeen(AppLocalizations l10n, DateTime lastSeen) {
  final difference = DateTime.now().difference(lastSeen);
  if (difference.inSeconds < 60) {
    return l10n.time_justNow;
  } else if (difference.inMinutes < 60) {
    return l10n.time_minutesAgo(difference.inMinutes);
  } else if (difference.inHours < 24) {
    return l10n.time_hoursAgo(difference.inHours);
  } else {
    return l10n.time_daysAgo(difference.inDays);
  }
}

/// Label above a selectable mono value, as used in node detail sheets.
class NodeInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const NodeInfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          SelectableText(
            value,
            style: MeshTheme.mono(fontSize: 13, color: scheme.onSurface),
          ),
        ],
      ),
    );
  }
}

/// Repeater login, then the repeater hub on success.
void showRepeaterLoginDialog(BuildContext context, Contact repeater) {
  if (!ensureRadioConnected(context)) return;
  showDialog(
    context: context,
    builder: (dialogContext) => RepeaterLoginDialog(
      repeater: repeater,
      onLogin: (password, isAdmin) {
        final connector = context.read<MeshCoreConnector>();
        final liveRepeater =
            connector.getContactByPubKeyHex(repeater.publicKeyHex) ?? repeater;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RepeaterHubScreen(
              repeater: liveRepeater,
              password: password,
              isAdmin: isAdmin,
            ),
          ),
        );
      },
    ),
  );
}

/// Room login, then the room chat (or the hub when [manage] is set).
void showRoomLoginDialog(
  BuildContext context,
  Contact room, {
  bool manage = false,
}) {
  if (!ensureRadioConnected(context)) return;
  showDialog(
    context: context,
    builder: (dialogContext) => RoomLoginDialog(
      room: room,
      onLogin: (password, isAdmin) {
        final connector = context.read<MeshCoreConnector>();
        final liveRoom =
            connector.getContactByPubKeyHex(room.publicKeyHex) ?? room;
        final unread = connector.getUnreadCountForContactKey(room.publicKeyHex);
        connector.markContactRead(room.publicKeyHex);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => manage
                ? RepeaterHubScreen(
                    repeater: liveRoom,
                    password: password,
                    isAdmin: isAdmin,
                  )
                : ChatScreen(contact: liveRoom, initialUnreadCount: unread),
          ),
        );
      },
    ),
  );
}

/// What is known about a contact: path, location, last seen and key.
class ContactInfoRows extends StatelessWidget {
  final Contact contact;
  final LatLng? guessedPosition;
  final bool showType;

  const ContactInfoRows({
    super.key,
    required this.contact,
    this.guessedPosition,
    this.showType = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final guess = guessedPosition;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showType)
          NodeInfoRow(label: l10n.chat_type, value: contact.typeLabel(l10n)),
        NodeInfoRow(
          label: l10n.map_path,
          value: contact.pathLabel(
            l10n,
            pathHashByteWidth: context
                .read<MeshCoreConnector>()
                .pathHashByteWidth,
          ),
        ),
        if (contact.hasLocation)
          NodeInfoRow(
            label: l10n.map_location,
            value:
                '${contact.latitude!.toStringAsFixed(6)}, ${contact.longitude!.toStringAsFixed(6)}',
          )
        else if (guess != null)
          NodeInfoRow(
            label: l10n.map_estLocation,
            value:
                '~${guess.latitude.toStringAsFixed(6)}, ${guess.longitude.toStringAsFixed(6)}',
          ),
        NodeInfoRow(
          label: l10n.map_lastSeen,
          value: formatContactLastSeen(l10n, resolveContactLastSeen(contact)),
        ),
        NodeInfoRow(label: l10n.map_publicKey, value: contact.publicKeyHex),
      ],
    );
  }
}

/// Node details sheet: what is known about the node, then the shared contact
/// actions.
void showNodeInfoSheet(
  BuildContext context,
  Contact contact, {
  LatLng? guessedPosition,
  Set<ContactActionId> omit = const {},
  VoidCallback? onRemoved,
}) {
  final actions = contactActions(
    context,
    contact,
    // The sheet already shows the info.
    omit: {ContactActionId.info, ...omit},
    onRemoved: onRemoved,
  );
  showMeshSheet<void>(
    context,
    builder: (sheetContext) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BottomSheetHeader(
              title: contact.name,
              subtitle: contact.typeLabel(sheetContext.l10n),
              trailing: mapMarkerSlotForNodeType(contact.type) == null
                  ? Icon(
                      mapNodeTypeIcon(contact.type),
                      color: mapNodeTypeColor(contact.type),
                      size: 20,
                    )
                  : ThemedIcon(
                      mapMarkerSlotForNodeType(contact.type)!,
                      color: mapNodeTypeColor(contact.type),
                      size: 20,
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: ContactInfoRows(
                contact: contact,
                guessedPosition: guessedPosition,
              ),
            ),
            const Divider(height: 1),
            ContactActionTiles(screenContext: context, actions: actions),
            const SizedBox(height: 8),
          ],
        ),
      ),
    ),
  );
}
