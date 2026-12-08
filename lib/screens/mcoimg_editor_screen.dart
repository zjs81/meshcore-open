import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../helpers/mcoimg/mcoimg_palette.dart';
import '../helpers/mcoimg/mcoimg_types.dart';
import '../helpers/mcoimg/mcoimg_v4_model.dart';
import '../models/mcoimg/mcoimg_editor_document.dart';
import '../widgets/mcoimg/mcoimg_renderer.dart';

enum McoimgTool {
  pencil,
  eraser,
  fill,
  eyedropper,
  dot,
  line,
  rect,
  ellipse,
  text,
}

/// Native raster/vector MCOimg editor. Returns the finished
/// [McoimgEditorDocument] via [Navigator.pop]; the caller turns it into
/// transport candidates and shows the send preview.
class McoimgEditorScreen extends StatefulWidget {
  const McoimgEditorScreen({
    super.key,
    this.initialDocument,
    this.initialWidth = 32,
    this.initialHeight = 32,
    this.initialProfile = PaletteProfile.master16,
    this.title = 'Draw MCOimg',
  });

  final McoimgEditorDocument? initialDocument;
  final int initialWidth;
  final int initialHeight;
  final PaletteProfile initialProfile;
  final String title;

  @override
  State<McoimgEditorScreen> createState() => _McoimgEditorScreenState();
}

class _McoimgEditorScreenState extends State<McoimgEditorScreen> {
  late McoimgEditorDocument _document;
  final List<McoimgEditorDocument> _undo = [];
  final List<McoimgEditorDocument> _redo = [];

  McoimgTool _tool = McoimgTool.pencil;
  int _color = 0;

