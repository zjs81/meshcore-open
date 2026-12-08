import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show Color;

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

/// User-adjustable import/quantization settings.
class McoimgImportSettings {
  final int width;
  final int height;
  final PaletteProfile profile;
  final bool dither;

  /// Alpha at or below this value becomes transparent.
  final int alphaThreshold;

  /// When set, transparent pixels are composited onto this opaque profile
  /// color instead of staying transparent.
  final int? compositeColorPixel;

  const McoimgImportSettings({
    required this.width,
    required this.height,
    required this.profile,
    this.dither = false,
    this.alphaThreshold = 0,
    this.compositeColorPixel,
  });

  McoimgImportSettings copyWith({
    int? width,
    int? height,
    PaletteProfile? profile,
    bool? dither,
    int? alphaThreshold,
    Object? compositeColorPixel = _unchanged,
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
    );
  }

  static const Object _unchanged = Object();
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
  final McoimgEditorDocument document;
  final List<McoimgEncodingCandidate> candidates;

  const McoimgOptimizationResult({
    required this.document,
    required this.candidates,
  });

  McoimgEncodingCandidate? get best {
    for (final candidate in candidates) {
      if (candidate.fits) return candidate;
    }
    return null;
  }

  bool get fits => best != null;
}

class McoimgOptimizer {
  const McoimgOptimizer();

  /// Validates and decodes imported bytes with a pixel-count guard before any
  /// expensive resampling. Returns null on invalid or oversized input.
  img.Image? decodeImported(Uint8List bytes, {int maxPixels = 40000000}) {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return null;
    if (decoded.width * decoded.height > maxPixels) return null;
    return decoded;
  }

  /// Rasterizes [source] into a [McoimgImportSettings]-shaped document.
  McoimgEditorDocument rasterize(
    img.Image source,
    McoimgImportSettings settings,
  ) {
    final resized = img.copyResize(
      source,
      width: settings.width,
      height: settings.height,
      interpolation: img.Interpolation.nearest,
    );
    final mapper = _PaletteMapper.forProfile(settings.profile);
    final pixels = List<int>.filled(settings.width * settings.height, 0);
    final transparentPixel = settings.compositeColorPixel == null
        ? mapper.transparentPixel
        : null;

    final work = _FloatImage(settings.width, settings.height);
    for (var y = 0; y < settings.height; y++) {
      for (var x = 0; x < settings.width; x++) {
        final p = resized.getPixel(x, y);
        work.r[y * settings.width + x] = p.r.toDouble();
        work.g[y * settings.width + x] = p.g.toDouble();
        work.b[y * settings.width + x] = p.b.toDouble();
        work.a[y * settings.width + x] = p.a.toDouble();
      }
    }

    for (var y = 0; y < settings.height; y++) {
      for (var x = 0; x < settings.width; x++) {
        final index = y * settings.width + x;
        final alpha = work.a[index];
        if (transparentPixel != null && alpha <= settings.alphaThreshold) {
          pixels[index] = transparentPixel;
          continue;
        }
        var r = work.r[index];
        var g = work.g[index];
        var b = work.b[index];
        if (settings.compositeColorPixel != null) {
          final bg = mapper.colorForPixel(settings.compositeColorPixel!);
          final af = alpha / 255.0;
          r = r * af + bg.r * (1 - af);
          g = g * af + bg.g * (1 - af);
          b = b * af + bg.b * (1 - af);
        }
        final match = mapper.nearest(r, g, b);
        pixels[index] = match.pixel;
        if (settings.dither) {
          final er = r - match.r;
          final eg = g - match.g;
          final eb = b - match.b;
          work.distribute(x, y, settings.width, settings.height, er, eg, eb);
        }
      }
    }

    return McoimgEditorDocument(
      width: settings.width,
      height: settings.height,
      profile: settings.profile,
      rasterPixels: pixels,
      backgroundColor: settings.compositeColorPixel,
      transparentColor: transparentPixel,
    );
  }

