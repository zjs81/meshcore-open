import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show WebNotificationPermission;
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../models/app_settings.dart';
import '../services/app_settings_service.dart';
import '../services/background_service.dart';
import '../services/websocket_event_service.dart';
import '../services/image_codec_service.dart';
import '../services/map_tile_cache_service.dart';
import '../services/notification_service.dart';
import '../utils/platform_info.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/chat_text_size_setting.dart';
import '../widgets/image_codec_models_section.dart';
import '../widgets/confirm_clear_dialog.dart';
import '../widgets/cyr2lat_profile_dialog.dart';
import '../widgets/language_picker_sheet.dart';
import '../widgets/mesh_nav_tile.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/network_map_settings_section.dart';
import '../models/send_attempt_plan.dart';
import '../widgets/settings_reveal.dart';
import '../widgets/sync_progress_overlay.dart';
import '../widgets/translation_settings_section.dart';
import '../helpers/snack_bar_builder.dart';
import 'map_cache_screen.dart';
import 'themes_screen.dart';

class AppSettingsScreen extends StatelessWidget {
  /// Scrolls the image-message settings into view once, on first build.
  ///
  /// This is how the received-image placeholder's "no model installed" tap
  /// lands somewhere useful: the image block sits below appearance,
  /// notifications, messaging, battery, map and translation, so pushing the
  /// plain settings screen would drop the user at the top with no hint that
  /// the thing they tapped for is several screens down.
  final bool focusImageMessages;

