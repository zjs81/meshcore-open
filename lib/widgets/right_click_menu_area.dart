import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../utils/platform_info.dart';

/// Marks a widget whose right-click opens an app menu, so a desktop browser
/// does not open its own context menu over it. Text fields and empty space
/// keep the browser menu. Elsewhere [child] is returned as it is.
class RightClickMenuArea extends StatelessWidget {
  final Widget child;
  final bool enabled;
  final HitTestBehavior behavior;

  const RightClickMenuArea({
    super.key,
    required this.child,
    this.enabled = true,
    this.behavior = HitTestBehavior.deferToChild,
  });

  static bool _routeAdded = false;
  static bool _hit = false;
  static bool _kept = false;
  static bool _browserMenuOff = false;

  @visibleForTesting
  static bool get debugBrowserMenuOff => _browserMenuOff;

  /// Called from a pointer-down handler inside a marked widget: keeps the
  /// browser menu for this pointer.
  static void keepBrowserMenu() => _kept = true;

  // The global route runs after the hit widgets' listeners, so [_hit] tells
  // whether this pointer down landed on a marked widget. The browser menu
  // stays off until the next pointer down, so a `contextmenu` event after
  // pointer up (Windows) is still covered.
  static void _handlePointerEvent(PointerEvent event) {
    if (event is! PointerDownEvent) return;
    final off = _hit && !_kept && event.buttons & kSecondaryMouseButton != 0;
    _hit = false;
    _kept = false;
    if (off == _browserMenuOff) return;
    _browserMenuOff = off;
    if (!kIsWeb) return;
    if (off) {
      BrowserContextMenu.disableContextMenu();
    } else {
      BrowserContextMenu.enableContextMenu();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!enabled || !PlatformInfo.isDesktopBrowser) return child;
    if (!_routeAdded) {
      _routeAdded = true;
      GestureBinding.instance.pointerRouter.addGlobalRoute(_handlePointerEvent);
    }
    return Listener(
      behavior: behavior,
      onPointerDown: (_) => _hit = true,
      child: child,
    );
  }
}
