import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/games/chess/chess_game.dart';
import 'package:meshcore_open/games/chess/chess_link.dart';
import 'package:meshcore_open/games/chess/chess_packets.dart';
import 'package:meshcore_open/games/chess/chess_service.dart';
import 'package:meshcore_open/games/chess/chess_store.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/services/image_codec_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/received_image_store.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/timeout_prediction_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

class _InMemoryMesh {
  final List<_InMemoryChessLink> links = [];

  void deliver(_InMemoryChessLink from, String channelId, Uint8List payload) {
    for (final to in links) {
      if (identical(to, from)) continue;
      to.controller.add(ChessIncoming(channelId, payload));
    }
  }
}

class _InMemoryChessLink extends ChangeNotifier implements ChessLink {
  final _InMemoryMesh mesh;
  @override
  final String selfName;
  @override
  final String storageScope;
  final StreamController<ChessIncoming> controller = StreamController.broadcast(
    sync: true,
  );

  _InMemoryChessLink(this.mesh, this.selfName, this.storageScope) {
    mesh.links.add(this);
  }

  @override
  Stream<ChessIncoming> get incoming => controller.stream;

  @override
  Future<bool> send(String channelId, Uint8List payload) async {
    mesh.deliver(this, channelId, payload);
    return true;
  }

  @override
  bool get canSend => true;

  @override
  void notify(String channelId, String text) {}

  @override
  AppLocalizations get l10n => _l10n;