  const AppSettingsScreen({super.key, this.focusImageMessages = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AdaptiveAppBarTitle(context.l10n.appSettings_title),
        centerTitle: true,
        bottom: const SyncProgressAppBarBottom(),
      ),
      body: MeshSettingsTileTheme(
        child: SafeArea(
          top: false,
          // Each card subscribes to only what it shows, so connector traffic
          // and translation download ticks do not rebuild the whole list.
          child: ListView(
            padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
            children: [
              // APPEARANCE
              SectionHeader(context.l10n.appSettings_appearance),
              MeshCard(
                padding: EdgeInsets.zero,
                child: _settingsCard(_buildAppearanceContent),
              ),

              // NOTIFICATIONS: hidden in a browser that cannot show them.
              if (NotificationService().isSupported) ...[
                SectionHeader(context.l10n.appSettings_notifications),
                const MeshCard(
                  padding: EdgeInsets.zero,
                  child: NotificationsSettingsSection(),
                ),
              ],

              // MESSAGING
              SectionHeader(context.l10n.appSettings_messaging),
              MeshCard(
                padding: EdgeInsets.zero,
                child: _settingsCard(_buildMessagingContent),
              ),

              // ROUTING
              SectionHeader(context.l10n.appSettings_routingSection),
              MeshCard(
                padding: EdgeInsets.zero,
                child: _settingsCard(_buildRoutingContent),
              ),

              // WEBSOCKET SERVER
              const SectionHeader('WebSocket Server'),
              MeshCard(
                padding: EdgeInsets.zero,
                child: _settingsCard(_buildWebSocketContent),
              ),

              // REPEATERS AND ROOMS
              SectionHeader(context.l10n.appSettings_repeatersAndRooms),
              MeshCard(
                padding: EdgeInsets.zero,
                child: _settingsCard(_buildRepeaterRoomContent),
              ),

              // IMAGE MESSAGES
              SectionHeader(context.l10n.appSettings_imageMessagesSection),
              MeshCard(
                padding: EdgeInsets.zero,
                child: _settingsCard(_buildImageMessagesContent),
              ),

              // BATTERY
              SectionHeader(context.l10n.appSettings_battery),
              MeshCard(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                child: _settingsCard(_buildBatteryContent),
              ),

              // MAP
              SectionHeader(context.l10n.appSettings_mapDisplay),
              MeshCard(
                padding: EdgeInsets.zero,
                child: _settingsCard(_buildMapContent),
              ),

              // NETWORK MAP
              SectionHeader(context.l10n.networkMap_settingsSection),
              const MeshCard(
                padding: EdgeInsets.zero,
                child: NetworkMapSettingsSection(),
              ),

              // TRANSLATION (non-web only)
              if (!kIsWeb) ...[
                SectionHeader(context.l10n.translation_title),
                const MeshCard(
                  padding: EdgeInsets.zero,
                  child: TranslationSettingsSection(),
                ),
              ],

              // CYR2LAT
              SectionHeader(context.l10n.channels_cyr2latSettingsHeading),
              MeshCard(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                child: _settingsCard(_buildCyr2LatContent),
              ),

              // DEBUG
              SectionHeader(context.l10n.appSettings_debugCard),
              MeshCard(
                padding: EdgeInsets.zero,
                child: _settingsCard(_buildDebugContent),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// A card that rebuilds only on [AppSettingsService] changes.
  Widget _settingsCard(
    Widget Function(BuildContext context, AppSettingsService settingsService)
    builder,
  ) {
    return Consumer<AppSettingsService>(
      builder: (context, settingsService, _) =>
          builder(context, settingsService),
    );
  }

  Widget _buildAppearanceContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.brightness_6_outlined,
                    size: 24,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    context.l10n.appSettings_theme,
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(
                    value: 'system',
                    label: MeshSegmentLabel(
                      context.l10n.appSettings_themeSystem,
                    ),
                  ),
                  ButtonSegment(
                    value: 'light',
                    label: MeshSegmentLabel(
                      context.l10n.appSettings_themeLight,
                    ),
                  ),
                  ButtonSegment(
                    value: 'dark',
                    label: MeshSegmentLabel(context.l10n.appSettings_themeDark),
                  ),
                ],
                // A custom theme sets its own brightness, so no stock mode
                // is selected while one is active; picking a mode returns
                // to the stock theme.
                emptySelectionAllowed: true,
                selected: settingsService.activeCustomTheme == null
                    ? {settingsService.settings.themeMode}
                    : const <String>{},
                onSelectionChanged: (selection) {
                  if (selection.isEmpty) return;
                  settingsService.setThemeMode(selection.first);
                },
              ),
            ],
          ),
        ),
        const Divider(height: 1, indent: 16),
        MeshNavTile(
          icon: Icons.palette_outlined,
          title: context.l10n.appSettings_colorTheme,
          subtitle:
              settingsService.activeCustomTheme?.name ??
              context.l10n.themes_default,
          trailing: settingsService.activeCustomTheme == null
              ? null
              : ThemeSwatch(
                  background: settingsService.activeCustomTheme!.background,
                  accent: settingsService.activeCustomTheme!.accent,
                  size: 32,
                ),
          onTap: () => Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const ThemesScreen())),
        ),
        const Divider(height: 1, indent: 16),
        const ChatTextSizeSetting(),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.celebration_outlined, size: 24),
          title: Text(context.l10n.appSettings_holidayAnimations),
          subtitle: Text(context.l10n.appSettings_holidayAnimationsSubtitle),
          value: settingsService.settings.holidayAnimationsEnabled,
          onChanged: settingsService.setHolidayAnimationsEnabled,
        ),
        const Divider(height: 1, indent: 16),
        MeshNavTile(
          icon: Icons.language_outlined,
          title: context.l10n.appSettings_language,
          subtitle: appLanguageLabel(
            context,
            settingsService.settings.languageOverride,
          ),
          onTap: () => showLanguagePickerSheet(context, settingsService),
        ),
      ],
    );
  }

  Widget _buildMessagingContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return Column(
      children: [
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.vertical_align_top, size: 24),
          title: Text(context.l10n.appSettings_jumpToOldestUnread),
          subtitle: Text(context.l10n.appSettings_jumpToOldestUnreadSubtitle),
          value: settingsService.settings.jumpToOldestUnread,
          onChanged: settingsService.setJumpToOldestUnread,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.location_searching, size: 24),
          title: Text(context.l10n.appSettings_enableMessageTracing),
          subtitle: Text(context.l10n.appSettings_enableMessageTracingSubtitle),
          value: settingsService.settings.enableMessageTracing,
          onChanged: (value) {
            settingsService.setEnableMessageTracing(value);
          },
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.short_text, size: 24),
          title: Text(context.l10n.appSettings_regionOnHopsLine),
          subtitle: Text(context.l10n.appSettings_regionOnHopsLineSubtitle),
          value: settingsService.settings.regionOnHopsLine,
          onChanged: settingsService.setRegionOnHopsLine,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.compress, size: 24),
          title: Text(context.l10n.appSettings_showCompressionIndicator),
          subtitle: Text(
            context.l10n.appSettings_showCompressionIndicatorSubtitle,
          ),
          value: settingsService.settings.showCompressionIndicator,
          onChanged: settingsService.setShowCompressionIndicator,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.extension_outlined, size: 24),
          title: Text(context.l10n.appSettings_gameNotices),
          subtitle: Text(context.l10n.appSettings_gameNoticesSubtitle),
          value: settingsService.settings.showChannelGameNotices,
          onChanged: settingsService.setShowChannelGameNotices,
        ),
      ],
    );
  }

  Widget _buildRoutingContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final settings = settingsService.settings;
    final l10n = context.l10n;
    return Column(
      children: [
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.refresh_outlined, size: 24),
          title: Text(l10n.appSettings_clearPathOnMaxRetry),
          subtitle: Text(l10n.appSettings_clearPathOnMaxRetrySubtitle),
          value: settings.clearPathOnMaxRetry,
          onChanged: (value) {
            settingsService.setClearPathOnMaxRetry(value);
            showDismissibleSnackBar(
              context,
              content: Text(
                value
                    ? l10n.appSettings_pathsWillBeCleared
                    : l10n.appSettings_pathsWillNotBeCleared,
              ),
              duration: const Duration(seconds: 2),
            );
          },
        ),
        const Divider(height: 1, indent: 16),
        SettingsValueSlider(
          icon: Icons.route,
          title: l10n.appSettings_directRetries(settings.directRetries),
          subtitle: l10n.appSettings_directRetriesSubtitle,
          value: settings.directRetries,
          min: SendAttemptPlan.minDirectRetries,
          max: SendAttemptPlan.maxDirectRetries,
          onChanged: settingsService.setDirectRetries,
        ),
        const Divider(height: 1, indent: 16),
        SettingsValueSlider(
          icon: Icons.waves,
          title: l10n.appSettings_floodRetries(settings.floodRetries),
          subtitle: l10n.appSettings_floodRetriesSubtitle,
          value: settings.floodRetries,
          min: SendAttemptPlan.minFloodRetries,
          max: SendAttemptPlan.maxFloodRetries,
          onChanged: settingsService.setFloodRetries,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.alt_route, size: 24),
          title: Text(l10n.appSettings_autoRouteRotation),
          subtitle: Text(l10n.appSettings_autoRouteRotationSubtitle),
          value: settings.autoRouteRotationEnabled,
          onChanged: (value) {
            settingsService.setAutoRouteRotationEnabled(value);
            showDismissibleSnackBar(
              context,
              content: Text(
                value
                    ? l10n.appSettings_autoRouteRotationEnabled
                    : l10n.appSettings_autoRouteRotationDisabled,
              ),
              duration: const Duration(seconds: 2),
            );
          },
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.cell_tower, size: 24),
          title: Text(l10n.appSettings_channelMinHops),
          subtitle: Text(l10n.appSettings_channelMinHopsSubtitle),
          value: settings.channelMinHopsEnabled,
          onChanged: settingsService.setChannelMinHopsEnabled,
        ),
        SettingsReveal(
          visible: settings.channelMinHopsEnabled,
          children: [
            SettingsValueSlider(
              icon: Icons.linear_scale,
              title: l10n.appSettings_channelMinHopsCount(
                settings.channelMinHops,
              ),
              value: settings.channelMinHops,
              min: 1,
              max: 8,
              onChanged: settingsService.setChannelMinHops,
            ),
            SettingsValueSlider(
              icon: Icons.repeat,
              title: l10n.appSettings_channelMinHopsRetries(
                settings.channelMinHopsRetries,
              ),
              value: settings.channelMinHopsRetries,
              min: 1,
              max: 5,
              onChanged: settingsService.setChannelMinHopsRetries,
            ),
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 4,
              ),
              secondary: const Icon(Icons.hub_outlined, size: 24),
              title: Text(l10n.appSettings_channelMinHopsCountRepeaters),
              subtitle: Text(
                l10n.appSettings_channelMinHopsCountRepeatersSubtitle(
                  settings.channelMinHops,
                ),
              ),
              value: settings.channelMinHopsCountRepeaters,
              onChanged: settingsService.setChannelMinHopsCountRepeaters,
            ),
          ],
        ),
        const Divider(height: 1, indent: 16),
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          leading: const Icon(Icons.restart_alt, size: 24),
          title: Text(l10n.appSettings_resetRoutingToDefault),
          subtitle: Text(l10n.appSettings_resetRoutingToDefaultSubtitle),
          trailing: const Icon(Icons.keyboard_arrow_right, size: 18),
          onTap: () async {
            await settingsService.resetRoutingSettingsToDefault();
            if (context.mounted) {
              showDismissibleSnackBar(
                context,
                content: Text(l10n.appSettings_routingResetToDefault),
                duration: const Duration(seconds: 2),
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildRepeaterRoomContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final settings = settingsService.settings;
    final l10n = context.l10n;
    return Column(
      children: [
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.schedule, size: 24),
          title: Text(l10n.appSettings_clockSyncAfterLogin),
          subtitle: Text(l10n.appSettings_clockSyncAfterLoginSubtitle),
          value: settings.clockSyncAfterLogin,
          onChanged: settingsService.setClockSyncAfterLogin,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.password, size: 24),
          title: Text(l10n.appSettings_loginPasswordAutofocus),
          subtitle: Text(l10n.appSettings_loginPasswordAutofocusSubtitle),
          value: settings.loginPasswordAutofocus,
          onChanged: settingsService.setLoginPasswordAutofocus,
        ),
        const Divider(height: 1, indent: 16),
        SettingsValueSlider(
          icon: Icons.login,
          title: l10n.appSettings_loginAttempts(settings.loginAttempts),
          subtitle: l10n.appSettings_loginAttemptsSubtitle,
          value: settings.loginAttempts,
          min: SendAttemptPlan.minLoginAttempts,
          max: SendAttemptPlan.maxLoginAttempts,
          onChanged: settingsService.setLoginAttempts,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.settings_remote_outlined, size: 24),
          title: Text(l10n.appSettings_autoFetchRepeaterSettings),
          subtitle: Text(l10n.appSettings_autoFetchRepeaterSettingsSubtitle),
          value: settings.autoFetchRepeaterSettings,
          onChanged: settingsService.setAutoFetchRepeaterSettings,
        ),
        const Divider(height: 1, indent: 16),
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          leading: const Icon(Icons.restart_alt, size: 24),
          title: Text(l10n.appSettings_resetRepeaterRoomSettings),
          subtitle: Text(l10n.appSettings_resetRepeaterRoomSettingsSubtitle),
          trailing: const Icon(Icons.keyboard_arrow_right, size: 18),
          onTap: () async {
            await settingsService.resetRepeaterRoomSettingsToDefault();
            if (context.mounted) {
              showDismissibleSnackBar(
                context,
                content: Text(l10n.appSettings_repeaterRoomSettingsReset),
                duration: const Duration(seconds: 2),
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildImageMessagesContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return Column(
      children: [
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.image_search_outlined, size: 24),
          title: Text(context.l10n.appSettings_loadLinkImages),
          subtitle: Text(context.l10n.appSettings_loadLinkImagesSubtitle),
          value: settingsService.settings.loadLinkImages,
          onChanged: settingsService.setLoadLinkImages,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.collections_outlined, size: 24),
          title: Text(context.l10n.appSettings_showLinkImagesByDefault),
          subtitle: Text(
            context.l10n.appSettings_showLinkImagesByDefaultSubtitle,
          ),
          value: settingsService.settings.showLinkImagesByDefault,
          onChanged: settingsService.settings.loadLinkImages
              ? settingsService.setShowLinkImagesByDefault
              : null,
        ),
        const Divider(height: 1, indent: 16),
        MeshNavTile(
          icon: Icons.link_outlined,
          title: context.l10n.appSettings_ipfsImageLinks,
          subtitle: context.l10n.appSettings_ipfsImageLinksSubtitle,
          onTap: () => _showIpfsImageLinksDialog(context, settingsService),
        ),
        // Web: the image model is too big for a browser (image-messages.md).
        if (!PlatformInfo.isWeb) ...[
          const Divider(height: 1, indent: 16),
          _ScrollIntoViewOnce(
            enabled: focusImageMessages,
            child: SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 4,
              ),
              secondary: const Icon(Icons.image_outlined, size: 24),
              title: Text(context.l10n.imageMessages_enableTitle),
              subtitle: Text(context.l10n.imageMessages_enableSubtitle),
              value: settingsService.settings.imageMessagesEnabled,
              onChanged: (value) async {
                // ImageCodecService.availability requires BOTH the app-level
                // toggle and its own `enabled` preference; one switch drives
                // both so the user is never left with a silently half-on
                // feature.
                final codec = _imageCodecService(context);
                await settingsService.setImageMessagesEnabled(value);
                await codec?.setEnabled(value);
              },
            ),
          ),
          SettingsReveal(
            visible: settingsService.settings.imageMessagesEnabled,
            children: [
              SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                secondary: const Icon(Icons.auto_awesome_outlined, size: 24),
                title: Text(context.l10n.imageMessages_autoProcessTitle),
                subtitle: Text(context.l10n.imageMessages_autoProcessSubtitle),
                value: settingsService.settings.imageProcessAutomatically,
                onChanged: (value) =>
                    settingsService.setImageProcessAutomatically(value),
              ),
              if (_imageCodecService(context) != null) ...[
                const Divider(height: 1, indent: 16),
                const ImageCodecModelsSection(),
              ],
            ],
          ),
        ],
      ],
    );
  }

  /// The image codec, or null when it is not registered (screen tests).
  ImageCodecService? _imageCodecService(BuildContext context) {
    try {
      return Provider.of<ImageCodecService>(context, listen: false);
    } on ProviderNotFoundException {
      return null;
    }
  }

  void _showIpfsImageLinksDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    showDialog(
      context: context,
      builder: (_) => _IpfsImageLinksDialog(settingsService: settingsService),
    );
  }

  Widget _buildBatteryContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    // Only the three connector fields this card shows trigger a rebuild.
    final (deviceId, connected, deviceName, batteryMv) = context
        .select<MeshCoreConnector, (String?, bool, String, int?)>(
          (c) => (
            c.batteryDeviceKey,
            c.isConnected,
            c.deviceDisplayName,
            c.batteryMillivolts,
          ),
        );
    final isConnected = connected && deviceId != null;
    final selection = isConnected
        ? settingsService.batteryChemistryForDevice(deviceId)
        : 'nmc';
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 4),
          child: Row(
            children: [
              Icon(
                Icons.battery_full,
                size: 24,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.appSettings_batteryChemistry,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isConnected
                          ? context.l10n.appSettings_batteryChemistryPerDevice(
                              deviceName,
                            )
                          : context
                                .l10n
                                .appSettings_batteryChemistryConnectFirst,
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: selection,
          isExpanded: true,
          decoration: const InputDecoration(
            border: UnderlineInputBorder(),
            isDense: true,
          ),
          onChanged: isConnected
              ? (value) {
                  if (value != null) {
                    settingsService.setBatteryChemistryForDevice(
                      deviceId,
                      value,
                    );
                  }
                }
              : null,
          items: [
            DropdownMenuItem(
              value: 'nmc',
              child: Text(context.l10n.appSettings_batteryNmc),
            ),
            DropdownMenuItem(
              value: 'lifepo4',
              child: Text(context.l10n.appSettings_batteryLifepo4),
            ),
            DropdownMenuItem(
              value: 'lipo',
              child: Text(context.l10n.appSettings_batteryLipo),
            ),
            DropdownMenuItem(
              value: 'lipo_hv',
              child: Text(context.l10n.appSettings_batteryLipoHv),
            ),
            DropdownMenuItem(
              value: 'lipo_curve',
              child: Text(context.l10n.appSettings_batteryLipoCurve),
            ),
          ],
        ),
        if (isConnected)
          _buildBatteryFullReference(
            context,
            settingsService,
            deviceId,
            batteryMv,
          ),
      ],
    );
  }

  Widget _buildBatteryFullReference(
    BuildContext context,
    AppSettingsService settingsService,
    String deviceId,
    int? batteryMv,
  ) {
    final fullMv = settingsService.batteryFullMvForDevice(deviceId);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.appSettings_batteryFullReference,
            style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          Text(
            fullMv == null
                ? context.l10n.appSettings_batteryFullReferenceUnset
                : context.l10n.appSettings_batteryFullReferenceValue(fullMv),
            style: textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              TextButton(
                onPressed: batteryMv == null
                    ? null
                    : () => settingsService.setBatteryFullMvForDevice(
                        deviceId,
                        batteryMv,
                      ),
                child: Text(context.l10n.appSettings_batteryFullReferenceSet),
              ),
              if (fullMv != null)
                TextButton(
                  onPressed: () async {
                    final confirmed = await showConfirmClearDialog(
                      context,
                      title: context
                          .l10n
                          .appSettings_batteryFullReferenceClearTitle,
                      message: context
                          .l10n
                          .appSettings_batteryFullReferenceClearConfirm,
                    );
                    if (confirmed) {
                      await settingsService.setBatteryFullMvForDevice(
                        deviceId,
                        null,
                      );
                    }
                  },
                  child: Text(context.l10n.common_clear),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMapContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final settings = settingsService.settings;
    const tilePadding = EdgeInsets.symmetric(horizontal: 16, vertical: 4);
    return Column(
      children: [
        SwitchListTile(
          contentPadding: tilePadding,
          secondary: const Icon(Icons.router_outlined, size: 24),
          title: Text(context.l10n.appSettings_showRepeaters),
          subtitle: Text(context.l10n.appSettings_showRepeatersSubtitle),
          value: settings.mapShowRepeaters,
          onChanged: (value) => settingsService.setMapShowRepeaters(value),
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: tilePadding,
          secondary: const Icon(Icons.chat_outlined, size: 24),
          title: Text(context.l10n.appSettings_showChatNodes),
          subtitle: Text(context.l10n.appSettings_showChatNodesSubtitle),
          value: settings.mapShowChatNodes,
          onChanged: (value) => settingsService.setMapShowChatNodes(value),
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: tilePadding,
          secondary: const Icon(Icons.people_outline, size: 24),
          title: Text(context.l10n.appSettings_showOtherNodes),
          subtitle: Text(context.l10n.appSettings_showOtherNodesSubtitle),
          value: settings.mapShowOtherNodes,
          onChanged: (value) => settingsService.setMapShowOtherNodes(value),
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: tilePadding,
          secondary: const Icon(Icons.polyline_outlined, size: 24),
          title: Text(context.l10n.appSettings_showOnlineLinks),
          subtitle: Text(context.l10n.appSettings_showOnlineLinksSubtitle),
          value: settings.mapShowOnlineLinks,
          onChanged: (value) => settingsService.setMapShowOnlineLinks(value),
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: tilePadding,
          secondary: const Icon(Icons.route_outlined, size: 24),
          title: Text(context.l10n.appSettings_useOnlineMapForPaths),
          subtitle: Text(context.l10n.appSettings_useOnlineMapForPathsSubtitle),
          value: settings.mapUseOnlineMapForPaths,
          onChanged: (value) =>
              settingsService.setMapUseOnlineMapForPaths(value),
        ),
        const Divider(height: 1, indent: 16),
        MeshNavTile(
          icon: Icons.timer_outlined,
          title: context.l10n.appSettings_timeFilter,
          subtitle: settings.mapTimeFilterHours == 0
              ? context.l10n.appSettings_timeFilterShowAll
              : context.l10n.appSettings_timeFilterShowLast(
                  settings.mapTimeFilterHours.toInt(),
                ),
          onTap: () => _showTimeFilterSheet(context, settingsService),
        ),
        const Divider(height: 1, indent: 16),
        MeshNavTile(
          icon: Icons.straighten,
          title: context.l10n.appSettings_unitsTitle,
          subtitle: settings.unitSystem == UnitSystem.imperial
              ? context.l10n.appSettings_unitsImperial
              : context.l10n.appSettings_unitsMetric,
          onTap: () => _showUnitsSheet(context, settingsService),
        ),
        const Divider(height: 1, indent: 16),
        MeshNavTile(
          icon: Icons.download_outlined,
          title: context.l10n.appSettings_offlineMapCache,
          subtitle: settings.mapCacheBounds == null
              ? context.l10n.appSettings_noAreaSelected
              : context.l10n.appSettings_areaSelectedZoom(
                  settings.mapCacheMinZoom,
                  settings.mapCacheMaxZoom,
                ),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MapCacheScreen()),
          ),
        ),
        const Divider(height: 1, indent: 16),
        MeshNavTile(
          icon: Icons.layers_outlined,
          title: context.l10n.appSettings_rasterTileSource,
          subtitle: _mapRasterSourceSummary(context, settings),
          subtitleMaxLines: 2,
          onTap: () => _showMapRasterSourceDialog(context, settingsService),
        ),
        if (_isStadiaSource(settings)) ...[
          const Divider(height: 1, indent: 16),
          MeshNavTile(
            icon: Icons.public_outlined,
            title: context.l10n.appSettings_stadiaEndpoint,
            subtitle: _mapRasterEndpointSummary(context, settings),
            onTap: () => _showMapRasterEndpointDialog(context, settingsService),
          ),
          const Divider(height: 1, indent: 16),
          MeshNavTile(
            icon: Icons.key_outlined,
            title: context.l10n.appSettings_stadiaApiKey,
            subtitle: _mapApiKeySummary(context, settings),
            onTap: () => _showMapApiKeyDialog(context, settingsService),
          ),
        ],
      ],
    );
  }

  String _mapRasterSourceSummary(BuildContext context, AppSettings settings) {
    final source = MapRasterSourceCatalog.fromSettings(settings);
    return context.l10n.appSettings_sourceSummary(
      source.label,
      source.description,
    );
  }

  bool _isStadiaSource(AppSettings settings) {
    return MapRasterSourceCatalog.fromSettings(settings).isStadia;
  }

  String _mapRasterEndpointSummary(BuildContext context, AppSettings settings) {
    final endpoint = MapRasterEndpointCatalog.fromSettings(settings);
    return context.l10n.appSettings_sourceSummary(
      endpoint.label,
      endpoint.description,
    );
  }

  String _mapApiKeySummary(BuildContext context, AppSettings settings) {
    return context.l10n.appSettings_stadiaApiKeyConfigured(
      _maskApiKey(settings.effectiveMapTileApiKey),
    );
  }

  String _maskApiKey(String value) {
    if (value.length <= 8) return '********';
    return '${value.substring(0, 4)}...${value.substring(value.length - 4)}';
  }

  void _showMapRasterSourceDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    String selectedId = settingsService.settings.mapRasterSourceId;
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: Text(context.l10n.appSettings_rasterTileSource),
          content: SizedBox(
            width: 360,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(dialogContext).size.height * 0.6,
              ),
              child: SingleChildScrollView(
                child: RadioGroup<String>(
                  groupValue: selectedId,
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      selectedId = value;
                    });
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final preset in MapRasterSourcePreset.values)
                        Builder(
                          builder: (context) {
                            final option = MapRasterSourceCatalog.fromPreset(
                              preset,
                            );
                            return RadioListTile<String>(
                              value: preset.id,
                              title: Text(option.label),
                              subtitle: Text(option.description),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.common_cancel),
            ),
            TextButton(
              onPressed: () async {
                await settingsService.setMapRasterSourceId(selectedId);
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
              },
              child: Text(context.l10n.common_save),
            ),
          ],
        ),
      ),
    );
  }

  void _showMapRasterEndpointDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    String selectedId = settingsService.settings.mapTileEndpointId;
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: Text(context.l10n.appSettings_stadiaEndpoint),
          content: SizedBox(
            width: 360,
            child: RadioGroup<String>(
              groupValue: selectedId,
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  selectedId = value;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final option in MapRasterEndpointCatalog.presets)
                    RadioListTile<String>(
                      value: option.id,
                      title: Text(option.label),
                      subtitle: Text(option.description),
                    ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.common_cancel),
            ),
            TextButton(
              onPressed: () async {
                await settingsService.setMapTileEndpointId(selectedId);
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
              },
              child: Text(context.l10n.common_save),
            ),
          ],
        ),
      ),
    );
  }

  void _showMapApiKeyDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final currentApiKey = settingsService.settings.mapTileApiKey?.trim() ?? '';
    showDialog<void>(
      context: context,
      builder: (_) => _MapApiKeyDialog(
        settingsService: settingsService,
        currentApiKey: currentApiKey,
        maskedApiKey: _maskApiKey(
          currentApiKey.isEmpty ? AppSettings.stadiaDemo : currentApiKey,
        ),
      ),
    );
  }

  Widget _buildCyr2LatContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final selectedProfile = settingsService.getSelectedCyr2LatProfile();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: settingsService.settings.selectedCyr2latProfileId,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: context.l10n.channels_cyr2latSettingsSubheading,
            border: const OutlineInputBorder(),
          ),
          items: settingsService.settings.cyr2latProfiles.map((profile) {
            return DropdownMenuItem(
              value: profile.id,
              child: Text(
                profile.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              settingsService.setSelectedCyr2LatProfile(value);
            }
          },
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) =>
                      Cyr2LatProfileDialog(settingsService: settingsService),
                ),
                icon: const Icon(Icons.add),
                label: Text(context.l10n.common_add),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => Cyr2LatProfileDialog(
                    settingsService: settingsService,
                    profile: selectedProfile,
                  ),
                ),
                icon: const Icon(Icons.edit),
                label: Text(context.l10n.common_edit),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: settingsService.settings.cyr2latProfiles.length > 1
                    ? () => _showDeleteCyr2LatProfileDialog(
                        context,
                        settingsService,
                        selectedProfile,
                      )
                    : null,
                icon: const Icon(Icons.delete),
                label: Text(context.l10n.common_delete),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWebSocketContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          title: const Text('Enable WebSocket server'),
          subtitle: const Text(
            'Exposes the live mesh firehose to a local interface app '
            '(loopback only, not exposed to the LAN).',
          ),
          value: settingsService.settings.wsEnabled,
          onChanged: (value) async {
            final ws = Provider.of<WebSocketEventService>(context,
                listen: false);
            var apiKey = settingsService.settings.wsApiKey;
            if (apiKey.isEmpty) {
              apiKey = base64Url
                  .encode(List<int>.generate(
                      24, (_) => Random.secure().nextInt(256)))
                  .replaceAll('=', '');
              await settingsService.setWsApiKey(apiKey);
            }
            await settingsService.setWsEnabled(value);
            if (value) {
              await ws.start(port: settingsService.settings.wsPort, apiKey: apiKey);
            } else {
              await ws.stop();
            }
          },
        ),
        const Divider(height: 1, indent: 16),
        Consumer<WebSocketEventService>(
          builder: (context, ws, child) {
            final statusColor = {
              WsServerStatus.stopped: Colors.grey,
              WsServerStatus.starting: Colors.orange,
              WsServerStatus.running: Colors.green,
              WsServerStatus.error: Colors.red,
            }[ws.status]!;
            final statusLabel = {
              WsServerStatus.stopped: 'Stopped',
              WsServerStatus.starting: 'Starting…',
              WsServerStatus.running: 'Running',
              WsServerStatus.error: 'Error',
            }[ws.status]!;
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: statusColor,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Status: $statusLabel',
                        style: textTheme.bodySmall,
                      ),
                      if (ws.port != null) ...[
                        const SizedBox(width: 8),
                        Text(
                          ':${ws.port}',
                          style: textTheme.bodySmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ],
                  ),
                  if (ws.status == WsServerStatus.running && ws.port != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        'ws://127.0.0.1:${ws.port}?key=…',
                        style: textTheme.bodySmall
                            ?.copyWith(fontFamily: 'monospace'),
                      ),
                    ),
                  if (ws.status == WsServerStatus.error &&
                      ws.errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        ws.errorMessage!,
                        style: textTheme.bodySmall
                            ?.copyWith(color: scheme.error),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
        const Divider(height: 1, indent: 16),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
          child: Row(
            children: [
              Text(
                'API key',
                style: textTheme.titleSmall
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const Spacer(),
              IconButton(
                tooltip: 'Generate new key',
                icon: const Icon(Icons.refresh, size: 20),
                onPressed: () async {
                  final ws = Provider.of<WebSocketEventService>(context,
                      listen: false);
                  final key = base64Url
                      .encode(List<int>.generate(
                          24, (_) => Random.secure().nextInt(256)))
                      .replaceAll('=', '');
                  await settingsService.setWsApiKey(key);
                  // Restart the server so it enforces the new key.
                  if (ws.isRunning) {
                    await ws.stop();
                    await ws.start(port: settingsService.settings.wsPort, apiKey: key);
                  }
                },
              ),
              IconButton(
                tooltip: 'Copy key',
                icon: const Icon(Icons.copy, size: 20),
                onPressed: () {
                  Clipboard.setData(
                      ClipboardData(text: settingsService.settings.wsApiKey));
                  showDismissibleSnackBar(
                    context,
                    content: const Text('API key copied'),
                  );
                },
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Text(
            settingsService.settings.wsApiKey.isEmpty
                ? '(key will be generated on next start)'
                : settingsService.settings.wsApiKey,
            style: textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
          ),
        ),
        const Divider(height: 1, indent: 16),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Text(
            'Port',
            style: textTheme.titleSmall
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: TextFormField(
            initialValue: settingsService.settings.wsPort.toString(),
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: '8081'),
            onFieldSubmitted: (value) async {
              final parsed = int.tryParse(value.trim());
              if (parsed != null && parsed > 0 && parsed <= 65535) {
                await settingsService.setWsPort(parsed);
              } else if (context.mounted) {
                showDismissibleSnackBar(
                  context,
                  content: const Text('Enter a port between 1 and 65535.'),
                  duration: const Duration(seconds: 2),
                );
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDebugContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      secondary: const Icon(Icons.bug_report_outlined, size: 24),
      title: Text(context.l10n.appSettings_appDebugLogging),
      subtitle: Text(context.l10n.appSettings_appDebugLoggingSubtitle),
      value: settingsService.settings.appDebugLogEnabled,
      onChanged: (value) async {
        await settingsService.setAppDebugLogEnabled(value);
        if (!context.mounted) return;
        showDismissibleSnackBar(
          context,
          content: Text(
            value
                ? context.l10n.appSettings_appDebugLoggingEnabled
                : context.l10n.appSettings_appDebugLoggingDisabled,
          ),
          duration: const Duration(seconds: 2),
        );
      },
    );
  }

  void _showTimeFilterSheet(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    showMeshSheet(
      context,
      builder: (ctx) => SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(title: context.l10n.appSettings_mapTimeFilter),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(context.l10n.appSettings_showNodesDiscoveredWithin),
            ),
            MeshSheetOption(
              label: context.l10n.appSettings_allTime,
              selected: settingsService.settings.mapTimeFilterHours == 0,
              onTap: () {
                settingsService.setMapTimeFilterHours(0);
                Navigator.pop(ctx);
              },
            ),
            MeshSheetOption(
              label: context.l10n.appSettings_lastHour,
              selected: settingsService.settings.mapTimeFilterHours == 1,
              onTap: () {
                settingsService.setMapTimeFilterHours(1);
                Navigator.pop(ctx);
              },
            ),
            MeshSheetOption(
              label: context.l10n.appSettings_last6Hours,
              selected: settingsService.settings.mapTimeFilterHours == 6,
              onTap: () {
                settingsService.setMapTimeFilterHours(6);
                Navigator.pop(ctx);
              },
            ),
            MeshSheetOption(
              label: context.l10n.appSettings_last24Hours,
              selected: settingsService.settings.mapTimeFilterHours == 24,
              onTap: () {
                settingsService.setMapTimeFilterHours(24);
                Navigator.pop(ctx);
              },
            ),
            MeshSheetOption(
              label: context.l10n.appSettings_lastWeek,
              selected: settingsService.settings.mapTimeFilterHours == 168,
              onTap: () {
                settingsService.setMapTimeFilterHours(168);
                Navigator.pop(ctx);
              },
            ),
            SizedBox(height: MediaQuery.paddingOf(ctx).bottom + 8),
          ],
        ),
      ),
    );
  }

  void _showUnitsSheet(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    showMeshSheet(
      context,
      builder: (ctx) => SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(title: context.l10n.appSettings_unitsTitle),
            MeshSheetOption(
              label: context.l10n.appSettings_unitsMetric,
              selected:
                  settingsService.settings.unitSystem == UnitSystem.metric,
              onTap: () {
                settingsService.setUnitSystem(UnitSystem.metric);
                Navigator.pop(ctx);
              },
            ),
            MeshSheetOption(
              label: context.l10n.appSettings_unitsImperial,
              selected:
                  settingsService.settings.unitSystem == UnitSystem.imperial,
              onTap: () {
                settingsService.setUnitSystem(UnitSystem.imperial);
                Navigator.pop(ctx);
              },
            ),
            SizedBox(height: MediaQuery.paddingOf(ctx).bottom + 8),
          ],
        ),
      ),
    );
  }

  void _showDeleteCyr2LatProfileDialog(
    BuildContext context,
    AppSettingsService settingsService,
    Cyr2LatProfile profile,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.settings_cyr2latProfileDelete),
        content: Text(
          context.l10n.settings_cyr2latProfileDeleteDscr(profile.name),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              await settingsService.removeCyr2LatProfile(profile.id);
              if (!context.mounted) return;
              Navigator.pop(context);
              showDismissibleSnackBar(
                context,
                content: Text(context.l10n.settings_cyr2latProfileDeleted),
              );
            },
            child: Text(context.l10n.common_delete),
          ),
        ],
      ),
    );
  }
}

