import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/screens/repeater_hub_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/repeater_version_probe.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/login_dialog_parts.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

Uint8List _contactFrame(
  List<int> key, {
  String name = 'Rpt',
  int type = advTypeRepeater,
  int encodedPathLen = 0xFF,
  List<int> pathBytes = const [],
  int advertTimestamp = 1700000000,
}) {
  final data = ByteData(1 + 32 + 3 + 64 + 32 + 4 + 12);
  final bytes = data.buffer.asUint8List();
  bytes[0] = respCodeContact;
  bytes.setRange(1, 33, key);
  bytes[33] = type;
  bytes[35] = encodedPathLen;
  bytes.setRange(36, 36 + pathBytes.length, pathBytes);
  bytes.setRange(100, 100 + name.length, name.codeUnits);
  data.setUint32(132, advertTimestamp, Endian.little);
  return bytes;
}

Future<List<int>> _signedAdvertRxFrame(
  SimpleKeyPair keyPair,
  List<int> pubKey, {
  List<int> path = const [],
  int timestamp = 1700000100,
  String name = 'Rpt',
}) async {
  final ts = ByteData(4)..setUint32(0, timestamp, Endian.little);
  final signed = [...pubKey, ...ts.buffer.asUint8List()];
  final appData = [0x80 | advTypeRepeater, ...name.codeUnits];
  final sig = await Ed25519().sign([...signed, ...appData], keyPair: keyPair);
  return [
    pushCodeLogRxData,
    0, // snr
    0, // rssi
    (payloadTypeADVERT << 2) | 0x01, // flood advert
    path.length, // 1-byte hash width
    ...path,
    ...signed,
    ...sig.bytes,
    ...appData,
  ];
}

class _TestConnector extends MeshCoreConnector {
  final List<Uint8List> sentFrames = [];
  bool connected = true;

  @override
  bool get isConnected => connected;

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    sentFrames.add(Uint8List.fromList(data));
  }
}

class _RecordingOverrideConnector extends MeshCoreConnector {
  int? lastPathLen;
  Uint8List? lastPathBytes;
  int setOverrideCalls = 0;

  @override
  Future<void> setPathOverride(
    Contact contact, {
    int? pathLen,
    Uint8List? pathBytes,
  }) async {
    setOverrideCalls++;
    lastPathLen = pathLen;
    lastPathBytes = pathBytes;
  }
}

