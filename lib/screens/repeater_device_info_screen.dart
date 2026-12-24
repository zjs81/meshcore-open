import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/app_localizations.dart';
import '../l10n/contact_localization.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../services/repeater_command_service.dart';
import '../services/repeater_version_probe.dart';
import '../services/telemetry_profile_service.dart';
import '../theme/mesh_theme.dart';
import '../utils/radio_guard.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/detail_card.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/radio_disconnected_banner.dart';
import '../widgets/routing_sheet.dart';
import '../widgets/stat_tile_grid.dart';
import '../widgets/sync_progress_overlay.dart';
import 'node_location_screen.dart';
import 'share_contact_screen.dart';

/// Reply to REQ_TYPE_GET_OWNER_INFO: "fw_version\nnode_name\nowner_info"
/// (simple_repeater/MyMesh.cpp). The operator text can hold newlines, so
/// only the first two split it.
({String firmware, String operatorInfo}) parseOwnerInfoReply(
  Uint8List payload,
) {
  var text = utf8.decode(payload, allowMalformed: true);
  final end = text.indexOf('\u0000');
  if (end >= 0) text = text.substring(0, end);
  final first = text.indexOf('\n');
  if (first < 0) return (firmware: text.trim(), operatorInfo: '');
  final second = text.indexOf('\n', first + 1);
  return (
    firmware: text.substring(0, first).trim(),
    operatorInfo: second < 0 ? '' : text.substring(second + 1).trim(),
  );
}

/// `ver` reply. Stock firmware (CommonCLI.cpp): "v1.19.0 (Build: 3 Dec 2026)".
/// Forks such as the RAK LTE repeater: "MeshCore RAK LTE Repeater
/// 1.0.0-beta.1 build ce3cb097 (2026-12-14) based on MeshCore v1.19.0".
///
/// [baseVersion] is the stock MeshCore version underneath: the version itself
/// on stock firmware, the "based on MeshCore" part on a fork (null when a
/// fork doesn't say). [buildId] is the fork's build hash, if any.
({String version, String buildDate, String? buildId, String? baseVersion})?
parseVerReply(String reply) {
  final text = cleanVerReply(reply);
  if (text == null) return null;
  final stock = RegExp(r'^(.*?)\s*\(Build:\s*(.*?)\)').firstMatch(text);
  if (stock != null) {
    final version = stock.group(1)!;
    return (
      version: version,
      buildDate: stock.group(2)!,
      buildId: null,
      baseVersion: version,
    );
  }
  final fork = RegExp(
    r'^(.+?)\s+build\s+([0-9A-Za-z._-]+)(?:\s*\(([^)]*)\))?'
    r'(?:\s+based on MeshCore\s+(\S+))?\s*$',
    caseSensitive: false,
  ).firstMatch(text);
  if (fork == null) return null;
  return (
    version: fork.group(1)!,
    buildDate: fork.group(3)?.trim() ?? '',
    buildId: fork.group(2),
    baseVersion: fork.group(4),
  );
}

/// `get pwrmgt.bootreason` reply: "> Reset: X; Shutdown: Y". Boards that
/// can't tell answer "Not available"; null for either such part.
({String? reset, String? shutdown})? parseBootReasonReply(String reply) {
  final match = RegExp(
    r'Reset:\s*([^;]*);\s*Shutdown:\s*(.*)',
  ).firstMatch(reply);
  if (match == null) return null;
  String? known(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty || trimmed == 'Not available' ? null : trimmed;
  }

  return (reset: known(match.group(1)!), shutdown: known(match.group(2)!));
}

/// `power` reply: "batt:4100 mV usb:yes solar_chg:n/a ext:no charger:yes"
/// (v1.18+). Values are yes, no or n/a (the board can't tell).
Map<String, String>? parsePowerReply(String reply) {
  final values = {
    for (final match in RegExp(r'(\w+):(\S+)').allMatches(reply))
      match.group(1)!: match.group(2)!,
  };
  return values.containsKey('charger') ? values : null;
}

