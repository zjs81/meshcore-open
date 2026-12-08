import 'dart:async';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show Color;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image/image.dart' as img;

import '../../helpers/mcoimg/mcoimg_palette.dart';
import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../models/mcoimg/mcoimg_encoding_candidate.dart';
import 'mcoimg_codec_service.dart';
import 'mcoimg_transport.dart';

/// Common raster dimension presets offered by the import dialog.
const List<int> kMcoimgDimensionPresets = <int>[
  8,
  16,
  24,
  32,
  48,
  64,
  128,
  256,
];

/// Largest picture file the import accepts.
const int kMcoimgImportMaxFileBytes = 40 * 1024 * 1024;

/// Most pixels the import decodes at once. Larger JPEGs are decoded at a
/// reduced scale; other formats above this are refused.
const int kMcoimgImportMaxDecodedPixels = 1 << 24;

/// Imported pictures are reduced to at most this many pixels on the longest
/// side after decoding. MCOimg is at most 256 pixels wide, so this keeps
/// enough detail for cropping.
const int kMcoimgImportWorkingMaxSide = 1024;

/// Every palette profile, smallest first, in the order the import offers
/// them.
const List<PaletteProfile> kMcoimgImportProfiles = <PaletteProfile>[
  PaletteProfile.mono,
  PaletteProfile.master4,
  PaletteProfile.master8,
  PaletteProfile.grayscale8,
  PaletteProfile.dynamicGlobal8,
  PaletteProfile.master16,
  PaletteProfile.grayscale16,
  PaletteProfile.dynamicGlobal16,
  PaletteProfile.master32,
  PaletteProfile.grayscale32,
  PaletteProfile.dynamicGlobal32,
  PaletteProfile.master64,
  PaletteProfile.dynamicGlobal64,
  PaletteProfile.dynamicGlobal128,
  PaletteProfile.dynamicGlobal256,
  PaletteProfile.dynamicGlobal512,
];

/// Number of colors [profile] offers.
int mcoimgProfileColorCount(PaletteProfile profile) =>
    MCOImagePalette.colorsFor(profile).length;

// ---------------------------------------------------------------------------
// Safe decoding
// ---------------------------------------------------------------------------

/// Why an imported file was refused.
enum McoimgImportDecodeError { fileTooLarge, tooManyPixels, unsupported }

/// Dimensions read from an image file header, without decoding pixels.
class McoimgImportHeader {
  final int width;
  final int height;
  final img.ImageFormat format;

  const McoimgImportHeader({
    required this.width,
    required this.height,
    required this.format,
  });

  int get pixels => width * height;
}

/// A decoded import, or why it was refused.
class McoimgImportDecodeResult {
  final img.Image? image;
  final McoimgImportDecodeError? error;

  const McoimgImportDecodeResult.ok(img.Image this.image) : error = null;
  const McoimgImportDecodeResult.failed(McoimgImportDecodeError this.error)
    : image = null;
}

/// Reads the width and height a file declares, without decoding its pixels.
McoimgImportHeader? readMcoimgImportHeader(Uint8List bytes) {
  // Decoders refuse oversized headers by throwing; lift that limit while
  // only the header is read, so the caller can tell "too large" from
  // "not a picture".
  final limit = img.Decoder.defaultMaxPixels;
  img.Decoder.defaultMaxPixels = 0;
  try {
    final decoder = img.findDecoderForData(bytes);
    if (decoder == null) return null;
    final info = decoder.startDecode(bytes);
    if (info == null || info.width <= 0 || info.height <= 0) return null;
    return McoimgImportHeader(
      width: info.width,
      height: info.height,
      format: decoder.format,
    );
  } on Object {
    return null;
  } finally {
    img.Decoder.defaultMaxPixels = limit;
  }
}

/// Checks the file size and declared dimensions, then decodes the first frame,
/// applies orientation metadata and reduces the picture to
/// [kMcoimgImportWorkingMaxSide]. Runs on the calling isolate.
McoimgImportDecodeResult decodeMcoimgImportSync(
  Uint8List bytes, {
  int maxFileBytes = kMcoimgImportMaxFileBytes,
  int maxDecodedPixels = kMcoimgImportMaxDecodedPixels,
}) {
  if (bytes.length > maxFileBytes) {
    return const McoimgImportDecodeResult.failed(
      McoimgImportDecodeError.fileTooLarge,
    );
  }
  final header = readMcoimgImportHeader(bytes);
  if (header == null) {
    return const McoimgImportDecodeResult.failed(
      McoimgImportDecodeError.unsupported,
    );
  }
  var jpegScale = 1;
  if (header.pixels > maxDecodedPixels) {
    if (header.format != img.ImageFormat.jpg) {
      return const McoimgImportDecodeResult.failed(
        McoimgImportDecodeError.tooManyPixels,
      );
    }
    // JPEG can decode at 1/2, 1/4 or 1/8 scale without reading full size.
    jpegScale = 0;
    for (final scale in const [2, 4, 8]) {
      final w = (header.width + scale - 1) ~/ scale;
      final h = (header.height + scale - 1) ~/ scale;
      if (w * h <= maxDecodedPixels) {
        jpegScale = scale;
        break;
      }
    }
    if (jpegScale == 0) {
      return const McoimgImportDecodeResult.failed(
        McoimgImportDecodeError.tooManyPixels,
      );
    }
  }

  img.Image? decoded;
  try {
    if (header.format == img.ImageFormat.jpg) {
      // The JPEG decoder applies EXIF orientation itself.
      decoded = img.JpegDecoder(
        maxPixels: maxDecodedPixels,
        scale: jpegScale,
      ).decode(bytes);
    } else {
      decoded = img.findDecoderForData(bytes)?.decode(bytes, frame: 0);
    }
  } on Object {
    decoded = null;
  }
  if (decoded == null || decoded.width <= 0 || decoded.height <= 0) {
    return const McoimgImportDecodeResult.failed(
      McoimgImportDecodeError.unsupported,
    );
  }

  var image = decoded;
  final ifd = image.exif.imageIfd;
  if (ifd.hasOrientation && ifd.orientation != 1) {
    image = img.bakeOrientation(image);
  }
  final longest = math.max(image.width, image.height);
  if (longest > kMcoimgImportWorkingMaxSide) {
    final landscape = image.width >= image.height;
    image = img.copyResize(
      image,
      width: landscape ? kMcoimgImportWorkingMaxSide : null,
      height: landscape ? null : kMcoimgImportWorkingMaxSide,
      interpolation: img.Interpolation.average,
    );
  }
  return McoimgImportDecodeResult.ok(_toRgba8(image));
}

img.Image _toRgba8(img.Image image) {
  if (image.format == img.Format.uint8 &&
      image.numChannels == 4 &&
      !image.hasPalette) {
    return image;
  }
  return image.convert(format: img.Format.uint8, numChannels: 4, alpha: 255);
}

