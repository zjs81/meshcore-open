import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/widgets/gif_picker.dart';

final _l10n = AppLocalizationsEn();

http.Response _gifResponse(List<String> ids) => http.Response(
  jsonEncode({
    'data': [
      for (final id in ids) {'id': id},
    ],
  }),
  200,
);

Widget _wrapPicker({
  required http.Client client,
  required void Function(String) onGifSelected,
}) {
  return MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: GifPicker(onGifSelected: onGifSelected, httpClient: client),
    ),
  );
}

void main() {
  testWidgets('disposing while trending request is in flight does not throw', (
    tester,
  ) async {
    final completer = Completer<http.Response>();
    final client = MockClient((_) => completer.future);

    await tester.pumpWidget(_wrapPicker(client: client, onGifSelected: (_) {}));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    completer.complete(_gifResponse(['trending_1']));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('disposing while search request is in flight does not throw', (
    tester,
  ) async {
    final searchCompleter = Completer<http.Response>();
    final client = MockClient((request) {
      if (request.url.path.endsWith('/trending')) {
        return Future.value(_gifResponse(['trending_1']));
      }
      return searchCompleter.future;
    });

    await tester.pumpWidget(_wrapPicker(client: client, onGifSelected: (_) {}));
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'cats');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    searchCompleter.complete(_gifResponse(['cat_1']));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'out-of-order trending response does not overwrite newer search results',
    (tester) async {
      final trendingCompleter = Completer<http.Response>();
      final searchCompleter = Completer<http.Response>();
      final selected = <String>[];

      final client = MockClient((request) {
        if (request.url.path.endsWith('/trending')) {
          return trendingCompleter.future;
        }
        return searchCompleter.future;
      });

      await tester.pumpWidget(
        _wrapPicker(client: client, onGifSelected: selected.add),
      );

      await tester.enterText(find.byType(TextField), 'cats');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pump();

      searchCompleter.complete(_gifResponse(['cat_gif']));
      await tester.pump();

      // Late trending response arrives after search results are already shown.
      trendingCompleter.complete(_gifResponse(['stale_1', 'stale_2']));
      await tester.pump();

      final gridTiles = find.descendant(
        of: find.byType(GridView),
        matching: find.byType(GestureDetector),
      );
      expect(gridTiles, findsOneWidget);

      await tester.tap(gridTiles);
      await tester.pump();
      expect(selected, ['cat_gif']);
    },
  );

  testWidgets(
    'out-of-order earlier search response and error do not overwrite newer search',
    (tester) async {
      final firstSearch = Completer<http.Response>();
      final secondSearch = Completer<http.Response>();
      final selected = <String>[];

      final client = MockClient((request) {
        if (request.url.path.endsWith('/trending')) {
          return Future.value(_gifResponse(['trending_1']));
        }
        final q = request.url.queryParameters['q'];
        if (q == 'first') return firstSearch.future;
        return secondSearch.future;
      });

      await tester.pumpWidget(
        _wrapPicker(client: client, onGifSelected: selected.add),
      );
      await tester.pump();

      await tester.enterText(find.byType(TextField), 'first');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pump();

      await tester.enterText(find.byType(TextField), 'second');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pump();

      secondSearch.complete(_gifResponse(['second_gif']));
      await tester.pump();

      // Earlier search fails after newer search succeeded.
      firstSearch.complete(http.Response('error', 500));
      await tester.pump();

      expect(find.text(_l10n.gifPicker_failedSearch), findsNothing);
      final gridTiles = find.descendant(
        of: find.byType(GridView),
        matching: find.byType(GestureDetector),
      );
      expect(gridTiles, findsOneWidget);

      await tester.tap(gridTiles);
      await tester.pump();
      expect(selected, ['second_gif']);
    },
  );

  testWidgets('clearing search ignores an earlier in-flight search response', (
    tester,
  ) async {
    var trendingCount = 0;
    final searchCompleter = Completer<http.Response>();
    final reloadTrendingCompleter = Completer<http.Response>();
    final selected = <String>[];

    final client = MockClient((request) {
      if (request.url.path.endsWith('/trending')) {
        trendingCount++;
        if (trendingCount == 1) {
          return Future.value(_gifResponse(['initial_trending']));
        }
        return reloadTrendingCompleter.future;
      }
      return searchCompleter.future;
    });

    await tester.pumpWidget(
      _wrapPicker(client: client, onGifSelected: selected.add),
    );
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'dogs');
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();

    // Clear search while the search request is still pending.
    await tester.tap(find.byTooltip(_l10n.common_clearSearch));
    await tester.pump();

    reloadTrendingCompleter.complete(_gifResponse(['fresh_trending']));
    await tester.pump();

    // Stale search completes after trending reloaded.
    searchCompleter.complete(_gifResponse(['stale_dog_1', 'stale_dog_2']));
    await tester.pump();

    final gridTiles = find.descendant(
      of: find.byType(GridView),
      matching: find.byType(GestureDetector),
    );
    expect(gridTiles, findsOneWidget);

    await tester.tap(gridTiles);
    await tester.pump();
    expect(selected, ['fresh_trending']);
  });
}
