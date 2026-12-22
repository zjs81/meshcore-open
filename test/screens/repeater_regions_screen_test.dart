import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/path_selection.dart';
import 'package:meshcore_open/screens/repeater_regions_screen.dart';
import 'package:meshcore_open/screens/repeater_settings_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';

/// A connected radio whose repeater answers CLI commands from [replies].
class _RepeaterConnector extends MeshCoreConnector {
  _RepeaterConnector(this.replies);

  final Map<String, String> replies;
  final List<String> commands = [];
  final _frames = StreamController<Uint8List>.broadcast();

  @override
  bool get isConnected => true;

  @override
  Stream<Uint8List> get receivedFrames => _frames.stream;

  @override
  Future<PathSelection> preparePathForContactSend(Contact contact) async =>
      const PathSelection(pathBytes: [], hopCount: 0, useFlood: true);

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    // [cmd][txt_type][attempt][timestamp x4][prefix x6][XX|command][0]
    final text = utf8.decode(data.sublist(13)).replaceAll('\u0000', '');
    final command = text.substring(3);
    commands.add(command);
    _frames.add(
      Uint8List.fromList([
        respCodeContactMsgRecv,
        ...List.filled(6, 0), // sender prefix
        0, // path length
        txtTypeCliData,
        ...List.filled(4, 0), // timestamp
        ...utf8.encode('${text.substring(0, 3)}${replies[command] ?? 'OK'}'),
      ]),
    );
  }
}

