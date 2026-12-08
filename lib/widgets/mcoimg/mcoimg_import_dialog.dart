import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/l10n.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../services/mcoimg/mcoimg_optimizer.dart';
import '../../services/mcoimg/mcoimg_transport.dart';
import '../../theme/mesh_theme.dart';
import '../mesh_ui.dart';
import 'mcoimg_import_controller.dart';
import 'mcoimg_import_crop_view.dart';
import 'mcoimg_import_labels.dart';
import 'mcoimg_renderer.dart';
import 'mcoimg_transport_label.dart';

/// What the import screen ended with.
sealed class McoimgImportOutcome {
  const McoimgImportOutcome();
}

/// The user took the picture into the editor. [document] carries the
/// cropped original as its [McoimgEditorDocument.source]. [fits] is false
/// when it is still too big to send as is.
class McoimgImportAccepted extends McoimgImportOutcome {
  final McoimgEditorDocument document;

  /// The settings used, crop included, relative to the full picture.
  final McoimgImportSettings settings;
  final bool fits;

  const McoimgImportAccepted({
    required this.document,
    required this.settings,
    required this.fits,
  });
}

/// The user chose to send the picture as a photo (AEIC) instead.
class McoimgImportSendAsPhoto extends McoimgImportOutcome {
  const McoimgImportSendAsPhoto();
}

/// Opens the import screen for a decoded [source].
Future<McoimgImportOutcome?> showMcoimgImportDialog({
  required BuildContext context,
  required img.Image source,
  required McoimgTransportKind transport,
  required String? senderName,
  required int textBudgetBytes,
  int effectiveLimit = mcoimgEffectiveChannelDataLimit,
  int? spreadingFactor,
  int? bandwidthHz,
  int? codingRate,
  bool scoped = false,
  int pathBytes = 0,
  bool photoAvailable = false,
}) {
  return showDialog<McoimgImportOutcome>(
    context: context,
    builder: (context) => McoimgImportDialog(
      source: source,
      transport: transport,
      senderName: senderName,
      textBudgetBytes: textBudgetBytes,
      effectiveLimit: effectiveLimit,
      spreadingFactor: spreadingFactor,
      bandwidthHz: bandwidthHz,
      codingRate: codingRate,
      scoped: scoped,
      pathBytes: pathBytes,
      photoAvailable: photoAvailable,
    ),
  );
}

/// Full-screen import: crop, size, palette, scaling, dithering and
/// transparency, with the original beside the decoded result and the exact
/// byte cost. Pops a [McoimgImportOutcome], or null when closed.
class McoimgImportDialog extends StatefulWidget {
  const McoimgImportDialog({
    super.key,
    required this.source,
    required this.transport,
    required this.senderName,
    this.textBudgetBytes = 400,
    this.effectiveLimit = mcoimgEffectiveChannelDataLimit,
    this.spreadingFactor,
    this.bandwidthHz,
    this.codingRate,
    this.scoped = false,
    this.pathBytes = 0,
    this.photoAvailable = false,
    this.runner,
  });

  final img.Image source;
  final McoimgTransportKind transport;

  /// Radio name, or null while unknown (conservative budget).
  final String? senderName;
  final int textBudgetBytes;
  final int effectiveLimit;
  final int? spreadingFactor;
  final int? bandwidthHz;
  final int? codingRate;
  final bool scoped;
  final int pathBytes;

  /// Offer "Send as a photo instead" when the picture does not fit.
  final bool photoAvailable;

  /// Runs the optimizer; defaults to a worker isolate.
  final McoimgWorkerRunner? runner;

  @override
  State<McoimgImportDialog> createState() => _McoimgImportDialogState();
}

class _McoimgImportDialogState extends State<McoimgImportDialog> {
  static const List<(Color, String Function(AppLocalizations))> _backgrounds = [
    (Color(0xffffffff), _white),
    (Color(0xffc0c0c0), _lightGray),
    (Color(0xff606060), _darkGray),
    (Color(0xff000000), _black),
    (Color(0xffe03030), _red),
    (Color(0xff30a040), _green),
    (Color(0xff3050e0), _blue),
    (Color(0xfff0d020), _yellow),
  ];
  static String _white(AppLocalizations l) => l.mcoimg_colorWhite;
  static String _lightGray(AppLocalizations l) => l.mcoimg_colorLightGray;
  static String _darkGray(AppLocalizations l) => l.mcoimg_colorDarkGray;
  static String _black(AppLocalizations l) => l.mcoimg_colorBlack;
  static String _red(AppLocalizations l) => l.mcoimg_colorRed;
  static String _green(AppLocalizations l) => l.mcoimg_colorGreen;
  static String _blue(AppLocalizations l) => l.mcoimg_colorBlue;
  static String _yellow(AppLocalizations l) => l.mcoimg_colorYellow;

