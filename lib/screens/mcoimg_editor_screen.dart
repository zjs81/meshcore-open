import 'dart:math' as math;

import 'package:flutter/gestures.dart' show EagerGestureRecognizer;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../helpers/mcoimg/mcoimg_palette.dart';
import '../helpers/mcoimg/mcoimg_types.dart';
import '../helpers/mcoimg/mcoimg_v4_model.dart';
import '../l10n/l10n.dart';
import '../MCOtxt/mcotxt.dart';
import '../models/mcoimg/mcoimg_editor_document.dart';
import '../models/mcoimg/mcoimg_encoding_candidate.dart';
import '../services/mcoimg/mcoimg_optimizer.dart';
import '../services/mcoimg/mcoimg_transport.dart';
import '../theme/mesh_theme.dart';
import '../widgets/mcoimg/mcoimg_canvas.dart';
import '../widgets/mcoimg/mcoimg_editor_geometry.dart';
import '../widgets/mcoimg/mcoimg_editor_size.dart';
import '../widgets/mcoimg/mcoimg_layers_panel.dart';
import '../widgets/mcoimg/mcoimg_optimize_to_fit_dialog.dart';
import '../widgets/mcoimg/mcoimg_palette_picker.dart';
import '../widgets/mcoimg/mcoimg_toolbar.dart';
import '../widgets/mesh_ui.dart';

export '../widgets/mcoimg/mcoimg_toolbar.dart' show McoimgTool;

/// Native raster/vector MCOimg editor. Returns the finished
/// [McoimgEditorDocument] via [Navigator.pop]; the caller turns it into
/// transport candidates and shows the send preview.
class McoimgEditorScreen extends StatefulWidget {
  /// Canvas size of a new pixel drawing.
  static const int pixelPreset = 16;

  /// Canvas size of a new drawing made of shapes and text.
  static const int vectorPreset = 128;

  const McoimgEditorScreen({
    super.key,
    this.initialDocument,
    this.initialWidth = pixelPreset,
    this.initialHeight = pixelPreset,
    this.initialProfile = PaletteProfile.master16,
    this.initialTool = McoimgTool.pencil,
    this.title,
    this.sendContext,
  });

  /// A new 128×128 drawing for shapes and text.
  const McoimgEditorScreen.vector({
    super.key,
    this.initialProfile = PaletteProfile.master16,
    this.title,
    this.sendContext,
  }) : initialDocument = null,
       initialWidth = vectorPreset,
       initialHeight = vectorPreset,
       initialTool = McoimgTool.rect;

  final McoimgEditorDocument? initialDocument;
  final int initialWidth;
  final int initialHeight;
  final PaletteProfile initialProfile;
  final McoimgTool initialTool;
  final String? title;

  /// Transport the live size readout measures against. Without it the
  /// readout shows the encoded body size only.
  final McoimgSendContext? sendContext;

  @override
  State<McoimgEditorScreen> createState() => McoimgEditorScreenState();
}

class McoimgEditorScreenState extends State<McoimgEditorScreen> {
  static const int _historyLimit = 60;
  static const double _wideLayout = 840;

  late McoimgEditorDocument _document;
  late final McoimgEditorDocument _initial;
  final List<McoimgEditorDocument> _undo = [];
  final List<McoimgEditorDocument> _redo = [];

  /// Document at the start of the running gesture; the whole gesture is one
  /// undo step.
  McoimgEditorDocument? _gestureBase;

  late McoimgTool _tool = widget.initialTool;
  late int _stroke;
  int? _fill;
  McoimgStyleTarget _target = McoimgStyleTarget.stroke;
  int _strokeWidth = 1;
  bool _closed = false;

  /// The selected layer: [McoimgEditorRasterLayer] or the selected figure
  /// itself. Tracked by identity, so z-order changes, deletions and
  /// undo/redo never leave it pointing at another layer.
  Object? _selection;

  /// Z-position of the selected layer, or null when nothing (or a layer no
  /// longer in the document) is selected.
  int? get _selected {
    final selection = _selection;
    if (selection == null) return null;
    if (selection is McoimgEditorRasterLayer) return _document.rasterIndex;
    final figures = _document.figures;
    for (var i = 0; i < figures.length; i++) {
      if (identical(figures[i], selection)) {
        return _document.positionOfFigure(i);
      }
    }
    return null;
  }

  /// Selects the layer at z-position [position] of the current document.
  void _selectPosition(int? position) {
    if (position == null) {
      _selection = null;
      return;
    }
    _selection = switch (_document.layerAt(position)) {
      McoimgEditorRasterLayer() => const McoimgEditorRasterLayer(),
      McoimgEditorFigureLayer(:final figureIndex) =>
        _document.figures[figureIndex],
    };
  }

  Offset? _dragStart;
  Offset? _dragCurrent;
  (int, int)? _lastCell;
  MCOImageV4Figure? _moveBase;
  final List<MCOImageV4Point> _pathPoints = [];

  late bool _showGrid;
  final McoimgCanvasController _view = McoimgCanvasController();
  final FocusNode _focus = FocusNode(debugLabel: 'mcoimg-editor');
  late final McoimgLiveSizeController _size = McoimgLiveSizeController(
    sendContext: widget.sendContext,
  )..update(_document);

  McoimgEditorDocument? _viewFor;
  MCOImageV4Document? _viewDocument;

  McoimgEditorDocument get document => _document;

  @override
  void initState() {
    super.initState();
    _document =
        widget.initialDocument ??
        McoimgEditorDocument.blank(
          width: widget.initialWidth,
          height: widget.initialHeight,
          profile: widget.initialProfile,
          backgroundPixel: MCOImagePalette.whiteIndexFor(widget.initialProfile),
        );
    _initial = _document;
    _stroke = MCOImagePalette.blackIndexFor(_document.profile);
    _syncInk(_document.profile);
    _strokeWidth = _defaultStrokeWidth(_document);
    _showGrid = _document.width <= 64 && _document.height <= 64;
  }

  @override
  void didUpdateWidget(covariant McoimgEditorScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    _size.sendContext = widget.sendContext;
  }

  @override
  void dispose() {
    _size.dispose();
    _view.dispose();
    _focus.dispose();
    super.dispose();
  }

  static int _defaultStrokeWidth(McoimgEditorDocument document) =>
      math.max(1, (math.max(document.width, document.height) / 32).round());

  int get _maxScalar => math.max(_document.width, _document.height);

  bool get _dirty => !identical(_document, _initial);

  MCOImageV4Document get _editingView {
    if (!identical(_viewFor, _document)) {
      _viewFor = _document;
      _viewDocument = _document.toV4Document(
        paletteOverride: _document.palette,
      );
    }
    return _viewDocument!;
  }