/// [decodeMcoimgImportSync] on a worker isolate (inline on web).
Future<McoimgImportDecodeResult> decodeMcoimgImportBytes(Uint8List bytes) {
  // The size check is cheap and avoids copying a huge file to the worker.
  if (bytes.length > kMcoimgImportMaxFileBytes) {
    return Future.value(
      const McoimgImportDecodeResult.failed(
        McoimgImportDecodeError.fileTooLarge,
      ),
    );
  }
  return runMcoimgWorker(decodeMcoimgImportSync, bytes).result.then(
    (result) =>
        result ??
        const McoimgImportDecodeResult.failed(
          McoimgImportDecodeError.unsupported,
        ),
  );
}

// ---------------------------------------------------------------------------
// Crop and settings
// ---------------------------------------------------------------------------

/// Which corner of a crop rectangle is being dragged.
enum McoimgCropCorner { topLeft, topRight, bottomLeft, bottomRight }

/// Aspect ratio lock for the crop rectangle.
enum McoimgCropAspect { original, square, free }

/// A crop rectangle in source pixels.
class McoimgCropRect {
  final double x;
  final double y;
  final double width;
  final double height;

  const McoimgCropRect({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  factory McoimgCropRect.full(int width, int height) => McoimgCropRect(
    x: 0,
    y: 0,
    width: width.toDouble(),
    height: height.toDouble(),
  );

  double get right => x + width;
  double get bottom => y + height;
  double get aspect => height == 0 ? 1 : width / height;

  /// This rectangle kept inside a [boundsWidth] × [boundsHeight] picture.
  McoimgCropRect clampTo(
    double boundsWidth,
    double boundsHeight, {
    double minSize = 1,
  }) {
    final w = width
        .clamp(math.min(minSize, boundsWidth), boundsWidth)
        .toDouble();
    final h = height
        .clamp(math.min(minSize, boundsHeight), boundsHeight)
        .toDouble();
    return McoimgCropRect(
      x: x.clamp(0, boundsWidth - w).toDouble(),
      y: y.clamp(0, boundsHeight - h).toDouble(),
      width: w,
      height: h,
    );
  }

  /// This rectangle moved by [dx], [dy], same size, kept inside the bounds.
  McoimgCropRect moved(
    double dx,
    double dy,
    double boundsWidth,
    double boundsHeight,
  ) => McoimgCropRect(
    x: (x + dx).clamp(0, math.max(0, boundsWidth - width)),
    y: (y + dy).clamp(0, math.max(0, boundsHeight - height)),
    width: width,
    height: height,
  );

  /// This rectangle with [corner] dragged by [dx], [dy]. The opposite corner
  /// stays put; [aspect] (width / height) is kept when given.
  McoimgCropRect resized(
    McoimgCropCorner corner,
    double dx,
    double dy, {
    double? aspect,
    required double boundsWidth,
    required double boundsHeight,
    double minSize = 1,
  }) {
    final left =
        corner == McoimgCropCorner.topLeft ||
        corner == McoimgCropCorner.bottomLeft;
    final top =
        corner == McoimgCropCorner.topLeft ||
        corner == McoimgCropCorner.topRight;
    final anchorX = left ? right : x;
    final anchorY = top ? bottom : y;
    final maxW = left ? anchorX : boundsWidth - anchorX;
    final maxH = top ? anchorY : boundsHeight - anchorY;
    var w = (left ? width - dx : width + dx)
        .clamp(math.min(minSize, maxW), maxW)
        .toDouble();
    var h = (top ? height - dy : height + dy)
        .clamp(math.min(minSize, maxH), maxH)
        .toDouble();
    if (aspect != null && aspect > 0) {
      if (w / h > aspect) {
        w = h * aspect;
      } else {
        h = w / aspect;
      }
      if (w > maxW) {
        w = maxW;
        h = w / aspect;
      }
      if (h > maxH) {
        h = maxH;
        w = h * aspect;
      }
    }
    return McoimgCropRect(
      x: left ? anchorX - w : anchorX,
      y: top ? anchorY - h : anchorY,
      width: w,
      height: h,
    );
  }

  /// The largest rectangle of [aspect] centred on this one that fits inside
  /// it, or this rectangle when [aspect] is null.
  McoimgCropRect withAspect(double? aspect) {
    if (aspect == null || aspect <= 0) return this;
    var w = width;
    var h = w / aspect;
    if (h > height) {
      h = height;
      w = h * aspect;
    }
    return McoimgCropRect(
      x: x + (width - w) / 2,
      y: y + (height - h) / 2,
      width: w,
      height: h,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is McoimgCropRect &&
      other.x == x &&
      other.y == y &&
      other.width == width &&
      other.height == height;

  @override
  int get hashCode => Object.hash(x, y, width, height);
}

/// Output dimensions with [longest] pixels on the longer side of [aspect]
/// (width / height), each side between 1 and 256.
({int width, int height}) mcoimgDimensionsFor(int longest, double aspect) {
  if (aspect >= 1) {
    return (
      width: longest.clamp(1, 256),
      height: (longest / aspect).round().clamp(1, 256),
    );
  }
  return (
    width: (longest * aspect).round().clamp(1, 256),
    height: longest.clamp(1, 256),
  );
}

/// How the picture is scaled down to the raster grid.
enum McoimgResampleMode {
  /// Nearest neighbour: keeps hard edges and exact colors.
  pixelArt,

  /// Area average weighted by alpha: smooth shading for photographs.
  photo,
}

/// User-adjustable import/quantization settings.
class McoimgImportSettings {
  final int width;
  final int height;
  final PaletteProfile profile;
  final bool dither;

  /// Alpha at or below this value becomes transparent.
  final int alphaThreshold;

  /// When set, transparent pixels are composited onto this opaque profile
  /// color instead of staying transparent. Takes precedence over
  /// [compositeColor].
  final int? compositeColorPixel;

  /// When set, transparent pixels are composited onto the profile color
  /// nearest to this one. Survives a palette change.
  final Color? compositeColor;

  /// Part of the source to use, in source pixels; null uses all of it.
  final McoimgCropRect? crop;

  final McoimgResampleMode resample;

  const McoimgImportSettings({
    required this.width,
    required this.height,
    required this.profile,
    this.dither = false,
    this.alphaThreshold = 0,
    this.compositeColorPixel,
    this.compositeColor,
    this.crop,
    this.resample = McoimgResampleMode.pixelArt,
  });

  bool get composites => compositeColorPixel != null || compositeColor != null;

  McoimgImportSettings copyWith({
    int? width,
    int? height,
    PaletteProfile? profile,
    bool? dither,
    int? alphaThreshold,
    Object? compositeColorPixel = _unchanged,
    Object? compositeColor = _unchanged,
    Object? crop = _unchanged,
    McoimgResampleMode? resample,
  }) {
    return McoimgImportSettings(
      width: width ?? this.width,
      height: height ?? this.height,
      profile: profile ?? this.profile,
      dither: dither ?? this.dither,
      alphaThreshold: alphaThreshold ?? this.alphaThreshold,
      compositeColorPixel: identical(compositeColorPixel, _unchanged)
          ? this.compositeColorPixel
          : compositeColorPixel as int?,
      compositeColor: identical(compositeColor, _unchanged)
          ? this.compositeColor
          : compositeColor as Color?,
      crop: identical(crop, _unchanged) ? this.crop : crop as McoimgCropRect?,
      resample: resample ?? this.resample,
    );
  }

  /// These settings in [next]: a [compositeColorPixel] moves to the nearest
  /// color of the new profile.
  McoimgImportSettings forProfile(PaletteProfile next) {
    if (next == profile) return this;
    final pixel = compositeColorPixel;
    return copyWith(
      profile: next,
      compositeColorPixel: pixel == null
          ? null
          : McoimgEditorDocument.nearestValue(
              next,
              McoimgEditorDocument.colorOf(profile, pixel),
            ),
    );
  }

  static const Object _unchanged = Object();
}

/// What the import learned about a source picture.
class McoimgSourceStats {
  /// Whether any pixel is not fully opaque.
  final bool hasTransparency;

  /// Distinct opaque colors, counted up to 513.
  final int distinctColors;

  /// Smallest profile that holds every opaque color exactly, if any.
  final PaletteProfile? exactProfile;

  const McoimgSourceStats({
    required this.hasTransparency,
    required this.distinctColors,
    required this.exactProfile,
  });

  /// Pixel art keeps exact colors; anything with many colors is treated as a
  /// photograph.
  McoimgResampleMode get suggestedResample => distinctColors <= 64
      ? McoimgResampleMode.pixelArt
      : McoimgResampleMode.photo;
}

/// One dimension/profile point the optimizer explores.
class McoimgOptimizationOption {
  final int width;
  final int height;
  final PaletteProfile profile;
  final bool dither;

  const McoimgOptimizationOption({
    required this.width,
    required this.height,
    required this.profile,
    this.dither = false,
  });
}

/// A document produced by the optimizer plus its ranked candidates.
class McoimgOptimizationResult {
  /// The chosen document: the requested one when it fits, otherwise the most
  /// faithful alternative that fits, otherwise the requested one.
  final McoimgEditorDocument document;

  /// Candidates for [document], fitting first, then smallest.
  final List<McoimgEncodingCandidate> candidates;

  /// The document exactly as requested, and its candidates.
  final McoimgEditorDocument requestedDocument;
  final List<McoimgEncodingCandidate> requestedCandidates;

  /// Mean alpha-weighted color difference (CIE Lab ΔE) of [document] against
  /// the source at the requested size.
  final double error;

  /// Compression level the shown candidates were encoded with.
  final int compressionLevel;

  McoimgOptimizationResult({
    required this.document,
    required this.candidates,
    McoimgEditorDocument? requestedDocument,
    List<McoimgEncodingCandidate>? requestedCandidates,
    this.error = 0,
    this.compressionLevel = mcoImageCompressionLevelHigh,
  }) : requestedDocument = requestedDocument ?? document,
       requestedCandidates = requestedCandidates ?? candidates;

  McoimgEncodingCandidate? get best {
    for (final candidate in candidates) {
      if (candidate.fits) return candidate;
    }
    return null;
  }

  bool get fits => best != null;

  /// The candidate to show: the best fitting one, or the smallest one with
  /// its overage.
  McoimgEncodingCandidate? get shown =>
      best ?? (candidates.isEmpty ? null : candidates.first);

  /// Whether [document] differs from what was asked for.
  bool get usesAlternative => !identical(document, requestedDocument);
}

/// The kind of change an Optimize to fit alternative makes.
enum McoimgFitChange {
  /// Same colors in a smaller palette: nothing visible changes.
  exactPalette,

  /// Colors moved to a smaller palette.
  palette,

  /// Smaller canvas.
  size,

  /// Smaller canvas and smaller palette.
  sizeAndPalette,
}

/// One fitting alternative for a document that does not fit.
class McoimgFitAlternative {
  final McoimgFitChange change;
  final McoimgEditorDocument document;
  final McoimgEncodingCandidate candidate;

  /// Mean Lab ΔE against the original document.
  final double error;

  const McoimgFitAlternative({
    required this.change,
    required this.document,
    required this.candidate,
    required this.error,
  });
}

/// Optimize to fit: the current document's encoding and the alternatives
/// that fit. The caller applies one only when the user picks it.
class McoimgFitResult {
  final McoimgEncodingCandidate? current;
  final List<McoimgFitAlternative> alternatives;

  const McoimgFitResult({required this.current, required this.alternatives});
}

/// The transport budget a document is measured against.
class McoimgBudgetTarget {
  final McoimgTransportKind transport;

  /// Radio name, or null while it is unknown: binary candidates then use the
  /// conservative longest-name budget.
  final String? senderName;
  final int effectiveLimit;

  /// Text budget for channel or DM text; for an unknown name pass the
  /// conservative `maxChannelMessageBytes(null)`.
  final int textBudgetBytes;
  final int? spreadingFactor;
  final int? bandwidthHz;
  final int? codingRate;
  final bool scoped;
  final int pathBytes;

  const McoimgBudgetTarget({
    required this.transport,
    required this.senderName,
    this.effectiveLimit = mcoimgEffectiveChannelDataLimit,
    required this.textBudgetBytes,
    this.spreadingFactor,
    this.bandwidthHz,
    this.codingRate,
    this.scoped = false,
    this.pathBytes = 0,
  });

  factory McoimgBudgetTarget.fromSendContext(McoimgSendContext context) =>
      McoimgBudgetTarget(
        transport: context.transport,
        senderName: context.senderName,
        effectiveLimit: context.binaryLimit,
        textBudgetBytes: context.textBudgetBytes,
        spreadingFactor: context.spreadingFactor,
        bandwidthHz: context.bandwidthHz,
        codingRate: context.codingRate,
        scoped: context.scoped,
        pathBytes: context.pathBytes,
      );
}

// ---------------------------------------------------------------------------
// Optimizer
// ---------------------------------------------------------------------------

class McoimgOptimizer {
  const McoimgOptimizer();

  /// Validates and decodes imported bytes with a header pixel check before
  /// decoding. Returns null on invalid or oversized input.
  img.Image? decodeImported(Uint8List bytes) =>
      decodeMcoimgImportSync(bytes).image;

  /// Looks at every pixel of [source] once: transparency, color count and the
  /// smallest profile that keeps every color exactly. A profile used with
  /// transparency keeps one color free for it.
  McoimgSourceStats analyze(img.Image source, {int alphaThreshold = 0}) {
    final pixels = _SourcePixels.of(source);
    final colors = <int>{};
    var hasTransparency = false;
    var transparentAtThreshold = false;
    final data = pixels.rgba;
    for (var i = 0; i < data.length; i += 4) {
      final a = data[i + 3];
      if (a < 255) hasTransparency = true;
      if (a <= alphaThreshold) {
        transparentAtThreshold = true;
        continue;
      }
      if (colors.length <= 512) {
        colors.add((data[i] << 16) | (data[i + 1] << 8) | data[i + 2]);
      } else if (hasTransparency) {
        break;
      }
    }
    return McoimgSourceStats(
      hasTransparency: hasTransparency,
      distinctColors: colors.length,
      exactProfile: colors.length > 512
          ? null
          : exactProfileFor(colors, reserveTransparent: transparentAtThreshold),
    );
  }

  /// Smallest profile holding every RGB color (0xRRGGBB) in [colors] exactly.
  /// With [reserveTransparent], one more profile color must stay unused for
  /// transparency.
  PaletteProfile? exactProfileFor(
    Set<int> colors, {
    bool reserveTransparent = false,
  }) {
    for (final profile in kMcoimgImportProfiles) {
      final mapper = _PaletteMapper.forProfile(profile);
      final available = <int>{for (final c in mapper.colors) c.key};
      if (!available.containsAll(colors)) continue;
      if (reserveTransparent && available.length <= colors.length) continue;
      return profile;
    }
    return null;
  }

  /// Rasterizes [source] into a [McoimgImportSettings]-shaped document.
  McoimgEditorDocument rasterize(
    img.Image source,
    McoimgImportSettings settings,
  ) => _rasterize(_SourcePixels.of(source), settings);

  McoimgEditorDocument _rasterize(
    _SourcePixels source,
    McoimgImportSettings settings,
  ) {
    final mapper = _PaletteMapper.forProfile(settings.profile);
    final work = _resample(source, settings);
    final width = settings.width;
    final height = settings.height;
    final pixels = List<int>.filled(width * height, 0);

    var compositePixel =
        settings.compositeColorPixel ??
        (settings.compositeColor == null
            ? null
            : McoimgEditorDocument.nearestValue(
                settings.profile,
                settings.compositeColor!,
              ));

    // Only a picture that actually has see-through pixels gets a transparent
    // color, and that palette entry is then kept out of the opaque colors, so
    // an opaque pixel never turns transparent. The reserved color is one the
    // opaque pixels do not need (never black or white while another color is
    // free), so a black logo on transparency stays black.
    int? transparentPixel;
    if (compositePixel == null &&
        work.a.any((alpha) => alpha <= settings.alphaThreshold)) {
      final usage = <int, int>{};
      for (var i = 0; i < work.a.length; i++) {
        if (work.a[i] <= settings.alphaThreshold) continue;
        final pixel = mapper.nearest(work.r[i], work.g[i], work.b[i]).pixel;
        usage[pixel] = (usage[pixel] ?? 0) + 1;
      }
      transparentPixel = McoimgEditorDocument.reserveTransparentValue(
        settings.profile,
        usage,
        allowSacrifice: true,
      );
      // A two-color profile whose colors are both needed has none to spare:
      // composite onto white, keeping the drawing and losing the
      // see-through background rather than turning a color transparent.
      if (transparentPixel == null) {
        compositePixel = MCOImagePalette.whiteIndexFor(settings.profile);
      }
    }
    final bg = compositePixel == null
        ? null
        : mapper.colorForPixel(compositePixel);

    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width; x++) {
        final index = y * width + x;
        final alpha = work.a[index];
        if (transparentPixel != null && alpha <= settings.alphaThreshold) {
          pixels[index] = transparentPixel;
          continue;
        }
        var r = work.r[index];
        var g = work.g[index];
        var b = work.b[index];
        if (bg != null) {
          final af = alpha / 255.0;
          r = r * af + bg.r * (1 - af);
          g = g * af + bg.g * (1 - af);
          b = b * af + bg.b * (1 - af);
        }
        final match = mapper.nearest(r, g, b, exclude: transparentPixel);
        pixels[index] = match.pixel;
        if (settings.dither) {
          work.distribute(
            x,
            y,
            r - match.r,
            g - match.g,
            b - match.b,
            skip: transparentPixel == null ? null : settings.alphaThreshold,
          );
        }
      }
    }

    return McoimgEditorDocument(
      width: width,
      height: height,
      profile: settings.profile,
      rasterPixels: pixels,
      backgroundColor: compositePixel,
      transparentColor: transparentPixel,
    );
  }

  /// The source scaled to the settings' grid as float RGBA, before
  /// quantization.
  _FloatImage _resample(_SourcePixels source, McoimgImportSettings settings) {
    final crop =
        (settings.crop ?? McoimgCropRect.full(source.width, source.height))
            .clampTo(source.width.toDouble(), source.height.toDouble());
    final width = settings.width;
    final height = settings.height;
    final out = _FloatImage(width, height);
    final data = source.rgba;
    final sw = source.width;
    final stepX = crop.width / width;
    final stepY = crop.height / height;
    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width; x++) {
        final o = y * width + x;
        if (settings.resample == McoimgResampleMode.pixelArt ||
            (stepX <= 1 && stepY <= 1)) {
          final sx = (crop.x + (x + 0.5) * stepX).floor().clamp(0, sw - 1);
          final sy = (crop.y + (y + 0.5) * stepY).floor().clamp(
            0,
            source.height - 1,
          );
          final i = (sy * sw + sx) * 4;
          out.r[o] = data[i].toDouble();
          out.g[o] = data[i + 1].toDouble();
          out.b[o] = data[i + 2].toDouble();
          out.a[o] = data[i + 3].toDouble();
          continue;
        }
        // Area average, weighted by alpha so transparent pixels do not tint
        // their neighbours.
        final x0 = (crop.x + x * stepX).floor().clamp(0, sw - 1);
        final x1 = math
            .max(x0 + 1, (crop.x + (x + 1) * stepX).ceil())
            .clamp(1, sw);
        final y0 = (crop.y + y * stepY).floor().clamp(0, source.height - 1);
        final y1 = math
            .max(y0 + 1, (crop.y + (y + 1) * stepY).ceil())
            .clamp(1, source.height);
        var sr = 0.0, sg = 0.0, sb = 0.0, sa = 0.0;
        var count = 0;
        for (var sy = y0; sy < y1; sy++) {
          var i = (sy * sw + x0) * 4;
          for (var sx = x0; sx < x1; sx++, i += 4) {
            final a = data[i + 3].toDouble();
            sr += data[i] * a;
            sg += data[i + 1] * a;
            sb += data[i + 2] * a;
            sa += a;
            count++;
          }
        }
        if (sa > 0) {
          out.r[o] = sr / sa;
          out.g[o] = sg / sa;
          out.b[o] = sb / sa;
        }
        out.a[o] = count == 0 ? 0 : sa / count;
      }
    }
    return out;
  }