  @override
  void dispose() {
    controller.close();
    super.dispose();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync(
    'chess_channel_chat_test',
  );
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  tearDownAll(() {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  var scopeCounter = 0;

  Future<({ChessService viewer, ChessService bob})> startActiveGame(
    WidgetTester tester, {
    required String channelId,
  }) async {
    final mesh = _InMemoryMesh();
    final now = DateTime(2026, 11, 21, 12);
    final batch = ++scopeCounter;

    ChessService makePlayer(String name, int seed) {
      final link = _InMemoryChessLink(
        mesh,
        name,
        'c${batch}_${name.toLowerCase()}',
      );
      final service = ChessService(
        link: link,
        store: ChessStore(),
        clock: () => now,
        random: Random(seed),
        answerDelayMin: Duration.zero,
        answerDelayMax: Duration.zero,
        startHousekeeping: false,
      );
      addTearDown(() {
        service.dispose();
        link.dispose();
      });
      return service;
    }

    final alice = makePlayer('Alice', 1);
    final bob = makePlayer('Bob', 2);
    final viewer = makePlayer('Carol', 3);

    final invite = await alice.createInvite(
      channelId: channelId,
      colour: ChessColourPreference.white,
    );
    expect(invite, isNotNull);
    final bobInvite = bob.gamesForChannel(channelId).single;
    expect(await bob.accept(bobInvite), isTrue);
    // Let zero-delay confirmation timers deliver the game info packet before
    // Alice plays e4 so Bob and the spectator apply the move from ply 0.
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump(const Duration(milliseconds: 1));
    expect(
      bob.gamesForChannel(channelId).single.status,
      ChessGameStatus.active,
    );
    expect(
      viewer.gamesForChannel(channelId).single.status,
      ChessGameStatus.active,
    );
    final aliceGame = alice.gamesForChannel(channelId).single;
    expect(aliceGame.status, ChessGameStatus.active);
    expect(await alice.makeMove(aliceGame, 'e2e4'), isTrue);
    await tester.pump();
    for (final p in [viewer, bob]) {
      final g = p.gamesForChannel(channelId).single;
      expect(g.status, ChessGameStatus.active);
      expect(g.ply, 1);
      expect(g.sanMoves, ['e4']);
    }

    return (viewer: viewer, bob: bob);
  }

  testWidgets(
    'renders start notice and live Watch card, and Game notices menu item toggles visibility without deleting game',
    (tester) async {
      _useSmallView(tester);
      final env = await _ensureConnected(tester);
      final channel = env.connector.channels[0];
      final channelId = channel.storageId!;
      await tester.runAsync(
        () => env.settings.setChannelGameNotices(channelId, true),
      );
      final games = await startActiveGame(tester, channelId: channelId);

      await _pumpChannelChat(
        tester,
        env: env,
        chess: games.viewer,
        channelIndex: 0,
      );

      expect(find.text('Alice started a chess game with Bob'), findsOneWidget);
      expect(find.text('Alice played e4'), findsOneWidget);
      expect(find.text(_l10n.chess_noticeWatch), findsOneWidget);
      expect(find.text(_l10n.chess_statusYourMove), findsNothing);

      // Hide game notices from the overflow menu.
      await tester.tap(find.byIcon(Icons.more_vert));
      await _settle(tester);
      await tester.tap(find.text(_l10n.channels_gameNotices));
      await _settle(tester);

      expect(find.text('Alice started a chess game with Bob'), findsNothing);
      expect(find.text('Alice played e4'), findsNothing);
      expect(find.text(_l10n.chess_noticeWatch), findsNothing);
      expect(env.settings.gameNoticesVisible(channelId), isFalse);
      final keptGames = games.viewer.gamesForChannel(channelId);
      expect(keptGames, hasLength(1));
      expect(keptGames.single.status, ChessGameStatus.active);

      // Show game notices again from the overflow menu.
      await tester.tap(find.byIcon(Icons.more_vert));
      await _settle(tester);
      await tester.tap(find.text(_l10n.channels_gameNotices));
      await _settle(tester);

      expect(find.text('Alice started a chess game with Bob'), findsOneWidget);
      expect(find.text('Alice played e4'), findsOneWidget);
      expect(find.text(_l10n.chess_noticeWatch), findsOneWidget);
      expect(env.settings.gameNoticesVisible(channelId), isTrue);

      await _tearDown(tester);
    },
  );

  testWidgets(
    'active game on player turn renders live card with Your move action',
    (tester) async {
      _useSmallView(tester);
      final env = await _ensureConnected(tester);
      final channel = env.connector.channels[0];
      final channelId = channel.storageId!;
      await tester.runAsync(
        () => env.settings.setChannelGameNotices(channelId, true),
      );
      final games = await startActiveGame(tester, channelId: channelId);

      await _pumpChannelChat(
        tester,
        env: env,
        chess: games.bob,
        channelIndex: 0,
      );

      expect(find.text('Alice started a chess game with Bob'), findsOneWidget);
      expect(find.text('Alice played e4'), findsOneWidget);
      expect(find.text(_l10n.chess_statusYourMove), findsOneWidget);
      expect(find.text(_l10n.chess_noticeWatch), findsNothing);

      await _tearDown(tester);
    },
  );
}

void _useSmallView(WidgetTester tester) {
  tester.view.physicalSize = const Size(400, 700);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _tearDown(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(minutes: 1));
}

class _TestEnv {
  final MeshCoreConnector connector;
  final AppSettingsService settings;
  final List<SingleChildWidget> baseProviders;

  const _TestEnv({
    required this.connector,
    required this.settings,
    required this.baseProviders,
  });
}

/// One review-radio connection shared by the tests: reconnecting it in the
/// same run does not resend the channel list.
_TestEnv? _shared;

Future<_TestEnv> _ensureConnected(WidgetTester tester) async {
  final existing = _shared;
  if (existing != null) return existing;

  final storage = StorageService();
  final connector = MeshCoreConnector();
  final retry = MessageRetryService();
  final settings = AppSettingsService();
  final translation = TranslationService(settings);
  await tester.runAsync(() async {
    await settings.loadSettings();
    connector.initialize(
      retryService: retry,
      pathHistoryService: PathHistoryService(storage),
      appSettingsService: settings,
      translationService: translation,
    );
    connector.reviewRadioFactoryForTest = () => ReviewRadio(
      scheduledMessageInterval: const Duration(hours: 1),
      ackDelay: const Duration(hours: 1),
      replyDelay: const Duration(hours: 1),
    );
    await connector.connectReview();
    final end = DateTime.now().add(const Duration(seconds: 8));
    while ((connector.contacts.isEmpty || connector.channels.length < 2) &&
        DateTime.now().isBefore(end)) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
  });
  expect(connector.channels.length, greaterThanOrEqualTo(2));

  connector.handleFrameForTest(
    ReviewFrames.channelMessage(
      channelIndex: connector.channels[0].index,
      sender: 'Alice',
      message: 'Anyone up for chess?',
      timestampSecs:
          DateTime(2026, 11, 21, 11, 59).millisecondsSinceEpoch ~/ 1000,
    ),
  );

  final env = _TestEnv(
    connector: connector,
    settings: settings,
    baseProviders: <SingleChildWidget>[
      ChangeNotifierProvider.value(value: connector),
      ChangeNotifierProvider.value(value: retry),
      ChangeNotifierProvider.value(value: PathHistoryService(storage)),
      ChangeNotifierProvider.value(value: settings),
      ChangeNotifierProvider.value(value: BleDebugLogService()),
      ChangeNotifierProvider.value(value: AppDebugLogService()),
      ChangeNotifierProvider.value(value: ChatTextScaleService()),
      ChangeNotifierProvider.value(value: translation),
      ChangeNotifierProvider.value(value: UiViewStateService()),
      Provider.value(value: storage),
      ChangeNotifierProvider.value(
        value: MapTileCacheService(appSettingsService: settings),
      ),
      ChangeNotifierProvider.value(value: TimeoutPredictionService(storage)),
      ChangeNotifierProvider.value(value: ImageCodecService(settings)),
      ChangeNotifierProvider.value(value: ReceivedImageStore()),
    ],
  );
  _shared = env;
  return env;
}

Future<void> _pumpChannelChat(
  WidgetTester tester, {
  required _TestEnv env,
  required ChessService chess,
  required int channelIndex,
}) async {
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ...env.baseProviders,
        ChangeNotifierProvider<ChessService>.value(value: chess),
      ],
      child: MaterialApp(
        theme: MeshTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: ChannelChatScreen(channel: env.connector.channels[channelIndex]),
      ),
    ),
  );
  await _settle(tester);
}
