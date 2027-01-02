import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../helpers/telemetry_values.dart';
import '../l10n/l10n.dart';
import '../models/app_settings.dart';
import '../services/app_settings_service.dart';
import '../services/telemetry_session.dart';
import 'adaptive_app_bar_title.dart';
import 'radio_disconnected_banner.dart';
import 'routing_sheet.dart';
import 'sync_progress_overlay.dart';
import 'telemetry_header.dart';
import 'telemetry_profile_sheet.dart';

// Parts shared by Telemetry and its History page.

/// The [TelemetryFormat] for the current settings.
TelemetryFormat telemetryFormatOf(BuildContext context, String nodeKeyHex) {
  final settings = context.watch<AppSettingsService>();
  return TelemetryFormat(
    l10n: context.l10n,
    imperial: settings.settings.unitSystem == UnitSystem.imperial,
    batteryChemistry: settings.batteryChemistryForRepeater(nodeKeyHex),
    materialLocalizations: MaterialLocalizations.of(context),
  );
}

/// Telemetry and History share this frame: the top bar that moves
/// for every request, refresh, the offline banner and the header card. The
/// page rebuilds it when the session changes.
class TelemetryPageScaffold extends StatelessWidget {
  final TelemetrySession session;
  final String title;
  final bool isMain;
  final List<Widget> children;

  const TelemetryPageScaffold({
    super.key,
    required this.session,
    required this.title,
    required this.children,
    this.isMain = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final connector = context.watch<MeshCoreConnector>();
    final contact = session.liveContact;
    final canRefresh =
        connector.isConnected && !session.loading && !session.autoRunning;
    return Scaffold(
      appBar: AppBar(
        title: AdaptiveAppBarTitle(title),
        centerTitle: true,
        // Moves for every request, autorefresh included.
        bottom: SyncProgressAppBarBottom(busy: session.barBusy),
        actions: [
          if (isMain && !session.isSelf)
            IconButton(
              icon: Icon(
                contact.pathOverride == -1 ? Icons.waves : Icons.route,
              ),
              tooltip: l10n.repeater_routingMode,
              onPressed: () =>
                  ContactRoutingSheet.show(context, contact: contact),
            ),
          if (isMain)
            IconButton(
              icon: const Icon(Icons.label_outline),
              tooltip: l10n.telemetryProfile_title,
              onPressed: () => showTelemetryProfileSheet(
                context,
                contactKeyHex: session.contact.publicKeyHex,
              ),
            ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: l10n.repeater_refresh,
            onPressed: canRefresh ? session.refresh : null,
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          // Pulling asks again even while a request is out.
          onRefresh: () => connector.isConnected && !session.autoRunning
              ? session.refresh()
              : Future.value(),
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              const RadioDisconnectedBanner(),
              const SizedBox(height: 8),
              TelemetryHeaderCard(session: session),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}
