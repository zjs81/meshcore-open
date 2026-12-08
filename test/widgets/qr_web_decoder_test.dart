import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/qr_scanner_widget.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
// ignore: implementation_imports
import 'package:mobile_scanner/src/method_channel/mobile_scanner_method_channel.dart';

class _RecordingPlatform extends MethodChannelMobileScanner {
  final urls = <String>[];

  @override
  void setBarcodeLibraryScriptUrl(String scriptUrl) => urls.add(scriptUrl);
}

Future<List<String>> _scriptUrlsSet(WidgetTester tester, bool isWeb) async {
  final original = MobileScannerPlatform.instance;
  final platform = _RecordingPlatform();
  MobileScannerPlatform.instance = platform;
  PlatformInfo.debugIsWebOverride = isWeb;
  addTearDown(() {
    MobileScannerPlatform.instance = original;
    PlatformInfo.debugIsWebOverride = null;
  });
  await tester.pumpWidget(
    MaterialApp(home: QrScannerWidget(onScanned: (_) {})),
  );
  return platform.urls;
}

void main() {
  testWidgets('web scanner loads the decoder from the app host', (
    tester,
  ) async {
    expect(await _scriptUrlsSet(tester, true), [zxingWasmScriptUrl]);
  });

  testWidgets('other platforms leave the decoder URL alone', (tester) async {
    expect(await _scriptUrlsSet(tester, false), isEmpty);
  });

  test('web zxing-wasm copy matches the version mobile_scanner loads', () {
    final config = File('.dart_tool/package_config.json').absolute;
    final packages = jsonDecode(config.readAsStringSync())['packages'] as List;
    final plugin = packages.firstWhere((p) => p['name'] == 'mobile_scanner');
    final versions = config.uri
        .resolve('${plugin['rootUri']}/')
        .resolve('lib/src/web/web_library_versions.dart');
    final version = RegExp(
      r"zxingWasmVersion = '([^']+)'",
    ).firstMatch(File.fromUri(versions).readAsStringSync())!.group(1);

    expect(
      zxingWasmScriptUrl,
      'zxing-wasm/$version/index.js',
      reason:
          'mobile_scanner now loads zxing-wasm $version: update '
          'web/zxing-wasm/ as its README says',
    );
    final script = File('web/$zxingWasmScriptUrl').readAsStringSync();
    expect(script, contains('zxing-wasm@$version/'));
    expect(script, contains('load zxing_reader.wasm from this script'));
    expect(
      File('web/zxing-wasm/$version/zxing_reader.wasm').existsSync(),
      isTrue,
    );
  });
}
