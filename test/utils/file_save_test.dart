import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meshcore_open/utils/file_save.dart';
import 'package:meshcore_open/utils/platform_info.dart';

// The one way every export saves a file: a download on web, a save dialog
// on desktop and the share sheet on phones.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const fileSelector = MethodChannel('plugins.flutter.io/file_selector');
  const share = MethodChannel('dev.fluttercommunity.plus/share');
  const pathProvider = MethodChannel('plugins.flutter.io/path_provider');

  late Directory tempDir;
  late List<MethodCall> dialogs;
  late List<MethodCall> shares;
  String? savePath;
  String shareResult = '';

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('file_save_test');
    dialogs = [];
    shares = [];
    savePath = null;
    messenger.setMockMethodCallHandler(fileSelector, (call) async {
      dialogs.add(call);
      return savePath;
    });
    messenger.setMockMethodCallHandler(share, (call) async {
      shares.add(call);
      return shareResult;
    });
    messenger.setMockMethodCallHandler(
      pathProvider,
      (call) async => tempDir.path,
    );
  });

  tearDown(() {
    PlatformInfo.debugIsWebOverride = null;
    PlatformInfo.debugIsDesktopOverride = null;
    for (final channel in [fileSelector, share, pathProvider]) {
      messenger.setMockMethodCallHandler(channel, null);
    }
    tempDir.deleteSync(recursive: true);
  });

  Future<String?> save() => saveTextFile(
    'Grüße\n',
    fileName: 'notes.txt',
    mimeType: 'text/plain',
    typeGroup: const XTypeGroup(label: 'Text', extensions: ['txt']),
    shareText: 'Share text',
    subject: 'Subject',
    sharePositionOrigin: const Rect.fromLTWH(10, 20, 30, 40),
  );

  test('web downloads the file under its own name', () async {
    PlatformInfo.debugIsWebOverride = true;
    // On the VM, XFile.saveTo writes the download into the current folder.
    final previous = Directory.current;
    Directory.current = tempDir;
    try {
      expect(await save(), 'notes.txt');
    } finally {
      Directory.current = previous;
    }
    expect(File('${tempDir.path}/notes.txt').readAsStringSync(), 'Grüße\n');
    expect(dialogs, isEmpty);
    expect(shares, isEmpty);
  });

  test(
    'desktop saves where the save dialog says; cancel saves nothing',
    () async {
      PlatformInfo.debugIsDesktopOverride = true;
      savePath = '${tempDir.path}/chosen.txt';
      expect(await save(), savePath);
      expect(File(savePath!).readAsStringSync(), 'Grüße\n');
      final args = dialogs.single.arguments as Map;
      expect(dialogs.single.method, 'getSavePath');
      expect(args['suggestedName'], 'notes.txt');
      expect(args['acceptedTypeGroups'].single['extensions'], ['txt']);
      expect(shares, isEmpty);

      savePath = null;
      expect(await save(), isNull);
    },
  );

  test('phones open the share sheet; only dismissing it cancels', () async {
    PlatformInfo.debugIsDesktopOverride = false;
    shareResult = 'dev.fluttercommunity.plus/share/success';
    expect(await save(), 'notes.txt');
    final args = shares.single.arguments as Map;
    expect(args['text'], 'Share text');
    expect(args['subject'], 'Subject');
    expect(
      [args['originX'], args['originY'], args['originWidth']],
      [10, 20, 30],
    );
    final path = (args['paths'] as List).single as String;
    expect(path, endsWith('/notes.txt'));
    expect(File(path).readAsStringSync(), 'Grüße\n');
    expect(args['mimeTypes'], ['text/plain']);
    expect(dialogs, isEmpty);

    shareResult = 'dev.fluttercommunity.plus/share/unavailable';
    expect(await save(), 'notes.txt');

    shareResult = '';
    expect(await save(), isNull);
  });
}
