import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/app_lock_service.dart';

/// Covers [child] with the lock screen while the app is locked. The pages
/// below stay as they are and are back after unlocking.
class AppLockGate extends StatefulWidget {
  final AppLockService service;
  final Widget child;

  const AppLockGate({super.key, required this.service, required this.child});

  @override
  State<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends State<AppLockGate> {
  bool _wasLocked = false;

  @override
  void initState() {
    super.initState();
    widget.service.addListener(_askOnceLocked);
    _askOnceLocked();
  }

  @override
  void dispose() {
    widget.service.removeListener(_askOnceLocked);
    super.dispose();
  }

  /// Opens the system's prompt once per lock. After a cancelled prompt the
  /// user taps Unlock; asking again by itself would never end.
  void _askOnceLocked() {
    final locked = widget.service.isLocked;
    final isNew = locked && !_wasLocked;
    _wasLocked = locked;
    if (!isNew) return;
    FocusManager.instance.primaryFocus?.unfocus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(widget.service.unlock(context.l10n));
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.service,
      builder: (context, child) {
        final service = widget.service;
        final hidden = service.isLocked || service.isCovered;
        return Stack(
          fit: StackFit.expand,
          children: [
            ExcludeFocus(
              excluding: service.isLocked,
              child: ExcludeSemantics(excluding: hidden, child: child),
            ),
            if (hidden)
              _LockScreen(service: service, showUnlock: service.isLocked),
          ],
        );
      },
      child: widget.child,
    );
  }
}

class _LockScreen extends StatelessWidget {
  final AppLockService service;
  final bool showUnlock;

  const _LockScreen({required this.service, required this.showUnlock});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    return Material(
      color: scheme.surface,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lock_outline, size: 48, color: scheme.primary),
                const SizedBox(height: 16),
                Text(l10n.appTitle, style: theme.textTheme.titleLarge),
                if (showUnlock) ...[
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () => unawaited(service.unlock(l10n)),
                    child: Text(l10n.appLock_unlock),
                  ),
                  if (service.lastAnswer == AppLockAnswer.tooManyAttempts) ...[
                    const SizedBox(height: 16),
                    Text(
                      l10n.appLock_tooManyAttempts,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.error,
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
