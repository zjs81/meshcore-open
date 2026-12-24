import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_de.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/language_picker_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('every supported locale is offered', () {
    expect(
      appLanguages.map((l) => l.$1).toSet(),
      AppLocalizations.supportedLocales.map((l) => l.toString()).toSet(),
    );
  });

  testWidgets('languages keep their own names in a German app', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    addTearDown(PrefsManager.reset);
    final settings = AppSettingsService();
    addTearDown(settings.dispose);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('de'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showLanguagePickerSheet(context, settings),
              child: Text('now ${appLanguageLabel(context, 'uk')}'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('now Українська'));
    await tester.pumpAndSettle();

    expect(
      find.text(AppLocalizationsDe().appSettings_languageSystem),
      findsOneWidget,
    );
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Englisch'), findsNothing);

    await tester.tap(find.text('Español'));
    await tester.pumpAndSettle();
    expect(settings.settings.languageOverride, 'es');
  });
}
