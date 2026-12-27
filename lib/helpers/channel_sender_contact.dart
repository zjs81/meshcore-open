import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../connector/pending_command_replies.dart';
import '../l10n/contact_localization.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../screens/chat_screen.dart';
import '../utils/app_logger.dart';
import '../utils/radio_guard.dart';
import '../widgets/confirm_clear_dialog.dart';
import '../widgets/contact_visuals.dart';
import '../widgets/mesh_nav_tile.dart';
import '../widgets/mesh_ui.dart';
import 'snack_bar_builder.dart';

/// ERR_CODE_TABLE_FULL from the companion firmware.
const int _errCodeTableFull = 3;

/// Whether a channel message names its sender. The connector uses `Unknown`
/// when the text has no "name: " prefix.
bool hasChannelSender(String senderName) {
  final name = senderName.trim();
  return name.isNotEmpty && name != 'Unknown';
}

/// Chat nodes that could have sent a channel message as [senderName].
///
/// Channel packets carry only the sender's name, so nodes are matched by
/// name (trimmed, case-insensitive). [saved] are nodes in the radio's contact
/// table; [heard] are nodes known only from adverts.
class SenderMatches {
  final List<Contact> saved;
  final List<Contact> heard;

  const SenderMatches({required this.saved, required this.heard});

  bool get isEmpty => saved.isEmpty && heard.isEmpty;

  /// Every candidate, saved first. Keys are distinct.
  List<Contact> get all => [...saved, ...heard];

  bool isSaved(Contact contact) =>
      saved.any((c) => c.publicKeyHex == contact.publicKeyHex);
}

SenderMatches matchChannelSender({
  required String senderName,
  required List<Contact> contacts,
  required List<Contact> discovered,
  String? selfKeyHex,
}) {
  final name = senderName.trim().toLowerCase();
  if (!hasChannelSender(senderName)) {
    return const SenderMatches(saved: [], heard: []);
  }
  bool matches(Contact c) =>
      c.type == advTypeChat &&
      c.publicKeyHex != selfKeyHex &&
      c.name.trim().toLowerCase() == name;

  final saved = contacts.where(matches).toList();
  // Every stored key, not just the name-matched ones: a cached advert can
  // carry an older name than the stored contact, and must not be offered as
  // a new contact.
  final storedKeys = {for (final c in contacts) c.publicKeyHex};
  final heard =
      discovered
          .where((c) => matches(c) && !storedKeys.contains(c.publicKeyHex))
          .toList()
        ..sort((a, b) => b.lastSeen.compareTo(a.lastSeen));
  return SenderMatches(saved: saved, heard: heard);
}

/// Contacts that may be replaced to make room, least recently active first.
/// Favourites are left out.
List<Contact> replacementCandidates(
  List<Contact> contacts, {
  DateTime? Function(String keyHex)? addedAt,
}) {
  DateTime active(Contact c) =>
      resolveContactLastSeen(c, addedAt: addedAt?.call(c.publicKeyHex));
  return contacts.where((c) => !c.isFavorite).toList()
    ..sort((a, b) => active(a).compareTo(active(b)));
}

/// "Message privately" from a channel message: opens the DM with the sender,
/// first adding them to contacts when they are only known from an advert.
///
/// Every node sharing the sender's name is a candidate, saved or heard: the
/// channel packet does not say which key sent it, so the user picks whenever
/// there is more than one.
Future<void> startPrivateMessageWithSender(
  BuildContext context,
  String senderName,
) async {
  final connector = context.read<MeshCoreConnector>();
  final l10n = context.l10n;
  final matches = _matchesFor(connector, senderName);
  final options = matches.all;

  if (options.isEmpty) {
    showDismissibleSnackBar(
      context,
      content: Text(l10n.chat_senderNotHeard(senderName)),
    );
    return;
  }

  final contact = options.length == 1
      ? options.first
      : await _pickSender(context, senderName, options);
  if (contact == null || !context.mounted) return;

  if (matches.isSaved(contact)) {
    _openChat(context, connector, contact);
    return;
  }

  // Adding needs the radio, so say so before asking to confirm.
  if (!ensureRadioConnected(context)) return;
  final confirmed = await showConfirmClearDialog(
    context,
    title: l10n.chat_addSenderTitle,
    message: l10n.chat_addSenderToMessage(senderName),
    confirmLabel: l10n.discoveredContacts_addContact,
    warning: true,
  );
  if (!confirmed || !context.mounted) return;

  final added = await addChannelSenderToContacts(
    context,
    senderName,
    candidates: [contact],
  );
  if (added == null || !context.mounted) return;
  _openChat(context, connector, added);
}

/// Whether [senderName] matches a heard node that is not yet a contact.
bool canAddChannelSender(MeshCoreConnector connector, String senderName) =>
    _matchesFor(connector, senderName).heard.isNotEmpty;

