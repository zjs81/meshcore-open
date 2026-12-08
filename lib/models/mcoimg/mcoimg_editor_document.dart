import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../helpers/mcoimg/mcoimg_v4_model.dart';

/// An immutable snapshot of the editor canvas.
///
/// The document keeps raster pixels (profile color ids / global512 indices) and
/// v4 vector figures side by side. A pure raster drawing encodes as MCOimg v3;
/// adding any vector figure promotes it to a v4 mixed/vector document. Every
/// mutation returns a new instance so undo/redo is a simple list of snapshots.
class McoimgEditorDocument {
  final int width;
  final int height;
  final PaletteProfile profile;
  final int? backgroundColor;
  final int? transparentColor;

  /// Raster layer pixels, row-major, length `width * height`. Profile color ids
  /// for fixed profiles, global512 indices for dynamic profiles.
  final List<int> rasterPixels;

  /// Vector figures painted above the raster layer, in paint order.
  final List<MCOImageV4Figure> figures;

  McoimgEditorDocument({
    required this.width,
    required this.height,
    required this.profile,
    required List<int> rasterPixels,
    this.backgroundColor,
    this.transparentColor,
    List<MCOImageV4Figure> figures = const <MCOImageV4Figure>[],
  }) : rasterPixels = List<int>.unmodifiable(rasterPixels),
       figures = List<MCOImageV4Figure>.unmodifiable(figures);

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

  bool get hasVectorContent => figures.isNotEmpty;

  McoimgEditorDocument copyWith({
    int? width,
    int? height,
    PaletteProfile? profile,
    Object? backgroundColor = _unchanged,
    Object? transparentColor = _unchanged,
    List<int>? rasterPixels,
    List<MCOImageV4Figure>? figures,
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

  /// A v3 raster image view of this document.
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

  /// A v4 document view. The raster layer is always embedded as the base so
  /// vector figures can be layered above imported or drawn pixels.
  MCOImageV4Document toV4Document({List<int>? paletteOverride}) {
    final figures = <MCOImageV4Figure>[
      MCOImageV4RasterLayer(
        x: 0,
        y: 0,
        width: width,
        height: height,
        pixels: rasterPixels,
        transparentColor: transparentColor,
      ),
      ...this.figures,
    ];
    return MCOImageV4Document(
      mode: MCOImageV4Mode.mixed,
      width: width,
      height: height,
      paletteProfile: profile,
      palette: paletteOverride ?? defaultPaletteFor(profile, rasterPixels),
      backgroundColor: backgroundColor,
      figures: figures,
    );
  }

  /// Builds a document palette from the distinct colors actually used, capped
  /// at 64 entries. Returns identity/profile colors when possible.
  static List<int> defaultPaletteFor(PaletteProfile profile, List<int> pixels) {
    final seen = <int>{};
    for (final pixel in pixels) {
      seen.add(pixel);
      if (seen.length > 64) break;
    }
    if (seen.isEmpty) return const <int>[0];
    final list = seen.toList(growable: false);
    return list.length > 64 ? list.sublist(0, 64) : list;
  }
}
