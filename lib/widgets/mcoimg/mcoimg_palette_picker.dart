import 'package:flutter/material.dart';

import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../l10n/l10n.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../theme/mesh_theme.dart';
import '../mesh_ui.dart';

/// Reference palette profiles offered in the editor, smallest first.
const List<PaletteProfile> kMcoimgEditorProfiles = <PaletteProfile>[
  PaletteProfile.mono,
  PaletteProfile.master4,
  PaletteProfile.master8,
  PaletteProfile.master16,
  PaletteProfile.master32,
  PaletteProfile.master64,
  PaletteProfile.grayscale8,
  PaletteProfile.grayscale16,
  PaletteProfile.grayscale32,
  PaletteProfile.dynamicGlobal8,
  PaletteProfile.dynamicGlobal16,
  PaletteProfile.dynamicGlobal32,
  PaletteProfile.dynamicGlobal64,
  PaletteProfile.dynamicGlobal128,
  PaletteProfile.dynamicGlobal256,
  PaletteProfile.dynamicGlobal512,
];

/// Readable name of [profile].
String mcoimgProfileName(BuildContext context, PaletteProfile profile) {
  final l10n = context.l10n;
  final count = McoimgEditorDocument.profileValues(profile).length;
  return switch (profile) {
    PaletteProfile.mono => l10n.mcoimg_paletteMonochrome,
    PaletteProfile.master4 ||
    PaletteProfile.master8 ||
    PaletteProfile.master16 ||
    PaletteProfile.master32 ||
    PaletteProfile.master64 => l10n.mcoimg_paletteMaster(count),
    PaletteProfile.grayscale8 ||
    PaletteProfile.grayscale16 ||
    PaletteProfile.grayscale32 => l10n.mcoimg_paletteGrayscale(count),
    _ => l10n.mcoimg_paletteDynamic(count),
  };
}

String mcoimgColorHex(Color color) =>
    '#${(color.toARGB32() & 0xffffff).toRadixString(16).padLeft(6, '0').toUpperCase()}';

/// A 48×48 color swatch button.
class McoimgSwatch extends StatelessWidget {
  const McoimgSwatch({
    super.key,
    required this.color,
    required this.selected,
    required this.onTap,
    this.label,
    this.child,
  });

