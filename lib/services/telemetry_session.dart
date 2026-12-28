import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../models/contact.dart';
import '../models/path_selection.dart';
import '../models/telemetry_reply.dart';
import '../storage/prefs_manager.dart';
import '../storage/telemetry_history_store.dart';
import '../utils/app_logger.dart';

/// What a request ended with, for the page to tell the user.
enum TelemetryRequestResult { received, timedOut, sendFailed }

/// Requests, autorefresh and the replies of one Telemetry visit. The
/// Telemetry page owns it; its History page, opened on top,
/// shares it, so an autorefresh run goes on while the user moves between
/// them and stops when Telemetry closes.
class TelemetrySession extends ChangeNotifier {
  static const int defaultInterval = 20;
  static const int defaultQuantity = 10;
  static const int minInterval = 10;
  static const int maxInterval = 300;
  static const int minQuantity = 1;
  static const int maxQuantity = 10;

  /// Interval steps for the - and + buttons; any value in range can be typed.
  static const List<int> intervalSteps = [
    10, 15, 20, 30, 45, 60, 90, 120, 180, 240, 300, //
  ];

  final MeshCoreConnector connector;
  final Contact contact;
  final bool isSelf;

  /// Called when a request the user started (not autorefresh) ends.
  void Function(TelemetryRequestResult result)? onUserRequestDone;

  TelemetrySession({
    required this.connector,
    required this.contact,
    required this.isSelf,
  }) {
    _loadSettings();
    _frameSubscription = connector.receivedFrames.listen(_onFrame);
    connector.addListener(_onConnector);
    unawaited(_loadSaved());
  }

  /// Saved replies are filed under the radio the app's stores use: the
  /// connected one, or offline the one whose data is shown.
  TelemetryHistoryStore? get _store {
    final radio = connector.storageKeyHex;
    if (radio.isEmpty) return null;
    return TelemetryHistoryStore(
      radioKeyHex: radio,
      nodeKeyHex: contact.publicKeyHex,
    );
  }

  String? _loadedFor;

  /// The store [_saved] came from; replies are only ever written there.
  TelemetryHistoryStore? _savedStore;

  /// Replies from this index on came through the current radio.
  int _mergeFrom = 0;

  /// Bumped by every load and every change the user makes, so a load still
  /// out can't undo a change made meanwhile.
  int _savedGeneration = 0;

  // A page opened before the radio's key was known loads once it is; after
  // a switch to another radio, that radio's saved replies replace these.
  void _onConnector() {
    final key = _store?.key;
    if (key == null || key == _loadedFor) return;
    if (_loadedFor != null) {
      _saved = null;
      _savedStore = null;
      _mergeFrom = _replies.length;
      notifyListeners();
    }
    unawaited(_loadSaved());
  }

  // ---- State read by the pages ----

  final List<TelemetryReply> _replies = [];
  List<TelemetryReply>? _saved;

  /// Replies of this visit, oldest first.
  List<TelemetryReply> get replies => List.unmodifiable(_replies);

  /// Saved replies, oldest first, or null while Remember Replies is off.
  List<TelemetryReply>? get saved =>
      _saved == null ? null : List.unmodifiable(_saved!);

  bool get remembering => _saved != null;

  /// Saved replies from before this visit, which the range choice adds.
  bool get hasEarlierSaved =>
      _saved != null && _saved!.length > _replies.length - _mergeFrom;

  /// The newest reply: this visit's, or else the last saved one.
  TelemetryReply? get latest => _replies.isNotEmpty
      ? _replies.last
      : (_saved == null || _saved!.isEmpty ? null : _saved!.last);

  bool _loading = false;
  bool _barFramePending = false;

  /// A request is out.
  bool get loading => _loading;

  /// The top bar moves: a request is out, or one just ended within a frame.
  bool get barBusy => _loading || _barFramePending;

  /// Why the last request failed (no reply in time, or not sent); null
  /// after a reply.
  TelemetryRequestResult? get lastFailure => _lastFailure;
  TelemetryRequestResult? _lastFailure;

  int interval = defaultInterval;
  int quantity = defaultQuantity;
  bool _autoRunning = false;
  int _autoAttempt = 0;
  int _autoTotal = 0;
  bool _autoLastFailed = false;
  DateTime? _autoNextAt;

  bool get autoRunning => _autoRunning;
  int get autoAttempt => _autoAttempt;
  int get autoTotal => _autoTotal;
  bool get autoLastFailed => _autoLastFailed;

  /// When the next autorefresh request goes, while it waits for its turn.
  DateTime? get autoNextAt => _autoNextAt;

  // ---- Requests ----

  StreamSubscription<Uint8List>? _frameSubscription;
  Timer? _statusTimeout;
  Timer? _autoTimer;
  int _tagData = 0;
  bool _awaitingSent = false;
  bool _activeIsAuto = false;
  PathSelection? _pendingStatusSelection;
  bool _disposed = false;

