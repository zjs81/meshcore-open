import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../screens/share_contact_screen.dart';

/// Public key of the connected radio, or of the last one while offline.
String? _myKey(MeshCoreConnector connector) {
  if (connector.isConnected) {
    return connector.selfPublicKey == null ? null : connector.selfPublicKeyHex;
  }
  final key = connector.lastRadio?.publicKeyHex;
  return key == null || key.isEmpty ? null : key;
}

bool canShowMyCode(MeshCoreConnector connector) => _myKey(connector) != null;

/// Opens the QR code other people scan to add the user's own node.
void openMyCode(BuildContext context) {
  final connector = context.read<MeshCoreConnector>();
  final key = _myKey(connector);
  if (key == null) return;
  final name = connector.isConnected
      ? connector.deviceDisplayName
      : connector.lastRadioName ?? connector.deviceDisplayName;
  Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => ShareContactScreen(name: name, publicKeyHex: key),
    ),
  );
}