  /// Explores a bounded set of dimension/profile options and encodes the best
  /// fitting candidates for [transport]. Never runs an exhaustive cross
  /// product: the option list is small and ordered.
  McoimgOptimizationResult optimize({
    required img.Image source,
    required McoimgImportSettings requested,
    required McoimgTransportKind transport,
    required String senderName,
    int? effectiveLimit,
    required int textBudgetBytes,
    int? spreadingFactor,
    int? bandwidthHz,
    int? codingRate,
    int compressionLevel = mcoImageCompressionLevelHigh,
    List<McoimgOptimizationOption>? options,
  }) {
    final codec = const McoimgCodecService();
    final explored = options ?? _defaultOptions(requested, transport);
    final ranked = <_RankedOption>[];

    for (final option in explored) {
      final document = rasterize(
        source,
        requested.copyWith(
          width: option.width,
          height: option.height,
          profile: option.profile,
          dither: option.dither,
        ),
      );
      final candidates = _candidatesForDocument(
        codec: codec,
        document: document,
        transport: transport,
        senderName: senderName,
        effectiveLimit: effectiveLimit ?? mcoimgSpecChannelDataLimit,
        textBudgetBytes: textBudgetBytes,
        spreadingFactor: spreadingFactor,
        bandwidthHz: bandwidthHz,
        codingRate: codingRate,
        compressionLevel: compressionLevel,
      );
      final best = _bestFitting(candidates);
      if (best != null) {
        ranked.add(
          _RankedOption(
            document: document,
            candidates: candidates,
            best: best,
            error: _reconstructionError(source, document),
          ),
        );
      }
    }

    if (ranked.isEmpty) {
      // Nothing fit: return the requested document with its (oversized)
      // candidates so the UI can show the overage.
      final document = rasterize(source, requested);
      final candidates = _candidatesForDocument(
        codec: codec,
        document: document,
        transport: transport,
        senderName: senderName,
        effectiveLimit: effectiveLimit ?? mcoimgSpecChannelDataLimit,
        textBudgetBytes: textBudgetBytes,
        spreadingFactor: spreadingFactor,
        bandwidthHz: bandwidthHz,
        codingRate: codingRate,
        compressionLevel: compressionLevel,
      );
      return McoimgOptimizationResult(
        document: document,
        candidates: candidates,
      );
    }

    // Fidelity first: smallest reconstruction error, then fewer bytes.
    ranked.sort((a, b) {
      final byError = a.error.compareTo(b.error);
      if (byError != 0) return byError;
      return a.best.onTransportSize.compareTo(b.best.onTransportSize);
    });
    final winner = ranked.first;
    return McoimgOptimizationResult(
      document: winner.document,
      candidates: winner.candidates,
    );
  }

  List<McoimgOptimizationOption> _defaultOptions(
    McoimgImportSettings requested,
    McoimgTransportKind transport,
  ) {
    final options = <McoimgOptimizationOption>[];
    final profiles = <PaletteProfile>[
      requested.profile,
      PaletteProfile.master4,
      PaletteProfile.master8,
      PaletteProfile.master16,
    ];
    final uniqueProfiles = <PaletteProfile>[];
    for (final profile in profiles) {
      if (!uniqueProfiles.contains(profile)) uniqueProfiles.add(profile);
    }
    final sizes = <int>{requested.width, requested.height}.toList();
    // Try the requested size first, then a couple of smaller powers of two.
    for (final profile in uniqueProfiles) {
      for (final size in sizes) {
        options.add(
          McoimgOptimizationOption(
            width: requested.width,
            height: requested.height,
            profile: profile,
          ),
        );
        if (size > 16) {
          options.add(
            McoimgOptimizationOption(
              width: math.max(1, size ~/ 2),
              height: math.max(1, (requested.height * (size ~/ 2)) ~/ size),
              profile: profile,
            ),
          );
        }
        break;
      }
    }
    if (options.isEmpty) {
      options.add(
        McoimgOptimizationOption(
          width: requested.width,
          height: requested.height,
          profile: requested.profile,
        ),
      );
    }
    return options;
  }

  List<McoimgEncodingCandidate> _candidatesForDocument({
    required McoimgCodecService codec,
    required McoimgEditorDocument document,
    required McoimgTransportKind transport,
    required String senderName,
    required int effectiveLimit,
    required int textBudgetBytes,
    required int? spreadingFactor,
    required int? bandwidthHz,
    required int? codingRate,
    required int compressionLevel,
  }) {
    final candidates = <McoimgEncodingCandidate>[];
    final v3Body = codec.encodeV3Body(
      document.toV3Image(),
      compressionLevel: compressionLevel,
    );
    candidates.add(
      _wrap(
        codec: codec,
        version: McoimgVersion.v3,
        body: v3Body,
        document: document,
        transport: transport,
        senderName: senderName,
        effectiveLimit: effectiveLimit,
        textBudgetBytes: textBudgetBytes,
        spreadingFactor: spreadingFactor,
        bandwidthHz: bandwidthHz,
        codingRate: codingRate,
        // v3 flattens vector figures away, so it is only an equivalent
        // representation of a pure raster document.
        equivalent: !document.hasVectorContent,
      ),
    );
    final v4Document = document.toV4Document();
    final v4Body = codec.encodeV4Body(
      v4Document,
      compressionLevel: compressionLevel,
    );
    candidates.add(
      _wrap(
        codec: codec,
        version: McoimgVersion.v4,
        body: v4Body,
        document: document,
        transport: transport,
        senderName: senderName,
        effectiveLimit: effectiveLimit,
        textBudgetBytes: textBudgetBytes,
        spreadingFactor: spreadingFactor,
        bandwidthHz: bandwidthHz,
        codingRate: codingRate,
        equivalent: !document.hasVectorContent,
      ),
    );
    return candidates;
  }

