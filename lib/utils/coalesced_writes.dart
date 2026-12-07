import 'dart:async';

import 'app_logger.dart';

/// Collapses repeated persistence requests for the same key into one write.
///
/// Busy meshes deliver many frames a second, and each one used to rewrite a
/// whole JSON blob (a channel's history, the contact list). Every write is a
/// full re-encode plus a SharedPreferences write: on Linux/Windows that
/// rewrites the entire prefs file synchronously, on Android/iOS it ships the
/// blob across the platform channel. Scheduling instead keeps only the latest
/// writer per key and runs them all once [delay] after the first request.
class CoalescedWrites {
  CoalescedWrites({this.delay = const Duration(milliseconds: 750)});

  final Duration delay;
  final Map<String, Future<void> Function()> _pending = {};
  final Map<String, Set<Future<void>>> _inFlight = {};
  Timer? _timer;

  bool get hasPending => _pending.isNotEmpty;

  /// Queues [write] under [key], replacing any write already queued for it.
  /// [write] should read the current state when it runs, not a snapshot.
  void schedule(String key, Future<void> Function() write) {
    _pending[key] = write;
    _timer ??= Timer(delay, () => unawaited(flush()));
  }

  /// Drops the queued write for [key], e.g. because an immediate write of
  /// newer state or a delete just superseded it.
  void cancel(String key) {
    _pending.remove(key);
  }

  /// Runs every queued write now. All writes are started synchronously before
  /// the first await, so a store that reads its scoped key on entry still sees
  /// the key that was current when the write was queued.
  Future<void> flush() async {
    _timer?.cancel();
    _timer = null;
    final writes = Map.of(_pending);
    _pending.clear();
    for (final entry in writes.entries) {
      _startWrite(entry.key, entry.value);
    }
    await Future.wait(_inFlight.values.expand((writes) => writes));
  }

  /// Runs the pending write for [key] and waits for its in-flight writes.
  /// Other keys keep their scheduled batching window.
  Future<void> flushKey(String key) async {
    final write = _pending.remove(key);
    if (_pending.isEmpty) {
      _timer?.cancel();
      _timer = null;
    }
    if (write != null) _startWrite(key, write);
    final inFlight = _inFlight[key];
    if (inFlight != null) await Future.wait(inFlight);
  }

  void _startWrite(String key, Future<void> Function() write) {
    // Callers fire and forget, so a failed write is logged rather than left
    // as an unhandled async error, and never stops the other writes.
    try {
      final future = write().catchError(_logFailure);
      final inFlight = _inFlight.putIfAbsent(key, () => {});
      inFlight.add(future);
      unawaited(
        future.whenComplete(() {
          inFlight.remove(future);
          if (inFlight.isEmpty) _inFlight.remove(key);
        }),
      );
    } catch (error) {
      _logFailure(error);
    }
  }

  static void _logFailure(Object error) {
    appLogger.warn('Coalesced write failed: $error', tag: 'Storage');
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
    _pending.clear();
  }
}
