import 'package:flutter/material.dart';

import '../../models/mcoimg/mcoimg_encoding_candidate.dart';
import '../../services/mcoimg/mcoimg_transport.dart';
import 'mcoimg_renderer.dart';

/// A selectable candidate plus a human label for the picker.
class McoimgSendChoice {
  final McoimgEncodingCandidate candidate;
  final String label;

  const McoimgSendChoice({required this.candidate, required this.label});
}

/// Bottom-sheet preview of the exact encoding that will be transmitted.
///
/// Shows the decoded preview, exact on-transport byte usage, packet count (one)
/// and estimated local airtime. Send is disabled while any shown candidate is
/// oversized, and the sheet never offers a multi-packet send.
class McoimgSendPreviewSheet extends StatefulWidget {
  const McoimgSendPreviewSheet({
    super.key,
    required this.choices,
    this.title = 'Send MCOimg',
  });

  final List<McoimgSendChoice> choices;
  final String title;

  @override
  State<McoimgSendPreviewSheet> createState() => _McoimgSendPreviewSheetState();
}

class _McoimgSendPreviewSheetState extends State<McoimgSendPreviewSheet> {
  int _selected = 0;

  McoimgSendChoice get _choice => widget.choices[_selected];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final candidate = _choice.candidate;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            if (widget.choices.length > 1)
              Wrap(
                spacing: 8,
                children: [
                  for (var i = 0; i < widget.choices.length; i++)
                    ChoiceChip(
                      label: Text(widget.choices[i].label),
                      selected: _selected == i,
                      onSelected: (_) => setState(() => _selected = i),
                    ),
                ],
              ),
            const SizedBox(height: 12),
            Center(
              child: McoimgRender(result: candidate.preview, maxSize: 200),
            ),
            const SizedBox(height: 16),
            _Row(
              label: candidate.version == McoimgVersion.v4
                  ? 'MCOimg v4'
                  : 'MCOimg v3',
              value: candidate.transportLabel,
            ),
            _Row(
              label: 'Size',
              value: '${candidate.onTransportSize} / ${candidate.budget} bytes',
            ),
            _Row(label: 'Packets', value: '1'),
            _Row(
              label: 'Airtime',
              value: candidate.airtime == null
                  ? 'unknown'
                  : _formatDuration(candidate.airtime!),
            ),
            if (!candidate.equivalent)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'This encoding converts the drawing; colors or editability '
                  'may change.',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      MaterialLocalizations.of(context).cancelButtonLabel,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: candidate.fits
                        ? () => Navigator.of(context).pop(candidate)
                        : null,
                    child: Text(candidate.fits ? 'Send' : 'Does not fit'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

String _formatDuration(Duration duration) {
  if (duration.inMilliseconds < 1000) {
    return '${duration.inMilliseconds} ms';
  }
  return '${(duration.inMilliseconds / 1000).toStringAsFixed(1)} s';
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: theme.textTheme.bodyMedium),
          Text(value, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
