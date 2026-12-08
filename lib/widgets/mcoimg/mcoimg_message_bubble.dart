import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../helpers/snack_bar_builder.dart';
import '../../l10n/l10n.dart';
import '../../models/mcoimg/mcoimg_message.dart';
import '../../services/mcoimg/mcoimg_decode_worker.dart';
import '../../services/mcoimg/mcoimg_message_store.dart';
import '../../services/mcoimg/mcoimg_transport.dart';
import '../../theme/mesh_theme.dart';
import '../chat_day_separator.dart';
import '../mesh_ui.dart';
import '../message_status_icon.dart';
import 'mcoimg_renderer.dart';
import 'mcoimg_viewer_save.dart';
import 'mcoimg_viewer_screen.dart';

/// Renders a received or sent MCOimg image inside a chat bubble.
///
/// Text images decode from their stored `im3:`/`im4:` token; binary channel
/// images decode from their stored application payload. Both go through the
/// shared decode cache, so rebuilds and recycled rows do not decode again.
///
/// Binary images have no surrounding text bubble, so they pass [timestamp]
/// (and [status], [hopCount], [snrRaw]) to get the meta row text messages
/// show: route, time, signal and local send status.
class McoimgMessageBubble extends StatefulWidget {
  const McoimgMessageBubble({
    super.key,
    this.textToken,
    this.binaryPayload,
    this.isOutgoing = false,
    this.maxSize = 200,
    this.caption,
    this.title,
    this.onOpenFullScreen,
    this.onSavePng,
    this.timestamp,
    this.status,
    this.hopCount,
    this.snrRaw,
    this.onRetry,
    this.textScale = 1,
    this.metaColor,
    this.decodeWorker,
  });

  /// A stored `im3:`/`im4:` token, if this is a text image.
  final String? textToken;

  /// A stored application payload (`subtypeVersion | body`), if binary.
  final Uint8List? binaryPayload;

  final bool isOutgoing;
  final double maxSize;
  final String? caption;

  /// Title of the full-screen viewer (usually the sender name).
  final String? title;

  /// Replaces the built-in full-screen viewer.
  final VoidCallback? onOpenFullScreen;

  /// Replaces the built-in PNG save.
  final VoidCallback? onSavePng;

  final DateTime? timestamp;
  final McoimgMessageStatus? status;

  /// Flood hop count of a received image, if known.
  final int? hopCount;

  /// Raw SNR (quarter dB) of a received image, if known.
  final int? snrRaw;

  /// Offered on a failed outgoing image.
  final VoidCallback? onRetry;

  final double textScale;
  final Color? metaColor;

  /// Decodes binary images; [McoimgDecodeWorker.instance] when null.
  final McoimgDecodeWorker? decodeWorker;

  @override
  State<McoimgMessageBubble> createState() => _McoimgMessageBubbleState();
}

class _McoimgMessageBubbleState extends State<McoimgMessageBubble> {
  McoimgDecodeResult? _result;
  Future<McoimgDecodeResult>? _pending;

  @override
  void initState() {
    super.initState();
    _decode();
  }

