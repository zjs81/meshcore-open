import 'package:flutter/material.dart';

import '../widgets/mesh_ui.dart';

// showDismissibleSnackBar shows  a [SnackBar] with tap to dismiss
// all other properties are default and optional
// An error or warning [backgroundColor] becomes its container colour, and the
// text gets a colour that is readable on the background. A colour set on
// [content] itself wins.
// Returns its controller, or null when nothing was shown.
ScaffoldFeatureController<SnackBar, SnackBarClosedReason>?
showDismissibleSnackBar(
  BuildContext context, {
  Key? key,
  required Widget content,
  Color? backgroundColor,
  double? elevation,
  EdgeInsetsGeometry? margin,
  EdgeInsetsGeometry? padding,
  double? width,
  ShapeBorder? shape,
  HitTestBehavior? hitTestBehavior,
  SnackBarBehavior? behavior,
  SnackBarAction? action,
  double? actionOverflowThreshold,
  bool? showCloseIcon,
  Color? closeIconColor,
  Duration? duration,
  bool? persist,
  Animation<double>? animation,
  void Function()? onVisible,
  DismissDirection? dismissDirection,
  Clip? clipBehavior,
}) {
  // Callers often reach here after an async gap; the context may already be
  // unmounted, or deactivated (popped but not yet disposed) — ancestor
  // lookups on a deactivated element throw. Showing nothing is the right
  // outcome in both cases.
  if (!context.mounted) return null;
  var isActive = true;
  assert(() {
    isActive = (context as Element).debugIsActive;
    return true;
  }());
  if (!isActive) return null;
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return null;
  final scheme = Theme.of(context).colorScheme;
  final (background, foreground) = switch (backgroundColor) {
    null => (null, null),
    final color when color == scheme.error => (
      scheme.errorContainer,
      scheme.onErrorContainer,
    ),
    final color when color == scheme.tertiary => (
      scheme.tertiaryContainer,
      scheme.onTertiaryContainer,
    ),
    final color => (color, readableAccent(scheme.onSurface, color)),
  };
  // Replace rather than queue: rapid actions (adding ten contacts) would
  // otherwise leave a backlog the user has to dismiss one by one.
  messenger.clearSnackBars();
  return messenger.showSnackBar(
    SnackBar(
      key: key,
      content: GestureDetector(
        onTap: () => messenger.hideCurrentSnackBar(),
        child: DefaultTextStyle.merge(
          style: TextStyle(color: foreground),
          child: content,
        ),
      ),
      backgroundColor: background,
      elevation: elevation,
      margin: margin,
      padding: padding,
      width: width,
      shape: shape,
      hitTestBehavior: hitTestBehavior,
      behavior: behavior,
      action: action,
      actionOverflowThreshold: actionOverflowThreshold,
      showCloseIcon: showCloseIcon,
      closeIconColor: closeIconColor,
      duration: duration ?? const Duration(seconds: 4),
      persist: persist ?? false,
      animation: animation,
      onVisible: onVisible,
      dismissDirection: dismissDirection ?? DismissDirection.down,
      clipBehavior: clipBehavior ?? Clip.hardEdge,
    ),
  );
}