  McoimgWorkerTask<McoimgSourceStats>? _analysis;
  McoimgSourceStats? _stats;
  ui.Image? _uiImage;
  McoimgImportController? _controller;

  late McoimgCropRect _crop;
  McoimgCropAspect _aspectMode = McoimgCropAspect.original;
  int _longest = 32;
  PaletteProfile _profile = PaletteProfile.master16;
  McoimgResampleMode _resample = McoimgResampleMode.pixelArt;
  bool _dither = false;
  bool _fillBackground = false;
  Color _background = const Color(0xffffffff);
  int _thresholdPercent = 50;

  double get _sourceAspect => widget.source.width / widget.source.height;

  double? get _aspect => switch (_aspectMode) {
    McoimgCropAspect.original => _sourceAspect,
    McoimgCropAspect.square => 1,
    McoimgCropAspect.free => null,
  };

  McoimgBudgetTarget get _target => McoimgBudgetTarget(
    transport: widget.transport,
    senderName: widget.senderName,
    effectiveLimit: widget.effectiveLimit,
    textBudgetBytes: widget.textBudgetBytes,
    spreadingFactor: widget.spreadingFactor,
    bandwidthHz: widget.bandwidthHz,
    codingRate: widget.codingRate,
    scoped: widget.scoped,
    pathBytes: widget.pathBytes,
  );

  @override
  void initState() {
    super.initState();
    _crop = McoimgCropRect.full(widget.source.width, widget.source.height);
    final runner = widget.runner ?? runMcoimgWorker;
    final analysis = runner(mcoimgAnalyzeJob, widget.source);
    _analysis = analysis;
    analysis.result.then((stats) {
      if (!mounted || stats == null) return;
      _start(stats);
    }, onError: (Object _) => _start(null));
    mcoimgUiImageFrom(widget.source).then((image) {
      if (!mounted) {
        image.dispose();
        return;
      }
      setState(() => _uiImage = image);
    });
  }

  void _start(McoimgSourceStats? stats) {
    if (!mounted) return;
    final resolved =
        stats ??
        const McoimgSourceStats(
          hasTransparency: true,
          distinctColors: 513,
          exactProfile: null,
        );
    _resample = resolved.suggestedResample;
    _profile = resolved.exactProfile ?? PaletteProfile.master16;
    final longest = widget.source.width > widget.source.height
        ? widget.source.width
        : widget.source.height;
    var initial = 256;
    for (final preset in kMcoimgDimensionPresets) {
      if (preset >= longest) {
        initial = preset;
        break;
      }
    }
    // A photo starts small; pixel art keeps its own size.
    if (_resample == McoimgResampleMode.photo && initial > 64) initial = 64;
    _longest = initial;
    final controller = McoimgImportController(
      source: widget.source,
      target: _target,
      settings: _settings(),
      runner: widget.runner,
    )..addListener(_onControllerChanged);
    setState(() {
      _stats = resolved;
      _controller = controller;
    });
    controller.start();
  }

  void _onControllerChanged() {
    if (mounted) setState(() {});
  }

  McoimgImportSettings _settings() {
    final dims = mcoimgDimensionsFor(_longest, _crop.aspect);
    return McoimgImportSettings(
      width: dims.width,
      height: dims.height,
      profile: _profile,
      dither: _dither,
      alphaThreshold: (_thresholdPercent * 255 / 100).round(),
      compositeColor: _fillBackground ? _background : null,
      crop: _crop,
      resample: _resample,
    );
  }

  void _apply(VoidCallback change) {
    setState(change);
    _controller?.update(_settings());
  }

  @override
  void dispose() {
    _analysis?.cancel();
    _controller?.removeListener(_onControllerChanged);
    _controller?.dispose();
    _uiImage?.dispose();
    super.dispose();
  }

