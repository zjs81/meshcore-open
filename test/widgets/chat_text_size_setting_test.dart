import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/chat_text_size_setting.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _l10n = AppLocalizationsEn();

Future<ChatTextScaleService> _pump(
  WidgetTester tester, {
  double systemScale = 1,
}) async {
  final service = ChatTextScaleService();
  addTearDown(service.dispose);
  await service.initialize();
  await tester.pumpWidget(
    ChangeNotifierProvider.value(
      value: service,
      child: MaterialApp(
        theme: MeshTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: systemScale,
          child: const Scaffold(
            body: SingleChildScrollView(child: ChatTextSizeSetting()),
          ),
        ),
      ),
    ),
  );
  return service;
}

double _sampleSize(WidgetTester tester) => tester
    .widget<Text>(find.text(_l10n.appSettings_chatTextSizeSample))
    .style!
    .fontSize!;

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({'chat_text_scale': 1.5});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  testWidgets('slider changes the sample and saves the pinch value', (
    tester,
  ) async {
    final service = await _pump(tester);
    expect(find.text(_l10n.appSettings_chatTextSize(150)), findsOneWidget);
    expect(_sampleSize(tester), 21);
    final slider = tester.widget<Slider>(find.byType(Slider));
    expect((slider.min, slider.max, slider.label), (80, 180, '150%'));

    await tester.drag(find.byType(Slider), const Offset(1000, 0));
    await tester.pump(const Duration(milliseconds: 300));

    expect(service.scale, 1.8);
    expect(find.text(_l10n.appSettings_chatTextSize(180)), findsOneWidget);
    expect(_sampleSize(tester), closeTo(25.2, 0.001));
    expect(PrefsManager.instance.getDouble('chat_text_scale'), 1.8);
  });

  testWidgets('reset returns to the default and is then disabled', (
    tester,
  ) async {
    final service = await _pump(tester);
    final reset = find.widgetWithText(
      TextButton,
      _l10n.appSettings_chatTextSizeReset,
    );
    await tester.tap(reset);
    await tester.pump();

    expect(service.scale, 1.0);
    expect(PrefsManager.instance.getDouble('chat_text_scale'), 1.0);
    expect(tester.widget<TextButton>(reset).onPressed, isNull);
  });

  testWidgets('fits a narrow screen with large system text', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pump(tester, systemScale: 2);
    expect(tester.takeException(), isNull);
  });
}
