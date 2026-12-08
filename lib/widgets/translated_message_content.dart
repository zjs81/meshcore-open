import 'package:flutter/material.dart';

import '../helpers/link_handler.dart';

class TranslatedMessageContent extends StatelessWidget {
  final String displayText;
  final String? originalText;
  final TextStyle style;
  final TextStyle? originalStyle;
  final Color? backgroundColor;
  final bool showOriginalFirst;
  final VoidCallback? onSecondaryTap;
  final ValueChanged<String>? onHashtagTap;
  final bool selectable;

  const TranslatedMessageContent({
    super.key,
    required this.displayText,
    required this.style,
    this.originalText,
    this.originalStyle,
    this.backgroundColor,
    this.showOriginalFirst = true,
    this.onSecondaryTap,
    this.onHashtagTap,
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
        ? LinkHandler.buildLinkifyText(
            context: context,
            text: trimmedOriginal,
            style:
                originalStyle ??
                style.copyWith(
                  fontStyle: FontStyle.italic,
                  fontSize: style.fontSize,
                ),
            backgroundColor: backgroundColor,
            onSecondaryTap: onSecondaryTap,
            onHashtagTap: onHashtagTap,
            selectable: selectable,
          )
        : null;
    final translatedWidget = LinkHandler.buildLinkifyText(
      context: context,
      text: trimmedDisplay,
      style: style,
      backgroundColor: backgroundColor,
      onSecondaryTap: onSecondaryTap,
      onHashtagTap: onHashtagTap,
      selectable: selectable,
    );

    if (!shouldShowOriginal) {
      return translatedWidget;
    }

    final children = showOriginalFirst
        ? [originalWidget!, const SizedBox(height: 6), translatedWidget]
        : [translatedWidget, const SizedBox(height: 6), originalWidget!];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
  }
}
