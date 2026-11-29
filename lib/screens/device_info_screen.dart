import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/cayenne_lpp.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../models/app_settings.dart';
import '../models/companion_radio_stats.dart';
import '../services/app_settings_service.dart';
import '../storage/last_radio_store.dart';
import '../theme/mesh_theme.dart';
import '../utils/radio_actions.dart';
import '../utils/platform_info.dart';
import '../utils/radio_guard.dart';
import '../utils/route_transitions.dart';
import '../utils/share_origin.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/chat_day_separator.dart';
import '../widgets/mesh_nav_tile.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/node_info_sheet.dart';
import '../widgets/radio_disconnected_banner.dart';
import '../widgets/radio_stats_entry.dart';
import '../widgets/sync_progress_overlay.dart';
import 'about_screen.dart';
import 'channels_screen.dart';
import 'contacts_screen.dart';
import 'node_name_screen.dart';
import 'privacy_settings_screen.dart';
import 'radio_settings_screen.dart';
import 'share_contact_screen.dart';
import 'telemetry_screen.dart';

/// The radio's name: the connected one, else the one last connected.
String _deviceName(MeshCoreConnector c) => c.isConnected
    ? c.deviceDisplayName
    : c.lastRadioName ?? c.deviceDisplayName;

/// Full public key hex of the radio named by [_deviceName], if known.
String? _deviceKey(MeshCoreConnector c) {
  if (c.isConnected) return c.selfPublicKey == null ? null : c.selfPublicKeyHex;
  final key = c.lastRadio?.publicKeyHex;
  return key == null || key.isEmpty ? null : key;
}

/// Icon and name of the current link, or of the last one while offline.
/// Null in review mode or when unknown.
(IconData, String)? _link(AppLocalizations l10n, MeshCoreConnector c) {
  final transport = c.isConnected
      ? c.activeTransport
      : switch (c.lastRadio?.transport) {
          LastRadio.transportBle => MeshCoreTransportType.bluetooth,
          LastRadio.transportUsb => MeshCoreTransportType.usb,
          LastRadio.transportTcp => MeshCoreTransportType.tcp,
          _ => null,
        };
  return switch (transport) {
    MeshCoreTransportType.bluetooth => (
      Icons.bluetooth,
      l10n.connectionChoiceBluetoothLabel,
    ),
    MeshCoreTransportType.usb => (Icons.usb, l10n.connectionChoiceUsbLabel),
    MeshCoreTransportType.tcp => (Icons.lan, l10n.connectionChoiceTcpLabel),
    _ => null,
  };
}

/// Bluetooth address, USB port or TCP endpoint of the link in [_link].
/// On iOS and macOS the Bluetooth address is an ID from the system.
String? _linkAddress(MeshCoreConnector c) {
  final radio = c.lastRadio;
  final address = c.isConnected
      ? switch (c.activeTransport) {
          MeshCoreTransportType.bluetooth => c.deviceId,
          MeshCoreTransportType.usb =>
            c.activeUsbPortDisplayLabel ?? c.activeUsbPort,
          MeshCoreTransportType.tcp => c.activeTcpEndpoint,
          MeshCoreTransportType.review => null,
        }
      : radio == null
      ? null
      : radio.canReconnectTcp
      ? '${radio.tcpHost}:${radio.tcpPort}'
      : radio.transport == LastRadio.transportBle
      ? radio.bleRemoteId
      : null;
  return address == null || address.isEmpty ? null : address;
}

bool _isBluetoothLink(MeshCoreConnector c) =>
    c.isConnected && c.activeTransport == MeshCoreTransportType.bluetooth;

/// "3d 4h", "2h 28m", "5m 12s" or "42s".
String _compactDuration(AppLocalizations l10n, Duration duration) {
  final d = duration.isNegative ? Duration.zero : duration;
  if (d.inDays >= 1) {
    return l10n.deviceInfo_durationDays(d.inDays, d.inHours % 24);
  }
  if (d.inHours >= 1) {
    return l10n.deviceInfo_durationHours(d.inHours, d.inMinutes % 60);
  }
  if (d.inMinutes >= 1) {
    return l10n.deviceInfo_durationMinutes(d.inMinutes, d.inSeconds % 60);
  }
  return l10n.deviceInfo_durationSeconds(d.inSeconds);
}

/// [formatChatTime] with seconds.
String _timeWithSeconds(BuildContext context, DateTime time) {
  final locale = Localizations.localeOf(context).toString();
  final format = MediaQuery.alwaysUse24HourFormatOf(context)
      ? DateFormat.Hms(locale)
      : DateFormat.jms(locale);
  return format.format(time);
}

/// "2s behind", "2s ahead" or "In sync", for radio clock minus phone clock.
String _clockText(AppLocalizations l10n, Duration offset) {
  final seconds = (offset.inMilliseconds / 1000).round();
  if (seconds == 0) return l10n.deviceInfo_clockInSync;
  final amount = _compactDuration(l10n, Duration(seconds: seconds.abs()));
  return seconds < 0
      ? l10n.deviceInfo_clockBehind(amount)
      : l10n.deviceInfo_clockAhead(amount);
}

String _onOff(AppLocalizations l10n, bool on) =>
    on ? l10n.deviceInfo_on : l10n.deviceInfo_off;

/// Storage is reported with the battery and never cleared, so it is only
/// trusted while connected.
bool _storageKnown(MeshCoreConnector c) =>
    c.isConnected &&
    (c.storageUsedKb ?? -1) >= 0 &&
    (c.storageTotalKb ?? 0) > 0;

String? _locationText(MeshCoreConnector c) {
  final lat = c.selfLatitude;
  final lon = c.selfLongitude;
  if (lat == null || lon == null || (lat == 0 && lon == 0)) return null;
  return '${lat.toStringAsFixed(5)}, ${lon.toStringAsFixed(5)}';
}