  // ---- history -----------------------------------------------------------

  void _commit(McoimgEditorDocument next) {
    if (identical(next, _document)) return;
    _undo.add(_document);
    if (_undo.length > _historyLimit) _undo.removeAt(0);
    _redo.clear();
    _setDocument(next);
  }

  void _setDocument(McoimgEditorDocument next) {
    final previous = _document.profile;
    setState(() {
      _document = next;
      if (_selected == null) _selection = null;
      _syncInk(previous);
    });
    _size.update(next);
  }

  /// Keeps the ink colors valid for the document, whatever changed it
  /// (palette change, undo/redo, optimize to fit, a newly reserved
  /// transparent color): colors move to their nearest color in the current
  /// profile, never onto the transparent color.
  void _syncInk(PaletteProfile from) {
    final profile = _document.profile;
    final transparent = _document.transparentColor;
    final values = McoimgEditorDocument.profileValues(profile).toSet();
    int fix(int value) {
      if (from == profile && values.contains(value) && value != transparent) {
        return value;
      }
      return McoimgEditorDocument.nearestValue(
        profile,
        McoimgEditorDocument.colorOf(from, value),
        exclude: transparent,
      );
    }

    _stroke = fix(_stroke);
    if (_fill != null) _fill = fix(_fill!);
  }

  void _beginGesture() => _gestureBase ??= _document;

  void _updateGesture(McoimgEditorDocument next) {
    if (identical(next, _document)) return;
    setState(() => _document = next);
  }

  void _endGesture() {
    final base = _gestureBase;
    _gestureBase = null;
    if (base == null || identical(base, _document)) return;
    _undo.add(base);
    if (_undo.length > _historyLimit) _undo.removeAt(0);
    _redo.clear();
    _setDocument(_document);
  }

  void _cancelGesture() {
    final base = _gestureBase;
    final moved = _moveBase;
    _gestureBase = null;
    _clearDrag();
    if (moved != null) _selection = moved;
    if (base != null) _setDocument(base);
  }

  void undo() {
    if (_undo.isEmpty || _gestureBase != null) return;
    _redo.add(_document);
    _pathPoints.clear();
    _setDocument(_undo.removeLast());
  }

  void redo() {
    if (_redo.isEmpty || _gestureBase != null) return;
    _undo.add(_document);
    _setDocument(_redo.removeLast());
  }

  void _clearDrag() {
    _dragStart = null;
    _dragCurrent = null;
    _lastCell = null;
    _moveBase = null;
  }

  // ---- helpers -----------------------------------------------------------

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  (int, int) _cellOf(Offset position) =>
      (position.dx.floor(), position.dy.floor());

  bool _inCanvas((int, int) cell) =>
      cell.$1 >= 0 &&
      cell.$2 >= 0 &&
      cell.$1 < _document.width &&
      cell.$2 < _document.height;

  MCOImageV4Point _pointOf(Offset position) {
    final (x, y) = _cellOf(position);
    return McoimgEditorGeometry.clampPoint(
      x,
      y,
      width: _document.width,
      height: _document.height,
    );
  }

  double get _hitTolerance => math.max(0.75, 16 / _view.scale);

  /// Top-most visible figure under [position], as a figure index.
  int? _figureAt(Offset position) {
    for (var i = _document.figures.length - 1; i >= 0; i--) {
      final figure = _document.figures[i];
      if (!figure.visible) continue;
      if (McoimgEditorGeometry.hits(
        figure,
        position,
        canvasWidth: _document.width,
        tolerance: _hitTolerance,
      )) {
        return i;
      }
    }
    return null;
  }

  /// Raster-space color shown at [position]: the top-most figure, else the
  /// raster pixel, else the background.
  int? _colorShownAt(Offset position) {
    final doc = _document;
    final cell = _cellOf(position);
    for (var z = doc.figures.length; z >= 0; z--) {
      switch (doc.layerAt(z)) {
        case McoimgEditorRasterLayer():
          if (!doc.rasterVisible || !_inCanvas(cell)) continue;
          final pixel = doc.pixelAt(cell.$1, cell.$2);
          if (pixel != doc.transparentColor) return pixel;
        case McoimgEditorFigureLayer(:final figureIndex):
          final figure = doc.figures[figureIndex];
          if (!figure.visible) continue;
          if (!McoimgEditorGeometry.hits(
            figure,
            position,
            canvasWidth: doc.width,
            tolerance: 0.25,
          )) {
            continue;
          }
          final style = figure.style;
          final onOutline =
              figure is! MCOImageV4AreaFigure &&
                  figure is! MCOImageV4Path &&
                  figure is! MCOImageV4Wave ||
              style.fillColor == null ||
              McoimgEditorGeometry.hits(
                figure.withStyle(style.copyWith(fillColor: null)),
                position,
                canvasWidth: doc.width,
                tolerance: 0.25,
              );
          final index = onOutline && style.strokeColor != null
              ? style.strokeColor
              : style.fillColor ?? style.strokeColor;
          if (index != null && index < doc.palette.length) {
            return doc.palette[index];
          }
      }
    }
    return doc.backgroundColor;
  }

  MCOImageV4Style _currentStyle(McoimgEditorDocument doc) => MCOImageV4Style(
    strokeColor: doc.paletteIndexOf(_stroke),
    fillColor: _fill == null ? null : doc.paletteIndexOf(_fill!),
    strokeWidth: _strokeWidth.clamp(1, _maxScalar),
  );

  /// Adds a figure in the current style; [build] gets that style with
  /// palette indexes that stay valid because the palette only grows.
  void _addFigure(MCOImageV4Figure? Function(MCOImageV4Style style) build) {
    var doc = _document.withPaletteColor(_stroke);
    if (_fill != null) doc = doc.withPaletteColor(_fill!);
    final figure = build(_currentStyle(doc));
    if (figure == null) return;
    final next = doc.addFigure(figure);
    if (next.usedColors.length > mcoimgMaxDocumentColors) {
      _toast(context.l10n.mcoimg_tooManyColors);
      return;
    }
    _commit(next);
  }

  /// Applies [change] to the selected figure, keeping colors within limits.
  void _editSelected(
    MCOImageV4Figure Function(McoimgEditorDocument doc, MCOImageV4Figure f)
    change,
  ) {
    final position = _selected;
    if (position == null) return;
    final layer = _document.layerAt(position);
    if (layer is! McoimgEditorFigureLayer) return;
    var doc = _document.withPaletteColor(_stroke);
    if (_fill != null) doc = doc.withPaletteColor(_fill!);
    final figure = change(doc, doc.figures[layer.figureIndex]);
    final next = doc.replaceFigure(layer.figureIndex, figure);
    if (next.usedColors.length > mcoimgMaxDocumentColors &&
        next.usedColors.length > _document.usedColors.length) {
      _toast(context.l10n.mcoimg_tooManyColors);
      return;
    }
    _selection = figure;
    _commit(next);
  }

