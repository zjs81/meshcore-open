import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/games/chess/chess_channel_notices.dart';
import 'package:meshcore_open/games/chess/chess_game.dart';
import 'package:meshcore_open/games/chess/chess_link.dart';
import 'package:meshcore_open/games/chess/chess_packets.dart';
import 'package:meshcore_open/games/chess/chess_service.dart';
import 'package:meshcore_open/games/chess/review_chess.dart';
import 'package:meshcore_open/games/chess/ui/chess_channel_card.dart';
import 'package:meshcore_open/games/chess/ui/chess_text.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));
const _channel = 'abcdef0123456789';

ChessPlayer _player(String name, {int? seed}) =>
    ChessPlayer(name: name, commitment: Uint8List(16)..[0] = seed ?? 0);

ChessGame _game({
  ChessGameStatus status = ChessGameStatus.active,
  ChessSide? mySide,
  int ply = 0,
  List<String?> sanMoves = const [],
  String? lastMoveUci,
  ChessEndReason? endReason,
  ChessSide? winner,
  ChessSide? drawOfferedBy,
  int startedAtMs = 1_000,
  int lastActivityMs = 1_000,
  bool hasPosition = true,
}) {
  return ChessGame(
    channelId: _channel,
    gameId: 7,
    status: status,
    deadline: ChessDeadline.hour1,
    inviter: ChessPlayer.inviter(name: 'Alice', commitment: Uint8List(16)),
    white: _player('Alice'),
    black: _player('Bob'),
    mySide: mySide,
    ply: ply,
    sanMoves: sanMoves,
    lastMoveUci: lastMoveUci,
    endReason: endReason,
    winner: winner,
    drawOfferedBy: drawOfferedBy,
    hasPosition: hasPosition,
    createdAtMs: 500,
    startedAtMs: startedAtMs,
    lastActivityMs: lastActivityMs,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  test('a played game has one start row and one live card', () {
    final game = _game(
      mySide: ChessSide.white,
      ply: 3,
      sanMoves: ['e4', 'e5', 'Nf3'],
      lastMoveUci: 'g1f3',
      lastActivityMs: 5_000,
    );
    final notices = chessChannelNotices([game]);
    expect(notices.map((notice) => notice.id), [
      'chess-start:${game.key}',
      'chess-live:${game.key}',
    ]);
    expect(notices.map((notice) => notice.at.millisecondsSinceEpoch), [
      1_000,
      5_000,
    ]);
    expect(chessNoticeAction(game, ChessChannelNoticeKind.started), isNull);
    expect(
      chessNoticeAction(game, ChessChannelNoticeKind.live),
      ChessNoticeAction.watch,
    );
    expect(
      _l10n.chessNoticeSentence(game, ChessChannelNoticeKind.started),
      'Alice started a chess game with Bob',
    );
    expect(
      _l10n.chessNoticeSentence(game, ChessChannelNoticeKind.live),
      'Alice played Nf3',
    );
  });

  test(
    'chessNoticeNames trims inviter whitespace and uses commitments when distinct',
    () {
      final padded = ChessGame(
        channelId: _channel,
        gameId: 8,
        status: ChessGameStatus.active,
        deadline: ChessDeadline.hour1,
        inviter: ChessPlayer.inviter(
          name: '  Alice ',
          commitment: Uint8List(16),
        ),
        white: _player(' Alice '),
        black: _player(' Bob '),
        createdAtMs: 500,
        startedAtMs: 1_000,
        lastActivityMs: 1_000,
      );
      expect(_l10n.chessNoticeNames(padded), ('Alice', 'Bob'));

      final inviterBlack = ChessGame(
        channelId: _channel,
        gameId: 9,
        status: ChessGameStatus.active,
        deadline: ChessDeadline.hour1,
        inviter: ChessPlayer.inviter(
          name: ' Alice ',
          commitment: Uint8List(16)..[0] = 2,
        ),
        white: _player(' Bob ', seed: 1),
        black: _player('Alice', seed: 2),
        createdAtMs: 500,
        startedAtMs: 1_000,
        lastActivityMs: 1_000,
      );
      expect(_l10n.chessNoticeNames(inviterBlack), ('Alice', 'Bob'));

      final sameName = ChessGame(
        channelId: _channel,
        gameId: 10,
        status: ChessGameStatus.active,
        deadline: ChessDeadline.hour1,
        inviter: ChessPlayer.inviter(
          name: 'Alice',
          commitment: Uint8List(16)..[0] = 1,
        ),
        white: _player('Alice', seed: 1),
        black: _player('Alice', seed: 2),
        createdAtMs: 500,
        startedAtMs: 1_000,
        lastActivityMs: 1_000,
      );
      expect(_l10n.chessNoticeNames(sameName), ('Alice', 'Alice'));
    },
  );

  test('chessChannelNotices clamps a future remote startedAtMs', () {
    final game = _game(startedAtMs: 9_000, lastActivityMs: 5_000);
    final notices = chessChannelNotices([game]);
    expect(notices.map((notice) => notice.at.millisecondsSinceEpoch), [
      5_000,
      5_000,
    ]);
  });

  test('your move is only the player who is to move', () {
    final mine = _game(mySide: ChessSide.white);
    expect(
      chessNoticeAction(mine, ChessChannelNoticeKind.live),
      ChessNoticeAction.yourMove,
    );
    final afterMine = _game(
      mySide: ChessSide.white,
      ply: 1,
      sanMoves: ['e4'],
      lastMoveUci: 'e2e4',
    );
    expect(
      chessNoticeAction(afterMine, ChessChannelNoticeKind.live),
      ChessNoticeAction.watch,
    );
    expect(
      _l10n.chessNoticeSentence(afterMine, ChessChannelNoticeKind.live),
      'Alice played e4',
    );
  });

  test('a missed SAN falls back to the squares', () {
    final game = _game(ply: 1, sanMoves: [null], lastMoveUci: 'e2e4');
    expect(
      _l10n.chessNoticeSentence(game, ChessChannelNoticeKind.live),
      'Alice played e2–e4',
    );
    final promoted = _game(ply: 1, sanMoves: [null], lastMoveUci: 'e7e8q');
    expect(_l10n.chessMoveNotation(promoted), 'e7–e8=Q');
  });

  test('finished games say who resigned or the result', () {
    final resigned = _game(
      status: ChessGameStatus.finished,
      endReason: ChessEndReason.resignation,
      winner: ChessSide.white,
      ply: 4,
    );
    expect(
      _l10n.chessNoticeSentence(resigned, ChessChannelNoticeKind.live),
      'Bob resigned',
    );
    final mate = _game(
      status: ChessGameStatus.finished,
      endReason: ChessEndReason.checkmate,
      winner: ChessSide.black,
    );
    expect(
      _l10n.chessNoticeSentence(mate, ChessChannelNoticeKind.live),
      _l10n.chessResult(mate),
    );
    expect(
      chessGameShowsNotice(_game(status: ChessGameStatus.invite)),
      isFalse,
    );
    expect(
      chessGameShowsNotice(
        _game(
          status: ChessGameStatus.finished,
          endReason: ChessEndReason.cancelled,
        ),
      ),
      isFalse,
    );
  });

  test('the live card sorts as newer than a message at the same time', () {
    final game = _game(startedAtMs: 2_000, lastActivityMs: 2_000);
    final slots = mergeChannelTimeline(
      rows: [
        ChannelTimelineRow(
          at: DateTime.fromMillisecondsSinceEpoch(2_000),
          id: 'm-new',
        ),
        ChannelTimelineRow(
          at: DateTime.fromMillisecondsSinceEpoch(1_000),
          id: 'm-old',
        ),
      ],
      notices: chessChannelNotices([game]),
    );
    expect(slots.map((slot) => slot.id), [
      'chess-live:${game.key}',
      'chess-start:${game.key}',
      'm-new',
      'm-old',
    ]);
  });

  test('mergeChannelTimeline fast-paths empty notices', () {
    final slots = mergeChannelTimeline(
      rows: [
        ChannelTimelineRow(
          at: DateTime.fromMillisecondsSinceEpoch(3_000),
          id: 'm-1',
        ),
        ChannelTimelineRow(
          at: DateTime.fromMillisecondsSinceEpoch(2_000),
          id: 'm-2',
        ),
      ],
      notices: const [],
    );
    expect(slots.map((slot) => slot.id), ['m-1', 'm-2']);
    expect(slots.map((slot) => slot.layoutIndex), [0, 1]);
    expect(slots.every((slot) => slot.notice == null), isTrue);
  });

  test(
    'mergeChannelTimeline orders live before started before equal-time messages',
    () {
      final game1 = ChessGame(
        channelId: _channel,
        gameId: 1,
        status: ChessGameStatus.active,
        deadline: ChessDeadline.hour1,
        inviter: ChessPlayer.inviter(name: 'Alice', commitment: Uint8List(16)),
        white: _player('Alice'),
        black: _player('Bob'),
        createdAtMs: 500,
        startedAtMs: 2_000,
        lastActivityMs: 2_000,
      );
      final game2 = ChessGame(
        channelId: _channel,
        gameId: 2,
        status: ChessGameStatus.active,
        deadline: ChessDeadline.hour1,
        inviter: ChessPlayer.inviter(name: 'Cara', commitment: Uint8List(16)),
        white: _player('Cara'),
        black: _player('Dan'),
        createdAtMs: 500,
        startedAtMs: 1_000,
        lastActivityMs: 2_000,
      );
      final slots = mergeChannelTimeline(
        rows: [
          ChannelTimelineRow(
            at: DateTime.fromMillisecondsSinceEpoch(2_000),
            id: 'm-first',
          ),
          ChannelTimelineRow(
            at: DateTime.fromMillisecondsSinceEpoch(2_000),
            id: 'm-second',
          ),
          ChannelTimelineRow(
            at: DateTime.fromMillisecondsSinceEpoch(1_000),
            id: 'm-old',
          ),
        ],
        notices: chessChannelNotices([game1, game2]),
      );
      expect(slots.map((slot) => slot.id), [
        'chess-live:${game1.key}',
        'chess-live:${game2.key}',
        'chess-start:${game1.key}',
        'm-first',
        'm-second',
        'chess-start:${game2.key}',
        'm-old',
      ]);
    },
  );

  test('game notice settings round-trip and track the default', () async {
    final saved = AppSettings(
      showChannelGameNotices: false,
      channelGameNoticeOverrides: const {'kept': true},
    );
    final back = AppSettings.fromJson(saved.toJson());
    expect(back.showChannelGameNotices, isFalse);
    expect(back.showGameNoticesFor('kept'), isTrue);
    expect(back.showGameNoticesFor('other'), isFalse);
    expect(back.showGameNoticesFor(null), isFalse);

    final service = AppSettingsService();
    await service.loadSettings();
    expect(service.gameNoticesVisible('chan'), isTrue);
    await service.setChannelGameNotices('chan', false);
    expect(service.gameNoticesVisible('chan'), isFalse);
    expect(service.gameNoticesVisible('else'), isTrue);
    await service.setChannelGameNotices('chan', true);
    expect(
      service.settings.channelGameNoticeOverrides.containsKey('chan'),
      isFalse,
    );

    await service.setShowChannelGameNotices(false);
    await service.setChannelGameNotices('chan', true);
    expect(service.gameNoticesVisible('chan'), isTrue);
    expect(service.gameNoticesVisible('else'), isFalse);
    await service.setChannelGameNotices('chan', false);
    expect(service.settings.channelGameNoticeOverrides, isEmpty);
  });

  test(
    'setShowChannelGameNotices prunes overrides matching the new default',
    () async {
      final service = AppSettingsService();
      await service.loadSettings();

      // Default is true: set one channel false, then flip default to false.
      await service.setChannelGameNotices('chan-a', false);
      expect(service.settings.channelGameNoticeOverrides, {'chan-a': false});

      await service.setShowChannelGameNotices(false);
      expect(service.settings.channelGameNoticeOverrides, isEmpty);

      // Default is false: set one channel true, another stays at default;
      // keep 'chan-b' overriding to true, then add another false after flipping back.
      await service.setChannelGameNotices('chan-b', true);
      expect(service.settings.channelGameNoticeOverrides, {'chan-b': true});

      await service.setShowChannelGameNotices(true);
      expect(service.settings.channelGameNoticeOverrides, isEmpty);
    },
  );

  test('review mode seed is a watched game at e4', () {
    final review = ReviewChess();
    final service = ChessService(link: _Link(), startHousekeeping: false);
    addTearDown(service.dispose);
    for (final payload in review.seedPayloads(now: DateTime.utc(2026, 1, 1))) {
      service.handleIncoming(ChessIncoming(_channel, payload));
    }
    final game = service.gamesForChannel(_channel).single;
    expect(game.ply, 1);
    expect(game.sanMoves, ['e4']);
    expect(game.nameOf(ChessSide.white), 'Maya');
    expect(game.nameOf(ChessSide.black), 'Sam');
    final notices = chessChannelNotices([game]);
    expect(notices, hasLength(2));
    expect(
      _l10n.chessNoticeSentence(game, ChessChannelNoticeKind.live),
      'Maya played e4',
    );
    expect(
      chessNoticeAction(game, ChessChannelNoticeKind.live),
      ChessNoticeAction.watch,
    );
  });

  test('a review opponent accepts, then answers e4', () async {
    final review = ReviewChess();
    final link = _Link()..selfName = 'Review Radio';
    final service = ChessService(link: link, startHousekeeping: false);
    addTearDown(service.dispose);
    final created = await service.createInvite(
      channelId: _channel,
      colour: ChessColourPreference.white,
      targetName: 'Maya',
    );
    final replies = <(Duration, Uint8List)>[];
    void take(Duration delay, Uint8List reply) => replies.add((delay, reply));

    review.onLocalPacket(
      link.sent.last,
      selfName: link.selfName,
      schedule: take,
    );
    expect(replies.single.$1, reviewChessAcceptDelay);
    service.handleIncoming(ChessIncoming(_channel, replies.single.$2));
    final game = service.game(_channel, created!.gameId)!;
    expect(game.isMyTurn, isTrue);

    replies.clear();
    expect(await service.makeMove(game, 'e2e4'), isTrue);
    final move = link.sent.lastWhere(
      (payload) => ChessPacket.decode(payload) is ChessMovePacket,
    );
    review.onLocalPacket(move, selfName: link.selfName, schedule: take);
    expect(replies.single.$1, reviewChessReplyDelay);
    service.handleIncoming(ChessIncoming(_channel, replies.single.$2));
    final updated = service.game(_channel, game.gameId)!;
    expect(updated.ply, 2);
    expect(updated.isMyTurn, isTrue);
    expect(
      _l10n.chessNoticeSentence(updated, ChessChannelNoticeKind.live),
      'Maya played e5',
    );
  });

  test('a challenge to yourself is not accepted by review mode', () async {
    final review = ReviewChess();
    final link = _Link()..selfName = 'Review Radio';
    final service = ChessService(link: link, startHousekeeping: false);
    addTearDown(service.dispose);
    await service.createInvite(channelId: _channel, targetName: 'Review Radio');
    final replies = <Uint8List>[];
    review.onLocalPacket(
      link.sent.last,
      selfName: 'Review Radio',
      schedule: (_, reply) => replies.add(reply),
    );
    expect(replies, isEmpty);
  });

  test('review mode drops the sample game on the chess stream', () async {
    final connector = _ReviewConnector();
    final link = ConnectorChessLink(connector);
    addTearDown(link.dispose);
    addTearDown(connector.dispose);
    final heard = <ChessIncoming>[];
    link.incoming.listen(heard.add);
    connector.confirm();
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(heard, hasLength(4));
    expect(
      heard.every((event) => event.channelId == connector.public.storageId),
      isTrue,
    );
    expect(ChessPacket.decode(heard.last.payload), isA<ChessMovePacket>());
  });

  testWidgets('the live card offers Your move or Watch', (tester) async {
    Future<void> pump(ChessGame game) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ChessChannelNoticeTile(
              game: game,
              kind: ChessChannelNoticeKind.live,
            ),
          ),
        ),
      );
    }

    await pump(_game(mySide: ChessSide.white));
    expect(find.text('Your move'), findsOneWidget);
    expect(find.text('Watch'), findsNothing);

    await pump(_game());
    expect(find.text('Watch'), findsOneWidget);
    expect(find.text('Your move'), findsNothing);
  });
}

