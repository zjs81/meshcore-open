// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Contacts';

  @override
  String get nav_channels => 'Channels';

  @override
  String get nav_map => 'Map';

  @override
  String get common_cancel => 'Cancel';

  @override
  String get common_ok => 'OK';

  @override
  String get common_connect => 'Connect';

  @override
  String get common_unknownDevice => 'Unknown Device';

  @override
  String get common_save => 'Save';

  @override
  String get common_delete => 'Delete';

  @override
  String get common_deleteAll => 'Delete All';

  @override
  String get common_close => 'Close';

  @override
  String get common_done => 'Done';

  @override
  String get common_edit => 'Edit';

  @override
  String get common_add => 'Add';

  @override
  String get common_settings => 'Settings';

  @override
  String get common_disconnect => 'Disconnect';

  @override
  String get common_connected => 'Connected';

  @override
  String get common_disconnected => 'Disconnected';

  @override
  String get common_create => 'Create';

  @override
  String get common_continue => 'Continue';

  @override
  String get common_share => 'Share';

  @override
  String get common_copy => 'Copy';

  @override
  String get common_retry => 'Retry';

  @override
  String get common_hide => 'Hide';

  @override
  String get common_remove => 'Remove';

  @override
  String get common_undo => 'Undo';

  @override
  String get messageStatus_sent => 'Sent';

  @override
  String get messageStatus_delivered =>
      'Delivered. The contact confirmed they got it.';

  @override
  String get messageStatus_pending => 'Sending';

  @override
  String get messageStatus_failed => 'Failed to send';

  @override
  String get messageStatus_repeated => 'Heard repeated';

  @override
  String get messageStatus_failedChannel =>
      'Your radio couldn\'t send this message.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Not heard through enough repeaters yet. Resent $resends of $maxResends times.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Sent, but only heard back through $hops of $required repeaters. It may still have gone further than your radio can hear.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Sent. Channels don\'t confirm delivery, so this only means your radio sent it.';

  @override
  String get messageStatus_sentDirect =>
      'Sent. Waiting for the contact to confirm.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: 'once',
    );
    return 'Heard repeated $_temp0. Nearby repeaters passed it on.';
  }

  @override
  String get urlImage_enable => 'Enable URL images';

  @override
  String get urlImage_possible => 'Possible URL image; enable it in Settings.';

  @override
  String get urlImage_disabledInAppSettings => 'Turned off in app settings';

  @override
  String get common_reboot => 'Reboot';

  @override
  String get common_loading => 'Loading...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Autorefresh';

  @override
  String get common_interval => 'Interval';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'Endpoint';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'Host is required.';

  @override
  String get tcpErrorPortInvalid => 'Port must be between 1 and 65535.';

  @override
  String get tcpErrorUnsupported =>
      'TCP transport is not supported on this platform.';

  @override
  String get tcpErrorTimedOut => 'TCP connection timed out.';

  @override
  String tcpConnectionFailed(String error) {
    return 'TCP connection failed: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Choose a detected serial device and connect directly to your MeshCore node.';

  @override
  String get usbScreenStatus => 'Select a USB device';

  @override
  String get usbScreenNote =>
      'USB serial is active on supported Android devices and desktop platforms.';

  @override
  String get usbScreenEmptyState =>
      'No USB devices found. Plug one in and refresh.';

  @override
  String get usbScreenEmptyStateAuto =>
      'No USB devices found. Plug one in and it shows up here.';

  @override
  String get usbErrorPermissionDenied => 'USB permission was denied.';

  @override
  String get usbErrorDeviceMissing =>
      'The selected USB device is no longer available.';

  @override
  String get usbErrorInvalidPort => 'Select a valid USB device.';

  @override
  String get usbErrorBusy =>
      'Another USB connection request is already in progress.';

  @override
  String get usbErrorNotConnected => 'No USB device is connected.';

  @override
  String get usbErrorOpenFailed => 'Failed to open the selected USB device.';

  @override
  String get usbErrorConnectFailed =>
      'Failed to connect to the selected USB device.';

  @override
  String get usbErrorUnsupported =>
      'USB serial is not supported on this platform.';

  @override
  String get usbErrorAlreadyActive => 'A USB connection is already active.';

  @override
  String get usbErrorNoDeviceSelected => 'No USB device was selected.';

  @override
  String get usbErrorPortClosed => 'The USB connection is not open.';

  @override
  String get usbErrorConnectTimedOut =>
      'Connection timed out. Make sure the device has USB Companion firmware.';

  @override
  String get usbFallbackDeviceName => 'Web Serial Device';

  @override
  String get usbStatus_searching => 'Searching for USB devices...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB connection failed: $error';
  }

  @override
  String get scanner_scanning => 'Scanning for devices...';

  @override
  String get scanner_connecting => 'Connecting...';

  @override
  String get scanner_disconnecting => 'Disconnecting...';

  @override
  String get scanner_notConnected => 'Not connected';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Connected to $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Searching for MeshCore devices...';

  @override
  String get scanner_tapToScan => 'Tap Scan to find MeshCore devices';

  @override
  String scanner_connectionFailed(String error) {
    return 'Connection failed: $error';
  }

  @override
  String get scanner_stop => 'Stop';

  @override
  String get scanner_scan => 'Scan';

  @override
  String get scanner_bluetoothOff => 'Bluetooth is off';

  @override
  String get scanner_bluetoothOffMessage =>
      'Please turn on Bluetooth to scan for devices';

  @override
  String get scanner_browserCannotConnect =>
      'This browser can\'t connect to a radio';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Open this page over HTTPS in Chrome or Edge on a computer, or in Chrome on Android. Or use the MeshCore Open app.';

  @override
  String get scanner_enableBluetooth => 'Enable Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Need a new node?';

  @override
  String get scanner_getNodeBody =>
      'Wallet-sized, runs MeshCore, dual-band GPS, waterproof, 5-day battery.';

  @override
  String get scanner_getNodeAction => 'Get one here';

  @override
  String get scanner_getNodeDisclosure =>
      'Affiliate link: each purchase supports MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth isn\'t available in this browser or on this device. Connect over USB instead.';

  @override
  String get scanner_webNoAnswer =>
      'No answer from the radio. Make sure it is on, in range and not connected to another device. If it was paired with this device before, remove it from the system\'s Bluetooth settings and try again.';

  @override
  String get scanner_webPairingFailed =>
      'Pairing didn\'t finish. Try again and enter the radio\'s PIN when the system asks for it.';

  @override
  String get scanner_webPickAgain =>
      'The browser lost track of the radio. Tap Scan and pick it again.';

  @override
  String get device_quickSwitch => 'Quick switch';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Settings';

  @override
  String get settings_deviceInfo => 'Device Info';

  @override
  String get settings_appSettings => 'App Settings';

  @override
  String get settings_appSettingsSubtitle =>
      'Notifications, messaging, and map preferences';

  @override
  String get settings_exportData => 'Export Data';

  @override
  String get settings_exportSubtitle => 'Bookmarks and contact locations';

  @override
  String get backupRestore_title => 'Backup & Restore';

  @override
  String get backupRestore_backupSubtitle =>
      'Save app data and radio settings to a file';

  @override
  String get backupRestore_restoreTitle => 'Restore Backup';

  @override
  String get backupRestore_restoreSubtitle =>
      'Load app data and radio settings from a file';

  @override
  String get backupRestore_backupWarning =>
      'Backups can include your radio\'s private key, channel keys, message history, saved passwords and API keys. Keep the file somewhere safe.';

  @override
  String get backupRestore_passwordOptional =>
      'Optional: a password encrypts the file. Without one, the file is saved as plaintext.';

  @override
  String get backupRestore_importUnavailable =>
      'Check the password or choose a supported backup file.';

  @override
  String get backupRestore_unsupportedFile =>
      'The file is not a supported backup.';

  @override
  String get backupRestore_restoreInfo =>
      'Restored items replace what is in the app and on your radio. Most items need a connected radio.';

  @override
  String get backupRestore_fileHeader => 'Backup File';

  @override
  String get backupRestore_chooseFile => 'Choose File';

  @override
  String get backupRestore_chooseFileHint => 'Tap to open a backup file';

  @override
  String get backupRestore_deviceName => 'Device Name';

  @override
  String get backupRestore_privateKey => 'Private Key (sensitive)';

  @override
  String get backupRestore_publicKey => 'Public Key';

  @override
  String get backupRestore_radioSettings => 'Radio Settings';

  @override
  String get backupRestore_regions => 'Regions';

  @override
  String get backupRestore_location => 'Location';

  @override
  String get backupRestore_contactSettings => 'Contact Settings';

  @override
  String get backupRestore_privacySettings => 'Privacy Settings';

  @override
  String get backupRestore_contactsData => 'Contacts';

  @override
  String get backupRestore_perContactSettings => 'Per-Contact Settings';

  @override
  String get backupRestore_contactGroups => 'Contact Groups';

  @override
  String get backupRestore_contactHistory => 'Contact History';

  @override
  String get backupRestore_channelsData => 'Channels';

  @override
  String get backupRestore_channelFilters => 'Message Filter Settings';

  @override
  String get backupRestore_channelSettings => 'Channel Settings';

  @override
  String get backupRestore_communities => 'Communities';

  @override
  String get backupRestore_channelHistory => 'Channel History';

  @override
  String get backupRestore_appSettings => 'App Settings';

  @override
  String get backupRestore_ipfsKey => 'IPFS API Key (sensitive)';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API Key (sensitive)';

  @override
  String get backupRestore_contacts => 'Contacts';

  @override
  String get backupRestore_discoveredContacts => 'Discovered Contacts';

  @override
  String get backupRestore_bookmarks => 'Bookmarks';

  @override
  String get backupRestore_messages => 'Messages';

  @override
  String get backupRestore_itemsHeader => 'Items';

  @override
  String get backupRestore_selectAll => 'Select All';

  @override
  String get backupRestore_channels => 'Channels';

  @override
  String get backupRestore_backup => 'Create Backup';

  @override
  String get backupRestore_restore => 'Restore Selected';

  @override
  String get backupRestore_backupComplete => 'Backup file created.';

  @override
  String get backupRestore_restoreComplete =>
      'Restore complete. Reconnect if you restored the radio identity.';

  @override
  String get backupRestore_missingModelsTitle => 'Models Not Downloaded';

  @override
  String get backupRestore_missingModelsMessage =>
      'The restored settings select models that are not on this device. Download them now?';

  @override
  String get backupRestore_downloadModels => 'Download Models';

  @override
  String get backupRestore_downloading => 'Downloading…';

  @override
  String get backupRestore_cancelDownload => 'Cancel Download';

  @override
  String backupRestore_failed(String error) {
    return 'Backup operation failed: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'Backup file is larger than the 100 MB limit.';

  @override
  String get backupRestore_replaceIdentityTitle => 'Replace radio identity?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'This replaces the connected radio\'s private key and changes its identity. Continue only if this is intended.';

  @override
  String get backupRestore_confirmRestoreTitle => 'Restore selected items?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'The selected items replace the current ones in the app and on your radio. This can\'t be undone.';

  @override
  String get settings_nodeSettings => 'Node Settings';

  @override
  String get settings_nodeName => 'Node Name';

  @override
  String get settings_nodeNameNotSet => 'Not set';

  @override
  String get settings_nodeNameHint => 'Enter node name';

  @override
  String get nodeName_info =>
      'Every byte used by your name is one byte less that can be used for channel messages. Special characters and emojis can use more than one byte.';

  @override
  String get nodeName_messageLength => 'Message length';

  @override
  String get nodeName_channelMessages => 'Channel messages';

  @override
  String get nodeName_channelMessagesSubtitle => 'Reduced by your name';

  @override
  String get nodeName_directMessages => 'Direct messages';

  @override
  String get nodeName_directMessagesSubtitle => 'Not affected by your name';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes available',
      one: '1 byte available',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes over the limit',
      one: '1 byte over the limit',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Name updated';

  @override
  String get settings_radioSettings => 'Radio Settings';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frequency, power, spreading factor';

  @override
  String get settings_unsavedChangesMessage =>
      'Your changes haven\'t been saved to the radio.';

  @override
  String get settings_radioSettingsUpdated => 'Radio settings updated';

  @override
  String get settings_radioSettingsNotApplied =>
      'The radio did not apply these settings';

  @override
  String get settings_pathHashModeNotApplied =>
      'Radio settings were applied, but the radio did not confirm the new path hash size';

  @override
  String get settings_regionSettings => 'Regions';

  @override
  String get settings_regionSettingsSubtitle =>
      'Limit channel floods to an area';

  @override
  String get settings_regionEmptyExplanation =>
      'Regions limit flood messages to repeaters in an area. Fetch them from nearby repeaters or add one by name.';

  @override
  String get settings_regionFetchFromRepeaters => 'Fetch from repeaters';

  @override
  String get settings_regionDefault => 'Default region';

  @override
  String get settings_regionDefaultSubtitle =>
      'Used by channels without their own region';

  @override
  String get settings_regionDefaultNone => 'None';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Radio default ($region)';
  }

  @override
  String get settings_regionNoRegion => 'No region (unscoped)';

  @override
  String get settings_regionRadioDefault => 'Radio default region';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Saved on the radio. Floods sent without a region use it, from this app and any other app connected to the radio.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Radio default region updated';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Could not update the radio default region';

  @override
  String get settings_regionManagement_screenTitle => 'Region Management';

  @override
  String get settings_regionNameHint => 'Enter region name';

  @override
  String get settings_regionAddRegion => 'Add region';

  @override
  String get settings_regionFetchRegions => 'Fetch regions from repeaters';

  @override
  String get settings_regionFetchRegionsFail => 'No regions were found';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'This region has already been added';

  @override
  String get settings_regionName => 'Region Name';

  @override
  String get settings_regionDeleted => 'Region deleted';

  @override
  String get settings_deleteRegion => 'Delete Region';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Remove \"$region\" from region list?';
  }

  @override
  String get settings_location => 'Location';

  @override
  String get settings_locationSubtitle => 'GPS coordinates';

  @override
  String get location_coordinates => 'Coordinates';

  @override
  String get location_coordinatesDescription =>
      'Your node\'s position. It\'s shown on the map, used when you share your location, and sent in adverts when Advert Location is on (Privacy).';

  @override
  String get location_pickOnMap => 'Pick on map';

  @override
  String get locationPicker_hint => 'Drag the map or tap to place the pin.';

  @override
  String get locationPicker_useLocation => 'Use this location';

  @override
  String get settings_locationUpdated => 'Location and GPS settings updated';

  @override
  String get settings_locationBothRequired =>
      'Enter both latitude and longitude.';

  @override
  String get settings_locationInvalid => 'Invalid latitude or longitude.';

  @override
  String get settings_locationGPSEnable => 'Enable GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Keeps the location updated from the radio\'s GPS.';

  @override
  String get settings_locationIntervalSec => 'Update interval (seconds)';

  @override
  String get settings_locationIntervalHelper => '60 to 86399 seconds';

  @override
  String get settings_locationIntervalInvalid =>
      'Interval must be at least 60 seconds, and less than 86400 seconds.';

  @override
  String get settings_latitude => 'Latitude';

  @override
  String get settings_longitude => 'Longitude';

  @override
  String get settings_contactSettings => 'Contact Settings';

  @override
  String get settings_contactSettingsSubtitle =>
      'Settings for how contacts are added';

  @override
  String get settings_privacyMode => 'Privacy Mode';

  @override
  String get settings_privacyModeSubtitle =>
      'Hide name/location in advertisements';

  @override
  String get settings_privacyModeToggle =>
      'Toggle privacy mode to hide your name and location in advertisements.';

  @override
  String get settings_privacyModeEnabled => 'Privacy mode enabled';

  @override
  String get settings_privacyModeDisabled => 'Privacy mode disabled';

  @override
  String get settings_privacy => 'Privacy Settings';

  @override
  String get settings_privacySubtitle => 'Control what information is shared';

  @override
  String get settings_privacySettingsDescription =>
      'Choose what information your device shares with others.';

  @override
  String get settings_denyAll => 'Deny all';

  @override
  String get settings_allowByContact => 'Only contacts I allow';

  @override
  String get settings_allowAll => 'Allow all';

  @override
  String get settings_telemetryBaseMode => 'Who can request battery and status';

  @override
  String get settings_telemetryLocationMode => 'Who can request my location';

  @override
  String get settings_telemetryEnvironmentMode => 'Who can request sensor data';

  @override
  String get settings_telemetryPerContactHint =>
      'To allow a specific contact, open their chat and choose Contact Settings from the menu.';

  @override
  String get settings_advertLocation => 'Advert Location';

  @override
  String get settings_advertLocationSubtitle => 'Include location in advert.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Auto Zero-Hop Advert On GPS Update';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'App setting: when your GPS position changes, automatically advertise your new location to nearby nodes only (requires Advert Location).';

  @override
  String get settings_multiAck => 'Multi-ACKs';

  @override
  String get settings_multiAckSubtitle =>
      'Send 2 acknowledgments (ACKs) instead of 1 when the ACK goes back over a direct path. More reliable, but uses more airtime.';

  @override
  String get settings_telemetryModeUpdated => 'Telemetry mode updated';

  @override
  String get settings_actions => 'Actions';

  @override
  String get settings_deleteAllPaths => 'Delete All Paths';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Clear the app\'s path history for all contacts';

  @override
  String get settings_allPathsDeleted => 'Paths deleted';

  @override
  String get settings_deleteAllTelemetry => 'Delete All Telemetry History';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Delete the telemetry replies saved for every node';

  @override
  String get settings_allTelemetryDeleted => 'Telemetry history deleted';

  @override
  String get settings_deleteAllContacts => 'Delete All Contacts';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Remove every contact stored on the radio';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Every contact will be removed from the radio, its chat history and telemetry will be deleted, and this can\'t be undone.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Removing $done of $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts removed',
      one: '1 contact removed',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Contacts refreshed';

  @override
  String get settings_rebootSent => 'Reboot sent. The radio will disconnect.';

  @override
  String get settings_sendAdvertisement => 'Send Advertisement';

  @override
  String get settings_sendAdvertisementSubtitle => 'Broadcast presence now';

  @override
  String get settings_advertisementSent => 'Advertisement sent';

  @override
  String get settings_syncTime => 'Sync Time';

  @override
  String get settings_syncTimeSubtitle => 'Set device clock to phone time';

  @override
  String get settings_timeSent => 'Time sent to the radio';

  @override
  String get settings_radioNoReply => 'No reply from the radio';

  @override
  String get settings_refreshContacts => 'Refresh Contacts';

  @override
  String get settings_refreshContactsSubtitle =>
      'Reload contact list from device';

  @override
  String get settings_rebootDevice => 'Reboot Device';

  @override
  String get settings_rebootDeviceSubtitle => 'Restart the MeshCore device';

  @override
  String get settings_rebootDeviceConfirm =>
      'Are you sure you want to reboot the device? You will be disconnected.';

  @override
  String get settings_debug => 'Debug';

  @override
  String get settings_companionDebugLog => 'Companion Debug Log';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB commands, responses, and raw data';

  @override
  String get settings_appDebugLog => 'App Debug Log';

  @override
  String get settings_appDebugLogSubtitle => 'Application debug messages';

  @override
  String get settings_about => 'About';

  @override
  String get settings_aboutTheApp => 'About the App';

  @override
  String settings_aboutLegalese(String year) {
    return '$year MeshCore Open Source Project';
  }

  @override
  String get settings_aboutDescription =>
      'An open-source Flutter client for MeshCore LoRa mesh networking devices.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS elevation data: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Project';

  @override
  String get about_sourceCode => 'Source code';

  @override
  String get about_license => 'License';

  @override
  String get about_openSourceLicenses => 'Open-source licenses';

  @override
  String get about_credits => 'Credits';

  @override
  String get about_contributors => 'Contributors';

  @override
  String get settings_infoName => 'Name';

  @override
  String get settings_infoStatus => 'Status';

  @override
  String get settings_infoBattery => 'Battery';

  @override
  String get settings_infoPublicKey => 'Public Key';

  @override
  String get settings_publicKeyCopied => 'Public key copied';

  @override
  String get settings_infoFirmware => 'Firmware';

  @override
  String get settings_presets => 'Presets';

  @override
  String get settings_radioParameters => 'Parameters';

  @override
  String get settings_presetCustom => 'Custom';

  @override
  String get settings_frequency => 'Frequency (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0 MHz';

  @override
  String get settings_frequencyInvalid => 'Invalid frequency (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bandwidth';

  @override
  String get settings_spreadingFactor => 'Spreading Factor';

  @override
  String get settings_codingRate => 'Coding Rate';

  @override
  String get settings_txPower => 'TX Power (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min to $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Invalid TX power';

  @override
  String get settings_clientRepeat => 'Off-Grid Repeat Mode';

  @override
  String get settings_clientRepeatDescription =>
      'Allows this device to repeat packets. Meant to be used where repeater coverage doesn\'t exist.\n\nThis mode uses a restricted set of frequencies. Switching it ON likely disconnects you from the wider mesh. All nodes you talk to must use the same frequency, bandwidth, and spreading factor (SF). Only the coding rate (CR) can differ.';

  @override
  String get settings_clientRepeatSwitch => 'Repeat Mode';

  @override
  String get settings_clientRepeatNote =>
      'Note: Turning it OFF reverts to the previous frequency. Check your preset/parameters if you can\'t connect to the mesh afterwards.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frequency set to $freq MHz for off-grid repeat';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'Off-grid repeat requires 433, 869.495, or 918 MHz frequency';

  @override
  String settings_error(String message) {
    return 'Error: $message';
  }

  @override
  String get appSettings_title => 'App Settings';

  @override
  String get appSettings_appearance => 'Appearance';

  @override
  String get appSettings_theme => 'Theme';

  @override
  String get appSettings_themeSystem => 'System default';

  @override
  String get appSettings_themeLight => 'Light';

  @override
  String get appSettings_themeDark => 'Dark';

  @override
  String get appSettings_colorTheme => 'Color theme';

  @override
  String get appSettings_holidayAnimations => 'Holiday message animations';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Bats, a turkey, Santa or fireworks when someone sends a holiday greeting';

  @override
  String get themes_title => 'Themes';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standard colors, follows the Light / Dark setting';

  @override
  String get themes_builtIn => 'Built-in';

  @override
  String get themes_holidays => 'Holidays';

  @override
  String get themes_holidayAutoSwitch => 'Switch automatically';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Uses each holiday\'s theme from 17 days before until the day itself';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return '$holiday theme is on automatically. Your own theme comes back after the holiday.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'On automatically';

  @override
  String get themes_myThemes => 'My themes';

  @override
  String get themes_myThemesEmpty =>
      'Make your own theme by picking a background and an accent color.';

  @override
  String get themes_create => 'Create theme';

  @override
  String get themes_import => 'Import theme';

  @override
  String get themes_importHint => 'Paste a theme code';

  @override
  String get themes_importInvalid => 'That is not a valid theme code';

  @override
  String themes_imported(String name) {
    return 'Added theme \"$name\"';
  }

  @override
  String get themes_customize => 'Customize a copy';

  @override
  String get themes_copyCode => 'Copy theme code';

  @override
  String get themes_codeCopied => 'Theme code copied';

  @override
  String themes_deleteConfirm(String name) {
    return 'Delete theme \"$name\"?';
  }

  @override
  String themes_copyName(String name) {
    return '$name copy';
  }

  @override
  String get themes_newTitle => 'New theme';

  @override
  String get themes_editTitle => 'Edit theme';

  @override
  String get themes_name => 'Name';

  @override
  String get themes_nameRequired => 'Give your theme a name';

  @override
  String get themes_background => 'Background';

  @override
  String get themes_backgroundHelp => 'A dark background makes a dark theme';

  @override
  String get themes_accent => 'Accent';

  @override
  String get themes_accentHelp => 'Buttons, highlights and your chat bubbles';

  @override
  String get themes_hexColor => 'Hex color';

  @override
  String get themes_preview => 'Preview';

  @override
  String get themes_previewIncoming => 'Anyone on the mesh tonight?';

  @override
  String get themes_previewOutgoing => 'Loud and clear!';

  @override
  String get themes_previewSwitch => 'Notifications';

  @override
  String get themes_lowContrast =>
      'The accent is hard to see on this background';

  @override
  String get themes_saveAndUse => 'Save and use';

  @override
  String get themes_icons => 'Icons';

  @override
  String get themes_iconsHelp =>
      'Tap an icon to swap it for another icon or your own picture';

  @override
  String get themes_iconChanged => 'Changed';

  @override
  String get themes_iconSend => 'Send button';

  @override
  String get themes_iconRepeater => 'Repeaters';

  @override
  String get themes_iconRoom => 'Rooms';

  @override
  String get themes_iconSensor => 'Sensors';

  @override
  String get themes_mapMarkers => 'Map markers';

  @override
  String get themes_mapMarkersHelp =>
      'Swap the markers for nodes and for you on the map';

  @override
  String get themes_iconUsePicture => 'Use a picture';

  @override
  String get themes_iconReset => 'Use the default icon';

  @override
  String get themes_iconPictureFailed => 'Could not use that picture';

  @override
  String get themes_exportFile => 'Export to file';

  @override
  String get themes_exportAll => 'Export my themes';

  @override
  String get themes_importFile => 'Import from file';

  @override
  String get themes_pasteCode => 'Paste theme code';

  @override
  String get themes_exportFailed => 'Could not export themes';

  @override
  String themes_importFileResult(int count) {
    return 'Imported $count themes';
  }

  @override
  String get themes_importFileNone => 'No themes found in that file';

  @override
  String get chatBackground_title => 'Chat background';

  @override
  String get chatBackground_thisChatOnly => 'Only for this chat';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Your theme \"$name\" sets the background in every chat. Turn that off in the theme to use this one.';
  }

  @override
  String get chatBackground_none => 'None';

  @override
  String get chatBackground_picture => 'Picture';

  @override
  String get chatBackground_choosePicture => 'Choose a picture';

  @override
  String get chatBackground_pictureFailed => 'Could not use that picture';

  @override
  String get chatBackground_fade => 'Fade';

  @override
  String get themes_chatBackground => 'Chat background';

  @override
  String get themes_chatBackgroundHelp =>
      'Shown in chats that do not have their own background';

  @override
  String get themes_chatBackgroundEverywhere => 'Use in every chat';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Also replaces backgrounds set on individual chats';

  @override
  String get appSettings_language => 'Language';

  @override
  String get appSettings_languageSystem => 'System default';

  @override
  String get appSettings_languageEn => 'English';

  @override
  String get appSettings_languageFr => 'Français';

  @override
  String get appSettings_languageEs => 'Español';

  @override
  String get appSettings_languageDe => 'Deutsch';

  @override
  String get appSettings_languagePl => 'Polski';

  @override
  String get appSettings_languageSl => 'Slovenščina';

  @override
  String get appSettings_languagePt => 'Português (Brasil)';

  @override
  String get appSettings_languagePtPt => 'Português (Portugal)';

  @override
  String get appSettings_languageIt => 'Italiano';

  @override
  String get appSettings_languageZh => '中文';

  @override
  String get appSettings_languageSv => 'Svenska';

  @override
  String get appSettings_languageNl => 'Nederlands';

  @override
  String get appSettings_languageSk => 'Slovenčina';

  @override
  String get appSettings_languageBg => 'Български';

  @override
  String get appSettings_languageRu => 'Русский';

  @override
  String get appSettings_languageUk => 'Українська';

  @override
  String get appSettings_languageCs => 'Čeština';

  @override
  String get repeater_pathHashModeOption0 => '1 byte';

  @override
  String get repeater_pathHashModeOption1 => '2 bytes';

  @override
  String get repeater_pathHashModeOption2 => '3 bytes';

  @override
  String get repeater_pathHashModeOption3 => '4 bytes';

  @override
  String get settings_pathHashModeHelper =>
      'Size of each node\'s ID recorded in the path of flood packets sent by this radio:\n\n- 1 byte: 256 unique IDs, up to 64 hops. \"ab\".\n- 2 bytes: 65K unique IDs, up to 32 hops. \"ab12\".\n- 3 bytes: 16M unique IDs, up to 21 hops. \"ab12cd\".\n\nLarger IDs reduce collisions, but repeaters running firmware older than v1.14 drop packets using 2 and 3-byte IDs.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Requires firmware $version or newer';
  }

  @override
  String get appSettings_channelMinHops =>
      'Resend channel messages until they travel far enough';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'If your message isn\'t heard coming back through enough repeaters, send it again. Uses more airtime.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Required hops: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: '1 time',
    );
    return 'Resend up to $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Also count different nearby repeaters';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count different nearby repeaters',
      one: '1 nearby repeater',
    );
    return 'Treat the message as sent when $_temp0 repeat it, even if you can\'t hear it travel further.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Show full repeater path in messages';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Also show repeat counts and trip times. Long-press a message and choose Path for full details.';

  @override
  String get appSettings_regionOnHopsLine => 'Region next to hop count';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Show a channel message\'s region on the same line as its hop count instead of below it.';

  @override
  String get appSettings_showCompressionIndicator => 'Compression indicator';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Show an icon on messages compressed with SMAZ.';

  @override
  String get appSettings_notifications => 'Notifications';

  @override
  String get appSettings_enableNotifications => 'Enable Notifications';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Receive notifications for messages and adverts';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Notification permission denied';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Blocked in this browser. Allow notifications for this site in the browser settings';

  @override
  String get notificationHint_title => 'Get notified of new messages';

  @override
  String get notificationHint_body =>
      'Your browser will ask you to allow notifications';

  @override
  String get notificationHint_turnOn => 'Turn on';

  @override
  String get appSettings_notificationsEnabled => 'Notifications enabled';

  @override
  String get appSettings_notificationsDisabled => 'Notifications disabled';

  @override
  String get appSettings_messageNotifications => 'Message Notifications';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Show notification when receiving new messages';

  @override
  String get appSettings_batteryOptimization => 'Background Activity';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Set MeshCore Open to \"Don\'t optimize\" in battery settings so messages keep arriving in the background';

  @override
  String get appSettings_channelMessageNotifications =>
      'Channel Message Notifications';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Show notification when receiving channel messages';

  @override
  String get appSettings_advertisementNotifications =>
      'Advertisement Notifications';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Show notification when new nodes are discovered';

  @override
  String get appLock_title => 'App Lock';

  @override
  String get appLock_enable => 'Lock MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'Ask for fingerprint, face or device code when you open the app';

  @override
  String get appLock_delay => 'Lock After';

  @override
  String get appLock_immediately => 'Immediately';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '$count minute',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '$count hour',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Unlock';

  @override
  String get appLock_reason => 'Unlock MeshCore Open';

  @override
  String get appLock_tooManyAttempts => 'Too many attempts. Try again later.';

  @override
  String get appLock_noScreenLock =>
      'Set up a screen lock on this device first.';

  @override
  String get appLock_systemAndroid =>
      'Your device can lock apps itself. Open its app lock settings';

  @override
  String get appLock_systemIos =>
      'Touch and hold the app icon on the Home Screen, then choose to require Face ID, Touch ID or your passcode. This also hides notification previews.';

  @override
  String get appSettings_messaging => 'Messaging';

  @override
  String get appSettings_clearPathOnMaxRetry => 'Clear Path on Max Retry';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Reset the contact\'s saved path after every send attempt fails';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Paths will be cleared after all send attempts fail';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Paths will not be auto-cleared';

  @override
  String get appSettings_autoRouteRotation => 'Auto Route Rotation';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'On each direct attempt, try a different known route. Later attempts flood. Off keeps the contact\'s current path.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Auto route rotation enabled';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Auto route rotation disabled';

  @override
  String get appSettings_maxMessageRetries => 'Max Message Retries';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Number of retry attempts before marking a message as failed';

  @override
  String appSettings_directRetries(int count) {
    return 'Direct attempts: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'How many times to try a known route. This stays available when auto route rotation is off.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Flood attempts: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'How many times to flood. Floods use more airtime. With rotation on, these follow the direct attempts.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Login attempts: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'How many times to try logging in to a repeater or room server before giving up.';

  @override
  String get appSettings_repeatersAndRooms => 'Repeaters and Rooms';

  @override
  String get appSettings_clockSyncAfterLogin => 'Sync repeater clock on login';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'After a successful repeater login, send clock sync. Each repeater can still choose Default, On, or Off.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Focus the password field';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'When opening a repeater or room login, put the cursor in the password field if it is empty. Off leaves the dialog visible until you tap the field.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Reset repeater and room settings to defaults';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Restore the settings in this section to their defaults. Choices saved on individual repeaters stay as they are.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Repeater and room settings reset to defaults';

  @override
  String get appSettings_ipfsImageLinks => 'IPFS provider configuration';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Upload for url Images (or Files) via IPFS provider and default gateway to receive';

  @override
  String get appSettings_loadLinkImages => 'Load images from links';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Show pictures from links in messages. Loading an image shares your IP address with the site that hosts it.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Show link images in all chats by default';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Load link images in every chat unless you turned them off there. This shares your IP address with image hosts in every chat.';

  @override
  String get appSettings_publicIpfsGateway => 'Public gateway';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Deactivated';

  @override
  String get appSettings_ipfsGatewayCustom => 'Custom (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Upload provider';

  @override
  String get appSettings_uploadIpfsGateway => 'Upload gateway';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Gateway to share Image or File as url-link. Leave empty to use ipfs: format, which may not be opened by other clients.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Upload endpoint';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'The API endpoint used to upload files';

  @override
  String get appSettings_uploadIpfsApiKey => 'Upload API key';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'Public gateway downloads ipfs: format images. Upload gateway is used to generate share links for uploaded url images or files.';

  @override
  String get appSettings_battery => 'Battery';

  @override
  String get appSettings_batteryChemistry => 'Battery Chemistry';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Set per device ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Connect to a device to choose';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3.0-4.2V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3.0-4.35V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (discharge curve)';

  @override
  String get appSettings_batteryFullReference => 'Full Charge Reference';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Not set, readings are used as reported';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV counts as 100%';
  }

  @override
  String get appSettings_batteryFullReferenceSet => 'Use current reading';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Clear full charge reference';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Clear the full charge reference? A new one can only be taken right after a full charge.';

  @override
  String get appSettings_mapDisplay => 'Map Display';

  @override
  String get appSettings_showRepeaters => 'Show Repeaters';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Display repeater nodes on the map';

  @override
  String get appSettings_showChatNodes => 'Show Chat Nodes';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Display chat nodes on the map';

  @override
  String get appSettings_showOtherNodes => 'Show Other Nodes';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Display other node types on the map';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_useOnlineMapForPaths => 'Use Online Map for Paths';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Use repeater locations from the online map when reconstructing message paths';

  @override
  String get appSettings_timeFilter => 'Time Filter';

  @override
  String get appSettings_timeFilterShowAll => 'Show all nodes';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Show nodes from last $hours hours';
  }

  @override
  String get appSettings_mapTimeFilter => 'Map Time Filter';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Show nodes discovered within:';

  @override
  String get appSettings_allTime => 'All time';

  @override
  String get appSettings_lastHour => 'Last hour';

  @override
  String get appSettings_last6Hours => 'Last 6 hours';

  @override
  String get appSettings_last24Hours => 'Last 24 hours';

  @override
  String get appSettings_lastWeek => 'Last week';

  @override
  String get appSettings_rasterTileSource => 'Raster Tile Source';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia Endpoint';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API Key';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Required for Stadia Maps usage';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configured: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Enter your Stadia Maps API key. This app uses it for raster tile requests.';

  @override
  String get appSettings_offlineMapCache => 'Offline Map Cache';

  @override
  String get appSettings_unitsTitle => 'Units';

  @override
  String get appSettings_unitsMetric => 'Metric (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperial (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'No area selected';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Area selected (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Debug';

  @override
  String get appSettings_appDebugLogging => 'App Debug Logging';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Log app debug messages for troubleshooting';

  @override
  String get appSettings_appDebugLoggingEnabled => 'App debug logging enabled';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'App debug logging disabled';

  @override
  String get contacts_title => 'Contacts';

  @override
  String get contacts_noContacts => 'No contacts yet';

  @override
  String get contacts_contactsWillAppear =>
      'Contacts will appear when devices advertise';

  @override
  String get contacts_unread => 'Unread';

  @override
  String get contacts_searchContactsNoNumber => 'Search Contacts...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Search $number$str Contacts...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Search $number$str Favorites...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Search $number$str Users...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Search $number$str Repeaters...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Search $number$str Room servers...';
  }

  @override
  String get contacts_noUnreadContacts => 'No unread contacts';

  @override
  String get contacts_noContactsFound => 'No contacts or groups found';

  @override
  String get contacts_storageFull =>
      'Contact storage on the node is full. New nodes cannot be added until contacts are removed.';

  @override
  String get contacts_deleteContact => 'Delete Contact';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Remove $contactName from contacts?';
  }

  @override
  String get contacts_removeFromContacts => 'Remove from contacts';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName will move to Discovered contacts. Chat history and telemetry will be deleted.';
  }

  @override
  String get contacts_keepChatHistory => 'Keep chat history';

  @override
  String get contacts_remove => 'Remove';

  @override
  String get contacts_removeAutoAddNote =>
      'Your radio auto-adds this contact type, so it will come back the next time it advertises. Turn off auto-add in Contacts settings to keep it removed.';

  @override
  String get contacts_removeFailed =>
      'The radio did not confirm the removal. The contact was not removed.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Discovered nearby ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Nodes your radio hears but hasn\'t added yet are listed in Discovered contacts';

  @override
  String get contacts_manageRepeater => 'Manage Repeater';

  @override
  String get contacts_manageRoom => 'Manage Room Server';

  @override
  String get contacts_roomLogin => 'Room Server Login';

  @override
  String get contacts_openChat => 'Open Chat';

  @override
  String get contacts_editGroup => 'Edit Group';

  @override
  String get contacts_deleteGroup => 'Delete Group';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Remove \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'New Group';

  @override
  String get contacts_moreOptions => 'More options';

  @override
  String get contacts_searchOpen => 'Search contacts';

  @override
  String get contacts_searchClose => 'Close search';

  @override
  String get contacts_groupName => 'Group name';

  @override
  String get contacts_groupNameRequired => 'Group name is required';

  @override
  String get contacts_groupNameReserved => 'This group name is reserved';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Group \"$name\" already exists';
  }

  @override
  String get contacts_filterContacts => 'Filter contacts...';

  @override
  String get contacts_noContactsMatchFilter => 'No contacts match your filter';

  @override
  String get contacts_noMembers => 'No members';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Current members ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Add contacts';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Remove $name from group';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Add $name to group';
  }

  @override
  String get contacts_lastSeenNow => 'recently';

  @override
  String get contacts_lastSeenNever => 'not heard yet';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 hour';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours hours';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 day';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days days';
  }

  @override
  String get contact_info => 'Contact Info';

  @override
  String get contact_settings => 'Contact Settings';

  @override
  String get contact_telemetry => 'Telemetry';

  @override
  String get contact_lastSeen => 'Last seen';

  @override
  String get contact_clearChat => 'Clear Chat';

  @override
  String get contact_teleBase => 'Telemetry Base';

  @override
  String get contact_teleBaseSubtitle =>
      'Allow sharing battery level and basic telemetry';

  @override
  String get contact_teleLoc => 'Telemetry Location';

  @override
  String get contact_teleLocSubtitle => 'Allow sharing location data';

  @override
  String get contact_teleEnv => 'Telemetry Environment';

  @override
  String get contact_teleEnvSubtitle => 'Allow sharing environment sensor data';

  @override
  String get channels_title => 'Channels';

  @override
  String get channels_noChannelsConfigured => 'No channels configured';

  @override
  String get channels_addPublicChannel => 'Add Public Channel';

  @override
  String get channels_searchChannels => 'Search channels...';

  @override
  String get channels_noChannelsFound => 'No channels found';

  @override
  String channels_channelIndex(int index) {
    return 'Channel $index';
  }

  @override
  String get channels_public => 'Public';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Private';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Join existing';

  @override
  String get channels_addSectionCreate => 'Create new';

  @override
  String get channels_dragToReorder => 'Drag to reorder';

  @override
  String get channels_editChannel => 'Edit channel';

  @override
  String get channels_notificationSettings => 'Notification settings';

  @override
  String get channels_notifyAll => 'All messages';

  @override
  String get channels_notifyMentionsOnly => 'Mentions only';

  @override
  String get channels_notifyNone => 'Muted';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notifications: $mode';
  }

  @override
  String get channels_muteChannel => 'Mute channel';

  @override
  String get channels_unmuteChannel => 'Unmute channel';

  @override
  String get channels_markRead => 'Mark as read';

  @override
  String get channels_markedRead => 'Channel marked as read';

  @override
  String get channels_markAllRead => 'Mark All as Read';

  @override
  String get channels_markAllReadConfirm =>
      'Mark every channel as read? This cannot be undone.';

  @override
  String get channels_deleteChannel => 'Delete channel';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Delete \"$name\"? This cannot be undone.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Failed to delete channel \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Channel \"$name\" deleted';
  }

  @override
  String get channels_addChannel => 'Add Channel';

  @override
  String get channels_channelIndexLabel => 'Channel Index';

  @override
  String get channels_channelName => 'Channel Name';

  @override
  String get channels_usePublicChannel => 'Use Public Channel';

  @override
  String get channels_standardPublicPsk => 'Standard public PSK';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Generate random PSK';

  @override
  String get channels_enterChannelName => 'Please enter a channel name';

  @override
  String get channels_pskMustBe32Hex => 'PSK must be 32 hex characters';

  @override
  String channels_channelAdded(String name) {
    return 'Channel \"$name\" added';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Edit Channel $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat Setup';

  @override
  String get channels_cyr2latSettingsSubheading => 'List of replacements';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Edit the JSON configuration of character replacement';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON replacement map';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Invalid JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Channel \"$name\" updated';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Add Cyr2Lat Profile';

  @override
  String get settings_cyr2latProfileName => 'Profile Name';

  @override
  String get settings_cyr2latProfileNameEmpty => 'Profile name cannot be empty';

  @override
  String get settings_cyr2latProfileAdded => 'Profile added successfully';

  @override
  String get settings_cyr2latProfileUpdated => 'Profile updated successfully';

  @override
  String get settings_cyr2latProfileEdit => 'Edit Cyr2Lat Profile';

  @override
  String get settings_cyr2latProfileDelete => 'Delete Cyr2Lat Profile';

  @override
  String get settings_cyr2latProfileDeleted => 'Profile deleted successfully';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Are you sure you want to delete the profile \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Public channel added';

  @override
  String get channels_noFreeSlots => 'All channel slots are in use';

  @override
  String get channels_sortBy => 'Sort by';

  @override
  String get channels_sortManual => 'Manual';

  @override
  String get channels_sortAZ => 'A-Z';

  @override
  String get channels_sortLatestMessages => 'Latest messages';

  @override
  String get channels_sortUnread => 'Unread';

  @override
  String get channels_createPrivateChannel => 'Create a Private Channel';

  @override
  String get channels_createPrivateChannelDesc => 'Secured with a secret key.';

  @override
  String get channels_joinPrivateChannel => 'Join a Private Channel';

  @override
  String get channels_joinPrivateChannelDesc => 'Manually enter a secret key.';

  @override
  String get channels_joinPublicChannel => 'Join the Public Channel';

  @override
  String get channels_joinPublicChannelDesc => 'Anyone can join this channel.';

  @override
  String get channels_joinHashtagChannel => 'Join a Hashtag Channel';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Anyone can join hashtag channels.';

  @override
  String get channels_scanQrCode => 'Scan a QR Code';

  @override
  String get channels_scanQrCodeComingSoon => 'Coming soon';

  @override
  String get channels_scanQrCodeDesc =>
      'Join a channel or community from its QR code.';

  @override
  String get channels_scanQrInstructions =>
      'Point the camera at a channel or community QR code';

  @override
  String get channels_invalidQrCode =>
      'Not a MeshCore channel or community QR code';

  @override
  String get channels_qrAddFailed =>
      'Couldn\'t add the channel or join the community';

  @override
  String get channels_joinChannelTitle => 'Join Channel';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Add \"$name\" to your radio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" is already on your radio';
  }

  @override
  String get channels_enterHashtag => 'Enter hashtag';

  @override
  String get channels_hashtagHint => 'e.g. #team';

  @override
  String channels_regionSetTo(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_regionNotSet => 'Region: none';

  @override
  String get channels_regionSelect_Title => 'Select a region';

  @override
  String get channels_clearRegion => 'Clear region';

  @override
  String get channels_regionDefaultSuffix => '(default)';

  @override
  String get channels_regionRadioDefaultSuffix => '(radio default)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'This radio sends floods without a region in its default region: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Flood messages on this channel will only be forwarded by repeaters in the selected region.';

  @override
  String get channels_regionEmpty => 'No regions yet.';

  @override
  String get channels_manageRegions => 'Manage regions';

  @override
  String get chat_noMessages => 'No messages yet';

  @override
  String get chatSearch_tooltip => 'Search messages';

  @override
  String get chatSearch_hint => 'Search messages';

  @override
  String get chatSearch_close => 'Close search';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'No matching messages';

  @override
  String get chatSearch_noResultsHint =>
      'Try a different word or check the spelling';

  @override
  String get chatSearch_jumpFailed => 'Couldn\'t find that message in the chat';

  @override
  String get chat_sendMessage => 'Send message';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Send a message to $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Send a message to get started';

  @override
  String get chat_originalMessageNotFound => 'Original message not found';

  @override
  String chat_replyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Reply to $name';
  }

  @override
  String get chat_location => 'Location';

  @override
  String get chat_typeMessage => 'Type a message...';

  @override
  String get chat_futureTimestampWarning =>
      'This message\'s time is in the future, so the sender\'s clock may be wrong. It is shown in the order it arrived.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Message too long (max $maxBytes bytes).';
  }

  @override
  String get chat_messageCopied => 'Message copied';

  @override
  String get chat_messageDeleted => 'Message deleted';

  @override
  String get chat_bookmark => 'Bookmark';

  @override
  String get chat_removeBookmark => 'Remove bookmark';

  @override
  String get chat_showBookmarks => 'Show bookmarks';

  @override
  String get bookmarks_title => 'Bookmarks';

  @override
  String get bookmarks_empty => 'No bookmarked messages';

  @override
  String get bookmarks_channel => 'Channel';

  @override
  String get bookmarks_contact => 'Contact';

  @override
  String get bookmarks_remove => 'Remove bookmark';

  @override
  String get bookmarks_removeConfirmTitle => 'Remove Bookmark';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Remove this message from your bookmarks?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Remove Bookmarks';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Remove $count messages from your bookmarks?';
  }

  @override
  String get chat_selectMessages => 'Select messages';

  @override
  String chat_selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get chat_selectAll => 'Select all';

  @override
  String get chat_clearSelection => 'Clear selection';

  @override
  String get chat_deleteSelectedTitle => 'Delete messages?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count messages from this device?',
      one: 'Delete 1 message from this device?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages deleted',
      one: '1 message deleted',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages marked as spam',
      one: '1 message marked as spam',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages marked as not spam',
      one: '1 message marked as not spam',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Retrying message';

  @override
  String chat_retryCount(int current, int max) {
    return 'Retry $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Select send action';

  @override
  String get chat_sendGif => 'Send GIF';

  @override
  String get chat_shareMyLocation => 'Share my location';

  @override
  String get chat_noRadioLocation => 'Your radio has no location set';

  @override
  String get chat_removeGif => 'Remove GIF';

  @override
  String get chat_cancelReply => 'Cancel reply';

  @override
  String get chat_sendImageLora => 'Send low-res image over radio';

  @override
  String get chat_sendImageIpfs => 'Send image or file via IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'IPFS upload failed: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Configure an IPFS upload provider in App Settings first.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'The selected file is empty.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'The IPFS upload endpoint must be a full http:// or https:// address. Check it in App Settings.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata needs an API key or JWT. Add it in App Settings.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase needs an API token. Add it in App Settings.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'The Kubo upload endpoint must end with /api/v0/add. Check it in App Settings.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Not enough room for the image link. Shorten your message, then try again.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Image link added, but the message is now too long. Shorten it before sending.';

  @override
  String get chat_imagePickFailed => 'Couldn\'t open that image';

  @override
  String get chat_receivedGif => 'Received a GIF';

  @override
  String get chat_reply => 'Reply';

  @override
  String get chat_resend => 'Resend';

  @override
  String get chat_resendSelectedTitle => 'Resend messages?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Resend $count selected outgoing messages to this contact?',
      one: 'Resend 1 selected outgoing message to this contact?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Add Reaction';

  @override
  String get chat_me => 'Me';

  @override
  String get reaction_report => 'Emoji Reactions';

  @override
  String get emojiCategorySmileys => 'Smileys';

  @override
  String get emojiCategoryGestures => 'Gestures';

  @override
  String get emojiCategoryHearts => 'Hearts';

  @override
  String get emojiCategoryObjects => 'Objects';

  @override
  String get gifPicker_title => 'Choose a GIF';

  @override
  String get gifPicker_searchHint => 'Search GIFs...';

  @override
  String get gifPicker_poweredBy => 'Powered by GIPHY';

  @override
  String get gifPicker_noGifsFound => 'No GIFs found';

  @override
  String get gifPicker_failedLoad => 'Failed to load GIFs';

  @override
  String get gifPicker_failedSearch => 'Failed to search GIFs';

  @override
  String get gifPicker_noInternet => 'No internet connection';

  @override
  String get debugLog_appTitle => 'App Debug Log';

  @override
  String get debugLog_bleTitle => 'BLE Debug Log';

  @override
  String get debugLog_copyLog => 'Copy log';

  @override
  String get debugLog_clearLog => 'Clear log';

  @override
  String get debugLog_copied => 'Debug log copied';

  @override
  String get debugLog_bleCopied => 'BLE log copied';

  @override
  String get debugLog_noEntries => 'No debug logs yet';

  @override
  String get debugLog_enableInSettings =>
      'Enable app debug logging in settings';

  @override
  String get debugLog_frames => 'Frames';

  @override
  String get debugLog_rawLogRx => 'Raw Log-RX';

  @override
  String get debugLog_noBleActivity => 'No BLE activity yet';

  @override
  String debugFrame_length(int count) {
    return 'Frame Length: $count bytes';
  }

  @override
  String debugFrame_command(String value) {
    return 'Command: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Text Message Frame:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Destination PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Timestamp: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flags: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Text Type: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Plain';

  @override
  String debugFrame_text(String text) {
    return '- Text: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hex Dump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hops',
      one: 'hop',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Remove path';

  @override
  String get chat_noPathHistoryYet =>
      'No path history yet.\nSend a message to discover paths.';

  @override
  String get chat_pathCleared =>
      'Path cleared. Next message will rediscover route.';

  @override
  String get chat_fullPath => 'Full Path';

  @override
  String get routing_title => 'Routing';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Manual';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeAutoHint =>
      'Picks the best known path automatically, flooding when none is known.';

  @override
  String get routing_modeFloodHint =>
      'Broadcasts through every repeater. Most reliable, but uses more airtime.';

  @override
  String get routing_modeManualHint =>
      'Always sends along the exact path you set.';

  @override
  String get routing_modeDirectHint =>
      'Always sends straight to this contact with no repeater hops. Use it when they are in radio range.';

  @override
  String get routing_currentRoute => 'Current route';

  @override
  String get routing_directNoHops => 'Direct — no repeater hops';

  @override
  String get routing_noPathYet =>
      'No path yet. The next message floods until a route is discovered.';

  @override
  String get routing_floodBroadcast => 'Broadcast through every repeater';

  @override
  String get routing_editPath => 'Edit path';

  @override
  String get routing_forgetPath => 'Forget path';

  @override
  String get routing_knownPaths => 'Known paths';

  @override
  String get routing_knownPathsHint => 'Tap a path to switch to it.';

  @override
  String get routing_inUse => 'In use';

  @override
  String get routing_qualityStrong => 'Strong first hop';

  @override
  String get routing_qualityGood => 'Good first hop';

  @override
  String get routing_qualityFair => 'Fair first hop';

  @override
  String get routing_qualityWorked => 'Has delivered';

  @override
  String get routing_qualityFlood => 'Heard via flood';

  @override
  String get routing_qualityUntested => 'Untested';

  @override
  String routing_lastWorked(String when) {
    return 'worked $when';
  }

  @override
  String get routing_neverWorked => 'never confirmed';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes delivered, $failures failed';
  }

  @override
  String get routing_floodDelivery => 'Flood delivery';

  @override
  String get pathEditor_title => 'Build Path';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count of 64 hops';
  }

  @override
  String get pathEditor_noHops =>
      'No hops yet. Tap repeaters below to add them in order, or save with no hops to send direct.';

  @override
  String get pathEditor_addHops => 'Add hops in order';

  @override
  String get pathEditor_searchRepeaters => 'Search name or hash';

  @override
  String get pathEditor_advancedHex => 'Advanced: raw hex path';

  @override
  String get pathEditor_hexLabel => 'Hex prefixes';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count hex characters per hop, separated by commas';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Invalid: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximum 64 hops';

  @override
  String get pathEditor_usePath => 'Use this path';

  @override
  String get pathEditor_removeHop => 'Remove hop';

  @override
  String get pathEditor_unknownHop => 'Unknown repeater';

  @override
  String get chat_pathSavedLocally => 'Saved locally. Connect to sync.';

  @override
  String get chat_pathDeviceConfirmed => 'Device confirmed.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Device not confirmed yet.';

  @override
  String get chat_type => 'Type';

  @override
  String get chat_path => 'Path';

  @override
  String get chat_viewPathOnMap => 'View path on map';

  @override
  String get chat_publicKey => 'Public Key';

  @override
  String get chat_floodForced => 'Flood (forced)';

  @override
  String get chat_directForced => 'Direct (forced)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hops',
      one: 'hop',
    );
    return '$count $_temp0 (forced)';
  }

  @override
  String get chat_floodAuto => 'Flood (auto)';

  @override
  String get chat_direct => 'Direct';

  @override
  String get chat_poiShared => 'POI Shared';

  @override
  String get contactShare_headerOutgoing => 'You shared a contact';

  @override
  String get contactShare_headerIncoming => 'Shared a contact';

  @override
  String get contactShare_add => 'Add contact';

  @override
  String get contactShare_adding => 'Adding contact...';

  @override
  String get contactShare_saved => 'Saved';

  @override
  String get contactShare_addAgain => 'Add again';

  @override
  String get contactShare_isYou => 'This is you';

  @override
  String get contactShare_shareAction => 'Share contact';

  @override
  String get contactShare_pickerTitle => 'Share a contact';

  @override
  String get contactShare_myContact => 'My contact';

  @override
  String get contactShare_searchHint => 'Search contacts';

  @override
  String get contactShare_noContacts => 'No contacts found';

  @override
  String contactShare_preview(String name) {
    return 'Shared contact: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Shared a contact: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Unread: $count';
  }

  @override
  String get chat_markAsUnread => 'Mark as Unread';

  @override
  String get chat_newMessages => 'New messages';

  @override
  String get chat_today => 'Today';

  @override
  String get chat_yesterday => 'Yesterday';

  @override
  String get chat_openLink => 'Open Link?';

  @override
  String get chat_openLinkConfirmation =>
      'Do you want to open this link in your browser?';

  @override
  String get chat_open => 'Open';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Could not open link: $url';
  }

  @override
  String get chat_invalidLink => 'Invalid link format';

  @override
  String get map_title => 'Node Map';

  @override
  String get map_searchHint => 'Search node name or ID';

  @override
  String get map_activity => 'Activity';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Recent';

  @override
  String get map_stale => 'Stale';

  @override
  String get map_visible => 'Visible';

  @override
  String get map_hidden => 'Hidden';

  @override
  String get map_centerOnNode => 'Center on node';

  @override
  String get map_centerOnMe => 'Center on my location';

  @override
  String get map_details => 'Details';

  @override
  String map_contactRemoved(String name) {
    return '$name removed from contacts';
  }

  @override
  String get map_noGps => 'No GPS';

  @override
  String get map_noResults => 'No matching nodes';

  @override
  String get map_lineOfSight => 'Line of Sight';

  @override
  String get map_losScreenTitle => 'Line of Sight';

  @override
  String get map_noNodesWithLocation => 'No nodes with location data';

  @override
  String get map_noNodesLocationHint =>
      'No nodes with a recent location. Widen the time filter, or set your own location in Settings.';

  @override
  String get map_nodesNeedGps =>
      'Nodes need to share their GPS coordinates\nto appear on the map';

  @override
  String map_nodesCount(int count) {
    return 'Nodes: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pins: $count';
  }

  @override
  String get map_chat => 'Chat';

  @override
  String get map_repeater => 'Repeater';

  @override
  String get map_room => 'Room';

  @override
  String get map_sensor => 'Sensor';

  @override
  String get map_pinDm => 'Pin (DM)';

  @override
  String get map_pinPrivate => 'Pin (Private)';

  @override
  String get map_pinPublic => 'Pin (Public)';

  @override
  String get map_lastSeen => 'Last Seen';

  @override
  String get map_from => 'From';

  @override
  String get map_source => 'Source';

  @override
  String get map_flags => 'Flags';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Path';

  @override
  String get map_location => 'Location';

  @override
  String get map_estLocation => 'Est. Location';

  @override
  String get map_publicKey => 'Public Key';

  @override
  String get map_publicKeyPrefixHint => 'e.g. ab12';

  @override
  String get map_shareMarkerHere => 'Share marker here';

  @override
  String get map_setAsMyLocation => 'Set as my location';

  @override
  String get map_pinLabel => 'Pin label';

  @override
  String get map_label => 'Label';

  @override
  String get map_labelUpdateHint =>
      'Using the same label as before will update the marker for MeshCore Open recipients.';

  @override
  String get map_pointOfInterest => 'Point of interest';

  @override
  String get map_sendToContact => 'Send to contact';

  @override
  String get map_sendToChannel => 'Send to channel';

  @override
  String get map_noChannelsAvailable => 'No channels available';

  @override
  String get map_publicLocationShare => 'Public location share';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'You are about to share a location in $channelLabel. This channel is public and anyone with the PSK can see it.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Connect to a device to share markers';

  @override
  String get map_filterNodes => 'Filter Nodes';

  @override
  String get map_nodeTypes => 'Node Types';

  @override
  String get map_chatNodes => 'Chat Nodes';

  @override
  String get map_repeaters => 'Repeaters';

  @override
  String get map_otherNodes => 'Other Nodes';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Repeater Key Overlaps';

  @override
  String get map_keyPrefix => 'Key Prefix';

  @override
  String get map_filterByKeyPrefix => 'Filter by key prefix';

  @override
  String get map_publicKeyPrefix => 'Public key prefix';

  @override
  String get map_markers => 'Markers';

  @override
  String get map_showSharedMarkers => 'Show shared markers';

  @override
  String get map_showGuessedLocations => 'Show guessed node locations';

  @override
  String get map_clusterNodes => 'Group nearby nodes';

  @override
  String get map_groupChip => 'Group';

  @override
  String get map_clusterNodesSubtitle =>
      'When zoomed out, show nearby nodes as one numbered circle';

  @override
  String get map_showDiscoveryContacts => 'Show Discovery Contacts';

  @override
  String get map_guessedLocation => 'Guessed location';

  @override
  String get map_lastSeenTime => 'Last Seen Time';

  @override
  String get map_sharedPin => 'Shared pin';

  @override
  String get map_sharedAt => 'Shared';

  @override
  String get map_joinRoom => 'Join Room';

  @override
  String get map_manageRepeater => 'Manage Repeater';

  @override
  String get map_manageServer => 'Manage Server';

  @override
  String get map_tapToAdd => 'Tap on nodes to add them to the path.';

  @override
  String get map_runTrace => 'Run path trace';

  @override
  String get map_runTraceWithReturnPath => 'Return back on the same path.';

  @override
  String get map_removeLast => 'Remove Last';

  @override
  String get map_pathTraceCancelled => 'Path trace cancelled.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Tap more nodes to add hops, choose how the trace returns, then tap Run path trace.';

  @override
  String get map_pathTraceModeRoundTrip => 'Round trip';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'The trace goes out through these hops and comes back the same way.';

  @override
  String get map_pathTraceModeAsEntered => 'As entered';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'The trace follows these hops exactly. Add the hops back to you yourself.';

  @override
  String get map_pathTraceViewLast => 'View last result';

  @override
  String get manualTrace_menuItem => 'Path trace by hashes';

  @override
  String get manualTrace_inputLabel => 'Repeater hashes';

  @override
  String manualTrace_helper(String example) {
    return 'Example: $example. Separate with commas or spaces.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Hops ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Unknown node';

  @override
  String get manualTrace_enterHashes => 'Enter hashes';

  @override
  String get manualTrace_run => 'Run path trace';

  @override
  String get manualTrace_notConnected => 'Connect to a radio to run a trace';

  @override
  String get manualTrace_errorInvalidHex =>
      'Only hex characters (0-9, A-F) are allowed';

  @override
  String get manualTrace_errorOddLength =>
      'Each hash needs an even number of hex characters, matching the hop size';

  @override
  String get manualTrace_errorMixedWidths =>
      'All hashes must be the same length';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Hashes must be 1, 2 or 3 bytes (2, 4 or 6 hex characters)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Path is too long (maximum $max bytes)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Too many hops to trace in one request. Remove some hops or choose As entered.';

  @override
  String get mapCache_title => 'Offline Map Cache';

  @override
  String get mapCache_selectAreaFirst => 'Select an area to cache first';

  @override
  String get mapCache_noTilesToDownload => 'No tiles to download for this area';

  @override
  String get mapCache_downloadTilesTitle => 'Download tiles';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Download $count tiles for offline use?';
  }

  @override
  String get mapCache_downloadAction => 'Download';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Cached $count tiles';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Cached $downloaded tiles ($failed failed)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Clear offline cache';

  @override
  String get mapCache_clearOfflineCachePrompt => 'Remove all cached map tiles?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline cache cleared';

  @override
  String get mapCache_noAreaSelected => 'No area selected';

  @override
  String get mapCache_cacheArea => 'Cache Area';

  @override
  String get mapCache_useCurrentView => 'Use Current View';

  @override
  String get mapCache_zoomRange => 'Zoom Range';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Estimated tiles: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Downloaded $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Download Tiles';

  @override
  String get mapCache_clearCacheButton => 'Clear Cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Failed downloads: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Cached tiles';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Cached tile summary';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Offline bulk downloads are disabled for $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Offline bulk downloads are disabled for $source in this app configuration.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Source: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Cached tiles for source: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Cached in selected area/zoom: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Approx cache size: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, S $south, E $east, W $west';
  }

  @override
  String get time_justNow => 'Just now';

  @override
  String time_minutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String time_daysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String get time_hour => 'hour';

  @override
  String get time_hours => 'hours';

  @override
  String get time_day => 'day';

  @override
  String get time_days => 'days';

  @override
  String get time_week => 'week';

  @override
  String get time_weeks => 'weeks';

  @override
  String get time_month => 'month';

  @override
  String get time_months => 'months';

  @override
  String get time_minutes => 'minutes';

  @override
  String get time_allTime => 'All Time';

  @override
  String get dialog_disconnect => 'Disconnect';

  @override
  String get dialog_disconnectConfirm =>
      'Are you sure you want to disconnect from this device?';

  @override
  String get login_repeaterLogin => 'Repeater Login';

  @override
  String get login_roomLogin => 'Room Server Login';

  @override
  String get login_password => 'Password';

  @override
  String get login_enterPassword => 'Enter password';

  @override
  String get login_showPassword => 'Show password';

  @override
  String get login_hidePassword => 'Hide password';

  @override
  String get login_savePassword => 'Save password';

  @override
  String get login_savePasswordSubtitle =>
      'Password will be saved on this device';

  @override
  String get login_repeaterDescription =>
      'The admin password unlocks settings and the CLI. A guest password (or blank) shows status only.';

  @override
  String get login_roomDescription =>
      'Enter the room password for guest or admin access.';

  @override
  String get login_advanced => 'Advanced';

  @override
  String get login_routing => 'Routing';

  @override
  String get login_routingMode => 'Routing mode';

  @override
  String get login_autoUseSavedPath => 'Auto (use saved path)';

  @override
  String get login_forceFloodMode => 'Force Flood Mode';

  @override
  String get login_managePaths => 'Manage Paths';

  @override
  String get login_login => 'Login';

  @override
  String login_attempt(int current, int max) {
    return 'Attempt $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Login failed: $error';
  }

  @override
  String get login_failedMessage =>
      'Login failed. Either the password is incorrect or the repeater is unreachable.';

  @override
  String get common_reload => 'Reload';

  @override
  String get common_clear => 'Clear';

  @override
  String get common_reset => 'Reset';

  @override
  String get common_clearSearch => 'Clear search';

  @override
  String get path_currentPathLabel => 'Current path';

  @override
  String get path_noRepeatersFound => 'No repeaters or room servers found.';

  @override
  String get repeater_management => 'Repeater Management';

  @override
  String get room_management => 'Room Server Management';

  @override
  String get repeater_guest => 'Repeater Information';

  @override
  String get room_guest => 'Room Server Information';

  @override
  String get repeater_managementTools => 'Management Tools';

  @override
  String get repeater_guestTools => 'Guest Tools';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GUEST';

  @override
  String get repeater_status => 'Status';

  @override
  String get repeater_statusSubtitle =>
      'View repeater status, stats, and neighbors';

  @override
  String get repeater_telemetry => 'Telemetry';

  @override
  String get repeater_telemetrySubtitle =>
      'View telemetry of sensors and system stats';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Send commands to the repeater';

  @override
  String get repeater_neighbors => 'Neighbors';

  @override
  String get repeater_neighborsSubtitle => 'View zero hop neighbors.';

  @override
  String get repeater_settings => 'Settings';

  @override
  String get repeater_settingsSubtitle => 'Configure repeater parameters';

  @override
  String get repeater_clockSyncAfterLogin => 'Clock sync after login';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Default follows Repeaters and Rooms in App Settings. On and Off apply only to this repeater.';

  @override
  String get repeater_clockSyncDefault => 'Default';

  @override
  String get repeater_clockSyncOn => 'On';

  @override
  String get repeater_clockSyncOff => 'Off';

  @override
  String get repeater_statusTitle => 'Repeater Status';

  @override
  String get repeater_routingMode => 'Routing mode';

  @override
  String get repeater_refresh => 'Refresh';

  @override
  String get repeater_statusRequestTimeout => 'Status request timed out.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Error loading status: $error';
  }

  @override
  String get repeater_systemInformation => 'System Information';

  @override
  String get repeater_battery => 'Battery';

  @override
  String get repeater_clockAtLogin => 'Clock (at login)';

  @override
  String get repeater_uptime => 'Uptime';

  @override
  String get repeater_queueLength => 'Queue Length';

  @override
  String get repeater_debugFlags => 'Debug Flags';

  @override
  String get repeater_radioStatistics => 'Radio Statistics';

  @override
  String get repeater_lastRssi => 'Last RSSI';

  @override
  String get repeater_lastSnr => 'Last SNR';

  @override
  String get repeater_noiseFloor => 'Noise Floor';

  @override
  String get repeater_txAirtime => 'TX Airtime';

  @override
  String get repeater_rxAirtime => 'RX Airtime';

  @override
  String get repeater_chanUtil => 'Channel Utilization';

  @override
  String get repeater_packetStatistics => 'Packet Statistics';

  @override
  String get repeater_sent => 'Sent';

  @override
  String get repeater_received => 'Received';

  @override
  String get repeater_duplicates => 'Duplicates';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days days ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Total: $total';
  }

  @override
  String get repeater_settingsTitle => 'Repeater Settings';

  @override
  String get repeater_basicSettings => 'Basic Settings';

  @override
  String get repeater_repeaterName => 'Repeater Name';

  @override
  String get repeater_repeaterNameHelper => 'Display name for this repeater';

  @override
  String get repeater_adminPassword => 'Admin Password';

  @override
  String get repeater_adminPasswordHelper => 'Full access password';

  @override
  String get repeater_guestPassword => 'Guest Password';

  @override
  String get repeater_guestPasswordHelper => 'Read-only access password';

  @override
  String get repeater_radioSettings => 'Radio Settings';

  @override
  String get repeater_frequencyMhz => 'Frequency (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX Power';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Bandwidth';

  @override
  String get repeater_spreadingFactor => 'Spreading Factor';

  @override
  String get repeater_codingRate => 'Coding Rate';

  @override
  String get repeater_locationSettings => 'Location Settings';

  @override
  String get repeater_latitude => 'Latitude';

  @override
  String get repeater_latitudeHelper => 'Decimal degrees (e.g., 37.7749)';

  @override
  String get repeater_longitude => 'Longitude';

  @override
  String get repeater_longitudeHelper => 'Decimal degrees (e.g., -122.4194)';

  @override
  String get repeater_features => 'Features';

  @override
  String get repeater_packetForwarding => 'Packet Forwarding';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Enable repeater to forward packets';

  @override
  String get repeater_guestAccess => 'Guest Access';

  @override
  String get repeater_guestAccessSubtitle => 'Allow read-only guest access';

  @override
  String get repeater_privacyMode => 'Privacy Mode';

  @override
  String get repeater_privacyModeSubtitle =>
      'Hide name/location in advertisements';

  @override
  String get repeater_advertisementSettings => 'Advertisement Settings';

  @override
  String get repeater_localAdvertInterval => 'Local Advertisement Interval';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get repeater_floodAdvertInterval => 'Flood Advertisement Interval';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours hours';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Encrypted Advertisement Interval';

  @override
  String get repeater_dangerZone => 'Danger Zone';

  @override
  String get repeater_rebootRepeater => 'Reboot Repeater';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Restart the repeater device';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Are you sure you want to reboot this repeater?';

  @override
  String get repeater_regenerateIdentityKey => 'Regenerate Identity Key';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Generate new public/private key pair';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'This will generate a new identity for the repeater. Continue?';

  @override
  String get repeater_eraseFileSystem => 'Erase File System';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Format the repeater file system';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'WARNING: This will erase all data on the repeater. This cannot be undone!';

  @override
  String get repeater_eraseSerialOnly =>
      'Erase is only available over serial console.';

  @override
  String repeater_commandSent(String command) {
    return 'Command sent: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Error sending command: $error';
  }

  @override
  String get repeater_confirm => 'Confirm';

  @override
  String get repeater_settingsSaved => 'Settings saved successfully';

  @override
  String get repeater_rxGain => 'Boosted RX gain';

  @override
  String get repeater_rxGainHelper =>
      'Higher sensitivity, more current draw (SX1262/SX1268 only)';

  @override
  String get repeater_multiAcks => 'Multi-ACKs';

  @override
  String get repeater_multiAcksSubtitle =>
      'Acknowledge messages over multiple paths for better delivery';

  @override
  String get repeater_networkHealth => 'Network health';

  @override
  String get repeater_loopDetect => 'Loop detection';

  @override
  String get repeater_loopDetectHelper =>
      'Drop flood packets that look like routing loops';

  @override
  String get repeater_loopDetectOff => 'Off';

  @override
  String get repeater_loopDetectMinimal => 'Minimal';

  @override
  String get repeater_loopDetectModerate => 'Moderate';

  @override
  String get repeater_loopDetectStrict => 'Strict';

  @override
  String get repeater_dutyCycle => 'Duty cycle';

  @override
  String get repeater_dutyCycleHelper => 'Maximum percentage of airtime';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Operator info';

  @override
  String get repeater_ownerInfoHelper => 'Public metadata for this repeater';

  @override
  String get repeater_floodMax => 'Flood max hops';

  @override
  String get repeater_floodMaxHelper =>
      'Maximum hops a flood packet may travel (0-64)';

  @override
  String get repeater_advancedSettings => 'Advanced';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Tuning knobs for experienced operators';

  @override
  String get repeater_pathHashMode => 'ID hash size';

  @override
  String get repeater_pathHashModeHelper =>
      'Size of this repeater\'s ID in the paths of adverts it sends: 1 byte (256 IDs, up to 64 hops), 2 bytes (65K IDs, up to 32 hops), 3 bytes (16M IDs, up to 21 hops). Does not affect forwarding; v1.14+ repeaters forward all sizes, but older firmware drops packets with 2- or 3-byte IDs.';

  @override
  String get repeater_keySettings => 'Change Identity Keys';

  @override
  String get repeater_keySettingsSubtitle =>
      'Change the public/private keypair';

  @override
  String get repeater_prvKey => 'Private key';

  @override
  String get repeater_prvKeyHelper =>
      'A new private key for the repeater, a 128-character hex string.';

  @override
  String get repeater_generatePrvKey => 'Generate a random keypair';

  @override
  String get repeater_stopGeneratingPrvKey => 'Interrupt search for keypair';

  @override
  String get repeater_pubKey => 'Public key';

  @override
  String get repeater_pubKeyHelper =>
      'This is the public key that goes with the generated private key. You can\'t set this directly.';

  @override
  String get repeater_pubKeyPrefix => 'Desired prefix';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Find a public key that starts with these hex digits. Expected tries needed: $tries.';
  }

  @override
  String get repeater_txDelay => 'Flood TX delay';

  @override
  String get repeater_txDelayHelper =>
      'Retransmit spacing for flood traffic, as a multiplier of the packet\'s airtime (0-2, default 0.5). Higher = fewer collisions but slower delivery.';

  @override
  String get repeater_directTxDelay => 'Direct TX delay';

  @override
  String get repeater_directTxDelayHelper =>
      'Retransmit spacing for direct (non-flood) traffic, as a multiplier of the packet\'s airtime (0-2, default 0.3).';

  @override
  String get repeater_intThresh => 'Interference threshold';

  @override
  String get repeater_intThreshHelper =>
      'Threshold passed to the radio\'s noise-floor calibration so it rejects interference above this level. 0 disables — only raise if you see RX errors in a noisy band.';

  @override
  String get repeater_agcResetInterval => 'AGC reset interval';

  @override
  String get repeater_agcResetIntervalHelper =>
      'How often to reset the radio\'s automatic gain control to recover from a stuck gain state. Seconds, snapped down to a multiple of 4. 0 disables periodic resets.';

  @override
  String get repeater_actionsTitle => 'Actions';

  @override
  String get repeater_sendAdvert => 'Send flood advert';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Broadcast a flood advert through the network';

  @override
  String get repeater_sendAdvertZeroHop => 'Send zero-hop advert';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Broadcast a one-hop advert (no relays)';

  @override
  String get repeater_clockSync => 'Sync clock now';

  @override
  String get repeater_clockSyncSubtitle =>
      'Push your phone\'s time to the repeater';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action succeeded';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action failed: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Settings saved — reboot the repeater to apply';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Some settings failed: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Error saving settings: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Refresh Radio Settings';

  @override
  String get repeater_refreshPrivacyMode => 'Refresh Privacy Mode';

  @override
  String get repeater_refreshAll => 'Refresh all';

  @override
  String get repeater_settingsNotLoaded =>
      'Settings haven\'t been loaded from this repeater yet.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Some settings could not be loaded. Use the refresh buttons to retry.';

  @override
  String repeater_refreshed(String label) {
    return '$label refreshed';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Error refreshing $label';
  }

  @override
  String get repeater_cliTitle => 'Repeater CLI';

  @override
  String get repeater_debugNextCommand => 'Debug Next Command';

  @override
  String get repeater_commandHelp => 'Command Help';

  @override
  String get repeater_clearHistory => 'Clear History';

  @override
  String get repeater_noCommandsSent => 'No commands sent yet';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Type a command below or use quick commands';

  @override
  String get repeater_enterCommandHint => 'Enter command...';

  @override
  String get repeater_previousCommand => 'Previous command';

  @override
  String get repeater_nextCommand => 'Next command';

  @override
  String get repeater_enterCommandFirst => 'Enter a command first';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI Command Frame';

  @override
  String repeater_cliCommandError(String error) {
    return 'Error: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Get Name';

  @override
  String get repeater_cliQuickGetRadio => 'Get Radio';

  @override
  String get repeater_cliQuickGetTx => 'Get TX';

  @override
  String get repeater_cliQuickNeighbors => 'Neighbors';

  @override
  String get repeater_cliQuickVersion => 'Version';

  @override
  String get repeater_cliQuickAdvertise => 'Advertise';

  @override
  String get repeater_cliQuickClock => 'Clock';

  @override
  String get repeater_cliQuickClockSync => 'Clock Sync';

  @override
  String get repeater_cliQuickDiscovery => 'Discover Neighbors';

  @override
  String get repeater_cliHelpAdvert => 'Sends an advertisement packet';

  @override
  String get repeater_cliHelpReboot =>
      'Reboots the device. (note, you\'ll prob get \'Timeout\' which is normal)';

  @override
  String get repeater_cliHelpClock =>
      'Displays current time per device\'s clock.';

  @override
  String get repeater_cliHelpPassword =>
      'Sets a new admin password for the device.';

  @override
  String get repeater_cliHelpVersion =>
      'Shows the device version and firmware build date.';

  @override
  String get repeater_cliHelpClearStats =>
      'Resets various stats counters to zero.';

  @override
  String get repeater_cliHelpSetAf => 'Sets the air-time-factor.';

  @override
  String get repeater_cliHelpSetTx =>
      'Sets LoRa transmit power in dBm. (reboot to apply)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Enables or disables the repeater role for this node.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Room server) If \'on\', allows login without the room password. Read-only, can\'t post to the room.';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Sets the maximum number of hops of inbound flood packet (if >= max, packet is not forwarded)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Sets the Interference Threshold (in DB). Default is 14. Set to 0 to disable channel interference detection.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Sets the interval to reset the Auto Gain Controller. Set to 0 to disable.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Enables or disables the \'double ACKs\' feature.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Sets the timer interval in minutes to send a local (zero-hop) advertisement packet. Set to 0 to disable.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Sets the timer interval in hours to send a flood advertisement packet. Set to 0 to disable.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Sets/updates the guest password. (for repeaters, guest logins can send the \"Get Stats\" request)';

  @override
  String get repeater_cliHelpSetName => 'Sets the advertisement name.';

  @override
  String get repeater_cliHelpSetLat =>
      'Sets the advertisement map latitude. (decimal degrees)';

  @override
  String get repeater_cliHelpSetLon =>
      'Sets the advertisement map longitude. (decimal degrees)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Sets completely new radio params, and saves to preferences. Requires a \"reboot\" command to apply.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Sets (experimental) base (must be > 1 for effect) for applying slight delay to received packets, based on signal strength/score. Set to 0 to disable.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Sets a factor multiplied with time-on-air for a flood-mode packet and with a randomized slot system, to delay its forwarding. (to decrease likelihood of collisions)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Same as txdelay, but for applying a random delay to the forwarding of direct-mode packets.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Enable/Disable bridge.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Set delay before retransmitting packets.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Choose wether the bridge will retransmit received packets or transmitted packets.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Set serial link baudrate for rs232 bridges.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Set bridge secret for espnow bridges.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Sets custom factor to adjust reported battery voltage (only supported on select boards).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Sets temporary radio params for the given number of minutes, reverting to original radio params afterward. (does NOT save to preferences).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifies the ACL. Removes matching entry (by pubkey prefix) if \"permissions\" is zero. Adds new entry if pubkey-hex is full length and is not currently in ACL. Updates entry by matching pubkey prefix. Permission bits vary per firmware role, but low 2 bits are: 0 (Guest), 1 (Read only), 2 (Read write), 3 (Admin)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Gets bridge type none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Starts packet logging to file system.';

  @override
  String get repeater_cliHelpLogStop => 'Stops packet logging to file system.';

  @override
  String get repeater_cliHelpLogErase =>
      'Erases the packet logs from file system.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Shows a list of other repeater nodes heard via zero-hop adverts. Each line is id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Removes first matching entry (by pubkey prefix (hex)), from neighbors list.';

  @override
  String get repeater_cliHelpRegion =>
      '(serial only) Lists all defined regions and current flood permissions.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'NOTE: this is a special multi-command invocation. Each subsequent command is a region name (indented with spaces to indicate parent hierarchy, with one space at minimum). Terminated by sending a blank line/command.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Searches for region with given name prefix (or \"*\" for the global scope). Replies with \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Adds or updates a region definition with given name.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Removes a region definition with given name. (must match exactly, and have no child regions)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Sets the \'F\'lood permission for the given region. (\'*\' for the global/legacy scope)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Removes the \'F\'lood permission for the given region. (NOTE: at this stage NOT advised to use this on the global/legacy scope!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Replies with the current \'home\' region. (Note applied anywhere yet, reserved for future)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Sets the \'home\' region.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Persists the region list/map to storage.';

  @override
  String get repeater_cliHelpGps =>
      'Gives status of gps. When gps is off, it replies only off, if on it replies with on, status, fix, sat count';

  @override
  String get repeater_cliHelpGpsOnOff => 'Toggles gps power state.';

  @override
  String get repeater_cliHelpGpsSync => 'Syncs node time with gps clock.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Sets node\'s position to gps coordinates and save preferences.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Gives location advert configuration of the node:\n- none: don\'t include location in adverts\n- share: share gps location (from SensorManager)\n- prefs: advert the location stored in preferences';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Sets location advert configuration.';

  @override
  String get repeater_commandsListTitle => 'Commands List';

  @override
  String get repeater_commandsListNote =>
      'NOTE: for the various \"set ...\" commands, there is also a \"get ...\" command.';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Invalid frequency (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 to 30 dBm';

  @override
  String get repeater_recvErrors => 'Receive Errors';

  @override
  String get room_postsStored => 'Posts';

  @override
  String get room_postsPushed => 'Posts Pushed';

  @override
  String get repeater_cliRegionLoadActive =>
      'Region load mode: send one region name per line, indented with spaces under its parent (add F after the name to allow flood). Lines get no reply. Send an empty line to finish, then \"region save\" to keep the result.';

  @override
  String get repeater_cliRegionLoadHint => 'Region line, or empty to finish';

  @override
  String get repeater_cliRegionLoadEnd => '(end of region load)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Defines a chain of regions in one command: each name is added under the previous one; \"name,parent\" adds the name, then continues under the given parent. Replies with the region list.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Sets the maximum hop count for forwarding flood packets that have no region scope (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Sets the maximum hop count for forwarding flood adverts (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Shows the maximum hop count for unscoped flood packets.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Shows the maximum hop count for flood adverts.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Toggles the LoRa front-end module\'s RX gain (LNA). Boards without one reply \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Toggles the LoRa front-end module\'s TX gain (PA). Boards without one reply \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Shows whether the LoRa front-end module\'s RX gain is on.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Shows whether the LoRa front-end module\'s TX gain is on.';

  @override
  String get repeater_bridgeNote =>
      'Only available on firmware built with a bridge (RS232 or ESP-NOW).';

  @override
  String get repeater_general => 'General';

  @override
  String get repeater_settingsCategory => 'Settings';

  @override
  String get repeater_bridge => 'Bridge';

  @override
  String get repeater_logging => 'Logging';

  @override
  String get repeater_neighborsRepeaterOnly => 'Neighbors (Repeater only)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Region Management (Repeater only)';

  @override
  String get repeater_regionNote =>
      'Region commands have been introduced to manage region definitions and permissions.';

  @override
  String get repeater_gpsManagement => 'GPS Management';

  @override
  String get repeater_gpsNote =>
      'gps command has been introduced to manage location related topics.';

  @override
  String get repeater_getCategory => 'Get Values';

  @override
  String get repeater_powerMgmt => 'Power Management';

  @override
  String get repeater_sensors => 'Sensors';

  @override
  String get repeater_cliHelpPowerOff =>
      'Powers the device off. (no response expected)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Resets the clock to a known epoch and reboots the device.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Sends a zero-hop advertisement (immediate neighbors only).';

  @override
  String get repeater_cliHelpStartOta =>
      'Starts an over-the-air firmware update on supported boards.';

  @override
  String get repeater_cliHelpTime =>
      'Sets the device clock to the given Unix epoch seconds. Clock cannot move backwards.';

  @override
  String get repeater_cliHelpBoard =>
      'Shows the board manufacturer / hardware identifier.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Sends a node-discovery request to nearby neighbors. (Repeater only)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Shows whether powersaving mode is on or off.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Enables or disables powersaving mode (where supported).';

  @override
  String get repeater_cliHelpErase =>
      '(Serial only) Formats the device file system. Wipes all settings and contacts.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Sets the maximum allowed transmit duty cycle as a percentage (1-100). Internally adjusts the airtime factor.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Replaces the device identity private key. Reboot required to apply. Generates a new public key.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(SX126x only) Toggles boosted RX gain for improved sensitivity at higher current draw.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Sets the owner contact info string included in adverts. Use \'|\' for newlines.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Sets the node ID size used in this repeater\'s adverts: 0 = 1 byte (up to 64 hops), 1 = 2 bytes (up to 32 hops), 2 = 3 bytes (up to 21 hops). 3 is reserved. Does not affect which sizes are forwarded. Requires firmware v1.14+.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Sets the routing loop-detection sensitivity: off, minimal, moderate, or strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Serial only) Quickly sets just the frequency. Reboot required. Prefer \"set radio\" for full radio params.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(ESPNow bridge only) Sets the WiFi channel (1-14) used by the bridge.';

  @override
  String get repeater_cliHelpGetName => 'Shows the configured node name.';

  @override
  String get repeater_cliHelpGetRole =>
      'Shows the firmware role (Repeater, Room Server, etc.).';

  @override
  String get repeater_cliHelpGetPublicKey => 'Shows the device public key.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Serial only) Shows the device private key. Treat as a secret.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Shows whether packet forwarding (repeater role) is on or off.';

  @override
  String get repeater_cliHelpGetTx => 'Shows the current TX power in dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Shows the configured radio frequency in MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Shows full radio params: freq, bandwidth, spreading factor, coding rate.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(SX126x only) Shows the RX boosted gain state.';

  @override
  String get repeater_cliHelpGetAf => 'Shows the current airtime factor.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Shows the current allowed duty cycle as a percentage.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Shows the channel interference threshold in dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Shows the AGC reset interval in seconds.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Shows whether double-ACK mode is on (1) or off (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Shows whether guest read-only access is allowed.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Shows the local advertisement interval in minutes.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Shows the flood advertisement interval in hours.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Shows the configured guest password.';

  @override
  String get repeater_cliHelpGetLat => 'Shows the configured latitude.';

  @override
  String get repeater_cliHelpGetLon => 'Shows the configured longitude.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Shows the rxdelay base value.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Shows the flood-mode txdelay factor.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Shows the direct-mode txdelay factor.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Shows the maximum flood hop count.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Shows the owner contact info string.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Shows the node ID size mode used in adverts (0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Shows the loop-detection sensitivity.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Serial only) Lists the access-control entries on a repeater.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Shows whether the bridge is enabled.';

  @override
  String get repeater_cliHelpGetBridgeDelay => 'Shows the bridge delay in ms.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Shows whether the bridge logs RX or TX packets.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(RS232 bridge only) Shows the bridge baud rate.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(ESPNow bridge only) Shows the bridge WiFi channel.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(ESPNow bridge only) Shows the bridge shared secret.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(NRF52 only) Shows the bootloader version.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Shows the ADC multiplier (battery-voltage scaling).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Reports whether the board has power-management support.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Shows the current power source: external or battery.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Shows the most recent reset and shutdown reasons.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Shows the boot-time battery voltage in mV.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Reads a custom sensor setting by key.';

  @override
  String get repeater_cliHelpSensorSet => 'Writes a custom sensor setting.';

  @override
  String get repeater_cliHelpSensorList =>
      'Lists all custom sensor settings, paginated from optional start index.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Shows the current default region scope.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Sets the default region scope. Use \"<null>\" to clear.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Lists regions that allow flood traffic.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Lists regions that deny flood traffic.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Serial only) Shows packet-level statistics.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Serial only) Shows radio statistics.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Serial only) Shows core firmware statistics.';

  @override
  String get telemetry_receivedData => 'Received Telemetry Data';

  @override
  String get telemetry_requestTimeout => 'Telemetry request timed out.';

  @override
  String get telemetry_noData => 'No telemetry data available.';

  @override
  String get telemetryProfile_title => 'Telemetry labels';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Labels: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Firmware: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'Firmware not read yet. It is read after an admin login.';

  @override
  String get telemetryProfile_automatic => 'Automatic';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Matches this firmware: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'No profile matches this firmware';

  @override
  String get telemetryProfile_none => 'None';

  @override
  String get telemetryProfile_noneSubtitle => 'Plain channel labels';

  @override
  String get telemetryProfile_empty =>
      'No label profiles yet: Open file or Paste JSON';

  @override
  String get telemetryProfile_importFile => 'Open file';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Could not import: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Save file';

  @override
  String telemetryProfile_saved(String file) {
    return 'Saved $file';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Could not save: $error';
  }

  @override
  String get telemetryProfile_import => 'Paste JSON';

  @override
  String get telemetryProfile_importHint =>
      'Paste a telemetry label profile (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return 'Imported $name';
  }

  @override
  String get telemetryProfile_export => 'Copy JSON';

  @override
  String telemetryProfile_exported(String name) {
    return '$name copied as JSON';
  }

  @override
  String get telemetryProfile_importedTag => 'Imported';

  @override
  String get telemetryProfile_remove => 'Remove imported profile';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (sensor sent $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Channel $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Battery';

  @override
  String get telemetry_voltageLabel => 'Voltage';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU Temperature';

  @override
  String get telemetry_temperatureLabel => 'Temperature';

  @override
  String get telemetry_currentLabel => 'Current';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / ${volts}V';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '${volts}V';
  }

  @override
  String telemetry_currentValue(String amps) {
    return '${amps}A';
  }

  @override
  String telemetry_temperatureValue(String celsius, String fahrenheit) {
    return '$celsius°C / $fahrenheit°F';
  }

  @override
  String get telemetry_digitalInputLabel => 'Digital Input';

  @override
  String get telemetry_digitalOutputLabel => 'Digital Output';

  @override
  String get telemetry_analogInputLabel => 'Analog Input';

  @override
  String get telemetry_analogOutputLabel => 'Analog Output';

  @override
  String get telemetry_genericLabel => 'Generic Sensor';

  @override
  String get telemetry_luminosityLabel => 'Luminosity';

  @override
  String get telemetry_presenceLabel => 'Presence';

  @override
  String get telemetry_humidityLabel => 'Humidity';

  @override
  String get telemetry_accelerometerLabel => 'Accelerometer';

  @override
  String get telemetry_pressureLabel => 'Pressure';

  @override
  String get telemetry_altitudeLabel => 'Altitude';

  @override
  String get telemetry_frequencyLabel => 'Frequency';

  @override
  String get telemetry_percentageLabel => 'Percentage';

  @override
  String get telemetry_concentrationLabel => 'Concentration';

  @override
  String get telemetry_powerLabel => 'Power';

  @override
  String get telemetry_distanceLabel => 'Distance';

  @override
  String get telemetry_energyLabel => 'Energy';

  @override
  String get telemetry_directionLabel => 'Direction';

  @override
  String get telemetry_timeLabel => 'Time';

  @override
  String get telemetry_gyrometerLabel => 'Gyrometer';

  @override
  String get telemetry_colourLabel => 'Colour';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Switch';

  @override
  String get telemetry_polylineLabel => 'Polyline';

  @override
  String telemetry_altitudeValue(String meters) {
    return '$meters m';
  }

  @override
  String telemetry_frequencyValue(String hertz) {
    return '$hertz Hz';
  }

  @override
  String telemetry_pressureValue(String hpa) {
    return '$hpa hPa';
  }

  @override
  String telemetry_luminosityValue(String lux) {
    return '$lux lx';
  }

  @override
  String telemetry_powerValue(String watts) {
    return '$watts W';
  }

  @override
  String telemetry_distanceValue(String meters) {
    return '$meters m';
  }

  @override
  String telemetry_energyValue(String kilowattHours) {
    return '$kilowattHours kWh';
  }

  @override
  String telemetry_directionValue(String degrees) {
    return '$degrees°';
  }

  @override
  String telemetry_concentrationValue(String ppm) {
    return '$ppm ppm';
  }

  @override
  String telemetry_percentageValue(String percent) {
    return '$percent%';
  }

  @override
  String telemetry_analogValue(String value) {
    return '$value';
  }

  @override
  String get telemetry_error => 'Unable to retrieve data';

  @override
  String get neighbors_receivedData => 'Received Neighbors Data';

  @override
  String get neighbors_requestTimedOut => 'Neighbors request timed out.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Error loading neighbors: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Repeaters Neighbors';

  @override
  String get neighbors_noData => 'No neighbors data available.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Unknown $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Heard: $time ago';
  }

  @override
  String get neighbors_tabList => 'List';

  @override
  String get neighbors_tabMap => 'Map';

  @override
  String get neighbors_discoverTooltip => 'Send discovery request';

  @override
  String get neighbors_discoverySent =>
      'Discovery request sent to the repeater.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Discovery failed: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Erase all neighbors';

  @override
  String get neighbors_eraseConfirm =>
      'This removes every neighbor from the repeater. They will reappear as adverts are heard.';

  @override
  String get neighbors_erased => 'All neighbors erased.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Failed to erase neighbors: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$fetched of $total fetched';
  }

  @override
  String get neighbors_retryRemaining => 'Retry remaining';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'No neighbors have a location to map.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '$count neighbors without location hidden.';
  }

  @override
  String get channelPath_title => 'Packet Path';

  @override
  String get channelPath_viewMap => 'View map';

  @override
  String get channelPath_otherObservedPaths => 'Other Observed Paths';

  @override
  String get channelPath_repeaterHops => 'Repeater Hops';

  @override
  String get channelPath_noHopDetails =>
      'Hop details are not provided for this packet.';

  @override
  String get channelPath_tooLongForRoute =>
      'This message was too long for the radio to report its route.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Loading repeater locations from the online map...';

  @override
  String get channelPath_messageDetails => 'Message Details';

  @override
  String get channelPath_senderLabel => 'Sender';

  @override
  String get channelPath_timeLabel => 'Time';

  @override
  String get channelPath_repeatsLabel => 'Repeats';

  @override
  String channelPath_pathLabel(int index) {
    return 'Path $index';
  }

  @override
  String get channelPath_observedLabel => 'Observed';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Observed path $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'No location data';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Unknown';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Direct';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 of $total hops';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed of $total hops';
  }

  @override
  String get channelPath_mapTitle => 'Path Map';

  @override
  String get channelPath_noRepeaterLocations =>
      'No repeater locations available for this path.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Path $index (Primary)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Path';

  @override
  String get channelPath_observedPathHeader => 'Observed Path';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'No hop details available for this packet.';

  @override
  String get channelPath_unknownRepeater => 'Unknown Repeater';

  @override
  String get community_title => 'Community';

  @override
  String get community_create => 'Create Community';

  @override
  String get community_createDesc =>
      'Create a new community and share via QR code.';

  @override
  String get community_join => 'Join';

  @override
  String get community_joinTitle => 'Join Community';

  @override
  String community_joinConfirmation(String name) {
    return 'Do you want to join the community \"$name\"?';
  }

  @override
  String get community_scanQr => 'Scan Community QR';

  @override
  String get community_scanInstructions =>
      'Point the camera at a community QR code';

  @override
  String get community_showQr => 'Show QR Code';

  @override
  String get community_publicChannel => 'Community Public';

  @override
  String get community_hashtagChannel => 'Community Hashtag';

  @override
  String get community_name => 'Community Name';

  @override
  String get community_enterName => 'Enter community name';

  @override
  String community_created(String name) {
    return 'Community \"$name\" created';
  }

  @override
  String community_joined(String name) {
    return 'Joined community \"$name\"';
  }

  @override
  String get community_qrTitle => 'Share Community';

  @override
  String community_qrInstructions(String name) {
    return 'Scan this QR code to join \"$name\"';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Community hashtag channels are only joinable by members of the community';

  @override
  String get community_invalidQrCode => 'Invalid community QR code';

  @override
  String get community_alreadyMember => 'Already a Member';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'You are already a member of \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Add Community Public Channel';

  @override
  String get community_addPublicChannelHint =>
      'Automatically add the public channel for this community';

  @override
  String get community_noCommunities => 'No communities joined yet';

  @override
  String get community_scanOrCreate =>
      'Scan a QR code or create a community to get started';

  @override
  String get community_manageCommunities => 'Manage Communities';

  @override
  String get community_delete => 'Leave Community';

  @override
  String community_deleteConfirm(String name) {
    return 'Leave \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'This will also delete $count channel(s) and their messages.';
  }

  @override
  String community_deleted(String name) {
    return 'Left community \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Regenerate Secret';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Regenerate the secret key for \"$name\"? All members will need to scan the new QR code to continue communicating.';
  }

  @override
  String get community_regenerate => 'Regenerate';

  @override
  String community_secretRegenerated(String name) {
    return 'Secret regenerated for \"$name\"';
  }

  @override
  String get community_updateSecret => 'Update Secret';

  @override
  String community_secretUpdated(String name) {
    return 'Secret updated for \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scan the new QR code to update the secret for \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Add Community Hashtag';

  @override
  String get community_addHashtagChannelDesc =>
      'Add a hashtag channel for this community';

  @override
  String get community_selectCommunity => 'Select Community';

  @override
  String get community_regularHashtag => 'Regular Hashtag';

  @override
  String get community_regularHashtagDesc => 'Public hashtag (anyone can join)';

  @override
  String get community_communityHashtag => 'Community Hashtag';

  @override
  String get community_communityHashtagDesc => 'Private to community members';

  @override
  String community_forCommunity(String name) {
    return 'For $name';
  }

  @override
  String get listFilter_tooltip => 'Filter and sort';

  @override
  String get listFilter_sortBy => 'Sort by';

  @override
  String get listFilter_latestMessages => 'Latest messages';

  @override
  String get listFilter_heardRecently => 'Heard recently';

  @override
  String get listFilter_az => 'A-Z';

  @override
  String get listFilter_filters => 'Filters';

  @override
  String get listFilter_all => 'All';

  @override
  String get listFilter_favorites => 'Favorites';

  @override
  String get listFilter_addToFavorites => 'Add to favorites';

  @override
  String get listFilter_removeFromFavorites => 'Remove from favorites';

  @override
  String get listFilter_users => 'Users';

  @override
  String get listFilter_repeaters => 'Repeaters';

  @override
  String get listFilter_roomServers => 'Room servers';

  @override
  String get listFilter_unreadOnly => 'Unread only';

  @override
  String get listFilter_newGroup => 'New group';

  @override
  String get pathTrace_you => 'You';

  @override
  String get pathTrace_failed => 'Path trace failed.';

  @override
  String get pathTrace_notAvailable => 'Path trace not available.';

  @override
  String get pathTrace_refreshTooltip => 'Refresh Path Trace.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'One or more of the hops is missing a location!';

  @override
  String get pathTrace_clearTooltip => 'Clear path.';

  @override
  String get losSelectStartEnd => 'Select start and end nodes for LOS.';

  @override
  String losRunFailed(String error) {
    return 'Line-of-sight check failed: $error';
  }

  @override
  String get losClearAllPoints => 'Clear all points';

  @override
  String get losRunToViewElevationProfile =>
      'Run LOS to view elevation profile';

  @override
  String get losMenuTitle => 'LOS Menu';

  @override
  String get losMenuSubtitle => 'Tap nodes or long-press map for custom points';

  @override
  String get losShowDisplayNodes => 'Show display nodes';

  @override
  String get losCustomPoints => 'Custom points';

  @override
  String losCustomPointLabel(int index) {
    return 'Custom $index';
  }

  @override
  String get losPointA => 'Point A';

  @override
  String get losPointB => 'Point B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenna A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenna B: $value $unit';
  }

  @override
  String get losRun => 'Run LOS';

  @override
  String get losNoElevationData => 'No elevation data';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, clear LOS, min clearance $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, blocked by $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: checking...';

  @override
  String get losStatusNoData => 'LOS: no data';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total clear, $blocked blocked, $unknown unknown';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Elevation data unavailable for one or more samples.';

  @override
  String get losErrorInvalidInput =>
      'Invalid points/elevation data for LOS calculation.';

  @override
  String get losRenameCustomPoint => 'Rename custom point';

  @override
  String get losPointName => 'Point name';

  @override
  String get losShowPanelTooltip => 'Show LOS panel';

  @override
  String get losHidePanelTooltip => 'Hide LOS panel';

  @override
  String get losElevationAttribution =>
      'Elevation data: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Radio horizon';

  @override
  String get losLegendLosBeam => 'LOS beam';

  @override
  String get losLegendTerrain => 'Terrain';

  @override
  String get losBlockedSpotsTitle => 'Blocked spots';

  @override
  String get losBlockedSpotsHint =>
      'Tap a blocked spot to highlight it on the map.';

  @override
  String losBlockedSpotChip(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit • $obstruction $heightUnit';
  }

  @override
  String get losSelectedObstructionTitle => 'Selected obstruction';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Blocked by $obstruction $heightUnit, $distanceFromA from A and $distanceFromB from B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frequency';

  @override
  String get losFrequencyInfoTooltip => 'View calculation details';

  @override
  String get losFrequencyDialogTitle => 'Radio horizon calculation';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Starting from k=$baselineK at $baselineFreq MHz, the calculation adjusts the k-factor for the current $frequencyMHz MHz band, which defines the curved radio horizon cap.';
  }

  @override
  String get contacts_pathTrace => 'Path Trace';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Path trace to repeater';

  @override
  String get contacts_repeaterPing => 'Ping repeater';

  @override
  String get contacts_roomPathTrace => 'Path trace to room server';

  @override
  String get contacts_roomPing => 'Ping room server';

  @override
  String get contacts_chatTraceRoute => 'Path trace route';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Trace route to $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Clipboard is empty.';

  @override
  String get contacts_clipboardReadFailed =>
      'Couldn\'t read the clipboard. Allow clipboard access in the browser and try again.';

  @override
  String get contacts_invalidAdvertFormat => 'Invalid contact data';

  @override
  String get contacts_contactImported => 'Contact has been imported.';

  @override
  String get contacts_contactImportFailed => 'Failed to import contact.';

  @override
  String get discoveredContacts_export => 'Export discovered contacts';

  @override
  String get discoveredContacts_import => 'Import discovered contacts';

  @override
  String discoveredContacts_exported(String path) {
    return 'Exported discovered contacts to $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Failed to export discovered contacts: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Imported $count discovered contacts.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'No contacts found in import file.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Imported $imported discovered contacts. Skipped $skipped already known and $invalid unreadable entries.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'The file is not a discovered contacts export.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'The import file is too large (maximum $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Failed to import discovered contacts: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero Hop Advert';

  @override
  String get contacts_floodAdvert => 'Flood Advert';

  @override
  String get contacts_copyAdvertToClipboard => 'Copy Advert to Clipboard';

  @override
  String get contacts_addContactFromClipboard => 'Add Contact from Clipboard';

  @override
  String get contacts_scanQrCode => 'Scan QR Code';

  @override
  String get contacts_scanQrInstructions =>
      'Point the camera at a MeshCore contact QR code';

  @override
  String get contacts_qrFromGallery => 'Scan QR from Gallery';

  @override
  String get contacts_noQrCodeFound =>
      'No QR code found in the selected image.';

  @override
  String get contacts_qrGalleryFailed => 'Could not open the gallery.';

  @override
  String get contacts_ShareContact => 'Copy contact to Clipboard';

  @override
  String get contacts_ShareContactZeroHop => 'Share contact by advert';

  @override
  String get contacts_zeroHopContactAdvertSent => 'Sent contact by advert.';

  @override
  String get contacts_zeroHopContactAdvertFailed => 'Failed to send contact.';

  @override
  String get contacts_contactAdvertCopied => 'Advert copied to Clipboard.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Copying advert to Clipboard failed.';

  @override
  String get notification_activityTitle => 'MeshCore Activity';

  @override
  String get notification_lowBatteryTitle => 'Low battery';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceName battery is at $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messages',
      one: 'message',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'channel messages',
      one: 'channel message',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'new nodes',
      one: 'new node',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'New $contactType discovered';
  }

  @override
  String get notification_receivedNewMessage => 'Received new message';

  @override
  String get notification_sharedLocation => 'Shared a location';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Shared a location: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reacted $emoji';
  }

  @override
  String get notification_sentGif => 'Sent a GIF';

  @override
  String get notification_sentImage => 'Sent an image';

  @override
  String get notification_actionReply => 'Reply';

  @override
  String get notification_actionMarkRead => 'Mark as read';

  @override
  String get notification_actionMuteChannel => 'Mute channel';

  @override
  String get notification_replyHint => 'Message';

  @override
  String get notification_you => 'You';

  @override
  String get notification_replyFailedTitle => 'Reply not sent';

  @override
  String get notification_replyNotConnected =>
      'Not connected to a radio. Reconnect in MeshCore Open and send your reply again.';

  @override
  String get notification_replyTooLong =>
      'Your reply is too long to send from a notification. Send it from MeshCore Open instead.';

  @override
  String get notification_replyUnavailable =>
      'This conversation is no longer on the connected radio.';

  @override
  String get notification_replySendFailed =>
      'Your reply may not have been sent. Check in MeshCore Open and try again.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open isn\'t running. Open it and send your reply again.';

  @override
  String get export_messagesTitle => 'Messages';

  @override
  String get export_messagesDescription =>
      'Bookmarked messages, saved as a Markdown file.';

  @override
  String get export_locationsTitle => 'Contact locations';

  @override
  String get export_locationsDescription =>
      'Contacts with a known location, saved as a GPX file for map apps.';

  @override
  String get settings_exportBookmarks => 'Bookmarks';

  @override
  String get settings_exportBookmarksSuccess => 'Bookmarks exported.';

  @override
  String get settings_exportBookmarksNoBookmarks => 'No bookmarks to export.';

  @override
  String get settings_gpxExportRepeaters => 'Repeaters and Rooms';

  @override
  String get settings_gpxExportContacts => 'Users / Companions';

  @override
  String get settings_gpxExportAll => 'All contacts';

  @override
  String get settings_gpxExportSuccess => 'Successfully exported GPX file.';

  @override
  String get settings_gpxExportNoContacts => 'No contacts to export.';

  @override
  String get settings_gpxExportError => 'There was an error when exporting.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Repeater & room server locations';

  @override
  String get settings_gpxExportChat => 'Companion locations';

  @override
  String get settings_gpxExportAllContacts => 'All contacts locations';

  @override
  String get settings_gpxExportShareText =>
      'Map data exported from meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open GPX map data export';

  @override
  String get snrIndicator_lastSeen => 'Last seen';

  @override
  String get snrIndicator_unknownRepeater => 'Unknown repeater';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'This repeater isn\'t in your contacts yet. Its name, location and options appear once your radio receives its advert.';

  @override
  String get contactsSettings_title => 'Contacts settings';

  @override
  String get contactsSettings_autoAddTitle => 'Auto-add contacts';

  @override
  String get contactsSettings_autoAddDescription =>
      'Add newly heard nodes of these types to the radio\'s contacts. Others can be added later from Discovered Contacts.';

  @override
  String get contactsSettings_otherTitle => 'Contact List Limits';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Users';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Repeaters';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Room servers';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Sensors';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Overwrite oldest';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Replace the oldest non-favorited contact when the radio\'s contact list is full.';

  @override
  String get contactsSettings_hopLimit => 'Hop limit';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (direct only)',
      zero: 'No limit',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'The radio only auto-adds contacts under this many hops. Discovered Contacts still saves them all.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Limit discovered contacts';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'The app sets a $limit entry limit to the discovered contacts list, older contacts are evicted when the limit is reached. Disable to have no limits.';
  }

  @override
  String get discoveredContacts_Title => 'Discovered Contacts';

  @override
  String get discoveredContacts_noMatching => 'No matching contacts';

  @override
  String get discoveredContacts_searchHint => 'Search discovered contacts';

  @override
  String get discoveredContacts_contactAdded => 'Contact added';

  @override
  String get discoveredContacts_addContact => 'Add Contact';

  @override
  String get discoveredContacts_copyContact => 'Copy Contact to clipboard';

  @override
  String get discoveredContacts_deleteContact => 'Delete Discovered Contact';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Delete All Discovered Contacts';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Are you sure you want to delete all discovered contacts?';

  @override
  String get discoveredContacts_scan => 'Scan for nearby nodes';

  @override
  String get discoveredContacts_scanTitle => 'Nearby nodes';

  @override
  String get discoveredContacts_scanExplanation =>
      'Asks nodes within direct radio range to identify themselves. Repeaters and sensors answer. Room servers and companions usually don\'t.';

  @override
  String get discoveredContacts_scanning => 'Scanning…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes found',
      one: '1 node found',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'No nodes answered. Repeaters limit how often they reply, so try again in a minute.';

  @override
  String get discoveredContacts_scanAgain => 'Scan again';

  @override
  String get discoveredContacts_scanFailed =>
      'Could not send the scan request.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signal $snr dB · they heard us at $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Already in contacts';

  @override
  String get discoveredContacts_scanNameLater =>
      'Name appears after its next advert';

  @override
  String get chat_sendCooldown => 'Please wait a moment before sending again.';

  @override
  String get appSettings_jumpToOldestUnread => 'Jump to oldest unread';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'When opening a chat with unread messages, scroll to the first unread instead of the latest.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Auto-fetch repeater settings';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Request every setting when opening a repeater\'s settings. Each one is a separate request over LoRa, so this is slow and uses airtime. When off, tap Refresh All or refresh individual sections.';

  @override
  String get appSettings_languageHu => 'Hungarian';

  @override
  String get appSettings_languageJa => 'Japanese';

  @override
  String get appSettings_languageKo => 'Korean';

  @override
  String get radioStats_tooltip => 'Radio & mesh stats';

  @override
  String get radioStats_screenTitle => 'Radio Stats';

  @override
  String get radioStats_sectionSignal => 'Signal';

  @override
  String get radioStats_sectionAirtime => 'Airtime';

  @override
  String get radioStats_firmwareTooOld =>
      'Radio Stats needs companion firmware v1.11 or newer';

  @override
  String get radioStats_waiting => 'Waiting for data';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Noise floor: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Fetching radio stats…';

  @override
  String get radioStats_settingsTile => 'Radio Stats';

  @override
  String get translation_title => 'Translation';

  @override
  String get imageMessages_enableTitle => 'Enable image messages';

  @override
  String get imageMessages_enableSubtitle =>
      'Send images over the mesh. Requires a one-time image model download.';

  @override
  String get imageMessages_modelSectionTitle => 'Image model';

  @override
  String get imageMessages_downloadModel => 'Download';

  @override
  String get imageMessages_cancelDownload => 'Cancel';

  @override
  String get imageMessages_removeModel => 'Remove model';

  @override
  String get imageMessages_modelReady => 'Ready';

  @override
  String get imageMessages_modelNotPublished =>
      'Not published yet — this build cannot download it.';

  @override
  String get imageMessages_downloadFailed =>
      'The image model could not be downloaded.';

  @override
  String get imageMessages_autoProcessTitle => 'Process images automatically';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstruct every image as soon as it arrives. Uses about 2 GB of memory for a second each time; leave off to reconstruct with a tap instead.';

  @override
  String get translation_enableTitle => 'Enable translation';

  @override
  String get translation_enableSubtitle =>
      'Translate incoming messages and allow pre-send translation.';

  @override
  String get translation_composerTitle => 'Translate before sending';

  @override
  String get translation_composerSubtitle =>
      'Controls the default state of the composer translation icon.';

  @override
  String get translation_autoIncomingTitle =>
      'Auto-translate incoming messages';

  @override
  String get translation_autoIncomingSubtitle =>
      'Translates Messages for notification and for chat or channel automatically.';

  @override
  String get translation_translateMessage => 'Translate message';

  @override
  String get translation_targetLanguage => 'Target language';

  @override
  String get translation_useAppLanguage => 'Use app language';

  @override
  String get translation_downloadedModelLabel => 'Downloaded model';

  @override
  String get translation_presetModelLabel => 'Preset Hugging Face model';

  @override
  String get translation_manualUrlLabel => 'Manual model URL';

  @override
  String get translation_downloadModel => 'Download model';

  @override
  String get translation_downloading => 'Downloading...';

  @override
  String get translation_working => 'Working...';

  @override
  String get translation_stop => 'Stop';

  @override
  String get translation_mergingChunks =>
      'Merging downloaded chunks into final file...';

  @override
  String get translation_downloadedModels => 'Downloaded models';

  @override
  String get translation_deleteModel => 'Delete model';

  @override
  String get translation_modelDownloaded => 'Translation model downloaded.';

  @override
  String get translation_downloadStopped => 'Download stopped.';

  @override
  String translation_downloadFailed(String error) {
    return 'Download failed: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Enter a model URL first.';

  @override
  String get scanner_linuxPairingShowPin => 'Show PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Hide PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth Pairing PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Enter PIN for $deviceName (leave blank if none).';
  }

  @override
  String get translation_messageTranslation => 'Message translation';

  @override
  String get translation_translateBeforeSending => 'Translate before sending';

  @override
  String get translation_composerEnabledHint =>
      'Messages will be translated before send.';

  @override
  String get translation_composerDisabledHint =>
      'Send messages in the original typed language.';

  @override
  String translation_translateTo(String language) {
    return 'Translate to $language';
  }

  @override
  String get translation_translationOptions => 'Translation options';

  @override
  String get translation_systemLanguage => 'System language';

  @override
  String get background_serviceTitle => 'MeshCore running';

  @override
  String get background_serviceText => 'Keeping radio connected';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Deleted $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Failed to delete: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Failed to update channel: $error';
  }

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Repeater';

  @override
  String get contact_typeRoom => 'Room';

  @override
  String get contact_typeSensor => 'Sensor';

  @override
  String get contact_typeUnknown => 'Unknown';

  @override
  String get map_zoomIn => 'Zoom in';

  @override
  String get map_zoomOut => 'Zoom out';

  @override
  String get map_centerMap => 'Center map';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS confirmed';

  @override
  String get pathTrace_legendInferred => 'Inferred position';

  @override
  String get pathMap_viewSingle => 'Single';

  @override
  String get pathMap_viewCombined => 'Combined';

  @override
  String get pathMap_play => 'Play';

  @override
  String get pathMap_pause => 'Pause';

  @override
  String get pathMap_replay => 'Replay';

  @override
  String get pathMap_stepBack => 'Previous hop';

  @override
  String get pathMap_stepForward => 'Next hop';

  @override
  String get pathMap_animationOn => 'Show packet animation';

  @override
  String get pathMap_animationOff => 'Hide packet animation';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Hop $current of $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Observed paths: $count';
  }

  @override
  String get pathMap_primary => 'Primary';

  @override
  String pathMap_alternate(int index) {
    return 'Alt $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops',
      one: '1 hop',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Shared segment';

  @override
  String get pathMap_legendEstimated => 'Estimated segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Used by $count paths';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops have no location — the shown path is partial',
      one: '1 hop has no location — the shown path is partial',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Show all';

  @override
  String get pathMap_hidePath => 'Hide path';

  @override
  String get pathMap_showPath => 'Show path';

  @override
  String get pathMap_collapsePanel => 'Collapse panel';

  @override
  String get pathMap_expandPanel => 'Expand panel';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'No location';

  @override
  String get pathMap_followPacket => 'Lock view to packet';

  @override
  String get pathMap_unfollowPacket => 'Unlock view from packet';

  @override
  String get imageSend_title => 'Send image';

  @override
  String get imageSend_cropNote =>
      'Resized to 512 × 512 · aspect ratio not preserved';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Compressed to about $bytes bytes. The receiver\'s model reconstructs it, so details will differ.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'What recipients see';

  @override
  String get imageSend_reconstructionUnavailable =>
      'This device can\'t preview the reconstruction.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repeated $count times',
      one: 'repeated once',
      zero: 'no repeater heard',
    );
    return 'Packet $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repeated $count times',
      one: 'repeated once',
      zero: 'no repeater heard',
    );
    return 'Recovery packet: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Preparing preview…';

  @override
  String get imageSend_tryAnother => 'Try another version';

  @override
  String get imageSend_versionsHint =>
      'Each version is reconstructed a little differently. Pick the one that looks most like your photo.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Version $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packets',
      one: '1 packet',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'The image model isn\'t downloaded yet. Download it in Settings to send images.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'On air';

  @override
  String get imageSend_quality => 'Quality';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'High';

  @override
  String get imageSend_packetsLabel => 'Packets';

  @override
  String get imageSend_airtimeLabel => 'Time on air';

  @override
  String get imageSend_sizeLabel => 'Payload';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'packets',
      one: 'packet',
    );
    return '$count $_temp0';
  }

  @override
  String imageSend_range(String min, String max) {
    return '$min–$max';
  }

  @override
  String get imageSend_unknownValue => '—';

  @override
  String get imageSend_radioUnknownTitle => 'Radio settings unknown';

  @override
  String get imageSend_radioUnknownBody =>
      'Connect to a device so the time on air can be calculated.';

  @override
  String get imageSend_longSendTitle => 'Long transmission';

  @override
  String imageSend_longSendBody(String duration) {
    return 'This will hold the channel for about $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood routing: every repeater in range retransmits each packet, so the channel stays busy longer than this.';

  @override
  String get imageSend_parityTitle => 'Add recovery packet';

  @override
  String get imageSend_paritySubtitle =>
      'One extra packet. Group messages are not acknowledged, so this lets the receiver rebuild the image if a single packet is lost.';

  @override
  String get imageSend_send => 'Send';

  @override
  String get imageSend_cancel => 'Cancel';

  @override
  String get imageSend_encodeFailed => 'This image could not be encoded.';

  @override
  String get imageSend_codecDownloading =>
      'The image model is still downloading.';

  @override
  String get imageSend_codecUnavailable =>
      'Image sending is not available on this device.';

  @override
  String get imageSend_codecDisabled =>
      'Image messages are turned off in settings.';

  @override
  String get imageSend_deviceUnsupported =>
      'This radio cannot send image packets. Connect a device running companion firmware 13 or newer.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Images travel as group data, so they can only be sent to a channel — not in a direct message.';

  @override
  String get imageSend_tooLarge =>
      'That image encoded to more packets than the mesh format allows.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'packets',
      one: 'packet',
    );
    return 'Image sent as $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'The image could not be sent: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Sending image — packet $sent of $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Node $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received of $total packets';
  }

  @override
  String get receivedImage_queued => 'Waiting to decode';

  @override
  String get receivedImage_tapToDecode => 'Tap to decode';

  @override
  String get receivedImage_decoding => 'Reconstructing… about 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Image incomplete — $received of $total packets arrived';
  }

  @override
  String get receivedImage_corrupt => 'Image could not be reconstructed';

  @override
  String get receivedImage_decoderMissing =>
      'Image received — image decoding is off';

  @override
  String get receivedImage_evicted => 'Image no longer stored';

  @override
  String get receivedImage_retry => 'Try again';

  @override
  String get receivedImage_decodeAgain => 'Decode again';

  @override
  String get receivedImage_openSettings => 'Set up';

  @override
  String get receivedImage_tapToProcess => 'Tap to process';

  @override
  String get receivedImage_save => 'Save image';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'AI-reconstructed from $bytes bytes; fine detail is generated, not transmitted.';
  }

  @override
  String get receivedImage_syntheticBadge => 'AI-reconstructed';

  @override
  String get receivedImage_packetInfo => 'Packet info';

  @override
  String get receivedImage_parityRecovered =>
      'One packet was rebuilt from the recovery packet.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Reconstructed in $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Couldn\'t save the image';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'packets',
      one: 'packet',
    );
    return '$bytes bytes · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds s';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes m $seconds s';
  }

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Over 158 bytes: sent at most $count times';
  }

  @override
  String get reviewMode_dialogTitle => 'Enter review mode?';

  @override
  String get reviewMode_dialogBody =>
      'Review mode connects to a simulated radio with sample contacts, channels and messages. No real radio is needed.';

  @override
  String get reviewMode_confirm => 'Enter';

  @override
  String get reviewMode_cancel => 'Cancel';

  @override
  String get reviewMode_banner => 'Review mode — simulated data';

  @override
  String get reviewMode_sendTest => 'Send test message';

  @override
  String get reviewMode_testSent => 'A test message will arrive shortly.';

  @override
  String get reviewMode_exit => 'Exit';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Could not start review mode: $error';
  }

  @override
  String get channels_waitForSync =>
      'Channels are still loading from the radio. Try again when the sync finishes.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'Name is too long (max $maxBytes bytes).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: enter a value';
  }

  @override
  String get repeater_floodMaxAdvert => 'Advert flood max hops';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maximum hops a flooded advert may travel (0-64, default 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Unscoped flood max hops';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maximum hops for floods without a region scope (0-64, default 64). A low value such as 3 keeps unscoped traffic local.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Same as flood max';

  @override
  String get repeater_rxDelay => 'Receive delay';

  @override
  String get repeater_rxDelayHelper =>
      'Holds flood packets heard with a weak signal before forwarding, so strong-signal paths go first and fewer duplicates are sent (0-20, 0 turns it off).';

  @override
  String get repeater_cad => 'Channel activity detection';

  @override
  String get repeater_cadHelper =>
      'Listen for activity before transmitting and wait while the channel is busy. Works alongside the interference threshold.';

  @override
  String get repeater_adcMultiplier => 'Battery voltage calibration';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplier for the battery voltage reading (0-10). 0 uses the board\'s default.';

  @override
  String get repeater_boardSupportNote =>
      'Not every board supports this. Unsupported boards reject the change.';

  @override
  String get repeater_extraSf => 'Extra spreading factors';

  @override
  String get repeater_extraSfHelper =>
      'Up to 3 more spreading factors to listen on at the same time, separated by commas (for example 9,10). Leave empty to turn off.';

  @override
  String get repeater_lr2021Only =>
      'Only for repeaters with an LR2021 radio. Other repeaters don\'t have this setting and reject it.';

  @override
  String get losMapDetailTooltip => 'Map detail';

  @override
  String get losUnitsTooltip => 'Units';

  @override
  String get losDistance => 'Distance';

  @override
  String get losClearance => 'Clearance';

  @override
  String get losBlockedBy => 'Blocked by';

  @override
  String get losObstruction => 'Obstruction';

  @override
  String losDistanceFromA(String distance) {
    return '$distance from A';
  }

  @override
  String get losWorstBadge => 'WORST';

  @override
  String losBlockedAmount(String amount) {
    return 'Blocked $amount';
  }

  @override
  String get losFromA => 'From A';

  @override
  String get losFromB => 'From B';

  @override
  String get losElevation => 'Elevation';

  @override
  String get losCenterOnMap => 'Center on map';

  @override
  String get losStatusClear => 'Clear';

  @override
  String get losStatusMarginal => 'Marginal';

  @override
  String get losStatusBlocked => 'Blocked';

  @override
  String get losStatusCheckingShort => 'Checking';

  @override
  String get losStatusNoResult => 'No result';

  @override
  String get losSelectedPill => 'Selected';

  @override
  String get gif_tapToLoad => 'Tap to load GIF';

  @override
  String get gif_loadFailedRetry => 'Can\'t load GIF\nTap to retry';

  @override
  String get qr_cameraPermissionDenied =>
      'Camera permission denied.\nPlease enable camera access in settings.';

  @override
  String get qr_cameraUnsupported => 'Camera not supported on this device.';

  @override
  String get qr_cameraUnavailableTitle => 'Camera not available';

  @override
  String get qr_cameraUnavailableDesktop =>
      'The app can\'t use the camera on Windows and Linux. Scan a QR code from a picture instead.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Failed to start camera.\n$details';
  }

  @override
  String get qr_flash => 'Flash';

  @override
  String get qr_switchCamera => 'Switch camera';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'The image model could not be downloaded: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => 'Hide: hidden until you leave the map.';

  @override
  String get map_markerRemoveHint =>
      'Remove: stays hidden until you restore it from the filter menu.';

  @override
  String get map_markerRemoved => 'Marker removed';

  @override
  String get map_restoreRemovedMarkers => 'Restore removed markers';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count removed';
  }

  @override
  String map_markersRestored(int count) {
    return 'Restored $count markers';
  }

  @override
  String get map_setLocationConfirmTitle => 'Set as your location?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Your node will advertise this position:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Set location';

  @override
  String get map_locationSetSuccess => 'Node location updated';

  @override
  String get map_locationSetFailed =>
      'The device did not confirm the new location. Try again.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count markers here';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count shared markers. Tap to list them.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'You and $count markers';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Shared marker: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Update location';

  @override
  String get map_locationUpdated => 'Location updated';

  @override
  String map_locationNotShared(String name) {
    return '$name replied without a location';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'No reply from $name';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return 'Zoom $zoom';
  }

  @override
  String mapCache_sizeBytes(String size) {
    return '$size B';
  }

  @override
  String mapCache_sizeKilobytes(String size) {
    return '$size KB';
  }

  @override
  String mapCache_sizeMegabytes(String size) {
    return '$size MB';
  }

  @override
  String mapCache_sizeGigabytes(String size) {
    return '$size GB';
  }

  @override
  String mapCache_downloadCancelled(int count) {
    return 'Download cancelled. Cached $count tiles.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Area too large';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'This area needs $count tiles, more than the limit of $max. Pick a smaller area or lower the maximum zoom.';
  }

  @override
  String get chat_clearChatConfirm =>
      'This erases every message in this conversation from this device. It cannot be undone.';

  @override
  String get channels_clearChatConfirm =>
      'This erases every message in this channel from this device, including received images. It cannot be undone.';

  @override
  String get channels_timeNow => 'now';

  @override
  String channels_timeMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String channels_timeHours(int hours) {
    return '${hours}h';
  }

  @override
  String channels_timeDays(int days) {
    return '${days}d';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Unknown';

  @override
  String get pathMap_noSelfGpsFix => 'Local node has no GPS fix';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Could not send the path trace: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Elevation data needs an internet connection';

  @override
  String get losResultStale => 'Out of date: antenna height changed';

  @override
  String losSnrValue(String snr) {
    return '$snr dB';
  }

  @override
  String losFrequencyValue(String frequency) {
    return '$frequency MHz';
  }

  @override
  String losKFactorValue(String kFactor) {
    return 'k=$kFactor';
  }

  @override
  String get losEndpointA => 'A';

  @override
  String get losEndpointB => 'B';

  @override
  String get units_km => 'km';

  @override
  String get units_mi => 'mi';

  @override
  String get units_m => 'm';

  @override
  String get units_ft => 'ft';

  @override
  String get telemetry_loading => 'Loading telemetry…';

  @override
  String telemetry_axisValue(String x, String y, String z) {
    return 'X: $x, Y: $y, Z: $z';
  }

  @override
  String telemetry_colourValue(String red, String green, String blue) {
    return 'R: $red, G: $green, B: $blue';
  }

  @override
  String telemetry_altitudeValueFeet(String feet) {
    return '$feet ft';
  }

  @override
  String telemetry_distanceValueFeet(String feet) {
    return '$feet ft';
  }

  @override
  String get settings_notConnectedError =>
      'Not connected to a radio. Connect and try again.';

  @override
  String get settings_requiresConnection => 'Connect to a radio to use this';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Invalid TX power ($min to $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Contact settings saved';

  @override
  String get settings_locationClearHelper =>
      'Leave both fields empty to remove your location.';

  @override
  String get settings_locationCleared => 'Location removed';

  @override
  String get settings_regionFetchDiscovering => 'Looking for nearby repeaters…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Asking repeater $current of $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'No repeaters are known yet. Add a repeater as a contact or wait for one to advertise, then try again.';

  @override
  String get settings_regionFetchNoneResponded =>
      'No nearby repeaters answered. Move closer to a repeater and try again.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Routing';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Reset routing settings to defaults';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Restore the routing settings in this section to their defaults';

  @override
  String get appSettings_routingResetToDefault =>
      'Routing settings reset to defaults';

  @override
  String get appSettings_imageMessagesSection => 'Image messages';

  @override
  String get appSettings_showApiKey => 'Show API key';

  @override
  String get appSettings_hideApiKey => 'Hide API key';

  @override
  String get translation_defaultModelName => 'Model';

  @override
  String translation_downloadProgressBytes(String fileName, String current) {
    return '$fileName: $current MB';
  }

  @override
  String translation_downloadProgressTotal(
    String fileName,
    String current,
    String total,
    String percent,
  ) {
    return '$fileName: $current / $total MB ($percent%)';
  }

  @override
  String translation_downloadedModelDetails(String size, String source) {
    return '$size MB • $source';
  }

  @override
  String get repeater_radioDisconnected => 'Radio disconnected';

  @override
  String get repeater_radioDisconnectedHint =>
      'Reconnect to your radio to send commands, refresh or save changes.';

  @override
  String get repeater_cliSend => 'Send command';

  @override
  String get repeater_cliCopyTranscript => 'Copy transcript';

  @override
  String get repeater_cliShareTranscript => 'Share transcript';

  @override
  String get repeater_cliTranscriptCopied => 'Transcript copied';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Clear the command history? This cannot be undone.';

  @override
  String get repeater_cliSearchCommands => 'Search commands';

  @override
  String get repeater_cliNoMatchingCommands => 'No matching commands';

  @override
  String get debugLog_clearConfirm =>
      'Clear all log entries? This cannot be undone.';

  @override
  String get repeater_unsavedChangesTitle => 'Unsaved changes';

  @override
  String get repeater_unsavedChangesMessage =>
      'You have changes that haven\'t been saved to the repeater.';

  @override
  String get repeater_discardChanges => 'Discard';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: command sent. The repeater does not reply to this command.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value is not valid';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'Private key must be exactly $length hex characters';
  }

  @override
  String get contacts_advertFailed => 'Couldn\'t send advertisement';

  @override
  String get contacts_manageGroups => 'Manage groups';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Key prefix $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Connected to';

  @override
  String get usbChooseSerialPort => 'Choose serial port';

  @override
  String neighbors_durationSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String neighbors_durationMinutes(int minutes, String seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '${days}d ${hours}h';
  }

  @override
  String get networkMap_settingsSection => 'Network map';

  @override
  String get networkMap_uploadTitle => 'Share what my radio hears';

  @override
  String get networkMap_uploadExplanation =>
      'When this is on and your radio is connected, the app sends a short summary of the packets your radio hears to the MeshCore Open network map, so everyone can see which repeaters exist and how they link up. It sends each packet\'s type, route, hops, signal strength and size, plus repeater names and rough locations from their own adverts. It never sends message text, who is talking to whom, channel names, your contacts or your exact position: locations are rounded to about 2 km, and your app gets a new random ID every day.';

  @override
  String get networkMap_whatWeCollect => 'What we collect';

  @override
  String get networkMap_promptTitle => 'Help build the network map?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open can share what your radio hears with the public network map at map.meshcoreopen.org, so everyone can see which repeaters exist and how they link up.\n\nIt never sends message text, who is talking to whom, channel names, your contacts or your exact position. Locations are rounded to about 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'You can change this any time in Settings → App settings → Network map.';

  @override
  String get networkMap_promptAccept => 'Share';

  @override
  String get networkMap_promptDecline => 'No thanks';

  @override
  String get networkMap_statusOff => 'Off. Nothing is sent.';

  @override
  String get networkMap_statusWaiting => 'On. Waiting for a radio connection.';

  @override
  String get networkMap_statusNothingSent => 'On. Nothing sent yet.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Last sent $time. $count packets today.';
  }

  @override
  String get networkMap_sourceLocal => 'Local';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Both';

  @override
  String get networkMap_sourceLocalHint => 'Nodes your radio has heard';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repeaters from the online network map';

  @override
  String get networkMap_sourceBothHint =>
      'Your radio\'s nodes plus the online network map';

  @override
  String get networkMap_zoomInHint => 'Zoom in to see the online network map';

  @override
  String get networkMap_loadFailed => 'Couldn\'t load the online network map';

  @override
  String get networkMap_inYourContacts => 'In your contacts';

  @override
  String get networkMap_status => 'Status';

  @override
  String get networkMap_statusActive => 'Active in the last hour';

  @override
  String get networkMap_statusRecent => 'Heard in the last day';

  @override
  String get networkMap_statusStale => 'Not heard lately';

  @override
  String get networkMap_confirmed => 'Confirmed';

  @override
  String get networkMap_singleSource => 'Single source, not yet confirmed';

  @override
  String get networkMap_reports => 'Reports';

  @override
  String get networkMap_locationEstimated =>
      'Rough location, estimated from who heard it';

  @override
  String get networkMap_locationAdvertised =>
      'Rough location, from its own advert';

  @override
  String get networkMap_heardByRadio => 'Heard by your radio';

  @override
  String get networkMap_inYourArea => 'In your area';

  @override
  String get networkMap_farAway => 'Far away. Management won\'t reach it.';

  @override
  String get networkMap_addToContacts => 'Add to contacts';

  @override
  String get networkMap_manage => 'Manage';

  @override
  String get networkMap_addedToContacts => 'Added to contacts';

  @override
  String get networkMap_addFailed => 'Couldn\'t add to contacts';

  @override
  String get networkMap_unnamed => 'Unnamed repeater';

  @override
  String get holidayGreeting_halloween => 'Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving => 'Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Merry Christmas|Merry Xmas|Happy Christmas';

  @override
  String get holidayGreeting_newYear => 'Happy New Year|Happy New Year\'s';

  @override
  String get chat_loadOlderMessages => 'Load older messages';

  @override
  String get messageFilter_title => 'Message Filter';

  @override
  String get messageFilter_settingsSubtitle =>
      'Hide spam and repeated messages';

  @override
  String get messageFilter_enabled => 'Filter Messages';

  @override
  String get messageFilter_filteringSection => 'Filtering';

  @override
  String get messageFilter_enabledSubtitle =>
      'Applies to every channel unless turned off in its menu';

  @override
  String get messageFilter_info =>
      'Hides spam and repeated messages in channels. It runs in the app only and doesn\'t affect your companion radio.';

  @override
  String get messageFilter_displayTitle => 'Filtered Messages';

  @override
  String get messageFilter_displayHide => 'Hide Completely';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Hide filtered messages instead of showing a placeholder';

  @override
  String get messageFilter_rulesSection => 'Your Rules';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Rules ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Rules';

  @override
  String get messageFilter_rulesHint =>
      'Hide messages by word, phrase or sender name';

  @override
  String get messageFilter_rulesEmptyTitle => 'No rules yet';

  @override
  String get messageFilter_rulesEmpty =>
      'Add a word, phrase or sender name to hide messages that match it';

  @override
  String get messageFilter_addRule => 'Add rule';

  @override
  String get messageFilter_editRule => 'Edit rule';

  @override
  String get messageFilter_rulePattern => 'Word, phrase or name';

  @override
  String get messageFilter_rulePatternHint => 'e.g. meshos';

  @override
  String get messageFilter_ruleWhere => 'Look in';

  @override
  String get messageFilter_ruleFieldText => 'Message text';

  @override
  String get messageFilter_ruleFieldSender => 'Sender name';

  @override
  String get messageFilter_ruleFieldBoth => 'Both';

  @override
  String get messageFilter_ruleMatch => 'Match';

  @override
  String get messageFilter_ruleMatchContains => 'Contains';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Whole word';

  @override
  String get messageFilter_ruleMatchExact => 'Exact';

  @override
  String get messageFilter_ruleDeleted => 'Rule deleted';

  @override
  String get messageFilter_ruleSaved => 'Rule saved';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rules deleted',
      one: '1 rule deleted',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Delete rules?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count rules from the message filter?',
      one: 'Delete 1 rule from the message filter?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rules turned on',
      one: '1 rule turned on',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rules turned off',
      one: '1 rule turned off',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Search rules';

  @override
  String get messageFilter_rulesNoResults => 'No matching rules';

  @override
  String get messageFilter_selectRules => 'Select rules';

  @override
  String get messageFilter_turnOn => 'Turn on';

  @override
  String get messageFilter_turnOff => 'Turn off';

  @override
  String get messageFilter_automaticSection => 'Automatic';

  @override
  String get messageFilter_duplicates => 'Repeated Messages';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Sent again by one person, or by 3 or more people';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Sends to Count as a Repeat: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'One person, each send within 10 minutes of the last';

  @override
  String get messageFilter_repeatedCharacters => 'Repeated Characters';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Long runs of one character, like \"aaaaaaaaaaaaaaaaaaaa\"';

  @override
  String get messageFilter_futureTimestamps => 'Future Message Times';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Sent with a time more than 5 minutes ahead. Also hides people whose radio clock is wrong.';

  @override
  String get messageFilter_learning => 'Learn from Spam Reports';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return '$spam marked as spam, $notSpam as not spam';
  }

  @override
  String get messageFilter_resetLearning => 'Reset Learning';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Forget everything learned from messages marked as spam and recent messages';

  @override
  String get messageFilter_resetLearningNothing => 'Nothing learned yet';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Forget everything the filter has learned? Your rules are kept.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Filtered Messages ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'List of up to 200 recent filtered messages from all channels';

  @override
  String get messageFilter_filteredMessagesEmpty => 'No filtered messages';

  @override
  String get messageFilter_ghostSingle => 'Hidden message · Tap to view';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hidden messages · Tap to view',
      one: '$count hidden message · Tap to view',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Showing hidden message · Tap to hide';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Showing $count hidden messages · Tap to hide',
      one: 'Showing 1 hidden message · Tap to hide',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Filtered: matches \"$pattern\"';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Filtered: sender \"$pattern\"';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Filtered: repeated characters';

  @override
  String get messageFilter_reasonDuplicate => 'Filtered: repeated message';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Filtered: same message from several senders';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Filtered: sent with a time in the future';

  @override
  String get messageFilter_reasonLearned =>
      'Filtered: looks like messages you marked as spam';

  @override
  String get messageFilter_reasonManual => 'Filtered: you marked this as spam';

  @override
  String get messageFilter_notSpam => 'Not spam';

  @override
  String get messageFilter_hideAgain => 'Hide';

  @override
  String get messageFilter_markSpam => 'Mark as spam';

  @override
  String get messageFilter_markedSpam => 'Marked as spam';

  @override
  String get messageFilter_markedNotSpam => 'Marked as not spam';

  @override
  String get messageFilter_filterSender => 'Filter this sender';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Hide all messages from \"$name\"?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Filter messages like this…';

  @override
  String get messageFilter_channelToggle => 'Filter messages in this channel';

  @override
  String get messageFilter_ghostIconTooltip => 'Hidden by your message filter';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Reconnecting…';

  @override
  String get connectSheet_title => 'Connect a radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Reconnect to $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Choose a radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB or TCP';

  @override
  String get connectSheet_stopReconnecting => 'Stop reconnecting';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Couldn\'t reach $name. Make sure it is on and nearby.';
  }

  @override
  String get chat_composerOffline => 'Connect to a radio to send messages';

  @override
  String get modelDownload_notDownloaded => 'Not downloaded';

  @override
  String get modelDownload_downloading => 'Downloading';

  @override
  String get modelDownload_active => 'Active';

  @override
  String get modelDownload_failed => 'Couldn\'t download';

  @override
  String get modelDownload_incomplete => 'Incomplete';

  @override
  String get modelDownload_verifying => 'Verifying the download';

  @override
  String get modelDownload_useModel => 'Use this model';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Couldn\'t remove the model: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Compression';

  @override
  String chatCompression_label(String mode) {
    return 'Compression: $mode';
  }

  @override
  String get chatCompression_off => 'Off';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'Applies to messages you send in this chat. Saved on this phone.';

  @override
  String get chatCompression_offDescription =>
      'Sends your text as typed. Every app can read it.';

  @override
  String get chatCompression_smazDescription =>
      'Shrinks English text. Used only when the message gets shorter. Apps without SMAZ show \"s:…\" instead of your text.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Swaps Cyrillic letters for similar Latin ones (А→A). Every app can read it, but the characters change. Not lossless.';

  @override
  String get chatCompression_profile => 'Cyr2Lat profile';

  @override
  String get chatCompression_noStorageId =>
      'Can\'t change compression until this channel has synced from the radio.';

  @override
  String get chatCompression_saveFailed =>
      'Couldn\'t save the compression setting. Showing the saved setting.';

  @override
  String get messageMeta_smazCompressed => 'SMAZ compressed';

  @override
  String get addContact_title => 'Add Contact';

  @override
  String get addContact_infoBanner =>
      'If you know the public key of someone you want to contact, you can add them manually without waiting for them to advert.';

  @override
  String get addContact_contactType => 'Contact Type';

  @override
  String get addContact_name => 'Name';

  @override
  String get addContact_nameRequired => 'Please enter a name';

  @override
  String get addContact_publicKeyHex => 'Public Key (hex)';

  @override
  String get addContact_publicKeyRequired => 'Please enter a public key';

  @override
  String get addContact_publicKeyInvalid =>
      'Public key must be 64 hex characters (32 bytes)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Public key filled in. Choose a contact type, enter a name, and tap save.';

  @override
  String get addContact_fromDiscovered => 'Add from Discovered Contacts';

  @override
  String get addContact_saveFailed => 'Failed to add contact.';

  @override
  String get coordinateMap_title => 'Location';

  @override
  String get coordinate_copyLocation => 'Copy location';

  @override
  String get coordinate_openInMaps => 'Open in maps';

  @override
  String get coordinate_copied => 'Location copied';

  @override
  String get chess_menuGames => 'Chess games';

  @override
  String chess_menuGamesCount(int count) {
    return 'Chess games ($count)';
  }

  @override
  String get chess_sheetTitle => 'Chess';

  @override
  String get chess_sectionNewGame => 'New game';

  @override
  String get chess_sectionYourGames => 'Your games';

  @override
  String get chess_sectionInvites => 'Open invites';

  @override
  String get chess_sectionLive => 'Live games';

  @override
  String get chess_sectionFinished => 'Finished';

  @override
  String get chess_newChallenge => 'Challenge someone';

  @override
  String get chess_newChallengeSubtitle =>
      'Pick someone recently heard on this channel';

  @override
  String get chess_newOpenInvite => 'Post an open invite';

  @override
  String get chess_newOpenInviteSubtitle => 'Anyone on this channel can accept';

  @override
  String get chess_emptyTitle => 'No games yet';

  @override
  String get chess_emptySubtitle =>
      'Challenge someone or post an open invite. Anyone on the channel can watch.';

  @override
  String chess_vs(String white, String black) {
    return '$white vs $black';
  }

  @override
  String get chess_unknownPlayer => 'Unknown';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter challenged $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Your open invite';

  @override
  String chess_rowYourChallenge(String name) {
    return 'You challenged $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Game with $name';
  }

  @override
  String get chess_rowStarting => 'Waiting for the game to start';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Move $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name is looking for a game';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name challenged you';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Time per move: $deadline';
  }

  @override
  String get chess_accept => 'Accept';

  @override
  String get chess_decline => 'Decline';

  @override
  String get chess_remove => 'Remove';

  @override
  String get chess_cancelInvite => 'Cancel invite';

  @override
  String get chess_cancelInviteTitle => 'Cancel this invite?';

  @override
  String get chess_sendFailed => 'Couldn\'t send. Check the radio connection.';

  @override
  String chess_challengeSent(String name) {
    return 'Challenge sent to $name';
  }

  @override
  String get chess_inviteSent => 'Open invite posted';

  @override
  String get chess_pickOpponent => 'Who to challenge';

  @override
  String get chess_noRecentSenders =>
      'Nobody has posted on this channel recently.';

  @override
  String get chess_deadlineLabel => 'Time per move';

  @override
  String get chess_deadlineNone => 'No limit';

  @override
  String get chess_deadline15m => '15 minutes';

  @override
  String get chess_deadline1h => '1 hour';

  @override
  String get chess_deadline6h => '6 hours';

  @override
  String get chess_deadline1d => '1 day';

  @override
  String get chess_deadline3d => '3 days';

  @override
  String get chess_colourLabel => 'Your colour';

  @override
  String get chess_colourRandom => 'Random';

  @override
  String get chess_colourWhite => 'White';

  @override
  String get chess_colourBlack => 'Black';

  @override
  String get chess_sendChallenge => 'Send challenge';

  @override
  String get chess_postInvite => 'Post invite';

  @override
  String get chess_gameGone => 'This game is no longer available.';

  @override
  String chess_playerYou(String name) {
    return '$name (you)';
  }

  @override
  String get chess_toMoveChip => 'To move';

  @override
  String get chess_statusYourMove => 'Your move';

  @override
  String chess_statusWaiting(String name) {
    return 'Waiting for $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name to move';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '$time left for this move';
  }

  @override
  String get chess_statusOverdue => 'Time for this move is up';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name offers a draw';
  }

  @override
  String get chess_statusUnknownPosition =>
      'The board appears with the next move.';

  @override
  String get chess_statusUnverified =>
      'Players not confirmed yet. Ask for an update to check them.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Players not confirmed: this phone didn\'t hear the invite.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Your move may not have gone out. Tap Ask for update to send it again.';

  @override
  String get chess_actionResign => 'Resign';

  @override
  String get chess_actionOfferDraw => 'Offer draw';

  @override
  String get chess_actionAcceptDraw => 'Accept draw';

  @override
  String get chess_actionClaimTimeout => 'Claim win on time';

  @override
  String get chess_actionNudge => 'Ask for update';

  @override
  String get chess_actionNudgeTooltip =>
      'Ask the players to resend the latest move';

  @override
  String get chess_resignConfirmTitle => 'Resign this game?';

  @override
  String get chess_resignConfirmBody => 'Your opponent wins.';

  @override
  String get chess_movesTitle => 'Moves';

  @override
  String get chess_noMovesYet => 'No moves yet';

  @override
  String get chess_movesMissed => '(missed)';

  @override
  String get chess_promoteTitle => 'Promote to';

  @override
  String get chess_pieceQueen => 'Queen';

  @override
  String get chess_pieceRook => 'Rook';

  @override
  String get chess_pieceBishop => 'Bishop';

  @override
  String get chess_pieceKnight => 'Knight';

  @override
  String get chess_pieceKing => 'King';

  @override
  String get chess_piecePawn => 'Pawn';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, white';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, black';
  }

  @override
  String get chess_resultDraw => 'Draw';

  @override
  String chess_resultWon(String name) {
    return '$name won';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Checkmate';

  @override
  String get chess_endResignation => 'Resignation';

  @override
  String get chess_endTimeout => 'On time';

  @override
  String get chess_endDrawAgreed => 'Draw agreed';

  @override
  String get chess_endStalemate => 'Stalemate';

  @override
  String get chess_endInsufficient => 'Not enough pieces to mate';

  @override
  String get chess_endFiftyMoves => '50-move rule';

  @override
  String get chess_endRepetition => 'Repetition';

  @override
  String get chess_endCancelled => 'Invite cancelled';

  @override
  String get chess_endDeclined => 'Challenge declined';

  @override
  String get chess_endExpired => 'Invite expired';

  @override
  String get chess_endTaken => 'Someone else accepted first';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days d $hours h';
  }

  @override
  String get chess_notificationSender => 'Chess';

  @override
  String chess_notifyChallenge(String name) {
    return '$name challenged you to a game';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name accepted your game';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name accepted your game. You play white, your move.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name declined your challenge';
  }

  @override
  String get chess_notifyTaken => 'Someone else accepted that game first';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Your game started. You play white, your move.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name played $move. Your move.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Your game with $name is over';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name resigned. You win.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name offers a draw';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name accepted the draw';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name claimed a win on time';
  }

  @override
  String get messageUrlImageLoadFailed => 'Unable to load image';

  @override
  String get repeater_accessRegionsTitle => 'Access and regions';

  @override
  String get repeater_aclAdd => 'Add companion';

  @override
  String get repeater_aclAddAction => 'Add companion';

  @override
  String get repeater_aclEmpty => 'No companions in the ACL';

  @override
  String get repeater_aclInvalidPubkey =>
      'Enter the full public key (64 hex characters)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'Could not load the ACL: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Tap refresh to load the ACL from the repeater';

  @override
  String get repeater_aclManualAdd => 'Add';

  @override
  String get repeater_aclManualEntry => 'Public key';

  @override
  String get repeater_aclManualEntryHelper =>
      'Full public key in hex (64 characters)';

  @override
  String get repeater_aclNoCompanionsFound => 'No companions found';

  @override
  String get repeater_aclRefresh => 'Refresh ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Remove $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Remove $name from the ACL?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Remove from ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Remove from ACL';

  @override
  String get repeater_aclRole => 'Role';

  @override
  String get repeater_aclRoleAdmin => 'Admin';

  @override
  String get repeater_aclRoleGuest => 'Guest';

  @override
  String get repeater_aclRoleReadOnly => 'Read-only';

  @override
  String get repeater_aclRoleReadWrite => 'Read-write';

  @override
  String get repeater_aclScreenTitle => 'Access control list';

  @override
  String get repeater_aclSearch => 'Search companions';

  @override
  String get repeater_aclTileSubtitle =>
      'Companions allowed to log in to this repeater';

  @override
  String get repeater_aclTitle => 'Access control';

  @override
  String get repeater_aclUnknownNode => 'Unknown node';

  @override
  String get repeater_cliCommandCopied => 'Command copied';

  @override
  String get repeater_cliResendCommand => 'Resend command';

  @override
  String get repeater_regionsAdd => 'Add region';

  @override
  String get repeater_regionsAddAction => 'Add region';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Child of $parent';
  }

  @override
  String get repeater_regionsDefault => 'Default region';

  @override
  String get repeater_regionsDefaultHelper =>
      'Scope used for this repeater\'s own traffic';

  @override
  String get repeater_regionsDefaultNone => 'None';

  @override
  String get repeater_regionsEmpty => 'No regions defined';

  @override
  String get repeater_regionsFloodAllowed => 'Flood allowed';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Allow flooding';

  @override
  String get repeater_regionsFloodDenied => 'Flood denied';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Deny flooding';

  @override
  String get repeater_regionsHasChildren =>
      'it has child regions. Remove them first';

  @override
  String get repeater_regionsHome => 'Home region';

  @override
  String get repeater_regionsHomeHelper =>
      'Where this repeater sits in the region tree';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Could not load regions: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Tap refresh to load regions from the repeater';

  @override
  String get repeater_regionsParent => 'Parent region';

  @override
  String get repeater_regionsParentHelper =>
      'Optional. Places the new region under an existing one';

  @override
  String get repeater_regionsRefresh => 'Refresh regions';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Remove $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Remove $name from the repeater?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Remove region';

  @override
  String get repeater_regionsRemoveTooltip => 'Remove region';

  @override
  String get repeater_regionsScreenTitle => 'Repeater regions';

  @override
  String get repeater_regionsTileSubtitle =>
      'Flood regions and home region for this repeater';

  @override
  String get repeater_regionsTitle => 'Regions';

  @override
  String get repeater_regionsWildcard => 'Unscoped (*)';

  @override
  String get repeater_startOta => 'Start OTA';

  @override
  String get repeater_startOtaConfirm =>
      'This will put the repeater into OTA mode. Continue?';

  @override
  String get repeater_startOtaSubtitle =>
      'This will put the repeater into OTA mode';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Last connected $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => 'Last connected just now';

  @override
  String get deviceInfo_storage => 'Storage';

  @override
  String deviceInfo_storageOf(String total) {
    return '/ ${total}KB';
  }

  @override
  String deviceInfo_ofMax(String max) {
    return '/ $max';
  }

  @override
  String deviceInfo_volts(String volts) {
    return '${volts}V';
  }

  @override
  String get deviceInfo_device => 'Device';

  @override
  String get deviceInfo_model => 'Model';

  @override
  String get deviceInfo_buildDate => 'Build Date';

  @override
  String get deviceInfo_runningSince => 'Running Since';

  @override
  String get deviceInfo_radioClock => 'Radio Clock';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration behind';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration ahead';
  }

  @override
  String get deviceInfo_clockInSync => 'In sync';

  @override
  String get deviceInfo_connection => 'Connection';

  @override
  String get deviceInfo_link => 'Link';

  @override
  String get deviceInfo_connectedSince => 'Connected Since';

  @override
  String get deviceInfo_lastConnected => 'Last Connected';

  @override
  String get deviceInfo_signal => 'Signal';

  @override
  String get deviceInfo_signalUpdated => 'Updated every 10s';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'Bluetooth PIN';

  @override
  String get deviceInfo_pinFixed => 'Fixed';

  @override
  String get deviceInfo_pinNotFixed => 'Not fixed';

  @override
  String get deviceInfo_pinNotFixedHint => 'Random or 123456';

  @override
  String get deviceInfo_reportPinNotFixed => 'Not fixed (random or default)';

  @override
  String get deviceInfo_locationSet => 'Set';

  @override
  String get deviceInfo_locationNotSet => 'Not set';

  @override
  String get deviceInfo_showPin => 'Show PIN';

  @override
  String get deviceInfo_hidePin => 'Hide PIN';

  @override
  String get deviceInfo_frequency => 'Frequency';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'TX Power';

  @override
  String get deviceInfo_hashSize => 'Hash Size';

  @override
  String get deviceInfo_repeat => 'Repeat';

  @override
  String get deviceInfo_on => 'On';

  @override
  String get deviceInfo_off => 'Off';

  @override
  String get deviceInfo_airtimeDescription => 'Total since the radio started';

  @override
  String get deviceInfo_privacy => 'Privacy';

  @override
  String get deviceInfo_transmit => 'Transmit';

  @override
  String get deviceInfo_receive => 'Receive';

  @override
  String get deviceInfo_telemetryDescription =>
      'From your radio, updated when the page opens or is refreshed';

  @override
  String get deviceInfo_asText => 'As Text';

  @override
  String get deviceInfo_viewAsText => 'View as Text';

  @override
  String get deviceInfo_copied => 'Device info copied';

  @override
  String get deviceInfo_saved => 'Device info saved';

  @override
  String get deviceInfo_reportGenerated => 'Generated';

  @override
  String get deviceInfo_protocolVersion => 'Protocol Version';

  @override
  String get deviceInfo_customVars => 'Custom Variables';

  @override
  String get deviceInfo_maxTxPower => 'Max TX Power';

  @override
  String get deviceInfo_noiseFloor => 'Noise Floor';

  @override
  String get deviceInfo_lastRssi => 'Last RSSI';

  @override
  String get deviceInfo_lastSnr => 'Last SNR';

  @override
  String deviceInfo_db(String db) {
    return '$db dB';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '${days}d ${hours}h';
  }

  @override
  String deviceInfo_durationHours(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String deviceInfo_durationMinutes(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String deviceInfo_durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String deviceInfo_forDays(int days, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours',
      one: '1 hour',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String deviceInfo_forSeconds(int seconds) {
    return '$seconds sec';
  }

  @override
  String deviceInfo_dayTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String deviceInfo_valueWithDetail(String value, String detail) {
    return '$value ($detail)';
  }

  @override
  String get deviceInfo_app => 'App';

  @override
  String get shareContact_title => 'Share Contact';

  @override
  String get shareContact_scanHint => 'Scan to add this contact';

  @override
  String get shareContact_copyKey => 'Copy Key';

  @override
  String get shareContact_shareFailed => 'Couldn\'t share the contact';

  @override
  String get shareContact_info =>
      'To chat directly with someone, they must have you in their contacts and you must have them in yours.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Join #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'This adds a public hashtag channel. Anyone can join it.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'This adds a community hashtag channel for $community. Only members of that community can join.';
  }

  @override
  String get chat_joinHashtagAction => 'Join';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Couldn\'t join #$tag';
  }

  @override
  String get mention_suggestions => 'Mention suggestions';

  @override
  String get mention_recent => 'Recent';

  @override
  String get repeater_deviceInfoSubtitle => 'Firmware and operator info';

  @override
  String get repeaterInfo_operatorInfo => 'Operator Info';

  @override
  String get repeaterInfo_firmwareCopied => 'Firmware version copied';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Based on MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Build $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied => 'Operator info copied';

  @override
  String get repeaterInfo_ownerInfoFailed => 'No reply from the repeater';

  @override
  String get repeaterInfo_needsFirmware =>
      'This repeater\'s firmware doesn\'t share its version or operator info. It needs v1.12 or newer.';

  @override
  String get repeaterInfo_adminDetails => 'Admin Details';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Asked only when you tap one';

  @override
  String get repeaterInfo_tapToLoad => 'Tap to load';

  @override
  String get repeaterInfo_lastReset => 'Last Reset';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Shutdown: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Not on this firmware';

  @override
  String get repeaterInfo_notOnBoard => 'Not available on this board';

  @override
  String get repeaterInfo_power => 'Power';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Solar: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'External: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Charging: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: no reply';
  }

  @override
  String get common_yes => 'Yes';

  @override
  String get common_no => 'No';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Not set';

  @override
  String get mcoimg_drawAction => 'Draw image (MCOimg)';

  @override
  String get mcoimg_received => 'Image received';

  @override
  String get mcoimg_cannotSend => 'MCOimg does not fit in one packet';

  @override
  String get mcoimg_saved => 'Image saved';

  @override
  String get mcoimg_startTitle => 'Send a drawing';

  @override
  String get mcoimg_drawNew => 'Draw a new MCOimg';

  @override
  String get mcoimg_drawShapes => 'Draw with shapes and text';

  @override
  String get mcoimg_importPicture => 'Import a picture';

  @override
  String get mcoimg_couldNotReadImage => 'Could not read that image';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version (${bytes}B)';
  }

  @override
  String get mcoimg_importTitle => 'Import image';

  @override
  String get mcoimg_size => 'Size';

  @override
  String get mcoimg_palette => 'Palette';

  @override
  String get mcoimg_paletteMonochrome => 'Monochrome';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => 'Dither';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return 'Using $profile, $width × $height to fit one packet';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bytes · 1 packet';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bytes · 1 packet · DOES NOT FIT';
  }

  @override
  String get mcoimg_useInEditor => 'Use in editor';

  @override
  String get mcoimg_transportChannelData => 'Channel data';

  @override
  String get mcoimg_transportChannelText => 'Channel text';

  @override
  String get mcoimg_transportDirectMessage => 'Direct message';

  @override
  String get mcoimg_sendTitle => 'Send MCOimg';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget bytes';
  }

  @override
  String get mcoimg_airtime => 'Airtime';

  @override
  String get mcoimg_airtimeUnknown => 'unknown';

  @override
  String get mcoimg_conversionWarning =>
      'This encoding converts the drawing; colors or editability may change.';

  @override
  String get mcoimg_doesNotFit => 'Does not fit';

  @override
  String get mcoimg_saveAsPng => 'Save as PNG';

  @override
  String get mcoimg_copyPayload => 'Copy payload';

  @override
  String get mcoimg_payloadCopied => 'Image payload copied';

  @override
  String get mcoimg_unsupportedFormat => 'Unsupported image format';

  @override
  String get mcoimg_decodeFailed => 'Couldn\'t show this image';

  @override
  String get mcoimg_editorTitle => 'Draw MCOimg';

  @override
  String get mcoimg_textTitle => 'Text';

  @override
  String get mcoimg_textHint => 'Text to draw';

  @override
  String get mcoimg_canvasSize => 'Canvas size';

  @override
  String get mcoimg_previewAndSend => 'Preview & send';

  @override
  String get mcoimg_toolPencil => 'Pencil';

  @override
  String get mcoimg_toolEraser => 'Eraser';

  @override
  String get mcoimg_toolFill => 'Fill';

  @override
  String get mcoimg_toolPickColor => 'Pick color';

  @override
  String get mcoimg_toolDot => 'Dot';

  @override
  String get mcoimg_toolLine => 'Line';

  @override
  String get mcoimg_toolRectangle => 'Rectangle';

  @override
  String get mcoimg_toolEllipse => 'Ellipse';

  @override
  String get mcoimg_redo => 'Redo';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes bytes over';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Estimated airtime (1 packet, this radio)';

  @override
  String get mcoimg_encoding => 'Encoding…';

  @override
  String get mcoimg_compressingFurther =>
      'Looking for a smaller encoding. You can send now.';

  @override
  String get mcoimg_senderNameUnknown =>
      'Send is available once the radio\'s name is known.';

  @override
  String get mcoimg_radioDisconnected => 'Connect a radio to send this image.';

  @override
  String get mcoimg_previewFailed =>
      'This encoding didn\'t decode back correctly, so it can\'t be sent.';

  @override
  String get mcoimg_encodeFailed =>
      'This drawing can\'t be encoded. Try fewer colors or less text.';

  @override
  String get mcoimg_flattenToV3 =>
      'Flatten to v3 (not editable, text becomes pixels)';

  @override
  String get mcoimg_flattenWarning =>
      'Lines, shapes and text become pixels. Receivers can\'t edit them.';

  @override
  String get mcoimg_keepEditing => 'Keep editing';

  @override
  String get mcoimg_sendFailed =>
      'The image wasn\'t sent. Your drawing is kept.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'The radio didn\'t confirm the image, so it may not have been sent. Your drawing is kept.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'The image no longer fits one packet. Your drawing is kept.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'The connection changed. Check the preview and send again.';

  @override
  String get mcoimg_imagePreview => 'Image';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Original text';

  @override
  String get mcoimg_sendFailedRow => 'Not sent';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Not confirmed';

  @override
  String get mcoimg_toolSelect => 'Select and move';

  @override
  String get mcoimg_toolPan => 'Move view';

  @override
  String get mcoimg_toolPath => 'Path';

  @override
  String get mcoimg_toolWave => 'Curve';

  @override
  String get mcoimg_strokeColor => 'Line color';

  @override
  String get mcoimg_fillColor => 'Fill color';

  @override
  String get mcoimg_noFill => 'No fill';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Line width $width';
  }

  @override
  String get mcoimg_thinner => 'Thinner line';

  @override
  String get mcoimg_thicker => 'Thicker line';

  @override
  String get mcoimg_closedShape => 'Closed shape';

  @override
  String get mcoimg_finishPath => 'Finish path';

  @override
  String get mcoimg_layers => 'Layers';

  @override
  String get mcoimg_pixelLayer => 'Pixel layer';

  @override
  String mcoimg_layerText(String text) {
    return 'Text: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Group';

  @override
  String get mcoimg_bringForward => 'Bring forward';

  @override
  String get mcoimg_sendBackward => 'Send backward';

  @override
  String get mcoimg_showLayer => 'Show layer';

  @override
  String get mcoimg_hideLayer => 'Hide layer';

  @override
  String get mcoimg_hiddenNotSent =>
      'Hidden layers stay here but are not sent.';

  @override
  String get mcoimg_applyStyle => 'Use current colors and width';

  @override
  String get mcoimg_editText => 'Edit text';

  @override
  String get mcoimg_deeperCurve => 'Deeper curve';

  @override
  String get mcoimg_shallowerCurve => 'Shallower curve';

  @override
  String get mcoimg_flipCurve => 'Flip curve';

  @override
  String get mcoimg_zoomIn => 'Zoom in';

  @override
  String get mcoimg_zoomOut => 'Zoom out';

  @override
  String get mcoimg_fitToView => 'Fit to view';

  @override
  String get mcoimg_pixelGrid => 'Pixel grid';

  @override
  String get mcoimg_customSize => 'Custom size';

  @override
  String get mcoimg_width => 'Width';

  @override
  String get mcoimg_height => 'Height';

  @override
  String get mcoimg_sizeRange => '1 to 256';

  @override
  String get mcoimg_apply => 'Apply';

  @override
  String get mcoimg_pixelPresets => 'Pixel drawing';

  @override
  String get mcoimg_vectorPresets => 'Shapes and text';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Grayscale $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Wide range $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Current palette';

  @override
  String get mcoimg_paletteRemapNote =>
      'Colors already drawn change to the nearest color in the new palette.';

  @override
  String get mcoimg_customColor => 'Custom color';

  @override
  String get mcoimg_customColorRequested => 'Requested';

  @override
  String get mcoimg_customColorNearest => 'Nearest in palette';

  @override
  String get mcoimg_red => 'Red';

  @override
  String get mcoimg_green => 'Green';

  @override
  String get mcoimg_blue => 'Blue';

  @override
  String get mcoimg_useColor => 'Use color';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Color $hex';
  }

  @override
  String get mcoimg_transparent => 'Transparent';

  @override
  String get mcoimg_clearTitle => 'Clear the canvas?';

  @override
  String get mcoimg_clearMessage => 'Everything you drew will be removed.';

  @override
  String get mcoimg_discardTitle => 'Discard this drawing?';

  @override
  String get mcoimg_discardMessage =>
      'Your changes to this drawing will be lost.';

  @override
  String get mcoimg_discard => 'Discard';

  @override
  String get mcoimg_tooManyColors =>
      'This drawing already uses 64 colors. Pick a color it already uses.';

  @override
  String get mcoimg_noTransparentColor =>
      'Every color of this palette is in the picture, so none is left to mark as transparent.';

  @override
  String get mcoimg_transparencyDropped =>
      'This palette has no color to spare for transparency, so see-through parts are now white.';

  @override
  String get mcoimg_textUnsupported =>
      'This text has characters that can\'t be sent.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Text size $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'Box reaches the right edge';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Box width $width';
  }

  @override
  String get mcoimg_alignLeft => 'Left';

  @override
  String get mcoimg_alignCenter => 'Center';

  @override
  String get mcoimg_alignRight => 'Right';

  @override
  String get mcoimg_sizePending => 'Measuring size…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget bytes · fits';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget bytes · $over over';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Drawing canvas, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'More options';

  @override
  String get mcoimg_textSheetTitle => 'Text';

  @override
  String get mcoimg_importTooLarge => 'That picture is too large to import';

  @override
  String get mcoimg_importCrop => 'Crop';

  @override
  String get mcoimg_cropAspectOriginal => 'Original';

  @override
  String get mcoimg_cropAspectSquare => 'Square';

  @override
  String get mcoimg_cropAspectFree => 'Free';

  @override
  String get mcoimg_cropReset => 'Reset crop';

  @override
  String get mcoimg_cropAreaLabel =>
      'Crop area. Drag to move it, or drag a corner to resize it.';

  @override
  String get mcoimg_importPreview => 'Preview';

  @override
  String get mcoimg_importOriginal => 'Original';

  @override
  String get mcoimg_importResult => 'As sent';

  @override
  String get mcoimg_importQuality => 'Size and colors';

  @override
  String get mcoimg_scaling => 'Scaling';

  @override
  String get mcoimg_scalingPixelArt => 'Pixel art';

  @override
  String get mcoimg_scalingPhoto => 'Photo';

  @override
  String get mcoimg_scalingHelp =>
      'Pixel art keeps hard edges and exact colors. Photo blends neighboring pixels for smoother shading.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count colors';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count shades of gray';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count colors, extended set';
  }

  @override
  String get mcoimg_paletteExact =>
      'This palette has every color in the picture.';

  @override
  String get mcoimg_transparency => 'Transparency';

  @override
  String get mcoimg_transparencyHelp =>
      'MCOimg pixels are either fully see-through or solid. Partly see-through pixels become transparent or are blended onto a background color.';

  @override
  String get mcoimg_transparencyKeep => 'Keep transparent';

  @override
  String get mcoimg_transparencyFill => 'Fill background';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Transparent below $percent% opacity';
  }

  @override
  String get mcoimg_backgroundColor => 'Background color';

  @override
  String get mcoimg_colorWhite => 'White';

  @override
  String get mcoimg_colorLightGray => 'Light gray';

  @override
  String get mcoimg_colorDarkGray => 'Dark gray';

  @override
  String get mcoimg_colorBlack => 'Black';

  @override
  String get mcoimg_colorRed => 'Red';

  @override
  String get mcoimg_colorGreen => 'Green';

  @override
  String get mcoimg_colorBlue => 'Blue';

  @override
  String get mcoimg_colorYellow => 'Yellow';

  @override
  String get mcoimg_bytesLabel => 'Bytes';

  @override
  String get mcoimg_format => 'Format';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Updating preview…';

  @override
  String get mcoimg_tryHarder => 'Try harder';

  @override
  String get mcoimg_tryHarderHelp =>
      'Searches longer for a smaller encoding. This can take a while.';

  @override
  String get mcoimg_tryingHarder => 'Trying harder…';

  @override
  String get mcoimg_tooBigTitle => 'Too big to send as is';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'It is $over bytes over the one-packet limit. You can still open it in the editor and simplify it, or pick a smaller size or palette.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Send as a photo instead';

  @override
  String get mcoimg_optimizeToFit => 'Optimize to fit';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'The drawing does not fit in one packet. Pick a version that does. Nothing changes until you choose one.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Now';

  @override
  String get mcoimg_fitExactPalette => 'Same colors, smaller palette';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Fewer colors: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Smaller: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'No smaller version fits. Simplify the drawing or use fewer colors.';

  @override
  String get mcoimg_fitSearching => 'Looking for versions that fit…';

  @override
  String get mcoimg_useThisVersion => 'Use this version';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes bytes';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name started a chess game with $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name played $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name resigned';
  }

  @override
  String get chess_noticeWatch => 'Watch';

  @override
  String get appSettings_gameNotices => 'Game notices in channels';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Show chess games in the channel chat. Hide them for one channel from its menu. Hiding them does not stop the game.';

  @override
  String get channels_gameNotices => 'Game notices';

  @override
  String get channels_gameNoticesShown => 'Shown in this channel';

  @override
  String get channels_gameNoticesHidden => 'Hidden in this channel';

  @override
  String get channels_gameNoticesDefault => 'Using the app default';

  @override
  String get chess_moveConfirmTitle => 'Play this move?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Are you sure you want to play $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Play move';

  @override
  String get companionCli_title => 'Companion CLI';

  @override
  String get companionCli_noReply => 'No reply received.';

  @override
  String get companionCli_requiresFirmware =>
      'Requires firmware v1.18+ (ver code 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Run commands on this companion radio';

  @override
  String get settings_contactsAndPrivacy => 'Contacts & Privacy';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Chat text size: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'You can also pinch with two fingers in a chat';

  @override
  String get appSettings_chatTextSizeSample =>
      'This is how your messages will look.';

  @override
  String get appSettings_chatTextSizeReset => 'Reset to default size';

  @override
  String get chat_messagePrivately => 'Message privately';

  @override
  String chat_senderNotHeard(String name) {
    return 'No advert heard from $name yet, so they can\'t be messaged privately.';
  }

  @override
  String get chat_addSenderTitle => 'Add to contacts?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name isn\'t in your contacts. Add them to send a private message?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Which $name?';
  }

  @override
  String get chat_pickSenderSubtitle => 'More than one node uses this name';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Contacts full ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Choose a contact to replace with $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'Contacts are full and every contact is a favorite. Remove one first.';

  @override
  String get chat_leastRecentlyActive => 'least recently active';

  @override
  String get chat_replaceContactTitle => 'Replace contact?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Remove $oldName from the radio\'s contacts and add $newName? Chat history with $oldName is kept.';
  }

  @override
  String get chat_replaceContactConfirm => 'Replace';

  @override
  String get shareChannel_title => 'Share channel';

  @override
  String get shareChannel_scanHint => 'Scan this code to join the channel';

  @override
  String get shareChannel_warning =>
      'Anyone with this code can read and write in this channel. Share it only with people you trust.';

  @override
  String get shareChannel_copyLink => 'Copy link';

  @override
  String get shareChannel_linkCopied => 'Channel link copied';

  @override
  String get shareChannel_shareFailed => 'Couldn\'t share the channel';

  @override
  String channelSender_options(String name) {
    return 'Options for $name';
  }

  @override
  String get scanner_noRadiosTitle => 'No radios found';

  @override
  String get scanner_checkRadioOn => 'Is the radio switched on and close by?';

  @override
  String get scanner_checkNotInUse =>
      'Is it already connected to another phone or app? Disconnect it there first.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Is Bluetooth on, and is this app allowed to use it?';

  @override
  String get scanner_scanFailedTitle => 'The scan didn\'t work';

  @override
  String get scanner_scanFailedMessage =>
      'Turn Bluetooth off and on again, then tap Scan.';

  @override
  String get scanner_locationOffMessage =>
      'This version of Android needs Location to find Bluetooth devices. Turn on Location, then tap Scan.';

  @override
  String get scanner_notAllowedTitle =>
      'This app isn\'t allowed to use Bluetooth';

  @override
  String get scanner_notAllowedMessage =>
      'Open your device\'s settings, allow Bluetooth for this app, then tap Scan again.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Open Android settings, then Apps, then this app, then Permissions. Allow Nearby devices (on Android 11 or older, allow Location), then tap Scan again.';

  @override
  String get login_passwordRejected =>
      'That password was not accepted. Check it and try again.';

  @override
  String get login_noAnswer =>
      'No answer. It may be off or out of range, or the password may be wrong: a wrong password often gets no reply. Check the password, or change the routing here, then try again.';

  @override
  String get login_notSent =>
      'The login could not be sent. Check that your radio is still connected, then try again.';

  @override
  String get login_usingSavedPassword => 'Logging in with your saved password…';

  @override
  String get snrIndicator_about =>
      'This icon shows how well your radio hears nearby repeaters. More bars mean a stronger signal.';

  @override
  String get snrIndicator_noneHeard =>
      'Your radio has not heard a repeater directly yet. When it does, the signal shows here and you can tap it to see the list.';

  @override
  String get contacts_showOnMap => 'Show on map';

  @override
  String get contacts_myCode => 'My code';

  @override
  String get nav_chats => 'Chats';

  @override
  String get chats_search => 'Search chats and messages';

  @override
  String get chats_filterPeople => 'People';

  @override
  String get chats_noUnread => 'Nothing unread';

  @override
  String get chats_noPeople => 'No messages with people yet';

  @override
  String get chats_noPeopleHint =>
      'Pick a contact to write to. Your conversations then show up here.';

  @override
  String get chats_empty => 'No chats yet';

  @override
  String get chats_emptyHint =>
      'Tap + to write to someone or add a channel. Your conversations show up here.';

  @override
  String get chats_new => 'New chat or channel';

  @override
  String get chats_messageContact => 'Message a contact';

  @override
  String get chats_noContactsHint =>
      'Add a contact first, then you can write to them.';

  @override
  String get chats_manageChannels => 'Manage channels';

  @override
  String get chats_pin => 'Pin to top';

  @override
  String get chats_unpin => 'Unpin';

  @override
  String get chats_pinned => 'Pinned';

  @override
  String get chats_markAllReadConfirm =>
      'Mark every chat and channel as read? This cannot be undone.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Messages';

  @override
  String get chats_nothingFound => 'Nothing found';

  @override
  String chats_showAll(int count) {
    return 'Show all ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'Showing the newest $count messages. Type more to narrow the search.';
  }

  @override
  String get radioStats_dotHint =>
      'The dot in the top bar blinks while your radio is sending or receiving.';

  @override
  String get pathTrace_notAvailableHint =>
      'A node on the route may be out of range or switched off.';

  @override
  String get settingsSearch_hint => 'Search settings';

  @override
  String get settingsSearch_noResults => 'No matching settings';

  @override
  String get settingsSearch_wordsNodeName =>
      'my name, username, nickname, rename';

  @override
  String get settingsSearch_wordsRadio => 'LoRa, preset, range';

  @override
  String get settingsSearch_wordsTxPower =>
      'transmit power, signal strength, range';

  @override
  String get settingsSearch_wordsLocation =>
      'position, GPS, coordinates, where I am';

  @override
  String get settingsSearch_wordsShareLocation =>
      'share my location, hide my location, position, tracking';

  @override
  String get settingsSearch_wordsTelemetry => 'sensors, temperature, battery';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'add people automatically, new contacts';

  @override
  String get settingsSearch_wordsTheme =>
      'dark mode, night mode, light mode, appearance';

  @override
  String get settingsSearch_wordsColorTheme => 'colors, style, background';

  @override
  String get settingsSearch_wordsTextSize =>
      'font size, bigger text, larger letters, zoom';

  @override
  String get settingsSearch_wordsLanguage => 'change language, English';

  @override
  String get settingsSearch_wordsNotifications =>
      'alerts, sounds, mute, silence';

  @override
  String get settingsSearch_wordsImages => 'pictures, photos, camera';

  @override
  String get settingsSearch_wordsBattery =>
      'battery percentage, wrong battery level, charge';

  @override
  String get settingsSearch_wordsUnits =>
      'kilometers, miles, distance, meters, feet';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'download map, save map, no internet';

  @override
  String get settingsSearch_wordsMapType =>
      'satellite, map style, map type, topographic';

  @override
  String get settingsSearch_wordsFilter =>
      'spam, block, hide messages, junk, mute words';

  @override
  String get settingsSearch_wordsTranslation =>
      'translate messages, foreign language';

  @override
  String get settingsSearch_wordsBackup =>
      'save my data, transfer, new phone, import, export';

  @override
  String get settingsSearch_wordsReboot =>
      'restart, reset, frozen, not responding';

  @override
  String get settingsSearch_wordsDelete => 'remove, clear, erase, reset';

  @override
  String get settingsSearch_wordsClock => 'clock, wrong time, date';

  @override
  String get settingsSearch_wordsLogs =>
      'report a problem, troubleshooting, diagnostics, errors';

  @override
  String get settingsSearch_wordsAbout => 'app version, licenses, help';

  @override
  String get radioStats_noRepeaters => 'None in the last 30 minutes';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString packets',
      one: '1 packet',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Repeaters Heard';

  @override
  String get repeatersHeard_info =>
      'Repeaters your radio heard in the last 30 minutes (adverts, flood packets and scan answers)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Repeaters ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Sort: $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString of $totalString';
  }

  @override
  String repeatersHeard_countOfTotalLabel(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$countString of $totalString packets',
      one: '$countString of 1 packet',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first or $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first or $count more',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Which one?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'These contacts share the ID $id, so the app can\'t tell which one your radio heard';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Identify Repeaters';

  @override
  String get repeatersHeard_identifyDescription =>
      'Asks the repeaters in range to identify themselves, so quiet ones are listed and shared IDs can be named';

  @override
  String get repeatersHeard_identifySend => 'Send Request';

  @override
  String get repeatersHeard_identifySent =>
      'Request sent. Answers can take a few seconds to arrive.';

  @override
  String get repeatersHeard_sortPackets => 'Packets';

  @override
  String get repeatersHeard_sortLastHeard => 'Last Heard';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Packets Heard';

  @override
  String packetsHeard_description(int count) {
    return 'Newest first. The app keeps the last $count';
  }

  @override
  String get packetsHeard_empty => 'Packets your radio hears appear here';

  @override
  String get packetsHeard_noMatches => 'No packets match your filter';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new',
      one: '1 new',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count new packets',
      one: 'Show 1 new packet',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Packets';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Packets ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Packets ($shown of $total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return 'in $minutes min';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return 'in $duration';
  }

  @override
  String get packetsHeard_duplicates => 'Duplicates';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent% of $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Show only packets heard more than once';

  @override
  String get packetsHeard_averageHops => 'Avg Hops';

  @override
  String packetsHeard_maxHops(int count) {
    return 'max $count';
  }

  @override
  String get packetsHeard_perMinute => 'Per Minute';

  @override
  String get packetsHeard_average => 'avg';

  @override
  String get packetsHeard_types => 'Types';

  @override
  String get packetsHeard_tapToFilter => 'Tap to filter';

  @override
  String packetsHeard_typeCode(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'grp': 'GRP',
      'dat': 'DAT',
      'adv': 'ADV',
      'dm': 'DM',
      'ack': 'ACK',
      'multi': 'MULTI',
      'pth': 'PTH',
      'req': 'REQ',
      'rsp': 'RSP',
      'anon': 'ANON',
      'trc': 'TRC',
      'ctl': 'CTL',
      'raw': 'RAW',
      'bad': 'BAD',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_typeCodeOther(int number) {
    return 'T$number';
  }

  @override
  String get packetsHeard_clearFilter => 'Clear Filter';

  @override
  String get packetsHeard_typeAdvert => 'Advert';

  @override
  String get packetsHeard_typeChannelMessage => 'Channel Message';

  @override
  String get packetsHeard_typeChannelData => 'Channel Data';

  @override
  String get packetsHeard_typeDirectMessage => 'Direct Message';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Path';

  @override
  String get packetsHeard_typeTrace => 'Trace';

  @override
  String get packetsHeard_typeRequest => 'Request';

  @override
  String get packetsHeard_typeResponse => 'Response';

  @override
  String get packetsHeard_typeAnonRequest => 'Anonymous Request';

  @override
  String get packetsHeard_typeControl => 'Control';

  @override
  String get packetsHeard_typeMultipart => 'Multipart';

  @override
  String get packetsHeard_typeRaw => 'Raw';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Type $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Unreadable';

  @override
  String packetsHeard_db(String value) {
    return '${value}dB';
  }

  @override
  String packetsHeard_dbm(int value) {
    return '${value}dBm';
  }

  @override
  String packetsHeard_byteCount(int count) {
    return '${count}B';
  }

  @override
  String packetsHeard_ms(int ms) {
    return '${ms}ms';
  }

  @override
  String packetsHeard_seconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String packetsHeard_snrLabel(String value) {
    return 'SNR $value dB';
  }

  @override
  String packetsHeard_rssiLabel(int value) {
    return 'RSSI $value dBm';
  }

  @override
  String packetsHeard_copyMark(int number, int total) {
    return '$number/$total';
  }

  @override
  String packetsHeard_heardOf(int number, int total) {
    return 'Heard $number of $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Duplicate $number';
  }

  @override
  String packetsHeard_copyNumber(int number) {
    return '#$number';
  }

  @override
  String packetsHeard_after(String time) {
    return '+$time';
  }

  @override
  String get packetsHeard_via => 'via';

  @override
  String packetsHeard_moreHops(int count) {
    return '$count more';
  }

  @override
  String get packetsHeard_markYours => 'Yours';

  @override
  String get packetsHeard_markYourScan => 'Your Scan';

  @override
  String get packetsHeard_markNew => 'New';

  @override
  String get packetsHeard_markBadSignature => 'Bad Signature';

  @override
  String get packetsHeard_otherChannel => 'Other channel';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Channel $hash';
  }

  @override
  String get packetsHeard_encrypted => 'encrypted';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Picture from $sender · part $part of $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Picture from $sender · repair part';
  }

  @override
  String get packetsHeard_picture => 'Picture';

  @override
  String packetsHeard_dataType(String type) {
    return 'Data type $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Confirms your message';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'parts',
      one: 'part',
    );
    return '$count more $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'hops',
      one: 'hop',
    );
    return '$done of $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'done';

  @override
  String get packetsHeard_discoverRequest => 'Discover Request';

  @override
  String get packetsHeard_discoverAnswer => 'Discover Answer';

  @override
  String packetsHeard_tag(String tag) {
    return 'tag $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'heard you at $snr';
  }

  @override
  String get packetsHeard_time => 'Time';

  @override
  String get packetsHeard_path => 'Path';

  @override
  String get packetsHeard_pathZeroHop => 'Heard straight from the sender';

  @override
  String get packetsHeard_route => 'Route';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hops',
      one: 'hop',
    );
    return '$count $_temp0 to go';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'region $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Unknown region';

  @override
  String get packetsHeard_regionNowhere => 'Not passed on';

  @override
  String get packetsHeard_allRegions => 'all regions';

  @override
  String get packetsHeard_signal => 'Signal';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'First Heard';

  @override
  String get packetsHeard_sentAt => 'Sent At';

  @override
  String get packetsHeard_compression => 'Compression';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Key';

  @override
  String get packetsHeard_name => 'Name';

  @override
  String get packetsHeard_location => 'Location';

  @override
  String get packetsHeard_locationNotShared => 'Not shared';

  @override
  String get packetsHeard_signedAt => 'Signed At';

  @override
  String get packetsHeard_snrPerHop => 'SNR per Hop';

  @override
  String get packetsHeard_bytes => 'Bytes';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bytes',
      one: 'byte',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return 'about $ms ms on air';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'about $seconds s on air';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Header',
      'transportCodes': 'Transport Codes',
      'pathLength': 'Path Length',
      'path': 'Path',
      'snrs': 'SNRs',
      'destination': 'Destination',
      'source': 'Source',
      'senderKey': 'Sender Key',
      'mac': 'MAC',
      'encrypted': 'Encrypted',
      'channelHash': 'Channel Hash',
      'publicKey': 'Public Key',
      'timestamp': 'Timestamp',
      'signature': 'Signature',
      'flags': 'Flags',
      'location': 'Location',
      'features': 'Features',
      'name': 'Name',
      'ackCode': 'ACK Code',
      'multipart': 'Parts',
      'tag': 'Tag',
      'authCode': 'Auth Code',
      'traceFlags': 'Flags',
      'traceRoute': 'Route',
      'controlType': 'Subtype',
      'typeFilter': 'Type Filter',
      'since': 'Since',
      'snr': 'SNR',
      'key': 'Key',
      'other': 'Data',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Transport Flood',
      'flood': 'Flood',
      'direct': 'Direct',
      'other': 'Transport Direct',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_headerValue(String route, String type, int version) {
    return '$route · $type · v$version';
  }

  @override
  String packetsHeard_pathLengthValue(int count, int width) {
    String _temp0 = intl.Intl.pluralLogic(
      width,
      locale: localeName,
      other: 'bytes',
      one: 'byte',
    );
    return '$count x $width $_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    return '$width-byte IDs';
  }

  @override
  String get packetsHeard_decrypted => 'decrypted';

  @override
  String get packetsHeard_signatureValid => 'Matches the key';

  @override
  String get packetsHeard_sinceAny => 'Any time';

  @override
  String get packetsHeard_copyAll => 'Copy All';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Copy $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return '$name copied';
  }

  @override
  String get packetsHeard_bytesCopied => 'Packet bytes copied';

  @override
  String get packetsHeard_openContact => 'Open Contact';

  @override
  String get packetsHeard_viewPath => 'View Path';

  @override
  String get radioStats_sectionRepeaters => 'Repeaters Seen';

  @override
  String get radioStats_settingsSummary =>
      'Signal, packets, repeaters, and airtime';

  @override
  String get radioStats_noReply =>
      'No reply from the radio yet. Radio Stats needs companion firmware v1.11 or newer';

  @override
  String radioStats_signalDescription(String span) {
    return 'Noise floor and the packets your radio heard, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Noise floor and packet RSSI, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Noise floor $min to $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'Packet RSSI $min to $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Noise floor';

  @override
  String get radioStats_legendPackets => 'Packet RSSI';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get radioStats_axisNow => 'now';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'packets per minute';

  @override
  String get radioStats_axisSecondsPerMinute => 'seconds on air per minute';

  @override
  String get radioStats_sectionPackets => 'Recent Packets';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Packets your radio heard, $span';
  }

  @override
  String get radioStats_lastPacket => 'Last Packet';

  @override
  String radioStats_secondsAgo(int seconds) {
    return '${seconds}s ago';
  }

  @override
  String get radioStats_heard => 'Heard';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes min';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Packets heard each minute, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Most in one minute: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'None in the last $minutes min';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Repeaters your radio heard, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString more';
  }

  @override
  String get radioStats_timeOnAir => 'Time on Air';

  @override
  String radioStats_averageOver(int minutes) {
    return 'average over $minutes min';
  }

  @override
  String get radioStats_averageSinceStart => 'average, since start';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Time your radio spent sending and receiving, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Airtime Since Start';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Totals since your radio started $duration ago';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return 'last $minutes min';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return 'last $seconds s';
  }

  @override
  String get radioStats_accuracyNote =>
      'Data is most detailed when this window is open (read every 1s instead of 30s in the background)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Seconds on air each minute, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Transmit $tx s, receive $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'noise floor ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets packets',
      one: '1 packet',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Requests';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}s';
  }

  @override
  String get telemetry_shorterInterval => 'Shorter interval';

  @override
  String get telemetry_longerInterval => 'Longer interval';

  @override
  String get telemetry_fewerRequests => 'Fewer requests';

  @override
  String get telemetry_moreRequests => 'More requests';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Enter a number from $min to $max';
  }

  @override
  String get telemetry_start => 'Start';

  @override
  String get telemetry_stop => 'Stop';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Request $current of $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Next in ${seconds}s';
  }

  @override
  String get telemetry_autoWaiting => 'Waiting…';

  @override
  String get telemetry_autoNoReply => 'No reply to the last request';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests',
      one: '1 request',
    );
    return 'Every ${seconds}s, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Updated $time';
  }

  @override
  String get telemetry_history => 'History';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replies since $time',
      one: '1 reply since $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo => 'Charts start with the second reply';

  @override
  String get telemetry_moreRepliesHint =>
      'Charts start with the second reply. Start Autorefresh, or refresh, to collect more.';

  @override
  String get telemetry_noReplyTitle => 'No reply';

  @override
  String get telemetry_rememberReplies => 'Remember Replies';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Last $count replies, with GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Nothing saved yet';

  @override
  String telemetry_savedSince(int count, String date) {
    return '$count saved, since $date';
  }

  @override
  String get telemetry_clearSaved => 'Clear Saved Replies';

  @override
  String get telemetry_clearSavedTitle => 'Clear saved replies?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'This deletes $count saved replies from this node.',
      one: 'This deletes 1 saved reply from this node.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle => 'Stop remembering replies?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Turning this off deletes $count saved replies from this node.',
      one: 'Turning this off deletes 1 saved reply from this node.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Turn Off';

  @override
  String get telemetry_rangeVisit => 'This Visit';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Days',
      one: '1 Day',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'All';

  @override
  String get telemetry_table => 'Table';

  @override
  String get telemetry_charts => 'Charts';

  @override
  String get telemetry_joinDots => 'Join the Dots';

  @override
  String telemetry_min(String value) {
    return 'Min $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Avg $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Max $value';
  }

  @override
  String get telemetry_visitsNote => 'A dashed line marks a new visit.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positions',
      one: '1 position',
    );
    return '$_temp0';
  }

  @override
  String telemetry_chartDescription(
    String label,
    int count,
    String min,
    String max,
    String latest,
  ) {
    return '$label: $count replies, from $min to $max, latest $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Telemetry History';
}
