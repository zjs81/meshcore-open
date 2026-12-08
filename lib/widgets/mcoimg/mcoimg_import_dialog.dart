import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../services/mcoimg/mcoimg_optimizer.dart';
import '../../services/mcoimg/mcoimg_transport.dart';
import 'mcoimg_renderer.dart';

/// Import + optimization dialog: crop/dimension, palette, dithering and
/// transparency controls with a decode-accurate preview and exact byte cost.
///
/// Returns the accepted [McoimgEditorDocument] via [Navigator.pop].
class McoimgImportDialog extends StatefulWidget {
  const McoimgImportDialog({
    super.key,
    required this.source,
    required this.transport,
    required this.senderName,
    this.textBudgetBytes = 400,
    this.spreadingFactor,
    this.bandwidthHz,
    this.codingRate,
  });

  final img.Image source;
  final McoimgTransportKind transport;
  final String senderName;
  final int textBudgetBytes;
  final int? spreadingFactor;
  final int? bandwidthHz;
  final int? codingRate;

  @override
  State<McoimgImportDialog> createState() => _McoimgImportDialogState();
}

class _McoimgImportDialogState extends State<McoimgImportDialog> {
  static const McoimgOptimizer _optimizer = McoimgOptimizer();

  late McoimgImportSettings _settings;
  McoimgOptimizationResult? _result;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final initial = _initialSize(widget.source);
    _settings = McoimgImportSettings(
      width: initial,
      height: initial,
      profile: PaletteProfile.master16,
    );
    _run();
  }

  int _initialSize(img.Image source) {
    final longest = source.width > source.height ? source.width : source.height;
    for (final preset in kMcoimgDimensionPresets) {
      if (preset >= longest) return preset;
    }
    return 256;
  }

  Future<void> _run() async {
    setState(() => _busy = true);
    final result = _optimizer.optimize(
      source: widget.source,
      requested: _settings,
      transport: widget.transport,
      senderName: widget.senderName,
      textBudgetBytes: widget.textBudgetBytes,
      spreadingFactor: widget.spreadingFactor,
      bandwidthHz: widget.bandwidthHz,
      codingRate: widget.codingRate,
      // Rapid feedback: Normal is an order of magnitude faster than High and
      // is what the interactive dialog should use.
      compressionLevel: mcoImageCompressionLevelNormal,
    );
    if (!mounted) return;
    setState(() {
      _result = result;
      _busy = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final result = _result;
    final best = result?.best;
    return AlertDialog(
      title: const Text('Import image'),
      content: SizedBox(
        width: 340,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (best != null)
                Center(child: McoimgRender(result: best.preview, maxSize: 180)),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                key: ValueKey('size-${_settings.width}'),
                initialValue: _settings.width,
                decoration: const InputDecoration(labelText: 'Size'),
                items: [
                  for (final preset in kMcoimgDimensionPresets)
                    DropdownMenuItem(
                      value: preset,
                      child: Text('$preset × ${_aspectHeight(preset)}'),
                    ),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  _settings = _settings.copyWith(
                    width: value,
                    height: _aspectHeight(value),
                  );
                  _run();
                },
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<PaletteProfile>(
                key: ValueKey('profile-${_settings.profile}'),
                initialValue: _settings.profile,
                decoration: const InputDecoration(labelText: 'Palette'),
                items: const [
                  DropdownMenuItem(
                    value: PaletteProfile.mono,
                    child: Text('Monochrome'),
                  ),
                  DropdownMenuItem(
                    value: PaletteProfile.master8,
                    child: Text('Master 8'),
                  ),
                  DropdownMenuItem(
                    value: PaletteProfile.master16,
                    child: Text('Master 16'),
                  ),
                  DropdownMenuItem(
                    value: PaletteProfile.master32,
                    child: Text('Master 32'),
                  ),
                  DropdownMenuItem(
                    value: PaletteProfile.master64,
                    child: Text('Master 64'),
                  ),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  _settings = _settings.copyWith(profile: value);
                  _run();
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Dither'),
                value: _settings.dither,
                onChanged: (value) {
                  _settings = _settings.copyWith(dither: value);
                  _run();
                },
              ),
              if (best != null)
                Text(
                  '${best.version == McoimgVersion.v4 ? 'v4' : 'v3'} · '
                  '${best.transportLabel}\n'
                  '${best.onTransportSize} / ${best.budget} bytes · 1 packet'
                  '${best.fits ? '' : ' · DOES NOT FIT'}',
                  style: theme.textTheme.bodySmall,
                ),
              if (_busy)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: LinearProgressIndicator(),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: (_busy || result == null)
              ? null
              : () => Navigator.of(context).pop(result.document),
          child: const Text('Use in editor'),
        ),
      ],
    );
  }

  int _aspectHeight(int width) {
    final ratio = widget.source.height / widget.source.width;
    return (width * ratio).round().clamp(1, 256);
  }
}

/// Decodes an imported file's bytes for the dialog, or null when invalid.
img.Image? decodeMcoimgImport(List<int> bytes) {
  try {
    return img.decodeImage(
      bytes is Uint8List ? bytes : Uint8List.fromList(bytes),
    );
  } on Object {
    return null;
  }
}
