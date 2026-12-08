import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../helpers/mcoimg/mcoimg_v4_model.dart';
import 'mcoimg_editor_geometry.dart';
import 'mcoimg_renderer.dart';

/// Zoom and pan of the editor canvas. Zoom 1 fits the canvas in the view.
class McoimgCanvasController extends ChangeNotifier {
  static const double minZoom = 1;
  static const double maxZoom = 32;

  double _zoom = 1;
  Offset _pan = Offset.zero;

  /// Screen pixels per canvas cell at the last layout.
  double scale = 1;

  double get zoom => _zoom;
  Offset get pan => _pan;

  void fitToView() {
    _zoom = 1;
    _pan = Offset.zero;
    notifyListeners();
  }

  /// Zooms by [factor] keeping [focus] (relative to the view centre) still.
  void zoomBy(double factor, {Offset focus = Offset.zero}) {
    final next = (_zoom * factor).clamp(minZoom, maxZoom);
    if (next == _zoom) return;
    final applied = next / _zoom;
    _pan = focus - (focus - _pan) * applied;
    _zoom = next;
    if (_zoom == minZoom) _pan = Offset.zero;
    notifyListeners();
  }

  void panBy(Offset delta) {
    if (_zoom == minZoom) return;
    _pan += delta;
    notifyListeners();
  }

  void set(double zoom, Offset pan) {
    _zoom = zoom.clamp(minZoom, maxZoom);
    _pan = _zoom == minZoom ? Offset.zero : pan;
    notifyListeners();
  }
}

/// One drawing gesture in logical canvas units (cells).
typedef McoimgCanvasPointer = void Function(Offset position);

/// Drawing surface: shows a v4 view of the document, the preview of the
/// figure being drawn and the selection, and turns pointer input into canvas
/// positions. One finger or the primary mouse button draws; two fingers,
/// a trackpad pinch or two-finger swipe, Ctrl/⌘ + scroll, the middle or right
/// mouse button, or [panOnly] zoom and pan. Plain scrolling pans.
class McoimgCanvas extends StatefulWidget {
  const McoimgCanvas({
    super.key,
    required this.document,
    required this.controller,
    required this.semanticLabel,
    this.preview = const <MCOImageV4Figure>[],
    this.previewPalette,
    this.guidePoints = const <MCOImageV4Point>[],
    this.selection,
    this.showGrid = false,
    this.panOnly = false,
    this.onStart,
    this.onUpdate,
    this.onEnd,
    this.onCancel,
  });

  /// Document to show, with figure styles indexing its palette.
  final MCOImageV4Document document;
  final McoimgCanvasController controller;
  final String semanticLabel;

  /// Figures drawn on top, using [document]'s palette.
  final List<MCOImageV4Figure> preview;

  /// Palette [preview] indexes into, when it differs from [document]'s.
  final List<int>? previewPalette;

  /// Points marked on top, such as the corners of a path being drawn.
  final List<MCOImageV4Point> guidePoints;

  /// Bounds of the selected layer, in cells.
  final Rect? selection;
  final bool showGrid;
  final bool panOnly;
  final McoimgCanvasPointer? onStart;
  final McoimgCanvasPointer? onUpdate;
  final McoimgCanvasPointer? onEnd;
  final VoidCallback? onCancel;

  @override
  State<McoimgCanvas> createState() => _McoimgCanvasState();
}

