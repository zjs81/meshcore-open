import '../../l10n/app_localizations.dart';
import '../../services/mcoimg/mcoimg_transport.dart';

/// Localized name of the transport an MCOimg candidate is sent over.
String mcoimgTransportLabel(AppLocalizations l10n, McoimgTransportKind kind) =>
    switch (kind) {
      McoimgTransportKind.channelBinary => l10n.mcoimg_transportChannelData,
      McoimgTransportKind.channelText => l10n.mcoimg_transportChannelText,
      McoimgTransportKind.directText => l10n.mcoimg_transportDirectMessage,
    };
