import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../models/companion_radio_stats.dart';
import '../models/heard_repeaters.dart';
import '../models/radio_stats_history.dart';
import '../theme/mesh_theme.dart';
import '../utils/compact_duration.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/mesh_nav_tile.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/node_info_sheet.dart';
import '../widgets/radio_disconnected_banner.dart';
import '../widgets/radio_stats_charts.dart';
import '../widgets/stat_tile_grid.dart';
import 'packets_heard_screen.dart';
import 'repeaters_heard_screen.dart';
import 'telemetry_screen.dart';

/// Signal, recent packets, repeaters seen and airtime of the companion
/// radio, from its stats replies and the packets it pushes.
class CompanionRadioStatsScreen extends StatefulWidget {
  const CompanionRadioStatsScreen({super.key});

  @override
  State<CompanionRadioStatsScreen> createState() =>
      _CompanionRadioStatsScreenState();
}

class _CompanionRadioStatsScreenState extends State<CompanionRadioStatsScreen> {
  /// v1.10 reports the same version code as v1.11 but never answers.
  static const _replyTimeout = Duration(seconds: 5);

  /// Radio Stats pages on screen (one can be stacked on another through a
  /// chat), so the poll is fast while any of them is seen.
  static int _shown = 0;

  late final MeshCoreConnector _connector;
  late final Timer _ticker;

  /// Whether this page counts in [_shown].
  bool _fast = false;

  /// The link the uptime was asked for on.
  DateTime? _askedFor;

  /// Seconds connected without a reply.
  int _waited = 0;

  @override
  void initState() {
    super.initState();
    _connector = context.read<MeshCoreConnector>();
    _setFast(true);
    _connector.addListener(_askUptime);
    _askUptime();
    // Redraws times and charts; the history fills without notifying. Idle,
    // with the poll back to 30 s, while another page or the background
    // hides the page.
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final state = WidgetsBinding.instance.lifecycleState;
      final away =
          state != null &&
          state != AppLifecycleState.resumed &&
          state != AppLifecycleState.inactive;
      // TickerMode is off under another page, not under a dialog.
      final shown = !away && TickerMode.valuesOf(context).enabled;
      _setFast(shown);
      if (!shown) return;
      if (!_connector.isConnected) {
        _waited = 0;
        return;
      }
      final waiting = _connector.latestRadioStats == null;
      setState(() => _waited = waiting ? _waited + 1 : 0);
    });
  }

  void _setFast(bool fast) {
    if (fast == _fast) return;
    _fast = fast;
    if (fast ? _shown++ == 0 : --_shown == 0) {
      _connector.setPollingInterval(fast ? 1 : 30);
    }
  }

  /// Asks once per link, as Device Info does, for the uptime the Airtime
  /// Since Start average needs (nothing over LoRa), unless it is already known.
  void _askUptime() {
    final c = _connector;
    final link = c.connectedAt;
    if (!c.isConnected || c.selfPublicKey == null || link == null) return;
    if (link == _askedFor) return;
    _askedFor = link;
    if (c.radioStartedAt == null) unawaited(c.requestCoreStats());
  }

  @override
  void dispose() {
    _ticker.cancel();
    _connector.removeListener(_askUptime);
    _setFast(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (connected, supported) = context.select(
      (MeshCoreConnector c) => (c.isConnected, c.supportsCompanionRadioStats),
    );
    return Scaffold(
      appBar: AppBar(
        title: AdaptiveAppBarTitle(l10n.radioStats_screenTitle),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.thermostat),
            tooltip: l10n.contact_telemetry,
            onPressed: connected
                ? () => pushSelfTelemetryScreen(context)
                : null,
          ),
        ],
      ),
      body: !connected
          // Nothing but the banner: the history stays and shows again on
          // the next link with this radio.
          ? const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [RadioDisconnectedBanner()],
            )
          : !supported
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.radioStats_firmwareTooOld,
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : SafeArea(top: false, child: _body(context)),
    );
  }

  Widget _body(BuildContext context) {
    final connector = _connector;
    final l10n = context.l10n;
    final now = DateTime.now();
    final noReply =
        connector.latestRadioStats == null &&
        _waited >= _replyTimeout.inSeconds;
    final view = _StatsView(
      context,
      connector,
      radioStatsChartWindow(connector.radioStatsHistory.window(now)),
      now,
    );

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        const SizedBox(height: 8),
        MeshInfoCard(
          noReply
              ? l10n.radioStats_noReply
              : '${l10n.radioStats_dotHint}\n\n${l10n.radioStats_accuracyNote}',
        ),
        SectionHeader(
          l10n.radioStats_sectionSignal,
          description: view.hasSignal
              ? l10n.radioStats_signalDescription(view.signalSpanText)
              : null,
        ),
        view.signalTiles(),
        view.signalChart(),
        SectionHeader(
          l10n.radioStats_sectionPackets,
          description: view.hasHistory
              ? l10n.radioStats_packetsDescription(view.span)
              : null,
        ),
        view.packetTiles(),
        view.packetsChart(),
        SectionHeader(
          l10n.radioStats_sectionRepeaters,
          description: view.hasHistory
              ? l10n.radioStats_repeatersDescription(view.span)
              : null,
        ),
        view.repeaters(),
        SectionHeader(
          l10n.radioStats_sectionAirtime,
          description: view.hasAirtime
              ? l10n.radioStats_airtimeDescription(view.span)
              : null,
        ),
        view.airtimeTiles(),
        view.airtimeChart(),
        SectionHeader(
          l10n.radioStats_sectionSinceStart,
          description: view.uptimeText,
        ),
        view.sinceStartTiles(),
      ],
    );
  }
}

