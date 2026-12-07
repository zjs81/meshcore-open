import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:koni_jxl_flutter/koni_jxl_flutter.dart';

ImageProvider jxlMemoryImage(Uint8List bytes) => JxlImageProvider.memory(bytes);

ImageProvider jxlAssetImage(String asset) => JxlImageProvider.asset(asset);

/// Decodes JPEG XL [bytes], shrunk to fit [maxSide] on its longest side.
Future<ui.Image> decodeJxlImage(Uint8List bytes, {required int maxSide}) =>
    decodeJxlToUiImage(bytes, cacheWidth: maxSide, cacheHeight: maxSide);