class _IpfsImageLinksDialog extends StatefulWidget {
  const _IpfsImageLinksDialog({required this.settingsService});

  final AppSettingsService settingsService;

  @override
  State<_IpfsImageLinksDialog> createState() => _IpfsImageLinksDialogState();
}

class _IpfsImageLinksDialogState extends State<_IpfsImageLinksDialog> {
  late final TextEditingController _publicController;
  late final TextEditingController _uploadGatewayController;
  late final TextEditingController _endpointController;
  late final TextEditingController _apiKeyController;
  final FocusNode _apiKeyFocus = FocusNode();
  late final String _currentApiKey;
  late final String _maskedApiKey;
  late String _selectedGateway;
  late String _selectedUploadProvider;
  bool _apiKeyChanged = false;
  bool _apiKeyObscured = true;

  @override
  void initState() {
    super.initState();
    final settings = widget.settingsService.settings;
    _publicController = TextEditingController(
      text: normalizeIpfsGateway(settings.publicIpfsGateway),
    );
    _uploadGatewayController = TextEditingController(
      text: normalizeIpfsGateway(settings.uploadIpfsGateway),
    );
    _endpointController = TextEditingController(
      text: settings.uploadIpfsEndpoint,
    );
    _currentApiKey = settings.uploadIpfsApiKey.trim();
    _maskedApiKey = _currentApiKey.isEmpty ? '' : _maskApiKey(_currentApiKey);
    _apiKeyController = TextEditingController(text: _maskedApiKey);
    _apiKeyFocus.addListener(_onApiKeyFocusChanged);
    _selectedGateway = _gatewayPreset(_publicController.text);
    _selectedUploadProvider = _uploadProvider(
      _uploadGatewayController.text,
      _endpointController.text,
      _currentApiKey,
    );
  }