/// The end of [window] the charts show: 6, 10 or 20 minutes while the
/// history is shorter, so a new connection isn't one bar at the right
/// edge, then all 30. Only empty slots before the first data are left out.
@visibleForTesting
List<RadioStatsSlot?> radioStatsChartWindow(List<RadioStatsSlot?> window) {
  final first = window.indexWhere((s) => s != null);
  final covered = first < 0 ? 0 : window.length - first;
  final minutes = [
    6,
    10,
    20,
  ].firstWhere((m) => covered < m * 2, orElse: () => window.length ~/ 2);
  return window.sublist(window.length - minutes * 2);
}

/// The Signal chart's span: 30 s, 1 or 2 min while its readings don't go
/// back further, then [RadioStatsHistory.recentSpan].
@visibleForTesting
Duration radioStatsSignalSpan(RadioStatsHistory history, DateTime now) {
  var covered = Duration.zero;
  for (final list in [history.recentNoise, history.recentRssi]) {
    for (final r in list) {
      final age = now.difference(r.at);
      if (age > RadioStatsHistory.recentSpan) continue;
      // Oldest first, so the first one shown is the oldest.
      if (age > covered) covered = age;
      break;
    }
  }
  return const [
    Duration(seconds: 30),
    Duration(minutes: 1),
    Duration(minutes: 2),
  ].firstWhere((s) => covered <= s, orElse: () => RadioStatsHistory.recentSpan);
}

/// The window's slots by minute since the epoch, one list per minute for
/// the window's minutes up to [now] (the current one may have only its first
/// half yet); null with no data.
@visibleForTesting
List<List<RadioStatsSlot>?> radioStatsMinutes(
  List<RadioStatsSlot?> window,
  DateTime now,
) {
  final last = RadioStatsHistory.slotIndex(now);
  final first = last - window.length + 1;
  final minute = last ~/ 2;
  return [
    for (var m = minute - window.length ~/ 2 + 1; m <= minute; m++)
      switch ([
        for (final i in [2 * m, 2 * m + 1])
          if (i >= first && i <= last) ?window[i - first],
      ]) {
        [] => null,
        final slots => slots,
      },
  ];
}

/// The page's sections, worked out from one reply and one history window.
class _StatsView {
  final BuildContext context;
  final MeshCoreConnector connector;
  final CompanionRadioStats? stats;

  /// When the radio started, once its uptime is known.
  final DateTime? startedAt;
  final List<RadioStatsSlot?> window;
  final DateTime now;
  final AppLocalizations l10n;
  final ColorScheme scheme;
  final TextTheme textTheme;
  final String locale;
  final bool twoColumns;

  late final _byMinute = radioStatsMinutes(window, now);

  /// The slots the bars show (the window's oldest half minute has no bar
  /// in the first half of a minute).
  late final slots = [for (final m in _byMinute) ...?m];

  /// How many minutes have data, for the Heard and Time on Air units alike.
  late final minutes = math.max(1, (slots.length / 2).ceil());
  late final _tx = slots.fold(0, (a, s) => a + s.txSecs);
  late final _rx = slots.fold(0, (a, s) => a + s.rxSecs);

  /// The second chart series: `tertiary`, or `secondary` when tertiary is
  /// within 30° of primary's hue (themes with an orange, amber or yellow
  /// accent).
  late final Color _second = () {
    final d =
        (HSLColor.fromColor(scheme.primary).hue -
                HSLColor.fromColor(scheme.tertiary).hue)
            .abs();
    return math.min(d, 360 - d) < 30 ? scheme.secondary : scheme.tertiary;
  }();

