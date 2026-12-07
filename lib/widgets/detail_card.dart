import 'package:flutter/material.dart';

import '../theme/mesh_theme.dart';
import 'mesh_ui.dart';

/// A row under a details header: a 20px icon, one mono line (ellipsized)
/// and a 24px chevron. The whole row opens [onTap]; [hint] names the page
/// (the key row opens Share Contact).
class DetailLinkRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final String hint;
  final VoidCallback onTap;

  const DetailLinkRow({
    super.key,
    required this.icon,
    required this.text,
    required this.hint,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return MergeSemantics(
      child: Semantics(
        button: true,
        hint: hint,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              children: [
                Icon(icon, size: 20, color: scheme.onSurfaceVariant),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: MeshTheme.mono(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: scheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right,
                  size: 24,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A label over a value in a [DetailCard].
class DetailCell {
  final String label;
  final String value;
  final String? sub;
  final bool monoSub;
  final bool wide;
  final Widget? trailing;

  /// Runs an action; [tapIcon] (a chevron unless set) ends the cell and
  /// [hint] names the action.
  final VoidCallback? onTap;
  final String? hint;
  final IconData tapIcon;

  /// While the action waits for the radio: the 18px spinner in place of
  /// [tapIcon], and taps are ignored.
  final bool busy;

  /// [value] is a note (such as "Tap to load"), not a value: body text in
  /// the secondary colour instead of mono.
  final bool placeholder;

  const DetailCell(
    this.label,
    this.value, {
    this.sub,
    this.monoSub = false,
    this.wide = false,
    this.trailing,
    this.onTap,
    this.hint,
    this.tapIcon = Icons.chevron_right,
    this.busy = false,
    this.placeholder = false,
  });
}

/// [DetailCell]s two to a row with lines between rows. A wide cell, or a
/// cell left alone on its row, spans both columns. [tail] goes under a line.
class DetailCard extends StatelessWidget {
  final List<DetailCell> cells;
  final bool twoColumns;
  final Widget? tail;

  const DetailCard({
    super.key,
    required this.cells,
    required this.twoColumns,
    this.tail,
  });

  @override
  Widget build(BuildContext context) {
    final rows = <List<DetailCell>>[];
    DetailCell? waiting;
    for (final cell in cells) {
      if (!twoColumns || cell.wide) {
        if (waiting != null) rows.add([waiting]);
        waiting = null;
        rows.add([cell]);
      } else if (waiting == null) {
        waiting = cell;
      } else {
        rows.add([waiting, cell]);
        waiting = null;
      }
    }
    if (waiting != null) rows.add([waiting]);
    return MeshCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, row) in rows.indexed) ...[
            if (i > 0) const Divider(height: 1),
            if (row.length == 1)
              _DetailCellView(row.first)
            else
              // Both cells as tall as the taller one, so an action icon
              // and its tap area span the row.
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: _DetailCellView(row[0])),
                    Expanded(child: _DetailCellView(row[1])),
                  ],
                ),
              ),
          ],
          if (tail != null) ...[
            if (rows.isNotEmpty) const Divider(height: 1),
            tail!,
          ],
        ],
      ),
    );
  }
}

class _DetailCellView extends StatelessWidget {
  final DetailCell cell;

  const _DetailCellView(this.cell);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final secondary = scheme.onSurfaceVariant;
    // One screen reader unit; a trailing button (the PIN eye) stays apart.
    final text = MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cell.label,
            style: theme.textTheme.bodyMedium?.copyWith(color: secondary),
          ),
          const SizedBox(height: 2),
          Text(
            cell.value,
            style: cell.placeholder
                ? theme.textTheme.bodyLarge?.copyWith(color: secondary)
                : MeshTheme.mono(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: scheme.onSurface,
                  ),
          ),
          if (cell.sub case final sub?) ...[
            const SizedBox(height: 2),
            Text(
              sub,
              style: cell.monoSub
                  ? MeshTheme.mono(fontSize: 12, color: secondary)
                  : theme.textTheme.bodySmall?.copyWith(color: secondary),
            ),
          ],
        ],
      ),
    );
    final trailing =
        cell.trailing ??
        (cell.busy
            ? const SizedBox.square(
                dimension: 20,
                child: Center(
                  child: SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              )
            : cell.onTap == null
            ? null
            : Icon(cell.tapIcon, size: 20, color: secondary));
    final content = Padding(
      padding: EdgeInsets.fromLTRB(16, 10, cell.trailing == null ? 16 : 4, 10),
      child: trailing == null
          ? text
          : Row(
              children: [
                Expanded(child: text),
                trailing,
              ],
            ),
    );
    if (cell.onTap == null) return content;
    return MergeSemantics(
      child: Semantics(
        button: true,
        enabled: cell.busy ? false : null,
        hint: cell.hint,
        child: InkWell(onTap: cell.busy ? null : cell.onTap, child: content),
      ),
    );
  }
}
