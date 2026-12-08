// Downloads the fallback fonts (emoji, CJK, Arabic, Thai...) the Flutter web
// engine would load from fonts.gstatic.com into web/fallback-fonts/, checked
// against the SHA-256 pins in scripts/web-fallback-fonts.json.
//
//   dart run scripts/web_fallback_fonts.dart           download
//   dart run scripts/web_fallback_fonts.dart --check   compare the pins with the SDK only
//   dart run scripts/web_fallback_fonts.dart --update  rewrite the pins after a Flutter update
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';

const _manifestPath = 'scripts/web-fallback-fonts.json';
const _outDir = 'web/fallback-fonts';
const _licence = 'LICENSE.txt';
const _source = 'https://fonts.gstatic.com/s/';

Future<void> main(List<String> args) async {
  if (args.length > 1 || args.any((a) => a != '--check' && a != '--update')) {
    stderr.writeln(
      'Usage: dart run scripts/web_fallback_fonts.dart [--check | --update]',
    );
    exitCode = 64;
    return;
  }
  final update = args.contains('--update');
  final check = args.contains('--check');
  Directory.current = File.fromUri(Platform.script).parent.parent;
  try {
    final sdk = _flutterRoot();
    final version = _sdkVersion(sdk);
    final pin = _pubspecPin();
    if (version != pin) {
      _fail('Running Flutter $version, but pubspec.yaml pins $pin.');
    }
    final paths = _sdkFontList(sdk);

    if (update) {
      final hashes = <String, String>{};
      await _downloadAll(paths, null, (path, bytes) {
        hashes[path] = sha256.convert(bytes).toString();
      });
      final manifest = {
        'flutter': version,
        'files': {for (final p in paths) p: hashes[p]},
      };
      File(_manifestPath).writeAsStringSync(
        '${const JsonEncoder.withIndent('  ').convert(manifest)}\n',
      );
      stdout.writeln('Wrote $_manifestPath: ${paths.length} files.');
      return;
    }

    final manifest =
        jsonDecode(File(_manifestPath).readAsStringSync())
            as Map<String, dynamic>;
    final files = (manifest['files'] as Map).cast<String, String>();
    if (manifest['flutter'] != version) {
      _fail(
        '$_manifestPath is for Flutter ${manifest['flutter']}, not $version. '
        'Run: dart run scripts/web_fallback_fonts.dart --update',
      );
    }
    final missing = paths.where((p) => !files.containsKey(p)).length;
    final extra = files.keys.where((p) => !paths.contains(p)).length;
    if (missing > 0 || extra > 0) {
      _fail(
        'The Flutter $version font list differs from $_manifestPath '
        '($missing new, $extra removed). '
        'Run: dart run scripts/web_fallback_fonts.dart --update',
      );
    }
    if (check) {
      stdout.writeln(
        '$_manifestPath matches Flutter $version (${paths.length} files).',
      );
      return;
    }

    final out = Directory(_outDir)..createSync(recursive: true);
    var removed = 0;
    for (final e in out.listSync(recursive: true, followLinks: false)) {
      if (e is Directory) continue;
      final rel = e.path.substring(_outDir.length + 1).replaceAll(r'\', '/');
      if (rel != _licence && !files.containsKey(rel)) {
        e.deleteSync();
        removed++;
      }
    }
    final todo = <String>[];
    for (final p in paths) {
      final f = File('$_outDir/$p');
      if (!f.existsSync() ||
          sha256.convert(f.readAsBytesSync()).toString() != files[p]) {
        todo.add(p);
      }
    }
    await _downloadAll(todo, files, (path, bytes) {
      final f = File('$_outDir/$path')..parent.createSync(recursive: true);
      File('${f.path}.part')
        ..writeAsBytesSync(bytes)
        ..renameSync(f.path);
    });
    stdout.writeln(
      '$_outDir: ${paths.length} files, ${todo.length} downloaded, '
      '$removed removed.',
    );
  } on _Failure catch (e) {
    stderr.writeln(e.message);
    exitCode = 1;
  }
}

class _Failure implements Exception {
  _Failure(this.message);
  final String message;
}

Never _fail(String message) => throw _Failure(message);

String _flutterRoot() {
  final env = Platform.environment['FLUTTER_ROOT'];
  if (env != null && env.isNotEmpty) return env;
  // <root>/bin/cache/dart-sdk/bin/dart
  var dir = File(Platform.resolvedExecutable).parent;
  for (var i = 0; i < 4; i++) {
    dir = dir.parent;
  }
  return dir.path;
}

String _sdkVersion(String root) {
  final file = File('$root/bin/cache/flutter.version.json');
  if (!file.existsSync()) _fail('Cannot find ${file.path}.');
  return (jsonDecode(file.readAsStringSync()) as Map)['frameworkVersion']
      as String;
}

String _pubspecPin() {
  final match = RegExp(
    r'^  flutter: *(\S+)',
    multiLine: true,
  ).firstMatch(File('pubspec.yaml').readAsStringSync());
  if (match == null) _fail('pubspec.yaml has no environment.flutter pin.');
  return match.group(1)!;
}

// The engine sources dart2js compiles into the app: the fallback font list and
// the Roboto that CanvasKit loads in builds without --no-web-resources-cdn.
List<String> _sdkFontList(String root) {
  final engine = '$root/bin/cache/flutter_web_sdk/lib/_engine/engine';
  final pattern = RegExp(
    r"['}]([a-z0-9]+/v\d+/[A-Za-z0-9_.-]+\.(?:woff2|ttf|otf))'",
  );
  final paths = <String>{};
  for (final name in ['font_fallback_data.dart', 'canvaskit/fonts.dart']) {
    final file = File('$engine/$name');
    if (!file.existsSync()) {
      _fail(
        'Cannot find ${file.path}. Run: flutter precache --web '
        '(or update this script if the engine moved it)',
      );
    }
    paths.addAll(
      pattern.allMatches(file.readAsStringSync()).map((m) => m.group(1)!),
    );
  }
  if (paths.length < 100 || !paths.any((p) => p.startsWith('roboto/'))) {
    _fail('Unexpected font lists in $engine; format changed?');
  }
  return paths.toList()..sort();
}

Future<void> _downloadAll(
  List<String> paths,
  Map<String, String>? expected,
  void Function(String path, List<int> bytes) onFile,
) async {
  final client = HttpClient()
    ..userAgent = 'meshcore-open-build'
    ..connectionTimeout = const Duration(seconds: 30);
  final queue = [...paths];
  var done = 0;
  Future<void> worker() async {
    while (queue.isNotEmpty) {
      final path = queue.removeLast();
      List<int>? bytes;
      for (var attempt = 1; bytes == null; attempt++) {
        try {
          bytes = await () async {
            final request = await client.getUrl(Uri.parse('$_source$path'));
            final response = await request.close();
            if (response.statusCode != 200) {
              await response.drain<void>();
              throw HttpException('HTTP ${response.statusCode}');
            }
            return response.fold<List<int>>(
              <int>[],
              (all, chunk) => all..addAll(chunk),
            );
          }().timeout(const Duration(seconds: 60));
        } on Exception catch (e) {
          if (attempt == 3) _fail('Download failed: $_source$path ($e)');
          await Future<void>.delayed(Duration(seconds: attempt));
        }
      }
      final want = expected?[path];
      if (want != null && sha256.convert(bytes).toString() != want) {
        _fail('SHA-256 mismatch: $_source$path');
      }
      onFile(path, bytes);
      if (++done % 100 == 0) stdout.writeln('  $done/${paths.length}');
    }
  }

  try {
    await Future.wait([for (var i = 0; i < 8; i++) worker()], eagerError: true);
  } finally {
    client.close(force: true);
  }
}
