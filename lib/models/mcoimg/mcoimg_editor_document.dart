import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart' show Color;
import 'package:image/image.dart' as img;

import '../../helpers/mcoimg/mcoimg_palette.dart';
import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../helpers/mcoimg/mcoimg_v4_codec.dart';
import '../../helpers/mcoimg/mcoimg_v4_model.dart';
import '../../widgets/mcoimg/mcoimg_renderer.dart';

/// Most distinct colors a v4 document model may hold.
const int mcoimgMaxDocumentColors = 64;

/// The original imported picture behind a document's raster layer, kept so
/// canvas size and palette changes re-quantise from it instead of from the
/// already reduced pixels.
class McoimgEditorSource {
  final img.Image image;
  final bool dither;

  /// Alpha at or below this value becomes transparent.
  final int alphaThreshold;

  /// Opaque color transparent pixels were composited onto, if any. Stored as
  /// RGB so it survives a palette change.
  final Color? compositeColor;

  /// Smooth (photo) resampling instead of nearest neighbour (pixel art).
  final bool smoothScaling;

  const McoimgEditorSource({
    required this.image,
    this.dither = false,
    this.alphaThreshold = 0,
    this.compositeColor,
    this.smoothScaling = false,
  });
}

/// One entry of a document's z-order: the raster layer or a vector figure.
sealed class McoimgEditorLayer {
  const McoimgEditorLayer();
}

class McoimgEditorRasterLayer extends McoimgEditorLayer {
  const McoimgEditorRasterLayer();

  @override
  bool operator ==(Object other) => other is McoimgEditorRasterLayer;

  @override
  int get hashCode => 0;
}

class McoimgEditorFigureLayer extends McoimgEditorLayer {
  /// Index into [McoimgEditorDocument.figures].
  final int figureIndex;

  const McoimgEditorFigureLayer(this.figureIndex);

  @override
  bool operator ==(Object other) =>
      other is McoimgEditorFigureLayer && other.figureIndex == figureIndex;

  @override
  int get hashCode => figureIndex + 1;
}

/// An immutable snapshot of the editor canvas.
///
/// The document holds one raster layer (profile color ids / global512
/// indices) and v4 vector figures in a single z-order: the raster sits at
/// [rasterIndex] among [figures]. A pure raster drawing encodes as MCOimg v3;
/// any visible figure makes it a v4 mixed/vector document. Every mutation
/// returns a new instance so undo/redo is a simple list of snapshots.
class McoimgEditorDocument {
  final int width;
  final int height;
  final PaletteProfile profile;

  /// Canvas color under every layer, or null for a see-through canvas.
  final int? backgroundColor;

  /// The raster color that stands for transparency (v3 has one transparent
  /// color reference, not per-pixel alpha).
  final int? transparentColor;

  /// Raster layer pixels, row-major, length `width * height`. Profile color ids
  /// for fixed profiles, global512 indices for dynamic profiles.
  final List<int> rasterPixels;

  /// Vector figures in paint order. Their style colors are indexes into
  /// [palette].
  final List<MCOImageV4Figure> figures;

  /// The editor palette, in the same color space as [rasterPixels]. It only
  /// ever grows, so the palette indexes stored in [figures] keep pointing at
  /// the same colors however the raster changes. Every raster color and the
  /// background are always in it. [toV4Document] sends only the colors in use.
  final List<int> palette;

  /// Position of the raster layer in the z-order: it paints after
  /// `figures[0 .. rasterIndex - 1]`.
  final int rasterIndex;

  /// Hidden layers stay editable but are not transmitted.
  final bool rasterVisible;

  /// Original imported picture, when the raster came from an import.
  final McoimgEditorSource? source;

  McoimgEditorDocument({
    required this.width,
    required this.height,
    required this.profile,
    required List<int> rasterPixels,
    this.backgroundColor,
    this.transparentColor,
    List<MCOImageV4Figure> figures = const <MCOImageV4Figure>[],
    List<int> palette = const <int>[],
    int rasterIndex = 0,
    this.rasterVisible = true,
    this.source,
  }) : rasterPixels = List<int>.unmodifiable(rasterPixels),
       figures = List<MCOImageV4Figure>.unmodifiable(figures),
       rasterIndex = rasterIndex.clamp(0, figures.length),
       palette = _extendPalette(palette, [?backgroundColor, ...rasterPixels]);