  /// What the Signal chart shows: its span and the readings in it.
  late final signalSpan = radioStatsSignalSpan(
    connector.radioStatsHistory,
    now,
  );
  late final _noise = _inSignalSpan(connector.radioStatsHistory.recentNoise);
  late final _rssi = _inSignalSpan(connector.radioStatsHistory.recentRssi);

  _StatsView(this.context, this.connector, this.window, this.now)
    : stats = connector.latestRadioStats,
      startedAt = connector.radioStartedAt,
      l10n = context.l10n,
      scheme = Theme.of(context).colorScheme,
      textTheme = Theme.of(context).textTheme,
      locale = Localizations.localeOf(context).toString(),
      twoColumns = StatTileGrid.twoColumnsFor(context);

  bool get hasHistory => slots.isNotEmpty;

  /// Whether two replies have given airtime; packets alone don't (v1.10
  /// pushes packets but never answers).
  bool get hasAirtime => _coveredMs > 0;

  bool get hasSignal => _noise.isNotEmpty || _rssi.isNotEmpty;

  List<({DateTime at, int dbm})> _inSignalSpan(
    List<({DateTime at, int dbm})> list,
  ) => [
    for (final r in list)
      if (!r.at.isAfter(now) && now.difference(r.at) <= signalSpan) r,
  ];

  /// "last 3 min", or less while the readings are shorter.
  String get signalSpanText => signalSpan.inMinutes < 1
      ? l10n.radioStats_lastSeconds(signalSpan.inSeconds)
      : l10n.radioStats_lastMinutes(signalSpan.inMinutes);

  /// The charts' span: "last 30 min", or 6, 10 or 20 while the history is
  /// shorter.
  String get span => l10n.radioStats_lastMinutes(window.length ~/ 2);

  String get _na => l10n.common_notAvailable;

  Widget signalTiles() {
    final s = stats;
    final noise = s?.measuredNoiseFloorDbm;
    // Until the radio hears a packet its RSSI is 0, or positive on SX127x
    // radios (about 99).
    final last = s == null || s.lastRssiDbm >= 0 ? null : s;
    return StatTileGrid(
      twoColumns: twoColumns,
      tiles: [
        StatTile(
          icon: Icons.signal_cellular_alt,
          label: l10n.deviceInfo_lastSnr,
          color: last == null
              ? null
              : readableAccent(
                  MeshTheme.snrColor(last.lastSnrDb, connector.currentSf),
                  scheme.surfaceContainerLow,
                  minContrast: 3,
                ),
          value: last == null
              ? _na
              : l10n.deviceInfo_db(last.lastSnrDb.toStringAsFixed(1)),
        ),
        StatTile(
          icon: Icons.wifi_tethering,
          label: l10n.deviceInfo_lastRssi,
          value: last == null ? _na : l10n.deviceInfo_dbm(last.lastRssiDbm),
        ),
        StatTile(
          icon: Icons.noise_aware,
          label: l10n.deviceInfo_noiseFloor,
          value: noise == null ? _na : l10n.deviceInfo_dbm(noise),
        ),
      ],
    );
  }

  Widget signalChart() {
    final noise = _noise.map((r) => r.dbm);
    final rssi = _rssi.map((r) => r.dbm);
    final scale = MediaQuery.textScalerOf(context).scale(1);
    return RadioStatsChartCard(
      height: 166,
      semanticLabel: [
        l10n.radioStats_signalChart(signalSpanText),
        if (noise.isNotEmpty)
          l10n.radioStats_noiseRange(
            noise.reduce(math.min),
            noise.reduce(math.max),
          ),
        if (rssi.isNotEmpty)
          l10n.radioStats_rssiRange(
            rssi.reduce(math.min),
            rssi.reduce(math.max),
          ),
      ].join('. '),
      waiting: !hasSignal,
      painter: RadioStatsSignalPainter(
        noise: _noise,
        packets: _rssi,
        now: now,
        span: signalSpan,
        noiseColor: scheme.primary,
        rssiColor: _second,
        style: RadioStatsChartStyle.of(
          context,
          unit: l10n.radioStats_axisDbm,
          span: signalSpan,
        ),
        waiting: !hasSignal,
        sparse: scale >= 2,
      ),
      legend: [
        RadioStatsLegendItem(
          color: scheme.primary,
          swatch: const Size(16, 2),
          label: l10n.radioStats_legendNoise,
        ),
        RadioStatsLegendItem(
          color: _second,
          swatch: const Size(8, 8),
          radius: 4,
          label: l10n.radioStats_legendPackets,
        ),
      ],
    );
  }

