import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../l10n/app_localizations.dart';
import '../../services/mcoimg/mcoimg_optimizer.dart';

/// Readable, localized name of a palette profile.
String mcoimgPaletteName(AppLocalizations l10n, PaletteProfile profile) {
  final count = mcoimgProfileColorCount(profile);
  return switch (profile) {
    PaletteProfile.mono => l10n.mcoimg_paletteMonochrome,
    PaletteProfile.master4 ||
    PaletteProfile.master8 ||
    PaletteProfile.master16 ||
    PaletteProfile.master32 ||
    PaletteProfile.master64 => l10n.mcoimg_paletteColors(count),
    PaletteProfile.grayscale8 ||
    PaletteProfile.grayscale16 ||
    PaletteProfile.grayscale32 => l10n.mcoimg_paletteGrays(count),
    _ => l10n.mcoimg_paletteExtended(count),
  };
}

/// Estimated airtime the way the send preview shows it.
String mcoimgFormatAirtime(AppLocalizations l10n, Duration? airtime) {
  if (airtime == null) return l10n.mcoimg_airtimeUnknown;
  if (airtime.inMilliseconds < 1000) return '${airtime.inMilliseconds} ms';
  return '${(airtime.inMilliseconds / 1000).toStringAsFixed(1)} s';
}