  McoimgEncodingCandidate _wrap({
    required McoimgCodecService codec,
    required McoimgVersion version,
    required Uint8List body,
    required McoimgEditorDocument document,
    required McoimgTransportKind transport,
    required String senderName,
    required int effectiveLimit,
    required int textBudgetBytes,
    required int? spreadingFactor,
    required int? bandwidthHz,
    required int? codingRate,
    bool equivalent = true,
  }) {
    if (transport.isBinary) {
      return codec.binaryCandidate(
        version: version,
        body: body,
        senderName: senderName,
        effectiveLimit: effectiveLimit,
        spreadingFactor: spreadingFactor,
        bandwidthHz: bandwidthHz,
        codingRate: codingRate,
        equivalent: equivalent,
      );
    }
    return codec.textCandidate(
      version: version,
      body: body,
      transport: transport,
      budgetBytes: textBudgetBytes,
      spreadingFactor: spreadingFactor,
      bandwidthHz: bandwidthHz,
      codingRate: codingRate,
      equivalent: equivalent,
    );
  }

  McoimgEncodingCandidate? _bestFitting(
    List<McoimgEncodingCandidate> candidates,
  ) {
    McoimgEncodingCandidate? best;
    for (final candidate in candidates) {
      if (!candidate.fits) continue;
      if (best == null || candidate.onTransportSize < best.onTransportSize) {
        best = candidate;
      }
    }
    return best;
  }

  double _reconstructionError(img.Image source, McoimgEditorDocument document) {
    // A light-weight, resolution-normalized squared error over a sampled grid.
    final mapper = _PaletteMapper.forProfile(document.profile);
    const samples = 12;
    var total = 0.0;
    var count = 0;
    for (var sy = 0; sy < samples; sy++) {
      for (var sx = 0; sx < samples; sx++) {
        final srcX = (sx * source.width / samples).floor();
        final srcY = (sy * source.height / samples).floor();
        final dstX = (sx * document.width / samples).floor();
        final dstY = (sy * document.height / samples).floor();
        if (srcX >= source.width || srcY >= source.height) continue;
        if (dstX >= document.width || dstY >= document.height) continue;
        final s = source.getPixel(srcX, srcY);
        final match = mapper.colorForPixel(document.pixelAt(dstX, dstY));
        final dr = s.r - match.r;
        final dg = s.g - match.g;
        final db = s.b - match.b;
        total += dr * dr + dg * dg + db * db;
        count++;
      }
    }
    return count == 0 ? double.infinity : total / count;
  }
}

class _RankedOption {
  final McoimgEditorDocument document;
  final List<McoimgEncodingCandidate> candidates;
  final McoimgEncodingCandidate best;
  final double error;

  const _RankedOption({
    required this.document,
    required this.candidates,
    required this.best,
    required this.error,
  });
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
  final int transparentPixel;

  const _PaletteMapper({
    required this.profile,
    required this.colors,
    required this.pixelValues,
    required this.transparentPixel,
  });

  static _PaletteMapper forProfile(PaletteProfile profile) {
    final colorValues = MCOImagePalette.colorsFor(profile);
    final values = profile.isDynamic
        ? MCOImageDynamicPalette.indicesFor(profile)
        : List<int>.generate(colorValues.length, (i) => i);
    return _PaletteMapper(
      profile: profile,
      colors: colorValues.map((c) => _Rgb.fromColor(c)).toList(growable: false),
      pixelValues: values,
      transparentPixel: values.isEmpty ? 0 : values.last,
    );
  }

  _Match nearest(double r, double g, double b) {
    var bestIndex = 0;
    var bestDistance = double.infinity;
    for (var i = 0; i < colors.length; i++) {
      final c = colors[i];
      final dr = c.r - r;
      final dg = c.g - g;
      final db = c.b - b;
      final distance = dr * dr + dg * dg + db * db;
      if (distance < bestDistance) {
        bestDistance = distance;
        bestIndex = i;
      }
    }
    final c = colors[bestIndex];
    return _Match(pixelValues[bestIndex], c.r, c.g, c.b);
  }

  _Rgb colorForPixel(int pixel) {
    final index = pixelValues.indexOf(pixel);
    if (index < 0) return colors.isEmpty ? const _Rgb(0, 0, 0) : colors.first;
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
}

class _FloatImage {
  _FloatImage(this.width, this.height)
    : r = List<double>.filled(width * height, 0),
      g = List<double>.filled(width * height, 0),
      b = List<double>.filled(width * height, 0),
      a = List<double>.filled(width * height, 0);

  final int width;
  final int height;
  final List<double> r;
  final List<double> g;
  final List<double> b;
  final List<double> a;

  void distribute(int x, int y, int w, int h, double er, double eg, double eb) {
    void add(int px, int py, double f) {
      if (px < 0 || py < 0 || px >= w || py >= h) return;
      final i = py * w + px;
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
