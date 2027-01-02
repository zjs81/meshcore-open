import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../screens/about_screen.dart';
import '../screens/app_debug_log_screen.dart';
import '../screens/app_settings_screen.dart';
import '../screens/backup_create_screen.dart';
import '../screens/backup_restore_screen.dart';
import '../screens/ble_debug_log_screen.dart';
import '../screens/companion_cli_screen.dart';
import '../screens/contact_settings_screen.dart';
import '../screens/device_info_screen.dart';
import '../screens/export_screen.dart';
import '../screens/location_settings_screen.dart';
import '../screens/message_filter_settings_screen.dart';
import '../screens/node_name_screen.dart';
import '../screens/privacy_settings_screen.dart';
import '../screens/radio_settings_screen.dart';
import '../screens/region_management_screen.dart';
import '../screens/telemetry_screen.dart';
import '../services/app_lock_service.dart';
import '../services/app_settings_service.dart';
import '../services/chat_text_scale_service.dart';
import '../services/map_tile_cache_service.dart';
import '../services/message_filter/message_filter_service.dart';
import '../services/notification_service.dart';
import '../utils/platform_info.dart';
import '../widgets/radio_stats_entry.dart';

/// One setting that Settings search can find.
class SettingsSearchEntry {
  final IconData icon;

  /// The row's own title. [SettingsRowFinder] uses it to find the row.
  final String title;

  /// Where it lives, such as "App Settings › Appearance".
  final String section;
  final String? description;

  /// Everyday words for it, comma-separated and never shown.
  final String? keywords;

  /// The page it is on. Null for rows of the Settings screen itself.
  final Widget Function()? page;

  /// Whether the entry is [page] itself, so there is no row to scroll to.
  final bool opensPage;

  /// Opens the entry's page when that needs more than pushing [page].
  final void Function(BuildContext context)? open;

  /// Title of the switch that reveals this row, shown while that is off.
  final String? shownBy;

  /// Why it can't be opened now, or null.
  final String? unavailable;

  const SettingsSearchEntry({
    required this.icon,
    required this.title,
    required this.section,
    this.description,
    this.keywords,
    this.page,
    this.opensPage = false,
    this.open,
    this.shownBy,
    this.unavailable,
  });
}

