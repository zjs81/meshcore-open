import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../utils/platform_info.dart';

/// Lets a drag of [child] towards the leading edge start a reply. Direct and
/// room chats use it; the channel screen has its own copy of the gesture.
class SwipeToReply extends StatefulWidget {
  static const double _distance = 64;

  final VoidCallback onReply;
  final Widget child;

  const SwipeToReply({super.key, required this.onReply, required this.child});

  @override
  State<SwipeToReply> createState() => _SwipeToReplyState();
}

class _SwipeToReplyState extends State<SwipeToReply> {
  Offset? _swipeStartPosition;
  double _swipeOffset = 0;
  double _maxSwipeDistance = 0;
  int? _swipePointerId;
  bool _swipeLockedToHorizontal = false;
  bool _isRtl = false;

  void _handleSwipeStart(Offset position) {
    _swipeStartPosition = position;
    _maxSwipeDistance = 0;
    if (_swipeOffset != 0) {
      setState(() => _swipeOffset = 0);
    }
  }

  void _handleSwipePointerDown(PointerDownEvent event) {
    // In a desktop browser a mouse drag that starts on the message text
    // selects it; a drag from the rest of the row still replies.
    if (event.kind == PointerDeviceKind.mouse &&
        PlatformInfo.isDesktopBrowser &&
        _startsOnText(event)) {
      return;
    }
    _swipePointerId = event.pointer;
    _swipeLockedToHorizontal = false;
    _handleSwipeStart(event.position);
  }

  bool _startsOnText(PointerDownEvent event) {
    final result = BoxHitTestResult();
    (context.findRenderObject()! as RenderBox).hitTest(
      result,
      position: event.localPosition,
    );
    return result.path.any((entry) => entry.target is RenderEditable);
  }

  void _handleSwipePointerMove(PointerMoveEvent event) {
    if (_swipePointerId != event.pointer || _swipeStartPosition == null) {
      return;
    }

    final rawDx = event.position.dx - _swipeStartPosition!.dx;
    final dy = (event.position.dy - _swipeStartPosition!.dy).abs();
    // In LTR swipe left (rawDx < 0) triggers reply; in RTL swipe right (rawDx > 0).
    final signedDx = _isRtl ? rawDx : -rawDx;

    const axisLockThreshold = 12.0;
    if (!_swipeLockedToHorizontal) {
      // A gesture that moves vertically first is a scroll: give it up for
      // the rest of this pointer so a diagonal thumb drift while scrolling
      // cannot trigger a reply.
      if (dy >= axisLockThreshold && dy >= signedDx.abs()) {
        _resetSwipe();
        return;
      }
      // Lock only for a clearly horizontal drag.
      if (signedDx < axisLockThreshold || signedDx < dy * 2) {
        return;
      }
      _swipeLockedToHorizontal = true;
    } else if (dy > math.max(48.0, signedDx)) {
      // The finger wandered off vertically (list scrolled under it).
      _resetSwipe();
      return;
    }

    _handleSwipeUpdate(event.position);
  }

  void _handleSwipeUpdate(Offset position) {
    if (_swipeStartPosition == null) return;

    final rawDx = position.dx - _swipeStartPosition!.dx;
    final signedDx = _isRtl ? rawDx : -rawDx;
    if (signedDx <= 0) return;

    if (signedDx < 6) return;

    if (signedDx > _maxSwipeDistance) {
      _maxSwipeDistance = signedDx;
    }

    final double clamped = signedDx.clamp(0.0, SwipeToReply._distance);
    final adjusted = _applySwipeResistance(clamped, SwipeToReply._distance);
    // Translate in the gesture direction: negative for LTR (left), positive for RTL (right).
    final translationOffset = _isRtl ? adjusted : -adjusted;
    if (translationOffset != _swipeOffset) {
      setState(() => _swipeOffset = translationOffset);
    }
  }

  void _handleSwipePointerUp(Offset position) {
    if (_swipeLockedToHorizontal && _swipeStartPosition != null) {
      final rawDx = position.dx - _swipeStartPosition!.dx;
      final signedDx = _isRtl ? rawDx : -rawDx;
      final peak = math.max(
        _maxSwipeDistance,
        signedDx.clamp(0.0, double.infinity),
      );
      if (peak >= SwipeToReply._distance) {
        widget.onReply();
        HapticFeedback.selectionClick();
      }
    }
    _resetSwipe();
  }

  void _resetSwipe() {
    if (_swipeOffset != 0) {
      setState(() => _swipeOffset = 0);
    }
    _swipeStartPosition = null;
    _maxSwipeDistance = 0;
    _swipePointerId = null;
    _swipeLockedToHorizontal = false;
  }

  double _applySwipeResistance(double rawOffset, double maxOffset) {
    final abs = rawOffset.abs();
    if (abs <= 0) return 0;
    final norm = (abs / maxOffset).clamp(0.0, 1.0);
    const deadZone = 0.18;
    if (norm <= deadZone) {
      return rawOffset.sign * maxOffset * (norm * 0.08);
    }
    final t = ((norm - deadZone) / (1 - deadZone)).clamp(0.0, 1.0);
    final curved = t < 0.5
        ? 16 * math.pow(t, 5)
        : 1 - math.pow(-2 * t + 2, 5) / 2;
    const deadZoneEnd = 0.0144;
    return rawOffset.sign *
        maxOffset *
        (deadZoneEnd + curved * (1 - deadZoneEnd));
  }

  Widget _buildHint(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      alignment: AlignmentDirectional.centerEnd,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: scheme.primary.withValues(alpha: 0.08),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.l10n.chat_reply,
            style: TextStyle(
              color: scheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 6),
          Icon(Icons.reply, color: scheme.primary),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _isRtl = Directionality.of(context) == TextDirection.rtl;
    return Listener(
      onPointerDown: _handleSwipePointerDown,
      onPointerMove: _handleSwipePointerMove,
      onPointerUp: (event) => _handleSwipePointerUp(event.position),
      onPointerCancel: (_) => _resetSwipe(),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: _swipeOffset == 0
                ? const SizedBox.shrink()
                : Opacity(
                    opacity: _swipeOffset.abs() / SwipeToReply._distance,
                    child: _buildHint(context),
                  ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            transform: Matrix4.translationValues(_swipeOffset, 0, 0),
            curve: Curves.easeOut,
            child: widget.child,
          ),
        ],
      ),
    );
  }
}
