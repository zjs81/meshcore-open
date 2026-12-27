import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/path_selection.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/utils/app_logger.dart';
import 'package:meshcore_open/widgets/login_dialog_parts.dart';
import 'package:meshcore_open/widgets/repeater_login_dialog.dart';
import 'package:meshcore_open/widgets/room_login_dialog.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));
final _key = Uint8List.fromList(List<int>.generate(32, (i) => i + 1));

class _Connector extends MeshCoreConnector {
  final _frames = StreamController<Uint8List>.broadcast();
  bool connected = true;
  bool sendFails = false;
  int logins = 0;

  /// Holds back the clock sync that follows a login.
  Completer<void>? clockSync;

  void answer(int code) => _frames.add(
    Uint8List.fromList([code, 1, ..._key.sublist(0, 6), 0, 0, 0, 0]),
  );

  @override
  bool get isConnected => connected;

  @override
  MeshCoreConnectionState get state => connected
      ? MeshCoreConnectionState.connected
      : MeshCoreConnectionState.disconnected;

  @override
  Stream<Uint8List> get receivedFrames => _frames.stream;

  @override
  Future<PathSelection> preparePathForContactSend(Contact contact) async =>
      const PathSelection(pathBytes: [], hopCount: 0, useFlood: true);

  @override
  void recordRepeaterPathResult(
    Contact contact,
    PathSelection selection,
    bool success,
    int? tripTimeMs,
  ) {}

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    if (sendFails) throw Exception('gone');
    if (data.first == cmdSendLogin) {
      logins++;
    } else {
      await clockSync?.future;
    }
  }
}