  static List<int> _extendPalette(List<int> palette, Iterable<int> colors) {
    final merged = List<int>.of(palette);
    final seen = palette.toSet();
    for (final color in colors) {
      if (seen.add(color)) merged.add(color);
    }
    if (merged.isEmpty) merged.add(0);
    return List<int>.unmodifiable(merged);
  }

  factory McoimgEditorDocument.blank({
    required int width,
    required int height,
    required PaletteProfile profile,
    required int backgroundPixel,
    int? transparentColor,
  }) {
    return McoimgEditorDocument(
      width: width,
      height: height,
      profile: profile,
      rasterPixels: List<int>.filled(width * height, backgroundPixel),
      backgroundColor: backgroundPixel,
      transparentColor: transparentColor,
    );
  }

  /// Palette index for the raster-space [color], once [withPaletteColor] has
  /// added it.
  int paletteIndexOf(int color) => palette.indexOf(color);

  /// This document with [color] in its palette, so a figure can use it.
  McoimgEditorDocument withPaletteColor(int color) =>
      palette.contains(color) ? this : copyWith(palette: [...palette, color]);

  /// True when a visible figure would be transmitted.
  bool get hasVectorContent => figures.any((figure) => figure.visible);

  /// True when the document is exactly its visible raster layer, so v3 is an
  /// equivalent encoding.
  bool get isPureRaster => !hasVectorContent && rasterVisible;

  McoimgEditorDocument copyWith({
    int? width,
    int? height,
    PaletteProfile? profile,
    Object? backgroundColor = _unchanged,
    Object? transparentColor = _unchanged,
    List<int>? rasterPixels,
    List<MCOImageV4Figure>? figures,
    List<int>? palette,
    int? rasterIndex,
    bool? rasterVisible,
    Object? source = _unchanged,
  }) {
    return McoimgEditorDocument(
      width: width ?? this.width,
      height: height ?? this.height,
      profile: profile ?? this.profile,
      rasterPixels: rasterPixels ?? this.rasterPixels,
      backgroundColor: identical(backgroundColor, _unchanged)
          ? this.backgroundColor
          : backgroundColor as int?,
      transparentColor: identical(transparentColor, _unchanged)
          ? this.transparentColor
          : transparentColor as int?,
      figures: figures ?? this.figures,
      palette: palette ?? this.palette,
      rasterIndex: rasterIndex ?? this.rasterIndex,
      rasterVisible: rasterVisible ?? this.rasterVisible,
      source: identical(source, _unchanged)
          ? this.source
          : source as McoimgEditorSource?,
    );
  }

  static const Object _unchanged = Object();

  int pixelAt(int x, int y) => rasterPixels[y * width + x];

  McoimgEditorDocument setPixel(int x, int y, int value) {
    if (x < 0 || y < 0 || x >= width || y >= height) return this;
    final next = List<int>.of(rasterPixels);
    next[y * width + x] = value;
    return copyWith(rasterPixels: next);
  }

  // ---- z-order -----------------------------------------------------------

  /// Every layer bottom to top.
  List<McoimgEditorLayer> get layers => [
    for (var i = 0; i <= figures.length; i++) layerAt(i),
  ];

  /// Layer at z-position [position] (0 is the bottom).
  McoimgEditorLayer layerAt(int position) {
    if (position == rasterIndex) return const McoimgEditorRasterLayer();
    return McoimgEditorFigureLayer(
      position < rasterIndex ? position : position - 1,
    );
  }

  /// Z-position of figure [figureIndex].
  int positionOfFigure(int figureIndex) =>
      figureIndex < rasterIndex ? figureIndex : figureIndex + 1;

  /// Moves the layer at z-position [from] to z-position [to].
  McoimgEditorDocument moveLayer(int from, int to) {
    final count = figures.length + 1;
    if (from < 0 || from >= count) return this;
    final target = to.clamp(0, count - 1);
    if (target == from) return this;
    final order = layers;
    final moved = order.removeAt(from);
    order.insert(target, moved);
    final nextFigures = <MCOImageV4Figure>[];
    var nextRaster = 0;
    for (final layer in order) {
      switch (layer) {
        case McoimgEditorRasterLayer():
          nextRaster = nextFigures.length;
        case McoimgEditorFigureLayer(:final figureIndex):
          nextFigures.add(figures[figureIndex]);
      }
    }
    return copyWith(figures: nextFigures, rasterIndex: nextRaster);
  }

