import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_protocol.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../models/app_settings.dart';
import '../models/contact.dart';
import '../services/app_settings_service.dart';
import '../services/map_tile_cache_service.dart';
import '../theme/mesh_theme.dart';
import 'empty_state.dart';
import 'mesh_ui.dart';
import 'path_map_scaffold.dart';

/// A repeater-to-neighbor link with a resolved position, ready to draw.
/// [distanceMeters] is null when the repeater has no location, in which case
/// only the neighbor is shown: no link line and no link label.
class NeighborLink {
  final Contact neighbor;
  final LatLng point;
  final double snr;
  final int lastHeardSeconds;
  final double? distanceMeters;

  const NeighborLink({
    required this.neighbor,
    required this.point,
    required this.snr,
    required this.lastHeardSeconds,
    this.distanceMeters,
  });
}

/// Map of the logged-in repeater and its neighbors: a line per link and a
/// label next to each neighbor with its name, distance and SNR. A neighbor's
/// marker and line share its SNR colour. A label that fits on no side of its
/// marker is left out; tapping a neighbor highlights its link and shows its
/// details.
class NeighborsMapView extends StatefulWidget {
  final Contact repeater;
  final List<NeighborLink> links;
  final int? spreadingFactor;
  final int hiddenCount;

  /// Optional banner shown over the map, e.g. a partial-fetch notice.
  final String? notice;

  /// Optional action button shown inside the [notice] banner, e.g. retry the
  /// neighbors that have not been fetched yet.
  final String? retryLabel;
  final VoidCallback? onRetry;

  const NeighborsMapView({
    super.key,
    required this.repeater,
    required this.links,
    required this.spreadingFactor,
    required this.hiddenCount,
    this.notice,
    this.retryLabel,
    this.onRetry,
  });

  @override
  State<NeighborsMapView> createState() => _NeighborsMapViewState();
}

class _NeighborsMapViewState extends State<NeighborsMapView> {
  static const double _minZoom = 2.0;
  static const double _maxZoom = 18.0;
  static const double _singlePointZoom = 13.0;
  static const double _labelGap = 4.0;
  static const double _labelMargin = 2.0;
  static const double _neighborRadius = 17.0;
  static const double _repeaterRadius = 23.0;

  final MapController _mapController = MapController();
  MapCamera? _camera;
  String _fitSignature = '';
  String? _selectedKey;

