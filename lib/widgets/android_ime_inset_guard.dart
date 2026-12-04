import 'package:flutter/widgets.dart';

import '../utils/platform_info.dart';

/// Drops a keyboard inset that Android kept after the keyboard closed.
///
/// On Flutter 3.47, `ImeSyncDeferringInsetsCallback` re-dispatches the last
/// open-keyboard insets when the IME animation that runs as the activity
/// resumes captures no final insets. A [Scaffold] with the default
/// `resizeToAvoidBottomInset` then keeps a keyboard-sized hole.
///
/// [AppLifecycleState.hidden] and [AppLifecycleState.paused] mean the
/// activity has stopped. An editable focused then is unfocused, so resume
/// does not ask for the IME again, and a bottom inset is ignored until an
/// editable is focused once more. The navigation-bar padding that the stale
/// inset had consumed is put back, so the composer sits above the system
/// bar instead of under it. [AppLifecycleState.inactive] is left alone:
/// that is a shade, a dialog, or a transient pause some keyboards emit while
/// the field is still in use.
///
/// Desktop and web are unchanged. Their focus manager already suspends and
/// restores focus across an app switch, and this guard does not run there.
class AndroidImeInsetGuard extends StatefulWidget {
  final Widget? child;

  const AndroidImeInsetGuard({super.key, this.child});

  @override
  State<AndroidImeInsetGuard> createState() => _AndroidImeInsetGuardState();
}

class _AndroidImeInsetGuardState extends State<AndroidImeInsetGuard>
    with WidgetsBindingObserver {
  /// Set when we dismissed the IME because the activity stopped.
  bool _dismissedForStop = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    FocusManager.instance.addListener(_onFocus);
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_onFocus);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!PlatformInfo.isAndroid) return;
    if (state != AppLifecycleState.hidden &&
        state != AppLifecycleState.paused) {
      return;
    }
    if (!_editableHasPrimaryFocus()) return;
    _dismissedForStop = true;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {});
  }

  void _onFocus() {
    if (!_dismissedForStop || !mounted || !_editableHasPrimaryFocus()) return;
    setState(() => _dismissedForStop = false);
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final suppress = _dismissedForStop && !_editableHasPrimaryFocus();
    final data = suppress ? _withoutStaleBottomInset(media) : media;
    return MediaQuery(
      data: data,
      child: widget.child ?? const SizedBox.shrink(),
    );
  }
}

/// A stale IME inset also zeroes [MediaQueryData.padding] on that edge.
/// Putting [MediaQueryData.viewPadding] back lets [SafeArea] clear the
/// navigation bar.
MediaQueryData _withoutStaleBottomInset(MediaQueryData media) {
  final paddingBottom = media.viewPadding.bottom > media.padding.bottom
      ? media.viewPadding.bottom
      : media.padding.bottom;
  return media.copyWith(
    viewInsets: media.viewInsets.copyWith(bottom: 0),
    padding: media.padding.copyWith(bottom: paddingBottom),
  );
}

/// Whether the primary focus is an [EditableText].
///
/// The focus node is attached to the [Focus] inside [EditableText], so the
/// editable state is an ancestor of the focus context.
bool _editableHasPrimaryFocus() {
  final focus = FocusManager.instance.primaryFocus;
  final context = focus?.context;
  if (focus == null || !focus.hasFocus || context == null) return false;
  if (context is StatefulElement && context.state is EditableTextState) {
    return true;
  }
  return context.findAncestorStateOfType<EditableTextState>() != null;
}