  /// Adds [figure] on top of every layer.
  McoimgEditorDocument addFigure(MCOImageV4Figure figure) =>
      copyWith(figures: [...figures, figure]);

  McoimgEditorDocument replaceFigure(int index, MCOImageV4Figure figure) {
    final next = List<MCOImageV4Figure>.of(figures);
    next[index] = figure;
    return copyWith(figures: next);
  }

  McoimgEditorDocument removeFigure(int index) {
    final next = List<MCOImageV4Figure>.of(figures)..removeAt(index);
    return copyWith(
      figures: next,
      rasterIndex: index < rasterIndex ? rasterIndex - 1 : rasterIndex,
    );
  }

  // ---- colors ------------------------------------------------------------

  /// Raster colors that are painted (the transparent color excluded).
  Set<int> get rasterColors => {
    for (final pixel in rasterPixels)
      if (pixel != transparentColor) pixel,
  };

  /// Colors a transmitted v4 document would hold, in palette order: the
  /// background and the colors of visible figures. A v4 raster layer is a
  /// self-contained v3 payload whose pixels are profile colors, not palette
  /// indexes, so raster colors take no palette entry.
  List<int> get usedColors {
    final used = <int>{?backgroundColor};
    for (final figure in figures) {
      if (!figure.visible) continue;
      _addFigureColors(figure, used, visibleOnly: true);
    }
    final ordered = <int>[];
    for (final color in palette) {
      if (used.remove(color)) ordered.add(color);
    }
    if (ordered.isEmpty) ordered.add(palette.first);
    return ordered;
  }

  /// Colors the drawing paints with: visible raster pixels, the background
  /// and every figure's colors, hidden ones included since they stay
  /// editable.
  Set<int> get paintedColors {
    final used = <int>{...rasterColors, ?backgroundColor};
    for (final figure in figures) {
      _addFigureColors(figure, used, visibleOnly: false);
    }
    return used;
  }

  void _addFigureColors(
    MCOImageV4Figure figure,
    Set<int> used, {
    required bool visibleOnly,
  }) {
    if (figure is MCOImageV4Group) {
      for (final child in figure.figures) {
        if (child.visible || !visibleOnly) {
          _addFigureColors(child, used, visibleOnly: visibleOnly);
        }
      }
      return;
    }
    final fill = figure.style.fillColor;
    final stroke = figure.style.strokeColor;
    if (fill != null && fill < palette.length) used.add(palette[fill]);
    if (stroke != null && stroke < palette.length) used.add(palette[stroke]);
  }

  /// Whether adding [color] keeps a v4 document within
  /// [mcoimgMaxDocumentColors]. Pure raster drawings encode as v3, which has
  /// no such limit, so only documents with vector content (or about to get
  /// some, [addingFigure]) are checked.
  bool canUseColor(int color, {bool addingFigure = false}) {
    if (!hasVectorContent && !addingFigure) return true;
    final used = usedColors;
    if (used.contains(color)) return used.length <= mcoimgMaxDocumentColors;
    return used.length < mcoimgMaxDocumentColors;
  }

  /// Every value a pixel or figure may use in this profile.
  static List<int> profileValues(PaletteProfile profile) => profile.isDynamic
      ? MCOImageDynamicPalette.indicesFor(profile)
      : List<int>.generate(MCOImagePalette.colorsFor(profile).length, (i) => i);

  /// Display color of a raster-space [value] in [profile].
  static Color colorOf(PaletteProfile profile, int value) {
    if (profile.isDynamic) {
      if (value < 0 || value >= MCOImageDynamicPalette.global512.length) {
        return const Color(0xff000000);
      }
      return MCOImageDynamicPalette.global512[value];
    }
    final colors = MCOImagePalette.colorsFor(profile);
    if (value < 0 || value >= colors.length) return const Color(0xff000000);
    return colors[value];
  }

