import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/tcp_connection.dart';

/// Edits a saved TCP connection. Null when cancelled.
Future<TcpConnection?> showTcpConnectionDialog(
  BuildContext context,
  TcpConnection connection,
) {
  return showDialog<TcpConnection>(
    context: context,
    builder: (_) => _TcpConnectionDialog(connection),
  );
}

class _TcpConnectionDialog extends StatefulWidget {
  final TcpConnection connection;

  const _TcpConnectionDialog(this.connection);

  @override
  State<_TcpConnectionDialog> createState() => _TcpConnectionDialogState();
}

class _TcpConnectionDialogState extends State<_TcpConnectionDialog> {
  late final _name = TextEditingController(text: widget.connection.name);
  late final _host = TextEditingController(text: widget.connection.host);
  late final _port = TextEditingController(text: '${widget.connection.port}');
  String? _hostError;
  String? _portError;

  @override
  void dispose() {
    _name.dispose();
    _host.dispose();
    _port.dispose();
    super.dispose();
  }

  void _save() {
    final l10n = context.l10n;
    final host = _host.text.trim();
    final port = int.tryParse(_port.text.trim());
    setState(() {
      _hostError = host.isEmpty ? l10n.tcpErrorHostRequired : null;
      _portError = TcpConnection.isValidPort(port)
          ? null
          : l10n.tcpErrorPortInvalid;
    });
    if (_hostError != null || _portError != null) return;
    Navigator.pop(
      context,
      TcpConnection(host: host, port: port!, name: _name.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.tcpSaved_editTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.tcpSaved_nameLabel),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _host,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            decoration: InputDecoration(
              labelText: l10n.tcpHostLabel,
              hintText: l10n.tcpHostHint,
              errorText: _hostError,
              errorMaxLines: 3,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _port,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _save(),
            decoration: InputDecoration(
              labelText: l10n.tcpPortLabel,
              hintText: l10n.tcpPortHint,
              errorText: _portError,
              errorMaxLines: 3,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.common_cancel),
        ),
        FilledButton(onPressed: _save, child: Text(l10n.common_save)),
      ],
    );
  }
}
