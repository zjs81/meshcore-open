import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../helpers/link_handler.dart';
import '../l10n/l10n.dart';
import '../services/map_tile_cache_service.dart';
import '../widgets/map_attribution.dart';
import '../theme/mesh_theme.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/mesh_ui.dart';

/// Dedicated full-screen map centered on a tapped GPS coordinate.
class CoordinateMapScreen extends StatefulWidget {
  final double latitude;
  final double longitude;
  final String? label;

  /// Shown in place of the floating coordinates label and the app bar
  /// actions (a node's Location page): under the map, at most half the page,
  /// or beside it on a short page so the map keeps room for its buttons.
  final Widget? details;

  const CoordinateMapScreen({
    super.key,
    required this.latitude,
    required this.longitude,
    this.label,
    this.details,
  });

  @override
  State<CoordinateMapScreen> createState() => _CoordinateMapScreenState();
}

class _CoordinateMapScreenState extends State<CoordinateMapScreen> {
  static const double _initialZoom = 15.0;
  static const double _minZoom = 2.0;
  static const double _maxZoom = 18.0;

  final MapController _mapController = MapController();

  LatLng get _position => LatLng(widget.latitude, widget.longitude);

  String get _coordinateText => widget.label?.trim().isNotEmpty == true
      ? widget.label!.trim()
      : '${widget.latitude}, ${widget.longitude}';

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  void _zoomBy(double delta) {
    final camera = _mapController.camera;
    final nextZoom = (camera.zoom + delta).clamp(_minZoom, _maxZoom).toDouble();
    _mapController.move(camera.center, nextZoom);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final mapTheme = MeshMapTheme.of(context);
    final tileCache = context.read<MapTileCacheService>();
    final isDesktop =
        defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS;
    final labelSurface = scheme.surfaceContainerLow;
    final iconAccent = readableAccent(
      scheme.primary,
      labelSurface,
      minContrast: 3,
    );

    final map = Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: _position,
            initialZoom: _initialZoom,
            minZoom: _minZoom,
            maxZoom: _maxZoom,
            interactionOptions: InteractionOptions(
              flags: ~InteractiveFlag.rotate,
              scrollZoomOptions: ScrollZoomOptions.snap(
                zoomRate: isDesktop ? 0.012 : 0.005,
              ),
              cursorKeyboardRotationOptions:
                  CursorKeyboardRotationOptions.disabled(),
              keyboardOptions: isDesktop
                  ? const KeyboardOptions(
                      enableArrowKeysPanning: true,
                      enableWASDPanning: true,
                      enableRFZooming: true,
                    )
                  : const KeyboardOptions.disabled(),
            ),
          ),
          children: [
            tileCache.buildTileLayer(context),
            MarkerLayer(
              markers: [
                Marker(
                  point: _position,
                  width: 48,
                  height: 48,
                  child: IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: mapTheme.followsTheme
                            ? mapTheme.accent
                            : MapPalette.batteryLow,
                        border: Border.all(
                          color: MapPalette.markerOutline,
                          width: 3,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: MapPalette.markerShadow,
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.location_on,
                        color: MapPalette.markerOutline,
                        size: 26,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SafeArea(
              top: false,
              bottom: widget.details == null,
              child: const MapAttribution(),
            ),
          ],
        ),
        Positioned(
          top: 12,
          right: 12,
          child: Column(
            children: [
              CoordinateMapControlButton(
                icon: Icons.add,
                tooltip: l10n.map_zoomIn,
                onPressed: () => _zoomBy(1),
              ),
              const SizedBox(height: 8),
              CoordinateMapControlButton(
                icon: Icons.remove,
                tooltip: l10n.map_zoomOut,
                onPressed: () => _zoomBy(-1),
              ),
              const SizedBox(height: 8),
              CoordinateMapControlButton(
                icon: Icons.my_location,
                tooltip: l10n.map_centerMap,
                onPressed: () => _mapController.move(_position, _initialZoom),
              ),
            ],
          ),
        ),
        if (widget.details == null)
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: SafeArea(
              top: false,
              child: Material(
                color: labelSurface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(MeshRadii.md),
                  side: BorderSide(color: scheme.outlineVariant),
                ),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        color: iconAccent,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _coordinateText,
                          style: MeshTheme.mono(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: AdaptiveAppBarTitle(l10n.coordinateMap_title),
        actions: [
          if (widget.details == null) ...[
            IconButton(
              icon: const Icon(Icons.copy),
              tooltip: l10n.coordinate_copyLocation,
              onPressed: () =>
                  LinkHandler.copyCoordinateLocation(context, _coordinateText),
            ),
            IconButton(
              icon: const Icon(Icons.open_in_new),
              tooltip: l10n.coordinate_openInMaps,
              onPressed: () => LinkHandler.openCoordinateInExternalMaps(
                context,
                widget.latitude,
                widget.longitude,
              ),
            ),
          ],
        ],
      ),
      body: switch (widget.details) {
        null => map,
        final details => LayoutBuilder(
          builder: (context, constraints) {
            final panel = SingleChildScrollView(child: details);
            if (constraints.maxHeight < 400) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: map),
                  const VerticalDivider(width: 1),
                  SizedBox(
                    width: math.min(360, constraints.maxWidth / 2),
                    child: SafeArea(left: false, top: false, child: panel),
                  ),
                ],
              );
            }
            return Column(
              children: [
                Expanded(child: map),
                const Divider(height: 1),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: constraints.maxHeight / 2,
                  ),
                  child: SafeArea(top: false, child: panel),
                ),
              ],
            );
          },
        ),
      },
    );
  }
}

/// Zoom and recenter button floating over a full-screen map.
class CoordinateMapControlButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const CoordinateMapControlButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerLow,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MeshRadii.md),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: IconButton(
        icon: Icon(icon),
        tooltip: tooltip,
        onPressed: onPressed,
        iconSize: 22,
      ),
    );
  }
}
