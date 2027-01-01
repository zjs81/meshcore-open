import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../models/heard_repeaters.dart';
import '../theme/mesh_theme.dart';
import '../utils/radio_guard.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/contact_visuals.dart';
import '../widgets/empty_state.dart';
import '../widgets/list_filter_widget.dart';
import '../widgets/mesh_nav_tile.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/node_info_sheet.dart';
import '../widgets/node_scan_sheet.dart';
import '../widgets/radio_disconnected_banner.dart';
import '../widgets/stat_tile_grid.dart';
import 'packets_heard_screen.dart';

/// The repeater and room contacts of [contacts] a heard repeater can be:
/// the one with [keyHex], else every one whose key starts with [idHex], or
/// only the one of those this radio heard directly, when just one was and
/// the ID isn't [shared] (see [HeardRepeater.shared]). Favourites first,
/// then by name.
List<Contact> heardRepeaterContacts(
  MeshCoreConnector connector,
  List<Contact> contacts,
  String idHex,
  String? keyHex, {
  bool shared = false,
}) {
  final key = keyHex?.toLowerCase();
  final id = idHex.toLowerCase();
  final matches = [
    for (final c in contacts)
      if ((c.type == advTypeRepeater || c.type == advTypeRoom) &&
          (key == null ? c.publicKeyHex.startsWith(id) : c.publicKeyHex == key))
        c,
  ];
  final direct = matches.where(connector.wasHeardDirectly).toList();
  if (!shared && matches.length > 1 && direct.length == 1) return direct;
  return matches..sort(
    (a, b) => a.isFavorite != b.isFavorite
        ? (a.isFavorite ? -1 : 1)
        : a.name.toLowerCase() != b.name.toLowerCase()
        ? a.name.toLowerCase().compareTo(b.name.toLowerCase())
        : a.publicKeyHex.compareTo(b.publicKeyHex),
  );
}

/// "Ridge", "Ridge or Hilltop", "Ridge or 2 more"; null when none match.
String? heardRepeaterName(AppLocalizations l10n, List<Contact> contacts) =>
    switch (contacts) {
      [] => null,
      [final only] => only.name,
      [final first, final second] => l10n.repeatersHeard_twoNames(
        first.name,
        second.name,
      ),
      [final first, ...] => l10n.repeatersHeard_moreNames(
        first.name,
        contacts.length - 1,
      ),
    };

