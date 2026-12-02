import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/widgets/app_bar.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

class _Connector extends MeshCoreConnector {
  MeshCoreConnectionState fakeState = MeshCoreConnectionState.disconnected;
  bool reconnectScheduled = false;

  @override
  MeshCoreConnectionState get state => fakeState;

  @override
  bool get isAutoReconnectScheduled => reconnectScheduled;
}

Widget _app(_Connector connector, double width) =>
    ChangeNotifierProvider<MeshCoreConnector>.value(
      value: connector,
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          appBar: AppBar(
            title: SizedBox(width: width, child: const AppBarTitle('Chats')),
          ),
        ),
      ),
    );

void main() {
  testWidgets('the app bar offers Connect, and says when the app is '
      'reconnecting', (tester) async {
    final connector = _Connector();
    addTearDown(connector.dispose);
    await tester.pumpWidget(_app(connector, 400));
    expect(find.text(_l10n.common_connect), findsOneWidget);
    expect(find.text(_l10n.appBar_reconnecting), findsNothing);

    connector.reconnectScheduled = true;
    connector.notifyListeners();
    // The connector batches its notifications.
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(_l10n.appBar_reconnecting), findsOneWidget);
    expect(find.text(_l10n.common_connect), findsNothing);
    expect(
      tester.getSemantics(find.text(_l10n.appBar_reconnecting)),
      isSemantics(
        label: _l10n.appBar_reconnecting,
        isButton: true,
        hasTapAction: true,
      ),
    );

    connector
      ..reconnectScheduled = false
      ..fakeState = MeshCoreConnectionState.connecting;
    connector.notifyListeners();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(_l10n.appBar_reconnecting), findsOneWidget);
  });

  testWidgets('a narrow app bar shows only the spinner, with the label as '
      'its tooltip', (tester) async {
    final connector = _Connector()..reconnectScheduled = true;
    addTearDown(connector.dispose);
    await tester.pumpWidget(_app(connector, 200));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text(_l10n.appBar_reconnecting), findsNothing);
    expect(find.byTooltip(_l10n.appBar_reconnecting), findsOneWidget);
  });
}
