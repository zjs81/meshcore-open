import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../l10n/l10n.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../models/mcoimg/mcoimg_encoding_candidate.dart';
import '../../services/mcoimg/mcoimg_codec_service.dart';
import '../../services/mcoimg/mcoimg_optimizer.dart';
import '../../services/mcoimg/mcoimg_transport.dart';
import '../mesh_ui.dart';
import 'mcoimg_renderer.dart';
import 'mcoimg_transport_label.dart';

/// Everything needed to encode a document's candidates, sendable to an
/// isolate.
class McoimgCandidateRequest {
  final McoimgEditorDocument document;
  final McoimgSendContext sendContext;
  final MCOImage? flattenedV3;
  final int compressionLevel;

  const McoimgCandidateRequest({
    required this.document,
    required this.sendContext,
    this.flattenedV3,
    this.compressionLevel = mcoImageCompressionLevelHigh,
  });
}

/// What the send preview closed with.
sealed class McoimgPreviewChoice {
  const McoimgPreviewChoice();
}

/// Send this candidate.
class McoimgPreviewSend extends McoimgPreviewChoice {
  const McoimgPreviewSend(this.candidate);

  final McoimgEncodingCandidate candidate;
}

/// Shrink the drawing to fit one packet, then go back to the editor.
class McoimgPreviewOptimize extends McoimgPreviewChoice {
  const McoimgPreviewOptimize();
}

typedef McoimgCandidateBuilder =
    Future<List<McoimgEncodingCandidate>> Function(
      McoimgCandidateRequest request,
    );

List<McoimgEncodingCandidate> _encodeCandidates(
  McoimgCandidateRequest request,
) {
  return const McoimgCodecService().candidatesForDocument(
    document: request.document,
    sendContext: request.sendContext,
    flattenedV3: request.flattenedV3,
    compressionLevel: request.compressionLevel,
  )..sort(compareMcoimgCandidates);
}

/// Encodes [request]'s candidates at its compression level, sorted with the
/// automatic choice first. Runs on a background isolate on native platforms and
/// in-line on web, which has no isolates.
Future<List<McoimgEncodingCandidate>> buildMcoimgCandidates(
  McoimgCandidateRequest request,
) async {
  if (kIsWeb) return _encodeCandidates(request);
  return await runMcoimgWorker(_encodeCandidates, request).result ?? const [];
}

/// Send preview of the exact encoding that will be transmitted.
///
/// Shows the decoded preview, exact byte usage, whether it fits one packet and
/// the estimated local airtime. The Normal-level encoding can be sent as soon
/// as it is ready; a High-level encoding then keeps running in the background
/// (native only, it can take a long time) and replaces it when it finishes, if
/// the user has not sent yet. Leaving the sheet stops it. Candidates are rebuilt whenever [sendContext] returns
/// a different context after [changes] notifies (sender name, capabilities,
/// connection). Send needs a fitting candidate whose bytes decode back and a
/// context that can send. Pops a [McoimgPreviewChoice], or null to go back to
/// the editor.
class McoimgSendPreviewSheet extends StatefulWidget {
  const McoimgSendPreviewSheet({
    super.key,
    required this.document,
    required this.sendContext,
    this.changes,
    this.flatten,
    this.buildCandidates = buildMcoimgCandidates,
    this.title,
  });

  final McoimgEditorDocument document;
  final McoimgSendContext Function() sendContext;
  final Listenable? changes;

  /// Flattens a document with lines, shapes or text to a v3 raster, offered
  /// only as an explicit choice. Not called for pure raster documents.
  final Future<MCOImage?> Function()? flatten;

  final McoimgCandidateBuilder buildCandidates;
  final String? title;

  @override
  State<McoimgSendPreviewSheet> createState() => _McoimgSendPreviewSheetState();
}

class _McoimgSendPreviewSheetState extends State<McoimgSendPreviewSheet> {
  late McoimgSendContext _context;
  int _revision = 0;
  bool _pending = true;

  /// The High-level encoding is still running; Normal is already sendable.
  bool _improving = false;
  McoimgWorkerTask<List<McoimgEncodingCandidate>>? _task;
  List<McoimgEncodingCandidate> _candidates = const [];
  int? _selected;
  Future<MCOImage?>? _flattened;

