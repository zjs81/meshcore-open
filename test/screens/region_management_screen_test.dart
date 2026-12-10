import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/region_management_screen.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/region_store.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  testWidgets('region rows follow a system light/dark switch', (tester) async {
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    RegionStore().saveRegions(['eu']);
    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider<MeshCoreConnector>.value(
        value: connector,
        child: MaterialApp(
          theme: MeshTheme.light(),
          darkTheme: MeshTheme.dark(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const RegionManagementScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    await tester.pumpAndSettle();
    final scheme = MeshTheme.dark().colorScheme;
    expect(tester.widget<Text>(find.text('eu')).style?.color, scheme.onSurface);
    expect(
      tester.widget<Icon>(find.byIcon(Icons.delete_outline)).color,
      scheme.error,
    );
  });
}