  MCOImageV4Figure? get _selectedFigure {
    final position = _selected;
    if (position == null) return null;
    final layer = _document.layerAt(position);
    return layer is McoimgEditorFigureLayer
        ? _document.figures[layer.figureIndex]
        : null;
  }

  void _select(int? position) {
    setState(() => _selectPosition(position));
    final figure = _selectedFigure;
    if (figure == null || figure is MCOImageV4Group) return;
    // Show the selected figure's style so changes apply to it.
    final style = figure.style;
    setState(() {
      final palette = _document.palette;
      if (style.strokeColor != null && style.strokeColor! < palette.length) {
        _stroke = palette[style.strokeColor!];
      }
      _fill = style.fillColor != null && style.fillColor! < palette.length
          ? palette[style.fillColor!]
          : null;
      _strokeWidth = style.strokeWidth;
      if (figure is MCOImageV4Path) _closed = figure.closed;
      if (figure is MCOImageV4Wave) _closed = figure.closed;
    });
  }

  // ---- pointer input -----------------------------------------------------

  void _onStart(Offset position) {
    _focus.requestFocus();
    _dragStart = position;
    _dragCurrent = position;
    final cell = _cellOf(position);
    switch (_tool) {
      case McoimgTool.pencil:
      case McoimgTool.eraser:
        var doc = _document;
        if (_tool == McoimgTool.eraser) {
          final transparent = doc.withTransparency(avoid: [_stroke, ?_fill]);
          if (transparent == null) {
            _toast(context.l10n.mcoimg_noTransparentColor);
            _clearDrag();
            return;
          }
          doc = transparent;
        }
        _beginGesture();
        // Drawing commits to the current pixels; the import source no longer
        // describes the raster.
        _updateGesture(doc.copyWith(source: null));
        if (_stroke == doc.transparentColor ||
            (_fill != null && _fill == doc.transparentColor)) {
          setState(() => _syncInk(doc.profile));
        }
        _paintCells([cell]);
        _lastCell = cell;
      case McoimgTool.select:
        final index = _figureAt(position);
        if (index == null) {
          final onRaster =
              _document.rasterVisible &&
              _inCanvas(cell) &&
              _document.pixelAt(cell.$1, cell.$2) != _document.transparentColor;
          _select(onRaster ? _document.rasterIndex : null);
          _clearDrag();
          return;
        }
        _select(_document.positionOfFigure(index));
        _moveBase = _document.figures[index];
        _beginGesture();
      default:
        setState(() {});
    }
  }

  void _onUpdate(Offset position) {
    if (_dragStart == null) return;
    _dragCurrent = position;
    final cell = _cellOf(position);
    switch (_tool) {
      case McoimgTool.pencil:
      case McoimgTool.eraser:
        final last = _lastCell;
        if (last == null || last == cell) return;
        _paintCells(
          McoimgEditorGeometry.lineCells(
            last.$1,
            last.$2,
            cell.$1,
            cell.$2,
          ).skip(1),
        );
        _lastCell = cell;
      case McoimgTool.select:
        final base = _moveBase;
        final position0 = _selected;
        if (base == null || position0 == null) return;
        final start = _cellOf(_dragStart!);
        final (dx, dy) = McoimgEditorGeometry.clampMove(
          base,
          cell.$1 - start.$1,
          cell.$2 - start.$2,
          width: _document.width,
          height: _document.height,
        );
        final layer = _document.layerAt(position0);
        if (layer is! McoimgEditorFigureLayer) return;
        if (dx == 0 && dy == 0) {
          // Back where it started (or a sub-cell wobble): no change, so no
          // undo step and nothing to discard.
          _selection = base;
          final gestureBase = _gestureBase;
          if (gestureBase != null) _updateGesture(gestureBase);
          return;
        }
        final moved = base.translated(dx, dy);
        _selection = moved;
        _updateGesture(_document.replaceFigure(layer.figureIndex, moved));
      default:
        setState(() {});
    }
  }

  void _onEnd(Offset position) {
    final start = _dragStart;
    if (start == null) return;
    _dragCurrent = position;
    final a = _pointOf(start);
    final b = _pointOf(position);
    final tapped = (position - start).distance * _view.scale < 12;
    final cell = _cellOf(position);
    switch (_tool) {
      case McoimgTool.pencil:
      case McoimgTool.eraser:
      case McoimgTool.select:
        _endGesture();
      case McoimgTool.pan:
        break;
      case McoimgTool.fill:
        if (_inCanvas(cell)) {
          _commit(
            _floodFill(
              _document,
              cell.$1,
              cell.$2,
              _stroke,
            ).copyWith(source: null),
          );
        }
      case McoimgTool.eyedropper:
        final color = _colorShownAt(position);
        if (color != null && color != _document.transparentColor) {
          setState(() {
            if (_target == McoimgStyleTarget.fill) {
              _fill = color;
            } else {
              _stroke = color;
            }
          });
        }
      case McoimgTool.dot:
        _addFigure((style) => MCOImageV4Dot(point: b, style: style));
      case McoimgTool.line:
        if (a != b) {
          _addFigure((style) => MCOImageV4Line(start: a, end: b, style: style));
        }
      case McoimgTool.rect:
        _addFigure((style) => McoimgEditorGeometry.rectFromBox(a, b, style));
      case McoimgTool.ellipse:
        _addFigure((style) => McoimgEditorGeometry.ellipseFromBox(a, b, style));
      case McoimgTool.wave:
        if (a != b) {
          _addFigure(
            (style) => MCOImageV4Wave(
              start: a,
              end: b,
              depth: McoimgEditorGeometry.defaultWaveDepth(
                a,
                b,
              ).clamp(1, _maxScalar),
              closed: _closed,
              style: style,
            ),
          );
        }
      case McoimgTool.path:
        if (tapped && (_pathPoints.isEmpty || _pathPoints.last != b)) {
          setState(() => _pathPoints.add(b));
        }
      case McoimgTool.text:
        if (!tapped) break;
        final index = _figureAt(position);
        if (index != null && _document.figures[index] is MCOImageV4Text) {
          _select(_document.positionOfFigure(index));
          _editText();
        } else {
          _addText(b);
        }
    }
    setState(_clearDrag);
  }

  void _onCancel() {
    if (_gestureBase != null) {
      _cancelGesture();
    } else {
      setState(_clearDrag);
    }
  }

