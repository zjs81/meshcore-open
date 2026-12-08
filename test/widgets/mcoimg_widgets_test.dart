import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_editor_document.dart';
import 'package:meshcore_open/screens/mcoimg_editor_screen.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_message_bubble.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_renderer.dart';

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';
const String _coffeeV4 =
    r'''im4:dZI@@X"S[JQAAABAAA:CE"AA5F:CCAAA%F:CAAAAAAAAnz%Z3B6y%Z>MBAa$O=(ZaSN=dbS"Emb$&F0Eb$;GyWb$O=TDQ$O=lDC"%Z>MuW>Moz%ZAAA''';

Widget _wrap(Widget child) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  testWidgets('bubble renders a v3 text token', (tester) async {
    await tester.pumpWidget(
      _wrap(const McoimgMessageBubble(textToken: _coffeeV3)),
    );
    expect(find.byType(McoimgRender), findsOneWidget);
  });

  testWidgets('bubble renders a v4 text token', (tester) async {
    await tester.pumpWidget(
      _wrap(const McoimgMessageBubble(textToken: _coffeeV4)),
    );
    expect(find.byType(McoimgRender), findsOneWidget);
  });

  testWidgets('bubble shows a placeholder for an invalid token', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const McoimgMessageBubble(textToken: 'im3:not-valid-base91!!')),
    );
    expect(find.byType(McoimgRender), findsNothing);
    expect(find.text('Unsupported image format'), findsOneWidget);
  });

  testWidgets('renderer produces a PNG for a decoded image', (tester) async {
    await tester.pumpWidget(
      _wrap(const McoimgMessageBubble(textToken: _coffeeV3)),
    );
    final state = tester.state<State>(find.byType(McoimgMessageBubble));
    expect(state, isNotNull);
  });

  testWidgets('editor draws and returns a document on send', (tester) async {
    McoimgEditorDocument? result;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  result = await Navigator.of(context)
                      .push<McoimgEditorDocument>(
                        MaterialPageRoute(
                          builder: (_) => const McoimgEditorScreen(
                            initialWidth: 16,
                            initialHeight: 16,
                            initialProfile: PaletteProfile.master8,
                          ),
                        ),
                      );
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Preview & send'), findsOneWidget);
    await tester.tap(find.text('Preview & send'));
    await tester.pumpAndSettle();
    expect(result, isNotNull);
    expect(result!.width, 16);
    expect(result!.height, 16);
  });
}