  void _onFrame(Uint8List frame) {
    if (frame.isEmpty) return;
    final reader = BufferReader(frame);
    try {
      final cmd = reader.readByte();
      if (cmd == respCodeSent && _awaitingSent) {
        _awaitingSent = false;
        reader.skipBytes(1);
        _tagData = reader.readUInt32LE();
        final tripTime = reader.readUInt32LE();
        _statusTimeout?.cancel();
        final isAuto = _activeIsAuto;
        _statusTimeout = Timer(
          Duration(milliseconds: tripTime),
          () => _requestFailed(isAuto),
        );
      }
      // The radio rejected the send: fail now instead of waiting forever.
      if (cmd == respCodeErr && _awaitingSent) {
        _awaitingSent = false;
        _statusTimeout?.cancel();
        _requestFailed(_activeIsAuto);
      }
      if (cmd == pushCodeBinaryResponse) {
        reader.skipBytes(1);
        if (reader.readUInt32LE() != _tagData) return;
        _onReply(reader.readRemainingBytes());
      }
      // Chat contacts answer with a telemetry push.
      if (cmd == pushCodeTelemetryResponse) {
        reader.skipBytes(1);
        final pubkey = reader.readBytes(6);
        if (!listEquals(contact.publicKey.sublist(0, 6), pubkey)) return;
        _onReply(reader.readRemainingBytes());
      }
    } catch (e) {
      appLogger.error('Error parsing incoming frame: $e');
    }
  }

  void _onReply(Uint8List lpp) {
    final reply = TelemetryReply(DateTime.now(), lpp);
    if (!isSelf) {
      final voltage = reply.valuesOf(1)['voltage'];
      if (voltage is num) {
        connector.updateRepeaterBatterySnapshot(
          contact.publicKeyHex,
          (voltage.toDouble() * 1000).round(),
          source: 'telemetry',
        );
      }
      final fix = reply.gpsFix;
      if (fix != null) {
        connector.updateContactLocationFromTelemetry(
          contact.publicKeyHex,
          fix.latitude,
          fix.longitude,
        );
      }
    }
    final isAuto = _activeIsAuto;
    _activeIsAuto = false;
    _statusTimeout?.cancel();
    _replies.add(reply);
    final saved = _saved;
    final savedStore = _savedStore;
    if (saved != null && savedStore != null) {
      saved.add(reply);
      _trimSaved();
      unawaited(savedStore.save(saved));
    }
    _autoLastFailed = false;
    _lastFailure = null;
    _loading = false;
    _recordResult(true);
    notifyListeners();
    if (isAuto) {
      _scheduleNextAuto();
    } else {
      onUserRequestDone?.call(TelemetryRequestResult.received);
    }
  }

  /// The request ended without a reply: [result] is a timeout, or the
  /// request was never sent.
  void _requestFailed(
    bool isAuto, [
    TelemetryRequestResult result = TelemetryRequestResult.timedOut,
  ]) {
    if (_disposed) return;
    _loading = false;
    _activeIsAuto = false;
    _lastFailure = result;
    if (isAuto && _autoRunning) _autoLastFailed = true;
    // Only a request that went out says something about its path.
    if (result == TelemetryRequestResult.timedOut) _recordResult(false);
    notifyListeners();
    if (isAuto) {
      _scheduleNextAuto();
    } else {
      onUserRequestDone?.call(result);
    }
  }

  /// Asks the node for its telemetry.
  Future<void> refresh({bool isAuto = false}) async {
    if (_disposed) return;
    _loading = true;
    _activeIsAuto = isAuto;
    // Keeps the bar requested until a frame has drawn it, so a reply that
    // comes back at once still shows it.
    _barFramePending = true;
    notifyListeners();
    SchedulerBinding.instance.endOfFrame.then((_) {
      if (_disposed) return;
      _barFramePending = false;
      notifyListeners();
    });
    try {
      Uint8List frame;
      if (isSelf) {
        // The connected radio answers its own request: no mesh path.
        frame = buildSendTelemetryReq(null);
        _statusTimeout?.cancel();
        _statusTimeout = Timer(
          const Duration(seconds: 5),
          () => _requestFailed(isAuto),
        );
      } else {
        final selection = await connector.preparePathForContactSend(
          liveContact,
        );
        if (_disposed) return;
        _pendingStatusSelection = selection;
        frame = contact.type != advTypeChat
            ? buildSendBinaryReq(
                contact.publicKey,
                payload: buildTelemetryBinaryPayload(),
              )
            : buildSendTelemetryReq(contact.publicKey);
      }
      // A local self request gets no respCodeSent, so any that arrives
      // belongs to another send and must not replace the 5s self timeout.
      _awaitingSent = !isSelf;
      await connector.sendFrame(frame);
    } catch (e) {
      appLogger.warn('Telemetry request not sent: $e');
      _awaitingSent = false;
      _statusTimeout?.cancel();
      _requestFailed(isAuto, TelemetryRequestResult.sendFailed);
    }
  }

