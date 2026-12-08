import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../l10n/l10n.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import 'mcoimg_palette_picker.dart';

enum McoimgTool {
  select,
  pan,
  pencil,
  eraser,
  fill,
  eyedropper,
  dot,
  line,
  rect,
  ellipse,
  path,
  wave,
  text,
}

extension McoimgToolX on McoimgTool {
  /// Tools that paint into the raster layer.
  bool get isRaster =>
      this == McoimgTool.pencil ||
      this == McoimgTool.eraser ||
      this == McoimgTool.fill;

  /// Tools that add a vector figure.
  bool get isVector => switch (this) {
    McoimgTool.dot ||
    McoimgTool.line ||
    McoimgTool.rect ||
    McoimgTool.ellipse ||
    McoimgTool.path ||
    McoimgTool.wave ||
    McoimgTool.text => true,
    _ => false,
  };

  /// Single-key desktop shortcut.
  LogicalKeyboardKey get hotkey => switch (this) {
    McoimgTool.select => LogicalKeyboardKey.keyV,
    McoimgTool.pan => LogicalKeyboardKey.keyH,
    McoimgTool.pencil => LogicalKeyboardKey.keyB,
    McoimgTool.eraser => LogicalKeyboardKey.keyE,
    McoimgTool.fill => LogicalKeyboardKey.keyG,
    McoimgTool.eyedropper => LogicalKeyboardKey.keyI,
    McoimgTool.dot => LogicalKeyboardKey.keyD,
    McoimgTool.line => LogicalKeyboardKey.keyL,
    McoimgTool.rect => LogicalKeyboardKey.keyR,
    McoimgTool.ellipse => LogicalKeyboardKey.keyO,
    McoimgTool.path => LogicalKeyboardKey.keyP,
    McoimgTool.wave => LogicalKeyboardKey.keyC,
    McoimgTool.text => LogicalKeyboardKey.keyT,
  };

  IconData get icon => switch (this) {
    McoimgTool.select => Icons.near_me_outlined,
    McoimgTool.pan => Icons.pan_tool_outlined,
    McoimgTool.pencil => Icons.edit,
    McoimgTool.eraser => Icons.auto_fix_normal,
    McoimgTool.fill => Icons.format_color_fill,
    McoimgTool.eyedropper => Icons.colorize,
    McoimgTool.dot => Icons.circle,
    McoimgTool.line => Icons.horizontal_rule,
    McoimgTool.rect => Icons.crop_square,
    McoimgTool.ellipse => Icons.circle_outlined,
    McoimgTool.path => Icons.polyline,
    McoimgTool.wave => Icons.gesture,
    McoimgTool.text => Icons.title,
  };

  String label(BuildContext context) {
    final l10n = context.l10n;
    return switch (this) {
      McoimgTool.select => l10n.mcoimg_toolSelect,
      McoimgTool.pan => l10n.mcoimg_toolPan,
      McoimgTool.pencil => l10n.mcoimg_toolPencil,
      McoimgTool.eraser => l10n.mcoimg_toolEraser,
      McoimgTool.fill => l10n.mcoimg_toolFill,
      McoimgTool.eyedropper => l10n.mcoimg_toolPickColor,
      McoimgTool.dot => l10n.mcoimg_toolDot,
      McoimgTool.line => l10n.mcoimg_toolLine,
      McoimgTool.rect => l10n.mcoimg_toolRectangle,
      McoimgTool.ellipse => l10n.mcoimg_toolEllipse,
      McoimgTool.path => l10n.mcoimg_toolPath,
      McoimgTool.wave => l10n.mcoimg_toolWave,
      McoimgTool.text => l10n.mcoimg_textTitle,
    };
  }
}

/// Horizontal row of 48×48 tool buttons.
class McoimgToolBar extends StatelessWidget {
  const McoimgToolBar({super.key, required this.tool, required this.onTool});

  final McoimgTool tool;
  final ValueChanged<McoimgTool> onTool;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        children: [
          for (final value in McoimgTool.values)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: IconButton(
                key: ValueKey('mcoimg-tool-${value.name}'),
                tooltip: '${value.label(context)} (${value.hotkey.keyLabel})',
                isSelected: tool == value,
                style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: () => onTool(value),
                icon: Icon(value.icon, semanticLabel: value.label(context)),
              ),
            ),
        ],
      ),
    );
  }
}

