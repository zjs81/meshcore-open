import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/screens/community_qr_scanner_screen.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/qr_scanner_widget.dart';

final _l10n = AppLocalizationsEn();

class _FakeConnector extends MeshCoreConnector {
  _FakeConnector({this.failSetChannel = true});

  final bool failSetChannel;
  final setChannelNames = <String>[];

  @override
  bool get isConnected => true;
  @override
  String get storageKeyHex => 'aaaaaaaaaa012345';
  @override
  bool get hasLoadedChannels => true;
  @override
  bool get isSyncingChannels => false;
  @override
  int get maxChannels => 8;

  @override
  Future<void> setChannel(int index, String name, Uint8List psk) async {
    setChannelNames.add(name);
    if (failSetChannel) {
      throw Exception('write failed');
    }
  }
}

class _FailingWritesStore extends InMemorySharedPreferencesStore {
  _FailingWritesStore() : super.empty();

  @override
  Future<bool> setValue(String valueType, String key, Object value) =>
      Future.error(StateError('disk full'));
}

Future<void> _pumpScanner(WidgetTester tester, MeshCoreConnector connector) {
  return tester.pumpWidget(
    ChangeNotifierProvider<MeshCoreConnector>.value(
      value: connector,
      child: const MaterialApp(
        locale: Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: CommunityQrScannerScreen(),
      ),
    ),
  );
}

