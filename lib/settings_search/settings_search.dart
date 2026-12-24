import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../widgets/empty_state.dart';
import '../widgets/mesh_nav_tile.dart';
import 'settings_row_finder.dart';
import 'settings_search_index.dart';
import 'settings_search_match.dart';

/// A search field above the Settings list. While it has text, matching
/// settings from every settings page replace the list ([child]).
class SettingsSearch extends StatefulWidget {
  final Widget child;

  const SettingsSearch({super.key, required this.child});

  @override
  State<SettingsSearch> createState() => _SettingsSearchState();
}

class _SettingsSearchState extends State<SettingsSearch> {
  final _controller = TextEditingController();
  final _list = GlobalKey<SettingsRowFinderState>();
  String _query = '';

  bool get _searching => _query.trim().isNotEmpty;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    setState(() => _query = '');
  }

  void _open(SettingsSearchEntry entry) {
    FocusScope.of(context).unfocus();
    final titles = [entry.title, ?entry.shownBy];
    final page = entry.page;
    if (page != null) {
      Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => entry.opensPage
              ? page()
              : SettingsRowFinder(titles: titles, child: page()),
        ),
      );
    } else if (entry.open != null) {
      entry.open!(context);
    } else {
      // A row of this screen. Show it rather than run it: some delete things.
      _clear();
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _list.currentState?.reveal(titles),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _query.isEmpty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _clear();
      },
      child: Column(
        children: [
          _buildField(context),
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Kept alive, so clearing the search returns to the same place.
                Offstage(
                  offstage: _searching,
                  child: SettingsRowFinder(key: _list, child: widget.child),
                ),
                if (_searching) _buildResults(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: TextField(
        controller: _controller,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: context.l10n.settingsSearch_hint,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _query.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.clear),
                  tooltip: context.l10n.common_clearSearch,
                  onPressed: _clear,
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

  Widget _buildResults(BuildContext context) {
    final l10n = context.l10n;
    // Which rows can open depends on the radio.
    context.select<MeshCoreConnector, (bool, bool, bool)>(
      (c) => (
        c.isConnected,
        c.supportsCompanionRadioStats,
        c.supportsCompanionCli,
      ),
    );
    final results = searchSettings(settingsSearchEntries(context), _query);
    if (results.isEmpty) {
      return SingleChildScrollView(
        child: EmptyState(
          icon: Icons.search_off,
          title: l10n.settingsSearch_noResults,
          subtitle: l10n.chatSearch_noResultsHint,
        ),
      );
    }
    return ListView.separated(
      key: ValueKey(_query),
      padding: const EdgeInsets.only(bottom: 24),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: results.length,
      separatorBuilder: (_, _) => const Divider(height: 1, indent: 16),
      itemBuilder: (context, index) {
        final entry = results[index];
        return MeshNavTile(
          icon: entry.icon,
          title: entry.title,
          subtitle: entry.unavailable == null
              ? entry.section
              : '${entry.section}\n${entry.unavailable}',
          onTap: entry.unavailable == null ? () => _open(entry) : null,
        );
      },
    );
  }
}
