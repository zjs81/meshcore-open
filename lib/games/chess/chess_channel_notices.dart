import 'dart:math' as math;

import 'package:flutter/foundation.dart' show mergeSort;

import 'chess_game.dart';

/// What a channel chat shows for one chess game.
enum ChessChannelNoticeKind {
  /// "Alice started a chess game with Bob", kept where the game began.
  started,

  /// The latest move or the result. One of these per game; it updates in
  /// place instead of adding a row for every move.
  live,
}

/// Whether the live card offers to play or only to watch.
enum ChessNoticeAction { yourMove, watch }

/// One local row in a channel chat. It is not a message: nothing is sent,
/// and it is not stored with the channel history.
class ChessChannelNotice {
  final String id;
  final String channelId;
  final int gameId;
  final ChessChannelNoticeKind kind;
  final DateTime at;

  const ChessChannelNotice({
    required this.id,
    required this.channelId,
    required this.gameId,
    required this.kind,
    required this.at,
  });
}

/// Notices for [games]: a start row and one live card per game that has
/// actually begun. Invites, declines and cancellations stay in the games
/// sheet.
List<ChessChannelNotice> chessChannelNotices(Iterable<ChessGame> games) {
  final out = <ChessChannelNotice>[];
  for (final game in games) {
    if (!chessGameShowsNotice(game)) continue;
    final startedMs = game.startedAtMs ?? game.createdAtMs;
    final liveMs = math.max(game.lastActivityMs, startedMs);
    out.add(
      ChessChannelNotice(
        id: 'chess-start:${game.key}',
        channelId: game.channelId,
        gameId: game.gameId,
        kind: ChessChannelNoticeKind.started,
        at: DateTime.fromMillisecondsSinceEpoch(startedMs),
      ),
    );
    out.add(
      ChessChannelNotice(
        id: 'chess-live:${game.key}',
        channelId: game.channelId,
        gameId: game.gameId,
        kind: ChessChannelNoticeKind.live,
        at: DateTime.fromMillisecondsSinceEpoch(liveMs),
      ),
    );
  }
  return out;
}

/// Played games only. A challenge that never started does not get a card.
bool chessGameShowsNotice(ChessGame game) {
  switch (game.status) {
    case ChessGameStatus.invite:
    case ChessGameStatus.starting:
      return false;
    case ChessGameStatus.active:
      return true;
    case ChessGameStatus.finished:
      const quiet = {
        ChessEndReason.cancelled,
        ChessEndReason.declined,
        ChessEndReason.expired,
        ChessEndReason.taken,
      };
      return game.endReason == null || !quiet.contains(game.endReason);
  }
}

/// The live card's button. The player to move gets [ChessNoticeAction.yourMove].
/// Everyone else, including the player who just moved, gets Watch.
ChessNoticeAction? chessNoticeAction(
  ChessGame game,
  ChessChannelNoticeKind kind,
) {
  if (kind != ChessChannelNoticeKind.live) return null;
  if (game.isMyTurn) return ChessNoticeAction.yourMove;
  return ChessNoticeAction.watch;
}

/// One row of a channel transcript, newest-first, before chess cards are mixed in.
class ChannelTimelineRow {
  final DateTime at;
  final String id;

  const ChannelTimelineRow({required this.at, required this.id});
}

/// A message row or a chess notice, newest first, as the reversed chat list
/// draws it.
class ChannelTimelineSlot {
  /// Index into the message layout, or null for a chess notice.
  final int? layoutIndex;
  final ChessChannelNotice? notice;
  final DateTime at;
  final String id;

  const ChannelTimelineSlot({
    required this.layoutIndex,
    required this.notice,
    required this.at,
    required this.id,
  });
}

/// Mixes [notices] into [rows] (newest first) by time.
///
/// A live card is ordered as newer than a start row or a message that shares
/// its timestamp, so the card sits at the bottom of the chat when the game
/// has just updated. Message order is kept when two messages share a time.
List<ChannelTimelineSlot> mergeChannelTimeline({
  required List<ChannelTimelineRow> rows,
  required List<ChessChannelNotice> notices,
}) {
  final slots = <_Slot>[
    for (var i = 0; i < rows.length; i++)
      _Slot(
        ChannelTimelineSlot(
          layoutIndex: i,
          notice: null,
          at: rows[i].at,
          id: rows[i].id,
        ),
        0,
      ),
    for (final notice in notices)
      _Slot(
        ChannelTimelineSlot(
          layoutIndex: null,
          notice: notice,
          at: notice.at,
          id: notice.id,
        ),
        notice.kind == ChessChannelNoticeKind.live ? 2 : 1,
      ),
  ];
  mergeSort<_Slot>(
    slots,
    compare: (a, b) {
      final byTime = b.slot.at.compareTo(a.slot.at);
      if (byTime != 0) return byTime;
      return b.rank.compareTo(a.rank);
    },
  );
  return [for (final slot in slots) slot.slot];
}

class _Slot {
  final ChannelTimelineSlot slot;
  final int rank;

  const _Slot(this.slot, this.rank);
}
