import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';

import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/right_click_menu_area.dart';

void main() {
  Future<void> pump(
    WidgetTester tester, {
    bool enabled = true,
    bool keep = false,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              RightClickMenuArea(
                enabled: enabled,
                child: GestureDetector(
                  onSecondaryTap: () {},
                  child: Listener(
                    onPointerDown: keep
                        ? (_) => RightClickMenuArea.keepBrowserMenu()
                        : null,
                    child: const ColoredBox(
                      key: Key('row'),
                      color: Colors.blue,
                      child: SizedBox(width: 200, height: 60),
                    ),
                  ),
                ),
              ),
              const TextField(key: Key('field')),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> click(WidgetTester tester, String key, {int? buttons}) =>
      tester.tap(
        find.byKey(Key(key)),
        buttons: buttons ?? kPrimaryMouseButton,
        kind: PointerDeviceKind.mouse,
      );

  testWidgets(
    'desktop browser: the browser menu is off only for a right-click on a marked widget',
    (tester) async {
      PlatformInfo.debugIsWebOverride = true;
      PlatformInfo.debugFinePointerOverride = true;
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() {
        PlatformInfo.debugIsWebOverride = null;
        PlatformInfo.debugFinePointerOverride = null;
      });
      await pump(tester);

      await click(tester, 'row', buttons: kSecondaryMouseButton);
      expect(RightClickMenuArea.debugBrowserMenuOff, isTrue);
      await click(tester, 'field', buttons: kSecondaryMouseButton);
      expect(RightClickMenuArea.debugBrowserMenuOff, isFalse);
      await click(tester, 'row', buttons: kSecondaryMouseButton);
      expect(RightClickMenuArea.debugBrowserMenuOff, isTrue);
      await click(tester, 'row');
      expect(RightClickMenuArea.debugBrowserMenuOff, isFalse);

      await pump(tester, enabled: false);
      await click(tester, 'row', buttons: kSecondaryMouseButton);
      expect(RightClickMenuArea.debugBrowserMenuOff, isFalse);

      await pump(tester, keep: true);
      await click(tester, 'row', buttons: kSecondaryMouseButton);
      expect(RightClickMenuArea.debugBrowserMenuOff, isFalse);
      debugDefaultTargetPlatformOverride = null;
    },
  );

  testWidgets('a map marks right-clicks with its last layer', (tester) async {
    PlatformInfo.debugIsWebOverride = true;
    PlatformInfo.debugFinePointerOverride = true;
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() {
      PlatformInfo.debugIsWebOverride = null;
      PlatformInfo.debugFinePointerOverride = null;
    });
    var mapRightClicks = 0, markerRightClicks = 0, mapTaps = 0, markerTaps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: FlutterMap(
          options: MapOptions(
            initialCenter: const LatLng(0, 0),
            initialZoom: 5,
            onSecondaryTap: (_, _) => mapRightClicks++,
            onTap: (_, _) => mapTaps++,
          ),
          children: [
            MarkerLayer(
              markers: [
                Marker(
                  point: const LatLng(0, 0),
                  child: GestureDetector(
                    onSecondaryTap: () => markerRightClicks++,
                    onTap: () => markerTaps++,
                    child: const ColoredBox(
                      key: Key('marker'),
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
            const RightClickMenuArea(
              behavior: HitTestBehavior.translucent,
              child: SizedBox.expand(),
            ),
          ],
        ),
      ),
    );
    final marker = tester.getCenter(find.byKey(const Key('marker')));
    final empty = marker + const Offset(150, 150);
    for (final at in [marker, empty]) {
      await tester.tapAt(
        at,
        buttons: kSecondaryMouseButton,
        kind: PointerDeviceKind.mouse,
      );
      await tester.pump(const Duration(milliseconds: 500));
      expect(RightClickMenuArea.debugBrowserMenuOff, isTrue);
      await tester.tapAt(at, kind: PointerDeviceKind.mouse);
      await tester.pump(const Duration(milliseconds: 500));
    }
    expect(
      (markerRightClicks, mapRightClicks, markerTaps, mapTaps),
      (1, 1, 1, 1),
    );
    debugDefaultTargetPlatformOverride = null;
  });

  for (final (label, web, platform, fine) in [
    ('desktop app', false, TargetPlatform.macOS, true),
    ('mobile browser', true, TargetPlatform.android, false),
    (
      'desktop browser with a touch main pointer',
      true,
      TargetPlatform.macOS,
      false,
    ),
    ('Android app', false, TargetPlatform.android, false),
  ]) {
    testWidgets('$label: the marker adds nothing', (tester) async {
      PlatformInfo.debugIsWebOverride = web;
      PlatformInfo.debugFinePointerOverride = fine;
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() {
        PlatformInfo.debugIsWebOverride = null;
        PlatformInfo.debugFinePointerOverride = null;
      });
      await pump(tester);

      Widget? built;
      tester
          .element(find.byType(RightClickMenuArea))
          .visitChildElements((child) => built = child.widget);
      expect(built, isA<GestureDetector>());
      await click(tester, 'row', buttons: kSecondaryMouseButton);
      expect(RightClickMenuArea.debugBrowserMenuOff, isFalse);
      debugDefaultTargetPlatformOverride = null;
    });
  }
}
