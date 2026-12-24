import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../models/channel.dart';
import '../models/contact.dart';
import '../review_mode/review_mode_banner.dart';
import '../screens/add_contact_screen.dart';
import '../screens/bookmarks_screen.dart';
import '../screens/channel_chat_screen.dart';
import '../screens/channels_screen.dart';
import '../screens/chat_screen.dart';
import '../services/app_settings_service.dart';
import '../services/mcoimg/mcoimg_message_store.dart';
import '../services/message_filter/message_filter_service.dart';
import '../utils/contact_search.dart';
import '../utils/main_navigation.dart';
import '../utils/radio_guard.dart';
import '../widgets/app_bar.dart';
import '../widgets/confirm_clear_dialog.dart';
import '../widgets/connect_sheet.dart';
import '../widgets/contact_actions.dart';
import '../widgets/contact_visuals.dart';
import '../widgets/empty_state.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/network_map_opt_in_dialog.dart';
import '../widgets/notification_hint_card.dart';
import '../widgets/quick_switch_bar.dart';
import '../widgets/sync_progress_overlay.dart';
import 'channel_pin_store.dart';
import 'chat_history_search.dart';
import 'chats_search_results.dart';
import 'conversation.dart';
import 'conversation_preview.dart';
import 'conversation_tile.dart';
import 'message_contact_sheet.dart';

enum _ChatFilter { all, unread, people, channels }

