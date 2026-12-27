import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/widgets/battery_indicator.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import 'connect_sheet.dart';
import 'radio_stats_entry.dart';
import 'snr_indicator.dart';

class AppBarTitle extends StatelessWidget {
  final String title;
  final Widget? leading;
  final Widget? trailing;
  final bool indicators;
  final bool showBatteryIndicator;
  final bool subtitle;
  const AppBarTitle(
    this.title, {
    this.leading,
    this.trailing,
    this.indicators = true,
    this.showBatteryIndicator = true,
    this.subtitle = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final connector = context.watch<MeshCoreConnector>();
    final selfName = connector.selfName;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.hasBoundedWidth
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final compact = availableWidth < 170;
        final connected = connector.isConnected;
        final offlineName = connector.lastRadioName;
        final subtitleText = !subtitle || compact
            ? null
            : connected
            ? selfName
            : offlineName != null && offlineName.isNotEmpty
            ? context.l10n.appBar_offlineSubtitle(offlineName)
            : context.l10n.appBar_offline;
        final showBattery = showBatteryIndicator && availableWidth >= 80;
        final showSnr = availableWidth >= 110;
        final showRadioStats = availableWidth >= 220;
        final showIndicators =
            connected && (showBattery || showSnr) && indicators;
        final showConnect = !connected && indicators;

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            leading ?? const SizedBox.shrink(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  if (subtitleText != null)
                    Text(
                      subtitleText,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            if (showIndicators) const SizedBox(width: 6),
            if (showIndicators)
              // The signal text shortens first, so the title keeps its room.
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: math.min(
                    availableWidth - 6,
                    math.max(104, availableWidth * 0.6),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (showBattery) BatteryIndicator(connector: connector),
                    if (showSnr)
                      Flexible(child: SNRIndicator(connector: connector)),
                    if (showRadioStats && connector.supportsCompanionRadioStats)
                      const RadioStatsIconButton(compact: true),
                  ],
                ),
              ),
            if (showConnect) const SizedBox(width: 6),
            if (showConnect) ConnectButton(iconOnly: availableWidth < 220),
            trailing ?? const SizedBox.shrink(),
          ],
        );
      },
    );
  }
}
