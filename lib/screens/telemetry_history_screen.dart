import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';

import '../helpers/telemetry_values.dart';
import '../l10n/l10n.dart';
import '../models/telemetry_label_profile.dart';
import '../models/telemetry_reply.dart';
import '../services/telemetry_profile_service.dart';
import '../services/telemetry_session.dart';
import '../storage/prefs_manager.dart';
import '../storage/telemetry_history_store.dart';
import '../theme/mesh_theme.dart';
import '../widgets/confirm_clear_dialog.dart';
import '../widgets/detail_card.dart';
import '../widgets/mesh_nav_tile.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/settings_reveal.dart';
import '../widgets/telemetry_chart.dart';
import '../widgets/telemetry_header.dart';
import '../widgets/telemetry_location_map.dart';
import '../widgets/telemetry_page.dart';
import '../widgets/telemetry_table.dart';
import 'node_location_screen.dart';

class TelemetryHistoryScreen extends StatefulWidget {
  final TelemetrySession session;

  const TelemetryHistoryScreen({super.key, required this.session});

  @override
  State<TelemetryHistoryScreen> createState() => _TelemetryHistoryScreenState();
}

/// How far back History goes once there are saved replies from earlier
/// visits.
enum _Range { visit, days3, days7, all }

/// The readings under one heading: a channel, or a label profile group.
class _Group {
  final String title;
  final List<TelemetryKey> keys = [];
  final List<Widget> charts = [];

  _Group(this.title);
}

class _TelemetryHistoryScreenState extends State<TelemetryHistoryScreen> {
  static const String _joinDotsKey = 'telemetry_join_dots';

  /// The user's range choice; until then, All when this visit can't draw a
  /// chart yet.
  _Range? _range;

  /// The headings shown as a table instead of charts.
  final Set<String> _tables = {};

  /// Whether the map joins the earlier positions with a line; saved for the
  /// whole app.
  bool _joinDots = PrefsManager.instance.getBool(_joinDotsKey) ?? false;

  TelemetrySession get _session => widget.session;

  Future<void> _setRemembering(bool on) async {
    final l10n = context.l10n;
    final count = _session.saved?.length ?? 0;
    if (!on && count > 0) {
      final confirmed = await showConfirmClearDialog(
        context,
        title: l10n.telemetry_stopRememberingTitle,
        message: l10n.telemetry_stopRememberingBody(count),
        confirmLabel: l10n.telemetry_turnOff,
      );
      if (!confirmed || !mounted) return;
    }
    if (!on) setState(() => _range = _Range.visit);
    await _session.setRemembering(on);
  }

  Future<void> _clearSaved() async {
    final l10n = context.l10n;
    final confirmed = await showConfirmClearDialog(
      context,
      title: l10n.telemetry_clearSavedTitle,
      message: l10n.telemetry_clearSavedBody(_session.saved?.length ?? 0),
      confirmLabel: l10n.common_clear,
    );
    if (!confirmed || !mounted) return;
    setState(() => _range = _Range.visit);
    await _session.clearSaved();
  }

