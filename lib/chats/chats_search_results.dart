import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../widgets/chat_search_results.dart';
import '../widgets/empty_state.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/sync_progress_overlay.dart';
import 'chat_history_search.dart';
import 'conversation.dart';

/// What the Chats search field finds: chats and contacts by name, then
/// messages from every chat. The history is read on the first query, and again
/// when a chat or its latest message changes or the user comes back from
/// another page.
class ChatsSearchResults extends StatefulWidget {
  final String query;

  /// Every chat there is, which the history is read from.
  final List<Conversation> chats;

  /// Whether the radio is still sending contacts or channels, so a chat may
  /// be missing.
  final bool syncing;

  /// Chats and contacts whose name matches, best match first.
  final List<Conversation> named;
  final Widget Function(Conversation conversation) buildNamedRow;
  final ValueChanged<ChatHistoryEntry> onOpenMessage;

  const ChatsSearchResults({
    super.key,
    required this.query,
    required this.chats,
    required this.syncing,
    required this.named,
    required this.buildNamedRow,
    required this.onOpenMessage,
  });

  @override
  State<ChatsSearchResults> createState() => _ChatsSearchResultsState();
}

class _ChatsSearchResultsState extends State<ChatsSearchResults> {
  static const _debounce = Duration(milliseconds: 250);

  /// Names shown before "Show all", so the messages stay within reach.
  static const _namedLimit = 5;

  /// Shortest time between reads caused by new messages.
  static const _refreshInterval = Duration(seconds: 2);

  Timer? _timer;
  Timer? _refreshTimer;
  bool _refreshing = false;
  bool _refreshAgain = false;
  Future<ChatHistorySearch>? _history;
  List<ChatHistoryEntry> _messages = const [];
  String _messagesQuery = '';
  bool _searching = true;
  bool _showAllNamed = false;
  bool _onTop = true;
  int _generation = 0;
  late Set<Object?> _chatIds = _idsOf(widget.chats);
  late Map<String, DateTime?> _latest = _latestOf(widget.chats);

  /// A channel by its key too: another one can take over the same slot.
  static Set<Object?> _idsOf(List<Conversation> chats) => {
    for (final chat in chats) (chat.key, chat.channel?.storageId),
  };

  /// When each chat's last message arrived.
  static Map<String, DateTime?> _latestOf(List<Conversation> chats) => {
    for (final chat in chats) chat.key: chat.arrivedAt,
  };

  @override
  void initState() {
    super.initState();
    _scheduleSearch();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final onTop = ModalRoute.isCurrentOf(context) ?? true;
    // Messages may have been sent or deleted on the page that was open.
    if (onTop && !_onTop) _scheduleSearch(reload: true);
    _onTop = onTop;
  }

  @override
  void didUpdateWidget(ChatsSearchResults oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.query != widget.query) {
      _showAllNamed = false;
      _scheduleSearch();
    }
    final ids = _idsOf(widget.chats);
    final latest = _latestOf(widget.chats);
    if (!setEquals(ids, _chatIds)) {
      _scheduleSearch(reload: true);
    } else if (!mapEquals(latest, _latest)) {
      _refreshSoon();
    }
    _chatIds = ids;
    _latest = latest;
  }

  /// [quiet] leaves the progress bar and an empty result as they are.
  void _scheduleSearch({bool reload = false, bool quiet = false}) {
    if (reload) _history = null;
    _generation++;
    if (!quiet) _searching = true;
    _timer?.cancel();
    _timer = Timer(_debounce, _search);
  }

  /// Reads the history again for new messages, one read at a time. The old
  /// one stays in use until then, so a busy channel can't hold up a search.
  void _refreshSoon() {
    // Coming back to this page reads it again anyway.
    if (!_onTop) return;
    if (_refreshing) {
      _refreshAgain = true;
      return;
    }
    if (_refreshTimer?.isActive ?? false) return;
    _refreshTimer = Timer(_refreshInterval, _refresh);
  }

  Future<void> _refresh() async {
    if (!_onTop) return;
    final previous = _history;
    // Without a history the next search reads a fresh one.
    if (previous == null) return;
    _refreshing = true;
    _refreshAgain = false;
    try {
      await previous;
      if (!mounted) return;
      final fresh = await ChatHistorySearch.load(
        context.read<MeshCoreConnector>(),
        context.l10n,
      );
      if (!mounted) return;
      // A full reload that started meanwhile is newer.
      if (identical(_history, previous)) {
        _history = Future.value(fresh);
        _scheduleSearch(quiet: true);
      }
    } catch (e) {
      debugPrint('Reading the chat history again failed: $e');
    } finally {
      _refreshing = false;
    }
    if (mounted && _refreshAgain) _refreshSoon();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _refreshTimer?.cancel();
    super.dispose();
  }

  Future<void> _search() async {
    final query = widget.query;
    final generation = _generation;
    bool isStale() => !mounted || generation != _generation;
    List<ChatHistoryEntry>? messages;
    try {
      final history = await (_history ??= ChatHistorySearch.load(
        context.read<MeshCoreConnector>(),
        context.l10n,
      ));
      if (isStale()) return;
      messages = await history.matches(query, isStale: isStale);
    } catch (e) {
      debugPrint('Searching the chat history failed: $e');
      if (isStale()) return;
      _history = null;
      messages = const [];
    }
    if (messages == null || isStale()) return;
    setState(() {
      _messages = messages!;
      _messagesQuery = query;
      _searching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final named = widget.named;
    final nothing =
        !_searching && !widget.syncing && named.isEmpty && _messages.isEmpty;
    final shownNamed = _showAllNamed || named.length <= _namedLimit
        ? named.length
        : _namedLimit;
    // Results of the previous query stay up until the new ones are in.
    final messages = _messages;

    final head = <Widget>[
      if (named.isNotEmpty) SectionHeader(l10n.nav_chats),
      for (final conversation in named.take(shownNamed))
        widget.buildNamedRow(conversation),
      if (shownNamed < named.length)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: TextButton(
              style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
              onPressed: () => setState(() => _showAllNamed = true),
              child: Text(l10n.chats_showAll(named.length)),
            ),
          ),
        ),
      if (messages.isNotEmpty) SectionHeader(l10n.chats_messages),
    ];
    final capped = messages.length == ChatHistorySearch.maxMatches;

    return Column(
      children: [
        // The app bar already shows a running sync.
        MeshProgressBar(active: _searching && !widget.syncing),
        Expanded(
          child: nothing
              ? EmptyState(
                  icon: Icons.search_off,
                  title: l10n.chats_nothingFound,
                  subtitle: l10n.chatSearch_noResultsHint,
                )
              : ListView.builder(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.only(bottom: 88),
                  itemCount: head.length + messages.length + (capped ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index < head.length) return head[index];
                    final at = index - head.length;
                    if (at == messages.length) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          l10n.chats_moreMatches(messages.length),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      );
                    }
                    final message = messages[at];
                    return ChatSearchResultRow(
                      entry: message.entry,
                      chatName: message.chatName,
                      needle: _messagesQuery,
                      onTap: () => widget.onOpenMessage(message),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
