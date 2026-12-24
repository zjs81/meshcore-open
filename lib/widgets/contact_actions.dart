import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/contact_localization.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../screens/chat_screen.dart';
import '../screens/map_screen.dart';
import '../screens/path_trace_map.dart';
import '../screens/telemetry_screen.dart';
import '../theme/mesh_theme.dart';
import '../utils/app_logger.dart';
import '../utils/radio_guard.dart';
import 'contact_name_dialog.dart';
import 'mesh_ui.dart';
import 'node_info_sheet.dart';
import 'routing_sheet.dart';

/// Everything that can be done with a contact, in the order it is shown.
enum ContactActionId {
  open,
  manage,
  info,
  showOnMap,
  routing,
  pathTrace,
  telemetry,
  favorite,
  customName,
  copy,
  shareByAdvert,
  remove,
}

class ContactAction {
  final ContactActionId id;
  final IconData icon;
  final String label;

  /// Disabled while no radio is connected.
  final bool needsRadio;
  final bool enabled;
  final bool destructive;
  final Color? iconColor;
  final FutureOr<void> Function(BuildContext context) _onRun;

  const ContactAction._({
    required this.id,
    required this.icon,
    required this.label,
    required this.needsRadio,
    required this.enabled,
    required this.iconColor,
    required FutureOr<void> Function(BuildContext context) onRun,
  }) : _onRun = onRun,
       destructive = id == ContactActionId.remove;

  /// [context] must outlive the menu or sheet the action was picked from.
  void run(BuildContext context) {
    if (needsRadio && !ensureRadioConnected(context)) return;
    _onRun(context);
  }
}

/// The one list of contact actions, used by the contact long-press sheet, the
/// chat menu and the node details sheet. Actions that do not apply to
/// [contact] are left out; [omit] drops those that make no sense where the
/// list is shown. [onRemoved] runs after the contact was removed.
List<ContactAction> contactActions(
  BuildContext context,
  Contact contact, {
  Set<ContactActionId> omit = const {},
  VoidCallback? onRemoved,
}) {
  final l10n = context.l10n;
  final connector = context.read<MeshCoreConnector>();
  final offline = isRadioReadOnly(connector);
  final isRepeater = contact.type == advTypeRepeater;
  final isRoom = contact.type == advTypeRoom;
  // Nodes that were heard but not added have no entry on the radio.
  final saved = contact.isActive;
  final canTrace =
      isRepeater || isRoom || contact.pathBytesForDisplay.isNotEmpty;

  ContactAction action(
    ContactActionId id,
    IconData icon,
    String label,
    FutureOr<void> Function(BuildContext context) onRun, {
    bool needsRadio = true,
    Color? iconColor,
  }) => ContactAction._(
    id: id,
    icon: icon,
    label: label,
    needsRadio: needsRadio,
    enabled: !needsRadio || !offline,
    iconColor: iconColor,
    onRun: onRun,
  );

  final actions = [
    if (isRoom)
      action(
        ContactActionId.open,
        Icons.meeting_room,
        l10n.map_joinRoom,
        (context) => openContact(context, contact),
        iconColor: MeshPalette.blue,
      )
    else if (!isRepeater)
      action(
        ContactActionId.open,
        Icons.chat_bubble_outline,
        l10n.contacts_openChat,
        (context) => openContact(context, contact),
        needsRadio: false,
        iconColor: MeshPalette.blue,
      ),
    if (isRepeater)
      action(
        ContactActionId.manage,
        Icons.cell_tower,
        l10n.contacts_manageRepeater,
        (context) => openContact(context, contact),
        iconColor: MeshPalette.warn,
      ),
    if (isRoom)
      action(
        ContactActionId.manage,
        Icons.room_preferences,
        l10n.room_management,
        (context) => manageContact(context, contact),
        iconColor: MeshPalette.warn,
      ),
    action(
      ContactActionId.info,
      Icons.info_outline,
      l10n.contact_info,
      (context) => showContactInfoDialog(context, contact),
      needsRadio: false,
    ),
    if (contact.hasLocation)
      action(
        ContactActionId.showOnMap,
        Icons.map_outlined,
        l10n.contacts_showOnMap,
        (context) => showContactOnMap(context, contact),
        needsRadio: false,
      ),
    if (saved)
      action(
        ContactActionId.routing,
        Icons.route,
        l10n.routing_title,
        (context) => ContactRoutingSheet.show(context, contact: contact),
        needsRadio: false,
      ),
    if (canTrace)
      action(
        ContactActionId.pathTrace,
        Icons.radar,
        l10n.contacts_pathTrace,
        (context) => _tracePath(context, contact),
        iconColor: MeshPalette.signal,
      ),
    if (saved) ...[
      action(
        ContactActionId.telemetry,
        Icons.bar_chart,
        l10n.contact_telemetry,
        (context) => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => TelemetryScreen(contact: contact),
          ),
        ),
      ),
      action(
        ContactActionId.favorite,
        contact.isFavorite ? Icons.star : Icons.star_border,
        contact.isFavorite
            ? l10n.listFilter_removeFromFavorites
            : l10n.listFilter_addToFavorites,
        (context) =>
            connector.setContactFlags(contact, isFavorite: !contact.isFavorite),
        iconColor: MeshPalette.warn,
      ),
      action(
        ContactActionId.customName,
        Icons.edit,
        l10n.contacts_customName,
        (context) => showContactNameDialog(context, contact),
        needsRadio: false,
      ),
      action(
        ContactActionId.copy,
        Icons.copy,
        l10n.contacts_ShareContact,
        (context) => copyContactAdvert(context, contact.publicKey),
      ),
      action(
        ContactActionId.shareByAdvert,
        Icons.connect_without_contact,
        l10n.contacts_ShareContactZeroHop,
        (context) => _shareByAdvert(context, contact),
      ),
      action(
        ContactActionId.remove,
        Icons.person_remove,
        l10n.contacts_removeFromContacts,
        (context) => confirmRemoveContact(
          context,
          connector,
          contact,
          onRemoved: onRemoved,
        ),
      ),
    ],
  ];
  return [
    for (final a in actions)
      if (!omit.contains(a.id)) a,
  ];
}

