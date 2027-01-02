import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../services/app_settings_service.dart';
import '../services/storage_service.dart';
import '../services/repeater_command_service.dart';
import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../theme/mesh_theme.dart';
import '../widgets/mesh_ui.dart';
import '../utils/app_logger.dart';
import '../helpers/utf8_length_limiter.dart';
import 'login_dialog_parts.dart';
import '../utils/radio_guard.dart';

class RepeaterLoginDialog extends StatefulWidget {
  final Contact repeater;
  final Function(String password, bool isAdmin) onLogin;

  const RepeaterLoginDialog({
    super.key,
    required this.repeater,
    required this.onLogin,
  });

  @override
  State<RepeaterLoginDialog> createState() => _RepeaterLoginDialogState();
}

class _RepeaterLoginDialogState extends State<RepeaterLoginDialog> {
  final TextEditingController _passwordController = TextEditingController();
  final StorageService _storage = StorageService();
  bool _savePassword = false;
  bool _isLoading = true;
  bool _obscurePassword = true;
  late MeshCoreConnector _connector;
  int _currentAttempt = 0;
  LoginProblem? _problem;

  /// The login that started by itself with the saved password is running.
  bool _isAutoLogin = false;

  /// Goes up when a login is cancelled, so its late results are ignored.
  int _loginRun = 0;
  Completer<bool?>? _pendingReply;

  // The user did not ask for the automatic login, so it is sent only once.
  int get _maxAttempts => _isAutoLogin
      ? 1
      : context.read<AppSettingsService>().settings.loginAttempts;

  @override
  void initState() {
    super.initState();
    _connector = Provider.of<MeshCoreConnector>(context, listen: false);
    _loadSavedPassword();
  }