  @override
  void didUpdateWidget(covariant McoimgMessageBubble oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.textToken != widget.textToken ||
        oldWidget.binaryPayload != widget.binaryPayload) {
      _decode();
    }
  }

  void _decode() {
    _pending = null;
    final token = widget.textToken;
    if (token != null) {
      // Recognising the token already decoded it (cached).
      _result = tryParseMcoimgTextToken(token)?.decoded;
      return;
    }
    final payload = widget.binaryPayload;
    if (payload == null || payload.isEmpty) {
      _result = null;
      return;
    }
    final version = McoimgVersion.fromNumber(payload[0] & 0x0f);
    if (version == null || payload[0] >> 4 != mcoimgImageSubtype) {
      // An unknown format: nothing to decode.
      _result = decodeMcoimgStoredPayload(payload);
      return;
    }
    final body = Uint8List.fromList(payload.sublist(1));
    final cached = cachedMcoimgDecode(version: version, body: body);
    if (cached != null) {
      _result = cached;
      return;
    }
    // Saved history decodes off the UI isolate, one row at a time. The worker
    // keeps finished decodes; one that timed out or whose worker failed is
    // not kept, so a later build (or Retry) decodes again.
    _result = null;
    final worker = widget.decodeWorker ?? McoimgDecodeWorker.instance;
    final request = worker.decode(version: version, body: body);
    _pending = request;
    request.then((result) {
      if (!mounted || !identical(_pending, request)) return;
      setState(() {
        _result = result;
        _pending = null;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;
    final theme = Theme.of(context);
    final metaColor = widget.metaColor ?? theme.colorScheme.onSurfaceVariant;
    final replyTarget = switch (result) {
      McoimgVectorResult(:final decoded) => decoded.targetName,
      _ => null,
    };
    final renderable = result != null && result.isRenderable;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (replyTarget != null && replyTarget.isNotEmpty) ...[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.reply, size: 16 * widget.textScale, color: metaColor),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  context.l10n.chat_replyTo(replyTarget),
                  style: TextStyle(
                    fontSize: 12 * widget.textScale,
                    color: metaColor,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
        ],
        if (_pending != null)
          SizedBox.square(
            dimension: widget.maxSize / 2,
            child: const Center(child: CircularProgressIndicator()),
          )
        else if (renderable)
          _buildImage(context, result)
        else if (result is McoimgDecodeIncomplete)
          _DecodeFailedPlaceholder(
            textScale: widget.textScale,
            onRetry: () => setState(_decode),
          )
        else
          _UnsupportedPlaceholder(
            text: widget.textToken,
            textScale: widget.textScale,
          ),
        if (widget.caption != null && widget.caption!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(widget.caption!, style: theme.textTheme.bodySmall),
        ],
        if (renderable) _buildActions(context, result, metaColor),
        if (widget.timestamp != null) _buildMeta(context, metaColor),
      ],
    );
  }

  Widget _buildImage(BuildContext context, McoimgDecodeResult result) {
    return Semantics(
      image: true,
      label: context.l10n.mcoimg_imagePreview,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(MeshRadii.sm),
        onTap: widget.onOpenFullScreen ?? () => _openViewer(result),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(MeshRadii.sm),
          child: McoimgCheckerboardFrame(
            child: McoimgRender(
              result: result,
              maxSize: widget.maxSize,
              showCheckerboard: false,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActions(
    BuildContext context,
    McoimgDecodeResult result,
    Color metaColor,
  ) {
    final l10n = context.l10n;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.mcoimg_formatLabel(
            result.version == McoimgVersion.v4 ? 'v4' : 'v3',
          ),
          style: TextStyle(fontSize: 12 * widget.textScale, color: metaColor),
        ),
        const SizedBox(width: 4),
        IconButton(
          visualDensity: VisualDensity.compact,
          iconSize: 20,
          color: metaColor,
          tooltip: l10n.mcoimg_saveAsPng,
          onPressed: widget.onSavePng ?? () => saveMcoimgPng(context, result),
          icon: const Icon(Icons.download_outlined),
        ),
        IconButton(
          visualDensity: VisualDensity.compact,
          iconSize: 20,
          color: metaColor,
          tooltip: l10n.mcoimg_copyPayload,
          onPressed: () => _copyPayload(result),
          icon: const Icon(Icons.copy_outlined),
        ),
      ],
    );
  }

  Widget _buildMeta(BuildContext context, Color metaColor) {
    final l10n = context.l10n;
    final status = widget.status;
    final unconfirmed = status == McoimgMessageStatus.unconfirmed;
    final failed = status == McoimgMessageStatus.failed || unconfirmed;
    final hops = widget.hopCount;
    final snr = widget.snrRaw;
    final metaStyle = MeshTheme.mono(
      fontSize: 12 * widget.textScale,
      color: metaColor,
    );
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: Wrap(
        spacing: 6,
        runSpacing: 2,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (!widget.isOutgoing && hops != null)
            RouteChip(isDirect: true, hops: hops),
          Text(formatChatTime(context, widget.timestamp!), style: metaStyle),
          if (!widget.isOutgoing && snr != null)
            Text(
              l10n.mcoimg_snr((snr / 4).toStringAsFixed(1)),
              style: metaStyle,
            ),
          if (widget.isOutgoing && status != null)
            MessageStatusIcon(
              size: 16 * widget.textScale,
              isAcked: false,
              isChannel: true,
              isPending: status == McoimgMessageStatus.pending,
              isFailed: failed,
              onColor: metaColor,
            ),
          if (widget.isOutgoing && failed) ...[
            Text(
              unconfirmed
                  ? l10n.mcoimg_sendUnconfirmedRow
                  : l10n.mcoimg_sendFailedRow,
              style: TextStyle(
                fontSize: 12 * widget.textScale,
                color: Theme.of(context).colorScheme.error,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (widget.onRetry != null)
              TextButton.icon(
                onPressed: widget.onRetry,
                icon: const Icon(Icons.refresh, size: 20),
                label: Text(l10n.common_retry),
              ),
          ],
        ],
      ),
    );
  }

  void _openViewer(McoimgDecodeResult result) {
    openMcoimgViewer(
      context,
      result: result,
      title: widget.title ?? context.l10n.mcoimg_imagePreview,
      onSavePng: widget.onSavePng ?? () => saveMcoimgPng(context, result),
      onCopy: () => _copyPayload(result),
    );
  }

  /// Copies the standard text form other MCOimg clients understand: the
  /// stored token for text images, `im3:`/`im4:` + Base91 for binary ones.
  Future<void> _copyPayload(McoimgDecodeResult result) async {
    final token = widget.textToken;
    final version = result.version;
    final String value;
    if (token != null) {
      value = token;
    } else if (version != null) {
      value = mcoimgTextTokenForBody(version, result.body);
    } else {
      return;
    }
    final l10n = context.l10n;
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    showDismissibleSnackBar(context, content: Text(l10n.mcoimg_payloadCopied));
  }
}

/// Shown when decoding did not finish (it timed out or the decode worker
/// failed), with a Retry that decodes again.
class _DecodeFailedPlaceholder extends StatelessWidget {
  const _DecodeFailedPlaceholder({
    required this.textScale,
    required this.onRetry,
  });

  final double textScale;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(MeshRadii.sm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.broken_image_outlined,
                size: 20,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  l10n.mcoimg_decodeFailed,
                  style: TextStyle(
                    fontSize: 14 * textScale,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh, size: 20),
            label: Text(l10n.common_retry),
          ),
        ],
      ),
    );
  }
}

/// Shown for an image this build cannot draw (an unknown format version or
/// an unsupported codec feature). A text image keeps its original text,
/// selectable, so nothing the sender wrote is lost.
class _UnsupportedPlaceholder extends StatelessWidget {
  const _UnsupportedPlaceholder({required this.text, required this.textScale});

  final String? text;
  final double textScale;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final original = text;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(MeshRadii.sm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.image_not_supported_outlined,
                size: 20,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  context.l10n.mcoimg_unsupportedFormat,
                  style: TextStyle(
                    fontSize: 14 * textScale,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          if (original != null && original.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              context.l10n.mcoimg_unsupportedTokenText,
              style: TextStyle(
                fontSize: 12 * textScale,
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 2),
            SelectableText(
              original,
              style: MeshTheme.mono(
                fontSize: 12 * textScale,
                color: scheme.onSurface,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
