import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:crypto/crypto.dart' as crypto;
import 'package:meshcore_open/storage/region_store.dart';
import 'package:pointycastle/export.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_blue_plus_platform_interface/flutter_blue_plus_platform_interface.dart';

import '../utils/advert_signature.dart';
import '../models/channel.dart';
import '../models/channel_message.dart';
import '../models/chat_compression_mode.dart';
import '../models/bookmarked_message.dart';
import '../models/mesh_event.dart';
import '../models/companion_radio_stats.dart';
import '../models/heard_repeaters.dart';
import '../models/radio_stats_history.dart';
import '../models/contact.dart';
import '../models/message_filter.dart';
import '../models/message.dart';
import '../models/message_reply.dart';
import '../models/path_selection.dart';
import '../models/send_attempt_plan.dart';
import '../models/translation_support.dart';
import '../helpers/radio_name.dart';
import '../helpers/reaction_helper.dart';
import '../helpers/channel_resend_coverage.dart';
import '../helpers/cyr2lat.dart';
import '../helpers/path_helper.dart';
import '../helpers/smaz.dart';
import '../services/app_debug_log_service.dart';
import '../services/ble_debug_log_service.dart';
import '../services/linux_ble_error_classifier.dart';
import '../services/linux_ble_pairing_service_stub.dart'
    if (dart.library.io) '../services/linux_ble_pairing_service.dart';
import '../services/image_chunk_transport.dart'
    show
        ImageChunkHeader,
        ImageChunkOutcome,
        ImageChunkTransport,
        ParsedChannelData,
        buildSendChannelDataFrame,
        dataTypeAeicImage,
        kImageReassemblyTtl,
        kMaxChannelDataPayload,
        outPathUnknown,
        parseChannelDataFrame,
        parseImageChunkHeader,
        respCodeChannelDataRecv,
        senderPrefixFromKey;
import '../services/mcoimg/mcoimg_incoming.dart';
import '../services/mcoimg/mcoimg_transport.dart'
    show
        McoimgChannelDispatch,
        decodeMcoimgEnvelope,
        isMcoimgChannelDataType,
        mcoimgAppDataType;
import '../services/image_codec_service.dart';
import '../services/received_image_store.dart';
import '../services/message_filter/message_filter_service.dart';
import '../services/message_fragments.dart';
import '../services/message_retry_service.dart';
import '../services/path_history_service.dart';
import '../services/app_settings_service.dart'
    show AppSettingsService, ChannelNotificationMode;
import '../services/background_service.dart';
import '../services/timeout_prediction_service.dart';
import '../services/translation_service.dart';
import '../services/notification_reply.dart';
import '../services/notification_service.dart';
import 'meshcore_connector_usb.dart';
import 'meshcore_connector_tcp.dart';
import '../storage/bookmark_store.dart';
import '../storage/channel_message_store.dart';
import '../storage/history_archive.dart';
import '../chats/channel_pin_store.dart';
import '../storage/channel_order_store.dart';
import '../storage/channel_settings_store.dart';
import '../storage/channel_region_store.dart';
import '../storage/channel_storage_migration.dart';
import '../storage/channel_store.dart';
import '../storage/contact_added_at_store.dart';
import '../storage/contact_discovery_store.dart';
import '../storage/contact_settings_store.dart';
import '../storage/contact_store.dart';
import '../storage/last_radio_store.dart';
import '../storage/message_store.dart';
import '../storage/telemetry_history_store.dart';
import '../storage/unread_store.dart';
import '../review_mode/review_mode_storage.dart';
import '../review_mode/review_radio.dart';
import '../utils/app_logger.dart';
import '../utils/contact_qr.dart';
import '../utils/contact_qr_frame.dart';
import '../utils/battery_utils.dart';
import '../utils/platform_info.dart';
import 'meshcore_uuids.dart';
import 'meshcore_protocol.dart';
import 'pending_command_replies.dart';
import 'raw_packet.dart';
import '../utils/coalesced_writes.dart';

/// A repeater heard in the last 30 minutes, from [HeardRepeaters].
class DirectRepeater {
  final List<int> pubkeyPrefix;
  final String? contactKeyHex;

  /// The average SNR of its packets in [HeardRepeaters.window].
  final double snr;

  /// The SNR of its latest packet.
  final double lastSnr;
  final DateTime lastUpdated;

  /// See [HeardRepeater.shared].
  final bool shared;

  DirectRepeater({
    required List<int> pubkeyPrefix,
    this.contactKeyHex,
    required this.snr,
    double? lastSnr,
    DateTime? lastUpdated,
    this.shared = false,
  }) : pubkeyPrefix = List.unmodifiable(pubkeyPrefix),
       lastSnr = lastSnr ?? snr,
       lastUpdated = lastUpdated ?? DateTime.now();

  String get pubkeyPrefixHex => pubkeyPrefix
      .map((b) => b.toRadixString(16).padLeft(2, '0').toUpperCase())
      .join();

  /// Whether the path's first hop is this repeater, at any hash width: one
  /// ID starts with the other (the full key, when known, matches them all).
  bool matchesPathStart(List<int> pathBytes, int pathHashByteWidth) {
    final width = pathHashByteWidth.clamp(1, 4).toInt();
    if (pathBytes.length < width) return false;
    final hop = PathHelper.formatHopHex(pathBytes.sublist(0, width));
    final id = contactKeyHex?.toUpperCase() ?? pubkeyPrefixHex;
    return id.startsWith(hop) || hop.startsWith(id);
  }

  /// Higher SNR first, by hundredths of a dB; recency only breaks ties.
  int get ranking {
    final windowSecs = HeardRepeaters.window.inSeconds;
    final ageSecs = DateTime.now().difference(lastUpdated).inSeconds;
    final recency = (windowSecs - ageSecs).clamp(0, windowSecs);
    return (snr * 100).round() * (windowSecs + 1) + recency;
  }
}

enum MeshCoreConnectionState {
  disconnected,
  scanning,
  connecting,
  connected,
  disconnecting,
}

enum MeshCoreTransportType { bluetooth, usb, tcp, review }

/// Thrown by [MeshCoreConnector.sendFrame] when no radio is connected.
class RadioNotConnectedException implements Exception {
  const RadioNotConnectedException();

  @override
  String toString() => 'Exception: Not connected to a MeshCore device';
}

/// A failed Web Bluetooth connect with a known cause, so the scanner can say
/// what to do.
enum WebBluetoothFailure { noAnswer, pairing, forgotten }

class WebBluetoothConnectException implements Exception {
  const WebBluetoothConnectException(this.failure, this.error);

  final WebBluetoothFailure failure;
  final Object error;

  @override
  String toString() => error.toString();
}

class RepeaterBatterySnapshot {
  final int millivolts;
  final DateTime updatedAt;
  final String source;

  const RepeaterBatterySnapshot({
    required this.millivolts,
    required this.updatedAt,
    required this.source,
  });
}

class MeshCoreRadioStateSnapshot {
  final int freqHz;
  final int bwHz;
  final int sf;
  final int cr;
  final int txPowerDbm;

  const MeshCoreRadioStateSnapshot({
    required this.freqHz,
    required this.bwHz,
    required this.sf,
    required this.cr,
    required this.txPowerDbm,
  });
}

/// One packet of a two-packet direct message. [bubbleId] is null for the first
/// packet, whose own message is the bubble; [next] is the packet after it.
typedef _DmFragment = ({
  String? bubbleId,
  String bubbleText,
  String packet,
  String? next,
});

/// What [MeshCoreConnector.readChannelPacket] reads from a heard channel
/// packet.
typedef ChannelPacketRead = ({
  Channel channel,
  int? dataType,
  Uint8List? data,
  String? sender,
  String? text,
  DateTime? sentAt,
  bool compressed,
});

class MeshCoreConnector extends ChangeNotifier {
  // Message windowing to limit memory usage
  static const int _messageWindowSize = 200;

  // Cap on discovered (non-contact) nodes retained in memory. Adverts arrive
  // continuously from the whole mesh, so without a bound this list grows for
  // as long as the app stays connected. When full, the stalest node (oldest
  // lastSeen) is evicted to make room for a newly heard one.
  static const int maxDiscoveredContacts = 500;

  MeshCoreConnectionState _state = MeshCoreConnectionState.disconnected;
  BluetoothDevice? _device;
  BluetoothCharacteristic? _rxCharacteristic;
  BluetoothCharacteristic? _txCharacteristic;
  String? _deviceDisplayName;
  String? _deviceId;
  BluetoothDevice? _lastDevice;
  String? _lastDeviceId;
  String? _lastDeviceDisplayName;
  bool _manualDisconnect = false;
  // Bumped by every BLE connect attempt so a superseded attempt can tell it
  // no longer owns the connector.
  int _bleConnectGeneration = 0;

  /// Non-null while [disconnect] is tearing the transport down. Connect paths
  /// join it so a teardown cannot finish after a new connection and reset the
  /// state to `disconnected`. USB made this reachable: its native close now
  /// waits out the kernel's closing_wait off the UI isolate, so the teardown
  /// can outlive the tap that starts the next connection.
  Future<void>? _activeDisconnect;

  /// Set by [dispose]. A teardown started before disposal can still be running
  /// (the USB native close waits out the kernel's closing_wait off the UI
  /// isolate), so state publication is suppressed once the connector is gone.
  bool _disposed = false;
  final MeshCoreUsbManager _usbManager = MeshCoreUsbManager();
  final LinuxBlePairingService _linuxBlePairingService =
      LinuxBlePairingService();
  StreamSubscription<Uint8List>? _usbFrameSubscription;
  final MeshCoreTcpConnector _tcpConnector = MeshCoreTcpConnector();
  MeshCoreTransportType _activeTransport = MeshCoreTransportType.bluetooth;
  ReviewRadio? _reviewRadio;
  StreamSubscription<Uint8List>? _reviewFrameSubscription;
  int _reviewConnectGeneration = 0;

  final List<ScanResult> _scanResults = [];
  final List<ScanResult> _linuxSystemScanResults = [];
  final List<Contact> _contacts = [];

  /// The contacts known when a full contact sync cleared [_contacts], kept
  /// until one finishes.
  List<Contact> _contactsBeforeSync = const [];
  final List<Contact> _discoveredContacts = [];
  final List<Channel> _channels = [];
  final Map<String, List<Message>> _conversations = {};
  final Map<int, List<ChannelMessage>> _channelMessages = {};
  final List<String> _pendingChannelSentQueue = [];
  final PendingCommandReplies _pendingGenericAckQueue = PendingCommandReplies(
    staleAfter: _commandAckTimeout * 2,
  );
  static const String _reactionSendQueuePrefix = '__reaction_send__';
  // TXT_TYPE_CLI_COMMAND (firmware TxtDataHelpers.h).
  static const int _txtTypeCliCommand = 3;
  // ERR_CODE_NOT_FOUND (companion MyMesh.cpp).
  static const int _errCodeNotFound = 2;
  int _reactionSendQueueSequence = 0;
  final Set<String> _loadedConversationKeys = {};
  int _messageHistoryGeneration = 0;
  final Map<String, Future<List<Message>>> _conversationPageLoads = {};
  final Map<String, Future<List<ChannelMessage>>> _channelPageLoads = {};
  // Self public key of the radio whose messages are held in memory.
  String? _messageStateOwnerKey;
  // Self public key whose persisted stores were loaded this link session.
  // Later SELF_INFO replies (refreshDeviceInfo after a settings change) skip
  // the reload while it still matches.
  String? _persistedStateLoadedKey;
  final Map<int, Set<String>> _processedChannelReactions =
      {}; // channelIndex -> Set of "targetHash_emoji"
  final Map<String, Set<String>> _processedContactReactions =
      {}; // contactPubKeyHex -> Set of "targetHash_emoji"

  StreamSubscription<List<ScanResult>>? _scanSubscription;
  Object? _lastScanError;
  StreamSubscription<bool>? _isScanningSubscription;
  StreamSubscription<BluetoothConnectionState>? _connectionSubscription;
  StreamSubscription<List<int>>? _notifySubscription;
  StreamSubscription<NotificationReply>? _notificationReplySubscription;
  Timer? _notifyListenersTimer;
  Timer? _selfInfoRetryTimer;
  Timer? _reconnectTimer;
  Timer? _batteryPollTimer;
  Timer? _gpsLocationPollTimer;
  static const _gpsLocationPollInterval = Duration(minutes: 1);
  Timer? _radioStatsPollTimer;
  final ValueNotifier<CompanionRadioStats?> radioStatsNotifier =
      ValueNotifier<CompanionRadioStats?>(null);
  int _reconnectAttempts = 0;
  // Endpoint of the last TCP link that completed its handshake. Set only
  // after SELF_INFO, cleared on a manual disconnect or a user-started
  // connect, so a failed first attempt never loops on a bad address.
  String? _tcpReconnectHost;
  int? _tcpReconnectPort;
  // True while [connectTcp] runs on behalf of [_scheduleTcpReconnect].
  bool _tcpAutoReconnectAttempt = false;
  bool _bleAutoReconnectAttempt = false;
  // Bumped by each [connectTcp] and by every disconnect, so an attempt that
  // was superseded mid-handshake cannot record a stale reconnect target.
  int _tcpConnectGeneration = 0;
  bool _notifyListenersDirty = false;
  static const Duration _notifyListenersDebounce = Duration(milliseconds: 50);

  final StreamController<Uint8List> _receivedFramesController =
      StreamController<Uint8List>.broadcast();

  /// Live traffic for consumers outside the chat UI, such as bridges.
  final StreamController<MeshEvent> _meshEventController =
      StreamController<MeshEvent>.broadcast();

  Uint8List? _selfPublicKey;
  String? _selfName;
  int? _currentTxPower;
  int? _maxTxPower;
  int? _currentFreqHz;
  int? _currentBwHz;
  int? _currentSf;
  int? _currentCr;
  bool? _clientRepeat;
  MeshCoreRadioStateSnapshot? _rememberedNonRepeatRadioState;
  int? _firmwareVerCode;
  int _pathHashByteWidth = 1;
  CompanionRadioStats? _latestRadioStats;
  Stopwatch? _airtimeBumpStopwatch;
  int _prevTotalAirSecs = 0;
  int? _batteryMillivolts;
  // Thresholds (percent) that trigger a low-battery notification once per
  // crossing, re-arming 5 points above the threshold after recharge.
  static const List<int> _lowBatteryThresholds = [25, 10];
  final Set<int> _batteryAlertedThresholds = {};
  // Consecutive readings that newly crossed a threshold. Alerts need
  // [_lowBatteryConfirmReadings] in a row so a single TX-load voltage sag
  // doesn't notify.
  int _lowBatteryReadingStreak = 0;
  // Device key the posted low-battery notifications were scoped to, kept so
  // they can still be cancelled after the session's identity is cleared.
  String? _lowBatteryAlertDeviceKey;
  static const int _lowBatteryConfirmReadings = 2;
  // Readings below this are treated as "no battery sensor" (boards without
  // one report 0 mV). Any single Li cell, including LiFePO4 (2600 mV empty),
  // is protection-cut well above 2 V, so lower values are not real readings.
  static const int _minPlausibleBatteryMillivolts = 2000;
  double? _selfLatitude;
  double? _selfLongitude;

  /// Nodes heard with no repeater in between — advertisers heard directly
  /// and the last hop of relayed adverts — for auto routing's [RouteContext].
  /// Kept longer than [heardRepeaters].
  static const Duration _heardNeighbourWindow = Duration(hours: 2);
  static const int _maxHeardNeighbours = 128;
  final List<({List<int> prefix, DateTime at})> _heardNeighbours = [];

  /// When each contact was last heard with no repeater in between.
  final Map<String, DateTime> _heardDirectAt = {};

  /// When each node last answered a nearby node scan, by key. Only for
  /// naming, not routing.
  final Map<String, DateTime> _scanHeardAt = {};

  /// Radio the heard-neighbour observations above belong to.
  String? _heardNeighboursRadioKey;

  /// Whether this link has had self info yet (see [BleDebugLogService.link]).
  bool _linkHasRadio = false;
  bool _isLoadingContacts = false;
  DateTime? _contactSyncRequestedAt;
  bool _hasLoadedContacts = false;

  /// Set for the whole of [deleteAllContacts], including the contact reloads.
  bool _isDeletingAllContacts = false;
  int _deleteAllContactsDone = 0;
  int _deleteAllContactsTotal = 0;
  bool _isLoadingChannels = false;
  bool _hasLoadedChannels = false;
  TimeoutPredictionService? _timeoutPredictionService;
  TranslationService? _translationService;
  MessageFilterService? _messageFilterService;

  /// Rules revision last applied to stored messages (see
  /// [_onMessageFilterChanged]).
  int _appliedFilterRulesRevision = 0;
  ImageCodecService? _imageCodecService;
  // Holds the ImageReassembler, so partially received images survive across
  // frames (chunks of one image arrive in separate GRP_DATA frames, and via the
  // firmware offline queue they may be minutes apart).
  ImageChunkTransport? _imageTransport;
  ReceivedImageStore? _receivedImageStore;
  void Function(ImageChunkOutcome outcome)? _onImageChunk;
  void Function(int senderPrefix)? _onImageSenderPrefix;

  /// Stores an incoming MCOimg image; returns true when it was new (not an
  /// echo or a malformed body).
  bool Function(McoimgIncomingChannelData data)? _onMcoimgChannelData;

  /// Removes the MCOimg images kept for a channel; called when the channel
  /// is deleted and when its chat is cleared.
  Future<void> Function(String channelId)? _onChannelStorageCleared;
  DateTime _lastRadioRxTime = DateTime.fromMillisecondsSinceEpoch(0);

  /// Last 30 minutes of stats replies and heard packets (Radio Stats).
  final RadioStatsHistory radioStatsHistory = RadioStatsHistory();

  /// Repeaters that passed packets on to the radio (Repeaters Heard).
  final HeardRepeaters heardRepeaters = HeardRepeaters();
  DateTime _lastContactMsgRxTime = DateTime.fromMillisecondsSinceEpoch(0);
  DateTime _lastChannelMsgRxTime = DateTime.fromMillisecondsSinceEpoch(0);
  DateTime _lastZeroHopAdvertAt = DateTime.fromMillisecondsSinceEpoch(0);
  double? _lastZeroHopAdvertLatitude;
  double? _lastZeroHopAdvertLongitude;
  static const int _radioQuietMs = 3000;
  static const int _radioQuietMaxWaitMs = 3000;

  /// When companion radio stats are unavailable, keep the legacy fixed backoff.
  static const int _contactMsgBackoffFallbackMs = 5000;
  static const int _contactMsgBackoffMinMs = 500;
  static const int _contactMsgBackoffMaxMs = 15000;
  int _pollingInterval = 30;
  bool _batteryRequested = false;
  bool _awaitingSelfInfo = false;
  bool _hasReceivedDeviceInfo = false;
  String? _manufacturerName;
  String? _firmwareVersionString;
  String? _firmwareBuildDate;
  int? _blePin;
  DateTime? _connectedAt;
  DateTime? _radioStartedAt;
  Duration? _radioClockOffset;
  // Initial sync is serialized for predictable progress. Firmware exposes one
  // FIFO queued-message stream, so direct/room frames are buffered until after
  // contacts are known.
  bool _pendingInitialChannelSync = false;
  bool _pendingInitialContactsSync = false;
  bool _pendingInitialQueuedMessageSync = false;
  bool _bleInitialSyncStarted = false;
  bool _webInitialHandshakeRequestSent = false;
  bool _preserveContactsOnRefresh = false;
  bool _autoAddUsers = false;
  bool _autoAddRepeaters = false;
  bool _autoAddRoomServers = false;
  bool _autoAddSensors = false;
  bool _overwriteOldest = false;
  int? _autoAddMaxHops;
  bool _deviceConfigRequested = false;
  List<RepeatFreqRange>? _allowedRepeatFreqRanges;
  bool _contactsStorageFull = false;
  final StreamController<void> _contactsFullController =
      StreamController<void>.broadcast();
  bool _manualAddContacts = false;
  int _telemetryModeBase = 0;
  int _telemetryModeLoc = 0;
  int _telemetryModeEnv = 0;
  int _advertLocPolicy = 0;
  int _multiAcks = 0;

  static const int _defaultMaxContacts = 350;
  static const int _defaultMaxChannels = 40;
  int _maxContacts = _defaultMaxContacts;
  int _maxChannels = _defaultMaxChannels;
  int? _contactSyncTotal;
  int _contactSyncReceived = 0;
  bool _contactSyncUsesSinceFilter = false;
  bool _isSyncingQueuedMessages = false;
  bool _deferQueuedContactMessagesUntilContacts = false;
  bool _isProcessingDeferredQueuedContactMessages = false;
  bool _queuedMessageSyncInFlight = false;
  final List<Uint8List> _deferredQueuedContactMessageFrames = [];

  /// Channel frames that arrived before this session's slot map was
  /// confirmed. The firmware only sends them in reply to SYNC_NEXT_MESSAGE,
  /// which waits for the map, so this is a guard: their slot index cannot be
  /// resolved yet, and they are replayed once it can.
  final List<Uint8List> _channelFramesAwaitingMap = [];
  bool _pendingQueueSync = false;
  // CMD_APP_START stops the firmware's contact iterator (END_OF_CONTACTS is
  // then never sent), so APP_START requested during a contact sync is held
  // until the sync ends.
  bool _appStartDeferredForContactSync = false;
  // Ends a contact sync whose frames stopped arriving, so queued-message sync
  // and deferred processing cannot stay blocked behind it.
  Timer? _contactSyncWatchdog;
  static const Duration _contactSyncStallTimeout = Duration(seconds: 20);
  // Contact messages whose sender was not a known contact yet. The firmware
  // already removed them from its offline queue, so they are held and
  // replayed once the sender's CONTACT frame arrives (or the sync ends).
  final List<Uint8List> _unknownSenderMessageFrames = [];
  static const int _maxUnknownSenderMessageFrames = 32;
  Timer? _queueSyncTimeout;
  int _queueSyncRetries = 0;
  static const int _maxQueueSyncRetries = 3;
  static const int _queueSyncTimeoutMs = 5000; // 5 second timeout
  // Serializes path operations (setContactPath/clearContactPath) to prevent
  // interleaved async calls from leaving in-memory state inconsistent with device.
  Future<void> _pathOpLock = Future.value();
  // Flood scope is a global firmware setting, so scoped channel sends must not
  // overlap or a message may inherit another channel's region.
  Future<void> _channelScopedSendLock = Future.value();
  static const Duration _commandAckTimeout = Duration(seconds: 5);
  Map<String, String>? _currentCustomVars;

  /// The connected radio sent its custom variables on this link. Until then
  /// [currentCustomVars] is null, so screens never show the previous radio's.
  bool _customVarsReceivedThisLink = false;

  /// Maps repeater pubkey-prefix hex (12 hex chars = first 6 bytes) → the
  /// repeater's RTC clock at the moment of the most recent successful login.
  /// Reported by firmware in the login-success push frame at byte offset 8.
  final Map<String, DateTime> _repeaterLoginClocks = {};

  /// Same key → the phone time of the most recent successful login and the
  /// node's firmware level from that reply (byte 13), null when the reply
  /// is too short to hold it.
  final Map<String, ({DateTime at, int? firmwareLevel})> _repeaterLogins = {};

  // Channel syncing state (sequential pattern)
  bool _isSyncingChannels = false;
  bool _channelSyncInFlight = false;
  Timer? _channelSyncTimeout;
  int _channelSyncRetries = 0;
  int _nextChannelIndexToRequest = 0;
  int _totalChannelsToRequest = 0;
  List<Channel> _previousChannelsCache = [];
  // Slots whose GET_CHANNEL timed out in the last sync with no cached copy:
  // their contents are unknown, so UI must not treat them as free.
  final Set<int> _unconfirmedChannelSlots = {};
  // A slot timed out in this sync pass (restored from cache or unconfirmed).
  bool _channelSyncIncomplete = false;
  int _channelMapSyncRetries = 0;
  static const int _maxChannelMapSyncRetries = 2;
  // Completes when the running channel sync has applied its slot map.
  Completer<void>? _channelSyncCompleter;
  static const int _maxChannelSyncRetries = 3;
  @visibleForTesting
  int channelSyncTimeoutMs = 2000; // timeout per channel
  // Slot -> Channel.storageId for the connected radio. Persisted data is
  // keyed by channel ID while in-memory state stays keyed by slot; this map
  // is the only bridge between them. Seeded from the saved map at SELF_INFO
  // and replaced when a channel sync completes.
  final Map<int, String> _slotChannelIds = {};
  // Whether this session's channel sync has confirmed _slotChannelIds.
  // Queued channel frames carry only a slot index, so they wait for it.
  bool _channelMapConfirmed = false;
  int _channelSessionGeneration = 0;
  Future<void> _channelStorageReady = Future<void>.value();
  static const Duration _batteryPollInterval = Duration(seconds: 120);

  // Services
  MessageRetryService? _retryService;
  PathHistoryService? _pathHistoryService;
  AppSettingsService? _appSettingsService;

  double get _initialRouteWeight =>
      _appSettingsService?.settings.initialRouteWeight ?? 1.0;
  BackgroundService? _backgroundService;
  final NotificationService _notificationService = NotificationService();
  BleDebugLogService? _bleDebugLogService;
  AppDebugLogService? _appDebugLogService;
  final ChannelMessageStore _channelMessageStore = ChannelMessageStore();
  // Per-frame persistence (channel history, conversations, contact lists) is
  // batched here; see [CoalescedWrites].
  final CoalescedWrites _coalescedWrites = CoalescedWrites();
  final MessageStore _messageStore = MessageStore();
  final BookmarkStore _bookmarkStore = BookmarkStore();
  final MessageFragments _fragments = MessageFragments();
  // Two-packet direct messages being sent, by retry service message id.
  final Map<String, _DmFragment> _dmFragments = {};
  _DmFragment? _startingDmFragment;
  static const int _maxDmFragments = 32;
  final ChannelOrderStore _channelOrderStore = ChannelOrderStore();
  final ChannelSettingsStore _channelSettingsStore = ChannelSettingsStore();
  final ChannelRegionStore _channelRegionStore = ChannelRegionStore();
  final ContactSettingsStore _contactSettingsStore = ContactSettingsStore();
  final ContactStore _contactStore = ContactStore();
  final ContactAddedAtStore _contactAddedAtStore = ContactAddedAtStore();
  final Map<String, DateTime> _contactAddedAt = {};
  final ContactDiscoveryStore _discoveryContactStore = ContactDiscoveryStore();
  final ChannelStore _channelStore = ChannelStore();
  final UnreadStore _unreadStore = UnreadStore();
  final LastRadioStore _lastRadioStore = LastRadioStore();
  // Last radio that completed a real (non-review) handshake.
  LastRadio? _lastRadio;
  // Full public key of the radio whose saved data is shown while no radio is
  // connected.
  String? _offlineScopeKeyHex;
  // Bumped by every offline load so an older one stops early.
  int _offlineLoadGeneration = 0;
  List<Channel> _cachedChannels = [];
  final Map<int, bool> _channelSmazEnabled = {};
  final Map<int, bool> _channelCyr2LatEnabled = {};
  final Map<int, bool?> _channelUrlImagesEnabled = {};
  final Map<int, String?> _channelCyr2LatProfileId = {};
  final Map<int, Region> _channelRegions = {};
  Region _defaultRegion = '';
  // Radio-stored default flood scope (GET_DEFAULT_FLOOD_SCOPE, ver 11+).
  // Null when the radio has none or has not reported it yet.
  String? _defaultFloodScopeName;
  Uint8List? _defaultFloodScopeKey;
  final Map<String, bool> _contactSmazEnabled = {};
  final Map<String, bool> _contactCyr2LatEnabled = {};
  final Map<String, bool?> _contactUrlImagesEnabled = {};
  final Map<String, String?> _contactCyr2LatProfileId = {};
  final Set<String> _knownContactKeys = {};
  final Map<String, int> _contactUnreadCount = {};
  final Map<String, RepeaterBatterySnapshot> _repeaterBatterySnapshots = {};
  bool _unreadStateLoaded = false;
  int _cachedContactsUnreadTotal = 0;
  int _cachedChannelsUnreadTotal = 0;
  final Map<String, _RepeaterAckContext> _pendingRepeaterAcks = {};
  String? _activeContactKey;
  int? _activeChannelIndex;
  List<String> _channelOrder = [];

  int _storageUsedKb = -1;
  int _storageTotalKb = -1;

  // Getters
  MeshCoreConnectionState get state => _state;
  BluetoothDevice? get device => _device;
  String? get deviceId => _deviceId;

  /// Stable per-radio key for transport-agnostic per-device settings such as
  /// battery chemistry. On BLE this is the existing remoteId (so previously
  /// saved settings are preserved); on USB/TCP — where there is no BLE
  /// remoteId — it falls back to the node's public key, which identifies the
  /// same physical radio across transports. Null until a device identity is
  /// known.
  String? get batteryDeviceKey {
    // Web Bluetooth gives an opaque per-site id instead of the radio address.
    if (_deviceId != null && !PlatformInfo.isWeb) return _deviceId;
    if (_selfPublicKey != null && _selfPublicKey!.isNotEmpty) {
      return selfPublicKeyHex;
    }
    return null;
  }

  MeshCoreTransportType get activeTransport => _activeTransport;
  String? get activeUsbPort => _usbManager.activePortKey;
  String? get activeUsbPortDisplayLabel => _usbManager.activePortDisplayLabel;
  bool get isUsbTransportConnected =>
      _state == MeshCoreConnectionState.connected &&
      _activeTransport == MeshCoreTransportType.usb;
  bool get isAutoReconnectScheduled =>
      (_shouldAutoReconnect || _shouldAutoReconnectTcp) &&
      (_reconnectTimer?.isActive ?? false);

  @visibleForTesting
  int get reconnectAttemptsForTesting => _reconnectAttempts;

  String? get activeTcpEndpoint => _tcpConnector.activeEndpoint;
  bool get isTcpTransportConnected =>
      _state == MeshCoreConnectionState.connected &&
      _activeTransport == MeshCoreTransportType.tcp;
  bool get isReviewMode =>
      _activeTransport == MeshCoreTransportType.review &&
      _state != MeshCoreConnectionState.disconnected;

  String get deviceDisplayName {
    if (_selfName != null && _selfName!.isNotEmpty) {
      return _selfName!;
    }
    // The name the radio was picked by, before the system's copy.
    if (_deviceDisplayName != null && _deviceDisplayName!.isNotEmpty) {
      return _deviceDisplayName!;
    }
    final platformName = _device?.platformName;
    if (platformName != null && platformName.isNotEmpty) {
      return platformName;
    }
    return 'Unknown Device';
  }

  List<ScanResult> get scanResults => List.unmodifiable(_scanResults);
  List<Contact> get contacts {
    final selfKeyHex = storageKeyHex;
    if (selfKeyHex.isEmpty) {
      return List.unmodifiable(_contacts);
    }
    return List.unmodifiable(
      _contacts.where((contact) => contact.publicKeyHex != selfKeyHex),
    );
  }

  /// [contacts], plus those a running full sync has not sent again yet.
  List<Contact> get contactsDuringSync {
    final received = contacts;
    if (_contactsBeforeSync.isEmpty) return received;
    final keys = {for (final c in received) c.publicKeyHex};
    return List.unmodifiable([
      ...received,
      for (final c in _contactsBeforeSync)
        if (!keys.contains(c.publicKeyHex)) c,
    ]);
  }

  /// Public key hex that per-radio stores are scoped to: the connected radio,
  /// else the remembered radio whose saved data is shown offline.
  String get storageKeyHex =>
      _selfPublicKey != null ? selfPublicKeyHex : (_offlineScopeKeyHex ?? '');

  /// Whether there is a radio whose data can be shown, connected or not.
  bool get hasRadioData => storageKeyHex.isNotEmpty;

  LastRadio? get lastRadio => _lastRadio;

  String? get lastRadioName {
    final radio = _lastRadio;
    if (radio == null) return null;
    if (radio.name.trim().isNotEmpty) return radio.name.trim();
    return radio.bleDisplayName;
  }

  /// Phone time a contact was first added from a card; the list orders by it
  /// while the radio has no advert time for the contact.
  DateTime? contactAddedAt(String contactPubKeyHex) =>
      _contactAddedAt[contactPubKeyHex];

  Contact? getContactByPubKeyHex(String contactPubKeyHex) {
    return _contacts.cast<Contact?>().firstWhere(
      (c) => c?.publicKeyHex == contactPubKeyHex,
      orElse: () => null,
    );
  }

  List<Contact> get allContacts => List.unmodifiable([
    ..._contacts,
    ..._discoveredContacts.where(
      (c) => !c.isActive && c.publicKeyHex != selfPublicKeyHex,
    ),
  ]);

  List<Contact> get allContactsUnfiltered =>
      List.unmodifiable([..._contacts, ..._discoveredContacts]);

  List<Contact> get discoveredContacts {
    return List.unmodifiable(_discoveredContacts);
  }

  Future<void> reloadDiscoveredContacts() async {
    if (!isConnected) return;
    await _loadDiscoveredContactCache();
    await updateKnownDiscovered();
  }

  String exportDiscoveredContactsJson() {
    return _discoveryContactStore.exportContactsJson(_discoveredContacts);
  }

  /// Imports an export file into this radio's discovered contacts. Throws
  /// [FormatException] when the file is not a contacts list.
  Future<DiscoveredContactsImportResult> importDiscoveredContactsJson(
    String json,
  ) async {
    // The store is scoped to the connected radio; importing while
    // disconnected would overwrite its saved list with only the import.
    if (!isConnected) return DiscoveredContactsImportResult.empty;
    final result = _discoveryContactStore.importContactsJson(
      json: json,
      existingContacts: _discoveredContacts,
      knownContactKeys: _knownContactKeys,
      selfPublicKeyHex: selfPublicKeyHex,
    );
    if (result.imported == 0) return result;

    if (_evictDiscoveredContactsEnabled) {
      _trimDiscoveredContactsToLimit(_discoveredContacts);
    }
    await _persistDiscoveredContacts();
    notifyListeners();
    return result;
  }

  List<Channel> get channels => List.unmodifiable(_channels);

  /// [channels], plus those in slots a running sync has not read again yet.
  List<Channel> get channelsDuringSync {
    final received = channels;
    if (!_isSyncingChannels || _previousChannelsCache.isEmpty) return received;
    final slots = {for (final c in received) c.index};
    return List.unmodifiable([
      ...received,
      for (final c in _previousChannelsCache)
        if (c.index >= _nextChannelIndexToRequest && !slots.contains(c.index))
          c,
    ]);
  }

  /// Why the system ended the last scan after it started, or null.
  Object? get lastScanError => _lastScanError;
  bool get isConnected => _state == MeshCoreConnectionState.connected;
  bool get isLoadingContacts => _isLoadingContacts;
  bool get hasLoadedContacts => _hasLoadedContacts;
  bool get isLoadingChannels => _isLoadingChannels;
  bool get hasLoadedChannels => _hasLoadedChannels;
  Set<int> get unconfirmedChannelSlots =>
      Set.unmodifiable(_unconfirmedChannelSlots);

  /// [Channel.storageId] of the channel in radio slot [slot], as of the last
  /// channel sync, or null for an empty or unknown slot.
  String? channelIdForSlot(int slot) => _slotChannelIds[slot];

  /// True once slot numbers can be trusted for this session (the channel
  /// slot map was read or restored).
  bool get channelMapConfirmed => _channelMapConfirmed;
  Stream<Uint8List> get receivedFrames => _receivedFramesController.stream;

  /// Every live mesh event (channel text, channel data of any `dataType`,
  /// direct messages and adverts) as one stream. Own sends are included and
  /// flagged `outgoing`.
  Stream<MeshEvent> get meshEvents => _meshEventController.stream;
  Uint8List? get selfPublicKey => _selfPublicKey;
  String get selfPublicKeyHex => pubKeyToHex(_selfPublicKey ?? Uint8List(0));

  /// First 2 bytes of the local public key, big-endian: the `senderPrefix`
  /// stamped into every outgoing image chunk header. Null until SELF_INFO.
  int? get imageSenderPrefix => senderPrefixFromKey(_selfPublicKey);

  String? get selfName => _selfName;
  String? get manufacturerName => _manufacturerName;
  String? get firmwareVersionString => _firmwareVersionString;

  /// Build date string from DEVICE_INFO, e.g. "15 Oct 2026".
  String? get firmwareBuildDate => _firmwareBuildDate;

  /// The saved BLE PIN: 0 when none is set (the radio then uses a random PIN
  /// shown on its screen, or its build default). Not the PIN in use.
  int? get blePin => _blePin;

  /// When the link with the radio was made; null while disconnected.
  DateTime? get connectedAt => _connectedAt;

  // Tags of the last node scans and traces this app sent, so Packets Heard
  // can tell the answers and traces it hears back are its own.
  final Set<int> _sentScanTags = {};
  final Set<int> _sentTraceTags = {};

  bool isOwnScanTag(int tag) => _sentScanTags.contains(tag);
  bool isOwnTraceTag(int tag) => _sentTraceTags.contains(tag);

  void _rememberSentTag(Uint8List frame) {
    final (tags, at) = switch (frame) {
      [cmdSendControlData, final type, ...]
          when type >> 4 == controlSubtypeDiscoverReq =>
        (_sentScanTags, 3),
      [cmdSendTracePath, ...] => (_sentTraceTags, 1),
      _ => (null, 0),
    };
    if (tags == null || frame.length < at + 4) return;
    tags.add(ByteData.sublistView(frame).getUint32(at, Endian.little));
    if (tags.length > 32) tags.remove(tags.first);
  }

  /// Radio boot time from its uptime (core stats); null until requested.
  DateTime? get radioStartedAt => _radioStartedAt;

  /// Radio clock minus phone clock; null until requested.
  Duration? get radioClockOffset => _radioClockOffset;

  double? get selfLatitude => _selfLatitude;
  double? get selfLongitude => _selfLongitude;

  /// The repeaters in [heardRepeaters], for the signal icon and path
  /// quality.
  List<DirectRepeater> get directRepeaters => [
    for (final r in heardRepeaters.repeaters(keyIdBytes: _pathHashByteWidth))
      DirectRepeater(
        pubkeyPrefix: [
          for (var i = 0; i < r.idHex.length; i += 2)
            int.parse(r.idHex.substring(i, i + 2), radix: 16),
        ],
        contactKeyHex: r.keyHex?.toLowerCase(),
        snr: r.averageSnr,
        lastSnr: r.lastSnr,
        lastUpdated: r.lastHeard,
        shared: r.shared,
      ),
  ];

  /// Whether [contact]'s own advert reached this radio with no repeater in
  /// between, or it answered a nearby node scan, in the last 2 hours.
  bool wasHeardDirectly(Contact contact) {
    final now = DateTime.now();
    return [
      _heardDirectAt[contact.publicKeyHex],
      _scanHeardAt[contact.publicKeyHex],
    ].any((at) => at != null && now.difference(at) <= _heardNeighbourWindow);
  }

  int? get currentTxPower => _currentTxPower;
  int? get maxTxPower => _maxTxPower;

  int get pathHashByteWidth => _pathHashByteWidth;

  CompanionRadioStats? get latestRadioStats => _latestRadioStats;

  bool get supportsCompanionRadioStats => (_firmwareVerCode ?? 0) >= 8;

  bool get radioStatsAirActivityPulse {
    final sw = _airtimeBumpStopwatch;
    if (sw == null || !sw.isRunning) return false;
    return sw.elapsed < const Duration(seconds: 2);
  }

  int? get currentFreqHz => _currentFreqHz;
  int? get currentBwHz => _currentBwHz;
  int? get currentSf => _currentSf;
  int? get currentCr => _currentCr;
  MeshCoreRadioStateSnapshot? get rememberedNonRepeatRadioState =>
      _rememberedNonRepeatRadioState;
  bool? get autoAddUsers => _autoAddUsers;
  bool? get autoAddRepeaters => _autoAddRepeaters;
  bool? get autoAddRoomServers => _autoAddRoomServers;
  bool? get autoAddSensors => _autoAddSensors;
  bool? get autoAddOverwriteOldest => _overwriteOldest;

  /// Whether the radio stores adverts of [type] by itself, so a removed
  /// contact of that type returns the next time it advertises.
  bool autoAddsContactType(int type) => switch (type) {
    advTypeChat => _autoAddUsers,
    advTypeRepeater => _autoAddRepeaters,
    advTypeRoom => _autoAddRoomServers,
    advTypeSensor => _autoAddSensors,
    _ => false,
  };

  /// autoadd_max_hops from GET_AUTOADD_CONFIG (0 = no limit), null when the
  /// firmware did not report it (pre-v1.13).
  int? get autoAddMaxHops => _autoAddMaxHops;

  /// CMD_GET/SET_AUTOADD_CONFIG exist from companion v1.12.0 (ver code 8).
  bool get supportsAutoAddConfig => (_firmwareVerCode ?? 0) >= 8;

  /// CMD_GET_ALLOWED_REPEAT_FREQ exists from ver code 9 (client repeat).
  bool get supportsAllowedRepeatFreq => (_firmwareVerCode ?? 0) >= 9;

  /// CMD_SEND_CONTROL_DATA / PUSH_CODE_CONTROL_DATA (node discover) exist
  /// from ver code 8.
  bool get supportsNodeDiscover => (_firmwareVerCode ?? 0) >= 8;

  /// CMD_SET_PATH_HASH_MODE exists from ver code 10 (v1.14.0).
  bool get supportsPathHashMode => (_firmwareVerCode ?? 0) >= 10;

  /// CMD_GET/SET_DEFAULT_FLOOD_SCOPE exist from ver code 11 (v1.15.0).
  bool get supportsDefaultFloodScope => (_firmwareVerCode ?? 0) >= 11;

  /// CMD_RUN_CLI_COMMAND / RESP_CODE_CLI_REPLY exist from ver code 14 (v1.18+).
  bool get supportsCompanionCli => (_firmwareVerCode ?? 0) >= 14;
  Future<void> _companionCliChain = Future<void>.value();

  /// CMD_SET_FLOOD_SCOPE `[54,1]` (send unscoped, overriding the radio's
  /// default scope) exists from ver code 12.
  bool get supportsExplicitUnscopedFlood => (_firmwareVerCode ?? 0) >= 12;

  /// Name of the radio's default flood scope, or null when none is set.
  String? get defaultFloodScopeName => _defaultFloodScopeName;
  Uint8List? get defaultFloodScopeKey => _defaultFloodScopeKey;

  /// Frequency ranges (kHz, inclusive) on which the firmware accepts client
  /// repeat mode. Null until RESP_ALLOWED_REPEAT_FREQ has been received.
  List<RepeatFreqRange>? get allowedRepeatFreqRanges =>
      _allowedRepeatFreqRanges;

  /// True after PUSH_CODE_CONTACTS_FULL: the firmware could not store a new
  /// contact. Cleared when a contact is removed or deleted.
  bool get contactsStorageFull => _contactsStorageFull;

  /// Fires on each PUSH_CODE_CONTACTS_FULL.
  Stream<void> get contactsFullEvents => _contactsFullController.stream;
  int get telemetryModeBase => _telemetryModeBase;
  int get telemetryModeLoc => _telemetryModeLoc;
  int get telemetryModeEnv => _telemetryModeEnv;
  int get advertLocationPolicy => _advertLocPolicy;
  int get multiAcks => _multiAcks;
  bool? get clientRepeat => _clientRepeat;

  /// Returns the repeater's RTC clock at the time of the most recent
  /// successful login, looked up by the contact's full public key.
  /// Returns null if no login response has been observed for this repeater
  /// since connection.
  DateTime? repeaterClockAtLogin(Uint8List publicKey) {
    if (publicKey.length < 6) return null;
    final prefix = pubKeyToHex(publicKey.sublist(0, 6));
    return _repeaterLoginClocks[prefix];
  }

  /// The most recent successful login to this repeater or room, looked up
  /// by the contact's full public key.
  ({DateTime at, int? firmwareLevel})? repeaterLogin(Uint8List publicKey) {
    if (publicKey.length < 6) return null;
    return _repeaterLogins[pubKeyToHex(publicKey.sublist(0, 6))];
  }

  void rememberNonRepeatRadioState(MeshCoreRadioStateSnapshot snapshot) {
    _rememberedNonRepeatRadioState = snapshot;
  }

  int? get firmwareVerCode => _firmwareVerCode;
  Map<String, String>? get currentCustomVars =>
      _customVarsReceivedThisLink ? _currentCustomVars : null;
  int? get batteryMillivolts => _batteryMillivolts;
  int? get storageUsedKb => _storageUsedKb;
  int? get storageTotalKb => _storageTotalKb;
  int get maxContacts => _maxContacts;
  int get maxChannels => _maxChannels;
  Set<String> get knownContactKeys => Set.unmodifiable(_knownContactKeys);
  double? get contactSyncProgress {
    final total = _contactSyncTotal;
    if (!_isLoadingContacts || total == null || total <= 0) return null;
    return (_contactSyncReceived / total).clamp(0.0, 1.0).toDouble();
  }

  /// True while [deleteAllContacts] is removing every contact.
  bool get isDeletingAllContacts => _isDeletingAllContacts;

  /// Contacts removed so far during [deleteAllContacts].
  int get deleteAllContactsDone => _deleteAllContactsDone;

  /// Contacts [deleteAllContacts] is removing. Zero until the radio's list
  /// has been read.
  int get deleteAllContactsTotal => _deleteAllContactsTotal;

  /// Fraction removed by [deleteAllContacts], or null before the total is known.
  double? get deleteAllContactsProgress {
    final total = _deleteAllContactsTotal;
    if (!_isDeletingAllContacts || total <= 0) return null;
    return (_deleteAllContactsDone / total).clamp(0.0, 1.0);
  }

  bool get isSyncingQueuedMessages =>
      _isSyncingQueuedMessages || _isProcessingDeferredQueuedContactMessages;
  bool get isShowingQueuedMessageSyncProgress =>
      _deferQueuedContactMessagesUntilContacts && isSyncingQueuedMessages;
  bool get isSyncingChannels => _isSyncingChannels;
  int get channelSyncProgress =>
      _isSyncingChannels && _totalChannelsToRequest > 0
      ? ((_nextChannelIndexToRequest / _totalChannelsToRequest) * 100).round()
      : 0;
  int? get batteryPercent => _batteryMillivolts == null
      ? null
      : estimateBatteryPercentFromMillivolts(
          _batteryMillivolts!,
          _batteryChemistryForDevice(),
          fullMv: _batteryFullMvForDevice(),
        );
  RepeaterBatterySnapshot? getRepeaterBatterySnapshot(String contactKeyHex) =>
      _repeaterBatterySnapshots[contactKeyHex];
  int? getRepeaterBatteryMillivolts(String contactKeyHex) =>
      _repeaterBatterySnapshots[contactKeyHex]?.millivolts;

  void updateRepeaterBatterySnapshot(
    String contactKeyHex,
    int millivolts, {
    String source = 'unknown',
  }) {
    if (contactKeyHex.isEmpty || millivolts <= 0) return;
    final previous = _repeaterBatterySnapshots[contactKeyHex];
    final snapshot = RepeaterBatterySnapshot(
      millivolts: millivolts,
      updatedAt: DateTime.now(),
      source: source,
    );
    _repeaterBatterySnapshots[contactKeyHex] = snapshot;
    if (previous?.millivolts != millivolts) {
      notifyListeners();
    }
  }

  /// Applies a GPS fix from a telemetry reply to the contact so the map and
  /// lists show where the node is now, not where its last advert put it.
  /// [lastSeen] is left alone: it is the node's advert timestamp, which path
  /// and flag writes send back to the radio.
  void updateContactLocationFromTelemetry(
    String contactKeyHex,
    double latitude,
    double longitude,
  ) {
    final index = _contacts.indexWhere((c) => c.publicKeyHex == contactKeyHex);
    if (index < 0) return;
    final updated = _contacts[index].copyWith(
      latitude: latitude,
      longitude: longitude,
      telemetryFixAt: DateTime.now(),
    );
    if (!updated.hasLocation) return;
    _contacts[index] = updated;
    notifyListeners();
    unawaited(_persistContacts());
  }

  /// Carries [previous]'s telemetry fix onto [incoming], a record the radio
  /// just returned, while it still holds the advert that fix superseded. A
  /// newer advert (by the node's own clock) wins.
  Contact? _withTelemetryFix(Contact previous, Contact incoming) {
    final fixAt = previous.telemetryFixAt;
    if (fixAt == null || incoming.lastSeen.isAfter(previous.lastSeen)) {
      return null;
    }
    return incoming.copyWith(
      latitude: previous.latitude,
      longitude: previous.longitude,
      telemetryFixAt: fixAt,
    );
  }

  /// Merges a contact record from the radio (contact list or advert) into the
  /// one we already hold, keeping the user's path choice and any telemetry
  /// fix still newer than the radio's advert.
  Contact _mergeRefreshedContact(
    Contact existing,
    Contact incoming, {
    bool keepLocationWhenMissing = false,
  }) {
    final mergedLastMessageAt =
        existing.lastMessageAt.isAfter(incoming.lastMessageAt)
        ? existing.lastMessageAt
        : incoming.lastMessageAt;
    final base = incoming.copyWith(
      lastMessageAt: mergedLastMessageAt,
      pathOverride: existing.pathOverride, // Preserve user's path choice
      pathOverrideBytes: existing.pathOverrideBytes,
      latitude: keepLocationWhenMissing
          ? incoming.latitude ?? existing.latitude
          : incoming.latitude,
      longitude: keepLocationWhenMissing
          ? incoming.longitude ?? existing.longitude
          : incoming.longitude,
      clearTelemetryFix: true,
    );
    return _withTelemetryFix(existing, base) ?? base;
  }

  /// Telemetry fixes held across a full contact sync, which clears the list
  /// before the radio resends it.
  final Map<String, Contact> _telemetryFixesDuringSync = {};

  void _stashTelemetryFixes() {
    for (final c in _contacts) {
      if (c.telemetryFixAt != null) {
        _telemetryFixesDuringSync[c.publicKeyHex] = c;
      }
    }
  }

  int? _batteryFullMvForDevice() {
    final deviceId = batteryDeviceKey;
    if (deviceId == null || _appSettingsService == null) return null;
    return _appSettingsService!.batteryFullMvForDevice(deviceId);
  }

  String _batteryChemistryForDevice() {
    final deviceId = batteryDeviceKey;
    if (deviceId == null || _appSettingsService == null) return 'nmc';
    return _appSettingsService!.batteryChemistryForDevice(deviceId);
  }

  List<Message> getMessages(Contact contact) {
    return _conversations[contact.publicKeyHex] ?? [];
  }

  Future<List<BookmarkedMessage>> loadBookmarkedMessages() =>
      _bookmarkStore.loadBookmarks();

  Future<void> setBookmarkedMessage(
    BookmarkedMessage bookmark, {
    required bool isBookmarked,
  }) async {
    if (_bookmarkStore.publicKeyHex.isEmpty) return;
    if (isBookmarked) {
      await _bookmarkStore.saveBookmark(bookmark);
    } else {
      await _bookmarkStore.removeBookmark(bookmark);
    }

    if (bookmark.sourceType == BookmarkSourceType.contact) {
      final messages = _conversations[bookmark.sourceId];
      final index = messages?.indexWhere(
        (message) => message.messageId == bookmark.messageId,
      );
      if (messages != null && index != null && index >= 0) {
        messages[index] = messages[index].copyWith(isBookmarked: isBookmarked);
        await _coalescedWrites.flush();
        await _messageStore.saveMessages(bookmark.sourceId, messages);
      }
      await _messageStore.updateBookmarkFlag(
        bookmark.sourceId,
        bookmark.messageId,
        isBookmarked,
      );
    } else {
      final mappedSlot = _slotForChannelId(bookmark.sourceId);
      final slot =
          mappedSlot ??
          (bookmark.sourceId.startsWith('slot:')
              ? int.tryParse(bookmark.sourceId.substring(5))
              : null);
      if (slot != null) {
        final canonicalSlot = _canonicalSlot(slot);
        final messages = _channelMessages[canonicalSlot];
        final index = messages?.indexWhere(
          (message) => message.messageId == bookmark.messageId,
        );
        if (messages != null && index != null && index >= 0) {
          messages[index] = messages[index].copyWith(
            isBookmarked: isBookmarked,
          );
          await _saveChannelMessages(canonicalSlot, messages);
        }
      }
      if (!bookmark.sourceId.startsWith('slot:')) {
        await _channelMessageStore.updateBookmarkFlag(
          bookmark.sourceId,
          bookmark.messageId,
          isBookmarked,
        );
      }
    }
    notifyListeners();
  }

  Future<void> deleteMessage(Message message) async {
    final contactKeyHex = message.senderKeyHex;
    final messages = _conversations[contactKeyHex];
    if (messages == null) return;
    final removed = messages.remove(message);
    if (!removed) return;
    _retryService?.untrack(message.messageId);
    _dmFragments.remove(message.messageId);
    for (final MapEntry(key: id, value: fragment)
        in _dmFragments.entries.toList()) {
      if (fragment.bubbleId != message.messageId) continue;
      _dmFragments.remove(id);
      _retryService?.untrack(id);
    }
    await _messageStore.saveMessages(contactKeyHex, messages);
    notifyListeners();
  }

  Future<void> resendMessage(Contact contact, Message message) async {
    // sendMessage does nothing offline, so deleting first would lose it.
    if (!isConnected) return;
    await deleteMessage(message);
    await sendMessage(
      contact,
      message.text,
      replyTo: message.replyTo,
      originalText: message.originalText,
      translatedLanguageCode: message.translatedLanguageCode,
      translationModelId: message.translationModelId,
    );
  }

  Future<void> _loadMessagesForContact(String contactKeyHex) async {
    if (_loadedConversationKeys.contains(contactKeyHex)) return;
    _loadedConversationKeys.add(contactKeyHex);
    final generation = _messageHistoryGeneration;
    final scope = _messageStore.publicKeyHex;
    bool current() =>
        !_disposed &&
        generation == _messageHistoryGeneration &&
        scope == _messageStore.publicKeyHex;
    final page = await _readSettledPage(
      writeKey: _conversationWriteKey(contactKeyHex),
      current: current,
      window: () => _conversations[contactKeyHex] ?? const <Message>[],
      archived: () => _messageStore.archivedCount(contactKeyHex),
      read: (_, _) => _messageStore.loadMessagePage(
        contactKeyHex,
        limit: _messageWindowSize,
      ),
    );
    if (page == null) return;
    final currentMessages = _conversations[contactKeyHex] ?? const <Message>[];
    final mergedMessages = <Message>[...page.messages];
    final persistedKeyCounts = <String, int>{};
    for (final message in page.messages) {
      final key = _messageMergeKey(message);
      persistedKeyCounts[key] = (persistedKeyCounts[key] ?? 0) + 1;
    }
    final currentKeyCounts = <String, int>{};
    for (final message in currentMessages) {
      final key = _messageMergeKey(message);
      final count = (currentKeyCounts[key] ?? 0) + 1;
      currentKeyCounts[key] = count;
      if (count > (persistedKeyCounts[key] ?? 0)) mergedMessages.add(message);
    }
    mergedMessages.sort((a, b) => a.receivedAt.compareTo(b.receivedAt));
    final trimCount = (mergedMessages.length - _messageWindowSize).clamp(
      0,
      mergedMessages.length,
    );
    _messageStore.setArchivedCount(contactKeyHex, page.start);
    if (trimCount > 0) {
      _messageStore.archive(
        contactKeyHex,
        mergedMessages.sublist(0, trimCount),
      );
    }
    if (mergedMessages.isNotEmpty) {
      _conversations[contactKeyHex] = mergedMessages.sublist(trimCount);
      notifyListeners();
    }
  }

  /// Reads a stored page once writes for its history have landed, and again
  /// whenever the in-memory [window] or [archived] count moved, or a trim
  /// removed stored entries, during the read.
  /// Returns null when [current] turns false, or when [older] history is
  /// requested and none is archived.
  Future<P?> _readSettledPage<M, P>({
    required String writeKey,
    required bool Function() current,
    required List<M> Function() window,
    required int? Function() archived,
    required Future<P> Function(int? archived, List<M> window) read,
    bool older = false,
  }) async {
    while (true) {
      await _coalescedWrites.flushKey(writeKey);
      if (!current()) return null;
      final archivedBefore = archived();
      if (older && archivedBefore == 0) return null;
      final trims = HistoryArchive.trims;
      final snapshot = List<M>.of(window());
      final page = await read(archivedBefore, snapshot);
      if (!current()) return null;
      if (listEquals(snapshot, window()) &&
          archivedBefore == archived() &&
          trims == HistoryArchive.trims) {
        return page;
      }
    }
  }

  static int _startOfWindow(int stored, List<Object?> window) =>
      (stored - window.length).clamp(0, stored);

  String _messageMergeKey(Message message) {
    final messageId = message.messageId;
    if (messageId.isNotEmpty) {
      return 'id:$messageId';
    }
    return 'fallback:${message.senderKeyHex}:${message.isOutgoing}:${message.isCli}:${message.timestamp.millisecondsSinceEpoch}:${message.text}';
  }

  /// Load older messages for a contact (pagination)
  Future<List<Message>> loadOlderMessages(
    String contactKeyHex, {
    int count = 50,
  }) {
    if (count <= 0) return Future.value([]);
    final loadKey = '${_messageStore.publicKeyHex}:$contactKeyHex';
    final pending = _conversationPageLoads[loadKey];
    if (pending != null) return pending;
    final started = _loadOlderMessages(contactKeyHex, count);
    _conversationPageLoads[loadKey] = started;
    return started.whenComplete(() {
      if (identical(_conversationPageLoads[loadKey], started)) {
        _conversationPageLoads.remove(loadKey);
      }
    });
  }

  Future<List<Message>> _loadOlderMessages(
    String contactKeyHex,
    int count,
  ) async {
    final generation = _messageHistoryGeneration;
    final scope = _messageStore.publicKeyHex;
    bool current() =>
        !_disposed &&
        generation == _messageHistoryGeneration &&
        scope == _messageStore.publicKeyHex;
    final page = await _readSettledPage(
      writeKey: _conversationWriteKey(contactKeyHex),
      current: current,
      window: () => _conversations[contactKeyHex] ?? const <Message>[],
      archived: () => _messageStore.archivedCount(contactKeyHex),
      older: true,
      read: (archived, window) async => _messageStore.loadMessagePage(
        contactKeyHex,
        // Unreconciled storage is assumed to end with the loaded window.
        before:
            archived ??
            _startOfWindow(
              (await _messageStore.loadMessagePage(
                contactKeyHex,
                limit: 0,
              )).total,
              window,
            ),
        limit: count,
      ),
    );
    if (page == null) return [];
    _messageStore.setArchivedCount(contactKeyHex, page.start);
    if (page.messages.isEmpty) return [];
    final currentMessages = _conversations[contactKeyHex] ?? const <Message>[];
    _conversations[contactKeyHex] = [...page.messages, ...currentMessages];
    notifyListeners();
    return page.messages;
  }

  /// Full stored history (archived prefix plus the in-memory window) for
  /// search. Read-only: nothing is unarchived and listeners are not notified.
  Future<List<Message>> allMessagesForSearch(String contactKeyHex) async {
    final generation = _messageHistoryGeneration;
    final scope = _messageStore.publicKeyHex;
    await _coalescedWrites.flush();
    if (_disposed ||
        generation != _messageHistoryGeneration ||
        scope != _messageStore.publicKeyHex) {
      return [];
    }
    final archived = _messageStore.archivedCount(contactKeyHex);
    final stored = await _messageStore.loadMessages(
      contactKeyHex,
      limit: archived,
    );
    if (_disposed ||
        generation != _messageHistoryGeneration ||
        scope != _messageStore.publicKeyHex) {
      return [];
    }
    final window = _conversations[contactKeyHex] ?? const <Message>[];
    final prefix = archived == null
        ? stored.sublist(
            0,
            (stored.length - window.length).clamp(0, stored.length),
          )
        : stored;
    return [...prefix, ...window];
  }

  /// Channel counterpart of [allMessagesForSearch]; read-only.
  Future<List<ChannelMessage>> allChannelMessagesForSearch(
    int channelIndex,
  ) async {
    final generation = _messageHistoryGeneration;
    final scope = _channelMessageStore.publicKeyHex;
    final slot = _canonicalSlot(channelIndex);
    final channelId = _channelIdForSlot(slot);
    if (channelId == null) return List.of(_channelMessages[slot] ?? []);
    await _coalescedWrites.flush();
    if (_disposed ||
        generation != _messageHistoryGeneration ||
        scope != _channelMessageStore.publicKeyHex ||
        _slotChannelIds[slot] != channelId) {
      return [];
    }
    final archived = _channelMessageStore.archivedCount(channelId);
    final stored = await _channelMessageStore.loadChannelMessages(
      channelId,
      limit: archived,
    );
    if (_disposed ||
        generation != _messageHistoryGeneration ||
        scope != _channelMessageStore.publicKeyHex ||
        _slotChannelIds[slot] != channelId) {
      return [];
    }
    final window = _channelMessages[slot] ?? const <ChannelMessage>[];
    final rebound = _bindToSlot(stored, slot);
    final prefix = archived == null
        ? rebound.sublist(
            0,
            (rebound.length - window.length).clamp(0, rebound.length),
          )
        : rebound;
    return [...prefix, ...window];
  }

  List<ChannelMessage> getChannelMessages(Channel channel) {
    return _channelMessages[_canonicalSlot(channel.index)] ?? [];
  }

  Future<void> deleteChannelMessage(ChannelMessage message) =>
      deleteChannelMessages([message]);

  /// Deletes channel messages, saving each affected channel once. Returns how
  /// many were removed.
  ///
  /// Matches by message id, not object identity: a repeat heard while a
  /// confirmation dialog was open replaces the stored object (new path,
  /// reactions), and identity matching would then silently delete nothing.
  Future<int> deleteChannelMessages(Iterable<ChannelMessage> messages) async {
    final idsBySlot = <int, Set<String>>{};
    for (final message in messages) {
      final channelIndex = message.channelIndex;
      if (channelIndex == null) continue;
      idsBySlot
          .putIfAbsent(_canonicalSlot(channelIndex), () => <String>{})
          .add(message.messageId);
    }
    var removed = 0;
    final touched = <int>[];
    for (final MapEntry(key: slot, value: ids) in idsBySlot.entries) {
      final stored = _channelMessages[slot];
      if (stored == null) continue;
      final before = stored.length;
      stored.removeWhere((m) => ids.contains(m.messageId));
      if (stored.length != before) {
        removed += before - stored.length;
        touched.add(slot);
      }
    }
    if (touched.isEmpty) return 0;
    for (final slot in touched) {
      await _saveChannelMessages(slot, _channelMessages[slot]!);
    }
    notifyListeners();
    return removed;
  }

  // ---- message filter -------------------------------------------------------

  /// Channel id the message filter uses for [channel] (per-channel exclusion,
  /// duplicate tracking and "Not spam" exemptions).
  static String messageFilterChannelId(Channel channel) =>
      channel.storageId ?? 'slot:${channel.index}';

  String _messageFilterChannelIdForSlot(int slot) {
    final channel = _findChannelByIndex(slot);
    if (channel != null) return messageFilterChannelId(channel);
    return _slotChannelIds[slot] ?? 'slot:$slot';
  }

  /// Returns [message] tagged with [verdict], or unchanged when it is null.
  @visibleForTesting
  static ChannelMessage applyFilterVerdict(
    ChannelMessage message,
    FilterVerdict? verdict,
  ) {
    if (verdict == null) return message;
    return message.copyWith(
      filterReason: filterReasonToJson(verdict.reason),
      filterDetail: verdict.detail,
    );
  }

  /// Text the message filter sees for [message]: the stored text, i.e.
  /// without a leading `@[name] ` reply mention.
  static String _messageFilterText(ChannelMessage message) =>
      ChannelMessage.parseReplyMention(message.text)?.actualMessage ??
      message.text;

  /// Runs an incoming channel message through the message filter. Filtered
  /// messages come back tagged (never dropped). Outgoing messages, reactions
  /// and structured payloads pass through untouched.
  ChannelMessage _applyMessageFilter(String channelId, ChannelMessage message) {
    final service = _messageFilterService;
    if (service == null || message.isOutgoing) return message;
    final verdict = service.evaluate(
      channelId: channelId,
      sender: message.senderName,
      text: _messageFilterText(message),
      // The sender's timestamp, not arrival time: queued history synced
      // after reconnecting arrives in a burst but was sent spread out.
      sentAt: message.timestamp,
      isReaction: message.parseReaction() != null,
      // The reply mention may already be stripped into reply metadata.
      isReply:
          message.replyToSenderName != null ||
          ChannelMessage.parseReplyMention(message.text) != null,
      hasFutureTimestamp: message.hasFutureTimestamp,
    );
    return applyFilterVerdict(message, verdict);
  }

  /// Remembers a newly stored, unfiltered incoming message as an implicit
  /// "not spam" example. Only called once per message (after dedup).
  void _recordCleanChannelMessage(
    ChannelMessage message, {
    required bool isNew,
  }) {
    final service = _messageFilterService;
    if (service == null || !isNew) return;
    if (message.isOutgoing || message.isFiltered) return;
    if (message.parseReaction() != null) return;
    // The service ignores structured payloads (GIFs etc.) and channels
    // excluded from filtering itself.
    service.recordClean(
      channelId: _messageFilterChannelIdForSlot(message.channelIndex!),
      sender: message.senderName,
      text: _messageFilterText(message),
    );
  }

  /// [incoming] carrying the filter tag the stored copy got, if any.
  ///
  /// The filter runs inside [_addChannelMessage] on the stored copy (only for
  /// new messages), while callers keep using the message as received (with
  /// its reply mention) for translation and notifications.
  static ChannelMessage _withFilterOf(
    ChannelMessage incoming,
    ChannelMessage? stored,
  ) {
    if (stored == null || !stored.isFiltered) return incoming;
    return incoming.copyWith(
      filterReason: stored.filterReason,
      filterDetail: stored.filterDetail,
    );
  }

  void _onMessageFilterChanged() {
    final service = _messageFilterService;
    if (service == null ||
        service.rulesRevision == _appliedFilterRulesRevision) {
      return;
    }
    _appliedFilterRulesRevision = service.rulesRevision;
    var changed = false;
    _channelMessages.forEach((slot, messages) {
      if (_applyFilterRules(slot, messages)) {
        _scheduleChannelSave(slot);
        changed = true;
      }
    });
    if (changed) notifyListeners();
  }

  /// Brings rule tags on stored [messages] of [slot] in line with the current
  /// rules, in place: a new rule hides messages that already arrived, and a
  /// deleted or disabled rule shows again what only it was hiding. Tags from
  /// other reasons (duplicates, learned, manual spam) are left alone. Returns
  /// whether anything changed.
  bool _applyFilterRules(int slot, List<ChannelMessage> messages) {
    final service = _messageFilterService;
    if (service == null || messages.isEmpty) return false;
    final channelId = _messageFilterChannelIdForSlot(slot);
    if (!service.isChannelFiltered(channelId)) return false;
    var changed = false;
    for (var i = 0; i < messages.length; i++) {
      final message = messages[i];
      if (message.isOutgoing || message.parseReaction() != null) continue;
      final reason = filterReasonFromJson(message.filterReason);
      final ruleTagged =
          reason == FilterReason.senderRule || reason == FilterReason.textRule;
      if (message.isFiltered && !ruleTagged) continue;
      final verdict = service.ruleVerdict(
        channelId: channelId,
        sender: message.senderName,
        text: _messageFilterText(message),
      );
      if (verdict == null) {
        if (ruleTagged) {
          messages[i] = message.copyWith(clearFilter: true);
          changed = true;
        }
      } else if (reason != verdict.reason ||
          message.filterDetail != verdict.detail) {
        messages[i] = applyFilterVerdict(
          message.copyWith(clearFilter: true),
          verdict,
        );
        changed = true;
      }
    }
    return changed;
  }

  /// Finds the stored message with [messageId] in [channel] and replaces it
  /// with [update]'s result, scheduling a save. Returns false when the
  /// message is not loaded.
  ///
  /// Scoped to one channel on purpose: message ids do not include the
  /// channel, so the same sender posting the same text to two channels in
  /// the same second gives two messages with one id.
  bool _updateLoadedChannelMessageById(
    Channel channel,
    String messageId,
    ChannelMessage Function(ChannelMessage existing) update,
  ) {
    final slot = _canonicalSlot(channel.index);
    final messages = _channelMessages[slot];
    if (messages == null) return false;
    final index = messages.indexWhere((m) => m.messageId == messageId);
    if (index < 0) return false;
    messages[index] = update(messages[index]);
    _scheduleChannelSave(slot);
    return true;
  }

  /// The loaded copy of [messageId] in channel [channelIndex], or null when
  /// it is not in the in-memory window.
  ChannelMessage? _loadedChannelMessage(int channelIndex, String messageId) {
    final messages = _channelMessages[_canonicalSlot(channelIndex)];
    if (messages == null) return null;
    for (var i = messages.length - 1; i >= 0; i--) {
      if (messages[i].messageId == messageId) return messages[i];
    }
    return null;
  }

  /// User marked [message] in [channel] as spam: hide it and teach the
  /// filter.
  Future<void> markChannelMessageSpam(
    Channel channel,
    ChannelMessage message,
  ) => markChannelMessagesSpam([(channel, message)]);

  /// Bulk "Spam": hides every message and teaches the filter once.
  Future<void> markChannelMessagesSpam(
    List<(Channel channel, ChannelMessage message)> items,
  ) async {
    if (items.isEmpty) return;
    for (final (channel, message) in items) {
      _updateLoadedChannelMessageById(
        channel,
        message.messageId,
        (existing) => existing
            .copyWith(clearFilter: true)
            .copyWith(filterReason: filterReasonToJson(FilterReason.manual)),
      );
    }
    notifyListeners();
    // Same text intake saw (reply mention stripped), so the spam example
    // replaces the clean one recorded on arrival instead of contradicting it.
    await _messageFilterService?.markSpamMany([
      for (final (_, message) in items)
        (sender: message.senderName, text: _messageFilterText(message)),
    ]);
  }

  /// User marked [message] in [channel] as not spam: show it again and teach
  /// the filter.
  Future<void> markChannelMessageNotSpam(
    Channel channel,
    ChannelMessage message,
  ) => markChannelMessagesNotSpam([(channel, message)]);

  /// Bulk "Not spam": shows every message again and teaches the filter once.
  Future<void> markChannelMessagesNotSpam(
    List<(Channel channel, ChannelMessage message)> items,
  ) async {
    if (items.isEmpty) return;
    for (final (channel, message) in items) {
      _updateLoadedChannelMessageById(
        channel,
        message.messageId,
        (existing) => existing.copyWith(clearFilter: true),
      );
    }
    notifyListeners();
    final service = _messageFilterService;
    if (service == null) return;
    await service.markNotSpamMany([
      for (final (channel, message) in items)
        (
          channelId: messageFilterChannelId(channel),
          sender: message.senderName,
          text: _messageFilterText(message),
        ),
    ]);
  }

  /// Filtered messages across all loaded channels, newest first.
  List<(Channel channel, ChannelMessage message)>
  recentFilteredChannelMessages({int limit = 200}) {
    final result = <(Channel, ChannelMessage)>[];
    for (final entry in _channelMessages.entries) {
      final channel = _findChannelByIndex(entry.key);
      if (channel == null) continue;
      for (final message in entry.value) {
        if (message.isFiltered) result.add((channel, message));
      }
    }
    result.sort((a, b) => b.$2.receivedAt.compareTo(a.$2.receivedAt));
    return result.length > limit ? result.sublist(0, limit) : result;
  }

  /// Newest message in [channel] that the message filter did not hide, for
  /// channel-list previews. When filtering is off for [channel], filtered
  /// messages are shown as normal messages and count here too.
  ChannelMessage? latestVisibleChannelMessage(Channel channel) {
    final messages = getChannelMessages(channel);
    if (messages.isEmpty) return null;
    final filterActive =
        _messageFilterService?.isChannelFiltered(
          messageFilterChannelId(channel),
        ) ??
        false;
    if (!filterActive) return messages.last;
    for (var i = messages.length - 1; i >= 0; i--) {
      if (!messages[i].isFiltered) return messages[i];
    }
    return null;
  }

  /// Storage ID for [slot], or null (logged) when the slot has none, in which
  /// case the caller skips persistence.
  String? _channelIdForSlot(int slot) {
    final id = _slotChannelIds[slot];
    if (id == null) {
      debugPrint(
        '[ChannelStorage] Slot $slot has no channel ID; not persisted',
      );
    }
    return id;
  }

  /// Lowest slot holding the same channel as [slot] in [slotIds], matching
  /// the firmware, which files a PSK held twice under its first slot. Both
  /// slots share that slot's in-memory history.
  static int _canonicalSlotIn(Map<int, String> slotIds, int slot) {
    final id = slotIds[slot];
    if (id == null) return slot;
    return _lowestSlotFor(slotIds, id) ?? slot;
  }

  static int? _lowestSlotFor(Map<int, String> slotIds, String channelId) {
    int? lowest;
    for (final entry in slotIds.entries) {
      if (entry.value == channelId && (lowest == null || entry.key < lowest)) {
        lowest = entry.key;
      }
    }
    return lowest;
  }

  int _canonicalSlot(int slot) => _canonicalSlotIn(_slotChannelIds, slot);

  static String _channelWriteKey(String channelId) => 'channel:$channelId';

  static String _conversationWriteKey(String contactKeyHex) =>
      'conversation:$contactKeyHex';

  Future<void> _saveChannelMessages(int slot, List<ChannelMessage> messages) {
    final id = _channelIdForSlot(slot);
    if (id == null) return Future<void>.value();
    _coalescedWrites.cancel(_channelWriteKey(id));
    return _channelMessageStore.saveChannelMessages(id, messages);
  }

  /// Queues a save of [slot]'s history. The write looks the channel up again
  /// when it runs, so it persists whatever the history is by then and skips a
  /// channel that was removed in the meantime.
  void _scheduleChannelSave(int slot) {
    final id = _channelIdForSlot(slot);
    if (id == null) return;
    _coalescedWrites.schedule(_channelWriteKey(id), () {
      final currentSlot = _slotForChannelId(id);
      final messages = currentSlot == null
          ? null
          : _channelMessages[_canonicalSlot(currentSlot)];
      if (messages == null) return Future<void>.value();
      return _channelMessageStore.saveChannelMessages(id, messages);
    });
  }

  /// Queues a save of the conversation with [contactKeyHex]; skipped when the
  /// conversation is gone by the time it runs.
  void _scheduleConversationSave(String contactKeyHex) {
    _coalescedWrites.schedule(_conversationWriteKey(contactKeyHex), () {
      final messages = _conversations[contactKeyHex];
      if (messages == null) return Future<void>.value();
      return _messageStore.saveMessages(contactKeyHex, messages);
    });
  }

  /// Runs queued persistence now. Called before the app is backgrounded and
  /// whenever the stores are about to switch to another radio.
  Future<void> flushPendingWrites() async {
    await Future.wait([
      _coalescedWrites.flush(),
      _unreadStore.flush(),
      if (_pathHistoryService != null)
        _pathHistoryService!.flushPendingWrites(),
    ]);
  }

  int getUnreadCountForContact(Contact contact) {
    if (contact.type == advTypeRepeater) return 0;
    return getUnreadCountForContactKey(contact.publicKeyHex);
  }

  int getUnreadCountForContactKey(String contactKeyHex) {
    if (!_unreadStateLoaded) return 0;
    if (!_shouldTrackUnreadForContactKey(contactKeyHex)) return 0;
    return _contactUnreadCount[contactKeyHex] ?? 0;
  }

  int getUnreadCountForChannel(Channel channel) {
    return getUnreadCountForChannelIndex(channel.index);
  }

  int getUnreadCountForChannelIndex(int channelIndex) {
    if (!_unreadStateLoaded) return 0;
    return _findChannelByIndex(channelIndex)?.unreadCount ?? 0;
  }

  int getTotalUnreadCount() {
    if (!_unreadStateLoaded) return 0;
    return getTotalContactsUnreadCount() + getTotalChannelsUnreadCount();
  }

  int getTotalContactsUnreadCount() {
    if (!_unreadStateLoaded) return 0;
    return _cachedContactsUnreadTotal;
  }

  int getTotalChannelsUnreadCount() {
    if (!_unreadStateLoaded) return 0;
    return _cachedChannelsUnreadTotal;
  }

  /// Recalculates both cached unread totals from scratch, e.g. when unread
  /// state is loaded or cleared.
  void _recalculateCachedUnreadTotals() {
    _recalculateCachedContactsUnreadTotal();
    _recalculateCachedChannelsUnreadTotal();
  }

  void _recalculateCachedContactsUnreadTotal() {
    int total = 0;
    _contactUnreadCount.forEach((contactKeyHex, count) {
      if (_shouldTrackUnreadForContactKey(contactKeyHex)) {
        total += count;
      }
    });
    _cachedContactsUnreadTotal = total;
  }

  void _recalculateCachedChannelsUnreadTotal() {
    final allChannels = _channels.isNotEmpty ? _channels : _cachedChannels;
    _cachedChannelsUnreadTotal = allChannels.fold(
      0,
      (total, ch) => total + ch.unreadCount,
    );
  }

  bool isChannelSmazEnabled(int channelIndex) {
    return _channelSmazEnabled[channelIndex] ?? false;
  }

  bool isContactSmazEnabled(String contactKeyHex) {
    return _contactSmazEnabled[contactKeyHex] ?? false;
  }

  bool _lastShowLinkImagesByDefault = false;

  void _onAppSettingsChanged() {
    final showByDefault = _showLinkImagesByDefault;
    if (showByDefault == _lastShowLinkImagesByDefault) return;
    _lastShowLinkImagesByDefault = showByDefault;
    notifyListeners();
  }

  bool get _showLinkImagesByDefault =>
      _appSettingsService?.settings.showLinkImagesByDefault ?? false;

  bool isChannelUrlImagesEnabled(int channelIndex) {
    return _channelUrlImagesEnabled[channelIndex] ?? _showLinkImagesByDefault;
  }

  bool isContactUrlImagesEnabled(String contactKeyHex) {
    _ensureContactUrlImagesSettingLoaded(contactKeyHex);
    return _contactUrlImagesEnabled[contactKeyHex] ?? _showLinkImagesByDefault;
  }

  /// True when the channel has its own (real) region assigned.
  bool hasChannelRegion(int channelIndex) {
    return getChannelRegion(channelIndex).isNotEmpty;
  }

  /// The channel's own region, or '' when it follows the default or is set
  /// to "no region" (see [isChannelExplicitlyUnscoped]).
  Region getChannelRegion(int channelIndex) {
    final region = _channelRegions[channelIndex] ?? '';
    return region == kUnscopedRegion ? '' : region;
  }

  /// True when the user picked "no region" for this channel, overriding the
  /// app and radio defaults.
  bool isChannelExplicitlyUnscoped(int channelIndex) {
    return _channelRegions[channelIndex] == kUnscopedRegion;
  }

  /// The app default region ('' for none). [kUnscopedRegion] when the app
  /// default is "no region".
  Region get defaultRegion => _defaultRegion;

  /// The region a flood on this channel is scoped to by the app, as a real
  /// region name, or '' when the app sends without a region (in which case
  /// the radio's default flood scope, if any, may still apply — see
  /// [channelUsesRadioDefaultScope]).
  Region getEffectiveChannelRegion(int channelIndex) {
    final scope = _channelSendScope(channelIndex);
    return scope == kUnscopedRegion ? '' : scope;
  }

  /// True when floods on this channel fall through to the radio's default
  /// flood scope: no app region applies and the radio has a default that
  /// this firmware cannot (or was not asked to) override.
  bool channelUsesRadioDefaultScope(int channelIndex) {
    if (_defaultFloodScopeName == null) return false;
    final scope = _channelSendScope(channelIndex);
    if (scope.isEmpty) return true;
    return scope == kUnscopedRegion && !supportsExplicitUnscopedFlood;
  }

  /// Precedence: channel assignment (region or "no region"), then the app
  /// default (region or "no region"), then '' (the radio default applies).
  Region _channelSendScope(int channelIndex) {
    final own = _channelRegions[channelIndex] ?? '';
    if (own.isNotEmpty) return own;
    return _defaultRegion;
  }

  /// Stores [region] on the radio as its default flood scope ('' clears it),
  /// then re-reads it. Throws on firmware without the command, on ERR or on
  /// timeout.
  Future<void> setDefaultFloodScope(String region) async {
    if (!isConnected) return;
    if (!supportsDefaultFloodScope) {
      throw UnsupportedError('Firmware does not support default flood scope');
    }
    await sendFrame(
      buildSetDefaultFloodScopeFrame(region),
      waitForGenericAck: true,
    );
    await sendFrame(buildGetDefaultFloodScopeFrame());
  }

  Future<void> setDefaultRegion(Region region) async {
    _defaultRegion = region;
    notifyListeners();
    await _channelRegionStore.saveDefaultRegion(region);
  }

  bool isChannelCyr2LatEnabled(int channelIndex) {
    _ensureChannelCyr2LatSettingLoaded(channelIndex);
    return _channelCyr2LatEnabled[channelIndex] ?? false;
  }

  bool isContactCyr2LatEnabled(String contactKeyHex) {
    _ensureContactCyr2LatSettingLoaded(contactKeyHex);
    return _contactCyr2LatEnabled[contactKeyHex] ?? false;
  }

  Future<void> loadUnreadState() async {
    _contactUnreadCount
      ..clear()
      ..addAll(await _unreadStore.loadContactUnreadCount());
    _unreadStateLoaded = true;
    _recalculateCachedUnreadTotals();
    notifyListeners();
    syncAppBadge();
  }

  /// Sets the app icon badge to the current unread total, e.g. on resume, so
  /// a badge left by delivered notifications doesn't outlive the unreads.
  void syncAppBadge() {
    if (!_unreadStateLoaded) return;
    unawaited(_notificationService.setAppBadge(getTotalUnreadCount()));
  }

  Future<void> loadCachedChannels() async {
    _cachedChannels = await _channelStore.loadChannels();
    _recalculateCachedChannelsUnreadTotal();
  }

  /// Contact whose chat is on screen, if any.
  String? get activeContactKey => _activeContactKey;

  /// Channel whose chat is on screen, if any.
  int? get activeChannelIndex => _activeChannelIndex;

  void setActiveContact(String? contactKeyHex) {
    if (contactKeyHex != null &&
        !_shouldTrackUnreadForContactKey(contactKeyHex)) {
      _activeContactKey = null;
      return;
    }
    _activeContactKey = contactKeyHex;
    if (contactKeyHex != null) {
      markContactRead(contactKeyHex);
    }
  }

  void setActiveChannel(int? channelIndex) {
    _activeChannelIndex = channelIndex;
    if (channelIndex != null) {
      markChannelRead(channelIndex);
    }
  }

  void markContactRead(String contactKeyHex) {
    if (!_shouldTrackUnreadForContactKey(contactKeyHex)) return;
    final previousCount = _contactUnreadCount[contactKeyHex] ?? 0;
    if (previousCount > 0) {
      _contactUnreadCount[contactKeyHex] = 0;
      _cachedContactsUnreadTotal = (_cachedContactsUnreadTotal - previousCount)
          .clamp(0, _cachedContactsUnreadTotal);
      _appDebugLogService?.info(
        'Contact $contactKeyHex marked as read (was $previousCount unread)',
        tag: 'Unread',
      );
      _unreadStore.saveContactUnreadCount(
        Map<String, int>.from(_contactUnreadCount),
      );
      _notificationService.clearContactNotification(
        contactKeyHex,
        getTotalUnreadCount(),
      );
      notifyListeners();
    }
  }

  /// Marks every direct, room and channel chat as read, including contacts
  /// that are not in the contact list.
  void markAllRead() {
    final contactKeys = [
      for (final entry in _contactUnreadCount.entries)
        if (entry.value > 0) entry.key,
    ];
    final channelSlots = <int>{};
    for (final channel in [..._channels, ..._cachedChannels]) {
      if (channel.unreadCount == 0) continue;
      channel.unreadCount = 0;
      channelSlots.add(channel.index);
    }
    if (contactKeys.isEmpty && channelSlots.isEmpty) return;
    for (final key in contactKeys) {
      _contactUnreadCount[key] = 0;
    }
    _recalculateCachedUnreadTotals();
    if (contactKeys.isNotEmpty) {
      _unreadStore.saveContactUnreadCount(
        Map<String, int>.from(_contactUnreadCount),
      );
    }
    if (channelSlots.isNotEmpty) _scheduleChannelListSave();
    for (final key in contactKeys) {
      _notificationService.clearContactNotification(key, getTotalUnreadCount());
    }
    for (final slot in channelSlots) {
      _notificationService.clearChannelNotification(
        slot,
        getTotalUnreadCount(),
      );
    }
    notifyListeners();
  }

  void _dropContactFromLists(String contactKeyHex) {
    _contacts.removeWhere((c) => c.publicKeyHex == contactKeyHex);
    _contactsBeforeSync = [
      for (final c in _contactsBeforeSync)
        if (c.publicKeyHex != contactKeyHex) c,
    ];
  }

  /// Forgets the unread count of a contact that was removed.
  void _dropContactUnreadCount(String contactKeyHex) {
    final removedCount = _contactUnreadCount.remove(contactKeyHex);
    if (removedCount == null) return;
    _cachedContactsUnreadTotal = (_cachedContactsUnreadTotal - removedCount)
        .clamp(0, _cachedContactsUnreadTotal);
    _unreadStore.saveContactUnreadCount(
      Map<String, int>.from(_contactUnreadCount),
    );
  }

  void setContactUnreadCount(String contactKeyHex, int count) {
    final previousCount = _contactUnreadCount[contactKeyHex] ?? 0;
    _contactUnreadCount[contactKeyHex] = count;
    if (_shouldTrackUnreadForContactKey(contactKeyHex)) {
      final total = _cachedContactsUnreadTotal + (count - previousCount);
      _cachedContactsUnreadTotal = total < 0 ? 0 : total;
    }
    _unreadStore.saveContactUnreadCount(
      Map<String, int>.from(_contactUnreadCount),
    );
    notifyListeners();
  }

  /// Queues a save of the channel list, which carries the unread counts that
  /// change on every received channel message.
  void _scheduleChannelListSave() {
    _coalescedWrites.schedule(
      'channels',
      () => _channelStore.saveChannels(
        _channels.isNotEmpty ? _channels : _cachedChannels,
      ),
    );
  }

  void setChannelUnreadCount(int channelIndex, int count) {
    final channel = _findChannelByIndex(channelIndex);
    if (channel != null) {
      final previousCount = channel.unreadCount;
      channel.unreadCount = count;
      final total = _cachedChannelsUnreadTotal + (count - previousCount);
      _cachedChannelsUnreadTotal = total < 0 ? 0 : total;
      _scheduleChannelListSave();
      notifyListeners();
    }
  }

  void markChannelRead(int channelIndex) {
    final channel = _findChannelByIndex(channelIndex);
    if (channel != null && channel.unreadCount > 0) {
      final previousCount = channel.unreadCount;
      channel.unreadCount = 0;
      _cachedChannelsUnreadTotal = (_cachedChannelsUnreadTotal - previousCount)
          .clamp(0, _cachedChannelsUnreadTotal);
      _appDebugLogService?.info(
        'Channel ${channel.name.isNotEmpty ? channel.name : channelIndex} marked as read (was $previousCount unread)',
        tag: 'Unread',
      );
      _scheduleChannelListSave();
      _notificationService.clearChannelNotification(
        channelIndex,
        getTotalUnreadCount(),
      );
      notifyListeners();
    }
  }

  /// Handles a reply or mark-as-read action from a message notification
  /// (notification shade, watch, or Android Auto).
  Future<void> handleNotificationReply(NotificationReply reply) async {
    if (reply.action == NotificationReplyAction.mute) {
      // Unknown slot (list cleared or not loaded yet): no name to mute by, and
      // "Channel N" would mute any unnamed channel in this slot, on any radio.
      final channel = _findChannelByIndex(reply.channelIndex!);
      if (channel != null) {
        await _appSettingsService?.setChannelNotificationMode(
          channel.muteKey,
          ChannelNotificationMode.muted,
        );
      }
      await _notificationService.clearChannelNotification(
        reply.channelIndex!,
        getTotalUnreadCount(),
      );
      return;
    }
    if (reply.action == NotificationReplyAction.markRead) {
      // markXRead only clears the notification when there were unread
      // messages; clear it here otherwise so the action always dismisses it.
      if (reply.isChannel) {
        final index = reply.channelIndex!;
        final hadUnread = getUnreadCountForChannelIndex(index) > 0;
        markChannelRead(index);
        if (!hadUnread) {
          await _notificationService.clearChannelNotification(
            index,
            getTotalUnreadCount(),
          );
        }
      } else {
        final key = reply.contactKeyHex!;
        final hadUnread = getUnreadCountForContactKey(key) > 0;
        markContactRead(key);
        if (!hadUnread) {
          await _notificationService.clearContactNotification(
            key,
            getTotalUnreadCount(),
          );
        }
      }
      return;
    }

    if (!isConnected) {
      await _notificationService.showReplyFailed(
        reply,
        NotificationReplyFailure.notConnected,
        badgeCount: getTotalUnreadCount(),
      );
      return;
    }

    final channel = reply.isChannel
        ? _findChannelByIndex(reply.channelIndex!)
        : null;
    final contact = reply.isChannel
        ? null
        : getContactByPubKeyHex(reply.contactKeyHex!);
    if (channel == null && contact == null) {
      await _notificationService.showReplyFailed(
        reply,
        NotificationReplyFailure.unavailable,
        badgeCount: getTotalUnreadCount(),
      );
      return;
    }

    // Same length limits and Cyr2Lat handling as the chat screens.
    final parts = splitMessageToFit(reply.text, (part) {
      if (channel != null) {
        return utf8
                .encode(prepareChannelOutboundText(channel.index, part))
                .length <=
            maxChannelMessageBytes(selfName);
      }
      return utf8.encode(prepareContactOutboundText(contact!, part)).length <=
          maxContactMessageBytes();
    });
    if (parts == null) {
      await _notificationService.showReplyFailed(
        reply,
        NotificationReplyFailure.tooLong,
        badgeCount: getTotalUnreadCount(),
      );
      return;
    }

    _appDebugLogService?.info(
      'Sending notification reply in ${parts.length} part(s)',
      tag: 'Notification',
    );
    for (final part in parts) {
      // sendMessage/sendChannelMessage silently do nothing when disconnected,
      // so check before every part in case the link dropped mid-reply.
      if (!isConnected) {
        await _notificationService.showReplyFailed(
          reply,
          NotificationReplyFailure.notConnected,
          badgeCount: getTotalUnreadCount(),
        );
        return;
      }
      var text = part;
      try {
        final cyr2lat = channel != null
            ? isChannelCyr2LatEnabled(channel.index)
            : isContactCyr2LatEnabled(contact!.publicKeyHex);
        if (cyr2lat) text = Cyr2Lat.encode(text);
      } catch (_) {}
      try {
        if (channel != null) {
          await sendChannelMessage(channel, text);
        } else {
          await sendMessage(contact!, text);
        }
      } catch (e) {
        appLogger.warn('Notification reply send failed: $e');
        await _notificationService.showReplyFailed(
          reply,
          isConnected
              ? NotificationReplyFailure.sendFailed
              : NotificationReplyFailure.notConnected,
          badgeCount: getTotalUnreadCount(),
        );
        return;
      }
    }
    await _notificationService.showOwnReply(
      reply,
      reply.text,
      badgeCount: getTotalUnreadCount(),
    );
  }

  /// Slots holding the same channel as [slot]. Settings are stored per
  /// channel ID, so the in-memory copy of every such slot must change too.
  List<int> _slotsSharingChannel(int slot) {
    final id = _slotChannelIds[slot];
    if (id == null) return [slot];
    return [
      for (final entry in _slotChannelIds.entries)
        if (entry.value == id) entry.key,
    ];
  }

  ChatCompressionMode channelCompressionMode(int channelIndex) {
    if (isChannelSmazEnabled(channelIndex)) return ChatCompressionMode.smaz;
    if (isChannelCyr2LatEnabled(channelIndex)) {
      return ChatCompressionMode.cyr2lat;
    }
    return ChatCompressionMode.off;
  }

  ChatCompressionMode contactCompressionMode(String contactKeyHex) {
    _ensureContactSmazSettingLoaded(contactKeyHex);
    if (isContactSmazEnabled(contactKeyHex)) return ChatCompressionMode.smaz;
    if (isContactCyr2LatEnabled(contactKeyHex)) {
      return ChatCompressionMode.cyr2lat;
    }
    return ChatCompressionMode.off;
  }

  /// Serializes compression writes so overlapping choices can't interleave
  /// their flag writes and leave SMAZ and Cyr2Lat both on.
  Future<void> _compressionWrites = Future<void>.value();

  Future<void> _queueCompressionWrite(Future<void> Function() write) {
    final next = _compressionWrites.then((_) => write());
    _compressionWrites = next.catchError((_) {});
    return next;
  }

  /// Saves [mode] for the channel in [channelIndex] and every slot holding
  /// the same channel. Flags are switched off before the new one is switched
  /// on, and memory follows each completed write, so a failure never leaves
  /// both on. Throws [StateError] when the slot has no storage ID.
  Future<void> setChannelCompressionMode(
    int channelIndex,
    ChatCompressionMode mode,
  ) {
    return _queueCompressionWrite(() async {
      final channelId = _channelIdForSlot(channelIndex);
      if (channelId == null) {
        throw StateError('Channel slot $channelIndex has no storage ID');
      }
      final slots = _slotsSharingChannel(channelIndex);
      Future<void> writeSmaz(bool on) async {
        await _channelSettingsStore.saveSmazEnabled(channelId, on);
        for (final slot in slots) {
          _channelSmazEnabled[slot] = on;
        }
      }

      Future<void> writeCyr2Lat(bool on) async {
        await _channelSettingsStore.saveCyr2LatEnabled(channelId, on);
        for (final slot in slots) {
          _channelCyr2LatEnabled[slot] = on;
        }
      }

      try {
        if (mode != ChatCompressionMode.smaz) await writeSmaz(false);
        if (mode != ChatCompressionMode.cyr2lat) await writeCyr2Lat(false);
        if (mode == ChatCompressionMode.smaz) await writeSmaz(true);
        if (mode == ChatCompressionMode.cyr2lat) await writeCyr2Lat(true);
      } finally {
        notifyListeners();
      }
    });
  }

  /// Contact counterpart of [setChannelCompressionMode].
  Future<void> setContactCompressionMode(
    String contactKeyHex,
    ChatCompressionMode mode,
  ) {
    return _queueCompressionWrite(() async {
      Future<void> writeSmaz(bool on) async {
        await _contactSettingsStore.saveSmazEnabled(contactKeyHex, on);
        _contactSmazEnabled[contactKeyHex] = on;
      }

      Future<void> writeCyr2Lat(bool on) async {
        await _contactSettingsStore.saveCyr2LatEnabled(contactKeyHex, on);
        _contactCyr2LatEnabled[contactKeyHex] = on;
      }

      try {
        if (mode != ChatCompressionMode.smaz) await writeSmaz(false);
        if (mode != ChatCompressionMode.cyr2lat) await writeCyr2Lat(false);
        if (mode == ChatCompressionMode.smaz) await writeSmaz(true);
        if (mode == ChatCompressionMode.cyr2lat) await writeCyr2Lat(true);
      } finally {
        notifyListeners();
      }
    });
  }

  Future<void> setChannelUrlImagesEnabled(
    int channelIndex,
    bool enabled,
  ) async {
    for (final slot in _slotsSharingChannel(channelIndex)) {
      _channelUrlImagesEnabled[slot] = enabled;
    }
    final channelId = _channelIdForSlot(channelIndex);
    if (channelId != null) {
      await _channelSettingsStore.saveUrlImagesEnabled(channelId, enabled);
    }
    notifyListeners();
  }

  Future<void> setContactUrlImagesEnabled(
    String contactKeyHex,
    bool enabled,
  ) async {
    _contactUrlImagesEnabled[contactKeyHex] = enabled;
    await _contactSettingsStore.saveUrlImagesEnabled(contactKeyHex, enabled);
    notifyListeners();
  }

  Future<void> setChannelRegion(int channelIndex, String region) async {
    // Update in-memory state and notify synchronously so the UI reflects the
    // change immediately; persistence happens in the background.
    for (final slot in _slotsSharingChannel(channelIndex)) {
      _channelRegions[slot] = region;
    }
    notifyListeners();
    final channelId = _channelIdForSlot(channelIndex);
    if (channelId != null) {
      await _channelRegionStore.saveRegion(channelId, region);
    }
  }

  Future<void> _loadChannelOrder() async {
    _channelOrder = await _channelOrderStore.loadChannelOrder();
    _applyChannelOrder();
    notifyListeners();
  }

  Future<void> reloadChannelOrder() => _loadChannelOrder();

  /// History is stored by channel ID, so it may carry the slot the channel
  /// sat in when it was saved; rebind it to the slot it is shown in now.
  List<ChannelMessage> _bindToSlot(List<ChannelMessage> messages, int slot) => [
    for (final message in messages)
      message.channelIndex == slot
          ? message
          : message.copyWith(channelIndex: slot),
  ];

  /// Load only the newest persisted window of a channel.
  Future<void> _loadChannelMessages(int channelIndex) async {
    final generation = _messageHistoryGeneration;
    final scope = _channelMessageStore.publicKeyHex;
    final channelId = _slotChannelIds[channelIndex];
    bool current() =>
        !_disposed &&
        generation == _messageHistoryGeneration &&
        scope == _channelMessageStore.publicKeyHex &&
        _slotChannelIds[channelIndex] == channelId;
    var windowedMessages = <ChannelMessage>[];
    if (channelId == null) {
      await _coalescedWrites.flush();
      if (!current()) return;
    } else {
      final page = await _readSettledPage(
        writeKey: _channelWriteKey(channelId),
        current: current,
        window: () =>
            _channelMessages[channelIndex] ?? const <ChannelMessage>[],
        archived: () => _channelMessageStore.archivedCount(channelId),
        read: (_, _) => _channelMessageStore.loadMessagePage(
          channelId,
          limit: _messageWindowSize,
        ),
      );
      if (page == null) return;
      windowedMessages = _bindToSlot(page.messages, channelIndex);
      _channelMessageStore.setArchivedCount(channelId, page.start);
    }
    final hadMessages = _channelMessages[channelIndex]?.isNotEmpty ?? false;
    final retagged = _applyFilterRules(channelIndex, windowedMessages);
    _channelMessages[channelIndex] = windowedMessages;
    if (retagged) _scheduleChannelSave(channelIndex);
    if (hadMessages || windowedMessages.isNotEmpty) notifyListeners();
  }

  Future<List<ChannelMessage>> loadOlderChannelMessages(
    int channelIndex, {
    int count = 50,
  }) {
    if (count <= 0) return Future.value([]);
    final slot = _canonicalSlot(channelIndex);
    final channelId = _channelIdForSlot(slot);
    if (channelId == null) return Future.value([]);
    final loadKey = '${_channelMessageStore.publicKeyHex}:$channelId';
    final pending = _channelPageLoads[loadKey];
    if (pending != null) return pending;
    final started = _loadOlderChannelMessages(slot, channelId, count);
    _channelPageLoads[loadKey] = started;
    return started.whenComplete(() {
      if (identical(_channelPageLoads[loadKey], started)) {
        _channelPageLoads.remove(loadKey);
      }
    });
  }

  Future<List<ChannelMessage>> _loadOlderChannelMessages(
    int slot,
    String channelId,
    int count,
  ) async {
    final generation = _messageHistoryGeneration;
    final scope = _channelMessageStore.publicKeyHex;
    bool current() =>
        !_disposed &&
        generation == _messageHistoryGeneration &&
        scope == _channelMessageStore.publicKeyHex &&
        _slotChannelIds[slot] == channelId;
    final page = await _readSettledPage(
      writeKey: _channelWriteKey(channelId),
      current: current,
      window: () => _channelMessages[slot] ?? const <ChannelMessage>[],
      archived: () => _channelMessageStore.archivedCount(channelId),
      older: true,
      read: (archived, window) async => _channelMessageStore.loadMessagePage(
        channelId,
        // Unreconciled storage is assumed to end with the loaded window.
        before:
            archived ??
            _startOfWindow(
              (await _channelMessageStore.loadMessagePage(
                channelId,
                limit: 0,
              )).total,
              window,
            ),
        limit: count,
      ),
    );
    if (page == null) return [];
    _channelMessageStore.setArchivedCount(channelId, page.start);
    final olderMessages = _bindToSlot(page.messages, slot);
    if (olderMessages.isEmpty) return [];
    final retagged = _applyFilterRules(slot, olderMessages);
    final currentMessages = _channelMessages[slot] ?? const <ChannelMessage>[];
    _channelMessages[slot] = [...olderMessages, ...currentMessages];
    if (retagged) _scheduleChannelSave(slot);
    notifyListeners();
    return olderMessages;
  }

  /// Loads the persisted messages of every channel in the slot map. Slots
  /// that hold no channel, or alias a lower slot with the same PSK, are
  /// emptied.
  Future<void> loadAllChannelMessages() async {
    var removed = false;
    for (final slot in _channelMessages.keys.toList()) {
      if (!_slotChannelIds.containsKey(slot) || _canonicalSlot(slot) != slot) {
        _channelMessages.remove(slot);
        _processedChannelReactions.remove(slot);
        removed = true;
      }
    }
    if (removed) notifyListeners();
    for (final slot in _slotChannelIds.keys.toList()..sort()) {
      if (_canonicalSlot(slot) == slot) await _loadChannelMessages(slot);
    }
  }

  void initialize({
    required MessageRetryService retryService,
    required PathHistoryService pathHistoryService,
    AppSettingsService? appSettingsService,
    TranslationService? translationService,
    BleDebugLogService? bleDebugLogService,
    AppDebugLogService? appDebugLogService,
    BackgroundService? backgroundService,
    TimeoutPredictionService? timeoutPredictionService,
    ImageCodecService? imageCodecService,
    ImageChunkTransport? imageTransport,
    ReceivedImageStore? receivedImageStore,
    MessageFilterService? messageFilterService,
    void Function(ImageChunkOutcome outcome)? onImageChunk,
    void Function(int senderPrefix)? onImageSenderPrefix,
    bool Function(McoimgIncomingChannelData data)? onMcoimgChannelData,
    Future<void> Function(String channelId)? onChannelStorageCleared,
  }) {
    _retryService = retryService;
    _pathHistoryService = pathHistoryService;
    _appSettingsService = appSettingsService;
    _lastShowLinkImagesByDefault = _showLinkImagesByDefault;
    appSettingsService?.addListener(_onAppSettingsChanged);
    _translationService = translationService;
    _messageFilterService?.removeListener(_onMessageFilterChanged);
    _messageFilterService = messageFilterService;
    _appliedFilterRulesRevision = messageFilterService?.rulesRevision ?? 0;
    messageFilterService?.addListener(_onMessageFilterChanged);
    _imageCodecService = imageCodecService;
    _imageTransport = imageTransport;
    _receivedImageStore = receivedImageStore;
    _onImageChunk = onImageChunk;
    _onImageSenderPrefix = onImageSenderPrefix;
    _onMcoimgChannelData = onMcoimgChannelData;
    _onChannelStorageCleared = onChannelStorageCleared;
    _bleDebugLogService = bleDebugLogService;
    _appDebugLogService = appDebugLogService;
    _backgroundService = backgroundService;
    _timeoutPredictionService = timeoutPredictionService;
    _usbManager.setDebugLogService(_appDebugLogService);
    _tcpConnector.setDebugLogService(_appDebugLogService);

    // Initialize notification service
    _notificationService.initialize();
    _notificationService.isBulkSyncActive = () => isSyncingQueuedMessages;
    _notificationService.unreadTotalProvider = getTotalUnreadCount;
    _notificationReplySubscription ??= _notificationService.replies.listen(
      (reply) => unawaited(
        handleNotificationReply(reply).catchError((Object e) {
          appLogger.warn('Notification action failed: $e');
        }),
      ),
    );
    _loadChannelOrder();

    // Initialize retry service callbacks
    _retryService?.initialize(
      RetryServiceConfig(
        sendMessage: _sendMessageDirect,
        addMessage: _addRetryServiceMessage,
        updateMessage: _updateMessage,
        clearContactPath: clearContactPath,
        setContactPath: setContactPath,
        calculateTimeout:
            (
              pathLength,
              messageBytes, {
              String? contactKey,
              int? deviceTimeoutMs,
            }) => calculateTimeout(
              pathLength: pathLength,
              messageBytes: messageBytes,
              contactKey: contactKey,
              deviceTimeoutMs: deviceTimeoutMs,
            ),
        getSelfPublicKey: () => _selfPublicKey,
        prepareContactOutboundText: prepareContactOutboundText,
        appSettingsService: appSettingsService,
        debugLogService: _appDebugLogService,
        recordPathResult: _recordPathResult,
        selectRetryPath:
            (contactKey, attemptIndex, directRetries, recentSelections) =>
                _selectAutoPathForAttempt(
                  contactKey,
                  attemptIndex: attemptIndex,
                  directRetries: directRetries,
                  recentSelections: recentSelections,
                ),
        onDeliveryObserved: (contactKey, pathLength, messageBytes, tripTimeMs) {
          _timeoutPredictionService?.recordObservation(
            contactKey: contactKey,
            pathLength: pathLength,
            messageBytes: messageBytes,
            tripTimeMs: tripTimeMs,
          );
        },
      ),
    );
  }

  Future<void> loadContactCache() async {
    _contactUrlImagesEnabled.clear();
    final cached = await _contactStore.loadContacts();
    _knownContactKeys
      ..clear()
      ..addAll(cached.map((c) => c.publicKeyHex));
    _contacts
      ..clear()
      ..addAll(cached);
    _contactAddedAt
      ..clear()
      ..addAll(_contactAddedAtStore.load());
    for (final contact in cached) {
      _ensureContactSmazSettingLoaded(contact.publicKeyHex);
      _ensureContactCyr2LatSettingLoaded(contact.publicKeyHex);
      _ensureContactUrlImagesSettingLoaded(contact.publicKeyHex);
    }
  }

  Future<void> _loadDiscoveredContactCache() async {
    final cached = await _discoveryContactStore.loadContacts();
    // When eviction is enabled, trim a previously-saved oversized list down to
    // the freshest entries so a device that grew unbounded before the cap
    // existed recovers on load.
    if (_evictDiscoveredContactsEnabled &&
        _trimDiscoveredContactsToLimit(cached)) {
      unawaited(_discoveryContactStore.saveContacts(cached));
    }
    _discoveredContacts
      ..clear()
      ..addAll(cached);
  }

  bool get _evictDiscoveredContactsEnabled =>
      _appSettingsService?.settings.evictDiscoveredContactsEnabled ?? true;

  bool _trimDiscoveredContactsToLimit(List<Contact> contacts) {
    if (contacts.length <= maxDiscoveredContacts) return false;
    contacts.sort((a, b) => b.lastSeen.compareTo(a.lastSeen));
    contacts.removeRange(maxDiscoveredContacts, contacts.length);
    return true;
  }

  Future<void> trimDiscoveredContactsToLimit() async {
    if (!_trimDiscoveredContactsToLimit(_discoveredContacts)) return;
    await _persistDiscoveredContacts();
    notifyListeners();
  }

  /// Reloads the persisted settings of every channel in the slot map.
  Future<void> loadChannelSettings() async {
    _channelSmazEnabled.clear();
    _channelCyr2LatEnabled.clear();
    _channelUrlImagesEnabled.clear();
    _channelCyr2LatProfileId.clear();
    _channelRegions.clear();
    _defaultRegion = _channelRegionStore.loadDefaultRegion();
    for (final slot in _slotChannelIds.keys.toList()) {
      await _loadChannelSlotSettings(slot);
    }
  }

  Future<void> _loadChannelSlotSettings(int slot) async {
    final channelId = _slotChannelIds[slot];
    if (channelId == null) return;
    _channelSmazEnabled[slot] = await _channelSettingsStore.loadSmazEnabled(
      channelId,
    );
    _channelCyr2LatEnabled[slot] = await _channelSettingsStore
        .loadCyr2LatEnabled(channelId);
    _channelUrlImagesEnabled[slot] = await _channelSettingsStore
        .loadUrlImagesEnabled(channelId);
    _channelRegions[slot] = await _channelRegionStore.loadRegion(channelId);
  }

  /// After an incoming DM or channel message, wait before TX so we do not
  /// collide with mesh propagation. With companion stats, scale wait by RF
  /// conditions (up to [_contactMsgBackoffMaxMs]); otherwise use
  /// [_contactMsgBackoffFallbackMs].
  int _contactMessageBackoffTargetMs() {
    if (!supportsCompanionRadioStats || _latestRadioStats == null) {
      return _contactMsgBackoffFallbackMs;
    }
    final stats = _latestRadioStats!;
    final nf = stats.noiseFloorDbm.toDouble();
    // Quieter (more negative) → lower score; noisier → higher.
    const noiseQuietDbm = -118.0;
    const noiseNoisyDbm = -88.0;
    final noiseT = ((nf - noiseQuietDbm) / (noiseNoisyDbm - noiseQuietDbm))
        .clamp(0.0, 1.0);

    final snr = stats.lastSnrDb;
    const snrGood = 12.0;
    const snrBad = -2.0;
    final snrT = (1.0 - ((snr - snrBad) / (snrGood - snrBad))).clamp(0.0, 1.0);

    final airBusy = _recentAirtimeBusyFraction();
    final severity = (math.max(noiseT, snrT) * 0.82 + airBusy * 0.18).clamp(
      0.0,
      1.0,
    );

    return (_contactMsgBackoffMinMs +
            severity * (_contactMsgBackoffMaxMs - _contactMsgBackoffMinMs))
        .round();
  }

  /// 1.0 shortly after TX/RX airtime counters increase, decaying to 0 over ~8s.
  double _recentAirtimeBusyFraction() {
    final sw = _airtimeBumpStopwatch;
    if (sw == null || !sw.isRunning) return 0;
    final ms = sw.elapsedMilliseconds;
    const windowMs = 8000;
    if (ms >= windowMs) return 0;
    return 1.0 - (ms / windowMs);
  }

  /// Start of the post-inbound cool-down: the later of BLE message RX time and
  /// companion airtime bump ([_airtimeBumpStopwatch], same as the activity dot).
  DateTime _postTxBackoffAnchor(DateTime lastInboundRxTime) {
    if (!supportsCompanionRadioStats) return lastInboundRxTime;
    final sw = _airtimeBumpStopwatch;
    if (sw == null || !sw.isRunning) return lastInboundRxTime;
    final bumpAt = DateTime.now().subtract(sw.elapsed);
    return bumpAt.isAfter(lastInboundRxTime) ? bumpAt : lastInboundRxTime;
  }

  Future<void> _waitForRadioQuiet({required DateTime lastInboundRxTime}) async {
    // Wait for backoff after inbound traffic / RF airtime (avoid collision with
    // mesh propagation). Elapsed time uses the dot's airtime bump when newer.
    final backoffTargetMs = _contactMessageBackoffTargetMs();
    final anchor = _postTxBackoffAnchor(lastInboundRxTime);
    final msSinceAnchor = DateTime.now().difference(anchor).inMilliseconds;
    if (msSinceAnchor < backoffTargetMs) {
      final waitMs = backoffTargetMs - msSinceAnchor;
      debugPrint(
        'Post-inbound backoff: waiting ${waitMs}ms '
        '(target=${backoffTargetMs}ms, anchorAge=${msSinceAnchor}ms)',
      );
      await Future<void>.delayed(Duration(milliseconds: waitMs));
    }

    // Then wait for radio silence (no RF activity for 3s)
    final msSinceRx = DateTime.now()
        .difference(_lastRadioRxTime)
        .inMilliseconds;
    if (msSinceRx >= _radioQuietMs) return;

    final deadline = DateTime.now().add(
      const Duration(milliseconds: _radioQuietMaxWaitMs),
    );
    while (DateTime.now().isBefore(deadline)) {
      final quiet = DateTime.now().difference(_lastRadioRxTime).inMilliseconds;
      if (quiet >= _radioQuietMs) {
        debugPrint('Radio quiet for ${quiet}ms, proceeding with send');
        return;
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    debugPrint(
      'Radio quiet wait exceeded ${_radioQuietMaxWaitMs}ms, sending anyway',
    );
  }

  Future<void> _sendMessageDirect(
    Contact contact,
    String text,
    int attempt,
    int timestampSeconds,
  ) async {
    if (!isConnected) throw StateError('Not connected');
    if (text.isEmpty) throw ArgumentError('Empty message text');
    try {
      await _waitForRadioQuiet(lastInboundRxTime: _lastContactMsgRxTime);
      final outboundText = prepareContactOutboundText(contact, text);
      // Wait for SENT so an ERR (unknown contact, packet pool full, text too
      // long for this attempt) fails the message instead of timing out.
      await sendFrame(
        buildSendTextMsgFrame(
          contact.publicKey,
          outboundText,
          attempt: attempt,
          timestampSeconds: timestampSeconds,
        ),
        waitForGenericAck: true,
      );
    } on TimeoutException catch (e) {
      appLogger.warn('No SENT reply for message: $e', tag: 'Connector');
    } catch (e) {
      appLogger.error('Failed to send message: $e', tag: 'Connector');
      rethrow;
    }
  }

  void _addRetryServiceMessage(String contactKeyHex, Message message) {
    final fragment = _startingDmFragment;
    if (fragment == null) {
      _addMessage(contactKeyHex, message);
      return;
    }
    _startingDmFragment = null;
    _dmFragments[message.messageId] = fragment;
    if (_dmFragments.length > _maxDmFragments) {
      _dmFragments.remove(_dmFragments.keys.first);
    }
    // The first fragment's message doubles as the bubble of the whole text.
    if (fragment.bubbleId == null) {
      _addMessage(contactKeyHex, message.copyWith(text: fragment.bubbleText));
    }
  }

  /// Shows a fragment's progress on the one bubble, and sends the second
  /// packet once the first has arrived.
  void _updateDmFragment(Message packet, _DmFragment fragment) {
    final contactKeyHex = packet.senderKeyHex;
    final bubbleId = fragment.bubbleId ?? packet.messageId;
    final messages = _conversations[contactKeyHex];
    final index = messages?.indexWhere((m) => m.messageId == bubbleId) ?? -1;
    if (index == -1) return;
    final next = fragment.next;
    final delivered = packet.status == MessageStatus.delivered;
    messages![index] = messages[index].copyWith(
      status: delivered && next != null ? MessageStatus.sent : packet.status,
      retryCount: packet.retryCount,
      estimatedTimeoutMs: packet.estimatedTimeoutMs,
      sentAt: packet.sentAt,
      deliveredAt: packet.deliveredAt,
      tripTimeMs: packet.tripTimeMs,
      pathLength: packet.pathLength,
      pathBytes: packet.pathBytes,
    );
    _messageStore.saveMessages(contactKeyHex, messages);
    notifyListeners();
    if (!delivered) return;

    _dmFragments.remove(packet.messageId);
    final contact = getContactByPubKeyHex(contactKeyHex);
    if (next == null || contact == null) return;
    _startingDmFragment = (
      bubbleId: bubbleId,
      bubbleText: fragment.bubbleText,
      packet: next,
      next: null,
    );
    unawaited(
      _retryService!.sendMessageWithRetry(contact: contact, text: next),
    );
  }

  void _updateMessage(Message message) {
    final fragment = _dmFragments[message.messageId];
    if (fragment != null) {
      _updateDmFragment(message, fragment);
      return;
    }
    final contactKey = pubKeyToHex(message.senderKey);
    final messages = _conversations[contactKey];
    if (messages != null) {
      final index = messages.indexWhere(
        (m) => m.messageId == message.messageId,
      );
      if (index != -1) {
        messages[index] = message;
        _messageStore.saveMessages(contactKey, messages);
        notifyListeners();
      }
    }

    // If this is a reaction message, update the target message's reaction status
    final reactionInfo = ReactionHelper.parseReaction(message.text);
    if (reactionInfo != null &&
        (message.status == MessageStatus.delivered ||
            message.status == MessageStatus.failed)) {
      final contactKey2 = pubKeyToHex(message.senderKey);
      _setReactionStatus(contactKey2, reactionInfo, message.status);
      _messageStore.saveMessages(
        contactKey2,
        _conversations[contactKey2] ?? [],
      );
      notifyListeners();
    }
  }

  Future<TranslationResult?> translateContactMessage(
    String contactKeyHex,
    Message message, {
    bool manualTranslation = false,
  }) async {
    try {
      if (message.translatedText?.trim().isNotEmpty == true ||
          (!manualTranslation &&
              message.translationStatus != MessageTranslationStatus.none)) {
        return null;
      }
      final service = _translationService;
      if (service == null ||
          !(manualTranslation
              ? service.canTranslateIncoming(
                  text: message.bodyText,
                  isCli: message.isCli,
                  isOutgoing: message.isOutgoing,
                )
              : service.shouldAutoTranslateIncoming(
                  text: message.bodyText,
                  isCli: message.isCli,
                  isOutgoing: message.isOutgoing,
                ))) {
        return null;
      }
      final targetLanguageCode = service.resolvedIncomingLanguageCode(
        _appSettingsService?.settings.languageOverride,
      );
      final result = await service.translateIncomingText(
        text: message.bodyText,
        targetLanguageCode: targetLanguageCode,
      );
      if (result == null) {
        return null;
      }
      final translated = result.status == MessageTranslationStatus.completed
          ? result.translatedText
          : null;
      _updateStoredContactMessage(
        contactKeyHex,
        message.messageId,
        (current) => current.copyWith(
          translatedText: translated,
          translatedLanguageCode: result.detectedLanguageCode,
          translationStatus: result.status,
          translationModelId: result.modelId,
        ),
      );
      return result;
    } catch (error) {
      appLogger.warn('Translation failed for contact message: $error');
      return null;
    }
  }

  Future<TranslationResult?> translateChannelMessage(
    int channelIndex,
    ChannelMessage message, {
    bool manualTranslation = false,
  }) async {
    try {
      if (message.translatedText?.trim().isNotEmpty == true ||
          (!manualTranslation &&
              message.translationStatus != MessageTranslationStatus.none)) {
        return null;
      }
      final service = _translationService;
      if (service == null ||
          !(manualTranslation
              ? service.canTranslateIncoming(
                  text: message.text,
                  isCli: false,
                  isOutgoing: message.isOutgoing,
                )
              : service.shouldAutoTranslateIncoming(
                  text: message.text,
                  isCli: false,
                  isOutgoing: message.isOutgoing,
                ))) {
        return null;
      }
      final targetLanguageCode = service.resolvedIncomingLanguageCode(
        _appSettingsService?.settings.languageOverride,
      );
      final result = await service.translateIncomingText(
        text: message.text,
        targetLanguageCode: targetLanguageCode,
      );
      if (result == null) {
        return null;
      }
      var translated = result.status == MessageTranslationStatus.completed
          ? result.translatedText
          : null;
      // Strip replyInfo prefix from translated text to match stored message.text
      if (translated != null) {
        final regex = RegExp(r'^@\[[^\]]+\]\s+', dotAll: true);
        translated = translated.replaceFirst(regex, '');
      }
      _updateStoredChannelMessage(
        channelIndex,
        message.messageId,
        (current) => current.copyWith(
          translatedText: translated,
          translatedLanguageCode: result.detectedLanguageCode,
          translationStatus: result.status,
          translationModelId: result.modelId,
        ),
      );
      return result;
    } catch (error) {
      appLogger.warn('Translation failed for channel message: $error');
      return null;
    }
  }

  void _updateStoredContactMessage(
    String contactKeyHex,
    String messageId,
    Message Function(Message current) update,
  ) {
    final messages = _conversations[contactKeyHex];
    if (messages == null) {
      return;
    }
    final index = messages.indexWhere((entry) => entry.messageId == messageId);
    if (index < 0) {
      return;
    }
    messages[index] = update(messages[index]);
    _messageStore.saveMessages(contactKeyHex, messages);
    notifyListeners();
  }

  void _updateStoredChannelMessage(
    int channelIndex,
    String messageId,
    ChannelMessage Function(ChannelMessage current) update,
  ) {
    final slot = _canonicalSlot(channelIndex);
    final messages = _channelMessages[slot];
    if (messages == null) {
      return;
    }
    final index = messages.indexWhere((entry) => entry.messageId == messageId);
    if (index < 0) {
      return;
    }
    messages[index] = update(messages[index]);
    _saveChannelMessages(slot, messages);
    notifyListeners();
  }

  static String _describeRoute(PathSelection selection) {
    if (selection.useFlood) return 'flood';
    if (selection.hopCount == 0) return 'direct';
    final hex = selection.pathBytes
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
    return '${selection.hopCount} hops [$hex]';
  }

  void _recordPathResult(
    String contactPubKeyHex,
    PathSelection selection,
    bool success,
    int? tripTimeMs,
  ) {
    if (_pathHistoryService == null) return;
    _appDebugLogService?.info(
      'Route result for ${getContactByPubKeyHex(contactPubKeyHex)?.name ?? contactPubKeyHex.substring(0, 8)}: '
      '${_describeRoute(selection)} ${success ? 'delivered' : 'failed'}'
      '${tripTimeMs != null ? ' in ${tripTimeMs}ms' : ''}',
      tag: 'Routing',
    );
    final settings = _appSettingsService?.settings;
    _pathHistoryService!.recordPathResult(
      contactPubKeyHex,
      selection,
      success: success,
      tripTimeMs: tripTimeMs,
      successIncrement: settings?.routeWeightSuccessIncrement ?? 0.2,
      failureDecrement: settings?.routeWeightFailureDecrement ?? 0.2,
      maxWeight: settings?.maxRouteWeight ?? 5.0,
    );

    // Flood path attribution: when a flood delivery succeeds, credit the
    // contact's current device path so the route the ACK traveled back
    // through gets a weight boost in the path history.
    if (selection.useFlood && success) {
      final contact = _contacts.cast<Contact?>().firstWhere(
        (c) => c?.publicKeyHex == contactPubKeyHex,
        orElse: () => null,
      );
      // pathLength 0 with no bytes is the direct path: credit it too.
      if (contact != null &&
          contact.pathLength >= 0 &&
          (contact.path.isNotEmpty || contact.pathLength == 0)) {
        _pathHistoryService!.recordFloodPathAttribution(
          contactPubKeyHex: contactPubKeyHex,
          pathBytes: contact.path,
          hopCount: contact.pathLength,
          tripTimeMs: tripTimeMs,
          successIncrement: settings?.routeWeightSuccessIncrement ?? 0.2,
          maxWeight: settings?.maxRouteWeight ?? 5.0,
        );
      }

      // Request a fresh contact from the device so the next flood
      // attribution uses the most up-to-date path.
      if (contact != null) {
        unawaited(getContactByKey(contact.publicKey));
      }
    }
  }

  PathSelection? _selectAutoPathForAttempt(
    String contactPubKeyHex, {
    required int attemptIndex,
    required int directRetries,
    List<PathSelection> recentSelections = const [],
  }) {
    // Flood attempts do not need a saved route. History loads asynchronously
    // and is empty on the first read after startup, so checking it first
    // would keep the contact's direct path and spend a flood-only budget
    // without flooding.
    if (directRetries <= 0 || attemptIndex >= directRetries) {
      return _recordAutoPath(
        contactPubKeyHex,
        const PathSelection(pathBytes: [], hopCount: -1, useFlood: true),
        attemptIndex: attemptIndex,
      );
    }

    final hasKnownPaths =
        _pathHistoryService?.getRecentPaths(contactPubKeyHex).isNotEmpty ??
        false;
    if (!hasKnownPaths) {
      return null;
    }

    final contact = getContactByPubKeyHex(contactPubKeyHex);
    final routeContext = routeContextFor(contact);
    final selection = _pathHistoryService?.selectPathForAttempt(
      contactPubKeyHex,
      attemptIndex: attemptIndex,
      directRetries: directRetries,
      recentSelections: recentSelections,
      context: routeContext,
    );
    if (selection == null) return null;
    return _recordAutoPath(
      contactPubKeyHex,
      selection,
      attemptIndex: attemptIndex,
      routeContext: routeContext,
    );
  }

  PathSelection _recordAutoPath(
    String contactPubKeyHex,
    PathSelection selection, {
    required int attemptIndex,
    RouteContext? routeContext,
  }) {
    _pathHistoryService?.recordPathAttempt(contactPubKeyHex, selection);
    final contact = getContactByPubKeyHex(contactPubKeyHex);
    final context = routeContext ?? routeContextFor(contact);
    // Logged so route choices and their outcomes can be compared from the
    // app debug log on a live mesh.
    _appDebugLogService?.info(
      'Route pick for ${contact?.name ?? contactPubKeyHex.substring(0, 8)}: '
      'attempt ${attemptIndex + 1} '
      '→ ${_describeRoute(selection)} '
      '(heard nearby: ${context.hasNeighbourInfo}, '
      'contact heard direct: ${context.contactHeardDirectly})',
      tag: 'Routing',
    );
    return selection;
  }

  Future<void> startScan({
    Duration timeout = const Duration(seconds: 10),
  }) async {
    if (_state == MeshCoreConnectionState.scanning) return;

    // A BLE scan must never disturb an active (or in-progress) non-BLE
    // connection. The connection state enum is shared across transports, so
    // entering the `scanning` state while connected over TCP/USB would clobber
    // the live `connected` state and later reset it to `disconnected`.
    if (_state != MeshCoreConnectionState.disconnected ||
        _tcpConnector.isConnected ||
        _usbManager.isConnected) {
      _appDebugLogService?.warn(
        'startScan ignored: not idle (state=$_state, '
        'tcp=${_tcpConnector.isConnected}, usb=${_usbManager.isConnected})',
        tag: 'BLE Scan',
      );
      return;
    }

    _scanResults.clear();
    _linuxSystemScanResults.clear();
    _lastScanError = null;
    _setState(MeshCoreConnectionState.scanning);

    // Ensure any previous scan is fully stopped. Guard with isScanningNow to
    // avoid triggering stale native callbacks when no scan is active.
    if (FlutterBluePlus.isScanningNow) {
      try {
        await FlutterBluePlus.stopScan();
      } catch (e) {
        _appDebugLogService?.warn(
          'stopScan error in startScan (ignored): $e',
          tag: 'BLE Scan',
        );
      }
    }
    await _scanSubscription?.cancel();

    // Web: the browser's chooser returns the one radio the user picked, so
    // there is nothing left to scan for once it closes.
    if (PlatformInfo.isWeb) {
      // Handled from the start: an error can arrive before the await below.
      final chooser = Completer<void>()..future.ignore();
      // onScanResults leaves out the previous scan's results.
      _scanSubscription = FlutterBluePlus.onScanResults.listen(
        (results) {
          if (results.isEmpty) return;
          _scanResults
            ..clear()
            ..addAll(results);
          if (!chooser.isCompleted) chooser.complete();
        },
        onError: (Object error) {
          if (!chooser.isCompleted) chooser.completeError(error);
        },
      );
      try {
        await FlutterBluePlus.startScan(
          withServices: [Guid(MeshCoreUuids.service)],
          webOptionalServices: [Guid(MeshCoreUuids.service)],
        );
        await chooser.future;
      } catch (error) {
        // Closing the chooser without a pick is not an error.
        if (!error.toString().contains('User cancelled')) {
          _appDebugLogService?.warn('Chooser failure: $error', tag: 'BLE Scan');
          rethrow;
        }
      } finally {
        await stopScan();
      }
      return;
    }

    // On iOS/macOS, wait for Bluetooth to be powered on before scanning
    if (defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS) {
      // Wait for adapter state to be powered on
      final adapterState = await FlutterBluePlus.adapterState.first;
      if (adapterState != BluetoothAdapterState.on) {
        // Wait for the adapter to turn on, with timeout
        await FlutterBluePlus.adapterState
            .firstWhere((state) => state == BluetoothAdapterState.on)
            .timeout(
              const Duration(seconds: 5),
              onTimeout: () {
                _setState(MeshCoreConnectionState.disconnected);
                throw Exception('Bluetooth adapter not available');
              },
            );
      }

      // Add a small delay to allow BLE stack to fully initialize
      await Future.delayed(const Duration(milliseconds: 300));
    }

    if (PlatformInfo.isLinux) {
      await _loadLinuxSystemDevicesForScan();
    }

    _scanSubscription = FlutterBluePlus.scanResults.listen(
      (results) {
        _scanResults
          ..clear()
          ..addAll(results);
        _mergeLinuxSystemScanResults();
        notifyListeners();
      },
      onError: (Object error) {
        _lastScanError = error;
        _appDebugLogService?.warn('Scan failure: $error', tag: 'BLE Scan');
      },
    );

    try {
      // Filter by the Nordic UART Service UUID rather than by advertised
      // name. All MeshCore-compatible firmware (ESP32 + nRF52) advertises this
      // service UUID, so this matches every device regardless of the name it
      // chooses to advertise (e.g. community forks like the M5 Cardputer that
      // do not use a "MeshCore-" name prefix). This mirrors how the official
      // app discovers devices. Note: on Android `withKeywords` cannot be
      // combined with any other filter, which is why name keywords are not
      // used here.
      await FlutterBluePlus.startScan(
        withServices: [Guid(MeshCoreUuids.service)],
        webOptionalServices: [Guid(MeshCoreUuids.service)],
        timeout: timeout,
        androidScanMode: AndroidScanMode.lowLatency,
      );
    } catch (error) {
      _appDebugLogService?.warn('Scan/picker failure: $error', tag: 'BLE Scan');
      await stopScan();
      rethrow;
    }

    // Reset our shared state when the native scan ends — whether it was stopped
    // by the user (stopScan), by the platform timeout, or by Bluetooth turning
    // off. This replaces a blocking `Future.delayed(timeout)` tail that kept
    // startScan() pending for the whole timeout and made Stop appear ineffective.
    // `isScanning` is a re-emit stream that replays its latest value on listen,
    // so skip(1) to ignore that and only react to a genuine transition to false.
    await _isScanningSubscription?.cancel();
    _isScanningSubscription = FlutterBluePlus.isScanning.skip(1).listen((
      scanning,
    ) {
      if (!scanning && _state == MeshCoreConnectionState.scanning) {
        unawaited(stopScan());
      }
    });
  }

  Future<void> _loadLinuxSystemDevicesForScan() async {
    try {
      final systemDevices = await FlutterBluePlus.systemDevices([
        Guid(MeshCoreUuids.service),
      ]);
      // systemDevices is already filtered by the NUS service UUID above, so no
      // additional name-prefix filtering is applied here. This keeps Linux
      // discovery name-agnostic and consistent with the main scan path.
      _linuxSystemScanResults
        ..clear()
        ..addAll(
          systemDevices.map(
            (device) => ScanResult(
              device: device,
              advertisementData: AdvertisementData(
                advName: device.platformName,
                txPowerLevel: null,
                appearance: null,
                connectable: true,
                manufacturerData: const <int, List<int>>{},
                serviceData: const <Guid, List<int>>{},
                serviceUuids: <Guid>[Guid(MeshCoreUuids.service)],
              ),
              rssi: 0,
              timeStamp: DateTime.now(),
            ),
          ),
        );
      _mergeLinuxSystemScanResults();
      notifyListeners();
    } catch (error) {
      _appDebugLogService?.warn(
        'Failed loading Linux paired/system BLE devices: $error',
        tag: 'BLE Scan',
      );
    }
  }

  void _mergeLinuxSystemScanResults() {
    if (!PlatformInfo.isLinux || _linuxSystemScanResults.isEmpty) {
      return;
    }
    final existingIds = _scanResults
        .map((result) => result.device.remoteId.str)
        .toSet();
    for (final result in _linuxSystemScanResults) {
      if (existingIds.contains(result.device.remoteId.str)) {
        continue;
      }
      _scanResults.add(result);
    }
  }

  Future<void> stopScan() async {
    // Only call FlutterBluePlus.stopScan() when a scan is actually running.
    // Calling it when idle triggers a native BLE completion callback even
    // though no scan was started. After a hot restart Dart has already freed
    // those callback handles, so the callback crashes with
    // "Callback invoked after it has been deleted".
    if (FlutterBluePlus.isScanningNow) {
      try {
        await FlutterBluePlus.stopScan();
      } catch (e) {
        _appDebugLogService?.warn(
          'stopScan error (ignored): $e',
          tag: 'BLE Scan',
        );
      }
    }
    await _scanSubscription?.cancel();
    _scanSubscription = null;
    await _isScanningSubscription?.cancel();
    _isScanningSubscription = null;

    if (_state == MeshCoreConnectionState.scanning) {
      // Restore to `connected` if a non-BLE transport is still live, so a stray
      // scan can never tear down the reported connection state. Normally there
      // is no live transport here and we fall through to `disconnected`.
      final restored = (_tcpConnector.isConnected || _usbManager.isConnected)
          ? MeshCoreConnectionState.connected
          : MeshCoreConnectionState.disconnected;
      _setState(restored);
    }
  }

  Future<List<String>> listUsbPorts() => _usbManager.listPorts();

  void setUsbRequestPortLabel(String label) {
    _usbManager.setRequestPortLabel(label);
  }

  void setUsbFallbackDeviceName(String label) {
    _usbManager.setFallbackDeviceName(label);
  }

  Future<void> connectUsb({
    required String portName,
    int baudRate = 115200,
  }) async {
    if (_state == MeshCoreConnectionState.connecting ||
        _state == MeshCoreConnectionState.connected) {
      _appDebugLogService?.warn(
        'connectUsb ignored: already $_state',
        tag: 'USB',
      );
      return;
    }

    _appDebugLogService?.info(
      'connectUsb: port=$portName baud=$baudRate',
      tag: 'USB',
    );

    await _awaitActiveDisconnect();
    // The await is a suspension point: another connect may have claimed the
    // connector while this one was waiting for the teardown.
    if (_state == MeshCoreConnectionState.connecting ||
        _state == MeshCoreConnectionState.connected) {
      _appDebugLogService?.warn(
        'connectUsb ignored: already $_state after disconnect wait',
        tag: 'USB',
      );
      return;
    }

    await stopScan();
    _cancelReconnectTimer();
    _clearTcpReconnectTarget();
    _manualDisconnect = false;
    _resetConnectionHandshakeState();
    _activeTransport = MeshCoreTransportType.usb;
    _setState(MeshCoreConnectionState.connecting);

    try {
      await _usbFrameSubscription?.cancel();
      _usbFrameSubscription = null;
      _appDebugLogService?.info('connectUsb: opening serial port…', tag: 'USB');
      await _usbManager.connect(portName: portName, baudRate: baudRate);
      _appDebugLogService?.info(
        'connectUsb: serial port opened, label=${_usbManager.activePortDisplayLabel}',
        tag: 'USB',
      );
      notifyListeners();
      if (PlatformInfo.isWeb) {
        await stopScan();
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));

      // The read pump can fail the instant the port opens (e.g. a device that
      // re-enumerates on open). That error is emitted on a broadcast stream
      // before the listener below attaches, so it would otherwise be lost and
      // the connect would stall until the SELF_INFO timeout. Check transport
      // liveness directly and abort fast with the real cause.
      if (!_usbManager.isConnected) {
        final cause = _usbManager.lastError;
        throw StateError(
          'USB device disconnected during connect'
          '${cause == null ? '' : ': $cause'}',
        );
      }

      _usbFrameSubscription = _usbManager.frameStream.listen(
        _handleFrame,
        onError: (error, stackTrace) {
          _appDebugLogService?.error('USB transport error: $error', tag: 'USB');
          unawaited(disconnect(manual: false));
        },
        onDone: () {
          _appDebugLogService?.warn('USB frame stream ended', tag: 'USB');
          unawaited(disconnect(manual: false));
        },
      );

      _setState(MeshCoreConnectionState.connected);
      unawaited(_backgroundService?.start());
      _pendingInitialChannelSync = true;
      _pendingInitialQueuedMessageSync = true;
      _pendingInitialContactsSync = true;
      _appDebugLogService?.info(
        'connectUsb: requesting device info…',
        tag: 'USB',
      );
      await _requestDeviceInfo();
      _startBatteryPolling();
      _startRadioStatsPolling();
      var gotSelfInfo = await _waitForSelfInfo(
        timeout: const Duration(seconds: 3),
      );
      if (!gotSelfInfo) {
        _appDebugLogService?.warn(
          'connectUsb: SELF_INFO timeout, retrying…',
          tag: 'USB',
        );
        await refreshDeviceInfo();
        gotSelfInfo = await _waitForSelfInfo(
          timeout: const Duration(seconds: 3),
        );
      }
      if (!gotSelfInfo) {
        throw StateError('Timed out waiting for SELF_INFO during connect');
      }

      _appDebugLogService?.info('connectUsb: syncing time…', tag: 'USB');
      await syncTime();
      _appDebugLogService?.info('connectUsb: complete', tag: 'USB');
    } catch (error) {
      _appDebugLogService?.error('USB connection error: $error', tag: 'USB');
      await disconnect(manual: false);
      rethrow;
    }
  }

  Future<void> connectTcp({required String host, required int port}) async {
    if (_state == MeshCoreConnectionState.connecting ||
        _state == MeshCoreConnectionState.connected) {
      _appDebugLogService?.warn(
        'connectTcp ignored: already $_state',
        tag: 'TCP',
      );
      return;
    }

    _appDebugLogService?.info('connectTcp: endpoint=$host:$port', tag: 'TCP');

    await _awaitActiveDisconnect();
    // The await is a suspension point: another connect may have claimed the
    // connector while this one was waiting for the teardown.
    if (_state == MeshCoreConnectionState.connecting ||
        _state == MeshCoreConnectionState.connected) {
      _appDebugLogService?.warn(
        'connectTcp ignored: already $_state after disconnect wait',
        tag: 'TCP',
      );
      return;
    }

    await stopScan();
    _cancelReconnectTimer();
    if (!_tcpAutoReconnectAttempt) {
      // A user-started connect replaces any earlier endpoint; it becomes the
      // reconnect target only once its handshake completes.
      _clearTcpReconnectTarget();
      _reconnectAttempts = 0;
    }
    _manualDisconnect = false;
    _resetConnectionHandshakeState();
    _activeTransport = MeshCoreTransportType.tcp;
    final tcpGeneration = ++_tcpConnectGeneration;
    _setState(MeshCoreConnectionState.connecting);

    try {
      Future<void> handleTcpConnectAbort({required String message}) async {
        _appDebugLogService?.warn(message, tag: 'TCP');
        final shouldResetState = shouldResetStateAfterTcpConnectAbort(
          state: _state,
          activeTransport: _activeTransport,
        );
        if (shouldResetState) {
          await disconnect(manual: false);
          return;
        }
        if (_tcpConnector.isConnected) {
          await _tcpConnector.disconnect();
        }
      }

      await _tcpConnector.cancelFrameSubscription();
      await _tcpConnector.connect(host: host, port: port);
      final isTcpConnectCancelled =
          _activeTransport != MeshCoreTransportType.tcp ||
          _state != MeshCoreConnectionState.connecting ||
          !_tcpConnector.isConnected;
      if (isTcpConnectCancelled) {
        await handleTcpConnectAbort(
          message:
              'connectTcp aborted before handshake: state=$_state transport=$_activeTransport connected=${_tcpConnector.isConnected}',
        );
        return;
      }
      notifyListeners();

      await Future<void>.delayed(const Duration(milliseconds: 200));
      final isTcpConnectCancelledAfterDelay =
          _activeTransport != MeshCoreTransportType.tcp ||
          _state != MeshCoreConnectionState.connecting ||
          !_tcpConnector.isConnected;
      if (isTcpConnectCancelledAfterDelay) {
        await handleTcpConnectAbort(
          message:
              'connectTcp aborted after connect delay: state=$_state transport=$_activeTransport connected=${_tcpConnector.isConnected}',
        );
        return;
      }
      _tcpConnector.listenFrames(
        onFrame: _handleFrame,
        onError: (error, stackTrace) {
          _appDebugLogService?.error('TCP transport error: $error', tag: 'TCP');
          unawaited(disconnect(manual: false));
        },
        onDone: () {
          _appDebugLogService?.warn('TCP frame stream ended', tag: 'TCP');
          unawaited(disconnect(manual: false));
        },
      );

      _setState(MeshCoreConnectionState.connected);
      unawaited(_backgroundService?.start());
      _pendingInitialChannelSync = true;
      _pendingInitialQueuedMessageSync = true;
      _pendingInitialContactsSync = true;
      await _requestDeviceInfo();
      _startBatteryPolling();
      _startRadioStatsPolling();

      var gotSelfInfo = await _waitForSelfInfo(
        timeout: const Duration(seconds: 3),
      );
      if (!gotSelfInfo) {
        await refreshDeviceInfo();
        gotSelfInfo = await _waitForSelfInfo(
          timeout: const Duration(seconds: 3),
        );
      }
      if (!gotSelfInfo) {
        throw StateError('Timed out waiting for SELF_INFO during TCP connect');
      }
      if (tcpGeneration != _tcpConnectGeneration) {
        _appDebugLogService?.info(
          'connectTcp superseded after SELF_INFO; leaving the connector to '
          'the newer attempt',
          tag: 'TCP',
        );
        return;
      }
      _tcpReconnectHost = host;
      _tcpReconnectPort = port;
      _reconnectAttempts = 0;
      _rememberLastRadio(tcpHost: host, tcpPort: port);

      await syncTime();
    } catch (error) {
      _appDebugLogService?.error('TCP connection error: $error', tag: 'TCP');
      final tcpConnectCancelledBeforeHandshake =
          shouldIgnoreLateTcpConnectError(
            manualDisconnect: _manualDisconnect,
            state: _state,
            activeTransport: _activeTransport,
            tcpManagerConnected: _tcpConnector.isConnected,
          );
      if (tcpConnectCancelledBeforeHandshake) {
        _appDebugLogService?.info(
          'Ignoring late TCP connect error after cancellation/switch: state=$_state transport=$_activeTransport',
          tag: 'TCP',
        );
        return;
      }
      await disconnect(manual: false);
      rethrow;
    }
  }

  Future<void> connectReview() async {
    if (_state == MeshCoreConnectionState.connecting ||
        _state == MeshCoreConnectionState.connected) {
      _appDebugLogService?.warn(
        'connectReview ignored: already $_state',
        tag: 'Review',
      );
      return;
    }

    _appDebugLogService?.info('connectReview: starting', tag: 'Review');

    await _awaitActiveDisconnect();
    // The await is a suspension point: another connect may have claimed the
    // connector while this one was waiting for the teardown.
    if (_state == MeshCoreConnectionState.connecting ||
        _state == MeshCoreConnectionState.connected) {
      _appDebugLogService?.warn(
        'connectReview ignored: already $_state after disconnect wait',
        tag: 'Review',
      );
      return;
    }

    await stopScan();
    _cancelReconnectTimer();
    _clearTcpReconnectTarget();
    _manualDisconnect = false;
    _resetConnectionHandshakeState();
    _activeTransport = MeshCoreTransportType.review;
    _setState(MeshCoreConnectionState.connecting);

    // A disconnect (or a newer connect) bumps the generation, so this attempt
    // can tell after every await whether it still owns the connector.
    final generation = ++_reviewConnectGeneration;
    bool isCancelled() =>
        generation != _reviewConnectGeneration ||
        _activeTransport != MeshCoreTransportType.review ||
        _state == MeshCoreConnectionState.disconnecting ||
        _state == MeshCoreConnectionState.disconnected;

    try {
      // Every review session starts from a clean slate.
      await beginReviewModeSession(_appSettingsService);
      if (isCancelled()) return;
      await _reviewFrameSubscription?.cancel();
      _reviewFrameSubscription = null;
      _reviewRadio?.dispose();
      final radio = reviewRadioFactoryForTest?.call() ?? ReviewRadio();
      _reviewRadio = radio;
      _reviewFrameSubscription = radio.frames.listen(
        _handleFrame,
        onError: (error, stackTrace) {
          _appDebugLogService?.error(
            'Review radio error: $error',
            tag: 'Review',
          );
          unawaited(disconnect(manual: false));
        },
      );

      _setState(MeshCoreConnectionState.connected);
      unawaited(_backgroundService?.start());
      _pendingInitialChannelSync = true;
      _pendingInitialQueuedMessageSync = true;
      _pendingInitialContactsSync = true;
      await _requestDeviceInfo();
      _startBatteryPolling();
      _startRadioStatsPolling();

      var gotSelfInfo = await _waitForSelfInfo(
        timeout: const Duration(seconds: 3),
      );
      if (isCancelled()) return;
      if (!gotSelfInfo) {
        await refreshDeviceInfo();
        gotSelfInfo = await _waitForSelfInfo(
          timeout: const Duration(seconds: 3),
        );
      }
      if (isCancelled()) return;
      if (!gotSelfInfo) {
        throw StateError(
          'Timed out waiting for SELF_INFO during review connect',
        );
      }

      await syncTime();
      if (!isCancelled() && isConnected) {
        radio.start();
      }
    } catch (error) {
      if (isCancelled()) {
        _appDebugLogService?.info(
          'Ignoring review connect error after cancellation: $error',
          tag: 'Review',
        );
        return;
      }
      _appDebugLogService?.error(
        'Review connection error: $error',
        tag: 'Review',
      );
      await disconnect(manual: false);
      rethrow;
    }
  }

  @visibleForTesting
  ReviewRadio Function()? reviewRadioFactoryForTest;

  void sendReviewTestMessage() {
    if (!isReviewMode) return;
    _reviewRadio?.sendTestMessage();
  }

  @visibleForTesting
  void handleFrameForTest(List<int> data) => _handleFrame(data);

  @visibleForTesting
  static bool shouldIgnoreLateTcpConnectError({
    required bool manualDisconnect,
    required MeshCoreConnectionState state,
    required MeshCoreTransportType activeTransport,
    required bool tcpManagerConnected,
  }) {
    return manualDisconnect &&
        (state == MeshCoreConnectionState.disconnected ||
            state == MeshCoreConnectionState.disconnecting) &&
        (activeTransport != MeshCoreTransportType.tcp || !tcpManagerConnected);
  }

  @visibleForTesting
  static bool shouldResetStateAfterTcpConnectAbort({
    required MeshCoreConnectionState state,
    required MeshCoreTransportType activeTransport,
  }) {
    return state == MeshCoreConnectionState.connecting &&
        activeTransport == MeshCoreTransportType.tcp;
  }

  /// Fast (non-timeout) connect failures are usually a stale link left over
  /// from a previous session and recover on an immediate retry. Timeouts mean
  /// the device is likely off or out of range, so retrying would only delay
  /// genuine failure feedback.
  @visibleForTesting
  static bool shouldRetryBleConnectAfterError(String errorText) {
    final lowerErrorText = errorText.toLowerCase();
    return !lowerErrorText.contains('timed out') &&
        !lowerErrorText.contains('timeout');
  }

  Future<void> connect(
    BluetoothDevice device, {
    String? displayName,
    Future<String?> Function()? linuxPairingPinProvider,
  }) async {
    if (_state == MeshCoreConnectionState.connecting ||
        _state == MeshCoreConnectionState.connected) {
      return;
    }
    final autoReconnectAttempt = _bleAutoReconnectAttempt;

    await _awaitActiveDisconnect();
    // The await is a suspension point: another connect may have claimed the
    // connector while this one was waiting for the teardown.
    if (_state == MeshCoreConnectionState.connecting ||
        _state == MeshCoreConnectionState.connected) {
      return;
    }

    _activeTransport = MeshCoreTransportType.bluetooth;

    await stopScan();
    _setState(MeshCoreConnectionState.connecting);
    final connectGeneration = ++_bleConnectGeneration;
    _device = device;
    _deviceId = device.remoteId.toString();
    final savedName = savedRadioName(device, _lastRadio);
    if (savedName != null) {
      _deviceDisplayName = savedName;
    } else if (displayName != null && displayName.trim().isNotEmpty) {
      _deviceDisplayName = displayName.trim();
    } else if (device.platformName.isNotEmpty) {
      _deviceDisplayName = device.platformName;
    }
    _lastDevice = device;
    _lastDeviceId = _deviceId;
    _lastDeviceDisplayName = _deviceDisplayName;
    _manualDisconnect = false;
    _cancelReconnectTimer();
    _clearTcpReconnectTarget();
    _bleInitialSyncStarted = false;
    if (PlatformInfo.isWeb) {
      _resetConnectionHandshakeState();
    }
    unawaited(_backgroundService?.start());
    notifyListeners();

    try {
      final connectLabel = _deviceDisplayName ?? _deviceId;
      _appDebugLogService?.info(
        'Starting connect to $connectLabel',
        tag: 'BLE Connect',
      );
      await _connectionSubscription?.cancel();
      _connectionSubscription = null;
      await _notifySubscription?.cancel();
      _notifySubscription = null;
      _connectionSubscription = device.connectionState.listen((state) {
        if (state == BluetoothConnectionState.disconnected && isConnected) {
          _handleDisconnection();
        }
      });

      if (PlatformInfo.isLinux) {
        final remoteId = device.remoteId.str;
        _appDebugLogService?.info(
          'Linux pre-connect BlueZ disconnect for $remoteId',
          tag: 'BLE Connect',
        );
        await _linuxBlePairingService.disconnectDevice(
          remoteId,
          onLog: (message) {
            _appDebugLogService?.info(message, tag: 'BLE Pair');
          },
        );
      }

      final connectTimeout = PlatformInfo.isLinux
          ? const Duration(seconds: 6)
          : const Duration(seconds: 15);
      _appDebugLogService?.info(
        'device.connect timeout set to ${connectTimeout.inSeconds}s',
        tag: 'BLE Connect',
      );
      if (PlatformInfo.isLinux) {
        Future<void> attemptConnect() {
          return device
              .connect(
                timeout: connectTimeout,
                mtu: null,
                license: License.nonprofit,
              )
              .timeout(
                connectTimeout + const Duration(seconds: 2),
                onTimeout: () {
                  throw TimeoutException(
                    'Linux connect hard-timeout after ${connectTimeout.inSeconds + 2}s',
                  );
                },
              );
        }

        try {
          await attemptConnect();
        } catch (error) {
          _appDebugLogService?.error(
            'device.connect() failure: $error',
            tag: 'BLE Connect',
          );
          final remoteId = device.remoteId.str;
          _appDebugLogService?.warn(
            'Linux immediate retry: forcing BlueZ disconnect before second connect attempt',
            tag: 'BLE Connect',
          );
          await _linuxBlePairingService.disconnectDevice(
            remoteId,
            onLog: (message) {
              _appDebugLogService?.info(message, tag: 'BLE Pair');
            },
          );
          await Future<void>.delayed(const Duration(milliseconds: 700));
          try {
            await attemptConnect();
            _appDebugLogService?.info(
              'Linux immediate retry connect succeeded',
              tag: 'BLE Connect',
            );
          } catch (retryError, retryStackTrace) {
            Object finalConnectError = retryError;
            StackTrace finalConnectStackTrace = retryStackTrace;
            final retryErrorText = retryError.toString().toLowerCase();
            final isAbortByLocal = retryErrorText.contains(
              'le-connection-abort-by-local',
            );
            var recoveredOnThirdAttempt = false;
            if (isAbortByLocal) {
              _appDebugLogService?.warn(
                'Linux immediate retry aborted by local stack; waiting and retrying once more',
                tag: 'BLE Connect',
              );
              await Future<void>.delayed(const Duration(milliseconds: 1200));
              try {
                await attemptConnect();
                _appDebugLogService?.info(
                  'Linux third-attempt connect succeeded after local abort',
                  tag: 'BLE Connect',
                );
                recoveredOnThirdAttempt = true;
              } catch (thirdError, thirdStackTrace) {
                finalConnectError = thirdError;
                finalConnectStackTrace = thirdStackTrace;
                _appDebugLogService?.error(
                  'device.connect() third-attempt failure: $thirdError',
                  tag: 'BLE Connect',
                );
              }
            }
            if (!recoveredOnThirdAttempt) {
              final recoveredByPairing = await _recoverLinuxConnectFailure(
                device,
                attemptConnect: attemptConnect,
                onRequestPin: linuxPairingPinProvider,
              );
              if (recoveredByPairing) {
                _appDebugLogService?.info(
                  'Linux connect succeeded after pairing/trust recovery',
                  tag: 'BLE Connect',
                );
              } else {
                _appDebugLogService?.error(
                  'device.connect() retry failure: $finalConnectError',
                  tag: 'BLE Connect',
                );
                Error.throwWithStackTrace(
                  _wrapLinuxConnectStageError(finalConnectError),
                  finalConnectStackTrace,
                );
              }
            }
          }
        }
      } else {
        Future<void> attemptConnect() {
          final connect = device.connect(
            timeout: connectTimeout,
            mtu: null,
            license: License.nonprofit,
          );
          // On web the plugin's timeout does not cover the browser's connect.
          return PlatformInfo.isWeb
              ? connect.timeout(
                  connectTimeout,
                  onTimeout: () => throw WebBluetoothConnectException(
                    WebBluetoothFailure.noAnswer,
                    TimeoutException(
                      'No answer from the radio',
                      connectTimeout,
                    ),
                  ),
                )
              : connect;
        }

        // A previous app session (e.g. killed from the iOS app switcher) can
        // leave the OS holding a stale link to the peripheral. Clear it before
        // connecting so the fresh attempt doesn't race the stale handle.
        if (!PlatformInfo.isWeb && device.isConnected) {
          _appDebugLogService?.warn(
            'Device reports an existing connection before connect; clearing stale link',
            tag: 'BLE Connect',
          );
          try {
            await device.disconnect(queue: false);
          } catch (cleanupError) {
            _appDebugLogService?.warn(
              'Stale-link cleanup disconnect failed (continuing): $cleanupError',
              tag: 'BLE Connect',
            );
          }
        }

        try {
          await attemptConnect();
        } catch (error) {
          _appDebugLogService?.error(
            'device.connect() failure: $error',
            tag: 'BLE Connect',
          );
          // Once the link is down, Chrome on macOS forgets a radio it has not
          // heard advertise for 3 minutes; only its chooser finds it again.
          if (PlatformInfo.isWeb &&
              error.toString().contains('no longer in range')) {
            throw WebBluetoothConnectException(
              WebBluetoothFailure.forgotten,
              error,
            );
          }
          if (PlatformInfo.isWeb ||
              !shouldRetryBleConnectAfterError(error.toString())) {
            rethrow;
          }
          // Fast (non-timeout) failures are usually a stale connection left by
          // a previous session; clean up and retry once before surfacing.
          _appDebugLogService?.warn(
            'Retrying connect once after clearing possible stale connection',
            tag: 'BLE Connect',
          );
          try {
            await device.disconnect(queue: false);
          } catch (cleanupError) {
            _appDebugLogService?.warn(
              'Pre-retry cleanup disconnect failed (continuing): $cleanupError',
              tag: 'BLE Connect',
            );
          }
          await Future<void>.delayed(const Duration(milliseconds: 500));
          try {
            await attemptConnect();
            _appDebugLogService?.info(
              'Retry connect succeeded after stale-connection cleanup',
              tag: 'BLE Connect',
            );
          } catch (retryError) {
            _appDebugLogService?.error(
              'device.connect() retry failure: $retryError',
              tag: 'BLE Connect',
            );
            rethrow;
          }
        }
      }

      if (PlatformInfo.isLinux) {
        await _ensureLinuxBleBond(
          device,
          onRequestPin: linuxPairingPinProvider,
        );
      }

      // Request larger MTU only where the platform path supports it.
      if (!PlatformInfo.isWeb && !PlatformInfo.isLinux) {
        try {
          final mtu = await device.requestMtu(185);
          _appDebugLogService?.info('MTU set to: $mtu', tag: 'BLE Connect');
        } catch (e) {
          _appDebugLogService?.warn(
            'MTU request failed: $e, using default',
            tag: 'BLE Connect',
          );
        }
      } else if (PlatformInfo.isLinux) {
        _appDebugLogService?.info(
          'Skipping MTU request on Linux; flutter_blue_plus only supports requestMtu on Android',
          tag: 'BLE Connect',
        );
      }

      late final List<BluetoothService> services;
      try {
        services = await device.discoverServices();
      } catch (error) {
        _appDebugLogService?.error(
          'service discovery failure: $error',
          tag: 'BLE Connect',
        );
        // Once the drop has been reported, flutter_blue_plus fails the call
        // with its own "device is disconnected" error instead of the
        // browser's.
        final linkDropped =
            _isWebLinkLostError(error) ||
            (error is FlutterBluePlusException &&
                error.code == FbpErrorCode.deviceIsDisconnected.index);
        if (PlatformInfo.isWeb && linkDropped) {
          // Chrome Web Bluetooth intermittently disconnects between connect()
          // and service discovery; retry once to recover that transient state.
          _appDebugLogService?.warn(
            'retrying service discovery after transient web disconnect',
            tag: 'BLE Connect',
          );
          await Future<void>.delayed(const Duration(milliseconds: 300));
          // The user's own disconnect also ends discovery this way.
          if (connectGeneration != _bleConnectGeneration ||
              _manualDisconnect ||
              !identical(_device, device)) {
            rethrow;
          }
          await device
              .connect(
                timeout: const Duration(seconds: 15),
                mtu: null,
                license: License.nonprofit,
              )
              .timeout(connectTimeout);
          services = await device.discoverServices();
        } else {
          rethrow;
        }
      }

      BluetoothService? uartService;
      for (var service in services) {
        if (service.uuid.toString().toLowerCase() == MeshCoreUuids.service) {
          uartService = service;
          break;
        }
      }

      if (uartService == null) {
        throw Exception("MeshCore UART service not found");
      }

      for (var characteristic in uartService.characteristics) {
        String uuid = characteristic.uuid.toString().toLowerCase();
        if (uuid == MeshCoreUuids.rxCharacteristic) {
          _rxCharacteristic = characteristic;
        } else if (uuid == MeshCoreUuids.txCharacteristic) {
          _txCharacteristic = characteristic;
        }
      }

      if (_rxCharacteristic == null || _txCharacteristic == null) {
        throw Exception("MeshCore characteristics not found");
      }

      if (PlatformInfo.isWeb) {
        // One attempt, and no auto-reconnect after a failure: either would
        // reopen a pairing prompt the user just closed. The limit leaves time
        // to type a pairing PIN.
        try {
          await _startWebNotifications(_txCharacteristic!).timeout(
            const Duration(seconds: 60),
            onTimeout: () =>
                throw TimeoutException('Pairing timed out after 60s'),
          );
        } catch (error) {
          if (_isWebLinkLostError(error)) rethrow;
          throw WebBluetoothConnectException(
            WebBluetoothFailure.pairing,
            error,
          );
        }
      } else {
        bool notifySet = false;
        for (int attempt = 0; attempt < 3 && !notifySet; attempt++) {
          try {
            if (attempt > 0) {
              await Future.delayed(Duration(milliseconds: 500 * attempt));
            }
            await _txCharacteristic!.setNotifyValue(true);
            notifySet = true;
          } catch (e) {
            _appDebugLogService?.warn('notify failure: $e', tag: 'BLE Connect');
            _appDebugLogService?.warn(
              'setNotifyValue attempt ${attempt + 1}/3 failed: $e',
              tag: 'BLE Connect',
            );
            if (attempt == 2) rethrow;
          }
        }
      }
      _notifySubscription = _txCharacteristic!.onValueReceived.listen(
        _handleFrame,
      );

      _setState(MeshCoreConnectionState.connected);
      if (_shouldGateInitialChannelSync) {
        _hasReceivedDeviceInfo = false;
        _pendingInitialChannelSync = true;
      }
      await _startBleInitialSync();
      if (_selfPublicKey != null) {
        _reconnectAttempts = 0;
      }
    } catch (e) {
      // The user cancelled (manual disconnect) or a newer connect took over
      // while this attempt was in flight. Tearing down again here would
      // re-arm auto-reconnect or kill the newer connection.
      if (connectGeneration != _bleConnectGeneration ||
          _manualDisconnect ||
          !identical(_device, device)) {
        _appDebugLogService?.info(
          'Ignoring error from cancelled connect attempt: $e',
          tag: 'BLE Connect',
        );
        rethrow;
      }
      _appDebugLogService?.error('Connection error: $e', tag: 'BLE Connect');
      final errorText = e.toString();
      final lowerErrorText = errorText.toLowerCase();
      final isLinuxPairingFailure =
          PlatformInfo.isLinux && isLinuxBlePairingFailureText(errorText);
      final isLikelyPairingTimeout = isLikelyLinuxBlePairingTimeoutText(
        errorText,
      );
      final isConnectFailure = isLinuxBleConnectFailureText(errorText);
      final isConnectTimeoutFailure =
          isConnectFailure && lowerErrorText.contains('timed out');
      final isLinuxConnectFailure = PlatformInfo.isLinux && isConnectFailure;
      // Linux pairing failures should not enter auto-reconnect loops; user
      // needs to retry manually so they can re-enter PIN / resolve pairing.
      if (isLinuxPairingFailure) {
        _appDebugLogService?.warn(
          isLikelyPairingTimeout
              ? 'Linux pairing timed out: stopping reconnect until user retries manually'
              : 'Linux pairing failure: stopping reconnect until user retries manually',
          tag: 'BLE Connect',
        );
        await disconnect(manual: true);
      } else if (PlatformInfo.isWeb &&
          (!autoReconnectAttempt ||
              e is WebBluetoothConnectException &&
                  (e.failure == WebBluetoothFailure.pairing ||
                      e.failure == WebBluetoothFailure.forgotten))) {
        // Web retries only a lost link: never a connect the user started, a
        // failed pairing (it would reopen the prompt) or a forgotten radio.
        if (e is WebBluetoothConnectException &&
            e.failure == WebBluetoothFailure.forgotten) {
          _scanResults.clear();
        }
        await disconnect(manual: true);
      } else if (isLinuxConnectFailure) {
        _appDebugLogService?.warn(
          isConnectTimeoutFailure
              ? 'Linux connect timeout: issuing BlueZ disconnect before reconnect'
              : 'Linux connect failure: issuing BlueZ disconnect before reconnect',
          tag: 'BLE Connect',
        );
        final remoteId = _device?.remoteId.str;
        if (remoteId != null) {
          await _linuxBlePairingService.disconnectDevice(
            remoteId,
            onLog: (message) {
              _appDebugLogService?.info(message, tag: 'BLE Pair');
            },
          );
        }
        await disconnect(manual: false, skipBleDeviceDisconnect: true);
      } else {
        await disconnect(manual: false);
      }
      rethrow;
    }
  }

  Future<bool> _recoverLinuxConnectFailure(
    BluetoothDevice device, {
    required Future<void> Function() attemptConnect,
    Future<String?> Function()? onRequestPin,
  }) async {
    if (!PlatformInfo.isLinux ||
        !await _linuxBlePairingService.isBluetoothctlAvailable()) {
      return false;
    }
    final remoteId = device.remoteId.str;
    final pluginBondState = await _getLinuxPluginBondState(device);
    final trustedByBluez = await _linuxBlePairingService.isPairedAndTrusted(
      remoteId,
    );
    final needsBondRecovery =
        (pluginBondState != null &&
            pluginBondState != BmBondStateEnum.bonded) ||
        !trustedByBluez;
    if (!needsBondRecovery) {
      return false;
    }
    _appDebugLogService?.warn(
      pluginBondState == BmBondStateEnum.bonded
          ? 'Linux connect failed with an untrusted bond; attempting trust/pair recovery'
          : 'Linux connect failed before bond completed; attempting pairing fallback',
      tag: 'BLE Connect',
    );
    await _ensureLinuxBleBond(device, onRequestPin: onRequestPin);
    _appDebugLogService?.info(
      'Resetting BlueZ connection after Linux pairing/trust recovery',
      tag: 'BLE Connect',
    );
    await _linuxBlePairingService.disconnectDevice(
      remoteId,
      onLog: (message) {
        _appDebugLogService?.info(message, tag: 'BLE Pair');
      },
    );
    await Future<void>.delayed(const Duration(milliseconds: 700));
    try {
      await attemptConnect();
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(_wrapLinuxConnectStageError(error), stackTrace);
    }
    return true;
  }

  Object _wrapLinuxConnectStageError(Object error) {
    final errorText = error.toString();
    if (errorText.toLowerCase().contains(linuxConnectStageFailureMarker)) {
      return error;
    }
    return StateError('Linux connect stage failure: $error');
  }

  Future<BmBondStateEnum?> _getLinuxPluginBondState(
    BluetoothDevice device,
  ) async {
    try {
      final response = await FlutterBluePlusPlatform.instance.getBondState(
        BmBondStateRequest(remoteId: device.remoteId),
      );
      return response.bondState;
    } catch (error) {
      _appDebugLogService?.warn(
        'Linux getBondState unavailable for ${device.remoteId.str}: $error',
        tag: 'BLE Connect',
      );
      return null;
    }
  }

  Future<void> _ensureLinuxBleBond(
    BluetoothDevice device, {
    Future<String?> Function()? onRequestPin,
  }) async {
    final remoteId = device.remoteId.str;
    final bluetoothctlAvailable = await _linuxBlePairingService
        .isBluetoothctlAvailable();
    final beforeBondState = await _getLinuxPluginBondState(device);
    if (!bluetoothctlAvailable) {
      if (beforeBondState == BmBondStateEnum.bonded) {
        _appDebugLogService?.warn(
          'bluetoothctl unavailable; continuing with plugin bonded state',
          tag: 'BLE Connect',
        );
      } else if (beforeBondState == null) {
        _appDebugLogService?.warn(
          'bluetoothctl unavailable and plugin bond state is unknown; skipping Linux pairing fallback',
          tag: 'BLE Connect',
        );
      } else {
        _appDebugLogService?.warn(
          'bluetoothctl unavailable and device is not bonded; skipping Linux pairing fallback',
          tag: 'BLE Connect',
        );
      }
      return;
    }

    final trustedByBluez = await _linuxBlePairingService.isPairedAndTrusted(
      remoteId,
    );
    if (trustedByBluez) {
      _appDebugLogService?.info(
        'Linux BLE device already paired/trusted, skipping pairing flow',
        tag: 'BLE Connect',
      );
      return;
    }

    if (beforeBondState == BmBondStateEnum.bonded && !trustedByBluez) {
      _appDebugLogService?.warn(
        'Linux BLE device is bonded but not trusted in BlueZ; repairing trust',
        tag: 'BLE Connect',
      );
      final trustRepaired = await _linuxBlePairingService.trustDevice(
        remoteId,
        onLog: (message) {
          _appDebugLogService?.info(message, tag: 'BLE Pair');
        },
      );
      if (trustRepaired) {
        _appDebugLogService?.info(
          'Linux BLE trust repair succeeded without re-pairing',
          tag: 'BLE Connect',
        );
        return;
      }
      _appDebugLogService?.warn(
        'Linux BLE trust repair did not stick; retrying pairing flow',
        tag: 'BLE Connect',
      );
    }

    _appDebugLogService?.info(
      beforeBondState == BmBondStateEnum.bonded
          ? 'Linux BLE device still untrusted after repair; requesting pair'
          : beforeBondState == null
          ? 'Linux BLE device bond state unknown; requesting pair'
          : 'Linux BLE device not bonded, requesting pair',
      tag: 'BLE Connect',
    );
    final paired = await _linuxBlePairingService.pairAndTrust(
      remoteId: remoteId,
      onLog: (message) {
        _appDebugLogService?.info(message, tag: 'BLE Pair');
      },
      onRequestPin: onRequestPin,
    );
    if (!paired) {
      throw StateError('Linux pairing fallback failed');
    }

    final afterBondState = await _getLinuxPluginBondState(device);
    if (afterBondState != null && afterBondState != BmBondStateEnum.bonded) {
      throw StateError('Linux BLE pairing did not complete');
    } else if (afterBondState == null) {
      _appDebugLogService?.warn(
        'Linux plugin bond state unavailable after pairing; relying on BlueZ trust verification',
        tag: 'BLE Connect',
      );
    }
    final trustedAfter = await _linuxBlePairingService.isPairedAndTrusted(
      remoteId,
    );
    if (!trustedAfter) {
      throw StateError('Linux BLE trust repair did not complete');
    }
  }

  Future<bool> _waitForSelfInfo({required Duration timeout}) async {
    if (_selfPublicKey != null) return true;
    if (!isConnected) return false;

    final completer = Completer<bool>();
    late final VoidCallback listener;
    listener = () {
      if (_selfPublicKey != null) {
        if (!completer.isCompleted) {
          completer.complete(true);
        }
      } else if (!isConnected) {
        if (!completer.isCompleted) {
          completer.complete(false);
        }
      }
    };
    addListener(listener);

    final timer = Timer(timeout, () {
      if (!completer.isCompleted) {
        completer.complete(false);
      }
    });

    final result = await completer.future;
    timer.cancel();
    removeListener(listener);
    return result;
  }

  Future<void> _startBleInitialSync() async {
    if (_bleInitialSyncStarted ||
        !isConnected ||
        _activeTransport != MeshCoreTransportType.bluetooth) {
      return;
    }
    _bleInitialSyncStarted = true;
    _pendingInitialChannelSync = true;
    _pendingInitialContactsSync = true;
    _pendingInitialQueuedMessageSync = true;

    await _requestDeviceInfo();
    _startBatteryPolling();
    _startRadioStatsPolling();

    final gotSelfInfo = await _waitForSelfInfo(
      timeout: const Duration(seconds: 3),
    );
    if (!gotSelfInfo) {
      await refreshDeviceInfo();
      await _waitForSelfInfo(timeout: const Duration(seconds: 3));
    }

    await syncTime();
    _maybeStartInitialChannelSync();
  }

  void _resetConnectionHandshakeState() {
    _selfPublicKey = null;
    _customVarsReceivedThisLink = false;
    // Partially received images belong to the previous session's sender prefix.
    _imageTransport?.reassembler.clear();
    _selfName = null;
    _selfLatitude = null;
    _selfLongitude = null;
    _lastZeroHopAdvertLatitude = null;
    _lastZeroHopAdvertLongitude = null;
    _awaitingSelfInfo = false;
    _webInitialHandshakeRequestSent = false;
    _selfInfoRetryTimer?.cancel();
    _selfInfoRetryTimer = null;
    _hasReceivedDeviceInfo = false;
    _resetSyncProgressState();
    _bleInitialSyncStarted = false;
    _pathHashByteWidth = 1;
  }

  void _resetSyncProgressState() {
    _pendingInitialChannelSync = false;
    _pendingInitialContactsSync = false;
    _pendingInitialQueuedMessageSync = false;
    _contactSyncTotal = null;
    _contactSyncReceived = 0;
    _contactSyncUsesSinceFilter = false;
    _isLoadingContacts = false;
    _hasLoadedContacts = false;
    _contactsBeforeSync = const [];
    _isLoadingChannels = false;
    _hasLoadedChannels = false;
    _isSyncingQueuedMessages = false;
    _deferQueuedContactMessagesUntilContacts = false;
    _isProcessingDeferredQueuedContactMessages = false;
    _queuedMessageSyncInFlight = false;
    _deferredQueuedContactMessageFrames.clear();
    _channelFramesAwaitingMap.clear();
    _pendingQueueSync = false;
    _resetSyncFlowState();
    _queueSyncTimeout?.cancel();
    _queueSyncTimeout = null;
    _queueSyncRetries = 0;
    _isSyncingChannels = false;
    _channelSyncInFlight = false;
    _channelSyncTimeout?.cancel();
    _channelSyncTimeout = null;
    _channelSyncRetries = 0;
    _nextChannelIndexToRequest = 0;
    _totalChannelsToRequest = 0;
    _previousChannelsCache.clear();
    _unconfirmedChannelSlots.clear();
    _channelSyncIncomplete = false;
    _channelMapSyncRetries = 0;
    _channelMapConfirmed = false;
    _channelSessionGeneration++;
    final channelSync = _channelSyncCompleter;
    _channelSyncCompleter = null;
    if (channelSync != null && !channelSync.isCompleted) channelSync.complete();
  }

  bool get _shouldAutoReconnect =>
      !_disposed &&
      !_manualDisconnect &&
      _lastDeviceId != null &&
      _activeTransport == MeshCoreTransportType.bluetooth;

  /// TCP links drop when Android parks Wi-Fi in the background (#571), so a
  /// non-manual TCP disconnect reconnects to the last handshaked endpoint.
  /// USB is left alone: losing it almost always means the cable was pulled.
  bool get _shouldAutoReconnectTcp =>
      !_disposed &&
      !_manualDisconnect &&
      _tcpReconnectHost != null &&
      _tcpReconnectPort != null;

  void _clearTcpReconnectTarget() {
    _tcpReconnectHost = null;
    _tcpReconnectPort = null;
  }

  bool get _shouldGateInitialChannelSync =>
      _activeTransport == MeshCoreTransportType.usb ||
      _activeTransport == MeshCoreTransportType.tcp ||
      _activeTransport == MeshCoreTransportType.review ||
      (_activeTransport == MeshCoreTransportType.bluetooth &&
          PlatformInfo.isWeb);

  void _cancelReconnectTimer() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
  }

  int _nextReconnectDelayMs() {
    final attempt = _reconnectAttempts < 6 ? _reconnectAttempts : 6;
    _reconnectAttempts += 1;
    final delayMs = 1000 * (1 << attempt);
    return delayMs > 30000 ? 30000 : delayMs;
  }

  void _scheduleReconnect() {
    if (!_shouldAutoReconnect) return;
    if (_reconnectTimer?.isActive == true) return;

    final delayMs = _nextReconnectDelayMs();
    _reconnectTimer = Timer(Duration(milliseconds: delayMs), () async {
      if (!_shouldAutoReconnect) return;
      if (_state == MeshCoreConnectionState.connecting ||
          _state == MeshCoreConnectionState.connected) {
        return;
      }

      final device =
          _lastDevice ??
          (_lastDeviceId == null
              ? null
              : BluetoothDevice.fromId(_lastDeviceId!));
      if (device == null) return;

      _bleAutoReconnectAttempt = true;
      try {
        await connect(device, displayName: _lastDeviceDisplayName);
      } catch (_) {
        _scheduleReconnect();
      } finally {
        _bleAutoReconnectAttempt = false;
      }
    });
    // The app bar shows a pending reconnect.
    notifyListeners();
  }

  void _scheduleTcpReconnect() {
    if (!_shouldAutoReconnectTcp) return;
    if (_reconnectTimer?.isActive == true) return;

    final delayMs = _nextReconnectDelayMs();
    _appDebugLogService?.info(
      'TCP reconnect to $_tcpReconnectHost:$_tcpReconnectPort in ${delayMs}ms '
      '(attempt $_reconnectAttempts)',
      tag: 'TCP',
    );
    _reconnectTimer = Timer(Duration(milliseconds: delayMs), () async {
      if (!_shouldAutoReconnectTcp) return;
      if (_state == MeshCoreConnectionState.connecting ||
          _state == MeshCoreConnectionState.connected) {
        return;
      }
      final host = _tcpReconnectHost!;
      final port = _tcpReconnectPort!;
      _tcpAutoReconnectAttempt = true;
      try {
        await connectTcp(host: host, port: port);
      } catch (_) {
        // A failed attempt tears down through disconnect(manual: false),
        // which already rescheduled; this only covers early failures.
        _scheduleTcpReconnect();
      } finally {
        _tcpAutoReconnectAttempt = false;
      }
    });
    notifyListeners();
  }

  Future<void> disconnect({
    bool manual = true,
    bool skipBleDeviceDisconnect = false,
  }) {
    final inFlight = _activeDisconnect;
    if (inFlight != null) {
      if (manual) {
        // A teardown started as automatic must still honour a later manual
        // request, otherwise _manualDisconnect stays false and its tail
        // schedules an auto-reconnect the user did not ask for.
        _manualDisconnect = true;
        _cancelReconnectTimer();
        _clearTcpReconnectTarget();
        unawaited(_backgroundService?.stop());
      }
      return inFlight;
    }
    final teardown = _disconnectInternal(
      manual: manual,
      skipBleDeviceDisconnect: skipBleDeviceDisconnect,
    );
    _activeDisconnect = teardown;
    return teardown.whenComplete(() {
      if (identical(_activeDisconnect, teardown)) {
        _activeDisconnect = null;
      }
    });
  }

  /// Joins an in-flight [disconnect] so a new connection cannot be started
  /// while the previous teardown is still running.
  Future<void> _awaitActiveDisconnect() async {
    final pending = _activeDisconnect;
    if (pending == null) return;
    _appDebugLogService?.info(
      'Waiting for the in-flight disconnect to finish before connecting',
      tag: 'Connection',
    );
    try {
      await pending;
    } catch (_) {
      // Teardown failures are logged by the disconnect path.
    }
  }

  Future<void> _disconnectInternal({
    required bool manual,
    required bool skipBleDeviceDisconnect,
  }) async {
    final transportAtDisconnect = _activeTransport;
    final transportLabel = switch (transportAtDisconnect) {
      MeshCoreTransportType.bluetooth => 'BLE',
      MeshCoreTransportType.usb => 'USB',
      MeshCoreTransportType.tcp => 'TCP',
      MeshCoreTransportType.review => 'Review',
    };

    _appDebugLogService?.info(
      'Starting disconnect transport=$transportLabel manual=$manual',
      tag: 'Connection',
    );

    if (manual) {
      _manualDisconnect = true;
      _cancelReconnectTimer();
      _reconnectAttempts = 0;
      _clearTcpReconnectTarget();
      unawaited(_backgroundService?.stop());
    } else {
      _manualDisconnect = false;
      // BLE and handshaked TCP links reconnect on their own and keep the
      // foreground service; nothing keeps USB alive.
      final tcpWillReconnect =
          transportAtDisconnect == MeshCoreTransportType.tcp &&
          _shouldAutoReconnectTcp;
      if (transportAtDisconnect != MeshCoreTransportType.bluetooth &&
          !tcpWillReconnect) {
        unawaited(_backgroundService?.stop());
      }
    }
    _setState(MeshCoreConnectionState.disconnecting);
    _retryService?.failAllPending();
    _stopBatteryPolling();
    _stopRadioStatsPolling();

    await _usbFrameSubscription?.cancel();
    _usbFrameSubscription = null;
    await _usbManager.disconnect();
    await _tcpConnector.disconnect();
    final wasReviewMode = transportAtDisconnect == MeshCoreTransportType.review;
    _reviewConnectGeneration++;
    _tcpConnectGeneration++;
    await _reviewFrameSubscription?.cancel();
    _reviewFrameSubscription = null;
    _reviewRadio?.dispose();
    _reviewRadio = null;

    await _notifySubscription?.cancel();
    _notifySubscription = null;

    await _connectionSubscription?.cancel();
    _connectionSubscription = null;
    _selfInfoRetryTimer?.cancel();
    _selfInfoRetryTimer = null;
    _queueSyncTimeout?.cancel();
    _queueSyncTimeout = null;
    _queueSyncRetries = 0;
    _channelSyncTimeout?.cancel();
    _channelSyncTimeout = null;
    _channelSyncRetries = 0;
    await _translationService?.releaseModel();
    // The decode graph is ~833 MB resident; drop it with the connection. The
    // connector never disposes services it does not own (main.dart does).
    //
    // Cancel first: `releaseModel` serialises behind the codec's exclusive
    // lock, so disconnecting mid-decode would otherwise block this teardown
    // for the ~1 s the inference takes and then tear the session out from
    // under a job whose result nobody is waiting for any more.
    _imageCodecService?.cancelCodecJob();
    await _imageCodecService?.releaseModel();
    // Partial images belong to this session's sender prefixes; a reconnect
    // starts over. Dropping them also stops `evictExpired` from firing "image
    // incomplete" failures into the store minutes after the radio went away.
    _imageTransport?.reassembler.clear();

    if (!skipBleDeviceDisconnect) {
      try {
        final device = _device;
        if (PlatformInfo.isWeb && device != null) {
          // The plugin's disconnect waits for any call holding its lock (a
          // pending connect or pairing prompt); the browser's disconnect
          // returns at once and cancels them.
          await FlutterBluePlusPlatform.instance.disconnect(
            BmDisconnectRequest(remoteId: device.remoteId),
          );
        } else {
          // Skip queued BLE operations so disconnect doesn't get stuck behind them.
          await _device?.disconnect(queue: false);
        }
      } catch (e) {
        _appDebugLogService?.warn('Disconnect error: $e', tag: 'BLE Connect');
      }
    } else {
      _appDebugLogService?.info(
        'Skipping plugin BLE disconnect and continuing cleanup',
        tag: 'BLE Connect',
      );
    }

    _device = null;
    _rxCharacteristic = null;
    _txCharacteristic = null;
    _deviceDisplayName = null;
    _deviceId = null;
    await _coalescedWrites.flush();
    _contacts.clear();
    _discoveredContacts.clear();
    _clearSessionMessageState();
    _resetLinkSessionState();
    _selfName = null;
    _selfLatitude = null;
    _selfLongitude = null;
    _lastZeroHopAdvertLatitude = null;
    _lastZeroHopAdvertLongitude = null;
    _clientRepeat = null;
    _rememberedNonRepeatRadioState = null;
    _firmwareVerCode = null;
    _allowedRepeatFreqRanges = null;
    _autoAddMaxHops = null;
    _contactsStorageFull = false;
    _repeaterBatterySnapshots.clear();

    _activeTransport = MeshCoreTransportType.bluetooth;
    if (wasReviewMode) {
      // Notifications name a channel slot or contact key; a review one left
      // behind would act on the real radio loaded next.
      await _notificationService.cancelAll();
      // Write the debounced unread counts now so they cannot land after the
      // review data has been deleted.
      await _unreadStore.flush();
      await endReviewModeSession(_appSettingsService);
    }

    _setState(MeshCoreConnectionState.disconnected);
    _appDebugLogService?.info(
      'Disconnect complete transport=$transportLabel manual=$manual',
      tag: 'Connection',
    );
    if (!manual && transportAtDisconnect == MeshCoreTransportType.bluetooth) {
      _scheduleReconnect();
    }
    if (!manual && transportAtDisconnect == MeshCoreTransportType.tcp) {
      _scheduleTcpReconnect();
    }
    unawaited(_reloadOfflineStateIfIdle());
  }

  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    if (!isConnected) {
      throw const RadioNotConnectedException();
    }
    _bleDebugLogService?.logFrame(data, outgoing: true);
    _rememberSentTag(data);

    final pendingAck = _pendingGenericAckQueue.track(
      data,
      channelSendQueueId: channelSendQueueId,
      expectsOk: expectsGenericAck || waitForGenericAck,
      waitForReply: waitForGenericAck,
    );

    try {
      if (_activeTransport == MeshCoreTransportType.usb) {
        await _usbManager.write(data);
        // Brief pause so the device firmware can process each frame before the
        // next arrives. Without this, rapid-fire frames over USB can cause the
        // device to miss responses (especially on reconnect).
        await Future<void>.delayed(const Duration(milliseconds: 10));
      } else if (_activeTransport == MeshCoreTransportType.tcp) {
        await _tcpConnector.write(data);
      } else if (_activeTransport == MeshCoreTransportType.review) {
        final radio = _reviewRadio;
        if (radio == null) {
          throw Exception("Review radio not available");
        }
        radio.handle(data);
      } else {
        if (_rxCharacteristic == null) {
          throw Exception("MeshCore RX characteristic not available");
        }
        // Prefer write without response when supported; fall back to write with response.
        final properties = _rxCharacteristic!.properties;
        final canWriteWithoutResponse = properties.writeWithoutResponse;
        final canWriteWithResponse = properties.write;
        if (!canWriteWithoutResponse && !canWriteWithResponse) {
          throw Exception("MeshCore RX characteristic does not support write");
        }
        await _rxCharacteristic!.write(
          data.toList(),
          withoutResponse: canWriteWithoutResponse,
        );
      }
    } catch (error) {
      if (pendingAck != null) {
        _pendingGenericAckQueue.remove(pendingAck);
      }
      if (_activeTransport == MeshCoreTransportType.tcp) {
        unawaited(disconnect(manual: false));
      } else if (PlatformInfo.isWeb &&
          _activeTransport == MeshCoreTransportType.bluetooth &&
          isConnected &&
          _isWebLinkLostError(error)) {
        _appDebugLogService?.warn('Link lost: $error', tag: 'BLE Connect');
        _handleDisconnection();
      }
      rethrow;
    }

    if (pendingAck?.completer != null) {
      try {
        await pendingAck!.completer!.future.timeout(const Duration(seconds: 5));
      } on TimeoutException {
        // Keep a tombstone: the firmware still answers this command later,
        // and that reply must not be credited to the next pending command.
        _pendingGenericAckQueue.markTimedOut(pendingAck!);
        throw TimeoutException(
          'Timed out waiting for firmware acknowledgement',
        );
      }
    }
  }

  Future<void> requestBatteryStatus({bool force = false}) async {
    if (!isConnected) return;
    if (_batteryRequested && !force) return;
    _batteryRequested = true;
    await sendFrame(buildGetBattAndStorageFrame());
  }

  void _startBatteryPolling() {
    _batteryPollTimer?.cancel();
    _batteryPollTimer = Timer.periodic(_batteryPollInterval, (timer) {
      if (!isConnected) {
        timer.cancel();
        return;
      }
      unawaited(
        requestBatteryStatus(force: true).catchError(_logTimerSendError),
      );
    });
  }

  /// How Web Bluetooth calls fail once the browser has dropped the link.
  bool _isWebLinkLostError(Object error) =>
      error.toString().contains('GATT Server is disconnected');

  /// Web only. Goes to the platform directly: the plugin's setNotifyValue()
  /// holds its global lock while the browser shows a pairing prompt, and
  /// leaves a listener behind on every call.
  Future<bool> _startWebNotifications(BluetoothCharacteristic tx) {
    return FlutterBluePlusPlatform.instance.setNotifyValue(
      BmSetNotifyValueRequest(
        remoteId: tx.remoteId,
        primaryServiceUuid: tx.primaryServiceUuid,
        serviceUuid: tx.serviceUuid,
        characteristicUuid: tx.characteristicUuid,
        instanceId: tx.instanceId,
        forceIndications: false,
        enable: true,
      ),
    );
  }

  void _logTimerSendError(Object error) {
    _appDebugLogService?.warn('Periodic send failed: $error', tag: 'Connector');
  }

  void _stopBatteryPolling() {
    _batteryPollTimer?.cancel();
    _batteryPollTimer = null;
  }

  /// Start polling the radio's GPS-backed self-info every minute.
  /// No-op if already running. Triggered when the radio reports `gps=1`.
  void _startGpsLocationPolling() {
    if (_gpsLocationPollTimer != null) return;
    _gpsLocationPollTimer = Timer.periodic(_gpsLocationPollInterval, (timer) {
      if (!isConnected) {
        timer.cancel();
        _gpsLocationPollTimer = null;
        return;
      }
      // Skipped mid contact sync: APP_START would abort the firmware's
      // contact iteration. The next tick polls again.
      if (_isLoadingContacts) return;
      unawaited(_sendAppStart().catchError(_logTimerSendError));
    });
  }

  void _stopGpsLocationPolling() {
    _gpsLocationPollTimer?.cancel();
    _gpsLocationPollTimer = null;
  }

  /// Changes how often the running poll asks; connecting starts it.
  void setPollingInterval(int i) {
    _pollingInterval = i.clamp(1, 60);
    if (_radioStatsPollTimer != null) _startRadioStatsPolling();
  }

  /// Runs for as long as a radio is connected, every [_pollingInterval]
  /// seconds (30, or 1 while Radio Stats is on screen), so the Radio Stats
  /// history fills from any screen.
  void _startRadioStatsPolling() {
    _radioStatsPollTimer?.cancel();
    _radioStatsPollTimer = Timer.periodic(Duration(seconds: _pollingInterval), (
      _,
    ) {
      if (!isConnected) {
        _stopRadioStatsPolling();
        return;
      }
      unawaited(requestRadioStats());
    });
  }

  void _stopRadioStatsPolling() {
    _radioStatsPollTimer?.cancel();
    _radioStatsPollTimer = null;
  }

  @visibleForTesting
  bool get pollingRadioStatsForTest => _radioStatsPollTimer?.isActive ?? false;

  Future<void> requestRadioStats() async {
    if (!isConnected) return;
    if (!supportsCompanionRadioStats) return;
    try {
      await sendFrame(buildGetStatsFrame(statsTypeRadio));
    } catch (_) {}
  }

  /// Asks for core stats, whose uptime sets [radioStartedAt].
  Future<void> requestCoreStats() async {
    if (!isConnected) return;
    if (!supportsCompanionRadioStats) return;
    try {
      await sendFrame(buildGetStatsFrame(statsTypeCore));
    } catch (_) {}
  }

  /// Asks for the radio clock, which sets [radioClockOffset].
  Future<void> requestDeviceTime() async {
    if (!isConnected) return;
    try {
      await sendFrame(buildGetDeviceTimeFrame());
    } catch (_) {}
  }

  /// Signal strength of the Bluetooth link in dBm, or null when the link is
  /// not Bluetooth or the platform cannot read it.
  Future<int?> readBleRssi() async {
    final device = _device;
    // On Windows and Linux the plugin returns the scan value or 0, not a
    // live reading.
    if (PlatformInfo.isWindows ||
        PlatformInfo.isLinux ||
        !isConnected ||
        _activeTransport != MeshCoreTransportType.bluetooth ||
        device == null) {
      return null;
    }
    try {
      return await device.readRssi();
    } catch (_) {
      return null;
    }
  }

  Future<Uint8List> exportPrivateKey() async {
    if (!isConnected) throw StateError('Not connected to a MeshCore device');
    final response = Completer<Uint8List>();
    final subscription = receivedFrames.listen((frame) {
      if (frame.isNotEmpty &&
          frame[0] == respCodePrivateKey &&
          !response.isCompleted) {
        response.complete(Uint8List.fromList(frame));
      }
    });
    try {
      await sendFrame(buildExportPrivateKeyFrame(), waitForGenericAck: true);
      final frame = await response.future.timeout(const Duration(seconds: 1));
      if (frame.length != 65) {
        throw FormatException('Firmware returned an invalid private-key frame');
      }
      return Uint8List.fromList(frame.sublist(1));
    } finally {
      await subscription.cancel();
    }
  }

  Future<void> importPrivateKey(Uint8List keyData) async {
    if (!isConnected) throw StateError('Not connected to a MeshCore device');
    await sendFrame(
      buildImportPrivateKeyFrame(keyData),
      waitForGenericAck: true,
    );
  }

  /// Sends CMD_SET_RADIO_PARAMS (same arguments as [buildSetRadioParamsFrame])
  /// and waits for the reply. Returns false when the firmware rejects it with
  /// ERR_ILLEGAL_ARG (values out of range, or [clientRepeat] on a frequency
  /// outside [allowedRepeatFreqRanges]) or does not answer in time.
  Future<bool> setRadioParams(
    int freqHz,
    int bwHz,
    int sf,
    int cr, {
    bool? clientRepeat,
  }) async {
    if (!isConnected) return false;
    try {
      await sendFrame(
        buildSetRadioParamsFrame(
          freqHz,
          bwHz,
          sf,
          cr,
          clientRepeat: clientRepeat,
        ),
        waitForGenericAck: true,
      );
      return true;
    } catch (e) {
      _appDebugLogService?.warn(
        'SET_RADIO_PARAMS rejected: $e',
        tag: 'Connector',
      );
      return false;
    }
  }

  Future<void> setPathHashMode(int mode) async {
    if (!isConnected) return;
    final clampedMode = mode.clamp(0, 2).toInt();
    await sendFrame(buildSetPathHashModeFrame(clampedMode));
    final nextWidth = clampedMode + 1;
    if (_pathHashByteWidth != nextWidth) {
      _pathHashByteWidth = nextWidth;
      _heardNeighbours.clear();
      notifyListeners();
    }
  }

  bool _isPathLenValidForCurrentMode(int pathLen, List<int> pathBytes) {
    return _isPathLenValidForMode(pathLen, pathBytes, _pathHashByteWidth);
  }

  int? _encodePathLenForWidth(
    int pathLen,
    List<int> pathBytes,
    int pathHashWidth,
  ) {
    if (pathLen < 0 || pathLen == 0xFF) return pathLen;
    if (!_isPathLenValidForMode(pathLen, pathBytes, pathHashWidth)) {
      appLogger.warn(
        'Invalid path_len for mode: pathLen=$pathLen, '
        'bytesLen=${pathBytes.length}, width=$pathHashWidth',
        tag: 'Connector',
      );
      return null;
    }
    final mode = (pathHashWidth - 1) & 0x03;
    return (pathLen & 0x3F) | (mode << 6);
  }

  Future<void> refreshDeviceInfo() async {
    if (!isConnected) return;
    if (PlatformInfo.isWeb &&
        _activeTransport == MeshCoreTransportType.bluetooth &&
        _webInitialHandshakeRequestSent &&
        _selfPublicKey == null) {
      return;
    }
    _awaitingSelfInfo = true;
    if (PlatformInfo.isWeb &&
        _activeTransport == MeshCoreTransportType.bluetooth &&
        _selfPublicKey == null) {
      _webInitialHandshakeRequestSent = true;
    }
    await sendFrame(buildDeviceQueryFrame());
    await _sendAppStart();
    await requestBatteryStatus(force: true);
    await sendFrame(buildGetCustomVarsFrame());
    _deviceConfigRequested = false;
    _maybeRequestDeviceConfig();

    _scheduleSelfInfoRetry();
  }

  Future<void> _requestDeviceInfo() async {
    if (!isConnected || _awaitingSelfInfo) return;
    if (PlatformInfo.isWeb &&
        _activeTransport == MeshCoreTransportType.bluetooth &&
        _webInitialHandshakeRequestSent &&
        _selfPublicKey == null) {
      return;
    }
    _awaitingSelfInfo = true;
    if (PlatformInfo.isWeb &&
        _activeTransport == MeshCoreTransportType.bluetooth &&
        _selfPublicKey == null) {
      _webInitialHandshakeRequestSent = true;
    }
    await sendFrame(buildDeviceQueryFrame());
    await _sendAppStart();
    await sendFrame(buildGetCustomVarsFrame());
    await requestBatteryStatus();
    _deviceConfigRequested = false;
    _maybeRequestDeviceConfig();
    _scheduleSelfInfoRetry();
  }

  /// Version-gated config queries, sent once the firmware version (DEVICE_INFO)
  /// and SELF_INFO (which the auto-add reply handler relies on) are known.
  void _maybeRequestDeviceConfig() {
    if (_deviceConfigRequested ||
        !isConnected ||
        _firmwareVerCode == null ||
        _selfPublicKey == null) {
      return;
    }
    _deviceConfigRequested = true;
    if (supportsAutoAddConfig) {
      unawaited(
        sendFrame(buildGetAutoAddFlagsFrame()).catchError(_logTimerSendError),
      );
    }
    if (supportsAllowedRepeatFreq) {
      unawaited(
        sendFrame(
          buildGetAllowedRepeatFreqFrame(),
        ).catchError(_logTimerSendError),
      );
    }
    if (supportsDefaultFloodScope) {
      unawaited(
        sendFrame(
          buildGetDefaultFloodScopeFrame(),
        ).catchError(_logTimerSendError),
      );
    }
  }

  /// Sends CMD_APP_START unless a contact sync is running, in which case it is
  /// sent when the sync ends (see [_continueAfterContactSync]).
  Future<void> _sendAppStart() async {
    if (_isLoadingContacts) {
      _appStartDeferredForContactSync = true;
      return;
    }
    await sendFrame(buildAppStartFrame());
  }

  void _scheduleSelfInfoRetry() {
    _selfInfoRetryTimer?.cancel();
    if (PlatformInfo.isWeb &&
        _activeTransport == MeshCoreTransportType.bluetooth) {
      var attempts = 0;
      const maxAttempts = 3;
      _selfInfoRetryTimer = Timer.periodic(const Duration(seconds: 10), (
        timer,
      ) {
        if (!isConnected || !_awaitingSelfInfo) {
          timer.cancel();
          return;
        }
        if (_isLoadingContacts || _isSyncingChannels || _channelSyncInFlight) {
          return;
        }
        attempts += 1;
        unawaited(_sendAppStart().catchError(_logTimerSendError));
        if (attempts >= maxAttempts) {
          timer.cancel();
        }
      });
      return;
    }
    _selfInfoRetryTimer = Timer.periodic(const Duration(milliseconds: 3500), (
      timer,
    ) {
      if (!isConnected) {
        timer.cancel();
        return;
      }
      if (!_awaitingSelfInfo) {
        timer.cancel();
        return;
      }
      unawaited(_sendAppStart().catchError(_logTimerSendError));
    });
  }

  Contact getFromDiscovered(Contact contact) {
    final tmp = _discoveredContacts.firstWhere(
      (c) => c.publicKeyHex == contact.publicKeyHex,
      orElse: () => contact,
    );
    final hasDeviceLocation =
        contact.latitude != null && contact.longitude != null;
    return contact.copyWith(
      rawPacket: tmp.rawPacket,
      latitude: hasDeviceLocation ? contact.latitude : tmp.latitude,
      longitude: hasDeviceLocation ? contact.longitude : tmp.longitude,
    );
  }

  Future<void> getContacts({int? since, bool preserveExisting = false}) async {
    if (!isConnected) return;
    // The firmware answers ERR_BAD_STATE while an iteration is running, and
    // clearing here would drop the contacts already received. A sync older
    // than a minute is assumed lost (e.g. END_OF_CONTACTS never arrived).
    final requestedAt = _contactSyncRequestedAt;
    if (_isLoadingContacts &&
        requestedAt != null &&
        DateTime.now().difference(requestedAt) < const Duration(minutes: 1)) {
      return;
    }

    _contactSyncRequestedAt = DateTime.now();
    _isLoadingContacts = true;
    _preserveContactsOnRefresh = preserveExisting;
    _contactSyncTotal = null;
    _contactSyncReceived = 0;
    _contactSyncUsesSinceFilter = since != null;
    if (!preserveExisting) {
      _hasLoadedContacts = false;
      _contactsBeforeSync = contactsDuringSync;
      _stashTelemetryFixes();
      _contacts.clear();
    }
    _armContactSyncWatchdog();
    notifyListeners();

    try {
      await sendFrame(buildGetContactsFrame(since: since));
    } catch (_) {
      _isLoadingContacts = false;
      notifyListeners();
      _continueAfterContactSync();
      rethrow;
    }
  }

  void _armContactSyncWatchdog() {
    _contactSyncWatchdog?.cancel();
    _contactSyncWatchdog = Timer(
      _contactSyncStallTimeout,
      _handleContactSyncStalled,
    );
  }

  void _handleContactSyncStalled() {
    _contactSyncWatchdog = null;
    if (!_isLoadingContacts || !isConnected) return;
    _appDebugLogService?.warn(
      'Contact sync stalled (no END_OF_CONTACTS); ending it after '
      '$_contactSyncReceived contacts',
      tag: 'Connector',
    );
    // The partial list is not persisted so the stored contacts survive.
    _isLoadingContacts = false;
    _preserveContactsOnRefresh = false;
    _contactSyncUsesSinceFilter = false;
    notifyListeners();
    _continueAfterContactSync();
  }

  /// Runs the work that waits for a contact sync to end, whether it finished
  /// with END_OF_CONTACTS, stalled, or failed to start.
  void _continueAfterContactSync() {
    _contactSyncWatchdog?.cancel();
    _contactSyncWatchdog = null;
    if (!isConnected) return;
    if (PlatformInfo.isWeb &&
        _activeTransport == MeshCoreTransportType.bluetooth &&
        _isSyncingChannels &&
        !_channelSyncInFlight) {
      unawaited(_requestNextChannel());
    }
    if (_appStartDeferredForContactSync) {
      _appStartDeferredForContactSync = false;
      unawaited(_sendAppStart().catchError(_logTimerSendError));
    }
    unawaited(_replayUnknownSenderMessages());
    if (_deferQueuedContactMessagesUntilContacts) {
      unawaited(_processDeferredQueuedContactMessages());
    } else if (_pendingQueueSync) {
      _pendingQueueSync = false;
      unawaited(syncQueuedMessages(force: true));
    }
  }

  /// Clears the contact-sync follow-up state. Call on connection teardown.
  void _resetSyncFlowState() {
    _contactSyncWatchdog?.cancel();
    _contactSyncWatchdog = null;
    _appStartDeferredForContactSync = false;
    _unknownSenderMessageFrames.clear();
  }

  void _holdUnknownSenderMessage(Uint8List frame) {
    if (_unknownSenderMessageFrames.length >= _maxUnknownSenderMessageFrames) {
      _unknownSenderMessageFrames.removeAt(0);
      appLogger.warn(
        'Too many messages from unknown contacts; dropping the oldest',
        tag: 'Connector',
      );
    }
    _unknownSenderMessageFrames.add(Uint8List.fromList(frame));
  }

  /// Replays held unknown-sender messages exactly once. With
  /// [onlyResolvable], frames whose sender is still unknown stay held (a
  /// single CONTACT frame arrived); otherwise unresolved frames are dropped.
  Future<void> _replayUnknownSenderMessages({
    bool onlyResolvable = false,
  }) async {
    if (_unknownSenderMessageFrames.isEmpty) return;
    final ready = <Uint8List>[];
    _unknownSenderMessageFrames.removeWhere((frame) {
      if (onlyResolvable) {
        final prefix = _extractSenderPrefix(frame);
        if (prefix == null ||
            !_contacts.any((c) => _matchesPrefix(c.publicKey, prefix))) {
          return false;
        }
      }
      ready.add(frame);
      return true;
    });
    for (final frame in ready) {
      await _handleIncomingMessage(
        frame,
        alreadyAdvancedQueueSync: true,
        isUnknownSenderReplay: true,
      );
    }
  }

  /// Adds (or updates) a contact from a scanned/shared card on the radio and
  /// refreshes the contact list. Throws when the radio does not acknowledge.
  Future<void> addContactFromCard(ScannedContact card) async {
    final publicKey = card.publicKey;
    // Saved contacts first (their flags matter), then discovery-only records,
    // which still carry a known name worth preserving.
    final existing = publicKey == null
        ? null
        : allContactsUnfiltered
              .where(
                (contact) => contact.publicKeyHex == pubKeyToHex(publicKey),
              )
              .firstOrNull;
    final frame = buildContactQrFrame(
      card,
      existing: existing,
      pathHashByteWidth: pathHashByteWidth,
    );
    await sendFrame(frame, waitForGenericAck: true);
    if (publicKey != null) {
      final keyHex = pubKeyToHex(publicKey);
      if (!_contactAddedAt.containsKey(keyHex)) {
        _contactAddedAt[keyHex] = DateTime.now();
        await _contactAddedAtStore.save(_contactAddedAt);
      }
    }
    await refreshContacts();
  }

  Future<void> refreshContacts() async {
    await getContacts(preserveExisting: true);
  }

  Future<void> refreshContactsSinceLastmod() async {
    await getContacts(since: _latestContactLastmod(), preserveExisting: true);
  }

  Future<void> getContactByKey(Uint8List pubKey) async {
    if (!isConnected) return;
    await sendFrame(buildGetContactByKeyFrame(pubKey));
  }

  /// [replyTo] is stored with the message; [text] must already start with its
  /// [MessageReply.wirePrefix].
  Future<void> sendMessage(
    Contact contact,
    String text, {
    MessageReply? replyTo,
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
  }) async {
    if (!isConnected || text.isEmpty) return;

    final prepared = prepareContactOutbound(contact, text);
    final outboundBytes = utf8.encode(prepared.text);
    final maySplit = maxContactPayloadBytes(contact) > maxContactMessageBytes();
    final maxBytes = maySplit
        ? maxContactPayloadBytes(contact)
        : maxTextPayloadBytes;
    if (outboundBytes.length > maxBytes) {
      debugPrint(
        'sendMessage: dropping overlong message '
        '(${outboundBytes.length} > $maxBytes bytes)',
      );
      return;
    }
    final packets = maySplit
        ? MessageFragments.split(prepared.text, maxContactMessageBytes())!
        : [prepared.text];

    // Check if this is a reaction - apply locally with pending status and route through retry service
    final reactionInfo = ReactionHelper.parseReaction(text);
    if (reactionInfo != null) {
      appLogger.info('Sending reaction: ${reactionInfo.identifier()}');
      _conversations.putIfAbsent(contact.publicKeyHex, () => []);
      final messages = _conversations[contact.publicKeyHex]!;

      // No check for duplicates. If you want to do it again to resend, you can.
      final String reactionID = reactionInfo.identifier();
      _processedContactReactions.putIfAbsent(contact.publicKeyHex, () => {});
      _processedContactReactions[contact.publicKeyHex]!.add(reactionID);

      // Apply reaction locally with pending status
      _processOutgoingContactReaction(messages, reactionInfo, contact);
      _setReactionStatus(
        contact.publicKeyHex,
        reactionInfo,
        MessageStatus.pending,
      );
      _messageStore.saveMessages(contact.publicKeyHex, messages);
      notifyListeners();

      // Route through retry service (same as normal messages)
      // Don't use auto-rotation for reactions — just send directly
      if (_retryService != null) {
        _retryService!.sendMessageWithRetry(contact: contact, text: text);
      } else {
        final outboundText = prepareContactOutboundText(contact, text);
        await sendFrame(buildSendTextMsgFrame(contact.publicKey, outboundText));
      }
      return;
    }

    if (_retryService != null) {
      if (packets.length > 1) {
        _startingDmFragment = (
          bubbleId: null,
          bubbleText: text,
          packet: packets.first,
          next: packets.last,
        );
      }
      await _retryService!.sendMessageWithRetry(
        contact: contact,
        text: packets.length > 1 ? packets.first : text,
        replyTo: replyTo,
        originalText: originalText,
        translatedLanguageCode: translatedLanguageCode,
        translationModelId: translationModelId,
        isSmazCompressed: prepared.isSmazCompressed,
      );
    } else {
      // Fallback to old behavior if retry service not initialized
      final resolved = resolvePathSelection(contact);
      final message = Message.outgoing(
        contact.publicKey,
        text,
        replyTo: replyTo,
        pathLength: resolved.useFlood ? -1 : resolved.hopCount,
        pathBytes: Uint8List.fromList(resolved.pathBytes),
        originalText: originalText,
        translatedLanguageCode: translatedLanguageCode,
        translationModelId: translationModelId,
        isSmazCompressed: prepared.isSmazCompressed,
      );
      _addMessage(contact.publicKeyHex, message); // recipient as "sender"
      _emitDirectTextEvent(message);
      notifyListeners();
      for (final packet in packets) {
        await sendFrame(buildSendTextMsgFrame(contact.publicKey, packet));
      }
    }
  }

  /// [pathHashWidth] defaults to the width implied by [customPath], falling
  /// back to the radio's current mode (e.g. for zero-hop paths).
  Future<void> setContactPath(
    Contact contact,
    Uint8List customPath,
    int pathLen, {
    int? pathHashWidth,
  }) async {
    // Serialize path operations to prevent interleaved async calls from
    // leaving in-memory state inconsistent with the device.
    final prev = _pathOpLock;
    final completer = Completer<void>();
    _pathOpLock = completer.future;
    await prev;
    try {
      if (!isConnected || !_isKnownContact(contact)) return;

      final width =
          pathHashWidth ??
          (pathLen > 0 && customPath.length % pathLen == 0
              ? customPath.length ~/ pathLen
              : _pathHashByteWidth);
      final encodedPathLen = _encodePathLenForWidth(pathLen, customPath, width);
      if (encodedPathLen == null) {
        return;
      }
      await sendFrame(
        buildUpdateContactPathFrame(
          contact.publicKey,
          customPath,
          encodedPathLen,
          type: contact.type,
          flags: contact.flags,
          name: contact.name,
          lastAdvert: _deviceLastAdvert(contact),
        ),
      );
      // USB writes return instantly (no BLE flow control), so give the firmware
      // time to persist the path change before subsequent commands.
      if (_activeTransport == MeshCoreTransportType.usb) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      final idx = _contacts.indexWhere(
        (c) => c.publicKeyHex == contact.publicKeyHex,
      );
      if (idx != -1) {
        _contacts[idx] = _contacts[idx].copyWith(
          pathLength: pathLen,
          path: customPath,
          pathHashWidth: width,
        );
        notifyListeners();
      }
    } finally {
      completer.complete();
    }
  }

  /// Whether [contact] is still in the radio's contact list. The firmware's
  /// CMD_ADD_UPDATE_CONTACT adds unknown keys, so path/flag writes for a
  /// removed contact (e.g. a repeater screen still open after its old key was
  /// deleted) would re-create it on the radio.
  bool _isKnownContact(Contact contact) =>
      _contacts.any((c) => c.publicKeyHex == contact.publicKeyHex);

  /// The advert timestamp the firmware holds for [contact] (Contact.lastSeen
  /// is parsed from that field); the stored copy is freshest.
  DateTime _deviceLastAdvert(Contact contact) {
    for (final c in _contacts) {
      if (c.publicKeyHex == contact.publicKeyHex) return c.lastSeen;
    }
    return contact.lastSeen;
  }

  Future<void> setContactFlags(
    Contact contact, {
    bool? isFavorite,
    bool? teleBase,
    bool? teleLoc,
    bool? teleEnv,
  }) async {
    if (!isConnected || !_isKnownContact(contact)) return;
    final latestContact =
        await _fetchContactSnapshotFromDevice(contact.publicKey) ?? contact;
    int updatedFlags = isFavorite != null
        ? (isFavorite
              ? (latestContact.flags | contactFlagFavorite)
              : (latestContact.flags & ~contactFlagFavorite))
        : latestContact.flags;
    updatedFlags = teleBase != null
        ? (teleBase
              ? (updatedFlags | contactFlagTeleBase)
              : (updatedFlags & ~contactFlagTeleBase))
        : updatedFlags;
    updatedFlags = teleLoc != null
        ? (teleLoc
              ? (updatedFlags | contactFlagTeleLoc)
              : (updatedFlags & ~contactFlagTeleLoc))
        : updatedFlags;
    updatedFlags = teleEnv != null
        ? (teleEnv
              ? (updatedFlags | contactFlagTeleEnv)
              : (updatedFlags & ~contactFlagTeleEnv))
        : updatedFlags;

    final encodedPathLen = _encodePathLenForWidth(
      latestContact.pathLength,
      latestContact.path,
      latestContact.pathHashWidth,
    );
    if (encodedPathLen == null) return;
    await sendFrame(
      buildUpdateContactPathFrame(
        latestContact.publicKey,
        latestContact.path,
        encodedPathLen,
        type: latestContact.type,
        flags: updatedFlags,
        name: latestContact.name,
        lastAdvert: latestContact.lastSeen,
      ),
    );

    final index = _contacts.indexWhere(
      (c) => c.publicKeyHex == contact.publicKeyHex,
    );
    if (index >= 0) {
      _contacts[index] = _contacts[index].copyWith(
        type: latestContact.type,
        name: latestContact.name,
        pathLength: latestContact.pathLength,
        path: latestContact.path,
        pathHashWidth: latestContact.pathHashWidth,
        flags: updatedFlags,
      );
      notifyListeners();
      unawaited(_persistContacts());
    }
  }

  Future<Contact?> _fetchContactSnapshotFromDevice(
    Uint8List pubKey, {
    Duration timeout = const Duration(seconds: 3),
  }) async {
    if (!isConnected) return null;
    final expectedKeyHex = pubKeyToHex(pubKey);
    final completer = Completer<Contact?>();

    void finish(Contact? result) {
      if (!completer.isCompleted) {
        completer.complete(result);
      }
    }

    final subscription = receivedFrames.listen((frame) {
      if (frame.isEmpty || frame[0] != respCodeContact) return;
      final parsed = Contact.fromFrame(frame);
      if (parsed == null || parsed.publicKeyHex != expectedKeyHex) return;
      finish(parsed);
    });

    final timer = Timer(timeout, () => finish(null));
    try {
      await getContactByKey(pubKey);
      return await completer.future;
    } finally {
      timer.cancel();
      await subscription.cancel();
    }
  }

  /// Set path override for a contact (persists across contact refreshes)
  /// pathLen: -1 = force flood, null = auto (use device path), >= 0 = specific path
  Future<void> setPathOverride(
    Contact contact, {
    int? pathLen,
    Uint8List? pathBytes,
  }) async {
    appLogger.info(
      'setPathOverride called for ${contact.name}: pathLen=$pathLen, bytesLen=${pathBytes?.length ?? 0}',
      tag: 'Connector',
    );

    // Find contact in list
    final index = _contacts.indexWhere(
      (c) => c.publicKeyHex == contact.publicKeyHex,
    );
    if (index == -1) {
      appLogger.warn(
        'setPathOverride: Contact not found in list: ${contact.name}',
        tag: 'Connector',
      );
      return;
    }

    appLogger.info(
      'Found contact at index $index. Current override: ${_contacts[index].pathOverride}',
      tag: 'Connector',
    );

    if (pathLen != null &&
        pathLen >= 0 &&
        !_isPathLenValidForCurrentMode(pathLen, pathBytes ?? Uint8List(0))) {
      appLogger.warn(
        'setPathOverride: invalid path for ${contact.name}: '
        'pathLen=$pathLen, bytesLen=${pathBytes?.length ?? 0}, '
        'width=$_pathHashByteWidth',
        tag: 'Connector',
      );
      return;
    }

    // Update contact with new path override
    _contacts[index] = _contacts[index].copyWith(
      pathOverride: pathLen,
      pathOverrideBytes: pathBytes,
      clearPathOverride: pathLen == null, // Clear if pathLen is null
    );

    appLogger.info(
      'Updated contact. New override: ${_contacts[index].pathOverride}, bytesLen: ${_contacts[index].pathOverrideBytes?.length}',
      tag: 'Connector',
    );

    // Save to storage
    await _contactStore.saveContacts(_contacts);
    appLogger.info('Saved contacts to storage', tag: 'Connector');

    // Update any in-flight retries so they use the new path override
    _retryService?.updatePendingContact(_contacts[index]);

    // If setting a specific path (not flood, not auto), also sync with device
    if (pathLen != null && pathLen >= 0 && pathBytes != null) {
      appLogger.info('Sending path to device...', tag: 'Connector');
      await setContactPath(contact, pathBytes, pathLen);
      appLogger.info('Path sent to device', tag: 'Connector');
    }

    debugPrint(
      'Set path override for ${contact.name}: pathLen=$pathLen, bytes=${pathBytes?.length ?? 0}',
    );
    notifyListeners();
  }

  Future<PathSelection> preparePathForContactSend(Contact contact) async {
    PathSelection? autoSelection;
    final settings = _appSettingsService?.settings;
    final plan = SendAttemptPlan(
      directRetries:
          settings?.directRetries ?? SendAttemptPlan.defaultDirectRetries,
      floodRetries:
          settings?.floodRetries ?? SendAttemptPlan.defaultFloodRetries,
      rotateRoutes:
          settings?.autoRouteRotationEnabled == true &&
          contact.pathOverride == null,
    );
    if (plan.rotateRoutes) {
      autoSelection = _selectAutoPathForAttempt(
        contact.publicKeyHex,
        attemptIndex: 0,
        directRetries: plan.floodFromAttempt ?? (1 << 30),
      );
    }

    final resolved = resolvePathSelection(contact, selection: autoSelection);

    if (resolved.useFlood) {
      await clearContactPath(contact);
    } else {
      await setContactPath(
        contact,
        Uint8List.fromList(resolved.pathBytes),
        resolved.hopCount,
      );
    }

    return resolved;
  }

  void trackRepeaterAck({
    required Contact contact,
    required PathSelection selection,
    required String text,
    required int timestampSeconds,
    int attempt = 0,
  }) {
    final selfKey = _selfPublicKey;
    if (selfKey == null) return;
    // Use transformed text to match device's ACK hash computation
    final outboundText = prepareContactOutboundText(contact, text);
    final ackHash = MessageRetryService.computeExpectedAckHash(
      timestampSeconds,
      attempt,
      outboundText,
      selfKey,
    );
    final ackHashHex = ackHashToHex(ackHash);
    final messageBytes = utf8.encode(outboundText).length;
    _pendingRepeaterAcks[ackHashHex]?.timeout?.cancel();
    _pendingRepeaterAcks[ackHashHex] = _RepeaterAckContext(
      contactKeyHex: contact.publicKeyHex,
      selection: selection,
      pathLength: selection.useFlood ? -1 : selection.hopCount,
      messageBytes: messageBytes,
    );
  }

  void recordRepeaterPathResult(
    Contact contact,
    PathSelection selection,
    bool success,
    int? tripTimeMs,
  ) {
    _recordPathResult(contact.publicKeyHex, selection, success, tripTimeMs);
  }

  Future<bool> verifyContactPathOnDevice(
    Contact contact,
    Uint8List expectedPath, {
    Duration timeout = const Duration(seconds: 3),
  }) async {
    if (!isConnected) return false;

    final expectedLength = expectedPath.length;
    final completer = Completer<bool>();

    void finish(bool result) {
      if (!completer.isCompleted) {
        completer.complete(result);
      }
    }

    final subscription = receivedFrames.listen((frame) {
      if (frame.isEmpty || frame[0] != respCodeContact) return;
      final updated = Contact.fromFrame(frame);
      if (updated == null) return;
      if (updated.publicKeyHex != contact.publicKeyHex) return;
      final matchesLength = updated.path.length == expectedLength;
      final matchesBytes = _pathsEqual(updated.path, expectedPath);
      if (matchesLength && matchesBytes) {
        finish(true);
      }
    });

    final timer = Timer(timeout, () => finish(false));
    try {
      await getContactByKey(contact.publicKey);
      return await completer.future;
    } finally {
      await subscription.cancel();
      timer.cancel();
    }
  }

  /// Sends an own channel message again as a new message (new timestamp),
  /// so repeaters forward it even if they already saw the first copy.
  /// Uses the channel's current flood scope, like a normal send.
  Future<void> resendChannelMessage(
    Channel channel,
    ChannelMessage message,
  ) async {
    if (!message.isOutgoing) return;
    final replyToId = message.replyToMessageId;
    await sendChannelMessage(
      channel,
      message.fullText,
      originalText: message.originalText,
      translatedLanguageCode: message.translatedLanguageCode,
      translationModelId: message.translationModelId,
      replyTo: replyToId == null ? null : _findChannelMessageById(replyToId),
    );
  }

  Future<void> sendChannelMessage(
    Channel channel,
    String text, {
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
    String? region,
    ChannelMessage? replyTo,
  }) async {
    if (!isConnected || text.isEmpty) return;
    final sendScope = region ?? _channelSendScope(channel.index);
    // Label only: with no app scope the radio applies its own default
    // (and "no region" cannot force unscoped below ver 12).
    final radioDefaultApplies =
        sendScope.isEmpty ||
        (sendScope == kUnscopedRegion && !supportsExplicitUnscopedFlood);
    final sendRegion = radioDefaultApplies
        ? (_defaultFloodScopeName ?? '')
        : (sendScope == kUnscopedRegion ? '' : sendScope);

    // Check if this is a reaction - if so, process it immediately instead of adding as a message
    final reactionInfo = ReactionHelper.parseReaction(text);
    if (reactionInfo != null) {
      reactionInfo.senderName = selfName;
      final slot = _canonicalSlot(channel.index);
      // Check if we've already processed this reaction
      _processedChannelReactions.putIfAbsent(slot, () => {});
      final reactionIdentifier = reactionInfo.identifier();

      // Maybe we should allow resending. Recipients can drop duplicates.
      if (_processedChannelReactions[slot]!.contains(reactionIdentifier)) {
        // Already processed, don't process again
        return;
      }

      // Get the in-memory messages list (same as _addChannelMessage uses)
      _channelMessages.putIfAbsent(slot, () => []);
      final messages = _channelMessages[slot]!;

      // Process reaction locally to update the UI immediately
      appLogger.info('Adding sent channel reaction, id: $reactionIdentifier');
      final reactionApplied = _processReaction(messages, reactionInfo);
      if (reactionApplied) {
        await _saveChannelMessages(slot, messages);

        // Mark this reaction as processed
        _processedChannelReactions[slot]!.add(reactionIdentifier);

        notifyListeners();

        // Send the reaction to the device (don't add as a visible message)
        final reactionQueueId = _nextReactionSendQueueId();
        _pendingChannelSentQueue.add(reactionQueueId);
        try {
          await _runScopedChannelSend(() async {
            await _waitForRadioQuiet(lastInboundRxTime: _lastChannelMsgRxTime);
            await _sendFrameAndWaitForCommandAck(
              buildSendChannelTextMsgFrame(channel.index, text),
              channelSendQueueId: reactionQueueId,
            );
          }, region: _channelSendScope(channel.index));
        } catch (_) {
          // e.g. SET_FLOOD_SCOPE rejected or timed out: nothing was sent.
          _pendingChannelSentQueue.remove(reactionQueueId);
          rethrow;
        }
        return;
      }
      // It looks like a reaction, but we did not find its target, so
      // we continue to process it normally.
    }

    final prepared = prepareChannelOutbound(channel.index, text);
    final packetBytes = maxChannelMessageBytes(selfName);
    final packets = maxChannelPayloadBytes(channel.index) > packetBytes
        ? MessageFragments.split(prepared.text, packetBytes)
        : [prepared.text];
    if (packets == null) {
      debugPrint('sendChannelMessage: dropping message over two packets');
      return;
    }
    final message = ChannelMessage.outgoing(
      text,
      _selfName ?? 'Me',
      channel.index,
      originalText: originalText,
      translatedLanguageCode: translatedLanguageCode,
      translationModelId: translationModelId,
      region: sendRegion,
      replyTo: replyTo,
      isSmazCompressed: prepared.isSmazCompressed,
    );
    _addChannelMessage(channel.index, message);
    _emitChannelTextEvent(message);
    _pendingChannelSentQueue.add(message.messageId);
    notifyListeners();

    if (packets.length > 1) {
      _fragments.rememberSent(
        conversation: _messageFilterChannelIdForSlot(channel.index),
        sender: message.senderName,
        packets: packets,
        timestamp: message.timestamp,
      );
    }
    // Resends reuse the timestamp, so they are the same packet: repeaters
    // that already forwarded it drop the copy and recipients see it once.
    Future<void> transmit({bool isResend = false}) =>
        _runScopedChannelSend(() async {
          for (final packet in packets) {
            await _waitForRadioQuiet(lastInboundRxTime: _lastChannelMsgRxTime);
            await _sendFrameAndWaitForCommandAck(
              buildSendChannelTextMsgFrame(
                channel.index,
                packet,
                timestamp: message.timestamp.millisecondsSinceEpoch ~/ 1000,
              ),
              // The last packet's OK marks the message sent.
              channelSendQueueId: isResend || packet != packets.last
                  ? null
                  : message.messageId,
            );
          }
        }, region: sendScope);
    try {
      await transmit();
    } catch (_) {
      // A failed or timed-out SET_FLOOD_SCOPE (or text send) means no OK/ERR
      // will resolve this message, so fail it here instead of leaving it
      // pending forever.
      _pendingChannelSentQueue.remove(message.messageId);
      _markPendingChannelMessageFailedById(message.messageId);
      rethrow;
    }

    final settings = _appSettingsService?.settings;
    // Two-packet messages are sent once, to keep them off the air.
    if (settings != null &&
        settings.channelMinHopsEnabled &&
        packets.length == 1) {
      unawaited(
        _resendUntilMinHops(
          message.messageId,
          () => transmit(isResend: true),
          minHops: settings.channelMinHops,
          maxResends: settings.channelMinHopsRetries,
        ),
      );
    }
  }

  /// How long to listen for a channel message to come back through the mesh
  /// before resending it.
  static const Duration _channelHopCheckDelay = Duration(seconds: 30);

  /// Resends a channel message until one of its echoes has travelled through
  /// at least [minHops] repeaters, then gives up and marks it failed.
  Future<void> _resendUntilMinHops(
    String messageId,
    Future<void> Function() resend, {
    required int minHops,
    required int maxResends,
  }) async {
    _channelHopChecks[messageId] = (resends: 0, maxResends: maxResends);
    notifyListeners();
    var hops = 0;
    try {
      for (var attempt = 0; ; attempt++) {
        await Future<void>.delayed(_channelHopCheckDelay);
        final message = _findChannelMessageById(messageId);
        if (message == null) return;
        if (message.status == ChannelMessageStatus.failed) return;
        hops = message.pathLength ?? 0;
        // Read live so toggling the setting mid-resend takes effect.
        final countRepeaters =
            _appSettingsService?.settings.channelMinHopsCountRepeaters ?? false;
        if (channelResendSatisfied(
          message,
          minHops: minHops,
          countDistinctRepeaters: countRepeaters,
          selfPublicKey: _selfPublicKey,
        )) {
          _appDebugLogService?.info(
            hops >= minHops
                ? 'Channel message reached $hops hops after $attempt resends'
                : 'Channel message heard via ${distinctFirstHopRepeaters(message, selfPublicKey: _selfPublicKey).length} '
                      'first-hop repeaters after $attempt resends',
            tag: 'Channel resend',
          );
          return;
        }
        if (attempt >= maxResends || !isConnected) break;
        _appDebugLogService?.info(
          'Heard at $hops of $minHops hops; resending '
          '(${attempt + 1} of $maxResends)',
          tag: 'Channel resend',
        );
        _channelHopChecks[messageId] = (
          resends: attempt + 1,
          maxResends: maxResends,
        );
        notifyListeners();
        try {
          await resend();
        } catch (e) {
          _appDebugLogService?.warn(
            'Channel resend failed: $e',
            tag: 'Channel resend',
          );
          break;
        }
      }
      _appDebugLogService?.warn(
        'Channel message only heard at $hops of $minHops hops; giving up',
        tag: 'Channel resend',
      );
      // It was sent and may well have travelled further than we can hear, so
      // this is a warning, not a failure.
      _channelHopShortfalls[messageId] = (hops: hops, required: minHops);
    } finally {
      _channelHopChecks.remove(messageId);
      notifyListeners();
    }
  }

  final Map<String, ({int resends, int maxResends})> _channelHopChecks = {};
  final Map<String, ({int hops, int required})> _channelHopShortfalls = {};

  /// Set when resending gave up before hearing the message through enough
  /// repeaters. Kept for this session only.
  ({int hops, int required})? channelHopShortfall(String messageId) =>
      _channelHopShortfalls[messageId];

  /// Resend progress for a channel message still waiting to travel far
  /// enough, or null when it is not being watched.
  ({int resends, int maxResends})? channelResendProgress(String messageId) =>
      _channelHopChecks[messageId];

  ChannelMessage? _findChannelMessageById(String messageId) {
    for (final messages in _channelMessages.values) {
      for (int i = messages.length - 1; i >= 0; i--) {
        if (messages[i].messageId == messageId) return messages[i];
      }
    }
    return null;
  }

  /// Minimum companion firmware version code whose CMD_SEND_CHANNEL_DATA (62)
  /// / RESP_CODE_CHANNEL_DATA_RECV (27) layout matches ours (v1.15.0, ver 11).
  static const int _minFirmwareVerCodeForChannelData = 11;

  /// True when the connected device can send/receive GRP_DATA blobs.
  bool get supportsChannelData =>
      isConnected &&
      (_firmwareVerCode ?? 0) >= _minFirmwareVerCodeForChannelData;

  /// Sends one image's chunk [blobs] as GRP_DATA packets on [channelIndex],
  /// strictly sequentially, inside a single scoped-send scope for the whole
  /// image (the flood scope is global, so re-entering it per chunk would let
  /// another channel's send interleave mid-image).
  ///
  /// [onProgress] fires after each chunk is acked, so the UI can show
  /// "sending 2 of 3".
  ///
  /// IMPORTANT: the command ACK only proves the firmware accepted the blob and
  /// queued a packet to the radio. It says nothing about transmission or
  /// delivery — GRP_DATA is unacknowledged flood traffic, there is no
  /// PUSH_CODE_SEND_CONFIRMED for it, and a chunk may still be lost on air.
  /// That is what the XOR parity chunk is for, and why repeater echoes are
  /// counted afterwards ([ownImageEchoes]). With [repairUnheardChunks], chunks
  /// no repeater echoed are resent once (see [_repairUnheardImageChunks]).
  ///
  /// Returns false when the transport is unavailable (disconnected or firmware
  /// too old); throws whatever [_sendFrameAndWaitForCommandAck] throws, i.e.
  /// Exception('Command failed with error code N') where N is 1
  /// (unsupported command), 2 (bad channel index), 3 (packet pool full, worth
  /// retrying) or 6 (illegal arg — blob too long or bad data type), or a
  /// TimeoutException after _commandAckTimeout.
  Future<bool> sendImageChunks(
    List<Uint8List> blobs, {
    required int channelIndex,
    required Duration interChunkDelay,
    void Function(int sent, int total)? onProgress,
    bool repairUnheardChunks = true,
  }) async {
    if (blobs.isEmpty) return false;
    if (!supportsChannelData) return false;
    final header = parseImageChunkHeader(blobs.first);
    final key = header == null ? null : (channelIndex, header.imgId);
    if (key != null && repairUnheardChunks) {
      // Index == chunk index: data chunks first, the parity chunk (index ==
      // total) last, so blobs.length slots cover every chunk we send.
      _ownImageEchoes.remove(key);
      _ownImageEchoes[key] = List<int>.filled(blobs.length, 0);
      while (_ownImageEchoes.length > _maxTrackedOwnImages) {
        _ownImageEchoes.remove(_ownImageEchoes.keys.first);
      }
    }
    final startedAt = DateTime.now();
    final sentAll = await _transmitImageBlobs(
      blobs,
      channelIndex: channelIndex,
      interChunkDelay: interChunkDelay,
      onProgress: onProgress,
    );
    if (sentAll && key != null && repairUnheardChunks) {
      unawaited(
        _repairUnheardImageChunks(
          key,
          blobs,
          interChunkDelay: interChunkDelay,
          startedAt: startedAt,
        ),
      );
    }
    return sentAll;
  }

  /// Sends one application [payload] as a GRP_DATA packet on [channelIndex]
  /// with the given [dataType], flooded on the channel's region scope or on
  /// [region] when given (for this datagram only).
  ///
  /// This is the general form of [sendImageChunks]: [dataType] selects the
  /// application namespace and [payload] is opaque to the radio. Like
  /// [sendImageChunks] the command ACK only means the radio queued the packet;
  /// GRP_DATA is never acknowledged end to end. A sent datagram is emitted on
  /// [meshEvents] flagged `outgoing`.
  ///
  /// Returns false when the transport is unavailable (disconnected, firmware
  /// too old), the payload is empty or larger than [kMaxChannelDataPayload],
  /// or [dataType] is outside 1..0xFFFF. Throws like
  /// [_sendFrameAndWaitForCommandAck].
  Future<bool> sendChannelData({
    required int channelIndex,
    required int dataType,
    required Uint8List payload,
    String? region,
  }) async {
    if (!supportsChannelData) return false;
    if (payload.isEmpty || payload.length > kMaxChannelDataPayload) {
      return false;
    }
    if (dataType <= 0 || dataType > 0xFFFF) return false;
    var sent = false;
    await _runScopedChannelSend(() async {
      if (!isConnected) return;
      await _waitForRadioQuiet(lastInboundRxTime: _lastChannelMsgRxTime);
      await _sendFrameAndWaitForCommandAck(
        buildSendChannelDataFrame(
          channelIndex: channelIndex,
          dataType: dataType,
          payload: payload,
          pathLen: outPathUnknown,
        ),
      );
      sent = true;
    }, region: region ?? _channelSendScope(channelIndex));
    if (!sent) return false;
    _emitChannelData(
      ParsedChannelData(
        snrRaw: 0,
        channelIndex: channelIndex,
        pathLenByte: outPathUnknown,
        dataType: dataType,
        payload: payload,
      ),
      outgoing: true,
    );
    return true;
  }

  /// Sends one MCOimg application payload as a single GRP_DATA packet on
  /// [channelIndex] using the registered MCO Advanced data type `0x0120`.
  ///
  /// The command ACK only means the radio queued the packet; GRP_DATA is never
  /// acknowledged end to end. Exactly one packet is emitted — no fragmentation,
  /// parity or marker message.
  Future<bool> sendMcoimgChannelData({
    required int channelIndex,
    required Uint8List payload,
  }) {
    return sendChannelData(
      channelIndex: channelIndex,
      dataType: mcoimgAppDataType,
      payload: payload,
    );
  }

  Future<bool> _transmitImageBlobs(
    List<Uint8List> blobs, {
    required int channelIndex,
    required Duration interChunkDelay,
    void Function(int sent, int total)? onProgress,
  }) async {
    // `return` inside the scoped callback only exits the callback, so a
    // disconnect mid-send used to fall through to `return true` below and the
    // caller would record a complete outgoing image and tell the user "sent"
    // after transmitting a prefix of the chunks. Track it explicitly.
    var sentAll = true;
    await _runScopedChannelSend(() async {
      for (var i = 0; i < blobs.length; i++) {
        if (!isConnected) {
          sentAll = false;
          return;
        }
        if (i > 0) await Future<void>.delayed(interChunkDelay);
        // Same collision avoidance as every other channel send. On a quiet mesh
        // this returns almost immediately; interChunkDelay is what actually
        // paces the chunks so we do not talk over our own previous packet.
        await _waitForRadioQuiet(lastInboundRxTime: _lastChannelMsgRxTime);
        await _sendFrameAndWaitForCommandAck(
          buildSendChannelDataFrame(
            channelIndex: channelIndex,
            dataType: dataTypeAeicImage,
            payload: blobs[i],
            pathLen: outPathUnknown, // 0xFF => flood
          ),
        );
        onProgress?.call(i + 1, blobs.length);
      }
    }, region: _channelSendScope(channelIndex));
    return sentAll;
  }

  // ---- repeater echoes of our own image chunks -------------------------------
  //
  // GRP_DATA is never acknowledged. What we can observe is a repeater
  // re-flooding one of our chunks: the radio reports it in the raw RX log, the
  // same way repeats of channel text are counted. A chunk nobody echoed while
  // other chunks of the same image were echoed was most likely lost, so it is
  // sent once more.

  /// How long to listen for echoes after the last chunk before repairing.
  static const Duration _imageEchoWait = Duration(seconds: 15);

  /// Receivers drop a partial image [kImageReassemblyTtl] after its first
  /// chunk. A repair that cannot land well inside that window is skipped.
  static const Duration _imageRepairDeadline = Duration(seconds: 45);

  static const int _maxTrackedOwnImages = 16;

  final Map<(int, int), List<int>> _ownImageEchoes = {};
  final Set<(int, int)> _imageRepairsInFlight = {};

  /// Repeater echoes heard for each chunk of one of our own images sent this
  /// session (data chunks, then the parity chunk), or null if not tracked.
  List<int>? ownImageEchoes(int channelIndex, int imgId) {
    final echoes = _ownImageEchoes[(channelIndex, imgId)];
    return echoes == null ? null : List<int>.unmodifiable(echoes);
  }

  /// Non-null while unheard chunks of that image are being resent.
  ({int resends, int maxResends})? imageResendProgress(
    int channelIndex,
    int imgId,
  ) => _imageRepairsInFlight.contains((channelIndex, imgId))
      ? (resends: 1, maxResends: 1)
      : null;

  /// A GRP_DATA packet from the raw RX log. Other people's images arrive
  /// already decrypted through RESP_CODE_CHANNEL_DATA_RECV; here we only look
  /// for repeaters re-flooding one of our own chunks.
  void _handleImageEcho(RawPacket packet) {
    final self = senderPrefixFromKey(_selfPublicKey);
    if (self == null || packet.payload.length < 2) return;
    final channelHash = packet.payload[0];
    final encrypted = Uint8List.fromList(packet.payload.sublist(1));
    final channels = _channels.isNotEmpty ? _channels : _cachedChannels;
    for (final channel in channels) {
      if (channel.isEmpty) continue;
      if (_computeChannelHash(channel.psk) != channelHash) continue;
      // Null unless the MAC matches this channel's key.
      final plain = _decryptPayload(channel.psk, encrypted);
      if (plain == null || plain.length < 3) continue;
      // Plaintext: data_type (uint16 LE), data_len, blob (padded to 16).
      final dataType = plain[0] | (plain[1] << 8);
      final length = plain[2];
      if (dataType != dataTypeAeicImage || plain.length < 3 + length) return;
      final header = parseImageChunkHeader(
        Uint8List.sublistView(plain, 3, 3 + length),
      );
      if (header == null || header.senderPrefix != self) return;
      final channelId = channel.storageId;
      final slot = _channelMapConfirmed && channelId != null
          ? _slotForChannelId(channelId)
          : channel.index;
      if (slot == null) return;
      _recordOwnImageEcho(slot, header);
      return;
    }
  }

  void _recordOwnImageEcho(int slot, ImageChunkHeader header) {
    final echoes = _ownImageEchoes[(slot, header.imgId)];
    if (echoes == null || header.index >= echoes.length) return;
    echoes[header.index]++;
    unawaited(
      _receivedImageStore?.setOutgoingEchoes(
        channelIndex: slot,
        senderPrefix: header.senderPrefix,
        imgId: header.imgId,
        echoes: List<int>.of(echoes),
      ),
    );
    notifyListeners();
  }

  /// One repair round: resend the chunks no repeater was heard echoing, but
  /// only when some other chunk of the image was echoed. With no echo at all
  /// we cannot tell a lost image from a sender with no repeater in earshot,
  /// and resending would double every such user's airtime for nothing.
  ///
  /// The resent chunk is byte-identical, so a repeater that did forward it
  /// (and we just missed the echo) drops the copy as already seen. Receivers
  /// missing it merge it into the image they are still holding.
  Future<void> _repairUnheardImageChunks(
    (int, int) key,
    List<Uint8List> blobs, {
    required Duration interChunkDelay,
    required DateTime startedAt,
  }) async {
    await Future<void>.delayed(_imageEchoWait);
    final echoes = _ownImageEchoes[key];
    if (echoes == null || echoes.length != blobs.length || !isConnected) {
      return;
    }
    final unheard = <Uint8List>[
      for (var i = 0; i < blobs.length; i++)
        if (echoes[i] == 0) blobs[i],
    ];
    if (unheard.isEmpty || unheard.length == blobs.length) return;
    if (DateTime.now().difference(startedAt) > _imageRepairDeadline) {
      _appDebugLogService?.info(
        'Image ${key.$2}: ${unheard.length} chunk(s) unheard, too late to '
        'resend before receivers give up',
        tag: 'Image resend',
      );
      return;
    }
    _appDebugLogService?.info(
      'Image ${key.$2}: resending ${unheard.length} of ${blobs.length} '
      'chunk(s) no repeater echoed',
      tag: 'Image resend',
    );
    _imageRepairsInFlight.add(key);
    notifyListeners();
    try {
      await _transmitImageBlobs(
        unheard,
        channelIndex: key.$1,
        interChunkDelay: interChunkDelay,
      );
    } catch (e) {
      _appDebugLogService?.warn('Image resend failed: $e', tag: 'Image resend');
    } finally {
      _imageRepairsInFlight.remove(key);
      notifyListeners();
    }
  }

  void _emitMeshEvent(MeshEvent event) {
    if (!_meshEventController.isClosed) _meshEventController.add(event);
  }

  void _emitChannelTextEvent(ChannelMessage message) {
    final index = message.channelIndex;
    if (index == null) return;
    _emitMeshEvent(
      ChannelTextEvent(
        channelIndex: index,
        channelName: _channelNameForIndex(index),
        senderName: message.senderName,
        senderKeyHex: message.senderKey == null
            ? null
            : pubKeyToHex(message.senderKey!),
        text: message.text,
        sentAt: message.timestamp,
        messageId: message.messageId,
        outgoing: message.isOutgoing,
        receivedAt: DateTime.now(),
      ),
    );
  }

  void _emitDirectTextEvent(Message message) {
    final keyHex = pubKeyToHex(message.senderKey);
    _emitMeshEvent(
      DirectTextEvent(
        pubkeyHex: keyHex,
        name: getContactByPubKeyHex(keyHex)?.name,
        text: message.text,
        sentAt: message.timestamp,
        messageId: message.messageId,
        outgoing: message.isOutgoing,
        receivedAt: DateTime.now(),
      ),
    );
  }

  void _emitChannelData(ParsedChannelData parsed, {required bool outgoing}) {
    _emitMeshEvent(
      ChannelDataEvent(
        channelIndex: parsed.channelIndex,
        channelName: _channelNameForIndex(parsed.channelIndex),
        dataType: parsed.dataType,
        payload: parsed.payload,
        snrRaw: parsed.snrRaw,
        hops: outgoing ? null : parsed.hopCount,
        outgoing: outgoing,
        receivedAt: DateTime.now(),
      ),
    );
  }

  String _channelNameForIndex(int index) {
    for (final channel in _channels) {
      if (channel.index == index) return channel.name;
    }
    for (final channel in _cachedChannels) {
      if (channel.index == index) return channel.name;
    }
    return '';
  }

  Future<void> _runScopedChannelSend(
    Future<void> Function() action, {
    required String region,
  }) async {
    final prev = _channelScopedSendLock;
    final completer = Completer<void>();
    _channelScopedSendLock = completer.future;
    await prev;

    try {
      // Only touch the global flood scope for region-scoped channels. Plain
      // channels send exactly as before, which also stays compatible with
      // firmware that predates CMD_SET_FLOOD_SCOPE. The lock is still held so an
      // unscoped send can't interleave with (and inherit the scope of) a
      // concurrent scoped send.
      // "No region" can only override the radio's default scope on ver 12+;
      // older firmware sends it like any unscoped channel.
      final forceUnscoped =
          region == kUnscopedRegion && supportsExplicitUnscopedFlood;
      if (region.isEmpty || (region == kUnscopedRegion && !forceUnscoped)) {
        await action();
        return;
      }
      await _sendFrameAndWaitForCommandAck(
        forceUnscoped
            ? buildSetFloodScopeUnscopedFrame()
            : buildSetFloodScopeFrame(region),
      );
      try {
        await action();
      } finally {
        if (isConnected) {
          await _sendFrameAndWaitForCommandAck(buildSetFloodScopeFrame(''));
        }
      }
    } finally {
      completer.complete();
    }
  }

  // Sends [data] and resolves once the device replies to this command.
  // SET_FLOOD_SCOPE, CMD_SEND_CHANNEL_DATA and CMD_SEND_CHANNEL_TXT_MSG all
  // reply with RESP_CODE_OK or an ERR (the firmware never sends RESP_CODE_SENT
  // for channel sends). Replies are attributed through the generic-ack queue
  // (see [_handleOk] and [_handleErrorFrame]) so an OK/ERR produced by another
  // in-flight command cannot complete it.
  // Waiting for the text send's reply before the scope is reset guarantees
  // the firmware has already built the packet with the active scope.
  Future<void> _sendFrameAndWaitForCommandAck(
    Uint8List data, {
    String? channelSendQueueId,
  }) {
    return sendFrame(
      data,
      channelSendQueueId: channelSendQueueId,
      waitForGenericAck: true,
    );
  }

  Future<void> removeContact(
    Contact contact, {
    bool keepMessages = false,
  }) async {
    if (!isConnected) return;

    // Only drop the contact locally once the radio confirms; otherwise the
    // next contact sync restores it. ERR means the radio does not have it.
    await _removeContactOnRadio(contact);
    _forgetRemovedContact(contact, keepMessages: keepMessages);
  }

  /// Asks the radio to drop [contact]. A missing contact is already gone.
  Future<void> _removeContactOnRadio(
    Contact contact, {
    bool logMissing = true,
  }) async {
    try {
      await sendFrame(
        buildRemoveContactFrame(contact.publicKey),
        waitForGenericAck: true,
      );
    } on FirmwareCommandException catch (e) {
      if (!logMissing) return;
      _appDebugLogService?.warn(
        'Radio has no contact ${contact.publicKeyHex.substring(0, 8)} '
        '(error ${e.errCode}); removing it locally',
        tag: 'Connector',
      );
    }
  }

  /// Drops [contact] from the app the same way [removeContact] does once the
  /// radio has accepted the removal.
  void _forgetRemovedContact(Contact contact, {bool keepMessages = false}) {
    _handleDiscovery(
      contact,
      contact.rawPacket ?? Uint8List(0),
      noNotify: true,
    );
    _contactsStorageFull = false;
    _dropContactFromLists(contact.publicKeyHex);
    _knownContactKeys.remove(contact.publicKeyHex);
    if (_contactAddedAt.remove(contact.publicKeyHex) != null) {
      unawaited(_contactAddedAtStore.save(_contactAddedAt));
    }
    unawaited(updateKnownDiscovered());
    unawaited(_persistContacts());
    _conversations.remove(contact.publicKeyHex);
    _loadedConversationKeys.remove(contact.publicKeyHex);
    _messageStore.forgetArchive(contact.publicKeyHex);
    _dropContactUnreadCount(contact.publicKeyHex);
    if (!keepMessages) {
      _messageStore.clearMessages(contact.publicKeyHex);
      // Its saved telemetry replies go with its chat history. Not for a
      // contact with the radio's own key, which shares the radio's record.
      if (storageKeyHex.isNotEmpty &&
          !listEquals(contact.publicKey, _selfPublicKey)) {
        unawaited(
          TelemetryHistoryStore(
            radioKeyHex: storageKeyHex,
            nodeKeyHex: contact.publicKeyHex,
          ).remove(),
        );
      }
    }
    notifyListeners();
  }

  /// Requests the full contact list and waits until the radio finishes it.
  Future<void> refreshContactsFromRadio() async {
    final refreshed = Completer<void>();
    void checkComplete() {
      if (hasLoadedContacts && !isLoadingContacts && !refreshed.isCompleted) {
        refreshed.complete();
      }
    }

    addListener(checkComplete);
    try {
      await getContacts();
      checkComplete();
      await refreshed.future.timeout(const Duration(seconds: 30));
    } finally {
      removeListener(checkComplete);
    }
  }

  /// Removes every contact stored on the radio.
  ///
  /// Refreshes the list first, then sends a remove for each contact. A
  /// contact the radio no longer has ([FirmwareCommandException]) is ignored.
  /// Local messages and lists stay, so backup restore can replace the radio's
  /// contacts without wiping history. Returns how many contacts were cleared.
  Future<int> clearRadioContacts() =>
      _removeEveryRadioContact(forgetLocally: false);

  /// Removes every contact on the radio and the app's local state for each,
  /// the same way [removeContact] does, then reloads the list. Returns how
  /// many contacts were removed. Zero when the radio is offline.
  Future<int> deleteAllContacts() async {
    if (!isConnected) return 0;
    _isDeletingAllContacts = true;
    _deleteAllContactsDone = 0;
    _deleteAllContactsTotal = 0;
    notifyListeners();
    try {
      final removed = await _removeEveryRadioContact(forgetLocally: true);
      if (isConnected) await refreshContactsFromRadio();
      return removed;
    } finally {
      _isDeletingAllContacts = false;
      _deleteAllContactsDone = 0;
      _deleteAllContactsTotal = 0;
      notifyListeners();
    }
  }

  Future<int> _removeEveryRadioContact({required bool forgetLocally}) async {
    await refreshContactsFromRadio();
    final snapshot = List<Contact>.of(_contacts);
    if (forgetLocally) {
      _deleteAllContactsTotal = snapshot.length;
      _deleteAllContactsDone = 0;
      notifyListeners();
    }
    for (var i = 0; i < snapshot.length; i++) {
      final contact = snapshot[i];
      await _removeContactOnRadio(contact, logMissing: forgetLocally);
      if (!forgetLocally) continue;
      _deleteAllContactsDone = i + 1;
      _forgetRemovedContact(contact);
    }
    return snapshot.length;
  }

  Future<void> updateKnownDiscovered() async {
    if (!isConnected) return;
    for (int i = 0; i < _discoveredContacts.length; i++) {
      _discoveredContacts[i] = _discoveredContacts[i].copyWith(
        isActive: _knownContactKeys.contains(
          _discoveredContacts[i].publicKeyHex,
        ),
      );
    }
    _scheduleDiscoveredContactsPersist();
    notifyListeners();
  }

  Future<void> removeDiscoveredContact(Contact contact) async {
    if (!isConnected) return;
    _discoveredContacts.removeWhere(
      (c) => c.publicKeyHex == contact.publicKeyHex,
    );
    _scheduleDiscoveredContactsPersist();
    notifyListeners();
  }

  /// Broadcasts a zero-hop DISCOVER_REQ and emits each distinct node that
  /// answers with our tag until [timeout]. Repeaters reply after a random
  /// delay, and firmware rate-limits replies, so the window stays generous.
  Stream<NodeDiscoverResponse> discoverNearbyNodes({
    int typeMask = nodeDiscoverScanTypeMask,
    Duration timeout = const Duration(seconds: 12),
  }) {
    late final StreamController<NodeDiscoverResponse> controller;
    StreamSubscription<Uint8List>? subscription;
    Timer? timer;
    final seenKeys = <String>{};
    final tag = math.Random.secure().nextInt(0xFFFFFFFF) + 1;
    final selfKeyHex = selfPublicKeyHex;

    Future<void> close() async {
      timer?.cancel();
      await subscription?.cancel();
      if (!controller.isClosed) await controller.close();
    }

    controller = StreamController<NodeDiscoverResponse>(
      onListen: () async {
        if (!isConnected || !supportsNodeDiscover) {
          await close();
          return;
        }
        subscription = receivedFrames.listen((frame) {
          final response = parseNodeDiscoverResponse(frame);
          if (response == null || response.tag != tag) return;
          final keyHex = response.publicKeyHex;
          if (selfKeyHex.isNotEmpty && selfKeyHex.startsWith(keyHex)) return;
          // Scans ask for full keys.
          if (response.hasFullKey) _scanHeardAt[keyHex] = DateTime.now();
          if (!seenKeys.add(keyHex)) return;
          // Heard with no repeater in between, like its own advert.
          if (response.hasFullKey &&
              (response.nodeType == advTypeRepeater ||
                  response.nodeType == advTypeRoom)) {
            final isNew = heardRepeaters.record(
              idHex: keyHex.toUpperCase(),
              snr: response.snr,
            );
            if (isNew) notifyListeners();
          }
          if (!controller.isClosed) controller.add(response);
        });
        try {
          await sendFrame(
            buildSendControlDataFrame(
              buildDiscoveryRequestPayload(tag, typeMask: typeMask),
            ),
          );
        } catch (e) {
          if (!controller.isClosed) controller.addError(e);
          await close();
          return;
        }
        timer = Timer(timeout, () => unawaited(close()));
      },
      onCancel: close,
    );
    return controller.stream;
  }

  /// The best-known contact for a scan response: an existing contact or a
  /// discovered advert with the same key, else a placeholder built from the
  /// response (direct neighbour; firmware fills the name on its next advert).
  Contact contactForDiscoverResponse(NodeDiscoverResponse response) {
    final keyHex = response.publicKeyHex;
    for (final contact in [..._contacts, ..._discoveredContacts]) {
      if (contact.publicKeyHex.startsWith(keyHex)) return contact;
    }
    return Contact(
      publicKey: response.publicKey,
      name: keyHex.substring(0, math.min(8, keyHex.length)).toUpperCase(),
      type: response.nodeType,
      pathLength: 0,
      path: Uint8List(0),
      lastSeen: DateTime.now(),
      isActive: false,
    );
  }

  Future<bool> importDiscoveredContact(Contact contact) async {
    if (!isConnected) return false;

    // Manual saves must bypass the firmware's auto-add discovery policy.
    // CMD_IMPORT_CONTACT replays an advert and may remain discovery-only.
    final encodedPathLen = _encodePathLenForWidth(
      contact.pathLength,
      contact.path,
      contact.pathHashWidth,
    );
    if (encodedPathLen == null) return false;
    await sendFrame(
      buildUpdateContactPathFrame(
        contact.publicKey,
        contact.path,
        encodedPathLen,
        type: contact.type,
        flags: contact.flags,
        name: contact.name,
        lat: contact.latitude,
        lon: contact.longitude,
        lastAdvert: contact.lastSeen,
        // No lastModified: the radio then stamps its own clock. Sending the
        // (often old) advert time made the new contact the "oldest" one, so
        // with overwrite-oldest on a full table the next add evicted it.
      ),
      waitForGenericAck: true,
    );

    // Update the discovered contact to mark it as active (imported)
    final discoveredIndex = _discoveredContacts.indexWhere(
      (c) => c.publicKeyHex == contact.publicKeyHex,
    );
    if (discoveredIndex >= 0) {
      _discoveredContacts[discoveredIndex] =
          _discoveredContacts[discoveredIndex].copyWith(isActive: true);
    }

    _handleContactAdvert(
      Contact(
        publicKey: contact.publicKey,
        name: contact.name,
        type: contact.type,
        pathLength: contact.pathLength,
        path: contact.path,
        pathHashWidth: contact.pathHashWidth,
        latitude: contact.latitude,
        longitude: contact.longitude,
        lastSeen: contact.lastSeen,
        flags: contact.flags,
      ),
    );
    notifyListeners();
    _scheduleDiscoveredContactsPersist();
    return true;
  }

  Future<void> clearContactPath(Contact contact) async {
    // Serialize path operations to prevent interleaved async calls.
    final prev = _pathOpLock;
    final completer = Completer<void>();
    _pathOpLock = completer.future;
    await prev;
    try {
      if (!isConnected) return;

      await sendFrame(buildResetPathFrame(contact.publicKey));
      if (_activeTransport == MeshCoreTransportType.usb) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      final existingIndex = _contacts.indexWhere(
        (c) => c.publicKeyHex == contact.publicKeyHex,
      );
      if (existingIndex >= 0) {
        final existing = _contacts[existingIndex];
        // Preserve pathOverride and pathOverrideBytes — only reset device path
        _contacts[existingIndex] = existing.copyWith(
          pathLength: -1,
          path: Uint8List(0),
        );
        notifyListeners();
        unawaited(_persistContacts());
      }
    } finally {
      completer.complete();
    }
  }

  void updateContactInMemory(
    String publicKeyHex, {
    Uint8List? pathBytes,
    int? pathLength,
  }) {
    final existingIndex = _contacts.indexWhere(
      (c) => c.publicKeyHex == publicKeyHex,
    );
    if (existingIndex >= 0) {
      final existing = _contacts[existingIndex];
      _contacts[existingIndex] = existing.copyWith(
        pathLength: pathLength,
        path: pathBytes,
      );
      notifyListeners();
      unawaited(_persistContacts());
    }
  }

  Future<void> syncTime() async {
    if (!isConnected) return;

    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    await sendFrame(buildSetDeviceTimeFrame(now));
  }

  bool get _channelSyncBlocksQueue =>
      !_channelMapConfirmed ||
      _pendingInitialChannelSync ||
      _isSyncingChannels ||
      _channelSyncInFlight ||
      _channelSyncCompleter != null;

  Future<void> syncQueuedMessages({bool force = false}) async {
    if (!isConnected) return;
    if (!force && _isSyncingQueuedMessages) return;
    if (_isProcessingDeferredQueuedContactMessages) {
      _pendingQueueSync = true;
      return;
    }
    if (_awaitingSelfInfo || _isLoadingContacts) {
      _pendingQueueSync = true;
      return;
    }
    // Queued channel frames carry only a slot index, so they wait until this
    // session's slot map is confirmed and no channel sync can change it.
    if (_channelSyncBlocksQueue) {
      _pendingQueueSync = true;
      return;
    }
    _isSyncingQueuedMessages = true;
    notifyListeners();
    await _requestNextQueuedMessage();
  }

  Future<void> _requestNextQueuedMessage() async {
    if (!isConnected) {
      _isSyncingQueuedMessages = false;
      _queuedMessageSyncInFlight = false;
      _queueSyncRetries = 0;
      return;
    }
    if (_queuedMessageSyncInFlight) return;
    if (_channelSyncBlocksQueue) {
      // A channel sync started mid-queue: hold the next frame until its slot
      // map is in place. _finishChannelSync resumes the queue.
      debugPrint('[QueueSync] Paused for channel sync');
      _queueSyncTimeout?.cancel();
      _isSyncingQueuedMessages = false;
      _queueSyncRetries = 0;
      _pendingQueueSync = true;
      notifyListeners();
      return;
    }
    _queuedMessageSyncInFlight = true;

    // Cancel any existing timeout
    _queueSyncTimeout?.cancel();

    // Set up timeout for this request
    _queueSyncTimeout = Timer(Duration(milliseconds: _queueSyncTimeoutMs), () {
      _handleQueueSyncTimeout();
    });

    debugPrint(
      '[QueueSync] Requesting next message (retry: $_queueSyncRetries/$_maxQueueSyncRetries)',
    );

    try {
      await sendFrame(buildSyncNextMessageFrame());
    } catch (e) {
      debugPrint('[QueueSync] Error sending sync request: $e');
      _queuedMessageSyncInFlight = false;
      _isSyncingQueuedMessages = false;
      _queueSyncTimeout?.cancel();
      _queueSyncRetries = 0;
      notifyListeners();
      _continueAfterQueuedMessageSync();
    }
  }

  void _handleQueueSyncTimeout() {
    debugPrint(
      '[QueueSync] Timeout waiting for message (retry: $_queueSyncRetries/$_maxQueueSyncRetries)',
    );

    if (_queueSyncRetries < _maxQueueSyncRetries) {
      // Retry
      _queueSyncRetries++;
      _queuedMessageSyncInFlight = false;
      _requestNextQueuedMessage();
    } else {
      // Max retries reached, give up
      debugPrint('[QueueSync] Max retries reached, stopping sync');
      _queuedMessageSyncInFlight = false;
      _isSyncingQueuedMessages = false;
      _queueSyncRetries = 0;
      notifyListeners();
      _continueAfterQueuedMessageSync();
    }
  }

  Future<void> setNodeName(String name) async {
    if (!isConnected) return;
    await sendFrame(buildSetAdvertNameFrame(name));
  }

  Future<void> setNodeLocation({
    required double lat,
    required double lon,
  }) async {
    if (!isConnected) return;
    await sendFrame(buildSetAdvertLatLonFrame(lat, lon));
  }

  Future<void> setCustomVar(String value) async {
    if (!isConnected) return;
    await sendFrame(buildSetCustomVarFrame(value));
    final sep = value.indexOf(':');
    if (sep > 0) {
      final key = value.substring(0, sep);
      final val = value.substring(sep + 1);
      (_currentCustomVars ??= <String, String>{})[key] = val;
      notifyListeners();
    }
    if (value == 'gps:1') {
      _startGpsLocationPolling();
    } else if (value == 'gps:0') {
      _stopGpsLocationPolling();
    }
  }

  Future<void> sendSelfAdvert({bool flood = true}) async {
    if (!isConnected) return;
    await sendFrame(buildSendSelfAdvertFrame(flood: flood));
    if (!flood) {
      _lastZeroHopAdvertAt = DateTime.now();
      _lastZeroHopAdvertLatitude = _selfLatitude;
      _lastZeroHopAdvertLongitude = _selfLongitude;
    }
  }

  Future<void> rebootDevice() async {
    if (!isConnected) return;
    await sendFrame(buildRebootFrame());
  }

  /// Run a command on the connected companion radio's local CLI.
  /// Commands are serialized so concurrent calls cannot steal each other's reply.
  Future<String> runCompanionCliCommand(
    String command, {
    bool expectReply = true,
  }) {
    if (!isConnected) throw const RadioNotConnectedException();
    if (!supportsCompanionCli) {
      throw UnsupportedError('Companion CLI requires firmware version code 14');
    }
    final run = _companionCliChain.then((_) async {
      final frame = buildRunCliCommandFrame(command);
      if (!expectReply) {
        await sendFrame(frame);
        return '';
      }
      final completer = Completer<String>();
      final subscription = receivedFrames.listen((incoming) {
        if (incoming.isEmpty ||
            incoming[0] != respCodeCliReply ||
            completer.isCompleted) {
          return;
        }
        final payload = incoming.length > 1 ? incoming.sublist(1) : <int>[];
        final end = payload.indexOf(0);
        final bytes = end >= 0 ? payload.sublist(0, end) : payload;
        completer.complete(utf8.decode(bytes, allowMalformed: true));
      });
      try {
        await sendFrame(frame);
        return await completer.future.timeout(const Duration(seconds: 5));
      } finally {
        await subscription.cancel();
      }
    });
    _companionCliChain = run.then((_) {}, onError: (_) {});
    return run;
  }

  Future<void> setTelemetryModeBase(
    int base,
    int location,
    int env,
    int advert,
    int multiAcks,
  ) async {
    if (!isConnected) return;
    _telemetryModeBase = base.clamp(teleModeDeny, teleModeAllowAll).toInt();
    _telemetryModeLoc = location.clamp(teleModeDeny, teleModeAllowAll).toInt();
    _telemetryModeEnv = env.clamp(teleModeDeny, teleModeAllowAll).toInt();
    _advertLocPolicy = advert.clamp(0, 1).toInt();
    _multiAcks = multiAcks.clamp(0, 2).toInt();
    await sendFrame(
      buildSetOtherParamsFrame(
        (_telemetryModeEnv << 4) |
            (_telemetryModeLoc << 2) |
            _telemetryModeBase,
        _advertLocPolicy,
        _multiAcks,
      ),
    );
    notifyListeners();
  }

  /// Syncs every channel slot from the radio. Completes once the sync has
  /// applied its slot map, so callers can persist under the new channel IDs.
  Future<void> getChannels({int? maxChannels, bool force = false}) async {
    if (!isConnected) return;
    while (_channelSyncCompleter != null) {
      final running = _channelSyncCompleter!.future;
      if (!force) {
        debugPrint('[ChannelSync] Already syncing channels, ignoring request');
        return running;
      }
      // A forced refresh follows a SET_CHANNEL the running sync may have
      // read past, so run a fresh sync once it ends.
      await running;
      if (!isConnected) return;
    }

    // Skip fetching if already loaded and not forced
    if (_hasLoadedChannels && !force) {
      debugPrint(
        '[ChannelSync] Channels already loaded, skipping fetch (use force=true to reload)',
      );
      return;
    }

    final completer = Completer<void>();
    _channelSyncCompleter = completer;
    _channelMapSyncRetries = 0;
    _isLoadingChannels = true;
    _isSyncingChannels = true;
    _hasLoadedChannels = false;
    _previousChannelsCache = List<Channel>.from(_channels);
    _channels.clear();
    _unconfirmedChannelSlots.clear();
    _channelSyncIncomplete = false;
    _nextChannelIndexToRequest = 0;
    _totalChannelsToRequest = maxChannels ?? _maxChannels;
    _channelSyncRetries = 0;
    notifyListeners();

    debugPrint(
      '[ChannelSync] Starting sync for $_totalChannelsToRequest channels',
    );

    // Start sequential sync
    await _requestNextChannel();
    return completer.future;
  }

  /// Runs another full pass after slots timed out, keeping what this pass
  /// learned as the fallback for slots that time out again.
  void _restartChannelSyncPass() {
    final known = <int, Channel>{
      for (final channel in _previousChannelsCache) channel.index: channel,
      for (final channel in _channels) channel.index: channel,
    };
    _previousChannelsCache = known.values.toList();
    _channels.clear();
    _unconfirmedChannelSlots.clear();
    _channelSyncIncomplete = false;
    _nextChannelIndexToRequest = 0;
    _channelSyncRetries = 0;
    _channelSyncInFlight = false;
    notifyListeners();
    unawaited(_requestNextChannel());
  }

  Future<void> _requestNextChannel() async {
    if (!isConnected) {
      _cleanupChannelSync(completed: false);
      return;
    }

    if (_channelSyncInFlight) return;

    // Check if we've requested all channels
    if (_nextChannelIndexToRequest >= _totalChannelsToRequest) {
      _completeChannelSync();
      return;
    }

    _channelSyncInFlight = true;
    final channelIndex = _nextChannelIndexToRequest;

    // Cancel any existing timeout
    _channelSyncTimeout?.cancel();

    // Set up timeout for this channel request
    _channelSyncTimeout = Timer(
      Duration(milliseconds: channelSyncTimeoutMs),
      () => _handleChannelSyncTimeout(channelIndex),
    );

    debugPrint(
      '[ChannelSync] Requesting channel $channelIndex/$_totalChannelsToRequest (retry: $_channelSyncRetries/$_maxChannelSyncRetries)',
    );

    try {
      await sendFrame(buildGetChannelFrame(channelIndex));
    } catch (e) {
      debugPrint('[ChannelSync] Error sending channel request: $e');
      _channelSyncInFlight = false;
      _cleanupChannelSync(completed: false);
    }
  }

  void _handleChannelSyncTimeout(int channelIndex) {
    debugPrint(
      '[ChannelSync] Timeout waiting for channel $channelIndex (retry: $_channelSyncRetries/$_maxChannelSyncRetries)',
    );

    if (_channelSyncRetries < _maxChannelSyncRetries) {
      // Retry the same channel
      _channelSyncRetries++;
      _channelSyncInFlight = false;
      unawaited(_requestNextChannel());
    } else {
      // Max retries reached for this channel, restore from cache and move to next
      debugPrint(
        '[ChannelSync] Max retries reached for channel $channelIndex, attempting cache restore',
      );
      _channelSyncIncomplete = true;

      // Try to restore this channel from cache
      try {
        final cachedChannel = _previousChannelsCache.firstWhere(
          (c) => c.index == channelIndex,
        );
        if (!cachedChannel.isEmpty) {
          _channels.add(cachedChannel);
          debugPrint(
            '[ChannelSync] Restored channel $channelIndex (${cachedChannel.name}) from cache',
          );
        }
      } catch (e) {
        // No cached copy: the slot's contents are unknown, not empty.
        _unconfirmedChannelSlots.add(channelIndex);
      }

      // Move to next channel
      _nextChannelIndexToRequest++;
      _channelSyncRetries = 0;
      _channelSyncInFlight = false;
      notifyListeners();
      unawaited(_requestNextChannel());
    }
  }

  /// The firmware answers GET_CHANNEL with ERR_NOT_FOUND only for an index
  /// past its MAX_GROUP_CHANNELS, so every later index is out of range too:
  /// finish the sync now instead of retrying each one until it times out.
  void _handleChannelSyncNotFound() {
    debugPrint(
      '[ChannelSync] Channel $_nextChannelIndexToRequest not found; '
      'device has $_nextChannelIndexToRequest channel slots',
    );
    _channelSyncTimeout?.cancel();
    _channelSyncInFlight = false;
    _totalChannelsToRequest = _nextChannelIndexToRequest;
    _completeChannelSync();
  }

  void _completeChannelSync() {
    _channelSyncTimeout?.cancel();

    debugPrint(
      '[ChannelSync] Sync complete: received ${_channels.length}/$_totalChannelsToRequest channels',
    );

    if (_channelSyncIncomplete &&
        _channelMapSyncRetries < _maxChannelMapSyncRetries &&
        isConnected) {
      _channelMapSyncRetries++;
      debugPrint(
        '[ChannelSync] Some slots did not answer; retrying the sync '
        '($_channelMapSyncRetries/$_maxChannelMapSyncRetries)',
      );
      _restartChannelSyncPass();
      return;
    }
    final complete = !_channelSyncIncomplete;

    _cleanupChannelSync(completed: true);

    // Cache channels for offline use
    _cachedChannels = List<Channel>.from(_channels);
    unawaited(_channelStore.saveChannels(_channels));
    _recalculateCachedChannelsUnreadTotal();

    // Apply ordering and notify UI
    _applyChannelOrder();
    notifyListeners();
    unawaited(_applyChannelMap(complete: complete));
  }

  /// Replaces the slot map with the one this sync read and reloads the
  /// in-memory state of every slot whose channel changed, then releases the
  /// queued messages that were waiting for it.
  Future<void> _applyChannelMap({required bool complete}) async {
    final generation = _channelSessionGeneration;
    final next = <int, String>{
      for (final channel in _channels)
        if (channel.storageId != null) channel.index: channel.storageId!,
    };
    final unconfirmed = Set<int>.of(_unconfirmedChannelSlots);
    await _channelStorageReady;
    if (generation != _channelSessionGeneration) return;

    final previous = Map<int, String>.of(_slotChannelIds);
    if (!complete) {
      for (final slot in unconfirmed) {
        final saved = previous[slot];
        if (saved != null) next[slot] = saved;
      }
      appLogger.warn(
        'Channel sync incomplete; using the saved channel map for slots '
        '$unconfirmed',
      );
    }
    // Queued channel writes find their channel by slot; land them before
    // the map moves, or a channel whose slot changed would never be saved.
    await _coalescedWrites.flush();
    if (generation != _channelSessionGeneration) return;
    _slotChannelIds
      ..clear()
      ..addAll(next);

    try {
      var orderChanged = false;
      final slots = {...previous.keys, ...next.keys}.toList()..sort();
      for (final slot in slots) {
        final before = previous[slot];
        final after = next[slot];
        if (before == after &&
            _canonicalSlotIn(previous, slot) == _canonicalSlotIn(next, slot)) {
          continue;
        }
        if (before != after) {
          appLogger.info(
            'Channel slot $slot: ${before ?? 'empty'} -> ${after ?? 'empty'}',
          );
          orderChanged |= _carryChannelOrder(before, after, next);
          if (before != null && after != null && !next.containsValue(before)) {
            await ChannelPinStore(selfPublicKeyHex).replace(before, after);
          }
        }
        _dropChannelSlotState(slot, before);
        await _loadChannelSlotSettings(slot);
        if (_canonicalSlot(slot) == slot) await _loadChannelMessages(slot);
        if (generation != _channelSessionGeneration) return;
      }
      if (orderChanged) {
        _applyChannelOrder();
        await _channelOrderStore.saveChannelOrder(_channelOrder);
      }
      await _channelStore.saveSlotChannelIds(next);
    } catch (e) {
      // The map is already applied in memory; a storage failure must not
      // leave the queue blocked for the rest of the session.
      appLogger.warn('Applying the channel slot map failed: $e');
    }
    if (generation != _channelSessionGeneration) return;
    _channelMapConfirmed = true;
    notifyListeners();
    _finishChannelSync();
  }

  void _replayChannelFramesAwaitingMap() {
    if (_channelFramesAwaitingMap.isEmpty) return;
    final frames = List<Uint8List>.of(_channelFramesAwaitingMap);
    _channelFramesAwaitingMap.clear();
    for (final frame in frames) {
      if (frame[0] != respCodeChannelDataRecv) {
        _handleIncomingChannelMessage(frame);
      } else {
        _handleIncomingChannelData(frame);
      }
    }
  }

  /// A channel whose key changed in place keeps its position in the custom
  /// order: [after] takes [before]'s place when no slot holds [before] any
  /// more. Returns true when the order changed.
  bool _carryChannelOrder(
    String? before,
    String? after,
    Map<int, String> next,
  ) {
    if (before == null || after == null) return false;
    if (next.containsValue(before) || _channelOrder.contains(after)) {
      return false;
    }
    final position = _channelOrder.indexOf(before);
    if (position < 0) return false;
    _channelOrder[position] = after;
    return true;
  }

  /// Releases queued messages after a sync failed without reading the slots,
  /// keeping the saved slot map.
  Future<void> _releaseChannelMapWithoutSync() async {
    final generation = _channelSessionGeneration;
    await _channelStorageReady;
    if (generation != _channelSessionGeneration) return;
    if (!_channelMapConfirmed) {
      appLogger.warn('Channel sync failed; using the saved channel map');
      _channelMapConfirmed = true;
    }
    _finishChannelSync();
  }

  void _finishChannelSync() {
    if (_channelMapConfirmed) _replayChannelFramesAwaitingMap();
    final completer = _channelSyncCompleter;
    _channelSyncCompleter = null;
    if (completer != null && !completer.isCompleted) completer.complete();
    if (isConnected) _startPostChannelInitialQueuedMessageSync();
  }

  /// Forgets everything held in memory for [slot], whose channel changed.
  void _dropChannelSlotState(int slot, String? previousId) {
    // A notification for the old channel would open the new one.
    unawaited(
      _notificationService.clearChannelNotification(
        slot,
        getTotalUnreadCount(),
      ),
    );
    _channelMessages.remove(slot);
    _processedChannelReactions.remove(slot);
    _channelSmazEnabled.remove(slot);
    _channelCyr2LatEnabled.remove(slot);
    _channelUrlImagesEnabled.remove(slot);
    _channelCyr2LatProfileId.remove(slot);
    _channelRegions.remove(slot);
    if (previousId != null && !_slotChannelIds.containsValue(previousId)) {
      _channelMessageStore.forgetArchive(previousId);
    }
    // The reassembler reports in-progress streams as failed while the store
    // can still map them to their entries, so drop it first.
    _imageTransport?.reassembler.clearChannel(slot);
    _receivedImageStore?.forgetChannelSlot(slot);
  }

  /// Runs the one-shot storage migration, then preloads this radio's channel
  /// state from the saved slot map so it shows before the channel sync ends.
  Future<void> _prepareChannelStorage() async {
    final generation = _channelSessionGeneration;
    final scope = _channelStore.publicKeyHex;
    bool current() =>
        !_disposed &&
        generation == _channelSessionGeneration &&
        scope == _channelStore.publicKeyHex;
    try {
      // First: the channel sync is already running and carries unread counts
      // over from these. The migration never touches the channel cache.
      await loadCachedChannels();
      try {
        await ChannelStorageMigration.migrate(
          scope,
          beforeDone: (slotIds) async =>
              _receivedImageStore?.stampLegacyChannelIds(slotIds),
        );
      } catch (e) {
        // It repeats on the next connect; what is already stored under
        // channel IDs still preloads.
        appLogger.warn('Channel storage migration failed: $e');
      }
      await _loadChannelOrder();
      final saved = await _channelStore.loadSlotChannelIds();
      await _coalescedWrites.flush();
      // The radio may have disconnected or changed while writes landed.
      if (!current()) return;
      _slotChannelIds
        ..clear()
        ..addAll(saved);
      await loadChannelSettings();
      await loadAllChannelMessages();
    } catch (e) {
      appLogger.warn('Loading channel storage failed: $e');
    }
  }

  void _cleanupChannelSync({required bool completed}) {
    _isSyncingChannels = false;
    _channelSyncInFlight = false;
    _isLoadingChannels = false;
    _channelSyncTimeout?.cancel();
    _channelSyncRetries = 0;
    _nextChannelIndexToRequest = 0;
    _totalChannelsToRequest = 0;

    if (completed) {
      _hasLoadedChannels = true;
      _previousChannelsCache.clear();
    } else if (_channels.isEmpty && _previousChannelsCache.isNotEmpty) {
      // A failed initial sync should not leave the UI empty/spinning forever.
      // Restore the pre-sync list so cached channels remain usable.
      _channels.addAll(_previousChannelsCache);
      _applyChannelOrder();
      _recalculateCachedChannelsUnreadTotal();
    }

    // Keep cache on failure/disconnection for future attempts
    if (!completed) {
      if (isConnected) {
        unawaited(_releaseChannelMapWithoutSync());
      } else {
        final completer = _channelSyncCompleter;
        _channelSyncCompleter = null;
        if (completer != null && !completer.isCompleted) completer.complete();
      }
      notifyListeners();
    }
  }

  void _startPostChannelInitialQueuedMessageSync() {
    if (_pendingInitialQueuedMessageSync || _pendingQueueSync) {
      // Keep a deferral already in force so its held frames still replay.
      _deferQueuedContactMessagesUntilContacts =
          _deferQueuedContactMessagesUntilContacts ||
          _pendingInitialContactsSync;
      _pendingInitialQueuedMessageSync = false;
      _pendingQueueSync = false;
      unawaited(syncQueuedMessages(force: true));
    }
  }

  Future<void> setChannel(int index, String name, Uint8List psk) async {
    if (!isConnected) return;

    await sendFrame(buildSetChannelFrame(index, name, psk));
    // Refresh channels after setting
    await getChannels(force: true);
  }

  Future<void> deleteChannel(int index) async {
    if (!isConnected) return;

    // The PSK of the channel being deleted, as the channel list shows it,
    // not the slot map, which can lag for a slot left unconfirmed.
    final channelId =
        _findChannelByIndex(index)?.storageId ?? _slotChannelIds[index];
    // Delete by setting empty name and zero PSK
    await sendFrame(buildSetChannelFrame(index, '', Uint8List(16)));
    // A twin slot with the same PSK keeps this history, so queued writes of
    // it land before the list is dropped; a full delete clears them below.
    await _coalescedWrites.flush();
    _channelMessages.remove(index);
    _processedChannelReactions.remove(index);
    try {
      // Refresh before clearing history so messages from an in-flight queue
      // sync cannot recreate the channel's stored history after it is deleted.
      await getChannels(force: true);
    } finally {
      // Another slot holding the same PSK keeps the shared history. The
      // deleted slot is skipped: a failed or partial refresh can leave it in
      // the map.
      final stillHeld = _slotChannelIds.entries.any(
        (entry) => entry.key != index && entry.value == channelId,
      );
      if (channelId != null && !stillHeld) {
        await _clearChannelStorage(channelId);
      }
    }
  }

  /// Removes everything persisted for [channelId]: messages, settings,
  /// region, images and its place in the channel order.
  Future<void> _clearChannelStorage(String channelId) async {
    _coalescedWrites.cancel(_channelWriteKey(channelId));
    await _channelMessageStore.clearChannelMessages(channelId);
    await _channelSettingsStore.clearChannel(channelId);
    await _channelRegionStore.clearRegion(channelId);
    await _receivedImageStore?.deleteImagesForChannelId(channelId);
    await _onChannelStorageCleared?.call(channelId);
    await ChannelPinStore(storageKeyHex).setPinned(channelId, false);
    if (_channelOrder.remove(channelId)) {
      await _channelOrderStore.saveChannelOrder(_channelOrder);
    }
  }

  void _handleFrame(List<int> data) {
    if (data.isEmpty) return;

    final frame = Uint8List.fromList(data);
    _receivedFramesController.add(frame);
    final noise = radioStatsHistory.recentNoise.lastOrNull;
    _bleDebugLogService?.logFrame(
      frame,
      outgoing: false,
      // A heard packet keeps this radio's reading of the last minute (the
      // app asks at least every 30 s).
      noiseFloorDbm:
          _selfPublicKey != null &&
              noise != null &&
              DateTime.now().difference(noise.at) <= const Duration(minutes: 1)
          ? noise.dbm
          : null,
    );

    final code = frame[0];
    // debugPrint('RX frame: code=$code len=${frame.length}');
    final completedPendingReply = _pendingGenericAckQueue.completeReply(frame);

    switch (code) {
      case respCodeOk:
        _handleOk();
        break;
      case respCodeDeviceInfo:
        _handleDeviceInfo(frame);
        break;
      case respCodeSelfInfo:
        debugPrint('Got SELF_INFO');
        _handleSelfInfo(frame);
        break;
      case respCodeContactsStart:
        debugPrint('Got CONTACTS_START');
        if (!_preserveContactsOnRefresh) {
          _stashTelemetryFixes();
          _contacts.clear();
        }
        _isLoadingContacts = true;
        _contactSyncReceived = 0;
        _armContactSyncWatchdog();
        // Firmware v3+ includes total contacts after CONTACTS_START.
        // Incremental sync reports total contacts, not filtered result count.
        if (frame.length >= 5 && !_contactSyncUsesSinceFilter) {
          final reader = BufferReader(frame);
          reader.skipBytes(1);
          _contactSyncTotal = reader.readUInt32LE();
        } else if (!_contactSyncUsesSinceFilter) {
          // Older firmwares may omit the count; use the nRF node capacity as
          // a conservative progress fallback instead of hiding the progress.
          _contactSyncTotal = _defaultMaxContacts;
        } else {
          _contactSyncTotal = null;
        }
        notifyListeners();
        break;
      case pushCodeAdvert:
        // A stored contact advertised (or was just auto-added): pub key only.
        if (frame.length >= 1 + pubKeySize) {
          unawaited(
            getContactByKey(
              Uint8List.fromList(frame.sublist(1, 1 + pubKeySize)),
            ).catchError(_logTimerSendError),
          );
        }
        break;
      case pushCodeNewAdvert:
        debugPrint('Got New CONTACT');
        _handleNewAdvert(frame);
        break;
      case respCodeContact:
        debugPrint('Got CONTACT');
        _handleContact(frame, countTowardSync: !completedPendingReply);
        if (_isLoadingContacts && !completedPendingReply) {
          _armContactSyncWatchdog();
        } else if (!_isLoadingContacts) {
          unawaited(_replayUnknownSenderMessages(onlyResolvable: true));
        }
        break;
      case pushCodeContactDeleted:
        _handleContactDeleted(frame);
        break;
      case pushCodeContactsFull:
        _appDebugLogService?.warn(
          'Firmware contact storage is full; new contact not stored',
          tag: 'Connector',
        );
        _contactsStorageFull = true;
        _contactsFullController.add(null);
        notifyListeners();
        break;
      case respCodeAllowedRepeatFreq:
        _allowedRepeatFreqRanges = List.unmodifiable(
          parseAllowedRepeatFreqFrame(frame),
        );
        notifyListeners();
        break;
      case respCodeDefaultFloodScope:
        final scope = parseDefaultFloodScopeFrame(frame);
        _defaultFloodScopeName = scope?.name;
        _defaultFloodScopeKey = scope?.key;
        notifyListeners();
        break;
      case respCodeCliReply:
        // Local companion CLI consumers receive this through receivedFrames.
        break;
      case respCodeEndOfContacts:
        debugPrint('Got END_OF_CONTACTS');
        _isLoadingContacts = false;
        if (_contactsStorageFull && _contacts.length < _maxContacts) {
          _contactsStorageFull = false; // capacity freed up since the warning
        }
        _hasLoadedContacts = true;
        if (!_preserveContactsOnRefresh && !_contactSyncUsesSinceFilter) {
          _contactsBeforeSync = const [];
          // A full sync replaced _contacts; drop keys the radio no longer
          // holds so removed nodes reappear in discovery.
          _knownContactKeys
            ..clear()
            ..addAll(_contacts.map((c) => c.publicKeyHex));
        }
        _preserveContactsOnRefresh = false;
        _telemetryFixesDuringSync.clear();
        _contactSyncUsesSinceFilter = false;
        unawaited(updateKnownDiscovered());
        notifyListeners();
        unawaited(_persistContacts());
        _continueAfterContactSync();
        break;
      case respCodeContactMsgRecv:
      case respCodeContactMsgRecvV3:
        if (_shouldDeferQueuedContactMessage(frame)) {
          _deferredQueuedContactMessageFrames.add(Uint8List.fromList(frame));
          _handleQueuedMessageReceived();
        } else {
          unawaited(_handleIncomingMessage(frame));
        }
        break;
      case respCodeChannelMsgRecv ||
              respCodeChannelMsgRecvV3 ||
              respCodeChannelDataRecv
          when !_channelMapConfirmed:
        if (_isSyncingQueuedMessages) _handleQueuedMessageReceived();
        _channelFramesAwaitingMap.add(frame);
        break;
      case respCodeChannelMsgRecv:
      case respCodeChannelMsgRecvV3:
        _handleIncomingChannelMessage(frame);
        break;
      case respCodeChannelDataRecv:
        // RESP_CODE 27 (GRP_DATA received) is delivered through the firmware
        // offline queue in reply to CMD_SYNC_NEXT_MESSAGE, so the queued-message
        // sync state machine MUST be advanced here — exactly like
        // _handleIncomingChannelMessage does. Leaving code 27 unhandled stalls
        // _queueSyncTimeout (5 s) x _maxQueueSyncRetries (3) per chunk and
        // blocks every other queued message behind it. A receivedFrames
        // listener cannot do this: the sync state is private. Advance exactly
        // ONCE, before any async work.
        if (_isSyncingQueuedMessages) {
          _handleQueuedMessageReceived();
        }
        // Advance the sync state machine ALWAYS (above). Dispatch is
        // type-specific inside _handleIncomingChannelData: every frame is
        // emitted on meshEvents, MCOimg is decoded whenever it arrives, and
        // AEIC keeps its own imageMessagesEnabled gate so a user who never
        // enabled AEIC image messages does not receive them.
        _handleIncomingChannelData(frame);
        break;
      case respCodeSent:
        _handleMessageSent(frame);
        break;
      case respCodeExportContact:
        break;
      case respCodeNoMoreMessages:
        _handleNoMoreMessages();
        break;
      case pushCodeMsgWaiting:
        unawaited(syncQueuedMessages(force: true));
        break;
      case pushCodeSendConfirmed:
        _handleSendConfirmed(frame);
        break;
      case pushCodePathUpdated:
        _handlePathUpdated(frame);
        break;
      case pushCodeControlData:
      case pushCodeTraceData:
      case pushCodeTelemetryResponse:
      case pushCodeBinaryResponse:
        // The screens and services that asked listen to receivedFrames directly.
        break;
      case pushCodeLoginSuccess:
        _handleLoginSuccess(frame);
        break;
      case pushCodeLoginFail:
      case pushCodeStatusResponse:
        break;
      case pushCodeLogRxData:
        _lastRadioRxTime = DateTime.now();
        if (frame.length < 4) break;
        // Every packet heard is channel activity, even one the radio drops.
        if (_selfPublicKey != null) {
          radioStatsHistory.recordPacket(rssi: frame[2].toSigned(8));
        }
        final packet = _parseRawPacket(frame.sublist(3));
        if (packet == null) break;
        _handleRxData(frame, packet);
        _handleLogRxData(packet);
        break;
      case respCodeChannelInfo:
        _handleChannelInfo(frame);
        break;
      case respCodeAutoAddConfig:
        _handleAutoAddConfig(frame);
        _checkManualAddContacts();
        break;
      case respCodeBattAndStorage:
        _handleBatteryAndStorage(frame);
        break;
      case respCodeStats:
        _handleStatsFrame(frame);
        break;
      case respCodeCurrTime:
        if (frame.length >= 5) {
          // The radio sends whole seconds; compare from the middle of that second.
          final radioMs = readUint32LE(frame, 1) * 1000 + 500;
          final phoneMs = DateTime.now().millisecondsSinceEpoch;
          _radioClockOffset = Duration(milliseconds: radioMs - phoneMs);
          notifyListeners();
        }
        break;
      case respCodeCustomVars:
        _handleCustomVars(frame);
        break;
      // RESP_CODE_ERR is a defined firmware response (code 1), not an unknown frame.
      case respCodeErr:
        _handleErrorFrame(frame);
        break;
      default:
        debugPrint('Unknown frame code: $code');
    }
  }

  void _handleErrorFrame(Uint8List frame) {
    final errCode = frame.length > 1 ? frame[1] : -1;
    _appDebugLogService?.warn(
      'Firmware responded with error code: $errCode',
      tag: 'Protocol',
    );

    final failedAck = _pendingGenericAckQueue.takeErr(errCode);
    if (failedAck != null &&
        failedAck.commandCode == cmdGetChannel &&
        errCode == _errCodeNotFound &&
        _isSyncingChannels &&
        _channelSyncInFlight) {
      _handleChannelSyncNotFound();
      return;
    }
    if (failedAck == null ||
        failedAck.commandCode != cmdSendChannelTxtMsg ||
        failedAck.channelSendQueueId == null) {
      return;
    }
    _pendingChannelSentQueue.remove(failedAck.channelSendQueueId);
    _markPendingChannelMessageFailedById(failedAck.channelSendQueueId!);
  }

  void _handlePathUpdated(Uint8List frame) {
    // Frame format: [0]=code, [1-32]=pub_key
    if (frame.length >= 33 && _pathHistoryService != null) {
      final pubKey = Uint8List.fromList(frame.sublist(1, 33));
      final contact = _contacts.cast<Contact?>().firstWhere(
        (c) => c != null && listEquals(c.publicKey, pubKey),
        orElse: () => null,
      );

      if (contact != null) {
        _pathHistoryService!.handlePathUpdated(
          contact,
          initialWeight: _initialRouteWeight,
        );
        // Refresh just this specific contact instead of all contacts.
        // This avoids race conditions with _preserveContactsOnRefresh flag
        // that can occur when using refreshContactsSinceLastmod().
        getContactByKey(pubKey);
      }
    }
  }

  void _handleSelfInfo(Uint8List frame) {
    // SELF_INFO format:
    // [0] = RESP_CODE_SELF_INFO
    // [1] = ADV_TYPE
    // [2] = tx_power_dbm
    // [3] = MAX_LORA_TX_POWER
    // [4-35] = pub_key (32 bytes)
    // [36-39] = lat (int32 LE)
    // [40-43] = lon (int32 LE)
    // [44] = multi_acks
    // [45] = advert_loc_policy
    // [46] = telemetry modes
    // [47] = manual_add_contacts
    // [48-51] = freq (uint32 LE, in Hz)
    // [52-55] = bw (uint32 LE, in Hz)
    // [56] = sf
    // [57] = cr
    // [58+] = node_name
    final wasAwaitingSelfInfo = _awaitingSelfInfo;
    final reader = BufferReader(frame);
    try {
      reader.skipBytes(2);
      _currentTxPower = reader.readInt8();
      _maxTxPower = reader.readInt8();
      _selfPublicKey = reader.readBytes(pubKeySize);
      _selfLatitude = reader.readInt32LE() / 1000000.0;
      _selfLongitude = reader.readInt32LE() / 1000000.0;
      _multiAcks = reader.readByte();
      _advertLocPolicy = reader.readByte();
      final telemetryFlag = reader.readByte();
      _telemetryModeBase = telemetryFlag & 0x03;
      _telemetryModeLoc = telemetryFlag >> 2 & 0x03;
      _telemetryModeEnv = telemetryFlag >> 4 & 0x03;

      _manualAddContacts = reader.readByte() & 0x01 == 0x00;

      _currentFreqHz = reader.readUInt32LE();
      _currentBwHz = reader.readUInt32LE();
      _currentSf = reader.readByte();
      _currentCr = reader.readByte();

      _selfName = reader.readCString();
      _notificationService.setSelfName(_selfName);

      // The local public key only exists once SELF_INFO has arrived, so the
      // image sender prefix (first 2 bytes, big-endian) is refreshed here.
      final prefix = senderPrefixFromKey(_selfPublicKey);
      if (prefix != null) {
        _imageTransport?.senderPrefix = prefix;
        _onImageSenderPrefix?.call(prefix);
      }
    } catch (e) {
      _appDebugLogService?.error(
        'Error parsing SELF_INFO frame: $e',
        tag: 'Connector',
      );
    }

    const locationChangeEpsilon = 2.25e-4; // ~25 meters in degrees.
    final lastAdvertLatitude = _lastZeroHopAdvertLatitude;
    final lastAdvertLongitude = _lastZeroHopAdvertLongitude;
    final currentLatitude = _selfLatitude;
    final currentLongitude = _selfLongitude;
    final latChanged =
        lastAdvertLatitude != null &&
        currentLatitude != null &&
        (currentLatitude - lastAdvertLatitude).abs() >= locationChangeEpsilon;
    final lonChanged =
        lastAdvertLongitude != null &&
        currentLongitude != null &&
        (currentLongitude - lastAdvertLongitude).abs() >= locationChangeEpsilon;
    final gpsSampleChanged =
        hasValidLocation(currentLatitude, currentLongitude) &&
        (!hasValidLocation(lastAdvertLatitude, lastAdvertLongitude) ||
            latChanged ||
            lonChanged);
    final effectiveGpsIntervalSeconds =
        _appSettingsService?.resolvedGpsIntervalSeconds(_currentCustomVars) ??
        0;
    final timeSinceLastZeroHopAdvert = DateTime.now().difference(
      _lastZeroHopAdvertAt,
    );
    final shouldAutoSendZeroHopAdvert =
        (gpsSampleChanged || (_clientRepeat ?? false)) &&
        _advertLocPolicy == 1 &&
        (_appSettingsService?.settings.autoSendZeroHopAdvertOnGpsUpdate ??
            false) &&
        effectiveGpsIntervalSeconds > 0 &&
        timeSinceLastZeroHopAdvert.inSeconds >= effectiveGpsIntervalSeconds;
    if (shouldAutoSendZeroHopAdvert) {
      unawaited(sendSelfAdvert(flood: false));
    }

    final selfName = _selfName?.trim();
    if (_activeTransport == MeshCoreTransportType.usb &&
        selfName != null &&
        selfName.isNotEmpty) {
      _usbManager.updateConnectedLabel(selfName);
    }

    // GPS poll responses arrive as RESP_CODE_SELF_INFO but are not the real
    // handshake — only update location and notify, skip store reloads and
    // contact sync which would clear and re-fetch contacts every minute.
    if (!wasAwaitingSelfInfo) {
      notifyListeners();
      return;
    }

    // A different radio answered (for example after a dropped BLE link):
    // drop the previous radio's history before this radio's stores load.
    if (_messageStateOwnerKey != null &&
        _messageStateOwnerKey != selfPublicKeyHex) {
      _clearSessionMessageState();
      _channels.clear();
      _previousChannelsCache.clear();
      _cachedChannels = [];
    }
    _messageStateOwnerKey = selfPublicKeyHex;
    if (_activeTransport != MeshCoreTransportType.tcp) _rememberLastRadio();

    if (_persistedStateLoadedKey == selfPublicKeyHex) {
      _awaitingSelfInfo = false;
      _selfInfoRetryTimer?.cancel();
      _selfInfoRetryTimer = null;
      _maybeRequestDeviceConfig();
      notifyListeners();
      _maybeStartInitialChannelSync();
      if (_pendingQueueSync && _hasLoadedContacts && !_isLoadingContacts) {
        _pendingQueueSync = false;
        unawaited(syncQueuedMessages(force: true));
      }
      return;
    }

    _bindStorageScope(selfPublicKeyHex);
    // What one radio hears says nothing about another's surroundings.
    if (_heardNeighboursRadioKey != selfPublicKeyHex) {
      // Another radio answering on a link that already had one: its packets
      // are a new set. A new link started one when it connected.
      if (_linkHasRadio) _bleDebugLogService?.startLink();
      _heardNeighbours.clear();
      _heardDirectAt.clear();
      _scanHeardAt.clear();
      _heardNeighboursRadioKey = selfPublicKeyHex;
      heardRepeaters.useRadio(selfPublicKeyHex);
      radioStatsHistory.useRadio(selfPublicKeyHex);
    }
    _linkHasRadio = true;
    unawaited(_notificationService.bindRadio(selfPublicKeyHex));

    // Now that we have self info, we can load all the persisted data for this node
    loadContactCache();
    // Channel data is migrated and preloaded from the saved slot map before
    // the channel sync diffs that map against the radio.
    _channelStorageReady = _prepareChannelStorage();
    loadUnreadState();
    _loadDiscoveredContactCache();
    _persistedStateLoadedKey = selfPublicKeyHex;

    _awaitingSelfInfo = false;
    _selfInfoRetryTimer?.cancel();
    _selfInfoRetryTimer = null;
    _maybeRequestDeviceConfig();
    notifyListeners();

    // Start the serialized initial sync pipeline after SELF_INFO.
    _maybeStartInitialChannelSync();

    // A queue sync deferred while this SELF_INFO was awaited (e.g. a later
    // refreshDeviceInfo) has nothing else to resume it.
    if (_pendingQueueSync && _hasLoadedContacts && !_isLoadingContacts) {
      _pendingQueueSync = false;
      unawaited(syncQueuedMessages(force: true));
    }
  }

  void _handleDeviceInfo(Uint8List frame) {
    if (frame.length < 4) return;
    // Set on every link: the remembered radio saves this frame's values. The
    // channel sync gate still only reads it on gated links.
    _hasReceivedDeviceInfo = true;
    _firmwareVerCode = frame[1];

    // Manufacturer/model name (bytes 20..59) and firmware version (60..79)
    String? readCString(int start, int maxLen) {
      if (frame.length < start + maxLen) return null;
      final bytes = frame.sublist(start, start + maxLen);
      final end = bytes.indexOf(0);
      final s = String.fromCharCodes(
        end >= 0 ? bytes.sublist(0, end) : bytes,
      ).trim();
      return s.isEmpty ? null : s;
    }

    // Saved BLE PIN (bytes 4..7, 0 = not fixed) and build date (8..19)
    _blePin = frame.length >= 8 ? readUint32LE(frame, 4) : null;
    _firmwareBuildDate = readCString(8, 12);
    _manufacturerName = readCString(20, 40);
    _firmwareVersionString = readCString(60, 20);

    // Parse client_repeat from firmware v9+ (byte 80)
    if (frame.length >= 81) {
      _clientRepeat = frame[80] != 0;
    }
    // Path hash mode v10+ (byte 81): width = mode + 1 byte(s) per hop
    final previousPathHashByteWidth = _pathHashByteWidth;
    if (frame.length >= 82) {
      final mode = (frame[81] & 0xFF).clamp(0, 2);
      _pathHashByteWidth = mode + 1;
    } else {
      _pathHashByteWidth = 1;
    }
    if (_pathHashByteWidth != previousPathHashByteWidth) {
      _heardNeighbours.clear();
    }

    // Firmware reports MAX_CONTACTS / 2 for v3+ device info.
    final reportedContacts = frame[2];
    final reportedChannels = frame[3];
    final nextMaxContacts = reportedContacts > 0
        ? reportedContacts * 2
        : _maxContacts;
    final nextMaxChannels = reportedChannels > 0
        ? reportedChannels
        : _maxChannels;
    final previousMaxChannels = _maxChannels;
    if (nextMaxContacts != _maxContacts || nextMaxChannels != _maxChannels) {
      _maxContacts = nextMaxContacts;
      _maxChannels = nextMaxChannels;
      if (nextMaxChannels > previousMaxChannels) {
        if (isConnected &&
            _selfPublicKey != null &&
            !_pendingInitialChannelSync) {
          unawaited(getChannels(maxChannels: nextMaxChannels));
        }
      }
    }
    _maybeRequestDeviceConfig();
    notifyListeners();
    if (_shouldGateInitialChannelSync) {
      _maybeStartInitialChannelSync();
    }
  }

  void _maybeStartInitialChannelSync() {
    if (!_pendingInitialChannelSync || !isConnected) {
      return;
    }
    if (_selfPublicKey == null ||
        (_shouldGateInitialChannelSync && !_hasReceivedDeviceInfo)) {
      return;
    }

    _pendingInitialChannelSync = false;
    unawaited(getChannels(maxChannels: _maxChannels, force: true));
  }

  void _handleNoMoreMessages() {
    debugPrint('[QueueSync] No more messages, sync complete');
    _queueSyncTimeout?.cancel();
    _isSyncingQueuedMessages = false;
    _queuedMessageSyncInFlight = false;
    _queueSyncRetries = 0; // Reset retry counter on successful completion
    notifyListeners();
    _continueAfterQueuedMessageSync();
  }

  bool _shouldDeferQueuedContactMessage(Uint8List frame) {
    if (!_deferQueuedContactMessagesUntilContacts ||
        !_isSyncingQueuedMessages) {
      return false;
    }
    if (frame.isEmpty) return false;
    return frame[0] == respCodeContactMsgRecv ||
        frame[0] == respCodeContactMsgRecvV3;
  }

  void _continueAfterQueuedMessageSync() {
    if (!_deferQueuedContactMessagesUntilContacts) return;
    if (_pendingInitialContactsSync && isConnected) {
      _pendingInitialContactsSync = false;
      unawaited(getContacts());
      return;
    }
    unawaited(_processDeferredQueuedContactMessages());
  }

  Future<void> _processDeferredQueuedContactMessages() async {
    if (!_deferQueuedContactMessagesUntilContacts ||
        _isProcessingDeferredQueuedContactMessages) {
      return;
    }
    if (_deferredQueuedContactMessageFrames.isEmpty) {
      _deferQueuedContactMessagesUntilContacts = false;
      notifyListeners();
      if (_pendingQueueSync && isConnected) {
        _pendingQueueSync = false;
        unawaited(syncQueuedMessages(force: true));
      }
      return;
    }

    _isProcessingDeferredQueuedContactMessages = true;
    notifyListeners();
    try {
      // Replay direct/room queued messages only after contacts are loaded, so
      // sender prefixes can be resolved against the current contact list.
      while (_deferredQueuedContactMessageFrames.isNotEmpty) {
        final frame = _deferredQueuedContactMessageFrames.removeAt(0);
        await _handleIncomingMessage(frame, alreadyAdvancedQueueSync: true);
      }
    } finally {
      _deferQueuedContactMessagesUntilContacts = false;
      _isProcessingDeferredQueuedContactMessages = false;
      notifyListeners();
    }

    if (_pendingQueueSync && isConnected) {
      _pendingQueueSync = false;
      unawaited(syncQueuedMessages(force: true));
    }
  }

  void _handleQueuedMessageReceived() {
    if (!_isSyncingQueuedMessages) return;
    debugPrint('[QueueSync] Message received, requesting next');
    _queueSyncTimeout?.cancel(); // Cancel timeout - message arrived
    _queuedMessageSyncInFlight = false;
    _queueSyncRetries = 0; // Reset retry counter on successful message
    notifyListeners();
    unawaited(_requestNextQueuedMessage());
  }

  void _handleStatsFrame(Uint8List frame) {
    // Core stats: [code][type][battery_mv u16][uptime_secs u32]...
    if (frame.length >= 8 && frame[1] == statsTypeCore) {
      final uptimeSecs = readUint32LE(frame, 4);
      _radioStartedAt = DateTime.now().subtract(Duration(seconds: uptimeSecs));
      notifyListeners();
      return;
    }
    final stats = CompanionRadioStats.tryParse(frame);
    if (stats == null) return;
    final total = stats.txAirSecs + stats.rxAirSecs;
    // Totals went down: the radio restarted without the link dropping.
    if (total < _prevTotalAirSecs && _radioStartedAt != null) {
      _radioStartedAt = null;
      unawaited(requestCoreStats());
    }
    if (total > _prevTotalAirSecs) {
      (_airtimeBumpStopwatch ??= Stopwatch()).reset();
      _airtimeBumpStopwatch!.start();
    }
    _prevTotalAirSecs = total;
    _latestRadioStats = stats;
    if (_selfPublicKey != null) {
      radioStatsHistory.recordStats(stats);
    }
    radioStatsNotifier.value = stats;
  }

  void _handleBatteryAndStorage(Uint8List frame) {
    // Frame format from C++:
    // [0] = RESP_CODE_BATT_AND_STORAGE
    // [1-2] = battery_mv (uint16 LE)
    // [3-6] = storage_used_kb (uint32 LE)
    // [7-10] = storage_total_kb (uint32 LE)
    try {
      final reader = BufferReader(frame);
      reader.skipBytes(1);
      _batteryMillivolts = reader.readUInt16LE();
      _storageUsedKb = reader.readUInt32LE();
      _storageTotalKb = reader.readUInt32LE();
      _checkLowBatteryThresholds();
      final volts = (_batteryMillivolts! / 1000.0).toStringAsFixed(2);
      _appDebugLogService?.info(
        'Pulled battery: $volts V ($_batteryMillivolts mV)',
        tag: 'Battery',
      );
      notifyListeners();
    } catch (e) {
      _appDebugLogService?.error(
        'Error parsing battery and storage frame: $e',
        tag: 'Connector',
      );
    }
  }

  void _checkLowBatteryThresholds() {
    final millivolts = _batteryMillivolts;
    if (millivolts == null || millivolts < _minPlausibleBatteryMillivolts) {
      return;
    }
    // Until the device identity (and so its saved chemistry) is known, the
    // percentage falls back to NMC and can read low for e.g. LiFePO4 packs.
    // Skip evaluation; the next battery poll re-checks once identity is set.
    if (batteryDeviceKey == null || _appSettingsService == null) return;
    final percent = batteryPercent;
    if (percent == null) return;

    // Only the lowest newly crossed threshold notifies; higher ones crossed
    // in the same reading are marked as alerted silently.
    final newlyCrossed = <int>[];
    for (final threshold in _lowBatteryThresholds) {
      if (percent <= threshold &&
          !_batteryAlertedThresholds.contains(threshold)) {
        newlyCrossed.add(threshold);
      } else if (percent > threshold + 5 &&
          _batteryAlertedThresholds.contains(threshold)) {
        // Re-arm once the battery recovers 5 points above the threshold,
        // so a recharge + discharge cycle alerts again without flapping.
        _batteryAlertedThresholds.remove(threshold);
        final alertDeviceKey = _lowBatteryAlertDeviceKey;
        if (alertDeviceKey != null) {
          unawaited(
            _notificationService.clearLowBatteryNotifications(alertDeviceKey, [
              threshold,
            ]),
          );
        }
      }
    }
    if (newlyCrossed.isEmpty) {
      _lowBatteryReadingStreak = 0;
      return;
    }
    // Debounce: wait for consecutive low readings before alerting.
    if (++_lowBatteryReadingStreak < _lowBatteryConfirmReadings) return;
    _lowBatteryReadingStreak = 0;
    _batteryAlertedThresholds.addAll(newlyCrossed);
    final deviceKey = batteryDeviceKey!;
    _lowBatteryAlertDeviceKey = deviceKey;
    final lowestNewlyCrossed = newlyCrossed.reduce((a, b) => a < b ? a : b);
    if (!(_appSettingsService?.settings.notificationsEnabled ?? false)) {
      return;
    }
    unawaited(
      _notificationService.showLowBatteryNotification(
        deviceKey: deviceKey,
        deviceName: deviceDisplayName,
        batteryPercent: percent,
        threshold: lowestNewlyCrossed,
      ),
    );
  }

  void _checkManualAddContacts() async {
    // If manual add contacts is enabled, set auto add config and other params.
    // and disable it after
    if (_manualAddContacts) {
      await sendFrame(
        buildSetAutoAddConfigFrame(
          autoAddChat: true,
          autoAddRepeater: true,
          autoAddRoomServer: true,
          autoAddSensor: true,
          overwriteOldest: _overwriteOldest,
          maxHops: _autoAddMaxHops,
        ),
      );
      await sendFrame(
        buildSetOtherParamsFrame(
          (_telemetryModeEnv << 4) |
              (_telemetryModeLoc << 2) |
              (_telemetryModeBase),
          _advertLocPolicy,
          _multiAcks,
        ),
      );
      _manualAddContacts = false;
    }
  }

  /// Estimate single-packet airtime in ms from radio settings, or a fallback.
  int _estimateAirtimeMs(int messageBytes) {
    if (_currentFreqHz != null &&
        _currentBwHz != null &&
        _currentSf != null &&
        _currentCr != null) {
      final cr = _currentCr! <= 4 ? _currentCr! : _currentCr! - 4;
      return calculateLoRaAirtime(
        payloadBytes: messageBytes,
        spreadingFactor: _currentSf!,
        bandwidthHz: _currentBwHz!,
        codingRate: cr,
      );
    }
    return 50; // fallback: ~SF7/BW125 for 100 bytes
  }

  /// Physics-based worst-case timeout (ceiling).
  int _physicsMaxTimeout(int pathLength, int airtime) {
    if (pathLength < 0) {
      // Match firmware: SEND_TIMEOUT_BASE_MILLIS + (FLOOD_SEND_TIMEOUT_FACTOR * airtime)
      return 500 + (16 * airtime);
    } else {
      return 500 + ((airtime * 6 + 250) * (pathLength + 1));
    }
  }

  int _physicsMinTimeout(int pathLength, int airtime) {
    if (pathLength < 0) {
      // Same as max for flood — firmware uses a single formula
      return 500 + (16 * airtime);
    } else {
      // Include firmware base (500ms) and per-hop processing (6*airtime+250)
      // so ML cannot clamp below a physically plausible round-trip.
      return 500 + ((airtime * 6 + 250) * pathLength);
    }
  }

  /// Hard ceiling on any ML-derived or physics-fallback timeout (ms).
  /// Prevents the flood formula (500 + 16·airtime at SF12 ≈ 150s) and an
  /// unstable OLS model from producing multi-minute waits.
  static const int _hardMaxTimeoutMs = 45000;

  /// Calculate timeout for a message based on radio settings and path length.
  /// Returns timeout in milliseconds, considering number of hops.
  ///
  /// [deviceTimeoutMs] is the firmware's own est_timeout from RESP_CODE_SENT.
  /// When ML is absent it is used as the fallback (clamped to physicsMin).
  /// When ML is present it is used as an additional ceiling alongside physicsMax.
  int calculateTimeout({
    required int pathLength,
    int messageBytes = 100,
    String? contactKey,
    int? deviceTimeoutMs,
  }) {
    final airtime = _estimateAirtimeMs(messageBytes);
    final physicsMin = _physicsMinTimeout(pathLength, airtime);
    final physicsMax = _physicsMaxTimeout(pathLength, airtime);

    // Try ML-based prediction
    final mlTimeout = _timeoutPredictionService?.predictTimeout(
      contactKey: contactKey,
      pathLength: pathLength,
      messageBytes: messageBytes,
    );
    if (mlTimeout != null) {
      // Use device est_timeout as a baseline floor when available —
      // the firmware computed it from real airtime. Let the learned ML
      // estimate widen above it up to the hard cap, but never below it.
      final floor = deviceTimeoutMs != null && deviceTimeoutMs > physicsMin
          ? deviceTimeoutMs.clamp(physicsMin, _hardMaxTimeoutMs)
          : physicsMin.clamp(0, _hardMaxTimeoutMs);
      if (pathLength < 0) {
        // Flood: trust ML, only enforce firmware estimate as floor
        if (mlTimeout < floor) {
          return floor.clamp(0, _hardMaxTimeoutMs);
        }
      }
      return mlTimeout.clamp(floor, _hardMaxTimeoutMs);
    }

    // No ML data — prefer device est_timeout (it used real airtime), then physics.
    // Cap the floor to the hard maximum so slow-flood physicsMin cannot exceed
    // the upper bound and make clamp() throw.
    if (deviceTimeoutMs != null && deviceTimeoutMs > 0) {
      final floor = physicsMin.clamp(0, _hardMaxTimeoutMs);
      return deviceTimeoutMs.clamp(floor, _hardMaxTimeoutMs);
    }
    return physicsMax.clamp(0, _hardMaxTimeoutMs);
  }

  /// PUSH_CODE_NEW_ADVERT carries a contact the firmware did NOT store
  /// (type not auto-added, beyond autoadd_max_hops, or storage full;
  /// BaseChatMesh::onAdvertRecv), so it only feeds the discovered list.
  void _handleNewAdvert(Uint8List frame) {
    final contact = Contact.fromFrame(frame);
    if (contact == null || listEquals(contact.publicKey, _selfPublicKey)) {
      return;
    }
    _handleDiscovery(contact, frame);
    _emitMeshEvent(
      AdvertEvent(
        pubkeyHex: contact.publicKeyHex,
        name: contact.name,
        type: contact.type,
        lastSeen: contact.lastSeen,
        receivedAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  /// PUSH_CODE_CONTACT_DELETED: the firmware overwrote this contact to make
  /// room for a new one (auto-add overwrite-oldest).
  void _handleContactDeleted(Uint8List frame) {
    if (frame.length < 1 + pubKeySize) return;
    final keyHex = pubKeyToHex(
      Uint8List.fromList(frame.sublist(1, 1 + pubKeySize)),
    );
    _appDebugLogService?.info(
      'Firmware deleted contact ${keyHex.substring(0, 8)} to make room',
      tag: 'Connector',
    );
    _dropContactFromLists(keyHex);
    _dropContactUnreadCount(keyHex);
    syncAppBadge();
    _knownContactKeys.remove(keyHex);
    if (_contactAddedAt.remove(keyHex) != null) {
      unawaited(_contactAddedAtStore.save(_contactAddedAt));
    }
    _contactsStorageFull = false;
    unawaited(updateKnownDiscovered());
    unawaited(_persistContacts());
    notifyListeners();
  }

  void _handleContact(Uint8List frame, {bool countTowardSync = true}) {
    final contactTmp = Contact.fromFrame(frame);
    if (contactTmp != null) {
      if (countTowardSync && _isLoadingContacts) {
        _contactSyncReceived++;
      }
      if (listEquals(contactTmp.publicKey, _selfPublicKey)) {
        appLogger.info(
          'Ignoring contact with self public key: ${contactTmp.name}',
          tag: 'Connector',
        );
        notifyListeners();
        unawaited(
          removeContact(contactTmp).catchError(
            (e) => appLogger.warn(
              'Failed to remove self contact: $e',
              tag: 'Connector',
            ),
          ),
        );
        return;
      }
      final contact = getFromDiscovered(contactTmp);
      _handleDiscovery(contact, frame, noNotify: true, addActive: true);

      if (contact.type == advTypeRepeater) {
        final removedCount = _contactUnreadCount[contact.publicKeyHex] ?? 0;
        _cachedContactsUnreadTotal = (_cachedContactsUnreadTotal - removedCount)
            .clamp(0, _cachedContactsUnreadTotal);
        _contactUnreadCount.remove(contact.publicKeyHex);
        _unreadStore.saveContactUnreadCount(
          Map<String, int>.from(_contactUnreadCount),
        );
      }
      // Check if this is a new contact
      final isNewContact = !_knownContactKeys.contains(contact.publicKeyHex);
      final existingIndex = _contacts.indexWhere(
        (c) => c.publicKeyHex == contact.publicKeyHex,
      );

      if (existingIndex >= 0) {
        final existing = _contacts[existingIndex];

        appLogger.info(
          'Refreshing contact ${contact.name}: devicePath=${contact.pathLength}, existingOverride=${existing.pathOverride}',
          tag: 'Connector',
        );

        // Preserve user-selected path settings and previously known GPS when
        // refreshed frames omit coordinates (lat/lon encoded as 0,0).
        _contacts[existingIndex] = _mergeRefreshedContact(
          existing,
          contact,
          keepLocationWhenMissing: true,
        );

        appLogger.info(
          'After merge: pathOverride=${_contacts[existingIndex].pathOverride}, devicePath=${_contacts[existingIndex].pathLength}',
          tag: 'Connector',
        );
      } else {
        // A full sync cleared the list; restore a telemetry fix it held.
        final stashed = _telemetryFixesDuringSync.remove(contact.publicKeyHex);
        _contacts.add(
          (stashed == null ? null : _withTelemetryFix(stashed, contact)) ??
              contact,
        );
        appLogger.info(
          'Added new contact ${contact.name}: pathLen=${contact.pathLength}',
          tag: 'Connector',
        );
      }
      _knownContactKeys.add(contact.publicKeyHex);
      _loadMessagesForContact(contact.publicKeyHex);

      // Add path to history if we have a valid path
      if (_pathHistoryService != null && contact.pathLength >= 0) {
        _pathHistoryService!.handlePathUpdated(
          contact,
          initialWeight: _initialRouteWeight,
        );
      }

      notifyListeners();

      // Show notification for new contact (advertisement)
      if (isNewContact && _appSettingsService != null) {
        final settings = _appSettingsService!.settings;
        if (settings.notificationsEnabled && settings.notifyOnNewAdvert) {
          _notificationService.showAdvertNotification(
            contactName: contact.name,
            contactType: contact.typeLabelRaw,
            contactId: contact.publicKeyHex,
          );
        }
      }

      if (!_isLoadingContacts) {
        unawaited(_persistContacts());
      }
    }
  }

  void _handleContactAdvert(Contact contact) {
    if (listEquals(contact.publicKey, _selfPublicKey)) {
      return;
    }

    if (contact.type == advTypeRepeater) {
      final removedCount = _contactUnreadCount[contact.publicKeyHex] ?? 0;
      _cachedContactsUnreadTotal = (_cachedContactsUnreadTotal - removedCount)
          .clamp(0, _cachedContactsUnreadTotal);
      _contactUnreadCount.remove(contact.publicKeyHex);
      _unreadStore.saveContactUnreadCount(
        Map<String, int>.from(_contactUnreadCount),
      );
    }
    // Check if this is a new contact
    final isNewContact = !_knownContactKeys.contains(contact.publicKeyHex);
    final existingIndex = _contacts.indexWhere(
      (c) => c.publicKeyHex == contact.publicKeyHex,
    );

    if (existingIndex >= 0) {
      final existing = _contacts[existingIndex];

      appLogger.info(
        'Refreshing contact ${contact.name}: devicePath=${contact.pathLength}, existingOverride=${existing.pathOverride}',
        tag: 'Connector',
      );

      // CRITICAL: Preserve user's path override when contact is refreshed from device
      _contacts[existingIndex] = _mergeRefreshedContact(existing, contact);

      appLogger.info(
        'After merge: pathOverride=${_contacts[existingIndex].pathOverride}, devicePath=${_contacts[existingIndex].pathLength}',
        tag: 'Connector',
      );
    } else {
      _contacts.add(contact);
      appLogger.info(
        'Added new contact ${contact.name}: pathLen=${contact.pathLength}',
        tag: 'Connector',
      );
    }
    _knownContactKeys.add(contact.publicKeyHex);
    _loadMessagesForContact(contact.publicKeyHex);

    // Add path to history if we have a valid path
    if (_pathHistoryService != null && contact.pathLength >= 0) {
      _pathHistoryService!.handlePathUpdated(
        contact,
        initialWeight: _initialRouteWeight,
      );
    }

    notifyListeners();

    // Show notification for new contact (advertisement)
    if (isNewContact && _appSettingsService != null) {
      final settings = _appSettingsService!.settings;
      if (settings.notificationsEnabled && settings.notifyOnNewAdvert) {
        _notificationService.showAdvertNotification(
          contactName: contact.name,
          contactType: contact.typeLabelRaw,
          contactId: contact.publicKeyHex,
        );
      }
    }

    if (!_isLoadingContacts) {
      unawaited(_persistContacts());
    }
  }

  /// Queues a save of the contact list; adverts and contact replies arrive
  /// many times a second on a busy mesh.
  Future<void> _persistContacts() async {
    _coalescedWrites.schedule(
      'contacts',
      () => _contactStore.saveContacts(_contacts),
    );
  }

  Future<void> _persistDiscoveredContacts() async {
    _coalescedWrites.cancel('discovered');
    await _discoveryContactStore.saveContacts(_discoveredContacts);
  }

  void _scheduleDiscoveredContactsPersist() {
    _coalescedWrites.schedule(
      'discovered',
      () => _discoveryContactStore.saveContacts(_discoveredContacts),
    );
  }

  int _latestContactLastmod() {
    if (_contacts.isEmpty) return 0;
    var latest = 0;
    for (final contact in _contacts) {
      // prefer lastmod per spec, fallback to lastseen
      final source = contact.lastModified ?? contact.lastSeen;
      final seconds = source.millisecondsSinceEpoch ~/ 1000;
      if (seconds > latest) {
        latest = seconds;
      }
    }
    return latest;
  }

  bool _setContactLastMessageAt(int index, DateTime timestamp) {
    final contact = _contacts[index];
    if (contact.type != advTypeChat) return false;
    if (!timestamp.isAfter(contact.lastMessageAt)) return false;
    _contacts[index] = contact.copyWith(lastMessageAt: timestamp);
    return true;
  }

  void _updateContactLastMessageAt(
    String contactKeyHex,
    DateTime timestamp, {
    bool notify = false,
  }) {
    final index = _contacts.indexWhere((c) => c.publicKeyHex == contactKeyHex);
    if (index < 0) return;
    if (!_setContactLastMessageAt(index, timestamp)) return;
    unawaited(_persistContacts());
    if (notify) {
      notifyListeners();
    }
  }

  void _updateContactLastMessageAtByName(
    String senderName,
    DateTime timestamp, {
    Uint8List? pathBytes,
    int? pathHashWidth,
    bool notify = false,
  }) {
    final normalized = senderName.trim().toLowerCase();
    final hasName = normalized.isNotEmpty && normalized != 'unknown';
    var updated = false;
    var matchedByName = false;

    if (hasName) {
      for (var i = 0; i < _contacts.length; i++) {
        final contact = _contacts[i];
        if (contact.type != advTypeChat) continue;
        if (contact.name.trim().toLowerCase() == normalized) {
          matchedByName = true;
          updated = _setContactLastMessageAt(i, timestamp) || updated;
        }
      }
    }

    if (!matchedByName && pathBytes != null && pathBytes.isNotEmpty) {
      final matches = <int>[];
      for (var i = 0; i < _contacts.length; i++) {
        final contact = _contacts[i];
        if (contact.type != advTypeChat) continue;
        if (_pathMatchesContact(
          pathBytes,
          contact.publicKey,
          pathHashWidth: pathHashWidth,
        )) {
          matches.add(i);
        }
      }
      if (matches.length == 1) {
        updated = _setContactLastMessageAt(matches.first, timestamp) || updated;
      }
    }

    if (updated) {
      unawaited(_persistContacts());
      if (notify) {
        notifyListeners();
      }
    }
  }

  bool _pathMatchesContact(
    Uint8List pathBytes,
    Uint8List publicKey, {
    int? pathHashWidth,
  }) {
    final w = pathHashWidth ?? _pathHashByteWidth;
    if (pathBytes.isEmpty || publicKey.length < w) return false;
    for (int i = 0; i + w <= pathBytes.length; i += w) {
      final prefix = pathBytes.sublist(i, i + w);
      if (_matchesPrefix(publicKey, prefix)) {
        return true;
      }
    }
    return false;
  }

  Future<void> _handleIncomingMessage(
    Uint8List frame, {
    bool alreadyAdvancedQueueSync = false,
    bool isUnknownSenderReplay = false,
  }) async {
    if (_selfPublicKey == null) return;

    // If we're syncing the queued messages, advance the queue immediately
    // before any potentially long async work (like translation/notifications).
    if (_isSyncingQueuedMessages && !alreadyAdvancedQueueSync) {
      _handleQueuedMessageReceived();
    }

    var message = _parseContactMessage(frame);

    // Unknown sender: the firmware has already dropped this message from its
    // offline queue, so hold it until the sender's CONTACT frame arrives
    // rather than re-parsing before the refresh has delivered anything.
    if (message == null && !isUnknownSenderReplay) {
      final senderPrefix = _extractSenderPrefix(frame);
      if (senderPrefix != null &&
          !_contacts.any((c) => _matchesPrefix(c.publicKey, senderPrefix))) {
        debugPrint('Message from unknown contact; holding until contacts load');
        _holdUnknownSenderMessage(frame);
        if (!_isLoadingContacts) {
          try {
            await refreshContactsSinceLastmod();
          } catch (e) {
            appLogger.warn(
              'Contact refresh for unknown sender failed: $e',
              tag: 'Connector',
            );
          }
        }
        return;
      }
    }

    if (message != null) {
      if (!message.isOutgoing) {
        _lastContactMsgRxTime = DateTime.now();
      }
      // Ignore messages from self (device hearing its own broadcast)
      // BUT allow repeated messages (pathLength indicates it went through repeater)
      if (_selfPublicKey != null &&
          message.senderKeyHex == pubKeyToHex(_selfPublicKey!) &&
          (message.pathLength == null || message.pathLength == 0)) {
        debugPrint('Ignoring direct message from self');
        return;
      }

      final contact = _contacts.cast<Contact?>().firstWhere(
        (c) => c?.publicKeyHex == message!.senderKeyHex,
        orElse: () => null,
      );
      if (contact != null) {
        message = message.copyWith(
          pathLength: contact.pathLength < 0 ? -1 : contact.pathLength,
          pathBytes: contact.pathLength < 0 ? Uint8List(0) : contact.path,
        );
      }
      if (contact != null) {
        _updateContactLastMessageAt(contact.publicKeyHex, message.timestamp);
      }
      var replaced = const <Message>[];
      if (contact?.type == advTypeChat &&
          !message.isCli &&
          !message.isSmazCompressed) {
        final joined = _fragments.accept(
          conversation: message.senderKeyHex,
          sender: message.senderKeyHex,
          text: message.text,
          timestamp: message.timestamp,
          messageId: message.messageId,
        );
        if (joined != null) {
          if (joined.isRepeat) return;
          final messages = _conversations[message.senderKeyHex] ?? [];
          replaced = [
            for (final m in messages)
              if (joined.replaces.contains(m.messageId)) m,
          ];
          messages.removeWhere(replaced.contains);
          final decoded = Smaz.tryDecodePrefixed(joined.payload);
          message = Message(
            senderKey: message.senderKey,
            text: decoded ?? joined.payload,
            timestamp: joined.timestamp,
            receivedAt: message.receivedAt,
            isOutgoing: false,
            isSmazCompressed: decoded != null,
            status: message.status,
            pathLength: message.pathLength,
            pathBytes: message.pathBytes,
          );
        }
      }
      if (!message.isOutgoing) {
        final existing = _conversations[message.senderKeyHex];
        final incomingTimestamp = message.timestamp.millisecondsSinceEpoch;
        if (existing != null && existing.isNotEmpty) {
          final last = existing.last;
          if (!last.isOutgoing &&
              last.timestamp.millisecondsSinceEpoch == incomingTimestamp &&
              last.text == message.text) {
            return;
          }
        }
      }
      message = _withReplyTarget(message, contact);
      _addMessage(message.senderKeyHex, message);
      // Listeners get the whole text, not the unreadable start of it.
      if (!MessageFragments.isCompressedStart(message.text)) {
        _emitDirectTextEvent(message);
      }
      if (replaced.isEmpty) _maybeIncrementContactUnread(message);
      notifyListeners();

      // Show notification for new incoming message (run async with translation)
      // An unreadable compressed start waits for the whole message to notify.
      if (!message.isOutgoing &&
          !message.isCli &&
          !MessageFragments.isCompressedStart(message.text) &&
          replaced.every((m) => MessageFragments.isCompressedStart(m.text)) &&
          _appSettingsService != null) {
        final settings = _appSettingsService!.settings;
        if (settings.notificationsEnabled && settings.notifyOnNewMessage) {
          final msg = message; // capture for closure
          final c = contact; // capture contact reference
          unawaited(() async {
            final translationResult = await translateContactMessage(
              msg.senderKeyHex,
              msg,
            );
            if (c?.type == advTypeChat) {
              final resolvedText =
                  (translationResult != null &&
                      translationResult.status ==
                          MessageTranslationStatus.completed &&
                      translationResult.translatedText.trim().isNotEmpty)
                  ? translationResult.translatedText.trim()
                  : msg.bodyText.trim();
              await _notificationService.showMessageNotification(
                contactName: c?.name ?? 'Unknown',
                message: resolvedText,
                urlImagesEnabled:
                    c != null && isContactUrlImagesEnabled(c.publicKeyHex),
                contactId: msg.senderKeyHex,
                badgeCount: getTotalUnreadCount(),
              );
            } else if (c?.type == advTypeRoom) {
              final resolvedText =
                  (translationResult != null &&
                      translationResult.status ==
                          MessageTranslationStatus.completed &&
                      translationResult.translatedText.trim().isNotEmpty)
                  ? translationResult.translatedText.trim()
                  : msg.bodyText.trim();
              await _notificationService.showMessageNotification(
                contactName: c?.name ?? 'Unknown Room',
                message: resolvedText,
                urlImagesEnabled:
                    c != null && isContactUrlImagesEnabled(c.publicKeyHex),
                contactId: msg.senderKeyHex,
                badgeCount: getTotalUnreadCount(),
              );
            }
          }());
        }
      }
    }
  }

  /// Links an incoming `@[name] ` message to the message it answers. The wire
  /// only names the sender, so as in channels that is their latest message,
  /// ours included; without one the text stays as it came.
  Message _withReplyTarget(Message message, Contact? contact) {
    if (contact == null || message.isOutgoing || message.isCli) return message;
    final name = ChannelMessage.parseReplyMention(message.text)?.mentionedNode;
    final messages = _conversations[message.senderKeyHex];
    if (name == null || messages == null) return message;
    // Room posts name their author by key prefix.
    final isRoom = contact.type == advTypeRoom;
    final authors = isRoom
        ? allContactsUnfiltered.where((c) => c.name == name).toList()
        : const <Contact>[];
    bool isFromNamed(Message m) => m.isOutgoing
        ? selfName == name
        : isRoom && m.fourByteRoomContactKey.isNotEmpty
        ? authors.any(
            (c) => _matchesPrefix(c.publicKey, m.fourByteRoomContactKey),
          )
        : contact.name == name;
    for (final m in messages.reversed) {
      if (m.isCli || !isFromNamed(m)) continue;
      return message.copyWith(
        replyTo: MessageReply(
          messageId: m.messageId,
          senderName: name,
          text: m.bodyText,
        ),
      );
    }
    return message;
  }

  Message? _parseContactMessage(Uint8List frame) {
    if (frame.isEmpty) {
      appLogger.warn('Received empty frame, ignoring');
      return null;
    }
    final reader = BufferReader(frame);

    try {
      final code = reader.readByte();
      if (code != respCodeContactMsgRecv && code != respCodeContactMsgRecvV3) {
        appLogger.warn(
          'Unexpected message code: $code, expected contact message receive codes',
        );
        return null;
      }

      // Companion radio layout:
      // [code][snr?][res?][res?][prefix x6][path_len][txt_type][timestamp x4][extra?][text...]
      // double snr = 0;
      if (code == respCodeContactMsgRecvV3) {
        // Older firmware layout with SNR as a signed byte after the code
        // snr = reader.readInt8().toDouble() * 4; // SNR in dB, scaled by 4
        reader.skipBytes(1); // Skip SNR byte
        reader.skipBytes(2); // Skip reserved bytes
      }

      final senderPrefix = reader.readBytes(6);
      final pathLength = reader.readByte();
      final txtType = reader.readByte();
      final timestampRaw = reader.readUInt32LE();
      final timestamp = DateTime.fromMillisecondsSinceEpoch(
        timestampRaw * 1000,
      );

      // Companion frames carry the raw TXT_TYPE (0..3); legacy firmware sent
      // it shifted into the upper six bits like the over-the-air flags byte.
      final type = txtType <= _txtTypeCliCommand ? txtType : txtType >> 2;
      final isSigned = type == txtTypeSigned;
      final Uint8List? roomAuthorPrefix;
      if (isSigned) {
        // Room-server pushed posts use signed/plain contact messages where this
        // 4-byte "signature" field is actually the original author's pubkey
        // prefix. Keep it as metadata; the text starts after these bytes.
        roomAuthorPrefix = reader.readBytes(4);
      } else {
        roomAuthorPrefix = null;
      }

      final msgText = reader.readCString();

      final isPlain = type == txtTypePlain || isSigned;
      // TXT_TYPE_CLI_COMMAND is a remote CLI command the firmware did not run
      // (sender lacks remote-CLI permission); show it as CLI, never as chat.
      final isCli = type == txtTypeCliData || type == _txtTypeCliCommand;
      if (!isPlain && !isCli) {
        appLogger.warn('Unknown message type received: txtType=$txtType');
        return null;
      }

      if (msgText.isEmpty) {
        appLogger.warn('Received message with empty text, ignoring');
        return null;
      }
      final smazDecoded = isCli ? null : Smaz.tryDecodePrefixed(msgText);
      final decodedText = smazDecoded ?? msgText;

      final contact = _contacts.cast<Contact?>().firstWhere(
        (c) => c != null && _matchesPrefix(c.publicKey, senderPrefix),
        orElse: () => null,
      );
      if (contact == null) {
        appLogger.warn(
          'Received message from unknown contact with prefix: ${senderPrefix.map((b) => b.toRadixString(16).padLeft(2, '0').toUpperCase()).join('')}',
        );
        return null;
      }

      return Message(
        senderKey: contact.publicKey,
        text: decodedText,
        timestamp: timestamp,
        receivedAt: DateTime.now(),
        isOutgoing: false,
        isCli: isCli,
        isSmazCompressed: smazDecoded != null,
        status: MessageStatus.delivered,
        pathLength: pathLength == 0xFF ? null : (pathLength & 0x3F),
        pathBytes: Uint8List(0),
        fourByteRoomContactKey: roomAuthorPrefix,
      );
    } catch (e) {
      appLogger.warn('Error parsing contact direct message: $e');
      return null;
    }
  }

  bool _matchesPrefix(Uint8List fullKey, Uint8List prefix) {
    if (fullKey.length < prefix.length) return false;
    for (int i = 0; i < prefix.length; i++) {
      if (fullKey[i] != prefix[i]) return false;
    }
    return true;
  }

  Uint8List? _extractSenderPrefix(Uint8List frame) {
    if (frame.isEmpty) return null;
    final code = frame[0];
    if (code != respCodeContactMsgRecv && code != respCodeContactMsgRecvV3) {
      return null;
    }

    final prefixOffset = code == respCodeContactMsgRecvV3 ? 4 : 1;
    const prefixLen = 6;

    if (frame.length < prefixOffset + prefixLen) return null;

    return frame.sublist(prefixOffset, prefixOffset + prefixLen);
  }

  void _ensureContactSmazSettingLoaded(String contactKeyHex) {
    if (_contactSmazEnabled.containsKey(contactKeyHex)) return;
    _contactSettingsStore.loadSmazEnabled(contactKeyHex).then((enabled) {
      if (_contactSmazEnabled.containsKey(contactKeyHex)) return;
      _contactSmazEnabled[contactKeyHex] = enabled;
      notifyListeners();
    });
  }

  void _ensureContactCyr2LatSettingLoaded(String contactKeyHex) {
    if (_contactCyr2LatEnabled.containsKey(contactKeyHex)) return;
    _contactSettingsStore.loadCyr2LatEnabled(contactKeyHex).then((enabled) {
      if (_contactCyr2LatEnabled.containsKey(contactKeyHex)) return;
      _contactCyr2LatEnabled[contactKeyHex] = enabled;
      notifyListeners();
    });
  }

  void _ensureContactUrlImagesSettingLoaded(String contactKeyHex) {
    if (_contactUrlImagesEnabled.containsKey(contactKeyHex)) return;
    _contactSettingsStore.loadUrlImagesEnabled(contactKeyHex).then((enabled) {
      if (_contactUrlImagesEnabled.containsKey(contactKeyHex)) return;
      _contactUrlImagesEnabled[contactKeyHex] = enabled;
      notifyListeners();
    });
  }

  void _ensureContactCyr2LatProfileLoaded(String contactKeyHex) {
    if (_contactCyr2LatProfileId.containsKey(contactKeyHex)) return;
    _contactSettingsStore.loadCyr2LatProfileId(contactKeyHex).then((profileId) {
      if (_contactCyr2LatProfileId.containsKey(contactKeyHex)) return;
      _contactCyr2LatProfileId[contactKeyHex] = profileId;
      notifyListeners();
    });
  }

  void _ensureChannelCyr2LatSettingLoaded(int channelIndex) {
    if (_channelCyr2LatEnabled.containsKey(channelIndex)) return;
    final channelId = _slotChannelIds[channelIndex];
    if (channelId == null) return;
    _channelSettingsStore.loadCyr2LatEnabled(channelId).then((enabled) {
      if (_channelCyr2LatEnabled.containsKey(channelIndex)) return;
      _channelCyr2LatEnabled[channelIndex] = enabled;
      notifyListeners();
    });
  }

  void _ensureChannelCyr2LatProfileLoaded(int channelIndex) {
    if (_channelCyr2LatProfileId.containsKey(channelIndex)) return;
    final channelId = _slotChannelIds[channelIndex];
    if (channelId == null) return;
    _channelSettingsStore.loadCyr2LatProfileId(channelId).then((profileId) {
      if (_channelCyr2LatProfileId.containsKey(channelIndex)) return;
      _channelCyr2LatProfileId[channelIndex] = profileId;
      notifyListeners();
    });
  }

  String? getChannelCyr2LatProfileId(int channelIndex) {
    _ensureChannelCyr2LatProfileLoaded(channelIndex);
    return _channelCyr2LatProfileId[channelIndex];
  }

  Future<void> setChannelCyr2LatProfileId(
    int channelIndex,
    String? profileId,
  ) async {
    if (_channelCyr2LatProfileId[channelIndex] == profileId) return;
    final channelId = _channelIdForSlot(channelIndex);
    if (channelId != null) {
      await _channelSettingsStore.saveCyr2LatProfileId(channelId, profileId);
    }
    for (final slot in _slotsSharingChannel(channelIndex)) {
      _channelCyr2LatProfileId[slot] = profileId;
    }
    notifyListeners();
  }

  String? getContactCyr2LatProfileId(String contactKeyHex) {
    _ensureContactCyr2LatProfileLoaded(contactKeyHex);
    return _contactCyr2LatProfileId[contactKeyHex];
  }

  Future<void> setContactCyr2LatProfileId(
    String contactKeyHex,
    String? profileId,
  ) async {
    if (_contactCyr2LatProfileId[contactKeyHex] == profileId) return;
    await _contactSettingsStore.saveCyr2LatProfileId(contactKeyHex, profileId);
    _contactCyr2LatProfileId[contactKeyHex] = profileId;
    notifyListeners();
  }

  /// Most bytes a message to [contact] may take once prepared: two packets in
  /// a chat with compression on, else one. Rooms cut posts shorter than a full
  /// packet and drop a second post sent within a second, so never two there.
  int maxContactPayloadBytes(Contact contact) =>
      contact.type == advTypeChat &&
          contactCompressionMode(contact.publicKeyHex) !=
              ChatCompressionMode.off
      ? MessageFragments.maxPayloadBytes(maxContactMessageBytes())
      : maxContactMessageBytes();

  /// Like [maxContactPayloadBytes], for a channel.
  int maxChannelPayloadBytes(int channelIndex) {
    final packetBytes = maxChannelMessageBytes(selfName);
    return channelCompressionMode(channelIndex) == ChatCompressionMode.off
        ? packetBytes
        : MessageFragments.maxPayloadBytes(packetBytes);
  }

  /// Prepares contact outbound text by applying SMAZ encoding if enabled.
  /// This should be used to transform text before computing ACK hashes.
  String prepareContactOutboundText(Contact contact, String text) =>
      prepareContactOutbound(contact, text).text;

  ({String text, bool isSmazCompressed}) prepareContactOutbound(
    Contact contact,
    String text,
  ) {
    // Fragments are cut from text that is already prepared.
    if (_startingDmFragment?.packet == text ||
        _dmFragments.values.any((f) => f.packet == text)) {
      return (text: text, isSmazCompressed: false);
    }
    final trimmed = text.trim();
    final isStructuredPayload =
        trimmed.startsWith('g:') ||
        trimmed.startsWith('m:') ||
        trimmed.startsWith('V1|') ||
        // MCOimg text tokens are opaque Base91 and must reach the radio byte
        // for byte; SMAZ/Cyr2Lat would corrupt them.
        trimmed.startsWith('im3:') ||
        trimmed.startsWith('im4:');
    if (!isStructuredPayload) {
      if (isContactSmazEnabled(contact.publicKeyHex)) {
        final encoded = Smaz.encodeIfSmaller(text);
        return (text: encoded, isSmazCompressed: encoded != text);
      } else if (isContactCyr2LatEnabled(contact.publicKeyHex)) {
        final profileId = getContactCyr2LatProfileId(contact.publicKeyHex);
        final profile = profileId != null && _appSettingsService != null
            ? _appSettingsService!.getCyr2LatProfileById(profileId)
            : null;
        if (profile != null) {
          Cyr2Lat.setCharMap(profile.charMap);
        } else {
          // Use global profile
          final globalProfile = _appSettingsService
              ?.getSelectedCyr2LatProfile();
          if (globalProfile != null) {
            Cyr2Lat.setCharMap(globalProfile.charMap);
          }
        }
        return (text: Cyr2Lat.encode(text), isSmazCompressed: false);
      }
    }
    return (text: text, isSmazCompressed: false);
  }

  String prepareChannelOutboundText(int channelIndex, String text) =>
      prepareChannelOutbound(channelIndex, text).text;

  ({String text, bool isSmazCompressed}) prepareChannelOutbound(
    int channelIndex,
    String text,
  ) {
    final trimmed = text.trim();
    final isStructuredPayload =
        trimmed.startsWith('g:') ||
        trimmed.startsWith('m:') ||
        // MCOimg text tokens are opaque Base91 and must reach the radio byte
        // for byte; SMAZ/Cyr2Lat would corrupt them.
        trimmed.startsWith('im3:') ||
        trimmed.startsWith('im4:');
    if (!isStructuredPayload) {
      if (isChannelSmazEnabled(channelIndex)) {
        final encoded = Smaz.encodeIfSmaller(text);
        return (text: encoded, isSmazCompressed: encoded != text);
      } else if (isChannelCyr2LatEnabled(channelIndex)) {
        final profileId = getChannelCyr2LatProfileId(channelIndex);
        final profile = profileId != null && _appSettingsService != null
            ? _appSettingsService!.getCyr2LatProfileById(profileId)
            : null;
        if (profile != null) {
          Cyr2Lat.setCharMap(profile.charMap);
        } else {
          // Use global profile
          final globalProfile = _appSettingsService
              ?.getSelectedCyr2LatProfile();
          if (globalProfile != null) {
            Cyr2Lat.setCharMap(globalProfile.charMap);
          }
        }
        return (text: Cyr2Lat.encode(text), isSmazCompressed: false);
      }
    }
    return (text: text, isSmazCompressed: false);
  }

  // Falls back to the cached channel list, which stays populated while a
  // channel refresh has temporarily emptied _channels.
  String _channelDisplayName(int channelIndex) =>
      _findChannelByIndex(channelIndex)?.muteKey ?? 'Channel $channelIndex';

  void _maybeNotifyChannelMessage(
    ChannelMessage message, {
    String? channelName,
    TranslationResult? translationResult,
  }) {
    if (message.isOutgoing || _appSettingsService == null) return;
    final channelIndex = message.channelIndex;
    if (channelIndex == null) return;

    final settings = _appSettingsService!.settings;
    if (!settings.notificationsEnabled || !settings.notifyOnNewChannelMessage) {
      return;
    }

    final label = channelName ?? _channelDisplayName(channelIndex);
    final notificationMode = _appSettingsService!.getChannelNotificationMode(
      label,
    );

    // Check if channel is muted
    if (notificationMode == ChannelNotificationMode.muted) return;

    // Callers notify after awaiting translation, and the user may mark the
    // message as spam meanwhile; that replaces the stored copy, not the
    // [message] the caller captured. Go by the stored state.
    final stored = _loadedChannelMessage(channelIndex, message.messageId);
    if (stored != null && stored.isFiltered) return;

    // Reuse translation result only if completed and non-empty; else use original text
    final resolvedText =
        (translationResult != null &&
            translationResult.status == MessageTranslationStatus.completed &&
            translationResult.translatedText.trim().isNotEmpty)
        ? translationResult.translatedText.trim()
        : message.text.trim();

    // Mentions are matched on the untranslated text.
    if (notificationMode == ChannelNotificationMode.mentionsOnly) {
      if (!textMentionsName(message.originalText ?? message.text, _selfName)) {
        return;
      }
    }

    unawaited(() async {
      await _notificationService.showChannelMessageNotification(
        channelName: label,
        senderName: message.senderName,
        message: resolvedText,
        urlImagesEnabled: isChannelUrlImagesEnabled(channelIndex),
        channelIndex: message.channelIndex,
        badgeCount: getTotalUnreadCount(),
      );
    }());
  }

  /// Whether [text] mentions [name], case-insensitively, as either
  /// `@[name]` (the reply/mention prefix the app sends) or a plain `@name`.
  /// The plain form needs a word boundary on both sides, so `@bobby` does
  /// not mention `bob` and `x@bob.com` is not a mention. Names containing
  /// spaces must be written out in full.
  @visibleForTesting
  static bool textMentionsName(String text, String? name) {
    if (name == null || name.isEmpty) return false;
    final escaped = RegExp.escape(name);
    return RegExp(
      '@\\[$escaped\\]|(?<![\\p{L}\\p{N}_])@$escaped(?![\\p{L}\\p{N}_])',
      caseSensitive: false,
      unicode: true,
    ).hasMatch(text);
  }

  /// Handles RESP_CODE_CHANNEL_DATA_RECV (GRP_DATA). The frame is parsed once,
  /// emitted on [meshEvents] whatever its data type, and then dispatched by
  /// application data type: MCOimg `0x0120` is handled whenever the envelope
  /// decodes, independent of the AEIC model; AEIC `0xAE1C` keeps its existing
  /// `imageMessagesEnabled` gate; anything else goes no further.
  void _handleIncomingChannelData(Uint8List frame) {
    // Anchor the post-RX backoff for our own next channel send, exactly as
    // _handleIncomingChannelMessage does.
    _lastChannelMsgRxTime = DateTime.now();
    final parsed = parseChannelDataFrame(frame);
    if (parsed == null) return;
    _emitChannelData(parsed, outgoing: false);
    if (isMcoimgChannelDataType(parsed.dataType)) {
      _handleIncomingMcoimgChannelData(parsed);
      return;
    }
    if (parsed.dataType != dataTypeAeicImage) return;
    // Web: the AEIC image model is too big for a browser (image-messages.md).
    // MCOimg is pure Dart and is handled above regardless of platform.
    if (PlatformInfo.isWeb) return;
    if (!(_appSettingsService?.settings.imageMessagesEnabled ?? false)) return;
    final outcome = _imageTransport?.handleFrame(frame);
    if (outcome == null) return; // Not an AEIC image chunk.
    _onImageChunk?.call(outcome);
    notifyListeners();
  }

  /// Decodes the MCO Advanced envelope from a parsed response-27 frame and
  /// forwards image payloads to [onMcoimgChannelData]. Non-image subtypes
  /// (MCMP/MCOtxt/unknown) are left alone.
  void _handleIncomingMcoimgChannelData(ParsedChannelData parsed) {
    final envelope = decodeMcoimgEnvelope(parsed.payload);
    if (envelope == null) return;
    switch (envelope.dispatch) {
      case McoimgChannelDispatch.imageV3:
      case McoimgChannelDispatch.imageV4:
      case McoimgChannelDispatch.unsupportedImageVersion:
        break;
      case McoimgChannelDispatch.notApplicable:
      case McoimgChannelDispatch.notAnImage:
        return;
    }
    // Channel data is held back until the slot map is confirmed (see
    // _handleFrame), so the slot is trustworthy here. A slot with no channel
    // has nowhere to show the image, as for channel text.
    final channelId = channelIdForSlot(parsed.channelIndex);
    if (channelId == null) return;
    final incoming = McoimgIncomingChannelData(
      channelIndex: parsed.channelIndex,
      channelId: channelId,
      snrRaw: parsed.snrRaw,
      pathLenByte: parsed.pathLenByte,
      senderName: envelope.senderName,
      envelope: envelope,
      receivedAt: DateTime.now(),
    );
    final isNew = _onMcoimgChannelData?.call(incoming) ?? false;
    if (isNew &&
        !isMcoimgImageHidden(parsed.channelIndex, envelope.senderName)) {
      // The same unread and notification decisions as channel text (mute,
      // mentions-only, active channel), without adding a text message to the
      // channel history: the image lives in the MCOimg store.
      final message = ChannelMessage(
        senderKey: null,
        senderName: envelope.senderName,
        text: NotificationService.binaryImageText,
        timestamp: incoming.receivedAt,
        receivedAt: incoming.receivedAt,
        isOutgoing: false,
        status: ChannelMessageStatus.sent,
        channelIndex: parsed.channelIndex,
      );
      _maybeIncrementChannelUnread(message, isNew: true);
      _maybeNotifyChannelMessage(message);
    }
    notifyListeners();
  }

  /// Whether the message filter hides MCOimg images from [senderName] on
  /// [channelIndex]. Only sender rules apply to images (the claimed envelope
  /// name, which is not authenticated).
  bool isMcoimgImageHidden(int channelIndex, String senderName) {
    return _messageFilterService?.senderRuleVerdict(
          channelId: _messageFilterChannelIdForSlot(channelIndex),
          sender: senderName,
        ) !=
        null;
  }

  void _handleIncomingChannelMessage(Uint8List frame) async {
    // If we're syncing the queued messages, advance the queue immediately
    // before any potentially long async work (like translation/notifications).
    if (_isSyncingQueuedMessages) {
      _handleQueuedMessageReceived();
    }
    final parsed = ChannelMessage.fromFrame(frame);
    if (parsed != null && parsed.channelIndex != null) {
      if (_shouldDropSelfChannelMessage(parsed.senderName, parsed.pathBytes)) {
        return;
      }
      _lastChannelMsgRxTime = DateTime.now();
      final contentHash = _computeContentHash(
        parsed.channelIndex!,
        parsed.timestamp.millisecondsSinceEpoch ~/ 1000,
        '${parsed.senderName}: ${parsed.text}',
      );
      final incoming = parsed.copyWith(packetHash: contentHash);
      final filterChannelId = _messageFilterChannelIdForSlot(
        parsed.channelIndex!,
      );
      _updateContactLastMessageAtByName(
        incoming.senderName,
        incoming.timestamp,
        pathBytes: incoming.pathBytes,
        pathHashWidth: incoming.pathHashWidth,
      );
      _ingestChannelMessage(incoming, filterChannelId: filterChannelId);
    }
  }

  /// Stores a channel message or fragment heard from the mesh, then counts,
  /// translates and notifies it when it is new.
  void _ingestChannelMessage(
    ChannelMessage incoming, {
    required String filterChannelId,
    String? channelName,
  }) {
    final slot = incoming.channelIndex!;
    final joined = incoming.isSmazCompressed
        ? null
        : _fragments.accept(
            conversation: filterChannelId,
            sender: incoming.senderName,
            text: incoming.text,
            timestamp: incoming.timestamp,
            messageId: incoming.messageId,
          );
    var replaced = const <ChannelMessage>[];
    if (joined != null) {
      final messages = _channelMessages[_canonicalSlot(slot)] ?? [];
      replaced = [
        for (final m in messages)
          if (joined.replaces.contains(m.messageId)) m,
      ];
      messages.removeWhere(replaced.contains);
      final decoded = Smaz.tryDecodePrefixed(joined.payload);
      // No packet hash: it is one packet's, and the message came in two.
      incoming = ChannelMessage(
        senderName: incoming.senderName,
        text: decoded ?? joined.payload,
        timestamp: joined.timestamp,
        receivedAt: incoming.receivedAt,
        isOutgoing: false,
        isSmazCompressed: decoded != null,
        status: incoming.status,
        pathLength: incoming.pathLength,
        pathHashWidth: incoming.pathHashWidth,
        pathBytes: incoming.pathBytes,
        channelIndex: slot,
        region: incoming.region,
      );
    }
    final wasCounted = replaced.any((m) => !m.isFiltered);
    final wasNotified = replaced.any(
      (m) => !m.isFiltered && !MessageFragments.isCompressedStart(m.text),
    );

    // Filtered after dedup, so mesh repeats of one message are evaluated
    // (and counted by the duplicate tracker) once.
    final stored = _addChannelMessage(
      slot,
      incoming,
      filterIfNew: (m) => _applyMessageFilter(filterChannelId, m),
    );
    final isNew = stored != null;
    final message = _withFilterOf(incoming, stored);
    // Unreadable until its second packet arrives, so nothing to learn from,
    // translate, notify or hand to event listeners.
    final isReadable = !MessageFragments.isCompressedStart(message.text);
    if (isReadable) _recordCleanChannelMessage(message, isNew: isNew);
    // Filtered messages are stored but never count as unread, notify,
    // get auto-translated or reach event listeners.
    if (!message.isFiltered) {
      if (isNew && isReadable) _emitChannelTextEvent(message);
      if (!wasCounted) _maybeIncrementChannelUnread(message, isNew: isNew);
    } else if (wasCounted) {
      final unread = _findChannelByIndex(slot)?.unreadCount ?? 0;
      if (unread > 0) setChannelUnreadCount(slot, unread - 1);
    }
    notifyListeners();
    if (isNew && isReadable && !wasNotified && !message.isFiltered) {
      // Run translation + notification asynchronously to avoid blocking
      unawaited(() async {
        final translationResult = await translateChannelMessage(slot, message);
        _maybeNotifyChannelMessage(
          message,
          channelName: channelName,
          translationResult: translationResult,
        );
      }());
    }
  }

  /// The channel of a heard channel packet (GRP_TXT or GRP_DATA payload) on
  /// one of this radio's channels, with the data type and data for GRP_DATA
  /// and the sender, text and the sender's clock for GRP_TXT; null when it is
  /// for another channel. [compressed] says the text was sent SMAZ
  /// compressed.
  ChannelPacketRead? readChannelPacket(int payloadType, Uint8List payload) {
    if (payload.length < 2) return null;
    final encrypted = Uint8List.fromList(payload.sublist(1));
    final channels = _channels.isNotEmpty ? _channels : _cachedChannels;
    for (final channel in channels) {
      if (channel.isEmpty || _computeChannelHash(channel.psk) != payload[0]) {
        continue;
      }
      final plain = _decryptPayload(channel.psk, encrypted);
      if (plain == null) continue;
      if (payloadType == _payloadTypeGroupData) {
        // Plaintext: data_type (uint16 LE), data_len, data (padded to 16).
        return (
          channel: channel,
          dataType: plain.length < 2 ? null : plain[0] | (plain[1] << 8),
          data: plain.length < 3
              ? null
              : Uint8List.sublistView(
                  plain,
                  3,
                  math.min(plain.length, 3 + plain[2]),
                ),
          sender: null,
          text: null,
          sentAt: null,
          compressed: false,
        );
      }
      if (plain.length < 6 || (plain[4] >> 2) != 0) {
        return (
          channel: channel,
          dataType: null,
          data: null,
          sender: null,
          text: null,
          sentAt: null,
          compressed: false,
        );
      }
      final reader = BufferReader(plain);
      final sentAt = DateTime.fromMillisecondsSinceEpoch(
        reader.readUInt32LE() * 1000,
      );
      reader.skipBytes(1);
      final whole = reader.readCString();
      final parsed = _splitSenderText(whole);
      final decoded = Smaz.tryDecodePrefixed(parsed.text);
      return (
        channel: channel,
        dataType: null,
        data: null,
        // No "name: " in front: no sender, rather than "Unknown".
        sender: identical(parsed.text, whole) ? null : parsed.senderName,
        text: decoded ?? parsed.text,
        sentAt: sentAt,
        compressed: decoded != null,
      );
    }
    return null;
  }

  void _handleLogRxData(RawPacket packet) async {
    try {
      if (packet.payloadType == _payloadTypeGroupData) {
        _handleImageEcho(packet);
        return;
      }
      if (packet.payloadType != _payloadTypeGroupText) return;

      final payload = BufferReader(packet.payload);
      final channelHash = payload.readByte();
      final encrypted = Uint8List.fromList(payload.readRemainingBytes());

      // Use cached channels as fallback if live channels not yet loaded
      final channelsToSearch = _channels.isNotEmpty
          ? _channels
          : _cachedChannels;
      for (final channel in channelsToSearch) {
        if (channel.isEmpty) continue;
        final hash = _computeChannelHash(channel.psk);
        if (hash != channelHash) continue;
        try {
          final decryptedBytes = _decryptPayload(channel.psk, encrypted);
          if (decryptedBytes == null || decryptedBytes.length < 6) continue;
          final decrypted = BufferReader(decryptedBytes);

          final timestampRaw = decrypted.readUInt32LE();
          final txtType = decrypted.readByte();
          if ((txtType >> 2) != 0) {
            return;
          }

          final text = decrypted.readCString();
          final parsed = _splitSenderText(text);
          final smazDecoded = Smaz.tryDecodePrefixed(parsed.text);
          final decodedText = smazDecoded ?? parsed.text;
          if (_shouldDropSelfChannelMessage(
            parsed.senderName,
            packet.pathBytes,
          )) {
            return;
          }

          // File the message under the channel this PSK is now in, which
          // may not be the slot the channel list says.
          final channelId = channel.storageId;
          final slot = _channelMapConfirmed && channelId != null
              ? _slotForChannelId(channelId)
              : null;
          if (slot == null) {
            debugPrint(
              '[RxLog] No confirmed slot holds channel $channelId; dropped',
            );
            return;
          }

          final pktHash = computePacketHash(packet.payloadType, packet.payload);

          final incoming = (ChannelMessage(
            senderKey: null,
            senderName: parsed.senderName,
            text: decodedText,
            timestamp: DateTime.fromMillisecondsSinceEpoch(timestampRaw * 1000),
            receivedAt: DateTime.now(),
            isOutgoing: false,
            isSmazCompressed: smazDecoded != null,
            status: ChannelMessageStatus.sent,
            pathLength: packet.isFlood ? packet.hopCount : 0,
            pathHashWidth: packet.pathHashWidth,
            pathBytes: packet.pathBytes,
            channelIndex: slot,
            region: resolveTransportRegion(packet),
            packetHash: pktHash,
          ));

          _updateContactLastMessageAtByName(
            parsed.senderName,
            incoming.timestamp,
            pathBytes: incoming.pathBytes,
            pathHashWidth: incoming.pathHashWidth,
          );
          final filterChannelId = messageFilterChannelId(channel);
          _ingestChannelMessage(
            incoming,
            filterChannelId: filterChannelId,
            channelName: channel.muteKey,
          );
          return;
        } catch (e) {
          appLogger.warn('Decryption failed for channel ${channel.index}: $e');
        }
      }
    } catch (e) {
      appLogger.warn('Error handling log RX data frame: $e');
    }
  }

  void _handleMessageSent(Uint8List frame) {
    // Frame format from C++:
    // [0] = RESP_CODE_SENT
    // [1] = is_flood (1 or 0)
    // [2-5] = expected_ack_hash (uint32)
    // [6-9] = estimated_timeout_ms (uint32)

    try {
      final reader = BufferReader(frame);
      reader.skipBytes(2); //Skip code and is_flood
      final ackHash = reader.readUInt32LE();
      final timeoutMs = reader.readUInt32LE();

      if (_handleRepeaterCommandSent(ackHash, timeoutMs)) {
        return;
      }

      final retryService = _retryService;
      if (retryService != null &&
          retryService.updateMessageFromSent(ackHash, timeoutMs)) {
        return;
      }
    } catch (e) {
      appLogger.warn('Error handling message sent frame: $e');
      // Fallback to old behavior
      for (var messages in _conversations.values) {
        for (int i = messages.length - 1; i >= 0; i--) {
          if (messages[i].isOutgoing &&
              messages[i].status == MessageStatus.pending) {
            messages[i] = messages[i].copyWith(status: MessageStatus.sent);
            notifyListeners();
            return;
          }
        }
      }
    }
  }

  bool _markPendingChannelMessageSentById(String messageId) {
    for (final entry in _channelMessages.entries) {
      final channelMessages = entry.value;
      for (int i = channelMessages.length - 1; i >= 0; i--) {
        final message = channelMessages[i];
        if (message.messageId != messageId) {
          continue;
        }
        if (!message.isOutgoing ||
            message.status != ChannelMessageStatus.pending) {
          return false;
        }
        channelMessages[i] = message.copyWith(
          status: ChannelMessageStatus.sent,
        );
        _pendingChannelSentQueue.remove(messageId);
        unawaited(_saveChannelMessages(entry.key, channelMessages));
        notifyListeners();
        return true;
      }
    }
    return false;
  }

  void _markPendingChannelMessageFailedById(String messageId) {
    for (final entry in _channelMessages.entries) {
      final channelMessages = entry.value;
      for (int i = channelMessages.length - 1; i >= 0; i--) {
        final message = channelMessages[i];
        if (message.messageId != messageId) {
          continue;
        }
        if (!message.isOutgoing ||
            message.status != ChannelMessageStatus.pending) {
          return;
        }
        channelMessages[i] = message.copyWith(
          status: ChannelMessageStatus.failed,
        );
        unawaited(_saveChannelMessages(entry.key, channelMessages));
        notifyListeners();
        return;
      }
    }
  }

  void _handleOk() {
    final pendingAck = _pendingGenericAckQueue.takeOk();
    if (pendingAck == null ||
        pendingAck.commandCode != cmdSendChannelTxtMsg ||
        pendingAck.channelSendQueueId == null) {
      return;
    }

    final queueId = pendingAck.channelSendQueueId!;
    _pendingChannelSentQueue.remove(queueId);
    if (_isReactionSendQueueId(queueId)) {
      return;
    }
    _markPendingChannelMessageSentById(queueId);
  }

  void _handleSendConfirmed(Uint8List frame) {
    // Frame format from C++:
    // [0] = PUSH_CODE_SEND_CONFIRMED
    // [1-4] = ack_hash (uint32)
    // [5-8] = trip_time_ms (uint32)

    try {
      final reader = BufferReader(frame);
      reader.skipBytes(1); // Skip code
      final ackHash = reader.readUInt32LE();
      final tripTimeMs = reader.readUInt32LE();

      if (_handleRepeaterCommandAck(ackHash, tripTimeMs)) {
        return;
      }

      // Handle ACK in retry service
      if (_retryService != null) {
        _retryService!.handleAckReceived(ackHash, tripTimeMs);
      }
    } catch (e) {
      appLogger.warn('Error handling send confirmed frame: $e');
      // Fallback to old behavior
      for (var messages in _conversations.values) {
        for (int i = messages.length - 1; i >= 0; i--) {
          if (messages[i].isOutgoing &&
              messages[i].status == MessageStatus.sent) {
            messages[i] = messages[i].copyWith(status: MessageStatus.delivered);
            notifyListeners();
            return;
          }
        }
      }
    }
  }

  bool _handleRepeaterCommandSent(int ackHash, int timeoutMs) {
    final ackHashHex = ackHashToHex(ackHash);
    final entry = _pendingRepeaterAcks[ackHashHex];
    if (entry == null) return false;

    entry.timeout?.cancel();
    final effectiveTimeoutMs = timeoutMs > 0
        ? timeoutMs
        : calculateTimeout(
            pathLength: entry.pathLength,
            messageBytes: entry.messageBytes,
          );
    entry.timeout = Timer(Duration(milliseconds: effectiveTimeoutMs), () {
      _recordPathResult(entry.contactKeyHex, entry.selection, false, null);
      _pendingRepeaterAcks.remove(ackHashHex);
    });
    return true;
  }

  bool _handleRepeaterCommandAck(int ackHash, int tripTimeMs) {
    final ackHashHex = ackHashToHex(ackHash);
    final entry = _pendingRepeaterAcks.remove(ackHashHex);
    if (entry == null) return false;
    entry.timeout?.cancel();
    _recordPathResult(entry.contactKeyHex, entry.selection, true, tripTimeMs);
    return true;
  }

  void _handleChannelInfo(Uint8List frame) {
    final channel = Channel.fromFrame(frame);
    if (channel == null) return;
    _unconfirmedChannelSlots.remove(channel.index);
    // Notifications carry only the slot, so one for the slot's old channel
    // would open, reply to, mark read or mute the new one until the sync
    // applies the map. An empty map may not be loaded yet; _applyChannelMap
    // clears those then.
    if (_slotChannelIds.isNotEmpty &&
        _slotChannelIds[channel.index] != channel.storageId) {
      unawaited(
        _notificationService.clearChannelNotification(
          channel.index,
          getTotalUnreadCount(),
        ),
      );
    }

    debugPrint(
      '[ChannelSync] Received channel ${channel.index}: ${channel.isEmpty ? "empty" : channel.name}',
    );

    // Preserve unread count from the cached copy of the same channel (same
    // PSK), wherever it sat; a reused slot starts with no unread.
    final cachedChannel =
        _cachedChannels.cast<Channel?>().firstWhere(
          (c) => c?.index == channel.index && listEquals(c?.psk, channel.psk),
          orElse: () => null,
        ) ??
        _cachedChannels.cast<Channel?>().firstWhere(
          (c) => listEquals(c?.psk, channel.psk),
          orElse: () => null,
        );
    if (cachedChannel != null) {
      channel.unreadCount = cachedChannel.unreadCount;
    }

    // If we're syncing and this is the channel we're waiting for
    if (_isSyncingChannels && _channelSyncInFlight) {
      if (channel.index == _nextChannelIndexToRequest) {
        // Expected channel arrived
        _channelSyncTimeout?.cancel();
        _channelSyncInFlight = false;
        _channelSyncRetries = 0; // Reset retry counter on success

        // Only add non-empty channels
        if (!channel.isEmpty) {
          _channels.add(channel);
        }

        // Move to next channel
        _nextChannelIndexToRequest++;
        notifyListeners();
        unawaited(_requestNextChannel());
        return;
      } else {
        // Received a channel but not the one we're waiting for
        // This can happen if device sends unsolicited updates
        debugPrint(
          '[ChannelSync] Received unexpected channel ${channel.index}, expected $_nextChannelIndexToRequest',
        );
        // Add it anyway but don't advance sync
        if (!channel.isEmpty &&
            !_channels.any((c) => c.index == channel.index)) {
          _channels.add(channel);
        }
        return;
      }
    }

    // Not syncing, or received unsolicited update - handle normally
    if (!channel.isEmpty) {
      // Update or add channel
      final existingIndex = _channels.indexWhere(
        (c) => c.index == channel.index,
      );
      if (existingIndex >= 0) {
        // Preserve unread count from the existing channel if unchanged
        if (listEquals(_channels[existingIndex].psk, channel.psk)) {
          channel.unreadCount = _channels[existingIndex].unreadCount;
        }
        _channels[existingIndex] = channel;
      } else {
        _channels.add(channel);
      }
    }

    // Only notify if not in loading state
    if (!_isLoadingChannels) {
      _applyChannelOrder();
      notifyListeners();
    }
  }

  void _applyChannelOrder() {
    if (_channelOrder.isEmpty) {
      _channels.sort((a, b) => a.index.compareTo(b.index));
      return;
    }

    final orderIndex = <String, int>{};
    for (int i = 0; i < _channelOrder.length; i++) {
      orderIndex.putIfAbsent(_channelOrder[i], () => i);
    }

    _channels.sort((a, b) {
      final aPos = orderIndex[a.storageId];
      final bPos = orderIndex[b.storageId];
      if (aPos != null && bPos != null) return aPos.compareTo(bPos);
      if (aPos != null) return -1;
      if (bPos != null) return 1;
      return a.index.compareTo(b.index);
    });
  }

  /// Saves the channel order given as slot indexes; it is stored by channel
  /// ID so it follows channels that move between slots.
  Future<void> setChannelOrder(List<int> order) async {
    final ids = <String>[];
    for (final slot in order) {
      final id = _findChannelByIndex(slot)?.storageId;
      if (id != null && !ids.contains(id)) ids.add(id);
    }
    _channelOrder = ids;
    _applyChannelOrder();
    notifyListeners();
    await _channelOrderStore.saveChannelOrder(_channelOrder);
  }

  bool _shouldTrackUnreadForContactKey(String contactKeyHex) {
    final contact = _contacts.cast<Contact?>().firstWhere(
      (c) => c?.publicKeyHex == contactKeyHex,
      orElse: () => null,
    );
    if (contact == null) return true;
    return contact.type != advTypeRepeater;
  }

  Channel? _findChannelByIndex(int index) {
    return _channels.cast<Channel?>().firstWhere(
          (c) => c?.index == index,
          orElse: () => null,
        ) ??
        _cachedChannels.cast<Channel?>().firstWhere(
          (c) => c?.index == index,
          orElse: () => null,
        );
  }

  void _maybeIncrementChannelUnread(
    ChannelMessage message, {
    required bool isNew,
  }) {
    if (!isNew || message.isOutgoing) {
      _appDebugLogService?.info(
        'Skip unread increment: isNew=$isNew, isOutgoing=${message.isOutgoing}',
        tag: 'Unread',
      );
      return;
    }
    final channelIndex = message.channelIndex;
    if (channelIndex == null) {
      _appDebugLogService?.info(
        'Skip unread increment: channelIndex is null',
        tag: 'Unread',
      );
      return;
    }
    // Don't increment if user is viewing this channel
    if (_activeChannelIndex == channelIndex) {
      _appDebugLogService?.info(
        'Skip unread increment: channel $channelIndex is active',
        tag: 'Unread',
      );
      return;
    }

    final channel = _findChannelByIndex(channelIndex);
    if (channel != null) {
      channel.unreadCount++;
      _cachedChannelsUnreadTotal++;
      _appDebugLogService?.info(
        'Channel ${channel.name.isNotEmpty ? channel.name : channelIndex} unread count incremented to ${channel.unreadCount}',
        tag: 'Unread',
      );
      _scheduleChannelListSave();
    } else {
      _appDebugLogService?.info(
        'Channel $channelIndex not found in _channels (${_channels.length}) or _cachedChannels (${_cachedChannels.length})',
        tag: 'Unread',
      );
    }
  }

  void _maybeIncrementContactUnread(Message message) {
    if (message.isOutgoing || message.isCli) {
      _appDebugLogService?.info(
        'Skip contact unread increment: isOutgoing=${message.isOutgoing}, isCli=${message.isCli}',
        tag: 'Unread',
      );
      return;
    }
    final contactKey = message.senderKeyHex;
    if (!_shouldTrackUnreadForContactKey(contactKey)) {
      _appDebugLogService?.info(
        'Skip contact unread increment: should not track for $contactKey',
        tag: 'Unread',
      );
      return;
    }
    // Don't increment if user is viewing this contact
    if (_activeContactKey == contactKey) {
      _appDebugLogService?.info(
        'Skip contact unread increment: contact $contactKey is active',
        tag: 'Unread',
      );
      return;
    }

    final currentCount = _contactUnreadCount[contactKey] ?? 0;
    _contactUnreadCount[contactKey] = currentCount + 1;
    _cachedContactsUnreadTotal++;
    _appDebugLogService?.info(
      'Contact $contactKey unread count incremented to ${currentCount + 1}',
      tag: 'Unread',
    );
    _unreadStore.saveContactUnreadCount(
      Map<String, int>.from(_contactUnreadCount),
    );
  }

  void _addMessage(String pubKeyHex, Message message) {
    _conversations.putIfAbsent(pubKeyHex, () => []);
    final messages = _conversations[pubKeyHex]!;

    // Parse reaction info
    final reactionInfo = Message.parseReaction(message.text);
    if (reactionInfo != null) {
      // Check if we've already processed this exact reaction
      _processedContactReactions.putIfAbsent(pubKeyHex, () => {});
      reactionInfo.senderName = _resolveContactSenderName(message, null, false);
      final reactionIdentifier = reactionInfo.identifier();
      final isDuplicate = _processedContactReactions[pubKeyHex]!.contains(
        reactionIdentifier,
      );
      if (isDuplicate) return;

      // New reaction - process it
      // For hashing and dup checking, we use null for sender names in
      // normal 1:1 chats. This way if we and they have different ideas
      // about what their name is, reactions still work. But for reaction
      // reports, we want to know who sent what, rather than infer it later,
      // so we'll add it to the reactionInfo before storing it.
      reactionInfo.senderName ??= message.isOutgoing
          ? selfName
          : getContactByPubKeyHex(pubKeyHex)?.name ?? '???';
      final reactionApplied = _processContactReaction(
        messages,
        reactionInfo,
        pubKeyHex,
      );
      if (reactionApplied) {
        appLogger.info('Adding reaction, id: $reactionIdentifier');
        _messageStore.saveMessages(pubKeyHex, messages);

        // Mark as processed
        _processedContactReactions[pubKeyHex]!.add(reactionIdentifier);

        notifyListeners();
        return; // Don't add reaction as a visible message
      }

      // Looks like a reaction, but didn't match any message we have.
      // for reactions matching our own format, because those are not very
      // informative on their own, but the MC1 format is useful even if
      // in raw form, so we'll let those through.
      appLogger.info('No match for reaction, id: $reactionIdentifier');
      if (reactionInfo.hashType == HashType.ours) return;
    }

    messages.add(message);
    // The open chat keeps the older pages its reader scrolled back to;
    // trimming them would pull the history out from under the reader.
    final windowSize = pubKeyHex == _activeContactKey
        ? MessageStore.maxStoredMessages
        : _messageWindowSize;
    if (messages.length > windowSize) {
      final trimCount = messages.length - windowSize;
      _messageStore.archive(pubKeyHex, messages.sublist(0, trimCount));
      messages.removeRange(0, trimCount);
    }
    _scheduleConversationSave(pubKeyHex);
    notifyListeners();
  }

  bool _processContactReaction(
    List<Message> messages,
    ReactionInfo reactionInfo,
    String contactPubKeyHex,
  ) {
    final contact = getContactByPubKeyHex(contactPubKeyHex);
    final isRoomServer = contact?.type == advTypeRoom;

    return ReactionHelper.applyReaction<Message>(
      messages: messages,
      reactionInfo: reactionInfo,
      // Incoming reactions in 1:1: match against outgoing messages only
      shouldSkip: (msg) => isRoomServer != true && !msg.isOutgoing,
      getTimestampSecs: (msg) => msg.timestamp.millisecondsSinceEpoch ~/ 1000,
      getSenderName: (msg) =>
          _resolveContactSenderName(msg, contact, isRoomServer == true),
      getMessageText: (msg) => msg.text,
      getReactions: (msg) => msg.reactions,
      updateMessage: (i, reactions) {
        messages[i] = messages[i].copyWith(reactions: reactions);
      },
    );
  }

  void _processOutgoingContactReaction(
    List<Message> messages,
    ReactionInfo reactionInfo,
    Contact contact,
  ) {
    final isRoomServer = contact.type == advTypeRoom;

    ReactionHelper.applyReaction<Message>(
      messages: messages,
      reactionInfo: reactionInfo,
      // Outgoing reactions in 1:1: match against incoming messages
      shouldSkip: (msg) => !isRoomServer && msg.isOutgoing,
      getTimestampSecs: (msg) => msg.timestamp.millisecondsSinceEpoch ~/ 1000,
      getSenderName: (msg) =>
          _resolveContactSenderName(msg, contact, isRoomServer),
      getMessageText: (msg) => msg.text,
      getReactions: (msg) => msg.reactions,
      updateMessage: (i, reactions) {
        messages[i] = messages[i].copyWith(reactions: reactions);
      },
    );
  }

  void _setReactionStatus(
    String pubKeyHex,
    ReactionInfo reactionInfo,
    MessageStatus status,
  ) {
    final messages = _conversations[pubKeyHex];
    if (messages == null) return;
    final contact = getContactByPubKeyHex(pubKeyHex);
    final isRoomServer = contact?.type == advTypeRoom;
    for (int i = messages.length - 1; i >= 0; i--) {
      final msg = messages[i];
      final timestampSecs = msg.timestamp.millisecondsSinceEpoch ~/ 1000;
      final msgHash = ReactionHelper.computeReactionHash(
        timestampSecs,
        _resolveContactSenderName(msg, contact, isRoomServer == true),
        msg.text,
      );
      if (msgHash == reactionInfo.targetHash) {
        final statuses = Map<String, MessageStatus>.from(msg.reactionStatuses);
        statuses[reactionInfo.emoji] = status;
        messages[i] = msg.copyWith(reactionStatuses: statuses);
        break;
      }
    }
  }

  String? _resolveContactSenderName(
    Message msg,
    Contact? contact,
    bool isRoomServer,
  ) {
    if (!isRoomServer) return null;
    if (!msg.isOutgoing) {
      // Saved contacts first, then discovery-only nodes, so reaction matching
      // resolves the author's name even when they haven't been saved.
      final senderContact = allContactsUnfiltered.cast<Contact?>().firstWhere(
        (c) =>
            c != null &&
            _matchesPrefix(c.publicKey, msg.fourByteRoomContactKey),
        orElse: () => null,
      );
      return senderContact?.name;
    }
    return selfName;
  }

  RawPacket? _parseRawPacket(Uint8List raw) {
    final packet = RawPacket.tryParse(raw);
    if (packet == null) appLogger.warn('Error parsing raw packet');
    return packet;
  }

  int? _slotForChannelId(String channelId) =>
      _lowestSlotFor(_slotChannelIds, channelId);

  int _computeChannelHash(Uint8List psk) {
    final digest = crypto.sha256.convert(psk).bytes;
    return digest[0];
  }

  String? resolveTransportRegion(RawPacket packet) {
    if (packet.routeType != _routeTransportFlood ||
        packet.transportCodes == null) {
      return null;
    }

    // `foo` and `#foo` share a scope key, so dedupe without the prefix or a
    // region listed both ways would always look ambiguous.
    final names = <String>{
      for (final region in [
        ...RegionStore().loadRegions(),
        ..._channelRegions.values,
        _defaultRegion,
      ])
        region.startsWith('#') ? region.substring(1) : region,
    }.where((region) => region.trim().isNotEmpty && region != kUnscopedRegion);
    final keys = <String, Uint8List>{
      for (final name in names) name: floodScopeKeyForRegion(name),
    };
    // The radio's default scope key may not be derived from its name (another
    // client may have set it), so match on the stored key itself.
    final radioDefaultName = _defaultFloodScopeName;
    final radioDefaultKey = _defaultFloodScopeKey;
    if (radioDefaultName != null && radioDefaultKey != null) {
      final name = radioDefaultName.startsWith('#')
          ? radioDefaultName.substring(1)
          : radioDefaultName;
      final derived = keys[name];
      if (derived == null || !_pathsEqual(derived, radioDefaultKey)) {
        keys[name] = radioDefaultKey;
      }
    }
    final candidates = keys.keys.toList()..sort();
    String? match;
    for (final region in candidates) {
      final code = floodTransportCode(
        scopeKey: keys[region]!,
        payloadType: packet.payloadType,
        payload: packet.payload,
      );
      if (!_pathsEqual(code, packet.transportCodes!.sublist(0, 2))) continue;
      if (match != null) return null;
      match = region;
    }
    return match;
  }

  /// Content-based dedup hash for sync queue messages (no raw payload available).
  /// Prefixed with 'c:' to avoid collisions with packet hashes.
  String _computeContentHash(
    int channelIdx,
    int timestampSecs,
    String fullText,
  ) {
    final textBytes = utf8.encode(fullText);
    final input = Uint8List(5 + textBytes.length);
    input[0] = channelIdx;
    input[1] = timestampSecs & 0xFF;
    input[2] = (timestampSecs >> 8) & 0xFF;
    input[3] = (timestampSecs >> 16) & 0xFF;
    input[4] = (timestampSecs >> 24) & 0xFF;
    input.setRange(5, 5 + textBytes.length, textBytes);
    final digest = crypto.sha256.convert(input).bytes;
    return 'c:${digest.sublist(0, 8).map((b) => b.toRadixString(16).padLeft(2, '0')).join()}';
  }

  Uint8List? _decryptPayload(Uint8List psk, Uint8List encrypted) {
    if (encrypted.length <= _cipherMacSize) return null;
    final mac = encrypted.sublist(0, _cipherMacSize);
    final cipherText = encrypted.sublist(_cipherMacSize);

    final key32 = Uint8List(32);
    final copyLen = psk.length < 32 ? psk.length : 32;
    key32.setRange(0, copyLen, psk);

    final hmac = crypto.Hmac(crypto.sha256, key32).convert(cipherText).bytes;
    if (hmac[0] != mac[0] || hmac[1] != mac[1]) {
      return null;
    }

    if (cipherText.isEmpty || cipherText.length % 16 != 0) return null;
    final key16 = Uint8List(16);
    final keyLen = psk.length < 16 ? psk.length : 16;
    key16.setRange(0, keyLen, psk);

    final cipher = ECBBlockCipher(AESEngine());
    cipher.init(false, KeyParameter(key16));
    final out = Uint8List(cipherText.length);
    for (var i = 0; i < cipherText.length; i += 16) {
      cipher.processBlock(cipherText, i, out, i);
    }
    return out;
  }

  _ParsedText _splitSenderText(String text) {
    final colonIndex = text.indexOf(':');
    if (colonIndex > 0 && colonIndex < text.length - 1 && colonIndex < 50) {
      final potentialSender = text.substring(0, colonIndex);
      if (RegExp(r'[:\[\]]').hasMatch(potentialSender)) {
        return _ParsedText(senderName: 'Unknown', text: text);
      }
      final offset =
          (colonIndex + 1 < text.length && text[colonIndex + 1] == ' ')
          ? colonIndex + 2
          : colonIndex + 1;
      return _ParsedText(
        senderName: potentialSender,
        text: text.substring(offset),
      );
    }
    return _ParsedText(senderName: 'Unknown', text: text);
  }

  /// Stores [message] in [slot], merging it into an existing copy when it is a
  /// mesh repeat. Returns the stored message when it was new, else null.
  ///
  /// [filterIfNew] runs on new messages only, just before they are stored.
  ChannelMessage? _addChannelMessage(
    int slot,
    ChannelMessage message, {
    ChannelMessage Function(ChannelMessage message)? filterIfNew,
  }) {
    final channelIndex = _canonicalSlot(slot);
    _channelMessages.putIfAbsent(channelIndex, () => []);
    final messages = _channelMessages[channelIndex]!;

    // Parse reaction info
    final reactionInfo = message.parseReaction();
    if (reactionInfo != null) {
      // Check if we've already processed this exact reaction
      _processedChannelReactions.putIfAbsent(channelIndex, () => {});
      final reactionIdentifier = reactionInfo.identifier();

      final isDuplicate = _processedChannelReactions[channelIndex]!.contains(
        reactionIdentifier,
      );

      if (isDuplicate) return null;

      // New reaction - process it
      final reactionApplied = _processReaction(messages, reactionInfo);
      if (reactionApplied) {
        appLogger.info('Adding channel reaction, id: $reactionIdentifier');
        // Save updated messages
        _scheduleChannelSave(channelIndex);

        // Mark as processed
        _processedChannelReactions[channelIndex]!.add(reactionIdentifier);
        return null; // Don't add reaction as a visible message
      }
      // Looks like a reaction, but didn't match any message we have.
      // Old behavior is to silently drop these. We'll continue doing that
      // for reactions matching our own format, because those are not very
      // informative on their own, but the MC1 format is useful even if
      // in raw form, so we'll let those through.
      appLogger.info('No match for reaction, id: $reactionIdentifier');
      if (reactionInfo.hashType == HashType.ours) return null;
    }

    // Parse reply info from message text
    final replyInfo = ChannelMessage.parseReplyMention(message.text);
    ChannelMessage processedMessage = message;

    if (replyInfo != null) {
      // Outgoing replies already carry the selected target. The wire format
      // only names the sender, so incoming replies fall back to that
      // sender's most recent message.
      final hasReplyTarget = message.replyToMessageId != null;
      final originalMessage = hasReplyTarget
          ? null
          : _findMessageBySender(messages, replyInfo.mentionedNode);

      if (hasReplyTarget || originalMessage != null) {
        // Create new message with reply metadata
        processedMessage = ChannelMessage(
          senderKey: message.senderKey,
          senderName: message.senderName,
          text: replyInfo.actualMessage,
          originalText: message.originalText,
          translatedText: message.translatedText,
          translatedLanguageCode: message.translatedLanguageCode,
          translationStatus: message.translationStatus,
          translationModelId: message.translationModelId,
          timestamp: message.timestamp,
          receivedAt: message.receivedAt,
          isOutgoing: message.isOutgoing,
          isSmazCompressed: message.isSmazCompressed,
          status: message.status,
          repeats: message.repeats,
          repeatCount: message.repeatCount,
          pathLength: message.pathLength,
          pathHashWidth: message.pathHashWidth,
          pathBytes: message.pathBytes,
          pathVariants: message.pathVariants,
          channelIndex: message.channelIndex,
          region: message.region,
          messageId: message.messageId,
          replyToMessageId:
              message.replyToMessageId ?? originalMessage!.messageId,
          replyToSenderName:
              message.replyToSenderName ?? originalMessage!.senderName,
          replyToText: message.replyToText ?? originalMessage!.text,
          filterReason: message.filterReason,
          filterDetail: message.filterDetail,
        );
      }
    }

    final existingIndex = _findChannelRepeatIndex(messages, processedMessage);
    ChannelMessage? added;
    if (existingIndex >= 0) {
      final existing = messages[existingIndex];
      final mergedPathBytes = _selectPreferredPathBytes(
        existing.pathBytes,
        processedMessage.pathBytes,
      );
      final mergedPathVariants = _mergePathVariants(
        existing.pathVariants,
        processedMessage.pathVariants,
      );
      final hashWidth =
          (existing.pathHashWidth ?? processedMessage.pathHashWidth ?? 1)
              .clamp(1, 3)
              .toInt();
      final mergedPathLength = _mergePathLength(
        existing.pathLength,
        processedMessage.pathLength,
        mergedPathBytes.length ~/ hashWidth,
      );
      final newRepeatCount = existing.repeatCount + 1;
      final promotedFromPending =
          newRepeatCount == 1 &&
          existing.status == ChannelMessageStatus.pending;
      messages[existingIndex] = existing.copyWith(
        repeatCount: newRepeatCount,
        isSmazCompressed:
            existing.isSmazCompressed || processedMessage.isSmazCompressed,
        pathLength: mergedPathLength,
        pathHashWidth: existing.pathHashWidth ?? processedMessage.pathHashWidth,
        pathBytes: mergedPathBytes,
        pathVariants: mergedPathVariants,
        region: existing.region ?? processedMessage.region,
        packetHash: existing.packetHash ?? processedMessage.packetHash,
        // Mark as sent when first repeat is heard
        status: promotedFromPending
            ? ChannelMessageStatus.sent
            : existing.status,
      );
      if (promotedFromPending) {
        _pendingChannelSentQueue.remove(existing.messageId);
      }
    } else {
      if (filterIfNew != null) processedMessage = filterIfNew(processedMessage);
      added = processedMessage;
      messages.add(processedMessage);
      // Storage keeps only the newest maxStoredMessages per channel, so older
      // entries are gone after the next save anyway. Without this cap a long
      // session on a busy channel grows the list, and every save, unbounded.
      final overflow = messages.length - ChannelMessageStore.maxStoredMessages;
      if (overflow > 0) messages.removeRange(0, overflow);
    }

    _scheduleChannelSave(channelIndex);
    return added;
  }

  ChannelMessage? _findMessageBySender(
    List<ChannelMessage> messages,
    String mentionedNode,
  ) {
    // Search backwards for most recent message from this sender
    for (int i = messages.length - 1; i >= 0; i--) {
      if (messages[i].senderName == mentionedNode && !messages[i].isOutgoing) {
        return messages[i];
      }
    }
    return null;
  }

  bool _processReaction(
    List<ChannelMessage> messages,
    ReactionInfo reactionInfo,
  ) {
    return ReactionHelper.applyReaction<ChannelMessage>(
      messages: messages,
      reactionInfo: reactionInfo,
      shouldSkip: (_) => false,
      getTimestampSecs: (msg) => msg.timestamp.millisecondsSinceEpoch ~/ 1000,
      getSenderName: (msg) => msg.senderName,
      getMessageText: (msg) => msg.text,
      getReactions: (msg) => msg.reactions,
      updateMessage: (i, reactions) {
        messages[i] = messages[i].copyWith(reactions: reactions);
        notifyListeners();
      },
    );
  }

  int _findChannelRepeatIndex(
    List<ChannelMessage> messages,
    ChannelMessage incoming,
  ) {
    // First pass: match by packet hash (exact dedup)
    final incomingHash = incoming.packetHash;
    if (incomingHash != null) {
      for (int i = messages.length - 1; i >= 0; i--) {
        final existingHash = messages[i].packetHash;
        if (existingHash != null && existingHash == incomingHash) {
          return i;
        }
      }
    }
    // Second pass: heuristic fallback (outgoing echo, old messages without hash)
    int? selfEchoFallback;
    for (int i = messages.length - 1; i >= 0; i--) {
      final existing = messages[i];
      if (!_isChannelRepeat(existing, incoming)) continue;
      if (!existing.isOutgoing) return i;
      // Our messages sent within one second share a timestamp. Skip any
      // already tied to a different packet, and prefer the one whose text
      // matches; the text can differ (reply prefix, cyr2lat), so otherwise
      // fall back to the newest.
      final existingHash = existing.packetHash;
      if (existingHash != null &&
          incomingHash != null &&
          existingHash != incomingHash) {
        continue;
      }
      if (_sameChannelText(existing.text, incoming.text)) return i;
      selfEchoFallback ??= i;
    }
    return selfEchoFallback ?? -1;
  }

  bool _sameChannelText(String a, String b) {
    String strip(String text) =>
        ChannelMessage.parseReplyMention(text)?.actualMessage ?? text;
    return a == b || strip(a) == strip(b);
  }

  bool _isChannelRepeat(ChannelMessage existing, ChannelMessage incoming) {
    // A message we are sending is always new, even if its text matches an
    // earlier one.
    if (incoming.isOutgoing) return false;

    // Every copy of one packet carries the sender's timestamp, and for our own
    // messages that timestamp is the one we put in the send frame. Separate
    // sends of the same text therefore differ here, while true repeats match.
    final sameSecond =
        existing.timestamp.millisecondsSinceEpoch ~/ 1000 ==
        incoming.timestamp.millisecondsSinceEpoch ~/ 1000;
    if (!sameSecond) return false;

    // Our own echo can read differently from what we stored (a reply keeps its
    // @[name] prefix, cyr2lat transliterates), so the timestamp decides.
    if (existing.isOutgoing) {
      return incoming.senderName == (_selfName ?? 'Me');
    }
    return existing.senderName == incoming.senderName &&
        existing.text == incoming.text;
  }

  bool _shouldDropSelfChannelMessage(String senderName, Uint8List pathBytes) {
    final trimmed = senderName.trim();
    if (trimmed.isEmpty) return false;

    final selfName = _selfName?.trim();
    if (selfName == null || selfName.isEmpty) return false;

    // If sender name doesn't match, keep the message
    if (trimmed != selfName) return false;

    // Name matches - this is from self
    // Drop only if pathBytes is empty (direct broadcast)
    // Keep if pathBytes has data (repeated through another node)
    return pathBytes.isEmpty;
  }

  Uint8List _selectPreferredPathBytes(Uint8List existing, Uint8List incoming) {
    if (incoming.isEmpty) return existing;
    if (existing.isEmpty) return incoming;
    if (incoming.length > existing.length) return incoming;
    return existing;
  }

  int? _mergePathLength(int? existing, int? incoming, int observedLength) {
    if (existing == null) {
      if (incoming == null) return observedLength > 0 ? observedLength : null;
      return incoming >= observedLength ? incoming : observedLength;
    }
    if (incoming == null) {
      return existing >= observedLength ? existing : observedLength;
    }
    final merged = existing >= incoming ? existing : incoming;
    return merged >= observedLength ? merged : observedLength;
  }

  List<Uint8List> _mergePathVariants(
    List<Uint8List> existing,
    List<Uint8List> incoming,
  ) {
    if (incoming.isEmpty) return existing;
    if (existing.isEmpty) return incoming;

    final merged = <Uint8List>[...existing];
    for (final candidate in incoming) {
      var already = false;
      for (final current in merged) {
        if (_pathsEqual(current, candidate)) {
          already = true;
          break;
        }
      }
      if (!already && candidate.isNotEmpty) {
        merged.add(candidate);
      }
    }
    return merged;
  }

  bool _pathsEqual(Uint8List a, Uint8List b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  void _handleDisconnection() {
    unawaited(_coalescedWrites.flush());
    _resetLinkSessionState();

    _notifySubscription?.cancel();
    _notifySubscription = null;
    _connectionSubscription?.cancel();
    _connectionSubscription = null;

    _device = null;
    _rxCharacteristic = null;
    _txCharacteristic = null;
    // Preserve deviceId and displayName for UI display during reconnection
    // They're only cleared on manual disconnect via disconnect() method.
    // Conversations are kept for an auto-reconnect to the same radio;
    // _handleSelfInfo drops them if a different radio answers.

    _setState(MeshCoreConnectionState.disconnected);
    _scheduleReconnect();
  }

  /// Per-link state shared by a full disconnect and a dropped BLE link:
  /// polling timers, radio stats, battery and pending protocol replies.
  void _resetLinkSessionState() {
    stampLastRadio();
    _firmwareBuildDate = null;
    _blePin = null;
    _connectedAt = null;
    _radioStartedAt = null;
    _radioClockOffset = null;
    _persistedStateLoadedKey = null;
    _defaultFloodScopeName = null;
    _defaultFloodScopeKey = null;
    _stopBatteryPolling();
    _stopGpsLocationPolling();
    _stopRadioStatsPolling();
    _latestRadioStats = null;
    radioStatsNotifier.value = null;
    _prevTotalAirSecs = 0;
    _airtimeBumpStopwatch?.stop();
    _airtimeBumpStopwatch = null;

    for (final entry in _pendingRepeaterAcks.values) {
      entry.timeout?.cancel();
    }
    _pendingRepeaterAcks.clear();

    _selfPublicKey = null;
    _customVarsReceivedThisLink = false;
    _awaitingSelfInfo = false;
    _selfInfoRetryTimer?.cancel();
    _selfInfoRetryTimer = null;
    _hasReceivedDeviceInfo = false;
    _batteryMillivolts = null;
    _batteryRequested = false;
    final alertDeviceKey = _lowBatteryAlertDeviceKey;
    if (alertDeviceKey != null && _batteryAlertedThresholds.isNotEmpty) {
      unawaited(
        _notificationService.clearLowBatteryNotifications(
          alertDeviceKey,
          _batteryAlertedThresholds.toList(),
        ),
      );
    }
    _batteryAlertedThresholds.clear();
    _lowBatteryAlertDeviceKey = null;
    _lowBatteryReadingStreak = 0;
    _pathHashByteWidth = 1;
    _maxContacts = _defaultMaxContacts;
    _maxChannels = _defaultMaxChannels;
    _resetSyncProgressState();
    _pendingChannelSentQueue.clear();
    _pendingGenericAckQueue.clear();
    _reactionSendQueueSequence = 0;
    _retryService?.failAllPending();
  }

  /// Drops the conversation and channel history held in memory, so a
  /// different radio never shows or persists another radio's messages.
  void _clearSessionMessageState() {
    _messageHistoryGeneration++;
    _conversationPageLoads.clear();
    _channelPageLoads.clear();
    // Writes start synchronously, so they still read this radio's history and
    // store keys before both change below.
    unawaited(_coalescedWrites.flush());
    _conversations.clear();
    _fragments.clear();
    _dmFragments.clear();
    _loadedConversationKeys.clear();
    _channelMessages.clear();
    _processedChannelReactions.clear();
    _processedContactReactions.clear();
    _channelHopChecks.clear();
    _channelHopShortfalls.clear();
    _messageStore.forgetArchive();
    _channelMessageStore.forgetArchive();
    _slotChannelIds.clear();
    _channelMapConfirmed = false;
    _messageStateOwnerKey = null;
    _persistedStateLoadedKey = null;
  }

  /// Points every per-radio store at [keyHex].
  void _bindStorageScope(String keyHex) {
    // Queued writes and the debounced unread write read their store key
    // synchronously, so they still land under the previous radio.
    unawaited(_coalescedWrites.flush());
    unawaited(_unreadStore.flush());
    _channelMessageStore.setPublicKeyHex = keyHex;
    _messageStore.setPublicKeyHex = keyHex;
    _bookmarkStore.setPublicKeyHex = keyHex;
    _channelOrderStore.setPublicKeyHex = keyHex;
    _channelSettingsStore.setPublicKeyHex = keyHex;
    _channelRegionStore.setPublicKeyHex = keyHex;
    _contactSettingsStore.setPublicKeyHex = keyHex;
    _contactStore.setPublicKeyHex = keyHex;
    _contactAddedAtStore.setPublicKeyHex = keyHex;
    _channelStore.setPublicKeyHex = keyHex;
    _unreadStore.setPublicKeyHex = keyHex;
    _discoveryContactStore.setPublicKeyHex = keyHex;
    _pathHistoryService?.setDevicePublicKey(keyHex);
  }

  /// Records the connected radio so its data can be shown offline later.
  /// The simulated review radio is never remembered.
  void _rememberLastRadio({String? tcpHost, int? tcpPort}) {
    if (_activeTransport == MeshCoreTransportType.review) return;
    final keyHex = selfPublicKeyHex;
    if (keyHex.isEmpty) return;
    final isBle = _activeTransport == MeshCoreTransportType.bluetooth;
    final same = _lastRadio?.publicKeyHex == keyHex ? _lastRadio : null;
    final radio = LastRadio(
      publicKeyHex: keyHex,
      name: _selfName?.trim() ?? '',
      transport: switch (_activeTransport) {
        MeshCoreTransportType.usb => LastRadio.transportUsb,
        MeshCoreTransportType.tcp => LastRadio.transportTcp,
        _ => LastRadio.transportBle,
      },
      bleRemoteId: isBle ? _deviceId : null,
      bleDisplayName: isBle ? _deviceDisplayName : null,
      tcpHost: tcpHost,
      tcpPort: tcpPort,
      savedAt: DateTime.now(),
      // Only DEVICE_INFO from this link belongs to this radio.
      model: _hasReceivedDeviceInfo ? _manufacturerName : same?.model,
      firmware: _hasReceivedDeviceInfo
          ? _firmwareVersionString
          : same?.firmware,
      firmwareBuildDate: _hasReceivedDeviceInfo
          ? _firmwareBuildDate
          : same?.firmwareBuildDate,
    );
    _lastRadio = radio;
    _offlineScopeKeyHex = keyHex;
    unawaited(_lastRadioStore.save(radio));
  }

  /// Moves the remembered radio's time to now when its link ends, so
  /// "last connected" shows when it was last connected, not when it connected.
  /// Also called when the app leaves the screen, as it may be killed there
  /// with the link still up.
  void stampLastRadio() {
    final radio = _lastRadio;
    if (radio == null ||
        _selfPublicKey == null ||
        radio.publicKeyHex != selfPublicKeyHex) {
      return;
    }
    final stamped = LastRadio(
      publicKeyHex: radio.publicKeyHex,
      name: radio.name,
      transport: radio.transport,
      bleRemoteId: radio.bleRemoteId,
      bleDisplayName: radio.bleDisplayName,
      tcpHost: radio.tcpHost,
      tcpPort: radio.tcpPort,
      savedAt: DateTime.now(),
      model: _hasReceivedDeviceInfo ? _manufacturerName : radio.model,
      firmware: _hasReceivedDeviceInfo
          ? _firmwareVersionString
          : radio.firmware,
      firmwareBuildDate: _hasReceivedDeviceInfo
          ? _firmwareBuildDate
          : radio.firmwareBuildDate,
    );
    _lastRadio = stamped;
    unawaited(_lastRadioStore.save(stamped));
  }

  /// Loads the remembered radio's saved contacts, channels, messages and
  /// unread counts so they can be shown while no radio is connected.
  Future<void> restoreLastRadio() async {
    _lastRadio = _lastRadioStore.load();
    final keyHex = _lastRadio?.publicKeyHex;
    if (keyHex == null) return;
    _offlineScopeKeyHex = keyHex;
    if (_state != MeshCoreConnectionState.disconnected) return;
    await _loadOfflineState(keyHex);
  }

  Future<void> _reloadOfflineStateIfIdle() async {
    if (_disposed || _state != MeshCoreConnectionState.disconnected) return;
    final keyHex = _offlineScopeKeyHex;
    if (keyHex == null) {
      // Nothing to show offline (for example after a review-only session).
      _channels.clear();
      _cachedChannels = [];
      _contactUnreadCount.clear();
      _recalculateCachedUnreadTotals();
      notifyListeners();
      syncAppBadge();
      return;
    }
    await _loadOfflineState(keyHex);
  }

  Future<void> _loadOfflineState(String keyHex) async {
    final generation = ++_offlineLoadGeneration;
    // A connect started meanwhile owns the state; its SELF_INFO reloads.
    bool superseded() =>
        _disposed ||
        generation != _offlineLoadGeneration ||
        _state != MeshCoreConnectionState.disconnected;

    await _coalescedWrites.flush();
    if (superseded()) return;
    _clearSessionMessageState();
    _bindStorageScope(keyHex);
    // A connect to this radio keeps what is loaded here; a different radio's
    // SELF_INFO drops it. _persistedStateLoadedKey stays null so a connect
    // reloads from storage.
    _messageStateOwnerKey = keyHex;
    _channels.clear();
    _cachedChannels = [];
    _recalculateCachedChannelsUnreadTotal();
    try {
      await loadContactCache();
      if (superseded()) return;
      await _loadDiscoveredContactCache();
      if (superseded()) return;
      await loadUnreadState();
      if (superseded()) return;
      await _prepareChannelStorage();
      if (superseded()) return;
      _channels
        ..clear()
        ..addAll(_cachedChannels);
      _applyChannelOrder();
      _recalculateCachedChannelsUnreadTotal();
      syncAppBadge();
      for (final contact in List<Contact>.of(_contacts)) {
        await _loadMessagesForContact(contact.publicKeyHex);
        if (superseded()) return;
      }
    } catch (e) {
      appLogger.warn('Loading saved radio data failed: $e');
    }
    if (!_disposed) notifyListeners();
  }

  /// Connects to the remembered radio over BLE or TCP. Returns whether a
  /// connection was made; USB and web need the user to pick a port.
  Future<bool> reconnectToLastRadio() async {
    final radio = _lastRadio;
    if (radio == null || PlatformInfo.isWeb) return false;
    try {
      if (radio.canReconnectBle) {
        await connect(
          BluetoothDevice.fromId(radio.bleRemoteId!),
          displayName: radio.bleDisplayName ?? radio.name,
        );
      } else if (radio.canReconnectTcp) {
        await connectTcp(host: radio.tcpHost!, port: radio.tcpPort!);
      } else {
        return false;
      }
    } catch (e) {
      _appDebugLogService?.warn(
        'Reconnect to last radio failed: $e',
        tag: 'Connection',
      );
      return false;
    }
    return isConnected;
  }

  /// Stops a pending automatic reconnect while disconnected.
  void cancelAutoReconnect() {
    if (_state == MeshCoreConnectionState.connected ||
        _state == MeshCoreConnectionState.connecting) {
      return;
    }
    _manualDisconnect = true;
    _cancelReconnectTimer();
    _reconnectAttempts = 0;
    _clearTcpReconnectTarget();
    unawaited(_backgroundService?.stop());
    notifyListeners();
  }

  String _nextReactionSendQueueId() {
    _reactionSendQueueSequence++;
    return '$_reactionSendQueuePrefix$_reactionSendQueueSequence';
  }

  bool _isReactionSendQueueId(String queueId) {
    return queueId.startsWith(_reactionSendQueuePrefix);
  }

  Map<String, String> _parseKeyValueString(String input) {
    final result = <String, String>{};

    // Split on commas first – empty entries are ignored.
    for (final pair in input.split(',')) {
      final trimmedPair = pair.trim();
      if (trimmedPair.isEmpty) continue;

      // Each pair must contain exactly one ':'.
      final separatorIndex = trimmedPair.indexOf(':');
      if (separatorIndex == -1) continue; // malformed, skip

      final key = trimmedPair.substring(0, separatorIndex).trim();
      final value = trimmedPair.substring(separatorIndex + 1).trim();

      if (key.isNotEmpty) {
        result[key] = value;
      }
    }

    return result;
  }

  /// Parse PUSH_CODE_LOGIN_SUCCESS (0x85) frame: note the login and the
  /// node's firmware level, and stash the repeater's reported clock. Frame
  /// layout (firmware companion_radio/MyMesh.cpp:678+):
  ///   [0]=0x85, [1]=permissions, [2..7]=pubkey prefix (6 bytes),
  ///   [8..11]=repeater RTC unix seconds (LE), [12]=ACL perms, [13]=fw level
  /// The timestamp is only present in the "new login response" and the
  /// level from companion v1.9.0; older firmware emits a shorter frame.
  void _handleLoginSuccess(Uint8List frame) {
    if (frame.length < 8) return;
    final prefix = pubKeyToHex(frame.sublist(2, 8));
    _repeaterLogins[prefix] = (
      at: DateTime.now(),
      firmwareLevel: frame.length >= 14 ? frame[13] : null,
    );
    if (frame.length < 12) return;
    final ts = ByteData.sublistView(frame, 8, 12).getUint32(0, Endian.little);
    if (ts == 0) return;
    _repeaterLoginClocks[prefix] = DateTime.fromMillisecondsSinceEpoch(
      ts * 1000,
      isUtc: true,
    );
    notifyListeners();
  }

  void _handleCustomVars(Uint8List frame) {
    final buf = BufferReader(frame.sublist(1));
    try {
      _currentCustomVars = _parseKeyValueString(buf.readCString());
      _customVarsReceivedThisLink = true;
      // Reflect current GPS state in the polling timer (handles initial
      // device state on connect as well as external CLI/USB toggles).
      if (_currentCustomVars?['gps'] == '1') {
        _startGpsLocationPolling();
      } else {
        _stopGpsLocationPolling();
      }
    } catch (e) {
      appLogger.warn('Malformed custom vars frame: $e', tag: 'Connector');
    }
  }

  void _setState(MeshCoreConnectionState newState) {
    if (_disposed) return;
    if (_state != newState) {
      _state = newState;
      if (newState == MeshCoreConnectionState.connected) {
        _connectedAt = DateTime.now();
        _bleDebugLogService?.startLink();
        _linkHasRadio = false;
        if (_appSettingsService?.settings.notificationsEnabled ?? false) {
          unawaited(_notificationService.requestPermissionsOnce());
        }
      }
      notifyListeners();
    }
  }

  void markNotifyDirty() {
    if (_disposed) return;
    if (_notifyListenersDirty && _notifyListenersTimer != null) {
      return;
    }

    _notifyListenersDirty = true;
    _notifyListenersTimer ??= Timer(
      _notifyListenersDebounce,
      _flushBatchedNotify,
    );
  }

  void _flushBatchedNotify() {
    _notifyListenersTimer = null;
    if (!_notifyListenersDirty) {
      return;
    }

    _notifyListenersDirty = false;
    super.notifyListeners();

    if (_notifyListenersDirty && _notifyListenersTimer == null) {
      _notifyListenersTimer = Timer(
        _notifyListenersDebounce,
        _flushBatchedNotify,
      );
    }
  }

  @override
  void notifyListeners() {
    if (_disposed) return;
    markNotifyDirty();
  }

  @override
  void dispose() {
    _messageFilterService?.removeListener(_onMessageFilterChanged);
    _disposed = true;
    _meshEventController.close();
    _appSettingsService?.removeListener(_onAppSettingsChanged);
    _scanSubscription?.cancel();
    _isScanningSubscription?.cancel();
    _connectionSubscription?.cancel();
    _usbFrameSubscription?.cancel();
    _notifySubscription?.cancel();
    _notificationReplySubscription?.cancel();
    _notificationService.releaseReplyPort();
    _notifyListenersTimer?.cancel();
    unawaited(_coalescedWrites.flush());
    _reconnectTimer?.cancel();
    _batteryPollTimer?.cancel();
    _gpsLocationPollTimer?.cancel();
    _radioStatsPollTimer?.cancel();
    radioStatsNotifier.dispose();
    _receivedFramesController.close();
    _contactsFullController.close();
    _usbManager.dispose();
    _tcpConnector.dispose();
    _reviewFrameSubscription?.cancel();
    _reviewRadio?.dispose();

    // Flush pending unread writes before disposal
    _unreadStore.flush();

    super.dispose();
  }

  void _handleRxData(Uint8List frame, RawPacket packet) {
    final snr = frame[1].toSigned(8) / 4.0;
    final rawPacket = frame.sublist(3);
    final pathBytes = packet.pathBytes;
    final pathHashWidth = packet.pathHashWidth;
    switch (packet.payloadType) {
      case payloadTypeADVERT:
        unawaited(
          _verifyThenHandleAdvert(
            rawPacket,
            packet.payload,
            pathBytes,
            pathHashWidth,
            packet.routeType,
            snr,
          ),
        );
        break;
      default:
    }
    // In a flood packet the last hop is the repeater we heard it from;
    // direct packets don't name it (each repeater removes itself).
    if (_selfPublicKey != null &&
        packet.isFlood &&
        pathBytes.length >= pathHashWidth) {
      final isNew = heardRepeaters.record(
        idHex: PathHelper.formatHopHex(
          pathBytes.sublist(pathBytes.length - pathHashWidth),
        ),
        snr: snr,
      );
      if (isNew) notifyListeners();
    }
  }

  /// Drops adverts whose Ed25519 signature does not verify against the
  /// advertised public key, so forged adverts cannot add or update a contact
  /// of any type (chat, repeater, room, sensor).
  Future<void> _verifyThenHandleAdvert(
    Uint8List rawPacket,
    Uint8List payload,
    Uint8List path,
    int pathHashWidth,
    int routeType,
    double snr,
  ) async {
    if (!await verifyAdvertSignature(payload)) {
      appLogger.warn(
        'Dropped advert with invalid signature'
        '${payload.length >= 4 ? ' from ${pubKeyToHex(payload.sublist(0, 4))}' : ''}',
        tag: 'Connector',
      );
      return;
    }
    _handlePayloadAdvertReceived(
      rawPacket,
      payload,
      path,
      pathHashWidth,
      routeType,
      snr,
    );
  }

  bool hasValidLocation(double? latitude, double? longitude) {
    const double epsilon = 1e-6;
    final lat = latitude ?? 0.0;
    final lon = longitude ?? 0.0;
    return (lat.abs() > epsilon || lon.abs() > epsilon) &&
        lat >= -90.0 &&
        lat <= 90.0 &&
        lon >= -180.0 &&
        lon <= 180.0;
  }

  void _handlePayloadAdvertReceived(
    Uint8List rawPacket,
    Uint8List payload,
    Uint8List path,
    int pathHashWidth,
    int routeType,
    double snr,
  ) {
    final advert = BufferReader(payload);
    double? latitude;
    double? longitude;
    String name = '';
    String contactKeyHex = '';
    Uint8List publicKey = Uint8List(0);
    int type = 0;
    int timestamp = 0;
    bool hasLocation = false;
    bool hasName = false;
    try {
      publicKey = advert.readBytes(32);
      contactKeyHex = publicKey
          .map((b) => b.toRadixString(16).padLeft(2, '0'))
          .join();

      timestamp = advert.readInt32LE();
      // Signature already checked by _verifyThenHandleAdvert.
      advert.skipBytes(signatureSize);
      final flags = advert.readByte();
      type = flags & 0x0F;
      hasLocation = (flags & 0x10) != 0;
      hasName = (flags & 0x80) != 0;
      if (hasLocation && advert.remaining >= 8) {
        latitude = advert.readInt32LE() / 1e6;
        longitude = advert.readInt32LE() / 1e6;
      }
      // Two optional 16-bit feature fields sit between the location and the
      // name (AdvertDataParser in MeshCore AdvertDataHelpers.cpp). Skip them
      // so their bytes aren't read as the start of the name.
      for (final featureMask in const [0x20, 0x40]) {
        if ((flags & featureMask) != 0 && advert.remaining >= 2) {
          advert.skipBytes(2);
        }
      }
      // Validate location values if present
      hasLocation = hasValidLocation(latitude, longitude);

      if (hasName && advert.remaining > 0) {
        name = advert.readCString();
      }
    } catch (e) {
      appLogger.warn('Malformed advert frame: $e', tag: 'Connector');
      return;
    }

    //We ignore our own adverts
    if (listEquals(publicKey, _selfPublicKey)) {
      return;
    }

    // Check if this is a new contact
    final isNewContact = !_knownContactKeys.contains(contactKeyHex);

    if (isNewContact) {
      final newContact = Contact(
        rawPacket: rawPacket,
        publicKey: publicKey,
        name: name,
        type: type,
        pathLength: path.isEmpty ? -1 : (path.length ~/ pathHashWidth),
        // Store hop order reversed for easier outgoing messages; keep bytes
        // inside each multi-byte hop in their original order.
        path: _reversePathByHop(path, pathHashWidth),
        pathHashWidth: pathHashWidth,
        latitude: hasLocation ? latitude : null,
        longitude: hasLocation ? longitude : null,
        lastSeen: DateTime.fromMillisecondsSinceEpoch(timestamp * 1000),
      );
      // The firmware decides whether to store it: PUSH_CODE_ADVERT (then
      // GET_CONTACT_BY_KEY) adds it to _contacts and notifies.
      final mayAutoAdd =
          (_autoAddUsers && type == advTypeChat) ||
          (_autoAddRepeaters && type == advTypeRepeater) ||
          (_autoAddRoomServers && type == advTypeRoom) ||
          (_autoAddSensors && type == advTypeSensor);
      _handleDiscovery(newContact, rawPacket, noNotify: mayAutoAdd);
      _noteAdvertHeard(newContact, snr, path, pathHashWidth);
      return;
    }

    final existingIndex = _contacts.indexWhere(
      (c) => c.publicKeyHex == contactKeyHex,
    );

    if (existingIndex >= 0) {
      final existing = _contacts[existingIndex];
      final mergedLastMessageAt = existing.lastMessageAt.isAfter(DateTime.now())
          ? DateTime.now()
          : existing.lastMessageAt;
      final lastSeen = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
      // Another copy of the advert a telemetry fix already superseded.
      if (existing.telemetryFixAt != null && lastSeen == existing.lastSeen) {
        hasLocation = false;
      }

      appLogger.info(
        'Refreshing contact ${existing.name}: devicePath=${existing.pathLength}, existingOverride=${existing.pathOverride}',
        tag: 'Connector',
      );

      // CRITICAL: Preserve user's path override when contact is refreshed from device
      _contacts[existingIndex] = existing.copyWith(
        latitude: hasLocation ? latitude : existing.latitude,
        longitude: hasLocation ? longitude : existing.longitude,
        name: hasName ? name : existing.name,
        path: _reversePathByHop(path, pathHashWidth),
        pathHashWidth: pathHashWidth,
        pathLength: path.isEmpty ? -1 : (path.length ~/ pathHashWidth),
        lastMessageAt: mergedLastMessageAt,
        lastSeen: lastSeen,
        pathOverride: existing.pathOverride, // Preserve user's path choice
        pathOverrideBytes: existing.pathOverrideBytes,
      );

      // Add path to history if we have a valid path
      if (_pathHistoryService != null &&
          _contacts[existingIndex].pathLength >= 0) {
        _pathHistoryService!.handlePathUpdated(
          _contacts[existingIndex],
          initialWeight: _initialRouteWeight,
        );
      }

      _noteAdvertHeard(_contacts[existingIndex], snr, path, pathHashWidth);

      appLogger.info(
        'After merge: pathOverride=${_contacts[existingIndex].pathOverride}, devicePath=${_contacts[existingIndex].pathLength}',
        tag: 'Connector',
      );
    }
  }

  /// Records who was heard with no repeater in between for this advert.
  void _noteHeardNeighbour(Contact contact, Uint8List path, int hashWidth) {
    final now = DateTime.now();
    final List<int> prefix;
    if (path.isEmpty) {
      _heardDirectAt[contact.publicKeyHex] = now;
      prefix = contact.publicKey.sublist(
        0,
        math.min(4, contact.publicKey.length),
      );
    } else if (path.length >= hashWidth) {
      // Advert paths run from the originator toward us: the last hop is the
      // node we heard.
      prefix = path.sublist(path.length - hashWidth);
    } else {
      return;
    }
    _heardNeighbours
      ..removeWhere(
        (n) =>
            listEquals(n.prefix, prefix) ||
            now.difference(n.at) > _heardNeighbourWindow,
      )
      ..add((prefix: List<int>.unmodifiable(prefix), at: now));
    if (_heardNeighbours.length > _maxHeardNeighbours) {
      _heardNeighbours.removeAt(0);
    }
  }

  /// What the radio hears right now, for choosing a route to [contact].
  RouteContext routeContextFor(Contact? contact) {
    final now = DateTime.now();
    _heardNeighbours.removeWhere(
      (n) => now.difference(n.at) > _heardNeighbourWindow,
    );
    final neighbours = List.of(_heardNeighbours);
    final heardDirectAt = contact == null
        ? null
        : _heardDirectAt[contact.publicKeyHex];
    return RouteContext(
      hasNeighbourInfo: neighbours.isNotEmpty,
      contactHeardDirectly:
          heardDirectAt != null &&
          now.difference(heardDirectAt) <= _heardNeighbourWindow,
      firstHopHeard: (pathBytes, hashWidth) {
        final width = hashWidth.clamp(1, 4);
        if (pathBytes.length < width) return false;
        final hop = pathBytes.sublist(0, width);
        return neighbours.any(
          (n) =>
              n.prefix.length >= width &&
              listEquals(n.prefix.sublist(0, width), hop),
        );
      },
      radioPath: contact != null && contact.pathLength >= 0
          ? contact.path
          : null,
    );
  }

  /// Notes who was heard with no repeater in between. A repeater's or
  /// room's own advert heard with no path is a packet from it (relayed
  /// adverts count through their last hop, in [_handleRxData]).
  void _noteAdvertHeard(
    Contact contact,
    double snr,
    Uint8List path,
    int pathHashWidth,
  ) {
    _noteHeardNeighbour(contact, path, pathHashWidth.clamp(1, 4).toInt());
    if (path.isEmpty &&
        _selfPublicKey != null &&
        (contact.type == advTypeRepeater || contact.type == advTypeRoom)) {
      final key = contact.publicKeyHex.toUpperCase();
      heardRepeaters.record(idHex: key, snr: snr);
    }
    notifyListeners();
  }

  void _handleAutoAddConfig(Uint8List frame) {
    final reader = BufferReader(frame);
    try {
      reader.skipBytes(1); // Skip the response code byte
      final flags = reader.readByte();
      _autoAddUsers = (flags & autoAddChatFlag) != 0;
      _autoAddRepeaters = (flags & autoAddRepeaterFlag) != 0;
      _autoAddRoomServers = (flags & autoAddRoomServerFlag) != 0;
      _autoAddSensors = (flags & autoAddSensorFlag) != 0;
      _overwriteOldest = (flags & autoAddOverwriteOldestFlag) != 0;
      _autoAddMaxHops = frame.length > 2 ? frame[2] : null;
    } catch (e) {
      appLogger.error('Failed to parse auto-add config: $e', tag: 'Connector');
    }
  }

  void _handleDiscovery(
    Contact contact,
    Uint8List rawPacket, {
    bool noNotify = false,
    bool addActive = false,
  }) {
    appLogger.info('Discovered new contact: ${contact.name}', tag: 'Connector');

    final existingIndex = _discoveredContacts.indexWhere(
      (c) => c.publicKeyHex == contact.publicKeyHex,
    );

    // Update existing contact
    if (existingIndex >= 0) {
      final existing = _discoveredContacts[existingIndex];
      _discoveredContacts[existingIndex] = existing.copyWith(
        rawPacket: rawPacket,
        // A nameless advert or removal must not wipe a known name.
        name: contact.name.isEmpty ? existing.name : contact.name,
        type: contact.type,
        pathLength: contact.pathLength,
        path: contact.path,
        pathHashWidth: contact.pathHashWidth,
        latitude: contact.latitude,
        longitude: contact.longitude,
        lastSeen: contact.lastSeen,
        flags: 0,
        isActive: addActive,
      );
      notifyListeners();
      _scheduleDiscoveredContactsPersist();
      return;
    }

    final disContact = Contact(
      rawPacket: rawPacket,
      publicKey: contact.publicKey,
      name: contact.name,
      type: contact.type,
      pathLength: contact.pathLength,
      path: contact.path,
      pathHashWidth: contact.pathHashWidth,
      latitude: contact.latitude,
      longitude: contact.longitude,
      lastSeen: contact.lastSeen,
      lastMessageAt: contact.lastMessageAt,
      isActive: addActive,
      flags: 0,
    );

    if (_evictDiscoveredContactsEnabled) {
      while (_discoveredContacts.length >= maxDiscoveredContacts) {
        _evictStalestDiscoveredContact();
      }
    }
    _discoveredContacts.add(disContact);

    _scheduleDiscoveredContactsPersist();

    // Show notification for new contact (advertisement)
    if (_appSettingsService != null && !noNotify) {
      final settings = _appSettingsService!.settings;
      if (settings.notificationsEnabled && settings.notifyOnNewAdvert) {
        _notificationService.showAdvertNotification(
          contactName: contact.name,
          contactType: contact.typeLabelRaw,
          contactId: contact.publicKeyHex,
        );
      }
    }
  }

  void _evictStalestDiscoveredContact() {
    if (_discoveredContacts.isEmpty) return;
    var stalestIndex = 0;
    for (int i = 1; i < _discoveredContacts.length; i++) {
      if (_discoveredContacts[i].lastSeen.isBefore(
        _discoveredContacts[stalestIndex].lastSeen,
      )) {
        stalestIndex = i;
      }
    }
    _discoveredContacts.removeAt(stalestIndex);
  }

  void removeAllDiscoveredContacts() {
    _discoveredContacts.clear();
    _scheduleDiscoveredContactsPersist();
    notifyListeners();
  }

  void clearMessagesForContact(Contact contact) {
    final contactKeyHex = contact.publicKeyHex;
    final messages = _conversations[contactKeyHex];
    if (messages == null) return;
    messages.clear();
    // Clear storage too, not just the in-memory window.
    unawaited(_messageStore.clearMessages(contactKeyHex));
    markContactRead(contactKeyHex);
    notifyListeners();
  }

  void clearMessagesForChannel(int channelIndex) {
    _channelMessages[_canonicalSlot(channelIndex)]?.clear();
    // Clear storage too, even when nothing of it is in memory.
    final channelId = _channelIdForSlot(channelIndex);
    if (channelId != null) {
      unawaited(_channelMessageStore.clearChannelMessages(channelId));
      // Binary images live in their own store, not the message list.
      unawaited(_onChannelStorageCleared?.call(channelId));
    }
    markChannelRead(channelIndex);
    notifyListeners();
  }

  void deleteAllPaths() {
    _pathHistoryService?.clearAllHistories();
  }
}

const int _routeTransportFlood = 0x00;

const int _payloadTypeGroupText = 0x05;
const int _payloadTypeGroupData = 0x06;
const int _cipherMacSize = 2;

bool _isPathLenValidForMode(
  int pathLen,
  List<int> pathBytes,
  int pathHashWidth,
) {
  if (pathLen < 0 || pathLen > 0x3F) return false;
  if (pathHashWidth < 1 || pathHashWidth > 3) return false;
  final width = pathHashWidth;
  final maxHopCountByBytes = maxPathSize ~/ width;
  if (pathLen > maxHopCountByBytes) return false;
  return pathBytes.length <= maxPathSize && pathBytes.length == pathLen * width;
}

Uint8List _reversePathByHop(Uint8List pathBytes, int pathHashWidth) {
  if (pathBytes.isEmpty) return Uint8List(0);
  final width = pathHashWidth.clamp(1, maxPathHashWidth).toInt();
  final reversed = <int>[];
  for (var i = pathBytes.length; i > 0; i -= width) {
    final start = (i - width).clamp(0, pathBytes.length).toInt();
    reversed.addAll(pathBytes.sublist(start, i));
  }
  return Uint8List.fromList(reversed);
}

class _ParsedText {
  final String senderName;
  final String text;

  _ParsedText({required this.senderName, required this.text});
}

class _RepeaterAckContext {
  final String contactKeyHex;
  final PathSelection selection;
  final int pathLength;
  final int messageBytes;
  Timer? timeout;

  _RepeaterAckContext({
    required this.contactKeyHex,
    required this.selection,
    required this.pathLength,
    required this.messageBytes,
  });
}
