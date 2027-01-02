import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meshcore_open/screens/manual_path_trace_screen.dart';
import 'package:meshcore_open/services/notification_service.dart';
import 'package:meshcore_open/utils/app_logger.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:meshcore_open/widgets/app_bar.dart';
import 'package:provider/provider.dart';

import '../chats/conversation_avatar.dart';
import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../connector/meshcore_protocol.dart';
import '../models/contact.dart';
import '../l10n/contact_localization.dart';
import '../models/contact_group.dart';
import '../services/ui_view_state_service.dart';
import '../theme/mesh_theme.dart';
import '../utils/contact_search.dart';
import '../storage/contact_group_store.dart';
import '../widgets/connect_sheet.dart';
import '../utils/radio_guard.dart';
import '../utils/main_navigation.dart';
import '../widgets/contact_actions.dart';
import '../widgets/contact_group_editor_dialog.dart';
import '../widgets/contact_visuals.dart';
import '../widgets/list_filter_widget.dart';
import '../widgets/empty_state.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/my_code.dart';
import '../widgets/notification_hint_card.dart';
import '../widgets/quick_switch_bar.dart';
import '../widgets/right_click_menu_area.dart';
import '../widgets/sync_progress_overlay.dart';
import '../widgets/unread_badge.dart';
import '../helpers/snack_bar_builder.dart';
import 'add_contact_screen.dart';
import 'bookmarks_screen.dart';
import 'discovery_screen.dart';
import '../review_mode/review_mode_banner.dart';

class ContactsScreen extends StatefulWidget {
  final bool hideBackButton;

  const ContactsScreen({super.key, this.hideBackButton = false});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ContactGroupStore _groupStore = ContactGroupStore();
  MeshCoreConnector? _scopeSyncConnector;
  List<ContactGroup> _groups = [];
  String _loadedGroupScopeKeyHex = '';
  Timer? _searchDebounce;

  final DerivedListCache<Contact> _filteredCache = DerivedListCache<Contact>();
  final Map<String, _ContactTileEntrance> _rowCache = {};
  MeshCoreConnector? _rowCacheConnector;

  @override
  void initState() {
    super.initState();
    _searchController.text = context
        .read<UiViewStateService>()
        .contactsSearchText;
    _loadGroups();
    _clearAdvertNotifications();
  }

  void _clearAdvertNotifications() {
    final connector = context.read<MeshCoreConnector>();
    final contactIds = connector.contacts.map((c) => c.publicKeyHex).toList();
    NotificationService().clearAdvertNotifications(contactIds);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final connector = context.read<MeshCoreConnector>();
    if (!identical(_scopeSyncConnector, connector)) {
      _scopeSyncConnector?.removeListener(_handleConnectorScopeChange);
      _scopeSyncConnector = connector;
      _scopeSyncConnector?.addListener(_handleConnectorScopeChange);
    }
    _handleConnectorScopeChange();
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    _scopeSyncConnector?.removeListener(_handleConnectorScopeChange);
    super.dispose();
  }