  @override
  void dispose() {
    _publicController.dispose();
    _uploadGatewayController.dispose();
    _endpointController.dispose();
    _apiKeyController.dispose();
    _apiKeyFocus.dispose();
    super.dispose();
  }

  /// Swaps the masked key out while the field has focus (by tap, Tab or
  /// keyboard) so typing never appends to the mask, and puts it back if the
  /// user leaves without editing.
  void _onApiKeyFocusChanged() {
    if (_apiKeyChanged) return;
    _apiKeyController.text = _apiKeyFocus.hasFocus ? '' : _maskedApiKey;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.appSettings_ipfsImageLinks),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.appSettings_ipfsImageLinksDescription),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _selectedGateway,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.appSettings_publicIpfsGateway,
              ),
              items: [
                DropdownMenuItem(
                  value: 'deactivated',
                  child: Text(l10n.appSettings_ipfsGatewayDeactivated),
                ),
                DropdownMenuItem(value: 'pinata', child: const Text('Pinata')),
                DropdownMenuItem(
                  value: 'filebase',
                  child: const Text('Filebase'),
                ),
                DropdownMenuItem(
                  value: 'custom',
                  child: Text(l10n.appSettings_ipfsGatewayCustom),
                ),
              ],
              onChanged: _selectGateway,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _publicController,
              decoration: InputDecoration(
                labelText: l10n.appSettings_publicIpfsGateway,
              ),
              keyboardType: TextInputType.url,
              autocorrect: false,
              onChanged: (_) {
                if (_selectedGateway != 'custom') {
                  setState(() => _selectedGateway = 'custom');
                }
              },
            ),
            const Divider(height: 20),
            DropdownButtonFormField<String>(
              initialValue: _selectedUploadProvider,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.appSettings_uploadIpfsProvider,
              ),
              items: [
                DropdownMenuItem(value: 'pinata', child: const Text('Pinata')),
                DropdownMenuItem(
                  value: 'filebase',
                  child: const Text('Filebase'),
                ),
                DropdownMenuItem(
                  value: 'custom',
                  child: Text(l10n.appSettings_ipfsGatewayCustom),
                ),
                DropdownMenuItem(
                  value: 'deactivated',
                  child: Text(l10n.appSettings_ipfsGatewayDeactivated),
                ),
              ],
              onChanged: _selectUploadProvider,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _uploadGatewayController,
              decoration: InputDecoration(
                labelText: l10n.appSettings_uploadIpfsGateway,
                helperText: l10n.appSettings_uploadIpfsGatewaySubtitle,
                helperMaxLines: 3,
              ),
              keyboardType: TextInputType.url,
              autocorrect: false,
              onChanged: (_) => _markCustomUploadProvider(),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _endpointController,
              decoration: InputDecoration(
                labelText: l10n.appSettings_uploadIpfsEndpoint,
                helperText: l10n.appSettings_uploadIpfsEndpointSubtitle,
                helperMaxLines: 3,
              ),
              keyboardType: TextInputType.url,
              autocorrect: false,
              onChanged: (_) => _markCustomUploadProvider(),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _apiKeyController,
              focusNode: _apiKeyFocus,
              decoration: InputDecoration(
                labelText: l10n.appSettings_uploadIpfsApiKey,
                suffixIcon: IconButton(
                  tooltip: _apiKeyObscured
                      ? l10n.appSettings_showApiKey
                      : l10n.appSettings_hideApiKey,
                  icon: Icon(
                    _apiKeyObscured
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () =>
                      setState(() => _apiKeyObscured = !_apiKeyObscured),
                ),
              ),
              autocorrect: false,
              enableSuggestions: false,
              obscureText: _apiKeyObscured,
              onChanged: (_) {
                _apiKeyChanged = true;
                _markCustomUploadProvider();
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.common_cancel),
        ),
        TextButton(onPressed: _save, child: Text(l10n.common_save)),
      ],
    );
  }

  void _selectGateway(String? value) {
    if (value == null) return;
    setState(() {
      _selectedGateway = value;
      final preset = _gatewayValue(value);
      if (preset != null) _publicController.text = preset;
    });
  }

  void _selectUploadProvider(String? value) {
    if (value == null) return;
    setState(() {
      _selectedUploadProvider = value;
      final preset = _uploadPreset(value);
      if (preset != null) {
        _uploadGatewayController.text = preset.gateway;
        _endpointController.text = preset.endpoint;
        if (value == 'deactivated') _apiKeyController.clear();
      }
    });
  }

  void _markCustomUploadProvider() {
    if (_selectedUploadProvider != 'custom') {
      setState(() => _selectedUploadProvider = 'custom');
    }
  }

  Future<void> _save() async {
    final deactivated = _selectedUploadProvider == 'deactivated';
    final apiKey = _apiKeyController.text.trim();
    await widget.settingsService.setIpfsImageSettings(
      publicGateway: _publicController.text,
      uploadGateway: deactivated ? '' : _uploadGatewayController.text,
      uploadEndpoint: deactivated ? '' : _endpointController.text,
      uploadApiKey: deactivated
          ? ''
          : _apiKeyChanged && apiKey != _maskedApiKey
          ? apiKey
          : _currentApiKey,
    );
    if (mounted) Navigator.pop(context);
  }

  String _gatewayPreset(String value) {
    if (value.isEmpty) return 'deactivated';
    if (value == 'https://gateway.pinata.cloud/ipfs/' ||
        value == 'https://gateway.pinata.cloud/ipfs') {
      return 'pinata';
    }
    if (value == 'https://ipfs.filebase.io/ipfs/' ||
        value == 'https://ipfs.filebase.io/ipfs') {
      return 'filebase';
    }
    return 'custom';
  }

  String? _gatewayValue(String preset) {
    switch (preset) {
      case 'deactivated':
        return '';
      case 'pinata':
        return 'https://gateway.pinata.cloud/ipfs/';
      case 'filebase':
        return 'https://ipfs.filebase.io/ipfs/';
      case 'custom':
        return 'http://127.0.0.1:8080/ipfs/';
      default:
        return null;
    }
  }

  String _uploadProvider(String gateway, String endpoint, String apiKey) {
    if (gateway.isEmpty && endpoint.isEmpty && apiKey.isEmpty) {
      return 'deactivated';
    }
    if (gateway == 'https://gateway.pinata.cloud/ipfs/' &&
        endpoint == 'https://api.pinata.cloud/pinning/pinFileToIPFS') {
      return 'pinata';
    }
    if (gateway == 'https://ipfs.filebase.io/ipfs/' &&
        endpoint == 'https://rpc.filebase.io/api/v0/add') {
      return 'filebase';
    }
    return 'custom';
  }

  ({String gateway, String endpoint})? _uploadPreset(String preset) {
    switch (preset) {
      case 'pinata':
        return (
          gateway: 'https://gateway.pinata.cloud/ipfs/',
          endpoint: 'https://api.pinata.cloud/pinning/pinFileToIPFS',
        );
      case 'filebase':
        return (
          gateway: 'https://ipfs.filebase.io/ipfs/',
          endpoint: 'https://rpc.filebase.io/api/v0/add',
        );
      case 'custom':
        return (
          gateway: 'http://127.0.0.1:8080/ipfs/',
          endpoint: 'http://127.0.0.1:5001/api/v0/add',
        );
      case 'deactivated':
        return (gateway: '', endpoint: '');
      default:
        return null;
    }
  }

  String _maskApiKey(String value) {
    if (value.length <= 8) return '********';
    return '${value.substring(0, 4)}...${value.substring(value.length - 4)}';
  }
}

