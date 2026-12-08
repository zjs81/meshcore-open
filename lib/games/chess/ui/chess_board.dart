import 'dart:async';

import 'package:chess_vectors_flutter/chess_vectors_flutter.dart';
import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../../../widgets/mesh_nav_tile.dart';
import '../../../widgets/mesh_ui.dart';
import '../chess_board_pieces.dart';
import '../chess_piece_motion.dart';

export '../chess_board_pieces.dart' show piecesFromFen;

/// Board square colours. The board is content, not chrome, so it keeps the
/// same classic colours in every theme; both have strong contrast with the
/// white and black pieces.
abstract final class ChessBoardPalette {
  static const Color light = Color(0xFFEEEED2);
  static const Color dark = Color(0xFF769656);
  static const Color lastMove = Color(0x99F6E05E);
  static const Color check = Color(0xCCE53935);
  static const Color hint = Color(0x8C1B1B1B);
}

/// A chess piece drawn from vectors. [piece] is a FEN letter (`K`, `q`, …).
Widget chessPieceWidget(String piece, double size) {
  return switch (piece) {
    'P' => WhitePawn(size: size),
    'N' => WhiteKnight(size: size),
    'B' => WhiteBishop(size: size),
    'R' => WhiteRook(size: size),
    'Q' => WhiteQueen(size: size),
    'K' => WhiteKing(size: size),
    'p' => BlackPawn(size: size),
    'n' => BlackKnight(size: size),
    'b' => BlackBishop(size: size),
    'r' => BlackRook(size: size),
    'q' => BlackQueen(size: size),
    'k' => BlackKing(size: size),
    _ => SizedBox(width: size, height: size),
  };
}

/// An 8×8 board. Tap one of your pieces, then a highlighted square, to
/// move. [legalMoves] (UCI) enables input; pass an empty list for a
/// read-only board.
class ChessBoardView extends StatefulWidget {
  final String fen;
  final bool flipped;
  final String? lastMoveUci;
  final bool inCheck;
  final List<String> legalMoves;
  final ValueChanged<String>? onMove;

  const ChessBoardView({
    super.key,
    required this.fen,
    this.flipped = false,
    this.lastMoveUci,
    this.inCheck = false,
    this.legalMoves = const [],
    this.onMove,
  });

  @override
  State<ChessBoardView> createState() => _ChessBoardViewState();
}

class _ChessBoardViewState extends State<ChessBoardView> {
  String? _selected;
  List<ChessBoardPiece> _pieces = const [];
  bool _animate = false;
  Timer? _fadeTimer;
  double? _lastCell;
  bool _confirming = false;

  @override
  void initState() {
    super.initState();
    _pieces = layoutChessPieces(
      previous: const [],
      fen: widget.fen,
      uci: null,
    ).pieces;
  }

  @override
  void didUpdateWidget(ChessBoardView old) {
    super.didUpdateWidget(old);
    if (old.fen == widget.fen) {
      if (old.flipped != widget.flipped) _animate = false;
      return;
    }
    _selected = null;
    final reduce = MediaQuery.disableAnimationsOf(context);
    final layout = layoutChessPieces(
      previous: _pieces,
      fen: widget.fen,
      uci: widget.lastMoveUci,
    );
    _animate = layout.animate && !reduce;
    _pieces = reduce
        ? [
            for (final piece in layout.pieces)
              if (!piece.fading) piece,
          ]
        : layout.pieces;
    _fadeTimer?.cancel();
    if (_animate && _pieces.any((piece) => piece.fading)) {
      _fadeTimer = Timer(chessPieceSlideDuration, () {
        if (!mounted) return;
        setState(() {
          _pieces = [
            for (final piece in _pieces)
              if (!piece.fading) piece,
          ];
        });
      });
    }
  }

  @override
  void dispose() {
    _fadeTimer?.cancel();
    super.dispose();
  }

  bool get _interactive =>
      widget.onMove != null && widget.legalMoves.isNotEmpty;

  Iterable<String> _movesFrom(String square) =>
      widget.legalMoves.where((m) => m.startsWith(square));

