import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/snack_bar_builder.dart';
import '../helpers/telemetry_values.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../models/telemetry_label_profile.dart';
import '../models/telemetry_reply.dart';
import '../services/telemetry_profile_service.dart';
import '../services/telemetry_session.dart';
import '../theme/mesh_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/mesh_nav_tile.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/telemetry_header.dart';
import '../widgets/telemetry_location_map.dart';
import '../widgets/telemetry_page.dart';
import '../widgets/telemetry_profile_sheet.dart';
import 'node_location_screen.dart';
import 'telemetry_history_screen.dart';

/// Opens the telemetry screen for the locally connected node.
void pushSelfTelemetryScreen(BuildContext context) {
  final connector = Provider.of<MeshCoreConnector>(context, listen: false);
  final selfKey = connector.selfPublicKey;
  if (selfKey == null || selfKey.isEmpty) return;
  final selfContact = Contact(
    publicKey: selfKey,
    name: connector.selfName ?? '',
    type: advTypeChat,
    pathLength: 0,
    path: Uint8List(0),
    lastSeen: DateTime.now(),
  );
  Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (context) => TelemetryScreen(contact: selfContact, isSelf: true),
    ),
  );
}

class TelemetryScreen extends StatefulWidget {
  final Contact contact;
  final bool isSelf;

  const TelemetryScreen({
    super.key,
    required this.contact,
    this.isSelf = false,
  });

  @override
  State<TelemetryScreen> createState() => _TelemetryScreenState();
}

class _TelemetryScreenState extends State<TelemetryScreen> {
  late final TelemetrySession _session;

  @override
  void initState() {
    super.initState();
    _session = TelemetrySession(
      connector: context.read<MeshCoreConnector>(),
      contact: widget.contact,
      isSelf: widget.isSelf,
    )..onUserRequestDone = _onUserRequestDone;
    // Offline the page opens with what it has (saved replies) and asks once
    // the user refreshes after reconnecting.
    if (context.read<MeshCoreConnector>().isConnected) _session.refresh();
  }

  @override
  void dispose() {
    _session.dispose();
    super.dispose();
  }

  void _onUserRequestDone(TelemetryRequestResult result) {
    if (!mounted) return;
    final l10n = context.l10n;
    final error = Theme.of(context).colorScheme.error;
    switch (result) {
      case TelemetryRequestResult.received:
        showDismissibleSnackBar(
          context,
          content: Text(l10n.telemetry_receivedData),
        );
      case TelemetryRequestResult.timedOut:
        showDismissibleSnackBar(
          context,
          content: Text(l10n.telemetry_requestTimeout),
          backgroundColor: error,
        );
      case TelemetryRequestResult.sendFailed:
        showDismissibleSnackBar(
          context,
          content: Text(l10n.telemetry_error),
          backgroundColor: error,
        );
    }
  }