  /// Explores a small, ordered set of size/profile options and encodes them
  /// for the transport. The requested document wins when it fits; otherwise
  /// the most faithful fitting alternative (exact palette reductions first,
  /// then smaller palettes and sizes), then the fewest bytes. With
  /// [escalationLevel], the winner (and the requested document when it was
  /// replaced) is encoded again at that level, which can make the requested
  /// document fit after all. Never runs an exhaustive cross product.
  McoimgOptimizationResult optimize({
    required img.Image source,
    required McoimgImportSettings requested,
    required McoimgTransportKind transport,
    required String? senderName,
    int? effectiveLimit,
    required int textBudgetBytes,
    int? spreadingFactor,
    int? bandwidthHz,
    int? codingRate,
    int compressionLevel = mcoImageCompressionLevelHigh,
    int? escalationLevel,
    List<McoimgOptimizationOption>? options,
  }) {
    final target = McoimgBudgetTarget(
      transport: transport,
      senderName: senderName,
      effectiveLimit: effectiveLimit ?? mcoimgEffectiveChannelDataLimit,
      textBudgetBytes: textBudgetBytes,
      spreadingFactor: spreadingFactor,
      bandwidthHz: bandwidthHz,
      codingRate: codingRate,
    );
    final pixels = _SourcePixels.of(source);
    final reference = _resample(pixels, requested);
    _composite(reference, requested);
    final lab = _LabCache();

    final requestedDoc = _rasterize(pixels, requested);
    var requestedCandidates = candidatesFor(
      requestedDoc,
      target,
      compressionLevel: compressionLevel,
    );
    final requestedError = _fidelityError(reference, requestedDoc, lab);

    McoimgOptimizationResult finish(
      McoimgEditorDocument document,
      List<McoimgEncodingCandidate> candidates,
      double error,
      int level,
    ) => McoimgOptimizationResult(
      document: document,
      candidates: candidates,
      requestedDocument: requestedDoc,
      requestedCandidates: identical(document, requestedDoc)
          ? candidates
          : requestedCandidates,
      error: error,
      compressionLevel: level,
    );

    if (_fits(requestedCandidates)) {
      if (escalationLevel != null) {
        requestedCandidates = candidatesFor(
          requestedDoc,
          target,
          compressionLevel: escalationLevel,
        );
        return finish(
          requestedDoc,
          requestedCandidates,
          requestedError,
          escalationLevel,
        );
      }
      return finish(
        requestedDoc,
        requestedCandidates,
        requestedError,
        compressionLevel,
      );
    }

    final ranked = <_RankedOption>[];
    void consider(McoimgEditorDocument document, int mismatch) {
      final candidates = candidatesFor(
        document,
        target,
        compressionLevel: compressionLevel,
      );
      if (!_fits(candidates)) return;
      ranked.add(
        _RankedOption(
          document: document,
          candidates: candidates,
          error: _fidelityError(reference, document, lab),
          mismatch: mismatch,
        ),
      );
    }

    if (options != null) {
      for (final option in options) {
        final settings = requested
            .forProfile(option.profile)
            .copyWith(
              width: option.width,
              height: option.height,
              dither: option.dither,
            );
        consider(_rasterize(pixels, settings), _mismatch(requested, settings));
      }
    } else {
      // Same colors in a smaller palette first: nothing visible changes.
      var exact = 0;
      for (final profile in _smallerProfiles(requested.profile)) {
        if (exact >= 2) break;
        final remapped = exactRemap(requestedDoc, profile);
        if (remapped == null) continue;
        exact++;
        consider(remapped, 1);
      }
      for (final settings in _lossyOptions(requested)) {
        consider(_rasterize(pixels, settings), _mismatch(requested, settings));
      }
    }

    if (ranked.isEmpty) {
      if (escalationLevel != null) {
        requestedCandidates = candidatesFor(
          requestedDoc,
          target,
          compressionLevel: escalationLevel,
        );
        return finish(
          requestedDoc,
          requestedCandidates,
          requestedError,
          escalationLevel,
        );
      }
      return finish(
        requestedDoc,
        requestedCandidates,
        requestedError,
        compressionLevel,
      );
    }

    // Fidelity first (in steps of half a ΔE, so near-equal results count as
    // equal), then the smallest departure from the request, then bytes.
    ranked.sort((a, b) {
      final byError = (a.error * 2).round().compareTo((b.error * 2).round());
      if (byError != 0) return byError;
      final byRequest = a.mismatch.compareTo(b.mismatch);
      if (byRequest != 0) return byRequest;
      return a.bytes.compareTo(b.bytes);
    });
    final winner = ranked.first;

    if (escalationLevel != null) {
      // A harder search may make the requested document fit after all.
      final escalated = candidatesFor(
        requestedDoc,
        target,
        compressionLevel: escalationLevel,
      );
      requestedCandidates = escalated;
      if (_fits(escalated)) {
        return finish(requestedDoc, escalated, requestedError, escalationLevel);
      }
      return finish(
        winner.document,
        candidatesFor(
          winner.document,
          target,
          compressionLevel: escalationLevel,
        ),
        winner.error,
        escalationLevel,
      );
    }
    return finish(
      winner.document,
      winner.candidates,
      winner.error,
      compressionLevel,
    );
  }

