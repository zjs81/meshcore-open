import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../connector/meshcore_connector.dart';
import '../../helpers/snack_bar_builder.dart';
import '../../l10n/l10n.dart';
import '../../models/channel.dart';
import '../../models/contact.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../models/mcoimg/mcoimg_encoding_candidate.dart';
import '../../screens/mcoimg_editor_screen.dart';
import '../../services/mcoimg/mcoimg_message_store.dart';
import '../../services/mcoimg/mcoimg_optimizer.dart';
import '../../services/mcoimg/mcoimg_send_service.dart';
import '../../services/mcoimg/mcoimg_transport.dart';
import '../mesh_ui.dart';
import 'mcoimg_import_dialog.dart';
import 'mcoimg_optimize_to_fit_dialog.dart';
import 'mcoimg_send_preview.dart';

/// Runs the MCOimg create/import → editor → preview → send flow for a
/// channel. Returns true once one image was handed to the radio.
/// [sendAsPhoto], when given, lets the import screen hand the picked file to
/// the photo (AEIC) sender instead.
Future<bool> startMcoimgChannelFlow({
  required BuildContext context,
  required MeshCoreConnector connector,
  McoimgMessageStore? store,
  required Channel channel,
  Future<void> Function(Uint8List bytes)? sendAsPhoto,
}) async {
  var lastTransport = connector.supportsChannelData
      ? McoimgTransportKind.channelBinary
      : McoimgTransportKind.channelText;
  McoimgSendContext sendContext() {
    final next = mcoimgChannelSendContext(
      connector,
      channel,
      whenDisconnected: lastTransport,
    );
    lastTransport = next.transport;
    return next;
  }

  final service = McoimgSendService(connector: connector, store: store);
  return _runFlow(
    context,
    connector: connector,
    sendContext: sendContext,
    sendAsPhoto: sendAsPhoto,
    send: (candidate) => candidate.transport.isBinary
        ? service.sendBinaryChannel(candidate: candidate, channel: channel)
        : service.sendTextChannel(candidate: candidate, channel: channel),
  );
}

/// Runs the MCOimg create/import → editor → preview → send flow for a direct
/// message. DMs always use the text transport.
Future<bool> startMcoimgDirectFlow({
  required BuildContext context,
  required MeshCoreConnector connector,
  required Contact contact,
}) {
  final service = McoimgSendService(connector: connector);
  return _runFlow(
    context,
    connector: connector,
    sendContext: () => mcoimgDirectSendContext(connector, contact),
    send: (candidate) =>
        service.sendTextDirect(candidate: candidate, contact: contact),
  );
}

/// Resends a stored binary channel image (`subtypeVersion | body`) with a
/// fresh nonce, after checking it still fits the current connection. Shows a
/// snackbar when it can't be sent. Returns true when the resend got its own
/// chat row (sent, or marked failed by a radio error), false when it was
/// refused before anything was recorded.
Future<bool> resendMcoimgChannelImage({
  required BuildContext context,
  required MeshCoreConnector connector,
  McoimgMessageStore? store,
  required Channel channel,
  required Uint8List payload,
}) async {
  final version = payload.isEmpty
      ? null
      : (payload[0] >> 4) == mcoimgImageSubtype
      ? McoimgVersion.fromNumber(payload[0] & 0x0f)
      : null;
  if (version == null) return false;
  try {
    await McoimgSendService(
      connector: connector,
      store: store,
    ).sendBinaryChannelBody(
      version: version,
      body: Uint8List.sublistView(payload, 1),
      channel: channel,
    );
    return true;
  } catch (error) {
    if (context.mounted) _showSendError(context, error);
    return error is! McoimgSendRefusedException ||
        error.reason == McoimgSendRefusal.notSent;
  }
}

Future<bool> _runFlow(
  BuildContext context, {
  required MeshCoreConnector connector,
  required McoimgSendContext Function() sendContext,
  required Future<void> Function(McoimgEncodingCandidate candidate) send,
  Future<void> Function(Uint8List bytes)? sendAsPhoto,
}) async {
  final start = await _chooseStart(
    context,
    sendContext: sendContext(),
    sendAsPhoto: sendAsPhoto,
  );
  if (start == null || !context.mounted) return false;
  return runMcoimgEditLoop(
    context,
    initialDocument: start.document,
    startWithShapes: start.shapes,
    sendContext: sendContext,
    preview: (document) => showMeshSheet<McoimgPreviewChoice>(
      context,
      builder: (_) => McoimgSendPreviewSheet(
        document: document,
        sendContext: sendContext,
        changes: connector,
        flatten: document.toFlattenedV3Image,
      ),
    ),
    optimize: (document) {
      return showMcoimgOptimizeToFitDialog(
        context: context,
        document: document,
        target: McoimgBudgetTarget.fromSendContext(sendContext()),
      );
    },
    send: send,
  );
}

