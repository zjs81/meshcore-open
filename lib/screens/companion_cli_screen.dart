import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/l10n.dart';
import '../theme/mesh_theme.dart';
import '../widgets/confirm_clear_dialog.dart';
import '../widgets/radio_disconnected_banner.dart';

Future<void> pushCompanionCliScreen(BuildContext context) {
  return Navigator.push(
    context,
    MaterialPageRoute<void>(builder: (_) => const CompanionCliScreen()),
  );
}

enum _CliCategory {
  essentials('Essentials'),
  radio('Radio / FEM'),
  wifiBle('WiFi / BLE'),
  gps('GPS'),
  system('System'),
  ui('Display / UI');

  final String label;
  const _CliCategory(this.label);
}

class _CliCommandSpec {
  final String command;
  final _CliCategory category;
  final String hint;
  final bool isTemplate;
  final bool isDangerous;
  final bool isLocal;
  final bool isEssential;

  const _CliCommandSpec({
    required this.command,
    required this.category,
    required this.hint,
    this.isTemplate = false,
    this.isDangerous = false,
    this.isLocal = false,
    this.isEssential = false,
  });

  String get chipLabel => isTemplate ? '${command.trimRight()} ...' : command;
}

enum _EntryKind { command, response, info, error }

class _ConsoleEntry {
  final _EntryKind kind;
  final String text;

  const _ConsoleEntry(this.kind, this.text);
}

/// Local CLI console for the connected companion radio (CMD_RUN_CLI_COMMAND,
/// firmware v1.18+ / code 14+). Commands execute locally on the connected radio;
/// nothing is transmitted over the LoRa mesh.
class CompanionCliScreen extends StatefulWidget {
  const CompanionCliScreen({super.key});

  @override
  State<CompanionCliScreen> createState() => _CompanionCliScreenState();
}

class _CompanionCliScreenState extends State<CompanionCliScreen> {
  final _commandController = TextEditingController();
  final _commandFocusNode = FocusNode();
  final _scrollController = ScrollController();
  final List<_ConsoleEntry> _history = [];

  _CliCategory _selectedCategory = _CliCategory.essentials;
  String? _activeHint;
  int _historyIndex = -1;
  bool _sending = false;

