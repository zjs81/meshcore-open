import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_optimizer.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';

img.Image _gradient(int w, int h) {
  final image = img.Image(width: w, height: h, numChannels: 4);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      image.setPixelRgba(
        x,
        y,
        (x * 255 / (w - 1)).round(),
        (y * 255 / (h - 1)).round(),
        128,
        255,
      );
    }
  }
  return image;
}

void main() {
  const optimizer = McoimgOptimizer();

  test('rasterizes a gradient into a bounded document', () {
    final source = _gradient(64, 64);
    final document = optimizer.rasterize(
      source,
      const McoimgImportSettings(
        width: 32,
        height: 32,
        profile: PaletteProfile.master16,
      ),
    );
    expect(document.width, 32);
    expect(document.height, 32);
    expect(document.rasterPixels.length, 32 * 32);
    expect(document.rasterPixels.every((p) => p >= 0 && p < 16), isTrue);
  });

  test('optimizer produces a fitting candidate for a small image', () {
    final source = _gradient(32, 32);
    final result = optimizer.optimize(
      source: source,
      requested: const McoimgImportSettings(
        width: 16,
        height: 16,
        profile: PaletteProfile.master16,
      ),
      transport: McoimgTransportKind.channelBinary,
      senderName: 'Zach',
      textBudgetBytes: 400,
    );
    expect(result.candidates, isNotEmpty);
    expect(result.best, isNotNull);
    expect(result.best!.fits, isTrue);
    expect(result.best!.preview.isRenderable, isTrue);
  });

  test('optimized candidate decodes back to a renderable raster', () {
    final source = _gradient(16, 16);
    final result = optimizer.optimize(
      source: source,
      requested: const McoimgImportSettings(
        width: 16,
        height: 16,
        profile: PaletteProfile.master8,
      ),
      transport: McoimgTransportKind.directText,
      senderName: 'Zach',
      textBudgetBytes: 400,
    );
    final best = result.best;
    expect(best, isNotNull);
    expect(best!.preview, isA<McoimgRasterResult>());
  });

  test('decodeImported rejects garbage', () {
    expect(optimizer.decodeImported(Uint8List.fromList([1, 2, 3])), isNull);
  });
}