/// Sheet rows for [actions]. Picking one closes the sheet and runs it with
/// [screenContext].
class ContactActionTiles extends StatelessWidget {
  final BuildContext screenContext;
  final List<ContactAction> actions;

  const ContactActionTiles({
    super.key,
    required this.screenContext,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final action in actions)
          ListTile(
            enabled: action.enabled,
            leading: Icon(
              action.icon,
              color: !action.enabled
                  ? null
                  : action.destructive
                  ? error
                  : action.iconColor,
            ),
            title: Text(
              action.label,
              style: action.destructive && action.enabled
                  ? TextStyle(color: error)
                  : null,
            ),
            onTap: () {
              Navigator.pop(context);
              action.run(screenContext);
            },
          ),
      ],
    );
  }
}

/// Overflow-menu rows for [actions]; [screenContext] as in
/// [ContactActionTiles].
List<PopupMenuEntry<T>> contactActionMenuItems<T>(
  BuildContext screenContext,
  Iterable<ContactAction> actions,
) => [
  for (final action in actions)
    PopupMenuItem<T>(
      enabled: action.enabled,
      onTap: () => action.run(screenContext),
      child: MeshMenuItemRow(
        icon: action.icon,
        label: action.label,
        color: action.destructive && action.enabled
            ? Theme.of(screenContext).colorScheme.error
            : null,
      ),
    ),
];

/// The sheet a long-press or right-click on a contact opens.
Future<void> showContactActionsSheet(
  BuildContext context,
  Contact contact, {
  Set<ContactActionId> omit = const {},
  VoidCallback? onRemoved,
}) {
  final actions = contactActions(
    context,
    contact,
    omit: omit,
    onRemoved: onRemoved,
  );
  return showMeshSheet<void>(
    context,
    builder: (sheetContext) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(
              title: contact.displayName,
              subtitle: [
                contact.typeLabel(sheetContext.l10n),
                if (contact.customName != null)
                  sheetContext.l10n.contacts_originalNameValue(contact.name),
              ].join(' · '),
            ),
            ContactActionTiles(screenContext: context, actions: actions),
            const SizedBox(height: 8),
          ],
        ),
      ),
    ),
  );
}

/// What tapping a contact does: open the chat, or log in to a repeater or
/// room first. Offline a room opens straight onto its saved history. A node
/// that was only heard is added to the contacts.
void openContact(BuildContext context, Contact contact) {
  final connector = context.read<MeshCoreConnector>();
  _addIfOnlyHeard(connector, contact);
  if (contact.type == advTypeRepeater) {
    showRepeaterLoginDialog(context, contact);
    return;
  }
  if (contact.type == advTypeRoom && !isRadioReadOnly(connector)) {
    showRoomLoginDialog(context, contact);
    return;
  }
  final unread = connector.getUnreadCountForContactKey(contact.publicKeyHex);
  connector.markContactRead(contact.publicKeyHex);
  Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => ChatScreen(contact: contact, initialUnreadCount: unread),
    ),
  );
}

/// Login, then the management hub, for a repeater or room.
void manageContact(BuildContext context, Contact contact) {
  _addIfOnlyHeard(context.read<MeshCoreConnector>(), contact);
  if (contact.type == advTypeRoom) {
    showRoomLoginDialog(context, contact, manage: true);
  } else {
    showRepeaterLoginDialog(context, contact);
  }
}

void _addIfOnlyHeard(MeshCoreConnector connector, Contact contact) {
  if (!contact.isActive) unawaited(connector.importDiscoveredContact(contact));
}