  void _paintCells(Iterable<(int, int)> cells) {
    final doc = _document;
    final value = _tool == McoimgTool.eraser ? doc.transparentColor! : _stroke;
    List<int>? pixels;
    for (final (x, y) in cells) {
      if (!_inCanvas((x, y))) continue;
      final index = y * doc.width + x;
      if (doc.rasterPixels[index] == value) continue;
      pixels ??= List<int>.of(doc.rasterPixels);
      pixels[index] = value;
    }
    if (pixels != null) _updateGesture(doc.copyWith(rasterPixels: pixels));
  }

  static McoimgEditorDocument _floodFill(
    McoimgEditorDocument doc,
    int x,
    int y,
    int replacement,
  ) {
    final target = doc.pixelAt(x, y);
    if (target == replacement) return doc;
    final pixels = List<int>.of(doc.rasterPixels);
    final stack = <int>[y * doc.width + x];
    while (stack.isNotEmpty) {
      final index = stack.removeLast();
      if (pixels[index] != target) continue;
      pixels[index] = replacement;
      final px = index % doc.width;
      final py = index ~/ doc.width;
      if (px > 0) stack.add(index - 1);
      if (px < doc.width - 1) stack.add(index + 1);
      if (py > 0) stack.add(index - doc.width);
      if (py < doc.height - 1) stack.add(index + doc.width);
    }
    return doc.copyWith(rasterPixels: pixels);
  }

  void finishPath() {
    final points = List<MCOImageV4Point>.of(_pathPoints);
    setState(_pathPoints.clear);
    if (points.length < (_closed ? 3 : 2)) return;
    _addFigure(
      (style) => MCOImageV4Path(points: points, closed: _closed, style: style),
    );
  }

  // ---- previews ----------------------------------------------------------

  /// Palette the preview figures index into: the document's plus the
  /// current colors.
  List<int> get _previewPalette {
    var doc = _document.withPaletteColor(_stroke);
    if (_fill != null) doc = doc.withPaletteColor(_fill!);
    return doc.palette;
  }

  List<MCOImageV4Figure> _previewFigures() {
    final palette = _previewPalette;
    final style = MCOImageV4Style(
      strokeColor: palette.indexOf(_stroke),
      fillColor: _fill == null ? null : palette.indexOf(_fill!),
      strokeWidth: _strokeWidth.clamp(1, _maxScalar),
    );
    if (_tool == McoimgTool.path && _pathPoints.length >= 2) {
      return [
        MCOImageV4Path(points: _pathPoints, closed: _closed, style: style),
      ];
    }
    final start = _dragStart;
    final current = _dragCurrent;
    if (start == null || current == null) return const [];
    final a = _pointOf(start);
    final b = _pointOf(current);
    final figure = switch (_tool) {
      McoimgTool.line when a != b => MCOImageV4Line(
        start: a,
        end: b,
        style: style,
      ),
      McoimgTool.rect => McoimgEditorGeometry.rectFromBox(a, b, style),
      McoimgTool.ellipse => McoimgEditorGeometry.ellipseFromBox(a, b, style),
      McoimgTool.wave when a != b => MCOImageV4Wave(
        start: a,
        end: b,
        depth: McoimgEditorGeometry.defaultWaveDepth(a, b),
        closed: _closed,
        style: style,
      ),
      _ => null,
    };
    return figure == null ? const [] : [figure];
  }

  Rect? _selectionBounds() {
    final position = _selected;
    if (position == null) return null;
    final layer = _document.layerAt(position);
    return switch (layer) {
      McoimgEditorRasterLayer() => Rect.fromLTWH(
        0,
        0,
        _document.width.toDouble(),
        _document.height.toDouble(),
      ),
      McoimgEditorFigureLayer(:final figureIndex) =>
        McoimgEditorGeometry.bounds(
          _document.figures[figureIndex],
          canvasWidth: _document.width,
        ),
    };
  }

  // ---- layer operations --------------------------------------------------

  void _toggleVisible(int position) {
    final layer = _document.layerAt(position);
    switch (layer) {
      case McoimgEditorRasterLayer():
        _commit(_document.copyWith(rasterVisible: !_document.rasterVisible));
      case McoimgEditorFigureLayer(:final figureIndex):
        final figure = _document.figures[figureIndex];
        final toggled = figure.withVisibility(!figure.visible);
        if (identical(_selection, figure)) _selection = toggled;
        _commit(_document.replaceFigure(figureIndex, toggled));
    }
  }

  void _moveLayer(int from, int to) => _commit(_document.moveLayer(from, to));

  void _deleteLayer(int position) {
    final layer = _document.layerAt(position);
    if (layer is! McoimgEditorFigureLayer) return;
    _commit(_document.removeFigure(layer.figureIndex));
  }

  void deleteSelection() {
    final position = _selected;
    if (position != null) _deleteLayer(position);
  }

  // ---- style -------------------------------------------------------------

  bool get _editingSelection =>
      _tool == McoimgTool.select && _selectedFigure != null;

  void _pickColor(int? value) {
    setState(() {
      if (_target == McoimgStyleTarget.fill) {
        _fill = value;
      } else if (value != null) {
        _stroke = value;
      }
    });
    if (_editingSelection) {
      _editSelected(
        (doc, figure) => figure.withStyle(
          _target == McoimgStyleTarget.fill
              ? figure.style.copyWith(
                  fillColor: value == null ? null : doc.paletteIndexOf(value),
                )
              : figure.style.copyWith(strokeColor: doc.paletteIndexOf(_stroke)),
        ),
      );
    }
  }

  void _setStrokeWidth(int value) {
    setState(() => _strokeWidth = value.clamp(1, _maxScalar));
    if (_editingSelection) {
      _editSelected(
        (doc, figure) =>
            figure.withStyle(figure.style.copyWith(strokeWidth: _strokeWidth)),
      );
    }
  }

  void _setClosed(bool closed) {
    setState(() => _closed = closed);
    final figure = _selectedFigure;
    if (_tool != McoimgTool.select) return;
    if (figure is MCOImageV4Path) {
      if (closed && figure.points.length < 3) return;
      _editSelected(
        (doc, f) => MCOImageV4Path(
          points: figure.points,
          closed: closed,
          style: f.style,
          visible: f.visible,
        ),
      );
    } else if (figure is MCOImageV4Wave) {
      _editSelected(
        (doc, f) => MCOImageV4Wave(
          start: figure.start,
          end: figure.end,
          depth: figure.depth,
          closed: closed,
          style: f.style,
          visible: f.visible,
        ),
      );
    }
  }

  void _changeWaveDepth(int Function(int depth) change) {
    final figure = _selectedFigure;
    if (figure is! MCOImageV4Wave) return;
    var depth = change(figure.depth);
    if (depth == 0) depth = figure.depth.sign;
    depth = depth.clamp(-_maxScalar, _maxScalar);
    _editSelected(
      (doc, f) => MCOImageV4Wave(
        start: figure.start,
        end: figure.end,
        depth: depth,
        closed: figure.closed,
        style: f.style,
        visible: f.visible,
      ),
    );
  }