  @override
  void initState() {
    super.initState();
    _context = widget.sendContext();
    if (!widget.document.isPureRaster && widget.flatten != null) {
      _flattened = widget.flatten!().catchError((_) => null);
    }
    widget.changes?.addListener(_onChanged);
    _rebuild();
  }

  @override
  void dispose() {
    widget.changes?.removeListener(_onChanged);
    _task?.cancel();
    super.dispose();
  }

  void _onChanged() {
    final next = widget.sendContext();
    if (next == _context) return;
    setState(() {
      _context = next;
      _pending = true;
    });
    _rebuild();
  }

  Future<void> _rebuild() async {
    final revision = ++_revision;
    final sendContext = _context;
    MCOImage? flattened;
    try {
      flattened = await _flattened;
    } catch (_) {
      flattened = null;
    }
    // The sheet may have closed, or a newer rebuild started, while flattening.
    if (!mounted || revision != _revision) return;
    _task?.cancel();
    _task = null;
    // High can take minutes and gives the same bytes in most cases, so it only
    // improves a result that is already sendable. On web it would run on the
    // UI thread, so it is skipped there.
    final levels = [
      mcoImageCompressionLevelNormal,
      if (!kIsWeb) mcoImageCompressionLevelHigh,
    ];
    for (final level in levels) {
      final request = McoimgCandidateRequest(
        document: widget.document,
        sendContext: sendContext,
        flattenedV3: flattened,
        compressionLevel: level,
      );
      final isLast = level == levels.last;
      if (!mounted || revision != _revision) return;
      List<McoimgEncodingCandidate>? candidates;
      try {
        candidates = await _build(request);
      } catch (_) {
        candidates = null;
      }
      if (!mounted || revision != _revision) return;
      // A first pass that failed, or whose worker died, shows "could not
      // encode" instead of spinning forever.
      if (candidates == null && level == levels.first) candidates = const [];
      if (candidates == null) {
        // Cancelled or failed while improving: keep the sendable result.
        setState(() => _improving = false);
        return;
      }
      final previous = _selected == null ? null : _candidates[_selected!];
      final keepEarlier =
          level != levels.first &&
          candidates.isNotEmpty &&
          _candidates.isNotEmpty &&
          !_isBetter(candidates, _candidates);
      setState(() {
        if (!keepEarlier) {
          _candidates = candidates!;
          _selected = _reselect(previous);
        }
        _pending = false;
        _improving = !isLast;
      });
    }
  }

  /// Runs the default builder in a worker the sheet can stop; injected
  /// builders (tests) are awaited as they are.
  Future<List<McoimgEncodingCandidate>?> _build(
    McoimgCandidateRequest request,
  ) {
    if (kIsWeb || !identical(widget.buildCandidates, buildMcoimgCandidates)) {
      return widget.buildCandidates(request);
    }
    final task = runMcoimgWorker(_encodeCandidates, request);
    _task = task;
    return task.result;
  }

  /// Whether [next] beats [current]: its automatic choice is smaller.
  static bool _isBetter(
    List<McoimgEncodingCandidate> next,
    List<McoimgEncodingCandidate> current,
  ) {
    return compareMcoimgCandidates(next.first, current.first) < 0;
  }

  /// Keeps the user's pick across rebuilds; otherwise the first candidate,
  /// unless it is a flatten choice, which is never selected automatically.
  int? _reselect(McoimgEncodingCandidate? previous) {
    if (previous != null) {
      final index = _candidates.indexWhere(
        (c) =>
            c.version == previous.version && c.flattened == previous.flattened,
      );
      if (index >= 0) return index;
    }
    if (_candidates.isEmpty || _candidates.first.flattened) return null;
    return 0;
  }

  String _choiceLabel(McoimgEncodingCandidate candidate) {
    final l10n = context.l10n;
    if (candidate.flattened) return l10n.mcoimg_flattenToV3;
    return l10n.mcoimg_versionSizeChoice(
      candidate.version == McoimgVersion.v4 ? 'v4' : 'v3',
      candidate.onTransportSize,
    );
  }

