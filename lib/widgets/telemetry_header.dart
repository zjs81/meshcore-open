import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../helpers/contact_ui.dart';
import '../l10n/contact_localization.dart';
import '../l10n/l10n.dart';
import '../services/telemetry_session.dart';
import '../theme/mesh_theme.dart';
import 'mesh_nav_tile.dart';
import 'mesh_ui.dart';
import 'settings_reveal.dart';

/// "14:32:17" today, else the date and time.
String telemetryTimeText(BuildContext context, DateTime time) {
  final locale = Localizations.localeOf(context).toString();
  if (DateUtils.isSameDay(time, DateTime.now())) {
    return DateFormat.Hms(locale).format(time);
  }
  return context.l10n.deviceInfo_dayTime(
    DateFormat.MMMd(locale).format(time),
    DateFormat.Hm(locale).format(time),
  );
}

/// The top card of Telemetry and History: the node, when it last answered,
/// and one Autorefresh row. A tap on the row opens Interval, Requests and
/// Start under it; it is closed each time Telemetry opens. While a run goes
/// on, the row's icon turns and the row shows the request count.
class TelemetryHeaderCard extends StatefulWidget {
  final TelemetrySession session;

  const TelemetryHeaderCard({super.key, required this.session});

  @override
  State<TelemetryHeaderCard> createState() => _TelemetryHeaderCardState();
}

class _TelemetryHeaderCardState extends State<TelemetryHeaderCard> {
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    widget.session.addListener(_onSession);
    _onSession();
  }

  @override
  void dispose() {
    widget.session.removeListener(_onSession);
    _tick?.cancel();
    super.dispose();
  }

  // Counts down to the next autorefresh request once a second.
  void _onSession() {
    final waiting = widget.session.autoNextAt != null;
    if (waiting && _tick == null) {
      _tick = Timer.periodic(const Duration(seconds: 1), (_) {
        // Not under another page.
        if (mounted && TickerMode.valuesOf(context).enabled) setState(() {});
      });
    } else if (!waiting) {
      _tick?.cancel();
      _tick = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final session = widget.session;
    final connector = context.watch<MeshCoreConnector>();
    final contact = session.liveContact;
    final latest = session.latest;
    final secondary = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );

    return MeshCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              children: [
                Icon(
                  contactTypeIcon(contact.type),
                  size: 24,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        contact.displayName,
                        style: meshTileTitleStyle(theme),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        [
                          contact.typeLabel(l10n),
                          if (latest != null)
                            l10n.telemetry_updated(
                              telemetryTimeText(context, latest.time),
                            ),
                        ].join(' · '),
                        style: secondary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, indent: 16),
          _AutoRow(session: session, connected: connector.isConnected),
        ],
      ),
    );
  }
}

/// Autorefresh as a section that opens. The row shows the saved settings,
/// or the request count during a run, when its icon turns; a tap opens or
/// closes what is under it: Interval and Requests (greyed during a run,
/// when they can't change), a bar for the run, and Start or Stop.
class _AutoRow extends StatelessWidget {
  final TelemetrySession session;
  final bool connected;

  const _AutoRow({required this.session, required this.connected});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final running = session.autoRunning;
    final open = session.autoOpen;
    final title = Text(
      l10n.common_autoRefresh,
      style: meshTileTitleStyle(theme),
    );

