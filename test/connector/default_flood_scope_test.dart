import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/connector/pending_command_replies.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/notification_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/region_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition, {int seconds = 8}) async {
  final end = DateTime.now().add(Duration(seconds: seconds));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 25));
  }
}

/// Review radio that records every frame the app sends.
class _RecordingRadio extends ReviewRadio {
  _RecordingRadio({required super.firmwareVerCode})
    : super(
        scheduledMessageInterval: const Duration(hours: 1),
        ackDelay: const Duration(milliseconds: 50),
        replyDelay: const Duration(hours: 1),
      );

  final List<Uint8List> sent = [];

  /// SET_FLOOD_SCOPE frames sent while connecting, moved out of [sent].
  late final List<List<int>> scopeAtConnect;

  /// Runs once, when a region is set.
  void Function()? onRegionSet;

  /// The app's first request, not answered until [answerAppStart].
  bool holdAppStart = false;
  Uint8List? _heldAppStart;

  void answerAppStart() {
    holdAppStart = false;
    super.handle(_heldAppStart!);
  }

  @override
  void handle(Uint8List frame) {
    if (holdAppStart && frame[0] == cmdAppStart) {
      _heldAppStart = Uint8List.fromList(frame);
      return;
    }
    sent.add(Uint8List.fromList(frame));
    super.handle(frame);
    if (frame[0] == cmdSetFloodScope && frame.length > 2) {
      onRegionSet?.call();
      onRegionSet = null;
    }
  }

  List<String> get channelSendOrder => [
    for (final f in sent)
      if (f[0] == cmdSetFloodScope)
        f.length > 2 ? 'region' : 'reset'
      else if (f[0] == cmdSendChannelTxtMsg)
        'text',
  ];

  Iterable<Uint8List> withCode(int code) =>
      sent.where((f) => f.isNotEmpty && f[0] == code);
}

// NotificationService is a process-wide singleton whose reply stream can be
// listened to once, so every test shares one connector and reconnects it to a
// fresh radio.
late MeshCoreConnector _connector;

