import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';

void main() {
  testWidgets('a trailing widget gets at most 60% of the width', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MeshTheme.light(),
        home: const Scaffold(
          body: Center(
            child: SizedBox(
              // 300 inside the header's padding.
              width: 332,
              child: SectionHeader(
                'Repeaters (12)',
                trailing: Text(
                  'A trailing label far too long to sit beside the label',
                ),
              ),
            ),
          ),
        ),
      ),
    );
    expect(
      tester.getSize(find.textContaining('A trailing')).width,
      lessThanOrEqualTo(180),
    );
    expect(
      tester.getSize(find.text('REPEATERS (12)')).width,
      moreOrLessEquals(120),
    );
  });
}
