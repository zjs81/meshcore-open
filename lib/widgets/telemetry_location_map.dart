import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../l10n/l10n.dart';
import '../models/app_settings.dart';
import '../models/contact.dart';
import '../services/app_settings_service.dart';
import '../services/map_tile_cache_service.dart';
import 'map_attribution.dart';
import '../screens/coordinate_map_screen.dart';
import '../theme/mesh_theme.dart';

class TelemetryLocationMap extends StatefulWidget {
  final double latitude;
  final double longitude;
  final String label;
  final int contactType;
  final String contactPublicKeyHex;

  /// Earlier positions, each drawn as a dot (History, with saved replies).
  final List<LatLng> dots;

  /// Earlier positions, oldest first, drawn as a line to the current one
  /// (Join the Dots).
  final List<LatLng> track;

  const TelemetryLocationMap({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.label,
    required this.contactType,
    required this.contactPublicKeyHex,
    this.dots = const [],
    this.track = const [],
  });

  @override
  State<TelemetryLocationMap> createState() => _TelemetryLocationMapState();
}

class _TelemetryLocationMapState extends State<TelemetryLocationMap> {
  static const double _initialZoom = 14.0;
  static const double _minZoom = 2.0;
  static const double _maxZoom = 18.0;

  final MapController _mapController = MapController();

  LatLng get _position => LatLng(widget.latitude, widget.longitude);

  /// Fits the earlier positions with the current one; without any, the
  /// map centres on the current one.
  CameraFit? get _fit => widget.dots.isEmpty
      ? null
      : CameraFit.bounds(
          bounds: LatLngBounds.fromPoints([...widget.dots, _position]),
          // Clear of the buttons on both sides.
          padding: const EdgeInsets.fromLTRB(72, 28, 72, 28),
          maxZoom: _initialZoom,
        );

