import '../l10n/app_localizations.dart';
import '../models/channel_message.dart';
import '../models/message.dart';
import '../models/translation_support.dart';
import '../services/mcoimg/mcoimg_transport.dart';
import '../services/notification_service.dart';

final RegExp _whitespace = RegExp(r'\s+');

/// Age of a conversation's last message, as short as fits beside its name.
String formatChatListTime(AppLocalizations l10n, DateTime time) {
  final diff = DateTime.now().difference(time);
  if (diff.inMinutes < 1) return l10n.channels_timeNow;
  if (diff.inMinutes < 60) return l10n.channels_timeMinutes(diff.inMinutes);
  if (diff.inHours < 24) return l10n.channels_timeHours(diff.inHours);
  return l10n.channels_timeDays(diff.inDays);
}

/// [text] on one line, with images, GIFs, locations, shared contacts and
/// reactions named instead of shown as the codes that carry them.
String readableMessageText(AppLocalizations l10n, String text) {
  final readable = isMcoimgTextToken(text)
      ? l10n.mcoimg_imagePreview
      : NotificationService.formatNotificationText(text, l10n);
  return readable.replaceAll(_whitespace, ' ').trim();
}

String messagePreviewText(AppLocalizations l10n, Message message) =>
    readableMessageText(
      l10n,
      _shownText(
        message.bodyText,
        message.translatedText,
        message.translationStatus,
        message.isOutgoing,
      ),
    );

String channelMessagePreviewText(
  AppLocalizations l10n,
  ChannelMessage message,
) => readableMessageText(
  l10n,
  _shownText(
    message.text,
    message.translatedText,
    message.translationStatus,
    message.isOutgoing,
  ),
);

String _shownText(
  String text,
  String? translated,
  MessageTranslationStatus status,
  bool isOutgoing,
) =>
    !isOutgoing &&
        status == MessageTranslationStatus.completed &&
        translated != null &&
        translated.trim().isNotEmpty
    ? translated
    : text;