class _Link extends ChangeNotifier implements ChessLink {
  final controller = StreamController<ChessIncoming>.broadcast(sync: true);
  final sent = <Uint8List>[];
  @override
  String selfName = 'Me';

  @override
  Stream<ChessIncoming> get incoming => controller.stream;

  @override
  Future<bool> send(String channelId, Uint8List payload) async {
    sent.add(payload);
    return true;
  }

  @override
  String get storageScope => 'noticescope';

  @override
  bool get canSend => true;

  @override
  void notify(String channelId, String text) {}

  @override
  AppLocalizations get l10n => _l10n;
}

class _ReviewConnector extends MeshCoreConnector {
  bool _confirmed = false;
  final public = Channel(index: 0, name: 'Public', psk: Uint8List(16)..[0] = 1);

  @override
  bool get isReviewMode => true;

  @override
  bool get channelMapConfirmed => _confirmed;

  @override
  String get storageKeyHex => 'ee5e04b332';

  @override
  String? get selfName => 'Review Radio';

  @override
  List<Channel> get channels => [public];

  @override
  String? channelIdForSlot(int slot) => slot == 0 ? public.storageId : null;

  @override
  Stream<Uint8List> get receivedFrames => const Stream.empty();

  void confirm() {
    _confirmed = true;
    notifyListeners();
  }
}