/// The Device Info row in Settings. Opens [DeviceInfoScreen].
class DeviceInfoSettingsRow extends StatelessWidget {
  final MeshCoreConnector connector;

  const DeviceInfoSettingsRow({super.key, required this.connector});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return MergeSemantics(
      child: Semantics(
        button: true,
        hint: context.l10n.settings_deviceInfo,
        child: InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const DeviceInfoScreen()),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Row(
              children: [
                Icon(
                  Icons.router_outlined,
                  size: 24,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 16),
                Expanded(child: _DeviceSummary(connector)),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right,
                  size: 24,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Name, when it was last connected (offline), and the status and link
/// chips. Shared by the Settings row and the page header, which centres it
/// and shows the name at the size of the tile values.
class _DeviceSummary extends StatelessWidget {
  final MeshCoreConnector connector;
  final bool header;

  const _DeviceSummary(this.connector, {this.header = false});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final connected = connector.isConnected;
    final savedAt = connected ? null : connector.lastRadio?.savedAt;
    final link = _link(l10n, connector);
    final chipColor = connected ? scheme.primary : scheme.onSurfaceVariant;
    return Column(
      crossAxisAlignment: header
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          _deviceName(connector),
          textAlign: header ? TextAlign.center : null,
          style: MeshTheme.mono(
            fontSize: header ? 20 : 16,
            fontWeight: FontWeight.w700,
            color: scheme.onSurface,
          ),
        ),
        if (savedAt != null) ...[
          const SizedBox(height: 2),
          Text(
            DateTime.now().difference(savedAt).inSeconds < 60
                ? l10n.deviceInfo_lastConnectedJustNow
                : l10n.deviceInfo_lastConnectedAgo(
                    formatNodeLastSeen(l10n, savedAt),
                  ),
            textAlign: header ? TextAlign.center : null,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 6),
        Wrap(
          alignment: header ? WrapAlignment.center : WrapAlignment.start,
          spacing: 6,
          runSpacing: 6,
          children: [
            StatusChip(
              label: connected
                  ? l10n.common_connected
                  : l10n.common_disconnected,
              color: chipColor,
              pulse: connected,
            ),
            if (link != null)
              StatusChip(icon: link.$1, label: link.$2, color: chipColor),
          ],
        ),
      ],
    );
  }
}

/// Everything known about the companion radio, offline too.
class DeviceInfoScreen extends StatefulWidget {
  const DeviceInfoScreen({super.key});

  @override
  State<DeviceInfoScreen> createState() => _DeviceInfoScreenState();
}

class _DeviceInfoScreenState extends State<DeviceInfoScreen> {
  late final MeshCoreConnector _connector;
  StreamSubscription<Uint8List>? _frames;
  Timer? _tick;

  /// [MeshCoreConnector.connectedAt] of the link the requests went out on.
  DateTime? _askedFor;
  int? _rssi;
  List<Map<String, dynamic>>? _telemetry;
  bool _showPin = false;
  String? _appVersion;
  bool _reloading = false;
  bool _syncingTime = false;
  bool _rebooting = false;

  /// Set by the timer while another page or the background hides the page.
  bool _hidden = false;

  @override
  void initState() {
    super.initState();
    _connector = context.read<MeshCoreConnector>();
    _frames = _connector.receivedFrames.listen(_onFrame);
    _connector.addListener(_askOnConnect);
    // Moves the times on each second and re-reads the signal and noise floor
    // every 10 s. Idle while another page or the background hides it, then
    // asks again as when it opens.
    var ticks = 0;
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      final state = WidgetsBinding.instance.lifecycleState;
      final away =
          state != null &&
          state != AppLifecycleState.resumed &&
          state != AppLifecycleState.inactive;
      // TickerMode is off under another page, not under a dialog.
      if (away || !TickerMode.valuesOf(context).enabled) {
        _hidden = true;
        return;
      }
      if (_hidden) {
        _hidden = false;
        ticks = 0;
        if (_connector.isConnected &&
            _connector.selfPublicKey != null &&
            !_reloading &&
            !_syncingTime &&
            !_rebooting) {
          unawaited(_ask());
        }
      } else if (++ticks % 10 == 0) {
        // Only a radio that answered: v1.10 reports the same version code
        // as v1.11 but has no stats.
        if (_connector.latestRadioStats != null) {
          unawaited(_connector.requestRadioStats());
        }
        unawaited(_readRssi());
      } else {
        setState(() {});
      }
    });
    _askOnConnect();
    unawaited(_loadAppVersion());
  }

  @override
  void dispose() {
    _connector.removeListener(_askOnConnect);
    _frames?.cancel();
    _tick?.cancel();
    super.dispose();
  }

  Future<void> _loadAppVersion() async {
    try {
      final version = await loadAppVersionLabel();
      if (mounted) setState(() => _appVersion = version);
    } catch (_) {}
  }

  /// Asks the radio for the values only this page shows, once per link,
  /// as soon as the radio has identified itself.
  void _askOnConnect() {
    final c = _connector;
    final link = c.connectedAt;
    if (!c.isConnected || c.selfPublicKey == null || link == null) return;
    if (link == _askedFor) return;
    _askedFor = link;
    _rssi = null;
    _telemetry = null;
    // Hidden, it asks when seen again.
    if (!_hidden) unawaited(_ask());
  }

  Future<void> _ask() async {
    final c = _connector;
    _showPin = false;
    await c.requestCoreStats();
    await c.requestDeviceTime();
    await c.requestRadioStats();
    try {
      await c.sendFrame(buildSendTelemetryReq(null));
    } catch (_) {}
    await _readRssi();
  }

  Future<void> _readRssi() async {
    final rssi = await _connector.readBleRssi();
    if (mounted) setState(() => _rssi = rssi);
  }

