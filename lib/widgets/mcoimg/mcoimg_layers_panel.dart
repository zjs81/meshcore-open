import 'package:flutter/material.dart';

import '../../helpers/mcoimg/mcoimg_v4_model.dart';
import '../../l10n/l10n.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../theme/mesh_theme.dart';

/// Name and icon of a layer in the layers panel.
(IconData, String) mcoimgLayerLabel(
  BuildContext context,
  McoimgEditorDocument document,
  McoimgEditorLayer layer,
) {
  final l10n = context.l10n;
  switch (layer) {
    case McoimgEditorRasterLayer():
      return (Icons.grid_on, l10n.mcoimg_pixelLayer);
    case McoimgEditorFigureLayer(:final figureIndex):
      return switch (document.figures[figureIndex]) {
        MCOImageV4Dot() => (Icons.circle, l10n.mcoimg_toolDot),
        MCOImageV4Line() => (Icons.horizontal_rule, l10n.mcoimg_toolLine),
        MCOImageV4Rect() => (Icons.crop_square, l10n.mcoimg_toolRectangle),
        MCOImageV4Ellipse() => (Icons.circle_outlined, l10n.mcoimg_toolEllipse),
        MCOImageV4Path() => (Icons.polyline, l10n.mcoimg_toolPath),
        MCOImageV4Wave() => (Icons.gesture, l10n.mcoimg_toolWave),
        MCOImageV4Text(:final text) => (
          Icons.title,
          l10n.mcoimg_layerText(text.replaceAll('\n', ' ')),
        ),
        MCOImageV4Group() => (Icons.workspaces_outline, l10n.mcoimg_layerGroup),
        MCOImageV4RasterLayer() => (Icons.grid_on, l10n.mcoimg_pixelLayer),
      };
  }
}

/// Every layer of [document], top first, with select, visibility, reorder
/// and delete. Shown in a sheet on phones and beside the canvas on wide
/// screens.
class McoimgLayersPanel extends StatelessWidget {
  const McoimgLayersPanel({
    super.key,
    required this.document,
    required this.selectedPosition,
    required this.onSelect,
    required this.onToggleVisible,
    required this.onMove,
    required this.onDelete,
    this.shrinkWrap = false,
  });

  final McoimgEditorDocument document;

  /// Z-position of the selected layer.
  final int? selectedPosition;
  final ValueChanged<int> onSelect;
  final ValueChanged<int> onToggleVisible;

  /// Moves the layer at the first z-position to the second.
  final void Function(int from, int to) onMove;

  /// Deletes the figure at a z-position.
  final ValueChanged<int> onDelete;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final count = document.figures.length + 1;
    return ListView(
      shrinkWrap: shrinkWrap,
      padding: const EdgeInsets.only(bottom: 8),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Text(
            l10n.mcoimg_hiddenNotSent,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        for (var position = count - 1; position >= 0; position--)
          _row(context, position, count),
      ],
    );
  }

  Widget _row(BuildContext context, int position, int count) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final layer = document.layerAt(position);
    final (icon, label) = mcoimgLayerLabel(context, document, layer);
    final visible = switch (layer) {
      McoimgEditorRasterLayer() => document.rasterVisible,
      McoimgEditorFigureLayer(:final figureIndex) =>
        document.figures[figureIndex].visible,
    };
    final selected = position == selectedPosition;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Material(
        color: selected ? scheme.secondaryContainer : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              button: true,
              selected: selected,
              child: InkWell(
                borderRadius: BorderRadius.circular(MeshRadii.md),
                onTap: () => onSelect(position),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                    child: Row(
                      children: [
                        Icon(
                          icon,
                          size: 24,
                          color: selected
                              ? scheme.onSecondaryContainer
                              : scheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            label,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: visible ? null : scheme.onSurfaceVariant,
                              decoration: visible
                                  ? null
                                  : TextDecoration.lineThrough,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Wrap(
              alignment: WrapAlignment.end,
              children: [
                IconButton(
                  tooltip: visible
                      ? l10n.mcoimg_hideLayer
                      : l10n.mcoimg_showLayer,
                  onPressed: () => onToggleVisible(position),
                  icon: Icon(visible ? Icons.visibility : Icons.visibility_off),
                ),
                IconButton(
                  tooltip: l10n.mcoimg_bringForward,
                  onPressed: position < count - 1
                      ? () => onMove(position, position + 1)
                      : null,
                  icon: const Icon(Icons.arrow_upward),
                ),
                IconButton(
                  tooltip: l10n.mcoimg_sendBackward,
                  onPressed: position > 0
                      ? () => onMove(position, position - 1)
                      : null,
                  icon: const Icon(Icons.arrow_downward),
                ),
                if (layer is McoimgEditorFigureLayer)
                  IconButton(
                    tooltip: l10n.common_delete,
                    onPressed: () => onDelete(position),
                    icon: Icon(Icons.delete_outline, color: scheme.error),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