  void _open(Widget page) =>
      Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final connector = context.watch<MeshCoreConnector>();
    final format = telemetryFormatOf(context, widget.contact.publicKeyHex);
    return ListenableBuilder(
      listenable: Listenable.merge([
        _session,
        TelemetryProfileService.instance,
      ]),
      builder: (context, _) {
        final profile = TelemetryProfileService.instance.profileFor(
          widget.contact.publicKeyHex,
        );
        final latest = _session.latest;
        final replies = _session.replies;
        final children = <Widget>[];
        // What stands in for the values until the first reply; it goes where
        // they go, under the History row.
        final Widget? waiting;
        if (latest != null) {
          waiting = null;
        } else if (_session.loading) {
          waiting = Column(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 12),
              Text(
                l10n.telemetry_loading,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          );
        } else if (connector.isConnected && _session.lastFailure != null) {
          waiting = EmptyState(
            icon: Icons.sensors_off,
            title: l10n.telemetry_noReplyTitle,
            subtitle: _session.lastFailure == TelemetryRequestResult.sendFailed
                ? l10n.telemetry_error
                : l10n.telemetry_requestTimeout,
            action: OutlinedButton.icon(
              onPressed: !_session.autoRunning ? _session.refresh : null,
              icon: const Icon(Icons.refresh, size: 18),
              label: Text(l10n.common_retry),
            ),
          );
        } else {
          waiting = EmptyState(
            icon: Icons.sensors_off,
            title: l10n.telemetry_noData,
          );
        }
        if (profile != null) {
          children.add(
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: ActionChip(
                  avatar: const Icon(Icons.label_outline, size: 18),
                  label: Text(l10n.telemetryProfile_activeLabel(profile.name)),
                  onPressed: () => showTelemetryProfileSheet(
                    context,
                    contactKeyHex: widget.contact.publicKeyHex,
                  ),
                ),
              ),
            ),
          );
        }
        // What History holds: the saved replies once there are earlier
        // ones, else this visit's.
        final shown = _session.hasEarlierSaved ? _session.saved! : replies;
        children.add(
          MeshCard(
            padding: EdgeInsets.zero,
            child: MeshNavTile(
              icon: Icons.show_chart,
              title: l10n.telemetry_history,
              subtitle: shown.length >= 2
                  ? l10n.telemetry_historySubtitle(
                      shown.length,
                      telemetryTimeText(context, shown.first.time),
                    )
                  : l10n.telemetry_chartsNeedTwo,
              onTap: () => _open(TelemetryHistoryScreen(session: _session)),
            ),
          ),
        );
        if (waiting != null) {
          children.add(
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: waiting,
            ),
          );
        }
        if (latest != null) {
          children.addAll(
            _values(
              context,
              latest,
              format,
              connector,
              replies.isNotEmpty,
              profile,
            ),
          );
        }
        return TelemetryPageScaffold(
          session: _session,
          title: l10n.repeater_telemetry,
          isMain: true,
          children: children,
        );
      },
    );
  }

  List<Widget> _values(
    BuildContext context,
    TelemetryReply reply,
    TelemetryFormat format,
    MeshCoreConnector connector,
    bool fromThisVisit,
    TelemetryLabelProfile? profile,
  ) {
    final l10n = context.l10n;
    final contact = widget.contact;
    final widgets = <Widget>[];
    // One card per channel, or as the contact's label profile groups them.
    for (final group in groupTelemetryForDisplay(
      reply.channels,
      profile,
      l10n.telemetry_channelTitle,
    )) {
      final rows = <Widget>[];
      for (final item in group.items) {
        final value = item.value;
        final label = item.label;
        // A valid position gets the map under its row, and the row opens
        // the Location page.
        final fix = telemetryBaseKey(item.key) == 'gps'
            ? telemetryPosition(value)
            : null;
        if (rows.isNotEmpty) rows.add(const Divider(height: 1, indent: 16));
        rows.add(
          _ValueRow(
            label:
                label?.name ??
                format.label(item.channel, item.key, item.channelValues),
            value:
                label?.formatValue(value) ??
                format.value(
                  item.channel,
                  item.key,
                  value,
                  channelValues: item.channelValues,
                  // The node's last known battery, for a reply of this visit.
                  batteryMillivolts: fromThisVisit
                      ? connector.getRepeaterBatteryMillivolts(
                          contact.publicKeyHex,
                        )
                      : null,
                ),
            // A profile's note is not shown inline: an info button beside
            // the value shows it.
            note: label?.note,
            hint: fix == null ? null : l10n.coordinateMap_title,
            onTap: fix == null
                ? null
                : () => _open(
                    NodeLocationScreen(
                      name: contact.displayName,
                      type: contact.type,
                      latitude: fix.latitude,
                      longitude: fix.longitude,
                    ),
                  ),
          ),
        );
        if (fix != null) {
          rows.add(
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: TelemetryLocationMap(
                latitude: fix.latitude,
                longitude: fix.longitude,
                label: contact.displayName,
                contactType: contact.type,
                contactPublicKeyHex: contact.publicKeyHex,
              ),
            ),
          );
        }
      }
      widgets
        ..add(SectionHeader(group.title))
        ..add(
          MeshCard(
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: rows,
            ),
          ),
        );
    }
    return widgets;
  }
}

/// A label with its value at the end of the row, in mono. When the two
/// don't fit one line the value goes under the label. With [onTap] the row
/// opens a page ([hint] names it) and ends in a chevron.
class _ValueRow extends StatelessWidget {
  final String label;
  final String value;
  final String? note;
  final String? hint;
  final VoidCallback? onTap;

  const _ValueRow({
    required this.label,
    required this.value,
    this.note,
    this.hint,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final note = this.note;
    final texts = Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 16,
      runSpacing: 2,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: MeshTheme.mono(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: scheme.onSurface,
          ),
        ),
      ],
    );
    final row = Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        note != null && note.isNotEmpty || onTap != null ? 8 : 16,
        12,
      ),
      child: Row(
        children: [
          // Read as one item, as the tappable row is.
          Expanded(child: onTap == null ? MergeSemantics(child: texts) : texts),
          if (note != null && note.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.info_outline, size: 20),
              tooltip: note,
              onPressed: () =>
                  showDismissibleSnackBar(context, content: Text(note)),
            ),
          if (onTap != null) ...[
            const SizedBox(width: 4),
            Icon(Icons.chevron_right, size: 24, color: scheme.onSurfaceVariant),
          ],
        ],
      ),
    );
    if (onTap == null) return row;
    return MergeSemantics(
      child: Semantics(
        button: true,
        hint: hint,
        child: InkWell(onTap: onTap, child: row),
      ),
    );
  }
}