  Future<void> _onTap(String square) async {
    if (!_interactive || _confirming) return;
    final selected = _selected;
    if (selected != null) {
      final moves = _movesFrom(
        selected,
      ).where((m) => m.substring(2, 4) == square).toList();
      if (moves.isNotEmpty) {
        setState(() => _selected = null);
        _confirming = true;
        try {
          var uci = moves.first;
          if (moves.length > 1) {
            final promotion = await _pickPromotion(moves);
            if (!mounted || promotion == null) return;
            uci = promotion;
          }
          final play = await _confirmMove(uci);
          if (!mounted || !play) return;
          widget.onMove?.call(uci);
        } finally {
          _confirming = false;
        }
        return;
      }
    }
    setState(() {
      _selected = _movesFrom(square).isNotEmpty && selected != square
          ? square
          : null;
    });
  }

  /// Asks before the move is sent. Cancel leaves the position unchanged.
  Future<bool> _confirmMove(String uci) async {
    final l10n = context.l10n;
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.chess_moveConfirmTitle),
        content: Text(l10n.chess_moveConfirmBody(_moveLabel(uci))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.chess_moveConfirmPlay),
          ),
        ],
      ),
    );
    return yes == true;
  }

  String _moveLabel(String uci) {
    final l10n = context.l10n;
    final squares = '${uci.substring(0, 2)}\u2013${uci.substring(2, 4)}';
    if (uci.length < 5) return squares;
    final piece = switch (uci[4].toLowerCase()) {
      'q' => l10n.chess_pieceQueen,
      'r' => l10n.chess_pieceRook,
      'b' => l10n.chess_pieceBishop,
      'n' => l10n.chess_pieceKnight,
      _ => '',
    };
    return piece.isEmpty ? squares : '$squares ($piece)';
  }

  Future<String?> _pickPromotion(List<String> moves) {
    final l10n = context.l10n;
    final labels = {
      'q': l10n.chess_pieceQueen,
      'r': l10n.chess_pieceRook,
      'b': l10n.chess_pieceBishop,
      'n': l10n.chess_pieceKnight,
    };
    return showMeshSheet<String>(
      context,
      builder: (sheetContext) => SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(title: l10n.chess_promoteTitle),
            for (final letter in const ['q', 'r', 'b', 'n'])
              for (final m in moves.where((m) => m.endsWith(letter)))
                MeshSheetOption(
                  label: labels[letter]!,
                  selected: false,
                  onTap: () => Navigator.pop(sheetContext, m),
                ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pieces = piecesFromFen(widget.fen);
    final last = widget.lastMoveUci;
    final lastSquares = last == null || last.length < 4
        ? const <String>{}
        : {last.substring(0, 2), last.substring(2, 4)};
    final targets = _selected == null
        ? const <String>{}
        : _movesFrom(_selected!).map((m) => m.substring(2, 4)).toSet();
    final whiteToMove = widget.fen.split(' ').elementAtOrNull(1) != 'b';
    final checkedKing = widget.inCheck ? (whiteToMove ? 'K' : 'k') : null;

    final slide = _animate && !MediaQuery.disableAnimationsOf(context)
        ? chessPieceSlideDuration
        : Duration.zero;

    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cell = constraints.maxWidth / 8;
          final resized = _lastCell != null && (_lastCell! - cell).abs() > 0.01;
          _lastCell = cell;
          final effectiveSlide = resized ? Duration.zero : slide;
          return Stack(
            children: [
              Column(
                children: [
                  for (var row = 0; row < 8; row++)
                    Row(
                      children: [
                        for (var col = 0; col < 8; col++)
                          _square(
                            context,
                            scheme: scheme,
                            cell: cell,
                            row: row,
                            col: col,
                            pieces: pieces,
                            lastSquares: lastSquares,
                            targets: targets,
                            checkedKing: checkedKing,
                          ),
                      ],
                    ),
                ],
              ),
              for (final piece in _pieces)
                _slidingPiece(piece, cell, effectiveSlide),
              IgnorePointer(
                child: Column(
                  children: [
                    for (var row = 0; row < 8; row++)
                      Row(
                        children: [
                          for (var col = 0; col < 8; col++)
                            _targetHint(
                              cell: cell,
                              row: row,
                              col: col,
                              pieces: pieces,
                              targets: targets,
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _slidingPiece(ChessBoardPiece piece, double cell, Duration slide) {
    final spot = _squareOffset(piece.square, cell);
    // The piece vectors report shouldRepaint: false. Without its own layer,
    // a sliding piece is not drawn on web until the position animation ends.
    final Widget graphic = AnimatedOpacity(
      duration: slide,
      curve: Curves.easeInOut,
      opacity: piece.fading ? 0 : 1,
      child: Center(child: chessPieceWidget(piece.piece, cell * 0.92)),
    );
    return AnimatedPositioned(
      key: ValueKey<int>(piece.id),
      duration: slide,
      curve: Curves.easeInOut,
      left: spot.$1,
      top: spot.$2,
      width: cell,
      height: cell,
      child: RepaintBoundary(
        child: IgnorePointer(child: ExcludeSemantics(child: graphic)),
      ),
    );
  }

  (double, double) _squareOffset(String square, double cell) {
    final file = square.codeUnitAt(0) - 97;
    final rank = int.parse(square[1]);
    final col = widget.flipped ? 7 - file : file;
    final row = widget.flipped ? rank - 1 : 8 - rank;
    return (col * cell, row * cell);
  }

  Widget _targetHint({
    required double cell,
    required int row,
    required int col,
    required Map<String, String> pieces,
    required Set<String> targets,
  }) {
    final file = widget.flipped ? 7 - col : col;
    final rank = widget.flipped ? row + 1 : 8 - row;
    final square = '${String.fromCharCode(97 + file)}$rank';
    if (!targets.contains(square)) return SizedBox(width: cell, height: cell);
    final piece = pieces[square];
    return SizedBox(
      width: cell,
      height: cell,
      child: Center(
        child: piece == null
            ? Container(
                width: cell * 0.3,
                height: cell * 0.3,
                decoration: const BoxDecoration(
                  color: ChessBoardPalette.hint,
                  shape: BoxShape.circle,
                ),
              )
            : Container(
                width: cell * 0.92,
                height: cell * 0.92,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ChessBoardPalette.hint,
                    width: cell * 0.08,
                  ),
                ),
              ),
      ),
    );
  }

  /// Screen reader label of an occupied square, e.g. "e4: Pawn, white".
  static String _pieceLabel(BuildContext context, String square, String piece) {
    final l10n = context.l10n;
    final name = switch (piece.toLowerCase()) {
      'k' => l10n.chess_pieceKing,
      'q' => l10n.chess_pieceQueen,
      'r' => l10n.chess_pieceRook,
      'b' => l10n.chess_pieceBishop,
      'n' => l10n.chess_pieceKnight,
      _ => l10n.chess_piecePawn,
    };
    return piece == piece.toUpperCase()
        ? l10n.chess_squareWhitePiece(square, name)
        : l10n.chess_squareBlackPiece(square, name);
  }

  Widget _square(
    BuildContext context, {
    required ColorScheme scheme,
    required double cell,
    required int row,
    required int col,
    required Map<String, String> pieces,
    required Set<String> lastSquares,
    required Set<String> targets,
    required String? checkedKing,
  }) {
    final file = widget.flipped ? 7 - col : col;
    final rank = widget.flipped ? row + 1 : 8 - row;
    final square = '${String.fromCharCode(97 + file)}$rank';
    final isLight = (file + rank).isOdd;
    final piece = pieces[square];
    final isTarget = targets.contains(square);
    final isSelected = _selected == square;
    final coordStyle = TextStyle(
      fontSize: (cell * 0.24).clamp(12.0, 14.0),
      fontWeight: FontWeight.w700,
      color: isLight ? ChessBoardPalette.dark : ChessBoardPalette.light,
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _onTap(square),
      child: Semantics(
        label: piece == null ? square : _pieceLabel(context, square, piece),
        button: isTarget || (_interactive && piece != null),
        selected: isSelected,
        child: SizedBox(
          width: cell,
          height: cell,
          child: Stack(
            children: [
              Positioned.fill(
                child: ColoredBox(
                  color: isLight
                      ? ChessBoardPalette.light
                      : ChessBoardPalette.dark,
                ),
              ),
              if (lastSquares.contains(square))
                const Positioned.fill(
                  child: ColoredBox(color: ChessBoardPalette.lastMove),
                ),
              if (piece != null && piece == checkedKing)
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [
                          ChessBoardPalette.check,
                          ChessBoardPalette.check.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
              if (isSelected)
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(color: scheme.primary, width: 3),
                    ),
                  ),
                ),
              if (col == 0)
                Positioned(
                  left: 2,
                  top: 1,
                  child: Text('$rank', style: coordStyle),
                ),
              if (row == 7)
                Positioned(
                  right: 2,
                  bottom: 0,
                  child: Text(
                    String.fromCharCode(97 + file),
                    style: coordStyle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
