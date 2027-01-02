import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meshcore_open/helpers/snack_bar_builder.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';

void main() {
  /// Shows [content] on [background] and returns the text and background
  /// colours that end up on screen.
  Future<(Color, Color)> show(
    WidgetTester tester,
    ThemeData theme,
    Color? background, {
    Text content = const Text('Message'),
  }) async {
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Builder(
            builder: (c) {
              context = c;
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    showDismissibleSnackBar(
      context,
      content: content,
      backgroundColor: background,
    );
    await tester.pumpAndSettle();
    final text = tester
        .widget<RichText>(
          find.descendant(
            of: find.text('Message'),
            matching: find.byType(RichText),
          ),
        )
        .text
        .style!
        .color!;
    final shown = tester
        .widget<Material>(
          find
              .descendant(
                of: find.byType(SnackBar),
                matching: find.byType(Material),
              )
              .first,
        )
        .color!;
    return (text, shown);
  }

  for (final (name, theme) in [
    ('light', MeshTheme.light()),
    ('dark', MeshTheme.dark()),
  ]) {
    final scheme = theme.colorScheme;
    for (final (kind, background) in [
      ('plain', null),
      ('error', scheme.error),
      ('warning', scheme.tertiary),
      ('success', MeshPalette.signal),
      ('red', Colors.red),
    ]) {
      testWidgets('a $kind message is readable in the $name theme', (
        tester,
      ) async {
        final (text, shown) = await show(tester, theme, background);
        expect(meshContrastRatio(text, shown), greaterThanOrEqualTo(4.5));
      });
    }

    testWidgets('a text colour set by the caller stays in the $name theme', (
      tester,
    ) async {
      final (text, _) = await show(
        tester,
        theme,
        scheme.error,
        content: const Text('Message', style: TextStyle(color: Colors.cyan)),
      );
      expect(text, Colors.cyan);
    });
  }
}
