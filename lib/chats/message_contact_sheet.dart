import 'package:flutter/material.dart';

import '../connector/meshcore_protocol.dart';
import '../l10n/contact_localization.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../utils/contact_search.dart';
import '../widgets/mesh_ui.dart';
import 'conversation_avatar.dart';

/// Lets the user pick the person or room to write to. Null when closed.
Future<Contact?> showMessageContactSheet(
  BuildContext context,
  List<Contact> contacts,
) => showMeshSheet<Contact>(
  context,
  builder: (_) => _MessageContactSheet(
    contacts: [
      for (final contact in contacts)
        if (contact.type != advTypeRepeater) contact,
    ],
  ),
);

class _MessageContactSheet extends StatefulWidget {
  final List<Contact> contacts;

  const _MessageContactSheet({required this.contacts});

  @override
  State<_MessageContactSheet> createState() => _MessageContactSheetState();
}

class _MessageContactSheetState extends State<_MessageContactSheet> {
  String _query = '';

  static int _favoritesThenName(Contact a, Contact b) {
    if (a.isFavorite != b.isFavorite) return a.isFavorite ? -1 : 1;
    return a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final contacts =
        [
          for (final contact in widget.contacts)
            if (matchesContactQuery(contact, _query)) contact,
        ]..sort(
          (a, b) => compareContactQueryRank(a, b, _query, _favoritesThenName),
        );
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(title: l10n.chats_messageContact),
            if (widget.contacts.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: l10n.contactShare_searchHint,
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
            Flexible(
              child: contacts.isEmpty
                  ? SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        widget.contacts.isEmpty
                            ? l10n.chats_noContactsHint
                            : l10n.contactShare_noContacts,
                        textAlign: TextAlign.center,
                        style: textTheme.bodyLarge,
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: contacts.length,
                      itemBuilder: (context, index) {
                        final contact = contacts[index];
                        return ListTile(
                          minTileHeight: 56,
                          leading: ContactAvatar(contact: contact),
                          title: Text(contact.displayName),
                          subtitle: contact.type == advTypeChat
                              ? null
                              : Text(contact.typeLabel(l10n)),
                          trailing: contact.isFavorite
                              ? const Icon(Icons.star)
                              : null,
                          onTap: () => Navigator.pop(context, contact),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
