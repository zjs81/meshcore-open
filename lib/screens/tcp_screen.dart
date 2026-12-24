import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../models/tcp_connection.dart';
import '../services/app_settings_service.dart';
import '../theme/mesh_theme.dart';
import '../widgets/mesh_ui.dart';
import '../helpers/snack_bar_builder.dart';
import '../utils/main_navigation.dart';
import '../widgets/tcp_connection_dialog.dart';

class TcpScreen extends StatefulWidget {
  const TcpScreen({super.key});

  @override
  State<TcpScreen> createState() => _TcpScreenState();
}

class _TcpScreenState extends State<TcpScreen> {
  late final TextEditingController _hostController;
  late final TextEditingController _portController;
  late final MeshCoreConnector _connector;
  late final VoidCallback _connectionListener;
  bool _navigatedToChannels = false;
  bool _startedConnect = false;
  String? _hostError;
  String? _portError;

  @override
  void initState() {
    super.initState();
    _hostController = TextEditingController(
      text: context.read<AppSettingsService>().settings.tcpServerAddress,
    );
    _portController = TextEditingController(
      text: context.read<AppSettingsService>().settings.tcpServerPort > 0
          ? context.read<AppSettingsService>().settings.tcpServerPort.toString()
          : '',
    );
    _connector = context.read<MeshCoreConnector>();

    _connectionListener = () {
      if (!mounted) return;
      if (_connector.state == MeshCoreConnectionState.disconnected) {
        _navigatedToChannels = false;
      }
      // Only navigate while this route is on top; otherwise a reconnect
      // would replace whatever screen the user has pushed above it.
      final isCurrentRoute = ModalRoute.of(context)?.isCurrent ?? true;
      if (_connector.state == MeshCoreConnectionState.connected &&
          _connector.isTcpTransportConnected &&
          isCurrentRoute &&
          !_navigatedToChannels) {
        context.read<AppSettingsService>().setTcpServerAddress(
          _hostController.text,
        );
        context.read<AppSettingsService>().setTcpServerPort(
          int.tryParse(_portController.text) ?? 0,
        );
        _navigatedToChannels = true;
        navigateToMainAfterConnect(context);
      }
    };
    _connector.addListener(_connectionListener);
  }

