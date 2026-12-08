import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/models/community.dart';
import 'package:meshcore_open/screens/community_qr_scanner_screen.dart';
import 'package:meshcore_open/screens/contact_qr_scanner_screen.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/utils/contact_qr.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/qr_scanner_widget.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

final _l10n = AppLocalizationsEn();

final _contactLink = buildContactQrLink(
  name: 'Hilltop',
  publicKeyHex: 'ab' * 32,
  type: 1,
);

const _scannerChannel = MethodChannel(
  'dev.steenbakker.mobile_scanner/scanner/method',
);
const _pickerChannel = MethodChannel('plugins.flutter.io/image_picker');

/// Draws [data] as a black-on-white QR code at [left], [top] on a white
/// canvas, then encodes it as PNG or JPEG.
Uint8List _qrPicture(
  String data, {
  QrCode? code,
  int moduleSize = 6,
  int canvasWidth = 0,
  int canvasHeight = 0,
  bool jpeg = false,
}) {
  final qr = QrImage(
    code ??
        QrCode.fromData(data: data, errorCorrectLevel: QrErrorCorrectLevel.L),
  );
  final side = (qr.moduleCount + 8) * moduleSize;
  final width = canvasWidth > side ? canvasWidth : side;
  final height = canvasHeight > side ? canvasHeight : side;
  final picture = img.Image(width: width, height: height)
    ..clear(img.ColorRgb8(255, 255, 255));
  final left = (width - side) ~/ 2 + 4 * moduleSize;
  final top = (height - side) ~/ 2 + 4 * moduleSize;
  for (var row = 0; row < qr.moduleCount; row++) {
    for (var col = 0; col < qr.moduleCount; col++) {
      if (!qr.isDark(row, col)) continue;
      img.fillRect(
        picture,
        x1: left + col * moduleSize,
        y1: top + row * moduleSize,
        x2: left + (col + 1) * moduleSize - 1,
        y2: top + (row + 1) * moduleSize - 1,
        color: img.ColorRgb8(0, 0, 0),
      );
    }
  }
  return jpeg ? img.encodeJpg(picture, quality: 80) : img.encodePng(picture);
}

Community _community(String name) => Community(
  id: 'test',
  name: name,
  secret: Uint8List(32),
  createdAt: DateTime(2026),
);

Widget _app(Widget home) {
  return ChangeNotifierProvider<MeshCoreConnector>.value(
    value: MeshCoreConnector(),
    child: MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  );
}

/// Camera that starts only when the test calls [finishStart].
class _FakeCamera extends MobileScannerPlatform {
  final starts = <Completer<MobileScannerViewAttributes>>[];
  final torch = StreamController<TorchState>.broadcast(sync: true);
  int torchToggles = 0;

  @override
  Stream<BarcodeCapture?> get barcodesStream => const Stream.empty();

  @override
  Stream<TorchState> get torchStateStream => torch.stream;

  @override
  Stream<double> get zoomScaleStateStream => const Stream.empty();

  @override
  Widget buildCameraView() => const SizedBox();

  @override
  Future<MobileScannerViewAttributes> start(StartOptions startOptions) {
    final start = Completer<MobileScannerViewAttributes>();
    starts.add(start);
    return start.future;
  }

  @override
  Future<void> stop() async {}

  @override
  Future<void> toggleTorch() async => torchToggles++;

  @override
  Future<void> updateScanWindow(Rect? window) async {}

  @override
  Future<void> dispose() async {}

  void finishStart(
    TorchState torch, {
    CameraFacing facing = CameraFacing.back,
  }) {
    starts.last.complete(
      MobileScannerViewAttributes(
        cameraDirection: facing,
        currentTorchMode: torch,
        size: const Size(640, 480),
      ),
    );
  }
}