    final String subtitle;
    if (running) {
      final nextAt = session.autoNextAt;
      // A request is out, or the next one waits for its turn.
      final state = nextAt == null
          ? l10n.telemetry_autoWaiting
          : l10n.telemetry_autoNext(
              (nextAt.difference(DateTime.now()).inMilliseconds / 1000)
                  .ceil()
                  .clamp(0, 999)
                  .toInt(),
            );
      subtitle = [
        l10n.telemetry_autoProgress(session.autoAttempt, session.autoTotal),
        state,
      ].join(' · ');
    } else {
      subtitle = l10n.telemetry_autoSummary(session.interval, session.quantity);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MergeSemantics(
          child: Semantics(
            button: true,
            expanded: open,
            child: InkWell(
              onTap: () => session.setAutoOpen(!open),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final arrow = Icon(
                      open ? Icons.expand_less : Icons.expand_more,
                      size: 24,
                      color: scheme.onSurfaceVariant,
                    );
                    final label = Row(
                      children: [
                        _TurningIcon(turning: running),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              title,
                              const SizedBox(height: 2),
                              Text(
                                subtitle,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                    // At large text the arrow moves under the text.
                    final scale = MediaQuery.textScalerOf(context).scale(1);
                    if (constraints.maxWidth / scale < 200) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          label,
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: arrow,
                          ),
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: label),
                        const SizedBox(width: 8),
                        arrow,
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        // Stays after the run and with the section closed, until a reply.
        if (session.autoLastFailed)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              children: [
                SizedBox(
                  width: 24,
                  child: Icon(
                    Icons.error_outline,
                    size: 18,
                    color: scheme.error,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    l10n.telemetry_autoNoReply,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
        RevealOnEnable(
          visible: open,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Divider(height: 1, indent: 16),
              ..._settings(context, running),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _settings(BuildContext context, bool running) {
    final l10n = context.l10n;
    final steps = TelemetrySession.intervalSteps;
    final interval = session.interval;
    final shorter = steps.lastWhere(
      (s) => s < interval,
      orElse: () => TelemetrySession.minInterval,
    );
    final longer = steps.firstWhere(
      (s) => s > interval,
      orElse: () => TelemetrySession.maxInterval,
    );
    return [
      // The settings can't change during a run.
      Opacity(
        opacity: running ? 0.5 : 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _StepperRow(
              icon: Icons.timer_outlined,
              title: l10n.common_interval,
              value: l10n.telemetry_intervalValue(interval),
              lessTooltip: l10n.telemetry_shorterInterval,
              moreTooltip: l10n.telemetry_longerInterval,
              onLess: !running && interval > TelemetrySession.minInterval
                  ? () => session.setInterval(shorter)
                  : null,
              onMore: !running && interval < TelemetrySession.maxInterval
                  ? () => session.setInterval(longer)
                  : null,
              onEdit: running
                  ? null
                  : () async {
                      final value = await _askNumber(
                        context,
                        title: l10n.common_interval,
                        initial: interval,
                        min: TelemetrySession.minInterval,
                        max: TelemetrySession.maxInterval,
                      );
                      if (value != null) session.setInterval(value);
                    },
            ),
            const Divider(height: 1, indent: 16),
            _StepperRow(
              icon: Icons.repeat,
              title: l10n.telemetry_requests,
              value: '${session.quantity}',
              lessTooltip: l10n.telemetry_fewerRequests,
              moreTooltip: l10n.telemetry_moreRequests,
              onLess:
                  !running && session.quantity > TelemetrySession.minQuantity
                  ? () => session.setQuantity(session.quantity - 1)
                  : null,
              onMore:
                  !running && session.quantity < TelemetrySession.maxQuantity
                  ? () => session.setQuantity(session.quantity + 1)
                  : null,
              onEdit: running
                  ? null
                  : () async {
                      final value = await _askNumber(
                        context,
                        title: l10n.telemetry_requests,
                        initial: session.quantity,
                        min: TelemetrySession.minQuantity,
                        max: TelemetrySession.maxQuantity,
                      );
                      if (value != null) session.setQuantity(value);
                    },
            ),
          ],
        ),
      ),
      if (running)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: LinearProgressIndicator(
            // Requests that have ended.
            value:
                (session.autoAttempt - (session.loading ? 1 : 0)) /
                session.autoTotal,
            borderRadius: BorderRadius.circular(MeshRadii.pill),
            semanticsLabel: l10n.common_autoRefresh,
          ),
        ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: running
            ? OutlinedButton.icon(
                onPressed: session.stopAuto,
                icon: const Icon(Icons.stop, size: 18),
                label: Text(l10n.telemetry_stop),
              )
            : FilledButton.icon(
                // Not while a request the user started is out.
                onPressed: connected && !session.loading
                    ? session.startAuto
                    : null,
                icon: const Icon(Icons.play_arrow, size: 18),
                label: Text(l10n.telemetry_start),
              ),
      ),
    ];
  }
}

/// The Autorefresh icon. During a run it turns, in the primary colour;
/// with animations turned off it only changes colour.
class _TurningIcon extends StatefulWidget {
  final bool turning;

  const _TurningIcon({required this.turning});

  @override
  State<_TurningIcon> createState() => _TurningIconState();
}

class _TurningIconState extends State<_TurningIcon> {
  // Steps on a timer, not a Ticker, as PulseDot does (issue #202).
  static const Duration _stepInterval = Duration(milliseconds: 100);
  static const int _stepsPerTurn = 30;

  Timer? _timer;
  int _step = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateTimer();
  }

  @override
  void didUpdateWidget(_TurningIcon old) {
    super.didUpdateWidget(old);
    _updateTimer();
  }

  void _updateTimer() {
    if (!widget.turning) _step = 0;
    if (widget.turning &&
        TickerMode.valuesOf(context).enabled &&
        !MediaQuery.disableAnimationsOf(context)) {
      _timer ??= Timer.periodic(_stepInterval, (_) {
        setState(() => _step = (_step + 1) % _stepsPerTurn);
      });
    } else {
      _timer?.cancel();
      _timer = null;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Transform.rotate(
      angle: 2 * math.pi * _step / _stepsPerTurn,
      child: Icon(
        Icons.autorenew,
        size: 24,
        color: widget.turning ? scheme.primary : scheme.onSurfaceVariant,
      ),
    );
  }
}

/// A number with - and + buttons; a tap on the number types any value.
class _StepperRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String lessTooltip;
  final String moreTooltip;
  final VoidCallback? onLess;
  final VoidCallback? onMore;
  final VoidCallback? onEdit;

  const _StepperRow({
    required this.icon,
    required this.title,
    required this.value,
    required this.lessTooltip,
    required this.moreTooltip,
    required this.onLess,
    required this.onMore,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final controls = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.remove),
          tooltip: lessTooltip,
          onPressed: onLess,
        ),
        Semantics(
          button: true,
          enabled: onEdit != null,
          label: '$title: $value',
          onTap: onEdit,
          excludeSemantics: true,
          child: InkWell(
            onTap: onEdit,
            borderRadius: BorderRadius.circular(MeshRadii.sm),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 64, minHeight: 48),
              child: Center(
                widthFactor: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    value,
                    style:
                        MeshTheme.mono(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: scheme.onSurface,
                        ).copyWith(
                          decoration: TextDecoration.underline,
                          decorationStyle: TextDecorationStyle.dotted,
                          decorationColor: scheme.outline,
                        ),
                  ),
                ),
              ),
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.add),
          tooltip: moreTooltip,
          onPressed: onMore,
        ),
      ],
    );
    final label = Row(
      children: [
        Icon(icon, size: 24, color: scheme.onSurfaceVariant),
        const SizedBox(width: 16),
        Flexible(child: Text(title, style: meshTileTitleStyle(theme))),
      ],
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // At large text the buttons move under the title.
          final scale = MediaQuery.textScalerOf(context).scale(1);
          if (constraints.maxWidth / scale < 300) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(padding: const EdgeInsets.only(top: 8), child: label),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: controls,
                ),
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: label),
              controls,
            ],
          );
        },
      ),
    );
  }
}