/// Sheet to pick which of [contacts], all heard as [idHex], to open.
Future<Contact?> showHeardRepeaterChooser(
  BuildContext context,
  String idHex,
  List<Contact> contacts,
) => showMeshSheet<Contact>(
  context,
  builder: (sheetContext) {
    final l10n = sheetContext.l10n;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(
              title: l10n.repeatersHeard_chooserTitle,
              subtitle: l10n.repeatersHeard_chooserInfo(idHex),
            ),
            for (final c in contacts)
              MeshNavTile(
                icon: mapNodeTypeIcon(c.type),
                iconSlot: contactTypeIconSlot(c.type),
                iconColor: readableAccent(
                  contactTypeColor(c.type),
                  Theme.of(sheetContext).colorScheme.surfaceContainerLow,
                  minContrast: 3,
                ),
                title: c.name,
                subtitle:
                    '${c.publicKeyHex.substring(0, 12).toUpperCase()} · '
                    '${formatNodeLastSeen(l10n, c.lastHeard)}',
                onTap: () => Navigator.pop(sheetContext, c),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  },
);

enum _Sort { packets, lastHeard }

/// Every repeater the radio heard in the last 30 minutes (adverts, flood
/// packets it passed on and scan answers), with its share of them. A known
/// one opens its login (after a chooser when several contacts match it).
class RepeatersHeardScreen extends StatefulWidget {
  const RepeatersHeardScreen({super.key});

  /// When Identify Repeaters last sent its request; kept across visits, so
  /// reopening the page doesn't skip the wait.
  @visibleForTesting
  static DateTime? identifySentAt;
  static const _identifyWait = Duration(seconds: 30);

  @override
  State<RepeatersHeardScreen> createState() => _RepeatersHeardScreenState();
}

class _RepeatersHeardScreenState extends State<RepeatersHeardScreen> {
  Timer? _ticker;
  var _sort = _Sort.packets;
  var _adding = false;

  @override
  void initState() {
    super.initState();
    // Times move and old packets leave the window. Not while another page
    // covers this one (TickerMode is off there).
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && TickerMode.valuesOf(context).enabled) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _identify() {
    if (!ensureRadioConnected(context)) return;
    final connector = context.read<MeshCoreConnector>();
    setState(() => RepeatersHeardScreen.identifySentAt = DateTime.now());
    // Runs to its end even if the page closes, so every answer is noted.
    unawaited(connector.discoverNearbyNodes().drain<void>().catchError((_) {}));
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.repeatersHeard_identifySent),
    );
  }

  Future<void> _logIn(HeardRepeater repeater, List<Contact> contacts) async {
    final contact = contacts.length == 1
        ? contacts.single
        : await showHeardRepeaterChooser(context, repeater.idHex, contacts);
    if (contact == null || !mounted || !ensureRadioConnected(context)) return;
    final connector = context.read<MeshCoreConnector>();
    // The radio only logs in to contacts it has.
    if (!contact.isActive) {
      // A second tap while the radio adds it would open a second login.
      if (_adding) return;
      _adding = true;
      final imported = await connector
          .importDiscoveredContact(contact)
          .catchError((Object _) => false);
      _adding = false;
      if (!mounted) return;
      if (!imported) {
        showDismissibleSnackBar(
          context,
          content: Text(context.l10n.contacts_contactImportFailed),
        );
        return;
      }
    }
    contact.type == advTypeRoom
        ? showRoomLoginDialog(context, contact)
        : showRepeaterLoginDialog(context, contact);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    // The ticker refreshes the rest every second.
    // The firmware version is unknown for a moment after a connect.
    final (
      connected,
      canScan,
      versionKnown,
    ) = context.select<MeshCoreConnector, (bool, bool, bool)>(
      (c) => (c.isConnected, c.supportsNodeDiscover, c.firmwareVerCode != null),
    );
    final connector = context.read<MeshCoreConnector>();
    final list = connector.heardRepeaters.repeaters(
      keyIdBytes: connector.pathHashByteWidth,
    );
    final contacts = connector.allContacts;
    if (_sort == _Sort.lastHeard) {
      list.sort((a, b) => b.lastHeard.compareTo(a.lastHeard));
    }
    final total = list.fold(0, (sum, r) => sum + r.packets);
    final rows = [
      for (final r in list)
        (
          r,
          heardRepeaterContacts(
            connector,
            contacts,
            r.idHex,
            r.keyHex,
            shared: r.shared,
          ),
        ),
    ];
    // At least 48 px tall; the arrow stays 24 px (icons don't scale with
    // text) so it lines up with the cards' chevrons, and the text wraps.
    final sortLabel = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 12, 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                l10n.repeatersHeard_sortButton(
                  _sort == _Sort.packets
                      ? l10n.repeatersHeard_sortPackets
                      : l10n.repeatersHeard_sortLastHeard,
                ),
                textAlign: TextAlign.end,
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: scheme.primary),
              ),
            ),
            Icon(Icons.arrow_drop_down, size: 24, color: scheme.primary),
          ],
        ),
      ),
    );
    final twoColumns = StatTileGrid.twoColumnsFor(context);
    final identifySentAt = RepeatersHeardScreen.identifySentAt;
    final identifyWaiting =
        identifySentAt != null &&
        DateTime.now().difference(identifySentAt).abs() <
            RepeatersHeardScreen._identifyWait;
    final sortMenu = SortFilterMenu<_Sort>(
      tooltip: l10n.listFilter_sortBy,
      onSelected: (sort) => setState(() => _sort = sort),
      sections: [
        SortFilterMenuSection(
          title: l10n.listFilter_sortBy,
          options: [
            SortFilterMenuOption(
              value: _Sort.packets,
              label: l10n.repeatersHeard_sortPackets,
              checked: _sort == _Sort.packets,
            ),
            SortFilterMenuOption(
              value: _Sort.lastHeard,
              label: l10n.repeatersHeard_sortLastHeard,
              checked: _sort == _Sort.lastHeard,
            ),
          ],
        ),
      ],
      child: sortLabel,
    );
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: AdaptiveAppBarTitle(l10n.repeatersHeard_title),
        actions: [
          PopupMenuButton<void>(
            tooltip: l10n.contacts_moreOptions,
            // onTap runs after the menu closes: use the page's context.
            itemBuilder: (menuContext) => [
              PopupMenuItem(
                enabled: connected && canScan,
                onTap: () => showNodeScanSheet(context, connector),
                child: MeshMenuItemRow(
                  icon: Icons.radar,
                  label: menuContext.l10n.discoveredContacts_scan,
                ),
              ),
              PopupMenuItem(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PacketsHeardScreen()),
                ),
                child: MeshMenuItemRow(
                  icon: Icons.list_alt,
                  label: menuContext.l10n.packetsHeard_title,
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            const RadioDisconnectedBanner(),
            const SizedBox(height: 8),
            MeshInfoCard(l10n.repeatersHeard_info),
            if (list.isEmpty)
              Padding(
                // The same space above and below it.
                padding: const EdgeInsets.only(top: 24, bottom: 8),
                child: EmptyState(
                  icon: Icons.cell_tower,
                  title: l10n.radioStats_noRepeaters,
                ),
              )
            else ...[
              // At large text the sort goes under the label, so neither is
              // cut short.
              SectionHeader(
                l10n.repeatersHeard_listTitle(list.length),
                trailing: twoColumns ? sortMenu : null,
                // The 48 px sort button: the label stays where a plain
                // header puts it.
                padding: twoColumns
                    ? const EdgeInsets.fromLTRB(16, 4, 16, 0)
                    : const EdgeInsets.fromLTRB(16, 20, 16, 8),
              ),
              if (!twoColumns)
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(end: 16),
                    child: sortMenu,
                  ),
                ),
              for (final (r, matches) in rows)
                _RepeaterCard(
                  key: ValueKey(r.keyHex ?? r.idHex),
                  repeater: r,
                  contacts: matches,
                  total: total,
                  // Logging in needs the radio and a contact to log in to.
                  onTap: matches.isEmpty || !connected
                      ? null
                      : () => _logIn(r, matches),
                ),
            ],
            SectionHeader(
              l10n.repeatersHeard_identifyTitle,
              // Offline the banner says why the button is off.
              description: connected && versionKnown && !canScan
                  ? '${l10n.repeatersHeard_identifyDescription}\n'
                        '${l10n.settings_requiresFirmware('v1.10')}'
                  : l10n.repeatersHeard_identifyDescription,
            ),
            Padding(
              // 16 under the description, as under a card on other pages.
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Center(
                child: FilledButton.icon(
                  onPressed: !connected || !canScan || identifyWaiting
                      ? null
                      : _identify,
                  icon: const Icon(Icons.radar, size: 18),
                  label: Text(l10n.repeatersHeard_identifySend),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RepeaterCard extends StatelessWidget {
  const _RepeaterCard({
    super.key,
    required this.repeater,
    required this.contacts,
    required this.total,
    required this.onTap,
  });

  final HeardRepeater repeater;

  /// The contacts it can be, from [heardRepeaterContacts].
  final List<Contact> contacts;

  /// Packets passed on by all the listed repeaters.
  final int total;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final twoColumns = StatTileGrid.twoColumnsFor(context);
    final snr = repeater.averageSnr;
    final share = repeater.packets / total;
    // Short of all but whole would read as "100%".
    final nearAll = share < 1 && share * 100 >= 99.5;
    // Whole from 10%, one decimal under it, so a small share isn't "0%".
    final percent = NumberFormat.decimalPercentPattern(
      locale: locale,
      decimalDigits: share * 100 < 9.95 || nearAll ? 1 : 0,
    );
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heardRepeaterName(l10n, contacts) ??
              l10n.snrIndicator_unknownRepeater,
          style: meshTileTitleStyle(theme),
        ),
        const SizedBox(height: 2),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: repeater.idHex, style: MeshTheme.mono()),
              TextSpan(
                text: ' · ${formatNodeLastSeen(l10n, repeater.lastHeard)}',
              ),
            ],
          ),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SignalBars(
              snr: snr,
              spreadingFactor: context.read<MeshCoreConnector>().currentSf,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                l10n.deviceInfo_db(snr.toStringAsFixed(1)),
                style: MeshTheme.mono(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: scheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ],
    );
    final shareText = Text(
      share > 0 && share < 0.001
          ? l10n.repeatersHeard_shareBelow(percent.format(0.001))
          : percent.format(nearAll ? share.clamp(0, 0.999) : share),
      style: MeshTheme.mono(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: scheme.onSurface,
      ),
    );
    final countText = Text(
      l10n.repeatersHeard_countOfTotal(repeater.packets, total),
      semanticsLabel: l10n.repeatersHeard_countOfTotalLabel(
        repeater.packets,
        total,
      ),
      style: theme.textTheme.bodySmall?.copyWith(
        color: scheme.onSurfaceVariant,
      ),
    );
    // Kept empty without a tap, so the numbers line up.
    final chevron = SizedBox(
      width: 24,
      child: onTap == null
          ? null
          : Icon(Icons.chevron_right, size: 24, color: scheme.onSurfaceVariant),
    );
    final card = MeshCard(
      onTap: onTap,
      padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: details),
              const SizedBox(width: 8),
              // At large text the share goes under the details.
              if (twoColumns) ...[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [shareText, countText],
                ),
                const SizedBox(width: 8),
              ],
              chevron,
            ],
          ),
          if (!twoColumns) ...[
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [shareText, countText],
            ),
          ],
          const SizedBox(height: 10),
          ExcludeSemantics(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                height: 8,
                child: ColoredBox(
                  color: scheme.surfaceContainerHighest,
                  child: FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: share,
                    child: ColoredBox(color: scheme.primary),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
    return MergeSemantics(
      child: Semantics(
        button: onTap != null,
        hint: onTap == null
            ? null
            : contacts.every((c) => c.type == advTypeRoom)
            ? l10n.login_roomLogin
            : contacts.every((c) => c.type == advTypeRepeater)
            ? l10n.login_repeaterLogin
            : l10n.login_login,
        child: card,
      ),
    );
  }
}