/// Shows the scanner on [camera]; every start still pending at the end of
/// the test is finished, as the controller's camera lock is shared.
Future<void> _pumpScanner(WidgetTester tester, _FakeCamera camera) async {
  final original = MobileScannerPlatform.instance;
  MobileScannerPlatform.instance = camera;
  addTearDown(() {
    for (final start in camera.starts) {
      if (!start.isCompleted) {
        start.complete(
          const MobileScannerViewAttributes(
            cameraDirection: CameraFacing.back,
            currentTorchMode: TorchState.off,
            size: Size.zero,
          ),
        );
      }
    }
    MobileScannerController.resetPlatformSessionOwner();
    MobileScannerPlatform.instance = original;
  });
  await tester.pumpWidget(
    _app(Scaffold(body: QrScannerWidget(onScanned: (_) {}))),
  );
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('decodeQrPicture', () {
    test('reads a contact QR from a PNG', () async {
      expect(await decodeQrPicture(_qrPicture(_contactLink)), _contactLink);
    });

    test('reads a contact QR from a JPEG', () async {
      expect(
        await decodeQrPicture(_qrPicture(_contactLink, jpeg: true)),
        _contactLink,
      );
    });

    test(
      'reads a QR from a photo-sized picture after scaling it down',
      () async {
        final photo = _qrPicture(
          _contactLink,
          moduleSize: 24,
          canvasWidth: 4000,
          canvasHeight: 3000,
          jpeg: true,
        );
        final stopwatch = Stopwatch()..start();
        expect(await decodeQrPicture(photo), _contactLink);
        expect(stopwatch.elapsed, lessThan(const Duration(seconds: 5)));
      },
    );

    test('reads non-ASCII names as UTF-8', () async {
      for (final name in ['Lisboa Ção', '東京メッシュ', 'Київ', 'Mesh 🚀']) {
        final community = _community(name).toQrJson();
        expect(await decodeQrPicture(_qrPicture(community)), community);
        final contact =
            'meshcore://contact/add?name=$name'
            '&public_key=${'ab' * 32}&type=1';
        expect(await decodeQrPicture(_qrPicture(contact)), contact);
      }
    });

    test('reads codes that mix byte and other segments in full', () async {
      final advert = 'ABCDEF0123456789' * 8;
      final link = QrCode(10, QrErrorCorrectLevel.L)
        ..addData('meshcore://')
        ..addAlphaNumeric(advert);
      expect(
        await decodeQrPicture(_qrPicture('', code: link)),
        'meshcore://$advert',
      );
      final digits = QrCode(4, QrErrorCorrectLevel.L)
        ..addData('https://example.com/id/')
        ..addNumeric('12345678901234567890');
      expect(
        await decodeQrPicture(_qrPicture('', code: digits)),
        'https://example.com/id/12345678901234567890',
      );
    });

    test('returns null for a picture without a QR code', () async {
      final blank = img.Image(width: 300, height: 200)
        ..clear(img.ColorRgb8(255, 255, 255));
      expect(await decodeQrPicture(img.encodePng(blank)), isNull);
    });
  });

  group('pickQrCodeFromPicture', () {
    late String picturePath;
    late List<String> analyzedPaths;

    setUp(() {
      final dir = Directory.systemTemp.createTempSync('qr_picture_test');
      picturePath = '${dir.path}/contact.png';
      File(picturePath).writeAsBytesSync(_qrPicture(_contactLink));
      analyzedPaths = [];
      addTearDown(() => dir.deleteSync(recursive: true));
    });

    Future<String?> pick(
      WidgetTester tester, {
      bool Function(String data)? validator,
    }) async {
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(_pickerChannel, (call) async {
        return call.method == 'pickImage' ? picturePath : null;
      });
      messenger.setMockMethodCallHandler(_scannerChannel, (call) async {
        if (call.method != 'analyzeImage') return null;
        analyzedPaths.add((call.arguments as Map)['filePath'] as String);
        return {
          'data': [
            {'rawValue': _contactLink, 'format': 256},
          ],
        };
      });
      addTearDown(() {
        messenger.setMockMethodCallHandler(_pickerChannel, null);
        messenger.setMockMethodCallHandler(_scannerChannel, null);
      });

      late BuildContext context;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (c) {
              context = c;
              return const Scaffold();
            },
          ),
        ),
      );
      return tester.runAsync<String?>(
        () => pickQrCodeFromPicture(
          context,
          validator: validator ?? (data) => parseContactQr(data) != null,
          invalidMessage: _l10n.contacts_invalidAdvertFormat,
        ),
      );
    }

    for (final platform in [
      TargetPlatform.android,
      TargetPlatform.iOS,
      TargetPlatform.macOS,
    ]) {
      testWidgets('${platform.name} asks mobile_scanner to read the picture', (
        tester,
      ) async {
        debugDefaultTargetPlatformOverride = platform;
        final value = await pick(tester);
        debugDefaultTargetPlatformOverride = null;

        expect(value, _contactLink);
        expect(analyzedPaths, [picturePath]);
      });
    }

    for (final platform in [TargetPlatform.windows, TargetPlatform.linux]) {
      testWidgets('${platform.name} reads the picture with zxing2', (
        tester,
      ) async {
        debugDefaultTargetPlatformOverride = platform;
        final value = await pick(tester);
        debugDefaultTargetPlatformOverride = null;

        expect(value, _contactLink);
        expect(analyzedPaths, isEmpty);
      });
    }

    testWidgets('web reads the picture with zxing2', (tester) async {
      PlatformInfo.debugIsWebOverride = true;
      addTearDown(() => PlatformInfo.debugIsWebOverride = null);
      final value = await pick(tester);

      expect(value, _contactLink);
      expect(analyzedPaths, isEmpty);
    });

    testWidgets('linux keeps a non-ASCII community name', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      final qr = _community('Zürich-Süd 東京').toQrJson();
      File(picturePath).writeAsBytesSync(_qrPicture(qr));
      final value = await pick(tester, validator: Community.isValidQrData);
      debugDefaultTargetPlatformOverride = null;

      expect(value, qr);
      expect(Community.fromQrData('test', value!).name, 'Zürich-Süd 東京');
    });

    testWidgets('a QR code of another kind shows the invalid message', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      File(picturePath).writeAsBytesSync(_qrPicture('https://example.com'));
      final value = await pick(tester);
      debugDefaultTargetPlatformOverride = null;
      await tester.pump();

      expect(value, isNull);
      expect(find.text(_l10n.contacts_invalidAdvertFormat), findsOneWidget);
    });
  });

  group('camera on Windows and Linux', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      PrefsManager.reset();
      await PrefsManager.initialize();
    });

    tearDown(PrefsManager.reset);

    for (final platform in [TargetPlatform.windows, TargetPlatform.linux]) {
      for (final screen in const [
        ContactQrScannerScreen(),
        CommunityQrScannerScreen(),
      ]) {
        testWidgets(
          '${screen.runtimeType} on ${platform.name} explains instead of '
          'starting the camera',
          (tester) async {
            debugDefaultTargetPlatformOverride = platform;
            await tester.pumpWidget(_app(screen));
            await tester.pump(const Duration(seconds: 1));

            expect(find.byType(MobileScanner), findsNothing);
            expect(find.text(_l10n.qr_cameraUnavailableTitle), findsOneWidget);
            expect(
              find.text(_l10n.qr_cameraUnavailableDesktop),
              findsOneWidget,
            );
            expect(
              find.widgetWithText(FilledButton, _l10n.contacts_qrFromGallery),
              findsOneWidget,
            );
            expect(
              find.byTooltip(_l10n.contacts_qrFromGallery),
              findsOneWidget,
            );
            debugDefaultTargetPlatformOverride = null;
          },
        );
      }
    }

    testWidgets('Android keeps the camera view', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      await tester.pumpWidget(_app(const ContactQrScannerScreen()));
      await tester.pump();

      expect(find.byType(MobileScanner), findsOneWidget);
      expect(find.text(_l10n.qr_cameraUnavailableTitle), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });
  });

  group('camera buttons', () {
    testWidgets('show no button before the camera starts', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final camera = _FakeCamera();
      await _pumpScanner(tester, camera);

      expect(find.byType(IconButton), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Flash waits for the camera to start', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final camera = _FakeCamera();
      await _pumpScanner(tester, camera);
      // Android sends the torch state before the start result.
      camera.torch.add(TorchState.off);
      await tester.pump();
      await tester.tap(find.byTooltip(_l10n.qr_flash));
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(camera.torchToggles, 0);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('show no button after the camera fails to start', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final camera = _FakeCamera();
      await _pumpScanner(tester, camera);
      camera.starts.last.completeError(
        const MobileScannerException(
          errorCode: MobileScannerErrorCode.permissionDenied,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(_l10n.qr_cameraPermissionDenied), findsOneWidget);
      expect(find.byType(IconButton), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('show Flash and Switch camera on a camera with a flash', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final camera = _FakeCamera();
      await _pumpScanner(tester, camera);
      camera.finishStart(TorchState.off);
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip(_l10n.qr_flash));
      await tester.pumpAndSettle();
      expect(camera.torchToggles, 1);
      expect(find.byTooltip(_l10n.qr_switchCamera), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('web shows Switch camera but no Flash', (tester) async {
      PlatformInfo.debugIsWebOverride = true;
      addTearDown(() => PlatformInfo.debugIsWebOverride = null);
      final camera = _FakeCamera();
      await _pumpScanner(tester, camera);
      camera.finishStart(TorchState.unavailable, facing: CameraFacing.unknown);
      await tester.pumpAndSettle();

      expect(find.byTooltip(_l10n.qr_flash), findsNothing);
      expect(find.byTooltip(_l10n.qr_switchCamera), findsOneWidget);
    });

    testWidgets('Switch camera waits for the camera to restart', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final camera = _FakeCamera();
      await _pumpScanner(tester, camera);
      camera.finishStart(TorchState.off);
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip(_l10n.qr_switchCamera));
      await tester.pumpAndSettle();
      expect(camera.starts, hasLength(2));
      await tester.tap(find.byTooltip(_l10n.qr_switchCamera));
      await tester.pumpAndSettle();
      camera.finishStart(TorchState.unavailable, facing: CameraFacing.front);
      await tester.pumpAndSettle();

      expect(camera.starts, hasLength(2));
      expect(tester.takeException(), isNull);
      debugDefaultTargetPlatformOverride = null;
    });
  });
}
