import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/screens/themes_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/chat_background_image_store.dart';
import 'package:meshcore_open/services/chat_background_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';

void main() {
  final l10n = AppLocalizationsEn();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  // A refused read (web, Windows) must behave exactly like an empty clipboard.
  for (final (label, Future<Object?> Function() read) in [
    ('empty clipboard', () async => null),
    (
      'refused clipboard read',
      () async => throw PlatformException(
        code: 'paste_fail',
        message: 'Clipboard.getData failed.',
      ),
    ),
  ]) {
    testWidgets('$label opens an empty Import theme dialog', (tester) async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
            if (call.method == 'Clipboard.getData') return read();
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null),
      );

      // A date with no holiday nearby, so no automatic holiday theme applies.
      final settings = AppSettingsService(clock: () => DateTime(2026, 7, 1));
      await tester.runAsync(settings.loadSettings);
      final backgrounds = ChatBackgroundService(
        settings,
        imageStore: InMemoryChatBackgroundImageStore(),
      );
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: settings),
            ChangeNotifierProvider.value(value: backgrounds),
          ],
          child: MaterialApp(
            theme: MeshTheme.dark(),
            locale: const Locale('en'),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            home: const ThemesScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.byIcon(Icons.more_vert),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.themes_pasteCode));
      await tester.pumpAndSettle();

      final dialog = find.byType(AlertDialog);
      expect(dialog, findsOneWidget);
      expect(
        find.descendant(of: dialog, matching: find.text(l10n.themes_import)),
        findsWidgets,
      );
      final field = tester.widget<TextField>(
        find.descendant(of: dialog, matching: find.byType(TextField)),
      );
      expect(field.controller!.text, isEmpty);
    });
  }
}