  /// Nearest value of [profile] to [color], skipping [exclude] while another
  /// value is available.
  static int nearestValue(PaletteProfile profile, Color color, {int? exclude}) {
    final values = profileValues(profile);
    final r = (color.r * 255).round();
    final g = (color.g * 255).round();
    final b = (color.b * 255).round();
    var best = values.first;
    var bestDistance = 1 << 30;
    for (final value in values) {
      if (value == exclude && values.length > 1) continue;
      final c = colorOf(profile, value);
      final dr = (c.r * 255).round() - r;
      final dg = (c.g * 255).round() - g;
      final db = (c.b * 255).round() - b;
      final distance = dr * dr + dg * dg + db * db;
      if (distance < bestDistance) {
        bestDistance = distance;
        best = value;
      }
    }
    return best;
  }

  /// Profile values in the order one is picked to stand for transparency:
  /// colors that are neither white nor black first (from the end of the
  /// palette), then white, then black, so plain ink and paper stay paintable.
  static List<int> transparentPreference(PaletteProfile profile) {
    final values = profileValues(profile);
    final white = MCOImagePalette.whiteIndexFor(profile);
    final black = MCOImagePalette.blackIndexFor(profile);
    return [
      for (var i = values.length - 1; i >= 0; i--)
        if (values[i] != white && values[i] != black) values[i],
      if (values.contains(white)) white,
      if (values.contains(black)) black,
    ];
  }

  /// The value to reserve for transparency given how many pixels use each
  /// value ([usage]; a value missing from it is unused). The first unused
  /// value of [transparentPreference] wins. When every value is used and
  /// [allowSacrifice] is set, a profile with more than two colors gives up
  /// its least-used color that is neither white nor black (its pixels must
  /// then move to their nearest other color). Null when nothing is free and
  /// nothing may be given up, such as a two-color profile with both colors
  /// in use.
  static int? reserveTransparentValue(
    PaletteProfile profile,
    Map<int, int> usage, {
    bool allowSacrifice = false,
  }) {
    final order = transparentPreference(profile);
    for (final value in order) {
      if ((usage[value] ?? 0) == 0) return value;
    }
    if (!allowSacrifice || order.length <= 2) return null;
    int? best;
    var bestCount = 1 << 62;
    for (final value in order.take(order.length - 2)) {
      final count = usage[value] ?? 0;
      if (count < bestCount) {
        bestCount = count;
        best = value;
      }
    }
    return best;
  }

  /// A profile color outside [used], in [transparentPreference] order, or
  /// null when every color is in use.
  static int? _unusedValue(PaletteProfile profile, Set<int> used) {
    for (final value in transparentPreference(profile)) {
      if (!used.contains(value)) return value;
    }
    return null;
  }

  /// This document with a transparent color reserved, so erased pixels have
  /// something to become. Null when every profile color is already painted.
  /// Reserving transparency also clears the background, so erased pixels look
  /// the same in v3 (no background) and v4.
  /// [avoid] lists colors that must stay paintable, such as the current ink.
  McoimgEditorDocument? withTransparency({Iterable<int> avoid = const []}) {
    if (transparentColor != null && backgroundColor == null) return this;
    final reserved =
        transparentColor ??
        _unusedValue(profile, {...rasterColors, ?backgroundColor, ...avoid}) ??
        _unusedValue(profile, {...rasterColors, ?backgroundColor});
    if (reserved == null) return null;
    return copyWith(transparentColor: reserved, backgroundColor: null);
  }

