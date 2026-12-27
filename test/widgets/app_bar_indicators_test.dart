import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/widgets/app_bar.dart';
import 'package:meshcore_open/widgets/radio_stats_entry.dart';
import 'package:meshcore_open/widgets/snr_indicator.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

class _Connector extends MeshCoreConnector {
  List<DirectRepeater> repeaters = [];

  @override
  bool get isConnected => true;

  @override
  MeshCoreConnectionState get state => MeshCoreConnectionState.connected;

  @override
  bool get supportsCompanionRadioStats => true;

  @override
  void acquireRadioStatsPolling() {}

  @override
  void releaseRadioStatsPolling() {}

  @override
  void setPollingInterval(int seconds) {}

  @override
  int? get batteryMillivolts => 4100;

  @override
  int? get batteryPercent => 100;

  @override
  int? get currentSf => 10;

  @override
  List<DirectRepeater> get directRepeaters => repeaters;
}

Widget _app(_Connector connector, double width, {double textScale = 1}) =>
    ChangeNotifierProvider<MeshCoreConnector>.value(
      value: connector,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: Scaffold(
          appBar: AppBar(
            title: SizedBox(width: width, child: const AppBarTitle('Channels')),
          ),
        ),
      ),
    );

void main() {
  late _Connector connector;
  setUp(() => connector = _Connector());
  tearDown(() => connector.dispose());

  testWidgets('the signal icon explains itself when no repeater was heard', (
    tester,
  ) async {
    await tester.pumpWidget(_app(connector, 400));
    await tester.tap(find.byType(SNRIndicator));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.snrIndicator_noneHeard), findsOneWidget);
    expect(find.text(_l10n.snrIndicator_about), findsOneWidget);
  });

  testWidgets('the stats dot has a full tap target and a tooltip', (
    tester,
  ) async {
    await tester.pumpWidget(_app(connector, 240));
    final target = find.descendant(
      of: find.byType(RadioStatsIconButton),
      matching: find.byType(InkWell),
    );
    expect(tester.getSize(target), const Size(48, 48));
    expect(find.byTooltip(_l10n.radioStats_tooltip), findsOneWidget);
  });

  testWidgets('the stats page says what the dot means', (tester) async {
    await tester.pumpWidget(_app(connector, 240));
    await tester.tap(find.byTooltip(_l10n.radioStats_tooltip));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(_l10n.radioStats_dotHint), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  for (final scale in [1.0, 2.0]) {
    for (final heard in [false, true]) {
      testWidgets('the indicators fit at every width, ${scale}x, '
          '${heard ? 'a' : 'no'} repeater heard', (tester) async {
        if (heard) {
          connector.repeaters = [
            DirectRepeater(
              pubkeyPrefix: [0xAB, 0xCD, 0xEF],
              pathHashWidth: 3,
              snr: -12.5,
            ),
          ];
        }
        for (final width in [60, 80, 109, 110, 160, 219, 220, 240, 280, 400]) {
          await tester.pumpWidget(
            _app(connector, width.toDouble(), textScale: scale),
          );
          expect(tester.takeException(), isNull, reason: '$width');
        }
      });
    }
  }
}
