// Writes build/web/offline-manifest.json: the files of the web build that
// web/offline_service_worker.js keeps so the app opens without its server,
// each with its SHA-256 checksum, and a build id over all of them.
//
//   dart run scripts/web_offline_manifest.dart
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';

const _buildDir = 'build/web';
const _manifest = 'offline-manifest.json';

void main() {
  Directory.current = File.fromUri(Platform.script).parent.parent;
  if (!File('$_buildDir/index.html').existsSync()) {
    stderr.writeln('No web build in $_buildDir. Run flutter build web first.');
    exitCode = 1;
    return;
  }
  final manifest = offlineManifest(Directory(_buildDir));
  File('$_buildDir/$_manifest').writeAsStringSync(jsonEncode(manifest));
  stdout.writeln(
    'Wrote $_buildDir/$_manifest: ${(manifest['files'] as Map).length} files.',
  );
}

Map<String, Object> offlineManifest(Directory dir) {
  // Fallback fonts are saved when the app uses them. Left out: debug files,
  // the CanvasKit variant used only with preferWebParagraph (not set in
  // web/flutter_bootstrap.js), and the renderers only a --wasm build loads.
  final wasm = File('${dir.path}/main.dart.wasm').existsSync();
  final skip = RegExp(
    r'^(\.|fallback-fonts/|offline-manifest\.json$|offline_service_worker\.js$'
    r'|flutter_service_worker\.js$|canvaskit/webparagraph/)|\.(map|symbols)$'
    '${wasm ? '' : r'|^canvaskit/(skwasm|wimp)'}',
  );
  final paths = [
    for (final f in dir.listSync(recursive: true).whereType<File>())
      f.path.substring(dir.path.length + 1).replaceAll(r'\', '/'),
  ].where((p) => !skip.hasMatch(p)).toList()..sort();
  final files = {
    for (final p in paths)
      Uri(path: p).path: sha256
          .convert(File('${dir.path}/$p').readAsBytesSync())
          .toString(),
  };
  return {
    'build': sha256.convert(utf8.encode(jsonEncode(files))).toString(),
    'files': files,
  };
}