/// `get <key>` reply: "> value" (CommonCLI.cpp). `owner.info` turns its
/// newlines into '|', so they are turned back.
String? parseOwnerInfoGetReply(String reply) {
  final trimmed = reply.trim();
  if (!trimmed.startsWith('>')) return null;
  return trimmed.substring(1).trim().replaceAll('|', '\n');
}

/// What the page has learnt about one repeater during one login, kept
/// until the next login.
class _RepeaterInfo {
  final DateTime? loginAt;
  String? firmware;
  String? operatorInfo;
  String? model;
  String? buildDate;
  String? buildId;

  /// Stock MeshCore version under a fork's own version, from `ver`.
  String? baseVersion;
  ({String? reset, String? shutdown})? bootReason;
  Map<String, String>? power;

  /// CLI commands the repeater's firmware doesn't know.
  final Set<String> unsupported = {};

  _RepeaterInfo(this.loginAt);
}

final Map<String, _RepeaterInfo> _infoByRepeater = {};

const _verCommand = 'ver';
const _boardCommand = 'board';
const _ownerInfoCommand = 'get owner.info';
const _bootReasonCommand = 'get pwrmgt.bootreason';
const _powerCommand = 'power';

/// Firmware and operator info of a repeater or room, plus details admins
/// ask for one at a time. Opened from the repeater hub.
class RepeaterDeviceInfoScreen extends StatefulWidget {
  final Contact repeater;
  final bool isAdmin;

  const RepeaterDeviceInfoScreen({
    super.key,
    required this.repeater,
    required this.isAdmin,
  });

  @override
  State<RepeaterDeviceInfoScreen> createState() =>
      _RepeaterDeviceInfoScreenState();
}

class _RepeaterDeviceInfoScreenState extends State<RepeaterDeviceInfoScreen> {
  late final MeshCoreConnector _connector;
  late final RepeaterCommandService _commandService;
  late final _RepeaterInfo _info;
  StreamSubscription<Uint8List>? _frames;
  Timer? _timeout;

  /// The owner info request: sent, waiting for RESP_CODE_SENT's tag.
  bool _awaitingSent = false;
  Uint8List? _tag;
  bool _askingOwner = false;
  bool _ownerFailed = false;

  /// CLI commands waiting for a reply.
  final Set<String> _asking = {};

  /// Repeaters on firmware level 2+ (v1.12+) answer REQ_TYPE_GET_OWNER_INFO
  /// for any login; rooms and older repeaters don't, so the page never
  /// sends it to them.
  late final bool _usesOwnerRequest;

