import 'package:flutter/material.dart';

import '../theme/mesh_theme.dart';
import '../widgets/mesh_nav_tile.dart';
import '../widgets/mesh_ui.dart';

/// Scrolls [child] to a settings row and briefly tints it.
///
/// Rows are found by their title, so settings pages need no keys or hooks.
/// Numbers in a title are ignored: "Direct retries: 3" also finds
/// "Direct retries: 5". A row that isn't shown leaves the page as it opened.
class SettingsRowFinder extends StatefulWidget {
  /// Titles to look for on first build, best first. A later one is used when
  /// the earlier ones aren't on the page, such as the switch that reveals them.
  final List<String> titles;
  final Widget child;

  const SettingsRowFinder({
    super.key,
    this.titles = const [],
    required this.child,
  });

  @override
  State<SettingsRowFinder> createState() => SettingsRowFinderState();
}

class SettingsRowFinderState extends State<SettingsRowFinder>
    with SingleTickerProviderStateMixin {
  static final _digits = RegExp(r'\d+');

  final _overlayKey = GlobalKey();
  final _childKey = GlobalKey();
  late final _highlight = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  );
  Element? _row;

  /// The widget of the row last scrolled to.
  @visibleForTesting
  Widget? get debugRow => _row?.widget;

  @override
  void initState() {
    super.initState();
    if (widget.titles.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => reveal(widget.titles));
  }

  @override
  void dispose() {
    _highlight.dispose();
    super.dispose();
  }

  static String _normalize(String text) => text.replaceAll(_digits, '#');

  Future<void> reveal(List<String> titles) async {
    if (!mounted) return;
    final seenAt = <String, double>{};
    // The list may have been scrolled past the row.
    final start = _scrollPosition();
    if (start != null && start.pixels > 0 && _find(titles.first) == null) {
      start.jumpTo(0);
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
    }
    // Long lists build their rows lazily, so step through the page.
    while (true) {
      // Read each time: a page can replace its list while it loads.
      final position = _scrollPosition();
      for (final title in titles) {
        if (!seenAt.containsKey(title) && _find(title) != null) {
          seenAt[title] = position?.pixels ?? 0;
        }
      }
      if (seenAt.containsKey(titles.first) ||
          position == null ||
          position.pixels >= position.maxScrollExtent - 0.5) {
        break;
      }
      position.jumpTo(
        (position.pixels + position.viewportDimension * 0.8).clamp(
          0.0,
          position.maxScrollExtent,
        ),
      );
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
    }

    final title = titles.where(seenAt.containsKey).firstOrNull;
    final position = _scrollPosition();
    if (title == null) {
      position?.jumpTo(0);
      return;
    }
    if (position != null && position.pixels != seenAt[title]) {
      position.jumpTo(seenAt[title]!);
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
    }
    final row = _find(title);
    if (row == null) return;
    setState(() => _row = row);
    _highlight.forward(from: 0);
    await Scrollable.ensureVisible(
      row,
      alignment: 0.25,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  /// The page's own list: the outermost vertical scroll view.
  ScrollPosition? _scrollPosition() {
    ScrollPosition? found;
    void visit(Element element) {
      if (found != null) return;
      if (element is StatefulElement && element.state is ScrollableState) {
        final state = element.state as ScrollableState;
        if (axisDirectionToAxis(state.axisDirection) == Axis.vertical) {
          found = state.position;
          return;
        }
      }
      element.visitChildElements(visit);
    }

    _childKey.currentContext?.visitChildElements(visit);
    return found;
  }

  /// The row titled [title], or the title itself when it isn't in a row.
  Element? _find(String title) {
    final wanted = _normalize(title);
    Element? row;
    Element? bare;
    void visit(Element element) {
      if (row != null) return;
      final widget = element.widget;
      // The app bar can repeat a row's title.
      if (widget is AppBar) return;
      if (widget is Text &&
          widget.data != null &&
          _normalize(widget.data!) == wanted) {
        element.visitAncestorElements((ancestor) {
          final type = ancestor.widget;
          if (type is ListTile ||
              type is MeshNavTile ||
              type is InputDecorator) {
            row = ancestor;
          }
          return row == null && type is! MeshCard;
        });
        bare ??= element;
        return;
      }
      element.visitChildElements(visit);
    }

    _childKey.currentContext?.visitChildElements(visit);
    return row ?? bare;
  }

  Rect? _rowRect() {
    final row = _row;
    final overlay = _overlayKey.currentContext?.findRenderObject();
    if (row == null || !row.mounted || overlay is! RenderBox) return null;
    final box = row.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    final rect = box.localToGlobal(Offset.zero, ancestor: overlay) & box.size;
    if (row.widget is! Text) return rect;
    // A bare title: tint its line across the page.
    return Rect.fromLTRB(
      16,
      rect.top - 12,
      overlay.size.width - 16,
      rect.bottom + 12,
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Stack(
      fit: StackFit.expand,
      children: [
        KeyedSubtree(key: _childKey, child: widget.child),
        IgnorePointer(
          child: CustomPaint(
            key: _overlayKey,
            painter: _HighlightPainter(_highlight, color, _rowRect),
          ),
        ),
      ],
    );
  }
}

class _HighlightPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;
  final Rect? Function() rowRect;

  _HighlightPainter(this.animation, this.color, this.rowRect)
    : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    if (t == 0 || t == 1) return;
    final rect = rowRect();
    if (rect == null) return;
    // Hold, then fade out over the last 40 %.
    final strength = t < 0.6 ? 1.0 : (1 - t) / 0.4;
    final shape = RRect.fromRectAndRadius(
      rect,
      const Radius.circular(MeshRadii.md),
    );
    canvas.drawRRect(
      shape,
      Paint()..color = color.withValues(alpha: 0.16 * strength),
    );
    canvas.drawRRect(
      shape.deflate(1),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = color.withValues(alpha: strength),
    );
  }

  @override
  bool shouldRepaint(_HighlightPainter oldDelegate) =>
      color != oldDelegate.color;
}