  Offset? _dragStart;
  Offset? _dragCurrent;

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
    _color = _defaultInk();
  }

  int _defaultInk() {
    if (_document.profile.isDynamic) {
      return MCOImageDynamicPalette.blackGlobalIndexFor(_document.profile);
    }
    return MCOImagePalette.blackIndexFor(_document.profile);
  }

  void _push(McoimgEditorDocument next) {
    if (identical(next, _document)) return;
    _undo.add(_document);
    if (_undo.length > 60) _undo.removeAt(0);
    _redo.clear();
    setState(() => _document = next);
  }

  void _undoAction() {
    if (_undo.isEmpty) return;
    setState(() {
      _redo.add(_document);
      _document = _undo.removeLast();
    });
  }

  void _redoAction() {
    if (_redo.isEmpty) return;
    setState(() {
      _undo.add(_document);
      _document = _redo.removeLast();
    });
  }

  Offset? _cellFor(Offset local, Size size) {
    if (size.width == 0 || size.height == 0) return null;
    final x = (local.dx / size.width * _document.width).floor();
    final y = (local.dy / size.height * _document.height).floor();
    if (x < 0 || y < 0 || x >= _document.width || y >= _document.height) {
      return null;
    }
    return Offset(x.toDouble(), y.toDouble());
  }

  void _onTap(Offset local, Size size) {
    final cell = _cellFor(local, size);
    if (cell == null) return;
    final x = cell.dx.toInt();
    final y = cell.dy.toInt();
    switch (_tool) {
      case McoimgTool.eyedropper:
        setState(() => _color = _document.pixelAt(x, y));
      case McoimgTool.fill:
        _push(_floodFill(_document, x, y, _color));
      case McoimgTool.dot:
        _push(
          _addFigure(
            MCOImageV4Dot(
              point: MCOImageV4Point(x, y),
              style: MCOImageV4Style(strokeColor: null),
            ),
          ),
        );
      case McoimgTool.text:
        _promptText(x, y);
      case McoimgTool.pencil:
      case McoimgTool.eraser:
      case McoimgTool.line:
      case McoimgTool.rect:
      case McoimgTool.ellipse:
        break;
    }
  }

  void _onDragStart(Offset local, Size size) {
    final cell = _cellFor(local, size);
    if (cell == null) return;
    setState(() {
      _dragStart = cell;
      _dragCurrent = cell;
    });
    if (_tool == McoimgTool.pencil || _tool == McoimgTool.eraser) {
      _push(_paintPixel(_document, cell.dx.toInt(), cell.dy.toInt()));
    }
  }

  void _onDragUpdate(Offset local, Size size) {
    final cell = _cellFor(local, size);
    if (cell == null) return;
    if (_tool == McoimgTool.pencil || _tool == McoimgTool.eraser) {
      _push(_paintPixel(_document, cell.dx.toInt(), cell.dy.toInt()));
      return;
    }
    setState(() => _dragCurrent = cell);
  }

  void _onDragEnd() {
    final start = _dragStart;
    final current = _dragCurrent;
    _dragStart = null;
    _dragCurrent = null;
    if (start == null || current == null) return;
    final first = MCOImageV4Point(start.dx.toInt(), start.dy.toInt());
    final second = MCOImageV4Point(current.dx.toInt(), current.dy.toInt());
    final ink = _document.profile.isDynamic
        ? MCOImageDynamicPalette.profileColorIdForGlobalIndex(
            _document.profile,
            _color,
          )
        : _color;
    final palette = _document.toV4Document().palette;
    final localInk = ink == null
        ? 0
        : palette.indexOf(ink).clamp(0, palette.length - 1);
    switch (_tool) {
      case McoimgTool.line:
        if (first == second) return;
        _push(
          _addFigure(
            MCOImageV4Line(
              start: first,
              end: second,
              style: MCOImageV4Style(strokeColor: localInk),
            ),
          ),
        );
      case McoimgTool.rect:
        if (first == second) return;
        final third = MCOImageV4Point(second.x, first.y);
        _push(
          _addFigure(
            MCOImageV4Rect(
              first: first,
              second: second,
              third: third,
              style: MCOImageV4Style(strokeColor: localInk),
            ),
          ),
        );
      case McoimgTool.ellipse:
        if (first == second) return;
        _push(
          _addFigure(
            MCOImageV4Ellipse(
              first: first,
              second: second,
              third: MCOImageV4Point(first.x, second.y),
              style: MCOImageV4Style(strokeColor: localInk),
            ),
          ),
        );
      case McoimgTool.pencil:
      case McoimgTool.eraser:
      case McoimgTool.fill:
      case McoimgTool.eyedropper:
      case McoimgTool.dot:
      case McoimgTool.text:
        break;
    }
  }

  McoimgEditorDocument _paintPixel(McoimgEditorDocument doc, int x, int y) {
    final value = _tool == McoimgTool.eraser
        ? (doc.transparentColor ?? MCOImagePalette.whiteIndexFor(doc.profile))
        : _color;
    return doc.setPixel(x, y, value);
  }

  McoimgEditorDocument _addFigure(MCOImageV4Figure figure) {
    return _document.copyWith(figures: [..._document.figures, figure]);
  }

  McoimgEditorDocument _floodFill(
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

  Future<void> _promptText(int x, int y) async {
    final controller = TextEditingController();
    final text = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Text'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLines: 3,
          decoration: const InputDecoration(hintText: 'Text to draw'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (text == null || text.isEmpty) return;
    final ink = _document.profile.isDynamic
        ? MCOImageDynamicPalette.profileColorIdForGlobalIndex(
            _document.profile,
            _color,
          )
        : _color;
    final palette = _document.toV4Document().palette;
    final localInk = ink == null
        ? 0
        : palette.indexOf(ink).clamp(0, palette.length - 1);
    _push(
      _addFigure(
        MCOImageV4Text(
          origin: MCOImageV4Point(x, y),
          fontSize: MCOImageV4Text.defaultFontSizeFor(_document.width),
          align: MCOImageV4TextAlign.left,
          text: text,
          style: MCOImageV4Style(strokeColor: localInk),
        ),
      ),
    );
  }

  Future<void> _pickDimensions() async {
    final presets = [8, 16, 24, 32, 48, 64, 128, 256];
    final choice = await showDialog<int>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Canvas size'),
        children: [
          for (final preset in presets)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(preset),
              child: Text('$preset × $preset'),
            ),
        ],
      ),
    );
    if (choice == null) return;
    final next = McoimgEditorDocument(
      width: choice,
      height: choice,
      profile: _document.profile,
      rasterPixels: _resize(_document, choice, choice),
      transparentColor: _document.transparentColor,
      backgroundColor: _document.backgroundColor,
    );
    _push(next);
  }

  List<int> _resize(McoimgEditorDocument doc, int w, int h) {
    final out = List<int>.filled(w * h, _document.backgroundColor ?? 0);
    for (var y = 0; y < h; y++) {
      for (var x = 0; x < w; x++) {
        final sx = (x * doc.width / w).floor().clamp(0, doc.width - 1);
        final sy = (y * doc.height / h).floor().clamp(0, doc.height - 1);
        out[y * w + x] = doc.pixelAt(sx, sy);
      }
    }
    return out;
  }

  Future<void> _pickProfile() async {
    final profiles = [
      PaletteProfile.mono,
      PaletteProfile.master4,
      PaletteProfile.master8,
      PaletteProfile.master16,
      PaletteProfile.master32,
      PaletteProfile.master64,
      PaletteProfile.grayscale8,
      PaletteProfile.grayscale16,
      PaletteProfile.dynamicGlobal16,
      PaletteProfile.dynamicGlobal64,
      PaletteProfile.dynamicGlobal256,
    ];
    final choice = await showDialog<PaletteProfile>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Palette'),
        children: [
          for (final profile in profiles)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(profile),
              child: Text(profile.name),
            ),
        ],
      ),
    );
    if (choice == null || choice == _document.profile) return;
    _push(
      McoimgEditorDocument.blank(
        width: _document.width,
        height: _document.height,
        profile: choice,
        backgroundPixel: MCOImagePalette.whiteIndexFor(choice),
      ),
    );
    _color = _defaultInk();
  }

  void _clear() {
    _push(
      McoimgEditorDocument.blank(
        width: _document.width,
        height: _document.height,
        profile: _document.profile,
        backgroundPixel: MCOImagePalette.whiteIndexFor(_document.profile),
      ),
    );
  }

  List<Color> get _paletteColors =>
      MCOImagePalette.colorsFor(_document.profile);

  List<int> get _paletteValues {
    if (_document.profile.isDynamic) {
      return MCOImageDynamicPalette.indicesFor(_document.profile);
    }
    return List<int>.generate(_paletteColors.length, (i) => i);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Undo',
            onPressed: _undo.isEmpty ? null : _undoAction,
            icon: const Icon(Icons.undo),
          ),
          IconButton(
            tooltip: 'Redo',
            onPressed: _redo.isEmpty ? null : _redoAction,
            icon: const Icon(Icons.redo),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'size':
                  _pickDimensions();
                case 'profile':
                  _pickProfile();
                case 'clear':
                  _clear();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'size', child: Text('Canvas size')),
              PopupMenuItem(value: 'profile', child: Text('Palette')),
              PopupMenuItem(value: 'clear', child: Text('Clear')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: theme.colorScheme.surfaceContainerHighest,
              padding: const EdgeInsets.all(12),
              child: Center(child: _buildCanvas(theme)),
            ),
          ),
          _buildToolbar(theme),
          _buildPalette(theme),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop(_document),
                  icon: const Icon(Icons.send),
                  label: const Text('Preview & send'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCanvas(ThemeData theme) {
    return AspectRatio(
      aspectRatio: _document.width / _document.height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          return GestureDetector(
            onTapUp: (details) => _onTap(details.localPosition, size),
            onPanStart: (details) => _onDragStart(details.localPosition, size),
            onPanUpdate: (details) =>
                _onDragUpdate(details.localPosition, size),
            onPanEnd: (_) => _onDragEnd(),
            child: CustomPaint(
              size: size,
              painter: _McoimgEditorPainter(
                document: _document,
                dragStart: _dragStart,
                dragCurrent: _dragCurrent,
                tool: _tool,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildToolbar(ThemeData theme) {
    const tools = <(McoimgTool, IconData, String)>[
      (McoimgTool.pencil, Icons.edit, 'Pencil'),
      (McoimgTool.eraser, Icons.cleaning_services, 'Eraser'),
      (McoimgTool.fill, Icons.format_color_fill, 'Fill'),
      (McoimgTool.eyedropper, Icons.colorize, 'Pick color'),
      (McoimgTool.dot, Icons.circle, 'Dot'),
      (McoimgTool.line, Icons.show_chart, 'Line'),
      (McoimgTool.rect, Icons.crop_square, 'Rectangle'),
      (McoimgTool.ellipse, Icons.circle_outlined, 'Ellipse'),
      (McoimgTool.text, Icons.title, 'Text'),
    ];
    return SizedBox(
      height: 52,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        children: [
          for (final (tool, icon, label) in tools)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
              child: IconButton(
                tooltip: label,
                isSelected: _tool == tool,
                onPressed: () => setState(() => _tool = tool),
                icon: Icon(icon),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPalette(ThemeData theme) {
    final colors = _paletteColors;
    final values = _paletteValues;
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: colors.length,
        itemBuilder: (context, index) {
          final value = values[index];
          return Padding(
            padding: const EdgeInsets.all(4),
            child: GestureDetector(
              onTap: () => setState(() => _color = value),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: colors[index],
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _color == value
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outlineVariant,
                    width: _color == value ? 3 : 1,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _McoimgEditorPainter extends CustomPainter {
  final McoimgEditorDocument document;
  final Offset? dragStart;
  final Offset? dragCurrent;
  final McoimgTool tool;

  const _McoimgEditorPainter({
    required this.document,
    required this.dragStart,
    required this.dragCurrent,
    required this.tool,
  });

  @override
  void paint(Canvas canvas, Size size) {
    McoimgVectorPainter(
      document: document.toV4Document(),
      antiAlias: false,
    ).paint(canvas, size);

    final cellWidth = size.width / document.width;
    final cellHeight = size.height / document.height;
    if (document.width <= 64 && document.height <= 64) {
      final grid = Paint()
        ..color = const Color(0x22000000)
        ..strokeWidth = 0.5;
      for (var x = 1; x < document.width; x++) {
        canvas.drawLine(
          Offset(x * cellWidth, 0),
          Offset(x * cellWidth, size.height),
          grid,
        );
      }
      for (var y = 1; y < document.height; y++) {
        canvas.drawLine(
          Offset(0, y * cellHeight),
          Offset(size.width, y * cellHeight),
          grid,
        );
      }
    }

    final start = dragStart;
    final current = dragCurrent;
    if (start != null && current != null && tool != McoimgTool.text) {
      final preview = Paint()
        ..color = const Color(0xAA00AAFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;
      final rect = Rect.fromLTRB(
        math.min(start.dx, current.dx) * cellWidth,
        math.min(start.dy, current.dy) * cellHeight,
        (math.max(start.dx, current.dx) + 1) * cellWidth,
        (math.max(start.dy, current.dy) + 1) * cellHeight,
      );
      if (tool == McoimgTool.ellipse) {
        canvas.drawOval(rect, preview);
      } else {
        canvas.drawRect(rect, preview);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _McoimgEditorPainter oldDelegate) =>
      oldDelegate.document != document ||
      oldDelegate.dragStart != dragStart ||
      oldDelegate.dragCurrent != dragCurrent ||
      oldDelegate.tool != tool;
}