/// Adds the node that sent as [senderName] to the radio's contacts. When the
/// contact table is full, offers to replace an existing contact. Returns the
/// added contact, or null when nothing was added.
Future<Contact?> addChannelSenderToContacts(
  BuildContext context,
  String senderName, {
  List<Contact>? candidates,
}) async {
  if (!ensureRadioConnected(context)) return null;
  final connector = context.read<MeshCoreConnector>();
  final l10n = context.l10n;
  final heard = candidates ?? _matchesFor(connector, senderName).heard;
  if (heard.isEmpty) {
    showDismissibleSnackBar(
      context,
      content: Text(l10n.chat_senderNotHeard(senderName)),
    );
    return null;
  }
  final contact = heard.length == 1
      ? heard.first
      : await _pickSender(context, senderName, heard);
  if (contact == null || !context.mounted) return null;

  var full =
      connector.contactsStorageFull ||
      connector.contacts.length >= connector.maxContacts;
  while (true) {
    Contact? victim;
    if (full) {
      victim = await _pickReplacement(context, connector, contact);
      if (victim == null || !context.mounted) return null;
      try {
        await connector.removeContact(victim, keepMessages: true);
      } catch (_) {
        if (context.mounted) {
          showDismissibleSnackBar(
            context,
            content: Text(l10n.contacts_removeFailed),
          );
        }
        return null;
      }
    }

    var imported = false;
    Object? error;
    try {
      imported = await connector.importDiscoveredContact(contact);
    } catch (e) {
      error = e;
    }
    // A full radio has no room to add first, so put the old contact back.
    if (!imported && victim != null) await _restoreContact(connector, victim);
    if (!context.mounted) return null;

    if (imported) {
      showDismissibleSnackBar(
        context,
        content: Text(l10n.discoveredContacts_contactAdded),
      );
      return connector.getContactByPubKeyHex(contact.publicKeyHex) ?? contact;
    }
    // The app's count was behind the radio's; offer the same choice now.
    if (victim == null &&
        error is FirmwareCommandException &&
        error.errCode == _errCodeTableFull) {
      full = true;
      continue;
    }
    _showImportFailed(context);
    return null;
  }
}

/// Puts a contact removed to make room back on the radio. When that fails too
/// it is still listed under Discovered Contacts.
Future<void> _restoreContact(
  MeshCoreConnector connector,
  Contact contact,
) async {
  try {
    if (!await connector.importDiscoveredContact(contact)) return;
    if (contact.pathOverride != null) {
      await connector.setPathOverride(
        contact,
        pathLen: contact.pathOverride,
        pathBytes: contact.pathOverrideBytes,
      );
    }
  } catch (e) {
    appLogger.warn('Could not restore ${contact.name}: $e', tag: 'Contacts');
  }
}

SenderMatches _matchesFor(MeshCoreConnector connector, String senderName) =>
    matchChannelSender(
      senderName: senderName,
      // A saved contact the running sync has not sent again is not a new one.
      contacts: connector.contactsDuringSync,
      discovered: connector.discoveredContacts,
      selfKeyHex: connector.storageKeyHex,
    );

void _showImportFailed(BuildContext context) {
  showDismissibleSnackBar(
    context,
    content: Text(context.l10n.contacts_contactImportFailed),
  );
}

void _openChat(
  BuildContext context,
  MeshCoreConnector connector,
  Contact contact,
) {
  final unread = connector.getUnreadCountForContactKey(contact.publicKeyHex);
  connector.markContactRead(contact.publicKeyHex);
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ChatScreen(contact: contact, initialUnreadCount: unread),
    ),
  );
}

/// Several nodes share the sender's name; the user picks one.
Future<Contact?> _pickSender(
  BuildContext context,
  String senderName,
  List<Contact> options,
) {
  final l10n = context.l10n;
  return showMeshSheet<Contact>(
    context,
    builder: (sheetContext) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(
              title: l10n.chat_pickSenderTitle(senderName),
              subtitle: l10n.chat_pickSenderSubtitle,
            ),
            for (final c in options)
              MeshSheetOption(
                label: c.name,
                subtitle:
                    '${c.shortPubKeyHex} · '
                    '${formatContactLastSeen(l10n, c.lastSeen)}',
                selected: false,
                onTap: () => Navigator.pop(sheetContext, c),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    ),
  );
}

/// The contact table is full: lets the user pick a contact to replace with
/// [incoming] and confirm it. Returns null when nothing is to be removed.
Future<Contact?> _pickReplacement(
  BuildContext context,
  MeshCoreConnector connector,
  Contact incoming,
) async {
  final l10n = context.l10n;
  final candidates = replacementCandidates(
    connector.contacts,
    addedAt: connector.contactAddedAt,
  );
  if (candidates.isEmpty) {
    showDismissibleSnackBar(
      context,
      content: Text(l10n.chat_contactsFullNoRoom),
    );
    return null;
  }

  final victim = await showMeshSheet<Contact>(
    context,
    builder: (sheetContext) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      builder: (_, scrollController) => Column(
        children: [
          BottomSheetHeader(
            title: l10n.chat_contactsFullTitle(
              connector.contacts.length,
              connector.maxContacts,
            ),
            subtitle: l10n.chat_contactsFullSubtitle(incoming.name),
          ),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: candidates.length,
              itemBuilder: (_, i) {
                final c = candidates[i];
                final lastSeen = formatContactLastSeen(
                  l10n,
                  resolveContactLastSeen(
                    c,
                    addedAt: connector.contactAddedAt(c.publicKeyHex),
                  ),
                );
                return MeshSheetOption(
                  label: c.name,
                  subtitle: i == 0
                      ? '${c.typeLabel(l10n)} · $lastSeen · '
                            '${l10n.chat_leastRecentlyActive}'
                      : '${c.typeLabel(l10n)} · $lastSeen',
                  selected: false,
                  onTap: () => Navigator.pop(sheetContext, c),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
  if (victim == null || !context.mounted) return null;

  final confirmed = await showConfirmClearDialog(
    context,
    title: l10n.chat_replaceContactTitle,
    message: l10n.chat_replaceContactMessage(victim.name, incoming.name),
    confirmLabel: l10n.chat_replaceContactConfirm,
  );
  if (!confirmed || !context.mounted) return null;
  return ensureRadioConnected(context) ? victim : null;
}
