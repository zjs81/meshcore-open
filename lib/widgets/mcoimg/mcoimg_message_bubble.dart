import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/mcoimg/mcoimg_message.dart';
import '../../services/mcoimg/mcoimg_codec_service.dart';
import '../../services/mcoimg/mcoimg_transport.dart';
import 'mcoimg_renderer.dart';

/// Renders a received or sent MCOimg image inside a chat bubble.
///
/// Text images decode from their stored `im3:`/`im4:` token; binary channel
/// images decode from their stored application payload. Decoding is memoised
/// per widget instance so a rebuild does not re-run the codec.
class McoimgMessageBubble extends StatefulWidget {
  const McoimgMessageBubble({
    super.key,
    this.textToken,
    this.binaryPayload,
    this.isOutgoing = false,
    this.maxSize = 200,
    this.caption,
    this.onOpenFullScreen,
    this.onSavePng,
  });

  /// A stored `im3:`/`im4:` token, if this is a text image.
  final String? textToken;

  /// A stored application payload (`subtypeVersion | body`), if binary.
  final Uint8List? binaryPayload;

  final bool isOutgoing;
  final double maxSize;
  final String? caption;
  final VoidCallback? onOpenFullScreen;
  final VoidCallback? onSavePng;

  @override
  State<McoimgMessageBubble> createState() => _McoimgMessageBubbleState();
}

class _McoimgMessageBubbleState extends State<McoimgMessageBubble> {
  static const McoimgCodecService _codec = McoimgCodecService();
  McoimgDecodeResult? _result;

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
    final token = widget.textToken;
    if (token != null) {
      _result = _codec.decodeTextToken(token);
      return;
    }
    final payload = widget.binaryPayload;
    if (payload != null && payload.isNotEmpty) {
      final version = McoimgVersion.fromNumber(payload[0] & 0x0f);
      final body = Uint8List.fromList(payload.sublist(1));
      _result = version == null
          ? null
          : _codec.decodeBody(version: version, body: body);
      return;
    }
    _result = null;
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;
    if (result == null || !result.isRenderable) {
      return _UnsupportedPlaceholder(
        text: widget.textToken ?? '',
        caption: widget.caption,
      );
    }
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: widget.onOpenFullScreen,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: McoimgRender(result: result, maxSize: widget.maxSize),
          ),
        ),
        if (widget.caption != null && widget.caption!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(widget.caption!, style: theme.textTheme.bodySmall),
        ],
        const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              result.version == McoimgVersion.v4 ? 'MCOimg v4' : 'MCOimg v3',
              style: theme.textTheme.labelSmall,
            ),
            const SizedBox(width: 8),
            IconButton(
              visualDensity: VisualDensity.compact,
              iconSize: 16,
              tooltip: 'Save as PNG',
              onPressed: widget.onSavePng,
              icon: const Icon(Icons.download_outlined),
            ),
            IconButton(
              visualDensity: VisualDensity.compact,
              iconSize: 16,
              tooltip: 'Copy payload',
              onPressed: () => _copyPayload(result),
              icon: const Icon(Icons.copy_outlined),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _copyPayload(McoimgDecodeResult result) async {
    final String value;
    if (widget.textToken != null) {
      value = widget.textToken!;
    } else {
      value =
          'mcoimg:${result.version?.number ?? 3}:'
          '${result.body.map((b) => b.toRadixString(16).padLeft(2, '0')).join()}';
    }
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Image payload copied')));
  }
}

class _UnsupportedPlaceholder extends StatelessWidget {
  const _UnsupportedPlaceholder({required this.text, this.caption});

  final String text;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.image_not_supported_outlined, size: 20),
          const SizedBox(width: 8),
          Text(
            caption ?? 'Unsupported image format',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