  /// This document in [next] profile: every raster pixel, palette entry and
  /// the background move to their nearest color in [next], consistently, so
  /// figures keep their relative colors. A [source] re-quantises from the
  /// original picture instead, via [requantise].
  ///
  /// Transparent pixels keep a free color of [next] when there is one;
  /// otherwise the least-used painted color is given up for them. A
  /// two-color profile with both colors painted has nothing to give up, so
  /// see-through pixels are filled with the background (white without one)
  /// and the result has no transparency; [droppedTransparency] tells.
  McoimgEditorDocument remapToProfile(
    PaletteProfile next, {
    McoimgEditorDocument Function(McoimgEditorDocument document)? requantise,
  }) {
    if (next == profile) return this;
    final map = <int, int>{};
    for (final color in palette) {
      if (color == transparentColor) continue;
      map[color] = nearestValue(next, colorOf(profile, color));
    }
    final fallback = MCOImagePalette.whiteIndexFor(next);
    int? nextTransparent;
    int? nextBackground = backgroundColor == null
        ? null
        : map[backgroundColor!] ?? fallback;
    final hasTransparentPixels =
        transparentColor != null && rasterPixels.contains(transparentColor);
    if (transparentColor != null) {
      // Only colors actually painted count; stale palette entries do not.
      final usage = <int, int>{};
      for (final pixel in rasterPixels) {
        if (pixel == transparentColor) continue;
        final mapped = map[pixel] ?? fallback;
        usage[mapped] = (usage[mapped] ?? 0) + 1;
      }
      // The background shows under transparent pixels in v4, so it must not
      // be the transparent color either.
      if (nextBackground != null) usage[nextBackground] = 1 << 40;
      nextTransparent = reserveTransparentValue(
        next,
        usage,
        allowSacrifice: hasTransparentPixels,
      );
      if (nextTransparent != null && (usage[nextTransparent] ?? 0) > 0) {
        final sacrificed = nextTransparent;
        for (final entry in map.entries.toList()) {
          if (entry.value != sacrificed) continue;
          map[entry.key] = nearestValue(
            next,
            colorOf(profile, entry.key),
            exclude: sacrificed,
          );
        }
      }
      if (nextTransparent == null && hasTransparentPixels) {
        nextBackground ??= fallback;
      }
    }
    int mapColor(int color) {
      if (color == transparentColor) {
        return nextTransparent ?? nextBackground ?? fallback;
      }
      return map[color] ?? fallback;
    }

    final remapped = _withColorMap(
      profile: next,
      mapColor: mapColor,
      transparentColor: nextTransparent,
    ).copyWith(backgroundColor: nextBackground);
    if (requantise != null && source != null) return requantise(remapped);
    return remapped;
  }

  /// Whether [next] (this document after a change) lost the see-through
  /// pixels this one had.
  bool droppedTransparency(McoimgEditorDocument next) =>
      transparentColor != null &&
      rasterPixels.contains(transparentColor) &&
      (next.transparentColor == null ||
          !next.rasterPixels.contains(next.transparentColor));

  McoimgEditorDocument _withColorMap({
    required PaletteProfile profile,
    required int Function(int color) mapColor,
    required int? transparentColor,
  }) {
    final nextPalette = <int>[];
    final indexMap = <int, int>{};
    for (var i = 0; i < palette.length; i++) {
      final mapped = mapColor(palette[i]);
      var index = nextPalette.indexOf(mapped);
      if (index < 0) {
        index = nextPalette.length;
        nextPalette.add(mapped);
      }
      indexMap[i] = index;
    }
    MCOImageV4Figure remapFigure(MCOImageV4Figure figure) {
      if (figure is MCOImageV4Group) {
        return MCOImageV4Group(
          figures: figure.figures.map(remapFigure).toList(),
          style: _remapStyle(figure.style, indexMap),
          visible: figure.visible,
        );
      }
      return figure.withStyle(_remapStyle(figure.style, indexMap));
    }

    return McoimgEditorDocument(
      width: width,
      height: height,
      profile: profile,
      rasterPixels: rasterPixels.map(mapColor).toList(),
      backgroundColor: backgroundColor == null
          ? null
          : mapColor(backgroundColor!),
      transparentColor: transparentColor,
      figures: figures.map(remapFigure).toList(),
      palette: nextPalette,
      rasterIndex: rasterIndex,
      rasterVisible: rasterVisible,
      source: source,
    );
  }

  static MCOImageV4Style _remapStyle(
    MCOImageV4Style style,
    Map<int, int> indexMap,
  ) {
    return MCOImageV4Style(
      fillColor: style.fillColor == null ? null : indexMap[style.fillColor],
      strokeColor: style.strokeColor == null
          ? null
          : indexMap[style.strokeColor],
      strokeWidth: style.strokeWidth,
    );
  }

  // ---- canvas size -------------------------------------------------------