Future<void> _settle() async {
  for (var i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // NotificationService is a process-wide singleton whose reply stream can be
  // listened to once, so initialized connectors share one instance.
  late _TestConnector initializedConnector;
  late MessageRetryService retries;
  late PathHistoryService history;
  late AppSettingsService settings;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    settings = AppSettingsService();
    await settings.loadSettings();
    retries = MessageRetryService();
    history = PathHistoryService(StorageService());
    initializedConnector = _TestConnector();
    initializedConnector.initialize(
      retryService: retries,
      pathHistoryService: history,
      appSettingsService: settings,
    );
  });

  tearDownAll(() {
    initializedConnector.dispose();
    retries.dispose();
    history.dispose();
  });

  setUp(() async {
    RepeaterVersionProbe.resetForTesting();
    initializedConnector.sentFrames.clear();
    initializedConnector.connected = true;
    await settings.resetRoutingSettingsToDefault();
  });

  group('Full contact sync pathOverride preservation', () {
    test(
      'direct, manual, and flood overrides survive getContacts() full sync',
      () async {
        final connector = _TestConnector();
        addTearDown(connector.dispose);

        final directKey = List<int>.generate(32, (i) => 10 + i);
        final manualKey = List<int>.generate(32, (i) => 50 + i);
        final floodKey = List<int>.generate(32, (i) => 90 + i);
        final removedKey = List<int>.generate(32, (i) => 130 + i);

        connector.handleFrameForTest(
          _contactFrame(directKey, name: 'DirectRpt'),
        );
        connector.handleFrameForTest(
          _contactFrame(manualKey, name: 'ManualRpt'),
        );
        connector.handleFrameForTest(_contactFrame(floodKey, name: 'FloodRpt'));
        connector.handleFrameForTest(
          _contactFrame(removedKey, name: 'RemovedRpt'),
        );

        await connector.setPathOverride(
          connector.contacts[0],
          pathLen: 0,
          pathBytes: Uint8List(0),
        );
        await connector.setPathOverride(
          connector.contacts[1],
          pathLen: 2,
          pathBytes: Uint8List.fromList([0xAA, 0xBB]),
        );
        await connector.setPathOverride(connector.contacts[2], pathLen: -1);
        await connector.setPathOverride(
          connector.contacts[3],
          pathLen: 0,
          pathBytes: Uint8List(0),
        );

        // Trigger a full contact sync (preserveExisting: false).
        await connector.getContacts();
        connector.handleFrameForTest([respCodeContactsStart, 3, 0, 0, 0]);
        expect(connector.contacts, isEmpty);

        // Radio resends the three surviving contacts (with arbitrary radio paths)
        // and omits RemovedRpt.
        connector.handleFrameForTest(
          _contactFrame(
            directKey,
            name: 'DirectRpt',
            encodedPathLen: 1,
            pathBytes: const [0x77],
          ),
        );
        connector.handleFrameForTest(
          _contactFrame(manualKey, name: 'ManualRpt', encodedPathLen: 0xFF),
        );
        connector.handleFrameForTest(
          _contactFrame(
            floodKey,
            name: 'FloodRpt',
            encodedPathLen: 1,
            pathBytes: const [0x88],
          ),
        );
        connector.handleFrameForTest([respCodeEndOfContacts]);

        expect(connector.contacts, hasLength(3));

        final direct = connector.contacts.firstWhere(
          (c) => c.name == 'DirectRpt',
        );
        expect(direct.pathOverride, 0);
        expect(direct.pathOverrideBytes, isEmpty);

        final manual = connector.contacts.firstWhere(
          (c) => c.name == 'ManualRpt',
        );
        expect(manual.pathOverride, 2);
        expect(manual.pathOverrideBytes, [0xAA, 0xBB]);

        final flood = connector.contacts.firstWhere(
          (c) => c.name == 'FloodRpt',
        );
        expect(flood.pathOverride, -1);
      },
    );

    testWidgets(
      'overrides survive a stalled full sync followed by a retry sync',
      (tester) async {
        final connector = _TestConnector();
        addTearDown(connector.dispose);

        final firstKey = List<int>.generate(32, (i) => 15 + i);
        final secondKey = List<int>.generate(32, (i) => 65 + i);

        connector.handleFrameForTest(_contactFrame(firstKey, name: 'FirstRpt'));
        connector.handleFrameForTest(
          _contactFrame(secondKey, name: 'SecondRpt'),
        );
        await connector.setPathOverride(
          connector.contacts[0],
          pathLen: 0,
          pathBytes: Uint8List(0),
        );
        await connector.setPathOverride(
          connector.contacts[1],
          pathLen: 1,
          pathBytes: Uint8List.fromList([0x44]),
        );

        // First sync returns only FirstRpt and stalls past the 20s watchdog.
        await connector.getContacts();
        connector.handleFrameForTest([respCodeContactsStart, 2, 0, 0, 0]);
        connector.handleFrameForTest(_contactFrame(firstKey, name: 'FirstRpt'));
        await tester.pump(const Duration(seconds: 21));
        expect(connector.isLoadingContacts, isFalse);

        // Second full sync completes with both contacts.
        await connector.getContacts();
        connector.handleFrameForTest([respCodeContactsStart, 2, 0, 0, 0]);
        connector.handleFrameForTest(_contactFrame(firstKey, name: 'FirstRpt'));
        connector.handleFrameForTest(
          _contactFrame(secondKey, name: 'SecondRpt'),
        );
        connector.handleFrameForTest([respCodeEndOfContacts]);

        final first = connector.contacts.firstWhere(
          (c) => c.name == 'FirstRpt',
        );
        final second = connector.contacts.firstWhere(
          (c) => c.name == 'SecondRpt',
        );
        expect(first.pathOverride, 0);
        expect(first.pathOverrideBytes, isEmpty);
        expect(second.pathOverride, 1);
        expect(second.pathOverrideBytes, [0x44]);

        await tester.pump(const Duration(seconds: 1));
      },
    );

    testWidgets(
      'incremental refresh after a stalled full sync preserves stashed overrides for later GET_CONTACT_BY_KEY',
      (tester) async {
        final connector = _TestConnector();
        addTearDown(connector.dispose);

        final firstKey = List<int>.generate(32, (i) => 25 + i);
        final secondKey = List<int>.generate(32, (i) => 75 + i);

        connector.handleFrameForTest(_contactFrame(firstKey, name: 'FirstRpt'));
        connector.handleFrameForTest(
          _contactFrame(secondKey, name: 'SecondRpt'),
        );
        await connector.setPathOverride(
          connector.contacts[0],
          pathLen: 0,
          pathBytes: Uint8List(0),
        );
        await connector.setPathOverride(
          connector.contacts[1],
          pathLen: 1,
          pathBytes: Uint8List.fromList([0x55]),
        );

        // Full sync receives only FirstRpt and stalls past the 20s watchdog.
        await connector.getContacts();
        connector.handleFrameForTest([respCodeContactsStart, 2, 0, 0, 0]);
        connector.handleFrameForTest(_contactFrame(firstKey, name: 'FirstRpt'));
        await tester.pump(const Duration(seconds: 21));
        expect(connector.isLoadingContacts, isFalse);

        // Incremental refresh completes without returning unchanged SecondRpt.
        await connector.refreshContactsSinceLastmod();
        connector.handleFrameForTest([respCodeContactsStart, 2, 0, 0, 0]);
        connector.handleFrameForTest([respCodeEndOfContacts]);

        // Later GET_CONTACT_BY_KEY arrives for SecondRpt and must still merge
        // its stashed Manual override.
        connector.handleFrameForTest(
          _contactFrame(secondKey, name: 'SecondRpt', encodedPathLen: 0xFF),
        );

        final second = connector.contacts.firstWhere(
          (c) => c.name == 'SecondRpt',
        );
        expect(second.pathOverride, 1);
        expect(second.pathOverrideBytes, [0x55]);

        await tester.pump(const Duration(seconds: 1));
      },
    );
  });

  group('Overheard raw adverts', () {
    test(
      'zero-hop and relayed adverts do not overwrite existing direct path and record history',
      () async {
        final keyPair = await Ed25519().newKeyPairFromSeed(
          List<int>.filled(32, 77),
        );
        final pubKey = (await keyPair.extractPublicKey()).bytes;

        final connector = initializedConnector;
        connector.handleFrameForTest([respCodeContactsStart, 0, 0, 0, 0]);
        connector.handleFrameForTest([respCodeEndOfContacts]);

        // Contact starts with a 0-hop direct path on the radio (Auto mode).
        connector.handleFrameForTest(
          _contactFrame(pubKey, name: 'NearRpt', encodedPathLen: 0),
        );
        expect(connector.contacts.single.pathLength, 0);

        // Zero-hop direct advert arrives via PUSH_CODE_LOG_RX_DATA.
        connector.handleFrameForTest(
          await _signedAdvertRxFrame(keyPair, pubKey, path: const []),
        );
        await _settle();

        expect(connector.contacts.single.pathLength, 0);
        expect(connector.contacts.single.path, isEmpty);

        // Relayed duplicate arrives via hop 0xAB.
        connector.handleFrameForTest(
          await _signedAdvertRxFrame(
            keyPair,
            pubKey,
            path: const [0xAB],
            timestamp: 1700000100,
          ),
        );
        await _settle();

        // Stored radio path must remain 0-hop direct, not overwritten to 1-hop.
        expect(connector.contacts.single.pathLength, 0);
        expect(connector.contacts.single.path, isEmpty);

        // Both the 0-hop direct route and the 1-hop relayed route are learned in history.
        final stored = await history.readStoredPaths(
          connector.contacts.single.publicKeyHex,
        );
        expect(
          stored.any((r) => r.hopCount == 0 && r.pathBytes.isEmpty),
          isTrue,
        );
        expect(
          stored.any(
            (r) =>
                r.hopCount == 1 &&
                r.pathBytes.length == 1 &&
                r.pathBytes[0] == 0xAB,
          ),
          isTrue,
        );
      },
    );
  });

  group('Stale Contact snapshot handling', () {
    test(
      'preparePathForContactSend uses live pathOverride even when given a stale Contact',
      () async {
        final connector = initializedConnector;
        await settings.setAutoRouteRotationEnabled(true);
        connector.handleFrameForTest([respCodeContactsStart, 0, 0, 0, 0]);
        connector.handleFrameForTest([respCodeEndOfContacts]);

        final key = List<int>.generate(32, (i) => 200 + i);
        connector.handleFrameForTest(
          _contactFrame(key, name: 'HillRpt', encodedPathLen: 0xFF),
        );
        // Snapshot taken before the user sets Direct in the login dialog.
        final staleSnapshot = connector.contacts.single;
        expect(staleSnapshot.pathOverride, isNull);
        expect(staleSnapshot.pathLength, -1);

        // User sets Direct override.
        await connector.setPathOverride(
          staleSnapshot,
          pathLen: 0,
          pathBytes: Uint8List(0),
        );
        connector.sentFrames.clear();

        // Caller (e.g. RepeaterVersionProbe) passes the stale pre-dialog snapshot.
        final selection = await connector.preparePathForContactSend(
          staleSnapshot,
        );
        expect(selection.useFlood, isFalse);
        expect(selection.hopCount, 0);
        expect(selection.pathBytes, isEmpty);
        expect(
          connector.sentFrames.map((f) => f[0]),
          contains(cmdAddUpdateContact),
        );
        expect(
          connector.sentFrames.map((f) => f[0]),
          isNot(contains(cmdResetPath)),
        );
      },
    );

    testWidgets(
      'RepeaterHubScreen displays live path override even when opened with a stale Contact',
      (tester) async {
        final connector = _TestConnector()..connected = false;
        final settings = AppSettingsService();
        await settings.loadSettings();
        addTearDown(connector.dispose);

        final key = List<int>.generate(32, (i) => 160 + i);
        connector.handleFrameForTest(
          _contactFrame(key, name: 'HubRpt', encodedPathLen: 0xFF),
        );
        final staleSnapshot = connector.contacts.single;

        await connector.setPathOverride(
          staleSnapshot,
          pathLen: 0,
          pathBytes: Uint8List(0),
        );

        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
              ChangeNotifierProvider<AppSettingsService>.value(value: settings),
            ],
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: RepeaterHubScreen(
                repeater: staleSnapshot,
                password: 'secret',
                isAdmin: false,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text(_l10n.chat_directForced), findsOneWidget);
        // Drain Connector's 750ms coalesced write timer before teardown.
        await tester.pump(const Duration(seconds: 1));
      },
    );

    testWidgets(
      'preparePathForContactSend and RepeaterHubScreen honor pre-sync override while full sync is in flight',
      (tester) async {
        final connector = _TestConnector();
        final settings = AppSettingsService();
        await settings.loadSettings();
        addTearDown(connector.dispose);

        final key = List<int>.generate(32, (i) => 180 + i);
        connector.handleFrameForTest(
          _contactFrame(key, name: 'SyncRpt', encodedPathLen: 0xFF),
        );
        final staleSnapshot = connector.contacts.single;

        await connector.setPathOverride(
          staleSnapshot,
          pathLen: 0,
          pathBytes: Uint8List(0),
        );

        // Start a full sync; _contacts is cleared while the radio has not yet
        // resent SyncRpt.
        await connector.getContacts();
        connector.handleFrameForTest([respCodeContactsStart, 1, 0, 0, 0]);
        expect(connector.contacts, isEmpty);
        connector.sentFrames.clear();

        final selection = await connector.preparePathForContactSend(
          staleSnapshot,
        );
        expect(selection.useFlood, isFalse);
        expect(selection.hopCount, 0);
        expect(selection.pathBytes, isEmpty);
        expect(
          connector.sentFrames.map((f) => f[0]),
          contains(cmdAddUpdateContact),
        );
        expect(
          connector.sentFrames.map((f) => f[0]),
          isNot(contains(cmdResetPath)),
        );

        connector.connected = false;
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
              ChangeNotifierProvider<AppSettingsService>.value(value: settings),
            ],
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: RepeaterHubScreen(
                repeater: staleSnapshot,
                password: 'secret',
                isAdmin: false,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text(_l10n.chat_directForced), findsOneWidget);
        // Drain sync watchdog and coalesced write timers before teardown.
        await tester.pump(const Duration(seconds: 21));
      },
    );
  });

  group('LoginRoutingControls', () {
    testWidgets(
      'marks Direct (not Auto) when pathOverride is 0 and allows selecting Direct',
      (tester) async {
        final connector = _RecordingOverrideConnector();
        addTearDown(connector.dispose);

        final directContact = Contact(
          publicKey: Uint8List.fromList(List<int>.generate(32, (i) => i + 1)),
          name: 'DirectNode',
          type: advTypeRepeater,
          pathLength: -1,
          path: Uint8List(0),
          pathOverride: 0,
          pathOverrideBytes: Uint8List(0),
          lastSeen: DateTime(2026),
        );

        await tester.pumpWidget(
          ChangeNotifierProvider<MeshCoreConnector>.value(
            value: connector,
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: LoginRoutingControls(contact: directContact),
              ),
            ),
          ),
        );

        expect(find.byIcon(Icons.near_me), findsOneWidget);

        // Open the routing popup menu.
        await tester.tap(find.byTooltip(_l10n.login_routingMode));
        await tester.pumpAndSettle();

        final rows = tester
            .widgetList<MeshMenuItemRow>(find.byType(MeshMenuItemRow))
            .toList();
        final autoRow = rows.firstWhere(
          (r) => r.label == _l10n.login_autoUseSavedPath,
        );
        final directRow = rows.firstWhere(
          (r) => r.label == _l10n.routing_modeDirect,
        );
        final floodRow = rows.firstWhere(
          (r) => r.label == _l10n.login_forceFloodMode,
        );

        expect(autoRow.selected, isFalse);
        expect(directRow.selected, isTrue);
        expect(floodRow.selected, isFalse);

        // Selecting Direct sets pathLen: 0, empty bytes.
        await tester.tap(find.text(_l10n.routing_modeDirect));
        await tester.pumpAndSettle();
        expect(connector.setOverrideCalls, 1);
        expect(connector.lastPathLen, 0);
        expect(connector.lastPathBytes, isEmpty);
      },
    );
  });
}