  /// The saved replies of the last [days] days.
  List<TelemetryReply> _since(int days) {
    final from = DateTime.now().subtract(Duration(days: days));
    return [
      for (final reply in _session.saved!)
        if (!reply.time.isBefore(from)) reply,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final format = telemetryFormatOf(context, _session.contact.publicKeyHex);
    return ListenableBuilder(
      listenable: Listenable.merge([
        _session,
        TelemetryProfileService.instance,
      ]),
      builder: (context, _) {
        final profile = TelemetryProfileService.instance.profileFor(
          _session.contact.publicKeyHex,
        );
        final hasEarlier = _session.hasEarlierSaved;
        // Chosen once, so a new reply doesn't switch the view.
        if (hasEarlier) {
          _range ??= _session.replies.length < 2 ? _Range.all : _Range.visit;
        }
        final range = hasEarlier ? _range! : _Range.visit;
        final replies = switch (range) {
          _Range.visit => _session.replies,
          _Range.days3 => _since(3),
          _Range.days7 => _since(7),
          _Range.all => _session.saved!,
        };
        final children = <Widget>[
          _rememberCard(context),
          if (hasEarlier) _rangeChips(context, range),
        ];
        if (replies.length < 2) {
          children
            ..add(const SizedBox(height: 8))
            ..add(MeshInfoCard(l10n.telemetry_moreRepliesHint));
        }
        if (replies.isNotEmpty) {
          final breaks = telemetryVisitStarts(replies);
          if (breaks.isNotEmpty) {
            children.add(
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Text(
                  l10n.telemetry_visitsNote,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            );
          }
          children
            ..addAll(_sections(context, replies, format, breaks, profile))
            ..addAll(_location(context, replies, profile));
        }
        return TelemetryPageScaffold(
          session: _session,
          title: l10n.telemetry_history,
          children: children,
        );
      },
    );
  }

  /// One section per heading of the Telemetry page (a channel, or a group
  /// of the contact's label profile): its charts, or a table of every
  /// reading. A section with nothing to chart is always a table.
  List<Widget> _sections(
    BuildContext context,
    List<TelemetryReply> replies,
    TelemetryFormat format,
    Set<int> breaks,
    TelemetryLabelProfile? profile,
  ) {
    final l10n = context.l10n;
    // Every reading, by channel, keeping the order sent within a channel.
    final keys = <TelemetryKey>{for (final r in replies) ...r.keys}.toList();
    final order = {for (final (i, key) in keys.indexed) key: i};
    keys.sort((a, b) {
      final byChannel = a.channel.compareTo(b.channel);
      return byChannel != 0 ? byChannel : order[a]!.compareTo(order[b]!);
    });
    final groups = <String, _Group>{};
    for (final key in keys) {
      // Hidden when the label profile hides it in any reply; grouped as
      // its newest reply places it.
      String? name;
      var hidden = false;
      var placed = false;
      for (final reply in replies.reversed) {
        final values = reply.valuesOf(key.channel);
        if (!values.containsKey(key.key)) continue;
        final resolved = profile?.labelFor(key.channel, key.key, values);
        if (resolved?.field?.hide ?? false) hidden = true;
        if (!placed) name = resolved?.group;
        placed = true;
      }
      if (hidden) continue;
      final group = groups.putIfAbsent(
        name != null ? 'g:$name' : 'c:${key.channel}',
        () => _Group(name ?? l10n.telemetry_channelTitle(key.channel)),
      );
      group.keys.add(key);
      if (replies.length < 2 || !format.hasChart(key.key)) continue;
      final values = telemetrySeries(replies, key, format);
      if (values.every((v) => v == null)) continue;
      group.charts.add(
        _chart(context, replies, key, values, format, breaks, profile),
      );
    }
    final widgets = <Widget>[];
    for (final MapEntry(key: id, value: group) in groups.entries) {
      final canChart = group.charts.isNotEmpty;
      final asTable = !canChart || _tables.contains(id);
      widgets.add(
        SectionHeader(
          group.title,
          trailing: canChart
              ? TextButton.icon(
                  onPressed: () => setState(
                    () => asTable ? _tables.remove(id) : _tables.add(id),
                  ),
                  icon: Icon(
                    asTable ? Icons.show_chart : Icons.table_rows_outlined,
                    size: 18,
                  ),
                  label: Text(
                    asTable ? l10n.telemetry_charts : l10n.telemetry_table,
                    semanticsLabel:
                        '${group.title}: '
                        '${asTable ? l10n.telemetry_charts : l10n.telemetry_table}',
                  ),
                )
              : null,
          // The 48 px button: the label stays where a plain header puts it.
          padding: canChart
              ? const EdgeInsets.fromLTRB(16, 4, 16, 0)
              : const EdgeInsets.fromLTRB(16, 20, 16, 8),
        ),
      );
      if (asTable) {
        widgets.add(_table(context, replies, group.keys, format, profile));
      } else {
        widgets.addAll(group.charts);
      }
    }
    return widgets;
  }

  /// Every reply, newest first, with one column per reading of [keys].
  Widget _table(
    BuildContext context,
    List<TelemetryReply> replies,
    List<TelemetryKey> keys,
    TelemetryFormat format,
    TelemetryLabelProfile? profile,
  ) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();
    final now = DateTime.now();
    bool today(DateTime t) => DateUtils.isSameDay(t, now);
    final dayHeadings = replies.any((r) => !today(r.time));
    final rows = <TelemetryTableRow>[];
    String? lastDay;
    for (var i = replies.length - 1; i >= 0; i--) {
      final reply = replies[i];
      if (dayHeadings) {
        final day = today(reply.time)
            ? l10n.chat_today
            : DateFormat.MMMd(locale).format(reply.time);
        if (day != lastDay) rows.add(TelemetryTableRow.day(day));
        lastDay = day;
      }
      rows.add(
        TelemetryTableRow(DateFormat.Hms(locale).format(reply.time), [
          for (final key in keys)
            if (reply.valueOf(key) == null)
              ''
            else
              profile
                      ?.labelFor(
                        key.channel,
                        key.key,
                        reply.valuesOf(key.channel),
                      )
                      ?.field
                      ?.formatValue(reply.valueOf(key)) ??
                  format.value(
                    key.channel,
                    key.key,
                    reply.valueOf(key),
                    channelValues: reply.valuesOf(key.channel),
                  ),
        ]),
      );
    }
    return TelemetryTable(
      timeHeader: l10n.telemetry_timeLabel,
      headers: [for (final key in keys) _label(replies, key, format, profile)],
      rows: rows,
    );
  }

  /// The name of [key] as its newest reply in [replies] has it: the
  /// contact's label profile name, else the app's own label.
  String _label(
    List<TelemetryReply> replies,
    TelemetryKey key,
    TelemetryFormat format,
    TelemetryLabelProfile? profile,
  ) {
    for (final reply in replies.reversed) {
      final values = reply.valuesOf(key.channel);
      if (values.containsKey(key.key)) {
        return profile?.labelFor(key.channel, key.key, values)?.field?.name ??
            format.label(key.channel, key.key, values);
      }
    }
    return key.key;
  }

  Widget _rangeChips(BuildContext context, _Range range) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      // Tight chips, so the four fit one row on a 360 dp screen.
      child: Wrap(
        spacing: 6,
        runSpacing: 4,
        children: [
          for (final (value, label) in [
            (_Range.visit, l10n.telemetry_rangeVisit),
            (_Range.days3, l10n.telemetry_rangeDays(3)),
            (_Range.days7, l10n.telemetry_rangeDays(7)),
            (_Range.all, l10n.telemetry_rangeAll),
          ])
            ChoiceChip(
              label: Text(label, style: const TextStyle(fontSize: 14)),
              padding: const EdgeInsets.symmetric(horizontal: 4),
              labelPadding: const EdgeInsets.symmetric(horizontal: 4),
              selected: range == value,
              onSelected: (_) => setState(() => _range = value),
            ),
        ],
      ),
    );
  }

  Widget _rememberCard(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final saved = _session.saved;
    final count = saved?.length ?? 0;
    final String subtitle;
    if (!_session.remembering) {
      subtitle = l10n.telemetry_rememberDescription(
        TelemetryHistoryStore.maxReplies,
      );
    } else if (count == 0 || saved == null) {
      subtitle = l10n.telemetry_nothingSaved;
    } else {
      final first = saved.first.time;
      subtitle = l10n.telemetry_savedSince(
        count,
        DateUtils.isSameDay(first, DateTime.now())
            ? telemetryTimeText(context, first)
            : DateFormat.MMMd(
                Localizations.localeOf(context).toString(),
              ).format(first),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: MeshCard(
        padding: EdgeInsets.zero,
        child: MeshSettingsTileTheme(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.history, size: 24),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                title: Text(l10n.telemetry_rememberReplies),
                subtitle: Text(subtitle),
                value: _session.remembering,
                onChanged: _session.canRemember ? _setRemembering : null,
              ),
              RevealOnEnable(
                visible: _session.remembering,
                child: Column(
                  children: [
                    const Divider(height: 1, indent: 16),
                    // A link row in the normal colours; only the bin is red,
                    // and the confirmation has the red button.
                    MeshNavTile(
                      icon: Icons.delete_outline,
                      title: l10n.telemetry_clearSaved,
                      iconColor: count > 0 ? scheme.error : null,
                      onTap: count > 0 ? _clearSaved : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chart(
    BuildContext context,
    List<TelemetryReply> replies,
    TelemetryKey key,
    List<double?> values,
    TelemetryFormat format,
    Set<int> breaks,
    TelemetryLabelProfile? profile,
  ) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final present = values.whereType<double>().toList();
    final label = _label(replies, key, format, profile);
    final low = format.numberText(key.key, present.reduce(math.min));
    final high = format.numberText(key.key, present.reduce(math.max));
    final average = format.numberText(
      key.key,
      present.reduce((a, b) => a + b) / present.length,
    );
    final latest = format.numberText(key.key, present.last);
    final statStyle = MeshTheme.mono(
      fontSize: 12,
      color: scheme.onSurfaceVariant,
    );
    return MeshCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The value's name, and its newest reading at the end of the line.
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 2,
            children: [
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                latest,
                style: MeshTheme.mono(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TelemetryChart(
            values: values,
            // So one step (0.01 V, 0.1 °C) doesn't fill the chart.
            minSpan: switch (telemetryBaseKey(key.key)) {
              'voltage' || 'current' || 'power' => 0.05,
              'temperature' => format.imperial ? 2 : 1,
              'humidity' => 4,
              'pressure' => 1,
              'altitude' => format.imperial ? 12 : 4,
              _ => 0,
            },
            breaks: breaks,
            startLabel: telemetryTimeText(context, replies.first.time),
            endLabel: telemetryTimeText(context, replies.last.time),
            semanticsLabel: l10n.telemetry_chartDescription(
              label,
              present.length,
              low,
              high,
              latest,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 12,
            runSpacing: 4,
            children: [
              Text(l10n.telemetry_min(low), style: statStyle),
              Text(l10n.telemetry_avg(average), style: statStyle),
              Text(l10n.telemetry_max(high), style: statStyle),
            ],
          ),
        ],
      ),
    );
  }

  /// The newest position on the map with the other nodes, a dot for each
  /// earlier one, and the coordinates row that opens the Location page, as
  /// on Device Info.
  List<Widget> _location(
    BuildContext context,
    List<TelemetryReply> replies,
    TelemetryLabelProfile? profile,
  ) {
    final l10n = context.l10n;
    // One GPS value, the newest with a position that the label profile
    // doesn't hide, so GPS sources on two channels aren't mixed on the map.
    TelemetryKey? source;
    TelemetryFieldLabel? label;
    for (final reply in replies.reversed) {
      for (final key in reply.keys) {
        if (telemetryBaseKey(key.key) != 'gps' ||
            telemetryPosition(reply.valueOf(key)) == null) {
          continue;
        }
        final field = profile
            ?.labelFor(key.channel, key.key, reply.valuesOf(key.channel))
            ?.field;
        if (field?.hide ?? false) continue;
        source = key;
        label = field;
        break;
      }
      if (source != null) break;
    }
    if (source == null) return const [];
    final fixes = [
      for (final r in replies) ?telemetryPosition(r.valueOf(source)),
    ];
    final latest = fixes.last;
    // One dot for each earlier position that differs from the newest.
    final dots = {...fixes}..remove(latest);
    // The earlier positions in order, for the line.
    final track = <({double latitude, double longitude})>[];
    for (final fix in fixes.take(fixes.length - 1)) {
      if (track.isEmpty || track.last != fix) track.add(fix);
    }
    final contact = _session.contact;
    return [
      SectionHeader(label?.name ?? l10n.settings_location),
      MeshCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TelemetryLocationMap(
                latitude: latest.latitude,
                longitude: latest.longitude,
                label: contact.displayName,
                contactType: contact.type,
                contactPublicKeyHex: contact.publicKeyHex,
                dots: [for (final p in dots) LatLng(p.latitude, p.longitude)],
                track: [
                  if (_joinDots && dots.isNotEmpty)
                    for (final p in track) LatLng(p.latitude, p.longitude),
                ],
              ),
            ),
            if (dots.isNotEmpty)
              SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                visualDensity: VisualDensity.compact,
                title: Text(l10n.telemetry_joinDots),
                subtitle: Text(l10n.telemetry_positions(dots.length + 1)),
                value: _joinDots,
                onChanged: (on) {
                  setState(() => _joinDots = on);
                  PrefsManager.instance.setBool(_joinDotsKey, on);
                },
              ),
            const Divider(height: 1),
            DetailLinkRow(
              icon: Icons.location_on_outlined,
              text:
                  '${latest.latitude.toStringAsFixed(5)}, '
                  '${latest.longitude.toStringAsFixed(5)}',
              hint: l10n.coordinateMap_title,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => NodeLocationScreen(
                    name: contact.displayName,
                    type: contact.type,
                    latitude: latest.latitude,
                    longitude: latest.longitude,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ];
  }
}
