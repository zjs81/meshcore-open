import 'package:flutter/material.dart';

import '../helpers/link_handler.dart';
import '../l10n/contact_localization.dart';
import '../l10n/l10n.dart';
import '../theme/mesh_theme.dart';
import '../widgets/mesh_ui.dart';
import 'coordinate_map_screen.dart';

/// A node's location: the map, ready to pan and zoom, with the name, the
/// coordinates, Copy and Open in maps under it, laid out like Share Contact.
class NodeLocationScreen extends StatelessWidget {
  final String name;

  /// `advType*` of the node.
  final int type;
  final double latitude;
  final double longitude;

  const NodeLocationScreen({
    super.key,
    required this.name,
    required this.type,
    required this.latitude,
    required this.longitude,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final coordinates =
        '${latitude.toStringAsFixed(5)}, ${longitude.toStringAsFixed(5)}';

    return CoordinateMapScreen(
      latitude: latitude,
      longitude: longitude,
      details: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Column(
              children: [
                Text(
                  name,
                  textAlign: TextAlign.center,
                  style: MeshTheme.mono(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  contactTypeLabel(l10n, type),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SectionHeader(l10n.location_coordinates),
          MeshCard(
            child: SelectableText(
              coordinates,
              textAlign: TextAlign.center,
              style: MeshTheme.mono(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: scheme.onSurface,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: () =>
                      LinkHandler.copyCoordinateLocation(context, coordinates),
                  icon: const Icon(Icons.content_copy, size: 18),
                  label: Text(l10n.common_copy),
                ),
                FilledButton.icon(
                  onPressed: () => LinkHandler.openCoordinateInExternalMaps(
                    context,
                    latitude,
                    longitude,
                  ),
                  icon: const Icon(Icons.open_in_new, size: 18),
                  label: Text(l10n.coordinate_openInMaps),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