Future<(MeshCoreConnector, _RecordingRadio)> _connect(int verCode) async {
  final connector = _connector;
  final radio = _RecordingRadio(firmwareVerCode: verCode);
  connector.reviewRadioFactoryForTest = () => radio;
  await connector.connectReview();
  addTearDown(connector.disconnect);
  await _waitFor(
    () => connector.firmwareVerCode == verCode && connector.channels.isNotEmpty,
  );
  // Let the version-gated config queries go out.
  await Future<void>.delayed(const Duration(milliseconds: 200));
  radio.scopeAtConnect = [
    for (final frame in radio.withCode(cmdSetFloodScope)) frame.toList(),
  ];
  radio.sent.removeWhere((f) => f.isNotEmpty && f[0] == cmdSetFloodScope);
  return (connector, radio);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final notificationService = NotificationService();

  setUpAll(() async {
    notificationService.suppressNotifications(true);
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    _connector = MeshCoreConnector();
    final retryService = MessageRetryService();
    _connector.initialize(
      retryService: retryService,
      pathHistoryService: PathHistoryService(StorageService()),
    );
    addTearDown(() {
      _connector.dispose();
      retryService.dispose();
      notificationService.suppressNotifications(false);
    });
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  group('frames', () {
    test('SET_DEFAULT_FLOOD_SCOPE layout', () {
      final frame = buildSetDefaultFloodScopeFrame('#eu-west');
      expect(frame.length, 1 + 31 + 16);
      expect(frame[0], cmdSetDefaultFloodScope);
      expect(String.fromCharCodes(frame.sublist(1, 8)), 'eu-west');
      expect(frame.sublist(8, 32).every((b) => b == 0), isTrue);
      expect(frame.sublist(32), floodScopeKeyForRegion('eu-west'));
    });

    test('empty region clears the default', () {
      expect(buildSetDefaultFloodScopeFrame(''), [cmdSetDefaultFloodScope]);
    });

    test('names of 31+ bytes are rejected', () {
      expect(
        () => buildSetDefaultFloodScopeFrame('a' * 31),
        throwsArgumentError,
      );
      expect(buildSetDefaultFloodScopeFrame('a' * 30).length, 48);
    });

    test('DEFAULT_FLOOD_SCOPE reply parses name and key', () {
      final set = buildSetDefaultFloodScopeFrame('eu');
      final reply = Uint8List.fromList([
        respCodeDefaultFloodScope,
        ...set.sublist(1),
      ]);
      final parsed = parseDefaultFloodScopeFrame(reply)!;
      expect(parsed.name, 'eu');
      expect(parsed.key, floodScopeKeyForRegion('eu'));
    });

    test('empty or short DEFAULT_FLOOD_SCOPE reply means none', () {
      expect(
        parseDefaultFloodScopeFrame(
          Uint8List.fromList([respCodeDefaultFloodScope]),
        ),
        isNull,
      );
      expect(
        parseDefaultFloodScopeFrame(
          Uint8List.fromList([respCodeDefaultFloodScope, 0x65, 0x75]),
        ),
        isNull,
      );
    });

    test('explicit unscoped frame and reply mapping', () {
      expect(buildSetFloodScopeUnscopedFrame(), [cmdSetFloodScope, 1]);
      expect(
        replyCodeForCommand(buildGetDefaultFloodScopeFrame()),
        respCodeDefaultFloodScope,
      );
      expect(
        replyCodeForCommand(buildSetDefaultFloodScopeFrame('eu')),
        respCodeOk,
      );
      expect(
        replyCodeForCommand(buildSetFloodScopeUnscopedFrame()),
        respCodeOk,
      );
    });
  });

  // The radio keeps the region of a channel send that was cut off.
  test('connecting clears a region left on the radio', () async {
    final (connector, radio) = await _connect(8);
    expect(radio.scopeAtConnect, [
      [cmdSetFloodScope, 0],
    ]);
    await connector.disconnect();
    final (_, older) = await _connect(7);
    expect(older.scopeAtConnect, isEmpty, reason: 'unknown to ver 7');
    await connector.disconnect();
    final (_, again) = await _connect(8);
    expect(again.scopeAtConnect, hasLength(1), reason: 'every connection');
  });

  test('a refresh during a channel send keeps its region', () async {
    final (connector, radio) = await _connect(11);
    final channel = connector.channels.firstWhere((c) => !c.isEmpty);
    await connector.setChannelRegion(channel.index, 'eu');
    // A message just came in, so the send waits with the region already set.
    connector.handleFrameForTest(
      ReviewFrames.channelMessage(
        channelIndex: channel.index,
        sender: 'Sam',
        message: 'hi',
        timestampSecs: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      ),
    );
    late final Future<void> refresh;
    radio.onRegionSet = () => refresh = connector.refreshDeviceInfo();
    await connector.sendChannelMessage(channel, 'with a region');
    await refresh;
    expect(radio.channelSendOrder, ['region', 'text', 'reset']);
  });

  test(
    'a send before the radio has introduced itself keeps its region',
    () async {
      final (connector, _) = await _connect(11);
      final channel = connector.channels.firstWhere((c) => !c.isEmpty);
      await connector.setChannelRegion(channel.index, 'eu');
      await connector.disconnect();

      final radio = _RecordingRadio(firmwareVerCode: 11)..holdAppStart = true;
      connector.reviewRadioFactoryForTest = () => radio;
      final connecting = connector.connectReview();
      await _waitFor(
        () => connector.isConnected && connector.firmwareVerCode == 11,
      );
      await connector.setChannelRegion(channel.index, 'eu');
      connector.handleFrameForTest(
        ReviewFrames.channelMessage(
          channelIndex: channel.index,
          sender: 'Sam',
          message: 'hi',
          timestampSecs: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        ),
      );
      radio.onRegionSet = radio.answerAppStart;
      await connector.sendChannelMessage(channel, 'with a region');
      await connecting;
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(radio.channelSendOrder, ['region', 'text', 'reset']);
    },
  );

  group('version gating', () {
    test('ver 10: no default scope query, "no region" sends plain', () async {
      final (connector, radio) = await _connect(10);
      expect(connector.supportsDefaultFloodScope, isFalse);
      expect(connector.supportsExplicitUnscopedFlood, isFalse);
      expect(radio.withCode(cmdGetDefaultFloodScope), isEmpty);

      final channel = connector.channels.first;
      await connector.setChannelRegion(channel.index, kUnscopedRegion);
      await connector.sendChannelMessage(channel, 'hi');
      expect(radio.withCode(cmdSetFloodScope), isEmpty);
    });

    test('ver 11: queries default but never sends [54,1]', () async {
      final (connector, radio) = await _connect(11);
      expect(connector.supportsDefaultFloodScope, isTrue);
      expect(connector.supportsExplicitUnscopedFlood, isFalse);
      expect(radio.withCode(cmdGetDefaultFloodScope), isNotEmpty);

      await connector.setDefaultFloodScope('eu');
      await _waitFor(() => connector.defaultFloodScopeName == 'eu');

      final channel = connector.channels.first;
      await connector.setChannelRegion(channel.index, kUnscopedRegion);
      expect(connector.channelUsesRadioDefaultScope(channel.index), isTrue);
      await connector.sendChannelMessage(channel, 'hi');
      expect(radio.withCode(cmdSetFloodScope), isEmpty);
    });

    test(
      'ver 14: "no region" forces unscoped, default follows radio',
      () async {
        final (connector, radio) = await _connect(14);
        expect(connector.supportsExplicitUnscopedFlood, isTrue);

        await connector.setDefaultFloodScope('eu');
        await _waitFor(() => connector.defaultFloodScopeName == 'eu');
        expect(connector.defaultFloodScopeKey, floodScopeKeyForRegion('eu'));

        final channel = connector.channels.first;
        // Following the default: no scope command, the radio default applies.
        expect(connector.channelUsesRadioDefaultScope(channel.index), isTrue);
        await connector.sendChannelMessage(channel, 'one');
        expect(radio.withCode(cmdSetFloodScope), isEmpty);
        // The stored label names the region the radio actually applied.
        expect(connector.getChannelMessages(channel).last.region, 'eu');

        // Explicit "no region": [54,1] around the send, then reset [54,0].
        await connector.setChannelRegion(channel.index, kUnscopedRegion);
        expect(connector.channelUsesRadioDefaultScope(channel.index), isFalse);
        expect(connector.getEffectiveChannelRegion(channel.index), '');
        await connector.sendChannelMessage(channel, 'two');
        final scopeFrames = radio.withCode(cmdSetFloodScope).toList();
        expect(scopeFrames.map((f) => f.toList()), [
          [cmdSetFloodScope, 1],
          [cmdSetFloodScope, 0],
        ]);
        expect(
          connector.getChannelMessages(channel).last.region,
          anyOf(isNull, isEmpty),
        );

        // Clearing the radio default.
        await connector.setDefaultFloodScope('');
        await _waitFor(() => connector.defaultFloodScopeName == null);
      },
    );

    test(
      'app default "no region" applies to channels without their own',
      () async {
        final (connector, radio) = await _connect(14);
        final channel = connector.channels.first;
        await connector.setDefaultRegion(kUnscopedRegion);
        await connector.sendChannelMessage(channel, 'hi');
        expect(radio.withCode(cmdSetFloodScope).map((f) => f.toList()).first, [
          cmdSetFloodScope,
          1,
        ]);
        // A channel's own region still wins over the app default.
        await connector.setChannelRegion(channel.index, 'eu');
        expect(connector.getEffectiveChannelRegion(channel.index), 'eu');
      },
    );
  });
}