  @override
  void initState() {
    super.initState();
    _connector = context.read<MeshCoreConnector>();
    _commandService = RepeaterCommandService(_connector);
    final key = widget.repeater.publicKeyHex;
    final login = _connector.repeaterLogin(widget.repeater.publicKey);
    final cached = _infoByRepeater[key];
    _info = cached != null && login != null && cached.loginAt == login.at
        ? cached
        : _RepeaterInfo(login?.at);
    _infoByRepeater[key] = _info;
    _usesOwnerRequest =
        widget.repeater.type == advTypeRepeater &&
        (login?.firmwareLevel ?? 0) >= 2;
    _frames = _connector.receivedFrames.listen(_onFrame);
    if (_usesOwnerRequest &&
        _info.operatorInfo == null &&
        _connector.isConnected) {
      _askingOwner = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _sendOwnerRequest();
      });
    }
  }

  @override
  void dispose() {
    _timeout?.cancel();
    _frames?.cancel();
    _commandService.dispose();
    super.dispose();
  }

  Contact get _repeater {
    final key = widget.repeater.publicKeyHex;
    for (final contact in _connector.contacts) {
      if (contact.publicKeyHex == key) return contact;
    }
    return widget.repeater;
  }

  bool _fromRepeater(Uint8List prefix) {
    final key = widget.repeater.publicKey;
    return key.length >= 6 &&
        prefix.length >= 6 &&
        listEquals(prefix.sublist(0, 6), key.sublist(0, 6));
  }

  void _onFrame(Uint8List frame) {
    if (frame.isEmpty) return;
    final code = frame[0];
    if (code == respCodeSent && _awaitingSent && frame.length >= 10) {
      _awaitingSent = false;
      _tag = frame.sublist(2, 6);
      final estimate = readUint32LE(frame, 6);
      _startTimeout(
        Duration(milliseconds: estimate > 0 ? estimate + 2000 : 10000),
      );
    } else if (code == respCodeErr && _awaitingSent) {
      // The radio rejected the send: fail now instead of at the timeout.
      _awaitingSent = false;
      _timeout?.cancel();
      _finishOwner(failed: true);
    } else if (code == pushCodeBinaryResponse &&
        _tag != null &&
        frame.length >= 6 &&
        listEquals(frame.sublist(2, 6), _tag)) {
      // Also taken after the timeout, so a late reply needs no new request.
      _timeout?.cancel();
      _tag = null;
      final reply = parseOwnerInfoReply(frame.sublist(6));
      setState(() {
        _info.firmware = reply.firmware;
        _info.operatorInfo = reply.operatorInfo;
      });
      _finishOwner(failed: false);
    } else if (code == respCodeContactMsgRecv ||
        code == respCodeContactMsgRecvV3) {
      // Room posts are signed text from the room's own key; CLI replies
      // are CLI data (plain on legacy firmware).
      final typeAt = code == respCodeContactMsgRecvV3 ? 11 : 8;
      if (frame.length <= typeAt) return;
      final type = frame[typeAt] <= 3 ? frame[typeAt] : frame[typeAt] >> 2;
      if (type == txtTypeSigned) return;
      final parsed = parseContactMessageText(frame);
      if (parsed == null || !_fromRepeater(parsed.senderPrefix)) return;
      _commandService.handleResponse(widget.repeater, parsed.text);
    }
  }

  void _startTimeout(Duration duration) {
    _timeout?.cancel();
    _timeout = Timer(duration, () {
      _awaitingSent = false;
      _finishOwner(failed: true);
    });
  }

  /// Refresh, Retry or a tap: asks again for the owner info.
  Future<void> _askOwner() async {
    if (_askingOwner || _asking.isNotEmpty || !ensureRadioConnected(context)) {
      return;
    }
    setState(() {
      _askingOwner = true;
      _ownerFailed = false;
    });
    await _sendOwnerRequest();
  }

  Future<void> _sendOwnerRequest() async {
    _tag = null;
    try {
      final repeater = _repeater;
      final selection = await _connector.preparePathForContactSend(repeater);
      final frame = buildSendBinaryReq(
        repeater.publicKey,
        payload: Uint8List.fromList([reqTypeGetOwnerInfo]),
      );
      _awaitingSent = true;
      await _connector.sendFrame(frame);
      _startTimeout(
        Duration(
          milliseconds: _connector.calculateTimeout(
            pathLength: selection.useFlood ? -1 : selection.hopCount,
            messageBytes: frame.length,
          ),
        ),
      );
    } catch (_) {
      _awaitingSent = false;
      _finishOwner(failed: true);
    }
  }

  Future<void> _finishOwner({required bool failed}) async {
    // Let a frame draw the bar, however fast the reply.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    setState(() {
      _askingOwner = false;
      _ownerFailed = failed;
    });
    // Without values the error card says it; with them, a snackbar.
    if (failed && _info.operatorInfo != null) {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.repeaterInfo_ownerInfoFailed),
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }

  /// Sends one CLI command and keeps what its reply says.
  Future<void> _ask(String command, String label) async {
    if (_asking.contains(command) ||
        _askingOwner ||
        !ensureRadioConnected(context)) {
      return;
    }
    final l10n = context.l10n;
    final error = Theme.of(context).colorScheme.error;
    setState(() => _asking.add(command));
    try {
      final reply = await _commandService.sendCommand(
        _repeater,
        command,
        retries: 1,
      );
      if (!mounted) return;
      var applied = false;
      setState(() => applied = _apply(command, reply));
      if (!applied) {
        showDismissibleSnackBar(
          context,
          content: Text(l10n.repeater_actionFailed(label, reply.trim())),
          backgroundColor: error,
        );
      }
    } catch (_) {
      if (mounted) {
        showDismissibleSnackBar(
          context,
          content: Text(l10n.repeaterInfo_noReply(label)),
          backgroundColor: error,
        );
      }
    } finally {
      await WidgetsBinding.instance.endOfFrame;
      if (mounted) setState(() => _asking.remove(command));
    }
  }

  /// Keeps what [reply] says; false when it can't be read.
  bool _apply(String command, String reply) {
    final text = reply.trim();
    // CommonCLI.cpp answers commands and keys it doesn't know like this.
    if (text.startsWith('Unknown command') || text.startsWith('??')) {
      _info.unsupported.add(command);
      return true;
    }
    switch (command) {
      case _verCommand:
        // Also feeds telemetry label profile matching, whatever the format.
        final version = cleanVerReply(text);
        if (version != null) {
          unawaited(
            TelemetryProfileService.instance.saveFirmwareVersion(
              widget.repeater.publicKeyHex,
              version,
            ),
          );
        }
        final ver = parseVerReply(text);
        if (ver == null) return false;
        _info.firmware = ver.version;
        _info.buildDate = ver.buildDate.isNotEmpty
            ? ver.buildDate
            : ver.buildId;
        _info.buildId = ver.buildDate.isNotEmpty ? ver.buildId : null;
        _info.baseVersion = ver.baseVersion;
      case _boardCommand:
        if (text.isEmpty) return false;
        _info.model = text;
      case _ownerInfoCommand:
        final operatorInfo = parseOwnerInfoGetReply(text);
        if (operatorInfo == null) return false;
        _info.operatorInfo = operatorInfo;
      case _bootReasonCommand:
        // v1.12-v1.16 answer this only on nRF52 boards.
        _info.bootReason = text.contains('not supported')
            ? (reset: null, shutdown: null)
            : parseBootReasonReply(text);
        if (_info.bootReason == null) return false;
      case _powerCommand:
        final power = parsePowerReply(text);
        if (power == null) return false;
        _info.power = power;
    }
    _info.unsupported.remove(command);
    return true;
  }

  Future<void> _copy(String text, String message) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    showDismissibleSnackBar(context, content: Text(message));
  }

  /// A value the admin asks for: "Tap to load" until asked, then the
  /// value with a refresh icon to ask again. A [note] (the board can't
  /// tell, nothing set) is shown like "Tap to load" and isn't asked again.
  /// "Based on MeshCore v1.19.0" under a fork's firmware; null on stock.
  String? _basedOnText(AppLocalizations l10n, String? firmware) {
    final base = _info.baseVersion;
    if (base == null || firmware == null || firmware.contains(base)) {
      return null;
    }
    return l10n.repeaterInfo_basedOn(base);
  }

  DetailCell _askCell(
    String label,
    String command,
    String? value, {
    String? sub,
    bool wide = false,
    Widget? trailing,
    bool note = false,
  }) {
    final l10n = context.l10n;
    final connected = _connector.isConnected;
    final unsupported = _info.unsupported.contains(command);
    final busy = _asking.contains(command);
    final shown =
        value ??
        (busy
            ? l10n.common_loading
            : unsupported
            ? l10n.repeaterInfo_notOnFirmware
            : null);
    return DetailCell(
      label,
      shown ?? l10n.repeaterInfo_tapToLoad,
      sub: value == null ? null : sub,
      wide: wide,
      placeholder: value == null || note,
      trailing: value == null ? null : trailing,
      busy: busy,
      tapIcon: value == null ? Icons.chevron_right : Icons.refresh,
      hint: value == null ? null : l10n.repeater_refresh,
      // A value with a copy button isn't asked again.
      onTap:
          connected &&
              !_askingOwner &&
              !unsupported &&
              !note &&
              (value == null || trailing == null)
          ? () => _ask(command, label)
          : null,
    );
  }

  Widget _copyButton(String text, String message) {
    return IconButton(
      icon: const Icon(Icons.content_copy),
      tooltip: context.l10n.common_copy,
      onPressed: () => _copy(text, message),
    );
  }

  String _powerText(AppLocalizations l10n, Map<String, String> power) {
    String state(String value) =>
        value == 'yes' ? l10n.common_yes : l10n.common_no;
    return [
      for (final (key, line) in [
        ('usb', l10n.repeaterInfo_powerUsb),
        ('solar_chg', l10n.repeaterInfo_powerSolar),
        ('ext', l10n.repeaterInfo_powerExternal),
        ('charger', l10n.repeaterInfo_powerCharger),
      ])
        if (power[key] case final value? when value != 'n/a')
          line(state(value)),
    ].join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final connector = context.watch<MeshCoreConnector>();
    final repeater = _repeater;
    final connected = connector.isConnected;
    final isFlood = repeater.pathOverride == -1;
    // Two columns unless the text is large for the width, as on Device Info.
    final two = StatTileGrid.twoColumnsFor(context);
    return Scaffold(
      appBar: AppBar(
        title: AdaptiveAppBarTitle(l10n.settings_deviceInfo),
        centerTitle: true,
        bottom: SyncProgressAppBarBottom(
          busy: _askingOwner || _asking.isNotEmpty,
        ),
        actions: [
          IconButton(
            icon: Icon(isFlood ? Icons.waves : Icons.route),
            tooltip: l10n.repeater_routingMode,
            onPressed: () =>
                ContactRoutingSheet.show(context, contact: repeater),
          ),
          if (_usesOwnerRequest)
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: l10n.repeater_refresh,
              onPressed: connected && !_askingOwner && _asking.isEmpty
                  ? _askOwner
                  : null,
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
            _header(repeater, connector),
            ..._deviceSection(l10n, two),
            if (widget.isAdmin) ...[
              SectionHeader(
                l10n.repeaterInfo_adminDetails,
                description: l10n.repeaterInfo_adminDetailsDescription,
              ),
              DetailCard(
                twoColumns: two,
                cells: [
                  _askCell(
                    l10n.deviceInfo_model,
                    _boardCommand,
                    _info.model,
                    wide: true,
                  ),
                  _askCell(
                    l10n.deviceInfo_buildDate,
                    _verCommand,
                    _info.buildDate,
                    sub: _info.buildId == null
                        ? null
                        : l10n.repeaterInfo_buildId(_info.buildId!),
                  ),
                  _askCell(
                    l10n.repeaterInfo_lastReset,
                    _bootReasonCommand,
                    _info.bootReason == null
                        ? null
                        : _info.bootReason!.reset ??
                              l10n.repeaterInfo_notOnBoard,
                    note:
                        _info.bootReason != null &&
                        _info.bootReason!.reset == null,
                    sub: _info.bootReason?.shutdown == null
                        ? null
                        : l10n.repeaterInfo_shutdownReason(
                            _info.bootReason!.shutdown!,
                          ),
                  ),
                  _askCell(
                    l10n.repeaterInfo_power,
                    _powerCommand,
                    _info.power == null ? null : _powerText(l10n, _info.power!),
                    wide: true,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _header(Contact repeater, MeshCoreConnector connector) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isFlood = (repeater.pathOverride ?? repeater.pathLength) < 0;
    final latitude = repeater.latitude;
    final longitude = repeater.longitude;
    return MeshCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              children: [
                Text(
                  repeater.displayName,
                  textAlign: TextAlign.center,
                  style: MeshTheme.mono(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
                if (repeater.customName != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    l10n.contacts_originalNameValue(repeater.name),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
                const SizedBox(height: 2),
                Text(
                  repeater.typeLabel(l10n),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    StatusChip(
                      label: widget.isAdmin
                          ? l10n.repeater_roleAdmin
                          : l10n.repeater_roleGuest,
                      color: widget.isAdmin
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                    ),
                    StatusChip(
                      icon: isFlood ? Icons.waves : Icons.route,
                      label: repeater
                          .pathLabel(
                            l10n,
                            pathHashByteWidth: connector.pathHashByteWidth,
                          )
                          .toUpperCase(),
                      color: scheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          DetailLinkRow(
            icon: Icons.key,
            text: repeater.publicKeyHex,
            hint: l10n.shareContact_title,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => ShareContactScreen(
                  name: repeater.name,
                  publicKeyHex: repeater.publicKeyHex,
                  type: repeater.type,
                ),
              ),
            ),
          ),
          if (repeater.hasLocation &&
              latitude != null &&
              longitude != null) ...[
            const Divider(height: 1),
            DetailLinkRow(
              icon: Icons.location_on_outlined,
              text:
                  '${latitude.toStringAsFixed(5)}, '
                  '${longitude.toStringAsFixed(5)}',
              hint: l10n.coordinateMap_title,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => NodeLocationScreen(
                    name: repeater.displayName,
                    type: repeater.type,
                    latitude: latitude,
                    longitude: longitude,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  List<Widget> _deviceSection(AppLocalizations l10n, bool two) {
    final firmware = _info.firmware;
    final operatorInfo = _info.operatorInfo;
    final List<Widget> body;
    if (_usesOwnerRequest) {
      // The owner info reply always sets the operator info, even to ''; a
      // `ver` tap sets only the firmware.
      if (firmware != null && operatorInfo != null) {
        body = [
          DetailCard(
            twoColumns: two,
            cells: [
              DetailCell(
                l10n.settings_infoFirmware,
                firmware,
                sub: _basedOnText(l10n, firmware),
                wide: true,
                trailing: _copyButton(
                  firmware,
                  l10n.repeaterInfo_firmwareCopied,
                ),
              ),
              if (operatorInfo.isNotEmpty)
                DetailCell(
                  l10n.repeaterInfo_operatorInfo,
                  operatorInfo,
                  wide: true,
                  trailing: _copyButton(
                    operatorInfo,
                    l10n.repeaterInfo_operatorInfoCopied,
                  ),
                ),
            ],
          ),
        ];
      } else if (_ownerFailed && !_askingOwner) {
        body = [
          ErrorRetryCard(
            message: l10n.repeaterInfo_ownerInfoFailed,
            retryLabel: l10n.common_retry,
            onRetry: _connector.isConnected && _asking.isEmpty
                ? _askOwner
                : null,
          ),
        ];
      } else {
        // Waiting for the reply, or never asked (offline when opened).
        final cells = [
          for (final label in [
            l10n.settings_infoFirmware,
            l10n.repeaterInfo_operatorInfo,
          ])
            DetailCell(
              label,
              _askingOwner ? l10n.common_loading : l10n.repeaterInfo_tapToLoad,
              wide: true,
              placeholder: true,
              busy: _askingOwner,
              onTap: _connector.isConnected && _asking.isEmpty
                  ? _askOwner
                  : null,
            ),
        ];
        body = [DetailCard(twoColumns: two, cells: cells)];
      }
    } else if (widget.isAdmin) {
      body = [
        DetailCard(
          twoColumns: two,
          cells: [
            _askCell(
              l10n.settings_infoFirmware,
              _verCommand,
              firmware,
              sub: _basedOnText(l10n, firmware),
              wide: true,
              trailing: firmware == null
                  ? null
                  : _copyButton(firmware, l10n.repeaterInfo_firmwareCopied),
            ),
            _askCell(
              l10n.repeaterInfo_operatorInfo,
              _ownerInfoCommand,
              operatorInfo == null || operatorInfo.isNotEmpty
                  ? operatorInfo
                  : l10n.repeaterInfo_operatorInfoNotSet,
              wide: true,
              note: operatorInfo != null && operatorInfo.isEmpty,
              trailing: operatorInfo == null || operatorInfo.isEmpty
                  ? null
                  : _copyButton(
                      operatorInfo,
                      l10n.repeaterInfo_operatorInfoCopied,
                    ),
            ),
          ],
        ),
      ];
    } else if (widget.repeater.type == advTypeRepeater) {
      body = [MeshInfoCard(l10n.repeaterInfo_needsFirmware)];
    } else {
      body = const [];
    }
    if (body.isEmpty) return const [];
    return [SectionHeader(l10n.deviceInfo_device), ...body];
  }
}
