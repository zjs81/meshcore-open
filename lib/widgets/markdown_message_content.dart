import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

import '../helpers/link_handler.dart';

/// Heuristic: does this text contain markdown constructs worth rendering as
/// rich text rather than plain (linkified) text? Keeps normal chatter on the
/// existing linkify path so incidental `*`/`_`/`#` characters aren't
/// misinterpreted.
bool looksLikeMarkdown(String text) {
  if (text.isEmpty) return false;
  // Inline: bold/italic (**text** / __text__ with at least one inner char),
  // inline code (`...`), md links [t](url), and block-level markers below.
  if (RegExp(r'\*\*[^*\n]+\*\*|__[^_\n]+__').hasMatch(text)) return true;
  if (text.contains('`')) return true; // inline code
  if (RegExp(r'\[[^\]]+\]\(https?://').hasMatch(text)) return true; // md links
  if (RegExp(r'(^|\n)#{1,6} ').hasMatch(text)) return true; // headings
  if (RegExp(r'(^|\n)\s*[-*]\s+\S').hasMatch(text)) return true; // bullet list
  if (RegExp(r'(^|\n)\s*\d+\.\s+\S').hasMatch(text)) return true; // ordered list
  if (RegExp(r'(^|\n)>+\s+\S').hasMatch(text)) return true; // blockquote
  if (RegExp(r'(^|\n)(---|\*\*\*|___)\s*$').hasMatch(text)) return true; // hr
  return false;
}

/// Renders message body text. Uses [flutter_markdown] when the text looks
/// like markdown, otherwise falls back to the existing linkify rendering so
/// plain text keeps link detection + desktop text selection. When a markdown
/// link/image/reference is tapped, it is opened through [LinkHandler] (which
/// shows the same confirmation dialog as the rest of the app).
class MarkdownMessageContent extends StatelessWidget {
  final String displayText;
  final String? originalText;
  final TextStyle style;
  final TextStyle? originalStyle;
  final bool showOriginalFirst;
  final VoidCallback? onSecondaryTap;
  final ValueChanged<String>? onHashtagTap;
  final Color? backgroundColor;
  final bool selectable;

  const MarkdownMessageContent({
    super.key,
    required this.displayText,
    required this.style,
    this.originalText,
    this.originalStyle,
    this.showOriginalFirst = true,
    this.onSecondaryTap,
    this.onHashtagTap,
    this.backgroundColor,
    this.selectable = true,
  });

  @override
  Widget build(BuildContext context) {
    final trimmedDisplay = displayText.trim();
    final trimmedOriginal = originalText?.trim();
    final shouldShowOriginal =
        trimmedOriginal != null &&
        trimmedOriginal.isNotEmpty &&
        trimmedOriginal != trimmedDisplay;

    final originalWidget = shouldShowOriginal
        ? buildBody(context, trimmedOriginal, originalStyle ?? style.copyWith(fontStyle: FontStyle.italic), onSecondaryTap: onSecondaryTap, onHashtagTap: onHashtagTap, backgroundColor: backgroundColor, selectable: selectable)
        : null;
    final translatedWidget = buildBody(context, trimmedDisplay, style, onSecondaryTap: onSecondaryTap, onHashtagTap: onHashtagTap, backgroundColor: backgroundColor, selectable: selectable);

    if (!shouldShowOriginal) return translatedWidget;

    final children = showOriginalFirst
        ? [originalWidget!, const SizedBox(height: 6), translatedWidget]
        : [translatedWidget, const SizedBox(height: 6), originalWidget!];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
  }

  static Widget buildBody(
    BuildContext context,
    String text,
    TextStyle style, {
    VoidCallback? onSecondaryTap,
    ValueChanged<String>? onHashtagTap,
    Color? backgroundColor,
    bool selectable = true,
  }) {
    if (!looksLikeMarkdown(text)) {
      return LinkHandler.buildLinkifyText(
        context: context,
        text: text,
        style: style,
        backgroundColor: backgroundColor,
        onSecondaryTap: onSecondaryTap,
        onHashtagTap: onHashtagTap,
        selectable: selectable,
      );
    }
    // Markdown rendering. Wrap in a try/catch so a pathological input can
    // never crash the bubble — fall back to the linkify renderer.
    try {
      return MarkdownBody(
        data: text,
        selectable: true,
        styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
          p: style,
          a: style.copyWith(
            color: LinkHandler.defaultLinkStyle(context, style).color,
            decoration: TextDecoration.underline,
          ),
        ),
        onTapLink: (hrefText, href, title) {
          if (href != null) LinkHandler.handleLinkTap(context, href);
        },
        listItemCrossAxisAlignment:
            MarkdownListItemCrossAxisAlignment.start,
      );
    } catch (_) {
      return LinkHandler.buildLinkifyText(
        context: context,
        text: text,
        style: style,
        backgroundColor: backgroundColor,
        onSecondaryTap: onSecondaryTap,
        onHashtagTap: onHashtagTap,
        selectable: selectable,
      );
    }
  }
}