  void _recenter() {
    final fit = _fit;
    if (fit == null) {
      _mapController.move(_position, _initialZoom);
    } else {
      _mapController.fitCamera(fit);
    }
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant TelemetryLocationMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.latitude == widget.latitude &&
        oldWidget.longitude == widget.longitude &&
        listEquals(oldWidget.dots, widget.dots)) {
      return;
    }
    // A new fix or another range of replies: show it all again.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _recenter();
    });
  }

  @override
  Widget build(BuildContext context) {
    final connector = context.watch<MeshCoreConnector>();
    final settingsService = context.watch<AppSettingsService>();
    final settings = settingsService.settings;
    final tileCache = context.read<MapTileCacheService>();
    final contacts = _filteredContacts(connector, settings);
    final isDesktop = _isDesktopPlatform(defaultTargetPlatform);

    // A strip rather than a square, so the values around it stay in view;
    // tall enough for the three buttons.
    return ClipRRect(
      borderRadius: BorderRadius.circular(MeshRadii.sm),
      child: SizedBox(
        width: double.infinity,
        height: 200,
        child: Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _position,
                initialZoom: _initialZoom,
                initialCameraFit: _fit,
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
                if (widget.track.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: [...widget.track, _position],
                        strokeWidth: 3,
                        color: MapPalette.batteryLow,
                        borderStrokeWidth: 1.5,
                        borderColor: MapPalette.markerOutline,
                      ),
                    ],
                  ),
                MarkerLayer(
                  markers: [
                    ...widget.dots.map(_buildDotMarker),
                    ...contacts.map(_buildContactMarker),
                    _buildTelemetryMarker(),
                    _buildLabelMarker(_position, widget.label),
                  ],
                ),
                const MapAttribution(),
              ],
            ),
            // Same places as the other maps: zoom and centre at the
            // top right, the filter at the top left.
            Positioned(
              top: 12,
              left: 12,
              child: CoordinateMapControlButton(
                icon: Icons.filter_list,
                tooltip: context.l10n.map_filterNodes,
                onPressed: () => _showFilterDialog(context, settingsService),
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: Column(
                children: [
                  CoordinateMapControlButton(
                    icon: Icons.add,
                    tooltip: context.l10n.map_zoomIn,
                    onPressed: () => _zoomBy(1),
                  ),
                  const SizedBox(height: 8),
                  CoordinateMapControlButton(
                    icon: Icons.remove,
                    tooltip: context.l10n.map_zoomOut,
                    onPressed: () => _zoomBy(-1),
                  ),
                  const SizedBox(height: 8),
                  CoordinateMapControlButton(
                    icon: Icons.my_location,
                    tooltip: context.l10n.map_centerMap,
                    onPressed: _recenter,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Contact> _filteredContacts(
    MeshCoreConnector connector,
    AppSettings settings,
  ) {
    final contacts = settings.mapShowDiscoveryContacts
        ? connector.allContacts
        : connector.allContacts.where((contact) => contact.isActive).toList();

    return contacts.where((contact) {
      if (!contact.hasLocation) return false;
      if (contact.publicKeyHex == widget.contactPublicKeyHex) return false;
      if (contact.type == advTypeChat) return settings.mapShowChatNodes;
      if (contact.type == advTypeRepeater) return settings.mapShowRepeaters;
      return settings.mapShowOtherNodes;
    }).toList();
  }

  Marker _buildTelemetryMarker() {
    return Marker(
      point: _position,
      width: 44,
      height: 44,
      child: IgnorePointer(
        child: _MarkerBubble(
          color: Colors.red,
          icon: _getNodeIcon(widget.contactType),
          size: 24,
        ),
      ),
    );
  }

  Marker _buildDotMarker(LatLng point) {
    return Marker(
      point: point,
      width: 12,
      height: 12,
      child: const IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: MapPalette.batteryLow,
            shape: BoxShape.circle,
            border: Border.fromBorderSide(
              BorderSide(color: MapPalette.markerOutline, width: 1.5),
            ),
          ),
        ),
      ),
    );
  }

  Marker _buildContactMarker(Contact contact) {
    return Marker(
      point: LatLng(contact.latitude!, contact.longitude!),
      width: 34,
      height: 34,
      child: IgnorePointer(
        child: _MarkerBubble(
          color: _getNodeColor(contact.type),
          icon: _getNodeIcon(contact.type),
          size: 18,
        ),
      ),
    );
  }

  Marker _buildLabelMarker(LatLng point, String label) {
    return Marker(
      point: point,
      width: 140,
      height: 24,
      alignment: Alignment.topCenter,
      child: IgnorePointer(
        child: Transform.translate(
          offset: const Offset(0, -24),
          child: FittedBox(
            fit: BoxFit.contain,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _zoomBy(double delta) {
    final camera = _mapController.camera;
    final nextZoom = (camera.zoom + delta).clamp(_minZoom, _maxZoom).toDouble();
    _mapController.move(camera.center, nextZoom);
  }

  bool _isDesktopPlatform(TargetPlatform platform) {
    return platform == TargetPlatform.linux ||
        platform == TargetPlatform.windows ||
        platform == TargetPlatform.macOS;
  }

  Color _getNodeColor(int type) {
    switch (type) {
      case advTypeChat:
        return Colors.blue;
      case advTypeRepeater:
        return Colors.green;
      case advTypeRoom:
        return Colors.purple;
      case advTypeSensor:
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData _getNodeIcon(int type) {
    switch (type) {
      case advTypeChat:
        return Icons.person;
      case advTypeRepeater:
        return Icons.router;
      case advTypeRoom:
        return Icons.meeting_room;
      case advTypeSensor:
        return Icons.sensors;
      default:
        return Icons.device_unknown;
    }
  }

  void _showFilterDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.map_filterNodes),
        content: SingleChildScrollView(
          child: Consumer<AppSettingsService>(
            builder: (consumerContext, service, child) {
              final settings = service.settings;
              // Reuse the global map filters so the telemetry preview and the
              // main map stay consistent without another settings model.
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CheckboxListTile(
                    title: Text(context.l10n.map_chatNodes),
                    value: settings.mapShowChatNodes,
                    onChanged: (value) {
                      service.setMapShowChatNodes(value ?? true);
                    },
                    contentPadding: EdgeInsets.zero,
                  ),
                  CheckboxListTile(
                    title: Text(context.l10n.map_repeaters),
                    value: settings.mapShowRepeaters,
                    onChanged: (value) {
                      service.setMapShowRepeaters(value ?? true);
                    },
                    contentPadding: EdgeInsets.zero,
                  ),
                  CheckboxListTile(
                    title: Text(context.l10n.map_otherNodes),
                    value: settings.mapShowOtherNodes,
                    onChanged: (value) {
                      service.setMapShowOtherNodes(value ?? true);
                    },
                    contentPadding: EdgeInsets.zero,
                  ),
                  CheckboxListTile(
                    title: Text(context.l10n.map_showDiscoveryContacts),
                    value: settings.mapShowDiscoveryContacts,
                    onChanged: (value) {
                      service.setMapShowDiscoveryContacts(value ?? true);
                    },
                    contentPadding: EdgeInsets.zero,
                  ),
                ],
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.l10n.common_close),
          ),
        ],
      ),
    );
  }
}

class _MarkerBubble extends StatelessWidget {
  final Color color;
  final IconData icon;
  final double size;

  const _MarkerBubble({
    required this.color,
    required this.icon,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(icon, color: Colors.white, size: size),
    );
  }
}