  /// Asks the radio again for everything on the page.
  Future<void> _reload() async {
    setState(() => _reloading = true);
    try {
      await _connector.refreshDeviceInfo();
      await _ask();
    } catch (_) {
      // A link that drops mid-way shows as offline.
    } finally {
      // However fast the sends, let a frame draw the bar first.
      await WidgetsBinding.instance.endOfFrame;
      if (mounted) setState(() => _reloading = false);
    }
  }

  Future<void> _syncTime() async {
    if (_syncingTime ||
        _rebooting ||
        _reloading ||
        !ensureRadioConnected(context)) {
      return;
    }
    setState(() => _syncingTime = true);
    await syncRadioTime(context, _connector);
    // Reads the radio clock back, so the page shows the result.
    await _connector.requestDeviceTime();
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) setState(() => _syncingTime = false);
  }

  Future<void> _reboot() async {
    if (_rebooting || _syncingTime || _reloading) return;
    if (!await confirmRadioReboot(context, _connector) || !mounted) return;
    // No reply comes; busy until the radio drops off, at most 15 s.
    setState(() => _rebooting = true);
    await waitForConnector(
      _connector,
      () => !_connector.isConnected,
      timeout: const Duration(seconds: 15),
    );
    if (mounted) setState(() => _rebooting = false);
  }

  /// Self telemetry: [code][reserved][key prefix x6][Cayenne LPP...].
  void _onFrame(Uint8List frame) {
    if (frame.length < 8 || frame[0] != pushCodeTelemetryResponse) return;
    final key = _connector.selfPublicKey;
    if (key == null || key.length < 6) return;
    if (!listEquals(key.sublist(0, 6), frame.sublist(2, 8))) return;
    final parsed = CayenneLpp.parseByChannel(frame.sublist(8));
    if (mounted) setState(() => _telemetry = parsed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.watch<MeshCoreConnector>();
    final imperial = context.select<AppSettingsService, bool>(
      (s) => s.settings.unitSystem == UnitSystem.imperial,
    );
    // Detail columns: two side by side unless the text is large for the
    // width (about 1.5x on a phone, 1.3x on a 320dp one).
    final two =
        (MediaQuery.sizeOf(context).width - 32) /
            MediaQuery.textScalerOf(context).scale(1) >=
        240;
    final connected = c.isConnected;
    final stats = connected && c.supportsCompanionRadioStats
        ? c.latestRadioStats
        : null;
    final busy = _reloading || _syncingTime || _rebooting;
    return Scaffold(
      appBar: AppBar(
        title: AdaptiveAppBarTitle(l10n.settings_deviceInfo),
        centerTitle: true,
        bottom: SyncProgressAppBarBottom(busy: busy),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: l10n.repeater_refresh,
            onPressed: connected && !busy ? _reload : null,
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
            _header(c),
            SectionHeader(l10n.settings_infoStatus),
            _TileGrid(tiles: _statusTiles(context, c, stats), twoColumns: two),
            ..._section(l10n.deviceInfo_device, _deviceCells(context, c), two),
            ..._section(
              l10n.deviceInfo_connection,
              _connectionCells(context, c),
              two,
            ),
            if (connected)
              ..._section(
                l10n.contact_telemetry,
                _telemetryCells(context, imperial),
                two,
                description: l10n.deviceInfo_telemetryDescription,
                tail: MeshNavTile(
                  icon: Icons.thermostat_outlined,
                  title: l10n.contact_telemetry,
                  onTap: () => pushSelfTelemetryScreen(context),
                ),
              ),
            if (connected)
              ..._section(
                l10n.settings_radioSettings,
                _radioCells(l10n, c),
                two,
                tail: MeshNavTile(
                  icon: Icons.radio,
                  title: l10n.settings_radioSettings,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => RadioSettingsScreen(connector: c),
                    ),
                  ),
                ),
              ),
            if (stats != null)
              ..._section(
                l10n.radioStats_sectionAirtime,
                [
                  _Cell(
                    l10n.deviceInfo_transmit,
                    _compactDuration(l10n, Duration(seconds: stats.txAirSecs)),
                  ),
                  _Cell(
                    l10n.deviceInfo_receive,
                    _compactDuration(l10n, Duration(seconds: stats.rxAirSecs)),
                  ),
                ],
                two,
                description: l10n.deviceInfo_airtimeDescription,
                tail: MeshNavTile(
                  icon: Icons.sensors_outlined,
                  title: l10n.radioStats_settingsTile,
                  onTap: () => pushCompanionRadioStatsScreen(context),
                ),
              ),
            if (connected)
              ..._section(
                l10n.deviceInfo_privacy,
                [
                  _Cell(l10n.settings_multiAck, _onOff(l10n, c.multiAcks != 0)),
                  _Cell(
                    l10n.settings_advertLocation,
                    _onOff(l10n, c.advertLocationPolicy != 0),
                  ),
                  if (_locationText(c) case final location?)
                    _Cell(l10n.settings_location, location, wide: true),
                ],
                two,
                tail: MeshNavTile(
                  icon: Icons.visibility_off_outlined,
                  title: l10n.settings_privacy,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const PrivacySettingsScreen(),
                    ),
                  ),
                ),
              ),
            SectionHeader(l10n.deviceInfo_asText),
            MeshCard(
              padding: EdgeInsets.zero,
              child: MeshNavTile(
                icon: Icons.notes,
                title: l10n.deviceInfo_viewAsText,
                onTap: () {
                  // Made here, not in the builder, which runs again whenever
                  // the app redraws.
                  final now = DateTime.now();
                  final report = _report(context, now);
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => _DeviceInfoTextScreen(
                        report: report,
                        generatedAt: now,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(MeshCoreConnector c) {
    final key = _deviceKey(c);
    final summary = Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: _DeviceSummary(c, header: true),
    );
    return MeshCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Opens Node Name, like the Settings row; no chevron, so the
          // centred name and chips stay centred.
          if (c.isConnected)
            MergeSemantics(
              child: Semantics(
                button: true,
                hint: context.l10n.settings_nodeName,
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const NodeNameScreen(),
                    ),
                  ),
                  child: summary,
                ),
              ),
            )
          else
            summary,
          if (key != null) ...[
            const Divider(height: 1),
            _KeyRow(name: _deviceName(c), publicKeyHex: key),
          ],
        ],
      ),
    );
  }

  List<Widget> _section(
    String label,
    List<_Cell> cells,
    bool twoColumns, {
    String? description,
    Widget? tail,
  }) {
    if (cells.isEmpty && tail == null) return const [];
    return [
      SectionHeader(label, description: description),
      _DetailCard(cells: cells, twoColumns: twoColumns, tail: tail),
    ];
  }

  List<Widget> _statusTiles(
    BuildContext context,
    MeshCoreConnector c,
    CompanionRadioStats? stats,
  ) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final grouped = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    );
    final connected = c.isConnected;
    final percent = connected ? c.batteryPercent : null;
    final millivolts = connected ? c.batteryMillivolts : null;
    final low = percent != null && percent <= 15;
    final now = DateTime.now();
    final startedAt = connected ? c.radioStartedAt : null;
    final connectedAt = connected ? c.connectedAt : null;
    return [
      StatTile(
        icon: percent == null
            ? Icons.battery_unknown
            : low
            ? Icons.battery_alert
            : Icons.battery_full,
        color: low ? scheme.tertiary : null,
        label: l10n.settings_infoBattery,
        onTap: connected ? () => pushSelfTelemetryScreen(context) : null,
        hint: l10n.contact_telemetry,
        value: percent == null
            ? l10n.common_notAvailable
            : l10n.common_percentValue(percent),
        unit: percent == null || millivolts == null
            ? null
            : l10n.deviceInfo_volts((millivolts / 1000).toStringAsFixed(2)),
      ),
      if (stats != null)
        StatTile(
          icon: Icons.noise_aware,
          label: l10n.deviceInfo_noiseFloor,
          value: l10n.deviceInfo_dbm(stats.noiseFloorDbm),
          onTap: () => pushCompanionRadioStatsScreen(context),
          hint: l10n.radioStats_settingsTile,
        ),
      StatTile(
        icon: Icons.group,
        label: l10n.contacts_title,
        value: grouped.format(c.contacts.length),
        unit: connected
            ? l10n.deviceInfo_ofMax(grouped.format(c.maxContacts))
            : null,
        // Switches to the tab, as the bottom bar does.
        onTap: () => Navigator.of(context).pushAndRemoveUntil(
          buildQuickSwitchRoute<void>(
            const ContactsScreen(hideBackButton: true),
          ),
          (_) => false,
        ),
      ),
      StatTile(
        icon: Icons.forum,
        label: l10n.channels_title,
        value: grouped.format(c.channels.length),
        unit: connected
            ? l10n.deviceInfo_ofMax(grouped.format(c.maxChannels))
            : null,
        onTap: () => Navigator.of(context).pushAndRemoveUntil(
          buildQuickSwitchRoute<void>(
            const ChannelsScreen(hideBackButton: true),
          ),
          (_) => false,
        ),
      ),
      if (startedAt != null)
        StatTile(
          icon: Icons.restart_alt,
          label: l10n.repeater_uptime,
          value: _compactDuration(l10n, now.difference(startedAt)),
          onTap: _reboot,
          hint: l10n.settings_rebootDevice,
          busy: _rebooting,
        ),
      if (connectedAt != null)
        StatTile(
          icon: Icons.timer,
          label: l10n.common_connected,
          value: _compactDuration(l10n, now.difference(connectedAt)),
        ),
    ];
  }

  List<_Cell> _deviceCells(BuildContext context, MeshCoreConnector c) {
    final l10n = context.l10n;
    final grouped = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    );
    final offset = c.isConnected ? c.radioClockOffset : null;
    // Offline, only what was saved with the remembered radio.
    final saved = c.lastRadio;
    final model = c.isConnected ? c.manufacturerName : saved?.model;
    final firmware = c.isConnected ? c.firmwareVersionString : saved?.firmware;
    final buildDate = c.isConnected
        ? c.firmwareBuildDate
        : saved?.firmwareBuildDate;
    return [
      if (model != null) _Cell(l10n.deviceInfo_model, model, wide: true),
      if (firmware != null) _Cell(l10n.settings_infoFirmware, firmware),
      if (buildDate != null) _Cell(l10n.deviceInfo_buildDate, buildDate),
      if (_storageKnown(c))
        _Cell(
          l10n.deviceInfo_storage,
          '${grouped.format(c.storageUsedKb!)} '
          '${l10n.deviceInfo_storageOf(grouped.format(c.storageTotalKb!))}',
        ),
      if (offset != null)
        _Cell(
          l10n.deviceInfo_radioClock,
          _clockText(l10n, offset),
          sub: _timeWithSeconds(context, DateTime.now().add(offset)),
          onTap: _syncTime,
          hint: l10n.settings_syncTime,
        ),
    ];
  }

  List<_Cell> _connectionCells(BuildContext context, MeshCoreConnector c) {
    final l10n = context.l10n;
    final link = _link(l10n, c);
    final connectedAt = c.isConnected ? c.connectedAt : null;
    final savedAt = c.isConnected ? null : c.lastRadio?.savedAt;
    final bluetooth = _isBluetoothLink(c);
    final rssi = bluetooth ? _rssi : null;
    final pin = bluetooth ? c.blePin : null;
    return [
      if (link != null)
        _Cell(
          l10n.deviceInfo_link,
          link.$2,
          sub: _linkAddress(c),
          monoSub: true,
        ),
      if (connectedAt != null)
        _Cell(
          l10n.deviceInfo_connectedSince,
          // The time alone for today.
          isSameChatDay(connectedAt, DateTime.now())
              ? formatChatTime(context, connectedAt)
              : l10n.deviceInfo_dayTime(
                  formatChatDayLabel(context, connectedAt),
                  formatChatTime(context, connectedAt),
                ),
          // "42 sec", "5 min", "2 hours", "3 days 4 hours".
          sub: switch (DateTime.now().difference(connectedAt)) {
            final d when d.inDays >= 1 && d.inHours % 24 == 0 =>
              l10n.deviceInfo_forDaysOnly(d.inDays),
            final d when d.inDays >= 1 => l10n.deviceInfo_forDays(
              d.inDays,
              d.inHours % 24,
            ),
            final d when d.inHours >= 1 => l10n.deviceInfo_forHours(d.inHours),
            final d when d.inMinutes >= 1 => l10n.deviceInfo_forMinutes(
              d.inMinutes,
            ),
            final d => l10n.deviceInfo_forSeconds(math.max(0, d.inSeconds)),
          },
        ),
      if (savedAt != null)
        _Cell(
          l10n.deviceInfo_lastConnected,
          l10n.deviceInfo_dayTime(
            formatChatDayLabel(context, savedAt),
            formatChatTime(context, savedAt),
          ),
        ),
      if (rssi != null)
        _Cell(
          l10n.deviceInfo_signal,
          l10n.deviceInfo_dbm(rssi),
          sub: l10n.deviceInfo_signalUpdated,
        ),
      if (pin != null && pin > 0)
        _Cell(
          l10n.deviceInfo_blePin,
          _showPin ? '$pin'.padLeft(6, '0') : '••••••',
          sub: l10n.deviceInfo_pinFixed,
          trailing: IconButton(
            tooltip: _showPin
                ? l10n.deviceInfo_hidePin
                : l10n.deviceInfo_showPin,
            icon: Icon(_showPin ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _showPin = !_showPin),
          ),
        )
      else if (pin == 0)
        _Cell(
          l10n.deviceInfo_blePin,
          l10n.deviceInfo_pinNotFixed,
          sub: l10n.deviceInfo_pinNotFixedHint,
        ),
    ];
  }

  /// Radio parameters, formatted like Radio Settings shows them.
  List<_Cell> _radioCells(AppLocalizations l10n, MeshCoreConnector c) {
    final freq = c.currentFreqHz;
    final khz = c.currentBwHz == null ? null : c.currentBwHz! / 1000;
    final sf = c.currentSf;
    final cr = c.currentCr;
    // Firmware reports the coding rate as 1-4 or 5-8.
    final uiCr = cr == null || cr > 4 ? cr : cr + 4;
    final tx = c.currentTxPower;
    final repeat = c.clientRepeat;
    return [
      if (freq != null)
        _Cell(
          l10n.deviceInfo_frequency,
          l10n.losFrequencyValue((freq / 1000.0).toStringAsFixed(3)),
          wide: true,
        ),
      if (khz != null)
        _Cell(
          l10n.settings_bandwidth,
          l10n.deviceInfo_khz(
            khz == khz.roundToDouble() ? '${khz.toInt()}' : '$khz',
          ),
        ),
      if (sf != null) _Cell(l10n.settings_spreadingFactor, 'SF$sf'),
      if (uiCr != null) _Cell(l10n.settings_codingRate, '4/$uiCr'),
      if (tx != null) _Cell(l10n.deviceInfo_txPower, l10n.deviceInfo_dbm(tx)),
      _Cell(l10n.deviceInfo_hashSize, switch (c.pathHashByteWidth) {
        2 => l10n.repeater_pathHashModeOption1,
        3 => l10n.repeater_pathHashModeOption2,
        _ => l10n.repeater_pathHashModeOption0,
      }),
      if (repeat != null) _Cell(l10n.deviceInfo_repeat, _onOff(l10n, repeat)),
    ];
  }

  List<_Cell> _telemetryCells(BuildContext context, bool imperial) {
    final l10n = context.l10n;
    final grouped = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    )..maximumFractionDigits = 1;
    return [
      for (final channel in _telemetry ?? const <Map<String, dynamic>>[])
        if (channel['values'] case final Map<String, dynamic> values) ...[
          if (values['temperature'] case final num celsius)
            _Cell(
              channel['channel'] == 1
                  ? l10n.telemetry_mcuTemperatureLabel
                  : l10n.telemetry_temperatureLabel,
              imperial
                  ? '${(celsius * 9 / 5 + 32).toStringAsFixed(1)}°F'
                  : '${celsius.toStringAsFixed(1)}°C',
            ),
          if (values['humidity'] case final num humidity)
            _Cell(
              l10n.telemetry_humidityLabel,
              l10n.common_percentValue(humidity.round()),
            ),
          if (values['pressure'] case final num pressure)
            _Cell(
              l10n.telemetry_pressureLabel,
              l10n.telemetry_pressureValue(grouped.format(pressure)),
            ),
        ],
    ];
  }

  /// The page as plain text in the same sections, plus what else the app
  /// knows about the radio without asking it. Says whether the Bluetooth PIN
  /// is fixed, never the PIN itself.
  String _report(BuildContext context, DateTime now) {
    final l10n = context.l10n;
    final c = _connector;
    final imperial =
        context.read<AppSettingsService>().settings.unitSystem ==
        UnitSystem.imperial;
    final grouped = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    );
    final connected = c.isConnected;
    final detail = l10n.deviceInfo_valueWithDetail;
    final blocks = <List<(String?, String)>>[[]];
    void line(String label, String value) => blocks.last.add((label, value));
    void heading(String title) => blocks.add([(null, title.toUpperCase())]);
    String date(DateTime time) => l10n.deviceInfo_dayTime(
      DateFormat.yMMMd(Localizations.localeOf(context).toString()).format(time),
      formatChatTime(context, time),
    );

    line(l10n.settings_infoName, _deviceName(c));
    if (_deviceKey(c) case final key?) line(l10n.settings_infoPublicKey, key);
    line(
      l10n.deviceInfo_reportGenerated,
      l10n.deviceInfo_dayTime(
        DateFormat.yMMMd(
          Localizations.localeOf(context).toString(),
        ).format(now),
        _timeWithSeconds(context, now),
      ),
    );

    heading(l10n.settings_infoStatus);
    final percent = connected ? c.batteryPercent : null;
    final millivolts = connected ? c.batteryMillivolts : null;
    if (percent != null) {
      line(
        l10n.settings_infoBattery,
        millivolts == null
            ? l10n.common_percentValue(percent)
            : detail(
                l10n.common_percentValue(percent),
                l10n.deviceInfo_volts((millivolts / 1000).toStringAsFixed(2)),
              ),
      );
    }
    final contacts = grouped.format(c.contacts.length);
    final channels = grouped.format(c.channels.length);
    line(
      l10n.contacts_title,
      connected
          ? '$contacts ${l10n.deviceInfo_ofMax(grouped.format(c.maxContacts))}'
          : contacts,
    );
    line(
      l10n.channels_title,
      connected
          ? '$channels ${l10n.deviceInfo_ofMax(grouped.format(c.maxChannels))}'
          : channels,
    );
    final startedAt = connected ? c.radioStartedAt : null;
    final connectedAt = connected ? c.connectedAt : null;
    if (startedAt != null) {
      line(
        l10n.repeater_uptime,
        _compactDuration(l10n, now.difference(startedAt)),
      );
    }
    if (connectedAt != null) {
      line(
        l10n.common_connected,
        _compactDuration(l10n, now.difference(connectedAt)),
      );
    }

    heading(l10n.deviceInfo_device);
    final remembered = c.lastRadio;
    final model = connected ? c.manufacturerName : remembered?.model;
    final firmware = connected ? c.firmwareVersionString : remembered?.firmware;
    final buildDate = connected
        ? c.firmwareBuildDate
        : remembered?.firmwareBuildDate;
    if (model != null) line(l10n.deviceInfo_model, model);
    if (firmware != null) line(l10n.settings_infoFirmware, firmware);
    if (buildDate != null) line(l10n.deviceInfo_buildDate, buildDate);
    if (_storageKnown(c)) {
      line(
        l10n.deviceInfo_storage,
        '${grouped.format(c.storageUsedKb!)} '
        '${l10n.deviceInfo_storageOf(grouped.format(c.storageTotalKb!))}',
      );
    }
    if (connected && c.firmwareVerCode != null) {
      line(l10n.deviceInfo_protocolVersion, '${c.firmwareVerCode}');
    }
    if (startedAt != null) line(l10n.deviceInfo_runningSince, date(startedAt));
    if ((connected ? c.radioClockOffset : null) case final offset?) {
      line(
        l10n.deviceInfo_radioClock,
        detail(
          _timeWithSeconds(context, now.add(offset)),
          _clockText(l10n, offset),
        ),
      );
    }
    final vars = connected ? c.currentCustomVars : null;
    if (vars != null && vars.isNotEmpty) {
      line(
        l10n.deviceInfo_customVars,
        [for (final e in vars.entries) '${e.key}=${e.value}'].join(', '),
      );
    }

    heading(l10n.deviceInfo_connection);
    final link = _link(l10n, c);
    if (link != null) {
      final address = _linkAddress(c);
      line(
        l10n.deviceInfo_link,
        address == null ? link.$2 : detail(link.$2, address),
      );
    }
    if (connectedAt != null) {
      line(
        l10n.deviceInfo_connectedSince,
        detail(date(connectedAt), switch (now.difference(connectedAt)) {
          final d when d.inDays >= 1 && d.inHours % 24 == 0 =>
            l10n.deviceInfo_forDaysOnly(d.inDays),
          final d when d.inDays >= 1 => l10n.deviceInfo_forDays(
            d.inDays,
            d.inHours % 24,
          ),
          final d when d.inHours >= 1 => l10n.deviceInfo_forHours(d.inHours),
          final d when d.inMinutes >= 1 => l10n.deviceInfo_forMinutes(
            d.inMinutes,
          ),
          final d => l10n.deviceInfo_forSeconds(math.max(0, d.inSeconds)),
        }),
      );
    } else if ((connected ? null : c.lastRadio?.savedAt) case final saved?) {
      line(l10n.deviceInfo_lastConnected, date(saved));
    }
    if (_isBluetoothLink(c) && _rssi != null) {
      line(l10n.deviceInfo_signal, l10n.deviceInfo_dbm(_rssi!));
    }
    if ((_isBluetoothLink(c) ? c.blePin : null) case final pin?) {
      line(
        l10n.deviceInfo_blePin,
        pin > 0 ? l10n.deviceInfo_pinFixed : l10n.deviceInfo_reportPinNotFixed,
      );
    }

    final telemetry = connected
        ? _telemetryCells(context, imperial)
        : const <_Cell>[];
    if (telemetry.isNotEmpty) {
      heading(l10n.contact_telemetry);
      for (final cell in telemetry) {
        line(cell.label, cell.value);
      }
    }

    if (connected) {
      heading(l10n.settings_radioSettings);
      for (final cell in _radioCells(l10n, c)) {
        line(cell.label, cell.value);
      }
      if (c.maxTxPower case final max?) {
        line(l10n.deviceInfo_maxTxPower, l10n.deviceInfo_dbm(max));
      }
      if (c.supportsDefaultFloodScope) {
        line(
          l10n.settings_regionRadioDefault,
          c.defaultFloodScopeName ?? l10n.settings_regionDefaultNone,
        );
      }
    }

    final stats = connected && c.supportsCompanionRadioStats
        ? c.latestRadioStats
        : null;
    if (stats != null) {
      heading(l10n.radioStats_settingsTile);
      line(
        l10n.deviceInfo_transmit,
        _compactDuration(l10n, Duration(seconds: stats.txAirSecs)),
      );
      line(
        l10n.deviceInfo_receive,
        _compactDuration(l10n, Duration(seconds: stats.rxAirSecs)),
      );
      line(
        l10n.deviceInfo_noiseFloor,
        l10n.deviceInfo_dbm(stats.noiseFloorDbm),
      );
      line(l10n.deviceInfo_lastRssi, l10n.deviceInfo_dbm(stats.lastRssiDbm));
      line(
        l10n.deviceInfo_lastSnr,
        l10n.deviceInfo_db(stats.lastSnrDb.toStringAsFixed(1)),
      );
    }

    if (connected) {
      heading(l10n.deviceInfo_privacy);
      line(l10n.settings_multiAck, _onOff(l10n, c.multiAcks != 0));
      line(
        l10n.settings_advertLocation,
        _onOff(l10n, c.advertLocationPolicy != 0),
      );
      // Whether it is set, never where: the text is made to be shared.
      line(
        l10n.settings_location,
        _locationText(c) == null
            ? l10n.deviceInfo_locationNotSet
            : l10n.deviceInfo_locationSet,
      );
      String mode(int value) => switch (value) {
        teleModeAllowAll => l10n.settings_allowAll,
        teleModeAllowFlags => l10n.settings_allowByContact,
        _ => l10n.settings_denyAll,
      };
      line(l10n.settings_telemetryBaseMode, mode(c.telemetryModeBase));
      line(l10n.settings_telemetryLocationMode, mode(c.telemetryModeLoc));
      line(l10n.settings_telemetryEnvironmentMode, mode(c.telemetryModeEnv));
    }

    heading(l10n.contacts_title);
    int count(int type) => c.contacts.where((x) => x.type == type).length;
    final types = [
      (advTypeChat, l10n.contactsSettings_autoAddUsersTitle, c.autoAddUsers),
      (
        advTypeRepeater,
        l10n.contactsSettings_autoAddRepeatersTitle,
        c.autoAddRepeaters,
      ),
      (
        advTypeRoom,
        l10n.contactsSettings_autoAddRoomServersTitle,
        c.autoAddRoomServers,
      ),
      (
        advTypeSensor,
        l10n.contactsSettings_autoAddSensorsTitle,
        c.autoAddSensors,
      ),
    ];
    for (final (type, label, _) in types) {
      line(label, grouped.format(count(type)));
    }
    line(
      l10n.discoveredContacts_Title,
      // Only nodes not yet saved on the radio, as the Contacts tab counts them.
      grouped.format(c.discoveredContacts.where((x) => !x.isActive).length),
    );
    if (connected && c.supportsAutoAddConfig) {
      final added = [
        for (final (_, label, on) in types)
          if (on ?? false) label,
      ];
      line(
        l10n.contactsSettings_autoAddTitle,
        added.isEmpty ? l10n.deviceInfo_off : added.join(', '),
      );
      if (c.autoAddOverwriteOldest case final overwrite?) {
        line(
          l10n.contactsSettings_overwriteOldestTitle,
          _onOff(l10n, overwrite),
        );
      }
      if (c.autoAddMaxHops case final hops?) {
        line(
          l10n.contactsSettings_hopLimit,
          l10n.contactsSettings_hopLimitOption(hops),
        );
      }
    }

    blocks.add([]);
    if (_appVersion case final version?) {
      final platform = PlatformInfo.isWeb
          ? 'Web'
          : PlatformInfo.isAndroid
          ? 'Android'
          : PlatformInfo.isIOS
          ? 'iOS'
          : PlatformInfo.isMacOS
          ? 'macOS'
          : PlatformInfo.isWindows
          ? 'Windows'
          : 'Linux';
      line(l10n.deviceInfo_app, detail('${l10n.appTitle} $version', platform));
    }

    return blocks
        .where((block) => block.any((l) => l.$1 != null))
        .map((block) {
          final width =
              block.fold<int>(0, (w, l) => math.max(w, l.$1?.length ?? 0)) + 2;
          return block
              .map(
                (l) => l.$1 == null ? l.$2 : '${l.$1!.padRight(width)}${l.$2}',
              )
              .join('\n');
        })
        .join('\n\n');
  }
}