/// Every setting on the Settings screen and the pages it opens.
///
/// Add a row here when you add one to a settings page;
/// `test/settings_search/` fails for rows that are missing or renamed.
List<SettingsSearchEntry> settingsSearchEntries(BuildContext context) {
  final l10n = context.l10n;
  final connector = context.read<MeshCoreConnector>();
  final settings = context.read<AppSettingsService>().settings;
  final offline = connector.isConnected
      ? null
      : l10n.settings_requiresConnection;

  String under(String page, String section) => '$page › $section';

  // Pages opened from Settings.
  SettingsSearchEntry link(
    IconData icon,
    String title,
    String section, {
    String? description,
    String? keywords,
    Widget Function()? page,
    void Function(BuildContext context)? open,
    String? unavailable,
  }) => SettingsSearchEntry(
    icon: icon,
    title: title,
    section: section,
    description: description,
    keywords: keywords,
    page: page,
    opensPage: true,
    open: open,
    unavailable: unavailable,
  );

  // Rows of one page.
  SettingsSearchEntry Function(
    IconData icon,
    String title, {
    String? description,
    String? keywords,
    String? shownBy,
  })
  rows(String section, Widget Function()? page, {String? unavailable}) =>
      (icon, title, {description, keywords, shownBy}) => SettingsSearchEntry(
        icon: icon,
        title: title,
        section: section,
        description: description,
        keywords: keywords,
        shownBy: shownBy,
        page: page,
        unavailable: unavailable,
      );

  final node = l10n.settings_nodeSettings;
  final contactsAndPrivacy = l10n.settings_contactsAndPrivacy;
  final backup = l10n.backupRestore_title;
  final action = rows(l10n.settings_actions, null, unavailable: offline);
  final offlineAction = rows(l10n.settings_actions, null);

  Widget radioPage() => RadioSettingsScreen(connector: connector);
  final radio = rows(
    under(l10n.settings_radioSettings, l10n.settings_radioParameters),
    radioPage,
    unavailable: offline,
  );
  final location = rows(
    l10n.settings_location,
    LocationSettingsScreen.new,
    unavailable: offline,
  );
  final contacts = rows(
    under(l10n.settings_contactSettings, l10n.contactsSettings_autoAddTitle),
    ContactSettingsScreen.new,
    unavailable: offline,
  );
  final contactLimits = rows(
    under(l10n.settings_contactSettings, l10n.contactsSettings_otherTitle),
    ContactSettingsScreen.new,
    unavailable: offline,
  );
  final privacy = rows(
    l10n.settings_privacy,
    PrivacySettingsScreen.new,
    unavailable: offline,
  );
  final filter = rows(
    l10n.messageFilter_title,
    MessageFilterSettingsScreen.new,
  );

  SettingsSearchEntry Function(
    IconData icon,
    String title, {
    String? description,
    String? keywords,
    String? shownBy,
  })
  app(String section) =>
      rows(under(l10n.settings_appSettings, section), AppSettingsScreen.new);
  final appearance = app(l10n.appSettings_appearance);
  final notifications = app(l10n.appSettings_notifications);
  final appLock = app(l10n.appLock_title);
  final messaging = app(l10n.appSettings_messaging);
  final routing = app(l10n.appSettings_routingSection);
  final repeaters = app(l10n.appSettings_repeatersAndRooms);
  final images = app(l10n.appSettings_imageMessagesSection);
  final battery = app(l10n.appSettings_battery);
  final map = app(l10n.appSettings_mapDisplay);
  final networkMap = app(l10n.networkMap_settingsSection);
  final translation = app(l10n.translation_title);
  final stadia = MapRasterSourceCatalog.fromSettings(settings).isStadia;

  return [
    link(
      Icons.info_outline,
      l10n.settings_deviceInfo,
      l10n.settings_title,
      page: DeviceInfoScreen.new,
    ),
    link(
      Icons.person_outline,
      l10n.settings_nodeName,
      node,
      keywords: l10n.settingsSearch_wordsNodeName,
      page: NodeNameScreen.new,
      unavailable: offline,
    ),
    link(
      Icons.radio,
      l10n.settings_radioSettings,
      node,
      description: l10n.settings_radioSettingsSubtitle,
      keywords: l10n.settingsSearch_wordsRadio,
      page: radioPage,
      unavailable: offline,
    ),
    link(
      Icons.landscape,
      l10n.settings_regionSettings,
      node,
      description: l10n.settings_regionSettingsSubtitle,
      open: pushRegionManagementScreen,
    ),
    link(
      Icons.sensors_outlined,
      l10n.radioStats_settingsTile,
      node,
      description: l10n.radioStats_settingsSummary,
      open: pushCompanionRadioStatsScreen,
      unavailable:
          offline ??
          (connector.supportsCompanionRadioStats
              ? null
              : l10n.settings_requiresFirmware('v1.11')),
    ),
    link(
      Icons.terminal,
      l10n.companionCli_title,
      node,
      description: l10n.settings_companionCliSubtitle,
      page: CompanionCliScreen.new,
      unavailable:
          offline ??
          (connector.supportsCompanionCli
              ? null
              : l10n.companionCli_requiresFirmware),
    ),
    link(
      Icons.thermostat_outlined,
      l10n.contact_telemetry,
      node,
      description: l10n.repeater_telemetrySubtitle,
      keywords: l10n.settingsSearch_wordsTelemetry,
      open: pushSelfTelemetryScreen,
      unavailable: offline,
    ),
    link(
      Icons.location_on_outlined,
      l10n.settings_location,
      l10n.settings_title,
      description: l10n.settings_locationSubtitle,
      keywords: l10n.settingsSearch_wordsLocation,
      page: LocationSettingsScreen.new,
      unavailable: offline,
    ),
    link(
      Icons.group_add_outlined,
      l10n.settings_contactSettings,
      contactsAndPrivacy,
      description: l10n.settings_contactSettingsSubtitle,
      keywords: l10n.settingsSearch_wordsAutoAdd,
      page: ContactSettingsScreen.new,
      unavailable: offline,
    ),
    link(
      Icons.visibility_off_outlined,
      l10n.settings_privacy,
      contactsAndPrivacy,
      description: l10n.settings_privacySubtitle,
      page: PrivacySettingsScreen.new,
      unavailable: offline,
    ),
    link(
      Icons.settings_outlined,
      l10n.settings_appSettings,
      l10n.settings_title,
      description: l10n.settings_appSettingsSubtitle,
      page: AppSettingsScreen.new,
    ),
    link(
      Icons.filter_alt_outlined,
      l10n.messageFilter_title,
      l10n.settings_appSettings,
      description: l10n.messageFilter_settingsSubtitle,
      keywords: l10n.settingsSearch_wordsFilter,
      page: MessageFilterSettingsScreen.new,
    ),

    // Settings: actions. Search shows these rows, it doesn't run them.
    action(
      Icons.sync,
      l10n.settings_syncTime,
      description: l10n.settings_syncTimeSubtitle,
      keywords: l10n.settingsSearch_wordsClock,
    ),
    action(
      Icons.refresh,
      l10n.settings_refreshContacts,
      description: l10n.settings_refreshContactsSubtitle,
    ),
    action(
      Icons.restart_alt,
      l10n.settings_rebootDevice,
      description: l10n.settings_rebootDeviceSubtitle,
      keywords: l10n.settingsSearch_wordsReboot,
    ),
    offlineAction(
      Icons.delete_outline,
      l10n.settings_deleteAllPaths,
      description: l10n.settings_deleteAllPathsSubtitle,
      keywords: l10n.settingsSearch_wordsDelete,
    ),
    offlineAction(
      Icons.delete_sweep_outlined,
      l10n.settings_deleteAllTelemetry,
      description: l10n.settings_deleteAllTelemetrySubtitle,
      keywords: l10n.settingsSearch_wordsDelete,
    ),
    action(
      Icons.group_remove_outlined,
      l10n.settings_deleteAllContacts,
      description: l10n.settings_deleteAllContactsSubtitle,
      keywords: l10n.settingsSearch_wordsDelete,
    ),

    link(
      Icons.save_outlined,
      l10n.backupRestore_backup,
      backup,
      description: l10n.backupRestore_backupSubtitle,
      keywords: l10n.settingsSearch_wordsBackup,
      page: BackupCreateScreen.new,
    ),
    link(
      Icons.restore_page_outlined,
      l10n.backupRestore_restoreTitle,
      backup,
      description: l10n.backupRestore_restoreSubtitle,
      keywords: l10n.settingsSearch_wordsBackup,
      page: BackupRestoreScreen.new,
    ),
    link(
      Icons.ios_share_outlined,
      l10n.settings_exportData,
      backup,
      description: l10n.settings_exportSubtitle,
      page: ExportScreen.new,
    ),
    link(
      Icons.bluetooth_outlined,
      l10n.settings_companionDebugLog,
      l10n.settings_debug,
      description: l10n.settings_companionDebugLogSubtitle,
      keywords: l10n.settingsSearch_wordsLogs,
      page: BleDebugLogScreen.new,
    ),
    link(
      Icons.code_outlined,
      l10n.settings_appDebugLog,
      l10n.settings_debug,
      description: l10n.settings_appDebugLogSubtitle,
      keywords: l10n.settingsSearch_wordsLogs,
      page: AppDebugLogScreen.new,
    ),
    link(
      Icons.info_outline,
      l10n.settings_aboutTheApp,
      l10n.settings_about,
      keywords: l10n.settingsSearch_wordsAbout,
      page: AboutScreen.new,
    ),

    // Radio Settings.
    radio(Icons.tune, l10n.settings_presets),
    radio(Icons.graphic_eq, l10n.settings_frequency),
    radio(Icons.graphic_eq, l10n.settings_bandwidth),
    radio(Icons.graphic_eq, l10n.settings_spreadingFactor),
    radio(Icons.graphic_eq, l10n.settings_codingRate),
    radio(
      Icons.settings_input_antenna,
      l10n.settings_txPower,
      keywords: l10n.settingsSearch_wordsTxPower,
    ),
    radio(Icons.tag, l10n.repeater_pathHashMode),
    if (connector.clientRepeat != null)
      rows(
        under(l10n.settings_radioSettings, l10n.settings_clientRepeat),
        radioPage,
        unavailable: offline,
      )(
        Icons.cell_tower,
        l10n.settings_clientRepeatSwitch,
        description: l10n.settings_clientRepeatDescription,
      ),

    // Location.
    location(Icons.location_on_outlined, l10n.settings_latitude),
    location(Icons.location_on_outlined, l10n.settings_longitude),
    location(Icons.map_outlined, l10n.location_pickOnMap),
    location(
      Icons.gps_fixed,
      l10n.settings_locationGPSEnable,
      description: l10n.settings_locationGPSEnableSubtitle,
      keywords: l10n.settingsSearch_wordsLocation,
    ),
    location(Icons.timer_outlined, l10n.settings_locationIntervalSec),

    // Contact Settings.
    contacts(
      Icons.person_outline,
      l10n.contactsSettings_autoAddUsersTitle,
      keywords: l10n.settingsSearch_wordsAutoAdd,
    ),
    contacts(Icons.cell_tower, l10n.contactsSettings_autoAddRepeatersTitle),
    contacts(
      Icons.meeting_room_outlined,
      l10n.contactsSettings_autoAddRoomServersTitle,
    ),
    contacts(Icons.sensors_outlined, l10n.contactsSettings_autoAddSensorsTitle),
    contactLimits(
      Icons.person_remove_outlined,
      l10n.contactsSettings_overwriteOldestTitle,
      description: l10n.contactsSettings_overwriteOldestSubtitle,
    ),
    contactLimits(
      Icons.linear_scale,
      l10n.contactsSettings_hopLimit,
      description: l10n.contactsSettings_hopLimitSubtitle,
    ),
    contactLimits(
      Icons.person_search_outlined,
      l10n.contactsSettings_evictDiscoveredContactsTitle,
    ),

    // Privacy.
    privacy(
      Icons.location_on_outlined,
      l10n.settings_advertLocation,
      description: l10n.settings_advertLocationSubtitle,
      keywords: l10n.settingsSearch_wordsShareLocation,
    ),
    privacy(
      Icons.connect_without_contact,
      l10n.settings_autoZeroHopAdvertOnGpsUpdate,
      description: l10n.settings_autoZeroHopAdvertOnGpsUpdateSubtitle,
      shownBy: l10n.settings_advertLocation,
    ),
    privacy(
      Icons.done_all,
      l10n.settings_multiAck,
      description: l10n.settings_multiAckSubtitle,
    ),
    privacy(Icons.battery_std, l10n.settings_telemetryBaseMode),
    privacy(
      Icons.location_searching,
      l10n.settings_telemetryLocationMode,
      keywords: l10n.settingsSearch_wordsShareLocation,
    ),
    privacy(Icons.thermostat, l10n.settings_telemetryEnvironmentMode),

    // App Settings.
    appearance(
      Icons.brightness_6_outlined,
      l10n.appSettings_theme,
      keywords:
          '${l10n.settingsSearch_wordsTheme}, ${l10n.appSettings_themeSystem}, '
          '${l10n.appSettings_themeLight}, ${l10n.appSettings_themeDark}',
    ),
    appearance(
      Icons.palette_outlined,
      l10n.appSettings_colorTheme,
      keywords: l10n.settingsSearch_wordsColorTheme,
    ),
    appearance(
      Icons.format_size,
      l10n.appSettings_chatTextSize(
        (context.read<ChatTextScaleService>().scale * 100).round(),
      ),
      description: l10n.appSettings_chatTextSizeSubtitle,
      keywords: l10n.settingsSearch_wordsTextSize,
    ),
    appearance(
      Icons.celebration_outlined,
      l10n.appSettings_holidayAnimations,
      description: l10n.appSettings_holidayAnimationsSubtitle,
    ),
    appearance(
      Icons.language_outlined,
      l10n.appSettings_language,
      keywords: l10n.settingsSearch_wordsLanguage,
    ),
    if (NotificationService().isSupported) ...[
      notifications(
        Icons.notifications_outlined,
        l10n.appSettings_enableNotifications,
        description: l10n.appSettings_enableNotificationsSubtitle,
        keywords: l10n.settingsSearch_wordsNotifications,
      ),
      notifications(
        Icons.message_outlined,
        l10n.appSettings_messageNotifications,
        description: l10n.appSettings_messageNotificationsSubtitle,
        shownBy: l10n.appSettings_enableNotifications,
      ),
      notifications(
        Icons.forum_outlined,
        l10n.appSettings_channelMessageNotifications,
        description: l10n.appSettings_channelMessageNotificationsSubtitle,
        shownBy: l10n.appSettings_enableNotifications,
      ),
      notifications(
        Icons.cell_tower,
        l10n.appSettings_advertisementNotifications,
        description: l10n.appSettings_advertisementNotificationsSubtitle,
        shownBy: l10n.appSettings_enableNotifications,
      ),
      if (PlatformInfo.isAndroid)
        notifications(
          Icons.battery_saver_outlined,
          l10n.appSettings_batteryOptimization,
          description: l10n.appSettings_batteryOptimizationSubtitle,
          shownBy: l10n.appSettings_enableNotifications,
        ),
    ],
    if (context.read<AppLockService?>()?.isSupported ?? false) ...[
      appLock(
        Icons.lock_outline,
        l10n.appLock_enable,
        description: !context.read<AppLockService>().isOffered
            ? PlatformInfo.isAndroid
                  ? l10n.appLock_systemAndroid
                  : l10n.appLock_systemIos
            : l10n.appLock_enableSubtitle,
      ),
      if (context.read<AppLockService>().isOffered)
        appLock(
          Icons.timer_outlined,
          l10n.appLock_delay,
          shownBy: l10n.appLock_enable,
        ),
    ],
    messaging(
      Icons.vertical_align_top,
      l10n.appSettings_jumpToOldestUnread,
      description: l10n.appSettings_jumpToOldestUnreadSubtitle,
    ),
    messaging(
      Icons.location_searching,
      l10n.appSettings_enableMessageTracing,
      description: l10n.appSettings_enableMessageTracingSubtitle,
    ),
    messaging(
      Icons.short_text,
      l10n.appSettings_regionOnHopsLine,
      description: l10n.appSettings_regionOnHopsLineSubtitle,
    ),
    messaging(
      Icons.compress,
      l10n.appSettings_showCompressionIndicator,
      description: l10n.appSettings_showCompressionIndicatorSubtitle,
    ),
    messaging(
      Icons.extension_outlined,
      l10n.appSettings_gameNotices,
      description: l10n.appSettings_gameNoticesSubtitle,
    ),
    routing(
      Icons.refresh_outlined,
      l10n.appSettings_clearPathOnMaxRetry,
      description: l10n.appSettings_clearPathOnMaxRetrySubtitle,
    ),
    routing(
      Icons.route,
      l10n.appSettings_directRetries(settings.directRetries),
      description: l10n.appSettings_directRetriesSubtitle,
    ),
    routing(
      Icons.waves,
      l10n.appSettings_floodRetries(settings.floodRetries),
      description: l10n.appSettings_floodRetriesSubtitle,
    ),
    routing(
      Icons.alt_route,
      l10n.appSettings_autoRouteRotation,
      description: l10n.appSettings_autoRouteRotationSubtitle,
    ),
    routing(
      Icons.cell_tower,
      l10n.appSettings_channelMinHops,
      description: l10n.appSettings_channelMinHopsSubtitle,
    ),
    routing(
      Icons.linear_scale,
      l10n.appSettings_channelMinHopsCount(settings.channelMinHops),
      shownBy: l10n.appSettings_channelMinHops,
    ),
    routing(
      Icons.repeat,
      l10n.appSettings_channelMinHopsRetries(settings.channelMinHopsRetries),
      shownBy: l10n.appSettings_channelMinHops,
    ),
    routing(
      Icons.hub_outlined,
      l10n.appSettings_channelMinHopsCountRepeaters,
      description: l10n.appSettings_channelMinHopsCountRepeatersSubtitle(
        settings.channelMinHops,
      ),
      shownBy: l10n.appSettings_channelMinHops,
    ),
    routing(
      Icons.restart_alt,
      l10n.appSettings_resetRoutingToDefault,
      description: l10n.appSettings_resetRoutingToDefaultSubtitle,
    ),
    repeaters(
      Icons.schedule,
      l10n.appSettings_clockSyncAfterLogin,
      description: l10n.appSettings_clockSyncAfterLoginSubtitle,
      keywords: l10n.settingsSearch_wordsClock,
    ),
    repeaters(
      Icons.password,
      l10n.appSettings_loginPasswordAutofocus,
      description: l10n.appSettings_loginPasswordAutofocusSubtitle,
    ),
    repeaters(
      Icons.login,
      l10n.appSettings_loginAttempts(settings.loginAttempts),
      description: l10n.appSettings_loginAttemptsSubtitle,
    ),
    repeaters(
      Icons.settings_remote_outlined,
      l10n.appSettings_autoFetchRepeaterSettings,
      description: l10n.appSettings_autoFetchRepeaterSettingsSubtitle,
    ),
    repeaters(
      Icons.restart_alt,
      l10n.appSettings_resetRepeaterRoomSettings,
      description: l10n.appSettings_resetRepeaterRoomSettingsSubtitle,
    ),
    images(
      Icons.image_search_outlined,
      l10n.appSettings_loadLinkImages,
      description: l10n.appSettings_loadLinkImagesSubtitle,
      keywords: l10n.settingsSearch_wordsImages,
    ),
    images(
      Icons.collections_outlined,
      l10n.appSettings_showLinkImagesByDefault,
      description: l10n.appSettings_showLinkImagesByDefaultSubtitle,
      keywords: l10n.settingsSearch_wordsImages,
    ),
    images(
      Icons.link_outlined,
      l10n.appSettings_ipfsImageLinks,
      description: l10n.appSettings_ipfsImageLinksSubtitle,
    ),
    if (!PlatformInfo.isWeb) ...[
      images(
        Icons.image_outlined,
        l10n.imageMessages_enableTitle,
        description: l10n.imageMessages_enableSubtitle,
        keywords: l10n.settingsSearch_wordsImages,
      ),
      images(
        Icons.auto_awesome_outlined,
        l10n.imageMessages_autoProcessTitle,
        description: l10n.imageMessages_autoProcessSubtitle,
        shownBy: l10n.imageMessages_enableTitle,
      ),
    ],
    battery(
      Icons.battery_full,
      l10n.appSettings_batteryChemistry,
      keywords: l10n.settingsSearch_wordsBattery,
    ),
    if (connector.isConnected)
      battery(
        Icons.battery_charging_full,
        l10n.appSettings_batteryFullReference,
        keywords: l10n.settingsSearch_wordsBattery,
      ),
    map(
      Icons.router_outlined,
      l10n.appSettings_showRepeaters,
      description: l10n.appSettings_showRepeatersSubtitle,
    ),
    map(
      Icons.chat_outlined,
      l10n.appSettings_showChatNodes,
      description: l10n.appSettings_showChatNodesSubtitle,
    ),
    map(
      Icons.people_outline,
      l10n.appSettings_showOtherNodes,
      description: l10n.appSettings_showOtherNodesSubtitle,
    ),
    map(
      Icons.polyline_outlined,
      l10n.appSettings_showOnlineLinks,
      description: l10n.appSettings_showOnlineLinksSubtitle,
    ),
    map(
      Icons.route_outlined,
      l10n.appSettings_useOnlineMapForPaths,
      description: l10n.appSettings_useOnlineMapForPathsSubtitle,
    ),
    map(Icons.timer_outlined, l10n.appSettings_timeFilter),
    map(
      Icons.straighten,
      l10n.appSettings_unitsTitle,
      keywords:
          '${l10n.settingsSearch_wordsUnits}, ${l10n.appSettings_unitsMetric}, '
          '${l10n.appSettings_unitsImperial}',
    ),
    map(
      Icons.download_outlined,
      l10n.appSettings_offlineMapCache,
      keywords: l10n.settingsSearch_wordsOfflineMap,
    ),
    map(
      Icons.layers_outlined,
      l10n.appSettings_rasterTileSource,
      keywords: l10n.settingsSearch_wordsMapType,
    ),
    if (stadia) ...[
      map(Icons.public_outlined, l10n.appSettings_stadiaEndpoint),
      map(Icons.key_outlined, l10n.appSettings_stadiaApiKey),
    ],
    networkMap(
      Icons.public,
      l10n.networkMap_uploadTitle,
      description: l10n.networkMap_uploadExplanation,
    ),
    networkMap(Icons.privacy_tip_outlined, l10n.networkMap_whatWeCollect),
    if (!kIsWeb) ...[
      translation(
        Icons.translate,
        l10n.translation_enableTitle,
        description: l10n.translation_enableSubtitle,
        keywords: l10n.settingsSearch_wordsTranslation,
      ),
      translation(
        Icons.auto_awesome_outlined,
        l10n.translation_autoIncomingTitle,
        description: l10n.translation_autoIncomingSubtitle,
        shownBy: l10n.translation_enableTitle,
      ),
      translation(
        Icons.outgoing_mail,
        l10n.translation_composerTitle,
        description: l10n.translation_composerSubtitle,
        shownBy: l10n.translation_enableTitle,
      ),
      translation(
        Icons.language,
        l10n.translation_targetLanguage,
        shownBy: l10n.translation_enableTitle,
      ),
    ],
    app(l10n.channels_cyr2latSettingsHeading)(
      Icons.text_fields,
      l10n.channels_cyr2latSettingsSubheading,
      description: l10n.channels_cyr2latSettingsHeading,
    ),
    app(l10n.appSettings_debugCard)(
      Icons.bug_report_outlined,
      l10n.appSettings_appDebugLogging,
      description: l10n.appSettings_appDebugLoggingSubtitle,
      keywords: l10n.settingsSearch_wordsLogs,
    ),

    // Message Filter.
    filter(
      Icons.filter_alt_outlined,
      l10n.messageFilter_enabled,
      description: l10n.messageFilter_enabledSubtitle,
      keywords: l10n.settingsSearch_wordsFilter,
    ),
    filter(
      Icons.visibility_off_outlined,
      l10n.messageFilter_displayHide,
      description: l10n.messageFilter_displayHideSubtitle,
    ),
    filter(
      Icons.inbox_outlined,
      l10n.messageFilter_filteredMessages(
        connector.recentFilteredChannelMessages().length,
      ),
      description: l10n.messageFilter_filteredMessagesSubtitle,
    ),
    filter(
      Icons.rule,
      l10n.messageFilter_rulesCount(
        context.read<MessageFilterService>().rules.length,
      ),
      description: l10n.messageFilter_rulesHint,
      keywords: l10n.settingsSearch_wordsFilter,
    ),
    filter(
      Icons.copy_all_outlined,
      l10n.messageFilter_duplicates,
      description: l10n.messageFilter_duplicatesSubtitle,
    ),
    filter(
      Icons.repeat,
      l10n.messageFilter_repeatSendsCount(
        context.read<MessageFilterService>().settings.repeatSends,
      ),
      description: l10n.messageFilter_repeatSendsHint,
      shownBy: l10n.messageFilter_duplicates,
    ),
    filter(
      Icons.abc,
      l10n.messageFilter_repeatedCharacters,
      description: l10n.messageFilter_repeatedCharactersSubtitle,
    ),
    filter(
      Icons.update,
      l10n.messageFilter_futureTimestamps,
      description: l10n.messageFilter_futureTimestampsSubtitle,
    ),
    filter(Icons.school_outlined, l10n.messageFilter_learning),
    filter(
      Icons.delete_sweep_outlined,
      l10n.messageFilter_resetLearning,
      description: l10n.messageFilter_resetLearningSubtitle,
    ),
  ];
}
