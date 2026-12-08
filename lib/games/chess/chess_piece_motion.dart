import 'chess_board_pieces.dart';

/// How long a piece takes to slide from one square to the next.
const Duration chessPieceSlideDuration = Duration(milliseconds: 250);

/// One piece on the board while a move is shown.
class ChessBoardPiece {
  final int id;
  final String square;
  final String piece;
  final bool fading;
  final bool sliding;

  const ChessBoardPiece({
    required this.id,
    required this.square,
    required this.piece,
    this.fading = false,
    this.sliding = false,
  });

  ChessBoardPiece copyWith({
    String? square,
    String? piece,
    bool? fading,
    bool? sliding,
  }) {
    return ChessBoardPiece(
      id: id,
      square: square ?? this.square,
      piece: piece ?? this.piece,
      fading: fading ?? this.fading,
      sliding: sliding ?? this.sliding,
    );
  }
}

/// The pieces to draw after [fen], and whether they should slide there.
class ChessPieceLayout {
  final List<ChessBoardPiece> pieces;

  /// False for the first placement and for a position that is not one move
  /// away from [previous] (a game joined mid-way). Those snap into place.
  final bool animate;

  const ChessPieceLayout({required this.pieces, required this.animate});
}

/// Plans the next frame of the board from the pieces already on screen.
///
/// [uci] is the move that produced [fen] (`e2e4`, `e7e8q`). A normal move
/// slides one piece. A capture fades the taken piece. Castling slides the
/// rook as well. En passant fades the pawn that was passed. A promotion
/// arrives as the new piece.
ChessPieceLayout layoutChessPieces({
  required List<ChessBoardPiece> previous,
  required String fen,
  String? uci,
}) {
  final next = piecesFromFen(fen);
  ChessPieceLayout snap() {
    var id = 1;
    final pieces = [
      for (final entry in next.entries)
        ChessBoardPiece(id: id++, square: entry.key, piece: entry.value),
    ];
    return ChessPieceLayout(pieces: pieces, animate: false);
  }

  final settled = [
    for (final piece in previous)
      if (!piece.fading) piece,
  ];
  if (settled.isEmpty || uci == null || uci.length < 4) return snap();

  final from = uci.substring(0, 2);
  final to = uci.substring(2, 4);
  final promo = uci.length >= 5 ? uci[4] : null;
  final bySquare = {for (final piece in settled) piece.square: piece};
  final before = {for (final piece in settled) piece.square: piece.piece};
  final mover = bySquare.remove(from);
  if (mover == null) return snap();

  final fading = <ChessBoardPiece>[];
  final moving = <ChessBoardPiece>[
    mover.copyWith(
      square: to,
      piece: _promote(mover.piece, promo),
      sliding: true,
      fading: false,
    ),
  ];

  void fade(String square) {
    final piece = bySquare.remove(square);
    if (piece != null) {
      fading.add(piece.copyWith(fading: true, sliding: false));
    }
  }

  if (_isCastle(mover.piece, from, to)) {
    final rook = _castleRook(from, to);
    final rookPiece = rook == null ? null : bySquare.remove(rook.$1);
    if (rook == null || rookPiece == null) return snap();
    moving.add(
      rookPiece.copyWith(square: rook.$2, sliding: true, fading: false),
    );
  } else if (bySquare.containsKey(to)) {
    fade(to);
  } else if (_isEnPassant(mover.piece, from, to, before)) {
    fade('${to[0]}${from[1]}');
  }

  final occupied = <String, String>{
    for (final piece in [...bySquare.values, ...moving])
      piece.square: piece.piece,
  };
  if (occupied.length != next.length) return snap();
  for (final entry in next.entries) {
    if (occupied[entry.key] != entry.value) return snap();
  }

  return ChessPieceLayout(
    pieces: [...fading, ...bySquare.values, ...moving],
    animate: true,
  );
}

bool _isCastle(String piece, String from, String to) {
  if (piece.toLowerCase() != 'k' || from[1] != to[1]) return false;
  final delta = to.codeUnitAt(0) - from.codeUnitAt(0);
  return delta.abs() == 2;
}

/// Rook `(from, to)` for a king castle, or null when [from]/[to] is not one.
(String, String)? _castleRook(String from, String to) {
  final rank = from[1];
  final delta = to.codeUnitAt(0) - from.codeUnitAt(0);
  if (delta == 2) return ('h$rank', 'f$rank');
  if (delta == -2) return ('a$rank', 'd$rank');
  return null;
}

bool _isEnPassant(
  String piece,
  String from,
  String to,
  Map<String, String> before,
) {
  if (piece.toLowerCase() != 'p') return false;
  if (from[0] == to[0]) return false;
  return !before.containsKey(to);
}

String _promote(String piece, String? promo) {
  if (promo == null || promo.isEmpty) return piece;
  final letter = switch (promo.toLowerCase()) {
    'q' || 'r' || 'b' || 'n' => promo.toLowerCase(),
    _ => piece.toLowerCase(),
  };
  return piece == piece.toUpperCase() ? letter.toUpperCase() : letter;
}