  void _accept() {
    final controller = _controller;
    final result = controller?.result;
    if (controller == null || result == null) return;
    controller.stop();
    final settings = controller.settings;
    final crop = _crop;
    final cropped = img.copyCrop(
      widget.source,
      x: crop.x.round(),
      y: crop.y.round(),
      width: crop.width.round().clamp(1, widget.source.width),
      height: crop.height.round().clamp(1, widget.source.height),
    );
    final document = result.document.copyWith(
      source: McoimgEditorSource(
        image: cropped,
        dither: settings.dither,
        alphaThreshold: settings.alphaThreshold,
        compositeColor: settings.compositeColor,
        smoothScaling: settings.resample == McoimgResampleMode.photo,
      ),
    );
    Navigator.of(context).pop(
      McoimgImportAccepted(
        document: document,
        settings: settings,
        fits: result.fits,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = _controller;
    return Dialog.fullscreen(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: const CloseButton(),
          title: Text(l10n.mcoimg_importTitle),
        ),
        body: controller == null || _stats == null
            ? const Center(child: CircularProgressIndicator())
            : Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: ListView(
                    padding: const EdgeInsets.only(bottom: 24),
                    children: [
                      ..._buildPreview(context, controller),
                      ..._buildCrop(context),
                      ..._buildQuality(context),
                      if (_stats!.hasTransparency)
                        ..._buildTransparency(context),
                    ],
                  ),
                ),
              ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: OverflowBar(
              alignment: MainAxisAlignment.end,
              spacing: 12,
              overflowSpacing: 8,
              overflowAlignment: OverflowBarAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.common_cancel),
                ),
                FilledButton(
                  onPressed: controller != null && controller.isCurrent
                      ? _accept
                      : null,
                  child: Text(l10n.mcoimg_useInEditor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildPreview(
    BuildContext context,
    McoimgImportController controller,
  ) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final result = controller.result;
    final shown = result?.shown;
    final uiImage = _uiImage;
    const previewSize = 150.0;

    Widget column(Widget child, String caption) => SizedBox(
      width: previewSize,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: previewSize,
            height: previewSize,
            child: Center(child: child),
          ),
          const SizedBox(height: 6),
          Text(
            caption,
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );

    final detailRows = <Widget>[];
    if (result != null && shown != null) {
      final document = result.document;
      detailRows.addAll([
        _DetailRow(
          label: l10n.mcoimg_size,
          value: l10n.mcoimg_dimensions(document.width, document.height),
        ),
        _DetailRow(
          label: l10n.mcoimg_palette,
          value: mcoimgPaletteName(l10n, document.profile),
        ),
        _DetailRow(
          label: l10n.mcoimg_format,
          value: l10n.mcoimg_formatValue(
            shown.version == McoimgVersion.v4 ? 'v4' : 'v3',
            mcoimgTransportLabel(l10n, shown.transport),
          ),
        ),
        _DetailRow(
          label: l10n.mcoimg_bytesLabel,
          value: shown.fits
              ? l10n.mcoimg_bytesUsed(shown.onTransportSize, shown.budget)
              : '${l10n.mcoimg_bytesUsed(shown.onTransportSize, shown.budget)}'
                    ' · ${l10n.mcoimg_bytesOver(shown.overage)}',
          valueColor: shown.fits ? null : scheme.error,
        ),
        _DetailRow(
          label: l10n.mcoimg_airtimeOnePacket,
          value: mcoimgFormatAirtime(l10n, shown.airtime),
        ),
      ]);
    }

    return [
      SectionHeader(l10n.mcoimg_importPreview),
      MeshCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 16,
              runSpacing: 12,
              children: [
                column(
                  uiImage == null
                      ? const SizedBox.shrink()
                      : McoimgCroppedSourceView(
                          image: uiImage,
                          crop: _crop,
                          maxSize: previewSize,
                          smooth: _resample == McoimgResampleMode.photo,
                        ),
                  l10n.mcoimg_importOriginal,
                ),
                column(
                  shown == null
                      ? const SizedBox.shrink()
                      : McoimgRender(
                          result: shown.preview,
                          maxSize: previewSize,
                        ),
                  l10n.mcoimg_importResult,
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (controller.pending)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.mcoimg_updatingPreview,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ...detailRows,
            if (result != null && result.usesAlternative)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l10n.mcoimg_usingProfileToFit(
                    mcoimgPaletteName(l10n, result.document.profile),
                    result.document.width,
                    result.document.height,
                  ),
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            if (controller.error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l10n.mcoimg_couldNotReadImage,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.error,
                  ),
                ),
              ),
          ],
        ),
      ),
      if (result != null && !result.fits && controller.isCurrent)
        _buildOverage(context, shown?.overage ?? 0),
      if (result != null &&
          controller.isCurrent &&
          (!result.fits || result.usesAlternative))
        _buildTryHarder(context, controller),
    ];
  }

  Widget _buildOverage(BuildContext context, int overage) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    return MeshCard(
      color: scheme.errorContainer,
      borderColor: scheme.error,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.error_outline,
                size: 24,
                color: scheme.onErrorContainer,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.mcoimg_tooBigTitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: scheme.onErrorContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l10n.mcoimg_tooBigBody(overage),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onErrorContainer,
            ),
          ),
          if (widget.photoAvailable) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.photo_outlined),
              label: Text(l10n.mcoimg_sendAsPhoto),
              onPressed: () {
                _controller?.stop();
                Navigator.of(context).pop(const McoimgImportSendAsPhoto());
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTryHarder(
    BuildContext context,
    McoimgImportController controller,
  ) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final running = controller.tryingHarder;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (running)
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
                    l10n.mcoimg_tryingHarder,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                TextButton(
                  onPressed: controller.cancelTryHarder,
                  child: Text(l10n.common_cancel),
                ),
              ],
            )
          else
            OutlinedButton.icon(
              icon: const Icon(Icons.auto_fix_high_outlined),
              label: Text(l10n.mcoimg_tryHarder),
              onPressed: controller.pending ? null : controller.tryHarder,
            ),
          const SizedBox(height: 4),
          Text(
            l10n.mcoimg_tryHarderHelp,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCrop(BuildContext context) {
    final l10n = context.l10n;
    final uiImage = _uiImage;
    final full = McoimgCropRect.full(widget.source.width, widget.source.height);
    return [
      SectionHeader(
        l10n.mcoimg_importCrop,
        trailing: TextButton(
          onPressed: _crop == full && _aspectMode == McoimgCropAspect.original
              ? null
              : () => _apply(() {
                  _aspectMode = McoimgCropAspect.original;
                  _crop = full;
                }),
          child: Text(l10n.mcoimg_cropReset),
        ),
      ),
      MeshCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<McoimgCropAspect>(
              segments: [
                ButtonSegment(
                  value: McoimgCropAspect.original,
                  label: MeshSegmentLabel(l10n.mcoimg_cropAspectOriginal),
                ),
                ButtonSegment(
                  value: McoimgCropAspect.square,
                  label: MeshSegmentLabel(l10n.mcoimg_cropAspectSquare),
                ),
                ButtonSegment(
                  value: McoimgCropAspect.free,
                  label: MeshSegmentLabel(l10n.mcoimg_cropAspectFree),
                ),
              ],
              selected: {_aspectMode},
              onSelectionChanged: (selection) => _apply(() {
                _aspectMode = selection.first;
                _crop = _crop.withAspect(_aspect);
              }),
            ),
            const SizedBox(height: 12),
            if (uiImage != null)
              McoimgCropView(
                image: uiImage,
                crop: _crop,
                aspect: _aspect,
                semanticLabel: l10n.mcoimg_cropAreaLabel,
                onChanged: (crop) => _apply(() => _crop = crop),
              ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _buildQuality(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final exact =
        _stats?.exactProfile == _profile &&
        _resample == McoimgResampleMode.pixelArt &&
        !_fillBackground;
    return [
      SectionHeader(l10n.mcoimg_importQuality),
      MeshCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<int>(
              initialValue: _longest,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.mcoimg_size),
              items: [
                for (final preset in kMcoimgDimensionPresets)
                  DropdownMenuItem(
                    value: preset,
                    child: Builder(
                      builder: (context) {
                        final dims = mcoimgDimensionsFor(preset, _crop.aspect);
                        return Text(
                          l10n.mcoimg_dimensions(dims.width, dims.height),
                        );
                      },
                    ),
                  ),
              ],
              onChanged: (value) {
                if (value == null) return;
                _apply(() => _longest = value);
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<PaletteProfile>(
              initialValue: _profile,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.mcoimg_palette),
              items: [
                for (final profile in kMcoimgImportProfiles)
                  DropdownMenuItem(
                    value: profile,
                    child: Text(
                      mcoimgPaletteName(l10n, profile),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (value) {
                if (value == null) return;
                _apply(() => _profile = value);
              },
            ),
            if (exact)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  l10n.mcoimg_paletteExact,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Text(l10n.mcoimg_scaling, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<McoimgResampleMode>(
              segments: [
                ButtonSegment(
                  value: McoimgResampleMode.pixelArt,
                  label: MeshSegmentLabel(l10n.mcoimg_scalingPixelArt),
                ),
                ButtonSegment(
                  value: McoimgResampleMode.photo,
                  label: MeshSegmentLabel(l10n.mcoimg_scalingPhoto),
                ),
              ],
              selected: {_resample},
              onSelectionChanged: (selection) =>
                  _apply(() => _resample = selection.first),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.mcoimg_scalingHelp,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.mcoimg_dither),
              value: _dither,
              onChanged: (value) => _apply(() => _dither = value),
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _buildTransparency(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    return [
      SectionHeader(
        l10n.mcoimg_transparency,
        description: l10n.mcoimg_transparencyHelp,
      ),
      MeshCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<bool>(
              segments: [
                ButtonSegment(
                  value: false,
                  label: MeshSegmentLabel(l10n.mcoimg_transparencyKeep),
                ),
                ButtonSegment(
                  value: true,
                  label: MeshSegmentLabel(l10n.mcoimg_transparencyFill),
                ),
              ],
              selected: {_fillBackground},
              onSelectionChanged: (selection) =>
                  _apply(() => _fillBackground = selection.first),
            ),
            const SizedBox(height: 12),
            if (!_fillBackground) ...[
              Text(
                l10n.mcoimg_transparencyThreshold(_thresholdPercent),
                style: theme.textTheme.bodyLarge,
              ),
              Slider(
                value: _thresholdPercent.toDouble(),
                min: 0,
                max: 95,
                divisions: 19,
                label: '$_thresholdPercent%',
                semanticFormatterCallback: (value) => '${value.round()}%',
                onChanged: (value) =>
                    setState(() => _thresholdPercent = value.round()),
                onChangeEnd: (value) =>
                    _apply(() => _thresholdPercent = value.round()),
              ),
            ] else ...[
              Text(
                l10n.mcoimg_backgroundColor,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (color, name) in _backgrounds)
                    _Swatch(
                      // The profile color the background actually becomes.
                      color: McoimgEditorDocument.colorOf(
                        _profile,
                        McoimgEditorDocument.nearestValue(_profile, color),
                      ),
                      label: name(l10n),
                      selected: _background == color,
                      selectedColor: scheme.primary,
                      onTap: () => _apply(() => _background = color),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    ];
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 12,
          children: [
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            Text(
              value,
              style: MeshTheme.mono(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: valueColor ?? scheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    required this.label,
    required this.selected,
    required this.selectedColor,
    required this.onTap,
  });

  final Color color;
  final String label;
  final bool selected;
  final Color selectedColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final checkColor = color.computeLuminance() > 0.5
        ? const Color(0xff000000)
        : const Color(0xffffffff);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Tooltip(
        message: label,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? selectedColor : scheme.outline,
                width: selected ? 3 : 1,
              ),
            ),
            child: selected
                ? Icon(Icons.check, size: 24, color: checkColor)
                : null,
          ),
        ),
      ),
    );
  }
}

/// Decodes an imported file off the UI isolate: file size cap, header
/// dimension check, first frame only, orientation applied. Null when the
/// file is refused; use [decodeMcoimgImportChecked] for the reason.
Future<img.Image?> decodeMcoimgImport(List<int> bytes) async =>
    (await decodeMcoimgImportChecked(bytes)).image;

/// Like [decodeMcoimgImport], with the reason a file was refused.
Future<McoimgImportDecodeResult> decodeMcoimgImportChecked(List<int> bytes) =>
    decodeMcoimgImportBytes(
      bytes is Uint8List ? bytes : Uint8List.fromList(bytes),
    );

/// Snackbar text for a refused import.
String mcoimgImportErrorText(
  AppLocalizations l10n,
  McoimgImportDecodeError? error,
) => switch (error) {
  McoimgImportDecodeError.fileTooLarge ||
  McoimgImportDecodeError.tooManyPixels => l10n.mcoimg_importTooLarge,
  _ => l10n.mcoimg_couldNotReadImage,
};