  /// Optimize to fit for a finished drawing: a few alternatives that fit
  /// (the same colors in a smaller palette, fewer colors, a smaller canvas),
  /// most faithful first. The document itself is never changed; the caller
  /// applies an alternative only when the user picks it.
  McoimgFitResult optimizeToFit({
    required McoimgEditorDocument document,
    required McoimgBudgetTarget target,
    int compressionLevel = mcoImageCompressionLevelNormal,
    int maxAlternatives = 4,
  }) {
    final currentCandidates = candidatesFor(
      document,
      target,
      compressionLevel: compressionLevel,
    );
    final current = currentCandidates.isEmpty ? null : currentCandidates.first;
    if (_fits(currentCandidates)) {
      return McoimgFitResult(current: current, alternatives: const []);
    }
    final reference = _documentImage(document);
    final lab = _LabCache();
    final alternatives = <McoimgFitAlternative>[];
    final seen = <Object>{};

    void consider(McoimgEditorDocument? next, McoimgFitChange change) {
      if (next == null || !seen.add(_pixelKey(next))) return;
      final candidates = candidatesFor(
        next,
        target,
        compressionLevel: compressionLevel,
      );
      if (!_fits(candidates)) return;
      alternatives.add(
        McoimgFitAlternative(
          change: change,
          document: next,
          candidate: candidates.first,
          error: _fidelityError(reference, next, lab),
        ),
      );
    }

    final smaller = _smallerProfiles(document.profile).toList();
    var exact = 0;
    for (final profile in smaller) {
      if (exact >= 1) break;
      final remapped = exactRemap(document, profile);
      if (remapped == null) continue;
      exact++;
      consider(remapped, McoimgFitChange.exactPalette);
    }
    final lossyProfiles = _steppedDown(document.profile).take(2).toList();
    for (final profile in lossyProfiles) {
      consider(_remap(document, profile), McoimgFitChange.palette);
    }
    for (final factor in const [0.75, 0.5]) {
      final w = math.max(1, (document.width * factor).round());
      final h = math.max(1, (document.height * factor).round());
      if (w == document.width && h == document.height) continue;
      consider(_resize(document, w, h), McoimgFitChange.size);
    }
    if (lossyProfiles.isNotEmpty) {
      final w = math.max(1, (document.width * 0.5).round());
      final h = math.max(1, (document.height * 0.5).round());
      final resized = _resize(document, w, h);
      if (resized != null) {
        consider(
          _remap(resized, lossyProfiles.first),
          McoimgFitChange.sizeAndPalette,
        );
      }
    }

    alternatives.sort((a, b) {
      final byError = (a.error * 2).round().compareTo((b.error * 2).round());
      if (byError != 0) return byError;
      return a.candidate.onTransportSize.compareTo(b.candidate.onTransportSize);
    });
    return McoimgFitResult(
      current: current,
      alternatives: alternatives.take(maxAlternatives).toList(),
    );
  }