/// Which style color the swatches set.
enum McoimgStyleTarget { stroke, fill }

/// Line color, fill color, line width and the closed-shape option for new
/// figures (and the selected one).
class McoimgStyleBar extends StatelessWidget {
  const McoimgStyleBar({
    super.key,
    required this.profile,
    required this.stroke,
    required this.fill,
    required this.strokeWidth,
    required this.maxStrokeWidth,
    required this.closed,
    required this.target,
    required this.onTarget,
    required this.onStrokeWidth,
    required this.onClosed,
    required this.onCustomColor,
    this.showClosed = false,
    this.finishPath,
  });

  final PaletteProfile profile;
  final int stroke;
  final int? fill;
  final int strokeWidth;
  final int maxStrokeWidth;
  final bool closed;
  final bool showClosed;
  final McoimgStyleTarget target;
  final ValueChanged<McoimgStyleTarget> onTarget;
  final ValueChanged<int> onStrokeWidth;
  final ValueChanged<bool> onClosed;
  final VoidCallback onCustomColor;

  /// Shown while a path is being drawn.
  final VoidCallback? finishPath;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    Widget targetButton(McoimgStyleTarget value, String label, int? color) {
      final selected = target == value;
      return Semantics(
        selected: selected,
        child: ChoiceChip(
          selected: selected,
          onSelected: (_) => onTarget(value),
          avatar: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: color == null
                  ? scheme.surfaceContainerLowest
                  : McoimgEditorDocument.colorOf(profile, color),
              shape: BoxShape.circle,
              border: Border.all(color: scheme.outline),
            ),
            child: color == null
                ? Icon(Icons.block, size: 16, color: scheme.onSurfaceVariant)
                : null,
          ),
          label: Text(label),
          showCheckmark: false,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          targetButton(
            McoimgStyleTarget.stroke,
            l10n.mcoimg_strokeColor,
            stroke,
          ),
          targetButton(McoimgStyleTarget.fill, l10n.mcoimg_fillColor, fill),
          IconButton(
            tooltip: l10n.mcoimg_customColor,
            onPressed: onCustomColor,
            icon: const Icon(Icons.palette_outlined),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: l10n.mcoimg_thinner,
                onPressed: strokeWidth > 1
                    ? () => onStrokeWidth(strokeWidth - 1)
                    : null,
                icon: const Icon(Icons.remove),
              ),
              Text(l10n.mcoimg_strokeWidthValue(strokeWidth)),
              IconButton(
                tooltip: l10n.mcoimg_thicker,
                onPressed: strokeWidth < maxStrokeWidth
                    ? () => onStrokeWidth(strokeWidth + 1)
                    : null,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          if (showClosed)
            FilterChip(
              selected: closed,
              onSelected: onClosed,
              label: Text(l10n.mcoimg_closedShape),
            ),
          if (finishPath != null)
            FilledButton.tonalIcon(
              onPressed: finishPath,
              icon: const Icon(Icons.check),
              label: Text(l10n.mcoimg_finishPath),
            ),
        ],
      ),
    );
  }
}

/// Row of the profile's colors (48×48 each), with a "no fill" choice when
/// [allowNone].
class McoimgSwatchRow extends StatelessWidget {
  const McoimgSwatchRow({
    super.key,
    required this.profile,
    required this.selected,
    required this.onPick,
    this.exclude,
    this.allowNone = false,
  });

  final PaletteProfile profile;
  final int? selected;
  final ValueChanged<int?> onPick;

  /// The reserved transparent color, which is not offered.
  final int? exclude;
  final bool allowNone;

  @override
  Widget build(BuildContext context) {
    final values = [
      for (final value in McoimgEditorDocument.profileValues(profile))
        if (value != exclude) value,
    ];
    final extra = allowNone ? 1 : 0;
    return SizedBox(
      height: 52,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: values.length + extra,
        itemBuilder: (context, index) {
          if (allowNone && index == 0) {
            return McoimgSwatch(
              color: null,
              selected: selected == null,
              label: context.l10n.mcoimg_noFill,
              onTap: () => onPick(null),
            );
          }
          final value = values[index - extra];
          return McoimgSwatch(
            key: ValueKey('mcoimg-swatch-$value'),
            color: McoimgEditorDocument.colorOf(profile, value),
            selected: selected == value,
            onTap: () => onPick(value),
          );
        },
      ),
    );
  }
}
