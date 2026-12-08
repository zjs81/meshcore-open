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
  Future<void> setChannel(int index, String name, Uint8List psk) async {
    setChannelNames.add(name);
    throw Exception('write failed');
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

// The spinner shown while a code is handled never settles, so pump a fixed
// time for sheets and snackbars to animate in.
Future<void> _pumpFrames(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

QrScannerWidget _scanner(WidgetTester tester) =>
    tester.widget<QrScannerWidget>(find.byType(QrScannerWidget));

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

    final qr = jsonEncode({
      'type': 'meshcore_community',
      'v': 1,
      'name': 'Valley',
      'k': base64Url.encode(List<int>.filled(32, 7)),
    });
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
    final qr = jsonEncode({
      'type': 'meshcore_community',
      'v': 1,
      'name': 'Valley',
      'k': base64Url.encode(List<int>.filled(32, 7)),
    });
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
}