  McoimgEditorDocument? _remap(
    McoimgEditorDocument document,
    PaletteProfile p,
  ) {
    try {
      return document.remapToProfile(p);
    } on Object {
      return null;
    }
  }

  McoimgEditorDocument? _resize(McoimgEditorDocument document, int w, int h) {
    try {
      return document.resized(w, h);
    } on Object {
      return null;
    }
  }

  /// [document] in [profile] when every color it paints exists there exactly
  /// (with a color left free for transparency when it has see-through
  /// pixels), otherwise null.
  McoimgEditorDocument? exactRemap(
    McoimgEditorDocument document,
    PaletteProfile profile,
  ) {
    if (profile == document.profile) return document;
    final target = _PaletteMapper.forProfile(profile);
    final byColor = <int, int>{};
    for (var i = 0; i < target.colors.length; i++) {
      byColor.putIfAbsent(target.colors[i].key, () => target.pixelValues[i]);
    }
    final source = _PaletteMapper.forProfile(document.profile);
    final painted = document.paintedColors;
    final map = <int, int>{};
    for (final color in document.palette) {
      if (color == document.transparentColor) continue;
      final rgb = source.colorForPixel(color);
      final mapped = byColor[rgb.key];
      if (mapped == null) {
        if (painted.contains(color)) return null;
        // A stale palette entry no figure or pixel uses: nearest is enough.
        map[color] = target.nearest(rgb.r, rgb.g, rgb.b).pixel;
      } else {
        map[color] = mapped;
      }
    }
    int? transparent;
    if (document.transparentColor != null) {
      final usage = <int, int>{
        for (final color in painted)
          if (color != document.transparentColor) map[color] ?? color: 1,
      };
      transparent = McoimgEditorDocument.reserveTransparentValue(
        profile,
        usage,
      );
      if (transparent == null &&
          document.rasterPixels.contains(document.transparentColor)) {
        return null;
      }
    }
    final fallback = MCOImagePalette.whiteIndexFor(profile);
    int mapColor(int color) => color == document.transparentColor
        ? transparent ?? fallback
        : map[color] ?? fallback;
    return document.copyWith(
      profile: profile,
      rasterPixels: document.rasterPixels.map(mapColor).toList(),
      backgroundColor: document.backgroundColor == null
          ? null
          : mapColor(document.backgroundColor!),
      transparentColor: transparent,
      palette: document.palette.map(mapColor).toList(),
    );
  }