/// Stadia API key editor. Owns (and disposes) its controller; the key is
/// obscured by default with a visibility toggle. The field starts with the
/// masked current key, and saving it unchanged keeps the current key.
class _MapApiKeyDialog extends StatefulWidget {
  final AppSettingsService settingsService;
  final String currentApiKey;
  final String maskedApiKey;

  const _MapApiKeyDialog({
    required this.settingsService,
    required this.currentApiKey,
    required this.maskedApiKey,
  });

  @override
  State<_MapApiKeyDialog> createState() => _MapApiKeyDialogState();
}

class _MapApiKeyDialogState extends State<_MapApiKeyDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.maskedApiKey,
  );
  bool _obscured = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final apiKey = _controller.text.trim();
    await widget.settingsService.setMapTileApiKey(
      apiKey == widget.maskedApiKey ? widget.currentApiKey : apiKey,
    );
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.appSettings_stadiaApiKey),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.appSettings_stadiaApiKeyDialogDescription),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              autofocus: true,
              autocorrect: false,
              enableSuggestions: false,
              obscureText: _obscured,
              autofillHints: const [AutofillHints.password],
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: '4e1bf343-3d91-4d9c-a8e1-1234567890ab',
                suffixIcon: IconButton(
                  tooltip: _obscured
                      ? l10n.appSettings_showApiKey
                      : l10n.appSettings_hideApiKey,
                  icon: Icon(
                    _obscured
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () => setState(() => _obscured = !_obscured),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.common_cancel),
        ),
        TextButton(onPressed: _save, child: Text(l10n.common_save)),
      ],
    );
  }
}

