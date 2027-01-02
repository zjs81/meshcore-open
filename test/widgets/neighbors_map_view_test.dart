import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';
import 'package:meshcore_open/widgets/neighbors_map_view.dart';

Contact _repeater(int prefix, String name, double lat, double lon) => Contact(
  publicKey: Uint8List(32)..first = prefix,
  name: name,
  type: advTypeRepeater,
  pathLength: 0,
  path: Uint8List(0),
  latitude: lat,
  longitude: lon,
  lastSeen: DateTime.utc(2026),
);

void main() {
  for (final (scale, name) in [
    (1.0, 'Ridge'),
    (2.0, 'Ridge'),
    (2.0, 'A repeater with a very long name'),
  ]) {
    testWidgets('labels fit "$name" at ${scale}x text', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final settings = AppSettingsService();
      final neighbor = _repeater(2, name, 33.60, -112.02);
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: settings),
            ChangeNotifierProvider(
              create: (_) => MapTileCacheService(appSettingsService: settings),
            ),
          ],
          child: MaterialApp(
            theme: MeshTheme.dark(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(scale)),
              child: child!,
            ),
            home: Scaffold(
              body: NeighborsMapView(
                repeater: _repeater(1, 'Hill', 33.46, -111.65),
                spreadingFactor: 5,
                links: [
                  NeighborLink(
                    neighbor: neighbor,
                    point: const LatLng(33.60, -112.02),
                    snr: 0.5,
                    lastHeardSeconds: 46,
                    distanceMeters: 37000,
                  ),
                ],
                hiddenCount: 0,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(name), findsOneWidget);
      expect(find.textContaining('dB'), findsOneWidget);
      final line = tester
          .widget<PolylineLayer>(find.byType(PolylineLayer))
          .polylines
          .single;
      expect(line.color.withValues(alpha: 1), MeshPalette.warn);
      expect(tester.takeException(), isNull);

      final l10n = lookupAppLocalizations(const Locale('en'));
      final heard = find.text(
        l10n.neighbors_heardAgo(l10n.neighbors_durationSeconds('46.0')),
      );
      double lineWidth() => tester
          .widget<PolylineLayer>(find.byType(PolylineLayer))
          .polylines
          .single
          .strokeWidth;
      expect(heard, findsNothing);
      final thin = lineWidth();
      await tester.tap(find.byIcon(Icons.router));
      await tester.pumpAndSettle();
      expect(heard, findsOneWidget);
      expect(
        tester.widget<SignalBars>(find.byType(SignalBars)).spreadingFactor,
        5,
      );
      expect(lineWidth(), greaterThan(thin));
      expect(tester.takeException(), isNull);

      await tester.tap(find.byTooltip(l10n.common_close));
      await tester.pumpAndSettle();
      expect(heard, findsNothing);
      expect(lineWidth(), thin);
    });
  }
}