/// The app's first screen: every conversation with a person, room or channel
/// in one list, newest first.
class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen>
    with ChannelActions<ChatsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ConversationSource _source = ConversationSource();
  final DerivedListCache<Contact> _namedContacts = DerivedListCache<Contact>();
  final Map<String, _ConversationRow> _rows = {};

  _ChatFilter _filter = _ChatFilter.all;
  String _query = '';
  String? _communityScope;
  AppLocalizations? _l10n;

  /// Row order on screen. Held while a finger is on the list, so an arriving
  /// message cannot move another chat under it.
  List<String> _shownKeys = const [];
  final Set<int> _pointers = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MeshCoreConnector>().getChannels();
      maybeShowNetworkMapOptInDialog(context);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Future<void> loadCommunities() async {
    await super.loadCommunities();
    if (!mounted) return;
    // Channel icons depend on the communities.
    setState(_source.clear);
  }

  /// A new chat has no message yet, so it sorts to the bottom: open it.
  /// Saving takes a few seconds, so not over a page opened meanwhile.
  @override
  void onChannelAdded(Channel channel) {
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
    if (!context.read<MeshCoreConnector>().isConnected) return;
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ChannelChatScreen(channel: channel),
      ),
    );
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  void _setFilter(_ChatFilter filter) {
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
    setState(() => _filter = filter);
  }

  void _releasePointer(PointerEvent event) {
    if (!_pointers.remove(event.pointer) || _pointers.isNotEmpty) return;
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final connector = context.watch<MeshCoreConnector>();
    final settings = context.watch<AppSettingsService>();
    // Previews depend on the per-channel filter settings.
    try {
      context.watch<MessageFilterService>();
    } on ProviderNotFoundException {
      // No message filter in this tree (tests).
    }
    McoimgMessageStore? images;
    try {
      images = context.watch<McoimgMessageStore>();
    } on ProviderNotFoundException {
      images = null;
    }
    if (!identical(_l10n, l10n)) {
      _l10n = l10n;
      _source.clear();
    }
    // Another radio has its own communities.
    if (_communityScope != connector.storageKeyHex) {
      _communityScope = connector.storageKeyHex;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(loadCommunities());
      });
    }

    final readOnly = isRadioReadOnly(connector);
    final searching = _query.trim().isNotEmpty;
    final contacts = connector.contactsDuringSync;
    final conversations = _source.build(
      connector: connector,
      l10n: l10n,
      contacts: contacts,
      communityIndex: communityIndex,
      settings: settings,
      images: images,
    );

    return PopScope(
      canPop: !connector.isConnected && !searching,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && searching) _clearSearch();
      },
      child: Scaffold(
        appBar: AppBar(
          title: AppBarTitle(l10n.nav_chats),
          centerTitle: true,
          automaticallyImplyLeading: false,
          bottom: const SyncProgressAppBarBottom(),
          actions: [_buildOverflowMenu(connector)],
        ),
        body: Column(
          children: [
            const ReviewModeBanner(),
            const NotificationHintCard(),
            _buildSearchField(),
            Expanded(
              child: searching
                  ? ChatsSearchResults(
                      // A different radio has a different history.
                      key: ValueKey(connector.storageKeyHex),
                      query: _query.trim(),
                      chats: conversations,
                      syncing:
                          connector.isLoadingContacts ||
                          connector.isLoadingChannels,
                      named: _namedMatches(contacts, conversations),
                      buildNamedRow: _tile,
                      onOpenMessage: _openMessage,
                    )
                  : _buildList(connector, conversations, readOnly),
            ),
          ],
        ),
        floatingActionButton: readOnly
            ? null
            : FloatingActionButton(
                onPressed: _showNewSheet,
                tooltip: l10n.chats_new,
                child: const Icon(Icons.add),
              ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: QuickSwitchBar(
            selectedIndex: mainTabChats,
            onDestinationSelected: (index) =>
                switchMainTab(context, index, from: mainTabChats),
            chatsUnreadCount: connector.getTotalUnreadCount(),
          ),
        ),
      ),
    );
  }

  Widget _buildOverflowMenu(MeshCoreConnector connector) {
    return PopupMenuButton<void>(
      tooltip: context.l10n.contacts_moreOptions,
      icon: const Icon(Icons.more_vert),
      // onTap handlers run after the menu closed, so they use the screen's
      // context, not the menu's.
      itemBuilder: (menuContext) => [
        PopupMenuItem(
          onTap: _openChannelManagement,
          child: MeshMenuItemRow(
            icon: Icons.tag,
            label: menuContext.l10n.chats_manageChannels,
          ),
        ),
        PopupMenuItem(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const BookmarksScreen()),
          ),
          child: MeshMenuItemRow(
            icon: Icons.bookmark_border,
            label: menuContext.l10n.bookmarks_title,
          ),
        ),
        PopupMenuItem(
          enabled: connector.getTotalUnreadCount() > 0,
          onTap: _markAllRead,
          child: MeshMenuItemRow(
            icon: Icons.mark_chat_read_outlined,
            label: menuContext.l10n.channels_markAllRead,
          ),
        ),
        ...mainOverflowTrailingItems(context, menuContext),
      ],
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: TextField(
        controller: _searchController,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: context.l10n.chats_search,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _query.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.clear),
                  tooltip: context.l10n.common_clearSearch,
                  onPressed: _clearSearch,
                ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        onChanged: (value) => setState(() => _query = value),
      ),
    );
  }

  // Scrolls with the list rather than staying above it, so large text or an
  // open keyboard on a short screen can't squeeze the list out.
  Widget _buildFilterChips() {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
      child: Wrap(
        spacing: 8,
        children: [
          for (final filter in _ChatFilter.values)
            ChoiceChip(
              label: Text(switch (filter) {
                _ChatFilter.all => l10n.listFilter_all,
                _ChatFilter.unread => l10n.contacts_unread,
                _ChatFilter.people => l10n.chats_filterPeople,
                _ChatFilter.channels => l10n.nav_channels,
              }, style: const TextStyle(fontSize: 14)),
              selected: _filter == filter,
              onSelected: (_) => _setFilter(filter),
            ),
        ],
      ),
    );
  }

  /// The rows to show, in order. While the list is touched it keeps the rows
  /// it has, with fresh contents.
  List<Conversation> _visible(List<Conversation> conversations) {
    if (_pointers.isNotEmpty) {
      final byKey = {for (final c in conversations) c.key: c};
      return [for (final key in _shownKeys) ?byKey[key]];
    }
    final visible = [
      for (final c in conversations)
        if (switch (_filter) {
          _ChatFilter.all => true,
          _ChatFilter.unread => c.unread > 0,
          _ChatFilter.people => !c.isChannel,
          _ChatFilter.channels => c.isChannel,
        })
          c,
    ]..sort(compareConversations);
    _shownKeys = [for (final c in visible) c.key];
    return visible;
  }

  Widget _buildList(
    MeshCoreConnector connector,
    List<Conversation> conversations,
    bool readOnly,
  ) {
    if (connector.isLoadingChannels && conversations.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    final visible = _visible(conversations);
    // A new user has the Public channel but nothing in it yet.
    final showStartHint =
        !readOnly &&
        _filter == _ChatFilter.all &&
        visible.isNotEmpty &&
        conversations.every((c) => c.arrivedAt == null);
    return Listener(
      onPointerDown: (event) => _pointers.add(event.pointer),
      onPointerUp: _releasePointer,
      onPointerCancel: _releasePointer,
      child: RefreshIndicator(
        onRefresh: () async {
          // Offline there is no radio to refresh from.
          if (readOnly) return;
          await connector.getChannels(force: true);
        },
        child: LayoutBuilder(
          builder: (context, constraints) => ListView.builder(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 88),
            itemCount:
                1 +
                (visible.isEmpty ? 1 : visible.length) +
                (showStartHint ? 1 : 0),
            // Keeps a row's state when a new message moves it.
            findChildIndexCallback: (key) {
              if (key is! ValueKey<String>) return null;
              final index = visible.indexWhere((c) => c.key == key.value);
              return index < 0 ? null : index + 1;
            },
            itemBuilder: (context, index) {
              if (index == 0) return _buildFilterChips();
              if (visible.isEmpty) {
                final syncing =
                    connector.isLoadingContacts &&
                    (_filter == _ChatFilter.all ||
                        _filter == _ChatFilter.people);
                return ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: math.max(0.0, constraints.maxHeight - 160),
                  ),
                  child: syncing
                      ? const Center(child: CircularProgressIndicator())
                      : _buildEmptyState(readOnly),
                );
              }
              if (index > visible.length) {
                return MeshInfoCard(this.context.l10n.chats_emptyHint);
              }
              return _row(visible[index - 1], index - 1);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool readOnly) {
    final l10n = context.l10n;
    final messageContact = FilledButton.icon(
      onPressed: readOnly ? null : _messageContact,
      icon: const Icon(Icons.chat_bubble_outline),
      label: Text(l10n.chats_messageContact),
    );
    return switch (_filter) {
      _ChatFilter.all => EmptyState(
        icon: Icons.forum_outlined,
        title: l10n.chats_empty,
        subtitle: readOnly ? null : l10n.chats_emptyHint,
        action: messageContact,
      ),
      _ChatFilter.unread => EmptyState(
        icon: Icons.mark_chat_read_outlined,
        title: l10n.chats_noUnread,
      ),
      _ChatFilter.people => EmptyState(
        icon: Icons.people_outline,
        title: l10n.chats_noPeople,
        subtitle: readOnly ? null : l10n.chats_noPeopleHint,
        action: messageContact,
      ),
      _ChatFilter.channels => EmptyState(
        icon: Icons.tag,
        title: l10n.channels_noChannelsConfigured,
        action: FilledButton.icon(
          onPressed: readOnly ? null : addPublicChannel,
          icon: const Icon(Icons.public),
          label: Text(l10n.channels_addPublicChannel),
        ),
      ),
    };
  }

  String? _timeLabel(Conversation conversation) {
    final time = conversation.time;
    return time == null ? null : formatChatListTime(context.l10n, time);
  }

  /// A search result: no entrance animation, as rows change while typing.
  Widget _tile(Conversation conversation) => ConversationTile(
    key: ValueKey(conversation.key),
    conversation: conversation,
    timeLabel: _timeLabel(conversation),
    onTap: () => _open(conversation),
    onLongPress: () => _showActions(conversation),
  );

  /// Returns the row built last time when nothing it shows has changed, so
  /// Flutter skips it: the connector can notify 20 times a second.
  Widget _row(Conversation conversation, int index) {
    final timeLabel = _timeLabel(conversation);
    final cached = _rows[conversation.key];
    if (cached != null &&
        identical(cached.conversation, conversation) &&
        cached.timeLabel == timeLabel) {
      return cached;
    }
    if (_rows.length > 500) _rows.clear();
    return _rows[conversation.key] = _ConversationRow(
      key: ValueKey(conversation.key),
      index: index,
      conversation: conversation,
      timeLabel: timeLabel,
      onTap: () => _open(conversation),
      onLongPress: () => _showActions(conversation),
    );
  }

  /// Chats, contacts and channels whose name matches the search. Repeaters
  /// are left out: nobody writes to them.
  List<Conversation> _namedMatches(
    List<Contact> contacts,
    List<Conversation> conversations,
  ) {
    final query = _query.trim();
    final byKey = {for (final c in conversations) c.key: c};
    final matching = _namedContacts.get(
      contacts,
      [query],
      () => [
        for (final contact in contacts)
          if (contact.type != advTypeRepeater &&
              matchesContactQuery(contact, query))
            contact,
      ],
    );
    final ranked = <(int, Conversation)>[
      for (final contact in matching)
        (
          rankContactQuery(contact, query)!.index,
          byKey[Conversation.contactKey(contact)] ??
              Conversation(
                key: Conversation.contactKey(contact),
                contact: contact,
                name: contact.displayName,
                pinned: contact.isFavorite,
              ),
        ),
      for (final c in conversations)
        if (c.isChannel)
          if (rankNameQuery(c.name, query) case final rank?) (rank.index, c),
    ];
    ranked.sort((a, b) {
      final byRank = a.$1.compareTo(b.$1);
      return byRank != 0 ? byRank : compareConversations(a.$2, b.$2);
    });
    return [for (final (_, conversation) in ranked) conversation];
  }

  void _open(Conversation conversation) {
    HapticFeedback.selectionClick();
    final contact = conversation.contact;
    if (contact != null) {
      openContact(context, contact);
      return;
    }
    _pushChannel(conversation);
  }

  void _pushChannel(Conversation conversation, {String? messageId}) {
    final connector = context.read<MeshCoreConnector>();
    final channel = conversation.channel!;
    final unread = connector.getUnreadCountForChannelIndex(channel.index);
    connector.markChannelRead(channel.index);
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ChannelChatScreen(
          channel: channel,
          initialUnreadCount: unread,
          initialMessageId: messageId,
        ),
      ),
    );
  }

  /// Opens the chat at a found message. A room opens on its saved history
  /// without a login, as it does from a notification.
  void _openMessage(ChatHistoryEntry found) {
    FocusManager.instance.primaryFocus?.unfocus();
    final connector = context.read<MeshCoreConnector>();
    // The chat as it is now: a channel may have moved to another slot, and
    // either may be gone since the search ran.
    if (found.channel case final foundChannel?) {
      final channel = connector.channelsDuringSync
          .where((c) => c.storageId == foundChannel.storageId)
          .firstOrNull;
      if (channel == null) return;
      _pushChannel(
        Conversation(
          key: Conversation.channelKey(channel),
          channel: channel,
          name: found.chatName,
        ),
        messageId: found.entry.id,
      );
      return;
    }
    final contact = connector.contactsDuringSync
        .where((c) => c.publicKeyHex == found.contact!.publicKeyHex)
        .firstOrNull;
    if (contact == null) return;
    final unread = connector.getUnreadCountForContactKey(contact.publicKeyHex);
    connector.markContactRead(contact.publicKeyHex);
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ChatScreen(
          contact: contact,
          initialUnreadCount: unread,
          initialMessageId: found.entry.id,
        ),
      ),
    );
  }

  void _showActions(Conversation conversation) {
    final contact = conversation.contact;
    if (contact != null) {
      showContactActionsSheet(context, contact);
      return;
    }
    final channelId = conversation.channel!.storageId;
    final pins = ChannelPinStore(
      context.read<MeshCoreConnector>().storageKeyHex,
    );
    final pinned = pins.load().contains(channelId);
    showChannelActions(
      conversation.channel!,
      leading: (sheetContext) => [
        if (channelId != null)
          ListTile(
            leading: Icon(pinned ? Icons.push_pin : Icons.push_pin_outlined),
            title: Text(
              pinned
                  ? sheetContext.l10n.chats_unpin
                  : sheetContext.l10n.chats_pin,
            ),
            onTap: () {
              Navigator.pop(sheetContext);
              unawaited(pins.setPinned(channelId, !pinned));
              setState(() {});
              // The row just moved to the top: show it there.
              if (!pinned && _scrollController.hasClients) {
                _scrollController.jumpTo(0);
              }
            },
          ),
      ],
    );
  }

  Future<void> _openChannelManagement() async {
    await Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const ChannelsScreen()),
    );
    // Communities may have been added or left there.
    if (mounted) await loadCommunities();
  }

  Future<void> _messageContact() async {
    final contact = await showMessageContactSheet(
      context,
      context.read<MeshCoreConnector>().contactsDuringSync,
    );
    if (contact != null && mounted) openContact(context, contact);
  }

  void _addContact() => Navigator.push(
    context,
    MaterialPageRoute<void>(builder: (_) => const AddContactScreen()),
  );

  void _showNewSheet() {
    final l10n = context.l10n;
    showMeshSheet<void>(
      context,
      builder: (sheetContext) {
        Widget option(IconData icon, String label, VoidCallback onPicked) =>
            ListTile(
              minTileHeight: 56,
              leading: Icon(icon),
              title: Text(label),
              onTap: () {
                Navigator.pop(sheetContext);
                onPicked();
              },
            );
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                BottomSheetHeader(title: l10n.chats_new),
                option(
                  Icons.chat_bubble_outline,
                  l10n.chats_messageContact,
                  _messageContact,
                ),
                option(
                  Icons.tag,
                  l10n.channels_addChannel,
                  showAddChannelSheet,
                ),
                option(Icons.person_add, l10n.addContact_title, _addContact),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _markAllRead() async {
    final l10n = context.l10n;
    final connector = context.read<MeshCoreConnector>();
    final confirmed = await showConfirmClearDialog(
      context,
      title: l10n.channels_markAllRead,
      message: l10n.chats_markAllReadConfirm,
      confirmLabel: l10n.channels_markRead,
      warning: true,
    );
    if (!confirmed || !mounted) return;
    // Until a channel sync ends, it copies the saved unread counts back.
    if (connector.isConnected && !connector.hasLoadedChannels) {
      showDismissibleSnackBar(
        context,
        content: Text(l10n.channels_waitForSync),
      );
      return;
    }
    connector.markAllRead();
  }
}

class _ConversationRow extends StatelessWidget {
  final int index;
  final Conversation conversation;
  final String? timeLabel;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const _ConversationRow({
    super.key,
    required this.index,
    required this.conversation,
    required this.timeLabel,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) => ListEntrance(
    index: index,
    child: ConversationTile(
      conversation: conversation,
      timeLabel: timeLabel,
      onTap: onTap,
      onLongPress: onLongPress,
    ),
  );
}