/// A number from [min] to [max], or null when cancelled.
Future<int?> _askNumber(
  BuildContext context, {
  required String title,
  required int initial,
  required int min,
  required int max,
}) => showDialog<int>(
  context: context,
  builder: (_) =>
      _NumberDialog(title: title, initial: initial, min: min, max: max),
);

class _NumberDialog extends StatefulWidget {
  final String title;
  final int initial;
  final int min;
  final int max;

  const _NumberDialog({
    required this.title,
    required this.initial,
    required this.min,
    required this.max,
  });

  @override
  State<_NumberDialog> createState() => _NumberDialogState();
}

class _NumberDialogState extends State<_NumberDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: '${widget.initial}',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int? get _value {
    final parsed = int.tryParse(_controller.text);
    return parsed != null && parsed >= widget.min && parsed <= widget.max
        ? parsed
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final value = _value;
    final range = l10n.telemetry_valueRange(widget.min, widget.max);
    void submit() {
      if (value != null) Navigator.pop(context, value);
    }

    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          helperText: range,
          errorText: value != null || _controller.text.isEmpty ? null : range,
        ),
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.common_cancel),
        ),
        FilledButton(
          onPressed: value == null ? null : submit,
          child: Text(l10n.common_ok),
        ),
      ],
    );
  }
}
