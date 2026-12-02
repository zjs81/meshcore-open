import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/snack_bar_builder.dart';
import 'package:meshcore_open/models/custom_theme.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';

void main() {
  final themes = <String, ThemeData>{
    'light': MeshTheme.light(),
    'dark': MeshTheme.dark(),
    for (final preset in [
      ...CustomTheme.presets,
      ...CustomTheme.holidayPresets,
    ])
      preset.name: MeshTheme.fromCustom(preset),
  };
  final backgrounds = <String, Color? Function(ColorScheme)>{
    'default': (_) => null,
    'error': (scheme) => scheme.error,
    'tertiary': (scheme) => scheme.tertiary,
  };

  for (final theme in themes.entries) {
    for (final background in backgrounds.entries) {
      testWidgets(
        'snackbar text is readable: ${theme.key}, ${background.key} background',
        (tester) async {
          late BuildContext ctx;
          await tester.pumpWidget(
            MaterialApp(
              theme: theme.value,
              home: Scaffold(
                body: Builder(
                  builder: (c) {
                    ctx = c;
                    return const SizedBox.expand();
                  },
                ),
              ),
            ),
          );
          showDismissibleSnackBar(
            ctx,
            content: const Text('Message'),
            backgroundColor: background.value(theme.value.colorScheme),
          );
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));

          final text = tester
              .renderObject<RenderParagraph>(find.text('Message'))
              .text
              .style!
              .color!;
          final fill = tester
              .widget<Material>(
                find
                    .descendant(
                      of: find.byType(SnackBar),
                      matching: find.byType(Material),
                    )
                    .first,
              )
              .color!;
          expect(meshContrastRatio(text, fill), greaterThanOrEqualTo(4.5));
        },
      );
    }
  }
}
