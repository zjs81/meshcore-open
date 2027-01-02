import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../l10n/l10n.dart';
import '../utils/platform_info.dart';
import 'right_click_menu_area.dart';

const double _size = 40;
const double _gap = 4;

/// Reply and More options as round buttons beside a chat bubble, on its free
/// side, while a mouse or pen hovers the message. Touch never shows them.
/// Each message gets the buttons that fit beside its bubble; hidden buttons
/// keep their space, so nothing moves, and they are never Tab stops.
class MessageHoverActions extends StatefulWidget {
  final bool isOutgoing;

  /// [CrossAxisAlignment.end] aligns the buttons with the bubble's bottom,
  /// anything else with its top.
  final CrossAxisAlignment crossAxisAlignment;

  /// Null leaves Reply out.
  final VoidCallback? onReply;

  /// Null hides both buttons (selecting messages).
  final VoidCallback? onMoreOptions;
  final Widget child;

  const MessageHoverActions({
    super.key,
    required this.isOutgoing,
    required this.onMoreOptions,
    required this.child,
    this.onReply,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  State<MessageHoverActions> createState() => _MessageHoverActionsState();
}

class _MessageHoverActionsState extends State<MessageHoverActions> {
  bool _hovered = false;
  String? _accessibilityFocus;
  Offset? _downAt;

  void _setHovered(bool value) {
    if (_hovered != value) setState(() => _hovered = value);
  }

  // A pen tap starts with a synthesized add or hover where it touches down,
  // and a browser turns the pointerleave after a touch or pen lifts into a
  // hover that does not move.
  bool _hovers(PointerEvent event) =>
      event.kind == PointerDeviceKind.mouse ||
      (event is PointerHoverEvent &&
          event.kind == PointerDeviceKind.stylus &&
          !event.synthesized &&
          event.delta != Offset.zero);

  // A drag (swipe to reply, text selection) hides the buttons until the
  // mouse moves again with no button pressed.
  void _handleMove(PointerMoveEvent event) {
    final downAt = _downAt;
    if (downAt != null && (event.position - downAt).distance > kTouchSlop) {
      _setHovered(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Screen readers reach the buttons in desktop apps and all browsers. In the
    // phone apps they hold the bubble instead.
    final screenReader = PlatformInfo.usesDesktopInput || PlatformInfo.isWeb;
    final enabled = widget.onMoreOptions != null;
    // The desktop apps never report a screen reader, so a button with
    // accessibility focus shows both.
    final shown =
        enabled &&
        (_hovered ||
            _accessibilityFocus != null ||
            (screenReader && MediaQuery.accessibleNavigationOf(context)));
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 150);

    Widget button(
      IconData icon,
      String label,
      VoidCallback? onPressed,
      double order,
    ) {
      return ExcludeSemantics(
        excluding: !screenReader || !enabled,
        child: Semantics(
          container: true,
          button: true,
          label: label,
          onTap: () {
            // A sheet over the chat removes this node, so no lose focus
            // event follows.
            setState(() => _accessibilityFocus = null);
            onPressed?.call();
          },
          sortKey: OrdinalSortKey(order),
          onDidGainAccessibilityFocus: () =>
              setState(() => _accessibilityFocus = label),
          onDidLoseAccessibilityFocus: () {
            if (_accessibilityFocus == label) {
              setState(() => _accessibilityFocus = null);
            }
          },
          excludeSemantics: true,
          child: ExcludeFocus(
            child: AnimatedOpacity(
              opacity: shown ? 1 : 0,
              duration: shown ? duration : Duration.zero,
              alwaysIncludeSemantics: true,
              // Hidden, an empty box keeps the space and takes no taps.
              child: !shown
                  ? const SizedBox.square(dimension: _size)
                  : IconButton(
                      onPressed: onPressed,
                      tooltip: label,
                      icon: Icon(icon),
                      iconSize: 20,
                      style: IconButton.styleFrom(
                        fixedSize: const Size.square(_size),
                        padding: EdgeInsets.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        backgroundColor: scheme.surfaceContainerHigh,
                        foregroundColor: scheme.onSurfaceVariant,
                        side: BorderSide(color: scheme.outlineVariant),
                      ),
                    ),
            ),
          ),
        ),
      );
    }

    Widget bubble = widget.child;
    if (screenReader) {
      // Read the message before its buttons, also when they are on its
      // left (outgoing).
      bubble = Semantics(
        container: true,
        sortKey: const OrdinalSortKey(0),
        child: bubble,
      );
    } else if (enabled) {
      // Screen readers turn "double tap and hold" into a touch in the middle
      // of what they read, so that must be the bubble and not the whole row.
      bubble = Semantics(
        container: true,
        onLongPress: widget.onMoreOptions,
        child: bubble,
      );
    }
    Widget layout = _BesideBubble(
      isOutgoing: widget.isOutgoing,
      alignBottom: widget.crossAxisAlignment == CrossAxisAlignment.end,
      // Too narrow for one button: desktop narrows the bubble to keep More
      // options; elsewhere the bubble keeps its width.
      narrowBubble: PlatformInfo.usesDesktopInput,
      children: [
        bubble,
        // The first button is kept when only one fits.
        button(
          Icons.more_vert,
          l10n.contacts_moreOptions,
          widget.onMoreOptions,
          2,
        ),
        if (widget.onReply != null)
          button(Icons.reply, l10n.chat_reply, widget.onReply, 1),
      ],
    );
    if (screenReader) layout = Semantics(container: true, child: layout);
    return MouseRegion(
      hitTestBehavior: HitTestBehavior.translucent,
      onEnter: (event) => _setHovered(event.buttons == 0 && _hovers(event)),
      onHover: (event) {
        if (_hovers(event)) _setHovered(true);
      },
      onExit: (_) => _setHovered(false),
      child: Listener(
        onPointerDown: (event) => _downAt = event.position,
        onPointerMove: _handleMove,
        onPointerUp: (_) => _downAt = null,
        onPointerCancel: (_) => _downAt = null,
        child: RightClickMenuArea(child: layout),
      ),
    );
  }
}

/// Lays out the bubble (first child), then places as many of the buttons
/// (the other children, the first kept longest) as fit beside it, the last
/// placed nearest the bubble.
class _BesideBubble extends MultiChildRenderObjectWidget {
  final bool isOutgoing;
  final bool alignBottom;
  final bool narrowBubble;

  const _BesideBubble({
    required this.isOutgoing,
    required this.alignBottom,
    required this.narrowBubble,
    required super.children,
  });

  @override
  _RenderBesideBubble createRenderObject(BuildContext context) =>
      _RenderBesideBubble()
        ..isOutgoing = isOutgoing
        ..alignBottom = alignBottom
        ..narrowBubble = narrowBubble;

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderBesideBubble renderObject,
  ) {
    renderObject
      ..isOutgoing = isOutgoing
      ..alignBottom = alignBottom
      ..narrowBubble = narrowBubble;
  }
}

class _BesideBubbleParentData extends ContainerBoxParentData<RenderBox> {
  bool placed = false;
}

class _RenderBesideBubble extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _BesideBubbleParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _BesideBubbleParentData> {
  bool _isOutgoing = false;
  set isOutgoing(bool value) {
    if (_isOutgoing == value) return;
    _isOutgoing = value;
    markNeedsLayout();
  }

  bool _alignBottom = false;
  set alignBottom(bool value) {
    if (_alignBottom == value) return;
    _alignBottom = value;
    markNeedsLayout();
  }

  bool _narrowBubble = false;
  set narrowBubble(bool value) {
    if (_narrowBubble == value) return;
    _narrowBubble = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _BesideBubbleParentData) {
      child.parentData = _BesideBubbleParentData();
    }
  }

  _BesideBubbleParentData _data(RenderBox child) =>
      child.parentData! as _BesideBubbleParentData;

  @override
  void performLayout() {
    const slot = _size + _gap;
    final bubble = firstChild!;
    final maxWidth = constraints.maxWidth;
    Size layoutBubble(double width) {
      bubble.layout(
        BoxConstraints(maxWidth: width, maxHeight: constraints.maxHeight),
        parentUsesSize: true,
      );
      return bubble.size;
    }

    var bubbleSize = layoutBubble(maxWidth);
    if (_narrowBubble &&
        childCount > 1 &&
        maxWidth - bubbleSize.width < slot &&
        maxWidth > slot) {
      bubbleSize = layoutBubble(maxWidth - slot);
    }
    final fit = ((maxWidth - bubbleSize.width) / slot).floor().clamp(
      0,
      childCount - 1,
    );
    final width = bubbleSize.width + fit * slot;
    final height = fit > 0 && bubbleSize.height < _size
        ? _size
        : bubbleSize.height;
    size = constraints.constrain(Size(width, height));

    final bubbleLeft = _isOutgoing ? size.width - bubbleSize.width : 0.0;
    _data(bubble)
      ..placed = true
      ..offset = Offset(
        bubbleLeft,
        _alignBottom ? size.height - bubbleSize.height : 0,
      );
    final top = _alignBottom ? size.height - _size : 0.0;
    var index = 0;
    var child = _data(bubble).nextSibling;
    while (child != null) {
      final data = _data(child);
      data.placed = index < fit;
      if (data.placed) {
        child.layout(
          const BoxConstraints.tightFor(width: _size, height: _size),
        );
        // Distance from the bubble, in slots: the last placed is nearest.
        final away = fit - 1 - index;
        data.offset = Offset(
          _isOutgoing
              ? bubbleLeft - (away + 1) * slot
              : bubbleSize.width + _gap + away * slot,
          top,
        );
      } else {
        child.layout(BoxConstraints.tight(Size.zero));
      }
      index++;
      child = data.nextSibling;
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    var child = firstChild;
    while (child != null) {
      final data = _data(child);
      if (data.placed) context.paintChild(child, offset + data.offset);
      child = data.nextSibling;
    }
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    var child = lastChild;
    while (child != null) {
      final data = _data(child);
      final hit =
          data.placed &&
          result.addWithPaintOffset(
            offset: data.offset,
            position: position,
            hitTest: (result, transformed) =>
                child!.hitTest(result, position: transformed),
          );
      if (hit) return true;
      child = data.previousSibling;
    }
    return false;
  }

  @override
  void visitChildrenForSemantics(RenderObjectVisitor visitor) {
    var child = firstChild;
    while (child != null) {
      final data = _data(child);
      if (data.placed) visitor(child);
      child = data.nextSibling;
    }
  }
}
