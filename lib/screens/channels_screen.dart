import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meshcore_open/utils/keys.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/app_bar.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../services/app_settings_service.dart'
    show AppSettingsService, ChannelNotificationMode;
import '../services/mcoimg/mcoimg_message_store.dart';
import '../services/mcoimg/mcoimg_transport.dart';
import '../services/message_filter/message_filter_service.dart';
import '../services/notification_service.dart';
import '../services/ui_view_state_service.dart';
import '../models/channel.dart';
import '../models/community.dart';
import '../storage/community_store.dart';
import '../theme/mesh_theme.dart';
import '../utils/fuzzy_search.dart';
import '../utils/radio_guard.dart';
import '../utils/route_transitions.dart';
import '../widgets/channel_notification_mode_sheet.dart';
import '../widgets/confirm_clear_dialog.dart';
import '../widgets/connect_sheet.dart';
import '../widgets/list_filter_widget.dart';
import '../widgets/empty_state.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/network_map_opt_in_dialog.dart';
import '../widgets/notification_hint_card.dart';
import '../widgets/qr_code_display.dart';
import '../widgets/quick_switch_bar.dart';
import '../widgets/sync_progress_overlay.dart';
import '../widgets/unread_badge.dart';
import '../helpers/channel_slots.dart';
import '../helpers/contact_share_message.dart';
import '../helpers/gif_helper.dart';
import '../helpers/hashtag_channel.dart';
import '../helpers/snack_bar_builder.dart';
import '../helpers/utf8_length_limiter.dart';
import 'bookmarks_screen.dart';
import 'channel_chat_screen.dart';
import 'community_qr_scanner_screen.dart';
import 'contacts_screen.dart';
import 'map_screen.dart';
import '../review_mode/review_mode_banner.dart';

class ChannelsScreen extends StatefulWidget {
  final bool hideBackButton;

  const ChannelsScreen({super.key, this.hideBackButton = false});

  @override
  State<ChannelsScreen> createState() => _ChannelsScreenState();
}