  /// This document at [newWidth] × [newHeight]. The raster is resampled
  /// (nearest neighbour) and figures are scaled with the canvas; figures that
  /// collapse to nothing are dropped. A [source] re-quantises the raster from
  /// the original picture instead, via [requantise].
  McoimgEditorDocument resized(
    int newWidth,
    int newHeight, {
    McoimgEditorDocument Function(McoimgEditorDocument document)? requantise,
  }) {
    if (newWidth == width && newHeight == height) return this;
    final pixels = List<int>.filled(newWidth * newHeight, 0);
    for (var y = 0; y < newHeight; y++) {
      final sy = (y * height ~/ newHeight).clamp(0, height - 1);
      for (var x = 0; x < newWidth; x++) {
        final sx = (x * width ~/ newWidth).clamp(0, width - 1);
        pixels[y * newWidth + x] = rasterPixels[sy * width + sx];
      }
    }
    final sx = newWidth / width;
    final sy = newHeight / height;
    final scale = math.min(sx, sy);
    final scaler = _FigureScaler(
      sx: sx,
      sy: sy,
      scale: scale,
      width: newWidth,
      height: newHeight,
    );
    final nextFigures = <MCOImageV4Figure>[];
    var nextRaster = 0;
    for (var position = 0; position <= figures.length; position++) {
      switch (layerAt(position)) {
        case McoimgEditorRasterLayer():
          nextRaster = nextFigures.length;
        case McoimgEditorFigureLayer(:final figureIndex):
          final scaled = scaler.apply(figures[figureIndex]);
          if (scaled != null) nextFigures.add(scaled);
      }
    }
    final next = McoimgEditorDocument(
      width: newWidth,
      height: newHeight,
      profile: profile,
      rasterPixels: pixels,
      backgroundColor: backgroundColor,
      transparentColor: transparentColor,
      figures: nextFigures,
      palette: palette,
      rasterIndex: nextRaster,
      rasterVisible: rasterVisible,
      source: source,
    );
    if (requantise != null && source != null) return requantise(next);
    return next;
  }

  // ---- export ------------------------------------------------------------

  /// A v3 raster image view of the raster layer alone.
  MCOImage toV3Image() {
    return MCOImage(
      width: width,
      height: height,
      paletteProfile: profile,
      pixels: rasterPixels,
      transparentColor: transparentColor,
      encodingVersion: MCOImageEncodingVersion.v3,
    );
  }

  /// Whether the raster layer changes anything a receiver sees: a hidden
  /// raster, an all-transparent one, or one at the bottom that only repeats
  /// the background is left out of the v4 document.
  bool get _rasterTransmitted {
    if (!rasterVisible) return false;
    var allTransparent = true;
    var allBackground = rasterIndex == 0;
    for (final pixel in rasterPixels) {
      final transparent = pixel == transparentColor;
      if (!transparent) allTransparent = false;
      if (!transparent && pixel != backgroundColor) allBackground = false;
      if (!allTransparent && !allBackground) return true;
    }
    return false;
  }

  /// A v4 document view with every layer in z-order. Hidden layers are left
  /// out, and the palette holds only the colors in use, with figure styles
  /// remapped to it. With [paletteOverride] the figures keep their indexes
  /// into that palette and every layer is kept, for on-screen editing.
  MCOImageV4Document toV4Document({List<int>? paletteOverride}) {
    final editing = paletteOverride != null;
    final documentPalette = paletteOverride ?? usedColors;
    final indexMap = <int, int>{};
    if (!editing) {
      for (var i = 0; i < palette.length; i++) {
        final index = documentPalette.indexOf(palette[i]);
        if (index >= 0) indexMap[i] = index;
      }
    }
    final includeRaster = editing || _rasterTransmitted;
    final out = <MCOImageV4Figure>[];
    for (var position = 0; position <= figures.length; position++) {
      switch (layerAt(position)) {
        case McoimgEditorRasterLayer():
          if (!includeRaster) continue;
          out.add(
            MCOImageV4RasterLayer(
              x: 0,
              y: 0,
              width: width,
              height: height,
              pixels: rasterPixels,
              transparentColor: transparentColor,
              visible: rasterVisible,
            ),
          );
        case McoimgEditorFigureLayer(:final figureIndex):
          final figure = figures[figureIndex];
          if (editing) {
            out.add(figure);
          } else if (figure.visible) {
            out.add(_remapFigureStyle(figure, indexMap));
          }
      }
    }
    final background = backgroundColor == null
        ? null
        : documentPalette.indexOf(backgroundColor!);
    return MCOImageV4Document(
      mode: includeRaster ? MCOImageV4Mode.mixed : MCOImageV4Mode.vector,
      width: width,
      height: height,
      paletteProfile: profile,
      palette: documentPalette,
      // v4 stores the background as a palette index, not a raster color.
      backgroundColor: background == null || background < 0 ? null : background,
      figures: out,
    );
  }

