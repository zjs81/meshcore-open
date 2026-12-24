import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../services/chat_text_scale_service.dart';
import 'message_bubble_frame.dart';
import 'settings_reveal.dart';

/// Chat text size slider with a live sample message. It sets the same value
/// as pinching in a chat.
class ChatTextSizeSetting extends StatelessWidget {
  const ChatTextSizeSetting({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final service = context.watch<ChatTextScaleService>();
    final percent = (service.scale * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsValueSlider(
          icon: Icons.format_size,
          title: l10n.appSettings_chatTextSize(percent),
          subtitle: l10n.appSettings_chatTextSizeSubtitle,
          value: percent,
          min: (ChatTextScaleService.minScale * 100).round(),
          max: (ChatTextScaleService.maxScale * 100).round(),
          valueLabel: (value) => '$value%',
          onChanged: (value) => service.setScale(value / 100),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: LayoutBuilder(
            builder: (context, constraints) => MessageBubbleFrame(
              isOutgoing: false,
              maxWidth: constraints.maxWidth,
              child: Text(
                l10n.appSettings_chatTextSizeSample,
                style: TextStyle(
                  color: MessageBubbleColors.of(
                    context,
                    isOutgoing: false,
                  ).text,
                  // The chat screens' message size.
                  fontSize: 14 * service.scale,
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
          child: TextButton.icon(
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: service.scale == ChatTextScaleService.defaultScale
                ? null
                : service.reset,
            icon: const Icon(Icons.restart_alt, size: 24),
            label: Text(l10n.appSettings_chatTextSizeReset),
          ),
        ),
      ],
    );
  }
}