class _ChannelsScreenState extends State<ChannelsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final CommunityStore _communityStore = CommunityStore();
  final CommunityPskIndex _communityIndex = CommunityPskIndex();
  List<Community> _communities = [];
  Timer? _searchDebounce;

  @override
  void initState() {
    super.initState();
    _searchController.text = context
        .read<UiViewStateService>()
        .channelsSearchText;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MeshCoreConnector>().getChannels();
      _loadCommunities();
      maybeShowNetworkMapOptInDialog(context);
    });
  }

  Future<void> _loadCommunities() async {
    final connector = context.read<MeshCoreConnector>();
    _communityStore.setPublicKeyHex = connector.storageKeyHex;
    final communities = await _communityStore.loadCommunities();
    if (mounted) {
      setState(() {
        _communities = communities;
        _communityIndex.initialize(communities);
      });
    }
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  McoimgMessageStore? _mcoimgStore;

  /// Newest MCOimg channel image of [channel] that the message filter does
  /// not hide.
  McoimgStoredMessage? _latestImage(
    MeshCoreConnector connector,
    Channel channel,
  ) {
    final store = _mcoimgStore;
    final channelId = channel.storageId;
    if (store == null || channelId == null) return null;
    unawaited(store.ensureChannelLoaded(channelId));
    return store.latestForChannel(
      channelId,
      isHidden: (m) =>
          !m.isOutgoing &&
          connector.isMcoimgImageHidden(channel.index, m.senderName),
    );
  }

  String _relativeTime(DateTime t) {
    final diff = DateTime.now().difference(t);
    final l10n = context.l10n;
    if (diff.inMinutes < 1) return l10n.channels_timeNow;
    if (diff.inMinutes < 60) return l10n.channels_timeMinutes(diff.inMinutes);
    if (diff.inHours < 24) return l10n.channels_timeHours(diff.inHours);
    return l10n.channels_timeDays(diff.inDays);
  }

  @override
  Widget build(BuildContext context) {
    final connector = context.watch<MeshCoreConnector>();
    final viewState = context.watch<UiViewStateService>();
    // Previews and "latest" sorting depend on per-channel filter settings.
    try {
      context.watch<MessageFilterService>();
    } on ProviderNotFoundException {
      // No message filter in this tree (tests); previews ignore it.
    }
    try {
      _mcoimgStore = context.watch<McoimgMessageStore>();
    } on ProviderNotFoundException {
      _mcoimgStore = null;
    }

    final readOnly = isRadioReadOnly(connector);
    final allowBack = !connector.isConnected;

    return PopScope(
      canPop: allowBack,
      child: Scaffold(
        appBar: AppBar(
          title: AppBarTitle(context.l10n.channels_title),
          centerTitle: true,
          automaticallyImplyLeading: false,
          bottom: const SyncProgressAppBarBottom(),
          actions: [
            PopupMenuButton(
              tooltip: context.l10n.contacts_moreOptions,
              // onTap handlers run after the menu route pops, so they must
              // capture the screen's context — not the itemBuilder's menu
              // context, which is deactivated by then.
              itemBuilder: (menuContext) => [
                PopupMenuItem(
                  child: MeshMenuItemRow(
                    icon: Icons.bookmark_border,
                    label: menuContext.l10n.bookmarks_title,
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const BookmarksScreen()),
                  ),
                ),
                PopupMenuItem(
                  child: MeshMenuItemRow(
                    icon: Icons.groups,
                    label: menuContext.l10n.community_manageCommunities,
                  ),
                  onTap: () => _showManageCommunitiesDialog(context),
                ),
                PopupMenuItem(
                  enabled: connector.getTotalChannelsUnreadCount() > 0,
                  child: MeshMenuItemRow(
                    icon: Icons.mark_chat_read_outlined,
                    label: menuContext.l10n.channels_markAllRead,
                  ),
                  onTap: () => _markAllChannelsRead(connector),
                ),
                ...mainOverflowTrailingItems(context, menuContext),
              ],
              icon: const Icon(Icons.more_vert),
            ),
          ],
        ),
        body: Column(
          children: [
            const ReviewModeBanner(),
            const NotificationHintCard(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  // Offline there is no radio to refresh from.
                  if (readOnly) return;
                  await context.read<MeshCoreConnector>().getChannels(
                    force: true,
                  );
                },
                child: () {
                  final channels = connector.channels;
                  final waitingForFirstChannel =
                      connector.isLoadingChannels && channels.isEmpty;

                  // Only block the list while the first channel is actively loading.
                  // If the initial sync aborts, show cached/partial channels instead
                  // of trapping the user behind an idle spinner.
                  if (waitingForFirstChannel) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (channels.isEmpty) {
                    return ListView(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height - 200,
                          child: EmptyState(
                            icon: Icons.tag,
                            title: context.l10n.channels_noChannelsConfigured,
                            action: FilledButton.icon(
                              onPressed: readOnly
                                  ? null
                                  : () => _addPublicChannel(context, connector),
                              icon: const Icon(Icons.public),
                              label: Text(
                                context.l10n.channels_addPublicChannel,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }

                  final filteredChannels = _filterAndSortChannels(
                    channels,
                    connector,
                    viewState,
                  );

                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: context.l10n.channels_searchChannels,
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (viewState.channelsSearchText.isNotEmpty)
                                  IconButton(
                                    icon: const Icon(Icons.clear),
                                    tooltip: context.l10n.common_clearSearch,
                                    onPressed: () {
                                      _searchDebounce?.cancel();
                                      _searchDebounce = null;
                                      _searchController.clear();
                                      context
                                          .read<UiViewStateService>()
                                          .setChannelsSearchText('');
                                    },
                                  ),
                                _buildFilterButton(viewState),
                              ],
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                          onChanged: (value) {
                            _searchDebounce?.cancel();
                            _searchDebounce = Timer(
                              const Duration(milliseconds: 300),
                              () {
                                if (!mounted) return;
                                context
                                    .read<UiViewStateService>()
                                    .setChannelsSearchText(value);
                              },
                            );
                          },
                        ),
                      ),
                      Expanded(
                        child: filteredChannels.isEmpty
                            ? LayoutBuilder(
                                builder: (context, constraints) => ListView(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  children: [
                                    ConstrainedBox(
                                      constraints: BoxConstraints(
                                        minHeight: constraints.maxHeight,
                                      ),
                                      child: EmptyState(
                                        icon: Icons.search_off,
                                        title: context
                                            .l10n
                                            .channels_noChannelsFound,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : (viewState.channelsSortOption ==
                                      ChannelSortOption.manual &&
                                  viewState.channelsSearchText.isEmpty)
                            ? ReorderableListView.builder(
                                padding: const EdgeInsets.only(
                                  left: 0,
                                  right: 0,
                                  top: 8,
                                  bottom: 88,
                                ),
                                buildDefaultDragHandles: false,
                                itemCount: filteredChannels.length,
                                onReorderItem: (oldIndex, newIndex) {
                                  final reordered = List<Channel>.from(
                                    filteredChannels,
                                  );
                                  final item = reordered.removeAt(oldIndex);
                                  reordered.insert(newIndex, item);
                                  unawaited(
                                    connector.setChannelOrder(
                                      reordered.map((c) => c.index).toList(),
                                    ),
                                  );
                                },
                                itemBuilder: (context, index) {
                                  final channel = filteredChannels[index];
                                  return _buildChannelTile(
                                    context,
                                    connector,
                                    channel,
                                    showDragHandle: true,
                                    dragIndex: index,
                                    listIndex: index,
                                  );
                                },
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.only(
                                  left: 0,
                                  right: 0,
                                  top: 8,
                                  bottom: 88,
                                ),
                                itemCount: filteredChannels.length,
                                itemBuilder: (context, index) {
                                  final channel = filteredChannels[index];
                                  return Builder(
                                    builder: (context) => _buildChannelTile(
                                      context,
                                      connector,
                                      channel,
                                      listIndex: index,
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  );
                }(),
              ),
            ),
          ],
        ),
        floatingActionButton: readOnly
            ? null
            : FloatingActionButton(
                onPressed: () => _showAddChannelDialog(context),
                tooltip: context.l10n.channels_addChannel,
                child: const Icon(Icons.add),
              ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: QuickSwitchBar(
            selectedIndex: 1,
            onDestinationSelected: (index) =>
                _handleQuickSwitch(index, context),
            contactsUnreadCount: connector.getTotalContactsUnreadCount(),
            channelsUnreadCount: connector.getTotalChannelsUnreadCount(),
          ),
        ),
      ),
    );
  }

  Widget _buildChannelTile(
    BuildContext context,
    MeshCoreConnector connector,
    Channel channel, {
    bool showDragHandle = false,
    int? dragIndex,
    int listIndex = 0,
  }) {
    final unreadCount = connector.getUnreadCountForChannel(channel);
    final notificationMode = context
        .watch<AppSettingsService>()
        .getChannelNotificationMode(channel.muteKey);
    final scheme = Theme.of(context).colorScheme;

    // Determine icon and colors based on channel type
    IconData icon;
    Color iconColor;
    final ChannelType channelType = Channel.getChannelType(
      channel,
      _communityIndex,
    );
    final bool isCommunityChannel = Channel.isCommunityChannel(channelType);
    final community = isCommunityChannel
        ? _communityIndex.getCommunityForChannel(channel)
        : null;
    // Only flood-routed channels carry a region; show it when one is set.
    String subtitle = connector.hasChannelRegion(channel.index)
        ? context.l10n.channels_regionSetTo(
            connector.getChannelRegion(channel.index),
          )
        : connector.isChannelExplicitlyUnscoped(channel.index) &&
              connector.supportsExplicitUnscopedFlood
        ? context.l10n.channels_regionNotSet
        : '';
    switch (channelType) {
      case ChannelType.communityPublic:
        icon = Icons.groups;
        iconColor = MeshPalette.magenta;
        if (community != null) {
          subtitle =
              '${context.l10n.community_publicChannel} • ${community.name}';
        }
      case ChannelType.communityHashtag:
        icon = Icons.groups;
        iconColor = MeshPalette.magenta;
        if (community != null) {
          subtitle =
              '${context.l10n.community_hashtagChannel} • ${community.name}';
        }
      case ChannelType.public:
        icon = Icons.public;
        iconColor = MeshPalette.signal;
      case ChannelType.hashtag:
        icon = Icons.tag;
        iconColor = MeshPalette.warn;
      case ChannelType.private:
        icon = Icons.lock;
        iconColor = MeshPalette.blue;
    }

    // Last message preview. Messages hidden by the message filter never
    // become the preview.
    final lastMessage = connector.latestVisibleChannelMessage(channel);
    final lastImage = _latestImage(connector, channel);
    final imageIsLatest =
        lastImage != null &&
        (lastMessage == null ||
            lastImage.receivedAt.isAfter(lastMessage.receivedAt));
    final lastMessageText = lastMessage?.text ?? '';
    final lastShare = parseContactShare(lastMessageText);
    final lastPreview = imageIsLatest || isMcoimgTextToken(lastMessageText)
        ? context.l10n.mcoimg_imagePreview
        : lastMessageText.isNotEmpty &&
              GifHelper.parseGif(lastMessageText) != null
        ? context.l10n.chat_receivedGif
        : lastShare != null
        ? context.l10n.contactShare_preview(
            lastShare.name.isEmpty ? lastShare.shortKey : lastShare.name,
          )
        : lastMessageText;
    final lastTime = imageIsLatest
        ? lastImage.timestamp
        : lastMessage?.timestamp;

    final channelLabel = channel.name.isEmpty
        ? context.l10n.channels_channelIndex(channel.index)
        : channel.name;

    return ListEntrance(
      key: ValueKey('channel_entrance_${channel.index}'),
      index: dragIndex ?? listIndex,
      child: MeshCard(
        key: ValueKey('channel_${channel.index}'),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        onTap: () {
          HapticFeedback.selectionClick();
          final unread = connector.getUnreadCountForChannelIndex(channel.index);
          connector.markChannelRead(channel.index);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChannelChatScreen(
                channel: channel,
                initialUnreadCount: unread,
              ),
            ),
          );
        },
        onLongPress: () =>
            _showChannelActions(this.context, connector, channel),
        onSecondaryTap: PlatformInfo.usesDesktopInput
            ? () => _showChannelActions(this.context, connector, channel)
            : null,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Leading avatar with optional community badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                AvatarCircle(
                  name: channelLabel,
                  size: 42,
                  color: iconColor,
                  icon: icon,
                ),
                if (isCommunityChannel)
                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: MeshPalette.magenta,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Theme.of(
                            context,
                          ).colorScheme.surfaceContainerLow,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.people,
                        size: 8,
                        color: MeshPalette.ink,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            // Title + subtitle + ch chip
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          channelLabel,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w500),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (showDragHandle) ...[
                        const SizedBox(width: 6),
                        Text(
                          context.l10n.channels_indexChip(channel.index),
                          style: MeshTheme.mono(
                            fontSize: 12,
                            color: scheme.onSurfaceVariant.withValues(
                              alpha: 0.7,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (subtitle.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (lastPreview.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      lastPreview,
                      style: MeshTheme.mono(
                        fontSize: 12,
                        color: scheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Right side: time + unread badge + muted + drag handle
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (lastTime != null)
                  Text(
                    _relativeTime(lastTime),
                    style: MeshTheme.mono(
                      fontSize: 12,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // No mode icon in a browser that cannot notify.
                    if (notificationMode != ChannelNotificationMode.all &&
                        NotificationService().isSupported) ...[
                      Icon(
                        channelNotificationModeIcon(notificationMode),
                        size: 18,
                        color: scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                    ],
                    if (unreadCount > 0) UnreadBadge(count: unreadCount),
                  ],
                ),
              ],
            ),
            if (showDragHandle && dragIndex != null) ...[
              ReorderableDragStartListener(
                index: dragIndex,
                child: MouseRegion(
                  cursor: SystemMouseCursors.grab,
                  child: Tooltip(
                    message: context.l10n.channels_dragToReorder,
                    child: SizedBox(
                      width: 48,
                      height: 48,
                      child: Icon(
                        Icons.drag_indicator,
                        size: 28,
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showChannelActions(
    BuildContext context,
    MeshCoreConnector connector,
    Channel channel,
  ) {
    final parentContext = context;
    final readOnly = isRadioReadOnly(connector);

    showMeshSheet(
      parentContext,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                enabled: connector.getUnreadCountForChannel(channel) > 0,
                leading: const Icon(Icons.mark_chat_read_outlined),
                title: Text(sheetContext.l10n.channels_markRead),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _markChannelRead(connector, channel);
                },
              ),
              ListTile(
                enabled: !readOnly,
                leading: const Icon(Icons.edit_outlined),
                title: Text(sheetContext.l10n.channels_editChannel),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  await Future.delayed(const Duration(milliseconds: 100));
                  if (parentContext.mounted) {
                    showEditChannelSheet(parentContext, connector, channel);
                  }
                },
              ),
              // Hidden in a browser that cannot show notifications, as in
              // App Settings.
              if (NotificationService().isSupported)
                ListTile(
                  leading: const Icon(Icons.notifications_outlined),
                  title: Text(sheetContext.l10n.channels_notificationSettings),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    await Future.delayed(const Duration(milliseconds: 100));
                    if (parentContext.mounted) {
                      showChannelNotificationModeSheet(
                        parentContext,
                        channel.muteKey,
                      );
                    }
                  },
                ),
              if (channel.storageId != null)
                Consumer<AppSettingsService>(
                  builder: (context, settings, _) {
                    final id = channel.storageId!;
                    final visible = settings.gameNoticesVisible(id);
                    final overridden = settings
                        .settings
                        .channelGameNoticeOverrides
                        .containsKey(id);
                    final l10n = context.l10n;
                    final subtitle = overridden
                        ? (visible
                              ? l10n.channels_gameNoticesShown
                              : l10n.channels_gameNoticesHidden)
                        : l10n.channels_gameNoticesDefault;
                    return SwitchListTile(
                      secondary: const Icon(Icons.extension_outlined),
                      title: Text(l10n.channels_gameNotices),
                      subtitle: Text(subtitle),
                      value: visible,
                      onChanged: (value) =>
                          settings.setChannelGameNotices(id, value),
                    );
                  },
                ),
              ListTile(
                enabled: !readOnly,
                leading: Icon(
                  Icons.delete_outline,
                  color: readOnly
                      ? null
                      : Theme.of(sheetContext).colorScheme.error,
                ),
                title: Text(
                  sheetContext.l10n.channels_deleteChannel,
                  style: TextStyle(
                    color: readOnly
                        ? null
                        : Theme.of(sheetContext).colorScheme.error,
                  ),
                ),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  await Future.delayed(const Duration(milliseconds: 100));
                  if (parentContext.mounted) {
                    confirmDeleteChannel(parentContext, connector, channel);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _markChannelRead(MeshCoreConnector connector, Channel channel) {
    final unread = connector.getUnreadCountForChannel(channel);
    connector.markChannelRead(channel.index);
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.channels_markedRead),
      action: SnackBarAction(
        label: context.l10n.common_undo,
        // Messages that arrived since stay unread.
        onPressed: () => connector.setChannelUnreadCount(
          channel.index,
          connector.getUnreadCountForChannel(channel) + unread,
        ),
      ),
    );
  }

  Future<void> _markAllChannelsRead(MeshCoreConnector connector) async {
    final l10n = context.l10n;
    final confirmed = await showConfirmClearDialog(
      context,
      title: l10n.channels_markAllRead,
      message: l10n.channels_markAllReadConfirm,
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
    for (final channel in connector.channels) {
      connector.markChannelRead(channel.index);
    }
  }

  void _handleQuickSwitch(int index, BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (index == 1) return;
    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          buildQuickSwitchRoute(const ContactsScreen(hideBackButton: true)),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          buildQuickSwitchRoute(const MapScreen(hideBackButton: true)),
        );
        break;
    }
  }

  Widget _buildFilterButton(UiViewStateService viewState) {
    return SortFilterMenu<ChannelSortOption>(
      tooltip: context.l10n.listFilter_tooltip,
      sections: [
        SortFilterMenuSection<ChannelSortOption>(
          title: context.l10n.channels_sortBy,
          options: [
            SortFilterMenuOption<ChannelSortOption>(
              value: ChannelSortOption.manual,
              label: context.l10n.channels_sortManual,
              checked: viewState.channelsSortOption == ChannelSortOption.manual,
            ),
            SortFilterMenuOption<ChannelSortOption>(
              value: ChannelSortOption.name,
              label: context.l10n.channels_sortAZ,
              checked: viewState.channelsSortOption == ChannelSortOption.name,
            ),
            SortFilterMenuOption<ChannelSortOption>(
              value: ChannelSortOption.latestMessages,
              label: context.l10n.channels_sortLatestMessages,
              checked:
                  viewState.channelsSortOption ==
                  ChannelSortOption.latestMessages,
            ),
            SortFilterMenuOption<ChannelSortOption>(
              value: ChannelSortOption.unread,
              label: context.l10n.channels_sortUnread,
              checked: viewState.channelsSortOption == ChannelSortOption.unread,
            ),
          ],
        ),
      ],
      onSelected: (sortOption) {
        viewState.setChannelsSortOption(sortOption);
      },
    );
  }

  List<Channel> _filterAndSortChannels(
    List<Channel> channels,
    MeshCoreConnector connector,
    UiViewStateService viewState,
  ) {
    final query = viewState.channelsSearchText;
    final indexed = [
      for (var i = 0; i < channels.length; i++)
        (index: i, channel: channels[i]),
    ];
    var filtered = indexed.where((entry) {
      if (query.isEmpty) return true;
      return fuzzyMatch(
            _normalizeChannelName(entry.channel),
            query,
            typos: true,
            loosest: FuzzyRank.typo,
          ) !=
          null;
    }).toList();

    int compareByName(
      ({int index, Channel channel}) a,
      ({int index, Channel channel}) b,
    ) {
      final nameA = _normalizeChannelName(a.channel);
      final nameB = _normalizeChannelName(b.channel);
      return nameA.toLowerCase().compareTo(nameB.toLowerCase());
    }

    // Looked up once per channel: the lookup can scan back through filtered
    // messages, and the comparator runs O(n log n) times. A binary image
    // counts as the channel's latest message too.
    final epoch = DateTime(1970);
    DateTime latestFor(Channel channel) {
      final text =
          connector.latestVisibleChannelMessage(channel)?.receivedAt ?? epoch;
      final image = _latestImage(connector, channel)?.receivedAt ?? epoch;
      return image.isAfter(text) ? image : text;
    }

    final latest =
        viewState.channelsSortOption == ChannelSortOption.latestMessages
        ? <Channel, DateTime>{
            for (final entry in filtered)
              entry.channel: latestFor(entry.channel),
          }
        : const <Channel, DateTime>{};

    int tie(
      ({int index, Channel channel}) a,
      ({int index, Channel channel}) b,
    ) {
      switch (viewState.channelsSortOption) {
        case ChannelSortOption.manual:
          return a.index.compareTo(b.index);
        case ChannelSortOption.latestMessages:
          // Filtered messages don't bump a channel, matching the preview.
          // Ordered by local arrival time: sender clocks can be far off.
          final timeCompare = latest[b.channel]!.compareTo(latest[a.channel]!);
          if (timeCompare != 0) return timeCompare;
          return compareByName(a, b);
        case ChannelSortOption.unread:
          final unreadCompare = connector
              .getUnreadCountForChannel(b.channel)
              .compareTo(connector.getUnreadCountForChannel(a.channel));
          if (unreadCompare != 0) return unreadCompare;
          return compareByName(a, b);
        case ChannelSortOption.name:
          return compareByName(a, b);
      }
    }

    if (query.isEmpty) {
      if (viewState.channelsSortOption != ChannelSortOption.manual) {
        filtered.sort(tie);
      }
    } else {
      filtered.sort((a, b) {
        final byRank = compareFuzzyMatches(
          fuzzyMatch(
            _normalizeChannelName(a.channel),
            query,
            typos: true,
            loosest: FuzzyRank.typo,
          ),
          fuzzyMatch(
            _normalizeChannelName(b.channel),
            query,
            typos: true,
            loosest: FuzzyRank.typo,
          ),
        );
        if (byRank != 0) return byRank;
        return tie(a, b);
      });
    }

    return [for (final entry in filtered) entry.channel];
  }

  String _normalizeChannelName(Channel channel) {
    if (channel.name.isEmpty) {
      // Same label the tile shows, so search and A-Z sort match it.
      return context.l10n.channels_channelIndex(channel.index);
    }
    final trimmed = channel.name.trim();
    if (trimmed.startsWith('#') && trimmed.length > 1) {
      return trimmed.substring(1);
    }
    return trimmed;
  }

  void _showAddChannelDialog(BuildContext context) {
    final connector = context.read<MeshCoreConnector>();
    if (_resolveFreeChannelSlot(context, connector) == null) return;
    final hasPublicChannel = connector.channels.any((c) => c.isPublicChannel);
    int? selectedOption;
    bool addPublicChannel = true;
    bool isRegularHashtag = true;
    Community? selectedCommunity;

    _communityStore.setPublicKeyHex = connector.storageKeyHex;

    showMeshSheet(
      context,
      // The controllers live in a State so they are disposed with the sheet,
      // after its exit animation, rather than leaked.
      builder: (sheetContext) => _SheetTextControllers(
        initialTexts: const ['', '', ''],
        builder: (controllers) {
          final nameController = controllers[0];
          final pskController = controllers[1];
          final hashtagController = controllers[2];
          return StatefulBuilder(
            builder: (sheetContext, setSheetState) {
              Widget buildOptionCard({
                required int optionIndex,
                required IconData icon,
                required String title,
                required String subtitle,
                bool enabled = true,
              }) {
                final isSelected = selectedOption == optionIndex;
                final cardScheme = Theme.of(sheetContext).colorScheme;
                return MeshCard(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  borderColor: isSelected && enabled
                      ? cardScheme.primary.withValues(alpha: 0.5)
                      : null,
                  color: isSelected && enabled
                      ? cardScheme.primary.withValues(alpha: 0.16)
                      : null,
                  onTap: enabled
                      ? () {
                          setSheetState(() {
                            selectedOption = optionIndex;
                            nameController.clear();
                            pskController.clear();
                            hashtagController.clear();
                          });
                        }
                      : null,
                  child: Row(
                    children: [
                      AvatarCircle(
                        name: title,
                        size: 38,
                        color: enabled
                            ? (isSelected
                                  ? cardScheme.primary
                                  : cardScheme.onSurfaceVariant)
                            : cardScheme.outline,
                        icon: icon,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: Theme.of(sheetContext).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: enabled ? null : cardScheme.outline,
                                  ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              subtitle,
                              style: Theme.of(sheetContext).textTheme.bodySmall
                                  ?.copyWith(
                                    color: enabled
                                        ? cardScheme.onSurfaceVariant
                                        : cardScheme.outline,
                                  ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      if (enabled)
                        Icon(
                          Icons.chevron_right,
                          color: isSelected
                              ? cardScheme.primary
                              : cardScheme.onSurfaceVariant,
                          size: 20,
                        ),
                    ],
                  ),
                );
              }

              Widget? buildExpandedContent() {
                switch (selectedOption) {
                  case 0: // Create Private Channel
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: TextField(
                            controller: nameController,
                            decoration: InputDecoration(
                              labelText: sheetContext.l10n.channels_channelName,
                              border: const OutlineInputBorder(),
                            ),
                            inputFormatters: const [
                              Utf8LengthLimitingTextInputFormatter(
                                maxRadioNameBytes,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: [
                              Expanded(
                                child: FilledButton(
                                  onPressed: () async {
                                    if (!ensureRadioConnected(context)) return;
                                    final name = nameController.text.trim();
                                    if (name.isEmpty) {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          sheetContext
                                              .l10n
                                              .channels_enterChannelName,
                                        ),
                                      );
                                      return;
                                    }
                                    final nextIndex = _resolveFreeChannelSlot(
                                      context,
                                      connector,
                                    );
                                    if (nextIndex == null) return;
                                    final psk = randomBytes(16);
                                    Navigator.pop(sheetContext);
                                    await connector.setChannel(
                                      nextIndex,
                                      name,
                                      psk,
                                    );
                                    if (context.mounted) {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          context.l10n.channels_channelAdded(
                                            name,
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  child: Text(sheetContext.l10n.common_create),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    );

                  case 1: // Join Private Channel
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: TextField(
                            controller: nameController,
                            decoration: InputDecoration(
                              labelText: sheetContext.l10n.channels_channelName,
                              border: const OutlineInputBorder(),
                            ),
                            inputFormatters: const [
                              Utf8LengthLimitingTextInputFormatter(
                                maxRadioNameBytes,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: TextField(
                            controller: pskController,
                            decoration: InputDecoration(
                              labelText: sheetContext.l10n.channels_pskHex,
                              border: const OutlineInputBorder(),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: [
                              Expanded(
                                child: FilledButton(
                                  onPressed: () {
                                    if (!ensureRadioConnected(context)) return;
                                    final name = nameController.text.trim();
                                    final pskHex = pskController.text.trim();
                                    if (name.isEmpty) {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          sheetContext
                                              .l10n
                                              .channels_enterChannelName,
                                        ),
                                      );
                                      return;
                                    }
                                    Uint8List psk;
                                    try {
                                      psk = Channel.parsePskHex(pskHex);
                                    } on FormatException {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          sheetContext
                                              .l10n
                                              .channels_pskMustBe32Hex,
                                        ),
                                      );
                                      return;
                                    }
                                    final nextIndex = _resolveFreeChannelSlot(
                                      context,
                                      connector,
                                    );
                                    if (nextIndex == null) return;
                                    Navigator.pop(sheetContext);
                                    connector.setChannel(nextIndex, name, psk);
                                    if (context.mounted) {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          context.l10n.channels_channelAdded(
                                            name,
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  child: Text(sheetContext.l10n.common_add),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    );

                  case 2: // Join Public Channel
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              onPressed: () {
                                if (!ensureRadioConnected(context)) return;
                                final nextIndex = _resolveFreeChannelSlot(
                                  context,
                                  connector,
                                );
                                if (nextIndex == null) return;
                                final psk = Channel.parsePskHex(
                                  Channel.publicChannelPsk,
                                );
                                Navigator.pop(sheetContext);
                                connector.setChannel(
                                  nextIndex,
                                  context.l10n.channels_public,
                                  psk,
                                );
                                if (context.mounted) {
                                  showDismissibleSnackBar(
                                    context,
                                    content: Text(
                                      context.l10n.channels_publicChannelAdded,
                                    ),
                                  );
                                }
                              },
                              child: Text(sheetContext.l10n.common_add),
                            ),
                          ),
                        ],
                      ),
                    );

                  case 3: // Join Hashtag Channel
                    return Column(
                      children: [
                        // Only show type selection if user has communities
                        if (_communities.isNotEmpty) ...[
                          RadioGroup<bool>(
                            groupValue: isRegularHashtag,
                            onChanged: (v) => setSheetState(() {
                              if (v == null) return;
                              isRegularHashtag = v;
                              if (isRegularHashtag) {
                                selectedCommunity = null;
                              } else if (selectedCommunity == null &&
                                  _communities.isNotEmpty) {
                                selectedCommunity = _communities.first;
                              }
                            }),
                            child: Column(
                              children: [
                                RadioListTile<bool>(
                                  value: true,
                                  title: Text(
                                    sheetContext.l10n.community_regularHashtag,
                                  ),
                                  subtitle: Text(
                                    sheetContext
                                        .l10n
                                        .community_regularHashtagDesc,
                                  ),
                                  dense: true,
                                ),
                                RadioListTile<bool>(
                                  value: false,
                                  title: Text(
                                    sheetContext
                                        .l10n
                                        .community_communityHashtag,
                                  ),
                                  subtitle: Text(
                                    sheetContext
                                        .l10n
                                        .community_communityHashtagDesc,
                                  ),
                                  dense: true,
                                ),
                              ],
                            ),
                          ),
                        ],
                        // Community dropdown (only if community hashtag selected)
                        if (!isRegularHashtag && _communities.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            child: DropdownButtonFormField<Community>(
                              isExpanded: true,
                              initialValue: selectedCommunity,
                              items: _communities
                                  .map(
                                    (c) => DropdownMenuItem(
                                      value: c,
                                      child: Text(
                                        c.name,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (c) =>
                                  setSheetState(() => selectedCommunity = c),
                              decoration: InputDecoration(
                                labelText:
                                    sheetContext.l10n.community_selectCommunity,
                                border: const OutlineInputBorder(),
                                prefixIcon: const Icon(Icons.groups),
                              ),
                            ),
                          ),
                        // Hashtag name input
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: TextField(
                            controller: hashtagController,
                            decoration: InputDecoration(
                              labelText:
                                  sheetContext.l10n.channels_enterHashtag,
                              hintText: sheetContext.l10n.channels_hashtagHint,
                              border: const OutlineInputBorder(),
                              prefixIcon: const Icon(Icons.tag),
                            ),
                            inputFormatters: [
                              Utf8LengthLimitingTextInputFormatter(
                                maxRadioNameBytes,
                                encoder: (text) {
                                  final tag = text.trim().startsWith('#')
                                      ? text.trim().substring(1)
                                      : text.trim();
                                  if (!isRegularHashtag &&
                                      selectedCommunity != null) {
                                    return '${selectedCommunity!.name} #$tag';
                                  }
                                  return '#$tag';
                                },
                              ),
                            ],
                          ),
                        ),
                        // Privacy hint for community hashtags
                        if (!isRegularHashtag)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              sheetContext.l10n.community_hashtagPrivacyHint,
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(
                                  sheetContext,
                                ).colorScheme.onSurfaceVariant,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: FilledButton(
                                  onPressed: () async {
                                    if (!ensureRadioConnected(context)) return;
                                    var hashtag = hashtagController.text.trim();
                                    if (hashtag.isEmpty) {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          sheetContext
                                              .l10n
                                              .channels_enterChannelName,
                                        ),
                                      );
                                      return;
                                    }

                                    // Normalize hashtag name (remove leading # if present)
                                    if (hashtag.startsWith('#')) {
                                      hashtag = hashtag.substring(1);
                                    }
                                    if (!isRegularHashtag &&
                                        selectedCommunity != null &&
                                        utf8ByteLength(
                                              '${selectedCommunity!.name} #$hashtag',
                                            ) >
                                            maxRadioNameBytes) {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          sheetContext.l10n
                                              .channels_nameTooLong(
                                                maxRadioNameBytes,
                                              ),
                                        ),
                                      );
                                      return;
                                    }
                                    final nextIndex = _resolveFreeChannelSlot(
                                      context,
                                      connector,
                                    );
                                    if (nextIndex == null) return;
                                    if (!isRegularHashtag &&
                                        selectedCommunity == null) {
                                      showDismissibleSnackBar(
                                        sheetContext,
                                        content: Text(
                                          sheetContext
                                              .l10n
                                              .community_selectCommunity,
                                        ),
                                      );
                                      return;
                                    }
                                    final spec = HashtagChannelSpec.fromTag(
                                      hashtag,
                                      community: isRegularHashtag
                                          ? null
                                          : selectedCommunity,
                                    );
                                    if (spec == null) {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          sheetContext
                                              .l10n
                                              .channels_enterChannelName,
                                        ),
                                      );
                                      return;
                                    }
                                    if (!isRegularHashtag) {
                                      // Track in community's hashtag list
                                      await _communityStore.addHashtagChannel(
                                        selectedCommunity!.id,
                                        spec.tag,
                                      );
                                      _loadCommunities();
                                    }
                                    final channelName = spec.name;
                                    final psk = spec.psk;

                                    if (sheetContext.mounted) {
                                      Navigator.pop(sheetContext);
                                    }
                                    connector.setChannel(
                                      nextIndex,
                                      channelName,
                                      psk,
                                    );
                                    if (context.mounted) {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          context.l10n.channels_channelAdded(
                                            channelName,
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  child: Text(sheetContext.l10n.common_add),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );

                  case 4: // Scan Community QR
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () async {
                                Navigator.pop(sheetContext);
                                if (context.mounted) {
                                  final result =
                                      await Navigator.push<Community>(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const CommunityQrScannerScreen(),
                                        ),
                                      );
                                  // The scanner saves the community; reload so the
                                  // list, badges and hashtag options include it.
                                  if (result != null && mounted) {
                                    _loadCommunities();
                                  }
                                }
                              },
                              icon: const Icon(Icons.qr_code_scanner),
                              label: Text(
                                sheetContext.l10n.channels_scanQrCode,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );

                  case 5: // Create Community
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: TextField(
                            controller: nameController,
                            decoration: InputDecoration(
                              labelText: sheetContext.l10n.community_name,
                              hintText: sheetContext.l10n.community_enterName,
                              border: const OutlineInputBorder(),
                              prefixIcon: const Icon(Icons.groups),
                            ),
                            inputFormatters: [
                              Utf8LengthLimitingTextInputFormatter(
                                maxRadioNameBytes,
                                encoder: (text) =>
                                    '$text ${sheetContext.l10n.channels_public}',
                              ),
                            ],
                          ),
                        ),
                        CheckboxListTile(
                          value: addPublicChannel,
                          onChanged: (value) {
                            setSheetState(() {
                              addPublicChannel = value ?? true;
                            });
                          },
                          title: Text(
                            sheetContext.l10n.community_addPublicChannel,
                          ),
                          subtitle: Text(
                            sheetContext.l10n.community_addPublicChannelHint,
                          ),
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: [
                              Expanded(
                                child: FilledButton(
                                  onPressed: () async {
                                    if (!ensureRadioConnected(context)) return;
                                    final name = nameController.text.trim();
                                    final publicLabel =
                                        context.l10n.channels_public;
                                    if (name.isEmpty) {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          sheetContext.l10n.community_enterName,
                                        ),
                                      );
                                      return;
                                    }

                                    final nextIndex = addPublicChannel
                                        ? _resolveFreeChannelSlot(
                                            context,
                                            connector,
                                          )
                                        : null;
                                    if (addPublicChannel && nextIndex == null) {
                                      return;
                                    }

                                    // Create community with random secret
                                    final community = Community.create(
                                      id: const Uuid().v4(),
                                      name: name,
                                    );

                                    // Save to store
                                    await _communityStore.addCommunity(
                                      community,
                                    );

                                    // Optionally add the community public channel to the device
                                    if (nextIndex != null) {
                                      final psk = community
                                          .deriveCommunityPublicPsk();
                                      final channelName = fitRadioName(
                                        community.name,
                                        publicLabel,
                                      );
                                      connector.setChannel(
                                        nextIndex,
                                        channelName,
                                        psk,
                                      );
                                    }

                                    if (sheetContext.mounted) {
                                      Navigator.pop(sheetContext);
                                    }

                                    // Refresh communities list
                                    _loadCommunities();

                                    if (context.mounted) {
                                      showDismissibleSnackBar(
                                        context,
                                        content: Text(
                                          context.l10n.community_created(name),
                                        ),
                                      );

                                      // Show QR code dialog
                                      await QrCodeShareDialog.show(
                                        context: context,
                                        data: community.toQrJson(),
                                        title: context.l10n.community_qrTitle,
                                        instructions: context.l10n
                                            .community_qrInstructions(name),
                                        embeddedImage: Image.asset(
                                          'assets/images/mesh-icon.png',
                                          width: 40,
                                          height: 40,
                                        ),
                                      );
                                    }
                                  },
                                  child: Text(sheetContext.l10n.common_create),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    );

                  default:
                    return null;
                }
              }

              return DraggableScrollableSheet(
                expand: false,
                initialChildSize: 0.7,
                minChildSize: 0.4,
                maxChildSize: 0.95,
                builder: (_, scrollController) => Column(
                  children: [
                    BottomSheetHeader(
                      title: sheetContext.l10n.channels_addChannel,
                    ),
                    Expanded(
                      child: ListView(
                        controller: scrollController,
                        padding: const EdgeInsets.only(bottom: 24),
                        children: [
                          SectionHeader(
                            sheetContext.l10n.channels_addSectionJoin,
                          ),
                          if (!hasPublicChannel) ...[
                            buildOptionCard(
                              optionIndex: 2,
                              icon: Icons.public,
                              title:
                                  sheetContext.l10n.channels_joinPublicChannel,
                              subtitle: sheetContext
                                  .l10n
                                  .channels_joinPublicChannelDesc,
                            ),
                            if (selectedOption == 2) buildExpandedContent()!,
                          ],
                          buildOptionCard(
                            optionIndex: 3,
                            icon: Icons.tag,
                            title:
                                sheetContext.l10n.channels_joinHashtagChannel,
                            subtitle: sheetContext
                                .l10n
                                .channels_joinHashtagChannelDesc,
                          ),
                          if (selectedOption == 3) buildExpandedContent()!,
                          buildOptionCard(
                            optionIndex: 1,
                            icon: Icons.lock,
                            title:
                                sheetContext.l10n.channels_joinPrivateChannel,
                            subtitle: sheetContext
                                .l10n
                                .channels_joinPrivateChannelDesc,
                          ),
                          if (selectedOption == 1) buildExpandedContent()!,
                          buildOptionCard(
                            optionIndex: 4,
                            icon: Icons.qr_code_scanner,
                            title: sheetContext.l10n.channels_scanQrCode,
                            subtitle: sheetContext.l10n.channels_scanQrCodeDesc,
                          ),
                          if (selectedOption == 4) buildExpandedContent()!,
                          SectionHeader(
                            sheetContext.l10n.channels_addSectionCreate,
                          ),
                          buildOptionCard(
                            optionIndex: 0,
                            icon: Icons.add,
                            title:
                                sheetContext.l10n.channels_createPrivateChannel,
                            subtitle: sheetContext
                                .l10n
                                .channels_createPrivateChannelDesc,
                          ),
                          if (selectedOption == 0) buildExpandedContent()!,
                          buildOptionCard(
                            optionIndex: 5,
                            icon: Icons.groups,
                            title: sheetContext.l10n.community_create,
                            subtitle: sheetContext.l10n.community_createDesc,
                          ),
                          if (selectedOption == 5) buildExpandedContent()!,
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  int? _resolveFreeChannelSlot(
    BuildContext context,
    MeshCoreConnector connector,
  ) {
    return resolveFreeChannelSlot(context, connector);
  }

  void _addPublicChannel(BuildContext context, MeshCoreConnector connector) {
    if (!ensureRadioConnected(context)) return;
    final index = _resolveFreeChannelSlot(context, connector);
    if (index == null) return;
    final psk = Channel.parsePskHex(Channel.publicChannelPsk);
    connector.setChannel(index, context.l10n.channels_public, psk);
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.channels_publicChannelAdded),
    );
  }

  void _showManageCommunitiesDialog(BuildContext context) {
    showMeshSheet(
      context,
      builder: (sheetContext) => DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        expand: false,
        builder: (_, scrollController) => Column(
          children: [
            BottomSheetHeader(
              title: sheetContext.l10n.community_manageCommunities,
            ),
            const Divider(height: 1),
            Expanded(
              child: _communities.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.groups_outlined,
                            size: 64,
                            color: Theme.of(sheetContext)
                                .colorScheme
                                .onSurfaceVariant
                                .withValues(alpha: 0.6),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            sheetContext.l10n.community_noCommunities,
                            style: TextStyle(
                              fontSize: 16,
                              color: Theme.of(
                                sheetContext,
                              ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            sheetContext.l10n.community_scanOrCreate,
                            style: TextStyle(
                              fontSize: 14,
                              color: Theme.of(sheetContext)
                                  .colorScheme
                                  .onSurfaceVariant
                                  .withValues(alpha: 0.8),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      controller: scrollController,
                      itemCount: _communities.length,
                      itemBuilder: (context, index) {
                        final community = _communities[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: MeshPalette.magentaBg,
                            child: const Icon(
                              Icons.groups,
                              color: MeshPalette.magenta,
                            ),
                          ),
                          title: Text(community.name),
                          subtitle: Text(
                            context.l10n.channels_communityShortId(
                              community.shortCommunityId,
                            ),
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                          trailing: PopupMenuButton<String>(
                            onSelected: (value) {
                              Navigator.pop(sheetContext);
                              // Use the screen's context: the sheet item's
                              // context is deactivated once the sheet pops.
                              if (value == 'share') {
                                _showCommunityQrDialog(this.context, community);
                              } else if (value == 'leave') {
                                _confirmLeaveCommunity(this.context, community);
                              }
                            },
                            itemBuilder: (context) {
                              final readOnly = isRadioReadOnly(
                                context.read<MeshCoreConnector>(),
                              );
                              return [
                                PopupMenuItem(
                                  value: 'share',
                                  child: MeshMenuItemRow(
                                    icon: Icons.qr_code,
                                    label: context.l10n.community_showQr,
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'leave',
                                  enabled: !readOnly,
                                  child: MeshMenuItemRow(
                                    icon: Icons.exit_to_app,
                                    label: context.l10n.community_delete,
                                    color: readOnly
                                        ? null
                                        : Theme.of(context).colorScheme.error,
                                  ),
                                ),
                              ];
                            },
                          ),
                          onTap: () {
                            Navigator.pop(sheetContext);
                            _showCommunityQrDialog(context, community);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCommunityQrDialog(BuildContext context, Community community) {
    QrCodeShareDialog.show(
      context: context,
      data: community.toQrJson(),
      title: context.l10n.community_qrTitle,
      instructions: context.l10n.community_qrInstructions(community.name),
      embeddedImage: Image.asset(
        'assets/images/mesh-icon.png',
        width: 40,
        height: 40,
      ),
    );
  }

  void _confirmLeaveCommunity(BuildContext context, Community community) {
    final connector = context.read<MeshCoreConnector>();

    // Find all channels that belong to this community
    List<Channel> communityChannels = [];
    final publicPskHex = Channel.formatPskHex(
      community.deriveCommunityPublicPsk(),
    );

    for (final channel in connector.channels) {
      // Check if it's the public channel
      if (channel.pskHex == publicPskHex) {
        communityChannels.add(channel);
        continue;
      }
      // Check if it's a hashtag channel
      for (final hashtag in community.hashtagChannels) {
        final hashtagPskHex = Channel.formatPskHex(
          community.deriveCommunityHashtagPsk(hashtag),
        );
        if (channel.pskHex == hashtagPskHex) {
          communityChannels.add(channel);
          break;
        }
      }
    }

    final channelCount = communityChannels.length;
    _communityStore.setPublicKeyHex = connector.storageKeyHex;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.community_delete),
        content: Text(
          channelCount > 0
              ? '${dialogContext.l10n.community_deleteConfirm(community.name)}\n\n${dialogContext.l10n.community_deleteChannelsWarning(channelCount)}'
              : dialogContext.l10n.community_deleteConfirm(community.name),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(dialogContext.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              if (!ensureRadioConnected(context)) return;

              // Delete all community channels from the device
              for (final channel in communityChannels) {
                await connector.deleteChannel(channel.index);
              }

              // Remove community from store
              await _communityStore.removeCommunity(community.id);
              _loadCommunities();

              if (context.mounted) {
                showDismissibleSnackBar(
                  context,
                  content: Text(context.l10n.community_deleted(community.name)),
                );
              }
            },
            child: Text(
              dialogContext.l10n.community_delete,
              style: TextStyle(
                color: Theme.of(dialogContext).colorScheme.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Edits a channel's name, PSK and per-channel options. [onSaved] runs with
/// the saved channel once the radio accepted the change.
void showEditChannelSheet(
  BuildContext context,
  MeshCoreConnector connector,
  Channel channel, {
  void Function(Channel saved)? onSaved,
}) {
  final appSettingsService = Provider.of<AppSettingsService>(
    context,
    listen: false,
  );
  final initialUrlImagesEnabled = connector.isChannelUrlImagesEnabled(
    channel.index,
  );
  bool urlImagesEnabled = initialUrlImagesEnabled;
  final loadLinkImages = appSettingsService.settings.loadLinkImages;

  showMeshSheet(
    context,
    builder: (sheetContext) => _SheetTextControllers(
      initialTexts: [channel.name, channel.pskHex],
      builder: (controllers) {
        final nameController = controllers[0];
        final pskController = controllers[1];
        return StatefulBuilder(
          builder: (sheetContext, setSheetState) => DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.65,
            minChildSize: 0.4,
            maxChildSize: 0.95,
            builder: (_, scrollController) => Column(
              children: [
                BottomSheetHeader(
                  title: sheetContext.l10n.channels_editChannelTitle(
                    channel.index,
                  ),
                ),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      const SizedBox(height: 8),
                      TextField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: sheetContext.l10n.channels_channelName,
                          border: const OutlineInputBorder(),
                        ),
                        inputFormatters: const [
                          Utf8LengthLimitingTextInputFormatter(
                            maxRadioNameBytes,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: pskController,
                        decoration: InputDecoration(
                          labelText: sheetContext.l10n.channels_pskHex,
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.casino),
                            tooltip:
                                sheetContext.l10n.channels_generateRandomPsk,
                            onPressed: () {
                              final bytes = randomBytes(16);
                              pskController.text = Channel.formatPskHex(bytes);
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(sheetContext.l10n.urlImage_enable),
                        subtitle: loadLinkImages
                            ? null
                            : Text(
                                sheetContext
                                    .l10n
                                    .urlImage_disabledInAppSettings,
                              ),
                        value: urlImagesEnabled,
                        onChanged: loadLinkImages
                            ? (value) =>
                                  setSheetState(() => urlImagesEnabled = value)
                            : null,
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(sheetContext),
                          child: Text(sheetContext.l10n.common_cancel),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: () async {
                            if (!ensureRadioConnected(context)) return;
                            final name = nameController.text.trim();
                            final pskHex = pskController.text.trim();
                            if (name.isEmpty) {
                              showDismissibleSnackBar(
                                sheetContext,
                                content: Text(
                                  sheetContext.l10n.channels_enterChannelName,
                                ),
                              );
                              return;
                            }

                            Uint8List psk;
                            try {
                              psk = Channel.parsePskHex(pskHex);
                            } on FormatException {
                              showDismissibleSnackBar(
                                sheetContext,
                                content: Text(
                                  sheetContext.l10n.channels_pskMustBe32Hex,
                                ),
                              );
                              return;
                            }

                            Navigator.pop(sheetContext);
                            // A new PSK gives the channel a new storage ID;
                            // its compression settings move with it.
                            final previousId = connector.channelIdForSlot(
                              channel.index,
                            );
                            final compression = connector
                                .channelCompressionMode(channel.index);
                            final cyr2LatProfileId = connector
                                .getChannelCyr2LatProfileId(channel.index);
                            try {
                              await connector.setChannel(
                                channel.index,
                                name,
                                psk,
                              );
                              if (connector.channelIdForSlot(channel.index) !=
                                  previousId) {
                                await connector.setChannelCompressionMode(
                                  channel.index,
                                  compression,
                                );
                                await connector.setChannelCyr2LatProfileId(
                                  channel.index,
                                  cyr2LatProfileId,
                                );
                              }
                              if (urlImagesEnabled != initialUrlImagesEnabled) {
                                await connector.setChannelUrlImagesEnabled(
                                  channel.index,
                                  urlImagesEnabled,
                                );
                              }
                              if (!context.mounted) return;
                              showDismissibleSnackBar(
                                context,
                                content: Text(
                                  context.l10n.channels_channelUpdated(name),
                                ),
                              );
                              onSaved?.call(
                                Channel(
                                  index: channel.index,
                                  name: name,
                                  psk: psk,
                                ),
                              );
                            } catch (e, st) {
                              debugPrint(st.toString());
                              if (!context.mounted) return;
                              showDismissibleSnackBar(
                                context,
                                content: Text(
                                  context.l10n.channels_channelUpdateFailed(
                                    '$e',
                                  ),
                                ),
                              );
                            }
                          },
                          child: Text(sheetContext.l10n.common_save),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

/// Asks before deleting a channel. [onDeleted] runs once the radio deleted it.
void confirmDeleteChannel(
  BuildContext context,
  MeshCoreConnector connector,
  Channel channel, {
  VoidCallback? onDeleted,
}) {
  final channelLabel = channel.name.isEmpty
      ? context.l10n.channels_channelIndex(channel.index)
      : channel.name;
  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(dialogContext.l10n.channels_deleteChannel),
      content: Text(
        dialogContext.l10n.channels_deleteChannelConfirm(channelLabel),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(dialogContext.l10n.common_cancel),
        ),
        TextButton(
          onPressed: () async {
            Navigator.pop(dialogContext);
            if (!ensureRadioConnected(context)) return;
            try {
              await connector.deleteChannel(channel.index);

              if (!context.mounted) return;

              showDismissibleSnackBar(
                context,
                content: Text(
                  context.l10n.channels_channelDeleted(channelLabel),
                ),
              );
              onDeleted?.call();
            } catch (e, st) {
              if (!context.mounted) return;

              showDismissibleSnackBar(
                context,
                content: Text(
                  context.l10n.channels_channelDeleteFailed(channelLabel),
                ),
              );

              // Preserve existing logging (if it was there)
              debugPrint('Failed to delete channel: $e\n$st');
            }
          },
          child: Text(
            dialogContext.l10n.common_delete,
            style: TextStyle(color: Theme.of(dialogContext).colorScheme.error),
          ),
        ),
      ],
    ),
  );
}

/// Owns a sheet's [TextEditingController]s so they are disposed together with
/// the sheet's widgets (after its exit animation) instead of being leaked.
class _SheetTextControllers extends StatefulWidget {
  final List<String> initialTexts;
  final Widget Function(List<TextEditingController> controllers) builder;

  const _SheetTextControllers({
    required this.initialTexts,
    required this.builder,
  });

  @override
  State<_SheetTextControllers> createState() => _SheetTextControllersState();
}

class _SheetTextControllersState extends State<_SheetTextControllers> {
  late final List<TextEditingController> _controllers = [
    for (final text in widget.initialTexts) TextEditingController(text: text),
  ];

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_controllers);
}
