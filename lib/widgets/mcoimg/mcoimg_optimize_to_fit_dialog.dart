import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../l10n/l10n.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../services/mcoimg/mcoimg_optimizer.dart';
import '../../theme/mesh_theme.dart';
import 'mcoimg_import_labels.dart';
import 'mcoimg_renderer.dart';

/// Optimize to fit: shows the drawing as it is now beside versions that fit
/// in one packet. Returns the version the user picked, or null. The drawing
/// is never changed without that choice; the caller records the returned
/// document as an undoable edit.
Future<McoimgEditorDocument?> showMcoimgOptimizeToFitDialog({
  required BuildContext context,
  required McoimgEditorDocument document,
  required McoimgBudgetTarget target,
  McoimgWorkerRunner? runner,
}) {
  return showDialog<McoimgEditorDocument>(
    context: context,
    builder: (context) => McoimgOptimizeToFitDialog(
      document: document,
      target: target,
      runner: runner,
    ),
  );
}

class McoimgOptimizeToFitDialog extends StatefulWidget {
  const McoimgOptimizeToFitDialog({
    super.key,
    required this.document,
    required this.target,
    this.runner,
  });

  final McoimgEditorDocument document;
  final McoimgBudgetTarget target;

  /// Runs the search; defaults to a worker isolate.
  final McoimgWorkerRunner? runner;

  @override
  State<McoimgOptimizeToFitDialog> createState() =>
      _McoimgOptimizeToFitDialogState();
}

class _McoimgOptimizeToFitDialogState extends State<McoimgOptimizeToFitDialog> {
  McoimgWorkerTask<McoimgFitResult>? _task;
  McoimgFitResult? _result;
  Object? _error;
  int? _selected;

  @override
  void initState() {
    super.initState();
    final runner = widget.runner ?? runMcoimgWorker;
    final task = runner(
      mcoimgOptimizeToFitJob,
      McoimgFitRequest(document: widget.document, target: widget.target),
    );
    _task = task;
    task.result.then(
      (result) {
        if (!mounted || result == null) return;
        setState(() {
          _task = null;
          _result = result;
          _selected = result.alternatives.isEmpty ? null : 0;
        });
      },
      onError: (Object error) {
        if (!mounted) return;
        setState(() {
          _task = null;
          _error = error;
        });
      },
    );
  }

  @override
  void dispose() {
    // Closing the dialog stops the search.
    _task?.cancel();
    super.dispose();
  }

  String _caption(AppLocalizations l10n, McoimgFitAlternative alternative) {
    final document = alternative.document;
    final palette = mcoimgPaletteName(l10n, document.profile);
    return switch (alternative.change) {
      McoimgFitChange.exactPalette => l10n.mcoimg_fitExactPalette,
      McoimgFitChange.palette => l10n.mcoimg_fitPalette(palette),
      McoimgFitChange.size => l10n.mcoimg_fitSize(
        document.width,
        document.height,
      ),
      McoimgFitChange.sizeAndPalette => l10n.mcoimg_fitSizeAndPalette(
        document.width,
        document.height,
        palette,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final result = _result;
    final current = result?.current;
    final alternatives = result?.alternatives ?? const <McoimgFitAlternative>[];
    final selected = _selected;

    return AlertDialog(
      title: Text(l10n.mcoimg_optimizeToFit),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.mcoimg_optimizeToFitHelp,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              if (result == null && _error == null)
                Row(
                  children: [
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.mcoimg_fitSearching,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              if (_error != null)
                Text(
                  l10n.mcoimg_fitNone,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.error,
                  ),
                ),
              if (result != null)
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    if (current != null)
                      _Tile(
                        preview: McoimgRender(
                          result: current.preview,
                          maxSize: _Tile.previewSize,
                        ),
                        caption: l10n.mcoimg_optimizeToFitCurrent,
                        figures:
                            '${l10n.mcoimg_bytesUsed(current.onTransportSize, current.budget)}'
                            '\n${l10n.mcoimg_bytesOver(current.overage)}',
                        figuresColor: scheme.error,
                      ),
                    for (var i = 0; i < alternatives.length; i++)
                      _Tile(
                        preview: McoimgRender(
                          result: alternatives[i].candidate.preview,
                          maxSize: _Tile.previewSize,
                        ),
                        caption: _caption(l10n, alternatives[i]),
                        figures: l10n.mcoimg_bytesUsed(
                          alternatives[i].candidate.onTransportSize,
                          alternatives[i].candidate.budget,
                        ),
                        selected: selected == i,
                        onTap: () => setState(() => _selected = i),
                      ),
                  ],
                ),
              if (result != null && alternatives.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    l10n.mcoimg_fitNone,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.common_cancel),
        ),
        FilledButton(
          onPressed: selected == null
              ? null
              : () =>
                    Navigator.of(context).pop(alternatives[selected].document),
          child: Text(l10n.mcoimg_useThisVersion),
        ),
      ],
    );
  }
}

/// A selectable preview tile: 3px primary border and a check badge when
/// selected, caption and byte figures underneath.
class _Tile extends StatelessWidget {
  const _Tile({
    required this.preview,
    required this.caption,
    required this.figures,
    this.figuresColor,
    this.selected = false,
    this.onTap,
  });

  static const double previewSize = 112;

  final Widget preview;
  final String caption;
  final String figures;
  final Color? figuresColor;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tile = SizedBox(
      width: previewSize + 16,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Container(
                width: previewSize + 16,
                height: previewSize + 16,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(MeshRadii.sm),
                  border: Border.all(
                    color: selected ? scheme.primary : scheme.outlineVariant,
                    width: selected ? 3 : 1,
                  ),
                ),
                child: preview,
              ),
              if (selected)
                Positioned(
                  top: 4,
                  right: 4,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: scheme.primary,
                    child: Icon(Icons.check, size: 18, color: scheme.onPrimary),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            caption,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: selected ? FontWeight.w600 : null,
            ),
          ),
          Text(
            figures,
            textAlign: TextAlign.center,
            style: MeshTheme.mono(
              fontSize: 12,
              color: figuresColor ?? scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return MergeSemantics(child: tile);
    return Semantics(
      button: true,
      selected: selected,
      label: caption,
      child: InkWell(
        borderRadius: BorderRadius.circular(MeshRadii.sm),
        onTap: onTap,
        child: tile,
      ),
    );
  }
}
