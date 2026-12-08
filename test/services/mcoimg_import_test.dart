import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' show Color;

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:meshcore_open/helpers/mcoimg/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_editor_document.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_encoding_candidate.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_optimizer.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_import_controller.dart';

const _optimizer = McoimgOptimizer();

int _crc32(List<int> bytes) {
  var crc = 0xffffffff;
  for (final b in bytes) {
    crc ^= b;
    for (var k = 0; k < 8; k++) {
      crc = (crc & 1) != 0 ? (crc >> 1) ^ 0xedb88320 : crc >> 1;
    }
  }
  return crc ^ 0xffffffff;
}

/// A PNG that declares [width] × [height] but holds a tiny 1×1 image.
Uint8List _pngDeclaring(int width, int height) {
  final png = img.encodePng(img.Image(width: 1, height: 1));
  final out = Uint8List.fromList(png);
  final data = ByteData.sublistView(out);
  // Signature (8) + length (4) + "IHDR" (4), then width and height.
  data.setUint32(16, width);
  data.setUint32(20, height);
  data.setUint32(29, _crc32(out.sublist(12, 29)));
  return out;
}

img.Image _image(int w, int h, int Function(int x, int y) argb) {
  final image = img.Image(width: w, height: h, numChannels: 4);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      final c = argb(x, y);
      image.setPixelRgba(
        x,
        y,
        (c >> 16) & 0xff,
        (c >> 8) & 0xff,
        c & 0xff,
        (c >> 24) & 0xff,
      );
    }
  }
  return image;
}

int _argb(Color c) => c.toARGB32();

const _target = McoimgBudgetTarget(
  transport: McoimgTransportKind.channelText,
  senderName: 'Zach',
  textBudgetBytes: 4000,
);

/// A runner whose jobs finish only when the test says so.
class _FakeRunner {
  final List<_FakeCall> calls = [];

  McoimgWorkerTask<R> run<Q, R>(R Function(Q) job, Q request) {
    final completer = Completer<R?>();
    // Finishing always runs a quick Normal search, so the test stays fast.
    final call = _FakeCall(request, () {
      final quick = request is McoimgOptimizeRequest
          ? McoimgOptimizeRequest(
              source: request.source,
              settings: request.settings,
              target: request.target,
            )
          : request;
      completer.complete(job(quick as Q));
    });
    calls.add(call);
    return McoimgWorkerTask<R>(completer.future, () => call.cancelled = true);
  }
}

class _FakeCall {
  _FakeCall(this.request, this.finish);

  final Object? request;
  final void Function() finish;
  bool cancelled = false;
}

int _spinForever(int seed) {
  var i = seed;
  while (i >= 0) {
    i = (i + 1) & 0x3fffffff;
  }
  return i;
}