  /// The node as the connector knows it now (its name and path can change
  /// while the page is open), or as it was when the page opened.
  Contact get liveContact => connector.contacts.firstWhere(
    (c) => c.publicKeyHex == contact.publicKeyHex,
    orElse: () => contact,
  );

  void _recordResult(bool success) {
    final selection = _pendingStatusSelection;
    if (selection == null) return;
    connector.recordRepeaterPathResult(contact, selection, success, null);
    _pendingStatusSelection = null;
  }

  // ---- Autorefresh ----

  String get _intervalKey =>
      'telemetry_auto_refresh_interval_${contact.publicKeyHex}';
  String get _quantityKey =>
      'telemetry_auto_refresh_quantity_${contact.publicKeyHex}';

  /// Whether the Autorefresh section shows its settings. Not saved: it is
  /// closed each time Telemetry opens.
  bool autoOpen = false;

  void setAutoOpen(bool open) {
    autoOpen = open;
    notifyListeners();
  }

  void _loadSettings() {
    final prefs = PrefsManager.instance;
    interval = (prefs.getInt(_intervalKey) ?? defaultInterval)
        .clamp(minInterval, maxInterval)
        .toInt();
    quantity = (prefs.getInt(_quantityKey) ?? defaultQuantity)
        .clamp(minQuantity, maxQuantity)
        .toInt();
  }

  /// Interval and quantity are saved per node.
  void setInterval(int seconds) {
    interval = seconds.clamp(minInterval, maxInterval).toInt();
    unawaited(PrefsManager.instance.setInt(_intervalKey, interval));
    notifyListeners();
  }

  void setQuantity(int count) {
    quantity = count.clamp(minQuantity, maxQuantity).toInt();
    unawaited(PrefsManager.instance.setInt(_quantityKey, quantity));
    notifyListeners();
  }

  void startAuto() {
    if (_autoRunning) return;
    _autoRunning = true;
    _autoTotal = quantity;
    _autoAttempt = 0;
    _autoLastFailed = false;
    notifyListeners();
    _runAuto();
  }

  void stopAuto() {
    _autoTimer?.cancel();
    _autoTimer = null;
    _autoNextAt = null;
    if (!_autoRunning) return;
    _autoRunning = false;
    if (!_disposed) notifyListeners();
  }

  void _runAuto() {
    if (!_autoRunning || _disposed) return;
    _autoNextAt = null;
    _autoAttempt += 1;
    unawaited(refresh(isAuto: true));
  }

  void _scheduleNextAuto() {
    if (!_autoRunning || _disposed) return;
    _autoTimer?.cancel();
    if (_autoAttempt >= _autoTotal) {
      stopAuto();
      return;
    }
    // The interval starts once the request has ended (reply, timeout or
    // send error), so a slow reply doesn't shorten the pause.
    _autoNextAt = DateTime.now().add(Duration(seconds: interval));
    notifyListeners();
    _autoTimer = Timer(Duration(seconds: interval), _runAuto);
  }

  // ---- Remember Replies ----

  Future<void> _loadSaved() async {
    final store = _store;
    if (store == null) return;
    _loadedFor = store.key;
    final generation = ++_savedGeneration;
    final saved = await store.load();
    if (_disposed || generation != _savedGeneration || saved == null) return;
    // Replies of this visit, through this radio, that came during the load.
    final missed = _replies.skip(_mergeFrom);
    _saved = [...saved, ...missed];
    _savedStore = store;
    _trimSaved();
    notifyListeners();
    if (missed.isNotEmpty) unawaited(store.save(_saved!));
  }

  void _trimSaved() {
    final saved = _saved!;
    final extra = saved.length - TelemetryHistoryStore.maxReplies;
    if (extra > 0) saved.removeRange(0, extra);
  }

  /// Turning on saves this visit's replies too; turning off deletes every
  /// saved reply of this node.
  Future<void> setRemembering(bool on) async {
    final store = _store;
    if (store == null) return;
    _savedGeneration++;
    if (on) {
      if (_saved != null) return;
      _saved = _replies.skip(_mergeFrom).toList();
      _savedStore = store;
      _trimSaved();
      notifyListeners();
      await store.save(_saved!);
    } else {
      _saved = null;
      _savedStore = null;
      notifyListeners();
      await store.remove();
    }
  }

  /// Deletes the saved replies and keeps remembering new ones.
  Future<void> clearSaved() async {
    final store = _savedStore;
    if (_saved == null || store == null) return;
    _savedGeneration++;
    _saved = [];
    notifyListeners();
    await store.save(const []);
  }

  /// Remember Replies needs a radio to file the replies under.
  bool get canRemember => _store != null;

  @override
  void dispose() {
    _disposed = true;
    connector.removeListener(_onConnector);
    _frameSubscription?.cancel();
    _statusTimeout?.cancel();
    _autoTimer?.cancel();
    super.dispose();
  }
}