  @override
  void dispose() {
    _hostController.dispose();
    _portController.dispose();
    _connector.removeListener(_connectionListener);
    // Only cancel a connection this tab started; an automatic reconnect is
    // left alone.
    if (_startedConnect &&
        !_navigatedToChannels &&
        _connector.activeTransport == MeshCoreTransportType.tcp &&
        _connector.state != MeshCoreConnectionState.disconnected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        unawaited(_connector.disconnect(manual: true));
      });
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Consumer<MeshCoreConnector>(
          builder: (context, connector, child) {
            final isConnecting =
                connector.state == MeshCoreConnectionState.connecting &&
                connector.activeTransport == MeshCoreTransportType.tcp;
            // Connect is only available from a fully disconnected state —
            // scanning, connecting, or an active session must settle first.
            final isButtonDisabled =
                connector.state != MeshCoreConnectionState.disconnected;
            return ListView(
              padding: const EdgeInsets.only(top: 8, bottom: 32),
              children: [
                // Connection form
                MeshCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: _hostController,
                        decoration: InputDecoration(
                          labelText: context.l10n.tcpHostLabel,
                          hintText: context.l10n.tcpHostHint,
                          errorText: _hostError,
                          errorMaxLines: 3,
                        ),
                        enabled: !isConnecting,
                        keyboardType: TextInputType.url,
                        onChanged: (_) {
                          if (_hostError != null) {
                            setState(() => _hostError = null);
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _portController,
                        decoration: InputDecoration(
                          labelText: context.l10n.tcpPortLabel,
                          hintText: context.l10n.tcpPortHint,
                          errorText: _portError,
                          errorMaxLines: 3,
                        ),
                        enabled: !isConnecting,
                        keyboardType: TextInputType.number,
                        onChanged: (_) {
                          if (_portError != null) {
                            setState(() => _portError = null);
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        key: const Key('tcp_connect_button'),
                        onPressed: isButtonDisabled
                            ? null
                            : () {
                                HapticFeedback.lightImpact();
                                _connectTcp();
                              },
                        icon: isConnecting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.lan),
                        label: Text(
                          isConnecting
                              ? context.l10n.scanner_connecting
                              : context.l10n.common_connect,
                        ),
                      ),
                    ],
                  ),
                ),

                _buildSaved(context, enabled: !isButtonDisabled),

                // Last used endpoint
                if (connector.activeTcpEndpoint != null &&
                    connector.isTcpTransportConnected) ...[
                  SectionHeader(context.l10n.tcpConnectedToHeader),
                  MeshCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.lan,
                          size: 20,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            connector.activeTcpEndpoint!,
                            style: MeshTheme.mono(
                              fontSize: 15,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _connectTcp() async {
    if (_connector.state == MeshCoreConnectionState.connecting ||
        _connector.state == MeshCoreConnectionState.connected ||
        _connector.state == MeshCoreConnectionState.disconnecting) {
      return;
    }

    final host = _hostController.text.trim();
    final parsedPort = int.tryParse(_portController.text.trim());
    final hostError = host.isEmpty ? context.l10n.tcpErrorHostRequired : null;
    final portError = parsedPort == null || parsedPort < 1 || parsedPort > 65535
        ? context.l10n.tcpErrorPortInvalid
        : null;
    setState(() {
      _hostError = hostError;
      _portError = portError;
    });
    if (hostError != null || portError != null || parsedPort == null) {
      return;
    }

    _startedConnect = true;
    final settings = context.read<AppSettingsService>();
    try {
      await _connector.connectTcp(host: host, port: parsedPort);
      // Returns without an error too when cancelled or replaced by another
      // connection.
      if (_connector.isTcpTransportConnected &&
          _connector.activeTcpEndpoint == '$host:$parsedPort') {
        await settings.rememberTcpConnection(host, parsedPort);
      }
    } catch (error) {
      if (!mounted) return;
      _showError(_friendlyErrorMessage(error));
    }
  }

  Widget _buildSaved(BuildContext context, {required bool enabled}) {
    final saved = context.select<AppSettingsService, List<TcpConnection>>(
      (s) => s.settings.savedTcpConnections,
    );
    if (saved.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(context.l10n.tcpSaved_header),
        MeshCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (i, connection) in saved.indexed) ...[
                if (i > 0) const Divider(height: 1, indent: 16),
                _buildSavedRow(context, connection, enabled: enabled),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSavedRow(
    BuildContext context,
    TcpConnection connection, {
    required bool enabled,
  }) {
    final l10n = context.l10n;
    final named = connection.name.isNotEmpty;
    return ListTile(
      contentPadding: const EdgeInsetsDirectional.only(start: 16, end: 4),
      enabled: enabled,
      leading: const Icon(Icons.lan_outlined),
      title: Text(named ? connection.name : connection.endpoint),
      subtitle: named ? Text(connection.endpoint) : null,
      onTap: () => _connectSaved(connection),
      trailing: PopupMenuButton<void>(
        tooltip: l10n.contacts_moreOptions,
        icon: const Icon(Icons.more_vert),
        itemBuilder: (_) => [
          PopupMenuItem(
            onTap: () => _editSaved(connection),
            child: MeshMenuItemRow(
              icon: Icons.edit_outlined,
              label: l10n.common_edit,
            ),
          ),
          PopupMenuItem(
            onTap: () => _removeSaved(connection),
            child: MeshMenuItemRow(
              icon: Icons.delete_outline,
              label: l10n.common_remove,
              color: Theme.of(context).colorScheme.error,
            ),
          ),
        ],
      ),
    );
  }

  void _connectSaved(TcpConnection connection) {
    HapticFeedback.lightImpact();
    // The fields hold what is being connected to, and become the last used
    // endpoint.
    _hostController.text = connection.host;
    _portController.text = '${connection.port}';
    _connectTcp();
  }

  Future<void> _editSaved(TcpConnection connection) async {
    final edited = await showTcpConnectionDialog(context, connection);
    if (edited == null || !mounted) return;
    await context.read<AppSettingsService>().updateTcpConnection(
      connection,
      edited,
    );
  }

  void _removeSaved(TcpConnection connection) {
    final l10n = context.l10n;
    final settings = context.read<AppSettingsService>();
    final index = settings.settings.savedTcpConnections.indexOf(connection);
    List<TcpConnection> others() => [
      for (final c in settings.settings.savedTcpConnections)
        if (!c.sameEndpoint(connection)) c,
    ];
    unawaited(settings.setSavedTcpConnections(others()));
    showDismissibleSnackBar(
      context,
      content: Text(
        l10n.tcpSaved_removed(
          connection.name.isEmpty ? connection.endpoint : connection.name,
        ),
      ),
      action: SnackBarAction(
        label: l10n.common_undo,
        onPressed: () {
          final list = others();
          list.insert(index.clamp(0, list.length), connection);
          settings.setSavedTcpConnections(list);
        },
      ),
    );
  }

  void _showError(String message) {
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(message),
      backgroundColor: Theme.of(context).colorScheme.error,
    );
  }

  String _friendlyErrorMessage(Object error) {
    if (error is UnsupportedError) {
      return context.l10n.tcpErrorUnsupported;
    }
    if (error is TimeoutException) {
      return context.l10n.tcpErrorTimedOut;
    }
    if (error is StateError) {
      return context.l10n.tcpConnectionFailed(error.message);
    }
    if (error is ArgumentError) {
      return context.l10n.tcpConnectionFailed(
        error.message?.toString() ?? error.toString(),
      );
    }
    return context.l10n.tcpConnectionFailed(error.toString());
  }
}