  Future<void> _customColor() async {
    final current = _target == McoimgStyleTarget.fill && _fill != null
        ? _fill!
        : _stroke;
    final value = await showMcoimgCustomColor(
      context,
      profile: _document.profile,
      initial: McoimgEditorDocument.colorOf(_document.profile, current),
      exclude: _document.transparentColor,
    );
    if (value != null && mounted) _pickColor(value);
  }

  // ---- text --------------------------------------------------------------

  Future<void> _addText(MCOImageV4Point origin) async {
    final result = await showMcoimgTextSheet(
      context,
      canvasWidth: _document.width,
      maxFontSize: _maxScalar,
      initial: MCOImageV4Text(
        origin: origin,
        fontSize: MCOImageV4Text.defaultFontSizeFor(_document.width),
        align: MCOImageV4TextAlign.left,
        text: '',
        style: const MCOImageV4Style(),
      ),
    );
    if (result == null || !mounted) return;
    _addFigure((style) => result.withStyle(style));
  }

  Future<void> _editText() async {
    final figure = _selectedFigure;
    if (figure is! MCOImageV4Text) return;
    final result = await showMcoimgTextSheet(
      context,
      canvasWidth: _document.width,
      maxFontSize: _maxScalar,
      initial: figure,
    );
    if (result == null || !mounted) return;
    _editSelected((doc, f) => result.withStyle(f.style));
  }

  // ---- document-wide actions --------------------------------------------

  McoimgEditorDocument _requantise(McoimgEditorDocument doc) {
    final source = doc.source;
    if (source == null) return doc;
    final raster = const McoimgOptimizer().rasterize(
      source.image,
      McoimgImportSettings(
        width: doc.width,
        height: doc.height,
        profile: doc.profile,
        dither: source.dither,
        alphaThreshold: source.alphaThreshold,
        compositeColor: source.compositeColor,
        resample: source.smoothScaling
            ? McoimgResampleMode.photo
            : McoimgResampleMode.pixelArt,
      ),
    );
    // The new raster's transparency replaces the old: a reserved color that
    // no longer stands for any see-through pixel must not stay reserved, or
    // opaque pixels painted with it would vanish.
    return doc.copyWith(
      rasterPixels: raster.rasterPixels,
      transparentColor: raster.transparentColor,
      backgroundColor: raster.backgroundColor ?? doc.backgroundColor,
    );
  }

  Future<void> _optimizeToFit() async {
    final sendContext = widget.sendContext;
    if (sendContext == null) return;
    final result = await showMcoimgOptimizeToFitDialog(
      context: context,
      document: _document,
      target: McoimgBudgetTarget.fromSendContext(sendContext),
    );
    if (result == null || !mounted) return;
    final dropped = _document.droppedTransparency(result);
    _commit(result);
    if (dropped) _toast(context.l10n.mcoimg_transparencyDropped);
    setState(() {
      _selection = null;
      _pathPoints.clear();
      _strokeWidth = _strokeWidth.clamp(1, _maxScalar);
    });
  }

  Future<void> _pickCanvasSize() async {
    final size = await showMcoimgCanvasSizeSheet(
      context,
      width: _document.width,
      height: _document.height,
    );
    if (size == null || !mounted) return;
    _commit(_document.resized(size.$1, size.$2, requantise: _requantise));
    setState(() {
      _strokeWidth = _strokeWidth.clamp(1, _maxScalar);
      _showGrid = _document.width <= 64 && _document.height <= 64;
      _selection = null;
      _pathPoints.clear();
    });
    _view.fitToView();
  }

  Future<void> _pickProfile() async {
    final choice = await showMcoimgPalettePicker(
      context,
      current: _document.profile,
    );
    if (choice == null || choice == _document.profile || !mounted) return;
    final next = _document.remapToProfile(choice, requantise: _requantise);
    final dropped = _document.droppedTransparency(next);
    // Ink colors follow in _setDocument.
    _commit(next);
    if (dropped) _toast(context.l10n.mcoimg_transparencyDropped);
  }

