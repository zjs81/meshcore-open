import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

/// Sets the installed web app's icon badge; 0 clears it. Browsers show it
/// only on an installed app, never in a normal tab.
Future<void> setWebAppBadge(int count) async {
  final navigator = web.window.navigator;
  // Firefox has no Badging API.
  if (!navigator.has('setAppBadge')) return;
  await (count > 0 ? navigator.setAppBadge(count) : navigator.clearAppBadge())
      .toDart;
}
