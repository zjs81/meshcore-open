import 'dart:js_interop';
import 'dart:ui' as ui;
import 'dart:ui_web' as ui_web;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:web/web.dart' as web;

// koni_jxl's decoder fails in dart2js builds and Flutter's web engine passes
// only the formats it knows to the browser, so the browser decodes JPEG XL
// here. Browsers without JPEG XL (such as Edge) fail the decode and the
// caller shows its fallback.
ImageProvider jxlMemoryImage(Uint8List bytes) =>
    _BrowserJxlImage(bytes, () => SynchronousFuture(bytes));

ImageProvider jxlAssetImage(String asset) => _BrowserJxlImage(asset, () async {
  final data = await rootBundle.load(asset);
  return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
});

/// Decodes JPEG XL [bytes], shrunk to fit [maxSide] on its longest side.
Future<ui.Image> decodeJxlImage(Uint8List bytes, {required int maxSide}) async {
  final bitmap = await web.window
      .createImageBitmap(
        web.Blob([bytes.toJS].toJS, web.BlobPropertyBag(type: 'image/jxl')),
        web.ImageBitmapOptions(premultiplyAlpha: 'premultiply'),
      )
      .toDart;
  final longest = bitmap.width > bitmap.height ? bitmap.width : bitmap.height;
  if (longest <= maxSide) return ui_web.createImageFromImageBitmap(bitmap);
  final scale = maxSide / longest;
  final resized = await web.window
      .createImageBitmap(
        bitmap,
        web.ImageBitmapOptions(
          premultiplyAlpha: 'premultiply',
          resizeWidth: (bitmap.width * scale).round().clamp(1, maxSide),
          resizeHeight: (bitmap.height * scale).round().clamp(1, maxSide),
          resizeQuality: 'high',
        ),
      )
      .toDart;
  bitmap.close();
  return ui_web.createImageFromImageBitmap(resized);
}

class _BrowserJxlImage extends ImageProvider<_BrowserJxlImage> {
  final Object _identity;
  final Future<Uint8List> Function() _load;

  const _BrowserJxlImage(this._identity, this._load);

  @override
  Future<_BrowserJxlImage> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(
    _BrowserJxlImage key,
    ImageDecoderCallback decode,
  ) => OneFrameImageStreamCompleter(_decode());

  Future<ImageInfo> _decode() async {
    final bytes = await _load();
    final bitmap = await web.window
        .createImageBitmap(
          web.Blob([bytes.toJS].toJS, web.BlobPropertyBag(type: 'image/jxl')),
          web.ImageBitmapOptions(premultiplyAlpha: 'premultiply'),
        )
        .toDart;
    return ImageInfo(image: await ui_web.createImageFromImageBitmap(bitmap));
  }

  @override
  bool operator ==(Object other) =>
      other is _BrowserJxlImage && other._identity == _identity;

  @override
  int get hashCode => _identity.hashCode;
}