/// Scrolls [child] into view exactly once, after the first frame.
///
/// A `StatefulWidget` rather than a post-frame callback in `build` because the
/// settings screen rebuilds on every `AppSettingsService` notification: a
/// callback in `build` would yank the list back to the image block every time
/// the user touched an unrelated switch.
///
/// Silently does nothing when there is no enclosing [Scrollable] (screen tests
/// that render a section in isolation) or when the element is gone by the time
/// the frame lands.
class _ScrollIntoViewOnce extends StatefulWidget {
  final bool enabled;
  final Widget child;

  const _ScrollIntoViewOnce({required this.enabled, required this.child});

  @override
  State<_ScrollIntoViewOnce> createState() => _ScrollIntoViewOnceState();
}

class _ScrollIntoViewOnceState extends State<_ScrollIntoViewOnce> {
  @override
  void initState() {
    super.initState();
    if (!widget.enabled) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final scrollable = Scrollable.maybeOf(context);
      if (scrollable == null) return;
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        alignment: 0.1,
      );
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class NotificationsSettingsSection extends StatefulWidget {
  final Future<bool> Function()? hasPermission;
  final Future<bool> Function()? requestPermission;

  const NotificationsSettingsSection({
    super.key,
    this.hasPermission,
    this.requestPermission,
  });

  @override
  State<NotificationsSettingsSection> createState() =>
      _NotificationsSettingsSectionState();
}

class _NotificationsSettingsSectionState
    extends State<NotificationsSettingsSection>
    with WidgetsBindingObserver {
  bool _hasNotificationPermission = false;
  bool _permissionCheckComplete = false;
  WebNotificationPermission? _webPermission;
  int _permissionCheckGeneration = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshNotificationPermission(inInit: true);
  }