  /// v3 and v4 candidates for [document], fitting first, then smallest. A
  /// version the codec refuses (such as v4 with too many colors) is left
  /// out.
  List<McoimgEncodingCandidate> candidatesFor(
    McoimgEditorDocument document,
    McoimgBudgetTarget target, {
    int compressionLevel = mcoImageCompressionLevelHigh,
  }) {
    const codec = McoimgCodecService();
    final equivalent = document.isPureRaster;
    final candidates = <McoimgEncodingCandidate>[];
    void add(McoimgVersion version, Uint8List Function() encode) {
      final Uint8List body;
      try {
        body = encode();
      } on Object {
        return;
      }
      candidates.add(
        target.transport.isBinary
            ? codec.binaryCandidate(
                version: version,
                body: body,
                senderName: target.senderName,
                effectiveLimit: target.effectiveLimit,
                spreadingFactor: target.spreadingFactor,
                bandwidthHz: target.bandwidthHz,
                codingRate: target.codingRate,
                scoped: target.scoped,
                equivalent: version == McoimgVersion.v4 || equivalent,
              )
            : codec.textCandidate(
                version: version,
                body: body,
                transport: target.transport,
                budgetBytes: target.textBudgetBytes,
                spreadingFactor: target.spreadingFactor,
                bandwidthHz: target.bandwidthHz,
                codingRate: target.codingRate,
                senderName: target.senderName,
                scoped: target.scoped,
                pathBytes: target.pathBytes,
                equivalent: version == McoimgVersion.v4 || equivalent,
              ),
      );
    }

    add(
      McoimgVersion.v3,
      () => codec.encodeV3Body(
        document.toV3Image(),
        compressionLevel: compressionLevel,
      ),
    );
    add(
      McoimgVersion.v4,
      () => codec.encodeV4Body(
        document.toV4Document(),
        compressionLevel: compressionLevel,
      ),
    );
    candidates.sort(compareMcoimgCandidates);
    return candidates;
  }

  static bool _fits(List<McoimgEncodingCandidate> candidates) =>
      candidates.any((c) => c.fits && c.equivalent);

  static int _mismatch(McoimgImportSettings a, McoimgImportSettings b) =>
      (a.profile == b.profile ? 0 : 1) +
      (a.width == b.width && a.height == b.height ? 0 : 2);

  /// Profiles with fewer colors than [profile], largest first.
  static Iterable<PaletteProfile> _smallerProfiles(PaletteProfile profile) {
    final count = mcoimgProfileColorCount(profile);
    return kMcoimgImportProfiles.reversed.where(
      (p) => p != profile && mcoimgProfileColorCount(p) < count,
    );
  }

  /// The next smaller profiles of the same family, then mono.
  static Iterable<PaletteProfile> _steppedDown(PaletteProfile profile) {
    const families = <List<PaletteProfile>>[
      [
        PaletteProfile.master64,
        PaletteProfile.master32,
        PaletteProfile.master16,
        PaletteProfile.master8,
        PaletteProfile.master4,
        PaletteProfile.mono,
      ],
      [
        PaletteProfile.grayscale32,
        PaletteProfile.grayscale16,
        PaletteProfile.grayscale8,
        PaletteProfile.mono,
      ],
      [
        PaletteProfile.dynamicGlobal512,
        PaletteProfile.dynamicGlobal256,
        PaletteProfile.dynamicGlobal128,
        PaletteProfile.dynamicGlobal64,
        PaletteProfile.dynamicGlobal32,
        PaletteProfile.dynamicGlobal16,
        PaletteProfile.dynamicGlobal8,
        PaletteProfile.mono,
      ],
    ];
    for (final family in families) {
      final index = family.indexOf(profile);
      if (index >= 0) return family.skip(index + 1);
    }
    return const <PaletteProfile>[];
  }

  /// A short, ordered list of lossy options for a request that does not fit:
  /// smaller palettes at the requested size, the requested palette at 3/4
  /// and 1/2 size, then a smaller palette at 1/2 size.
  List<McoimgImportSettings> _lossyOptions(McoimgImportSettings requested) {
    final out = <McoimgImportSettings>[];
    final down = _steppedDown(requested.profile).take(2).toList();
    for (final profile in down) {
      out.add(requested.forProfile(profile));
    }
    for (final factor in const [0.75, 0.5]) {
      final w = math.max(1, (requested.width * factor).round());
      final h = math.max(1, (requested.height * factor).round());
      if (w == requested.width && h == requested.height) continue;
      out.add(requested.copyWith(width: w, height: h));
    }
    if (down.isNotEmpty) {
      out.add(
        requested
            .forProfile(down.first)
            .copyWith(
              width: math.max(1, (requested.width * 0.5).round()),
              height: math.max(1, (requested.height * 0.5).round()),
            ),
      );
    }
    return out;
  }

  static void _composite(_FloatImage image, McoimgImportSettings settings) {
    Color? bg = settings.compositeColor;
    if (settings.compositeColorPixel != null) {
      bg = McoimgEditorDocument.colorOf(
        settings.profile,
        settings.compositeColorPixel!,
      );
    }
    if (bg == null) return;
    final rgb = _Rgb.fromColor(bg);
    for (var i = 0; i < image.a.length; i++) {
      final af = image.a[i] / 255.0;
      image.r[i] = image.r[i] * af + rgb.r * (1 - af);
      image.g[i] = image.g[i] * af + rgb.g * (1 - af);
      image.b[i] = image.b[i] * af + rgb.b * (1 - af);
      image.a[i] = 255;
    }
  }

