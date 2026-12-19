import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/path_selection.dart';
import 'package:meshcore_open/screens/coordinate_map_screen.dart';
import 'package:meshcore_open/screens/node_location_screen.dart';
import 'package:meshcore_open/screens/repeater_device_info_screen.dart';
import 'package:meshcore_open/screens/repeater_hub_screen.dart';
import 'package:meshcore_open/screens/share_contact_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/qr_code_display.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

/// A connected radio that records what is sent and lets the test answer.
class _FakeRadio extends MeshCoreConnector {
  final _frames = StreamController<Uint8List>.broadcast();
  final List<Uint8List> sent = [];
  ({DateTime at, int? firmwareLevel})? login;
  bool connected;

  _FakeRadio({this.login, this.connected = true});

  @override
  bool get isConnected => connected;

  @override
  Stream<Uint8List> get receivedFrames => _frames.stream;

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async => sent.add(data);

  @override
  Future<PathSelection> preparePathForContactSend(Contact contact) async =>
      const PathSelection(pathBytes: [], hopCount: 0, useFlood: false);

  @override
  void trackRepeaterAck({
    required Contact contact,
    required PathSelection selection,
    required String text,
    required int timestampSeconds,
    int attempt = 0,
  }) {}

  @override
  ({DateTime at, int? firmwareLevel})? repeaterLogin(Uint8List publicKey) =>
      login;

  void emit(List<int> frame) => _frames.add(Uint8List.fromList(frame));

  /// RESP_CODE_SENT then the PUSH_CODE_BINARY_RESPONSE with [text].
  void answerOwnerInfo(String text) {
    const tag = [1, 2, 3, 4];
    emit([respCodeSent, 0, ...tag, 0, 0, 0, 0]);
    emit([pushCodeBinaryResponse, 0, ...tag, ...utf8.encode(text)]);
  }

  /// A room post: signed text from the room's key, the author's key
  /// prefix before the text, and no `XX|` prefix.
  void postFromRoom(Contact room, String text) {
    emit([
      respCodeContactMsgRecvV3,
      0,
      0,
      0,
      ...room.publicKey.sublist(0, 6),
      0,
      txtTypeSigned,
      0,
      0,
      0,
      0,
      9,
      9,
      9,
      9,
      ...utf8.encode(text),
      0,
    ]);
  }

  /// The CLI command in the last frame sent, without its `XX|` prefix.
  String get lastCommand =>
      utf8.decode(sent.last.sublist(13, sent.last.length - 1)).substring(3);

  /// Answers the last CLI command as the repeater does: same prefix.
  void answerCommand(Contact repeater, String reply) {
    final prefix = utf8.decode(sent.last.sublist(13, 16));
    emit([
      respCodeContactMsgRecvV3,
      0,
      0,
      0,
      ...repeater.publicKey.sublist(0, 6),
      0,
      txtTypeCliData,
      0,
      0,
      0,
      0,
      ...utf8.encode('$prefix$reply'),
      0,
    ]);
  }
}

class _UnusedCacheManager implements BaseCacheManager {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _SilentTiles extends MapTileCacheService {
  _SilentTiles(AppSettingsService settings)
    : super(appSettingsService: settings, cacheManager: _UnusedCacheManager());

  @override
  Widget buildTileLayer(BuildContext context, {double opacity = 1}) =>
      const SizedBox.shrink();
}

/// Each test uses its own key, since the page keeps replies per repeater.
Contact _repeater(int seed, {int type = advTypeRepeater}) => Contact(
  publicKey: Uint8List.fromList(List<int>.generate(32, (i) => seed + i)),
  name: 'Hilltop RPT',
  type: type,
  pathLength: 0,
  path: Uint8List(0),
  latitude: 38.7979,
  longitude: -9.388,
  lastSeen: DateTime(2026),
);

Future<void> _pump(
  WidgetTester tester,
  MeshCoreConnector connector,
  Widget home,
) async {
  // Tall enough for every cell of the page.
  await tester.binding.setSurfaceSize(const Size(800, 1600));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final settings = AppSettingsService();
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
        ChangeNotifierProvider<AppSettingsService>.value(value: settings),
        ChangeNotifierProvider<MapTileCacheService>.value(
          value: _SilentTiles(settings),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    ),
  );
  await tester.pump();
}