  @override
  void didUpdateWidget(covariant NotificationsSettingsSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.hasPermission != oldWidget.hasPermission) {
      _refreshNotificationPermission();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshNotificationPermission();
    }
  }

  Future<bool> _checkPermission() {
    final checker = widget.hasPermission;
    if (checker != null) return checker();
    return NotificationService().hasNotificationPermission();
  }

  Future<bool> _requestPermission() {
    final requester = widget.requestPermission;
    if (requester != null) return requester();
    return NotificationService().requestPermissions();
  }

  void _refreshNotificationPermission({bool inInit = false}) {
    final generation = ++_permissionCheckGeneration;
    var completedSynchronously = false;
    var syncResult = false;
    var isSyncWindow = true;
    _checkPermission().then((granted) {
      if (generation != _permissionCheckGeneration) return;
      if (isSyncWindow && inInit) {
        completedSynchronously = true;
        syncResult = granted;
        return;
      }
      if (!mounted) return;
      final webPermission = NotificationService().webPermission;
      if (_permissionCheckComplete &&
          _hasNotificationPermission == granted &&
          _webPermission == webPermission) {
        return;
      }
      setState(() {
        _hasNotificationPermission = granted;
        _permissionCheckComplete = true;
        _webPermission = webPermission;
      });
    });
    isSyncWindow = false;
    if (completedSynchronously) {
      _hasNotificationPermission = syncResult;
      _permissionCheckComplete = true;
      _webPermission = NotificationService().webPermission;
    }
  }

  @override
  Widget build(BuildContext context) {
    final settingsService = context.watch<AppSettingsService>();
    final settings = settingsService.settings;
    final l10n = context.l10n;
    final effectiveEnabled =
        settings.notificationsEnabled && _hasNotificationPermission;
    final permissionDenied =
        _permissionCheckComplete && !_hasNotificationPermission;
    // Web: a browser that was never asked is not denied, and a blocked site
    // cannot ask again, so the subtitle says where to allow it.
    final webBlocked = _webPermission == WebNotificationPermission.denied;
    final subtitle = webBlocked
        ? l10n.appSettings_notificationsBlockedBrowser
        : permissionDenied && _webPermission == null
        ? l10n.appSettings_notificationPermissionDenied
        : l10n.appSettings_enableNotificationsSubtitle;
    const tilePadding = EdgeInsets.symmetric(horizontal: 16, vertical: 4);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          contentPadding: tilePadding,
          secondary: const Icon(Icons.notifications_outlined, size: 24),
          title: Text(l10n.appSettings_enableNotifications),
          subtitle: Text(subtitle),
          value: effectiveEnabled,
          onChanged: (value) async {
            if (value && webBlocked) {
              showDismissibleSnackBar(
                context,
                content: Text(l10n.appSettings_notificationsBlockedBrowser),
              );
              return;
            }
            _permissionCheckGeneration++;
            if (value) {
              final granted = await _requestPermission();
              if (!granted) {
                if (!context.mounted) return;
                final webPermission = NotificationService().webPermission;
                setState(() {
                  _hasNotificationPermission = false;
                  _permissionCheckComplete = true;
                  _webPermission = webPermission;
                });
                // Web: a dismissed prompt leaves the browser unasked, which
                // is not a denial; a blocked site says where to allow it.
                if (webPermission ==
                    WebNotificationPermission.defaultPermissions) {
                  return;
                }
                showDismissibleSnackBar(
                  context,
                  content: Text(
                    webPermission == WebNotificationPermission.denied
                        ? l10n.appSettings_notificationsBlockedBrowser
                        : l10n.appSettings_notificationPermissionDenied,
                  ),
                  duration: const Duration(seconds: 2),
                );
                return;
              }
              if (context.mounted) {
                setState(() {
                  _hasNotificationPermission = true;
                  _permissionCheckComplete = true;
                });
              }
            }
            await settingsService.setNotificationsEnabled(value);
            if (!context.mounted) return;
            showDismissibleSnackBar(
              context,
              content: Text(
                value
                    ? l10n.appSettings_notificationsEnabled
                    : l10n.appSettings_notificationsDisabled,
              ),
              duration: const Duration(seconds: 2),
            );
          },
        ),
        SettingsReveal(
          visible: effectiveEnabled,
          children: [
            SwitchListTile(
              contentPadding: tilePadding,
              secondary: const Icon(Icons.message_outlined, size: 24),
              title: Text(l10n.appSettings_messageNotifications),
              subtitle: Text(l10n.appSettings_messageNotificationsSubtitle),
              value: settings.notifyOnNewMessage,
              onChanged: settingsService.setNotifyOnNewMessage,
            ),
            const Divider(height: 1, indent: 16),
            SwitchListTile(
              contentPadding: tilePadding,
              secondary: const Icon(Icons.forum_outlined, size: 24),
              title: Text(l10n.appSettings_channelMessageNotifications),
              subtitle: Text(
                l10n.appSettings_channelMessageNotificationsSubtitle,
              ),
              value: settings.notifyOnNewChannelMessage,
              onChanged: settingsService.setNotifyOnNewChannelMessage,
            ),
            const Divider(height: 1, indent: 16),
            SwitchListTile(
              contentPadding: tilePadding,
              secondary: const Icon(Icons.cell_tower, size: 24),
              title: Text(l10n.appSettings_advertisementNotifications),
              subtitle: Text(
                l10n.appSettings_advertisementNotificationsSubtitle,
              ),
              value: settings.notifyOnNewAdvert,
              onChanged: settingsService.setNotifyOnNewAdvert,
            ),
            if (PlatformInfo.isAndroid) ...[
              const Divider(height: 1, indent: 16),
              ListTile(
                contentPadding: tilePadding,
                leading: const Icon(Icons.battery_saver_outlined, size: 24),
                title: Text(l10n.appSettings_batteryOptimization),
                subtitle: Text(l10n.appSettings_batteryOptimizationSubtitle),
                trailing: const Icon(Icons.open_in_new, size: 24),
                onTap: BackgroundService.openBatteryOptimizationSettings,
              ),
            ],
          ],
        ),
      ],
    );
  }
}