/// Opens the map centred on [contact], which must have a location.
void showContactOnMap(BuildContext context, Contact contact) {
  Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => MapScreen(
        highlightPosition: LatLng(contact.latitude!, contact.longitude!),
        highlightLabel: contact.displayName,
      ),
    ),
  );
}

void showContactInfoDialog(BuildContext context, Contact contact) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: SelectableText(contact.displayName),
      content: SingleChildScrollView(
        child: ContactInfoRows(contact: contact, showType: true),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(dialogContext);
            showContactNameDialog(context, contact);
          },
          child: Text(dialogContext.l10n.contacts_customName),
        ),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(dialogContext.l10n.common_close),
        ),
      ],
    ),
  );
}

void _tracePath(BuildContext context, Contact contact) {
  final l10n = context.l10n;
  final width = context.read<MeshCoreConnector>().pathHashByteWidth;
  final path = contact.pathBytesForDisplay;
  Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => PathTraceMapScreen(
        title: l10n.contacts_pathTraceTo(contact.displayName),
        // With no known hops, trace straight to the node itself.
        path: path.isNotEmpty
            ? path
            : Uint8List.fromList(contact.publicKey.take(width).toList()),
        flipPathAround: true,
        targetContact: contact,
        pathHashByteWidth: width,
      ),
    ),
  );
}

/// Copies the `meshcore://` link of the node with [publicKey], or of the
/// user's own node when it is empty.
Future<void> copyContactAdvert(
  BuildContext context,
  Uint8List publicKey,
) async {
  final connector = context.read<MeshCoreConnector>();
  final reply = Completer<Uint8List>();
  final subscription = connector.receivedFrames.listen((frame) {
    if (frame.isNotEmpty &&
        frame[0] == respCodeExportContact &&
        !reply.isCompleted) {
      reply.complete(Uint8List.sublistView(frame, 1));
    }
  });
  String Function(BuildContext) message;
  try {
    await connector.sendFrame(
      buildExportContactFrame(publicKey),
      waitForGenericAck: true,
    );
    final advert = await reply.future.timeout(const Duration(seconds: 5));
    // An advert packet is at least 98 bytes.
    if (advert.length < 98) {
      message = (context) => context.l10n.contacts_invalidAdvertFormat;
    } else {
      await Clipboard.setData(
        ClipboardData(text: 'meshcore://${pubKeyToHex(advert)}'),
      );
      message = (context) => context.l10n.contacts_contactAdvertCopied;
    }
  } catch (e) {
    appLogger.warn('Copy contact failed: $e', tag: 'ContactActions');
    message = (context) => context.l10n.contacts_contactAdvertCopyFailed;
  } finally {
    unawaited(subscription.cancel());
  }
  if (!context.mounted) return;
  showDismissibleSnackBar(context, content: Text(message(context)));
}

Future<void> _shareByAdvert(BuildContext context, Contact contact) async {
  var sent = true;
  try {
    await context.read<MeshCoreConnector>().sendFrame(
      buildZeroHopContact(contact.publicKey),
      waitForGenericAck: true,
    );
  } catch (e) {
    appLogger.warn('Share contact failed: $e', tag: 'ContactActions');
    sent = false;
  }
  if (!context.mounted) return;
  showDismissibleSnackBar(
    context,
    content: Text(
      sent
          ? context.l10n.contacts_zeroHopContactAdvertSent
          : context.l10n.contacts_zeroHopContactAdvertFailed,
    ),
  );
}

/// Asks before removing a contact from the radio. [onRemoved] runs once it
/// was removed.
void confirmRemoveContact(
  BuildContext context,
  MeshCoreConnector connector,
  Contact contact, {
  VoidCallback? onRemoved,
}) {
  var keepHistory = false;
  showDialog(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (dialogContext, setDialogState) => AlertDialog(
        scrollable: true,
        title: Text(context.l10n.contacts_removeFromContacts),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.contacts_removeFromContactsConfirm(
                contact.displayName,
              ),
            ),
            if (connector.autoAddsContactType(contact.type)) ...[
              const SizedBox(height: 12),
              Text(
                context.l10n.contacts_removeAutoAddNote,
                style: TextStyle(
                  color: Theme.of(dialogContext).colorScheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: keepHistory,
              title: Text(context.l10n.contacts_keepChatHistory),
              onChanged: (value) =>
                  setDialogState(() => keepHistory = value ?? false),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              if (!ensureRadioConnected(context)) return;
              try {
                await connector.removeContact(
                  contact,
                  keepMessages: keepHistory,
                );
                onRemoved?.call();
              } catch (e) {
                appLogger.warn(
                  'Remove contact failed: $e',
                  tag: 'ContactActions',
                );
                if (!context.mounted) return;
                showDismissibleSnackBar(
                  context,
                  content: Text(context.l10n.contacts_removeFailed),
                );
              }
            },
            child: Text(
              context.l10n.contacts_remove,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    ),
  );
}