/// The radio's public key. Opens [ShareContactScreen].
class _KeyRow extends StatelessWidget {
  final String name;
  final String publicKeyHex;

  const _KeyRow({required this.name, required this.publicKeyHex});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return MergeSemantics(
      child: Semantics(
        button: true,
        hint: context.l10n.shareContact_title,
        child: InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) =>
                  ShareContactScreen(name: name, publicKeyHex: publicKeyHex),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              children: [
                Icon(Icons.key, size: 20, color: scheme.onSurfaceVariant),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    publicKeyHex,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: MeshTheme.mono(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: scheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right,
                  size: 24,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// [StatTile]s two to a row (one at large text); a last odd tile spans.
class _TileGrid extends StatelessWidget {
  final List<Widget> tiles;
  final bool twoColumns;

  const _TileGrid({required this.tiles, required this.twoColumns});

  @override
  Widget build(BuildContext context) {
    final step = twoColumns ? 2 : 1;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < tiles.length; i += step) ...[
            if (i > 0) const SizedBox(height: 8),
            if (step == 1 || i + 1 == tiles.length)
              tiles[i]
            else
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: tiles[i]),
                    const SizedBox(width: 8),
                    Expanded(child: tiles[i + 1]),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

/// A label over a value in a [_DetailCard].
class _Cell {
  final String label;
  final String value;
  final String? sub;
  final bool monoSub;
  final bool wide;
  final Widget? trailing;

  /// Runs an action; a chevron ends the cell and [hint] names the action.
  final VoidCallback? onTap;
  final String? hint;

  const _Cell(
    this.label,
    this.value, {
    this.sub,
    this.monoSub = false,
    this.wide = false,
    this.trailing,
    this.onTap,
    this.hint,
  });
}

/// [_Cell]s two to a row with lines between rows. A wide cell, or a cell
/// left alone on its row, spans both columns. [tail] goes under a line.
class _DetailCard extends StatelessWidget {
  final List<_Cell> cells;
  final bool twoColumns;
  final Widget? tail;

  const _DetailCard({required this.cells, required this.twoColumns, this.tail});

  @override
  Widget build(BuildContext context) {
    final rows = <List<_Cell>>[];
    _Cell? waiting;
    for (final cell in cells) {
      if (!twoColumns || cell.wide) {
        if (waiting != null) rows.add([waiting]);
        waiting = null;
        rows.add([cell]);
      } else if (waiting == null) {
        waiting = cell;
      } else {
        rows.add([waiting, cell]);
        waiting = null;
      }
    }
    if (waiting != null) rows.add([waiting]);
    return MeshCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, row) in rows.indexed) ...[
            if (i > 0) const Divider(height: 1),
            if (row.length == 1)
              _CellView(row.first)
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _CellView(row[0])),
                  Expanded(child: _CellView(row[1])),
                ],
              ),
          ],
          if (tail != null) ...[
            if (rows.isNotEmpty) const Divider(height: 1),
            tail!,
          ],
        ],
      ),
    );
  }
}

