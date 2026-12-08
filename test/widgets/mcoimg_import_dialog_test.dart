import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_optimizer.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/widgets/mcoimg/mcoimg_import_dialog.dart';

img.Image _noise(int size, {int alpha = 255}) {
  final image = img.Image(width: size, height: size, numChannels: 4);
  for (var y = 0; y < size; y++) {
    for (var x = 0; x < size; x++) {
      final v = ((x * 7919 + y * 104729) * 2654435761) & 0xffffff;
      image.setPixelRgba(
        x,
        y,
        (v >> 16) & 0xff,
        (v >> 8) & 0xff,
        v & 0xff,
        x < size ~/ 2 ? alpha : 255,
      );
    }
  }
  return image;
}

Future<void> _pumpDialog(
  WidgetTester tester,
  img.Image source, {
  int textBudgetBytes = 4000,
  bool photoAvailable = false,
  ValueChanged<McoimgImportOutcome?>? onResult,
}) async {
  tester.view.physicalSize = const Size(1000, 4000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async {
            final result = await showDialog<McoimgImportOutcome>(
              context: context,
              builder: (_) => McoimgImportDialog(
                source: source,
                transport: McoimgTransportKind.directText,
                senderName: 'Zach',
                textBudgetBytes: textBudgetBytes,
                photoAvailable: photoAvailable,
                runner: runMcoimgInline,
              ),
            );
            onResult?.call(result);
          },
          child: const Text('open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  // The inline runner and image conversion need real async time.
  for (var i = 0; i < 20; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump(const Duration(milliseconds: 300));
  }
}

void main() {
  testWidgets('shows the preview and returns the accepted drawing', (
    tester,
  ) async {
    McoimgImportOutcome? outcome;
    await _pumpDialog(tester, _noise(8), onResult: (r) => outcome = r);
    expect(find.text('Original'), findsWidgets);
    expect(find.text('As sent'), findsOneWidget);
    expect(find.text('TRANSPARENCY'), findsNothing);
    await tester.tap(find.text('Use in editor'));
    await tester.pumpAndSettle();
    expect(outcome, isA<McoimgImportAccepted>());
    final accepted = outcome! as McoimgImportAccepted;
    expect(accepted.fits, isTrue);
    expect(accepted.document.source, isNotNull);
  });

  testWidgets('a photo import keeps smooth scaling for the editor', (
    tester,
  ) async {
    McoimgImportOutcome? outcome;
    await _pumpDialog(tester, _noise(16), onResult: (r) => outcome = r);
    await tester.tap(find.text('Use in editor'));
    await tester.pumpAndSettle();
    final accepted = outcome! as McoimgImportAccepted;
    expect(accepted.settings.resample, McoimgResampleMode.photo);
    expect(accepted.document.source!.smoothScaling, isTrue);
  });

  testWidgets('shows transparency controls for see-through pictures', (
    tester,
  ) async {
    await _pumpDialog(tester, _noise(8, alpha: 0));
    expect(find.text('TRANSPARENCY'), findsOneWidget);
    expect(find.textContaining('Partly see-through pixels'), findsOneWidget);
    expect(find.textContaining('Transparent below 50%'), findsOneWidget);
  });

  testWidgets('offers the photo sender when the picture does not fit', (
    tester,
  ) async {
    McoimgImportOutcome? outcome;
    await _pumpDialog(
      tester,
      _noise(16),
      textBudgetBytes: 10,
      photoAvailable: true,
      onResult: (r) => outcome = r,
    );
    expect(find.text('Too big to send as is'), findsOneWidget);
    await tester.tap(find.text('Send as a photo instead'));
    await tester.pumpAndSettle();
    expect(outcome, isA<McoimgImportSendAsPhoto>());
  });
}