  /// The raster of [document] as float RGBA, transparent pixels at alpha 0.
  static _FloatImage _documentImage(McoimgEditorDocument document) {
    final out = _FloatImage(document.width, document.height);
    final mapper = _PaletteMapper.forProfile(document.profile);
    for (var i = 0; i < document.rasterPixels.length; i++) {
      final pixel = document.rasterPixels[i];
      final c = mapper.colorForPixel(pixel);
      out.r[i] = c.r;
      out.g[i] = c.g;
      out.b[i] = c.b;
      out.a[i] = pixel == document.transparentColor ? 0 : 255;
    }
    return out;
  }

  /// Mean color difference of [document] against [reference], measured on
  /// every pixel of the reference grid (the document is sampled nearest
  /// neighbour when it is smaller). Colors are compared in CIE Lab, weighted
  /// by how opaque both pixels are; an alpha mismatch costs up to 50.
  static double _fidelityError(
    _FloatImage reference,
    McoimgEditorDocument document,
    _LabCache lab,
  ) {
    final mapper = _PaletteMapper.forProfile(document.profile);
    final w = reference.width;
    final h = reference.height;
    if (w == 0 || h == 0) return double.infinity;
    var total = 0.0;
    for (var y = 0; y < h; y++) {
      final dy = (y * document.height ~/ h).clamp(0, document.height - 1);
      for (var x = 0; x < w; x++) {
        final dx = (x * document.width ~/ w).clamp(0, document.width - 1);
        final i = y * w + x;
        final pixel = document.pixelAt(dx, dy);
        final aR = reference.a[i] / 255.0;
        final aD = pixel == document.transparentColor ? 0.0 : 1.0;
        var e = (aR - aD).abs() * 50;
        final both = aR * aD;
        if (both > 0) {
          final c = mapper.colorForPixel(pixel);
          e +=
              both *
              lab.deltaE(
                reference.r[i],
                reference.g[i],
                reference.b[i],
                c.r,
                c.g,
                c.b,
              );
        }
        total += e;
      }
    }
    return total / (w * h);
  }

  static Object _pixelKey(McoimgEditorDocument document) => Object.hash(
    document.width,
    document.height,
    document.profile,
    Object.hashAll(document.rasterPixels),
    Object.hashAll(document.palette),
  );
}

class _RankedOption {
  final McoimgEditorDocument document;
  final List<McoimgEncodingCandidate> candidates;
  final double error;
  final int mismatch;

  const _RankedOption({
    required this.document,
    required this.candidates,
    required this.error,
    required this.mismatch,
  });

  int get bytes {
    for (final c in candidates) {
      if (c.fits) return c.onTransportSize;
    }
    return 1 << 30;
  }
}

class _SourcePixels {
  final int width;
  final int height;
  final Uint8List rgba;

  const _SourcePixels(this.width, this.height, this.rgba);

  factory _SourcePixels.of(img.Image source) {
    final image = _toRgba8(source);
    return _SourcePixels(
      image.width,
      image.height,
      image.getBytes(order: img.ChannelOrder.rgba),
    );
  }
}

class _Match {
  final int pixel;
  final double r;
  final double g;
  final double b;

  const _Match(this.pixel, this.r, this.g, this.b);
}

class _PaletteMapper {
  final PaletteProfile profile;
  final List<_Rgb> colors;
  final List<int> pixelValues;
  final Map<int, int> _indexByPixel;
  final Map<int, _Match> _cache = {};

  _PaletteMapper({
    required this.profile,
    required this.colors,
    required this.pixelValues,
  }) : _indexByPixel = {
         for (var i = pixelValues.length - 1; i >= 0; i--) pixelValues[i]: i,
       };

  static final Map<PaletteProfile, _PaletteMapper> _byProfile = {};

  static _PaletteMapper forProfile(PaletteProfile profile) {
    return _byProfile.putIfAbsent(profile, () {
      final colorValues = MCOImagePalette.colorsFor(profile);
      final values = McoimgEditorDocument.profileValues(profile);
      return _PaletteMapper(
        profile: profile,
        colors: colorValues.map(_Rgb.fromColor).toList(growable: false),
        pixelValues: values,
      );
    });
  }

  /// Nearest palette color by weighted RGB distance, never returning the
  /// [exclude] pixel value while another color is available. An exact color
  /// always maps to itself.
  _Match nearest(double r, double g, double b, {int? exclude}) {
    final ri = r.round().clamp(0, 255);
    final gi = g.round().clamp(0, 255);
    final bi = b.round().clamp(0, 255);
    final key =
        (exclude == null ? 0 : (exclude + 1) << 24) |
        (ri << 16) |
        (gi << 8) |
        bi;
    final cached = _cache[key];
    if (cached != null) return cached;
    var bestIndex = 0;
    var bestDistance = double.infinity;
    for (var i = 0; i < colors.length; i++) {
      if (pixelValues[i] == exclude && colors.length > 1) continue;
      final c = colors[i];
      final dr = c.r - ri;
      final dg = c.g - gi;
      final db = c.b - bi;
      final distance = 2 * dr * dr + 4 * dg * dg + 3 * db * db;
      if (distance < bestDistance) {
        bestDistance = distance;
        bestIndex = i;
      }
    }
    final c = colors[bestIndex];
    final match = _Match(pixelValues[bestIndex], c.r, c.g, c.b);
    if (_cache.length < 65536) _cache[key] = match;
    return match;
  }

  _Rgb colorForPixel(int pixel) {
    final index = _indexByPixel[pixel];
    if (index == null) {
      return colors.isEmpty ? const _Rgb(0, 0, 0) : colors.first;
    }
    return colors[index];
  }
}

class _Rgb {
  final double r;
  final double g;
  final double b;

  const _Rgb(this.r, this.g, this.b);

  factory _Rgb.fromColor(Color color) {
    final argb = color.toARGB32();
    return _Rgb(
      ((argb >> 16) & 0xff).toDouble(),
      ((argb >> 8) & 0xff).toDouble(),
      (argb & 0xff).toDouble(),
    );
  }

  int get key => (r.round() << 16) | (g.round() << 8) | b.round();
}

/// sRGB to CIE Lab (D65), cached per 8-bit color.
class _LabCache {
  final Map<int, List<double>> _cache = {};

  List<double> _lab(double r, double g, double b) {
    final key =
        (r.round().clamp(0, 255) << 16) |
        (g.round().clamp(0, 255) << 8) |
        b.round().clamp(0, 255);
    return _cache.putIfAbsent(key, () {
      double lin(int shift) {
        final v = ((key >> shift) & 0xff) / 255.0;
        return v <= 0.04045
            ? v / 12.92
            : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
      }

      final rl = lin(16);
      final gl = lin(8);
      final bl = lin(0);
      final x = (rl * 0.4124 + gl * 0.3576 + bl * 0.1805) / 0.95047;
      final y = rl * 0.2126 + gl * 0.7152 + bl * 0.0722;
      final z = (rl * 0.0193 + gl * 0.1192 + bl * 0.9505) / 1.08883;
      double f(double t) =>
          t > 0.008856 ? math.pow(t, 1 / 3).toDouble() : 7.787 * t + 16 / 116;
      final fx = f(x), fy = f(y), fz = f(z);
      return [116 * fy - 16, 500 * (fx - fy), 200 * (fy - fz)];
    });
  }

