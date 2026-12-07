import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';

// See documentation/app-name-and-icon.md.
const appName = 'MeshCore Open';

void main() {
  test('every platform shows the same app name', () {
    // Each pattern captures the name shown by one file.
    final names = {
      'android/app/src/main/AndroidManifest.xml': [r'android:label="([^"]*)"'],
      'ios/Runner/Info.plist': [
        r'<key>CFBundleDisplayName</key>\s*<string>([^<]*)</string>',
        r'<key>CFBundleName</key>\s*<string>([^<]*)</string>',
      ],
      'macos/Runner/Configs/AppInfo.xcconfig': [r'^PRODUCT_NAME = (.*)$'],
      'windows/runner/main.cpp': [r'window\.Create\(L"([^"]*)"'],
      'windows/runner/Runner.rc': [r'"FileDescription", "([^"]*)"'],
      'linux/runner/my_application.cc': [
        r'gtk_header_bar_set_title\(header_bar, "([^"]*)"\)',
        r'gtk_window_set_title\(window, "([^"]*)"\)',
      ],
      'scripts/appimage/com.meshcore.meshcore_open.desktop': [r'^Name=(.*)$'],
      'web/index.html': [
        r'<title>([^<]*)</title>',
        r'name="apple-mobile-web-app-title" content="([^"]*)"',
      ],
      'web/manifest.json': [r'"name": "([^"]*)"', r'"short_name": "([^"]*)"'],
      'lib/main.dart': [r"title: '([^']*)'"],
      'lib/services/notification_service.dart': [r"appName: '([^']*)'"],
      'lib/l10n/app_en.arb': [r'"appTitle": "([^"]*)"'],
      'metadata/en-US/title.txt': [r'^(.*)$'],
    };
    for (final MapEntry(key: path, value: patterns) in names.entries) {
      final text = File(path).readAsStringSync();
      for (final pattern in patterns) {
        final match = RegExp(pattern, multiLine: true).firstMatch(text);
        expect(match?.group(1), appName, reason: '$path: $pattern');
      }
    }
  });

  test('the macOS test host and scheme use the .app name', () {
    final project = File(
      'macos/Runner.xcodeproj/project.pbxproj',
    ).readAsStringSync();
    final testHosts = RegExp(
      r'TEST_HOST = "([^"]*)";',
    ).allMatches(project).map((m) => m.group(1));
    expect(testHosts, hasLength(3));
    expect(
      testHosts,
      everyElement(
        '\$(BUILT_PRODUCTS_DIR)/$appName.app/'
        '\$(BUNDLE_EXECUTABLE_FOLDER_PATH)/$appName',
      ),
    );
    final scheme = File(
      'macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme',
    ).readAsStringSync();
    final buildableNames = RegExp(
      r'BuildableName = "([^"]*\.app)"',
    ).allMatches(scheme).map((m) => m.group(1));
    expect(buildableNames, hasLength(5));
    expect(buildableNames, everyElement('$appName.app'));
  });

  test('the Windows app data folder names stay the same', () {
    // path_provider_windows builds %APPDATA%\<CompanyName>\<ProductName>,
    // where settings and the history database live.
    final rc = File('windows/runner/Runner.rc').readAsStringSync();
    expect(rc, contains('"CompanyName", "com.meshcore"'));
    expect(rc, contains('"ProductName", "meshcore_open"'));
  });

  test('the copyright matches the LICENSE holder', () {
    final holder = RegExp(
      r'^Copyright \(c\) (.+)$',
      multiLine: true,
    ).firstMatch(File('LICENSE').readAsStringSync())!.group(1);
    final macCopyright = RegExp(r'^PRODUCT_COPYRIGHT = (.*)$', multiLine: true)
        .firstMatch(
          File('macos/Runner/Configs/AppInfo.xcconfig').readAsStringSync(),
        )
        ?.group(1);
    expect(macCopyright, 'Copyright © $holder');
    final windowsCopyright = RegExp(
      r'"LegalCopyright", "([^"]*)"',
    ).firstMatch(File('windows/runner/Runner.rc').readAsStringSync())?.group(1);
    expect(windowsCopyright, 'Copyright (C) $holder');
  });

  test('the macOS and Windows icons are not the Flutter template icons', () {
    // SHA-256 of the icons that `flutter create` writes.
    final templateIcons = {
      'macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_1024.png':
          '6232e5815af17e25e0268b2fec7aea9e068cc92ec709e9605c2b31df4ff2a313',
      'windows/runner/resources/app_icon.ico':
          'c098d3fc85cacff98b8e69811b48e9f0d852fcee278132d794411d978869cbf8',
    };
    for (final MapEntry(key: path, value: templateHash)
        in templateIcons.entries) {
      final hash = sha256.convert(File(path).readAsBytesSync()).toString();
      expect(hash, isNot(templateHash), reason: path);
    }
  });
}