class _McoimgCanvasState extends State<McoimgCanvas> {
  final Map<int, Offset> _pointers = <int, Offset>{};
  int? _drawingPointer;
  int? _panningPointer;
  double? _pinchStartDistance;
  double _pinchStartZoom = 1;
  Offset _pinchStartFocus = Offset.zero;
  Offset _pinchStartPan = Offset.zero;
  double _trackpadStartZoom = 1;
  Offset _trackpadStartFocus = Offset.zero;
  Offset _trackpadStartPan = Offset.zero;
  Size _size = Size.zero;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onView);
  }

  @override
  void didUpdateWidget(covariant McoimgCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onView);
      widget.controller.addListener(_onView);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onView);
    super.dispose();
  }

  void _onView() => setState(() {});

  double get _fitScale {
    final doc = widget.document;
    if (_size.isEmpty) return 1;
    return math.min(_size.width / doc.width, _size.height / doc.height);
  }

  double get _scale => _fitScale * widget.controller.zoom;

  Offset get _origin {
    final doc = widget.document;
    final scale = _scale;
    return Offset(
          (_size.width - doc.width * scale) / 2,
          (_size.height - doc.height * scale) / 2,
        ) +
        widget.controller.pan;
  }

  void _rememberScale() => widget.controller.scale = _scale;

  Offset _toCanvas(Offset local) => (local - _origin) / _scale;

  Offset _fromCentre(Offset local) =>
      local - Offset(_size.width / 2, _size.height / 2);

  void _onDown(PointerDownEvent event) {
    _pointers[event.pointer] = event.localPosition;
    if (_pointers.length == 2) {
      if (_drawingPointer != null) {
        _drawingPointer = null;
        widget.onCancel?.call();
      }
      _panningPointer = null;
      final points = _pointers.values.toList();
      _pinchStartDistance = (points[0] - points[1]).distance;
      _pinchStartZoom = widget.controller.zoom;
      _pinchStartFocus = _fromCentre((points[0] + points[1]) / 2);
      _pinchStartPan = widget.controller.pan;
      return;
    }
    if (_pointers.length > 2) return;
    final mouseSecondary =
        event.kind == PointerDeviceKind.mouse &&
        (event.buttons & (kMiddleMouseButton | kSecondaryMouseButton)) != 0;
    if (widget.panOnly || mouseSecondary) {
      _panningPointer = event.pointer;
      return;
    }
    _drawingPointer = event.pointer;
    widget.onStart?.call(_toCanvas(event.localPosition));
  }

  void _onMove(PointerMoveEvent event) {
    final previous = _pointers[event.pointer];
    _pointers[event.pointer] = event.localPosition;
    if (_pinchStartDistance != null && _pointers.length >= 2) {
      final points = _pointers.values.take(2).toList();
      final distance = (points[0] - points[1]).distance;
      final focus = _fromCentre((points[0] + points[1]) / 2);
      final zoom = _pinchStartDistance! == 0
          ? _pinchStartZoom
          : _pinchStartZoom * distance / _pinchStartDistance!;
      final clamped = zoom.clamp(
        McoimgCanvasController.minZoom,
        McoimgCanvasController.maxZoom,
      );
      final applied = clamped / _pinchStartZoom;
      final pan =
          focus - (_pinchStartFocus - _pinchStartPan) * applied.toDouble();
      widget.controller.set(clamped.toDouble(), pan);
      return;
    }
    if (event.pointer == _panningPointer && previous != null) {
      widget.controller.panBy(event.localPosition - previous);
      return;
    }
    if (event.pointer == _drawingPointer) {
      widget.onUpdate?.call(_toCanvas(event.localPosition));
    }
  }

  void _onUp(PointerEvent event, {required bool cancelled}) {
    _pointers.remove(event.pointer);
    if (_pointers.length < 2) _pinchStartDistance = null;
    if (event.pointer == _panningPointer) _panningPointer = null;
    if (event.pointer == _drawingPointer) {
      _drawingPointer = null;
      if (cancelled) {
        widget.onCancel?.call();
      } else {
        widget.onEnd?.call(_toCanvas(event.localPosition));
      }
    }
  }

  void _onSignal(PointerSignalEvent event) {
    if (event is PointerScrollEvent) {
      // Claim the scroll so a surrounding scroll view does not move too.
      GestureBinding.instance.pointerSignalResolver.register(event, (event) {
        final scroll = event as PointerScrollEvent;
        final keyboard = HardwareKeyboard.instance;
        if (keyboard.isControlPressed || keyboard.isMetaPressed) {
          // Proportional, so a trackpad's many small deltas and a wheel's
          // notches both zoom smoothly.
          final factor = math.pow(2, -scroll.scrollDelta.dy / 200).toDouble();
          widget.controller.zoomBy(
            factor,
            focus: _fromCentre(scroll.localPosition),
          );
        } else {
          widget.controller.panBy(-scroll.scrollDelta);
        }
      });
    } else if (event is PointerScaleEvent) {
      widget.controller.zoomBy(
        event.scale,
        focus: _fromCentre(event.localPosition),
      );
    }
  }

  void _onPanZoomStart(PointerPanZoomStartEvent event) {
    _trackpadStartZoom = widget.controller.zoom;
    _trackpadStartPan = widget.controller.pan;
    _trackpadStartFocus = _fromCentre(event.localPosition);
  }

  /// Trackpad pinch zooms around where it started; a two-finger swipe pans.
  void _onPanZoomUpdate(PointerPanZoomUpdateEvent event) {
    final zoom = (_trackpadStartZoom * event.scale).clamp(
      McoimgCanvasController.minZoom,
      McoimgCanvasController.maxZoom,
    );
    final applied = zoom / _trackpadStartZoom;
    final pan =
        _trackpadStartFocus +
        // `pan`, not `localPan`: the latter is transformed as a position.
        event.pan -
        (_trackpadStartFocus - _trackpadStartPan) * applied;
    widget.controller.set(zoom, pan);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        _size = constraints.biggest;
        _rememberScale();
        return Semantics(
          label: widget.semanticLabel,
          image: true,
          child: Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: _onDown,
            onPointerMove: _onMove,
            onPointerUp: (event) => _onUp(event, cancelled: false),
            onPointerCancel: (event) => _onUp(event, cancelled: true),
            onPointerSignal: _onSignal,
            onPointerPanZoomStart: _onPanZoomStart,
            onPointerPanZoomUpdate: _onPanZoomUpdate,
            child: ClipRect(
              child: CustomPaint(
                size: _size,
                painter: _McoimgCanvasPainter(
                  document: widget.document,
                  preview: widget.preview,
                  previewPalette: widget.previewPalette,
                  guidePoints: widget.guidePoints,
                  selection: widget.selection,
                  showGrid: widget.showGrid,
                  origin: _origin,
                  scale: _scale,
                  checkerLight: scheme.surfaceContainerLowest,
                  checkerDark: scheme.surfaceContainerHighest,
                  gridColor: scheme.outlineVariant,
                  frameColor: scheme.outline,
                  accent: scheme.primary,
                  onAccent: scheme.onPrimary,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _McoimgCanvasPainter extends CustomPainter {
  _McoimgCanvasPainter({
    required this.document,
    required this.preview,
    required this.previewPalette,
    required this.guidePoints,
    required this.selection,
    required this.showGrid,
    required this.origin,
    required this.scale,
    required this.checkerLight,
    required this.checkerDark,
    required this.gridColor,
    required this.frameColor,
    required this.accent,
    required this.onAccent,
  });

  final MCOImageV4Document document;
  final List<MCOImageV4Figure> preview;
  final List<int>? previewPalette;
  final List<MCOImageV4Point> guidePoints;
  final Rect? selection;
  final bool showGrid;
  final Offset origin;
  final double scale;
  final Color checkerLight;
  final Color checkerDark;
  final Color gridColor;
  final Color frameColor;
  final Color accent;
  final Color onAccent;

  @override
  void paint(Canvas canvas, Size size) {
    final w = document.width.toDouble();
    final h = document.height.toDouble();
    final canvasRect = origin & Size(w * scale, h * scale);

    // Checkerboard behind the canvas shows transparency.
    canvas.save();
    canvas.clipRect(canvasRect);
    canvas.drawRect(canvasRect, Paint()..color = checkerLight);
    const checker = 8.0;
    final dark = Paint()..color = checkerDark;
    final cols = (canvasRect.width / checker).ceil();
    final rows = (canvasRect.height / checker).ceil();
    if (cols * rows <= 40000) {
      for (var y = 0; y < rows; y++) {
        for (var x = y.isEven ? 1 : 0; x < cols; x += 2) {
          canvas.drawRect(
            Rect.fromLTWH(
              canvasRect.left + x * checker,
              canvasRect.top + y * checker,
              checker,
              checker,
            ),
            dark,
          );
        }
      }
    }
    canvas.restore();

    canvas.save();
    canvas.translate(origin.dx, origin.dy);
    canvas.scale(scale);
    final logical = Size(w, h);
    McoimgVectorPainter(
      document: document,
      antiAlias: false,
    ).paint(canvas, logical);
    if (preview.isNotEmpty) {
      McoimgVectorPainter(
        document: document.copyWith(
          backgroundColor: null,
          figures: preview,
          palette: previewPalette,
        ),
        antiAlias: false,
      ).paint(canvas, logical);
    }
    canvas.restore();

    if (showGrid && scale >= 6) {
      final grid = Paint()
        ..color = gridColor
        ..strokeWidth = 1;
      final left = math.max(0, ((-origin.dx) / scale).floor());
      final right = math.min(
        document.width,
        ((size.width - origin.dx) / scale).ceil(),
      );
      final top = math.max(0, ((-origin.dy) / scale).floor());
      final bottom = math.min(
        document.height,
        ((size.height - origin.dy) / scale).ceil(),
      );
      for (var x = left; x <= right; x++) {
        final px = origin.dx + x * scale;
        canvas.drawLine(
          Offset(px, canvasRect.top),
          Offset(px, canvasRect.bottom),
          grid,
        );
      }
      for (var y = top; y <= bottom; y++) {
        final py = origin.dy + y * scale;
        canvas.drawLine(
          Offset(canvasRect.left, py),
          Offset(canvasRect.right, py),
          grid,
        );
      }
    }

    canvas.drawRect(
      canvasRect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = frameColor,
    );

    final selected = selection;
    if (selected != null) {
      final rect = Rect.fromLTRB(
        origin.dx + selected.left * scale,
        origin.dy + selected.top * scale,
        origin.dx + selected.right * scale,
        origin.dy + selected.bottom * scale,
      ).inflate(3);
      canvas.drawRect(
        rect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..color = onAccent,
      );
      canvas.drawRect(
        rect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = accent,
      );
    }

    for (final point in guidePoints) {
      final c = origin + McoimgEditorGeometry.center(point) * scale;
      canvas.drawCircle(c, 6, Paint()..color = onAccent);
      canvas.drawCircle(c, 4, Paint()..color = accent);
    }
  }

  @override
  bool shouldRepaint(covariant _McoimgCanvasPainter old) =>
      old.document != document ||
      old.preview != preview ||
      old.guidePoints != guidePoints ||
      old.selection != selection ||
      old.showGrid != showGrid ||
      old.origin != origin ||
      old.scale != scale ||
      old.checkerLight != checkerLight ||
      old.gridColor != gridColor ||
      old.accent != accent;
}
