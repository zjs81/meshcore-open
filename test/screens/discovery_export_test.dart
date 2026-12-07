import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/discovery_screen.dart';
import 'package:meshcore_open/utils/platform_info.dart';

const _json = '[{"name":"Hilltop"}]';

class _Radio extends MeshCoreConnector {
  @override
  bool get isConnected => true;
  @override
  String exportDiscoveredContactsJson() => _json;
}

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  // Web downloads the file like the other exports instead of opening the
  // browser's share sheet.
  testWidgets('web downloads the discovered contacts file', (tester) async {
    final shares = <MethodCall>[];
    const share = MethodChannel('dev.fluttercommunity.plus/share');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(share, (call) async {
      shares.add(call);
      return 'dev.fluttercommunity.plus/share/unavailable';
    });
    final downloads = Directory.systemTemp.createTempSync('discovery_export');
    final previous = Directory.current;
    // On the VM, XFile.saveTo writes the download into the current folder.
    Directory.current = downloads;
    PlatformInfo.debugIsWebOverride = true;
    addTearDown(() {
      PlatformInfo.debugIsWebOverride = null;
      Directory.current = previous;
      messenger.setMockMethodCallHandler(share, null);
      downloads.deleteSync(recursive: true);
    });

    await tester.pumpWidget(
      ChangeNotifierProvider<MeshCoreConnector>.value(
        value: _Radio(),
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: DiscoveryScreen(),
        ),
      ),
    );
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.discoveredContacts_export));
    final file = File('${downloads.path}/meshcore_discovered_contacts.json');
    final exported = find.text(
      l10n.discoveredContacts_exported('meshcore_discovered_contacts.json'),
    );
    // The file is written in real time, the rest runs in test time.
    for (var i = 0; i < 200 && exported.evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 20));
    }

    expect(shares, isEmpty);
    expect(file.readAsStringSync(), _json);
    expect(exported, findsOneWidget);
    // The page hides its snackbar when it closes, after the app is gone.
    ScaffoldMessenger.of(
      tester.element(find.byType(DiscoveryScreen)),
    ).removeCurrentSnackBar();
    await tester.pump();
  });
}