/// The editor → preview → send loop. Every way back from the preview (keep
/// editing, does not fit, a failed or refused send) reopens the editor with
/// the same drawing, and Optimize to fit reopens it with the optimized one; only leaving the editor ends the flow and discards it.
/// Send errors show a snackbar and never trigger a second send.
Future<bool> runMcoimgEditLoop(
  BuildContext context, {
  McoimgEditorDocument? initialDocument,
  required Future<McoimgPreviewChoice?> Function(McoimgEditorDocument document)
  preview,
  required Future<void> Function(McoimgEncodingCandidate candidate) send,
  Future<McoimgEditorDocument?> Function(McoimgEditorDocument document)?
  optimize,
  Route<McoimgEditorDocument> Function(McoimgEditorDocument? document)?
  editorRoute,
  McoimgSendContext Function()? sendContext,
  bool startWithShapes = false,
}) async {
  var document = initialDocument;
  final navigator = Navigator.of(context);
  while (true) {
    final current = document;
    final liveContext = sendContext?.call();
    final route =
        editorRoute?.call(current) ??
        MaterialPageRoute<McoimgEditorDocument>(
          builder: (_) => current == null && startWithShapes
              ? McoimgEditorScreen.vector(sendContext: liveContext)
              : McoimgEditorScreen(
                  initialDocument: current,
                  sendContext: liveContext,
                ),
        );
    final edited = await navigator.push(route);
    if (edited == null || !context.mounted) return false;
    document = edited;
    final choice = await preview(edited);
    if (!context.mounted) return false;
    if (choice is McoimgPreviewOptimize && optimize != null) {
      final optimized = await optimize(edited);
      if (!context.mounted) return false;
      if (optimized != null) document = optimized;
      continue;
    }
    if (choice is! McoimgPreviewSend) continue;
    try {
      await send(choice.candidate);
      return true;
    } catch (error) {
      if (!context.mounted) return false;
      _showSendError(context, error);
    }
  }
}

void _showSendError(BuildContext context, Object error) {
  final l10n = context.l10n;
  final message = switch (error) {
    McoimgSendRefusedException(reason: McoimgSendRefusal.doesNotFit) =>
      l10n.mcoimg_sendNoLongerFits,
    McoimgSendRefusedException(
      reason: McoimgSendRefusal.disconnected ||
          McoimgSendRefusal.senderNameUnknown ||
          McoimgSendRefusal.transportChanged,
    ) =>
      l10n.mcoimg_sendConnectionChanged,
    TimeoutException() => l10n.mcoimg_sendUnconfirmed,
    _ => l10n.mcoimg_sendFailed,
  };
  showDismissibleSnackBar(context, content: Text(message));
}

class _FlowStart {
  const _FlowStart(this.document, {this.shapes = false});

  /// Null starts a blank drawing.
  final McoimgEditorDocument? document;

  /// A blank drawing starts on the larger canvas meant for shapes and text.
  final bool shapes;
}

Future<_FlowStart?> _chooseStart(
  BuildContext context, {
  required McoimgSendContext sendContext,
  Future<void> Function(Uint8List bytes)? sendAsPhoto,
}) async {
  final source = await showMeshSheet<String>(
    context,
    builder: (sheetContext) {
      final l10n = sheetContext.l10n;
      Widget option(IconData icon, String label, String value) => ListTile(
        minTileHeight: 56,
        leading: Icon(icon),
        title: Text(label, style: const TextStyle(fontSize: 16)),
        onTap: () => Navigator.of(sheetContext).pop(value),
      );
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BottomSheetHeader(title: l10n.mcoimg_startTitle),
          option(Icons.draw_outlined, l10n.mcoimg_drawNew, 'draw'),
          option(Icons.category_outlined, l10n.mcoimg_drawShapes, 'shapes'),
          option(
            Icons.add_photo_alternate_outlined,
            l10n.mcoimg_importPicture,
            'import',
          ),
        ],
      );
    },
  );
  if (source == null || !context.mounted) return null;
  if (source == 'draw') return const _FlowStart(null);
  if (source == 'shapes') return const _FlowStart(null, shapes: true);

  final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
  if (picked == null || !context.mounted) return null;
  final bytes = await picked.readAsBytes();
  final decoded = await decodeMcoimgImportChecked(bytes);
  if (!context.mounted) return null;
  final image = decoded.image;
  if (image == null) {
    showDismissibleSnackBar(
      context,
      content: Text(mcoimgImportErrorText(context.l10n, decoded.error)),
    );
    return null;
  }
  final outcome = await showMcoimgImportDialog(
    context: context,
    source: image,
    transport: sendContext.transport,
    senderName: sendContext.senderName,
    textBudgetBytes: sendContext.textBudgetBytes,
    scoped: sendContext.scoped,
    pathBytes: sendContext.pathBytes,
    effectiveLimit: sendContext.binaryLimit,
    spreadingFactor: sendContext.spreadingFactor,
    bandwidthHz: sendContext.bandwidthHz,
    codingRate: sendContext.codingRate,
    photoAvailable: sendAsPhoto != null,
  );
  switch (outcome) {
    case McoimgImportAccepted(:final document):
      return _FlowStart(document);
    case McoimgImportSendAsPhoto():
      if (sendAsPhoto != null && context.mounted) await sendAsPhoto(bytes);
      return null;
    case null:
      return null;
  }
}