  NeighborLink? get _selected => widget.links
      .where((link) => link.neighbor.publicKeyHex == _selectedKey)
      .firstOrNull;

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant NeighborsMapView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_fitSignature != _signature() && _allPoints.length > 1) {
      _fitSignature = _signature();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _fitCamera();
      });
    }
  }

  LatLng? get _repeaterPoint => widget.repeater.hasLocation
      ? LatLng(widget.repeater.latitude!, widget.repeater.longitude!)
      : null;

  List<LatLng> get _allPoints => [
    ?_repeaterPoint,
    ...widget.links.map((l) => l.point),
  ];

  String _signature() => Object.hashAll(
    _allPoints.map(
      (p) => Object.hash(
        p.latitude.toStringAsFixed(5),
        p.longitude.toStringAsFixed(5),
      ),
    ),
  ).toString();

  void _fitCamera() {
    final points = _allPoints;
    if (points.isEmpty) return;
    if (points.length == 1) {
      _mapController.move(points.first, _singlePointZoom);
      return;
    }
    final bounds = LatLngBounds.fromPoints(points);
    _mapController.fitCamera(
      CameraFit.bounds(
        bounds: bounds,
        padding: const EdgeInsets.all(56),
        maxZoom: 16,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tileCache = context.read<MapTileCacheService>();
    final settings = context.watch<AppSettingsService>().settings;
    final isImperial = settings.unitSystem == UnitSystem.imperial;
    final repeaterPoint = _repeaterPoint;
    final selected = _selected;

    if (widget.links.isEmpty) {
      return EmptyState(
        icon: Icons.map_outlined,
        title: l10n.neighbors_mapNoNeighborLocations,
      );
    }

    final points = _allPoints;
    if (_fitSignature.isEmpty && points.length > 1) {
      _fitSignature = _signature();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _fitCamera();
      });
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxHeight = MediaQuery.sizeOf(context).height * 0.75;
        final squareHeight = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : maxHeight;
        final mapHeight = squareHeight > maxHeight ? maxHeight : squareHeight;

        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: double.infinity,
              height: mapHeight,
              child: Stack(
                children: [
                  FlutterMap(
                    mapController: _mapController,
                    options: buildPathMapOptions(
                      initialCenter: repeaterPoint ?? widget.links.first.point,
                      initialZoom: _singlePointZoom,
                      bounds: points.length > 1
                          ? LatLngBounds.fromPoints(points)
                          : null,
                      minZoom: _minZoom,
                      maxZoom: _maxZoom,
                      onMapReady: () {
                        if (mounted) {
                          setState(() => _camera = _mapController.camera);
                        }
                      },
                      onTap: (_, _) => setState(() => _selectedKey = null),
                      onPositionChanged: (camera, hasGesture) {
                        if (mounted) setState(() => _camera = camera);
                      },
                    ),
                    children: [
                      tileCache.buildTileLayer(context),
                      if (repeaterPoint != null)
                        PolylineLayer(
                          polylines: [
                            for (final link in widget.links)
                              if (link != selected)
                                _buildLine(
                                  repeaterPoint,
                                  link,
                                  width: 2,
                                  alpha: selected == null ? 0.6 : 0.2,
                                ),
                            if (selected != null)
                              _buildLine(
                                repeaterPoint,
                                selected,
                                width: 5,
                                alpha: 1,
                              ),
                          ],
                        ),
                      MarkerLayer(
                        markers: [
                          if (repeaterPoint != null)
                            _buildRepeaterMarker(repeaterPoint),
                          for (final link in widget.links)
                            if (link != selected)
                              _buildNeighborMarker(
                                link,
                                faded: selected != null,
                              ),
                          if (selected != null) _buildNeighborMarker(selected),
                        ],
                      ),
                    ],
                  ),
                  if (_camera != null)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: LayoutBuilder(
                          builder: (context, inner) =>
                              _buildLabels(inner.biggest, isImperial, l10n),
                        ),
                      ),
                    ),
                  PathMapDesktopControls(
                    onZoomIn: () => zoomMapBy(
                      _mapController,
                      1,
                      minZoom: _minZoom,
                      maxZoom: _maxZoom,
                    ),
                    onZoomOut: () => zoomMapBy(
                      _mapController,
                      -1,
                      minZoom: _minZoom,
                      maxZoom: _maxZoom,
                    ),
                    onReset: _fitCamera,
                  ),
                  if (widget.notice != null)
                    Positioned(
                      top: 16,
                      right: 16,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: MeshPalette.bg1.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(MeshRadii.md),
                          border: Border.all(color: MeshPalette.line2),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                widget.retryLabel == null
                                    ? Icons.sync
                                    : Icons.cloud_off,
                                size: 15,
                                color: MeshPalette.warn,
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  widget.notice!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: MeshPalette.ink,
                                  ),
                                ),
                              ),
                              if (widget.retryLabel != null) ...[
                                const SizedBox(width: 4),
                                TextButton.icon(
                                  onPressed: widget.onRetry,
                                  icon: const Icon(Icons.refresh, size: 16),
                                  label: Text(widget.retryLabel!),
                                  style: TextButton.styleFrom(
                                    foregroundColor: MeshPalette.warn,
                                    visualDensity: VisualDensity.compact,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  if (selected != null)
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 16,
                      child: Center(
                        child: _buildDetails(selected, isImperial, l10n),
                      ),
                    )
                  else if (widget.hiddenCount > 0)
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 16,
                      child: Center(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: MeshPalette.bg1.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(MeshRadii.md),
                            border: Border.all(color: MeshPalette.line2),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.gps_off,
                                  size: 15,
                                  color: MeshPalette.warn,
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    l10n.neighbors_mapHiddenWithoutLocation(
                                      widget.hiddenCount,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: MeshPalette.ink,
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
              ),
            ),
          ),
        );
      },
    );
  }

  Polyline _buildLine(
    LatLng from,
    NeighborLink link, {
    required double width,
    required double alpha,
  }) => Polyline(
    points: [from, link.point],
    strokeWidth: width,
    color: MeshTheme.snrColor(
      link.snr,
      widget.spreadingFactor,
    ).withValues(alpha: alpha),
  );

  String? _distanceText(
    NeighborLink link,
    bool isImperial,
    AppLocalizations l10n,
  ) {
    final meters = link.distanceMeters;
    if (meters == null) return null;
    return isImperial
        ? '${(meters / 1609.34).toStringAsFixed(1)} ${l10n.units_mi}'
        : '${(meters / 1000).toStringAsFixed(1)} ${l10n.units_km}';
  }

  /// Places each neighbor's label in screen space above, below, right or left
  /// of its marker: the first side clear of all markers and earlier labels.
  /// The selected neighbor picks first.
  Widget _buildLabels(Size mapSize, bool isImperial, AppLocalizations l10n) {
    final camera = _camera!;
    final repeaterPoint = _repeaterPoint;
    final selected = _selected;
    final occupied = <Rect>[
      for (final link in widget.links)
        Rect.fromCircle(
          center: camera.latLngToScreenOffset(link.point),
          radius: _neighborRadius,
        ),
      if (repeaterPoint != null)
        Rect.fromCircle(
          center: camera.latLngToScreenOffset(repeaterPoint),
          radius: _repeaterRadius,
        ),
    ];
    final placed = <Widget>[];

    for (final link in [
      ?selected,
      ...widget.links.where((link) => link != selected),
    ]) {
      final center = camera.latLngToScreenOffset(link.point);
      if (!(Offset.zero & mapSize).contains(center)) continue;
      final distance = _distanceText(link, isImperial, l10n);
      final lines = [
        TextSpan(
          text: link.neighbor.name,
          style: MeshTheme.mono(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: MeshPalette.ink,
          ),
        ),
        TextSpan(
          style: MeshTheme.mono(fontSize: 12, color: MeshPalette.ink2),
          children: [
            if (distance != null) TextSpan(text: '$distance  '),
            TextSpan(
              text: '${link.snr.toStringAsFixed(1)} dB',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: MeshTheme.snrColor(link.snr, widget.spreadingFactor),
              ),
            ),
          ],
        ),
      ];
      final size = _measureSpans(lines, mapSize.width);
      final dx = _neighborRadius + _labelGap + size.width / 2;
      final dy = _neighborRadius + _labelGap + size.height / 2;
      final rect =
          [Offset(0, -dy), Offset(0, dy), Offset(dx, 0), Offset(-dx, 0)]
              .map(
                (offset) => _clampRect(
                  Rect.fromCenter(
                    center: center + offset,
                    width: size.width,
                    height: size.height,
                  ),
                  size,
                  mapSize,
                ),
              )
              .where((rect) => !_overlaps(rect, occupied))
              .firstOrNull;
      if (rect == null) continue;
      occupied.add(rect);
      placed.add(
        Positioned.fromRect(
          rect: rect,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: MeshPalette.bg.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(MeshRadii.xs),
              border: Border.all(color: MeshPalette.line, width: 0.5),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final line in lines)
                    Text.rich(
                      line,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Stack(children: placed);
  }

  Widget _buildDetails(
    NeighborLink link,
    bool isImperial,
    AppLocalizations l10n,
  ) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final distance = _distanceText(link, isImperial, l10n);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Material(
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 4, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      link.neighbor.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 12,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SignalBars(
                              snr: link.snr,
                              spreadingFactor: widget.spreadingFactor,
                            ),
                            const SizedBox(width: 4),
                            Text('${link.snr.toStringAsFixed(1)} dB'),
                          ],
                        ),
                        if (distance != null) Text(distance),
                        Text(
                          l10n.neighbors_heardAgo(
                            _fmtDuration(l10n, link.lastHeardSeconds + 0.0),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                tooltip: l10n.common_close,
                onPressed: () => setState(() => _selectedKey = null),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Rect _clampRect(Rect rect, Size size, Size mapSize) {
    final maxLeft = mapSize.width - size.width - _labelMargin;
    final maxTop = mapSize.height - size.height - _labelMargin;
    return Rect.fromLTWH(
      rect.left.clamp(_labelMargin, maxLeft),
      rect.top.clamp(_labelMargin, maxTop),
      size.width,
      size.height,
    );
  }

  bool _overlaps(Rect rect, List<Rect> occupied) {
    final inflated = rect.inflate(_labelGap / 2);
    return occupied.any((o) => o.overlaps(inflated));
  }

  /// Size of a label chip holding [spans], measured with the inherited style
  /// and text size that [Text.rich] draws them with.
  Size _measureSpans(List<TextSpan> spans, double mapWidth) {
    final style = DefaultTextStyle.of(context).style;
    final textScaler = MediaQuery.textScalerOf(context);
    final maxWidth = max(0.0, mapWidth - 8 - 2 * _labelMargin);
    var width = 0.0;
    var height = 0.0;
    for (final span in spans) {
      final painter = TextPainter(
        text: TextSpan(style: style, children: [span]),
        textDirection: TextDirection.ltr,
        textScaler: textScaler,
        maxLines: 1,
        ellipsis: '\u2026',
      )..layout(maxWidth: maxWidth);
      width = painter.width > width ? painter.width : width;
      height += painter.height;
      painter.dispose();
    }
    return Size(width + 8, height + 4);
  }

  Marker _buildRepeaterMarker(LatLng point) {
    return Marker(
      point: point,
      width: _repeaterRadius * 2,
      height: _repeaterRadius * 2,
      child: const IgnorePointer(
        // Not green: on this map that means a strong link.
        child: _MarkerBubble(
          color: MeshPalette.blue,
          icon: Icons.cell_tower,
          size: 24,
        ),
      ),
    );
  }

  Marker _buildNeighborMarker(NeighborLink link, {bool faded = false}) {
    final isRepeater = link.neighbor.type == advTypeRepeater;
    return Marker(
      point: link.point,
      width: 48,
      height: 48,
      child: Semantics(
        button: true,
        label: link.neighbor.name,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () =>
              setState(() => _selectedKey = link.neighbor.publicKeyHex),
          child: Center(
            child: Opacity(
              opacity: faded ? 0.5 : 1,
              child: SizedBox.square(
                dimension: _neighborRadius * 2,
                child: _MarkerBubble(
                  color: MeshTheme.snrColor(link.snr, widget.spreadingFactor),
                  icon: isRepeater ? Icons.router : Icons.person,
                  size: 18,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _fmtDuration(AppLocalizations l10n, double seconds) {
  if (seconds < 60) {
    return l10n.neighbors_durationSeconds(seconds.toStringAsFixed(1));
  }

  final int m = (seconds ~/ 60).toInt();
  final double s = seconds - (60 * m);

  if (m < 60) {
    return l10n.neighbors_durationMinutes(m, s.toStringAsFixed(0));
  }

  final int h = m ~/ 60;
  final int m2 = m % 60;

  if (h < 24) {
    return l10n.neighbors_durationHours(h, m2);
  }

  return l10n.neighbors_durationDays(h ~/ 24, h % 24);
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
