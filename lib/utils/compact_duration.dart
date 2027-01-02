import '../l10n/app_localizations.dart';

/// "3d 4h", "2h 28m", "5m 12s" or "42s".
String compactDuration(AppLocalizations l10n, Duration duration) {
  final d = duration.isNegative ? Duration.zero : duration;
  if (d.inDays >= 1) {
    return l10n.deviceInfo_durationDays(d.inDays, d.inHours % 24);
  }
  if (d.inHours >= 1) {
    return l10n.deviceInfo_durationHours(d.inHours, d.inMinutes % 60);
  }
  if (d.inMinutes >= 1) {
    return l10n.deviceInfo_durationMinutes(d.inMinutes, d.inSeconds % 60);
  }
  return l10n.deviceInfo_durationSeconds(d.inSeconds);
}
