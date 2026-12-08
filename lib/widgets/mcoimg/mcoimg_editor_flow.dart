import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../connector/meshcore_connector.dart';
import '../../models/channel.dart';
import '../../models/contact.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../models/mcoimg/mcoimg_encoding_candidate.dart';
import '../../screens/mcoimg_editor_screen.dart';
import '../../services/mcoimg/mcoimg_codec_service.dart';
import '../../services/mcoimg/mcoimg_message_store.dart';
import '../../services/mcoimg/mcoimg_send_service.dart';
import '../../services/mcoimg/mcoimg_transport.dart';
import 'mcoimg_import_dialog.dart';
import 'mcoimg_send_preview.dart';

/// Runs the MCOimg create/import → preview → send flow for a channel.
Future<bool> startMcoimgChannelFlow({
  required BuildContext context,
  required MeshCoreConnector connector,
  McoimgMessageStore? store,
  required Channel channel,
}) async {
  final document = await _createDocument(context, connector: connector);
  if (document == null || !context.mounted) return false;
  final transport = connector.supportsChannelData
      ? McoimgTransportKind.channelBinary
      : McoimgTransportKind.channelText;
  final candidate = await _previewAndChoose(
    context,
    connector: connector,
    document: document,
    transport: transport,
  );
  if (candidate == null) return false;
  try {
    final service = McoimgSendService(connector: connector, store: store);
    if (candidate.transport.isBinary) {
      return await service.sendBinaryChannel(
        candidate: candidate,
        channel: channel,
      );
    }
    await service.sendTextChannel(candidate: candidate, channel: channel);
    return true;
  } on McoimgOversizeException {
    return false;
  }
}

/// Runs the MCOimg create/import → preview → send flow for a direct message.
/// DMs always use the text transport.
Future<bool> startMcoimgDirectFlow({
  required BuildContext context,
  required MeshCoreConnector connector,
  required Contact contact,
}) async {
  final document = await _createDocument(context, connector: connector);
  if (document == null || !context.mounted) return false;
  final candidate = await _previewAndChoose(
    context,
    connector: connector,
    document: document,
    transport: McoimgTransportKind.directText,
  );
  if (candidate == null) return false;
  try {
    await McoimgSendService(
      connector: connector,
    ).sendTextDirect(candidate: candidate, contact: contact);
    return true;
  } on McoimgOversizeException {
    return false;
  }
}

Future<McoimgEditorDocument?> _createDocument(
  BuildContext context, {
  required MeshCoreConnector connector,
}) async {
  final source = await showModalBottomSheet<String>(
    context: context,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.draw_outlined),
            title: const Text('Draw a new MCOimg'),
            onTap: () => Navigator.of(context).pop('draw'),
          ),
          ListTile(
            leading: const Icon(Icons.add_photo_alternate_outlined),
            title: const Text('Import a picture'),
            onTap: () => Navigator.of(context).pop('import'),
          ),
        ],
      ),
    ),
  );
  if (source == null || !context.mounted) return null;

  if (source == 'draw') {
    return Navigator.of(context).push<McoimgEditorDocument>(
      MaterialPageRoute(builder: (context) => const McoimgEditorScreen()),
    );
  }

  final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
  if (picked == null || !context.mounted) return null;
  final bytes = await picked.readAsBytes();
  final image = decodeMcoimgImport(bytes);
  if (image == null) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not read that image')),
      );
    }
    return null;
  }
  if (!context.mounted) return null;
  final transport = connector.supportsChannelData
      ? McoimgTransportKind.channelBinary
      : McoimgTransportKind.channelText;
  return showDialog<McoimgEditorDocument>(
    context: context,
    builder: (context) => McoimgImportDialog(
      source: image,
      transport: transport,
      senderName: connector.selfName ?? '',
      textBudgetBytes: mcoimgTextBudget(selfName: connector.selfName).budgetFor(
        transport.isBinary ? McoimgTransportKind.channelText : transport,
      ),
      spreadingFactor: connector.currentSf,
      bandwidthHz: connector.currentBwHz,
      codingRate: connector.currentCr,
    ),
  );
}

Future<McoimgEncodingCandidate?> _previewAndChoose(
  BuildContext context, {
  required MeshCoreConnector connector,
  required McoimgEditorDocument document,
  required McoimgTransportKind transport,
}) async {
  const codec = McoimgCodecService();
  final textBudget = mcoimgTextBudget(selfName: connector.selfName);
  final candidates = codec.candidatesForDocument(
    document: document,
    transport: transport,
    senderName: connector.selfName ?? '',
    effectiveLimit: mcoimgSpecChannelDataLimit,
    textBudgetBytes: textBudget.budgetFor(
      transport.isBinary ? McoimgTransportKind.channelText : transport,
    ),
    spreadingFactor: connector.currentSf,
    bandwidthHz: connector.currentBwHz,
    codingRate: connector.currentCr,
  );
  // Automatic selection: prefer the smallest equivalent fitting candidate,
  // tie-breaking on v3 for pure raster.
  candidates.sort((a, b) {
    if (a.fits != b.fits) return a.fits ? -1 : 1;
    final bySize = a.onTransportSize.compareTo(b.onTransportSize);
    if (bySize != 0) return bySize;
    return a.version == McoimgVersion.v3 ? -1 : 1;
  });
  final choices = [
    for (final candidate in candidates)
      McoimgSendChoice(
        candidate: candidate,
        label:
            '${candidate.version == McoimgVersion.v4 ? 'v4' : 'v3'} '
            '(${candidate.onTransportSize}B)',
      ),
  ];
  return showModalBottomSheet<McoimgEncodingCandidate>(
    context: context,
    isScrollControlled: true,
    builder: (context) => McoimgSendPreviewSheet(choices: choices),
  );
}