void main() {
  group('safe decode', () {
    test('reads header dimensions without decoding pixels', () {
      final header = readMcoimgImportHeader(_pngDeclaring(15000, 15000));
      expect(header, isNotNull);
      expect(header!.width, 15000);
      expect(header.height, 15000);
    });

    test('rejects an image bomb from its header', () {
      final result = decodeMcoimgImportSync(_pngDeclaring(15000, 15000));
      expect(result.image, isNull);
      expect(result.error, McoimgImportDecodeError.tooManyPixels);
    });

    test('rejects a file over the size cap', () {
      final png = img.encodePng(img.Image(width: 4, height: 4));
      final result = decodeMcoimgImportSync(png, maxFileBytes: 10);
      expect(result.error, McoimgImportDecodeError.fileTooLarge);
    });

    test('rejects garbage', () {
      final result = decodeMcoimgImportSync(Uint8List.fromList([1, 2, 3]));
      expect(result.error, McoimgImportDecodeError.unsupported);
    });

    test('decodes a small picture to 8-bit RGBA', () {
      final png = img.encodePng(
        _image(3, 2, (x, y) => 0xff000000 | (x * 80 << 16)),
      );
      final image = decodeMcoimgImportSync(png).image!;
      expect(image.width, 3);
      expect(image.height, 2);
      expect(image.numChannels, 4);
      expect(image.format, img.Format.uint8);
    });

    test('reduces a large picture to the working size', () {
      final png = img.encodePng(img.Image(width: 2048, height: 512));
      final image = decodeMcoimgImportSync(png).image!;
      expect(image.width, kMcoimgImportWorkingMaxSide);
      expect(image.height, 256);
    });

    test('decodes on a worker isolate', () async {
      final png = img.encodePng(img.Image(width: 5, height: 7));
      final result = await decodeMcoimgImportBytes(png);
      expect(result.image?.width, 5);
      expect(result.image?.height, 7);
    });
  });

  group('crop', () {
    const crop = McoimgCropRect(x: 10, y: 10, width: 40, height: 20);

    test('moving stays inside the picture', () {
      final moved = crop.moved(100, -100, 100, 100);
      expect(moved.x, 60);
      expect(moved.y, 0);
      expect(moved.width, 40);
      expect(moved.height, 20);
    });

    test('resizing from a corner keeps the opposite corner', () {
      final resized = crop.resized(
        McoimgCropCorner.topLeft,
        -5,
        -5,
        boundsWidth: 100,
        boundsHeight: 100,
      );
      expect(resized.right, crop.right);
      expect(resized.bottom, crop.bottom);
      expect(resized.x, 5);
      expect(resized.y, 5);
    });

    test('resizing keeps a locked aspect ratio and the bounds', () {
      final resized = crop.resized(
        McoimgCropCorner.bottomRight,
        500,
        10,
        aspect: 1,
        boundsWidth: 100,
        boundsHeight: 100,
      );
      expect(resized.width, closeTo(resized.height, 1e-9));
      expect(resized.right, lessThanOrEqualTo(100));
      expect(resized.bottom, lessThanOrEqualTo(100));
      expect(resized.x, crop.x);
      expect(resized.y, crop.y);
    });

    test('an aspect lock picks the largest centred rectangle', () {
      final square = crop.withAspect(1);
      expect(square.width, 20);
      expect(square.height, 20);
      expect(square.x, 20);
      expect(square.y, 10);
      expect(crop.withAspect(null), crop);
    });

    test('output dimensions keep the crop aspect ratio', () {
      expect(mcoimgDimensionsFor(64, 2), (width: 64, height: 32));
      expect(mcoimgDimensionsFor(64, 0.5), (width: 32, height: 64));
      expect(mcoimgDimensionsFor(32, 1), (width: 32, height: 32));
    });

    test('rasterize uses only the cropped part', () {
      // Left half red, right half blue.
      final source = _image(8, 4, (x, y) => x < 4 ? 0xffff0000 : 0xff0000ff);
      final document = _optimizer.rasterize(
        source,
        const McoimgImportSettings(
          width: 2,
          height: 2,
          profile: PaletteProfile.master16,
          crop: McoimgCropRect(x: 4, y: 0, width: 4, height: 4),
        ),
      );
      final colors = document.rasterPixels
          .map((p) => McoimgEditorDocument.colorOf(document.profile, p))
          .toSet();
      expect(colors, hasLength(1));
      expect(colors.single.b, greaterThan(colors.single.r));
    });
  });

  group('downsampling', () {
    // One-pixel black and white checkerboard.
    final checker = _image(
      8,
      8,
      (x, y) => (x + y).isEven ? 0xff000000 : 0xffffffff,
    );

    McoimgEditorDocument run(McoimgResampleMode mode) => _optimizer.rasterize(
      checker,
      McoimgImportSettings(
        width: 4,
        height: 4,
        profile: PaletteProfile.grayscale16,
        resample: mode,
      ),
    );

    test('pixel art keeps exact source colors', () {
      final document = run(McoimgResampleMode.pixelArt);
      for (final pixel in document.rasterPixels) {
        final c = McoimgEditorDocument.colorOf(document.profile, pixel);
        final v = (c.r * 255).round();
        expect(v == 0 || v == 255, isTrue);
      }
    });

    test('photo averages neighbouring pixels', () {
      final document = run(McoimgResampleMode.photo);
      for (final pixel in document.rasterPixels) {
        final c = McoimgEditorDocument.colorOf(document.profile, pixel);
        final v = (c.r * 255).round();
        expect(v, inInclusiveRange(80, 180));
      }
    });

    test('a picture with few colors is treated as pixel art', () {
      expect(
        _optimizer.analyze(checker).suggestedResample,
        McoimgResampleMode.pixelArt,
      );
      final photo = _image(64, 64, (x, y) => 0xff000000 | (x << 18) | (y << 2));
      expect(
        _optimizer.analyze(photo).suggestedResample,
        McoimgResampleMode.photo,
      );
    });
  });

  group('exact color profile', () {
    test('picks the smallest profile that holds every color', () {
      final colors = MCOImagePalette.colorsFor(PaletteProfile.master8);
      final source = _image(8, 1, (x, y) => _argb(colors[x]));
      final stats = _optimizer.analyze(source);
      final profile = stats.exactProfile;
      expect(profile, isNotNull);
      expect(mcoimgProfileColorCount(profile!), lessThanOrEqualTo(8));
      final document = _optimizer.rasterize(
        source,
        McoimgImportSettings(width: 8, height: 1, profile: profile),
      );
      for (var x = 0; x < 8; x++) {
        expect(
          McoimgEditorDocument.colorOf(profile, document.pixelAt(x, 0)),
          colors[x],
        );
      }
    });

    test('black and white pick monochrome', () {
      final source = _image(2, 2, (x, y) => x == 0 ? 0xff000000 : 0xffffffff);
      expect(_optimizer.analyze(source).exactProfile, PaletteProfile.mono);
    });

    test('an exact remap keeps every color', () {
      final colors = MCOImagePalette.colorsFor(PaletteProfile.mono);
      final source = _image(2, 1, (x, y) => _argb(colors[x]));
      final document = _optimizer.rasterize(
        source,
        const McoimgImportSettings(
          width: 2,
          height: 1,
          profile: PaletteProfile.master64,
        ),
      );
      final remapped = _optimizer.exactRemap(document, PaletteProfile.mono);
      expect(remapped, isNotNull);
      for (var x = 0; x < 2; x++) {
        expect(
          McoimgEditorDocument.colorOf(
            PaletteProfile.mono,
            remapped!.pixelAt(x, 0),
          ),
          colors[x],
        );
      }
    });
  });

  group('alpha', () {
    // Left column opaque white, right column white at alpha 100.
    final source = _image(2, 1, (x, y) => x == 0 ? 0xffffffff : 0x64ffffff);

    McoimgEditorDocument run(McoimgImportSettings settings) =>
        _optimizer.rasterize(source, settings);

    const base = McoimgImportSettings(
      width: 2,
      height: 1,
      profile: PaletteProfile.master16,
    );

    test('alpha at or below the threshold becomes transparent', () {
      final document = run(base.copyWith(alphaThreshold: 127));
      expect(document.transparentColor, isNotNull);
      expect(document.pixelAt(1, 0), document.transparentColor);
      expect(document.pixelAt(0, 0), isNot(document.transparentColor));
    });

    test('alpha above the threshold stays opaque', () {
      final document = run(base.copyWith(alphaThreshold: 50));
      expect(document.transparentColor, isNull);
    });

    test('compositing blends onto the background with no transparency', () {
      final document = run(
        base.copyWith(
          alphaThreshold: 127,
          compositeColor: const Color(0xff000000),
        ),
      );
      expect(document.transparentColor, isNull);
      expect(document.backgroundColor, isNotNull);
      final blended = McoimgEditorDocument.colorOf(
        document.profile,
        document.pixelAt(1, 0),
      );
      // 100/255 white over black is a dark gray, not white.
      expect((blended.r * 255).round(), lessThan(200));
    });

    test('a background color survives a palette change', () {
      final settings = base
          .copyWith(compositeColorPixel: 0)
          .forProfile(PaletteProfile.dynamicGlobal64);
      expect(
        McoimgEditorDocument.profileValues(
          PaletteProfile.dynamicGlobal64,
        ).contains(settings.compositeColorPixel),
        isTrue,
      );
    });
  });

  group('optimizer', () {
    final gradient = _image(
      32,
      32,
      (x, y) => 0xff000000 | (x * 8 << 16) | (y * 8 << 8) | 100,
    );

    test('reports the overage when nothing fits', () {
      final result = _optimizer.optimize(
        source: gradient,
        requested: const McoimgImportSettings(
          width: 32,
          height: 32,
          profile: PaletteProfile.master16,
        ),
        transport: McoimgTransportKind.directText,
        senderName: 'Zach',
        textBudgetBytes: 12,
        compressionLevel: mcoImageCompressionLevelNormal,
      );
      expect(result.fits, isFalse);
      expect(result.best, isNull);
      expect(result.usesAlternative, isFalse);
      expect(result.shown, isNotNull);
      expect(result.shown!.overage, greaterThan(0));
      expect(result.shown!.preview.isRenderable, isTrue);
    });

    test('falls back to a fitting alternative and keeps the request', () {
      final result = _optimizer.optimize(
        source: _image(
          32,
          32,
          (x, y) =>
              0xff000000 | (((x * 7919 + y * 104729) * 2654435761) & 0xffffff),
        ),
        requested: const McoimgImportSettings(
          width: 32,
          height: 32,
          profile: PaletteProfile.master16,
        ),
        transport: McoimgTransportKind.channelBinary,
        senderName: 'Zach',
        textBudgetBytes: 150,
        compressionLevel: mcoImageCompressionLevelNormal,
      );
      expect(result.fits, isTrue);
      expect(result.usesAlternative, isTrue);
      expect(result.requestedCandidates.first.fits, isFalse);
      expect(result.requestedDocument.width, 32);
      expect(result.requestedDocument.profile, PaletteProfile.master16);
      expect(result.error.isFinite, isTrue);
    });

    test('an unknown radio name uses the conservative budget', () {
      final document = McoimgEditorDocument.blank(
        width: 8,
        height: 8,
        profile: PaletteProfile.master16,
        backgroundPixel: 0,
      );
      McoimgBudgetTarget binary(String? name) => McoimgBudgetTarget(
        transport: McoimgTransportKind.channelBinary,
        senderName: name,
        textBudgetBytes: 150,
      );
      final known = _optimizer.candidatesFor(
        document,
        binary('Zach'),
        compressionLevel: mcoImageCompressionLevelNormal,
      );
      final unknown = _optimizer.candidatesFor(
        document,
        binary(null),
        compressionLevel: mcoImageCompressionLevelNormal,
      );
      int headroom(List<McoimgEncodingCandidate> c) =>
          c.first.budget - c.first.onTransportSize;
      expect(headroom(unknown), lessThan(headroom(known)));
    });

    test('keeps the request when it fits', () {
      final result = _optimizer.optimize(
        source: gradient,
        requested: const McoimgImportSettings(
          width: 8,
          height: 8,
          profile: PaletteProfile.master8,
        ),
        transport: McoimgTransportKind.channelText,
        senderName: 'Zach',
        textBudgetBytes: 4000,
        compressionLevel: mcoImageCompressionLevelNormal,
      );
      expect(result.usesAlternative, isFalse);
      expect(result.document.profile, PaletteProfile.master8);
    });

    test('returns a sendable result from a worker isolate', () async {
      final task = runMcoimgWorker(
        mcoimgOptimizeJob,
        McoimgOptimizeRequest(
          source: gradient,
          settings: const McoimgImportSettings(
            width: 8,
            height: 8,
            profile: PaletteProfile.master8,
          ),
          target: _target,
        ),
      );
      final result = await task.result;
      expect(result, isNotNull);
      expect(result!.fits, isTrue);
    });
  });

  group('optimize to fit', () {
    final noisy = _image(
      32,
      32,
      (x, y) =>
          0xff000000 | (((x * 7919 + y * 104729) * 2654435761) & 0xffffff),
    );

    test('offers only fitting alternatives and leaves the drawing alone', () {
      final document = _optimizer.rasterize(
        noisy,
        const McoimgImportSettings(
          width: 32,
          height: 32,
          profile: PaletteProfile.master16,
        ),
      );
      final before = List<int>.of(document.rasterPixels);
      const target = McoimgBudgetTarget(
        transport: McoimgTransportKind.channelBinary,
        senderName: 'Zach',
        textBudgetBytes: 150,
      );
      final result = _optimizer.optimizeToFit(
        document: document,
        target: target,
        compressionLevel: mcoImageCompressionLevelNormal,
      );
      expect(result.current, isNotNull);
      expect(result.current!.fits, isFalse);
      expect(result.alternatives, isNotEmpty);
      for (final alternative in result.alternatives) {
        expect(alternative.candidate.fits, isTrue);
        expect(identical(alternative.document, document), isFalse);
      }
      expect(document.rasterPixels, before);
    });

    test('a drawing that fits gets no alternatives', () {
      final document = McoimgEditorDocument.blank(
        width: 16,
        height: 16,
        profile: PaletteProfile.master16,
        backgroundPixel: 0,
      );
      final result = _optimizer.optimizeToFit(
        document: document,
        target: _target,
        compressionLevel: mcoImageCompressionLevelNormal,
      );
      expect(result.current!.fits, isTrue);
      expect(result.alternatives, isEmpty);
    });
  });

  group('worker', () {
    test('cancelling kills a running job', () async {
      final task = runMcoimgWorker(_spinForever, 0);
      await Future<void>.delayed(const Duration(milliseconds: 200));
      task.cancel();
      expect(await task.result.timeout(const Duration(seconds: 5)), isNull);
    });
  });

  group('import controller', () {
    final source = _image(16, 16, (x, y) => 0xff000000 | (x * 16 << 16));
    const small = McoimgImportSettings(
      width: 8,
      height: 8,
      profile: PaletteProfile.master8,
    );
    const larger = McoimgImportSettings(
      width: 16,
      height: 16,
      profile: PaletteProfile.master8,
    );

    Future<void> settle() => Future<void>.delayed(Duration.zero);

    test('drops stale results and applies only the latest revision', () async {
      final runner = _FakeRunner();
      final controller = McoimgImportController(
        source: source,
        target: _target,
        settings: small,
        runner: runner.run,
        debounce: Duration.zero,
      );
      controller.start();
      await settle();
      expect(runner.calls, hasLength(1));

      controller.update(larger);
      expect(runner.calls.first.cancelled, isTrue);
      expect(controller.pending, isTrue);
      await settle();
      expect(runner.calls, hasLength(2));

      // The old job finishing late changes nothing.
      runner.calls.first.finish();
      await settle();
      expect(controller.result, isNull);

      runner.calls[1].finish();
      await settle();
      expect(controller.result!.document.width, 16);
      expect(controller.isCurrent, isTrue);

      expect(runner.calls, hasLength(2));
      final request = runner.calls[1].request! as McoimgOptimizeRequest;
      expect(request.compressionLevel, mcoImageCompressionLevelNormal);
      expect(request.escalationLevel, isNull);
      controller.dispose();
    });

    test('try harder can be cancelled', () async {
      final runner = _FakeRunner();
      final controller = McoimgImportController(
        source: source,
        target: _target,
        settings: small,
        runner: runner.run,
        debounce: Duration.zero,
      );
      controller.start();
      await settle();
      runner.calls.last.finish();
      await settle();
      final before = runner.calls.length;

      controller.tryHarder();
      expect(controller.tryingHarder, isTrue);
      final high = runner.calls[before];
      expect(
        (high.request! as McoimgOptimizeRequest).escalationLevel,
        mcoImageCompressionLevelHigh,
      );
      high.finish();
      await settle();
      // High is followed by Extreme until cancelled.
      final extreme = runner.calls[before + 1];
      expect(
        (extreme.request! as McoimgOptimizeRequest).escalationLevel,
        mcoImageCompressionLevelExtreme,
      );
      expect(controller.tryingHarder, isTrue);
      controller.cancelTryHarder();
      expect(extreme.cancelled, isTrue);
      expect(controller.tryingHarder, isFalse);
      controller.dispose();
    });
  });
}