  Future<void> _confirmClear() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.mcoimg_clearTitle),
        content: Text(l10n.mcoimg_clearMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.common_cancel),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.common_clear),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final profile = _document.profile;
    _commit(
      McoimgEditorDocument.blank(
        width: _document.width,
        height: _document.height,
        profile: profile,
        backgroundPixel: MCOImagePalette.whiteIndexFor(profile),
      ).copyWith(palette: _document.palette),
    );
    setState(() {
      _selection = null;
      _pathPoints.clear();
    });
  }

  Future<void> _confirmLeave() async {
    final l10n = context.l10n;
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.mcoimg_discardTitle),
        content: Text(l10n.mcoimg_discardMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.common_cancel),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.mcoimg_discard),
          ),
        ],
      ),
    );
    if (leave == true && mounted) Navigator.of(context).pop();
  }

  void _setTool(McoimgTool tool) {
    if (_tool == McoimgTool.path && tool != McoimgTool.path) finishPath();
    setState(() {
      _tool = tool;
      if (tool != McoimgTool.select) _selection = null;
    });
  }

  Future<void> _showLayersSheet() {
    return showMeshSheet<void>(
      context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) {
          void run(VoidCallback action) {
            action();
            setSheetState(() {});
          }

          return ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.7,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BottomSheetHeader(title: sheetContext.l10n.mcoimg_layers),
                Flexible(child: _layersPanel(run, shrinkWrap: true)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _layersPanel(
    void Function(VoidCallback action) run, {
    bool shrinkWrap = false,
  }) {
    return McoimgLayersPanel(
      document: _document,
      selectedPosition: _selected,
      shrinkWrap: shrinkWrap,
      onSelect: (position) => run(() {
        if (_tool != McoimgTool.select) _setTool(McoimgTool.select);
        _select(position);
      }),
      onToggleVisible: (position) => run(() => _toggleVisible(position)),
      onMove: (from, to) => run(() => _moveLayer(from, to)),
      onDelete: (position) => run(() => _deleteLayer(position)),
    );
  }

  // ---- build -------------------------------------------------------------

  Map<ShortcutActivator, VoidCallback> get _shortcuts {
    final map = <ShortcutActivator, VoidCallback>{
      const SingleActivator(LogicalKeyboardKey.keyZ, control: true): undo,
      const SingleActivator(LogicalKeyboardKey.keyZ, meta: true): undo,
      const SingleActivator(
        LogicalKeyboardKey.keyZ,
        control: true,
        shift: true,
      ): redo,
      const SingleActivator(LogicalKeyboardKey.keyZ, meta: true, shift: true):
          redo,
      const SingleActivator(LogicalKeyboardKey.keyY, control: true): redo,
      const SingleActivator(LogicalKeyboardKey.delete): deleteSelection,
      const SingleActivator(LogicalKeyboardKey.backspace): deleteSelection,
      const SingleActivator(LogicalKeyboardKey.enter): finishPath,
      const SingleActivator(LogicalKeyboardKey.escape): () => setState(() {
        _pathPoints.clear();
        _selection = null;
      }),
      const SingleActivator(LogicalKeyboardKey.digit0): _view.fitToView,
      const SingleActivator(LogicalKeyboardKey.equal): () => _view.zoomBy(1.5),
      const SingleActivator(LogicalKeyboardKey.minus): () =>
          _view.zoomBy(1 / 1.5),
    };
    for (final tool in McoimgTool.values) {
      map[SingleActivator(tool.hotkey)] = () => _setTool(tool);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmLeave();
      },
      child: CallbackShortcuts(
        bindings: _shortcuts,
        child: Focus(
          focusNode: _focus,
          autofocus: true,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= _wideLayout;
              return Scaffold(
                appBar: AppBar(
                  title: Text(widget.title ?? l10n.mcoimg_editorTitle),
                  centerTitle: true,
                  actions: [
                    IconButton(
                      tooltip: l10n.common_undo,
                      onPressed: _undo.isEmpty ? null : undo,
                      icon: const Icon(Icons.undo),
                    ),
                    IconButton(
                      tooltip: l10n.mcoimg_redo,
                      onPressed: _redo.isEmpty ? null : redo,
                      icon: const Icon(Icons.redo),
                    ),
                    if (!wide)
                      IconButton(
                        tooltip: l10n.mcoimg_layers,
                        onPressed: _showLayersSheet,
                        icon: const Icon(Icons.layers_outlined),
                      ),
                    _menu(context),
                  ],
                ),
                body: wide
                    ? Row(
                        children: [
                          Expanded(child: _editorColumn(context)),
                          const VerticalDivider(width: 1),
                          SizedBox(
                            width: 340,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    12,
                                    16,
                                    4,
                                  ),
                                  child: Text(
                                    l10n.mcoimg_layers,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ),
                                Expanded(child: _layersPanel((a) => a())),
                              ],
                            ),
                          ),
                        ],
                      )
                    : _editorColumn(context),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _menu(BuildContext context) {
    final l10n = context.l10n;
    return PopupMenuButton<String>(
      tooltip: l10n.mcoimg_moreOptions,
      onSelected: (value) {
        switch (value) {
          case 'size':
            _pickCanvasSize();
          case 'profile':
            _pickProfile();
          case 'grid':
            setState(() => _showGrid = !_showGrid);
          case 'fit':
            _view.fitToView();
          case 'clear':
            _confirmClear();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'size',
          child: MeshMenuItemRow(
            icon: Icons.aspect_ratio,
            label: l10n.mcoimg_canvasSize,
          ),
        ),
        PopupMenuItem(
          value: 'profile',
          child: MeshMenuItemRow(
            icon: Icons.palette_outlined,
            label: l10n.mcoimg_palette,
          ),
        ),
        CheckedPopupMenuItem(
          value: 'grid',
          checked: _showGrid,
          child: Text(l10n.mcoimg_pixelGrid),
        ),
        PopupMenuItem(
          value: 'fit',
          child: MeshMenuItemRow(
            icon: Icons.fit_screen,
            label: l10n.mcoimg_fitToView,
          ),
        ),
        PopupMenuItem(
          value: 'clear',
          child: MeshMenuItemRow(
            icon: Icons.delete_sweep_outlined,
            label: l10n.common_clear,
            color: Theme.of(context).colorScheme.error,
          ),
        ),
      ],
    );
  }

  Widget _editorColumn(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final selectedFigure = _selectedFigure;
    final showClosed =
        _tool == McoimgTool.path ||
        _tool == McoimgTool.wave ||
        selectedFigure is MCOImageV4Path ||
        selectedFigure is MCOImageV4Wave;
    final controls = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SizeReadout(
          controller: _size,
          onOptimize: widget.sendContext == null ? null : _optimizeToFit,
        ),
        if (_selected != null) _selectionBar(context),
        McoimgToolBar(tool: _tool, onTool: _setTool),
        McoimgStyleBar(
          profile: _document.profile,
          stroke: _stroke,
          fill: _fill,
          strokeWidth: _strokeWidth,
          maxStrokeWidth: _maxScalar,
          closed: _closed,
          showClosed: showClosed,
          target: _target,
          onTarget: (target) => setState(() => _target = target),
          onStrokeWidth: _setStrokeWidth,
          onClosed: _setClosed,
          onCustomColor: _customColor,
          finishPath: _tool == McoimgTool.path && _pathPoints.length >= 2
              ? finishPath
              : null,
        ),
        McoimgSwatchRow(
          profile: _document.profile,
          selected: _target == McoimgStyleTarget.fill ? _fill : _stroke,
          exclude: _document.transparentColor,
          allowNone: _target == McoimgStyleTarget.fill,
          onPick: _pickColor,
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: FilledButton.icon(
              onPressed: () => Navigator.of(context).pop(_document),
              icon: const Icon(Icons.send),
              label: Text(l10n.mcoimg_previewAndSend),
            ),
          ),
        ),
      ],
    );
    // The canvas keeps at least 40% of the height; the controls scroll when
    // they need more (landscape phones, large text).
    return LayoutBuilder(
      builder: (context, constraints) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ColoredBox(
              color: scheme.surfaceContainer,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      // A stroke from the left edge must not start the iOS
                      // swipe back, which would discard it.
                      child: RawGestureDetector(
                        gestures: {
                          EagerGestureRecognizer:
                              GestureRecognizerFactoryWithHandlers<
                                EagerGestureRecognizer
                              >(EagerGestureRecognizer.new, (_) {}),
                        },
                        child: McoimgCanvas(
                          key: const ValueKey('mcoimg-canvas'),
                          document: _editingView,
                          controller: _view,
                          semanticLabel: l10n.mcoimg_canvasLabel(
                            _document.width,
                            _document.height,
                          ),
                          preview: _previewFigures(),
                          previewPalette: _previewPalette,
                          guidePoints: _tool == McoimgTool.path
                              ? List.of(_pathPoints)
                              : const [],
                          selection: _selectionBounds(),
                          showGrid: _showGrid,
                          panOnly: _tool == McoimgTool.pan,
                          onStart: _onStart,
                          onUpdate: _onUpdate,
                          onEnd: _onEnd,
                          onCancel: _onCancel,
                        ),
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    end: 8,
                    top: 8,
                    child: _ZoomControls(
                      controller: _view,
                      // A short canvas gets the buttons in a row.
                      horizontal: constraints.maxHeight * 0.4 < 180,
                    ),
                  ),
                ],
              ),
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: constraints.maxHeight * 0.6),
            child: SingleChildScrollView(child: controls),
          ),
        ],
      ),
    );
  }

  Widget _selectionBar(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final position = _selected!;
    final layer = _document.layerAt(position);
    final figure = _selectedFigure;
    final visible = switch (layer) {
      McoimgEditorRasterLayer() => _document.rasterVisible,
      McoimgEditorFigureLayer() => figure!.visible,
    };
    final count = _document.figures.length + 1;
    return Material(
      color: scheme.surfaceContainerLow,
      child: SizedBox(
        height: 56,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  mcoimgLayerLabel(context, _document, layer).$2,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            if (figure is MCOImageV4Text)
              IconButton(
                tooltip: l10n.mcoimg_editText,
                onPressed: _editText,
                icon: const Icon(Icons.edit_note),
              ),
            if (figure is MCOImageV4Wave) ...[
              IconButton(
                tooltip: l10n.mcoimg_shallowerCurve,
                onPressed: () => _changeWaveDepth(
                  (d) => d - d.sign * math.max(1, d.abs() ~/ 4),
                ),
                icon: const Icon(Icons.expand_less),
              ),
              IconButton(
                tooltip: l10n.mcoimg_deeperCurve,
                onPressed: () => _changeWaveDepth(
                  (d) => d + d.sign * math.max(1, d.abs() ~/ 4),
                ),
                icon: const Icon(Icons.expand_more),
              ),
              IconButton(
                tooltip: l10n.mcoimg_flipCurve,
                onPressed: () => _changeWaveDepth((d) => -d),
                icon: const Icon(Icons.swap_vert),
              ),
            ],
            IconButton(
              tooltip: visible ? l10n.mcoimg_hideLayer : l10n.mcoimg_showLayer,
              onPressed: () => _toggleVisible(position),
              icon: Icon(visible ? Icons.visibility : Icons.visibility_off),
            ),
            IconButton(
              tooltip: l10n.mcoimg_bringForward,
              onPressed: position < count - 1
                  ? () => _moveLayer(position, position + 1)
                  : null,
              icon: const Icon(Icons.flip_to_front),
            ),
            IconButton(
              tooltip: l10n.mcoimg_sendBackward,
              onPressed: position > 0
                  ? () => _moveLayer(position, position - 1)
                  : null,
              icon: const Icon(Icons.flip_to_back),
            ),
            if (figure != null)
              IconButton(
                tooltip: l10n.common_delete,
                onPressed: deleteSelection,
                icon: Icon(Icons.delete_outline, color: scheme.error),
              ),
          ],
        ),
      ),
    );
  }
}