class _CellView extends StatelessWidget {
  final _Cell cell;

  const _CellView(this.cell);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final secondary = scheme.onSurfaceVariant;
    // One screen reader unit; a trailing button (the PIN eye) stays apart.
    final text = MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cell.label,
            style: theme.textTheme.bodyMedium?.copyWith(color: secondary),
          ),
          const SizedBox(height: 2),
          Text(
            cell.value,
            style: MeshTheme.mono(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: scheme.onSurface,
            ),
          ),
          if (cell.sub case final sub?) ...[
            const SizedBox(height: 2),
            Text(
              sub,
              style: cell.monoSub
                  ? MeshTheme.mono(fontSize: 12, color: secondary)
                  : theme.textTheme.bodySmall?.copyWith(color: secondary),
            ),
          ],
        ],
      ),
    );
    final trailing =
        cell.trailing ??
        (cell.onTap == null
            ? null
            : Icon(Icons.chevron_right, size: 20, color: secondary));
    final content = Padding(
      padding: EdgeInsets.fromLTRB(16, 10, cell.trailing == null ? 16 : 4, 10),
      child: trailing == null
          ? text
          : Row(
              children: [
                Expanded(child: text),
                trailing,
              ],
            ),
    );
    if (cell.onTap == null) return content;
    return MergeSemantics(
      child: Semantics(
        button: true,
        hint: cell.hint,
        child: InkWell(onTap: cell.onTap, child: content),
      ),
    );
  }
}

