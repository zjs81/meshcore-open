import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/hop_limit_label.dart';

void main() {
  test('every hop limit has its own label in every language', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      final labels = {for (var i = 0; i <= 64; i++) hopLimitLabel(l10n, i)};
      expect(labels, hasLength(65), reason: '$locale');
    }
  });
}