  static const List<_CliCommandSpec> _catalog = [
    // Local / Utilities
    _CliCommandSpec(
      command: 'help',
      category: _CliCategory.system,
      hint: 'Show supported Companion CLI commands locally',
      isLocal: true,
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'tz sync',
      category: _CliCategory.system,
      hint: 'Sync radio timezone offset from this device',
      isLocal: true,
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'clear',
      category: _CliCategory.system,
      hint: 'Clear terminal output',
      isLocal: true,
    ),

    // System
    _CliCommandSpec(
      command: 'ver',
      category: _CliCategory.system,
      hint: 'Firmware version and build date',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'board',
      category: _CliCategory.system,
      hint: 'Hardware board / manufacturer string',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'get name',
      category: _CliCategory.system,
      hint: 'Read advertised node name',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'set name ',
      category: _CliCategory.system,
      hint: 'set name <node_name>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get tz.offset',
      category: _CliCategory.system,
      hint: 'Read UTC timezone offset in hours',
    ),
    _CliCommandSpec(
      command: 'set tz.offset ',
      category: _CliCategory.system,
      hint: 'set tz.offset <hours> (e.g. 1 or -5.5)',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get adc.multiplier',
      category: _CliCategory.system,
      hint: 'Read battery ADC multiplier',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'set adc.multiplier ',
      category: _CliCategory.system,
      hint: 'set adc.multiplier <0.0-10.0> (0 = board default)',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get buzzer',
      category: _CliCategory.system,
      hint: 'Read buzzer state (on | off)',
    ),
    _CliCommandSpec(
      command: 'set buzzer ',
      category: _CliCategory.system,
      hint: 'set buzzer <on | off>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'reboot',
      category: _CliCategory.system,
      hint: 'Reboot the radio (sends no reply)',
      isDangerous: true,
    ),
    _CliCommandSpec(
      command: 'shutdown',
      category: _CliCategory.system,
      hint: 'Power off the radio (sends no reply)',
      isDangerous: true,
    ),

    // Radio & Heltec V4 FEM
    _CliCommandSpec(
      command: 'get radio',
      category: _CliCategory.radio,
      hint: 'Read freq, bw, sf, cr',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'set radio ',
      category: _CliCategory.radio,
      hint: 'set radio <freq>,<bw>,<sf>,<cr> (reboot to apply)',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get tx',
      category: _CliCategory.radio,
      hint: 'Read LoRa chip TX power in dBm',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'set tx ',
      category: _CliCategory.radio,
      hint: 'set tx <dbm> (1-22)',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get freq',
      category: _CliCategory.radio,
      hint: 'Read configured frequency in MHz',
    ),
    _CliCommandSpec(
      command: 'get radio.rxgain',
      category: _CliCategory.radio,
      hint: 'Read SX12xx/LR1110 RX boosted gain (on | off)',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'set radio.rxgain ',
      category: _CliCategory.radio,
      hint: 'set radio.rxgain <on | off>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get radio.fem.rxgain',
      category: _CliCategory.radio,
      hint: 'Read external FEM LNA RX gain (Heltec V4.3)',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'set radio.fem.rxgain ',
      category: _CliCategory.radio,
      hint: 'set radio.fem.rxgain <on | off>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get radio.fem.txgain',
      category: _CliCategory.radio,
      hint: 'Read external FEM PA TX gain',
    ),
    _CliCommandSpec(
      command: 'set radio.fem.txgain ',
      category: _CliCategory.radio,
      hint: 'set radio.fem.txgain <on | off>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get cad',
      category: _CliCategory.radio,
      hint: 'Read hardware Channel Activity Detection (on | off)',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'set cad ',
      category: _CliCategory.radio,
      hint: 'set cad <on | off>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get dutycycle',
      category: _CliCategory.radio,
      hint: 'Read duty cycle limit percentage (1-100)',
    ),
    _CliCommandSpec(
      command: 'set dutycycle ',
      category: _CliCategory.radio,
      hint: 'set dutycycle <1-100>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get int.thresh',
      category: _CliCategory.radio,
      hint: 'Read interference threshold',
    ),
    _CliCommandSpec(
      command: 'set int.thresh ',
      category: _CliCategory.radio,
      hint: 'set int.thresh <value>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get path.hash.mode',
      category: _CliCategory.radio,
      hint: 'Read advert path hash size (0=1B, 1=2B, 2=3B)',
    ),
    _CliCommandSpec(
      command: 'set path.hash.mode ',
      category: _CliCategory.radio,
      hint: 'set path.hash.mode <0 | 1 | 2>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get multi.acks',
      category: _CliCategory.radio,
      hint: 'Read Multi-ACKs state (0 | 1)',
    ),
    _CliCommandSpec(
      command: 'set multi.acks ',
      category: _CliCategory.radio,
      hint: 'set multi.acks <0 | 1>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get agc.reset.interval',
      category: _CliCategory.radio,
      hint: 'Read AGC reset interval in seconds',
    ),
    _CliCommandSpec(
      command: 'set agc.reset.interval ',
      category: _CliCategory.radio,
      hint: 'set agc.reset.interval <0-1020>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get txdelay',
      category: _CliCategory.radio,
      hint: 'Read flood retransmit delay factor',
    ),
    _CliCommandSpec(
      command: 'get direct.txdelay',
      category: _CliCategory.radio,
      hint: 'Read direct retransmit delay factor',
    ),
    _CliCommandSpec(
      command: 'get rxdelay',
      category: _CliCategory.radio,
      hint: 'Read experimental RX delay base',
    ),

    // WiFi / BLE
    _CliCommandSpec(
      command: 'get wifi.status',
      category: _CliCategory.wifiBle,
      hint: 'Read WiFi connection status',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'get wifi.ip',
      category: _CliCategory.wifiBle,
      hint: 'Read current WiFi IP address',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'get wifi.enabled',
      category: _CliCategory.wifiBle,
      hint: 'Read WiFi enabled flag (0 | 1)',
    ),
    _CliCommandSpec(
      command: 'set wifi.enabled ',
      category: _CliCategory.wifiBle,
      hint: 'set wifi.enabled <0 | 1>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get wifi.ssid',
      category: _CliCategory.wifiBle,
      hint: 'Read configured WiFi SSID',
    ),
    _CliCommandSpec(
      command: 'set wifi.ssid ',
      category: _CliCategory.wifiBle,
      hint: 'set wifi.ssid <ssid>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'set wifi.pwd ',
      category: _CliCategory.wifiBle,
      hint: 'set wifi.pwd <password>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get ble.name',
      category: _CliCategory.wifiBle,
      hint: 'Read advertised BLE name',
    ),
    _CliCommandSpec(
      command: 'set ble.name ',
      category: _CliCategory.wifiBle,
      hint: 'set ble.name <name> (empty resets; reboot)',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'set pin ',
      category: _CliCategory.wifiBle,
      hint: 'set pin <ble_pin>',
      isTemplate: true,
    ),

    // GPS
    _CliCommandSpec(
      command: 'gps',
      category: _CliCategory.gps,
      hint: 'Read GPS state, fix status, and mode',
      isEssential: true,
    ),
    _CliCommandSpec(
      command: 'gps fix',
      category: _CliCategory.gps,
      hint: 'Show last valid GPS fix coordinates & age',
    ),
    _CliCommandSpec(
      command: 'gps once -s',
      category: _CliCategory.gps,
      hint: 'Acquire GPS fix on demand and sync clock',
    ),
    _CliCommandSpec(
      command: 'gps once',
      category: _CliCategory.gps,
      hint: 'Acquire a single GPS fix on demand',
    ),
    _CliCommandSpec(
      command: 'gps sync',
      category: _CliCategory.gps,
      hint: 'Sync node clock with GPS time',
    ),
    _CliCommandSpec(
      command: 'gps diag',
      category: _CliCategory.gps,
      hint: 'Show GPS diagnostics',
    ),
    _CliCommandSpec(
      command: 'gps fix_stats',
      category: _CliCategory.gps,
      hint: 'Show GPS TTFF and fix/miss counters',
    ),
    _CliCommandSpec(
      command: 'gps period',
      category: _CliCategory.gps,
      hint: 'Read GPS periodic acquisition interval',
    ),
    _CliCommandSpec(
      command: 'gps on',
      category: _CliCategory.gps,
      hint: 'Enable GPS receiver',
    ),
    _CliCommandSpec(
      command: 'gps off',
      category: _CliCategory.gps,
      hint: 'Disable GPS receiver',
    ),

    // Display / UI
    _CliCommandSpec(
      command: 'get ui.show_clock',
      category: _CliCategory.ui,
      hint: 'Read clock display toggle (0 | 1)',
    ),
    _CliCommandSpec(
      command: 'set ui.show_clock ',
      category: _CliCategory.ui,
      hint: 'set ui.show_clock <0 | 1>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get ui.auto_off_delay',
      category: _CliCategory.ui,
      hint: 'Read screen auto-off timeout (seconds; 0 = always on)',
    ),
    _CliCommandSpec(
      command: 'set ui.auto_off_delay ',
      category: _CliCategory.ui,
      hint: 'set ui.auto_off_delay <seconds>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get ui.backlight_delay',
      category: _CliCategory.ui,
      hint: 'Read backlight timeout (s; -2 = off, -1 = always on)',
    ),
    _CliCommandSpec(
      command: 'set ui.backlight_delay ',
      category: _CliCategory.ui,
      hint: 'set ui.backlight_delay <seconds | -1 | -2>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get ui.nd_name',
      category: _CliCategory.ui,
      hint: 'Read node discovery name vs pubkey mode (0 | 1)',
    ),
    _CliCommandSpec(
      command: 'get ui.gps_action',
      category: _CliCategory.ui,
      hint: 'Read GPS key action (toggle | once)',
    ),
    _CliCommandSpec(
      command: 'set ui.gps_action ',
      category: _CliCategory.ui,
      hint: 'set ui.gps_action <toggle | once>',
      isTemplate: true,
    ),
    _CliCommandSpec(
      command: 'get ui.auto_off_blank',
      category: _CliCategory.ui,
      hint: 'Read e-ink blank-on-sleep toggle (0 | 1)',
    ),
    _CliCommandSpec(
      command: 'get ui.max_partial',
      category: _CliCategory.ui,
      hint: 'Read max partial e-ink refreshes before full refresh',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _commandController.addListener(_onInputChanged);
  }

  @override
  void dispose() {
    _commandController.removeListener(_onInputChanged);
    _commandController.dispose();
    _commandFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onInputChanged() {
    if (!mounted) return;
    setState(() {
      if (_commandController.text.isEmpty) _activeHint = null;
    });
  }

  List<_CliCommandSpec> get _visibleQuickCommands {
    if (_selectedCategory == _CliCategory.essentials) {
      return _catalog.where((c) => c.isEssential).toList(growable: false);
    }
    return _catalog
        .where((c) => c.category == _selectedCategory)
        .toList(growable: false);
  }

  List<_CliCommandSpec> get _matchingSuggestions {
    final query = _commandController.text.trim().toLowerCase();
    if (query.isEmpty) return const [];
    return _catalog
        .where((spec) {
          final cmd = spec.command.trim().toLowerCase();
          return cmd != query &&
              (cmd.contains(query) || spec.hint.toLowerCase().contains(query));
        })
        .take(6)
        .toList(growable: false);
  }

  static bool _isNoReplyCommand(String text) {
    final lower = text.toLowerCase();
    return lower == 'reboot' || lower == 'poweroff' || lower == 'shutdown';
  }

  static bool _looksLikeErrorReply(String text) {
    final trimmed = text.trimLeft();
    return trimmed.startsWith('Error') ||
        trimmed.startsWith('ERR') ||
        trimmed.startsWith('??:') ||
        trimmed == 'Unknown command' ||
        trimmed.startsWith('unknown config:');
  }

  void _populateInput(String command, {String? hint}) {
    _commandController.text = command;
    _commandController.selection = TextSelection.fromPosition(
      TextPosition(offset: command.length),
    );
    setState(() => _activeHint = hint);
    _commandFocusNode.requestFocus();
  }

  Future<bool> _confirmPowerCommand(String command) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Confirm "$command"'),
        content: Text(
          command == 'reboot'
              ? 'The companion radio will restart and temporarily disconnect.'
              : 'The companion radio will power off and disconnect until switched back on.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(command),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  String _buildHelpText() {
    final buffer = StringBuffer()
      ..writeln('Companion CLI (firmware v1.18+ / code 14+)')
      ..writeln('Local shortcuts: help (?), tz sync, clear')
      ..writeln('');
    for (final category in _CliCategory.values) {
      if (category == _CliCategory.essentials) continue;
      final items = _catalog
          .where((c) => c.category == category && !c.isLocal)
          .map((c) => c.chipLabel)
          .join(', ');
      buffer.writeln('[${category.label}] $items');
    }
    return buffer.toString().trimRight();
  }

  String _formatUtcOffsetHours() {
    final mins = DateTime.now().timeZoneOffset.inMinutes;
    if (mins % 60 == 0) return (mins ~/ 60).toString();
    return (mins / 60.0).toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
  }

  Future<void> _sendCommand([String? override]) async {
    final raw = (override ?? _commandController.text).trim();
    if (raw.isEmpty || _sending) return;

    final lower = raw.toLowerCase();
    if (lower == 'clear' || lower == 'cls') {
      _commandController.clear();
      _historyIndex = -1;
      _clearHistory();
      return;
    }
    if (lower == 'help' || raw == '?') {
      setState(() {
        _history.add(_ConsoleEntry(_EntryKind.command, raw));
        _history.add(_ConsoleEntry(_EntryKind.info, _buildHelpText()));
        _activeHint = null;
      });
      _commandController.clear();
      _historyIndex = -1;
      _scrollToBottom();
      return;
    }

    final connector = context.read<MeshCoreConnector>();
    if (!connector.isConnected || !connector.supportsCompanionCli) return;

    final effectiveCommand = lower == 'tz sync'
        ? 'set tz.offset ${_formatUtcOffsetHours()}'
        : raw;

    final noReply = _isNoReplyCommand(effectiveCommand);
    if (noReply &&
        !await _confirmPowerCommand(effectiveCommand.toLowerCase())) {
      return;
    }
    if (!mounted) return;

    final l10n = context.l10n;
    setState(() {
      _history.add(_ConsoleEntry(_EntryKind.command, effectiveCommand));
      _sending = true;
      _activeHint = null;
    });
    _commandController.clear();
    _historyIndex = -1;
    _commandFocusNode.requestFocus();
    _scrollToBottom();

    _ConsoleEntry result;
    try {
      final reply = await connector.runCompanionCliCommand(
        effectiveCommand,
        expectReply: !noReply,
      );
      if (noReply) {
        result = _ConsoleEntry(
          _EntryKind.info,
          'Sent "$effectiveCommand" (device sends no reply and will disconnect).',
        );
      } else {
        final trimmed = reply.trimRight();
        result = _ConsoleEntry(
          _looksLikeErrorReply(trimmed)
              ? _EntryKind.error
              : _EntryKind.response,
          trimmed.isEmpty ? 'OK' : trimmed,
        );
      }
    } on TimeoutException {
      result = _ConsoleEntry(_EntryKind.error, l10n.companionCli_noReply);
    } catch (error) {
      result = _ConsoleEntry(
        _EntryKind.error,
        l10n.repeater_cliCommandError(error.toString()),
      );
    }

    if (!mounted) return;
    setState(() {
      _sending = false;
      _history.add(result);
    });
    _scrollToBottom();
  }

  void _onChipPressed(_CliCommandSpec spec) {
    if (spec.isTemplate) {
      _populateInput(spec.command, hint: spec.hint);
    } else {
      HapticFeedback.selectionClick();
      _sendCommand(spec.command);
    }
  }

  void _navigateHistory(bool up) {
    final commands = _history
        .where((entry) => entry.kind == _EntryKind.command)
        .map((entry) => entry.text)
        .toList(growable: false)
        .reversed
        .toList(growable: false);
    if (commands.isEmpty) return;

    if (up) {
      if (_historyIndex < commands.length - 1) _historyIndex++;
    } else if (_historyIndex > 0) {
      _historyIndex--;
    } else {
      _historyIndex = -1;
      _commandController.clear();
      return;
    }

    if (_historyIndex >= 0 && _historyIndex < commands.length) {
      final cmd = commands[_historyIndex];
      _commandController.text = cmd;
      _commandController.selection = TextSelection.fromPosition(
        TextPosition(offset: cmd.length),
      );
    }
  }

  void _clearHistory() {
    setState(() {
      _history.clear();
      _historyIndex = -1;
    });
  }

  Future<void> _confirmClearHistory() async {
    final l10n = context.l10n;
    final confirmed = await showConfirmClearDialog(
      context,
      title: l10n.repeater_clearHistory,
      message: l10n.repeater_cliClearHistoryConfirm,
    );
    if (confirmed && mounted) _clearHistory();
  }

  String _transcriptText() => _history
      .map((e) => e.kind == _EntryKind.command ? '> ${e.text}' : e.text)
      .join('\n');

  Future<void> _copyText(String text, String toast) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    showDismissibleSnackBar(context, content: Text(toast));
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 80), () {
      if (mounted && _scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final connector = context.watch<MeshCoreConnector>();
    final ready = connector.isConnected && connector.supportsCompanionCli;
    final hasHistory = _history.isNotEmpty;
    final accent = scheme.primary;

    return Scaffold(
      backgroundColor: scheme.surfaceContainerLowest,
      appBar: AppBar(
        backgroundColor: scheme.surfaceContainer,
        foregroundColor: scheme.onSurface,
        title: Text(l10n.companionCli_title),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            tooltip: 'help',
            onPressed: _sending ? null : () => _sendCommand('help'),
          ),
          IconButton(
            icon: const Icon(Icons.copy_outlined),
            tooltip: l10n.repeater_cliTranscriptCopied,
            onPressed: hasHistory
                ? () => _copyText(
                    _transcriptText(),
                    l10n.repeater_cliTranscriptCopied,
                  )
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.clear_all),
            tooltip: l10n.repeater_clearHistory,
            onPressed: hasHistory ? _confirmClearHistory : null,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildCategoryTray(scheme, accent, ready),
          Divider(height: 1, color: scheme.outlineVariant),
          if (connector.isConnected && !connector.supportsCompanionCli)
            MaterialBanner(
              backgroundColor: scheme.errorContainer,
              content: Text(
                l10n.companionCli_requiresFirmware,
                style: TextStyle(color: scheme.onErrorContainer),
              ),
              actions: const [SizedBox.shrink()],
            ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) => Column(
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: constraints.maxHeight / 2,
                    ),
                    child: const SingleChildScrollView(
                      child: RadioDisconnectedBanner(),
                    ),
                  ),
                  Expanded(
                    child: _history.isEmpty
                        ? _buildEmptyState(ready)
                        : _buildCommandHistory(),
                  ),
                ],
              ),
            ),
          ),
          _buildSuggestionsAndHint(scheme, accent, ready),
          Divider(height: 1, color: scheme.outlineVariant),
          _buildInput(context, ready, accent),
        ],
      ),
    );
  }

  Widget _buildCategoryTray(ColorScheme scheme, Color accent, bool ready) {
    final chips = _visibleQuickCommands;
    return Container(
      color: scheme.surfaceContainer,
      padding: const EdgeInsets.only(top: 6, bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: _CliCategory.values
                  .map((category) {
                    final selected = _selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text(category.label),
                        selected: selected,
                        visualDensity: VisualDensity.compact,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = category),
                      ),
                    );
                  })
                  .toList(growable: false),
            ),
          ),
          const SizedBox(height: 4),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: chips
                  .map((spec) {
                    final Color chipColor = spec.isDangerous
                        ? scheme.error
                        : spec.isTemplate
                        ? scheme.secondary
                        : accent;
                    final bool enabled = spec.isLocal
                        ? !_sending && (spec.command != 'tz sync' || ready)
                        : !_sending && ready;
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: GestureDetector(
                        onLongPress: () =>
                            _populateInput(spec.command, hint: spec.hint),
                        child: ActionChip(
                          avatar: spec.isTemplate
                              ? Icon(
                                  Icons.edit_outlined,
                                  size: 15,
                                  color: chipColor,
                                )
                              : spec.isDangerous
                              ? Icon(
                                  Icons.power_settings_new,
                                  size: 15,
                                  color: chipColor,
                                )
                              : null,
                          label: Text(
                            spec.chipLabel,
                            style: MeshTheme.mono(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: chipColor,
                            ),
                          ),
                          tooltip: spec.hint,
                          backgroundColor: chipColor.withValues(alpha: 0.12),
                          side: BorderSide(
                            color: chipColor.withValues(alpha: 0.5),
                          ),
                          onPressed: enabled
                              ? () => _onChipPressed(spec)
                              : null,
                        ),
                      ),
                    );
                  })
                  .toList(growable: false),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionsAndHint(
    ColorScheme scheme,
    Color accent,
    bool ready,
  ) {
    final suggestions = _matchingSuggestions;
    if (suggestions.isEmpty && _activeHint == null) {
      return const SizedBox.shrink();
    }
    return Container(
      width: double.infinity,
      color: scheme.surfaceContainerLow,
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_activeHint != null)
            Padding(
              padding: EdgeInsets.only(bottom: suggestions.isNotEmpty ? 4 : 0),
              child: Text(
                _activeHint!,
                style: MeshTheme.mono(
                  fontSize: 12,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          if (suggestions.isNotEmpty)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: suggestions
                    .map((spec) {
                      final enabled = spec.isLocal
                          ? !_sending
                          : ready && !_sending;
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ActionChip(
                          visualDensity: VisualDensity.compact,
                          label: Text(
                            spec.chipLabel,
                            style: MeshTheme.mono(fontSize: 12, color: accent),
                          ),
                          tooltip: spec.hint,
                          onPressed: enabled || spec.isTemplate
                              ? () => _populateInput(
                                  spec.command,
                                  hint: spec.hint,
                                )
                              : null,
                        ),
                      );
                    })
                    .toList(growable: false),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInput(BuildContext context, bool ready, Color accent) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final canSendLocal =
        _commandController.text.trim().isNotEmpty &&
        const {
          'help',
          '?',
          'clear',
          'cls',
        }.contains(_commandController.text.trim().toLowerCase());
    final sendEnabled = (ready || canSendLocal) && !_sending;

    return Container(
      color: scheme.surfaceContainer,
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              icon: Icon(
                Icons.arrow_upward,
                size: 22,
                color: scheme.onSurfaceVariant,
              ),
              tooltip: l10n.repeater_previousCommand,
              onPressed: () => _navigateHistory(true),
            ),
            IconButton(
              icon: Icon(
                Icons.arrow_downward,
                size: 22,
                color: scheme.onSurfaceVariant,
              ),
              tooltip: l10n.repeater_nextCommand,
              onPressed: () => _navigateHistory(false),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Focus(
                skipTraversal: true,
                onKeyEvent: (node, event) {
                  if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
                    return KeyEventResult.ignored;
                  }
                  if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                    _navigateHistory(true);
                    return KeyEventResult.handled;
                  }
                  if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                    _navigateHistory(false);
                    return KeyEventResult.handled;
                  }
                  return KeyEventResult.ignored;
                },
                child: TextField(
                  controller: _commandController,
                  focusNode: _commandFocusNode,
                  enabled: ready || canSendLocal,
                  autocorrect: false,
                  enableSuggestions: false,
                  style: MeshTheme.mono(fontSize: 15, color: scheme.onSurface),
                  decoration: InputDecoration(
                    hintText: l10n.repeater_enterCommandHint,
                    hintStyle: MeshTheme.mono(
                      fontSize: 15,
                      color: scheme.onSurfaceVariant,
                    ),
                    prefixText: '> ',
                    prefixStyle: MeshTheme.mono(
                      fontSize: 15,
                      color: accent,
                      fontWeight: FontWeight.w700,
                    ),
                    filled: true,
                    fillColor: scheme.surfaceContainerHigh,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(MeshRadii.pill),
                      borderSide: BorderSide(color: scheme.outline),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(MeshRadii.pill),
                      borderSide: BorderSide(color: scheme.outline),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(MeshRadii.pill),
                      borderSide: BorderSide(color: accent, width: 1.5),
                    ),
                  ),
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) {
                    if (sendEnabled) _sendCommand();
                  },
                ),
              ),
            ),
            const SizedBox(width: 6),
            SizedBox(
              width: 48,
              height: 48,
              child: _sending
                  ? Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: accent,
                        ),
                      ),
                    )
                  : IconButton.filledTonal(
                      tooltip: l10n.repeater_cliSend,
                      icon: const Icon(Icons.send, size: 24),
                      onPressed: sendEnabled
                          ? () {
                              HapticFeedback.lightImpact();
                              _sendCommand();
                            }
                          : null,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool ready) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.terminal, size: 48, color: scheme.onSurfaceVariant),
            const SizedBox(height: 12),
            Text(
              l10n.repeater_noCommandsSent,
              textAlign: TextAlign.center,
              style: MeshTheme.mono(fontSize: 15, color: scheme.onSurface),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.repeater_typeCommandOrUseQuick,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                ActionChip(
                  label: Text('help', style: MeshTheme.mono(fontSize: 13)),
                  onPressed: () => _sendCommand('help'),
                ),
                ActionChip(
                  label: Text('ver', style: MeshTheme.mono(fontSize: 13)),
                  onPressed: ready ? () => _sendCommand('ver') : null,
                ),
                ActionChip(
                  label: Text('get radio', style: MeshTheme.mono(fontSize: 13)),
                  onPressed: ready ? () => _sendCommand('get radio') : null,
                ),
                ActionChip(
                  label: Text(
                    'get radio.fem.rxgain',
                    style: MeshTheme.mono(fontSize: 13),
                  ),
                  onPressed: ready
                      ? () => _sendCommand('get radio.fem.rxgain')
                      : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandHistory() {
    final scheme = Theme.of(context).colorScheme;
    final accent = scheme.primary;
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: _history.length,
      itemBuilder: (context, index) {
        final entry = _history[index];
        final isCommand = entry.kind == _EntryKind.command;
        final Color textColor = switch (entry.kind) {
          _EntryKind.command => accent,
          _EntryKind.error => scheme.error,
          _EntryKind.info => scheme.tertiary,
          _EntryKind.response => scheme.onSurface,
        };

        return InkWell(
          onTap: isCommand ? () => _populateInput(entry.text) : null,
          onLongPress: () =>
              _copyText(entry.text, context.l10n.repeater_cliTranscriptCopied),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 20,
                  child: Text(
                    isCommand ? '>' : ' ',
                    style: MeshTheme.mono(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: SelectableText(
                    entry.text,
                    style: MeshTheme.mono(fontSize: 14, color: textColor),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
