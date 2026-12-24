import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/screens/contacts_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/contact_store.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';

final _radioHex = 'a0' * 32;

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  testWidgets('naming a contact works offline and can be undone', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    addTearDown(() => Contact.customNames = const {});
    await (ContactStore()..setPublicKeyHex = _radioHex).saveContacts([
      Contact(
        publicKey: Uint8List.fromList(List.filled(32, 0x11)),
        name: 'node-91',
        type: advTypeRepeater,
        pathLength: 0,
        path: Uint8List(0),
        lastSeen: DateTime.fromMillisecondsSinceEpoch(1700000000000),
      ),
    ]);
    await LastRadioStore().save(
      LastRadio(
        publicKeyHex: _radioHex,
        name: 'Base',
        transport: LastRadio.transportBle,
        bleRemoteId: 'AA:BB:CC:DD:EE:FF',
        savedAt: DateTime.fromMillisecondsSinceEpoch(1700000000000),
      ),
    );
    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);
    await tester.runAsync(() async {
      await connector.restoreLastRadio();
      // Let the batched notification fire here, where its timer is real.
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: connector),
          ChangeNotifierProvider.value(value: AppSettingsService()),
          ChangeNotifierProvider.value(value: UiViewStateService()),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ContactsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // The connector batches its notifications.
    Future<void> settle() async {
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 200));
    }

    Future<void> openDialog(String shownName) async {
      await tester.longPress(find.textContaining(shownName));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.contacts_customName));
      await tester.pumpAndSettle();
    }

    await openDialog('node-91');
    expect(find.text(l10n.contacts_useOriginalName), findsNothing);
    await tester.enterText(find.byType(TextField), 'Hilltop');
    await tester.tap(find.text(l10n.common_save));
    await settle();
    expect(find.textContaining('Hilltop'), findsOneWidget);
    expect(find.textContaining('node-91'), findsNothing);

    await tester.longPress(find.textContaining('Hilltop'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining(l10n.contacts_originalNameValue('node-91')),
      findsOneWidget,
    );
    await tester.tap(find.text(l10n.contacts_customName));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.contacts_useOriginalName));
    await settle();
    expect(find.textContaining('node-91'), findsOneWidget);
    expect(Contact.customNames, isEmpty);
  });
}