class _ZoomControls extends StatelessWidget {
  const _ZoomControls({required this.controller, this.horizontal = false});

  final McoimgCanvasController controller;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MeshRadii.md),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Flex(
        direction: horizontal ? Axis.horizontal : Axis.vertical,
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: l10n.mcoimg_zoomIn,
            onPressed: () => controller.zoomBy(1.5),
            icon: const Icon(Icons.zoom_in),
          ),
          IconButton(
            tooltip: l10n.mcoimg_zoomOut,
            onPressed: () => controller.zoomBy(1 / 1.5),
            icon: const Icon(Icons.zoom_out),
          ),
          IconButton(
            tooltip: l10n.mcoimg_fitToView,
            onPressed: controller.fitToView,
            icon: const Icon(Icons.fit_screen),
          ),
        ],
      ),
    );
  }
}

class _SizeReadout extends StatelessWidget {
  const _SizeReadout({required this.controller, required this.onOptimize});

  final McoimgLiveSizeController controller;

  /// Offered while the drawing does not fit.
  final VoidCallback? onOptimize;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final result = controller.result;
        final IconData icon;
        final Color color;
        final String text;
        if (controller.pending) {
          icon = Icons.hourglass_empty;
          color = scheme.onSurfaceVariant;
          text = l10n.mcoimg_sizePending;
        } else if (result == null) {
          icon = Icons.error_outline;
          color = scheme.error;
          text = l10n.mcoimg_encodeFailed;
        } else {
          final version = result.version == McoimgVersion.v3 ? 'v3' : 'v4';
          icon = result.fits ? Icons.check_circle_outline : Icons.error_outline;
          color = result.fits ? scheme.primary : scheme.error;
          final budget = result.budget;
          text = budget == null
              ? l10n.mcoimg_sizeBody(version, result.bytes)
              : result.fits
              ? l10n.mcoimg_sizeFits(version, result.bytes, budget)
              : l10n.mcoimg_sizeOver(
                  version,
                  result.bytes,
                  budget,
                  result.over,
                );
        }
        return Semantics(
          liveRegion: true,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    text,
                    key: const ValueKey('mcoimg-size-readout'),
                    style: MeshTheme.mono(
                      fontSize: 13,
                      color:
                          result != null && !result.fits && !controller.pending
                          ? scheme.error
                          : scheme.onSurface,
                    ),
                  ),
                ),
                if (onOptimize != null &&
                    !controller.pending &&
                    result != null &&
                    !result.fits)
                  TextButton(
                    onPressed: onOptimize,
                    child: Text(l10n.mcoimg_optimizeToFit),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Add or edit a text figure: the text (checked with the MCOtxt encoder as
/// it is typed), size, alignment and box width. Returns the figure with
/// [initial]'s style.
Future<MCOImageV4Text?> showMcoimgTextSheet(
  BuildContext context, {
  required MCOImageV4Text initial,
  required int canvasWidth,
  required int maxFontSize,
}) {
  return showMeshSheet<MCOImageV4Text>(
    context,
    builder: (context) => _TextSheet(
      initial: initial,
      canvasWidth: canvasWidth,
      maxFontSize: maxFontSize,
    ),
  );
}

/// Whether MCOtxt can encode [text].
bool mcoimgTextEncodable(String text) {
  try {
    MCOtxtCodec.encode(
      text,
      options: const MCOtxtEncodeOptions(collectStats: false),
    );
    return true;
  } on MCOtxtCodecException {
    return false;
  } on Object {
    return false;
  }
}

class _TextSheet extends StatefulWidget {
  const _TextSheet({
    required this.initial,
    required this.canvasWidth,
    required this.maxFontSize,
  });

  final MCOImageV4Text initial;
  final int canvasWidth;
  final int maxFontSize;

  @override
  State<_TextSheet> createState() => _TextSheetState();
}

class _TextSheetState extends State<_TextSheet> {
  late final TextEditingController _text = TextEditingController(
    text: widget.initial.text,
  );
  late int _fontSize = widget.initial.fontSize.clamp(
    1,
    math.max(1, widget.maxFontSize),
  );
  late MCOImageV4TextAlign _align = widget.initial.align;
  late int? _width = widget.initial.width;
  late bool _valid = _check(widget.initial.text);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  bool _check(String value) => value.isEmpty || mcoimgTextEncodable(value);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final canSave = _valid && _text.text.trim().isNotEmpty;
    final defaultWidth = MCOImageV4Text.defaultWidthFor(
      canvasWidth: widget.canvasWidth,
      originX: widget.initial.origin.x,
    );
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BottomSheetHeader(title: l10n.mcoimg_textSheetTitle),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  key: const ValueKey('mcoimg-text-field'),
                  controller: _text,
                  autofocus: true,
                  minLines: 1,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: l10n.mcoimg_textHint,
                    errorText: _valid ? null : l10n.mcoimg_textUnsupported,
                  ),
                  onChanged: (value) => setState(() => _valid = _check(value)),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.mcoimg_fontSize(_fontSize),
                  style: theme.textTheme.bodyLarge,
                ),
                // The codec takes sizes 1 to the longer canvas side; a
                // one-pixel canvas has only size 1, so no slider.
                if (widget.maxFontSize > 1)
                  Slider(
                    value: _fontSize.toDouble(),
                    min: 1,
                    max: widget.maxFontSize.toDouble(),
                    divisions: widget.maxFontSize - 1,
                    label: '$_fontSize',
                    onChanged: (v) => setState(() => _fontSize = v.round()),
                  ),
                SegmentedButton<MCOImageV4TextAlign>(
                  segments: [
                    ButtonSegment(
                      value: MCOImageV4TextAlign.left,
                      icon: const Icon(Icons.format_align_left),
                      label: Text(l10n.mcoimg_alignLeft),
                    ),
                    ButtonSegment(
                      value: MCOImageV4TextAlign.center,
                      icon: const Icon(Icons.format_align_center),
                      label: Text(l10n.mcoimg_alignCenter),
                    ),
                    ButtonSegment(
                      value: MCOImageV4TextAlign.right,
                      icon: const Icon(Icons.format_align_right),
                      label: Text(l10n.mcoimg_alignRight),
                    ),
                  ],
                  selected: {_align},
                  onSelectionChanged: (value) =>
                      setState(() => _align = value.first),
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.mcoimg_textBoxFullWidth),
                  value: _width == null,
                  onChanged: (full) =>
                      setState(() => _width = full ? null : defaultWidth),
                ),
                if (_width != null) ...[
                  Text(
                    l10n.mcoimg_textBoxWidth(_width!),
                    style: theme.textTheme.bodyLarge,
                  ),
                  if (widget.canvasWidth > 1)
                    Slider(
                      value: _width!.toDouble().clamp(
                        1,
                        widget.canvasWidth.toDouble(),
                      ),
                      min: 1,
                      max: widget.canvasWidth.toDouble(),
                      divisions: widget.canvasWidth - 1,
                      label: '$_width',
                      onChanged: (v) => setState(() => _width = v.round()),
                    ),
                ],
                const SizedBox(height: 8),
                FilledButton(
                  key: const ValueKey('mcoimg-text-save'),
                  onPressed: canSave
                      ? () => Navigator.of(context).pop(
                          widget.initial.copyWith(
                            text: _text.text,
                            fontSize: _fontSize.clamp(
                              1,
                              math.max(1, widget.maxFontSize),
                            ),
                            align: _align,
                            width: _width?.clamp(
                              1,
                              math.max(1, widget.canvasWidth),
                            ),
                          ),
                        )
                      : null,
                  child: Text(
                    widget.initial.text.isEmpty
                        ? l10n.common_add
                        : l10n.common_save,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Canvas size presets and a custom width × height (1–256). Returns the
/// chosen size.
Future<(int, int)?> showMcoimgCanvasSizeSheet(
  BuildContext context, {
  required int width,
  required int height,
}) {
  return showMeshSheet<(int, int)>(
    context,
    builder: (context) => _CanvasSizeSheet(width: width, height: height),
  );
}

class _CanvasSizeSheet extends StatefulWidget {
  const _CanvasSizeSheet({required this.width, required this.height});

  final int width;
  final int height;

  @override
  State<_CanvasSizeSheet> createState() => _CanvasSizeSheetState();
}

class _CanvasSizeSheetState extends State<_CanvasSizeSheet> {
  late final TextEditingController _w = TextEditingController(
    text: '${widget.width}',
  );
  late final TextEditingController _h = TextEditingController(
    text: '${widget.height}',
  );

  @override
  void dispose() {
    _w.dispose();
    _h.dispose();
    super.dispose();
  }

  int? _parse(TextEditingController c) {
    final value = int.tryParse(c.text.trim());
    return value != null && value >= 1 && value <= 256 ? value : null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    Widget presets(String title, List<int> sizes) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Text(title, style: theme.textTheme.titleSmall),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final size in sizes)
              ChoiceChip(
                selected: widget.width == size && widget.height == size,
                label: Text(l10n.mcoimg_dimensions(size, size)),
                onSelected: (_) => Navigator.of(context).pop((size, size)),
              ),
          ],
        ),
      ],
    );
    final w = _parse(_w);
    final h = _parse(_h);
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BottomSheetHeader(title: l10n.mcoimg_canvasSize),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                presets(l10n.mcoimg_pixelPresets, const [
                  8,
                  16,
                  24,
                  32,
                  48,
                  64,
                ]),
                presets(l10n.mcoimg_vectorPresets, const [128, 256]),
                Padding(
                  padding: const EdgeInsets.only(top: 16, bottom: 4),
                  child: Text(
                    l10n.mcoimg_customSize,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: 120,
                      child: TextField(
                        key: const ValueKey('mcoimg-size-width'),
                        controller: _w,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          labelText: l10n.mcoimg_width,
                          helperText: l10n.mcoimg_sizeRange,
                          errorText: w == null ? l10n.mcoimg_sizeRange : null,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    SizedBox(
                      width: 120,
                      child: TextField(
                        key: const ValueKey('mcoimg-size-height'),
                        controller: _h,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          labelText: l10n.mcoimg_height,
                          helperText: l10n.mcoimg_sizeRange,
                          errorText: h == null ? l10n.mcoimg_sizeRange : null,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    FilledButton(
                      key: const ValueKey('mcoimg-size-apply'),
                      onPressed: w != null && h != null
                          ? () => Navigator.of(context).pop((w, h))
                          : null,
                      child: Text(l10n.mcoimg_apply),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
