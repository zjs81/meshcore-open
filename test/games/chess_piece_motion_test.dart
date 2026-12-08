import 'package:chess/chess.dart' as rules;
import 'package:chess_vectors_flutter/chess_vectors_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/games/chess/chess_game.dart';
import 'package:meshcore_open/games/chess/chess_piece_motion.dart';
import 'package:meshcore_open/games/chess/ui/chess_board.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';

String _play(String fen, String uci) {
  final board = rules.Chess.fromFEN(fen, check_validity: false);
  final move = findLegalMove(board, uci);
  expect(move, isNotNull, reason: uci);
  board.move(move);
  return board.fen;
}

ChessBoardPiece _at(List<ChessBoardPiece> pieces, String square) =>
    pieces.firstWhere((piece) => piece.square == square && !piece.fading);

void main() {
  test('e2e4 slides the same pawn and leaves the rest still', () {
    final start = layoutChessPieces(
      previous: const [],
      fen: ChessGame.startFen,
      uci: null,
    );
    expect(start.animate, isFalse);
    final pawn = _at(start.pieces, 'e2');

    final next = layoutChessPieces(
      previous: start.pieces,
      fen: _play(ChessGame.startFen, 'e2e4'),
      uci: 'e2e4',
    );
    expect(next.animate, isTrue);
    expect(next.pieces.where((piece) => piece.fading), isEmpty);
    final moved = _at(next.pieces, 'e4');
    expect(moved.id, pawn.id);
    expect(moved.piece, 'P');
    expect(moved.sliding, isTrue);
    expect(next.pieces.where((piece) => piece.square == 'e2'), isEmpty);

    final reply = layoutChessPieces(
      previous: next.pieces,
      fen: _play(_play(ChessGame.startFen, 'e2e4'), 'e7e5'),
      uci: 'e7e5',
    );
    expect(_at(reply.pieces, 'e4').id, pawn.id);
    expect(_at(reply.pieces, 'e5').piece, 'p');
  });

  test('a capture fades the taken piece', () {
    const fen = '4k3/8/8/3p4/4P3/8/8/4K3 w - - 0 1';
    final before = layoutChessPieces(previous: const [], fen: fen, uci: null);
    final taken = _at(before.pieces, 'd5');
    final next = layoutChessPieces(
      previous: before.pieces,
      fen: _play(fen, 'e4d5'),
      uci: 'e4d5',
    );
    expect(next.animate, isTrue);
    final faded = next.pieces.singleWhere((piece) => piece.fading);
    expect(faded.id, taken.id);
    expect(faded.square, 'd5');
    expect(_at(next.pieces, 'd5').piece, 'P');
  });

  test('castling slides the king and the rook', () {
    const fen = '4k3/8/8/8/8/8/8/4K2R w K - 0 1';
    final before = layoutChessPieces(previous: const [], fen: fen, uci: null);
    final king = _at(before.pieces, 'e1');
    final rook = _at(before.pieces, 'h1');
    final next = layoutChessPieces(
      previous: before.pieces,
      fen: _play(fen, 'e1g1'),
      uci: 'e1g1',
    );
    expect(next.animate, isTrue);
    expect(_at(next.pieces, 'g1').id, king.id);
    expect(_at(next.pieces, 'f1').id, rook.id);
    expect(next.pieces.where((piece) => piece.fading), isEmpty);
  });

  test('en passant fades the passed pawn', () {
    const fen = '4k3/8/8/3pP3/8/8/8/4K3 w - d6 0 1';
    final before = layoutChessPieces(previous: const [], fen: fen, uci: null);
    final passed = _at(before.pieces, 'd5');
    final next = layoutChessPieces(
      previous: before.pieces,
      fen: _play(fen, 'e5d6'),
      uci: 'e5d6',
    );
    expect(next.animate, isTrue);
    final faded = next.pieces.singleWhere((piece) => piece.fading);
    expect(faded.id, passed.id);
    expect(faded.square, 'd5');
    expect(_at(next.pieces, 'd6').piece, 'P');
  });

  test('promotion arrives as the new piece', () {
    const fen = '7k/4P3/8/8/8/8/8/4K3 w - - 0 1';
    final before = layoutChessPieces(previous: const [], fen: fen, uci: null);
    final pawn = _at(before.pieces, 'e7');
    final next = layoutChessPieces(
      previous: before.pieces,
      fen: _play(fen, 'e7e8q'),
      uci: 'e7e8q',
    );
    expect(next.animate, isTrue);
    final queen = _at(next.pieces, 'e8');
    expect(queen.id, pawn.id);
    expect(queen.piece, 'Q');
  });

  test('a position that is not one move away snaps', () {
    final start = layoutChessPieces(
      previous: const [],
      fen: ChessGame.startFen,
      uci: null,
    );
    final next = layoutChessPieces(
      previous: start.pieces,
      fen: '4k3/8/8/8/8/8/8/4K3 w - - 0 1',
      uci: 'e2e4',
    );
    expect(next.animate, isFalse);
    expect(next.pieces, hasLength(2));
  });

  testWidgets('a pawn slides from e2 to e4', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    var fen = ChessGame.startFen;
    String? uci;
    late StateSetter setBoard;
    await tester.pumpWidget(
      _boardApp(
        StatefulBuilder(
          builder: (context, setState) {
            setBoard = setState;
            return SizedBox(
              width: 400,
              child: ChessBoardView(fen: fen, lastMoveUci: uci),
            );
          },
        ),
      ),
    );
    await tester.pump();

    final start = _eFilePawn(tester);
    expect(start, isNot(Offset.zero));
    expect(start.dy, greaterThan(250));
    expect(
      tester
          .widgetList<AnimatedPositioned>(find.byType(AnimatedPositioned))
          .every((piece) => piece.duration == Duration.zero),
      isTrue,
    );

    setBoard(() {
      fen = _play(ChessGame.startFen, 'e2e4');
      uci = 'e2e4';
    });
    await tester.pump();
    final atStart = _eFilePawn(tester).dy;
    await tester.pump(const Duration(milliseconds: 125));
    final midway = _eFilePawn(tester).dy;
    await tester.pump(const Duration(milliseconds: 125));
    final end = _eFilePawn(tester).dy;

    expect(atStart, greaterThan(midway));
    expect(midway, greaterThan(end));
    expect(start.dy - end, closeTo(100, 8));
    expect(
      tester
          .widgetList<AnimatedPositioned>(find.byType(AnimatedPositioned))
          .every((piece) => piece.duration == chessPieceSlideDuration),
      isTrue,
    );
  });

  testWidgets('reduced motion snaps the piece into place', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    var fen = ChessGame.startFen;
    String? uci;
    late StateSetter setBoard;
    await tester.pumpWidget(
      _boardApp(
        StatefulBuilder(
          builder: (context, setState) {
            setBoard = setState;
            return SizedBox(
              width: 400,
              child: ChessBoardView(fen: fen, lastMoveUci: uci),
            );
          },
        ),
        disableAnimations: true,
      ),
    );
    await tester.pump();
    final start = _eFilePawn(tester).dy;

    setBoard(() {
      fen = _play(ChessGame.startFen, 'e2e4');
      uci = 'e2e4';
    });
    await tester.pump();
    expect(start - _eFilePawn(tester).dy, closeTo(100, 8));
    expect(
      tester
          .widgetList<AnimatedPositioned>(find.byType(AnimatedPositioned))
          .every((piece) => piece.duration == Duration.zero),
      isTrue,
    );
  });

  testWidgets('capture fades out the captured piece over the slide duration', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    var fen = '4k3/8/8/3p4/4P3/8/8/4K3 w - - 0 1';
    String? uci;
    late StateSetter setBoard;
    await tester.pumpWidget(
      _boardApp(
        StatefulBuilder(
          builder: (context, setState) {
            setBoard = setState;
            return SizedBox(
              width: 400,
              child: ChessBoardView(fen: fen, lastMoveUci: uci),
            );
          },
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(BlackPawn), findsOneWidget);

    setBoard(() {
      fen = _play(fen, 'e4d5');
      uci = 'e4d5';
    });
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 125));

    final blackPawn = find.byType(BlackPawn);
    expect(blackPawn, findsOneWidget);
    final fadeFinder = find
        .ancestor(of: blackPawn, matching: find.byType(FadeTransition))
        .first;
    final fadeTransition = tester.widget<FadeTransition>(fadeFinder);
    final renderOpacity = tester.renderObject<RenderAnimatedOpacity>(
      fadeFinder,
    );
    expect(fadeTransition.opacity.value, greaterThan(0.0));
    expect(fadeTransition.opacity.value, lessThan(1.0));
    expect(renderOpacity.opacity.value, greaterThan(0.0));
    expect(renderOpacity.opacity.value, lessThan(1.0));

    await tester.pump(const Duration(milliseconds: 125));
    await tester.pump();
    expect(find.byType(BlackPawn), findsNothing);
  });

  testWidgets('flipping after a move snaps pieces without sliding', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    var fen = ChessGame.startFen;
    String? uci;
    var flipped = false;
    late StateSetter setBoard;
    await tester.pumpWidget(
      _boardApp(
        StatefulBuilder(
          builder: (context, setState) {
            setBoard = setState;
            return SizedBox(
              width: 400,
              child: ChessBoardView(
                fen: fen,
                lastMoveUci: uci,
                flipped: flipped,
              ),
            );
          },
        ),
      ),
    );
    await tester.pump();

    setBoard(() {
      fen = _play(ChessGame.startFen, 'e2e4');
      uci = 'e2e4';
    });
    await tester.pump();
    expect(
      tester
          .widgetList<AnimatedPositioned>(find.byType(AnimatedPositioned))
          .every((piece) => piece.duration == chessPieceSlideDuration),
      isTrue,
    );

    setBoard(() {
      flipped = true;
    });
    await tester.pump();
    expect(
      tester
          .widgetList<AnimatedPositioned>(find.byType(AnimatedPositioned))
          .every((piece) => piece.duration == Duration.zero),
      isTrue,
    );
  });

  testWidgets('resizing after a move snaps pieces without sliding', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    var fen = ChessGame.startFen;
    String? uci;
    var width = 400.0;
    late StateSetter setBoard;
    await tester.pumpWidget(
      _boardApp(
        StatefulBuilder(
          builder: (context, setState) {
            setBoard = setState;
            return SizedBox(
              width: width,
              child: ChessBoardView(fen: fen, lastMoveUci: uci),
            );
          },
        ),
      ),
    );
    await tester.pump();

    setBoard(() {
      fen = _play(ChessGame.startFen, 'e2e4');
      uci = 'e2e4';
    });
    await tester.pump();
    expect(
      tester
          .widgetList<AnimatedPositioned>(find.byType(AnimatedPositioned))
          .every((piece) => piece.duration == chessPieceSlideDuration),
      isTrue,
    );

    setBoard(() {
      width = 320.0;
    });
    await tester.pump();
    expect(
      tester
          .widgetList<AnimatedPositioned>(find.byType(AnimatedPositioned))
          .every((piece) => piece.duration == Duration.zero),
      isTrue,
    );
  });
}

Widget _boardApp(Widget child, {bool disableAnimations = false}) {
  return MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, built) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(disableAnimations: disableAnimations),
      child: built!,
    ),
    home: Scaffold(body: Center(child: child)),
  );
}

Offset _eFilePawn(WidgetTester tester) {
  final pawns = find.byType(WhitePawn);
  Offset? onFile;
  for (var i = 0; i < pawns.evaluate().length; i++) {
    final at = tester.getTopLeft(pawns.at(i));
    if ((at.dx - 202).abs() < 24) onFile = at;
  }
  expect(onFile, isNotNull);
  return onFile!;
}
