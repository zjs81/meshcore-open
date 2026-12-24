import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';

const int _maxCustomNameLength = 64;

/// Lets the user name [contact] in this app only. Saving an empty name goes
/// back to the name the node advertises.
Future<void> showContactNameDialog(
  BuildContext context,
  Contact contact,
) async {
  final connector = context.read<MeshCoreConnector>();
  final name = await showDialog<String>(
    context: context,
    builder: (_) => _ContactNameDialog(contact: contact),
  );
  if (name == null) return;
  await connector.setContactCustomName(contact.publicKeyHex, name);
}

class _ContactNameDialog extends StatefulWidget {
  final Contact contact;

  const _ContactNameDialog({required this.contact});

  @override
  State<_ContactNameDialog> createState() => _ContactNameDialogState();
}

class _ContactNameDialogState extends State<_ContactNameDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.contact.customName ?? '',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.contacts_customName),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.contacts_originalNameValue(widget.contact.name)),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            autofocus: true,
            maxLength: _maxCustomNameLength,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              labelText: l10n.contacts_customName,
              helperText: l10n.contacts_customNameHelper,
              helperMaxLines: 4,
            ),
            onSubmitted: (value) => Navigator.pop(context, value),
          ),
        ],
      ),
      actions: [
        if (widget.contact.customName != null)
          TextButton(
            onPressed: () => Navigator.pop(context, ''),
            child: Text(l10n.contacts_useOriginalName),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.common_cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: Text(l10n.common_save),
        ),
      ],
    );
  }
}
