import 'dart:math';
import 'dart:typed_data';

import 'package:chess/chess.dart' as rules;
import 'package:crypto/crypto.dart';

import '../hash_chain.dart';
import 'chess_game.dart';
import 'chess_packets.dart';
import 'chess_position_codec.dart';

/// Game id of the sample game review mode drops into the public channel.
const int reviewChessSeedGameId = 0xCE55;

/// How long review mode waits before a challenged player accepts.
const Duration reviewChessAcceptDelay = Duration(milliseconds: 400);

/// How long review mode waits after a move before answering, so the piece
/// can finish sliding first.
const Duration reviewChessReplyDelay = Duration(milliseconds: 900);

/// Sample packets and the opponent that answers a game started in review mode.
///
/// Replies are chess packets, never channel text. The caller delivers them
/// on the chess stream; they do not go out as radio frames.
class ReviewChess {
  final Map<int, _Seat> _seats = {};

  void reset() => _seats.clear();

  /// Maya (white) has just played e4 against Sam on the public channel.
  List<Uint8List> seedPayloads({DateTime? now}) {
    final clock = now ?? DateTime.now();
    final maya = HashChain.generate(Random(1));
    final sam = HashChain.generate(Random(2));
    final started = clock.millisecondsSinceEpoch ~/ 1000 - 120;
    final board = rules.Chess();
    final legal = sortedLegalUci(board);
    final index = legal.indexOf('e2e4');
    final move = findLegalMove(board, 'e2e4')!;
    board.move(move);
    return [
      ChessInvitePacket(
        gameId: reviewChessSeedGameId,
        deadline: ChessDeadline.hour1,
        colour: ChessColourPreference.white,
        commitment: maya.commitment,
        inviterName: 'Maya',
      ).encode(),
      ChessAcceptPacket(
        gameId: reviewChessSeedGameId,
        commitment: sam.commitment,
        accepterName: 'Sam',
      ).encode(),
      ChessInfoPacket(
        gameId: reviewChessSeedGameId,
        ply: 0,
        startedAtUnix: started,
        deadline: ChessDeadline.hour1,
        whiteCommitment: maya.commitment,
        blackCommitment: sam.commitment,
        inviterValue: maya.valueAt(1),
        whiteName: 'Maya',
        blackName: 'Sam',
      ).encode(),
      ChessMovePacket(
        gameId: reviewChessSeedGameId,
        ply: 1,
        moveIndex: index,
        chainValue: maya.valueAt(2),
        position: ChessPositionCodec.encodeFen(board.fen),
      ).encode(),
    ];
  }

  /// Reacts to a packet this radio sent. [schedule] is called for each reply.
  void onLocalPacket(
    Uint8List payload, {
    required String selfName,
    required void Function(Duration delay, Uint8List reply) schedule,
  }) {
    final packet = ChessPacket.decode(payload);
    if (packet == null || packet.gameId == reviewChessSeedGameId) return;
    switch (packet) {
      case ChessInvitePacket invite:
        _accept(invite, selfName, schedule);
      case ChessMovePacket move:
        _answerMove(move, schedule);
      default:
        break;
    }
  }

  void _accept(
    ChessInvitePacket invite,
    String selfName,
    void Function(Duration delay, Uint8List reply) schedule,
  ) {
    final target = invite.targetName?.trim();
    if (target != null &&
        target.isNotEmpty &&
        target.toLowerCase() == selfName.trim().toLowerCase()) {
      return;
    }
    final chain = HashChain.generate();
    final weAreWhite = !_inviterIsWhite(
      invite.colour,
      invite.commitment,
      chain.commitment,
    );
    final seat = _Seat(
      gameId: invite.gameId,
      chain: chain,
      board: rules.Chess(),
      weAreWhite: weAreWhite,
    );
    _seats[invite.gameId] = seat;
    final name = (target == null || target.isEmpty) ? 'Maya' : target;
    schedule(
      reviewChessAcceptDelay,
      ChessAcceptPacket(
        gameId: invite.gameId,
        commitment: chain.commitment,
        accepterName: name,
      ).encode(),
    );
    if (weAreWhite) {
      final reply = seat.play(const Duration(milliseconds: 1300));
      if (reply != null) schedule(reply.$1, reply.$2);
    }
  }

  void _answerMove(
    ChessMovePacket move,
    void Function(Duration delay, Uint8List reply) schedule,
  ) {
    final seat = _seats[move.gameId];
    if (seat == null || move.ply != seat.ply + 1) return;
    final legal = sortedLegalUci(seat.board);
    if (move.moveIndex < 0 || move.moveIndex >= legal.length) return;
    final theirs = findLegalMove(seat.board, legal[move.moveIndex]);
    if (theirs == null) return;
    seat.board.move(theirs);
    seat.ply++;
    if (seat.weAreWhite != (seat.ply.isEven)) return;
    final reply = seat.play(reviewChessReplyDelay);
    if (reply != null) schedule(reply.$1, reply.$2);
  }
}

class _Seat {
  final int gameId;
  final HashChain chain;
  final rules.Chess board;
  final bool weAreWhite;
  int ply = 0;
  int nextIndex = 1;

  _Seat({
    required this.gameId,
    required this.chain,
    required this.board,
    required this.weAreWhite,
  });

  /// Plays one move for us and returns the packet to send after [delay].
  (Duration, Uint8List)? play(Duration delay) {
    if (weAreWhite != ply.isEven) return null;
    final legal = sortedLegalUci(board);
    if (legal.isEmpty || nextIndex > HashChain.length) return null;
    final uci = _pick(legal);
    final index = legal.indexOf(uci);
    final move = findLegalMove(board, uci);
    if (move == null) return null;
    board.move(move);
    ply++;
    final packet = ChessMovePacket(
      gameId: gameId,
      ply: ply,
      moveIndex: index,
      chainValue: chain.valueAt(nextIndex),
      position: ChessPositionCodec.encodeFen(board.fen),
    );
    nextIndex++;
    return (delay, packet.encode());
  }
}

String _pick(List<String> legal) {
  const preferred = [
    'e7e5',
    'e2e4',
    'd7d5',
    'd2d4',
    'g8f6',
    'g1f3',
    'b8c6',
    'b1c3',
    'f8c5',
    'f1c4',
    'c7c5',
    'c2c4',
  ];
  for (final uci in preferred) {
    if (legal.contains(uci)) return uci;
  }
  return legal.first;
}

bool _inviterIsWhite(
  ChessColourPreference pref,
  Uint8List inviter,
  Uint8List accepter,
) {
  switch (pref) {
    case ChessColourPreference.white:
      return true;
    case ChessColourPreference.black:
      return false;
    case ChessColourPreference.random:
      return sha256.convert([...inviter, ...accepter]).bytes[0] & 1 == 0;
  }
}
