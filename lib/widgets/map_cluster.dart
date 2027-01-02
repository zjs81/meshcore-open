import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../theme/mesh_theme.dart';

/// Buckets [items] into ~64px screen cells at [zoom].
List<List<T>> groupByMapCell<T>(
  Iterable<T> items, {
  required double zoom,
  required LatLng Function(T item) point,
}) {
  final cellDeg = 360.0 / (256.0 * pow(2.0, zoom)) * 64.0;
  final cells = <(int, int), List<T>>{};
  for (final item in items) {
    final at = point(item);
    final key = (
      (at.latitude / cellDeg).floor(),
      (at.longitude / cellDeg).floor(),
    );
    (cells[key] ??= []).add(item);
  }
  return cells.values.toList();
}

/// A numbered circle standing for several nodes, at the middle of [points].
Marker buildMapClusterMarker({
  required List<LatLng> points,
  required VoidCallback onTap,
  Color color = MapPalette.cluster,
  bool showOnlineDot = false,
}) {
  final count = points.length;
  final numberColor =
      ThemeData.estimateBrightnessForColor(color) == Brightness.light
      ? Colors.black
      : MapPalette.markerOutline;
  double lat = 0, lon = 0;
  for (final point in points) {
    lat += point.latitude;
    lon += point.longitude;
  }
  final size = count >= 50
      ? 54.0
      : count >= 16
      ? 50.0
      : count >= 6
      ? 46.0
      : 42.0;
  return Marker(
    point: LatLng(lat / count, lon / count),
    width: size,
    height: size,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: Border.all(color: MapPalette.markerOutline, width: 3),
          boxShadow: const [
            BoxShadow(
              color: MapPalette.markerShadow,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        alignment: Alignment.center,
        // The marker has a fixed size; large text scales shrink to fit it.
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$count',
                style: MeshTheme.mono(
                  fontSize: count >= 100 ? 13 : 15,
                  fontWeight: FontWeight.w800,
                  color: numberColor,
                ),
              ),
              if (showOnlineDot)
                Container(
                  width: 7,
                  height: 7,
                  margin: const EdgeInsets.only(top: 1),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: MapPalette.online,
                    border: Border.all(
                      color: MapPalette.markerOutline,
                      width: 1,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