  String _formatAirtime(Duration duration) {
    final seconds = duration.inMicroseconds / Duration.microsecondsPerSecond;
    final text = seconds < 10
        ? seconds.toStringAsFixed(seconds < 1 ? 2 : 1)
        : seconds.round().toString();
    return context.l10n.imageSend_secondsValue(text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final candidate = _selected == null ? null : _candidates[_selected!];
    final canSend =
        !_pending &&
        candidate != null &&
        candidate.canSend &&
        _context.canSend &&
        candidate.transport == _context.transport;

    final notes = <String>[
      if (!_context.connected)
        l10n.mcoimg_radioDisconnected
      else if (_context.transport.isBinary && !_context.senderKnown)
        l10n.mcoimg_senderNameUnknown,
      if (!_pending && _candidates.isEmpty) l10n.mcoimg_encodeFailed,
      if (!_pending && candidate != null && !candidate.previewDecodes)
        l10n.mcoimg_previewFailed,
      if (candidate != null && candidate.flattened) l10n.mcoimg_flattenWarning,
      if (candidate != null && !candidate.flattened && !candidate.equivalent)
        l10n.mcoimg_conversionWarning,
    ];

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BottomSheetHeader(title: widget.title ?? l10n.mcoimg_sendTitle),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_candidates.length > 1)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (var i = 0; i < _candidates.length; i++)
                        ChoiceChip(
                          label: Text(_choiceLabel(_candidates[i])),
                          selected: _selected == i,
                          onSelected: _pending
                              ? null
                              : (_) => setState(() => _selected = i),
                        ),
                    ],
                  ),
                const SizedBox(height: 12),
                if (_pending || _improving)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      const SizedBox(width: 12),
                      Flexible(
                        child: Text(
                          _pending
                              ? l10n.mcoimg_encoding
                              : l10n.mcoimg_compressingFurther,
                        ),
                      ),
                    ],
                  ),
                if (candidate != null) ...[
                  const SizedBox(height: 12),
                  Center(
                    child: McoimgRender(
                      result: candidate.preview,
                      maxSize: 200,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _Row(
                    label: l10n.mcoimg_formatLabel(
                      candidate.version == McoimgVersion.v4 ? 'v4' : 'v3',
                    ),
                    value: mcoimgTransportLabel(l10n, candidate.transport),
                  ),
                  _Row(
                    label: l10n.mcoimg_size,
                    value: candidate.fits
                        ? l10n.mcoimg_bytesUsed(
                            candidate.onTransportSize,
                            candidate.budget,
                          )
                        : '${l10n.mcoimg_bytesUsed(candidate.onTransportSize, candidate.budget)}'
                              ' · ${l10n.mcoimg_bytesOver(candidate.overage)}',
                    valueColor: candidate.fits ? null : scheme.error,
                  ),
                  _Row(
                    label: l10n.imageSend_packetsLabel,
                    value: candidate.fits ? '1' : l10n.mcoimg_doesNotFit,
                    valueColor: candidate.fits ? null : scheme.error,
                  ),
                  _Row(
                    label: l10n.mcoimg_airtimeOnePacket,
                    value: candidate.airtime == null
                        ? l10n.mcoimg_airtimeUnknown
                        : _formatAirtime(candidate.airtime!),
                  ),
                ],
                for (final note in notes)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      note,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(l10n.mcoimg_keepEditing),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: canSend
                            ? () => Navigator.of(
                                context,
                              ).pop(McoimgPreviewSend(candidate))
                            : null,
                        child: Text(
                          candidate != null && !_pending && !candidate.fits
                              ? l10n.mcoimg_doesNotFit
                              : l10n.imageSend_send,
                        ),
                      ),
                    ),
                  ],
                ),
                if (!_pending && candidate != null && !candidate.fits) ...[
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () => Navigator.of(
                      context,
                    ).pop(const McoimgPreviewOptimize()),
                    icon: const Icon(Icons.compress),
                    label: Text(l10n.mcoimg_optimizeToFit),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyMedium?.copyWith(color: valueColor),
            ),
          ),
        ],
      ),
    );
  }
}