  static MCOImageV4Figure _remapFigureStyle(
    MCOImageV4Figure figure,
    Map<int, int> indexMap,
  ) {
    if (figure is MCOImageV4Group) {
      return MCOImageV4Group(
        figures: [
          for (final child in figure.figures)
            if (child.visible) _remapFigureStyle(child, indexMap),
        ],
        style: _remapStyle(figure.style, indexMap),
        visible: figure.visible,
      );
    }
    return figure.withStyle(_remapStyle(figure.style, indexMap));
  }

  /// Every visible layer drawn into one raster with the renderer's geometry
  /// and mapped to this profile's colors, for an explicit "flatten to v3"
  /// send. Pixels the drawing leaves see-through use a reserved transparent
  /// color. Text is drawn with the local font, so its pixels depend on it.
  Future<MCOImage> toFlattenedV3Image() async {
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    final size = ui.Size(width.toDouble(), height.toDouble());
    McoimgVectorPainter(
      document: toV4Document(),
      antiAlias: false,
    ).paint(canvas, size);
    final picture = recorder.endRecording();
    final image = await picture.toImage(width, height);
    picture.dispose();
    final data = await image.toByteData(
      format: ui.ImageByteFormat.rawStraightRgba,
    );
    image.dispose();
    final bytes = data!.buffer.asUint8List(data.offsetInBytes);

    final opaque = <int, int>{};
    final pixels = List<int>.filled(width * height, -1);
    var anyTransparent = false;
    for (var i = 0; i < width * height; i++) {
      final a = bytes[i * 4 + 3];
      if (a < 128) {
        anyTransparent = true;
        continue;
      }
      // Straight (not premultiplied) RGBA, so edge colors keep their value.
      final rgb =
          (bytes[i * 4] << 16) | (bytes[i * 4 + 1] << 8) | bytes[i * 4 + 2];
      pixels[i] = opaque.putIfAbsent(
        rgb,
        () => nearestValue(profile, Color(0xff000000 | rgb)),
      );
    }
    int? transparent;
    if (anyTransparent) {
      final painted = pixels.where((p) => p >= 0).toSet();
      transparent =
          (transparentColor != null && !painted.contains(transparentColor))
          ? transparentColor
          : _unusedValue(profile, painted);
      final fill =
          transparent ??
          backgroundColor ??
          MCOImagePalette.whiteIndexFor(profile);
      for (var i = 0; i < pixels.length; i++) {
        if (pixels[i] < 0) pixels[i] = fill;
      }
    }
    return MCOImage(
      width: width,
      height: height,
      paletteProfile: profile,
      pixels: pixels,
      transparentColor: transparent,
      encodingVersion: MCOImageEncodingVersion.v3,
    );
  }

  /// Content key for caches: equal documents give equal keys.
  Object get contentKey => Object.hash(
    width,
    height,
    profile,
    backgroundColor,
    transparentColor,
    Object.hashAll(rasterPixels),
    Object.hashAll(figures.map(_figureKey)),
    Object.hashAll(palette),
    rasterIndex,
    rasterVisible,
  );

