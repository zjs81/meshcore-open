import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../scripts/web_offline_manifest.dart';

void main() {
  late Directory dir;

  setUp(() => dir = Directory.systemTemp.createTempSync('web_offline_'));
  tearDown(() => dir.deleteSync(recursive: true));

  void write(String path, String content) => File('${dir.path}/$path')
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(content);

  test('lists the files the app loads, with checksums', () {
    for (final path in [
      'index.html',
      'main.dart.js',
      'main.dart.js.map',
      '.last_build_id',
      'offline-manifest.json',
      'offline_service_worker.js',
      'flutter_service_worker.js',
      'canvaskit/canvaskit.wasm',
      'canvaskit/canvaskit.js.symbols',
      'canvaskit/chromium/canvaskit.wasm',
      'canvaskit/skwasm.wasm',
      'canvaskit/wimp.wasm',
      'canvaskit/webparagraph/canvaskit.wasm',
      'fallback-fonts/notoemoji/v1/a.woff2',
      'assets/a b#1.png',
    ]) {
      write(path, path);
    }

    final files = offlineManifest(dir)['files'] as Map<String, String>;
    expect(files.keys, [
      'assets/a%20b%231.png',
      'canvaskit/canvaskit.wasm',
      'canvaskit/chromium/canvaskit.wasm',
      'index.html',
      'main.dart.js',
    ]);
    expect(
      files['index.html'],
      sha256.convert(utf8.encode('index.html')).toString(),
    );

    write('main.dart.wasm', '');
    expect(
      (offlineManifest(dir)['files'] as Map).keys,
      containsAll(['canvaskit/skwasm.wasm', 'canvaskit/wimp.wasm']),
    );
  });

  test('the build id changes with any file', () {
    write('index.html', 'a');
    write('main.dart.js', 'b');
    final before = offlineManifest(dir);
    write('main.dart.js', 'c');
    final after = offlineManifest(dir);

    expect(after['build'], isNot(before['build']));
    final a = before['files'] as Map, b = after['files'] as Map;
    expect(b['index.html'], a['index.html']);
    expect(b['main.dart.js'], isNot(a['main.dart.js']));
  });
}