Future<void> _pumpPushedScanner(
  WidgetTester tester,
  MeshCoreConnector connector,
) async {
  await tester.pumpWidget(
    ChangeNotifierProvider<MeshCoreConnector>.value(
      value: connector,
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const CommunityQrScannerScreen(),
                  ),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

// The spinner shown while a code is handled never settles, so pump a fixed
// time for sheets and snackbars to animate in.
Future<void> _pumpFrames(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

QrScannerWidget _scanner(WidgetTester tester) =>
    tester.widget<QrScannerWidget>(find.byType(QrScannerWidget));

String _communityQr(String name) => jsonEncode({
  'type': 'meshcore_community',
  'v': 1,
  'name': name,
  'k': base64Url.encode(List<int>.filled(32, 7)),
});

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  tearDown(() {
    PrefsManager.reset();
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('a channel the radio fails to add is not called an invalid QR', (
    tester,
  ) async {
    final connector = _FakeConnector();
    await _pumpScanner(tester, connector);

    final channelQr = 'meshcore://channel/add?name=Hiking&secret=${'ab' * 16}';
    _scanner(tester).onScanned(channelQr);
    await _pumpFrames(tester);
    await tester.tap(find.text(_l10n.common_add));
    await _pumpFrames(tester);

    expect(connector.setChannelNames.single, 'Hiking');
    expect(find.text(_l10n.channels_invalidQrCode), findsNothing);
    expect(find.text(_l10n.channels_qrAddFailed), findsOneWidget);
    expect(find.byType(QrScannerWidget), findsOneWidget);
    expect(_scanner(tester).validator!(channelQr), isFalse);
  });

  testWidgets('a community that fails to save is not called an invalid QR', (
    tester,
  ) async {
    SharedPreferencesStorePlatform.instance = _FailingWritesStore();
    PrefsManager.reset();
    await PrefsManager.initialize();
    await _pumpScanner(tester, _FakeConnector());

    final qr = _communityQr('Valley');
    _scanner(tester).onScanned(qr);
    await _pumpFrames(tester);
    await tester.tap(find.text(_l10n.community_join));
    await _pumpFrames(tester);

    expect(find.text(_l10n.channels_invalidQrCode), findsNothing);
    expect(find.text(_l10n.channels_qrAddFailed), findsOneWidget);
    expect(find.byType(QrScannerWidget), findsOneWidget);
    expect(_scanner(tester).validator!(qr), isFalse);
  });

  testWidgets('an invalid QR still shows the invalid QR message', (
    tester,
  ) async {
    await _pumpScanner(tester, _FakeConnector());

    final scanner = _scanner(tester);
    expect(scanner.validator!('https://example.com'), isFalse);
    scanner.onValidationFailed!('https://example.com');
    await tester.pump();

    expect(find.text(_l10n.channels_invalidQrCode), findsOneWidget);
    expect(find.text(_l10n.channels_qrAddFailed), findsNothing);
  });

  testWidgets('a community QR in a chosen picture opens the join sheet', (
    tester,
  ) async {
    final qr = _communityQr('Valley');
    const picker = MethodChannel('plugins.flutter.io/image_picker');
    const scanner = MethodChannel(
      'dev.steenbakker.mobile_scanner/scanner/method',
    );
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(picker, (call) async => '/qr.png');
    messenger.setMockMethodCallHandler(scanner, (call) async {
      if (call.method != 'analyzeImage') return null;
      return {
        'data': [
          {'rawValue': qr, 'format': 256},
        ],
      };
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(picker, null);
      messenger.setMockMethodCallHandler(scanner, null);
    });
    await _pumpScanner(tester, _FakeConnector());

    await tester.tap(find.byTooltip(_l10n.contacts_qrFromGallery));
    await _pumpFrames(tester);

    expect(find.text(_l10n.community_joinTitle), findsOneWidget);
  });

  testWidgets(
    'double-tapping Join or tapping Cancel during dismiss does not throw',
    (tester) async {
      final connector = _FakeConnector(failSetChannel: false);
      await _pumpPushedScanner(tester, connector);

      _scanner(tester).onScanned(_communityQr('Valley'));
      await _pumpFrames(tester);

      final joinButton = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, _l10n.community_join),
      );
      final cancelButton = tester.widget<OutlinedButton>(
        find.widgetWithText(OutlinedButton, _l10n.common_cancel),
      );

      // Simulate rapid double-tap and cross-button tap before dismiss settles.
      joinButton.onPressed!();
      joinButton.onPressed!();
      cancelButton.onPressed!();
      await _pumpFrames(tester);

      expect(tester.takeException(), isNull);
      expect(connector.setChannelNames, hasLength(1));
      // Scanner popped once back to the host route.
      expect(find.text('open'), findsOneWidget);
    },
  );

  testWidgets(
    'double-tapping Cancel during dismiss does not throw or pop the scanner',
    (tester) async {
      final connector = _FakeConnector(failSetChannel: false);
      await _pumpPushedScanner(tester, connector);

      final qr = _communityQr('Valley');
      _scanner(tester).onScanned(qr);
      await _pumpFrames(tester);

      final cancelButton = tester.widget<OutlinedButton>(
        find.widgetWithText(OutlinedButton, _l10n.common_cancel),
      );
      final joinButton = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, _l10n.community_join),
      );

      cancelButton.onPressed!();
      cancelButton.onPressed!();
      joinButton.onPressed!();
      await _pumpFrames(tester);

      expect(tester.takeException(), isNull);
      expect(connector.setChannelNames, isEmpty);
      expect(find.byType(QrScannerWidget), findsOneWidget);
      expect(_scanner(tester).validator!(qr), isFalse);
    },
  );

  testWidgets('unchecking add public channel skips adding a radio channel', (
    tester,
  ) async {
    final connector = _FakeConnector(failSetChannel: false);
    await _pumpPushedScanner(tester, connector);

    _scanner(tester).onScanned(_communityQr('Valley'));
    await _pumpFrames(tester);

    await tester.tap(find.byType(CheckboxListTile));
    await tester.pump();
    await tester.tap(find.text(_l10n.community_join));
    await _pumpFrames(tester);

    expect(tester.takeException(), isNull);
    expect(connector.setChannelNames, isEmpty);
    expect(find.text('open'), findsOneWidget);
  });

  testWidgets('dismissing the join sheet without tapping a button cancels', (
    tester,
  ) async {
    final connector = _FakeConnector(failSetChannel: false);
    await _pumpPushedScanner(tester, connector);

    final qr = _communityQr('Valley');
    _scanner(tester).onScanned(qr);
    await _pumpFrames(tester);
    expect(find.text(_l10n.community_joinTitle), findsOneWidget);

    // Tap the scrim above the sheet to dismiss it without pressing a button.
    await tester.tapAt(const Offset(10, 10));
    await _pumpFrames(tester);

    expect(tester.takeException(), isNull);
    expect(connector.setChannelNames, isEmpty);
    expect(find.byType(QrScannerWidget), findsOneWidget);
    expect(_scanner(tester).validator!(qr), isFalse);
  });
}
