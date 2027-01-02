import 'app_localizations.dart';

/// The name of an auto-add hop limit, such as "No limit" or "1 (direct only)".
///
/// Only 0 and 1 have a text of their own. The plural rules cannot say that in
/// every language: Russian also uses its form for 1 at 21, 31 and 41.
String hopLimitLabel(AppLocalizations l10n, int hops) =>
    hops <= 1 ? l10n.contactsSettings_hopLimitOption(hops) : '$hops';
