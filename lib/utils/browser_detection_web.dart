import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

class BrowserDetection {
  static bool get hasWebSerial => web.window.navigator.has('serial');
  static bool get hasWebBluetooth => web.window.navigator.has('bluetooth');

  static final _finePointer = web.window.matchMedia('(pointer: fine)');
  static bool get hasFinePointer => _finePointer.matches;
}