Future<(_RepeaterConnector, AppLocalizations)> _pumpRegions(
  WidgetTester tester, {
  Map<String, String> replies = const {},
}) async {
  tester.view.physicalSize = const Size(360, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final connector = _RepeaterConnector({
    'region list allowed': '*,us-ga,us',
    'region list denied': 'eu',
    'region': '* F\n us^ F\n  us-ga F\n eu\n',
    'region home': ' home is us',
    'region default': ' default scope is <null>',
    ...replies,
  });
  await tester.pumpWidget(
    ChangeNotifierProvider<MeshCoreConnector>.value(
      value: connector,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: RepeaterRegionsScreen(
          repeater: Contact(
            publicKey: Uint8List(32),
            name: 'Repeater',
            type: 2,
            pathLength: 0,
            path: Uint8List(0),
            lastSeen: DateTime(2026),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  final l10n = AppLocalizations.of(
    tester.element(find.byType(RepeaterRegionsScreen)),
  );
  return (connector, l10n);
}

void main() {
  group('parseRepeaterRegionTree', () {
    test('reads nesting from the indentation', () {
      expect(
        parseRepeaterRegionTree(
          '* F\n us^ F\n  us-ga F\n   atl\n  us-tx F\n eu\n',
        ),
        {
          'us': <String>[],
          'us-ga': ['us'],
          'atl': ['us', 'us-ga'],
          'us-tx': ['us'],
          'eu': <String>[],
        },
      );
    });

    test('skips a last line cut off by the reply limit', () {
      expect(parseRepeaterRegionTree('* F\n us F\n  us-g'), {'us': <String>[]});
    });

    test('other replies yield no hierarchy', () {
      expect(parseRepeaterRegionTree('Err - ??'), isEmpty);
      expect(parseRepeaterRegionTree(''), isEmpty);
    });
  });

  testWidgets('child regions are indented below their parent', (tester) async {
    final (_, l10n) = await _pumpRegions(tester);

    expect(find.text(l10n.repeater_regionsChildOf('us')), findsOneWidget);
    Offset position(String name) => tester.getTopLeft(
      find.descendant(
        of: find.byKey(ValueKey(name)),
        matching: find.text(name),
      ),
    );
    expect(position('us').dx, position('eu').dx);
    expect(position('us-ga').dx, greaterThan(position('us').dx));
    expect(position('eu').dy, lessThan(position('us').dy));
    expect(position('us').dy, lessThan(position('us-ga').dy));
    expect(tester.takeException(), isNull);
  });

  testWidgets('adding a region without a parent sends only its name', (
    tester,
  ) async {
    final (connector, l10n) = await _pumpRegions(tester);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'us-tx');
    await tester.pump();
    await tester.tap(find.text(l10n.common_add));
    await tester.pumpAndSettle();

    expect(
      connector.commands,
      containsAllInOrder(['region put us-tx', 'region save']),
    );
  });

  testWidgets('adding a region with a parent sends both names', (tester) async {
    final (connector, l10n) = await _pumpRegions(tester);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'us-tx');
    expect(find.text(l10n.repeater_regionsParent), findsOneWidget);
    await tester.tap(find.byType(DropdownButtonFormField<String>).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('us').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.common_add));
    await tester.pumpAndSettle();

    expect(
      connector.commands,
      containsAllInOrder(['region put us-tx us', 'region save']),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('removing a region with children explains the failure', (
    tester,
  ) async {
    final (connector, l10n) = await _pumpRegions(
      tester,
      replies: {'region remove us': 'Err - not empty'},
    );
    await tester.tap(
      find.descendant(
        of: find.byKey(const ValueKey('us')),
        matching: find.byIcon(Icons.delete_outline),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.repeater_confirm));
    await tester.pumpAndSettle();

    expect(
      find.text(
        l10n.repeater_actionFailed(
          l10n.repeater_regionsRemoveAction('us'),
          l10n.repeater_regionsHasChildren,
        ),
      ),
      findsOneWidget,
    );
    expect(connector.commands, isNot(contains('region save')));
  });

  group('parseRepeaterRegionNames', () {
    test('splits comma-separated names', () {
      expect(parseRepeaterRegionNames('*,eu,nl-ov'), ['*', 'eu', 'nl-ov']);
    });

    test('-none- and empty replies yield no names', () {
      expect(parseRepeaterRegionNames('-none-'), isEmpty);
      expect(parseRepeaterRegionNames(''), isEmpty);
    });

    test('strips the hashtag prefix', () {
      expect(parseRepeaterRegionNames('#eu, nl'), ['eu', 'nl']);
    });
  });

  group('parseRepeaterRegionHome', () {
    test('parses the current home region', () {
      expect(parseRepeaterRegionHome(' home is eu'), 'eu');
      expect(parseRepeaterRegionHome('home is now eu'), 'eu');
    });

    test('wildcard home parses as none', () {
      expect(parseRepeaterRegionHome(' home is *'), isNull);
    });

    test('unrelated reply parses as none', () {
      expect(parseRepeaterRegionHome('Err - ??'), isNull);
    });
  });

  group('parseRepeaterRegionDefault', () {
    test('parses the current default scope', () {
      expect(parseRepeaterRegionDefault(' default scope is eu'), 'eu');
      expect(parseRepeaterRegionDefault('default scope is now eu'), 'eu');
    });

    test('null scope parses as none', () {
      expect(parseRepeaterRegionDefault(' default scope is <null>'), isNull);
    });
  });

  group('isRepeaterRegionError', () {
    test('Err replies are errors', () {
      expect(isRepeaterRegionError('Err - unknown region'), isTrue);
      expect(isRepeaterRegionError(''), isTrue);
    });

    test('success replies are not errors', () {
      expect(isRepeaterRegionError('OK'), isFalse);
      expect(isRepeaterRegionError('OK - (flood allowed)'), isFalse);
      expect(isRepeaterRegionError('-none-'), isFalse);
    });
  });

  testWidgets('repeater settings show access and regions entries', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await PrefsManager.initialize();
    tester.view.physicalSize = const Size(1080, 24000);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => MeshCoreConnector()),
          ChangeNotifierProvider(create: (_) => AppSettingsService()),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: RepeaterSettingsScreen(
            repeater: Contact(
              publicKey: Uint8List(32),
              name: 'Repeater',
              type: 2,
              pathLength: 0,
              path: Uint8List(0),
              lastSeen: DateTime(2026),
            ),
            password: 'x',
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));

    final l10n = AppLocalizations.of(
      tester.element(find.byType(RepeaterSettingsScreen)),
    );
    // SectionHeader renders its label upper-case.
    expect(
      find.text(l10n.repeater_accessRegionsTitle.toUpperCase()),
      findsOneWidget,
    );
    expect(find.text(l10n.repeater_aclTitle), findsOneWidget);
    expect(find.text(l10n.repeater_regionsTitle), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('regions screen reports a hint before the first load', (
    tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => MeshCoreConnector(),
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: RepeaterRegionsScreen(
            repeater: Contact(
              publicKey: Uint8List(32),
              name: 'Repeater',
              type: 2,
              pathLength: 0,
              path: Uint8List(0),
              lastSeen: DateTime(2026),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    final l10n = AppLocalizations.of(
      tester.element(find.byType(RepeaterRegionsScreen)),
    );
    // Disconnected radio: the load aborts and the hint stays visible.
    expect(find.text(l10n.repeater_regionsLoadHint), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