  /// Null draws the "none / transparent" look.
  final Color? color;
  final bool selected;
  final VoidCallback? onTap;
  final String? label;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fill = color;
    return Semantics(
      button: true,
      selected: selected,
      label:
          label ??
          (fill == null
              ? null
              : context.l10n.mcoimg_colorSwatch(mcoimgColorHex(fill))),
      excludeSemantics: true,
      child: Tooltip(
        message: label ?? (fill == null ? '' : mcoimgColorHex(fill)),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: fill ?? scheme.surfaceContainerLowest,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? scheme.primary : scheme.outline,
                    width: selected ? 3 : 1,
                  ),
                ),
                child: selected
                    ? Icon(
                        Icons.check,
                        size: 20,
                        color: fill == null
                            ? scheme.primary
                            : (ThemeData.estimateBrightnessForColor(fill) ==
                                      Brightness.dark
                                  ? const Color(0xffffffff)
                                  : const Color(0xff000000)),
                      )
                    : child ??
                          (fill == null
                              ? Icon(
                                  Icons.block,
                                  size: 20,
                                  color: scheme.onSurfaceVariant,
                                )
                              : null),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Lets the user pick a reference palette profile. Returns the chosen one.
Future<PaletteProfile?> showMcoimgPalettePicker(
  BuildContext context, {
  required PaletteProfile current,
}) {
  return showMeshSheet<PaletteProfile>(
    context,
    builder: (context) {
      final l10n = context.l10n;
      final scheme = Theme.of(context).colorScheme;
      return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BottomSheetHeader(
              title: l10n.mcoimg_palette,
              subtitle: l10n.mcoimg_paletteRemapNote,
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final profile in kMcoimgEditorProfiles)
                    ListTile(
                      selected: profile == current,
                      title: Text(mcoimgProfileName(context, profile)),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: ExcludeSemantics(
                          child: _ColorStrip(profile: profile),
                        ),
                      ),
                      trailing: profile == current
                          ? Icon(
                              Icons.check_circle,
                              color: scheme.primary,
                              semanticLabel: l10n.mcoimg_paletteCurrent,
                            )
                          : null,
                      onTap: () => Navigator.of(context).pop(profile),
                    ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _ColorStrip extends StatelessWidget {
  const _ColorStrip({required this.profile});

  final PaletteProfile profile;

  @override
  Widget build(BuildContext context) {
    final values = McoimgEditorDocument.profileValues(profile);
    final step = values.length <= 64 ? 1 : values.length ~/ 64;
    final shown = [for (var i = 0; i < values.length; i += step) values[i]];
    return ClipRRect(
      borderRadius: BorderRadius.circular(MeshRadii.xs),
      child: SizedBox(
        height: 16,
        child: Row(
          children: [
            for (final value in shown)
              Expanded(
                child: ColoredBox(
                  color: McoimgEditorDocument.colorOf(profile, value),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Mixes any RGB color and maps it to the nearest color of [profile],
/// showing both. Returns the palette value, never [exclude] (the reserved
/// transparent color).
Future<int?> showMcoimgCustomColor(
  BuildContext context, {
  required PaletteProfile profile,
  required Color initial,
  int? exclude,
}) {
  return showMeshSheet<int>(
    context,
    builder: (context) =>
        _CustomColorSheet(profile: profile, initial: initial, exclude: exclude),
  );
}

class _CustomColorSheet extends StatefulWidget {
  const _CustomColorSheet({
    required this.profile,
    required this.initial,
    this.exclude,
  });

  final PaletteProfile profile;
  final Color initial;
  final int? exclude;

  @override
  State<_CustomColorSheet> createState() => _CustomColorSheetState();
}

class _CustomColorSheetState extends State<_CustomColorSheet> {
  late double _r = widget.initial.r * 255;
  late double _g = widget.initial.g * 255;
  late double _b = widget.initial.b * 255;

  Color get _requested =>
      Color.fromARGB(255, _r.round(), _g.round(), _b.round());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final nearest = McoimgEditorDocument.nearestValue(
      widget.profile,
      _requested,
      exclude: widget.exclude,
    );
    final nearestColor = McoimgEditorDocument.colorOf(widget.profile, nearest);

    Widget sample(String label, Color color) => Expanded(
      child: Column(
        children: [
          Container(
            height: 56,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(MeshRadii.sm),
              border: Border.all(color: theme.colorScheme.outline),
            ),
          ),
          const SizedBox(height: 6),
          Text(label, textAlign: TextAlign.center),
          Text(mcoimgColorHex(color), style: MeshTheme.mono(fontSize: 12)),
        ],
      ),
    );

    Widget slider(String label, double value, ValueChanged<double> onChanged) {
      return Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(label, style: theme.textTheme.bodyLarge),
          ),
          Expanded(
            child: Slider(
              value: value,
              max: 255,
              divisions: 255,
              label: value.round().toString(),
              semanticFormatterCallback: (v) => '$label ${v.round()}',
              onChanged: (v) => setState(() => onChanged(v)),
            ),
          ),
          SizedBox(
            width: 40,
            child: Text(
              value.round().toString(),
              style: MeshTheme.mono(fontSize: 14),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      );
    }

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BottomSheetHeader(title: l10n.mcoimg_customColor),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    sample(l10n.mcoimg_customColorRequested, _requested),
                    const SizedBox(width: 16),
                    sample(l10n.mcoimg_customColorNearest, nearestColor),
                  ],
                ),
                const SizedBox(height: 12),
                slider(l10n.mcoimg_red, _r, (v) => _r = v),
                slider(l10n.mcoimg_green, _g, (v) => _g = v),
                slider(l10n.mcoimg_blue, _b, (v) => _b = v),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(nearest),
                  child: Text(l10n.mcoimg_useColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