/// Taps the cell's own InkWell, the nearest one above its label.
Future<void> _tapCell(WidgetTester tester, String label) async {
  final cell = find
      .ancestor(of: find.text(label), matching: find.byType(InkWell))
      .first;
  await tester.ensureVisible(cell);
  await tester.tap(cell);
  await tester.pump();
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await PrefsManager.initialize();
  });

  group('replies', () {
    test('owner info splits on the first two newlines only', () {
      final reply = parseOwnerInfoReply(
        Uint8List.fromList([
          ...utf8.encode('v1.19.0\nHilltop RPT\nSolar\nReports: #hilltop'),
          0,
        ]),
      );
      expect(reply.firmware, 'v1.19.0');
      expect(reply.operatorInfo, 'Solar\nReports: #hilltop');
      expect(
        parseOwnerInfoReply(utf8.encode('v1.12.0\nNode\n')).operatorInfo,
        isEmpty,
      );
    });

    test('ver, boot reason, power and owner.info', () {
      expect(parseVerReply('v1.19.0 (Build: 3 Dec 2026)'), (
        version: 'v1.19.0',
        buildDate: '3 Dec 2026',
        buildId: null,
        baseVersion: 'v1.19.0',
      ));
      expect(parseVerReply('> v1.12.0-abc (Build: 1 Jan 2025)\n'), (
        version: 'v1.12.0-abc',
        buildDate: '1 Jan 2025',
        buildId: null,
        baseVersion: 'v1.12.0-abc',
      ));
      expect(
        parseVerReply(
          'MeshCore RAK LTE Repeater 1.0.0-beta.1 build ce3cb097 '
          '(2026-12-14) based on MeshCore v1.19.0',
        ),
        (
          version: 'MeshCore RAK LTE Repeater 1.0.0-beta.1',
          buildDate: '2026-12-14',
          buildId: 'ce3cb097',
          baseVersion: 'v1.19.0',
        ),
      );
      expect(
        parseVerReply('MeshCore RAK LTE Repeater 1.0.0-beta.1 build ce3cb097'),
        (
          version: 'MeshCore RAK LTE Repeater 1.0.0-beta.1',
          buildDate: '',
          buildId: 'ce3cb097',
          baseVersion: null,
        ),
      );
      expect(parseVerReply('Unknown command'), isNull);
      expect(parseVerReply('hello there'), isNull);
      expect(
        parseBootReasonReply('> Reset: Cold Boot; Shutdown: Low Voltage'),
        (reset: 'Cold Boot', shutdown: 'Low Voltage'),
      );
      expect(
        parseBootReasonReply('> Reset: Not available; Shutdown: Not available'),
        (reset: null, shutdown: null),
      );
      expect(parseBootReasonReply('??: pwrmgt.bootreason'), isNull);
      expect(
        parsePowerReply(
          'batt:4100 mV usb:n/a solar_chg:yes ext:no charger:yes',
        ),
        containsPair('solar_chg', 'yes'),
      );
      expect(parsePowerReply('Unknown command'), isNull);
      expect(parseOwnerInfoGetReply('> Club|Sintra'), 'Club\nSintra');
      expect(parseOwnerInfoGetReply('> '), isEmpty);
      expect(parseOwnerInfoGetReply('Unknown command'), isNull);
    });
  });

  testWidgets('asks a v1.12+ repeater once per login', (tester) async {
    final repeater = _repeater(10);
    final radio = _FakeRadio(
      login: (at: DateTime(2026, 12, 6), firmwareLevel: 2),
    );
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: repeater, isAdmin: false),
    );
    expect(radio.sent, hasLength(1));
    expect(radio.sent.single.first, cmdSendBinaryReq);
    expect(radio.sent.single.sublist(33), [reqTypeGetOwnerInfo]);
    expect(find.text(_l10n.common_loading), findsNWidgets(2));

    radio.answerOwnerInfo('v1.19.0\nHilltop RPT\nSolar\nReports: #hilltop');
    await tester.pump();
    await tester.pump();
    expect(find.text('v1.19.0'), findsOneWidget);
    expect(find.text('Solar\nReports: #hilltop'), findsOneWidget);
    expect(
      find.text(
        _l10n.repeaterInfo_adminDetails.toUpperCase(),
        skipOffstage: false,
      ),
      findsNothing,
    );

    // Opening again for the same login sends nothing.
    await _pump(tester, radio, const SizedBox());
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: repeater, isAdmin: false),
    );
    expect(radio.sent, hasLength(1));
    expect(find.text('v1.19.0'), findsOneWidget);

    // A new login asks again.
    radio.login = (at: DateTime(2026, 12, 7), firmwareLevel: 2);
    await _pump(tester, radio, const SizedBox());
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: repeater, isAdmin: false),
    );
    expect(radio.sent, hasLength(2));
  });

  testWidgets('copies the firmware version', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 2));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: _repeater(20), isAdmin: false),
    );
    radio.answerOwnerInfo('v1.19.0\nHilltop RPT\n');
    await tester.pump();
    await tester.pump();
    // Empty operator info is left out.
    expect(find.text(_l10n.repeaterInfo_operatorInfo), findsNothing);
    await tester.tap(find.byTooltip(_l10n.common_copy));
    await tester.pump();
    expect(copied, 'v1.19.0');
    expect(find.text(_l10n.repeaterInfo_firmwareCopied), findsOneWidget);
  });

  testWidgets('an older repeater is not asked and the page says why', (
    tester,
  ) async {
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 1));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: _repeater(30), isAdmin: false),
    );
    await tester.pump();
    expect(radio.sent, isEmpty);
    expect(find.text(_l10n.repeaterInfo_needsFirmware), findsOneWidget);
    expect(find.byTooltip(_l10n.repeater_refresh), findsNothing);
  });

  testWidgets('admins ask for each value with its own tap', (tester) async {
    final repeater = _repeater(40);
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 2));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: repeater, isAdmin: true),
    );
    // No admin command while the owner info request is out.
    await _tapCell(tester, _l10n.deviceInfo_model);
    expect(radio.sent, hasLength(1));
    radio.answerOwnerInfo('v1.19.0\nHilltop RPT\nSolar');
    await tester.pump();
    await tester.pump();
    expect(radio.sent, hasLength(1));
    expect(find.text(_l10n.repeaterInfo_tapToLoad), findsNWidgets(4));

    await _tapCell(tester, _l10n.deviceInfo_model);
    expect(radio.sent, hasLength(2));
    expect(radio.lastCommand, 'board');
    expect(find.text(_l10n.common_loading), findsOneWidget);
    // Refresh waits too, so the replies can't be mixed up.
    expect(
      tester
          .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.refresh))
          .onPressed,
      isNull,
    );
    radio.answerCommand(repeater, 'Elecrow ThinkNode M6');
    await tester.pump();
    await tester.pump();
    expect(find.text('Elecrow ThinkNode M6'), findsOneWidget);
    expect(find.text(_l10n.repeaterInfo_tapToLoad), findsNWidgets(3));

    // A reply the page can't read is a failure, not "Not on this firmware".
    await _tapCell(tester, _l10n.repeaterInfo_power);
    radio.answerCommand(repeater, 'garbage');
    await tester.pump();
    await tester.pump();
    expect(
      find.text(
        _l10n.repeater_actionFailed(_l10n.repeaterInfo_power, 'garbage'),
      ),
      findsOneWidget,
    );
    expect(find.text(_l10n.repeaterInfo_notOnFirmware), findsNothing);
    expect(find.text(_l10n.repeaterInfo_tapToLoad), findsNWidgets(3));

    await _tapCell(tester, _l10n.repeaterInfo_power);
    expect(radio.sent, hasLength(4));
    expect(radio.lastCommand, 'power');
    radio.answerCommand(
      repeater,
      'batt:4100 mV usb:n/a solar_chg:yes ext:no charger:yes',
    );
    await tester.pump();
    await tester.pump();
    expect(
      find.text('Solar: Yes\nExternal: No\nCharging: Yes'),
      findsOneWidget,
    );

    await _tapCell(tester, _l10n.repeaterInfo_lastReset);
    expect(radio.lastCommand, 'get pwrmgt.bootreason');
    radio.answerCommand(repeater, '??: pwrmgt.bootreason');
    await tester.pump();
    await tester.pump();
    expect(find.text(_l10n.repeaterInfo_notOnFirmware), findsOneWidget);
    expect(radio.sent, hasLength(5));
  });

  testWidgets('a board that can\'t tell the reset reason says so', (
    tester,
  ) async {
    final repeater = _repeater(45);
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 1));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: repeater, isAdmin: true),
    );
    await _tapCell(tester, _l10n.repeaterInfo_lastReset);
    // v1.12-v1.16 on boards other than nRF52.
    radio.answerCommand(repeater, 'ERROR: Power management not supported');
    await tester.pump();
    await tester.pump();
    expect(find.text(_l10n.repeaterInfo_notOnBoard), findsOneWidget);
    expect(find.text(_l10n.repeaterInfo_notOnFirmware), findsNothing);
    // Nothing to ask again.
    await _tapCell(tester, _l10n.repeaterInfo_lastReset);
    expect(radio.sent, hasLength(1));
  });

  testWidgets('a room with no operator info says it is not set', (
    tester,
  ) async {
    final room = _repeater(52, type: advTypeRoom);
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 1));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: room, isAdmin: true),
    );
    await _tapCell(tester, _l10n.repeaterInfo_operatorInfo);
    radio.answerCommand(room, '> ');
    await tester.pump();
    await tester.pump();
    expect(find.text(_l10n.repeaterInfo_operatorInfoNotSet), findsOneWidget);
    // Nothing to ask again.
    await _tapCell(tester, _l10n.repeaterInfo_operatorInfo);
    expect(radio.sent, hasLength(1));
  });

  testWidgets('a send the radio rejects fails at once', (tester) async {
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 2));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: _repeater(87), isAdmin: false),
    );
    radio.emit([respCodeErr, 2]);
    await tester.pump();
    await tester.pump();
    expect(find.text(_l10n.repeaterInfo_ownerInfoFailed), findsOneWidget);
  });

  testWidgets('a version from ver doesn\'t hide a failed owner request', (
    tester,
  ) async {
    final repeater = _repeater(85);
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 2));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: repeater, isAdmin: true),
    );
    radio.emit([respCodeSent, 0, 1, 2, 3, 4, 0, 0, 0, 0]);
    await tester.pump(const Duration(seconds: 11));
    await tester.pump();
    expect(find.text(_l10n.repeaterInfo_ownerInfoFailed), findsOneWidget);

    await _tapCell(tester, _l10n.deviceInfo_buildDate);
    expect(radio.lastCommand, 'ver');
    radio.answerCommand(repeater, 'v1.19.0 (Build: 3 Dec 2026)');
    await tester.pump();
    await tester.pump();
    expect(find.text('3 Dec 2026'), findsOneWidget);
    expect(find.text(_l10n.repeaterInfo_ownerInfoFailed), findsOneWidget);
  });

  testWidgets('a forked firmware ver shows its version, build and base', (
    tester,
  ) async {
    final repeater = _repeater(86);
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 0));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: repeater, isAdmin: true),
    );
    await tester.pump();
    await _tapCell(tester, _l10n.settings_infoFirmware);
    expect(radio.lastCommand, 'ver');
    radio.answerCommand(
      repeater,
      'MeshCore RAK LTE Repeater 1.0.0-beta.1 build ce3cb097 (2026-12-14) '
      'based on MeshCore v1.19.0',
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('MeshCore RAK LTE Repeater 1.0.0-beta.1'), findsOneWidget);
    expect(find.text(_l10n.repeaterInfo_basedOn('v1.19.0')), findsOneWidget);
    expect(find.text('2026-12-14'), findsOneWidget);
    expect(find.text(_l10n.repeaterInfo_buildId('ce3cb097')), findsOneWidget);
    expect(find.textContaining('Build: '), findsNothing);
  });

  testWidgets('room admins ask for the firmware and operator info', (
    tester,
  ) async {
    final room = _repeater(50, type: advTypeRoom);
    // Rooms never get the owner info request, whatever the level says.
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 2));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: room, isAdmin: true),
    );
    await tester.pump();
    expect(radio.sent, isEmpty);
    await _tapCell(tester, _l10n.settings_infoFirmware);
    expect(radio.lastCommand, 'ver');
    // A post pushed by the room meanwhile is not the reply.
    radio.postFromRoom(room, 'hello everyone');
    await tester.pump();
    await tester.pump();
    expect(find.text(_l10n.repeaterInfo_notOnFirmware), findsNothing);
    radio.answerCommand(room, 'v1.19.0 (Build: 3 Dec 2026)');
    await tester.pump();
    await tester.pump();
    // One reply fills both cells.
    expect(find.text('v1.19.0'), findsOneWidget);
    expect(find.text('3 Dec 2026'), findsOneWidget);
    expect(radio.sent, hasLength(1));

    await _tapCell(tester, _l10n.repeaterInfo_operatorInfo);
    expect(radio.lastCommand, 'get owner.info');
    radio.answerCommand(room, '> Club room|Sintra');
    await tester.pump();
    await tester.pump();
    expect(find.text('Club room\nSintra'), findsOneWidget);
  });

  testWidgets('a room guest is never asked', (tester) async {
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 2));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(
        repeater: _repeater(55, type: advTypeRoom),
        isAdmin: false,
      ),
    );
    await tester.pump();
    expect(radio.sent, isEmpty);
  });

  testWidgets('a wrong tag is ignored and a late reply still counts', (
    tester,
  ) async {
    final radio = _FakeRadio(login: (at: DateTime(2026), firmwareLevel: 2));
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: _repeater(80), isAdmin: false),
    );
    IconButton refresh() => tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.refresh),
    );
    expect(refresh().onPressed, isNull);

    // No estimate in RESP_CODE_SENT: the page waits 10 s.
    radio.emit([respCodeSent, 0, 1, 2, 3, 4, 0, 0, 0, 0]);
    radio.emit([pushCodeBinaryResponse, 0, 9, 9, 9, 9, ...utf8.encode('v0')]);
    await tester.pump();
    expect(find.text('v0'), findsNothing);
    await tester.pump(const Duration(seconds: 11));
    await tester.pump();
    expect(find.text(_l10n.repeaterInfo_ownerInfoFailed), findsOneWidget);
    expect(refresh().onPressed, isNotNull);

    radio.emit([
      pushCodeBinaryResponse,
      0,
      1,
      2,
      3,
      4,
      ...utf8.encode('v1.19.0\nHilltop RPT\n'),
    ]);
    await tester.pump();
    await tester.pump();
    expect(find.text('v1.19.0'), findsOneWidget);
    expect(radio.sent, hasLength(1));

    // A refresh that gets no reply keeps the values and says so.
    await tester.tap(find.widgetWithIcon(IconButton, Icons.refresh));
    await tester.pump();
    expect(radio.sent, hasLength(2));
    await tester.pump(const Duration(minutes: 2));
    await tester.pump();
    expect(find.text('v1.19.0'), findsOneWidget);
    expect(find.text(_l10n.repeaterInfo_ownerInfoFailed), findsOneWidget);
  });

  testWidgets('opened offline, the page asks for nothing', (tester) async {
    final radio = _FakeRadio(
      login: (at: DateTime(2026), firmwareLevel: 2),
      connected: false,
    );
    await _pump(
      tester,
      radio,
      RepeaterDeviceInfoScreen(repeater: _repeater(90), isAdmin: false),
    );
    await tester.pump();
    expect(radio.sent, isEmpty);
    expect(find.text(_l10n.common_loading), findsNothing);
    expect(find.text(_l10n.repeaterInfo_tapToLoad), findsNWidgets(2));
  });

  testWidgets('the hub offers Device Info except to non-admin room logins', (
    tester,
  ) async {
    Future<bool> shows(int type, {required bool isAdmin}) async {
      await _pump(
        tester,
        _FakeRadio(),
        RepeaterHubScreen(
          repeater: _repeater(60, type: type),
          password: '',
          isAdmin: isAdmin,
        ),
      );
      await tester.pump(const Duration(seconds: 1));
      return find.text(_l10n.repeater_deviceInfoSubtitle).evaluate().isNotEmpty;
    }

    expect(await shows(advTypeRepeater, isAdmin: false), isTrue);
    expect(await shows(advTypeRoom, isAdmin: true), isTrue);
    expect(await shows(advTypeRoom, isAdmin: false), isFalse);
  });

  testWidgets('Share Contact carries a repeater type', (tester) async {
    final repeater = _repeater(70);
    await _pump(
      tester,
      _FakeRadio(),
      ShareContactScreen(
        name: repeater.name,
        publicKeyHex: repeater.publicKeyHex,
        type: advTypeRepeater,
      ),
    );
    expect(find.text(_l10n.contact_typeRepeater), findsOneWidget);
    expect(
      find.text(_l10n.shareContact_info, skipOffstage: false),
      findsNothing,
    );
    final qr = tester.widget<QrCodeDisplay>(find.byType(QrCodeDisplay));
    expect(Uri.parse(qr.data).queryParameters['type'], '$advTypeRepeater');
  });

  testWidgets('the location page shows, copies and opens the coordinates', (
    tester,
  ) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    const launcher = MethodChannel('plugins.flutter.io/url_launcher');
    String? opened;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, (
      call,
    ) async {
      if (call.method == 'launch' || call.method == 'launchUrl') {
        opened = (call.arguments as Map)['url'] as String;
      }
      return true;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        launcher,
        null,
      ),
    );
    await _pump(
      tester,
      _FakeRadio(),
      const NodeLocationScreen(
        name: 'Hilltop RPT',
        type: advTypeRepeater,
        latitude: 38.7979,
        longitude: -9.388,
      ),
    );
    expect(find.text('38.79790, -9.38800'), findsOneWidget);
    await tester.tap(find.text(_l10n.common_copy));
    await tester.pump();
    expect(copied, '38.79790, -9.38800');
    expect(find.text(_l10n.coordinate_copied), findsOneWidget);
    await tester.tap(find.text(_l10n.coordinate_openInMaps));
    await tester.pump();
    expect(opened, allOf(contains('38.7979'), contains('-9.388')));

    // The map is live, with its zoom buttons; Copy and Open in maps are
    // only the buttons under it.
    expect(find.byType(CoordinateMapScreen), findsOneWidget);
    expect(
      tester
          .widget<FlutterMap>(find.byType(FlutterMap))
          .options
          .interactionOptions
          .flags,
      isNot(InteractiveFlag.none),
    );
    expect(find.byTooltip(_l10n.map_zoomIn), findsOneWidget);
    expect(find.byTooltip(_l10n.coordinate_openInMaps), findsNothing);
    expect(find.byTooltip(_l10n.coordinate_copyLocation), findsNothing);
    // No floating coordinates label over the map either.
    expect(find.byIcon(Icons.location_on_outlined), findsNothing);

    // At large text on a small phone the part under the map takes at most
    // half the page and scrolls.
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.binding.setSurfaceSize(const Size(320, 568));
    await tester.pump();
    final details = find.ancestor(
      of: find.text('38.79790, -9.38800'),
      matching: find.byType(SingleChildScrollView),
    );
    expect(
      tester.getSize(details).height,
      lessThanOrEqualTo((568 - kToolbarHeight) / 2),
    );
    final scroll = tester.state<ScrollableState>(
      find.descendant(of: details, matching: find.byType(Scrollable)).first,
    );
    expect(scroll.position.maxScrollExtent, greaterThan(0));

    // On a phone turned sideways the details go beside the map, which keeps
    // all its buttons.
    tester.platformDispatcher.clearTextScaleFactorTestValue();
    await tester.binding.setSurfaceSize(const Size(800, 360));
    await tester.pump();
    expect(
      tester.getTopLeft(find.text('38.79790, -9.38800')).dx,
      greaterThan(tester.getTopRight(find.byType(FlutterMap)).dx),
    );
    expect(
      tester.getTopLeft(find.text('Hilltop RPT')).dy -
          tester.getTopLeft(find.byType(FlutterMap)).dy,
      lessThan(20),
    );
    expect(find.byTooltip(_l10n.map_centerMap).hitTestable(), findsOneWidget);
  });
}