  double deltaE(
    double r1,
    double g1,
    double b1,
    double r2,
    double g2,
    double b2,
  ) {
    final a = _lab(r1, g1, b1);
    final b = _lab(r2, g2, b2);
    final dl = a[0] - b[0];
    final da = a[1] - b[1];
    final db = a[2] - b[2];
    return math.sqrt(dl * dl + da * da + db * db);
  }
}

class _FloatImage {
  _FloatImage(this.width, this.height)
    : r = Float64List(width * height),
      g = Float64List(width * height),
      b = Float64List(width * height),
      a = Float64List(width * height);

  final int width;
  final int height;
  final Float64List r;
  final Float64List g;
  final Float64List b;
  final Float64List a;

  /// Floyd–Steinberg error diffusion. Pixels at or below the [skip] alpha
  /// are transparent and take no error.
  void distribute(int x, int y, double er, double eg, double eb, {int? skip}) {
    void add(int px, int py, double f) {
      if (px < 0 || py < 0 || px >= width || py >= height) return;
      final i = py * width + px;
      if (skip != null && a[i] <= skip) return;
      r[i] += er * f;
      g[i] += eg * f;
      b[i] += eb * f;
    }

    add(x + 1, y, 7 / 16);
    add(x - 1, y + 1, 3 / 16);
    add(x, y + 1, 5 / 16);
    add(x + 1, y + 1, 1 / 16);
  }
}

// ---------------------------------------------------------------------------
// Worker jobs
// ---------------------------------------------------------------------------

/// Everything [mcoimgOptimizeJob] needs, sendable to a worker isolate.
class McoimgOptimizeRequest {
  final img.Image source;
  final McoimgImportSettings settings;
  final McoimgBudgetTarget target;
  final int compressionLevel;
  final int? escalationLevel;

  const McoimgOptimizeRequest({
    required this.source,
    required this.settings,
    required this.target,
    this.compressionLevel = mcoImageCompressionLevelNormal,
    this.escalationLevel,
  });
}

/// Runs [McoimgOptimizer.optimize] for [request].
McoimgOptimizationResult mcoimgOptimizeJob(McoimgOptimizeRequest request) =>
    const McoimgOptimizer().optimize(
      source: request.source,
      requested: request.settings,
      transport: request.target.transport,
      senderName: request.target.senderName,
      effectiveLimit: request.target.effectiveLimit,
      textBudgetBytes: request.target.textBudgetBytes,
      spreadingFactor: request.target.spreadingFactor,
      bandwidthHz: request.target.bandwidthHz,
      codingRate: request.target.codingRate,
      compressionLevel: request.compressionLevel,
      escalationLevel: request.escalationLevel,
    );

/// Everything [mcoimgOptimizeToFitJob] needs.
class McoimgFitRequest {
  final McoimgEditorDocument document;
  final McoimgBudgetTarget target;
  final int compressionLevel;

  const McoimgFitRequest({
    required this.document,
    required this.target,
    this.compressionLevel = mcoImageCompressionLevelNormal,
  });
}

/// Runs [McoimgOptimizer.optimizeToFit] for [request].
McoimgFitResult mcoimgOptimizeToFitJob(McoimgFitRequest request) =>
    const McoimgOptimizer().optimizeToFit(
      document: request.document,
      target: request.target,
      compressionLevel: request.compressionLevel,
    );

/// Runs [McoimgOptimizer.analyze].
McoimgSourceStats mcoimgAnalyzeJob(img.Image source) =>
    const McoimgOptimizer().analyze(source);

// ---------------------------------------------------------------------------
// Cancellable worker
// ---------------------------------------------------------------------------

/// A job running off the UI isolate. [result] completes with null when the
/// job was cancelled.
class McoimgWorkerTask<R> {
  McoimgWorkerTask(this.result, this._cancel);

  final Future<R?> result;
  final void Function() _cancel;

  /// Stops the job. On native platforms the worker isolate is killed, so the
  /// work really ends.
  void cancel() => _cancel();
}

/// Starts [job] with [request] off the UI isolate.
typedef McoimgWorkerRunner =
    McoimgWorkerTask<R> Function<Q, R>(R Function(Q) job, Q request);

/// Runs [job] on a new isolate that [McoimgWorkerTask.cancel] kills. On web,
/// where isolates are unavailable, runs it inline after the current frame.
McoimgWorkerTask<R> runMcoimgWorker<Q, R>(R Function(Q) job, Q request) {
  if (kIsWeb) return runMcoimgInline(job, request);
  final completer = Completer<R?>();
  final port = RawReceivePort();
  Isolate? isolate;
  var cancelled = false;

  port.handler = (Object? message) {
    port.close();
    if (completer.isCompleted) return;
    if (message is _WorkerResult<R>) {
      completer.complete(message.value);
    } else if (message is _WorkerError) {
      completer.completeError(StateError(message.message));
    } else {
      // The isolate exited without a result.
      completer.complete(null);
    }
  };

  Isolate.spawn<_WorkerJob<Q, R>>(
    _mcoimgWorkerEntry<Q, R>,
    _WorkerJob<Q, R>(port.sendPort, job, request),
    onExit: port.sendPort,
  ).then(
    (spawned) {
      isolate = spawned;
      if (cancelled) spawned.kill(priority: Isolate.immediate);
    },
    onError: (Object error, StackTrace stack) {
      port.close();
      if (!completer.isCompleted) completer.completeError(error, stack);
    },
  );

  return McoimgWorkerTask<R>(completer.future, () {
    cancelled = true;
    isolate?.kill(priority: Isolate.immediate);
    port.close();
    if (!completer.isCompleted) completer.complete(null);
  });
}

/// Runs [job] on the current isolate in a later event-loop turn. Cancelling
/// before it starts skips it; afterwards its result is dropped.
McoimgWorkerTask<R> runMcoimgInline<Q, R>(R Function(Q) job, Q request) {
  var cancelled = false;
  final future = Future<R?>(() {
    if (cancelled) return null;
    final value = job(request);
    return cancelled ? null : value;
  });
  return McoimgWorkerTask<R>(future, () => cancelled = true);
}

class _WorkerJob<Q, R> {
  final SendPort port;
  final R Function(Q) job;
  final Q request;

  const _WorkerJob(this.port, this.job, this.request);
}

class _WorkerResult<R> {
  final R value;

  const _WorkerResult(this.value);
}

class _WorkerError {
  final String message;

  const _WorkerError(this.message);
}

void _mcoimgWorkerEntry<Q, R>(_WorkerJob<Q, R> job) {
  Object message;
  try {
    message = _WorkerResult<R>(job.job(job.request));
  } on Object catch (error) {
    message = _WorkerError('$error');
  }
  Isolate.exit(job.port, message);
}