  static Object _figureKey(MCOImageV4Figure figure) => switch (figure) {
    MCOImageV4Dot(:final point) => Object.hash(
      0,
      point,
      figure.style,
      figure.visible,
    ),
    MCOImageV4Line(:final start, :final end) => Object.hash(
      1,
      start,
      end,
      figure.style,
      figure.visible,
    ),
    MCOImageV4AreaFigure(:final first, :final second, :final third) =>
      Object.hash(
        figure is MCOImageV4Rect ? 2 : 3,
        first,
        second,
        third,
        figure.style,
        figure.visible,
      ),
    MCOImageV4Path(:final points, :final closed) => Object.hash(
      4,
      Object.hashAll(points),
      closed,
      figure.style,
      figure.visible,
    ),
    MCOImageV4Wave(:final start, :final end, :final depth, :final closed) =>
      Object.hash(5, start, end, depth, closed, figure.style, figure.visible),
    MCOImageV4Text(
      :final origin,
      :final width,
      :final fontSize,
      :final align,
      :final text,
    ) =>
      Object.hash(
        6,
        origin,
        width,
        fontSize,
        align,
        text,
        figure.style,
        figure.visible,
      ),
    MCOImageV4RasterLayer(:final x, :final y, :final pixels) => Object.hash(
      7,
      x,
      y,
      Object.hashAll(pixels),
      figure.visible,
    ),
    MCOImageV4Group(:final figures) => Object.hash(
      8,
      Object.hashAll(figures.map(_figureKey)),
      figure.style,
      figure.visible,
    ),
  };
}

/// Scales figure geometry to a new canvas size, clamped to the coordinate
/// range the v4 codec accepts.
class _FigureScaler {
  final double sx;
  final double sy;
  final double scale;
  final int width;
  final int height;

  _FigureScaler({
    required this.sx,
    required this.sy,
    required this.scale,
    required this.width,
    required this.height,
  });

  late final int _marginX = MCOImageV4Codec.coordinateMarginForCanvasSize(
    width,
  );
  late final int _marginY = MCOImageV4Codec.coordinateMarginForCanvasSize(
    height,
  );

  MCOImageV4Point point(MCOImageV4Point p) => MCOImageV4Point(
    ((p.x + 0.5) * sx - 0.5).round().clamp(-_marginX, width - 1 + _marginX),
    ((p.y + 0.5) * sy - 0.5).round().clamp(-_marginY, height - 1 + _marginY),
  );

  int scalar(int value) =>
      (value * scale).round().clamp(1, math.max(width, height));

  MCOImageV4Style style(MCOImageV4Style s) =>
      s.copyWith(strokeWidth: scalar(s.strokeWidth));

  MCOImageV4Figure? apply(MCOImageV4Figure figure) {
    final scaledStyle = style(figure.style);
    switch (figure) {
      case MCOImageV4Dot(point: final p):
        return MCOImageV4Dot(
          point: point(p),
          style: scaledStyle,
          visible: figure.visible,
        );
      case MCOImageV4Line(:final start, :final end):
        return MCOImageV4Line(
          start: point(start),
          end: point(end),
          style: scaledStyle,
          visible: figure.visible,
        );
      case MCOImageV4AreaFigure(:final first, :final second, :final third):
        final a = point(first);
        final b = point(second);
        final c = point(third);
        if (a == b || a == c || b == c) return null;
        return figure is MCOImageV4Rect
            ? MCOImageV4Rect(
                first: a,
                second: b,
                third: c,
                style: scaledStyle,
                visible: figure.visible,
              )
            : MCOImageV4Ellipse(
                first: a,
                second: b,
                third: c,
                style: scaledStyle,
                visible: figure.visible,
              );
      case MCOImageV4Path(:final points, :final closed):
        return MCOImageV4Path(
          points: points.map(point).toList(),
          closed: closed,
          style: scaledStyle,
          visible: figure.visible,
        );
      case MCOImageV4Wave(
        :final start,
        :final end,
        :final depth,
        :final closed,
      ):
        final a = point(start);
        final b = point(end);
        if (a == b) return null;
        final scaledDepth = (depth * scale).round();
        return MCOImageV4Wave(
          start: a,
          end: b,
          depth: scaledDepth == 0 ? depth.sign : scaledDepth,
          closed: closed,
          style: scaledStyle,
          visible: figure.visible,
        );
      case MCOImageV4Text():
        final origin = point(figure.origin);
        final areaWidth = figure.width == null
            ? null
            : (figure.width! * sx).round().clamp(1, width);
        return figure.copyWith(
          origin: origin,
          width: areaWidth,
          fontSize: scalar(figure.fontSize),
          style: scaledStyle,
        );
      case MCOImageV4Group(:final figures):
        final children = [for (final child in figures) ?apply(child)];
        if (children.isEmpty) return null;
        return MCOImageV4Group(
          figures: children,
          style: scaledStyle,
          visible: figure.visible,
        );
      case MCOImageV4RasterLayer():
        return null;
    }
  }
}