  Future<void> _sendSelfAdvert(
    MeshCoreConnector connector, {
    required bool flood,
  }) async {
    var sent = false;
    try {
      if (connector.isConnected) {
        await connector.sendSelfAdvert(flood: flood);
        sent = true;
      }
    } catch (e) {
      appLogger.error('Self advert failed: $e', tag: 'ContactsScreen');
    }
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(
        sent
            ? context.l10n.settings_advertisementSent
            : context.l10n.contacts_advertFailed,
      ),
    );
  }

  void _handleConnectorScopeChange() {
    final connector = _scopeSyncConnector;
    if (connector == null) return;
    _syncGroupScopeIfNeeded(connector);
  }

  Future<void> _loadGroups() async {
    final selfPublicKeyHex = context.read<MeshCoreConnector>().storageKeyHex;
    if (selfPublicKeyHex.isEmpty) {
      return;
    }
    _groupStore.setPublicKeyHex = selfPublicKeyHex;
    final groups = await _groupStore.loadGroups();
    if (!mounted) return;
    setState(() {
      _loadedGroupScopeKeyHex = selfPublicKeyHex;
      _groups = groups;
      _ensureValidSelectedGroup();
    });
  }

  Future<void> _saveGroups() async {
    final selfPublicKeyHex = context.read<MeshCoreConnector>().storageKeyHex;
    if (selfPublicKeyHex.isEmpty) {
      return;
    }
    _groupStore.setPublicKeyHex = selfPublicKeyHex;
    await _groupStore.saveGroups(_groups);
  }

  bool _hasGroupStoreScope(MeshCoreConnector connector) {
    return connector.storageKeyHex.isNotEmpty;
  }

  void _syncGroupScopeIfNeeded(MeshCoreConnector connector) {
    final selfPublicKeyHex = connector.storageKeyHex;
    if (selfPublicKeyHex.isEmpty ||
        selfPublicKeyHex == _loadedGroupScopeKeyHex) {
      return;
    }
    _loadGroups();
  }

  void _collapseContactsSearch(UiViewStateService viewState) {
    _searchDebounce?.cancel();
    _searchDebounce = null;
    _searchController.clear();
    viewState.setContactsSearchText('');
    viewState.setContactsSearchExpanded(false);
  }

  void _showGroupsUnavailableMessage(BuildContext context) {
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.common_loading),
    );
  }

  void _openAddContact() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddContactScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final connector = context.watch<MeshCoreConnector>();

    final readOnly = isRadioReadOnly(connector);
    final allowBack = !connector.isConnected;
    return PopScope(
      canPop: allowBack,
      child: Scaffold(
        appBar: AppBar(
          title: AppBarTitle(context.l10n.contacts_title),
          automaticallyImplyLeading: !widget.hideBackButton,
          bottom: const SyncProgressAppBarBottom(),
          actions: [
            PopupMenuButton(
              tooltip: context.l10n.contacts_moreOptions,
              // onTap handlers run after the menu route pops, so they must
              // capture the screen's context — not the itemBuilder's menu
              // context, which is deactivated by then.
              itemBuilder: (menuContext) => <PopupMenuEntry<dynamic>>[
                PopupMenuItem(
                  enabled: !readOnly,
                  onTap: _openAddContact,
                  child: MeshMenuItemRow(
                    icon: Icons.person_add,
                    label: menuContext.l10n.addContact_title,
                  ),
                ),
                PopupMenuItem(
                  enabled: canShowMyCode(connector),
                  onTap: () => openMyCode(context),
                  child: MeshMenuItemRow(
                    icon: Icons.qr_code_2,
                    label: menuContext.l10n.contacts_myCode,
                  ),
                ),
                PopupMenuItem(
                  child: MeshMenuItemRow(
                    icon: Icons.person_add_rounded,
                    label: menuContext.l10n.discoveredContacts_Title,
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DiscoveryScreen()),
                  ),
                ),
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
                const PopupMenuDivider(),
                PopupMenuItem(
                  enabled: !readOnly,
                  child: MeshMenuItemRow(
                    icon: Icons.connect_without_contact,
                    label: menuContext.l10n.contacts_zeroHopAdvert,
                  ),
                  onTap: () => _sendSelfAdvert(connector, flood: false),
                ),
                PopupMenuItem(
                  enabled: !readOnly,
                  child: MeshMenuItemRow(
                    icon: Icons.cell_tower,
                    label: menuContext.l10n.contacts_floodAdvert,
                  ),
                  onTap: () => _sendSelfAdvert(connector, flood: true),
                ),
                PopupMenuItem(
                  enabled: !readOnly,
                  child: MeshMenuItemRow(
                    icon: Icons.copy,
                    label: menuContext.l10n.contacts_copyAdvertToClipboard,
                  ),
                  onTap: () => copyContactAdvert(context, Uint8List(0)),
                ),
                PopupMenuItem(
                  enabled: !readOnly,
                  child: MeshMenuItemRow(
                    icon: Icons.radar,
                    label: menuContext.l10n.manualTrace_menuItem,
                  ),
                  onTap: () => ManualPathTraceScreen.open(context),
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
            Expanded(child: _buildContactsBody(context, connector)),
          ],
        ),
        floatingActionButton: readOnly
            ? null
            : FloatingActionButton(
                tooltip: context.l10n.addContact_title,
                onPressed: _openAddContact,
                child: const Icon(Icons.person_add),
              ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: QuickSwitchBar(
            selectedIndex: mainTabContacts,
            onDestinationSelected: (index) =>
                switchMainTab(context, index, from: mainTabContacts),
            chatsUnreadCount: connector.getTotalUnreadCount(),
          ),
        ),
      ),
    );
  }

  ContactGroup? _selectedGroupForName(String selectedGroupName) {
    if (selectedGroupName == contactsAllGroupsValue) return null;
    for (final group in _groups) {
      if (group.name == selectedGroupName) return group;
    }
    return null;
  }

  void _ensureValidSelectedGroup() {
    final viewState = context.read<UiViewStateService>();
    if (viewState.contactsSelectedGroupName == contactsAllGroupsValue) return;
    final exists = _groups.any(
      (group) => group.name == viewState.contactsSelectedGroupName,
    );
    if (!exists) {
      viewState.setContactsSelectedGroupName(contactsAllGroupsValue);
    }
  }

  /// Dropdown value that opens the group-management sheet instead of
  /// selecting a group. Contains a NUL so it can't collide with a name.
  static const String _manageGroupsValue = '\u0000manage_groups';

  void _showManageGroupsSheet(BuildContext context, List<Contact> contacts) {
    if (!_hasGroupStoreScope(context.read<MeshCoreConnector>())) {
      _showGroupsUnavailableMessage(context);
      return;
    }
    showMeshSheet<void>(
      context,
      builder: (sheetContext) {
        final l10n = sheetContext.l10n;
        final scheme = Theme.of(sheetContext).colorScheme;
        final groups = [
          ..._groups,
        ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
        void closeThen(VoidCallback action) {
          Navigator.pop(sheetContext);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            action();
          });
        }

        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.85,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              BottomSheetHeader(title: l10n.contacts_manageGroups),
              ListTile(
                minTileHeight: 56,
                leading: Icon(Icons.group_add, color: scheme.primary),
                title: Text(
                  l10n.contacts_newGroup,
                  style: const TextStyle(fontSize: 16),
                ),
                onTap: () =>
                    closeThen(() => _showGroupEditor(this.context, contacts)),
              ),
              if (groups.isNotEmpty) const Divider(height: 1),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: groups.length,
                  itemBuilder: (context, index) {
                    final group = groups[index];
                    return ListTile(
                      minTileHeight: 56,
                      leading: const Icon(Icons.group_outlined),
                      title: Text(
                        group.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 16),
                      ),
                      onTap: () => closeThen(
                        () => _showGroupEditor(
                          this.context,
                          contacts,
                          group: group,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: l10n.contacts_editGroup,
                            icon: const Icon(Icons.edit),
                            onPressed: () => closeThen(
                              () => _showGroupEditor(
                                this.context,
                                contacts,
                                group: group,
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.contacts_deleteGroup,
                            icon: Icon(Icons.delete, color: scheme.error),
                            onPressed: () => closeThen(
                              () => _confirmDeleteGroup(this.context, group),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterButton(
    BuildContext context,
    UiViewStateService viewState,
  ) {
    return ContactsFilterMenu(
      sortOption: viewState.contactsSortOption,
      typeFilter: viewState.contactsTypeFilter,
      showUnreadOnly: viewState.contactsShowUnreadOnly,
      onSortChanged: (value) {
        viewState.setContactsSortOption(value);
      },
      onTypeFilterChanged: (value) {
        viewState.setContactsTypeFilter(value);
      },
      onUnreadOnlyChanged: (value) {
        viewState.setContactsShowUnreadOnly(value);
      },
    );
  }

  Widget _buildGroupButton(
    BuildContext context,
    MeshCoreConnector connector,
    UiViewStateService viewState,
    List<Contact> contacts,
    List<ContactGroup> sortedGroups,
  ) {
    final selectedGroupName =
        _selectedGroupForName(viewState.contactsSelectedGroupName)?.name ??
        context.l10n.listFilter_all;
    final double menuWidth = (MediaQuery.sizeOf(context).width - 16).clamp(
      0.0,
      double.infinity,
    );

    return PopupMenuButton<String>(
      position: PopupMenuPosition.under,
      constraints: BoxConstraints.tightFor(width: menuWidth),
      onSelected: (String value) {
        if (value == _manageGroupsValue) {
          _showManageGroupsSheet(this.context, contacts);
          return;
        }
        viewState.setContactsSelectedGroupName(value);
      },
      itemBuilder: (menuContext) => [
        PopupMenuItem<String>(
          value: contactsAllGroupsValue,
          child: Text(menuContext.l10n.listFilter_all),
        ),
        ...sortedGroups.map((group) {
          return PopupMenuItem<String>(
            value: group.name,
            child: Text(group.name, overflow: TextOverflow.ellipsis),
          );
        }),
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: _manageGroupsValue,
          child: MeshMenuItemRow(
            icon: Icons.group_add,
            label: menuContext.l10n.contacts_manageGroups,
          ),
        ),
      ],
      child: SizedBox(
        height: _controlHeight(context),
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.outline),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    selectedGroupName,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Height of the group/search controls; grows with the system font size so
  /// larger text is not clipped.
  double _controlHeight(BuildContext context) {
    final textHeight = MediaQuery.textScalerOf(context).scale(16) * 1.5;
    return (textHeight + 20).clamp(48.0, 120.0);
  }

  Widget _buildContactsBody(BuildContext context, MeshCoreConnector connector) {
    final viewState = context.watch<UiViewStateService>();
    final contacts = connector.contacts;
    final waitingForInitialContacts =
        connector.isConnected &&
        !connector.hasLoadedContacts &&
        !connector.isLoadingContacts;
    final waitingForFirstContact =
        connector.isLoadingContacts && contacts.isEmpty;

    if (waitingForInitialContacts || waitingForFirstContact) {
      return const Center(child: CircularProgressIndicator());
    }

    if (contacts.isEmpty && _groups.isEmpty) {
      return EmptyState(
        icon: Icons.people_outline,
        title: context.l10n.contacts_noContacts,
        subtitle: context.l10n.contacts_noContactsDiscoveredHint,
        action: FilledButton.icon(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const DiscoveryScreen()),
          ),
          icon: const Icon(Icons.person_add_rounded),
          label: Text(context.l10n.discoveredContacts_Title),
        ),
      );
    }

    final filteredAndSorted = _filterAndSortContacts(
      contacts,
      connector,
      viewState,
    );

    String hintText = "";

    switch (viewState.contactsTypeFilter) {
      case ContactTypeFilter.all:
        hintText = context.l10n.contacts_searchContacts(
          filteredAndSorted.length,
          viewState.contactsShowUnreadOnly
              ? " ${context.l10n.contacts_unread}"
              : "",
        );
        break;
      case ContactTypeFilter.users:
        hintText = context.l10n.contacts_searchUsers(
          filteredAndSorted.length,
          viewState.contactsShowUnreadOnly
              ? " ${context.l10n.contacts_unread}"
              : "",
        );
        break;
      case ContactTypeFilter.repeaters:
        hintText = context.l10n.contacts_searchRepeaters(
          filteredAndSorted.length,
          viewState.contactsShowUnreadOnly
              ? " ${context.l10n.contacts_unread}"
              : "",
        );
        break;
      case ContactTypeFilter.rooms:
        hintText = context.l10n.contacts_searchRoomServers(
          filteredAndSorted.length,
          viewState.contactsShowUnreadOnly
              ? " ${context.l10n.contacts_unread}"
              : "",
        );
        break;
      case ContactTypeFilter.favorites:
        hintText = context.l10n.contacts_searchFavorites(
          filteredAndSorted.length,
          viewState.contactsShowUnreadOnly
              ? " ${context.l10n.contacts_unread}"
              : "",
        );
        break;
    }

    final groupsByName = <String, ContactGroup>{};
    for (final group in _groups) {
      groupsByName.putIfAbsent(group.name, () => group);
    }
    final sortedGroups = groupsByName.values.toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    final screenWidth = MediaQuery.sizeOf(context).width;
    final searchExpandedWidth = (screenWidth * 0.52).clamp(
      97.0,
      double.infinity,
    ); // allow expansion up to 52% of screen width, but not less than the collapsed width
    final searchCollapsedWidth = (screenWidth * 0.22).clamp(
      97.0,
      120.0,
    ); //two 48px icon buttons + 1px divider

    // Scrolls with the list rather than staying pinned above it, so large
    // text or an open keyboard on a short screen can't squeeze the list out.
    final discoveredTile = ListTile(
      dense: true,
      leading: const Icon(Icons.person_add_rounded),
      title: Text(
        context.l10n.contacts_discoveredNearby(
          connector.discoveredContacts.where((c) => !c.isActive).length,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const DiscoveryScreen()),
      ),
    );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: _buildGroupButton(
                  context,
                  connector,
                  viewState,
                  contacts,
                  sortedGroups,
                ),
              ),
              const SizedBox(width: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: viewState.contactsSearchExpanded
                    ? searchExpandedWidth
                    : searchCollapsedWidth,
                height: _controlHeight(context),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: viewState.contactsSearchExpanded
                            ? TextField(
                                controller: _searchController,
                                autofocus: true,
                                decoration: InputDecoration(
                                  hintText: hintText,
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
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
                                          .setContactsSearchText(value);
                                    },
                                  );
                                },
                              )
                            : const SizedBox.shrink(),
                      ),
                      SizedBox(
                        width: 48,
                        height: 48,
                        child: IconButton(
                          tooltip: viewState.contactsSearchExpanded
                              ? context.l10n.contacts_searchClose
                              : context.l10n.contacts_searchOpen,
                          onPressed: () {
                            if (viewState.contactsSearchExpanded) {
                              _collapseContactsSearch(viewState);
                              return;
                            }
                            viewState.setContactsSearchExpanded(true);
                          },
                          icon: Icon(
                            viewState.contactsSearchExpanded
                                ? Icons.close
                                : Icons.search,
                          ),
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 24,
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                      SizedBox(
                        width: 48,
                        height: 48,
                        child: _buildFilterButton(context, viewState),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        if (connector.contactsStorageFull)
          Container(
            width: double.infinity,
            color: Theme.of(context).colorScheme.errorContainer,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  size: 18,
                  color: Theme.of(context).colorScheme.onErrorContainer,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    context.l10n.contacts_storageFull,
                    style: TextStyle(
                      fontSize: 13,
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: RefreshIndicator(
            // Offline there is no radio to refresh from.
            onRefresh: () async {
              if (isRadioReadOnly(connector)) return;
              await connector.getContacts();
            },
            child: filteredAndSorted.isEmpty
                ? LayoutBuilder(
                    builder: (context, constraints) => ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        discoveredTile,
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: math.max(
                              0,
                              constraints.maxHeight - kMinInteractiveDimension,
                            ),
                          ),
                          child: EmptyState(
                            icon: Icons.search_off,
                            title: viewState.contactsShowUnreadOnly
                                ? context.l10n.contacts_noUnreadContacts
                                : context.l10n.contacts_noContactsFound,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: filteredAndSorted.length + 1,
                    itemBuilder: (context, row) {
                      if (row == 0) return discoveredTile;
                      final index = row - 1;
                      return _contactRow(
                        context,
                        connector,
                        filteredAndSorted[index],
                        index,
                        filteredAndSorted.length,
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }

  /// Returns the row built last time for [contact] when nothing it shows has
  /// changed. The connector notifies up to 20 times a second on a busy mesh
  /// and each notify rebuilds this screen; handing the list the same widget
  /// instance lets Flutter skip rebuilding those rows.
  _ContactTileEntrance _contactRow(
    BuildContext context,
    MeshCoreConnector connector,
    Contact contact,
    int index,
    int rowCount,
  ) {
    if (!identical(_rowCacheConnector, connector)) {
      _rowCache.clear();
      _rowCacheConnector = connector;
    }
    final unreadCount = connector.getUnreadCountForContact(contact);
    final pathHashByteWidth = connector.pathHashByteWidth;
    // Relative ("5 mins ago"), so it can change while the contact does not.
    final lastSeenLabel = formatContactLastSeen(
      context.l10n,
      resolveContactLastSeen(contact),
    );
    final cached = _rowCache[contact.publicKeyHex];
    if (cached != null &&
        identical(cached.contact, contact) &&
        cached.index == index &&
        cached.unreadCount == unreadCount &&
        cached.pathHashByteWidth == pathHashByteWidth &&
        cached.lastSeenLabel == lastSeenLabel) {
      return cached;
    }
    // Drop rows of contacts that left the list now and then.
    if (_rowCache.length > rowCount + 100) _rowCache.clear();
    return _rowCache[contact.publicKeyHex] = _ContactTileEntrance(
      index: index,
      contact: contact,
      pathHashByteWidth: pathHashByteWidth,
      lastSeenLabel: lastSeenLabel,
      unreadCount: unreadCount,
      isFavorite: contact.isFavorite,
      // The State's context: rows outlive the list's item context while the
      // list is swapped for an empty state.
      onTap: () => openContact(this.context, contact),
      onLongPress: () => showContactActionsSheet(this.context, contact),
      onManage: contact.type == advTypeRepeater || contact.type == advTypeRoom
          ? () => manageContact(this.context, contact)
          : null,
    );
  }

  List<Contact> _filterAndSortContacts(
    List<Contact> contacts,
    MeshCoreConnector connector,
    UiViewStateService viewState,
  ) {
    final selectedGroup = _selectedGroupForName(
      viewState.contactsSelectedGroupName,
    );
    final selfKey = connector.selfPublicKey;
    // Unread counts and last-message times change without the contact list
    // changing, so they join the cache key only when they affect the result.
    final unreadSignature = viewState.contactsShowUnreadOnly
        ? [for (final c in contacts) connector.getUnreadCountForContact(c)]
        : const <int>[];
    final recentSignature =
        viewState.contactsSortOption == ContactSortOption.recentMessages
        ? [for (final c in contacts) _lastMessageTime(connector, c)]
        : const <DateTime>[];
    return _filteredCache.get(contacts, [
      viewState.contactsSearchText,
      viewState.contactsSelectedGroupName,
      selectedGroup?.memberKeys ?? const <String>[],
      selfKey == null ? null : pubKeyToHex(selfKey),
      viewState.contactsTypeFilter,
      viewState.contactsShowUnreadOnly,
      viewState.contactsSortOption,
      unreadSignature,
      recentSignature,
    ], () => _computeFilteredContacts(contacts, connector, viewState));
  }

  DateTime _lastMessageTime(MeshCoreConnector connector, Contact contact) {
    final messages = connector.getMessages(contact);
    // Local arrival time: sender clocks can be far off.
    return messages.isEmpty ? DateTime(1970) : messages.last.receivedAt;
  }

  List<Contact> _computeFilteredContacts(
    List<Contact> contacts,
    MeshCoreConnector connector,
    UiViewStateService viewState,
  ) {
    var filtered = contacts.where((contact) {
      if (viewState.contactsSearchText.isEmpty) return true;
      return matchesContactQuery(contact, viewState.contactsSearchText);
    }).toList();

    final selectedGroup = _selectedGroupForName(
      viewState.contactsSelectedGroupName,
    );
    if (selectedGroup != null) {
      final memberKeys = selectedGroup.memberKeys.toSet();
      filtered = filtered
          .where((contact) => memberKeys.contains(contact.publicKeyHex))
          .toList();
    }

    // Filter out own node from the list
    if (connector.selfPublicKey != null) {
      final selfPubKeyHex = pubKeyToHex(connector.selfPublicKey!);
      filtered = filtered.where((contact) {
        return contact.publicKeyHex != selfPubKeyHex;
      }).toList();
    }

    if (viewState.contactsTypeFilter != ContactTypeFilter.all) {
      filtered = filtered
          .where(
            (contact) =>
                _matchesTypeFilter(contact, viewState.contactsTypeFilter),
          )
          .toList();
    }

    if (viewState.contactsShowUnreadOnly) {
      filtered = filtered.where((contact) {
        return connector.getUnreadCountForContact(contact) > 0;
      }).toList();
    }

    final lastSeenAt =
        viewState.contactsSortOption == ContactSortOption.lastSeen
        ? {
            for (final c in filtered)
              c: resolveContactLastSeen(
                c,
                addedAt: connector.contactAddedAt(c.publicKeyHex),
              ),
          }
        : null;
    final lastMessageAt =
        viewState.contactsSortOption == ContactSortOption.recentMessages
        ? {for (final c in filtered) c: _lastMessageTime(connector, c)}
        : null;
    int byName(Contact a, Contact b) {
      final order = a.name.toLowerCase().compareTo(b.name.toLowerCase());
      // Contacts with the same name keep a fixed order.
      return order != 0 ? order : a.publicKeyHex.compareTo(b.publicKeyHex);
    }

    int tieBreak(Contact a, Contact b) {
      if (a.isFavorite != b.isFavorite) return a.isFavorite ? -1 : 1;
      final order = switch (viewState.contactsSortOption) {
        ContactSortOption.lastSeen => lastSeenAt![b]!.compareTo(lastSeenAt[a]!),
        ContactSortOption.recentMessages => lastMessageAt![b]!.compareTo(
          lastMessageAt[a]!,
        ),
        ContactSortOption.name => 0,
      };
      return order != 0 ? order : byName(a, b);
    }

    filtered.sort(
      (a, b) =>
          compareContactQueryRank(a, b, viewState.contactsSearchText, tieBreak),
    );

    return filtered;
  }

  bool _matchesTypeFilter(Contact contact, ContactTypeFilter typeFilter) {
    switch (typeFilter) {
      case ContactTypeFilter.all:
        return true;
      case ContactTypeFilter.favorites:
        return contact.isFavorite;
      case ContactTypeFilter.users:
        return contact.type == advTypeChat;
      case ContactTypeFilter.repeaters:
        return contact.type == advTypeRepeater;
      case ContactTypeFilter.rooms:
        return contact.type == advTypeRoom;
    }
  }

  void _confirmDeleteGroup(BuildContext context, ContactGroup group) {
    if (!_hasGroupStoreScope(context.read<MeshCoreConnector>())) {
      _showGroupsUnavailableMessage(context);
      return;
    }
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.contacts_deleteGroup),
        content: Text(context.l10n.contacts_deleteGroupConfirm(group.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              setState(() {
                _groups.removeWhere((g) => g.name == group.name);
                _ensureValidSelectedGroup();
              });
              await _saveGroups();
            },
            child: Text(
              context.l10n.common_delete,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }

  void _showGroupEditor(
    BuildContext context,
    List<Contact> contacts, {
    ContactGroup? group,
  }) {
    if (!_hasGroupStoreScope(context.read<MeshCoreConnector>())) {
      _showGroupsUnavailableMessage(context);
      return;
    }
    final isEditing = group != null;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => ContactGroupEditorDialog(
        contacts: contacts,
        group: group,
        validateName: (name) {
          final l10n = dialogContext.l10n;
          if (name.isEmpty) return l10n.contacts_groupNameRequired;
          if (name.toLowerCase() == contactsAllGroupsValue.toLowerCase()) {
            return l10n.contacts_groupNameReserved;
          }
          final exists = _groups.any((g) {
            if (isEditing && g.name == group.name) return false;
            return g.name.toLowerCase() == name.toLowerCase();
          });
          return exists ? l10n.contacts_groupAlreadyExists(name) : null;
        },
        onSave: (updated) async {
          setState(() {
            final viewState = context.read<UiViewStateService>();
            if (isEditing) {
              final index = _groups.indexWhere((g) => g.name == group.name);
              if (index != -1) {
                final wasSelected =
                    viewState.contactsSelectedGroupName == group.name;
                _groups[index] = updated;
                if (wasSelected) {
                  viewState.setContactsSelectedGroupName(updated.name);
                }
              }
            } else {
              _groups.add(updated);
              viewState.setContactsSelectedGroupName(updated.name);
            }
            _ensureValidSelectedGroup();
          });
          await _saveGroups();
        },
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  final Contact contact;
  final int pathHashByteWidth;
  final String lastSeenLabel;
  final int unreadCount;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback? onManage;

  const _ContactTile({
    required this.contact,
    required this.pathHashByteWidth,
    required this.lastSeenLabel,
    required this.unreadCount,
    required this.isFavorite,
    required this.onTap,
    required this.onLongPress,
    this.onManage,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final tile = GestureDetector(
      // The card inside already offers the long press to screen readers.
      excludeFromSemantics: true,
      onSecondaryTapUp: PlatformInfo.usesDesktopInput
          ? (_) => onLongPress()
          : null,
      child: MeshCard(
        onTap: onTap,
        onLongPress: onLongPress,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            ContactAvatar(contact: contact),
            const SizedBox(width: 12),
            // Main content. The name owns the whole first row (wrapping to
            // a second line if needed); last-seen and the route share the row
            // below so long names stay readable on narrow screens and large
            // text scales.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text.rich(
                    TextSpan(
                      text: contact.name,
                      children: [
                        if (isFavorite)
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(
                                start: 4,
                              ),
                              child: Icon(
                                Icons.star,
                                size: 16,
                                color: MeshPalette.warn,
                              ),
                            ),
                          ),
                        if (contact.hasLocation)
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(
                                start: 4,
                              ),
                              child: Icon(
                                Icons.location_on,
                                size: 16,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                      ],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: unreadCount > 0
                          ? FontWeight.w700
                          : FontWeight.w500,
                      fontSize: 15,
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 3),
                  // Key prefix + path, then last seen: on the same line when
                  // both fit (time at the end), otherwise the time drops to
                  // its own line instead of being cut off in long locales.
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 2,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _KeyPrefixBadge(
                            prefix: contact.publicKeyPrefixHex(
                              pathHashByteWidth,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              contact.pathLabel(
                                context.l10n,
                                pathHashByteWidth: pathHashByteWidth,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        lastSeenLabel,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: MeshTheme.mono(
                          fontSize: 12.5,
                          color: unreadCount > 0
                              ? scheme.primary
                              : scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (unreadCount > 0) ...[
              const SizedBox(width: 10),
              UnreadBadge(count: unreadCount),
            ],
            if (onManage != null)
              IconButton(
                icon: const Icon(Icons.admin_panel_settings_outlined),
                tooltip: contact.type == advTypeRoom
                    ? context.l10n.room_management
                    : context.l10n.contacts_manageRepeater,
                onPressed: onManage,
              ),
          ],
        ),
      ),
    );
    return RightClickMenuArea(child: tile);
  }
}

/// Mono pill showing the contact's routing hash (public-key prefix), so it can
/// be matched against hops in paths.
class _KeyPrefixBadge extends StatelessWidget {
  final String prefix;

  const _KeyPrefixBadge({required this.prefix});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: context.l10n.contacts_keyPrefixSemantics(
        prefix.split('').join(' '),
      ),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(MeshRadii.xs),
          border: Border.all(color: scheme.outline),
        ),
        child: Text(
          prefix,
          maxLines: 1,
          style: MeshTheme.mono(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: scheme.onSurface,
            letterSpacing: 0.6,
          ),
        ),
      ),
    );
  }
}

// Wrap each contact tile with staggered entrance.
class _ContactTileEntrance extends StatelessWidget {
  final int index;
  final Contact contact;
  final int pathHashByteWidth;
  final String lastSeenLabel;
  final int unreadCount;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback? onManage;

  const _ContactTileEntrance({
    required this.index,
    required this.contact,
    required this.pathHashByteWidth,
    required this.lastSeenLabel,
    required this.unreadCount,
    required this.isFavorite,
    required this.onTap,
    required this.onLongPress,
    this.onManage,
  });

  @override
  Widget build(BuildContext context) {
    return ListEntrance(
      index: index,
      child: _ContactTile(
        contact: contact,
        pathHashByteWidth: pathHashByteWidth,
        lastSeenLabel: lastSeenLabel,
        unreadCount: unreadCount,
        isFavorite: isFavorite,
        onTap: onTap,
        onLongPress: onLongPress,
        onManage: onManage,
      ),
    );
  }
}