/// Cancelling a stream finishes in the real event loop, so let it run.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  for (final room in [false, true]) {
    group(room ? 'room' : 'repeater', () {
      late _Connector connector;
      late AppSettingsService settings;
      var loggedIn = 0;
      final contact = Contact(
        publicKey: _key,
        name: 'Hill',
        type: room ? advTypeRoom : advTypeRepeater,
        pathLength: -1,
        path: Uint8List(0),
        lastSeen: DateTime(2026),
      );

      Future<void> open(
        WidgetTester tester, {
        String? saved,
        double textScale = 1,
        int attempts = 1,
      }) async {
        SharedPreferences.setMockInitialValues({});
        PrefsManager.reset();
        await PrefsManager.initialize();
        if (saved != null) {
          await StorageService().saveRepeaterPassword(
            contact.publicKeyHex,
            saved,
          );
        }
        settings = AppSettingsService();
        await settings.updateSettings(
          settings.settings.copyWith(loginAttempts: attempts),
        );
        loggedIn = 0;
        void onLogin(String password, bool isAdmin) => loggedIn++;
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
              ChangeNotifierProvider.value(value: settings),
            ],
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: TextScaler.linear(textScale)),
                child: child!,
              ),
              home: Scaffold(
                body: Builder(
                  builder: (context) => TextButton(
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (_) => room
                          ? RoomLoginDialog(room: contact, onLogin: onLogin)
                          : RepeaterLoginDialog(
                              repeater: contact,
                              onLogin: onLogin,
                            ),
                    ),
                    child: const Text('open'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('open'));
        await _settle(tester);
      }

      String password(WidgetTester tester) =>
          tester.widget<TextField>(find.byType(TextField)).controller!.text;

      setUp(() => connector = _Connector());
      tearDown(() => connector.dispose());

      testWidgets('a saved password logs in by itself', (tester) async {
        await open(tester, saved: 'secret');
        expect(find.text(_l10n.login_usingSavedPassword), findsOneWidget);
        expect(find.byType(TextField), findsNothing);
        connector.answer(pushCodeLoginSuccess);
        await _settle(tester);
        expect(loggedIn, 1);
        expect(connector.logins, 1);
        expect(find.byType(AlertDialog), findsNothing);
      });

      testWidgets('the automatic login is sent once, a tapped one retries', (
        tester,
      ) async {
        await open(tester, saved: 'secret', attempts: 3);
        await tester.pump(const Duration(minutes: 5));
        await _settle(tester);
        expect(connector.logins, 1);
        expect(find.text(_l10n.login_noAnswer), findsOneWidget);

        await tester.tap(find.text(_l10n.login_login));
        for (var i = 0; i < 3; i++) {
          await _settle(tester);
          await tester.pump(const Duration(minutes: 5));
        }
        await _settle(tester);
        expect(connector.logins, 4);
      });

      testWidgets('Cancel keeps the form and ignores a late answer', (
        tester,
      ) async {
        await open(tester, saved: 'secret');
        await tester.tap(find.text(_l10n.common_cancel));
        await _settle(tester);
        expect(password(tester), 'secret');
        expect(find.byType(LoginProblemMessage), findsNothing);
        connector.answer(pushCodeLoginSuccess);
        await tester.pump(const Duration(minutes: 5));
        await _settle(tester);
        expect(loggedIn, 0);
        expect(connector.logins, 1);
        expect(find.text(_l10n.login_login), findsOneWidget);

        await tester.tap(find.text(_l10n.common_cancel));
        await _settle(tester);
        expect(find.byType(AlertDialog), findsNothing);
      });

      if (!room) {
        testWidgets('Cancel during the clock sync keeps the form', (
          tester,
        ) async {
          await open(tester, saved: 'secret');
          await settings.updateSettings(
            settings.settings.copyWith(clockSyncAfterLogin: true),
          );
          final sync = connector.clockSync = Completer<void>();
          connector.answer(pushCodeLoginSuccess);
          await _settle(tester);
          await tester.tap(find.text(_l10n.common_cancel));
          await _settle(tester);
          sync.complete();
          await _settle(tester);
          expect(loggedIn, 0);
          expect(find.text(_l10n.login_login), findsOneWidget);
        });
      }

      testWidgets('closing the dialog stops the retries quietly', (
        tester,
      ) async {
        final log = AppDebugLogService();
        appLogger.initialize(log, enabled: true);
        addTearDown(() => appLogger.setEnabled(false));
        await open(tester, attempts: 3);
        await tester.tap(find.text(_l10n.login_login));
        await _settle(tester);
        await tester.tap(find.text(_l10n.common_cancel));
        await _settle(tester);
        await tester.pump(const Duration(minutes: 5));
        await _settle(tester);
        expect(connector.logins, 1);
        expect(log.entries.where((e) => e.message.contains('error')), isEmpty);
      });

      testWidgets('a rejected password is named, without routing', (
        tester,
      ) async {
        await open(tester, saved: 'secret');
        connector.answer(pushCodeLoginFail);
        await _settle(tester);
        expect(find.text(_l10n.login_passwordRejected), findsOneWidget);
        expect(find.byTooltip(_l10n.login_routingMode), findsNothing);
        expect(password(tester), 'secret');
        expect(connector.logins, 1);

        await tester.showKeyboard(find.byType(TextField));
        tester.testTextInput.enterText('other');
        await tester.pump();
        expect(find.byType(LoginProblemMessage), findsNothing);
        expect(password(tester), 'other');
      });

      testWidgets('no answer shows the routing controls', (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await open(tester, saved: 'secret', textScale: 2);
        await tester.pump(const Duration(minutes: 5));
        await _settle(tester);
        expect(find.text(_l10n.login_noAnswer), findsOneWidget);
        expect(find.byTooltip(_l10n.login_routingMode), findsOneWidget);
        expect(find.text(_l10n.login_managePaths), findsOneWidget);

        // Editing puts them back under Advanced and keeps the keyboard.
        await tester.showKeyboard(find.byType(TextField));
        tester.testTextInput.enterText('other');
        await tester.pump();
        expect(find.byTooltip(_l10n.login_routingMode), findsNothing);
        tester.testTextInput.enterText('others');
        await tester.pump();
        expect(password(tester), 'others');
      });

      testWidgets('a login that cannot be sent says so', (tester) async {
        connector.sendFails = true;
        await open(tester, saved: 'secret');
        expect(find.text(_l10n.login_notSent), findsOneWidget);
      });

      testWidgets('nothing is sent without a saved password or a radio', (
        tester,
      ) async {
        await open(tester);
        expect(find.byType(TextField), findsOneWidget);
        expect(connector.logins, 0);

        await tester.pumpWidget(const SizedBox());
        connector.connected = false;
        await open(tester, saved: 'secret');
        expect(password(tester), 'secret');
        expect(connector.logins, 0);
      });
    });
  }
}