  Future<void> _loadSavedPassword() async {
    final savedPassword = await _storage.getRepeaterPassword(
      widget.repeater.publicKeyHex,
    );
    if (!mounted) return;
    if (savedPassword != null) {
      setState(() {
        _passwordController.text = savedPassword;
        _savePassword = true;
        _isLoading = false;
        _isAutoLogin = _connector.isConnected;
      });
      if (_isAutoLogin) await _handleLogin();
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  void _cancelAutoLogin() {
    _loginRun++;
    final pending = _pendingReply;
    if (pending != null && !pending.isCompleted) pending.complete(null);
    setState(() {
      _isAutoLogin = false;
      _isLoggingIn = false;
    });
  }

  void _showProblem(LoginProblem problem) {
    if (!mounted) return;
    setState(() {
      _isAutoLogin = false;
      _isLoggingIn = false;
      _problem = problem;
    });
  }

  bool _isLoggingIn = false;

  int _resolveRepeaterIndex = -1;
  Contact _resolveRepeater(MeshCoreConnector connector) {
    if (_resolveRepeaterIndex >= 0 &&
        _resolveRepeaterIndex < connector.contacts.length &&
        connector.contacts[_resolveRepeaterIndex].publicKeyHex ==
            widget.repeater.publicKeyHex) {
      return connector.contacts[_resolveRepeaterIndex];
    }
    _resolveRepeaterIndex = connector.contacts.indexWhere(
      (c) => c.publicKeyHex == widget.repeater.publicKeyHex,
    );
    if (_resolveRepeaterIndex == -1) {
      return widget.repeater;
    }
    return connector.contacts[_resolveRepeaterIndex];
  }

  Future<void> _handleLogin() async {
    if (_isLoggingIn) return;
    if (!ensureRadioConnected(context)) return;

    setState(() {
      _isLoggingIn = true;
      _currentAttempt = 0;
      _problem = null;
    });

    final run = ++_loginRun;
    // Read now: the dialog can be closed while an attempt waits for its answer.
    final maxAttempts = _maxAttempts;
    try {
      final password = _passwordController.text;
      final repeater = _resolveRepeater(_connector);
      appLogger.info(
        'Login started for ${repeater.name} (${repeater.publicKeyHex})',
        tag: 'RepeaterLogin',
      );
      final selection = await _connector.preparePathForContactSend(repeater);
      final loginFrame = buildSendLoginFrame(repeater.publicKey, password);
      final pathLengthValue = selection.useFlood ? -1 : selection.hopCount;
      final responseBytes = loginFrame.length > maxFrameSize
          ? loginFrame.length
          : maxFrameSize;
      final timeoutMs = _connector.calculateTimeout(
        pathLength: pathLengthValue,
        messageBytes: responseBytes,
      );
      final timeoutSeconds = (timeoutMs / 1000).ceil();
      final timeout = Duration(milliseconds: timeoutMs + 2000);
      final selectionLabel = selection.useFlood
          ? 'flood'
          : '${selection.hopCount} hops';
      appLogger.info('Login routing: $selectionLabel', tag: 'RepeaterLogin');
      bool? loginResult;
      bool isAdmin = false;
      for (int attempt = 0; attempt < maxAttempts; attempt++) {
        if (!mounted || run != _loginRun) return;
        setState(() {
          _currentAttempt = attempt + 1;
        });

        appLogger.info(
          'Sending login attempt ${attempt + 1}/$maxAttempts',
          tag: 'RepeaterLogin',
        );
        await _connector.sendFrame(loginFrame);

        (loginResult, isAdmin) = await _awaitLoginResponse(timeout);
        if (run != _loginRun) return;
        if (loginResult == true) {
          appLogger.info(
            'Login succeeded for ${repeater.name}',
            tag: 'RepeaterLogin',
          );
          break;
        }
        if (loginResult == false) {
          appLogger.warn(
            'Login failed for ${repeater.name}',
            tag: 'RepeaterLogin',
          );
          break;
        }
        appLogger.warn(
          'Login attempt ${attempt + 1} timed out after ${timeoutSeconds}s',
          tag: 'RepeaterLogin',
        );
      }

      if (loginResult == null) {
        appLogger.warn(
          'Login timed out for ${repeater.name}',
          tag: 'RepeaterLogin',
        );
      }

      if (loginResult == true) {
        _connector.recordRepeaterPathResult(repeater, selection, true, null);
      } else {
        _connector.recordRepeaterPathResult(repeater, selection, false, null);
      }

      if (loginResult != true) {
        _showProblem(
          loginResult == false
              ? LoginProblem.passwordRejected
              : LoginProblem.noAnswer,
        );
        return;
      }

      // If we got a response, login succeeded
      // Save password if requested
      if (_savePassword) {
        await _storage.saveRepeaterPassword(
          widget.repeater.publicKeyHex,
          password,
        );
      } else {
        // Remove saved password if user unchecked the box
        await _storage.removeRepeaterPassword(widget.repeater.publicKeyHex);
      }

      final globalClockSync = mounted
          ? context.read<AppSettingsService>().settings.clockSyncAfterLogin
          : false;
      final autoClockSync = await _storage.repeaterClockSyncAfterLogin(
        widget.repeater.publicKeyHex,
        globalDefault: globalClockSync,
      );
      if (autoClockSync) {
        try {
          final timestampSeconds =
              DateTime.now().millisecondsSinceEpoch ~/ 1000;
          await _connector.sendFrame(
            buildSendCliCommandFrame(
              repeater.publicKey,
              normalizeRepeaterClockSyncCommand(
                'clock sync',
                nowSeconds: timestampSeconds,
              ),
              timestampSeconds: timestampSeconds,
            ),
          );
        } catch (e) {
          appLogger.warn(
            'Auto clock sync failed for ${repeater.name}: $e',
            tag: 'RepeaterLogin',
          );
        }
      }

      // Cancel may have been tapped since the answer came.
      if (mounted && run == _loginRun) {
        Navigator.pop(context, password);
        Future.microtask(() => widget.onLogin(password, isAdmin));
      }
    } catch (e) {
      if (run != _loginRun) return;
      final repeater = _resolveRepeater(_connector);
      appLogger.warn(
        'Login error for ${repeater.name}: $e',
        tag: 'RepeaterLogin',
      );
      _showProblem(LoginProblem.notSent);
    }
  }

  // _awaitLoginResponse returns a record of bool, for success and if the client is an admin
  Future<(bool?, bool)> _awaitLoginResponse(Duration timeout) async {
    final completer = _pendingReply = Completer<bool?>();
    Timer? timer;
    StreamSubscription<Uint8List>? subscription;
    final targetPrefix = widget.repeater.publicKey.sublist(0, 6);
    bool isAdmin = false;
    subscription = _connector.receivedFrames.listen((frame) {
      if (frame.isEmpty) return;
      final code = frame[0];
      if (code != pushCodeLoginSuccess && code != pushCodeLoginFail) return;
      if (frame.length < 8) return;
      // NOTE: a bug in the repeater firmware only ever sends 1 or 0 back, not the
      // expected client permissions
      isAdmin = (frame[1] == 1);
      final prefix = frame.sublist(2, 8);
      if (!listEquals(prefix, targetPrefix)) return;

      if (completer.isCompleted) return;
      completer.complete(code == pushCodeLoginSuccess);
      subscription?.cancel();
      timer?.cancel();
    });

    timer = Timer(timeout, () {
      if (!completer.isCompleted) {
        completer.complete(null);
        subscription?.cancel();
      }
    });

    final result = await completer.future;
    timer.cancel();
    await subscription.cancel();
    return (result, isAdmin);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final connector = context.watch<MeshCoreConnector>();
    final repeater = _resolveRepeater(connector);
    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      titlePadding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      contentPadding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      title: Row(
        children: [
          AvatarCircle(
            name: repeater.displayName,
            size: 40,
            color: MeshPalette.warn,
            icon: Icons.cell_tower,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.login_repeaterLogin,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  repeater.displayName,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.normal,
                    color: scheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
      content: _isLoading
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: CircularProgressIndicator(),
              ),
            )
          : _isAutoLogin
          ? SavedPasswordLoginProgress(
              attempt: _currentAttempt,
              maxAttempts: _maxAttempts,
            )
          : SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.login_repeaterDescription,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  if (_problem != null) ...[
                    LoginProblemMessage(problem: _problem!, contact: repeater),
                    const SizedBox(height: 12),
                  ],
                  TextField(
                    // Keeps the focus when the message above goes away.
                    key: const ValueKey('login_password'),
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    // Firmware stores at most 15 bytes (CommonCLI.h password[16]).
                    inputFormatters: const [
                      Utf8LengthLimitingTextInputFormatter(20),
                    ],
                    decoration: InputDecoration(
                      labelText: l10n.login_password,
                      hintText: l10n.login_enterPassword,
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        tooltip: _obscurePassword
                            ? l10n.login_showPassword
                            : l10n.login_hidePassword,
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                    onChanged: (_) {
                      if (_problem != null) setState(() => _problem = null);
                    },
                    onSubmitted: (_) => _handleLogin(),
                    autofocus:
                        context
                            .watch<AppSettingsService>()
                            .settings
                            .loginPasswordAutofocus &&
                        _passwordController.text.isEmpty,
                  ),
                  const SizedBox(height: 12),
                  CheckboxListTile(
                    value: _savePassword,
                    onChanged: (value) {
                      setState(() {
                        _savePassword = value ?? false;
                      });
                    },
                    title: Text(
                      l10n.login_savePassword,
                      style: const TextStyle(fontSize: 14),
                    ),
                    subtitle: Text(
                      l10n.login_savePasswordSubtitle,
                      style: const TextStyle(fontSize: 12),
                    ),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                  // No answer shows the same controls in the message above.
                  if (_problem != LoginProblem.noAnswer)
                    ExpansionTile(
                      title: Text(l10n.login_advanced),
                      tilePadding: EdgeInsets.zero,
                      childrenPadding: EdgeInsets.zero,
                      expandedCrossAxisAlignment: CrossAxisAlignment.start,
                      shape: const Border(),
                      collapsedShape: const Border(),
                      children: [LoginRoutingControls(contact: repeater)],
                    ),
                ],
              ),
            ),
      actions: [
        TextButton(
          onPressed: _isAutoLogin
              ? _cancelAutoLogin
              : () => Navigator.pop(context),
          child: Text(l10n.common_cancel),
        ),
        if (_isAutoLogin)
          const SizedBox.shrink()
        else if (_isLoggingIn)
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: null,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: scheme.onPrimary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(l10n.login_attempt(_currentAttempt, _maxAttempts)),
                ],
              ),
            ),
          )
        else
          FilledButton.icon(
            onPressed: _isLoading ? null : _handleLogin,
            icon: const Icon(Icons.login, size: 18),
            label: Text(l10n.login_login),
          ),
      ],
    );
  }
}
