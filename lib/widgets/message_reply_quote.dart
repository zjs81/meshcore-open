import 'package:flutter/material.dart';

import '../helpers/contact_share_message.dart';
import '../helpers/gif_helper.dart';
import '../helpers/marker_message.dart';
import '../l10n/l10n.dart';
import '../models/message_reply.dart';
import '../services/mcoimg/mcoimg_transport.dart';
import '../theme/mesh_theme.dart';
import 'gif_message.dart';
import 'mesh_ui.dart';

/// Preview of quoted text: a GIF thumbnail, a label for shared places,
/// contacts and drawings, or the text itself.
class MessageReplyContent extends StatelessWidget {
  final String text;
  final double textScale;
  final Color color;
  final int maxLines;
  final double gifSize;

  const MessageReplyContent({
    super.key,
    required this.text,
    required this.textScale,
    required this.color,
    this.maxLines = 2,
    this.gifSize = 80,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final gifId = GifHelper.parseGif(text);
    if (gifId != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(MeshRadii.xs),
        child: GifMessage(
          url: 'https://media.giphy.com/media/$gifId/giphy.gif',
          backgroundColor: Theme.of(
            context,
          ).colorScheme.surfaceContainerHighest,
          fallbackTextColor: color,
          maxSize: gifSize,
        ),
      );
    }
    final share = parseContactShare(text);
    if (share != null) {
      return _label(
        Icons.person_add_alt,
        l10n.contactShare_preview(
          share.name.isEmpty ? share.shortKey : share.name,
        ),
      );
    }
    if (isMcoimgTextToken(text)) {
      return _label(Icons.image_outlined, l10n.notification_sentImage);
    }
    if (parseMarkerText(text) != null) {
      return _label(Icons.location_on_outlined, l10n.chat_location);
    }
    return Text(
      text,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: _style,
    );
  }

  TextStyle get _style => TextStyle(fontSize: 13 * textScale, color: color);

  Widget _label(IconData icon, String label) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 16 * textScale, color: color),
      const SizedBox(width: 4),
      Flexible(
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: _style,
        ),
      ),
    ],
  );
}

/// The quoted message at the top of a direct or room chat bubble. Tapping it
/// goes to the original.
class MessageReplyQuote extends StatelessWidget {
  final MessageReply reply;
  final double textScale;
  final VoidCallback? onTap;

  const MessageReplyQuote({
    super.key,
    required this.reply,
    required this.textScale,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = scheme.surfaceContainerHighest;
    final accent = readableAccent(scheme.primary, background);
    return ClipRRect(
      borderRadius: BorderRadius.circular(MeshRadii.sm),
      child: Material(
        color: background,
        child: InkWell(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: BorderDirectional(
                start: BorderSide(color: accent, width: 4),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.chat_replyTo(reply.senderName),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13 * textScale,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 2),
                MessageReplyContent(
                  text: reply.text,
                  textScale: textScale,
                  color: scheme.onSurface,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
