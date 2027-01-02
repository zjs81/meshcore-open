import 'package:flutter/material.dart';

/// [StatTile]s two to a row (one at large text); a last odd tile spans.
class StatTileGrid extends StatelessWidget {
  final List<Widget> tiles;
  final bool twoColumns;

  const StatTileGrid({
    super.key,
    required this.tiles,
    required this.twoColumns,
  });

  /// Two columns unless the text is large for the width (about 1.5x on a
  /// phone, 1.3x on a 320dp one).
  static bool twoColumnsFor(BuildContext context) =>
      (MediaQuery.sizeOf(context).width - 32) /
          MediaQuery.textScalerOf(context).scale(1) >=
      240;

  @override
  Widget build(BuildContext context) {
    final step = twoColumns ? 2 : 1;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < tiles.length; i += step) ...[
            if (i > 0) const SizedBox(height: 8),
            if (step == 1 || i + 1 == tiles.length)
              tiles[i]
            else
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: tiles[i]),
                    const SizedBox(width: 8),
                    Expanded(child: tiles[i + 1]),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}