/// [DeviceInfoScreen] as plain text, made once when opened, to copy or
/// save as a .txt file.
class _DeviceInfoTextScreen extends StatelessWidget {
  final String report;
  final DateTime generatedAt;

  const _DeviceInfoTextScreen({
    required this.report,
    required this.generatedAt,
  });

  static const _textFileType = XTypeGroup(label: 'TXT', extensions: ['txt']);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: AdaptiveAppBarTitle(l10n.deviceInfo_asText),
        centerTitle: true,
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
          children: [
            MeshCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: SelectableText(
                report,
                style: MeshTheme.mono(fontSize: 13, color: scheme.onSurface),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _copy(context),
                    icon: const Icon(Icons.content_copy, size: 18),
                    label: Text(l10n.common_copy),
                  ),
                  Builder(
                    builder: (buttonContext) => FilledButton.icon(
                      onPressed: () => _save(buttonContext),
                      icon: const Icon(Icons.save_alt, size: 18),
                      label: Text(l10n.common_save),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: report));
    if (!context.mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.deviceInfo_copied),
    );
  }

  /// A download on web, a save dialog on desktop, the share sheet on phones
  /// (which have no save dialog), like the other exports.
  Future<void> _save(BuildContext buttonContext) async {
    final l10n = buttonContext.l10n;
    final name =
        'meshcore-open-device-info_'
        '${DateFormat('yyyy-MM-dd_HHmmss', 'en').format(generatedAt)}.txt';
    final file = XFile.fromData(
      Uint8List.fromList(utf8.encode(report)),
      name: name,
      mimeType: 'text/plain',
    );
    try {
      if (PlatformInfo.isWeb) {
        await file.saveTo(name);
      } else if (PlatformInfo.isDesktop) {
        final location = await getSaveLocation(
          suggestedName: name,
          acceptedTypeGroups: const [_textFileType],
        );
        if (location == null) return;
        await file.saveTo(location.path);
      } else {
        final result = await SharePlus.instance.share(
          ShareParams(
            subject: l10n.settings_deviceInfo,
            files: [file],
            fileNameOverrides: [name],
            sharePositionOrigin: shareOriginOf(buttonContext),
          ),
        );
        if (result.status == ShareResultStatus.dismissed) return;
      }
      if (!buttonContext.mounted) return;
      showDismissibleSnackBar(
        buttonContext,
        content: Text(l10n.deviceInfo_saved),
      );
    } catch (e) {
      if (!buttonContext.mounted) return;
      showDismissibleSnackBar(
        buttonContext,
        content: Text('${l10n.settings_gpxExportError} $e'),
      );
    }
  }
}
