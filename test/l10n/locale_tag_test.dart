import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/locale_tag.dart';

void main() {
  // Same localization setup as MeshCoreApp in lib/main.dart.
  Future<Locale> resolvedLocale(
    WidgetTester tester,
    List<Locale> system, {
    String? saved,
  }) async {
    tester.platformDispatcher.localesTestValue = system;
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    late Locale locale;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: saved == null ? null : localeFromTag(saved),
        localeListResolutionCallback: resolveAppLocale,
        home: Builder(
          builder: (context) {
            locale = Localizations.localeOf(context);
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    return locale;
  }

  testWidgets('an unsupported system language falls back to English', (
    tester,
  ) async {
    expect(
      await resolvedLocale(tester, const [Locale('el', 'GR')]),
      const Locale('en'),
    );
  });

  testWidgets('a supported system language is kept', (tester) async {
    expect(
      await resolvedLocale(tester, const [Locale('de', 'DE')]),
      const Locale('de'),
    );
  });

  testWidgets('the first supported preferred language wins', (tester) async {
    expect(
      await resolvedLocale(tester, const [Locale('el', 'GR'), Locale('de')]),
      const Locale('de'),
    );
  });

  testWidgets('Portuguese regions resolve as before', (tester) async {
    expect(
      await resolvedLocale(tester, const [Locale('pt', 'PT')]),
      const Locale('pt', 'PT'),
    );
    expect(
      await resolvedLocale(tester, const [Locale('pt', 'BR')]),
      const Locale('pt'),
    );
  });

  testWidgets('a saved language wins over the system language', (tester) async {
    expect(
      await resolvedLocale(tester, const [Locale('el', 'GR')], saved: 'de'),
      const Locale('de'),
    );
    expect(
      await resolvedLocale(tester, const [Locale('de')], saved: 'pt_PT'),
      const Locale('pt', 'PT'),
    );
  });

  test('no system languages falls back to English', () {
    expect(
      resolveAppLocale(const [], AppLocalizations.supportedLocales),
      const Locale('en'),
    );
  });
}
