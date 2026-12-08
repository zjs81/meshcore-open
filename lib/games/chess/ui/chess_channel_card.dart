import 'package:chess_vectors_flutter/chess_vectors_flutter.dart';
import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../../../theme/mesh_theme.dart';
import '../../../widgets/mesh_nav_tile.dart';
import '../chess_channel_notices.dart';
import '../chess_game.dart';
import 'chess_game_screen.dart';
import 'chess_text.dart';

/// A chess event in a channel chat. It is not a message bubble: a start row
/// is a centred line, and the live card carries a Play or Watch button.
class ChessChannelNoticeTile extends StatelessWidget {
  final ChessGame game;
  final ChessChannelNoticeKind kind;

  const ChessChannelNoticeTile({
    super.key,
    required this.game,
    required this.kind,
  });

  void _open(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ChessGameScreen(channelId: game.channelId, gameId: game.gameId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sentence = l10n.chessNoticeSentence(game, kind);
    if (kind == ChessChannelNoticeKind.started) {
      return _StartRow(sentence: sentence, onOpen: () => _open(context));
    }
    final action = chessNoticeAction(game, kind);
    return _LiveCard(
      sentence: sentence,
      players: l10n.chessPlayers(game),
      yourMove: action == ChessNoticeAction.yourMove,
      actionLabel: action == ChessNoticeAction.yourMove
          ? l10n.chess_statusYourMove
          : l10n.chess_noticeWatch,
      onOpen: () => _open(context),
    );
  }
}

class _StartRow extends StatelessWidget {
  final String sentence;
  final VoidCallback onOpen;

  const _StartRow({required this.sentence, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 24),
      child: Material(
        color: scheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                WhiteKnight(size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    sentence,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LiveCard extends StatelessWidget {
  final String sentence;
  final String players;
  final bool yourMove;
  final String actionLabel;
  final VoidCallback onOpen;

  const _LiveCard({
    required this.sentence,
    required this.players,
    required this.yourMove,
    required this.actionLabel,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final button = yourMove
        ? FilledButton(onPressed: onOpen, child: Text(actionLabel))
        : FilledButton.tonal(onPressed: onOpen, child: Text(actionLabel));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Material(
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
          side: BorderSide(
            color: yourMove ? scheme.primary : scheme.outlineVariant,
            width: yourMove ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: yourMove
                        ? scheme.primaryContainer
                        : scheme.surfaceContainerHigh,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: WhiteKnight(size: 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(sentence, style: meshTileTitleStyle(theme)),
                      const SizedBox(height: 2),
                      Text(
                        players,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(alignment: Alignment.centerLeft, child: button),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