  Widget packetTiles() {
    final last = connector.radioStatsHistory.lastPacketAt;
    final heard = slots.fold(0, (sum, s) => sum + s.packets);
    return StatTileGrid(
      twoColumns: twoColumns,
      tiles: [
        StatTile(
          icon: Icons.schedule,
          label: l10n.radioStats_lastPacket,
          value: last == null ? _na : _ago(last),
        ),
        StatTile(
          icon: Icons.hearing,
          label: l10n.radioStats_heard,
          value: hasHistory
              ? NumberFormat.decimalPattern(locale).format(heard)
              : _na,
          unit: hasHistory ? l10n.radioStats_perMinutes(minutes) : null,
        ),
      ],
    );
  }

  /// "4s ago", "3m ago", "2h ago".
  String _ago(DateTime at) {
    final d = now.difference(at);
    if (d.inMinutes >= 1) return formatNodeLastSeen(l10n, at);
    return l10n.radioStats_secondsAgo(math.max(0, d.inSeconds));
  }

  Widget packetsChart() {
    final groups = [
      for (final m in _byMinute)
        m == null ? null : [m.fold(0, (sum, s) => sum + s.packets)],
    ];
    final most = groups.fold(0, (a, g) => math.max(a, g?.first ?? 0));
    return RadioStatsChartCard(
      height: 136,
      semanticLabel: [
        l10n.radioStats_packetsChart(span),
        if (hasHistory) l10n.radioStats_mostInMinute(most),
      ].join('. '),
      waiting: !hasHistory,
      painter: RadioStatsBarPainter(
        groups: groups,
        colors: [scheme.primary],
        minTop: 4,
        style: RadioStatsChartStyle.of(
          context,
          unit: l10n.radioStats_axisPacketsPerMinute,
          span: RadioStatsHistory.slotLength * window.length,
        ),
        waiting: !hasHistory,
      ),
      tail: MeshNavTile(
        icon: Icons.list_alt,
        title: l10n.packetsHeard_title,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(builder: (_) => const PacketsHeardScreen()),
        ),
      ),
    );
  }

  /// The 5 repeaters with the most packets, each with a bar against the
  /// first; the list and the row under it open Repeaters Heard.
  Widget repeaters() {
    final list = connector.heardRepeaters.repeaters(
      now: now,
      keyIdBytes: connector.pathHashByteWidth,
    );
    final top = list.take(5).toList();
    final contacts = connector.allContacts;
    void open() => Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const RepeatersHeardScreen()),
    );
    final Widget rows = list.isEmpty
        ? Text(
            l10n.radioStats_noRepeatersIn(window.length ~/ 2),
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, r) in top.indexed) ...[
                if (i > 0) const SizedBox(height: 12),
                _repeaterRow(
                  r,
                  heardRepeaterName(
                    l10n,
                    heardRepeaterContacts(
                      connector,
                      contacts,
                      r.idHex,
                      r.keyHex,
                      shared: r.shared,
                    ),
                  ),
                  r.packets / top.first.packets,
                ),
              ],
              if (list.length > top.length) ...[
                const SizedBox(height: 12),
                Text(
                  l10n.radioStats_moreRepeaters(list.length - top.length),
                  style: textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          );
    return MeshCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MergeSemantics(
            child: Semantics(
              button: true,
              hint: l10n.repeatersHeard_title,
              child: InkWell(
                onTap: open,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: rows,
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          MeshNavTile(
            icon: Icons.cell_tower,
            title: l10n.repeatersHeard_title,
            onTap: open,
          ),
        ],
      ),
    );
  }

  /// [name] and packet count over a bar [fraction] of the full width.
  Widget _repeaterRow(HeardRepeater repeater, String? name, double fraction) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: name ?? l10n.snrIndicator_unknownRepeater),
                    if (name == null) ...[
                      const TextSpan(text: ' '),
                      TextSpan(text: repeater.idHex, style: MeshTheme.mono()),
                    ],
                  ],
                ),
                style: textTheme.bodyLarge,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              NumberFormat.decimalPattern(locale).format(repeater.packets),
              semanticsLabel: l10n.radioStats_packetCount(repeater.packets),
              style: MeshTheme.mono(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: scheme.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: SizedBox(
            height: 6,
            child: ColoredBox(
              color: scheme.surfaceContainerHighest,
              child: FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: fraction.clamp(0.0, 1.0),
                child: ColoredBox(color: scheme.primary),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// The time between counted replies, which Time on Air divides by.
  late final _coveredMs = slots.fold(0, (sum, x) => sum + x.airMs);

  /// Transmit plus receive over the time between counted replies, 0 to 1.
  double? get _timeOnAir {
    // Under 5 minutes, the radio's whole-second totals make the average far
    // off.
    if (_coveredMs < const Duration(minutes: 5).inMilliseconds) return null;
    return math.min(1.0, (_tx + _rx) * 1000 / _coveredMs);
  }

  String _percent(double value) => NumberFormat.decimalPercentPattern(
    locale: locale,
    decimalDigits: 1,
  ).format(value);

  Widget airtimeTiles() {
    final use = _timeOnAir;
    return StatTileGrid(
      twoColumns: twoColumns,
      tiles: [
        StatTile(
          icon: Icons.upload,
          label: l10n.deviceInfo_transmit,
          value: hasAirtime
              ? compactDuration(l10n, Duration(seconds: _tx))
              : _na,
        ),
        StatTile(
          icon: Icons.download,
          label: l10n.deviceInfo_receive,
          value: hasAirtime
              ? compactDuration(l10n, Duration(seconds: _rx))
              : _na,
        ),
        StatTile(
          icon: Icons.data_usage,
          label: l10n.radioStats_timeOnAir,
          value: use == null ? _na : _percent(use),
          unit: use == null ? null : l10n.radioStats_averageOver(minutes),
        ),
      ],
    );
  }

  /// How long the radio had been on at the reply, once its uptime is known.
  Duration? get _uptime {
    final s = stats;
    final start = startedAt;
    if (s == null || start == null) return null;
    return s.receivedAt.difference(start);
  }

  String? get uptimeText => switch (_uptime) {
    final up? => l10n.radioStats_sinceStartDescription(
      compactDuration(l10n, up),
    ),
    null => null,
  };

  Widget sinceStartTiles() {
    final s = stats;
    final up = _uptime;
    double? use;
    if (s != null && up != null && up.inSeconds > 0) {
      // More time on air than time on means a wrong uptime (such as after
      // the radio's 32-bit millisecond clock wraps at 49.7 days); a wrong
      // uptime that is still longer isn't caught.
      final onAir = s.txAirSecs + s.rxAirSecs;
      use = onAir > up.inSeconds ? null : onAir / up.inSeconds;
    }
    return StatTileGrid(
      twoColumns: twoColumns,
      tiles: [
        StatTile(
          icon: Icons.upload,
          label: l10n.deviceInfo_transmit,
          value: s == null
              ? _na
              : compactDuration(l10n, Duration(seconds: s.txAirSecs)),
        ),
        StatTile(
          icon: Icons.download,
          label: l10n.deviceInfo_receive,
          value: s == null
              ? _na
              : compactDuration(l10n, Duration(seconds: s.rxAirSecs)),
        ),
        StatTile(
          icon: Icons.data_usage,
          label: l10n.radioStats_timeOnAir,
          value: use == null ? _na : _percent(use),
          unit: use == null ? null : l10n.radioStats_averageSinceStart,
        ),
      ],
    );
  }

  Widget airtimeChart() {
    final groups = [
      for (final m in _byMinute)
        m == null
            ? null
            : [
                m.fold(0, (sum, s) => sum + s.txSecs),
                m.fold(0, (sum, s) => sum + s.rxSecs),
              ],
    ];
    return RadioStatsChartCard(
      height: 136,
      semanticLabel: [
        l10n.radioStats_airtimeChart(span),
        if (hasAirtime) l10n.radioStats_airtimeTotals(_tx, _rx),
      ].join('. '),
      waiting: !hasAirtime,
      painter: RadioStatsBarPainter(
        groups: groups,
        colors: [scheme.primary, _second],
        minTop: 2,
        style: RadioStatsChartStyle.of(
          context,
          unit: l10n.radioStats_axisSecondsPerMinute,
          span: RadioStatsHistory.slotLength * window.length,
        ),
        waiting: !hasAirtime,
      ),
      legend: [
        RadioStatsLegendItem(
          color: scheme.primary,
          swatch: const Size(10, 10),
          label: l10n.deviceInfo_transmit,
        ),
        RadioStatsLegendItem(
          color: _second,
          swatch: const Size(10, 10),
          label: l10n.deviceInfo_receive,
        ),
      ],
    );
  }
}
