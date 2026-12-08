import '../../../l10n/app_localizations.dart';
import '../../hash_chain.dart';
import '../chess_channel_notices.dart';
import '../chess_game.dart';
import '../chess_packets.dart';

/// Localized labels shared by the chess sheet and screen.
extension ChessText on AppLocalizations {
  String chessDeadlineLabel(ChessDeadline d) => switch (d) {
    ChessDeadline.none => chess_deadlineNone,
    ChessDeadline.min15 => chess_deadline15m,
    ChessDeadline.hour1 => chess_deadline1h,
    ChessDeadline.hours6 => chess_deadline6h,
    ChessDeadline.day1 => chess_deadline1d,
    ChessDeadline.days3 => chess_deadline3d,
  };

  String chessColourLabel(ChessColourPreference c) => switch (c) {
    ChessColourPreference.random => chess_colourRandom,
    ChessColourPreference.white => chess_colourWhite,
    ChessColourPreference.black => chess_colourBlack,
  };

  String chessEndReason(ChessEndReason r) => switch (r) {
    ChessEndReason.checkmate => chess_endCheckmate,
    ChessEndReason.resignation => chess_endResignation,
    ChessEndReason.timeout => chess_endTimeout,
    ChessEndReason.drawAgreed => chess_endDrawAgreed,
    ChessEndReason.stalemate => chess_endStalemate,
    ChessEndReason.insufficientMaterial => chess_endInsufficient,
    ChessEndReason.fiftyMoves => chess_endFiftyMoves,
    ChessEndReason.repetition => chess_endRepetition,
    ChessEndReason.cancelled => chess_endCancelled,
    ChessEndReason.declined => chess_endDeclined,
    ChessEndReason.expired => chess_endExpired,
    ChessEndReason.taken => chess_endTaken,
  };

  /// "Alice vs Bob", with placeholders for unknown players.
  String chessPlayers(ChessGame game) => chess_vs(
    game.nameOf(ChessSide.white) ?? chess_unknownPlayer,
    game.nameOf(ChessSide.black) ?? chess_unknownPlayer,
  );

  /// Who started [game], and who they started it with. The inviter is the
  /// starter when we know them; otherwise white, who moves first.
  (String, String) chessNoticeNames(ChessGame game) {
    final unknown = chess_unknownPlayer;
    final white = game.nameOf(ChessSide.white);
    final black = game.nameOf(ChessSide.black);
    final inviter = game.inviter;
    final inviterName = inviter?.name.trim();
    if (inviter != null && inviterName != null && inviterName.isNotEmpty) {
      final whiteMatches =
          game.white != null &&
          bytesEqual(game.white!.commitment, inviter.commitment);
      final blackMatches =
          game.black != null &&
          bytesEqual(game.black!.commitment, inviter.commitment);
      if (whiteMatches != blackMatches) {
        final opponentName = (whiteMatches ? game.black : game.white)?.name
            .trim();
        return (
          inviterName,
          opponentName != null && opponentName.isNotEmpty
              ? opponentName
              : unknown,
        );
      }
      return (
        inviterName,
        _noticeOpponent(inviterName, white, black) ?? unknown,
      );
    }
    return (white ?? unknown, black ?? unknown);
  }

  /// SAN when we heard the move (`e4`, `Nf3`, `O-O`), otherwise the squares
  /// (`e2–e4`). Null before the first move and when a position was adopted
  /// without a move.
  String? chessMoveNotation(ChessGame game) {
    if (game.ply <= 0) return null;
    if (game.sanMoves.length >= game.ply) {
      final san = game.sanMoves[game.ply - 1];
      if (san != null && san.isNotEmpty) return san;
    }
    final uci = game.lastMoveUci;
    if (uci != null && uci.length >= 4) {
      final promo = uci.length > 4 ? '=${uci.substring(4).toUpperCase()}' : '';
      return '${uci.substring(0, 2)}\u2013${uci.substring(2, 4)}$promo';
    }
    return null;
  }

  /// The sentence on a channel chess card.
  String chessNoticeSentence(ChessGame game, ChessChannelNoticeKind kind) {
    if (kind == ChessChannelNoticeKind.started) {
      final names = chessNoticeNames(game);
      return chess_noticeStarted(names.$1, names.$2);
    }
    if (game.status == ChessGameStatus.finished) {
      if (game.endReason == ChessEndReason.resignation) {
        final side = game.winner?.other;
        final name = side == null
            ? chess_unknownPlayer
            : (game.nameOf(side) ?? chess_unknownPlayer);
        return chess_noticeResigned(name);
      }
      return chessResult(game);
    }
    if (game.drawOfferedBy != null) {
      return chess_statusDrawOffered(
        game.nameOf(game.drawOfferedBy!) ?? chess_unknownPlayer,
      );
    }
    final move = chessMoveNotation(game);
    if (move != null) {
      final mover =
          game.nameOf(ChessSide.moverOfPly(game.ply)) ?? chess_unknownPlayer;
      return chess_noticePlayed(mover, move);
    }
    return chess_statusToMove(
      game.nameOf(game.sideToMove) ?? chess_unknownPlayer,
    );
  }

  /// Result line of a finished game: "Bob won · Checkmate" or "Draw · …".
  String chessResult(ChessGame game) {
    final reason = game.endReason;
    final reasonText = reason == null ? '' : chessEndReason(reason);
    final winner = game.winner;
    final noGame = {
      ChessEndReason.cancelled,
      ChessEndReason.declined,
      ChessEndReason.expired,
      ChessEndReason.taken,
    }.contains(reason);
    if (noGame) return reasonText;
    final head = winner == null
        ? chess_resultDraw
        : chess_resultWon(game.nameOf(winner) ?? chess_unknownPlayer);
    return reasonText.isEmpty ? head : chess_resultWithReason(head, reasonText);
  }

  String? _noticeOpponent(String inviter, String? white, String? black) {
    bool same(String? name) =>
        name != null && name.trim().toLowerCase() == inviter.toLowerCase();
    final trimmedWhite = white?.trim();
    final trimmedBlack = black?.trim();
    if (trimmedWhite != null && trimmedWhite.isNotEmpty && !same(white)) {
      return trimmedWhite;
    }
    if (trimmedBlack != null && trimmedBlack.isNotEmpty && !same(black)) {
      return trimmedBlack;
    }
    final fallback = same(white) ? trimmedBlack : trimmedWhite;
    return fallback != null && fallback.isNotEmpty ? fallback : null;
  }

  /// Compact remaining time: "43 min", "5 h 10 min", "2 d 3 h".
  String chessDuration(Duration d) {
    if (d.inDays >= 1) return chess_timeDays(d.inDays, d.inHours % 24);
    if (d.inHours >= 1) return chess_timeHours(d.inHours, d.inMinutes % 60);
    return chess_timeMinutes(d.inMinutes < 1 ? 1 : d.inMinutes);
  }
}
