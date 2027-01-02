import 'dart:async';
import 'dart:io' show Platform, File;
import 'dart:isolate';
import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import '../helpers/gif_helper.dart';
import '../helpers/contact_share_message.dart';
import '../helpers/marker_message.dart';
import '../helpers/message_url_image_helper.dart';
import '../helpers/reaction_helper.dart';
import '../l10n/app_localizations.dart';
import '../l10n/locale_tag.dart';
import '../models/app_settings.dart';
import 'mcoimg/mcoimg_transport.dart';
import '../storage/prefs_manager.dart';
import '../utils/platform_info.dart';
import '../utils/web_app_badge.dart';
import 'notification_reply.dart';
import 'received_image_store.dart' show ReceivedImageRef;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;

  // Locale for localized notification strings
  Locale _locale = const Locale('en');
  String _publicIpfsGateway = AppSettings.defaultPublicIpfsGateway;

  void setPublicIpfsGateway(String gateway) {
    _publicIpfsGateway = gateway.trim();
  }

  NotificationContent _content = NotificationContent.full;

  /// How much of a message its notification shows. Showing less removes the
  /// message notifications posted before, except [atStartup], where the saved
  /// choice is only loaded.
  void setContent(NotificationContent content, {bool atStartup = false}) {
    if (content == _content) return;
    final showsLess = content.index > _content.index;
    _content = content;
    if (!showsLess || atStartup) return;
    // A notification lists earlier messages again on each update, so those
    // added under the old setting must not come back.
    final posted = _conversations.keys.toList();
    _conversations.clear();
    // Nor may they stay on the lock screen, or be posted by a lookup that is
    // still running.
    _cancelAllGeneration++;
    unawaited(_cancelPosted(posted));
  }

  Future<void> _cancelPosted(List<int> ids) async {
    if (!await _ensureInitialized()) return;
    try {
      for (final id in {...ids, ...await _activeMessageIds()}) {
        await _notifications.cancel(id: id);
      }
    } catch (e) {
      debugPrint('Failed to cancel notifications: $e');
    }
  }

  /// Message notifications the system still shows, also those from before the
  /// app was restarted. Android reports their channel, the others the payload.
  Future<List<int>> _activeMessageIds() async {
    try {
      return [
        for (final active in await _notifications.getActiveNotifications())
          if (active.id case final id?
              when active.channelId == 'messages' ||
                  active.channelId == 'channel_messages' ||
                  (active.payload?.startsWith('message:') ?? false) ||
                  (active.payload?.startsWith('channel:') ?? false))
            id,
      ];
    } catch (e) {
      // Android before 6 cannot list them.
      debugPrint('Failed to read active notifications: $e');
      return [];
    }
  }

  /// Set the locale for notification strings (call when app locale changes)
  void setLocale(Locale locale) {
    _locale = locale;
    // The background action isolate reads this to localize its notices.
    try {
      PrefsManager.instance.setString(
        notificationLanguagePrefsKey,
        localeTag(locale),
      );
    } catch (_) {}
  }

  AppLocalizations get _l10n => lookupAppLocalizations(_locale);

  String? _selfName;

  /// Name of the connected radio, shown as the sender of your own replies.
  void setSelfName(String? name) {
    _selfName = name;
  }

  // Recent messages per conversation notification id, so each notification
  // shows the conversation (Android MessagingStyle, used by Android Auto).
  static const _maxConversationMessages = 6;
  final Map<int, _Conversation> _conversations = {};

  // Single-subscription so actions that arrive before the connector listens
  // (e.g. during startup) are buffered instead of dropped.
  final StreamController<NotificationReply> _replies =
      StreamController<NotificationReply>();
  ReceivePort? _replyPort;

  /// Reply, mark-as-read and mute actions taken on message notifications.
  /// Has a single listener (the connector).
  Stream<NotificationReply> get replies => _replies.stream;

  /// Stops receiving notification actions. The background handler then tells
  /// the user the app isn't running instead of forwarding to nobody.
  void releaseReplyPort() {
    if (_replyPort == null) return;
    IsolateNameServer.removePortNameMapping(notificationReplyPortName);
    _replyPort!.close();
    _replyPort = null;
  }

  String _logSafe(String value) {
    final sanitized = value.replaceAll(RegExp(r'[\x00-\x1F\x7F]'), ' ');
    return Uri.encodeComponent(sanitized);
  }

  // Rate limiting to prevent notification storms
  // (Added after getting notification-flooded while evaluating RF flood management. The irony.)
  static const _minNotificationInterval = Duration(seconds: 3);
  static const _batchWindow = Duration(seconds: 5);

  /// Messages for the same conversation that arrive within this window are
  /// posted as one notification update. A queue sync can deliver hundreds of
  /// messages in seconds; posting each one floods the shade and makes the
  /// phone sluggish (Android also drops updates past its rate limit).
  static const _coalesceDelay = Duration(milliseconds: 800);

  /// While the radio's offline queue is syncing, sound/vibrate at most this
  /// often instead of every [_minNotificationInterval].
  static const _bulkSyncAlertInterval = Duration(seconds: 60);

  /// Reports whether the connector is draining the radio's message queue.
  bool Function()? isBulkSyncActive;

  /// Current unread total for the app badge. Coalesced conversation updates
  /// flush on independent timers, so a count captured when a message was
  /// queued can be older than one already posted by another conversation.
  int Function()? unreadTotalProvider;

  /// Newest badge count seen on any queued message, when no provider is set.
  int? _latestQueuedBadgeCount;

  final Map<String, List<_PendingNotification>> _pendingConversationUpdates =
      {};
  final Map<String, Timer> _conversationUpdateTimers = {};

  /// Bumped whenever a conversation notification is cleared, so a post still
  /// awaiting permission/image lookup does not bring a read chat back.
  final Map<int, int> _clearGenerations = {};
  int _cancelAllGeneration = 0;

  (int, int) _clearGenerationOf(int id) =>
      (_cancelAllGeneration, _clearGenerations[id] ?? 0);

  void _bumpClearGeneration(int id) =>
      _clearGenerations[id] = (_clearGenerations[id] ?? 0) + 1;

  DateTime? _lastNotificationTime;
  final List<_PendingNotification> _pendingNotifications = [];
  bool _isBatchingActive = false;
  bool _suppressNotifications = false;

  /// Temporarily suppress all notifications (e.g., during sync)
  void suppressNotifications(bool suppress) {
    _suppressNotifications = suppress;
    if (suppress) {
      _pendingNotifications.clear();
      _dropAllPendingConversationUpdates();
    }
  }

  Future<void> initialize() async {
    if (_isInitialized) return;

    const androidSettings = AndroidInitializationSettings(
      '@drawable/ic_stat_notification',
    );
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const macSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const windowsSettings = WindowsInitializationSettings(
      appName: 'MeshCore Open',
      appUserModelId: 'org.meshcore.open.app',
      guid: 'e7ea8f85-72f5-4f36-91f6-038f740ccf86',
    );
    const linuxSettings = LinuxInitializationSettings(
      defaultActionName: 'Open notification',
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
      macOS: macSettings,
      windows: windowsSettings,
      linux: linuxSettings,
    );

    // On Linux, the notifications plugin opens a D-Bus session bus
    // connection whose async subscription can throw an unhandled
    // SocketException when the bus socket is missing (e.g. running as
    // root or inside a container without a session bus).
    if (PlatformInfo.isLinux &&
        defaultTargetPlatform == TargetPlatform.linux &&
        !_isDbusSessionAvailable()) {
      debugPrint('Skipping notification init: D-Bus session bus unavailable');
      return;
    }

    try {
      final webPlugin = _webPlugin;
      if (webPlugin != null) {
        // Web: the plugin answers false when the browser has no Notification
        // API or no service worker; nothing is shown then.
        _webSupported =
            await webPlugin.initialize(
              onDidReceiveNotificationResponse: _onWebNotificationResponse,
            ) ==
            true;
        _webPermissionChanges.value = webPermission;
        _isInitialized = true;
        return;
      }
      await _notifications.initialize(
        settings: initSettings,
        onDidReceiveNotificationResponse: _onNotificationTapped,
        onDidReceiveBackgroundNotificationResponse:
            notificationActionBackgroundHandler,
      );
      _registerReplyPort();
      _isInitialized = true;
    } catch (e) {
      debugPrint('Error initializing notifications: $e');
    }
  }

  void _registerReplyPort() {
    if (kIsWeb || _replyPort != null) return;
    final port = ReceivePort();
    IsolateNameServer.removePortNameMapping(notificationReplyPortName);
    IsolateNameServer.registerPortWithName(
      port.sendPort,
      notificationReplyPortName,
    );
    port.listen((dynamic message) {
      if (message is! Map) return;
      _dispatchAction(
        actionId: message['actionId'] as String?,
        payload: message['payload'] as String?,
        input: message['input'] as String?,
      );
    });
    _replyPort = port;
  }

  // Web: actions arrive here, as there is no background isolate; with no tab
  // open they are not applied.
  void _onWebNotificationResponse(NotificationResponse response) {
    if (response.notificationResponseType ==
        NotificationResponseType.selectedNotificationAction) {
      _dispatchAction(actionId: response.actionId, payload: response.payload);
    } else {
      _onNotificationTapped(response);
    }
  }

  void _dispatchAction({
    required String? actionId,
    required String? payload,
    String? input,
  }) {
    final reply = NotificationReply.parse(
      actionId: actionId,
      payload: payload,
      input: input,
    );
    if (reply != null) _replies.add(reply);
  }

  static bool _isDbusSessionAvailable() {
    final addr = Platform.environment['DBUS_SESSION_BUS_ADDRESS'];
    if (addr != null && addr.isNotEmpty) return true;
    // Fallback: check the default socket for the current user.
    final uid = Platform.environment['UID'] ?? Platform.environment['EUID'];
    final path = '/run/user/${uid ?? '1000'}/bus';
    return File(path).existsSync();
  }

  Future<bool> _ensureInitialized() async {
    if (!_isInitialized) {
      await initialize();
    }
    return _isInitialized;
  }

  // Cached "are we allowed to post notifications" result. Null = not yet
  // determined. Avoids calling _notifications.show() when it would only throw.
  // Denials are never cached so a later grant in system settings is picked up
  // without restarting the app, and [hasNotificationPermission] refreshes or
  // clears [_canNotify] whenever live OS permission is checked.
  bool? _canNotify;
  static const _permissionRequestedKey = 'notification_permission_requested';

  @visibleForTesting
  Future<bool> Function()? permissionCheckerForTest;

  @visibleForTesting
  Future<bool> Function()? permissionRequesterForTest;

  @visibleForTesting
  WebFlutterLocalNotificationsPlugin? webPluginForTest;

  @visibleForTesting
  Future<void> Function(int)? webAppBadgeForTest;

  /// Null on native platforms, so web branches never run there.
  WebFlutterLocalNotificationsPlugin? get _webPlugin =>
      webPluginForTest ?? _resolvePlugin<WebFlutterLocalNotificationsPlugin>();

  bool _webSupported = false;

  /// False only on web, in a browser that cannot show notifications.
  bool get isSupported => _webPlugin == null || _webSupported;

  /// The browser's notification permission on web; null on native platforms
  /// and in a browser that cannot show notifications.
  WebNotificationPermission? get webPermission =>
      _webSupported ? _webPlugin?.permissionStatus : null;

  final ValueNotifier<WebNotificationPermission?> _webPermissionChanges =
      ValueNotifier(null);

  /// [webPermission] as last read or asked for, so widgets can follow a
  /// change made on another screen. Always null on native platforms.
  ValueListenable<WebNotificationPermission?> get webPermissionChanges =>
      _webPermissionChanges;

  @visibleForTesting
  Future<bool> ensureCanNotifyForTest() => _ensureCanNotify();

  @visibleForTesting
  bool? get canNotifyCacheForTest => _canNotify;

  @visibleForTesting
  void resetForTest() {
    _canNotify = null;
    _isInitialized = false;
    permissionCheckerForTest = null;
    permissionRequesterForTest = null;
    webPluginForTest = null;
    webAppBadgeForTest = null;
    _webSupported = false;
    _webPermissionChanges.value = null;
  }

  T? _resolvePlugin<T extends FlutterLocalNotificationsPlatform>() {
    try {
      return _notifications.resolvePlatformSpecificImplementation<T>();
    } catch (_) {
      return null;
    }
  }

  static bool _isDarwinPermissionGranted(NotificationsEnabledOptions? options) {
    if (options == null) return false;
    return options.isEnabled ||
        options.isProvisionalEnabled ||
        options.isAlertEnabled ||
        options.isSoundEnabled ||
        options.isBadgeEnabled;
  }

  /// Queries the live OS notification permission state without returning a
  /// stale cached grant. Updates [_canNotify] so [_ensureCanNotify] reflects
  /// permissions revoked in system settings.
  Future<bool> hasNotificationPermission() {
    final testChecker = permissionCheckerForTest;
    if (testChecker != null) {
      return testChecker().then((enabled) {
        if (!kIsWeb) {
          _canNotify = enabled ? true : null;
        }
        return enabled;
      });
    }

    final webPlugin = _webPlugin;
    if (webPlugin != null) {
      // Web: a browser that was never asked, or blocked the site, has no
      // permission to show notifications yet.
      final permission = webPermission;
      // Deferred: a screen may check while widgets are building.
      scheduleMicrotask(() => _webPermissionChanges.value = webPermission);
      final enabled = permission == WebNotificationPermission.granted;
      _canNotify = enabled ? true : null;
      return SynchronousFuture<bool>(enabled);
    }

    final androidPlugin =
        _resolvePlugin<AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      return androidPlugin.areNotificationsEnabled().then((value) {
        final enabled = value ?? false;
        _canNotify = enabled ? true : null;
        return enabled;
      });
    }

    final iosPlugin = _resolvePlugin<IOSFlutterLocalNotificationsPlugin>();
    if (iosPlugin != null) {
      return iosPlugin.checkPermissions().then((options) {
        final enabled = _isDarwinPermissionGranted(options);
        _canNotify = enabled ? true : null;
        return enabled;
      });
    }

    final macPlugin = _resolvePlugin<MacOSFlutterLocalNotificationsPlugin>();
    if (macPlugin != null) {
      return macPlugin.checkPermissions().then((options) {
        final enabled = _isDarwinPermissionGranted(options);
        _canNotify = enabled ? true : null;
        return enabled;
      });
    }

    _canNotify = true;
    return SynchronousFuture<bool>(true);
  }

  Future<bool> _ensureCanNotify() async {
    if (!await _ensureInitialized()) return false;
    // Web: reading the browser permission is cheap, so check it each time
    // and a permission revoked in the browser takes effect at once.
    if (_webPlugin != null) return hasNotificationPermission();
    final cached = _canNotify;
    if (cached != null) return cached;

    return hasNotificationPermission();
  }

  Future<bool> requestPermissions() async {
    final testRequester = permissionRequesterForTest;
    if (testRequester != null) {
      final granted = await testRequester();
      if (!kIsWeb) {
        _canNotify = granted ? true : null;
      }
      return granted;
    }

    final webPlugin = _webPlugin;
    if (webPlugin != null) {
      // Web: ask before any other await. Some browsers show the prompt only
      // while they still count the user's tap.
      if (!_webSupported) return false;
      final granted = await webPlugin.requestNotificationsPermission() == true;
      _webPermissionChanges.value = webPermission;
      _canNotify = granted ? true : null;
      return granted;
    }

    if (!_isInitialized) {
      await initialize();
    }

    // Request Android 13+ notification permission
    final androidPlugin =
        _resolvePlugin<AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      final granted = await androidPlugin.requestNotificationsPermission();
      _canNotify = (granted == true) ? true : null;
      return granted ?? false;
    }

    // iOS permissions are requested during initialization
    final iosPlugin = _resolvePlugin<IOSFlutterLocalNotificationsPlugin>();
    if (iosPlugin != null) {
      final granted = await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      _canNotify = (granted == true) ? true : null;
      return granted ?? false;
    }

    final macPlugin = _resolvePlugin<MacOSFlutterLocalNotificationsPlugin>();
    if (macPlugin != null) {
      final granted = await macPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      _canNotify = (granted == true) ? true : null;
      return granted ?? false;
    }

    return true;
  }

  /// Asks for the Android 13+ notification permission the first time it is
  /// needed. Never re-prompts after the user has answered once; iOS/macOS
  /// already prompt during [initialize].
  Future<void> requestPermissionsOnce() async {
    if (!PlatformInfo.isAndroid || !await _ensureInitialized()) return;
    final prefs = PrefsManager.instance;
    if (prefs.getBool(_permissionRequestedKey) ?? false) return;
    if (await _ensureCanNotify()) return;
    await prefs.setBool(_permissionRequestedKey, true);
    await requestPermissions();
  }

  /// Message text the connector passes for a binary channel image, which has
  /// no text of its own; shown as "Image received".
  static const String binaryImageText = '\u0001mcoimg-binary';

  /// Summarizes structured payloads (reactions, images, GIFs, shared
  /// locations) with the same parsers the chat bubbles use; other text is
  /// returned unchanged.
  static String formatNotificationText(String text, AppLocalizations l10n) {
    if (text == binaryImageText) return l10n.mcoimg_received;
    final trimmed = text.trim();
    final reaction = ReactionHelper.parseReaction(trimmed);
    if (reaction != null) {
      return l10n.notification_reacted(reaction.emoji);
    }
    if (ReceivedImageRef.parse(trimmed) != null) {
      return l10n.notification_sentImage;
    }
    if (isMcoimgTextToken(trimmed)) {
      return l10n.mcoimg_received;
    }
    if (GifHelper.parseGif(trimmed) != null) {
      return l10n.notification_sentGif;
    }
    final contactShare = parseContactShare(trimmed);
    if (contactShare != null) {
      return l10n.contactShare_notification(
        contactShare.name.isEmpty ? contactShare.shortKey : contactShare.name,
      );
    }
    final marker = parseMarkerText(trimmed);
    if (marker != null) {
      return marker.label.isEmpty
          ? l10n.notification_sharedLocation
          : l10n.notification_sharedLocationNamed(marker.label);
    }
    return text;
  }

  Future<String?> _resolveNotificationImagePath(
    String text, {
    required bool urlImagesEnabled,
  }) async {
    // Web notifications here carry no image, so skip the download.
    if (!urlImagesEnabled || _webPlugin != null) return null;

    final imageUrl = await MessageUrlImageHelper.parseVerified(
      text,
      publicGateway: _publicIpfsGateway,
    );
    if (imageUrl == null) return null;

    try {
      // Cache the image so notification platforms can read it from disk.
      final imageFile = await DefaultCacheManager().getSingleFile(imageUrl);
      if (!imageFile.existsSync()) return null;
      return imageFile.path;
    } catch (e) {
      debugPrint('Failed to resolve notification image: $e');
      return null;
    }
  }

  List<AndroidNotificationAction> _conversationActions(bool isChannel) => [
    // Without the name you could not tell whom you answer or mute.
    if (_content != NotificationContent.hidden)
      AndroidNotificationAction(
        notificationReplyActionId,
        _l10n.notification_actionReply,
        inputs: [
          AndroidNotificationActionInput(label: _l10n.notification_replyHint),
        ],
        semanticAction: SemanticAction.reply,
        allowGeneratedReplies: true,
        cancelNotification: false,
      ),
    AndroidNotificationAction(
      notificationMarkReadActionId,
      _l10n.notification_actionMarkRead,
      semanticAction: SemanticAction.markAsRead,
      invisible: true,
    ),
    if (isChannel && _content != NotificationContent.hidden)
      AndroidNotificationAction(
        notificationMuteActionId,
        _l10n.notification_actionMuteChannel,
        semanticAction: SemanticAction.mute,
      ),
  ];

  // Web: browsers show at most 2 buttons and the plugin has no text input,
  // so web gets Android's actions without Reply.
  @visibleForTesting
  List<WebNotificationAction> webConversationActions(bool isChannel) => [
    WebNotificationAction(
      action: notificationMarkReadActionId,
      title: _l10n.notification_actionMarkRead,
    ),
    if (isChannel && _content != NotificationContent.hidden)
      WebNotificationAction(
        action: notificationMuteActionId,
        title: _l10n.notification_actionMuteChannel,
      ),
  ];

  AndroidNotificationDetails _androidConversationDetails(
    _Conversation conversation, {
    int? badgeCount,
    bool silent = false,
  }) {
    final imagePath = conversation.imagePath;
    final styleInformation = imagePath != null
        ? BigPictureStyleInformation(
            FilePathAndroidBitmap(imagePath),
            contentTitle: conversation.title,
            summaryText: _collapsedBody(conversation),
            showBigPictureWhenCollapsed: true,
          )
        : MessagingStyleInformation(
            Person(key: 'self', name: _selfName ?? _l10n.notification_you),
            conversationTitle: conversation.isChannel
                ? conversation.title
                : null,
            groupConversation: conversation.isChannel,
            messages: List<Message>.of(conversation.messages),
          );
    return AndroidNotificationDetails(
      conversation.isChannel ? 'channel_messages' : 'messages',
      conversation.isChannel ? 'Channel Messages' : 'Messages',
      channelDescription: conversation.isChannel
          ? 'New channel message notifications'
          : 'New message notifications',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@drawable/ic_stat_notification',
      number: badgeCount,
      silent: silent,
      category: AndroidNotificationCategory.message,
      styleInformation: styleInformation,
      actions: _conversationActions(conversation.isChannel),
    );
  }

  DarwinNotificationDetails _darwinDetails(String? imagePath, int? badge) =>
      DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        badgeNumber: badge,
        attachments: imagePath != null
            ? <DarwinNotificationAttachment>[
                DarwinNotificationAttachment(imagePath),
              ]
            : null,
      );

  Future<void> _showConversationNotificationImpl({
    required int id,
    required String payload,
    required String title,
    required bool isChannel,
    required String message,
    required bool urlImagesEnabled,
    String? senderName,
    int? badgeCount,
    bool silent = false,
    List<_PendingNotification> earlier = const [],
  }) async {
    final generation = _clearGenerationOf(id);
    if (!await _ensureCanNotify()) return;

    // Only the newest messages fit in the notification anyway.
    final skipped = earlier.length > _maxConversationMessages
        ? earlier.length - _maxConversationMessages
        : 0;
    final history = earlier.skip(skipped);

    final imagePath = await _resolveNotificationImagePath(
      message,
      urlImagesEnabled:
          urlImagesEnabled && _content == NotificationContent.full,
    );
    if (_clearGenerationOf(id) != generation) return;
    if (_content == NotificationContent.hidden) title = _l10n.appTitle;
    final body = _messageBody(message);

    final conversation =
        _conversations.putIfAbsent(
            id,
            () => _Conversation(
              title: title,
              payload: payload,
              isChannel: isChannel,
            ),
          )
          ..title = title
          ..badgeCount = badgeCount
          ..imagePath = imagePath;
    for (final prior in history) {
      final priorSender = _senderLabel(title, isChannel, prior.senderName);
      conversation.add(
        Message(
          _messageBody(prior.body),
          DateTime.now(),
          Person(
            key: isChannel ? 'sender:$priorSender' : payload,
            name: priorSender,
          ),
        ),
        _maxConversationMessages,
      );
    }
    final sender = _senderLabel(title, isChannel, senderName);
    conversation.add(
      Message(
        body,
        DateTime.now(),
        Person(key: isChannel ? 'sender:$sender' : payload, name: sender),
      ),
      _maxConversationMessages,
    );

    final notificationDetails = NotificationDetails(
      android: _androidConversationDetails(
        conversation,
        badgeCount: badgeCount,
        silent: silent,
      ),
      iOS: _darwinDetails(imagePath, badgeCount),
      macOS: _darwinDetails(imagePath, badgeCount),
      // Web: Chromium replaces a notification with the same id quietly unless
      // renotify is set, so each new message alerts again there.
      web: WebNotificationDetails(
        renotify: !silent,
        isSilent: silent,
        actions: webConversationActions(isChannel),
      ),
    );

    try {
      await _notifications.show(
        id: id,
        title: title,
        body: _collapsedBody(conversation),
        notificationDetails: notificationDetails,
        payload: payload,
      );
      // Web: iOS and macOS take the badge from badgeNumber above; the browser
      // needs its own call.
      if (_webPlugin != null && badgeCount != null) {
        await _updateBadge(unreadTotalProvider?.call() ?? badgeCount);
      }
    } catch (e) {
      debugPrint('Failed to show message notification: $e');
    }
  }

  String _messageBody(String message) {
    if (_content != NotificationContent.full) {
      return _l10n.notification_receivedNewMessage;
    }
    final preview = formatNotificationText(message.trim(), _l10n);
    return preview.isEmpty ? _l10n.notification_receivedNewMessage : preview;
  }

  /// Name shown beside a message. With less than full content a channel
  /// message goes under the channel's name, not its sender's.
  String _senderLabel(String title, bool isChannel, String? senderName) =>
      isChannel && _content == NotificationContent.full
      ? senderName ?? title
      : title;

  /// Text shown when the notification is collapsed. Channel messages keep
  /// the sender prefix, including after your own reply.
  String _collapsedBody(_Conversation conversation) {
    final last = conversation.messages.last;
    if (!conversation.isChannel || _content != NotificationContent.full) {
      return last.text;
    }
    final sender = last.person?.name ?? _selfName ?? _l10n.notification_you;
    return '$sender: ${last.text}';
  }

  int _conversationId(NotificationReply reply) => reply.isChannel
      ? reply.channelIndex!.hashCode
      : reply.contactKeyHex!.hashCode;

  /// Adds the user's reply to the conversation notification. Android keeps
  /// showing a progress spinner on a replied notification until it is updated.
  /// Pass the current [badgeCount]: an update replaces the whole notification,
  /// and the Android launcher badge comes from the notification number.
  Future<void> showOwnReply(
    NotificationReply reply,
    String text, {
    int? badgeCount,
  }) async {
    if (!await _ensureInitialized()) return;
    final id = _conversationId(reply);
    final conversation = _conversations[id];
    if (conversation == null) {
      await _notifications.cancel(id: id);
      return;
    }
    conversation.badgeCount = badgeCount ?? conversation.badgeCount;
    conversation.add(
      Message(
        _content == NotificationContent.full
            ? text
            : _l10n.notification_replySent,
        DateTime.now(),
        null,
      ),
      _maxConversationMessages,
    );
    await _repostConversation(id, conversation);
  }

  /// Tells the user a notification reply could not be sent.
  Future<void> showReplyFailed(
    NotificationReply reply,
    NotificationReplyFailure failure, {
    int? badgeCount,
  }) async {
    if (!await _ensureInitialized()) return;
    final reason = switch (failure) {
      NotificationReplyFailure.notConnected =>
        _l10n.notification_replyNotConnected,
      NotificationReplyFailure.unavailable =>
        _l10n.notification_replyUnavailable,
      NotificationReplyFailure.tooLong => _l10n.notification_replyTooLong,
      NotificationReplyFailure.sendFailed => _l10n.notification_replySendFailed,
    };
    final id = _conversationId(reply);
    final conversation = _conversations[id];
    if (conversation != null) {
      conversation.badgeCount = badgeCount ?? conversation.badgeCount;
      await _repostConversation(id, conversation);
    } else {
      await _notifications.cancel(id: id);
    }
    try {
      await _notifications.show(
        id: 'reply_failed:$id'.hashCode,
        title: _l10n.notification_replyFailedTitle,
        body: reason,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'messages',
            'Messages',
            channelDescription: 'New message notifications',
            importance: Importance.high,
            priority: Priority.high,
            icon: '@drawable/ic_stat_notification',
          ),
        ),
        payload: conversation?.payload,
      );
    } catch (e) {
      debugPrint('Failed to show reply failure notification: $e');
    }
  }

  Future<void> _repostConversation(int id, _Conversation conversation) async {
    try {
      await _notifications.show(
        id: id,
        title: conversation.title,
        body: _collapsedBody(conversation),
        notificationDetails: NotificationDetails(
          android: _androidConversationDetails(
            conversation,
            badgeCount: conversation.badgeCount,
            silent: true,
          ),
        ),
        payload: conversation.payload,
      );
    } catch (e) {
      debugPrint('Failed to update message notification: $e');
    }
  }

  Future<void> _showAdvertNotificationImpl({
    required String contactName,
    required String contactType,
    String? contactId,
  }) async {
    if (!await _ensureCanNotify()) return;

    const androidDetails = AndroidNotificationDetails(
      'adverts',
      'Advertisements',
      channelDescription: 'New node advertisement notifications',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      icon: '@drawable/ic_stat_notification',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const macDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
      macOS: macDetails,
      // Web: alert again when the same id is shown again, as on Android.
      web: WebNotificationDetails(renotify: true),
    );

    try {
      await _notifications.show(
        id: contactId != null
            ? 'advert:$contactId'.hashCode
            : DateTime.now().millisecondsSinceEpoch & 0x7FFFFFFF,
        title: _l10n.notification_newTypeDiscovered(contactType),
        body: _content == NotificationContent.hidden ? null : contactName,
        notificationDetails: notificationDetails,
        payload: 'advert:$contactId',
      );
    } catch (e) {
      debugPrint('Failed to show advert notification: $e');
    }
  }

  /// Posts a low-battery alert for the connected device.
  ///
  /// Uses a per-device, per-threshold notification id so each alert level
  /// updates its own notification instead of stacking, and alerts for
  /// different radios don't overwrite each other. Bypasses the rate-limit
  /// queue, which only handles message and advert notifications.
  Future<void> showLowBatteryNotification({
    required String deviceKey,
    required String deviceName,
    required int batteryPercent,
    required int threshold,
  }) async {
    if (!await _ensureCanNotify()) return;

    const androidDetails = AndroidNotificationDetails(
      'low_battery',
      'Low Battery',
      channelDescription: 'Low battery alerts for the connected device',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@drawable/ic_stat_notification',
    );

    const darwinDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: false,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: darwinDetails,
      macOS: darwinDetails,
      web: WebNotificationDetails(renotify: true),
    );

    try {
      await _notifications.show(
        id: _lowBatteryNotificationId(deviceKey, threshold),
        title: _l10n.notification_lowBatteryTitle,
        body: _content == NotificationContent.hidden
            ? '$batteryPercent%'
            : _l10n.notification_lowBatteryBody(deviceName, batteryPercent),
        notificationDetails: notificationDetails,
        payload: 'low_battery',
      );
    } catch (e) {
      debugPrint('Failed to show low battery notification: $e');
    }
  }

  /// Returns a privacy-safe identifier for debug logging.
  /// - advert: shows device name (body contains contactName)
  /// - message: shows "from: sender" (avoids logging message content)
  /// - channelMessage: shows "in: channel" (avoids logging message content)
  String _getNotificationIdentifier(_PendingNotification n) {
    switch (n.type) {
      case _NotificationType.advert:
        return _logSafe(n.body);
      case _NotificationType.message:
        return 'from: ${_logSafe(n.title)}';
      case _NotificationType.channelMessage:
        return 'in: ${_logSafe(n.title)}';
    }
  }

  /// Payload (`message:<key>` or `channel:<index>`) of the last tapped
  /// conversation notification, until [NotificationNavigator] consumes it.
  final ValueNotifier<String?> pendingTap = ValueNotifier<String?>(null);

  void _onNotificationTapped(NotificationResponse response) {
    final payload = response.payload;
    // Action buttons (reply, mark read, mute) are handled elsewhere; only a
    // tap on the notification body should open the conversation. Use the
    // response type, not actionId: the Windows plugin fills actionId with the
    // payload even for plain body clicks.
    if (payload == null ||
        response.notificationResponseType !=
            NotificationResponseType.selectedNotification) {
      return;
    }
    debugPrint('Notification tapped: $payload');
    if (payload.startsWith('message:') || payload.startsWith('channel:')) {
      pendingTap.value = payload;
    }
  }

  /// Routes the tap that started the current activity, if any. Used when
  /// the engine outlived the previous activity (see ActivityReattach): such
  /// a tap starts a new activity and only shows in the launch details.
  Future<void> routeLaunchTap() async {
    if (!_isInitialized) return;
    try {
      final details = await _notifications.getNotificationAppLaunchDetails();
      final response = details?.notificationResponse;
      if (details?.didNotificationLaunchApp != true || response == null) {
        return;
      }
      _onNotificationTapped(response);
    } catch (e) {
      debugPrint('Error reading notification launch details: $e');
    }
  }

  static const String _radioKeyPrefsKey = 'notifications_radio_key';

  /// Called when a radio connects. Notifications name conversations by
  /// contact key and channel *slot*; after switching radios a leftover
  /// channel notification would open (and mark read) whatever channel the
  /// new radio keeps in that slot, so a different radio clears them all.
  /// The key is persisted so this also holds across app restarts.
  Future<void> bindRadio(String radioKeyHex) async {
    String? previous;
    try {
      previous = PrefsManager.instance.getString(_radioKeyPrefsKey);
      await PrefsManager.instance.setString(_radioKeyPrefsKey, radioKeyHex);
    } catch (_) {}
    if (previous == null || previous == radioKeyHex) return;
    if (!await _ensureInitialized()) return;
    await cancelAll();
  }

  Future<void> cancelAll() async {
    _cancelAllGeneration++;
    _dropAllPendingConversationUpdates();
    _conversations.clear();
    if (!await _ensureInitialized()) return;
    try {
      await _notifications.cancelAll();
    } catch (e) {
      debugPrint('Failed to cancel notifications: $e');
    }
    await _updateBadge(0);
  }

  Future<void> cancel(int id) async {
    await _notifications.cancel(id: id);
  }

  /// Cancel the notification for a specific contact and update the app badge.
  Future<void> clearContactNotification(
    String contactId,
    int totalUnreadCount,
  ) async {
    _dropPendingConversationUpdate(_NotificationType.message, contactId);
    _bumpClearGeneration(contactId.hashCode);
    if (!await _ensureInitialized()) return;
    _conversations.remove(contactId.hashCode);
    await _notifications.cancel(id: contactId.hashCode);
    await _updateBadge(totalUnreadCount);
  }

  /// Cancel the notification for a specific channel and update the app badge.
  Future<void> clearChannelNotification(
    int channelIndex,
    int totalUnreadCount,
  ) async {
    _dropPendingConversationUpdate(
      _NotificationType.channelMessage,
      channelIndex.toString(),
    );
    _bumpClearGeneration(channelIndex.hashCode);
    if (!await _ensureInitialized()) return;
    _conversations.remove(channelIndex.hashCode);
    await _notifications.cancel(id: channelIndex.hashCode);
    await _updateBadge(totalUnreadCount);
  }

  static int _lowBatteryNotificationId(String deviceKey, int threshold) =>
      'low_battery:$deviceKey:$threshold'.hashCode;

  /// Cancel a device's low-battery notifications for the given thresholds.
  Future<void> clearLowBatteryNotifications(
    String deviceKey,
    Iterable<int> thresholds,
  ) async {
    if (!await _ensureInitialized()) return;
    for (final threshold in thresholds) {
      try {
        await _notifications.cancel(
          id: _lowBatteryNotificationId(deviceKey, threshold),
        );
      } catch (e) {
        debugPrint('Failed to clear low battery notification: $e');
      }
    }
  }

  /// Cancel advert notifications for the given contact public key hexes.
  Future<void> clearAdvertNotifications(List<String> contactIds) async {
    if (!await _ensureInitialized()) return;
    for (final id in contactIds) {
      await _notifications.cancel(id: 'advert:$id'.hashCode);
    }
  }

  static const MethodChannel _badgeChannel = MethodChannel(
    'meshcore_open/app_badge',
  );

  /// Sets the app icon badge to the current unread total.
  Future<void> setAppBadge(int count) => _updateBadge(count);

  Future<void> _updateBadge(int count) async {
    if (_webPlugin != null) {
      // Web: Safari shows the badge only while notifications are allowed, so
      // every browser follows that, as iOS and macOS do.
      final allowed = webPermission == WebNotificationPermission.granted;
      try {
        await (webAppBadgeForTest ?? setWebAppBadge)(allowed ? count : 0);
      } catch (e) {
        debugPrint('Failed to update app badge: $e');
      }
      return;
    }
    if (PlatformInfo.isIOS || PlatformInfo.isMacOS) {
      // Set natively: a silent notification cancelled right after show() is
      // removed before iOS delivers it, so its badge number never applied.
      try {
        await _badgeChannel.invokeMethod<void>('setBadgeCount', count);
      } catch (e) {
        debugPrint('Failed to update app badge: $e');
      }
    }
    // On Android, badge count is derived from active notifications,
    // so cancelling the specific notification above is sufficient.
  }

  // ─────────────────────────────────────────────────────────────────
  // Public notification methods (rate limiting is enforced automatically)
  // ─────────────────────────────────────────────────────────────────

  Future<void> showMessageNotification({
    required String contactName,
    required String message,
    required bool urlImagesEnabled,
    String? contactId,
    int? badgeCount,
  }) async {
    if (_suppressNotifications) return;

    _queueNotification(
      _PendingNotification(
        type: _NotificationType.message,
        title: contactName,
        body: message,
        urlImagesEnabled: urlImagesEnabled,
        id: contactId,
        badgeCount: badgeCount,
      ),
    );
  }

  Future<void> showAdvertNotification({
    required String contactName,
    required String contactType,
    String? contactId,
  }) async {
    if (_suppressNotifications) return;

    _queueNotification(
      _PendingNotification(
        type: _NotificationType.advert,
        title: contactType,
        body: contactName,
        id: contactId,
      ),
    );
  }

  Future<void> showChannelMessageNotification({
    required String channelName,
    required String senderName,
    required String message,
    required bool urlImagesEnabled,
    int? channelIndex,
    int? badgeCount,
  }) async {
    if (_suppressNotifications) return;

    _queueNotification(
      _PendingNotification(
        type: _NotificationType.channelMessage,
        title: channelName,
        body: message,
        senderName: senderName,
        urlImagesEnabled: urlImagesEnabled,
        id: channelIndex?.toString(),
        badgeCount: badgeCount,
      ),
    );
  }

  void _queueNotification(_PendingNotification notification) {
    final now = DateTime.now();
    final throttled =
        _lastNotificationTime != null &&
        now.difference(_lastNotificationTime!) < _minNotificationInterval;

    // Messages always update their conversation notification so the reply
    // action stays available; bursts are coalesced and update silently.
    if (notification.type != _NotificationType.advert) {
      _latestQueuedBadgeCount =
          notification.badgeCount ?? _latestQueuedBadgeCount;
      final key = _conversationKey(notification.type, notification.id);
      (_pendingConversationUpdates[key] ??= []).add(notification);
      _conversationUpdateTimers[key] ??= Timer(
        _coalesceDelay,
        () => unawaited(_flushConversationUpdate(key)),
      );
      return;
    }

    // If we recently showed a notification, start batching
    if (throttled) {
      _pendingNotifications.add(notification);
      debugPrint(
        '[Notification] queued: ${notification.type.name} (${_getNotificationIdentifier(notification)})',
      );

      // Start batch timer if not already running
      if (!_isBatchingActive) {
        _isBatchingActive = true;
        Future.delayed(_batchWindow, _processBatch);
      }
      return;
    }

    // Show immediately if enough time has passed
    debugPrint(
      '[Notification] sent immediately: ${notification.type.name} (${_getNotificationIdentifier(notification)})',
    );
    _showNotificationImmediately(notification);
    _lastNotificationTime = now;
  }

  static String _conversationKey(_NotificationType type, String? id) =>
      '${type.name}:$id';

  void _dropPendingConversationUpdate(_NotificationType type, String id) {
    final key = _conversationKey(type, id);
    _conversationUpdateTimers.remove(key)?.cancel();
    _pendingConversationUpdates.remove(key);
  }

  void _dropAllPendingConversationUpdates() {
    for (final timer in _conversationUpdateTimers.values) {
      timer.cancel();
    }
    _conversationUpdateTimers.clear();
    _pendingConversationUpdates.clear();
  }

  Future<void> _flushConversationUpdate(String key) async {
    _conversationUpdateTimers.remove(key);
    final batch = _pendingConversationUpdates.remove(key);
    if (batch == null || batch.isEmpty) return;
    final now = DateTime.now();
    final alertGap = (isBulkSyncActive?.call() ?? false)
        ? _bulkSyncAlertInterval
        : _minNotificationInterval;
    final silent =
        _lastNotificationTime != null &&
        now.difference(_lastNotificationTime!) < alertGap;
    if (!silent) _lastNotificationTime = now;
    await _showNotificationImmediately(
      batch.last,
      silent: silent,
      earlier: batch.sublist(0, batch.length - 1),
      badgeCount: unreadTotalProvider?.call() ?? _latestQueuedBadgeCount,
    );
  }

  Future<void> _processBatch() async {
    _isBatchingActive = false;

    if (_pendingNotifications.isEmpty) return;

    final batch = List<_PendingNotification>.from(_pendingNotifications);
    _pendingNotifications.clear();

    if (batch.length == 1) {
      // Single notification, show normally
      _showNotificationImmediately(batch.first);
    } else {
      // Multiple notifications, show summary
      await _showBatchSummary(batch);
    }

    _lastNotificationTime = DateTime.now();
  }

  Future<void> _showNotificationImmediately(
    _PendingNotification notification, {
    bool silent = false,
    List<_PendingNotification> earlier = const [],
    int? badgeCount,
  }) async {
    final badge = badgeCount ?? notification.badgeCount;
    try {
      switch (notification.type) {
        case _NotificationType.message:
          await _showConversationNotificationImpl(
            id: notification.id?.hashCode ?? 0,
            payload: 'message:${notification.id}',
            title: notification.title,
            isChannel: false,
            message: notification.body,
            urlImagesEnabled: notification.urlImagesEnabled,
            badgeCount: badge,
            silent: silent,
            earlier: earlier,
          );
          break;
        case _NotificationType.advert:
          await _showAdvertNotificationImpl(
            contactName: notification.body,
            contactType: notification.title,
            contactId: notification.id,
          );
          break;
        case _NotificationType.channelMessage:
          final channelIndex = int.tryParse(notification.id ?? '');
          await _showConversationNotificationImpl(
            id:
                channelIndex?.hashCode ??
                DateTime.now().millisecondsSinceEpoch & 0x7FFFFFFF,
            payload: 'channel:$channelIndex',
            title: notification.title,
            isChannel: true,
            message: notification.body,
            senderName: notification.senderName,
            urlImagesEnabled: notification.urlImagesEnabled,
            badgeCount: badge,
            silent: silent,
            earlier: earlier,
          );
          break;
      }
    } catch (e) {
      debugPrint('Failed to show immediate notification: $e');
    }
  }

  /// Only adverts are batched; messages always update their conversation
  /// notification instead.
  Future<void> _showBatchSummary(List<_PendingNotification> adverts) async {
    if (adverts.isEmpty || !await _ensureCanNotify()) return;

    final summary = _l10n.notification_newNodesCount(adverts.length);
    final deviceInfo =
        ' (${adverts.take(5).map((n) => _logSafe(n.body)).join(', ')}${adverts.length > 5 ? ', ...' : ''})';
    debugPrint('[Notification] batch summary: $summary$deviceInfo');

    const androidDetails = AndroidNotificationDetails(
      'batch_summary',
      'Activity Summary',
      channelDescription: 'Batched notification summaries',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      icon: '@drawable/ic_stat_notification',
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      web: WebNotificationDetails(renotify: true),
    );

    try {
      await _notifications.show(
        id: 'batch_summary'.hashCode,
        title: _l10n.notification_activityTitle,
        body: summary,
        notificationDetails: notificationDetails,
        payload: 'batch',
      );
    } catch (e) {
      debugPrint('Failed to show batch summary notification: $e');
    }
  }
}

// Helper class for pending notifications
enum _NotificationType { message, advert, channelMessage }

class _PendingNotification {
  final _NotificationType type;
  final String title;
  final String body;
  final String? senderName;
  final bool urlImagesEnabled;
  final String? id;
  final int? badgeCount;

  _PendingNotification({
    required this.type,
    required this.title,
    required this.body,
    this.senderName,
    this.urlImagesEnabled = false,
    this.id,
    this.badgeCount,
  });
}

class _Conversation {
  String title;
  int? badgeCount;
  String? imagePath;
  final String payload;
  final bool isChannel;
  final List<Message> messages = [];

  _Conversation({
    required this.title,
    required this.payload,
    required this.isChannel,
  });

  void add(Message message, int max) {
    messages.add(message);
    if (messages.length > max) messages.removeRange(0, messages.length - max);
  }
}
