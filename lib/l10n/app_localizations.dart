import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bg.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bg'),
    Locale('cs'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hu'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'PT'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sv'),
    Locale('uk'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'MeshCore Open'**
  String get appTitle;

  /// No description provided for @nav_contacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get nav_contacts;

  /// No description provided for @nav_channels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get nav_channels;

  /// No description provided for @nav_map.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get nav_map;

  /// No description provided for @common_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get common_cancel;

  /// No description provided for @common_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get common_ok;

  /// No description provided for @common_connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get common_connect;

  /// No description provided for @common_unknownDevice.
  ///
  /// In en, this message translates to:
  /// **'Unknown Device'**
  String get common_unknownDevice;

  /// No description provided for @common_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get common_save;

  /// No description provided for @common_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get common_delete;

  /// No description provided for @common_deleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get common_deleteAll;

  /// No description provided for @common_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get common_close;

  /// No description provided for @common_done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get common_done;

  /// No description provided for @common_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get common_edit;

  /// No description provided for @common_add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get common_add;

  /// No description provided for @common_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get common_settings;

  /// No description provided for @common_disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get common_disconnect;

  /// No description provided for @common_connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get common_connected;

  /// No description provided for @common_disconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get common_disconnected;

  /// No description provided for @common_create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get common_create;

  /// No description provided for @common_continue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get common_continue;

  /// No description provided for @common_share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get common_share;

  /// No description provided for @common_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get common_copy;

  /// No description provided for @common_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get common_retry;

  /// No description provided for @common_hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get common_hide;

  /// No description provided for @common_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get common_remove;

  /// No description provided for @common_undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get common_undo;

  /// No description provided for @messageStatus_sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get messageStatus_sent;

  /// No description provided for @messageStatus_delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered. The contact confirmed they got it.'**
  String get messageStatus_delivered;

  /// No description provided for @messageStatus_pending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get messageStatus_pending;

  /// No description provided for @messageStatus_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send'**
  String get messageStatus_failed;

  /// No description provided for @messageStatus_repeated.
  ///
  /// In en, this message translates to:
  /// **'Heard repeated'**
  String get messageStatus_repeated;

  /// No description provided for @messageStatus_failedChannel.
  ///
  /// In en, this message translates to:
  /// **'Your radio couldn\'t send this message.'**
  String get messageStatus_failedChannel;

  /// No description provided for @messageStatus_resending.
  ///
  /// In en, this message translates to:
  /// **'Not heard through enough repeaters yet. Resent {resends} of {maxResends} times.'**
  String messageStatus_resending(int resends, int maxResends);

  /// No description provided for @messageStatus_hopsNotReached.
  ///
  /// In en, this message translates to:
  /// **'Sent, but only heard back through {hops} of {required} repeaters. It may still have gone further than your radio can hear.'**
  String messageStatus_hopsNotReached(int hops, int required);

  /// No description provided for @messageStatus_sentChannel.
  ///
  /// In en, this message translates to:
  /// **'Sent. Channels don\'t confirm delivery, so this only means your radio sent it.'**
  String get messageStatus_sentChannel;

  /// No description provided for @messageStatus_sentDirect.
  ///
  /// In en, this message translates to:
  /// **'Sent. Waiting for the contact to confirm.'**
  String get messageStatus_sentDirect;

  /// No description provided for @messageStatus_heardRepeatedCount.
  ///
  /// In en, this message translates to:
  /// **'Heard repeated {count, plural, =1{once} other{{count} times}}. Nearby repeaters passed it on.'**
  String messageStatus_heardRepeatedCount(int count);

  /// No description provided for @urlImage_enable.
  ///
  /// In en, this message translates to:
  /// **'Enable URL images'**
  String get urlImage_enable;

  /// No description provided for @urlImage_possible.
  ///
  /// In en, this message translates to:
  /// **'Possible URL image; enable it in Settings.'**
  String get urlImage_possible;

  /// No description provided for @urlImage_disabledInAppSettings.
  ///
  /// In en, this message translates to:
  /// **'Turned off in app settings'**
  String get urlImage_disabledInAppSettings;

  /// No description provided for @common_reboot.
  ///
  /// In en, this message translates to:
  /// **'Reboot'**
  String get common_reboot;

  /// No description provided for @common_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get common_loading;

  /// No description provided for @common_notAvailable.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get common_notAvailable;

  /// No description provided for @common_percentValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String common_percentValue(int percent);

  /// No description provided for @common_autoRefresh.
  ///
  /// In en, this message translates to:
  /// **'Autorefresh'**
  String get common_autoRefresh;

  /// No description provided for @common_interval.
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get common_interval;

  /// No description provided for @connectionChoiceUsbLabel.
  ///
  /// In en, this message translates to:
  /// **'USB'**
  String get connectionChoiceUsbLabel;

  /// No description provided for @connectionChoiceBluetoothLabel.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get connectionChoiceBluetoothLabel;

  /// No description provided for @connectionChoiceTcpLabel.
  ///
  /// In en, this message translates to:
  /// **'TCP'**
  String get connectionChoiceTcpLabel;

  /// No description provided for @tcpHostLabel.
  ///
  /// In en, this message translates to:
  /// **'Endpoint'**
  String get tcpHostLabel;

  /// No description provided for @tcpHostHint.
  ///
  /// In en, this message translates to:
  /// **'192.168.40.10 / example.com'**
  String get tcpHostHint;

  /// No description provided for @tcpPortLabel.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get tcpPortLabel;

  /// No description provided for @tcpPortHint.
  ///
  /// In en, this message translates to:
  /// **'5000'**
  String get tcpPortHint;

  /// No description provided for @tcpErrorHostRequired.
  ///
  /// In en, this message translates to:
  /// **'Host is required.'**
  String get tcpErrorHostRequired;

  /// No description provided for @tcpErrorPortInvalid.
  ///
  /// In en, this message translates to:
  /// **'Port must be between 1 and 65535.'**
  String get tcpErrorPortInvalid;

  /// No description provided for @tcpErrorUnsupported.
  ///
  /// In en, this message translates to:
  /// **'TCP transport is not supported on this platform.'**
  String get tcpErrorUnsupported;

  /// No description provided for @tcpErrorTimedOut.
  ///
  /// In en, this message translates to:
  /// **'TCP connection timed out.'**
  String get tcpErrorTimedOut;

  /// No description provided for @tcpConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'TCP connection failed: {error}'**
  String tcpConnectionFailed(String error);

  /// No description provided for @usbScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a detected serial device and connect directly to your MeshCore node.'**
  String get usbScreenSubtitle;

  /// No description provided for @usbScreenStatus.
  ///
  /// In en, this message translates to:
  /// **'Select a USB device'**
  String get usbScreenStatus;

  /// No description provided for @usbScreenNote.
  ///
  /// In en, this message translates to:
  /// **'USB serial is active on supported Android devices and desktop platforms.'**
  String get usbScreenNote;

  /// No description provided for @usbScreenEmptyState.
  ///
  /// In en, this message translates to:
  /// **'No USB devices found. Plug one in and refresh.'**
  String get usbScreenEmptyState;

  /// No description provided for @usbScreenEmptyStateAuto.
  ///
  /// In en, this message translates to:
  /// **'No USB devices found. Plug one in and it shows up here.'**
  String get usbScreenEmptyStateAuto;

  /// No description provided for @usbErrorPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'USB permission was denied.'**
  String get usbErrorPermissionDenied;

  /// No description provided for @usbErrorDeviceMissing.
  ///
  /// In en, this message translates to:
  /// **'The selected USB device is no longer available.'**
  String get usbErrorDeviceMissing;

  /// No description provided for @usbErrorInvalidPort.
  ///
  /// In en, this message translates to:
  /// **'Select a valid USB device.'**
  String get usbErrorInvalidPort;

  /// No description provided for @usbErrorBusy.
  ///
  /// In en, this message translates to:
  /// **'Another USB connection request is already in progress.'**
  String get usbErrorBusy;

  /// No description provided for @usbErrorNotConnected.
  ///
  /// In en, this message translates to:
  /// **'No USB device is connected.'**
  String get usbErrorNotConnected;

  /// No description provided for @usbErrorOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to open the selected USB device.'**
  String get usbErrorOpenFailed;

  /// No description provided for @usbErrorConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to connect to the selected USB device.'**
  String get usbErrorConnectFailed;

  /// No description provided for @usbErrorUnsupported.
  ///
  /// In en, this message translates to:
  /// **'USB serial is not supported on this platform.'**
  String get usbErrorUnsupported;

  /// No description provided for @usbErrorAlreadyActive.
  ///
  /// In en, this message translates to:
  /// **'A USB connection is already active.'**
  String get usbErrorAlreadyActive;

  /// No description provided for @usbErrorNoDeviceSelected.
  ///
  /// In en, this message translates to:
  /// **'No USB device was selected.'**
  String get usbErrorNoDeviceSelected;

  /// No description provided for @usbErrorPortClosed.
  ///
  /// In en, this message translates to:
  /// **'The USB connection is not open.'**
  String get usbErrorPortClosed;

  /// No description provided for @usbErrorConnectTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Make sure the device has USB Companion firmware.'**
  String get usbErrorConnectTimedOut;

  /// No description provided for @usbFallbackDeviceName.
  ///
  /// In en, this message translates to:
  /// **'Web Serial Device'**
  String get usbFallbackDeviceName;

  /// No description provided for @usbStatus_searching.
  ///
  /// In en, this message translates to:
  /// **'Searching for USB devices...'**
  String get usbStatus_searching;

  /// No description provided for @usbConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'USB connection failed: {error}'**
  String usbConnectionFailed(String error);

  /// No description provided for @scanner_scanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning for devices...'**
  String get scanner_scanning;

  /// No description provided for @scanner_connecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting...'**
  String get scanner_connecting;

  /// No description provided for @scanner_disconnecting.
  ///
  /// In en, this message translates to:
  /// **'Disconnecting...'**
  String get scanner_disconnecting;

  /// No description provided for @scanner_notConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get scanner_notConnected;

  /// No description provided for @scanner_connectedTo.
  ///
  /// In en, this message translates to:
  /// **'Connected to {deviceName}'**
  String scanner_connectedTo(String deviceName);

  /// No description provided for @scanner_searchingDevices.
  ///
  /// In en, this message translates to:
  /// **'Searching for MeshCore devices...'**
  String get scanner_searchingDevices;

  /// No description provided for @scanner_tapToScan.
  ///
  /// In en, this message translates to:
  /// **'Tap Scan to find MeshCore devices'**
  String get scanner_tapToScan;

  /// No description provided for @scanner_connectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed: {error}'**
  String scanner_connectionFailed(String error);

  /// No description provided for @scanner_stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get scanner_stop;

  /// No description provided for @scanner_scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scanner_scan;

  /// No description provided for @scanner_bluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off'**
  String get scanner_bluetoothOff;

  /// No description provided for @scanner_bluetoothOffMessage.
  ///
  /// In en, this message translates to:
  /// **'Please turn on Bluetooth to scan for devices'**
  String get scanner_bluetoothOffMessage;

  /// Web only: title on Connect a radio when the browser can't connect a radio: it has neither Web Bluetooth nor Web Serial, or its Web Bluetooth can't be used and it has no Web Serial.
  ///
  /// In en, this message translates to:
  /// **'This browser can\'t connect to a radio'**
  String get scanner_browserCannotConnect;

  /// Web only: what to use when the browser cannot connect to a radio. Chrome, Edge, Android, HTTPS and MeshCore Open are names.
  ///
  /// In en, this message translates to:
  /// **'Open this page over HTTPS in Chrome or Edge on a computer, or in Chrome on Android. Or use the MeshCore Open app.'**
  String get scanner_browserCannotConnectMessage;

  /// No description provided for @scanner_enableBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Enable Bluetooth'**
  String get scanner_enableBluetooth;

  /// No description provided for @scanner_getNodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Need a new node?'**
  String get scanner_getNodeTitle;

  /// No description provided for @scanner_getNodeBody.
  ///
  /// In en, this message translates to:
  /// **'Wallet-sized, runs MeshCore, dual-band GPS, waterproof, 5-day battery.'**
  String get scanner_getNodeBody;

  /// No description provided for @scanner_getNodeAction.
  ///
  /// In en, this message translates to:
  /// **'Get one here'**
  String get scanner_getNodeAction;

  /// No description provided for @scanner_getNodeDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Affiliate link: each purchase supports MeshCore Open.'**
  String get scanner_getNodeDisclosure;

  /// Web only: title in the Bluetooth tab when the browser has Web Serial but cannot use Web Bluetooth (switched off by a flag or a policy, or no Bluetooth adapter).
  ///
  /// In en, this message translates to:
  /// **'Bluetooth isn\'t available in this browser or on this device. Connect over USB instead.'**
  String get scanner_bluetoothWebUnsupported;

  /// Web Bluetooth: the radio did not answer the connection within 15 seconds.
  ///
  /// In en, this message translates to:
  /// **'No answer from the radio. Make sure it is on, in range and not connected to another device. If it was paired with this device before, remove it from the system\'s Bluetooth settings and try again.'**
  String get scanner_webNoAnswer;

  /// Web Bluetooth: pairing with the radio was cancelled, failed or took longer than 60 seconds.
  ///
  /// In en, this message translates to:
  /// **'Pairing didn\'t finish. Try again and enter the radio\'s PIN when the system asks for it.'**
  String get scanner_webPairingFailed;

  /// Web Bluetooth: the browser no longer knows the radio picked earlier (Chrome on macOS forgets it once the link is down if it has not heard it advertise for 3 minutes), so only a new Scan finds it.
  ///
  /// In en, this message translates to:
  /// **'The browser lost track of the radio. Tap Scan and pick it again.'**
  String get scanner_webPickAgain;

  /// No description provided for @device_quickSwitch.
  ///
  /// In en, this message translates to:
  /// **'Quick switch'**
  String get device_quickSwitch;

  /// No description provided for @device_meshcore.
  ///
  /// In en, this message translates to:
  /// **'MeshCore'**
  String get device_meshcore;

  /// No description provided for @settings_title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// No description provided for @settings_deviceInfo.
  ///
  /// In en, this message translates to:
  /// **'Device Info'**
  String get settings_deviceInfo;

  /// No description provided for @settings_appSettings.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get settings_appSettings;

  /// No description provided for @settings_appSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications, messaging, and map preferences'**
  String get settings_appSettingsSubtitle;

  /// No description provided for @settings_exportData.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get settings_exportData;

  /// No description provided for @settings_exportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks and contact locations'**
  String get settings_exportSubtitle;

  /// No description provided for @backupRestore_title.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get backupRestore_title;

  /// No description provided for @backupRestore_backupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save app data and radio settings to a file'**
  String get backupRestore_backupSubtitle;

  /// No description provided for @backupRestore_restoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get backupRestore_restoreTitle;

  /// No description provided for @backupRestore_restoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Load app data and radio settings from a file'**
  String get backupRestore_restoreSubtitle;

  /// No description provided for @backupRestore_backupWarning.
  ///
  /// In en, this message translates to:
  /// **'Backups can include your radio\'s private key, channel keys, message history, saved passwords and API keys. Keep the file somewhere safe.'**
  String get backupRestore_backupWarning;

  /// No description provided for @backupRestore_passwordOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional: a password encrypts the file. Without one, the file is saved as plaintext.'**
  String get backupRestore_passwordOptional;

  /// No description provided for @backupRestore_importUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Check the password or choose a supported backup file.'**
  String get backupRestore_importUnavailable;

  /// No description provided for @backupRestore_unsupportedFile.
  ///
  /// In en, this message translates to:
  /// **'The file is not a supported backup.'**
  String get backupRestore_unsupportedFile;

  /// No description provided for @backupRestore_restoreInfo.
  ///
  /// In en, this message translates to:
  /// **'Restored items replace what is in the app and on your radio. Most items need a connected radio.'**
  String get backupRestore_restoreInfo;

  /// No description provided for @backupRestore_fileHeader.
  ///
  /// In en, this message translates to:
  /// **'Backup File'**
  String get backupRestore_fileHeader;

  /// No description provided for @backupRestore_chooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose File'**
  String get backupRestore_chooseFile;

  /// No description provided for @backupRestore_chooseFileHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to open a backup file'**
  String get backupRestore_chooseFileHint;

  /// No description provided for @backupRestore_deviceName.
  ///
  /// In en, this message translates to:
  /// **'Device Name'**
  String get backupRestore_deviceName;

  /// No description provided for @backupRestore_privateKey.
  ///
  /// In en, this message translates to:
  /// **'Private Key (sensitive)'**
  String get backupRestore_privateKey;

  /// No description provided for @backupRestore_publicKey.
  ///
  /// In en, this message translates to:
  /// **'Public Key'**
  String get backupRestore_publicKey;

  /// No description provided for @backupRestore_radioSettings.
  ///
  /// In en, this message translates to:
  /// **'Radio Settings'**
  String get backupRestore_radioSettings;

  /// No description provided for @backupRestore_regions.
  ///
  /// In en, this message translates to:
  /// **'Regions'**
  String get backupRestore_regions;

  /// No description provided for @backupRestore_location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get backupRestore_location;

  /// No description provided for @backupRestore_contactSettings.
  ///
  /// In en, this message translates to:
  /// **'Contact Settings'**
  String get backupRestore_contactSettings;

  /// No description provided for @backupRestore_privacySettings.
  ///
  /// In en, this message translates to:
  /// **'Privacy Settings'**
  String get backupRestore_privacySettings;

  /// No description provided for @backupRestore_contactsData.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get backupRestore_contactsData;

  /// No description provided for @backupRestore_perContactSettings.
  ///
  /// In en, this message translates to:
  /// **'Per-Contact Settings'**
  String get backupRestore_perContactSettings;

  /// No description provided for @backupRestore_contactGroups.
  ///
  /// In en, this message translates to:
  /// **'Contact Groups'**
  String get backupRestore_contactGroups;

  /// No description provided for @backupRestore_contactHistory.
  ///
  /// In en, this message translates to:
  /// **'Contact History'**
  String get backupRestore_contactHistory;

  /// No description provided for @backupRestore_channelsData.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get backupRestore_channelsData;

  /// No description provided for @backupRestore_channelFilters.
  ///
  /// In en, this message translates to:
  /// **'Message Filter Settings'**
  String get backupRestore_channelFilters;

  /// No description provided for @backupRestore_channelSettings.
  ///
  /// In en, this message translates to:
  /// **'Channel Settings'**
  String get backupRestore_channelSettings;

  /// No description provided for @backupRestore_communities.
  ///
  /// In en, this message translates to:
  /// **'Communities'**
  String get backupRestore_communities;

  /// No description provided for @backupRestore_channelHistory.
  ///
  /// In en, this message translates to:
  /// **'Channel History'**
  String get backupRestore_channelHistory;

  /// No description provided for @backupRestore_appSettings.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get backupRestore_appSettings;

  /// No description provided for @backupRestore_ipfsKey.
  ///
  /// In en, this message translates to:
  /// **'IPFS API Key (sensitive)'**
  String get backupRestore_ipfsKey;

  /// No description provided for @backupRestore_stadiaMapKey.
  ///
  /// In en, this message translates to:
  /// **'Stadia Maps API Key (sensitive)'**
  String get backupRestore_stadiaMapKey;

  /// No description provided for @backupRestore_contacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get backupRestore_contacts;

  /// No description provided for @backupRestore_discoveredContacts.
  ///
  /// In en, this message translates to:
  /// **'Discovered Contacts'**
  String get backupRestore_discoveredContacts;

  /// No description provided for @backupRestore_bookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get backupRestore_bookmarks;

  /// No description provided for @backupRestore_messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get backupRestore_messages;

  /// No description provided for @backupRestore_itemsHeader.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get backupRestore_itemsHeader;

  /// No description provided for @backupRestore_selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get backupRestore_selectAll;

  /// No description provided for @backupRestore_channels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get backupRestore_channels;

  /// No description provided for @backupRestore_backup.
  ///
  /// In en, this message translates to:
  /// **'Create Backup'**
  String get backupRestore_backup;

  /// No description provided for @backupRestore_restore.
  ///
  /// In en, this message translates to:
  /// **'Restore Selected'**
  String get backupRestore_restore;

  /// No description provided for @backupRestore_backupComplete.
  ///
  /// In en, this message translates to:
  /// **'Backup file created.'**
  String get backupRestore_backupComplete;

  /// No description provided for @backupRestore_restoreComplete.
  ///
  /// In en, this message translates to:
  /// **'Restore complete. Reconnect if you restored the radio identity.'**
  String get backupRestore_restoreComplete;

  /// No description provided for @backupRestore_missingModelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Models Not Downloaded'**
  String get backupRestore_missingModelsTitle;

  /// No description provided for @backupRestore_missingModelsMessage.
  ///
  /// In en, this message translates to:
  /// **'The restored settings select models that are not on this device. Download them now?'**
  String get backupRestore_missingModelsMessage;

  /// No description provided for @backupRestore_downloadModels.
  ///
  /// In en, this message translates to:
  /// **'Download Models'**
  String get backupRestore_downloadModels;

  /// No description provided for @backupRestore_downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get backupRestore_downloading;

  /// No description provided for @backupRestore_cancelDownload.
  ///
  /// In en, this message translates to:
  /// **'Cancel Download'**
  String get backupRestore_cancelDownload;

  /// No description provided for @backupRestore_failed.
  ///
  /// In en, this message translates to:
  /// **'Backup operation failed: {error}'**
  String backupRestore_failed(String error);

  /// No description provided for @backupRestore_fileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Backup file is larger than the 100 MB limit.'**
  String get backupRestore_fileTooLarge;

  /// No description provided for @backupRestore_replaceIdentityTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace radio identity?'**
  String get backupRestore_replaceIdentityTitle;

  /// No description provided for @backupRestore_replaceIdentityMessage.
  ///
  /// In en, this message translates to:
  /// **'This replaces the connected radio\'s private key and changes its identity. Continue only if this is intended.'**
  String get backupRestore_replaceIdentityMessage;

  /// No description provided for @backupRestore_confirmRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore selected items?'**
  String get backupRestore_confirmRestoreTitle;

  /// No description provided for @backupRestore_confirmRestoreMessage.
  ///
  /// In en, this message translates to:
  /// **'The selected items replace the current ones in the app and on your radio. This can\'t be undone.'**
  String get backupRestore_confirmRestoreMessage;

  /// No description provided for @settings_nodeSettings.
  ///
  /// In en, this message translates to:
  /// **'Node Settings'**
  String get settings_nodeSettings;

  /// No description provided for @settings_nodeName.
  ///
  /// In en, this message translates to:
  /// **'Node Name'**
  String get settings_nodeName;

  /// No description provided for @settings_nodeNameNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get settings_nodeNameNotSet;

  /// No description provided for @settings_nodeNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter node name'**
  String get settings_nodeNameHint;

  /// No description provided for @nodeName_info.
  ///
  /// In en, this message translates to:
  /// **'Every byte used by your name is one byte less that can be used for channel messages. Special characters and emojis can use more than one byte.'**
  String get nodeName_info;

  /// No description provided for @nodeName_messageLength.
  ///
  /// In en, this message translates to:
  /// **'Message length'**
  String get nodeName_messageLength;

  /// No description provided for @nodeName_channelMessages.
  ///
  /// In en, this message translates to:
  /// **'Channel messages'**
  String get nodeName_channelMessages;

  /// No description provided for @nodeName_channelMessagesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reduced by your name'**
  String get nodeName_channelMessagesSubtitle;

  /// No description provided for @nodeName_directMessages.
  ///
  /// In en, this message translates to:
  /// **'Direct messages'**
  String get nodeName_directMessages;

  /// No description provided for @nodeName_directMessagesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Not affected by your name'**
  String get nodeName_directMessagesSubtitle;

  /// No description provided for @nodeName_bytesAvailable.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 byte available} other{{count} bytes available}}'**
  String nodeName_bytesAvailable(int count);

  /// No description provided for @nodeName_bytesOver.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 byte over the limit} other{{count} bytes over the limit}}'**
  String nodeName_bytesOver(int count);

  /// No description provided for @settings_nodeNameUpdated.
  ///
  /// In en, this message translates to:
  /// **'Name updated'**
  String get settings_nodeNameUpdated;

  /// No description provided for @settings_radioSettings.
  ///
  /// In en, this message translates to:
  /// **'Radio Settings'**
  String get settings_radioSettings;

  /// No description provided for @settings_radioSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Frequency, power, spreading factor'**
  String get settings_radioSettingsSubtitle;

  /// No description provided for @settings_unsavedChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'Your changes haven\'t been saved to the radio.'**
  String get settings_unsavedChangesMessage;

  /// No description provided for @settings_radioSettingsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Radio settings updated'**
  String get settings_radioSettingsUpdated;

  /// No description provided for @settings_radioSettingsNotApplied.
  ///
  /// In en, this message translates to:
  /// **'The radio did not apply these settings'**
  String get settings_radioSettingsNotApplied;

  /// No description provided for @settings_pathHashModeNotApplied.
  ///
  /// In en, this message translates to:
  /// **'Radio settings were applied, but the radio did not confirm the new path hash size'**
  String get settings_pathHashModeNotApplied;

  /// No description provided for @settings_regionSettings.
  ///
  /// In en, this message translates to:
  /// **'Regions'**
  String get settings_regionSettings;

  /// No description provided for @settings_regionSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Limit channel floods to an area'**
  String get settings_regionSettingsSubtitle;

  /// No description provided for @settings_regionEmptyExplanation.
  ///
  /// In en, this message translates to:
  /// **'Regions limit flood messages to repeaters in an area. Fetch them from nearby repeaters or add one by name.'**
  String get settings_regionEmptyExplanation;

  /// No description provided for @settings_regionFetchFromRepeaters.
  ///
  /// In en, this message translates to:
  /// **'Fetch from repeaters'**
  String get settings_regionFetchFromRepeaters;

  /// No description provided for @settings_regionDefault.
  ///
  /// In en, this message translates to:
  /// **'Default region'**
  String get settings_regionDefault;

  /// No description provided for @settings_regionDefaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used by channels without their own region'**
  String get settings_regionDefaultSubtitle;

  /// No description provided for @settings_regionDefaultNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get settings_regionDefaultNone;

  /// No description provided for @settings_regionUseRadioDefault.
  ///
  /// In en, this message translates to:
  /// **'Radio default ({region})'**
  String settings_regionUseRadioDefault(String region);

  /// No description provided for @settings_regionNoRegion.
  ///
  /// In en, this message translates to:
  /// **'No region (unscoped)'**
  String get settings_regionNoRegion;

  /// No description provided for @settings_regionRadioDefault.
  ///
  /// In en, this message translates to:
  /// **'Radio default region'**
  String get settings_regionRadioDefault;

  /// No description provided for @settings_regionRadioDefaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Saved on the radio. Floods sent without a region use it, from this app and any other app connected to the radio.'**
  String get settings_regionRadioDefaultSubtitle;

  /// No description provided for @settings_regionRadioDefaultUpdated.
  ///
  /// In en, this message translates to:
  /// **'Radio default region updated'**
  String get settings_regionRadioDefaultUpdated;

  /// No description provided for @settings_regionRadioDefaultFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update the radio default region'**
  String get settings_regionRadioDefaultFailed;

  /// No description provided for @settings_regionManagement_screenTitle.
  ///
  /// In en, this message translates to:
  /// **'Region Management'**
  String get settings_regionManagement_screenTitle;

  /// No description provided for @settings_regionNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter region name'**
  String get settings_regionNameHint;

  /// No description provided for @settings_regionAddRegion.
  ///
  /// In en, this message translates to:
  /// **'Add region'**
  String get settings_regionAddRegion;

  /// No description provided for @settings_regionFetchRegions.
  ///
  /// In en, this message translates to:
  /// **'Fetch regions from repeaters'**
  String get settings_regionFetchRegions;

  /// No description provided for @settings_regionFetchRegionsFail.
  ///
  /// In en, this message translates to:
  /// **'No regions were found'**
  String get settings_regionFetchRegionsFail;

  /// No description provided for @settings_regionFetchRegionsAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This region has already been added'**
  String get settings_regionFetchRegionsAlreadyExists;

  /// No description provided for @settings_regionName.
  ///
  /// In en, this message translates to:
  /// **'Region Name'**
  String get settings_regionName;

  /// No description provided for @settings_regionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Region deleted'**
  String get settings_regionDeleted;

  /// No description provided for @settings_deleteRegion.
  ///
  /// In en, this message translates to:
  /// **'Delete Region'**
  String get settings_deleteRegion;

  /// No description provided for @settings_deleteRegionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{region}\" from region list?'**
  String settings_deleteRegionConfirm(String region);

  /// No description provided for @settings_location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get settings_location;

  /// No description provided for @settings_locationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'GPS coordinates'**
  String get settings_locationSubtitle;

  /// No description provided for @location_coordinates.
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get location_coordinates;

  /// No description provided for @location_coordinatesDescription.
  ///
  /// In en, this message translates to:
  /// **'Your node\'s position. It\'s shown on the map, used when you share your location, and sent in adverts when Advert Location is on (Privacy).'**
  String get location_coordinatesDescription;

  /// No description provided for @location_pickOnMap.
  ///
  /// In en, this message translates to:
  /// **'Pick on map'**
  String get location_pickOnMap;

  /// No description provided for @locationPicker_hint.
  ///
  /// In en, this message translates to:
  /// **'Drag the map or tap to place the pin.'**
  String get locationPicker_hint;

  /// No description provided for @locationPicker_useLocation.
  ///
  /// In en, this message translates to:
  /// **'Use this location'**
  String get locationPicker_useLocation;

  /// No description provided for @settings_locationUpdated.
  ///
  /// In en, this message translates to:
  /// **'Location and GPS settings updated'**
  String get settings_locationUpdated;

  /// No description provided for @settings_locationBothRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter both latitude and longitude.'**
  String get settings_locationBothRequired;

  /// No description provided for @settings_locationInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid latitude or longitude.'**
  String get settings_locationInvalid;

  /// No description provided for @settings_locationGPSEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable GPS'**
  String get settings_locationGPSEnable;

  /// No description provided for @settings_locationGPSEnableSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keeps the location updated from the radio\'s GPS.'**
  String get settings_locationGPSEnableSubtitle;

  /// No description provided for @settings_locationIntervalSec.
  ///
  /// In en, this message translates to:
  /// **'Update interval (seconds)'**
  String get settings_locationIntervalSec;

  /// No description provided for @settings_locationIntervalHelper.
  ///
  /// In en, this message translates to:
  /// **'60 to 86399 seconds'**
  String get settings_locationIntervalHelper;

  /// No description provided for @settings_locationIntervalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Interval must be at least 60 seconds, and less than 86400 seconds.'**
  String get settings_locationIntervalInvalid;

  /// No description provided for @settings_latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get settings_latitude;

  /// No description provided for @settings_longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get settings_longitude;

  /// No description provided for @settings_contactSettings.
  ///
  /// In en, this message translates to:
  /// **'Contact Settings'**
  String get settings_contactSettings;

  /// No description provided for @settings_contactSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Settings for how contacts are added'**
  String get settings_contactSettingsSubtitle;

  /// No description provided for @settings_privacyMode.
  ///
  /// In en, this message translates to:
  /// **'Privacy Mode'**
  String get settings_privacyMode;

  /// No description provided for @settings_privacyModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hide name/location in advertisements'**
  String get settings_privacyModeSubtitle;

  /// No description provided for @settings_privacyModeToggle.
  ///
  /// In en, this message translates to:
  /// **'Toggle privacy mode to hide your name and location in advertisements.'**
  String get settings_privacyModeToggle;

  /// No description provided for @settings_privacyModeEnabled.
  ///
  /// In en, this message translates to:
  /// **'Privacy mode enabled'**
  String get settings_privacyModeEnabled;

  /// No description provided for @settings_privacyModeDisabled.
  ///
  /// In en, this message translates to:
  /// **'Privacy mode disabled'**
  String get settings_privacyModeDisabled;

  /// No description provided for @settings_privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Settings'**
  String get settings_privacy;

  /// No description provided for @settings_privacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Control what information is shared'**
  String get settings_privacySubtitle;

  /// No description provided for @settings_privacySettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose what information your device shares with others.'**
  String get settings_privacySettingsDescription;

  /// No description provided for @settings_denyAll.
  ///
  /// In en, this message translates to:
  /// **'Deny all'**
  String get settings_denyAll;

  /// No description provided for @settings_allowByContact.
  ///
  /// In en, this message translates to:
  /// **'Only contacts I allow'**
  String get settings_allowByContact;

  /// No description provided for @settings_allowAll.
  ///
  /// In en, this message translates to:
  /// **'Allow all'**
  String get settings_allowAll;

  /// No description provided for @settings_telemetryBaseMode.
  ///
  /// In en, this message translates to:
  /// **'Who can request battery and status'**
  String get settings_telemetryBaseMode;

  /// No description provided for @settings_telemetryLocationMode.
  ///
  /// In en, this message translates to:
  /// **'Who can request my location'**
  String get settings_telemetryLocationMode;

  /// No description provided for @settings_telemetryEnvironmentMode.
  ///
  /// In en, this message translates to:
  /// **'Who can request sensor data'**
  String get settings_telemetryEnvironmentMode;

  /// No description provided for @settings_telemetryPerContactHint.
  ///
  /// In en, this message translates to:
  /// **'To allow a specific contact, open their chat and choose Contact Settings from the menu.'**
  String get settings_telemetryPerContactHint;

  /// No description provided for @settings_advertLocation.
  ///
  /// In en, this message translates to:
  /// **'Advert Location'**
  String get settings_advertLocation;

  /// No description provided for @settings_advertLocationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Include location in advert.'**
  String get settings_advertLocationSubtitle;

  /// No description provided for @settings_autoZeroHopAdvertOnGpsUpdate.
  ///
  /// In en, this message translates to:
  /// **'Auto Zero-Hop Advert On GPS Update'**
  String get settings_autoZeroHopAdvertOnGpsUpdate;

  /// No description provided for @settings_autoZeroHopAdvertOnGpsUpdateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App setting: when your GPS position changes, automatically advertise your new location to nearby nodes only (requires Advert Location).'**
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle;

  /// No description provided for @settings_multiAck.
  ///
  /// In en, this message translates to:
  /// **'Multi-ACKs'**
  String get settings_multiAck;

  /// No description provided for @settings_multiAckSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send 2 acknowledgments (ACKs) instead of 1 when the ACK goes back over a direct path. More reliable, but uses more airtime.'**
  String get settings_multiAckSubtitle;

  /// No description provided for @settings_telemetryModeUpdated.
  ///
  /// In en, this message translates to:
  /// **'Telemetry mode updated'**
  String get settings_telemetryModeUpdated;

  /// No description provided for @settings_actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get settings_actions;

  /// No description provided for @settings_deleteAllPaths.
  ///
  /// In en, this message translates to:
  /// **'Delete All Paths'**
  String get settings_deleteAllPaths;

  /// No description provided for @settings_deleteAllPathsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clear the app\'s path history for all contacts'**
  String get settings_deleteAllPathsSubtitle;

  /// No description provided for @settings_allPathsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Paths deleted'**
  String get settings_allPathsDeleted;

  /// No description provided for @settings_deleteAllTelemetry.
  ///
  /// In en, this message translates to:
  /// **'Delete All Telemetry History'**
  String get settings_deleteAllTelemetry;

  /// No description provided for @settings_deleteAllTelemetrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the telemetry replies saved for every node'**
  String get settings_deleteAllTelemetrySubtitle;

  /// No description provided for @settings_allTelemetryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Telemetry history deleted'**
  String get settings_allTelemetryDeleted;

  /// No description provided for @settings_deleteAllContacts.
  ///
  /// In en, this message translates to:
  /// **'Delete All Contacts'**
  String get settings_deleteAllContacts;

  /// No description provided for @settings_deleteAllContactsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove every contact stored on the radio'**
  String get settings_deleteAllContactsSubtitle;

  /// No description provided for @settings_deleteAllContactsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Every contact will be removed from the radio, its chat history and telemetry will be deleted, and this can\'t be undone.'**
  String get settings_deleteAllContactsConfirm;

  /// No description provided for @settings_deleteAllContactsProgress.
  ///
  /// In en, this message translates to:
  /// **'Removing {done} of {total}'**
  String settings_deleteAllContactsProgress(int done, int total);

  /// No description provided for @settings_allContactsDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 contact removed} other{{count} contacts removed}}'**
  String settings_allContactsDeleted(int count);

  /// No description provided for @settings_contactsRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Contacts refreshed'**
  String get settings_contactsRefreshed;

  /// No description provided for @settings_rebootSent.
  ///
  /// In en, this message translates to:
  /// **'Reboot sent. The radio will disconnect.'**
  String get settings_rebootSent;

  /// No description provided for @settings_sendAdvertisement.
  ///
  /// In en, this message translates to:
  /// **'Send Advertisement'**
  String get settings_sendAdvertisement;

  /// No description provided for @settings_sendAdvertisementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Broadcast presence now'**
  String get settings_sendAdvertisementSubtitle;

  /// No description provided for @settings_advertisementSent.
  ///
  /// In en, this message translates to:
  /// **'Advertisement sent'**
  String get settings_advertisementSent;

  /// No description provided for @settings_syncTime.
  ///
  /// In en, this message translates to:
  /// **'Sync Time'**
  String get settings_syncTime;

  /// No description provided for @settings_syncTimeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set device clock to phone time'**
  String get settings_syncTimeSubtitle;

  /// No description provided for @settings_timeSent.
  ///
  /// In en, this message translates to:
  /// **'Time sent to the radio'**
  String get settings_timeSent;

  /// No description provided for @settings_radioNoReply.
  ///
  /// In en, this message translates to:
  /// **'No reply from the radio'**
  String get settings_radioNoReply;

  /// No description provided for @settings_refreshContacts.
  ///
  /// In en, this message translates to:
  /// **'Refresh Contacts'**
  String get settings_refreshContacts;

  /// No description provided for @settings_refreshContactsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reload contact list from device'**
  String get settings_refreshContactsSubtitle;

  /// No description provided for @settings_rebootDevice.
  ///
  /// In en, this message translates to:
  /// **'Reboot Device'**
  String get settings_rebootDevice;

  /// No description provided for @settings_rebootDeviceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restart the MeshCore device'**
  String get settings_rebootDeviceSubtitle;

  /// No description provided for @settings_rebootDeviceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reboot the device? You will be disconnected.'**
  String get settings_rebootDeviceConfirm;

  /// No description provided for @settings_debug.
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get settings_debug;

  /// No description provided for @settings_companionDebugLog.
  ///
  /// In en, this message translates to:
  /// **'Companion Debug Log'**
  String get settings_companionDebugLog;

  /// No description provided for @settings_companionDebugLogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'BLE/TCP/USB commands, responses, and raw data'**
  String get settings_companionDebugLogSubtitle;

  /// No description provided for @settings_appDebugLog.
  ///
  /// In en, this message translates to:
  /// **'App Debug Log'**
  String get settings_appDebugLog;

  /// No description provided for @settings_appDebugLogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Application debug messages'**
  String get settings_appDebugLogSubtitle;

  /// No description provided for @settings_about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settings_about;

  /// No description provided for @settings_aboutTheApp.
  ///
  /// In en, this message translates to:
  /// **'About the App'**
  String get settings_aboutTheApp;

  /// No description provided for @settings_aboutLegalese.
  ///
  /// In en, this message translates to:
  /// **'{year} MeshCore Open Source Project'**
  String settings_aboutLegalese(String year);

  /// No description provided for @settings_aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'An open-source Flutter client for MeshCore LoRa mesh networking devices.'**
  String get settings_aboutDescription;

  /// No description provided for @settings_aboutOpenMeteoAttribution.
  ///
  /// In en, this message translates to:
  /// **'LOS elevation data: Open-Meteo (CC BY 4.0)'**
  String get settings_aboutOpenMeteoAttribution;

  /// No description provided for @about_project.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get about_project;

  /// No description provided for @about_sourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get about_sourceCode;

  /// No description provided for @about_license.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get about_license;

  /// No description provided for @about_openSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses'**
  String get about_openSourceLicenses;

  /// No description provided for @about_credits.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get about_credits;

  /// No description provided for @about_contributors.
  ///
  /// In en, this message translates to:
  /// **'Contributors'**
  String get about_contributors;

  /// No description provided for @settings_infoName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get settings_infoName;

  /// No description provided for @settings_infoStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get settings_infoStatus;

  /// No description provided for @settings_infoBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get settings_infoBattery;

  /// No description provided for @settings_infoPublicKey.
  ///
  /// In en, this message translates to:
  /// **'Public Key'**
  String get settings_infoPublicKey;

  /// No description provided for @settings_publicKeyCopied.
  ///
  /// In en, this message translates to:
  /// **'Public key copied'**
  String get settings_publicKeyCopied;

  /// No description provided for @settings_infoFirmware.
  ///
  /// In en, this message translates to:
  /// **'Firmware'**
  String get settings_infoFirmware;

  /// No description provided for @settings_presets.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get settings_presets;

  /// No description provided for @settings_radioParameters.
  ///
  /// In en, this message translates to:
  /// **'Parameters'**
  String get settings_radioParameters;

  /// No description provided for @settings_presetCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get settings_presetCustom;

  /// No description provided for @settings_frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency (MHz)'**
  String get settings_frequency;

  /// No description provided for @settings_frequencyHelper.
  ///
  /// In en, this message translates to:
  /// **'150.0 - 2500.0 MHz'**
  String get settings_frequencyHelper;

  /// No description provided for @settings_frequencyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid frequency (150-2500 MHz)'**
  String get settings_frequencyInvalid;

  /// No description provided for @settings_bandwidth.
  ///
  /// In en, this message translates to:
  /// **'Bandwidth'**
  String get settings_bandwidth;

  /// No description provided for @settings_spreadingFactor.
  ///
  /// In en, this message translates to:
  /// **'Spreading Factor'**
  String get settings_spreadingFactor;

  /// No description provided for @settings_codingRate.
  ///
  /// In en, this message translates to:
  /// **'Coding Rate'**
  String get settings_codingRate;

  /// No description provided for @settings_txPower.
  ///
  /// In en, this message translates to:
  /// **'TX Power (dBm)'**
  String get settings_txPower;

  /// No description provided for @settings_txPowerRangeHelper.
  ///
  /// In en, this message translates to:
  /// **'{min} to {max} dBm'**
  String settings_txPowerRangeHelper(int min, int max);

  /// No description provided for @settings_txPowerInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid TX power'**
  String get settings_txPowerInvalid;

  /// No description provided for @settings_clientRepeat.
  ///
  /// In en, this message translates to:
  /// **'Off-Grid Repeat Mode'**
  String get settings_clientRepeat;

  /// No description provided for @settings_clientRepeatDescription.
  ///
  /// In en, this message translates to:
  /// **'Allows this device to repeat packets. Meant to be used where repeater coverage doesn\'t exist.\n\nThis mode uses a restricted set of frequencies. Switching it ON likely disconnects you from the wider mesh. All nodes you talk to must use the same frequency, bandwidth, and spreading factor (SF). Only the coding rate (CR) can differ.'**
  String get settings_clientRepeatDescription;

  /// No description provided for @settings_clientRepeatSwitch.
  ///
  /// In en, this message translates to:
  /// **'Repeat Mode'**
  String get settings_clientRepeatSwitch;

  /// No description provided for @settings_clientRepeatNote.
  ///
  /// In en, this message translates to:
  /// **'Note: Turning it OFF reverts to the previous frequency. Check your preset/parameters if you can\'t connect to the mesh afterwards.'**
  String get settings_clientRepeatNote;

  /// No description provided for @settings_clientRepeatFrequencyNote.
  ///
  /// In en, this message translates to:
  /// **'Frequency set to {freq} MHz for off-grid repeat'**
  String settings_clientRepeatFrequencyNote(String freq);

  /// No description provided for @settings_clientRepeatFreqWarning.
  ///
  /// In en, this message translates to:
  /// **'Off-grid repeat requires 433, 869.495, or 918 MHz frequency'**
  String get settings_clientRepeatFreqWarning;

  /// No description provided for @settings_error.
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String settings_error(String message);

  /// No description provided for @appSettings_title.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get appSettings_title;

  /// No description provided for @appSettings_appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appSettings_appearance;

  /// No description provided for @appSettings_theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get appSettings_theme;

  /// No description provided for @appSettings_themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get appSettings_themeSystem;

  /// No description provided for @appSettings_themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appSettings_themeLight;

  /// No description provided for @appSettings_themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appSettings_themeDark;

  /// No description provided for @appSettings_colorTheme.
  ///
  /// In en, this message translates to:
  /// **'Color theme'**
  String get appSettings_colorTheme;

  /// No description provided for @appSettings_holidayAnimations.
  ///
  /// In en, this message translates to:
  /// **'Holiday message animations'**
  String get appSettings_holidayAnimations;

  /// No description provided for @appSettings_holidayAnimationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bats, a turkey, Santa or fireworks when someone sends a holiday greeting'**
  String get appSettings_holidayAnimationsSubtitle;

  /// No description provided for @themes_title.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get themes_title;

  /// No description provided for @themes_default.
  ///
  /// In en, this message translates to:
  /// **'MeshCore'**
  String get themes_default;

  /// No description provided for @themes_defaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Standard colors, follows the Light / Dark setting'**
  String get themes_defaultSubtitle;

  /// No description provided for @themes_builtIn.
  ///
  /// In en, this message translates to:
  /// **'Built-in'**
  String get themes_builtIn;

  /// No description provided for @themes_holidays.
  ///
  /// In en, this message translates to:
  /// **'Holidays'**
  String get themes_holidays;

  /// No description provided for @themes_holidayAutoSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch automatically'**
  String get themes_holidayAutoSwitch;

  /// No description provided for @themes_holidayAutoSwitchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Uses each holiday\'s theme from 17 days before until the day itself'**
  String get themes_holidayAutoSwitchSubtitle;

  /// No description provided for @themes_holidayAutoApplied.
  ///
  /// In en, this message translates to:
  /// **'{holiday} theme is on automatically. Your own theme comes back after the holiday.'**
  String themes_holidayAutoApplied(String holiday);

  /// No description provided for @themes_holidayAutoAppliedTag.
  ///
  /// In en, this message translates to:
  /// **'On automatically'**
  String get themes_holidayAutoAppliedTag;

  /// No description provided for @themes_myThemes.
  ///
  /// In en, this message translates to:
  /// **'My themes'**
  String get themes_myThemes;

  /// No description provided for @themes_myThemesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Make your own theme by picking a background and an accent color.'**
  String get themes_myThemesEmpty;

  /// No description provided for @themes_create.
  ///
  /// In en, this message translates to:
  /// **'Create theme'**
  String get themes_create;

  /// No description provided for @themes_import.
  ///
  /// In en, this message translates to:
  /// **'Import theme'**
  String get themes_import;

  /// No description provided for @themes_importHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a theme code'**
  String get themes_importHint;

  /// No description provided for @themes_importInvalid.
  ///
  /// In en, this message translates to:
  /// **'That is not a valid theme code'**
  String get themes_importInvalid;

  /// No description provided for @themes_imported.
  ///
  /// In en, this message translates to:
  /// **'Added theme \"{name}\"'**
  String themes_imported(String name);

  /// No description provided for @themes_customize.
  ///
  /// In en, this message translates to:
  /// **'Customize a copy'**
  String get themes_customize;

  /// No description provided for @themes_copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy theme code'**
  String get themes_copyCode;

  /// No description provided for @themes_codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Theme code copied'**
  String get themes_codeCopied;

  /// No description provided for @themes_deleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete theme \"{name}\"?'**
  String themes_deleteConfirm(String name);

  /// No description provided for @themes_copyName.
  ///
  /// In en, this message translates to:
  /// **'{name} copy'**
  String themes_copyName(String name);

  /// No description provided for @themes_newTitle.
  ///
  /// In en, this message translates to:
  /// **'New theme'**
  String get themes_newTitle;

  /// No description provided for @themes_editTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit theme'**
  String get themes_editTitle;

  /// No description provided for @themes_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get themes_name;

  /// No description provided for @themes_nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Give your theme a name'**
  String get themes_nameRequired;

  /// No description provided for @themes_background.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get themes_background;

  /// No description provided for @themes_backgroundHelp.
  ///
  /// In en, this message translates to:
  /// **'A dark background makes a dark theme'**
  String get themes_backgroundHelp;

  /// No description provided for @themes_accent.
  ///
  /// In en, this message translates to:
  /// **'Accent'**
  String get themes_accent;

  /// No description provided for @themes_accentHelp.
  ///
  /// In en, this message translates to:
  /// **'Buttons, highlights and your chat bubbles'**
  String get themes_accentHelp;

  /// No description provided for @themes_hexColor.
  ///
  /// In en, this message translates to:
  /// **'Hex color'**
  String get themes_hexColor;

  /// No description provided for @themes_preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get themes_preview;

  /// No description provided for @themes_previewIncoming.
  ///
  /// In en, this message translates to:
  /// **'Anyone on the mesh tonight?'**
  String get themes_previewIncoming;

  /// No description provided for @themes_previewOutgoing.
  ///
  /// In en, this message translates to:
  /// **'Loud and clear!'**
  String get themes_previewOutgoing;

  /// No description provided for @themes_previewSwitch.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get themes_previewSwitch;

  /// No description provided for @themes_lowContrast.
  ///
  /// In en, this message translates to:
  /// **'The accent is hard to see on this background'**
  String get themes_lowContrast;

  /// No description provided for @themes_saveAndUse.
  ///
  /// In en, this message translates to:
  /// **'Save and use'**
  String get themes_saveAndUse;

  /// No description provided for @themes_icons.
  ///
  /// In en, this message translates to:
  /// **'Icons'**
  String get themes_icons;

  /// No description provided for @themes_iconsHelp.
  ///
  /// In en, this message translates to:
  /// **'Tap an icon to swap it for another icon or your own picture'**
  String get themes_iconsHelp;

  /// No description provided for @themes_iconChanged.
  ///
  /// In en, this message translates to:
  /// **'Changed'**
  String get themes_iconChanged;

  /// No description provided for @themes_iconSend.
  ///
  /// In en, this message translates to:
  /// **'Send button'**
  String get themes_iconSend;

  /// No description provided for @themes_iconRepeater.
  ///
  /// In en, this message translates to:
  /// **'Repeaters'**
  String get themes_iconRepeater;

  /// No description provided for @themes_iconRoom.
  ///
  /// In en, this message translates to:
  /// **'Rooms'**
  String get themes_iconRoom;

  /// No description provided for @themes_iconSensor.
  ///
  /// In en, this message translates to:
  /// **'Sensors'**
  String get themes_iconSensor;

  /// No description provided for @themes_mapMarkers.
  ///
  /// In en, this message translates to:
  /// **'Map markers'**
  String get themes_mapMarkers;

  /// No description provided for @themes_mapMarkersHelp.
  ///
  /// In en, this message translates to:
  /// **'Swap the markers for nodes and for you on the map'**
  String get themes_mapMarkersHelp;

  /// No description provided for @themes_iconUsePicture.
  ///
  /// In en, this message translates to:
  /// **'Use a picture'**
  String get themes_iconUsePicture;

  /// No description provided for @themes_iconReset.
  ///
  /// In en, this message translates to:
  /// **'Use the default icon'**
  String get themes_iconReset;

  /// No description provided for @themes_iconPictureFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not use that picture'**
  String get themes_iconPictureFailed;

  /// No description provided for @themes_exportFile.
  ///
  /// In en, this message translates to:
  /// **'Export to file'**
  String get themes_exportFile;

  /// No description provided for @themes_exportAll.
  ///
  /// In en, this message translates to:
  /// **'Export my themes'**
  String get themes_exportAll;

  /// No description provided for @themes_importFile.
  ///
  /// In en, this message translates to:
  /// **'Import from file'**
  String get themes_importFile;

  /// No description provided for @themes_pasteCode.
  ///
  /// In en, this message translates to:
  /// **'Paste theme code'**
  String get themes_pasteCode;

  /// No description provided for @themes_exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not export themes'**
  String get themes_exportFailed;

  /// No description provided for @themes_importFileResult.
  ///
  /// In en, this message translates to:
  /// **'Imported {count} themes'**
  String themes_importFileResult(int count);

  /// No description provided for @themes_importFileNone.
  ///
  /// In en, this message translates to:
  /// **'No themes found in that file'**
  String get themes_importFileNone;

  /// No description provided for @chatBackground_title.
  ///
  /// In en, this message translates to:
  /// **'Chat background'**
  String get chatBackground_title;

  /// No description provided for @chatBackground_thisChatOnly.
  ///
  /// In en, this message translates to:
  /// **'Only for this chat'**
  String get chatBackground_thisChatOnly;

  /// No description provided for @chatBackground_themeOverrides.
  ///
  /// In en, this message translates to:
  /// **'Your theme \"{name}\" sets the background in every chat. Turn that off in the theme to use this one.'**
  String chatBackground_themeOverrides(String name);

  /// No description provided for @chatBackground_none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get chatBackground_none;

  /// No description provided for @chatBackground_picture.
  ///
  /// In en, this message translates to:
  /// **'Picture'**
  String get chatBackground_picture;

  /// No description provided for @chatBackground_choosePicture.
  ///
  /// In en, this message translates to:
  /// **'Choose a picture'**
  String get chatBackground_choosePicture;

  /// No description provided for @chatBackground_pictureFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not use that picture'**
  String get chatBackground_pictureFailed;

  /// No description provided for @chatBackground_fade.
  ///
  /// In en, this message translates to:
  /// **'Fade'**
  String get chatBackground_fade;

  /// No description provided for @themes_chatBackground.
  ///
  /// In en, this message translates to:
  /// **'Chat background'**
  String get themes_chatBackground;

  /// No description provided for @themes_chatBackgroundHelp.
  ///
  /// In en, this message translates to:
  /// **'Shown in chats that do not have their own background'**
  String get themes_chatBackgroundHelp;

  /// No description provided for @themes_chatBackgroundEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Use in every chat'**
  String get themes_chatBackgroundEverywhere;

  /// No description provided for @themes_chatBackgroundEverywhereHelp.
  ///
  /// In en, this message translates to:
  /// **'Also replaces backgrounds set on individual chats'**
  String get themes_chatBackgroundEverywhereHelp;

  /// No description provided for @appSettings_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get appSettings_language;

  /// No description provided for @appSettings_languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get appSettings_languageSystem;

  /// No description provided for @appSettings_languageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get appSettings_languageEn;

  /// No description provided for @appSettings_languageFr.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get appSettings_languageFr;

  /// No description provided for @appSettings_languageEs.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get appSettings_languageEs;

  /// No description provided for @appSettings_languageDe.
  ///
  /// In en, this message translates to:
  /// **'Deutsch'**
  String get appSettings_languageDe;

  /// No description provided for @appSettings_languagePl.
  ///
  /// In en, this message translates to:
  /// **'Polski'**
  String get appSettings_languagePl;

  /// No description provided for @appSettings_languageSl.
  ///
  /// In en, this message translates to:
  /// **'Slovenščina'**
  String get appSettings_languageSl;

  /// No description provided for @appSettings_languagePt.
  ///
  /// In en, this message translates to:
  /// **'Português (Brasil)'**
  String get appSettings_languagePt;

  /// No description provided for @appSettings_languagePtPt.
  ///
  /// In en, this message translates to:
  /// **'Português (Portugal)'**
  String get appSettings_languagePtPt;

  /// No description provided for @appSettings_languageIt.
  ///
  /// In en, this message translates to:
  /// **'Italiano'**
  String get appSettings_languageIt;

  /// No description provided for @appSettings_languageZh.
  ///
  /// In en, this message translates to:
  /// **'中文'**
  String get appSettings_languageZh;

  /// No description provided for @appSettings_languageSv.
  ///
  /// In en, this message translates to:
  /// **'Svenska'**
  String get appSettings_languageSv;

  /// No description provided for @appSettings_languageNl.
  ///
  /// In en, this message translates to:
  /// **'Nederlands'**
  String get appSettings_languageNl;

  /// No description provided for @appSettings_languageSk.
  ///
  /// In en, this message translates to:
  /// **'Slovenčina'**
  String get appSettings_languageSk;

  /// No description provided for @appSettings_languageBg.
  ///
  /// In en, this message translates to:
  /// **'Български'**
  String get appSettings_languageBg;

  /// No description provided for @appSettings_languageRu.
  ///
  /// In en, this message translates to:
  /// **'Русский'**
  String get appSettings_languageRu;

  /// No description provided for @appSettings_languageUk.
  ///
  /// In en, this message translates to:
  /// **'Українська'**
  String get appSettings_languageUk;

  /// No description provided for @appSettings_languageCs.
  ///
  /// In en, this message translates to:
  /// **'Čeština'**
  String get appSettings_languageCs;

  /// No description provided for @repeater_pathHashModeOption0.
  ///
  /// In en, this message translates to:
  /// **'1 byte'**
  String get repeater_pathHashModeOption0;

  /// No description provided for @repeater_pathHashModeOption1.
  ///
  /// In en, this message translates to:
  /// **'2 bytes'**
  String get repeater_pathHashModeOption1;

  /// No description provided for @repeater_pathHashModeOption2.
  ///
  /// In en, this message translates to:
  /// **'3 bytes'**
  String get repeater_pathHashModeOption2;

  /// No description provided for @repeater_pathHashModeOption3.
  ///
  /// In en, this message translates to:
  /// **'4 bytes'**
  String get repeater_pathHashModeOption3;

  /// No description provided for @settings_pathHashModeHelper.
  ///
  /// In en, this message translates to:
  /// **'Size of each node\'s ID recorded in the path of flood packets sent by this radio:\n\n- 1 byte: 256 unique IDs, up to 64 hops. \"ab\".\n- 2 bytes: 65K unique IDs, up to 32 hops. \"ab12\".\n- 3 bytes: 16M unique IDs, up to 21 hops. \"ab12cd\".\n\nLarger IDs reduce collisions, but repeaters running firmware older than v1.14 drop packets using 2 and 3-byte IDs.'**
  String get settings_pathHashModeHelper;

  /// No description provided for @settings_requiresFirmware.
  ///
  /// In en, this message translates to:
  /// **'Requires firmware {version} or newer'**
  String settings_requiresFirmware(String version);

  /// No description provided for @appSettings_channelMinHops.
  ///
  /// In en, this message translates to:
  /// **'Resend channel messages until they travel far enough'**
  String get appSettings_channelMinHops;

  /// No description provided for @appSettings_channelMinHopsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'If your message isn\'t heard coming back through enough repeaters, send it again. Uses more airtime.'**
  String get appSettings_channelMinHopsSubtitle;

  /// No description provided for @appSettings_channelMinHopsCount.
  ///
  /// In en, this message translates to:
  /// **'Required hops: {count}'**
  String appSettings_channelMinHopsCount(int count);

  /// No description provided for @appSettings_channelMinHopsRetries.
  ///
  /// In en, this message translates to:
  /// **'Resend up to {count, plural, =1{1 time} other{{count} times}}'**
  String appSettings_channelMinHopsRetries(int count);

  /// No description provided for @appSettings_channelMinHopsCountRepeaters.
  ///
  /// In en, this message translates to:
  /// **'Also count different nearby repeaters'**
  String get appSettings_channelMinHopsCountRepeaters;

  /// No description provided for @appSettings_channelMinHopsCountRepeatersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Treat the message as sent when {count, plural, =1{1 nearby repeater} other{{count} different nearby repeaters}} repeat it, even if you can\'t hear it travel further.'**
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count);

  /// No description provided for @appSettings_enableMessageTracing.
  ///
  /// In en, this message translates to:
  /// **'Show full repeater path in messages'**
  String get appSettings_enableMessageTracing;

  /// No description provided for @appSettings_enableMessageTracingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Also show repeat counts and trip times. Long-press a message and choose Path for full details.'**
  String get appSettings_enableMessageTracingSubtitle;

  /// No description provided for @appSettings_regionOnHopsLine.
  ///
  /// In en, this message translates to:
  /// **'Region next to hop count'**
  String get appSettings_regionOnHopsLine;

  /// No description provided for @appSettings_regionOnHopsLineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show a channel message\'s region on the same line as its hop count instead of below it.'**
  String get appSettings_regionOnHopsLineSubtitle;

  /// No description provided for @appSettings_showCompressionIndicator.
  ///
  /// In en, this message translates to:
  /// **'Compression indicator'**
  String get appSettings_showCompressionIndicator;

  /// No description provided for @appSettings_showCompressionIndicatorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show an icon on messages compressed with SMAZ.'**
  String get appSettings_showCompressionIndicatorSubtitle;

  /// No description provided for @appSettings_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get appSettings_notifications;

  /// No description provided for @appSettings_enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get appSettings_enableNotifications;

  /// No description provided for @appSettings_enableNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Receive notifications for messages and adverts'**
  String get appSettings_enableNotificationsSubtitle;

  /// No description provided for @appSettings_notificationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notification permission denied'**
  String get appSettings_notificationPermissionDenied;

  /// Web only. Subtitle of Enable Notifications when the browser has blocked notifications for this site, and the message shown when it is tapped. The browser cannot ask again, so the user must allow it in the browser settings. No trailing full stop.
  ///
  /// In en, this message translates to:
  /// **'Blocked in this browser. Allow notifications for this site in the browser settings'**
  String get appSettings_notificationsBlockedBrowser;

  /// Web only. Title of a one-time card on the Contacts and Channels lists offering to turn on browser notifications.
  ///
  /// In en, this message translates to:
  /// **'Get notified of new messages'**
  String get notificationHint_title;

  /// Web only. Line on the notification card: tapping Turn on makes the browser show its permission prompt.
  ///
  /// In en, this message translates to:
  /// **'Your browser will ask you to allow notifications'**
  String get notificationHint_body;

  /// Web only. Button on the notification card that asks the browser for notification permission.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get notificationHint_turnOn;

  /// No description provided for @appSettings_notificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Notifications enabled'**
  String get appSettings_notificationsEnabled;

  /// No description provided for @appSettings_notificationsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Notifications disabled'**
  String get appSettings_notificationsDisabled;

  /// No description provided for @appSettings_messageNotifications.
  ///
  /// In en, this message translates to:
  /// **'Message Notifications'**
  String get appSettings_messageNotifications;

  /// No description provided for @appSettings_messageNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show notification when receiving new messages'**
  String get appSettings_messageNotificationsSubtitle;

  /// No description provided for @appSettings_batteryOptimization.
  ///
  /// In en, this message translates to:
  /// **'Background Activity'**
  String get appSettings_batteryOptimization;

  /// No description provided for @appSettings_batteryOptimizationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set MeshCore Open to \"Don\'t optimize\" in battery settings so messages keep arriving in the background'**
  String get appSettings_batteryOptimizationSubtitle;

  /// No description provided for @appSettings_channelMessageNotifications.
  ///
  /// In en, this message translates to:
  /// **'Channel Message Notifications'**
  String get appSettings_channelMessageNotifications;

  /// No description provided for @appSettings_channelMessageNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show notification when receiving channel messages'**
  String get appSettings_channelMessageNotificationsSubtitle;

  /// No description provided for @appSettings_advertisementNotifications.
  ///
  /// In en, this message translates to:
  /// **'Advertisement Notifications'**
  String get appSettings_advertisementNotifications;

  /// No description provided for @appSettings_advertisementNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show notification when new nodes are discovered'**
  String get appSettings_advertisementNotificationsSubtitle;

  /// No description provided for @appLock_title.
  ///
  /// In en, this message translates to:
  /// **'App Lock'**
  String get appLock_title;

  /// No description provided for @appLock_enable.
  ///
  /// In en, this message translates to:
  /// **'Lock MeshCore Open'**
  String get appLock_enable;

  /// No description provided for @appLock_enableSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for fingerprint, face or device code when you open the app'**
  String get appLock_enableSubtitle;

  /// No description provided for @appLock_delay.
  ///
  /// In en, this message translates to:
  /// **'Lock After'**
  String get appLock_delay;

  /// No description provided for @appLock_immediately.
  ///
  /// In en, this message translates to:
  /// **'Immediately'**
  String get appLock_immediately;

  /// No description provided for @appLock_afterMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} minute} other{{count} minutes}}'**
  String appLock_afterMinutes(int count);

  /// No description provided for @appLock_afterHours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} hour} other{{count} hours}}'**
  String appLock_afterHours(int count);

  /// No description provided for @appLock_unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get appLock_unlock;

  /// No description provided for @appLock_reason.
  ///
  /// In en, this message translates to:
  /// **'Unlock MeshCore Open'**
  String get appLock_reason;

  /// No description provided for @appLock_tooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again later.'**
  String get appLock_tooManyAttempts;

  /// No description provided for @appLock_noScreenLock.
  ///
  /// In en, this message translates to:
  /// **'Set up a screen lock on this device first.'**
  String get appLock_noScreenLock;

  /// No description provided for @appLock_systemAndroid.
  ///
  /// In en, this message translates to:
  /// **'Your device can lock apps itself. Open its app lock settings'**
  String get appLock_systemAndroid;

  /// No description provided for @appLock_systemIos.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold the app icon on the Home Screen, then choose to require Face ID, Touch ID or your passcode. This also hides notification previews.'**
  String get appLock_systemIos;

  /// No description provided for @appSettings_messaging.
  ///
  /// In en, this message translates to:
  /// **'Messaging'**
  String get appSettings_messaging;

  /// No description provided for @appSettings_clearPathOnMaxRetry.
  ///
  /// In en, this message translates to:
  /// **'Clear Path on Max Retry'**
  String get appSettings_clearPathOnMaxRetry;

  /// No description provided for @appSettings_clearPathOnMaxRetrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reset the contact\'s saved path after every send attempt fails'**
  String get appSettings_clearPathOnMaxRetrySubtitle;

  /// No description provided for @appSettings_pathsWillBeCleared.
  ///
  /// In en, this message translates to:
  /// **'Paths will be cleared after all send attempts fail'**
  String get appSettings_pathsWillBeCleared;

  /// No description provided for @appSettings_pathsWillNotBeCleared.
  ///
  /// In en, this message translates to:
  /// **'Paths will not be auto-cleared'**
  String get appSettings_pathsWillNotBeCleared;

  /// No description provided for @appSettings_autoRouteRotation.
  ///
  /// In en, this message translates to:
  /// **'Auto Route Rotation'**
  String get appSettings_autoRouteRotation;

  /// No description provided for @appSettings_autoRouteRotationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On each direct attempt, try a different known route. Later attempts flood. Off keeps the contact\'s current path.'**
  String get appSettings_autoRouteRotationSubtitle;

  /// No description provided for @appSettings_autoRouteRotationEnabled.
  ///
  /// In en, this message translates to:
  /// **'Auto route rotation enabled'**
  String get appSettings_autoRouteRotationEnabled;

  /// No description provided for @appSettings_autoRouteRotationDisabled.
  ///
  /// In en, this message translates to:
  /// **'Auto route rotation disabled'**
  String get appSettings_autoRouteRotationDisabled;

  /// No description provided for @appSettings_maxMessageRetries.
  ///
  /// In en, this message translates to:
  /// **'Max Message Retries'**
  String get appSettings_maxMessageRetries;

  /// No description provided for @appSettings_maxMessageRetriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Number of retry attempts before marking a message as failed'**
  String get appSettings_maxMessageRetriesSubtitle;

  /// No description provided for @appSettings_directRetries.
  ///
  /// In en, this message translates to:
  /// **'Direct attempts: {count}'**
  String appSettings_directRetries(int count);

  /// No description provided for @appSettings_directRetriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How many times to try a known route. This stays available when auto route rotation is off.'**
  String get appSettings_directRetriesSubtitle;

  /// No description provided for @appSettings_floodRetries.
  ///
  /// In en, this message translates to:
  /// **'Flood attempts: {count}'**
  String appSettings_floodRetries(int count);

  /// No description provided for @appSettings_floodRetriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How many times to flood. Floods use more airtime. With rotation on, these follow the direct attempts.'**
  String get appSettings_floodRetriesSubtitle;

  /// No description provided for @appSettings_loginAttempts.
  ///
  /// In en, this message translates to:
  /// **'Login attempts: {count}'**
  String appSettings_loginAttempts(int count);

  /// No description provided for @appSettings_loginAttemptsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How many times to try logging in to a repeater or room server before giving up.'**
  String get appSettings_loginAttemptsSubtitle;

  /// No description provided for @appSettings_repeatersAndRooms.
  ///
  /// In en, this message translates to:
  /// **'Repeaters and Rooms'**
  String get appSettings_repeatersAndRooms;

  /// No description provided for @appSettings_clockSyncAfterLogin.
  ///
  /// In en, this message translates to:
  /// **'Sync repeater clock on login'**
  String get appSettings_clockSyncAfterLogin;

  /// No description provided for @appSettings_clockSyncAfterLoginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'After a successful repeater login, send clock sync. Each repeater can still choose Default, On, or Off.'**
  String get appSettings_clockSyncAfterLoginSubtitle;

  /// No description provided for @appSettings_loginPasswordAutofocus.
  ///
  /// In en, this message translates to:
  /// **'Focus the password field'**
  String get appSettings_loginPasswordAutofocus;

  /// No description provided for @appSettings_loginPasswordAutofocusSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When opening a repeater or room login, put the cursor in the password field if it is empty. Off leaves the dialog visible until you tap the field.'**
  String get appSettings_loginPasswordAutofocusSubtitle;

  /// No description provided for @appSettings_resetRepeaterRoomSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset repeater and room settings to defaults'**
  String get appSettings_resetRepeaterRoomSettings;

  /// No description provided for @appSettings_resetRepeaterRoomSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore the settings in this section to their defaults. Choices saved on individual repeaters stay as they are.'**
  String get appSettings_resetRepeaterRoomSettingsSubtitle;

  /// No description provided for @appSettings_repeaterRoomSettingsReset.
  ///
  /// In en, this message translates to:
  /// **'Repeater and room settings reset to defaults'**
  String get appSettings_repeaterRoomSettingsReset;

  /// No description provided for @appSettings_ipfsImageLinks.
  ///
  /// In en, this message translates to:
  /// **'IPFS provider configuration'**
  String get appSettings_ipfsImageLinks;

  /// No description provided for @appSettings_ipfsImageLinksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Upload for url Images (or Files) via IPFS provider and default gateway to receive'**
  String get appSettings_ipfsImageLinksSubtitle;

  /// No description provided for @appSettings_loadLinkImages.
  ///
  /// In en, this message translates to:
  /// **'Load images from links'**
  String get appSettings_loadLinkImages;

  /// No description provided for @appSettings_loadLinkImagesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show pictures from links in messages. Loading an image shares your IP address with the site that hosts it.'**
  String get appSettings_loadLinkImagesSubtitle;

  /// No description provided for @appSettings_showLinkImagesByDefault.
  ///
  /// In en, this message translates to:
  /// **'Show link images in all chats by default'**
  String get appSettings_showLinkImagesByDefault;

  /// No description provided for @appSettings_showLinkImagesByDefaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Load link images in every chat unless you turned them off there. This shares your IP address with image hosts in every chat.'**
  String get appSettings_showLinkImagesByDefaultSubtitle;

  /// No description provided for @appSettings_publicIpfsGateway.
  ///
  /// In en, this message translates to:
  /// **'Public gateway'**
  String get appSettings_publicIpfsGateway;

  /// No description provided for @appSettings_ipfsGatewayDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Deactivated'**
  String get appSettings_ipfsGatewayDeactivated;

  /// No description provided for @appSettings_ipfsGatewayCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom (Kubo)'**
  String get appSettings_ipfsGatewayCustom;

  /// No description provided for @appSettings_uploadIpfsProvider.
  ///
  /// In en, this message translates to:
  /// **'Upload provider'**
  String get appSettings_uploadIpfsProvider;

  /// No description provided for @appSettings_uploadIpfsGateway.
  ///
  /// In en, this message translates to:
  /// **'Upload gateway'**
  String get appSettings_uploadIpfsGateway;

  /// No description provided for @appSettings_uploadIpfsGatewaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gateway to share Image or File as url-link. Leave empty to use ipfs: format, which may not be opened by other clients.'**
  String get appSettings_uploadIpfsGatewaySubtitle;

  /// No description provided for @appSettings_uploadIpfsEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Upload endpoint'**
  String get appSettings_uploadIpfsEndpoint;

  /// No description provided for @appSettings_uploadIpfsEndpointSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The API endpoint used to upload files'**
  String get appSettings_uploadIpfsEndpointSubtitle;

  /// No description provided for @appSettings_uploadIpfsApiKey.
  ///
  /// In en, this message translates to:
  /// **'Upload API key'**
  String get appSettings_uploadIpfsApiKey;

  /// No description provided for @appSettings_ipfsImageLinksDescription.
  ///
  /// In en, this message translates to:
  /// **'Public gateway downloads ipfs: format images. Upload gateway is used to generate share links for uploaded url images or files.'**
  String get appSettings_ipfsImageLinksDescription;

  /// No description provided for @appSettings_battery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get appSettings_battery;

  /// No description provided for @appSettings_batteryChemistry.
  ///
  /// In en, this message translates to:
  /// **'Battery Chemistry'**
  String get appSettings_batteryChemistry;

  /// No description provided for @appSettings_batteryChemistryPerDevice.
  ///
  /// In en, this message translates to:
  /// **'Set per device ({deviceName})'**
  String appSettings_batteryChemistryPerDevice(String deviceName);

  /// No description provided for @appSettings_batteryChemistryConnectFirst.
  ///
  /// In en, this message translates to:
  /// **'Connect to a device to choose'**
  String get appSettings_batteryChemistryConnectFirst;

  /// No description provided for @appSettings_batteryNmc.
  ///
  /// In en, this message translates to:
  /// **'18650 NMC (3.0-4.2V)'**
  String get appSettings_batteryNmc;

  /// No description provided for @appSettings_batteryLifepo4.
  ///
  /// In en, this message translates to:
  /// **'LiFePO4 (2.6-3.65V)'**
  String get appSettings_batteryLifepo4;

  /// No description provided for @appSettings_batteryLipo.
  ///
  /// In en, this message translates to:
  /// **'LiPo (3.0-4.2V)'**
  String get appSettings_batteryLipo;

  /// No description provided for @appSettings_batteryLipoHv.
  ///
  /// In en, this message translates to:
  /// **'LiPo HV (3.0-4.35V)'**
  String get appSettings_batteryLipoHv;

  /// No description provided for @appSettings_batteryLipoCurve.
  ///
  /// In en, this message translates to:
  /// **'LiPo (discharge curve)'**
  String get appSettings_batteryLipoCurve;

  /// No description provided for @appSettings_batteryFullReference.
  ///
  /// In en, this message translates to:
  /// **'Full Charge Reference'**
  String get appSettings_batteryFullReference;

  /// No description provided for @appSettings_batteryFullReferenceUnset.
  ///
  /// In en, this message translates to:
  /// **'Not set, readings are used as reported'**
  String get appSettings_batteryFullReferenceUnset;

  /// No description provided for @appSettings_batteryFullReferenceValue.
  ///
  /// In en, this message translates to:
  /// **'{millivolts} mV counts as 100%'**
  String appSettings_batteryFullReferenceValue(int millivolts);

  /// No description provided for @appSettings_batteryFullReferenceSet.
  ///
  /// In en, this message translates to:
  /// **'Use current reading'**
  String get appSettings_batteryFullReferenceSet;

  /// No description provided for @appSettings_batteryFullReferenceClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear full charge reference'**
  String get appSettings_batteryFullReferenceClearTitle;

  /// No description provided for @appSettings_batteryFullReferenceClearConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear the full charge reference? A new one can only be taken right after a full charge.'**
  String get appSettings_batteryFullReferenceClearConfirm;

  /// No description provided for @appSettings_mapDisplay.
  ///
  /// In en, this message translates to:
  /// **'Map Display'**
  String get appSettings_mapDisplay;

  /// No description provided for @appSettings_showRepeaters.
  ///
  /// In en, this message translates to:
  /// **'Show Repeaters'**
  String get appSettings_showRepeaters;

  /// No description provided for @appSettings_showRepeatersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Display repeater nodes on the map'**
  String get appSettings_showRepeatersSubtitle;

  /// No description provided for @appSettings_showChatNodes.
  ///
  /// In en, this message translates to:
  /// **'Show Chat Nodes'**
  String get appSettings_showChatNodes;

  /// No description provided for @appSettings_showChatNodesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Display chat nodes on the map'**
  String get appSettings_showChatNodesSubtitle;

  /// No description provided for @appSettings_showOtherNodes.
  ///
  /// In en, this message translates to:
  /// **'Show Other Nodes'**
  String get appSettings_showOtherNodes;

  /// No description provided for @appSettings_showOtherNodesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Display other node types on the map'**
  String get appSettings_showOtherNodesSubtitle;

  /// No description provided for @appSettings_showOnlineLinks.
  ///
  /// In en, this message translates to:
  /// **'Show Online Map Connections'**
  String get appSettings_showOnlineLinks;

  /// No description provided for @appSettings_showOnlineLinksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Display connection lines between nodes from the online map'**
  String get appSettings_showOnlineLinksSubtitle;

  /// No description provided for @appSettings_useOnlineMapForPaths.
  ///
  /// In en, this message translates to:
  /// **'Use Online Map for Paths'**
  String get appSettings_useOnlineMapForPaths;

  /// No description provided for @appSettings_useOnlineMapForPathsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use repeater locations from the online map when reconstructing message paths'**
  String get appSettings_useOnlineMapForPathsSubtitle;

  /// No description provided for @appSettings_timeFilter.
  ///
  /// In en, this message translates to:
  /// **'Time Filter'**
  String get appSettings_timeFilter;

  /// No description provided for @appSettings_timeFilterShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all nodes'**
  String get appSettings_timeFilterShowAll;

  /// No description provided for @appSettings_timeFilterShowLast.
  ///
  /// In en, this message translates to:
  /// **'Show nodes from last {hours} hours'**
  String appSettings_timeFilterShowLast(int hours);

  /// No description provided for @appSettings_mapTimeFilter.
  ///
  /// In en, this message translates to:
  /// **'Map Time Filter'**
  String get appSettings_mapTimeFilter;

  /// No description provided for @appSettings_showNodesDiscoveredWithin.
  ///
  /// In en, this message translates to:
  /// **'Show nodes discovered within:'**
  String get appSettings_showNodesDiscoveredWithin;

  /// No description provided for @appSettings_allTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get appSettings_allTime;

  /// No description provided for @appSettings_lastHour.
  ///
  /// In en, this message translates to:
  /// **'Last hour'**
  String get appSettings_lastHour;

  /// No description provided for @appSettings_last6Hours.
  ///
  /// In en, this message translates to:
  /// **'Last 6 hours'**
  String get appSettings_last6Hours;

  /// No description provided for @appSettings_last24Hours.
  ///
  /// In en, this message translates to:
  /// **'Last 24 hours'**
  String get appSettings_last24Hours;

  /// No description provided for @appSettings_lastWeek.
  ///
  /// In en, this message translates to:
  /// **'Last week'**
  String get appSettings_lastWeek;

  /// No description provided for @appSettings_rasterTileSource.
  ///
  /// In en, this message translates to:
  /// **'Raster Tile Source'**
  String get appSettings_rasterTileSource;

  /// No description provided for @appSettings_stadiaEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Stadia Endpoint'**
  String get appSettings_stadiaEndpoint;

  /// No description provided for @appSettings_stadiaApiKey.
  ///
  /// In en, this message translates to:
  /// **'Stadia API Key'**
  String get appSettings_stadiaApiKey;

  /// No description provided for @appSettings_stadiaApiKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Required for Stadia Maps usage'**
  String get appSettings_stadiaApiKeyRequired;

  /// No description provided for @appSettings_stadiaApiKeyConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configured: {maskedKey}'**
  String appSettings_stadiaApiKeyConfigured(String maskedKey);

  /// No description provided for @appSettings_stadiaApiKeyDialogDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter your Stadia Maps API key. This app uses it for raster tile requests.'**
  String get appSettings_stadiaApiKeyDialogDescription;

  /// No description provided for @appSettings_offlineMapCache.
  ///
  /// In en, this message translates to:
  /// **'Offline Map Cache'**
  String get appSettings_offlineMapCache;

  /// No description provided for @appSettings_unitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get appSettings_unitsTitle;

  /// No description provided for @appSettings_unitsMetric.
  ///
  /// In en, this message translates to:
  /// **'Metric (m / km)'**
  String get appSettings_unitsMetric;

  /// No description provided for @appSettings_unitsImperial.
  ///
  /// In en, this message translates to:
  /// **'Imperial (ft / mi)'**
  String get appSettings_unitsImperial;

  /// No description provided for @appSettings_noAreaSelected.
  ///
  /// In en, this message translates to:
  /// **'No area selected'**
  String get appSettings_noAreaSelected;

  /// No description provided for @appSettings_areaSelectedZoom.
  ///
  /// In en, this message translates to:
  /// **'Area selected (zoom {minZoom}-{maxZoom})'**
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom);

  /// No description provided for @appSettings_debugCard.
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get appSettings_debugCard;

  /// No description provided for @appSettings_appDebugLogging.
  ///
  /// In en, this message translates to:
  /// **'App Debug Logging'**
  String get appSettings_appDebugLogging;

  /// No description provided for @appSettings_appDebugLoggingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log app debug messages for troubleshooting'**
  String get appSettings_appDebugLoggingSubtitle;

  /// No description provided for @appSettings_appDebugLoggingEnabled.
  ///
  /// In en, this message translates to:
  /// **'App debug logging enabled'**
  String get appSettings_appDebugLoggingEnabled;

  /// No description provided for @appSettings_appDebugLoggingDisabled.
  ///
  /// In en, this message translates to:
  /// **'App debug logging disabled'**
  String get appSettings_appDebugLoggingDisabled;

  /// No description provided for @contacts_title.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contacts_title;

  /// No description provided for @contacts_noContacts.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet'**
  String get contacts_noContacts;

  /// No description provided for @contacts_contactsWillAppear.
  ///
  /// In en, this message translates to:
  /// **'Contacts will appear when devices advertise'**
  String get contacts_contactsWillAppear;

  /// No description provided for @contacts_unread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get contacts_unread;

  /// No description provided for @contacts_searchContactsNoNumber.
  ///
  /// In en, this message translates to:
  /// **'Search Contacts...'**
  String get contacts_searchContactsNoNumber;

  /// No description provided for @contacts_searchContacts.
  ///
  /// In en, this message translates to:
  /// **'Search {number}{str} Contacts...'**
  String contacts_searchContacts(int number, String str);

  /// No description provided for @contacts_searchFavorites.
  ///
  /// In en, this message translates to:
  /// **'Search {number}{str} Favorites...'**
  String contacts_searchFavorites(int number, String str);

  /// No description provided for @contacts_searchUsers.
  ///
  /// In en, this message translates to:
  /// **'Search {number}{str} Users...'**
  String contacts_searchUsers(int number, String str);

  /// No description provided for @contacts_searchRepeaters.
  ///
  /// In en, this message translates to:
  /// **'Search {number}{str} Repeaters...'**
  String contacts_searchRepeaters(int number, String str);

  /// No description provided for @contacts_searchRoomServers.
  ///
  /// In en, this message translates to:
  /// **'Search {number}{str} Room servers...'**
  String contacts_searchRoomServers(int number, String str);

  /// No description provided for @contacts_noUnreadContacts.
  ///
  /// In en, this message translates to:
  /// **'No unread contacts'**
  String get contacts_noUnreadContacts;

  /// No description provided for @contacts_noContactsFound.
  ///
  /// In en, this message translates to:
  /// **'No contacts or groups found'**
  String get contacts_noContactsFound;

  /// No description provided for @contacts_storageFull.
  ///
  /// In en, this message translates to:
  /// **'Contact storage on the node is full. New nodes cannot be added until contacts are removed.'**
  String get contacts_storageFull;

  /// No description provided for @contacts_deleteContact.
  ///
  /// In en, this message translates to:
  /// **'Delete Contact'**
  String get contacts_deleteContact;

  /// No description provided for @contacts_removeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {contactName} from contacts?'**
  String contacts_removeConfirm(String contactName);

  /// No description provided for @contacts_removeFromContacts.
  ///
  /// In en, this message translates to:
  /// **'Remove from contacts'**
  String get contacts_removeFromContacts;

  /// No description provided for @contacts_removeFromContactsConfirm.
  ///
  /// In en, this message translates to:
  /// **'{contactName} will move to Discovered contacts. Chat history and telemetry will be deleted.'**
  String contacts_removeFromContactsConfirm(String contactName);

  /// No description provided for @contacts_keepChatHistory.
  ///
  /// In en, this message translates to:
  /// **'Keep chat history'**
  String get contacts_keepChatHistory;

  /// No description provided for @contacts_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get contacts_remove;

  /// No description provided for @contacts_removeAutoAddNote.
  ///
  /// In en, this message translates to:
  /// **'Your radio auto-adds this contact type, so it will come back the next time it advertises. Turn off auto-add in Contacts settings to keep it removed.'**
  String get contacts_removeAutoAddNote;

  /// No description provided for @contacts_removeFailed.
  ///
  /// In en, this message translates to:
  /// **'The radio did not confirm the removal. The contact was not removed.'**
  String get contacts_removeFailed;

  /// No description provided for @contacts_discoveredNearby.
  ///
  /// In en, this message translates to:
  /// **'Discovered nearby ({count})'**
  String contacts_discoveredNearby(int count);

  /// No description provided for @contacts_noContactsDiscoveredHint.
  ///
  /// In en, this message translates to:
  /// **'Nodes your radio hears but hasn\'t added yet are listed in Discovered contacts'**
  String get contacts_noContactsDiscoveredHint;

  /// No description provided for @contacts_manageRepeater.
  ///
  /// In en, this message translates to:
  /// **'Manage Repeater'**
  String get contacts_manageRepeater;

  /// No description provided for @contacts_manageRoom.
  ///
  /// In en, this message translates to:
  /// **'Manage Room Server'**
  String get contacts_manageRoom;

  /// No description provided for @contacts_roomLogin.
  ///
  /// In en, this message translates to:
  /// **'Room Server Login'**
  String get contacts_roomLogin;

  /// No description provided for @contacts_openChat.
  ///
  /// In en, this message translates to:
  /// **'Open Chat'**
  String get contacts_openChat;

  /// No description provided for @contacts_editGroup.
  ///
  /// In en, this message translates to:
  /// **'Edit Group'**
  String get contacts_editGroup;

  /// No description provided for @contacts_deleteGroup.
  ///
  /// In en, this message translates to:
  /// **'Delete Group'**
  String get contacts_deleteGroup;

  /// No description provided for @contacts_deleteGroupConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{groupName}\"?'**
  String contacts_deleteGroupConfirm(String groupName);

  /// No description provided for @contacts_newGroup.
  ///
  /// In en, this message translates to:
  /// **'New Group'**
  String get contacts_newGroup;

  /// No description provided for @contacts_moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get contacts_moreOptions;

  /// No description provided for @contacts_searchOpen.
  ///
  /// In en, this message translates to:
  /// **'Search contacts'**
  String get contacts_searchOpen;

  /// No description provided for @contacts_searchClose.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get contacts_searchClose;

  /// No description provided for @contacts_groupName.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get contacts_groupName;

  /// No description provided for @contacts_groupNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Group name is required'**
  String get contacts_groupNameRequired;

  /// No description provided for @contacts_groupNameReserved.
  ///
  /// In en, this message translates to:
  /// **'This group name is reserved'**
  String get contacts_groupNameReserved;

  /// No description provided for @contacts_groupAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Group \"{name}\" already exists'**
  String contacts_groupAlreadyExists(String name);

  /// No description provided for @contacts_filterContacts.
  ///
  /// In en, this message translates to:
  /// **'Filter contacts...'**
  String get contacts_filterContacts;

  /// No description provided for @contacts_noContactsMatchFilter.
  ///
  /// In en, this message translates to:
  /// **'No contacts match your filter'**
  String get contacts_noContactsMatchFilter;

  /// No description provided for @contacts_noMembers.
  ///
  /// In en, this message translates to:
  /// **'No members'**
  String get contacts_noMembers;

  /// No description provided for @contacts_groupCurrentMembers.
  ///
  /// In en, this message translates to:
  /// **'Current members ({count})'**
  String contacts_groupCurrentMembers(int count);

  /// No description provided for @contacts_groupAddContacts.
  ///
  /// In en, this message translates to:
  /// **'Add contacts'**
  String get contacts_groupAddContacts;

  /// No description provided for @contacts_groupRemoveMember.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from group'**
  String contacts_groupRemoveMember(String name);

  /// No description provided for @contacts_groupAddMember.
  ///
  /// In en, this message translates to:
  /// **'Add {name} to group'**
  String contacts_groupAddMember(String name);

  /// No description provided for @contacts_lastSeenNow.
  ///
  /// In en, this message translates to:
  /// **'recently'**
  String get contacts_lastSeenNow;

  /// No description provided for @contacts_lastSeenNever.
  ///
  /// In en, this message translates to:
  /// **'not heard yet'**
  String get contacts_lastSeenNever;

  /// No description provided for @contacts_lastSeenMinsAgo.
  ///
  /// In en, this message translates to:
  /// **'~ {minutes} min.'**
  String contacts_lastSeenMinsAgo(int minutes);

  /// No description provided for @contacts_lastSeenHourAgo.
  ///
  /// In en, this message translates to:
  /// **'~ 1 hour'**
  String get contacts_lastSeenHourAgo;

  /// No description provided for @contacts_lastSeenHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'~ {hours} hours'**
  String contacts_lastSeenHoursAgo(int hours);

  /// No description provided for @contacts_lastSeenDayAgo.
  ///
  /// In en, this message translates to:
  /// **'~ 1 day'**
  String get contacts_lastSeenDayAgo;

  /// No description provided for @contacts_lastSeenDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'~ {days} days'**
  String contacts_lastSeenDaysAgo(int days);

  /// No description provided for @contact_info.
  ///
  /// In en, this message translates to:
  /// **'Contact Info'**
  String get contact_info;

  /// No description provided for @contact_settings.
  ///
  /// In en, this message translates to:
  /// **'Contact Settings'**
  String get contact_settings;

  /// No description provided for @contact_telemetry.
  ///
  /// In en, this message translates to:
  /// **'Telemetry'**
  String get contact_telemetry;

  /// No description provided for @contact_lastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen'**
  String get contact_lastSeen;

  /// No description provided for @contact_clearChat.
  ///
  /// In en, this message translates to:
  /// **'Clear Chat'**
  String get contact_clearChat;

  /// No description provided for @contact_teleBase.
  ///
  /// In en, this message translates to:
  /// **'Telemetry Base'**
  String get contact_teleBase;

  /// No description provided for @contact_teleBaseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow sharing battery level and basic telemetry'**
  String get contact_teleBaseSubtitle;

  /// No description provided for @contact_teleLoc.
  ///
  /// In en, this message translates to:
  /// **'Telemetry Location'**
  String get contact_teleLoc;

  /// No description provided for @contact_teleLocSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow sharing location data'**
  String get contact_teleLocSubtitle;

  /// No description provided for @contact_teleEnv.
  ///
  /// In en, this message translates to:
  /// **'Telemetry Environment'**
  String get contact_teleEnv;

  /// No description provided for @contact_teleEnvSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow sharing environment sensor data'**
  String get contact_teleEnvSubtitle;

  /// No description provided for @channels_title.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get channels_title;

  /// No description provided for @channels_noChannelsConfigured.
  ///
  /// In en, this message translates to:
  /// **'No channels configured'**
  String get channels_noChannelsConfigured;

  /// No description provided for @channels_addPublicChannel.
  ///
  /// In en, this message translates to:
  /// **'Add Public Channel'**
  String get channels_addPublicChannel;

  /// No description provided for @channels_searchChannels.
  ///
  /// In en, this message translates to:
  /// **'Search channels...'**
  String get channels_searchChannels;

  /// No description provided for @channels_noChannelsFound.
  ///
  /// In en, this message translates to:
  /// **'No channels found'**
  String get channels_noChannelsFound;

  /// No description provided for @channels_channelIndex.
  ///
  /// In en, this message translates to:
  /// **'Channel {index}'**
  String channels_channelIndex(int index);

  /// No description provided for @channels_public.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get channels_public;

  /// No description provided for @channels_via.
  ///
  /// In en, this message translates to:
  /// **'via {path}'**
  String channels_via(String path);

  /// No description provided for @channels_private.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get channels_private;

  /// No description provided for @channels_hashtag.
  ///
  /// In en, this message translates to:
  /// **'Hashtag'**
  String get channels_hashtag;

  /// No description provided for @channels_addSectionJoin.
  ///
  /// In en, this message translates to:
  /// **'Join existing'**
  String get channels_addSectionJoin;

  /// No description provided for @channels_addSectionCreate.
  ///
  /// In en, this message translates to:
  /// **'Create new'**
  String get channels_addSectionCreate;

  /// No description provided for @channels_dragToReorder.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get channels_dragToReorder;

  /// No description provided for @channels_editChannel.
  ///
  /// In en, this message translates to:
  /// **'Edit channel'**
  String get channels_editChannel;

  /// No description provided for @channels_notificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get channels_notificationSettings;

  /// No description provided for @channels_notifyAll.
  ///
  /// In en, this message translates to:
  /// **'All messages'**
  String get channels_notifyAll;

  /// No description provided for @channels_notifyMentionsOnly.
  ///
  /// In en, this message translates to:
  /// **'Mentions only'**
  String get channels_notifyMentionsOnly;

  /// No description provided for @channels_notifyNone.
  ///
  /// In en, this message translates to:
  /// **'Muted'**
  String get channels_notifyNone;

  /// No description provided for @channels_notificationModeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Notifications: {mode}'**
  String channels_notificationModeTooltip(String mode);

  /// No description provided for @channels_muteChannel.
  ///
  /// In en, this message translates to:
  /// **'Mute channel'**
  String get channels_muteChannel;

  /// No description provided for @channels_unmuteChannel.
  ///
  /// In en, this message translates to:
  /// **'Unmute channel'**
  String get channels_unmuteChannel;

  /// No description provided for @channels_markRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get channels_markRead;

  /// No description provided for @channels_markedRead.
  ///
  /// In en, this message translates to:
  /// **'Channel marked as read'**
  String get channels_markedRead;

  /// No description provided for @channels_markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark All as Read'**
  String get channels_markAllRead;

  /// No description provided for @channels_markAllReadConfirm.
  ///
  /// In en, this message translates to:
  /// **'Mark every channel as read? This cannot be undone.'**
  String get channels_markAllReadConfirm;

  /// No description provided for @channels_deleteChannel.
  ///
  /// In en, this message translates to:
  /// **'Delete channel'**
  String get channels_deleteChannel;

  /// No description provided for @channels_deleteChannelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This cannot be undone.'**
  String channels_deleteChannelConfirm(String name);

  /// No description provided for @channels_channelDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete channel \"{name}\"'**
  String channels_channelDeleteFailed(String name);

  /// No description provided for @channels_channelDeleted.
  ///
  /// In en, this message translates to:
  /// **'Channel \"{name}\" deleted'**
  String channels_channelDeleted(String name);

  /// No description provided for @channels_addChannel.
  ///
  /// In en, this message translates to:
  /// **'Add Channel'**
  String get channels_addChannel;

  /// No description provided for @channels_channelIndexLabel.
  ///
  /// In en, this message translates to:
  /// **'Channel Index'**
  String get channels_channelIndexLabel;

  /// No description provided for @channels_channelName.
  ///
  /// In en, this message translates to:
  /// **'Channel Name'**
  String get channels_channelName;

  /// No description provided for @channels_usePublicChannel.
  ///
  /// In en, this message translates to:
  /// **'Use Public Channel'**
  String get channels_usePublicChannel;

  /// No description provided for @channels_standardPublicPsk.
  ///
  /// In en, this message translates to:
  /// **'Standard public PSK'**
  String get channels_standardPublicPsk;

  /// No description provided for @channels_pskHex.
  ///
  /// In en, this message translates to:
  /// **'PSK (Hex)'**
  String get channels_pskHex;

  /// No description provided for @channels_generateRandomPsk.
  ///
  /// In en, this message translates to:
  /// **'Generate random PSK'**
  String get channels_generateRandomPsk;

  /// No description provided for @channels_enterChannelName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a channel name'**
  String get channels_enterChannelName;

  /// No description provided for @channels_pskMustBe32Hex.
  ///
  /// In en, this message translates to:
  /// **'PSK must be 32 hex characters'**
  String get channels_pskMustBe32Hex;

  /// No description provided for @channels_channelAdded.
  ///
  /// In en, this message translates to:
  /// **'Channel \"{name}\" added'**
  String channels_channelAdded(String name);

  /// No description provided for @channels_editChannelTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Channel {index}'**
  String channels_editChannelTitle(int index);

  /// No description provided for @channels_cyr2latSettingsHeading.
  ///
  /// In en, this message translates to:
  /// **'Cyr2Lat Setup'**
  String get channels_cyr2latSettingsHeading;

  /// No description provided for @channels_cyr2latSettingsSubheading.
  ///
  /// In en, this message translates to:
  /// **'List of replacements'**
  String get channels_cyr2latSettingsSubheading;

  /// No description provided for @channels_cyr2latSettingsDscr.
  ///
  /// In en, this message translates to:
  /// **'Edit the JSON configuration of character replacement'**
  String get channels_cyr2latSettingsDscr;

  /// No description provided for @channels_cyr2latSettingsDialogHint.
  ///
  /// In en, this message translates to:
  /// **'JSON replacement map'**
  String get channels_cyr2latSettingsDialogHint;

  /// No description provided for @channels_cyr2latSettingsDialogWrongJSON.
  ///
  /// In en, this message translates to:
  /// **'Invalid JSON: {error}'**
  String channels_cyr2latSettingsDialogWrongJSON(Object error);

  /// No description provided for @channels_channelUpdated.
  ///
  /// In en, this message translates to:
  /// **'Channel \"{name}\" updated'**
  String channels_channelUpdated(String name);

  /// No description provided for @settings_cyr2latProfileAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Cyr2Lat Profile'**
  String get settings_cyr2latProfileAdd;

  /// No description provided for @settings_cyr2latProfileName.
  ///
  /// In en, this message translates to:
  /// **'Profile Name'**
  String get settings_cyr2latProfileName;

  /// No description provided for @settings_cyr2latProfileNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Profile name cannot be empty'**
  String get settings_cyr2latProfileNameEmpty;

  /// No description provided for @settings_cyr2latProfileAdded.
  ///
  /// In en, this message translates to:
  /// **'Profile added successfully'**
  String get settings_cyr2latProfileAdded;

  /// No description provided for @settings_cyr2latProfileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get settings_cyr2latProfileUpdated;

  /// No description provided for @settings_cyr2latProfileEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Cyr2Lat Profile'**
  String get settings_cyr2latProfileEdit;

  /// No description provided for @settings_cyr2latProfileDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Cyr2Lat Profile'**
  String get settings_cyr2latProfileDelete;

  /// No description provided for @settings_cyr2latProfileDeleted.
  ///
  /// In en, this message translates to:
  /// **'Profile deleted successfully'**
  String get settings_cyr2latProfileDeleted;

  /// No description provided for @settings_cyr2latProfileDeleteDscr.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the profile \"{name}\"?'**
  String settings_cyr2latProfileDeleteDscr(String name);

  /// No description provided for @channels_publicChannelAdded.
  ///
  /// In en, this message translates to:
  /// **'Public channel added'**
  String get channels_publicChannelAdded;

  /// No description provided for @channels_noFreeSlots.
  ///
  /// In en, this message translates to:
  /// **'All channel slots are in use'**
  String get channels_noFreeSlots;

  /// No description provided for @channels_sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get channels_sortBy;

  /// No description provided for @channels_sortManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get channels_sortManual;

  /// No description provided for @channels_sortAZ.
  ///
  /// In en, this message translates to:
  /// **'A-Z'**
  String get channels_sortAZ;

  /// No description provided for @channels_sortLatestMessages.
  ///
  /// In en, this message translates to:
  /// **'Latest messages'**
  String get channels_sortLatestMessages;

  /// No description provided for @channels_sortUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get channels_sortUnread;

  /// No description provided for @channels_createPrivateChannel.
  ///
  /// In en, this message translates to:
  /// **'Create a Private Channel'**
  String get channels_createPrivateChannel;

  /// No description provided for @channels_createPrivateChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Secured with a secret key.'**
  String get channels_createPrivateChannelDesc;

  /// No description provided for @channels_joinPrivateChannel.
  ///
  /// In en, this message translates to:
  /// **'Join a Private Channel'**
  String get channels_joinPrivateChannel;

  /// No description provided for @channels_joinPrivateChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Manually enter a secret key.'**
  String get channels_joinPrivateChannelDesc;

  /// No description provided for @channels_joinPublicChannel.
  ///
  /// In en, this message translates to:
  /// **'Join the Public Channel'**
  String get channels_joinPublicChannel;

  /// No description provided for @channels_joinPublicChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Anyone can join this channel.'**
  String get channels_joinPublicChannelDesc;

  /// No description provided for @channels_joinHashtagChannel.
  ///
  /// In en, this message translates to:
  /// **'Join a Hashtag Channel'**
  String get channels_joinHashtagChannel;

  /// No description provided for @channels_joinHashtagChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Anyone can join hashtag channels.'**
  String get channels_joinHashtagChannelDesc;

  /// No description provided for @channels_scanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan a QR Code'**
  String get channels_scanQrCode;

  /// No description provided for @channels_scanQrCodeComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get channels_scanQrCodeComingSoon;

  /// No description provided for @channels_scanQrCodeDesc.
  ///
  /// In en, this message translates to:
  /// **'Join a channel or community from its QR code.'**
  String get channels_scanQrCodeDesc;

  /// No description provided for @channels_scanQrInstructions.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at a channel or community QR code'**
  String get channels_scanQrInstructions;

  /// No description provided for @channels_invalidQrCode.
  ///
  /// In en, this message translates to:
  /// **'Not a MeshCore channel or community QR code'**
  String get channels_invalidQrCode;

  /// No description provided for @channels_qrAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add the channel or join the community'**
  String get channels_qrAddFailed;

  /// No description provided for @channels_joinChannelTitle.
  ///
  /// In en, this message translates to:
  /// **'Join Channel'**
  String get channels_joinChannelTitle;

  /// No description provided for @channels_joinChannelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Add \"{name}\" to your radio?'**
  String channels_joinChannelConfirm(String name);

  /// No description provided for @channels_alreadyOnRadio.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is already on your radio'**
  String channels_alreadyOnRadio(String name);

  /// No description provided for @channels_enterHashtag.
  ///
  /// In en, this message translates to:
  /// **'Enter hashtag'**
  String get channels_enterHashtag;

  /// No description provided for @channels_hashtagHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. #team'**
  String get channels_hashtagHint;

  /// No description provided for @channels_regionSetTo.
  ///
  /// In en, this message translates to:
  /// **'Region: {region}'**
  String channels_regionSetTo(String region);

  /// No description provided for @channels_regionNotSet.
  ///
  /// In en, this message translates to:
  /// **'Region: none'**
  String get channels_regionNotSet;

  /// No description provided for @channels_regionSelect_Title.
  ///
  /// In en, this message translates to:
  /// **'Select a region'**
  String get channels_regionSelect_Title;

  /// No description provided for @channels_clearRegion.
  ///
  /// In en, this message translates to:
  /// **'Clear region'**
  String get channels_clearRegion;

  /// No description provided for @channels_regionDefaultSuffix.
  ///
  /// In en, this message translates to:
  /// **'(default)'**
  String get channels_regionDefaultSuffix;

  /// No description provided for @channels_regionRadioDefaultSuffix.
  ///
  /// In en, this message translates to:
  /// **'(radio default)'**
  String get channels_regionRadioDefaultSuffix;

  /// No description provided for @channels_regionRadioDefaultApplies.
  ///
  /// In en, this message translates to:
  /// **'This radio sends floods without a region in its default region: {region}.'**
  String channels_regionRadioDefaultApplies(String region);

  /// No description provided for @channels_regionSelectExplanation.
  ///
  /// In en, this message translates to:
  /// **'Flood messages on this channel will only be forwarded by repeaters in the selected region.'**
  String get channels_regionSelectExplanation;

  /// No description provided for @channels_regionEmpty.
  ///
  /// In en, this message translates to:
  /// **'No regions yet.'**
  String get channels_regionEmpty;

  /// No description provided for @channels_manageRegions.
  ///
  /// In en, this message translates to:
  /// **'Manage regions'**
  String get channels_manageRegions;

  /// No description provided for @chat_noMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get chat_noMessages;

  /// No description provided for @chatSearch_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Search messages'**
  String get chatSearch_tooltip;

  /// No description provided for @chatSearch_hint.
  ///
  /// In en, this message translates to:
  /// **'Search messages'**
  String get chatSearch_hint;

  /// No description provided for @chatSearch_close.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get chatSearch_close;

  /// No description provided for @chatSearch_resultCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result} other{{count} results}}'**
  String chatSearch_resultCount(int count);

  /// No description provided for @chatSearch_noResults.
  ///
  /// In en, this message translates to:
  /// **'No matching messages'**
  String get chatSearch_noResults;

  /// No description provided for @chatSearch_noResultsHint.
  ///
  /// In en, this message translates to:
  /// **'Try a different word or check the spelling'**
  String get chatSearch_noResultsHint;

  /// No description provided for @chatSearch_jumpFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find that message in the chat'**
  String get chatSearch_jumpFailed;

  /// No description provided for @chat_sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get chat_sendMessage;

  /// No description provided for @chat_sendMessageTo.
  ///
  /// In en, this message translates to:
  /// **'Send a message to {contactName}'**
  String chat_sendMessageTo(String contactName);

  /// No description provided for @chat_sendMessageToStart.
  ///
  /// In en, this message translates to:
  /// **'Send a message to get started'**
  String get chat_sendMessageToStart;

  /// No description provided for @chat_originalMessageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Original message not found'**
  String get chat_originalMessageNotFound;

  /// No description provided for @chat_replyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String chat_replyingTo(String name);

  /// No description provided for @chat_replyTo.
  ///
  /// In en, this message translates to:
  /// **'Reply to {name}'**
  String chat_replyTo(String name);

  /// No description provided for @chat_location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get chat_location;

  /// No description provided for @chat_typeMessage.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get chat_typeMessage;

  /// No description provided for @chat_futureTimestampWarning.
  ///
  /// In en, this message translates to:
  /// **'This message\'s time is in the future, so the sender\'s clock may be wrong. It is shown in the order it arrived.'**
  String get chat_futureTimestampWarning;

  /// No description provided for @chat_messageTooLong.
  ///
  /// In en, this message translates to:
  /// **'Message too long (max {maxBytes} bytes).'**
  String chat_messageTooLong(int maxBytes);

  /// No description provided for @chat_messageCopied.
  ///
  /// In en, this message translates to:
  /// **'Message copied'**
  String get chat_messageCopied;

  /// No description provided for @chat_messageDeleted.
  ///
  /// In en, this message translates to:
  /// **'Message deleted'**
  String get chat_messageDeleted;

  /// No description provided for @chat_bookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get chat_bookmark;

  /// No description provided for @chat_removeBookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove bookmark'**
  String get chat_removeBookmark;

  /// No description provided for @chat_showBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Show bookmarks'**
  String get chat_showBookmarks;

  /// No description provided for @bookmarks_title.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks_title;

  /// No description provided for @bookmarks_empty.
  ///
  /// In en, this message translates to:
  /// **'No bookmarked messages'**
  String get bookmarks_empty;

  /// No description provided for @bookmarks_channel.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get bookmarks_channel;

  /// No description provided for @bookmarks_contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get bookmarks_contact;

  /// No description provided for @bookmarks_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove bookmark'**
  String get bookmarks_remove;

  /// No description provided for @bookmarks_removeConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Bookmark'**
  String get bookmarks_removeConfirmTitle;

  /// No description provided for @bookmarks_removeConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove this message from your bookmarks?'**
  String get bookmarks_removeConfirmMessage;

  /// No description provided for @bookmarks_removeSelectedConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Bookmarks'**
  String get bookmarks_removeSelectedConfirmTitle;

  /// No description provided for @bookmarks_removeSelectedConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove {count} messages from your bookmarks?'**
  String bookmarks_removeSelectedConfirmMessage(int count);

  /// No description provided for @chat_selectMessages.
  ///
  /// In en, this message translates to:
  /// **'Select messages'**
  String get chat_selectMessages;

  /// No description provided for @chat_selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String chat_selectedCount(int count);

  /// No description provided for @chat_selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get chat_selectAll;

  /// No description provided for @chat_clearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get chat_clearSelection;

  /// No description provided for @chat_deleteSelectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete messages?'**
  String get chat_deleteSelectedTitle;

  /// No description provided for @chat_deleteSelectedConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 message from this device?} other{Delete {count} messages from this device?}}'**
  String chat_deleteSelectedConfirm(int count);

  /// No description provided for @chat_messagesDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 message deleted} other{{count} messages deleted}}'**
  String chat_messagesDeleted(int count);

  /// No description provided for @messageFilter_markedSpamCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 message marked as spam} other{{count} messages marked as spam}}'**
  String messageFilter_markedSpamCount(int count);

  /// No description provided for @messageFilter_markedNotSpamCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 message marked as not spam} other{{count} messages marked as not spam}}'**
  String messageFilter_markedNotSpamCount(int count);

  /// No description provided for @chat_retryingMessage.
  ///
  /// In en, this message translates to:
  /// **'Retrying message'**
  String get chat_retryingMessage;

  /// No description provided for @chat_retryCount.
  ///
  /// In en, this message translates to:
  /// **'Retry {current}/{max}'**
  String chat_retryCount(int current, int max);

  /// No description provided for @chat_selectSendAction.
  ///
  /// In en, this message translates to:
  /// **'Select send action'**
  String get chat_selectSendAction;

  /// No description provided for @chat_sendGif.
  ///
  /// In en, this message translates to:
  /// **'Send GIF'**
  String get chat_sendGif;

  /// Chat input menu action that shares the radio's own position as a map marker
  ///
  /// In en, this message translates to:
  /// **'Share my location'**
  String get chat_shareMyLocation;

  /// Shown when sharing a location but the radio reports no usable position
  ///
  /// In en, this message translates to:
  /// **'Your radio has no location set'**
  String get chat_noRadioLocation;

  /// No description provided for @chat_removeGif.
  ///
  /// In en, this message translates to:
  /// **'Remove GIF'**
  String get chat_removeGif;

  /// No description provided for @chat_cancelReply.
  ///
  /// In en, this message translates to:
  /// **'Cancel reply'**
  String get chat_cancelReply;

  /// No description provided for @chat_sendImageLora.
  ///
  /// In en, this message translates to:
  /// **'Send low-res image over radio'**
  String get chat_sendImageLora;

  /// No description provided for @chat_sendImageIpfs.
  ///
  /// In en, this message translates to:
  /// **'Send image or file via IPFS'**
  String get chat_sendImageIpfs;

  /// No description provided for @chat_ipfsUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'IPFS upload failed: {error}'**
  String chat_ipfsUploadFailed(String error);

  /// No description provided for @chat_ipfsUploadNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configure an IPFS upload provider in App Settings first.'**
  String get chat_ipfsUploadNotConfigured;

  /// No description provided for @chat_ipfsSelectedFileEmpty.
  ///
  /// In en, this message translates to:
  /// **'The selected file is empty.'**
  String get chat_ipfsSelectedFileEmpty;

  /// No description provided for @chat_ipfsEndpointInvalid.
  ///
  /// In en, this message translates to:
  /// **'The IPFS upload endpoint must be a full http:// or https:// address. Check it in App Settings.'**
  String get chat_ipfsEndpointInvalid;

  /// No description provided for @chat_ipfsPinataTokenMissing.
  ///
  /// In en, this message translates to:
  /// **'Pinata needs an API key or JWT. Add it in App Settings.'**
  String get chat_ipfsPinataTokenMissing;

  /// No description provided for @chat_ipfsFilebaseTokenMissing.
  ///
  /// In en, this message translates to:
  /// **'Filebase needs an API token. Add it in App Settings.'**
  String get chat_ipfsFilebaseTokenMissing;

  /// No description provided for @chat_ipfsKuboPathInvalid.
  ///
  /// In en, this message translates to:
  /// **'The Kubo upload endpoint must end with /api/v0/add. Check it in App Settings.'**
  String get chat_ipfsKuboPathInvalid;

  /// Shown before an IPFS upload when the link would push the draft over the message size limit
  ///
  /// In en, this message translates to:
  /// **'Not enough room for the image link. Shorten your message, then try again.'**
  String get chat_ipfsLinkNoRoom;

  /// Shown after an IPFS upload when the link plus the draft no longer fits the message size limit
  ///
  /// In en, this message translates to:
  /// **'Image link added, but the message is now too long. Shorten it before sending.'**
  String get chat_ipfsLinkOverLimit;

  /// Shown when picking or reading a photo to send fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open that image'**
  String get chat_imagePickFailed;

  /// No description provided for @chat_receivedGif.
  ///
  /// In en, this message translates to:
  /// **'Received a GIF'**
  String get chat_receivedGif;

  /// No description provided for @chat_reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get chat_reply;

  /// No description provided for @chat_resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get chat_resend;

  /// No description provided for @chat_resendSelectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Resend messages?'**
  String get chat_resendSelectedTitle;

  /// No description provided for @chat_resendSelectedConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Resend 1 selected outgoing message to this contact?} other{Resend {count} selected outgoing messages to this contact?}}'**
  String chat_resendSelectedConfirm(int count);

  /// No description provided for @chat_addReaction.
  ///
  /// In en, this message translates to:
  /// **'Add Reaction'**
  String get chat_addReaction;

  /// No description provided for @chat_me.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get chat_me;

  /// No description provided for @reaction_report.
  ///
  /// In en, this message translates to:
  /// **'Emoji Reactions'**
  String get reaction_report;

  /// No description provided for @emojiCategorySmileys.
  ///
  /// In en, this message translates to:
  /// **'Smileys'**
  String get emojiCategorySmileys;

  /// No description provided for @emojiCategoryGestures.
  ///
  /// In en, this message translates to:
  /// **'Gestures'**
  String get emojiCategoryGestures;

  /// No description provided for @emojiCategoryHearts.
  ///
  /// In en, this message translates to:
  /// **'Hearts'**
  String get emojiCategoryHearts;

  /// No description provided for @emojiCategoryObjects.
  ///
  /// In en, this message translates to:
  /// **'Objects'**
  String get emojiCategoryObjects;

  /// No description provided for @gifPicker_title.
  ///
  /// In en, this message translates to:
  /// **'Choose a GIF'**
  String get gifPicker_title;

  /// No description provided for @gifPicker_searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search GIFs...'**
  String get gifPicker_searchHint;

  /// No description provided for @gifPicker_poweredBy.
  ///
  /// In en, this message translates to:
  /// **'Powered by GIPHY'**
  String get gifPicker_poweredBy;

  /// No description provided for @gifPicker_noGifsFound.
  ///
  /// In en, this message translates to:
  /// **'No GIFs found'**
  String get gifPicker_noGifsFound;

  /// No description provided for @gifPicker_failedLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load GIFs'**
  String get gifPicker_failedLoad;

  /// No description provided for @gifPicker_failedSearch.
  ///
  /// In en, this message translates to:
  /// **'Failed to search GIFs'**
  String get gifPicker_failedSearch;

  /// No description provided for @gifPicker_noInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get gifPicker_noInternet;

  /// No description provided for @debugLog_appTitle.
  ///
  /// In en, this message translates to:
  /// **'App Debug Log'**
  String get debugLog_appTitle;

  /// No description provided for @debugLog_bleTitle.
  ///
  /// In en, this message translates to:
  /// **'BLE Debug Log'**
  String get debugLog_bleTitle;

  /// No description provided for @debugLog_copyLog.
  ///
  /// In en, this message translates to:
  /// **'Copy log'**
  String get debugLog_copyLog;

  /// No description provided for @debugLog_clearLog.
  ///
  /// In en, this message translates to:
  /// **'Clear log'**
  String get debugLog_clearLog;

  /// No description provided for @debugLog_copied.
  ///
  /// In en, this message translates to:
  /// **'Debug log copied'**
  String get debugLog_copied;

  /// No description provided for @debugLog_bleCopied.
  ///
  /// In en, this message translates to:
  /// **'BLE log copied'**
  String get debugLog_bleCopied;

  /// No description provided for @debugLog_noEntries.
  ///
  /// In en, this message translates to:
  /// **'No debug logs yet'**
  String get debugLog_noEntries;

  /// No description provided for @debugLog_enableInSettings.
  ///
  /// In en, this message translates to:
  /// **'Enable app debug logging in settings'**
  String get debugLog_enableInSettings;

  /// No description provided for @debugLog_frames.
  ///
  /// In en, this message translates to:
  /// **'Frames'**
  String get debugLog_frames;

  /// No description provided for @debugLog_rawLogRx.
  ///
  /// In en, this message translates to:
  /// **'Raw Log-RX'**
  String get debugLog_rawLogRx;

  /// No description provided for @debugLog_noBleActivity.
  ///
  /// In en, this message translates to:
  /// **'No BLE activity yet'**
  String get debugLog_noBleActivity;

  /// No description provided for @debugFrame_length.
  ///
  /// In en, this message translates to:
  /// **'Frame Length: {count} bytes'**
  String debugFrame_length(int count);

  /// No description provided for @debugFrame_command.
  ///
  /// In en, this message translates to:
  /// **'Command: 0x{value}'**
  String debugFrame_command(String value);

  /// No description provided for @debugFrame_textMessageHeader.
  ///
  /// In en, this message translates to:
  /// **'Text Message Frame:'**
  String get debugFrame_textMessageHeader;

  /// No description provided for @debugFrame_destinationPubKey.
  ///
  /// In en, this message translates to:
  /// **'- Destination PubKey: {pubKey}'**
  String debugFrame_destinationPubKey(String pubKey);

  /// No description provided for @debugFrame_timestamp.
  ///
  /// In en, this message translates to:
  /// **'- Timestamp: {timestamp}'**
  String debugFrame_timestamp(int timestamp);

  /// No description provided for @debugFrame_flags.
  ///
  /// In en, this message translates to:
  /// **'- Flags: 0x{value}'**
  String debugFrame_flags(String value);

  /// No description provided for @debugFrame_textType.
  ///
  /// In en, this message translates to:
  /// **'- Text Type: {type} ({label})'**
  String debugFrame_textType(int type, String label);

  /// No description provided for @debugFrame_textTypeCli.
  ///
  /// In en, this message translates to:
  /// **'CLI'**
  String get debugFrame_textTypeCli;

  /// No description provided for @debugFrame_textTypePlain.
  ///
  /// In en, this message translates to:
  /// **'Plain'**
  String get debugFrame_textTypePlain;

  /// No description provided for @debugFrame_text.
  ///
  /// In en, this message translates to:
  /// **'- Text: \"{text}\"'**
  String debugFrame_text(String text);

  /// No description provided for @debugFrame_hexDump.
  ///
  /// In en, this message translates to:
  /// **'Hex Dump:'**
  String get debugFrame_hexDump;

  /// No description provided for @chat_hopsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{hop} other{hops}}'**
  String chat_hopsCount(int count);

  /// No description provided for @chat_removePath.
  ///
  /// In en, this message translates to:
  /// **'Remove path'**
  String get chat_removePath;

  /// No description provided for @chat_noPathHistoryYet.
  ///
  /// In en, this message translates to:
  /// **'No path history yet.\nSend a message to discover paths.'**
  String get chat_noPathHistoryYet;

  /// No description provided for @chat_pathCleared.
  ///
  /// In en, this message translates to:
  /// **'Path cleared. Next message will rediscover route.'**
  String get chat_pathCleared;

  /// No description provided for @chat_fullPath.
  ///
  /// In en, this message translates to:
  /// **'Full Path'**
  String get chat_fullPath;

  /// No description provided for @routing_title.
  ///
  /// In en, this message translates to:
  /// **'Routing'**
  String get routing_title;

  /// No description provided for @routing_modeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get routing_modeAuto;

  /// No description provided for @routing_modeFlood.
  ///
  /// In en, this message translates to:
  /// **'Flood'**
  String get routing_modeFlood;

  /// No description provided for @routing_modeManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get routing_modeManual;

  /// No description provided for @routing_modeDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get routing_modeDirect;

  /// No description provided for @routing_modeAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Picks the best known path automatically, flooding when none is known.'**
  String get routing_modeAutoHint;

  /// No description provided for @routing_modeFloodHint.
  ///
  /// In en, this message translates to:
  /// **'Broadcasts through every repeater. Most reliable, but uses more airtime.'**
  String get routing_modeFloodHint;

  /// No description provided for @routing_modeManualHint.
  ///
  /// In en, this message translates to:
  /// **'Always sends along the exact path you set.'**
  String get routing_modeManualHint;

  /// No description provided for @routing_modeDirectHint.
  ///
  /// In en, this message translates to:
  /// **'Always sends straight to this contact with no repeater hops. Use it when they are in radio range.'**
  String get routing_modeDirectHint;

  /// No description provided for @routing_currentRoute.
  ///
  /// In en, this message translates to:
  /// **'Current route'**
  String get routing_currentRoute;

  /// No description provided for @routing_directNoHops.
  ///
  /// In en, this message translates to:
  /// **'Direct — no repeater hops'**
  String get routing_directNoHops;

  /// No description provided for @routing_noPathYet.
  ///
  /// In en, this message translates to:
  /// **'No path yet. The next message floods until a route is discovered.'**
  String get routing_noPathYet;

  /// No description provided for @routing_floodBroadcast.
  ///
  /// In en, this message translates to:
  /// **'Broadcast through every repeater'**
  String get routing_floodBroadcast;

  /// No description provided for @routing_editPath.
  ///
  /// In en, this message translates to:
  /// **'Edit path'**
  String get routing_editPath;

  /// No description provided for @routing_forgetPath.
  ///
  /// In en, this message translates to:
  /// **'Forget path'**
  String get routing_forgetPath;

  /// No description provided for @routing_knownPaths.
  ///
  /// In en, this message translates to:
  /// **'Known paths'**
  String get routing_knownPaths;

  /// No description provided for @routing_knownPathsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a path to switch to it.'**
  String get routing_knownPathsHint;

  /// No description provided for @routing_inUse.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get routing_inUse;

  /// No description provided for @routing_qualityStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong first hop'**
  String get routing_qualityStrong;

  /// No description provided for @routing_qualityGood.
  ///
  /// In en, this message translates to:
  /// **'Good first hop'**
  String get routing_qualityGood;

  /// No description provided for @routing_qualityFair.
  ///
  /// In en, this message translates to:
  /// **'Fair first hop'**
  String get routing_qualityFair;

  /// No description provided for @routing_qualityWorked.
  ///
  /// In en, this message translates to:
  /// **'Has delivered'**
  String get routing_qualityWorked;

  /// No description provided for @routing_qualityFlood.
  ///
  /// In en, this message translates to:
  /// **'Heard via flood'**
  String get routing_qualityFlood;

  /// No description provided for @routing_qualityUntested.
  ///
  /// In en, this message translates to:
  /// **'Untested'**
  String get routing_qualityUntested;

  /// No description provided for @routing_lastWorked.
  ///
  /// In en, this message translates to:
  /// **'worked {when}'**
  String routing_lastWorked(String when);

  /// No description provided for @routing_neverWorked.
  ///
  /// In en, this message translates to:
  /// **'never confirmed'**
  String get routing_neverWorked;

  /// No description provided for @routing_deliveryCounts.
  ///
  /// In en, this message translates to:
  /// **'{successes} delivered, {failures} failed'**
  String routing_deliveryCounts(int successes, int failures);

  /// No description provided for @routing_floodDelivery.
  ///
  /// In en, this message translates to:
  /// **'Flood delivery'**
  String get routing_floodDelivery;

  /// No description provided for @pathEditor_title.
  ///
  /// In en, this message translates to:
  /// **'Build Path'**
  String get pathEditor_title;

  /// No description provided for @pathEditor_hopCounter.
  ///
  /// In en, this message translates to:
  /// **'{count} of 64 hops'**
  String pathEditor_hopCounter(int count);

  /// No description provided for @pathEditor_noHops.
  ///
  /// In en, this message translates to:
  /// **'No hops yet. Tap repeaters below to add them in order, or save with no hops to send direct.'**
  String get pathEditor_noHops;

  /// No description provided for @pathEditor_addHops.
  ///
  /// In en, this message translates to:
  /// **'Add hops in order'**
  String get pathEditor_addHops;

  /// No description provided for @pathEditor_searchRepeaters.
  ///
  /// In en, this message translates to:
  /// **'Search name or hash'**
  String get pathEditor_searchRepeaters;

  /// No description provided for @pathEditor_advancedHex.
  ///
  /// In en, this message translates to:
  /// **'Advanced: raw hex path'**
  String get pathEditor_advancedHex;

  /// No description provided for @pathEditor_hexLabel.
  ///
  /// In en, this message translates to:
  /// **'Hex prefixes'**
  String get pathEditor_hexLabel;

  /// No description provided for @pathEditor_hexHelper.
  ///
  /// In en, this message translates to:
  /// **'{count} hex characters per hop, separated by commas'**
  String pathEditor_hexHelper(int count);

  /// No description provided for @pathEditor_invalidTokens.
  ///
  /// In en, this message translates to:
  /// **'Invalid: {tokens}'**
  String pathEditor_invalidTokens(String tokens);

  /// No description provided for @pathEditor_tooManyHops.
  ///
  /// In en, this message translates to:
  /// **'Maximum 64 hops'**
  String get pathEditor_tooManyHops;

  /// No description provided for @pathEditor_usePath.
  ///
  /// In en, this message translates to:
  /// **'Use this path'**
  String get pathEditor_usePath;

  /// No description provided for @pathEditor_removeHop.
  ///
  /// In en, this message translates to:
  /// **'Remove hop'**
  String get pathEditor_removeHop;

  /// No description provided for @pathEditor_unknownHop.
  ///
  /// In en, this message translates to:
  /// **'Unknown repeater'**
  String get pathEditor_unknownHop;

  /// No description provided for @chat_pathSavedLocally.
  ///
  /// In en, this message translates to:
  /// **'Saved locally. Connect to sync.'**
  String get chat_pathSavedLocally;

  /// No description provided for @chat_pathDeviceConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Device confirmed.'**
  String get chat_pathDeviceConfirmed;

  /// No description provided for @chat_pathDeviceNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Device not confirmed yet.'**
  String get chat_pathDeviceNotConfirmed;

  /// No description provided for @chat_type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get chat_type;

  /// No description provided for @chat_path.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get chat_path;

  /// No description provided for @chat_viewPathOnMap.
  ///
  /// In en, this message translates to:
  /// **'View path on map'**
  String get chat_viewPathOnMap;

  /// No description provided for @chat_publicKey.
  ///
  /// In en, this message translates to:
  /// **'Public Key'**
  String get chat_publicKey;

  /// No description provided for @chat_floodForced.
  ///
  /// In en, this message translates to:
  /// **'Flood (forced)'**
  String get chat_floodForced;

  /// No description provided for @chat_directForced.
  ///
  /// In en, this message translates to:
  /// **'Direct (forced)'**
  String get chat_directForced;

  /// No description provided for @chat_hopsForced.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{hop} other{hops}} (forced)'**
  String chat_hopsForced(int count);

  /// No description provided for @chat_floodAuto.
  ///
  /// In en, this message translates to:
  /// **'Flood (auto)'**
  String get chat_floodAuto;

  /// No description provided for @chat_direct.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get chat_direct;

  /// No description provided for @chat_poiShared.
  ///
  /// In en, this message translates to:
  /// **'POI Shared'**
  String get chat_poiShared;

  /// No description provided for @contactShare_headerOutgoing.
  ///
  /// In en, this message translates to:
  /// **'You shared a contact'**
  String get contactShare_headerOutgoing;

  /// No description provided for @contactShare_headerIncoming.
  ///
  /// In en, this message translates to:
  /// **'Shared a contact'**
  String get contactShare_headerIncoming;

  /// No description provided for @contactShare_add.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get contactShare_add;

  /// No description provided for @contactShare_adding.
  ///
  /// In en, this message translates to:
  /// **'Adding contact...'**
  String get contactShare_adding;

  /// No description provided for @contactShare_saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get contactShare_saved;

  /// No description provided for @contactShare_addAgain.
  ///
  /// In en, this message translates to:
  /// **'Add again'**
  String get contactShare_addAgain;

  /// No description provided for @contactShare_isYou.
  ///
  /// In en, this message translates to:
  /// **'This is you'**
  String get contactShare_isYou;

  /// No description provided for @contactShare_shareAction.
  ///
  /// In en, this message translates to:
  /// **'Share contact'**
  String get contactShare_shareAction;

  /// No description provided for @contactShare_pickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Share a contact'**
  String get contactShare_pickerTitle;

  /// No description provided for @contactShare_myContact.
  ///
  /// In en, this message translates to:
  /// **'My contact'**
  String get contactShare_myContact;

  /// No description provided for @contactShare_searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search contacts'**
  String get contactShare_searchHint;

  /// No description provided for @contactShare_noContacts.
  ///
  /// In en, this message translates to:
  /// **'No contacts found'**
  String get contactShare_noContacts;

  /// No description provided for @contactShare_preview.
  ///
  /// In en, this message translates to:
  /// **'Shared contact: {name}'**
  String contactShare_preview(String name);

  /// No description provided for @contactShare_notification.
  ///
  /// In en, this message translates to:
  /// **'Shared a contact: {name}'**
  String contactShare_notification(String name);

  /// No description provided for @chat_unread.
  ///
  /// In en, this message translates to:
  /// **'Unread: {count}'**
  String chat_unread(int count);

  /// No description provided for @chat_markAsUnread.
  ///
  /// In en, this message translates to:
  /// **'Mark as Unread'**
  String get chat_markAsUnread;

  /// No description provided for @chat_newMessages.
  ///
  /// In en, this message translates to:
  /// **'New messages'**
  String get chat_newMessages;

  /// No description provided for @chat_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get chat_today;

  /// No description provided for @chat_yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get chat_yesterday;

  /// No description provided for @chat_openLink.
  ///
  /// In en, this message translates to:
  /// **'Open Link?'**
  String get chat_openLink;

  /// No description provided for @chat_openLinkConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to open this link in your browser?'**
  String get chat_openLinkConfirmation;

  /// No description provided for @chat_open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get chat_open;

  /// No description provided for @chat_couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open link: {url}'**
  String chat_couldNotOpenLink(String url);

  /// No description provided for @chat_invalidLink.
  ///
  /// In en, this message translates to:
  /// **'Invalid link format'**
  String get chat_invalidLink;

  /// No description provided for @map_title.
  ///
  /// In en, this message translates to:
  /// **'Node Map'**
  String get map_title;

  /// No description provided for @map_searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search node name or ID'**
  String get map_searchHint;

  /// No description provided for @map_activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get map_activity;

  /// No description provided for @map_online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get map_online;

  /// No description provided for @map_recent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get map_recent;

  /// No description provided for @map_stale.
  ///
  /// In en, this message translates to:
  /// **'Stale'**
  String get map_stale;

  /// No description provided for @map_visible.
  ///
  /// In en, this message translates to:
  /// **'Visible'**
  String get map_visible;

  /// No description provided for @map_hidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get map_hidden;

  /// No description provided for @map_centerOnNode.
  ///
  /// In en, this message translates to:
  /// **'Center on node'**
  String get map_centerOnNode;

  /// No description provided for @map_centerOnMe.
  ///
  /// In en, this message translates to:
  /// **'Center on my location'**
  String get map_centerOnMe;

  /// No description provided for @map_details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get map_details;

  /// No description provided for @map_contactRemoved.
  ///
  /// In en, this message translates to:
  /// **'{name} removed from contacts'**
  String map_contactRemoved(String name);

  /// No description provided for @map_noGps.
  ///
  /// In en, this message translates to:
  /// **'No GPS'**
  String get map_noGps;

  /// No description provided for @map_noResults.
  ///
  /// In en, this message translates to:
  /// **'No matching nodes'**
  String get map_noResults;

  /// No description provided for @map_lineOfSight.
  ///
  /// In en, this message translates to:
  /// **'Line of Sight'**
  String get map_lineOfSight;

  /// No description provided for @map_losScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Line of Sight'**
  String get map_losScreenTitle;

  /// No description provided for @map_noNodesWithLocation.
  ///
  /// In en, this message translates to:
  /// **'No nodes with location data'**
  String get map_noNodesWithLocation;

  /// No description provided for @map_noNodesLocationHint.
  ///
  /// In en, this message translates to:
  /// **'No nodes with a recent location. Widen the time filter, or set your own location in Settings.'**
  String get map_noNodesLocationHint;

  /// No description provided for @map_nodesNeedGps.
  ///
  /// In en, this message translates to:
  /// **'Nodes need to share their GPS coordinates\nto appear on the map'**
  String get map_nodesNeedGps;

  /// No description provided for @map_nodesCount.
  ///
  /// In en, this message translates to:
  /// **'Nodes: {count}'**
  String map_nodesCount(int count);

  /// No description provided for @map_pinsCount.
  ///
  /// In en, this message translates to:
  /// **'Pins: {count}'**
  String map_pinsCount(int count);

  /// No description provided for @map_chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get map_chat;

  /// No description provided for @map_repeater.
  ///
  /// In en, this message translates to:
  /// **'Repeater'**
  String get map_repeater;

  /// No description provided for @map_room.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get map_room;

  /// No description provided for @map_sensor.
  ///
  /// In en, this message translates to:
  /// **'Sensor'**
  String get map_sensor;

  /// No description provided for @map_pinDm.
  ///
  /// In en, this message translates to:
  /// **'Pin (DM)'**
  String get map_pinDm;

  /// No description provided for @map_pinPrivate.
  ///
  /// In en, this message translates to:
  /// **'Pin (Private)'**
  String get map_pinPrivate;

  /// No description provided for @map_pinPublic.
  ///
  /// In en, this message translates to:
  /// **'Pin (Public)'**
  String get map_pinPublic;

  /// No description provided for @map_lastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last Seen'**
  String get map_lastSeen;

  /// No description provided for @map_from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get map_from;

  /// No description provided for @map_source.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get map_source;

  /// No description provided for @map_flags.
  ///
  /// In en, this message translates to:
  /// **'Flags'**
  String get map_flags;

  /// No description provided for @map_type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get map_type;

  /// No description provided for @map_path.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get map_path;

  /// No description provided for @map_location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get map_location;

  /// No description provided for @map_estLocation.
  ///
  /// In en, this message translates to:
  /// **'Est. Location'**
  String get map_estLocation;

  /// No description provided for @map_publicKey.
  ///
  /// In en, this message translates to:
  /// **'Public Key'**
  String get map_publicKey;

  /// No description provided for @map_publicKeyPrefixHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. ab12'**
  String get map_publicKeyPrefixHint;

  /// No description provided for @map_shareMarkerHere.
  ///
  /// In en, this message translates to:
  /// **'Share marker here'**
  String get map_shareMarkerHere;

  /// No description provided for @map_setAsMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Set as my location'**
  String get map_setAsMyLocation;

  /// No description provided for @map_pinLabel.
  ///
  /// In en, this message translates to:
  /// **'Pin label'**
  String get map_pinLabel;

  /// No description provided for @map_label.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get map_label;

  /// No description provided for @map_labelUpdateHint.
  ///
  /// In en, this message translates to:
  /// **'Using the same label as before will update the marker for MeshCore Open recipients.'**
  String get map_labelUpdateHint;

  /// No description provided for @map_pointOfInterest.
  ///
  /// In en, this message translates to:
  /// **'Point of interest'**
  String get map_pointOfInterest;

  /// No description provided for @map_sendToContact.
  ///
  /// In en, this message translates to:
  /// **'Send to contact'**
  String get map_sendToContact;

  /// No description provided for @map_sendToChannel.
  ///
  /// In en, this message translates to:
  /// **'Send to channel'**
  String get map_sendToChannel;

  /// No description provided for @map_noChannelsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No channels available'**
  String get map_noChannelsAvailable;

  /// No description provided for @map_publicLocationShare.
  ///
  /// In en, this message translates to:
  /// **'Public location share'**
  String get map_publicLocationShare;

  /// No description provided for @map_publicLocationShareConfirm.
  ///
  /// In en, this message translates to:
  /// **'You are about to share a location in {channelLabel}. This channel is public and anyone with the PSK can see it.'**
  String map_publicLocationShareConfirm(String channelLabel);

  /// No description provided for @map_connectToShareMarkers.
  ///
  /// In en, this message translates to:
  /// **'Connect to a device to share markers'**
  String get map_connectToShareMarkers;

  /// No description provided for @map_filterNodes.
  ///
  /// In en, this message translates to:
  /// **'Filter Nodes'**
  String get map_filterNodes;

  /// No description provided for @map_nodeTypes.
  ///
  /// In en, this message translates to:
  /// **'Node Types'**
  String get map_nodeTypes;

  /// No description provided for @map_chatNodes.
  ///
  /// In en, this message translates to:
  /// **'Chat Nodes'**
  String get map_chatNodes;

  /// No description provided for @map_repeaters.
  ///
  /// In en, this message translates to:
  /// **'Repeaters'**
  String get map_repeaters;

  /// No description provided for @map_otherNodes.
  ///
  /// In en, this message translates to:
  /// **'Other Nodes'**
  String get map_otherNodes;

  /// No description provided for @map_showOnlineLinks.
  ///
  /// In en, this message translates to:
  /// **'Show Online Map Connections'**
  String get map_showOnlineLinks;

  /// No description provided for @map_showOverlaps.
  ///
  /// In en, this message translates to:
  /// **'Repeater Key Overlaps'**
  String get map_showOverlaps;

  /// No description provided for @map_keyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Key Prefix'**
  String get map_keyPrefix;

  /// No description provided for @map_filterByKeyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Filter by key prefix'**
  String get map_filterByKeyPrefix;

  /// No description provided for @map_publicKeyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Public key prefix'**
  String get map_publicKeyPrefix;

  /// No description provided for @map_markers.
  ///
  /// In en, this message translates to:
  /// **'Markers'**
  String get map_markers;

  /// No description provided for @map_showSharedMarkers.
  ///
  /// In en, this message translates to:
  /// **'Show shared markers'**
  String get map_showSharedMarkers;

  /// No description provided for @map_showGuessedLocations.
  ///
  /// In en, this message translates to:
  /// **'Show guessed node locations'**
  String get map_showGuessedLocations;

  /// No description provided for @map_clusterNodes.
  ///
  /// In en, this message translates to:
  /// **'Group nearby nodes'**
  String get map_clusterNodes;

  /// No description provided for @map_groupChip.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get map_groupChip;

  /// No description provided for @map_clusterNodesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When zoomed out, show nearby nodes as one numbered circle'**
  String get map_clusterNodesSubtitle;

  /// No description provided for @map_showDiscoveryContacts.
  ///
  /// In en, this message translates to:
  /// **'Show Discovery Contacts'**
  String get map_showDiscoveryContacts;

  /// No description provided for @map_guessedLocation.
  ///
  /// In en, this message translates to:
  /// **'Guessed location'**
  String get map_guessedLocation;

  /// No description provided for @map_lastSeenTime.
  ///
  /// In en, this message translates to:
  /// **'Last Seen Time'**
  String get map_lastSeenTime;

  /// No description provided for @map_sharedPin.
  ///
  /// In en, this message translates to:
  /// **'Shared pin'**
  String get map_sharedPin;

  /// No description provided for @map_sharedAt.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get map_sharedAt;

  /// No description provided for @map_joinRoom.
  ///
  /// In en, this message translates to:
  /// **'Join Room'**
  String get map_joinRoom;

  /// No description provided for @map_manageRepeater.
  ///
  /// In en, this message translates to:
  /// **'Manage Repeater'**
  String get map_manageRepeater;

  /// No description provided for @map_manageServer.
  ///
  /// In en, this message translates to:
  /// **'Manage Server'**
  String get map_manageServer;

  /// No description provided for @map_tapToAdd.
  ///
  /// In en, this message translates to:
  /// **'Tap on nodes to add them to the path.'**
  String get map_tapToAdd;

  /// No description provided for @map_runTrace.
  ///
  /// In en, this message translates to:
  /// **'Run path trace'**
  String get map_runTrace;

  /// No description provided for @map_runTraceWithReturnPath.
  ///
  /// In en, this message translates to:
  /// **'Return back on the same path.'**
  String get map_runTraceWithReturnPath;

  /// No description provided for @map_removeLast.
  ///
  /// In en, this message translates to:
  /// **'Remove Last'**
  String get map_removeLast;

  /// No description provided for @map_pathTraceCancelled.
  ///
  /// In en, this message translates to:
  /// **'Path trace cancelled.'**
  String get map_pathTraceCancelled;

  /// No description provided for @map_pathTraceAddMoreHint.
  ///
  /// In en, this message translates to:
  /// **'Tap more nodes to add hops, choose how the trace returns, then tap Run path trace.'**
  String get map_pathTraceAddMoreHint;

  /// No description provided for @map_pathTraceModeRoundTrip.
  ///
  /// In en, this message translates to:
  /// **'Round trip'**
  String get map_pathTraceModeRoundTrip;

  /// No description provided for @map_pathTraceModeRoundTripHint.
  ///
  /// In en, this message translates to:
  /// **'The trace goes out through these hops and comes back the same way.'**
  String get map_pathTraceModeRoundTripHint;

  /// No description provided for @map_pathTraceModeAsEntered.
  ///
  /// In en, this message translates to:
  /// **'As entered'**
  String get map_pathTraceModeAsEntered;

  /// No description provided for @map_pathTraceModeAsEnteredHint.
  ///
  /// In en, this message translates to:
  /// **'The trace follows these hops exactly. Add the hops back to you yourself.'**
  String get map_pathTraceModeAsEnteredHint;

  /// No description provided for @map_pathTraceViewLast.
  ///
  /// In en, this message translates to:
  /// **'View last result'**
  String get map_pathTraceViewLast;

  /// No description provided for @manualTrace_menuItem.
  ///
  /// In en, this message translates to:
  /// **'Path trace by hashes'**
  String get manualTrace_menuItem;

  /// No description provided for @manualTrace_inputLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeater hashes'**
  String get manualTrace_inputLabel;

  /// No description provided for @manualTrace_helper.
  ///
  /// In en, this message translates to:
  /// **'Example: {example}. Separate with commas or spaces.'**
  String manualTrace_helper(String example);

  /// No description provided for @manualTrace_previewTitle.
  ///
  /// In en, this message translates to:
  /// **'Hops ({count})'**
  String manualTrace_previewTitle(int count);

  /// No description provided for @manualTrace_unknownNode.
  ///
  /// In en, this message translates to:
  /// **'Unknown node'**
  String get manualTrace_unknownNode;

  /// No description provided for @manualTrace_enterHashes.
  ///
  /// In en, this message translates to:
  /// **'Enter hashes'**
  String get manualTrace_enterHashes;

  /// No description provided for @manualTrace_run.
  ///
  /// In en, this message translates to:
  /// **'Run path trace'**
  String get manualTrace_run;

  /// No description provided for @manualTrace_notConnected.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to run a trace'**
  String get manualTrace_notConnected;

  /// No description provided for @manualTrace_errorInvalidHex.
  ///
  /// In en, this message translates to:
  /// **'Only hex characters (0-9, A-F) are allowed'**
  String get manualTrace_errorInvalidHex;

  /// No description provided for @manualTrace_errorOddLength.
  ///
  /// In en, this message translates to:
  /// **'Each hash needs an even number of hex characters, matching the hop size'**
  String get manualTrace_errorOddLength;

  /// No description provided for @manualTrace_errorMixedWidths.
  ///
  /// In en, this message translates to:
  /// **'All hashes must be the same length'**
  String get manualTrace_errorMixedWidths;

  /// No description provided for @manualTrace_errorUnsupportedWidth.
  ///
  /// In en, this message translates to:
  /// **'Hashes must be 1, 2 or 3 bytes (2, 4 or 6 hex characters)'**
  String get manualTrace_errorUnsupportedWidth;

  /// No description provided for @manualTrace_errorTooManyHops.
  ///
  /// In en, this message translates to:
  /// **'Path is too long (maximum {max} bytes)'**
  String manualTrace_errorTooManyHops(int max);

  /// No description provided for @manualTrace_errorTraceTooLong.
  ///
  /// In en, this message translates to:
  /// **'Too many hops to trace in one request. Remove some hops or choose As entered.'**
  String get manualTrace_errorTraceTooLong;

  /// No description provided for @mapCache_title.
  ///
  /// In en, this message translates to:
  /// **'Offline Map Cache'**
  String get mapCache_title;

  /// No description provided for @mapCache_selectAreaFirst.
  ///
  /// In en, this message translates to:
  /// **'Select an area to cache first'**
  String get mapCache_selectAreaFirst;

  /// No description provided for @mapCache_noTilesToDownload.
  ///
  /// In en, this message translates to:
  /// **'No tiles to download for this area'**
  String get mapCache_noTilesToDownload;

  /// No description provided for @mapCache_downloadTilesTitle.
  ///
  /// In en, this message translates to:
  /// **'Download tiles'**
  String get mapCache_downloadTilesTitle;

  /// No description provided for @mapCache_downloadTilesPrompt.
  ///
  /// In en, this message translates to:
  /// **'Download {count} tiles for offline use?'**
  String mapCache_downloadTilesPrompt(int count);

  /// No description provided for @mapCache_downloadAction.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get mapCache_downloadAction;

  /// No description provided for @mapCache_cachedTiles.
  ///
  /// In en, this message translates to:
  /// **'Cached {count} tiles'**
  String mapCache_cachedTiles(int count);

  /// No description provided for @mapCache_cachedTilesWithFailed.
  ///
  /// In en, this message translates to:
  /// **'Cached {downloaded} tiles ({failed} failed)'**
  String mapCache_cachedTilesWithFailed(int downloaded, int failed);

  /// No description provided for @mapCache_clearOfflineCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear offline cache'**
  String get mapCache_clearOfflineCacheTitle;

  /// No description provided for @mapCache_clearOfflineCachePrompt.
  ///
  /// In en, this message translates to:
  /// **'Remove all cached map tiles?'**
  String get mapCache_clearOfflineCachePrompt;

  /// No description provided for @mapCache_offlineCacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Offline cache cleared'**
  String get mapCache_offlineCacheCleared;

  /// No description provided for @mapCache_noAreaSelected.
  ///
  /// In en, this message translates to:
  /// **'No area selected'**
  String get mapCache_noAreaSelected;

  /// No description provided for @mapCache_cacheArea.
  ///
  /// In en, this message translates to:
  /// **'Cache Area'**
  String get mapCache_cacheArea;

  /// No description provided for @mapCache_useCurrentView.
  ///
  /// In en, this message translates to:
  /// **'Use Current View'**
  String get mapCache_useCurrentView;

  /// No description provided for @mapCache_zoomRange.
  ///
  /// In en, this message translates to:
  /// **'Zoom Range'**
  String get mapCache_zoomRange;

  /// No description provided for @mapCache_estimatedTiles.
  ///
  /// In en, this message translates to:
  /// **'Estimated tiles: {count}'**
  String mapCache_estimatedTiles(int count);

  /// No description provided for @mapCache_downloadedTiles.
  ///
  /// In en, this message translates to:
  /// **'Downloaded {completed} / {total}'**
  String mapCache_downloadedTiles(int completed, int total);

  /// No description provided for @mapCache_downloadTilesButton.
  ///
  /// In en, this message translates to:
  /// **'Download Tiles'**
  String get mapCache_downloadTilesButton;

  /// No description provided for @mapCache_clearCacheButton.
  ///
  /// In en, this message translates to:
  /// **'Clear Cache'**
  String get mapCache_clearCacheButton;

  /// No description provided for @mapCache_failedDownloads.
  ///
  /// In en, this message translates to:
  /// **'Failed downloads: {count}'**
  String mapCache_failedDownloads(int count);

  /// No description provided for @mapCache_cachedTilesLabel.
  ///
  /// In en, this message translates to:
  /// **'Cached tiles'**
  String get mapCache_cachedTilesLabel;

  /// No description provided for @mapCache_cachedTileSummaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Cached tile summary'**
  String get mapCache_cachedTileSummaryLabel;

  /// No description provided for @mapCache_bulkDownloadDisabledForSource.
  ///
  /// In en, this message translates to:
  /// **'Offline bulk downloads are disabled for {source}.'**
  String mapCache_bulkDownloadDisabledForSource(String source);

  /// No description provided for @mapCache_bulkDownloadDisabledInConfig.
  ///
  /// In en, this message translates to:
  /// **'Offline bulk downloads are disabled for {source} in this app configuration.'**
  String mapCache_bulkDownloadDisabledInConfig(String source);

  /// No description provided for @mapCache_summarySource.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String mapCache_summarySource(String source);

  /// No description provided for @mapCache_summaryCachedTilesForSource.
  ///
  /// In en, this message translates to:
  /// **'Cached tiles for source: {count}'**
  String mapCache_summaryCachedTilesForSource(int count);

  /// No description provided for @mapCache_summaryCachedInSelection.
  ///
  /// In en, this message translates to:
  /// **'Cached in selected area/zoom: {count}'**
  String mapCache_summaryCachedInSelection(int count);

  /// No description provided for @mapCache_summaryApproxCacheSize.
  ///
  /// In en, this message translates to:
  /// **'Approx cache size: {size}'**
  String mapCache_summaryApproxCacheSize(String size);

  /// No description provided for @mapCache_boundsLabel.
  ///
  /// In en, this message translates to:
  /// **'N {north}, S {south}, E {east}, W {west}'**
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  );

  /// No description provided for @time_justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get time_justNow;

  /// No description provided for @time_minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String time_minutesAgo(int minutes);

  /// No description provided for @time_hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String time_hoursAgo(int hours);

  /// No description provided for @time_daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String time_daysAgo(int days);

  /// No description provided for @time_hour.
  ///
  /// In en, this message translates to:
  /// **'hour'**
  String get time_hour;

  /// No description provided for @time_hours.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get time_hours;

  /// No description provided for @time_day.
  ///
  /// In en, this message translates to:
  /// **'day'**
  String get time_day;

  /// No description provided for @time_days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get time_days;

  /// No description provided for @time_week.
  ///
  /// In en, this message translates to:
  /// **'week'**
  String get time_week;

  /// No description provided for @time_weeks.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get time_weeks;

  /// No description provided for @time_month.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get time_month;

  /// No description provided for @time_months.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get time_months;

  /// No description provided for @time_minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get time_minutes;

  /// No description provided for @time_allTime.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get time_allTime;

  /// No description provided for @dialog_disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get dialog_disconnect;

  /// No description provided for @dialog_disconnectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to disconnect from this device?'**
  String get dialog_disconnectConfirm;

  /// No description provided for @login_repeaterLogin.
  ///
  /// In en, this message translates to:
  /// **'Repeater Login'**
  String get login_repeaterLogin;

  /// No description provided for @login_roomLogin.
  ///
  /// In en, this message translates to:
  /// **'Room Server Login'**
  String get login_roomLogin;

  /// No description provided for @login_password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get login_password;

  /// No description provided for @login_enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get login_enterPassword;

  /// No description provided for @login_showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get login_showPassword;

  /// No description provided for @login_hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get login_hidePassword;

  /// No description provided for @login_savePassword.
  ///
  /// In en, this message translates to:
  /// **'Save password'**
  String get login_savePassword;

  /// No description provided for @login_savePasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Password will be saved on this device'**
  String get login_savePasswordSubtitle;

  /// No description provided for @login_repeaterDescription.
  ///
  /// In en, this message translates to:
  /// **'The admin password unlocks settings and the CLI. A guest password (or blank) shows status only.'**
  String get login_repeaterDescription;

  /// No description provided for @login_roomDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the room password for guest or admin access.'**
  String get login_roomDescription;

  /// No description provided for @login_advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get login_advanced;

  /// No description provided for @login_routing.
  ///
  /// In en, this message translates to:
  /// **'Routing'**
  String get login_routing;

  /// No description provided for @login_routingMode.
  ///
  /// In en, this message translates to:
  /// **'Routing mode'**
  String get login_routingMode;

  /// No description provided for @login_autoUseSavedPath.
  ///
  /// In en, this message translates to:
  /// **'Auto (use saved path)'**
  String get login_autoUseSavedPath;

  /// No description provided for @login_forceFloodMode.
  ///
  /// In en, this message translates to:
  /// **'Force Flood Mode'**
  String get login_forceFloodMode;

  /// No description provided for @login_managePaths.
  ///
  /// In en, this message translates to:
  /// **'Manage Paths'**
  String get login_managePaths;

  /// No description provided for @login_login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login_login;

  /// No description provided for @login_attempt.
  ///
  /// In en, this message translates to:
  /// **'Attempt {current}/{max}'**
  String login_attempt(int current, int max);

  /// No description provided for @login_failed.
  ///
  /// In en, this message translates to:
  /// **'Login failed: {error}'**
  String login_failed(String error);

  /// No description provided for @login_failedMessage.
  ///
  /// In en, this message translates to:
  /// **'Login failed. Either the password is incorrect or the repeater is unreachable.'**
  String get login_failedMessage;

  /// No description provided for @common_reload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get common_reload;

  /// No description provided for @common_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get common_clear;

  /// Short confirm button that resets something (Reset Learning dialog)
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get common_reset;

  /// No description provided for @common_clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get common_clearSearch;

  /// No description provided for @path_currentPathLabel.
  ///
  /// In en, this message translates to:
  /// **'Current path'**
  String get path_currentPathLabel;

  /// No description provided for @path_noRepeatersFound.
  ///
  /// In en, this message translates to:
  /// **'No repeaters or room servers found.'**
  String get path_noRepeatersFound;

  /// No description provided for @repeater_management.
  ///
  /// In en, this message translates to:
  /// **'Repeater Management'**
  String get repeater_management;

  /// No description provided for @room_management.
  ///
  /// In en, this message translates to:
  /// **'Room Server Management'**
  String get room_management;

  /// No description provided for @repeater_guest.
  ///
  /// In en, this message translates to:
  /// **'Repeater Information'**
  String get repeater_guest;

  /// No description provided for @room_guest.
  ///
  /// In en, this message translates to:
  /// **'Room Server Information'**
  String get room_guest;

  /// No description provided for @repeater_managementTools.
  ///
  /// In en, this message translates to:
  /// **'Management Tools'**
  String get repeater_managementTools;

  /// No description provided for @repeater_guestTools.
  ///
  /// In en, this message translates to:
  /// **'Guest Tools'**
  String get repeater_guestTools;

  /// No description provided for @repeater_roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'ADMIN'**
  String get repeater_roleAdmin;

  /// No description provided for @repeater_roleGuest.
  ///
  /// In en, this message translates to:
  /// **'GUEST'**
  String get repeater_roleGuest;

  /// No description provided for @repeater_status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get repeater_status;

  /// No description provided for @repeater_statusSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View repeater status, stats, and neighbors'**
  String get repeater_statusSubtitle;

  /// No description provided for @repeater_telemetry.
  ///
  /// In en, this message translates to:
  /// **'Telemetry'**
  String get repeater_telemetry;

  /// No description provided for @repeater_telemetrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'View telemetry of sensors and system stats'**
  String get repeater_telemetrySubtitle;

  /// No description provided for @repeater_cli.
  ///
  /// In en, this message translates to:
  /// **'CLI'**
  String get repeater_cli;

  /// No description provided for @repeater_cliSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send commands to the repeater'**
  String get repeater_cliSubtitle;

  /// No description provided for @repeater_neighbors.
  ///
  /// In en, this message translates to:
  /// **'Neighbors'**
  String get repeater_neighbors;

  /// No description provided for @repeater_neighborsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View zero hop neighbors.'**
  String get repeater_neighborsSubtitle;

  /// No description provided for @repeater_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get repeater_settings;

  /// No description provided for @repeater_settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure repeater parameters'**
  String get repeater_settingsSubtitle;

  /// Repeater setting: auto sync device clock after successful login
  ///
  /// In en, this message translates to:
  /// **'Clock sync after login'**
  String get repeater_clockSyncAfterLogin;

  /// Repeater setting subtitle: describes the clock sync after login behavior
  ///
  /// In en, this message translates to:
  /// **'Default follows Repeaters and Rooms in App Settings. On and Off apply only to this repeater.'**
  String get repeater_clockSyncAfterLoginSubtitle;

  /// No description provided for @repeater_clockSyncDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get repeater_clockSyncDefault;

  /// No description provided for @repeater_clockSyncOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get repeater_clockSyncOn;

  /// No description provided for @repeater_clockSyncOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get repeater_clockSyncOff;

  /// No description provided for @repeater_statusTitle.
  ///
  /// In en, this message translates to:
  /// **'Repeater Status'**
  String get repeater_statusTitle;

  /// No description provided for @repeater_routingMode.
  ///
  /// In en, this message translates to:
  /// **'Routing mode'**
  String get repeater_routingMode;

  /// No description provided for @repeater_refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get repeater_refresh;

  /// No description provided for @repeater_statusRequestTimeout.
  ///
  /// In en, this message translates to:
  /// **'Status request timed out.'**
  String get repeater_statusRequestTimeout;

  /// No description provided for @repeater_errorLoadingStatus.
  ///
  /// In en, this message translates to:
  /// **'Error loading status: {error}'**
  String repeater_errorLoadingStatus(String error);

  /// No description provided for @repeater_systemInformation.
  ///
  /// In en, this message translates to:
  /// **'System Information'**
  String get repeater_systemInformation;

  /// No description provided for @repeater_battery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get repeater_battery;

  /// No description provided for @repeater_clockAtLogin.
  ///
  /// In en, this message translates to:
  /// **'Clock (at login)'**
  String get repeater_clockAtLogin;

  /// No description provided for @repeater_uptime.
  ///
  /// In en, this message translates to:
  /// **'Uptime'**
  String get repeater_uptime;

  /// No description provided for @repeater_queueLength.
  ///
  /// In en, this message translates to:
  /// **'Queue Length'**
  String get repeater_queueLength;

  /// No description provided for @repeater_debugFlags.
  ///
  /// In en, this message translates to:
  /// **'Debug Flags'**
  String get repeater_debugFlags;

  /// No description provided for @repeater_radioStatistics.
  ///
  /// In en, this message translates to:
  /// **'Radio Statistics'**
  String get repeater_radioStatistics;

  /// No description provided for @repeater_lastRssi.
  ///
  /// In en, this message translates to:
  /// **'Last RSSI'**
  String get repeater_lastRssi;

  /// No description provided for @repeater_lastSnr.
  ///
  /// In en, this message translates to:
  /// **'Last SNR'**
  String get repeater_lastSnr;

  /// No description provided for @repeater_noiseFloor.
  ///
  /// In en, this message translates to:
  /// **'Noise Floor'**
  String get repeater_noiseFloor;

  /// No description provided for @repeater_txAirtime.
  ///
  /// In en, this message translates to:
  /// **'TX Airtime'**
  String get repeater_txAirtime;

  /// No description provided for @repeater_rxAirtime.
  ///
  /// In en, this message translates to:
  /// **'RX Airtime'**
  String get repeater_rxAirtime;

  /// No description provided for @repeater_chanUtil.
  ///
  /// In en, this message translates to:
  /// **'Channel Utilization'**
  String get repeater_chanUtil;

  /// No description provided for @repeater_packetStatistics.
  ///
  /// In en, this message translates to:
  /// **'Packet Statistics'**
  String get repeater_packetStatistics;

  /// No description provided for @repeater_sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get repeater_sent;

  /// No description provided for @repeater_received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get repeater_received;

  /// No description provided for @repeater_duplicates.
  ///
  /// In en, this message translates to:
  /// **'Duplicates'**
  String get repeater_duplicates;

  /// No description provided for @repeater_daysHoursMinsSecs.
  ///
  /// In en, this message translates to:
  /// **'{days} days {hours}h {minutes}m {seconds}s'**
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  );

  /// No description provided for @repeater_hoursMinsSecs.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m {seconds}s'**
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds);

  /// No description provided for @repeater_packetTxTotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {total}, Flood: {flood}, Direct: {direct}'**
  String repeater_packetTxTotal(int total, String flood, String direct);

  /// No description provided for @repeater_packetRxTotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {total}, Flood: {flood}, Direct: {direct}'**
  String repeater_packetRxTotal(int total, String flood, String direct);

  /// No description provided for @repeater_duplicatesFloodDirect.
  ///
  /// In en, this message translates to:
  /// **'Flood: {flood}, Direct: {direct}'**
  String repeater_duplicatesFloodDirect(String flood, String direct);

  /// No description provided for @repeater_duplicatesTotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {total}'**
  String repeater_duplicatesTotal(int total);

  /// No description provided for @repeater_settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Repeater Settings'**
  String get repeater_settingsTitle;

  /// No description provided for @repeater_basicSettings.
  ///
  /// In en, this message translates to:
  /// **'Basic Settings'**
  String get repeater_basicSettings;

  /// No description provided for @repeater_repeaterName.
  ///
  /// In en, this message translates to:
  /// **'Repeater Name'**
  String get repeater_repeaterName;

  /// No description provided for @repeater_repeaterNameHelper.
  ///
  /// In en, this message translates to:
  /// **'Display name for this repeater'**
  String get repeater_repeaterNameHelper;

  /// No description provided for @repeater_adminPassword.
  ///
  /// In en, this message translates to:
  /// **'Admin Password'**
  String get repeater_adminPassword;

  /// No description provided for @repeater_adminPasswordHelper.
  ///
  /// In en, this message translates to:
  /// **'Full access password'**
  String get repeater_adminPasswordHelper;

  /// No description provided for @repeater_guestPassword.
  ///
  /// In en, this message translates to:
  /// **'Guest Password'**
  String get repeater_guestPassword;

  /// No description provided for @repeater_guestPasswordHelper.
  ///
  /// In en, this message translates to:
  /// **'Read-only access password'**
  String get repeater_guestPasswordHelper;

  /// No description provided for @repeater_radioSettings.
  ///
  /// In en, this message translates to:
  /// **'Radio Settings'**
  String get repeater_radioSettings;

  /// No description provided for @repeater_frequencyMhz.
  ///
  /// In en, this message translates to:
  /// **'Frequency (MHz)'**
  String get repeater_frequencyMhz;

  /// No description provided for @repeater_frequencyHelper.
  ///
  /// In en, this message translates to:
  /// **'300-2500 MHz'**
  String get repeater_frequencyHelper;

  /// No description provided for @repeater_txPower.
  ///
  /// In en, this message translates to:
  /// **'TX Power'**
  String get repeater_txPower;

  /// No description provided for @repeater_txPowerHelper.
  ///
  /// In en, this message translates to:
  /// **'1-30 dBm'**
  String get repeater_txPowerHelper;

  /// No description provided for @repeater_bandwidth.
  ///
  /// In en, this message translates to:
  /// **'Bandwidth'**
  String get repeater_bandwidth;

  /// No description provided for @repeater_spreadingFactor.
  ///
  /// In en, this message translates to:
  /// **'Spreading Factor'**
  String get repeater_spreadingFactor;

  /// No description provided for @repeater_codingRate.
  ///
  /// In en, this message translates to:
  /// **'Coding Rate'**
  String get repeater_codingRate;

  /// No description provided for @repeater_locationSettings.
  ///
  /// In en, this message translates to:
  /// **'Location Settings'**
  String get repeater_locationSettings;

  /// No description provided for @repeater_latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get repeater_latitude;

  /// No description provided for @repeater_latitudeHelper.
  ///
  /// In en, this message translates to:
  /// **'Decimal degrees (e.g., 37.7749)'**
  String get repeater_latitudeHelper;

  /// No description provided for @repeater_longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get repeater_longitude;

  /// No description provided for @repeater_longitudeHelper.
  ///
  /// In en, this message translates to:
  /// **'Decimal degrees (e.g., -122.4194)'**
  String get repeater_longitudeHelper;

  /// No description provided for @repeater_features.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get repeater_features;

  /// No description provided for @repeater_packetForwarding.
  ///
  /// In en, this message translates to:
  /// **'Packet Forwarding'**
  String get repeater_packetForwarding;

  /// No description provided for @repeater_packetForwardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable repeater to forward packets'**
  String get repeater_packetForwardingSubtitle;

  /// No description provided for @repeater_guestAccess.
  ///
  /// In en, this message translates to:
  /// **'Guest Access'**
  String get repeater_guestAccess;

  /// No description provided for @repeater_guestAccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow read-only guest access'**
  String get repeater_guestAccessSubtitle;

  /// No description provided for @repeater_privacyMode.
  ///
  /// In en, this message translates to:
  /// **'Privacy Mode'**
  String get repeater_privacyMode;

  /// No description provided for @repeater_privacyModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hide name/location in advertisements'**
  String get repeater_privacyModeSubtitle;

  /// No description provided for @repeater_advertisementSettings.
  ///
  /// In en, this message translates to:
  /// **'Advertisement Settings'**
  String get repeater_advertisementSettings;

  /// No description provided for @repeater_localAdvertInterval.
  ///
  /// In en, this message translates to:
  /// **'Local Advertisement Interval'**
  String get repeater_localAdvertInterval;

  /// No description provided for @repeater_localAdvertIntervalMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String repeater_localAdvertIntervalMinutes(int minutes);

  /// No description provided for @repeater_floodAdvertInterval.
  ///
  /// In en, this message translates to:
  /// **'Flood Advertisement Interval'**
  String get repeater_floodAdvertInterval;

  /// No description provided for @repeater_floodAdvertIntervalHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} hours'**
  String repeater_floodAdvertIntervalHours(int hours);

  /// No description provided for @repeater_encryptedAdvertInterval.
  ///
  /// In en, this message translates to:
  /// **'Encrypted Advertisement Interval'**
  String get repeater_encryptedAdvertInterval;

  /// No description provided for @repeater_dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get repeater_dangerZone;

  /// No description provided for @repeater_rebootRepeater.
  ///
  /// In en, this message translates to:
  /// **'Reboot Repeater'**
  String get repeater_rebootRepeater;

  /// No description provided for @repeater_rebootRepeaterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restart the repeater device'**
  String get repeater_rebootRepeaterSubtitle;

  /// No description provided for @repeater_rebootRepeaterConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reboot this repeater?'**
  String get repeater_rebootRepeaterConfirm;

  /// No description provided for @repeater_regenerateIdentityKey.
  ///
  /// In en, this message translates to:
  /// **'Regenerate Identity Key'**
  String get repeater_regenerateIdentityKey;

  /// No description provided for @repeater_regenerateIdentityKeySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Generate new public/private key pair'**
  String get repeater_regenerateIdentityKeySubtitle;

  /// No description provided for @repeater_regenerateIdentityKeyConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will generate a new identity for the repeater. Continue?'**
  String get repeater_regenerateIdentityKeyConfirm;

  /// No description provided for @repeater_eraseFileSystem.
  ///
  /// In en, this message translates to:
  /// **'Erase File System'**
  String get repeater_eraseFileSystem;

  /// No description provided for @repeater_eraseFileSystemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Format the repeater file system'**
  String get repeater_eraseFileSystemSubtitle;

  /// No description provided for @repeater_eraseFileSystemConfirm.
  ///
  /// In en, this message translates to:
  /// **'WARNING: This will erase all data on the repeater. This cannot be undone!'**
  String get repeater_eraseFileSystemConfirm;

  /// No description provided for @repeater_eraseSerialOnly.
  ///
  /// In en, this message translates to:
  /// **'Erase is only available over serial console.'**
  String get repeater_eraseSerialOnly;

  /// No description provided for @repeater_commandSent.
  ///
  /// In en, this message translates to:
  /// **'Command sent: {command}'**
  String repeater_commandSent(String command);

  /// No description provided for @repeater_errorSendingCommand.
  ///
  /// In en, this message translates to:
  /// **'Error sending command: {error}'**
  String repeater_errorSendingCommand(String error);

  /// No description provided for @repeater_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get repeater_confirm;

  /// No description provided for @repeater_settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved successfully'**
  String get repeater_settingsSaved;

  /// No description provided for @repeater_rxGain.
  ///
  /// In en, this message translates to:
  /// **'Boosted RX gain'**
  String get repeater_rxGain;

  /// No description provided for @repeater_rxGainHelper.
  ///
  /// In en, this message translates to:
  /// **'Higher sensitivity, more current draw (SX1262/SX1268 only)'**
  String get repeater_rxGainHelper;

  /// No description provided for @repeater_multiAcks.
  ///
  /// In en, this message translates to:
  /// **'Multi-ACKs'**
  String get repeater_multiAcks;

  /// No description provided for @repeater_multiAcksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Acknowledge messages over multiple paths for better delivery'**
  String get repeater_multiAcksSubtitle;

  /// No description provided for @repeater_networkHealth.
  ///
  /// In en, this message translates to:
  /// **'Network health'**
  String get repeater_networkHealth;

  /// No description provided for @repeater_loopDetect.
  ///
  /// In en, this message translates to:
  /// **'Loop detection'**
  String get repeater_loopDetect;

  /// No description provided for @repeater_loopDetectHelper.
  ///
  /// In en, this message translates to:
  /// **'Drop flood packets that look like routing loops'**
  String get repeater_loopDetectHelper;

  /// No description provided for @repeater_loopDetectOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get repeater_loopDetectOff;

  /// No description provided for @repeater_loopDetectMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get repeater_loopDetectMinimal;

  /// No description provided for @repeater_loopDetectModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get repeater_loopDetectModerate;

  /// No description provided for @repeater_loopDetectStrict.
  ///
  /// In en, this message translates to:
  /// **'Strict'**
  String get repeater_loopDetectStrict;

  /// No description provided for @repeater_dutyCycle.
  ///
  /// In en, this message translates to:
  /// **'Duty cycle'**
  String get repeater_dutyCycle;

  /// No description provided for @repeater_dutyCycleHelper.
  ///
  /// In en, this message translates to:
  /// **'Maximum percentage of airtime'**
  String get repeater_dutyCycleHelper;

  /// No description provided for @repeater_dutyCyclePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String repeater_dutyCyclePercent(int percent);

  /// No description provided for @repeater_ownerInfo.
  ///
  /// In en, this message translates to:
  /// **'Operator info'**
  String get repeater_ownerInfo;

  /// No description provided for @repeater_ownerInfoHelper.
  ///
  /// In en, this message translates to:
  /// **'Public metadata for this repeater'**
  String get repeater_ownerInfoHelper;

  /// No description provided for @repeater_floodMax.
  ///
  /// In en, this message translates to:
  /// **'Flood max hops'**
  String get repeater_floodMax;

  /// No description provided for @repeater_floodMaxHelper.
  ///
  /// In en, this message translates to:
  /// **'Maximum hops a flood packet may travel (0-64)'**
  String get repeater_floodMaxHelper;

  /// No description provided for @repeater_advancedSettings.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get repeater_advancedSettings;

  /// No description provided for @repeater_advancedSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tuning knobs for experienced operators'**
  String get repeater_advancedSettingsSubtitle;

  /// No description provided for @repeater_pathHashMode.
  ///
  /// In en, this message translates to:
  /// **'ID hash size'**
  String get repeater_pathHashMode;

  /// No description provided for @repeater_pathHashModeHelper.
  ///
  /// In en, this message translates to:
  /// **'Size of this repeater\'s ID in the paths of adverts it sends: 1 byte (256 IDs, up to 64 hops), 2 bytes (65K IDs, up to 32 hops), 3 bytes (16M IDs, up to 21 hops). Does not affect forwarding; v1.14+ repeaters forward all sizes, but older firmware drops packets with 2- or 3-byte IDs.'**
  String get repeater_pathHashModeHelper;

  /// No description provided for @repeater_keySettings.
  ///
  /// In en, this message translates to:
  /// **'Change Identity Keys'**
  String get repeater_keySettings;

  /// No description provided for @repeater_keySettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Change the public/private keypair'**
  String get repeater_keySettingsSubtitle;

  /// No description provided for @repeater_prvKey.
  ///
  /// In en, this message translates to:
  /// **'Private key'**
  String get repeater_prvKey;

  /// No description provided for @repeater_prvKeyHelper.
  ///
  /// In en, this message translates to:
  /// **'A new private key for the repeater, a 128-character hex string.'**
  String get repeater_prvKeyHelper;

  /// No description provided for @repeater_generatePrvKey.
  ///
  /// In en, this message translates to:
  /// **'Generate a random keypair'**
  String get repeater_generatePrvKey;

  /// No description provided for @repeater_stopGeneratingPrvKey.
  ///
  /// In en, this message translates to:
  /// **'Interrupt search for keypair'**
  String get repeater_stopGeneratingPrvKey;

  /// No description provided for @repeater_pubKey.
  ///
  /// In en, this message translates to:
  /// **'Public key'**
  String get repeater_pubKey;

  /// No description provided for @repeater_pubKeyHelper.
  ///
  /// In en, this message translates to:
  /// **'This is the public key that goes with the generated private key. You can\'t set this directly.'**
  String get repeater_pubKeyHelper;

  /// No description provided for @repeater_pubKeyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Desired prefix'**
  String get repeater_pubKeyPrefix;

  /// No description provided for @repeater_pubKeyPrefixHelper.
  ///
  /// In en, this message translates to:
  /// **'Find a public key that starts with these hex digits. Expected tries needed: {tries}.'**
  String repeater_pubKeyPrefixHelper(int tries);

  /// No description provided for @repeater_txDelay.
  ///
  /// In en, this message translates to:
  /// **'Flood TX delay'**
  String get repeater_txDelay;

  /// No description provided for @repeater_txDelayHelper.
  ///
  /// In en, this message translates to:
  /// **'Retransmit spacing for flood traffic, as a multiplier of the packet\'s airtime (0-2, default 0.5). Higher = fewer collisions but slower delivery.'**
  String get repeater_txDelayHelper;

  /// No description provided for @repeater_directTxDelay.
  ///
  /// In en, this message translates to:
  /// **'Direct TX delay'**
  String get repeater_directTxDelay;

  /// No description provided for @repeater_directTxDelayHelper.
  ///
  /// In en, this message translates to:
  /// **'Retransmit spacing for direct (non-flood) traffic, as a multiplier of the packet\'s airtime (0-2, default 0.3).'**
  String get repeater_directTxDelayHelper;

  /// No description provided for @repeater_intThresh.
  ///
  /// In en, this message translates to:
  /// **'Interference threshold'**
  String get repeater_intThresh;

  /// No description provided for @repeater_intThreshHelper.
  ///
  /// In en, this message translates to:
  /// **'Threshold passed to the radio\'s noise-floor calibration so it rejects interference above this level. 0 disables — only raise if you see RX errors in a noisy band.'**
  String get repeater_intThreshHelper;

  /// No description provided for @repeater_agcResetInterval.
  ///
  /// In en, this message translates to:
  /// **'AGC reset interval'**
  String get repeater_agcResetInterval;

  /// No description provided for @repeater_agcResetIntervalHelper.
  ///
  /// In en, this message translates to:
  /// **'How often to reset the radio\'s automatic gain control to recover from a stuck gain state. Seconds, snapped down to a multiple of 4. 0 disables periodic resets.'**
  String get repeater_agcResetIntervalHelper;

  /// No description provided for @repeater_actionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get repeater_actionsTitle;

  /// No description provided for @repeater_sendAdvert.
  ///
  /// In en, this message translates to:
  /// **'Send flood advert'**
  String get repeater_sendAdvert;

  /// No description provided for @repeater_sendAdvertSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Broadcast a flood advert through the network'**
  String get repeater_sendAdvertSubtitle;

  /// No description provided for @repeater_sendAdvertZeroHop.
  ///
  /// In en, this message translates to:
  /// **'Send zero-hop advert'**
  String get repeater_sendAdvertZeroHop;

  /// No description provided for @repeater_sendAdvertZeroHopSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Broadcast a one-hop advert (no relays)'**
  String get repeater_sendAdvertZeroHopSubtitle;

  /// No description provided for @repeater_clockSync.
  ///
  /// In en, this message translates to:
  /// **'Sync clock now'**
  String get repeater_clockSync;

  /// No description provided for @repeater_clockSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Push your phone\'s time to the repeater'**
  String get repeater_clockSyncSubtitle;

  /// No description provided for @repeater_actionSucceeded.
  ///
  /// In en, this message translates to:
  /// **'{action} succeeded'**
  String repeater_actionSucceeded(String action);

  /// No description provided for @repeater_actionFailed.
  ///
  /// In en, this message translates to:
  /// **'{action} failed: {error}'**
  String repeater_actionFailed(String action, String error);

  /// No description provided for @repeater_settingsSavedRebootNeeded.
  ///
  /// In en, this message translates to:
  /// **'Settings saved — reboot the repeater to apply'**
  String get repeater_settingsSavedRebootNeeded;

  /// No description provided for @repeater_settingsPartialFailure.
  ///
  /// In en, this message translates to:
  /// **'Some settings failed: {failures}'**
  String repeater_settingsPartialFailure(String failures);

  /// No description provided for @repeater_errorSavingSettings.
  ///
  /// In en, this message translates to:
  /// **'Error saving settings: {error}'**
  String repeater_errorSavingSettings(String error);

  /// No description provided for @repeater_refreshRadioSettings.
  ///
  /// In en, this message translates to:
  /// **'Refresh Radio Settings'**
  String get repeater_refreshRadioSettings;

  /// No description provided for @repeater_refreshPrivacyMode.
  ///
  /// In en, this message translates to:
  /// **'Refresh Privacy Mode'**
  String get repeater_refreshPrivacyMode;

  /// No description provided for @repeater_refreshAll.
  ///
  /// In en, this message translates to:
  /// **'Refresh all'**
  String get repeater_refreshAll;

  /// No description provided for @repeater_settingsNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'Settings haven\'t been loaded from this repeater yet.'**
  String get repeater_settingsNotLoaded;

  /// No description provided for @repeater_settingsLoadIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some settings could not be loaded. Use the refresh buttons to retry.'**
  String get repeater_settingsLoadIncomplete;

  /// No description provided for @repeater_refreshed.
  ///
  /// In en, this message translates to:
  /// **'{label} refreshed'**
  String repeater_refreshed(String label);

  /// No description provided for @repeater_errorRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Error refreshing {label}'**
  String repeater_errorRefreshing(String label);

  /// No description provided for @repeater_cliTitle.
  ///
  /// In en, this message translates to:
  /// **'Repeater CLI'**
  String get repeater_cliTitle;

  /// No description provided for @repeater_debugNextCommand.
  ///
  /// In en, this message translates to:
  /// **'Debug Next Command'**
  String get repeater_debugNextCommand;

  /// No description provided for @repeater_commandHelp.
  ///
  /// In en, this message translates to:
  /// **'Command Help'**
  String get repeater_commandHelp;

  /// No description provided for @repeater_clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get repeater_clearHistory;

  /// No description provided for @repeater_noCommandsSent.
  ///
  /// In en, this message translates to:
  /// **'No commands sent yet'**
  String get repeater_noCommandsSent;

  /// No description provided for @repeater_typeCommandOrUseQuick.
  ///
  /// In en, this message translates to:
  /// **'Type a command below or use quick commands'**
  String get repeater_typeCommandOrUseQuick;

  /// No description provided for @repeater_enterCommandHint.
  ///
  /// In en, this message translates to:
  /// **'Enter command...'**
  String get repeater_enterCommandHint;

  /// No description provided for @repeater_previousCommand.
  ///
  /// In en, this message translates to:
  /// **'Previous command'**
  String get repeater_previousCommand;

  /// No description provided for @repeater_nextCommand.
  ///
  /// In en, this message translates to:
  /// **'Next command'**
  String get repeater_nextCommand;

  /// No description provided for @repeater_enterCommandFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter a command first'**
  String get repeater_enterCommandFirst;

  /// No description provided for @repeater_cliCommandFrameTitle.
  ///
  /// In en, this message translates to:
  /// **'CLI Command Frame'**
  String get repeater_cliCommandFrameTitle;

  /// No description provided for @repeater_cliCommandError.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String repeater_cliCommandError(String error);

  /// No description provided for @repeater_cliQuickGetName.
  ///
  /// In en, this message translates to:
  /// **'Get Name'**
  String get repeater_cliQuickGetName;

  /// No description provided for @repeater_cliQuickGetRadio.
  ///
  /// In en, this message translates to:
  /// **'Get Radio'**
  String get repeater_cliQuickGetRadio;

  /// No description provided for @repeater_cliQuickGetTx.
  ///
  /// In en, this message translates to:
  /// **'Get TX'**
  String get repeater_cliQuickGetTx;

  /// No description provided for @repeater_cliQuickNeighbors.
  ///
  /// In en, this message translates to:
  /// **'Neighbors'**
  String get repeater_cliQuickNeighbors;

  /// No description provided for @repeater_cliQuickVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get repeater_cliQuickVersion;

  /// No description provided for @repeater_cliQuickAdvertise.
  ///
  /// In en, this message translates to:
  /// **'Advertise'**
  String get repeater_cliQuickAdvertise;

  /// No description provided for @repeater_cliQuickClock.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get repeater_cliQuickClock;

  /// No description provided for @repeater_cliQuickClockSync.
  ///
  /// In en, this message translates to:
  /// **'Clock Sync'**
  String get repeater_cliQuickClockSync;

  /// No description provided for @repeater_cliQuickDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Discover Neighbors'**
  String get repeater_cliQuickDiscovery;

  /// No description provided for @repeater_cliHelpAdvert.
  ///
  /// In en, this message translates to:
  /// **'Sends an advertisement packet'**
  String get repeater_cliHelpAdvert;

  /// No description provided for @repeater_cliHelpReboot.
  ///
  /// In en, this message translates to:
  /// **'Reboots the device. (note, you\'ll prob get \'Timeout\' which is normal)'**
  String get repeater_cliHelpReboot;

  /// No description provided for @repeater_cliHelpClock.
  ///
  /// In en, this message translates to:
  /// **'Displays current time per device\'s clock.'**
  String get repeater_cliHelpClock;

  /// No description provided for @repeater_cliHelpPassword.
  ///
  /// In en, this message translates to:
  /// **'Sets a new admin password for the device.'**
  String get repeater_cliHelpPassword;

  /// No description provided for @repeater_cliHelpVersion.
  ///
  /// In en, this message translates to:
  /// **'Shows the device version and firmware build date.'**
  String get repeater_cliHelpVersion;

  /// No description provided for @repeater_cliHelpClearStats.
  ///
  /// In en, this message translates to:
  /// **'Resets various stats counters to zero.'**
  String get repeater_cliHelpClearStats;

  /// No description provided for @repeater_cliHelpSetAf.
  ///
  /// In en, this message translates to:
  /// **'Sets the air-time-factor.'**
  String get repeater_cliHelpSetAf;

  /// No description provided for @repeater_cliHelpSetTx.
  ///
  /// In en, this message translates to:
  /// **'Sets LoRa transmit power in dBm. (reboot to apply)'**
  String get repeater_cliHelpSetTx;

  /// No description provided for @repeater_cliHelpSetRepeat.
  ///
  /// In en, this message translates to:
  /// **'Enables or disables the repeater role for this node.'**
  String get repeater_cliHelpSetRepeat;

  /// No description provided for @repeater_cliHelpSetAllowReadOnly.
  ///
  /// In en, this message translates to:
  /// **'(Room server) If \'on\', allows login without the room password. Read-only, can\'t post to the room.'**
  String get repeater_cliHelpSetAllowReadOnly;

  /// No description provided for @repeater_cliHelpSetFloodMax.
  ///
  /// In en, this message translates to:
  /// **'Sets the maximum number of hops of inbound flood packet (if >= max, packet is not forwarded)'**
  String get repeater_cliHelpSetFloodMax;

  /// No description provided for @repeater_cliHelpSetIntThresh.
  ///
  /// In en, this message translates to:
  /// **'Sets the Interference Threshold (in DB). Default is 14. Set to 0 to disable channel interference detection.'**
  String get repeater_cliHelpSetIntThresh;

  /// No description provided for @repeater_cliHelpSetAgcResetInterval.
  ///
  /// In en, this message translates to:
  /// **'Sets the interval to reset the Auto Gain Controller. Set to 0 to disable.'**
  String get repeater_cliHelpSetAgcResetInterval;

  /// No description provided for @repeater_cliHelpSetMultiAcks.
  ///
  /// In en, this message translates to:
  /// **'Enables or disables the \'double ACKs\' feature.'**
  String get repeater_cliHelpSetMultiAcks;

  /// No description provided for @repeater_cliHelpSetAdvertInterval.
  ///
  /// In en, this message translates to:
  /// **'Sets the timer interval in minutes to send a local (zero-hop) advertisement packet. Set to 0 to disable.'**
  String get repeater_cliHelpSetAdvertInterval;

  /// No description provided for @repeater_cliHelpSetFloodAdvertInterval.
  ///
  /// In en, this message translates to:
  /// **'Sets the timer interval in hours to send a flood advertisement packet. Set to 0 to disable.'**
  String get repeater_cliHelpSetFloodAdvertInterval;

  /// No description provided for @repeater_cliHelpSetGuestPassword.
  ///
  /// In en, this message translates to:
  /// **'Sets/updates the guest password. (for repeaters, guest logins can send the \"Get Stats\" request)'**
  String get repeater_cliHelpSetGuestPassword;

  /// No description provided for @repeater_cliHelpSetName.
  ///
  /// In en, this message translates to:
  /// **'Sets the advertisement name.'**
  String get repeater_cliHelpSetName;

  /// No description provided for @repeater_cliHelpSetLat.
  ///
  /// In en, this message translates to:
  /// **'Sets the advertisement map latitude. (decimal degrees)'**
  String get repeater_cliHelpSetLat;

  /// No description provided for @repeater_cliHelpSetLon.
  ///
  /// In en, this message translates to:
  /// **'Sets the advertisement map longitude. (decimal degrees)'**
  String get repeater_cliHelpSetLon;

  /// No description provided for @repeater_cliHelpSetRadio.
  ///
  /// In en, this message translates to:
  /// **'Sets completely new radio params, and saves to preferences. Requires a \"reboot\" command to apply.'**
  String get repeater_cliHelpSetRadio;

  /// No description provided for @repeater_cliHelpSetRxDelay.
  ///
  /// In en, this message translates to:
  /// **'Sets (experimental) base (must be > 1 for effect) for applying slight delay to received packets, based on signal strength/score. Set to 0 to disable.'**
  String get repeater_cliHelpSetRxDelay;

  /// No description provided for @repeater_cliHelpSetTxDelay.
  ///
  /// In en, this message translates to:
  /// **'Sets a factor multiplied with time-on-air for a flood-mode packet and with a randomized slot system, to delay its forwarding. (to decrease likelihood of collisions)'**
  String get repeater_cliHelpSetTxDelay;

  /// No description provided for @repeater_cliHelpSetDirectTxDelay.
  ///
  /// In en, this message translates to:
  /// **'Same as txdelay, but for applying a random delay to the forwarding of direct-mode packets.'**
  String get repeater_cliHelpSetDirectTxDelay;

  /// No description provided for @repeater_cliHelpSetBridgeEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable/Disable bridge.'**
  String get repeater_cliHelpSetBridgeEnabled;

  /// No description provided for @repeater_cliHelpSetBridgeDelay.
  ///
  /// In en, this message translates to:
  /// **'Set delay before retransmitting packets.'**
  String get repeater_cliHelpSetBridgeDelay;

  /// No description provided for @repeater_cliHelpSetBridgeSource.
  ///
  /// In en, this message translates to:
  /// **'Choose wether the bridge will retransmit received packets or transmitted packets.'**
  String get repeater_cliHelpSetBridgeSource;

  /// No description provided for @repeater_cliHelpSetBridgeBaud.
  ///
  /// In en, this message translates to:
  /// **'Set serial link baudrate for rs232 bridges.'**
  String get repeater_cliHelpSetBridgeBaud;

  /// No description provided for @repeater_cliHelpSetBridgeSecret.
  ///
  /// In en, this message translates to:
  /// **'Set bridge secret for espnow bridges.'**
  String get repeater_cliHelpSetBridgeSecret;

  /// No description provided for @repeater_cliHelpSetAdcMultiplier.
  ///
  /// In en, this message translates to:
  /// **'Sets custom factor to adjust reported battery voltage (only supported on select boards).'**
  String get repeater_cliHelpSetAdcMultiplier;

  /// No description provided for @repeater_cliHelpTempRadio.
  ///
  /// In en, this message translates to:
  /// **'Sets temporary radio params for the given number of minutes, reverting to original radio params afterward. (does NOT save to preferences).'**
  String get repeater_cliHelpTempRadio;

  /// No description provided for @repeater_cliHelpSetPerm.
  ///
  /// In en, this message translates to:
  /// **'Modifies the ACL. Removes matching entry (by pubkey prefix) if \"permissions\" is zero. Adds new entry if pubkey-hex is full length and is not currently in ACL. Updates entry by matching pubkey prefix. Permission bits vary per firmware role, but low 2 bits are: 0 (Guest), 1 (Read only), 2 (Read write), 3 (Admin)'**
  String get repeater_cliHelpSetPerm;

  /// No description provided for @repeater_cliHelpGetBridgeType.
  ///
  /// In en, this message translates to:
  /// **'Gets bridge type none, rs232, espnow'**
  String get repeater_cliHelpGetBridgeType;

  /// No description provided for @repeater_cliHelpLogStart.
  ///
  /// In en, this message translates to:
  /// **'Starts packet logging to file system.'**
  String get repeater_cliHelpLogStart;

  /// No description provided for @repeater_cliHelpLogStop.
  ///
  /// In en, this message translates to:
  /// **'Stops packet logging to file system.'**
  String get repeater_cliHelpLogStop;

  /// No description provided for @repeater_cliHelpLogErase.
  ///
  /// In en, this message translates to:
  /// **'Erases the packet logs from file system.'**
  String get repeater_cliHelpLogErase;

  /// No description provided for @repeater_cliHelpNeighbors.
  ///
  /// In en, this message translates to:
  /// **'Shows a list of other repeater nodes heard via zero-hop adverts. Each line is id-prefix-hex:timestamp:snr-times-4'**
  String get repeater_cliHelpNeighbors;

  /// No description provided for @repeater_cliHelpNeighborRemove.
  ///
  /// In en, this message translates to:
  /// **'Removes first matching entry (by pubkey prefix (hex)), from neighbors list.'**
  String get repeater_cliHelpNeighborRemove;

  /// No description provided for @repeater_cliHelpRegion.
  ///
  /// In en, this message translates to:
  /// **'(serial only) Lists all defined regions and current flood permissions.'**
  String get repeater_cliHelpRegion;

  /// No description provided for @repeater_cliHelpRegionLoad.
  ///
  /// In en, this message translates to:
  /// **'NOTE: this is a special multi-command invocation. Each subsequent command is a region name (indented with spaces to indicate parent hierarchy, with one space at minimum). Terminated by sending a blank line/command.'**
  String get repeater_cliHelpRegionLoad;

  /// No description provided for @repeater_cliHelpRegionGet.
  ///
  /// In en, this message translates to:
  /// **'Searches for region with given name prefix (or \"*\" for the global scope). Replies with \"-> region-name (parent-name) \'F\'\"'**
  String get repeater_cliHelpRegionGet;

  /// No description provided for @repeater_cliHelpRegionPut.
  ///
  /// In en, this message translates to:
  /// **'Adds or updates a region definition with given name.'**
  String get repeater_cliHelpRegionPut;

  /// No description provided for @repeater_cliHelpRegionRemove.
  ///
  /// In en, this message translates to:
  /// **'Removes a region definition with given name. (must match exactly, and have no child regions)'**
  String get repeater_cliHelpRegionRemove;

  /// No description provided for @repeater_cliHelpRegionAllowf.
  ///
  /// In en, this message translates to:
  /// **'Sets the \'F\'lood permission for the given region. (\'*\' for the global/legacy scope)'**
  String get repeater_cliHelpRegionAllowf;

  /// No description provided for @repeater_cliHelpRegionDenyf.
  ///
  /// In en, this message translates to:
  /// **'Removes the \'F\'lood permission for the given region. (NOTE: at this stage NOT advised to use this on the global/legacy scope!!)'**
  String get repeater_cliHelpRegionDenyf;

  /// No description provided for @repeater_cliHelpRegionHome.
  ///
  /// In en, this message translates to:
  /// **'Replies with the current \'home\' region. (Note applied anywhere yet, reserved for future)'**
  String get repeater_cliHelpRegionHome;

  /// No description provided for @repeater_cliHelpRegionHomeSet.
  ///
  /// In en, this message translates to:
  /// **'Sets the \'home\' region.'**
  String get repeater_cliHelpRegionHomeSet;

  /// No description provided for @repeater_cliHelpRegionSave.
  ///
  /// In en, this message translates to:
  /// **'Persists the region list/map to storage.'**
  String get repeater_cliHelpRegionSave;

  /// No description provided for @repeater_cliHelpGps.
  ///
  /// In en, this message translates to:
  /// **'Gives status of gps. When gps is off, it replies only off, if on it replies with on, status, fix, sat count'**
  String get repeater_cliHelpGps;

  /// No description provided for @repeater_cliHelpGpsOnOff.
  ///
  /// In en, this message translates to:
  /// **'Toggles gps power state.'**
  String get repeater_cliHelpGpsOnOff;

  /// No description provided for @repeater_cliHelpGpsSync.
  ///
  /// In en, this message translates to:
  /// **'Syncs node time with gps clock.'**
  String get repeater_cliHelpGpsSync;

  /// No description provided for @repeater_cliHelpGpsSetLoc.
  ///
  /// In en, this message translates to:
  /// **'Sets node\'s position to gps coordinates and save preferences.'**
  String get repeater_cliHelpGpsSetLoc;

  /// No description provided for @repeater_cliHelpGpsAdvert.
  ///
  /// In en, this message translates to:
  /// **'Gives location advert configuration of the node:\n- none: don\'t include location in adverts\n- share: share gps location (from SensorManager)\n- prefs: advert the location stored in preferences'**
  String get repeater_cliHelpGpsAdvert;

  /// No description provided for @repeater_cliHelpGpsAdvertSet.
  ///
  /// In en, this message translates to:
  /// **'Sets location advert configuration.'**
  String get repeater_cliHelpGpsAdvertSet;

  /// No description provided for @repeater_commandsListTitle.
  ///
  /// In en, this message translates to:
  /// **'Commands List'**
  String get repeater_commandsListTitle;

  /// No description provided for @repeater_commandsListNote.
  ///
  /// In en, this message translates to:
  /// **'NOTE: for the various \"set ...\" commands, there is also a \"get ...\" command.'**
  String get repeater_commandsListNote;

  /// No description provided for @repeater_frequencyRangeHelper.
  ///
  /// In en, this message translates to:
  /// **'150-2500 MHz'**
  String get repeater_frequencyRangeHelper;

  /// No description provided for @repeater_frequencyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid frequency (150-2500 MHz)'**
  String get repeater_frequencyInvalid;

  /// No description provided for @repeater_txPowerRangeHelper.
  ///
  /// In en, this message translates to:
  /// **'-9 to 30 dBm'**
  String get repeater_txPowerRangeHelper;

  /// No description provided for @repeater_recvErrors.
  ///
  /// In en, this message translates to:
  /// **'Receive Errors'**
  String get repeater_recvErrors;

  /// No description provided for @room_postsStored.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get room_postsStored;

  /// No description provided for @room_postsPushed.
  ///
  /// In en, this message translates to:
  /// **'Posts Pushed'**
  String get room_postsPushed;

  /// No description provided for @repeater_cliRegionLoadActive.
  ///
  /// In en, this message translates to:
  /// **'Region load mode: send one region name per line, indented with spaces under its parent (add F after the name to allow flood). Lines get no reply. Send an empty line to finish, then \"region save\" to keep the result.'**
  String get repeater_cliRegionLoadActive;

  /// No description provided for @repeater_cliRegionLoadHint.
  ///
  /// In en, this message translates to:
  /// **'Region line, or empty to finish'**
  String get repeater_cliRegionLoadHint;

  /// No description provided for @repeater_cliRegionLoadEnd.
  ///
  /// In en, this message translates to:
  /// **'(end of region load)'**
  String get repeater_cliRegionLoadEnd;

  /// No description provided for @repeater_cliHelpRegionDef.
  ///
  /// In en, this message translates to:
  /// **'Defines a chain of regions in one command: each name is added under the previous one; \"name,parent\" adds the name, then continues under the given parent. Replies with the region list.'**
  String get repeater_cliHelpRegionDef;

  /// No description provided for @repeater_cliHelpSetFloodMaxUnscoped.
  ///
  /// In en, this message translates to:
  /// **'Sets the maximum hop count for forwarding flood packets that have no region scope (0-64).'**
  String get repeater_cliHelpSetFloodMaxUnscoped;

  /// No description provided for @repeater_cliHelpSetFloodMaxAdvert.
  ///
  /// In en, this message translates to:
  /// **'Sets the maximum hop count for forwarding flood adverts (0-64).'**
  String get repeater_cliHelpSetFloodMaxAdvert;

  /// No description provided for @repeater_cliHelpGetFloodMaxUnscoped.
  ///
  /// In en, this message translates to:
  /// **'Shows the maximum hop count for unscoped flood packets.'**
  String get repeater_cliHelpGetFloodMaxUnscoped;

  /// No description provided for @repeater_cliHelpGetFloodMaxAdvert.
  ///
  /// In en, this message translates to:
  /// **'Shows the maximum hop count for flood adverts.'**
  String get repeater_cliHelpGetFloodMaxAdvert;

  /// No description provided for @repeater_cliHelpSetRadioFemRxGain.
  ///
  /// In en, this message translates to:
  /// **'Toggles the LoRa front-end module\'s RX gain (LNA). Boards without one reply \"Error: unsupported\".'**
  String get repeater_cliHelpSetRadioFemRxGain;

  /// No description provided for @repeater_cliHelpSetRadioFemTxGain.
  ///
  /// In en, this message translates to:
  /// **'Toggles the LoRa front-end module\'s TX gain (PA). Boards without one reply \"Error: unsupported\".'**
  String get repeater_cliHelpSetRadioFemTxGain;

  /// No description provided for @repeater_cliHelpGetRadioFemRxGain.
  ///
  /// In en, this message translates to:
  /// **'Shows whether the LoRa front-end module\'s RX gain is on.'**
  String get repeater_cliHelpGetRadioFemRxGain;

  /// No description provided for @repeater_cliHelpGetRadioFemTxGain.
  ///
  /// In en, this message translates to:
  /// **'Shows whether the LoRa front-end module\'s TX gain is on.'**
  String get repeater_cliHelpGetRadioFemTxGain;

  /// No description provided for @repeater_bridgeNote.
  ///
  /// In en, this message translates to:
  /// **'Only available on firmware built with a bridge (RS232 or ESP-NOW).'**
  String get repeater_bridgeNote;

  /// No description provided for @repeater_general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get repeater_general;

  /// No description provided for @repeater_settingsCategory.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get repeater_settingsCategory;

  /// No description provided for @repeater_bridge.
  ///
  /// In en, this message translates to:
  /// **'Bridge'**
  String get repeater_bridge;

  /// No description provided for @repeater_logging.
  ///
  /// In en, this message translates to:
  /// **'Logging'**
  String get repeater_logging;

  /// No description provided for @repeater_neighborsRepeaterOnly.
  ///
  /// In en, this message translates to:
  /// **'Neighbors (Repeater only)'**
  String get repeater_neighborsRepeaterOnly;

  /// No description provided for @repeater_regionManagementRepeaterOnly.
  ///
  /// In en, this message translates to:
  /// **'Region Management (Repeater only)'**
  String get repeater_regionManagementRepeaterOnly;

  /// No description provided for @repeater_regionNote.
  ///
  /// In en, this message translates to:
  /// **'Region commands have been introduced to manage region definitions and permissions.'**
  String get repeater_regionNote;

  /// No description provided for @repeater_gpsManagement.
  ///
  /// In en, this message translates to:
  /// **'GPS Management'**
  String get repeater_gpsManagement;

  /// No description provided for @repeater_gpsNote.
  ///
  /// In en, this message translates to:
  /// **'gps command has been introduced to manage location related topics.'**
  String get repeater_gpsNote;

  /// No description provided for @repeater_getCategory.
  ///
  /// In en, this message translates to:
  /// **'Get Values'**
  String get repeater_getCategory;

  /// No description provided for @repeater_powerMgmt.
  ///
  /// In en, this message translates to:
  /// **'Power Management'**
  String get repeater_powerMgmt;

  /// No description provided for @repeater_sensors.
  ///
  /// In en, this message translates to:
  /// **'Sensors'**
  String get repeater_sensors;

  /// No description provided for @repeater_cliHelpPowerOff.
  ///
  /// In en, this message translates to:
  /// **'Powers the device off. (no response expected)'**
  String get repeater_cliHelpPowerOff;

  /// No description provided for @repeater_cliHelpClkReboot.
  ///
  /// In en, this message translates to:
  /// **'Resets the clock to a known epoch and reboots the device.'**
  String get repeater_cliHelpClkReboot;

  /// No description provided for @repeater_cliHelpAdvertZeroHop.
  ///
  /// In en, this message translates to:
  /// **'Sends a zero-hop advertisement (immediate neighbors only).'**
  String get repeater_cliHelpAdvertZeroHop;

  /// No description provided for @repeater_cliHelpStartOta.
  ///
  /// In en, this message translates to:
  /// **'Starts an over-the-air firmware update on supported boards.'**
  String get repeater_cliHelpStartOta;

  /// No description provided for @repeater_cliHelpTime.
  ///
  /// In en, this message translates to:
  /// **'Sets the device clock to the given Unix epoch seconds. Clock cannot move backwards.'**
  String get repeater_cliHelpTime;

  /// No description provided for @repeater_cliHelpBoard.
  ///
  /// In en, this message translates to:
  /// **'Shows the board manufacturer / hardware identifier.'**
  String get repeater_cliHelpBoard;

  /// No description provided for @repeater_cliHelpDiscoverNeighbors.
  ///
  /// In en, this message translates to:
  /// **'Sends a node-discovery request to nearby neighbors. (Repeater only)'**
  String get repeater_cliHelpDiscoverNeighbors;

  /// No description provided for @repeater_cliHelpPowersaving.
  ///
  /// In en, this message translates to:
  /// **'Shows whether powersaving mode is on or off.'**
  String get repeater_cliHelpPowersaving;

  /// No description provided for @repeater_cliHelpPowersavingOnOff.
  ///
  /// In en, this message translates to:
  /// **'Enables or disables powersaving mode (where supported).'**
  String get repeater_cliHelpPowersavingOnOff;

  /// No description provided for @repeater_cliHelpErase.
  ///
  /// In en, this message translates to:
  /// **'(Serial only) Formats the device file system. Wipes all settings and contacts.'**
  String get repeater_cliHelpErase;

  /// No description provided for @repeater_cliHelpSetDutyCycle.
  ///
  /// In en, this message translates to:
  /// **'Sets the maximum allowed transmit duty cycle as a percentage (1-100). Internally adjusts the airtime factor.'**
  String get repeater_cliHelpSetDutyCycle;

  /// No description provided for @repeater_cliHelpSetPrvKey.
  ///
  /// In en, this message translates to:
  /// **'Replaces the device identity private key. Reboot required to apply. Generates a new public key.'**
  String get repeater_cliHelpSetPrvKey;

  /// No description provided for @repeater_cliHelpSetRadioRxGain.
  ///
  /// In en, this message translates to:
  /// **'(SX126x only) Toggles boosted RX gain for improved sensitivity at higher current draw.'**
  String get repeater_cliHelpSetRadioRxGain;

  /// No description provided for @repeater_cliHelpSetOwnerInfo.
  ///
  /// In en, this message translates to:
  /// **'Sets the owner contact info string included in adverts. Use \'|\' for newlines.'**
  String get repeater_cliHelpSetOwnerInfo;

  /// No description provided for @repeater_cliHelpSetPathHashMode.
  ///
  /// In en, this message translates to:
  /// **'Sets the node ID size used in this repeater\'s adverts: 0 = 1 byte (up to 64 hops), 1 = 2 bytes (up to 32 hops), 2 = 3 bytes (up to 21 hops). 3 is reserved. Does not affect which sizes are forwarded. Requires firmware v1.14+.'**
  String get repeater_cliHelpSetPathHashMode;

  /// No description provided for @repeater_cliHelpSetLoopDetect.
  ///
  /// In en, this message translates to:
  /// **'Sets the routing loop-detection sensitivity: off, minimal, moderate, or strict.'**
  String get repeater_cliHelpSetLoopDetect;

  /// No description provided for @repeater_cliHelpSetFreq.
  ///
  /// In en, this message translates to:
  /// **'(Serial only) Quickly sets just the frequency. Reboot required. Prefer \"set radio\" for full radio params.'**
  String get repeater_cliHelpSetFreq;

  /// No description provided for @repeater_cliHelpSetBridgeChannel.
  ///
  /// In en, this message translates to:
  /// **'(ESPNow bridge only) Sets the WiFi channel (1-14) used by the bridge.'**
  String get repeater_cliHelpSetBridgeChannel;

  /// No description provided for @repeater_cliHelpGetName.
  ///
  /// In en, this message translates to:
  /// **'Shows the configured node name.'**
  String get repeater_cliHelpGetName;

  /// No description provided for @repeater_cliHelpGetRole.
  ///
  /// In en, this message translates to:
  /// **'Shows the firmware role (Repeater, Room Server, etc.).'**
  String get repeater_cliHelpGetRole;

  /// No description provided for @repeater_cliHelpGetPublicKey.
  ///
  /// In en, this message translates to:
  /// **'Shows the device public key.'**
  String get repeater_cliHelpGetPublicKey;

  /// No description provided for @repeater_cliHelpGetPrvKey.
  ///
  /// In en, this message translates to:
  /// **'(Serial only) Shows the device private key. Treat as a secret.'**
  String get repeater_cliHelpGetPrvKey;

  /// No description provided for @repeater_cliHelpGetRepeat.
  ///
  /// In en, this message translates to:
  /// **'Shows whether packet forwarding (repeater role) is on or off.'**
  String get repeater_cliHelpGetRepeat;

  /// No description provided for @repeater_cliHelpGetTx.
  ///
  /// In en, this message translates to:
  /// **'Shows the current TX power in dBm.'**
  String get repeater_cliHelpGetTx;

  /// No description provided for @repeater_cliHelpGetFreq.
  ///
  /// In en, this message translates to:
  /// **'Shows the configured radio frequency in MHz.'**
  String get repeater_cliHelpGetFreq;

  /// No description provided for @repeater_cliHelpGetRadio.
  ///
  /// In en, this message translates to:
  /// **'Shows full radio params: freq, bandwidth, spreading factor, coding rate.'**
  String get repeater_cliHelpGetRadio;

  /// No description provided for @repeater_cliHelpGetRadioRxGain.
  ///
  /// In en, this message translates to:
  /// **'(SX126x only) Shows the RX boosted gain state.'**
  String get repeater_cliHelpGetRadioRxGain;

  /// No description provided for @repeater_cliHelpGetAf.
  ///
  /// In en, this message translates to:
  /// **'Shows the current airtime factor.'**
  String get repeater_cliHelpGetAf;

  /// No description provided for @repeater_cliHelpGetDutyCycle.
  ///
  /// In en, this message translates to:
  /// **'Shows the current allowed duty cycle as a percentage.'**
  String get repeater_cliHelpGetDutyCycle;

  /// No description provided for @repeater_cliHelpGetIntThresh.
  ///
  /// In en, this message translates to:
  /// **'Shows the channel interference threshold in dB.'**
  String get repeater_cliHelpGetIntThresh;

  /// No description provided for @repeater_cliHelpGetAgcResetInterval.
  ///
  /// In en, this message translates to:
  /// **'Shows the AGC reset interval in seconds.'**
  String get repeater_cliHelpGetAgcResetInterval;

  /// No description provided for @repeater_cliHelpGetMultiAcks.
  ///
  /// In en, this message translates to:
  /// **'Shows whether double-ACK mode is on (1) or off (0).'**
  String get repeater_cliHelpGetMultiAcks;

  /// No description provided for @repeater_cliHelpGetAllowReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Shows whether guest read-only access is allowed.'**
  String get repeater_cliHelpGetAllowReadOnly;

  /// No description provided for @repeater_cliHelpGetAdvertInterval.
  ///
  /// In en, this message translates to:
  /// **'Shows the local advertisement interval in minutes.'**
  String get repeater_cliHelpGetAdvertInterval;

  /// No description provided for @repeater_cliHelpGetFloodAdvertInterval.
  ///
  /// In en, this message translates to:
  /// **'Shows the flood advertisement interval in hours.'**
  String get repeater_cliHelpGetFloodAdvertInterval;

  /// No description provided for @repeater_cliHelpGetGuestPassword.
  ///
  /// In en, this message translates to:
  /// **'Shows the configured guest password.'**
  String get repeater_cliHelpGetGuestPassword;

  /// No description provided for @repeater_cliHelpGetLat.
  ///
  /// In en, this message translates to:
  /// **'Shows the configured latitude.'**
  String get repeater_cliHelpGetLat;

  /// No description provided for @repeater_cliHelpGetLon.
  ///
  /// In en, this message translates to:
  /// **'Shows the configured longitude.'**
  String get repeater_cliHelpGetLon;

  /// No description provided for @repeater_cliHelpGetRxDelay.
  ///
  /// In en, this message translates to:
  /// **'Shows the rxdelay base value.'**
  String get repeater_cliHelpGetRxDelay;

  /// No description provided for @repeater_cliHelpGetTxDelay.
  ///
  /// In en, this message translates to:
  /// **'Shows the flood-mode txdelay factor.'**
  String get repeater_cliHelpGetTxDelay;

  /// No description provided for @repeater_cliHelpGetDirectTxDelay.
  ///
  /// In en, this message translates to:
  /// **'Shows the direct-mode txdelay factor.'**
  String get repeater_cliHelpGetDirectTxDelay;

  /// No description provided for @repeater_cliHelpGetFloodMax.
  ///
  /// In en, this message translates to:
  /// **'Shows the maximum flood hop count.'**
  String get repeater_cliHelpGetFloodMax;

  /// No description provided for @repeater_cliHelpGetOwnerInfo.
  ///
  /// In en, this message translates to:
  /// **'Shows the owner contact info string.'**
  String get repeater_cliHelpGetOwnerInfo;

  /// No description provided for @repeater_cliHelpGetPathHashMode.
  ///
  /// In en, this message translates to:
  /// **'Shows the node ID size mode used in adverts (0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes).'**
  String get repeater_cliHelpGetPathHashMode;

  /// No description provided for @repeater_cliHelpGetLoopDetect.
  ///
  /// In en, this message translates to:
  /// **'Shows the loop-detection sensitivity.'**
  String get repeater_cliHelpGetLoopDetect;

  /// No description provided for @repeater_cliHelpGetAcl.
  ///
  /// In en, this message translates to:
  /// **'(Serial only) Lists the access-control entries on a repeater.'**
  String get repeater_cliHelpGetAcl;

  /// No description provided for @repeater_cliHelpGetBridgeEnabled.
  ///
  /// In en, this message translates to:
  /// **'Shows whether the bridge is enabled.'**
  String get repeater_cliHelpGetBridgeEnabled;

  /// No description provided for @repeater_cliHelpGetBridgeDelay.
  ///
  /// In en, this message translates to:
  /// **'Shows the bridge delay in ms.'**
  String get repeater_cliHelpGetBridgeDelay;

  /// No description provided for @repeater_cliHelpGetBridgeSource.
  ///
  /// In en, this message translates to:
  /// **'Shows whether the bridge logs RX or TX packets.'**
  String get repeater_cliHelpGetBridgeSource;

  /// No description provided for @repeater_cliHelpGetBridgeBaud.
  ///
  /// In en, this message translates to:
  /// **'(RS232 bridge only) Shows the bridge baud rate.'**
  String get repeater_cliHelpGetBridgeBaud;

  /// No description provided for @repeater_cliHelpGetBridgeChannel.
  ///
  /// In en, this message translates to:
  /// **'(ESPNow bridge only) Shows the bridge WiFi channel.'**
  String get repeater_cliHelpGetBridgeChannel;

  /// No description provided for @repeater_cliHelpGetBridgeSecret.
  ///
  /// In en, this message translates to:
  /// **'(ESPNow bridge only) Shows the bridge shared secret.'**
  String get repeater_cliHelpGetBridgeSecret;

  /// No description provided for @repeater_cliHelpGetBootloaderVer.
  ///
  /// In en, this message translates to:
  /// **'(NRF52 only) Shows the bootloader version.'**
  String get repeater_cliHelpGetBootloaderVer;

  /// No description provided for @repeater_cliHelpGetAdcMultiplier.
  ///
  /// In en, this message translates to:
  /// **'Shows the ADC multiplier (battery-voltage scaling).'**
  String get repeater_cliHelpGetAdcMultiplier;

  /// No description provided for @repeater_cliHelpGetPwrMgtSupport.
  ///
  /// In en, this message translates to:
  /// **'Reports whether the board has power-management support.'**
  String get repeater_cliHelpGetPwrMgtSupport;

  /// No description provided for @repeater_cliHelpGetPwrMgtSource.
  ///
  /// In en, this message translates to:
  /// **'Shows the current power source: external or battery.'**
  String get repeater_cliHelpGetPwrMgtSource;

  /// No description provided for @repeater_cliHelpGetPwrMgtBootReason.
  ///
  /// In en, this message translates to:
  /// **'Shows the most recent reset and shutdown reasons.'**
  String get repeater_cliHelpGetPwrMgtBootReason;

  /// No description provided for @repeater_cliHelpGetPwrMgtBootMv.
  ///
  /// In en, this message translates to:
  /// **'Shows the boot-time battery voltage in mV.'**
  String get repeater_cliHelpGetPwrMgtBootMv;

  /// No description provided for @repeater_cliHelpSensorGet.
  ///
  /// In en, this message translates to:
  /// **'Reads a custom sensor setting by key.'**
  String get repeater_cliHelpSensorGet;

  /// No description provided for @repeater_cliHelpSensorSet.
  ///
  /// In en, this message translates to:
  /// **'Writes a custom sensor setting.'**
  String get repeater_cliHelpSensorSet;

  /// No description provided for @repeater_cliHelpSensorList.
  ///
  /// In en, this message translates to:
  /// **'Lists all custom sensor settings, paginated from optional start index.'**
  String get repeater_cliHelpSensorList;

  /// No description provided for @repeater_cliHelpRegionDefault.
  ///
  /// In en, this message translates to:
  /// **'Shows the current default region scope.'**
  String get repeater_cliHelpRegionDefault;

  /// No description provided for @repeater_cliHelpRegionDefaultSet.
  ///
  /// In en, this message translates to:
  /// **'Sets the default region scope. Use \"<null>\" to clear.'**
  String get repeater_cliHelpRegionDefaultSet;

  /// No description provided for @repeater_cliHelpRegionListAllowed.
  ///
  /// In en, this message translates to:
  /// **'Lists regions that allow flood traffic.'**
  String get repeater_cliHelpRegionListAllowed;

  /// No description provided for @repeater_cliHelpRegionListDenied.
  ///
  /// In en, this message translates to:
  /// **'Lists regions that deny flood traffic.'**
  String get repeater_cliHelpRegionListDenied;

  /// No description provided for @repeater_cliHelpStatsPackets.
  ///
  /// In en, this message translates to:
  /// **'(Serial only) Shows packet-level statistics.'**
  String get repeater_cliHelpStatsPackets;

  /// No description provided for @repeater_cliHelpStatsRadio.
  ///
  /// In en, this message translates to:
  /// **'(Serial only) Shows radio statistics.'**
  String get repeater_cliHelpStatsRadio;

  /// No description provided for @repeater_cliHelpStatsCore.
  ///
  /// In en, this message translates to:
  /// **'(Serial only) Shows core firmware statistics.'**
  String get repeater_cliHelpStatsCore;

  /// No description provided for @telemetry_receivedData.
  ///
  /// In en, this message translates to:
  /// **'Received Telemetry Data'**
  String get telemetry_receivedData;

  /// No description provided for @telemetry_requestTimeout.
  ///
  /// In en, this message translates to:
  /// **'Telemetry request timed out.'**
  String get telemetry_requestTimeout;

  /// No description provided for @telemetry_noData.
  ///
  /// In en, this message translates to:
  /// **'No telemetry data available.'**
  String get telemetry_noData;

  /// Title of the sheet (and tooltip of the button) for choosing a telemetry label profile
  ///
  /// In en, this message translates to:
  /// **'Telemetry labels'**
  String get telemetryProfile_title;

  /// Under the contact name on the telemetry screen when a label profile is in use
  ///
  /// In en, this message translates to:
  /// **'Labels: {name}'**
  String telemetryProfile_activeLabel(String name);

  /// Cached 'ver' reply of the repeater
  ///
  /// In en, this message translates to:
  /// **'Firmware: {version}'**
  String telemetryProfile_firmware(String version);

  /// No cached 'ver' reply
  ///
  /// In en, this message translates to:
  /// **'Firmware not read yet. It is read after an admin login.'**
  String get telemetryProfile_firmwareUnknown;

  /// Pick the profile by firmware version
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get telemetryProfile_automatic;

  /// Automatic option subtitle when a profile matches
  ///
  /// In en, this message translates to:
  /// **'Matches this firmware: {name}'**
  String telemetryProfile_automaticMatched(String name);

  /// Automatic option subtitle when nothing matches
  ///
  /// In en, this message translates to:
  /// **'No profile matches this firmware'**
  String get telemetryProfile_automaticNoMatch;

  /// Show telemetry without a label profile
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get telemetryProfile_none;

  /// Subtitle of the None option
  ///
  /// In en, this message translates to:
  /// **'Plain channel labels'**
  String get telemetryProfile_noneSubtitle;

  /// Label sheet when no profile has been imported; no profiles are built into the app
  ///
  /// In en, this message translates to:
  /// **'No label profiles yet: Open file or Paste JSON'**
  String get telemetryProfile_empty;

  /// Imports a telemetry label profile from a .json file
  ///
  /// In en, this message translates to:
  /// **'Open file'**
  String get telemetryProfile_importFile;

  /// A picked profile file was not valid
  ///
  /// In en, this message translates to:
  /// **'Could not import: {error}'**
  String telemetryProfile_importFailed(String error);

  /// Saves or shares the active label profile as a .json file
  ///
  /// In en, this message translates to:
  /// **'Save file'**
  String get telemetryProfile_exportFile;

  /// After saving or sharing a profile file
  ///
  /// In en, this message translates to:
  /// **'Saved {file}'**
  String telemetryProfile_saved(String file);

  /// Saving a profile file failed
  ///
  /// In en, this message translates to:
  /// **'Could not save: {error}'**
  String telemetryProfile_saveFailed(String error);

  /// Button and dialog title: import a telemetry label profile from pasted JSON text
  ///
  /// In en, this message translates to:
  /// **'Paste JSON'**
  String get telemetryProfile_import;

  /// Hint in the import box
  ///
  /// In en, this message translates to:
  /// **'Paste a telemetry label profile (JSON)'**
  String get telemetryProfile_importHint;

  /// After a profile import
  ///
  /// In en, this message translates to:
  /// **'Imported {name}'**
  String telemetryProfile_imported(String name);

  /// Copies the contact's active label profile as JSON
  ///
  /// In en, this message translates to:
  /// **'Copy JSON'**
  String get telemetryProfile_export;

  /// After copying a profile
  ///
  /// In en, this message translates to:
  /// **'{name} copied as JSON'**
  String telemetryProfile_exported(String name);

  /// Tag on a profile the user imported
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get telemetryProfile_importedTag;

  /// Tooltip of the delete button on an imported profile
  ///
  /// In en, this message translates to:
  /// **'Remove imported profile'**
  String get telemetryProfile_remove;

  /// Power from V×I, plus the sensor's whole-watt LPP value when the two don't agree.
  ///
  /// In en, this message translates to:
  /// **'{power} (sensor sent {reported} W)'**
  String telemetry_powerReportedDiffers(String power, String reported);

  /// No description provided for @telemetry_channelTitle.
  ///
  /// In en, this message translates to:
  /// **'Channel {channel}'**
  String telemetry_channelTitle(int channel);

  /// No description provided for @telemetry_batteryLabel.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get telemetry_batteryLabel;

  /// No description provided for @telemetry_voltageLabel.
  ///
  /// In en, this message translates to:
  /// **'Voltage'**
  String get telemetry_voltageLabel;

  /// No description provided for @telemetry_mcuTemperatureLabel.
  ///
  /// In en, this message translates to:
  /// **'MCU Temperature'**
  String get telemetry_mcuTemperatureLabel;

  /// No description provided for @telemetry_temperatureLabel.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get telemetry_temperatureLabel;

  /// No description provided for @telemetry_currentLabel.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get telemetry_currentLabel;

  /// No description provided for @telemetry_batteryValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}% / {volts}V'**
  String telemetry_batteryValue(int percent, String volts);

  /// No description provided for @telemetry_voltageValue.
  ///
  /// In en, this message translates to:
  /// **'{volts}V'**
  String telemetry_voltageValue(String volts);

  /// No description provided for @telemetry_currentValue.
  ///
  /// In en, this message translates to:
  /// **'{amps}A'**
  String telemetry_currentValue(String amps);

  /// No description provided for @telemetry_temperatureValue.
  ///
  /// In en, this message translates to:
  /// **'{celsius}°C / {fahrenheit}°F'**
  String telemetry_temperatureValue(String celsius, String fahrenheit);

  /// No description provided for @telemetry_digitalInputLabel.
  ///
  /// In en, this message translates to:
  /// **'Digital Input'**
  String get telemetry_digitalInputLabel;

  /// No description provided for @telemetry_digitalOutputLabel.
  ///
  /// In en, this message translates to:
  /// **'Digital Output'**
  String get telemetry_digitalOutputLabel;

  /// No description provided for @telemetry_analogInputLabel.
  ///
  /// In en, this message translates to:
  /// **'Analog Input'**
  String get telemetry_analogInputLabel;

  /// No description provided for @telemetry_analogOutputLabel.
  ///
  /// In en, this message translates to:
  /// **'Analog Output'**
  String get telemetry_analogOutputLabel;

  /// No description provided for @telemetry_genericLabel.
  ///
  /// In en, this message translates to:
  /// **'Generic Sensor'**
  String get telemetry_genericLabel;

  /// No description provided for @telemetry_luminosityLabel.
  ///
  /// In en, this message translates to:
  /// **'Luminosity'**
  String get telemetry_luminosityLabel;

  /// No description provided for @telemetry_presenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Presence'**
  String get telemetry_presenceLabel;

  /// No description provided for @telemetry_humidityLabel.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get telemetry_humidityLabel;

  /// No description provided for @telemetry_accelerometerLabel.
  ///
  /// In en, this message translates to:
  /// **'Accelerometer'**
  String get telemetry_accelerometerLabel;

  /// No description provided for @telemetry_pressureLabel.
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get telemetry_pressureLabel;

  /// No description provided for @telemetry_altitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Altitude'**
  String get telemetry_altitudeLabel;

  /// No description provided for @telemetry_frequencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get telemetry_frequencyLabel;

  /// No description provided for @telemetry_percentageLabel.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get telemetry_percentageLabel;

  /// No description provided for @telemetry_concentrationLabel.
  ///
  /// In en, this message translates to:
  /// **'Concentration'**
  String get telemetry_concentrationLabel;

  /// No description provided for @telemetry_powerLabel.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get telemetry_powerLabel;

  /// No description provided for @telemetry_distanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get telemetry_distanceLabel;

  /// No description provided for @telemetry_energyLabel.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get telemetry_energyLabel;

  /// No description provided for @telemetry_directionLabel.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get telemetry_directionLabel;

  /// No description provided for @telemetry_timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get telemetry_timeLabel;

  /// No description provided for @telemetry_gyrometerLabel.
  ///
  /// In en, this message translates to:
  /// **'Gyrometer'**
  String get telemetry_gyrometerLabel;

  /// No description provided for @telemetry_colourLabel.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get telemetry_colourLabel;

  /// No description provided for @telemetry_gpsLabel.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get telemetry_gpsLabel;

  /// No description provided for @telemetry_switchLabel.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get telemetry_switchLabel;

  /// No description provided for @telemetry_polylineLabel.
  ///
  /// In en, this message translates to:
  /// **'Polyline'**
  String get telemetry_polylineLabel;

  /// No description provided for @telemetry_altitudeValue.
  ///
  /// In en, this message translates to:
  /// **'{meters} m'**
  String telemetry_altitudeValue(String meters);

  /// No description provided for @telemetry_frequencyValue.
  ///
  /// In en, this message translates to:
  /// **'{hertz} Hz'**
  String telemetry_frequencyValue(String hertz);

  /// No description provided for @telemetry_pressureValue.
  ///
  /// In en, this message translates to:
  /// **'{hpa} hPa'**
  String telemetry_pressureValue(String hpa);

  /// No description provided for @telemetry_luminosityValue.
  ///
  /// In en, this message translates to:
  /// **'{lux} lx'**
  String telemetry_luminosityValue(String lux);

  /// No description provided for @telemetry_powerValue.
  ///
  /// In en, this message translates to:
  /// **'{watts} W'**
  String telemetry_powerValue(String watts);

  /// No description provided for @telemetry_distanceValue.
  ///
  /// In en, this message translates to:
  /// **'{meters} m'**
  String telemetry_distanceValue(String meters);

  /// No description provided for @telemetry_energyValue.
  ///
  /// In en, this message translates to:
  /// **'{kilowattHours} kWh'**
  String telemetry_energyValue(String kilowattHours);

  /// No description provided for @telemetry_directionValue.
  ///
  /// In en, this message translates to:
  /// **'{degrees}°'**
  String telemetry_directionValue(String degrees);

  /// No description provided for @telemetry_concentrationValue.
  ///
  /// In en, this message translates to:
  /// **'{ppm} ppm'**
  String telemetry_concentrationValue(String ppm);

  /// No description provided for @telemetry_percentageValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String telemetry_percentageValue(String percent);

  /// No description provided for @telemetry_analogValue.
  ///
  /// In en, this message translates to:
  /// **'{value}'**
  String telemetry_analogValue(String value);

  /// No description provided for @telemetry_error.
  ///
  /// In en, this message translates to:
  /// **'Unable to retrieve data'**
  String get telemetry_error;

  /// No description provided for @neighbors_receivedData.
  ///
  /// In en, this message translates to:
  /// **'Received Neighbors Data'**
  String get neighbors_receivedData;

  /// No description provided for @neighbors_requestTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Neighbors request timed out.'**
  String get neighbors_requestTimedOut;

  /// No description provided for @neighbors_errorLoading.
  ///
  /// In en, this message translates to:
  /// **'Error loading neighbors: {error}'**
  String neighbors_errorLoading(String error);

  /// No description provided for @neighbors_repeatersNeighbors.
  ///
  /// In en, this message translates to:
  /// **'Repeaters Neighbors'**
  String get neighbors_repeatersNeighbors;

  /// No description provided for @neighbors_noData.
  ///
  /// In en, this message translates to:
  /// **'No neighbors data available.'**
  String get neighbors_noData;

  /// No description provided for @neighbors_unknownContact.
  ///
  /// In en, this message translates to:
  /// **'Unknown {pubkey}'**
  String neighbors_unknownContact(String pubkey);

  /// No description provided for @neighbors_heardAgo.
  ///
  /// In en, this message translates to:
  /// **'Heard: {time} ago'**
  String neighbors_heardAgo(String time);

  /// No description provided for @neighbors_tabList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get neighbors_tabList;

  /// No description provided for @neighbors_tabMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get neighbors_tabMap;

  /// No description provided for @neighbors_discoverTooltip.
  ///
  /// In en, this message translates to:
  /// **'Send discovery request'**
  String get neighbors_discoverTooltip;

  /// No description provided for @neighbors_discoverySent.
  ///
  /// In en, this message translates to:
  /// **'Discovery request sent to the repeater.'**
  String get neighbors_discoverySent;

  /// No description provided for @neighbors_discoveryFailed.
  ///
  /// In en, this message translates to:
  /// **'Discovery failed: {error}'**
  String neighbors_discoveryFailed(String error);

  /// No description provided for @neighbors_eraseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Erase all neighbors'**
  String get neighbors_eraseTooltip;

  /// No description provided for @neighbors_eraseConfirm.
  ///
  /// In en, this message translates to:
  /// **'This removes every neighbor from the repeater. They will reappear as adverts are heard.'**
  String get neighbors_eraseConfirm;

  /// No description provided for @neighbors_erased.
  ///
  /// In en, this message translates to:
  /// **'All neighbors erased.'**
  String get neighbors_erased;

  /// No description provided for @neighbors_eraseFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to erase neighbors: {error}'**
  String neighbors_eraseFailed(String error);

  /// No description provided for @neighbors_fetchedOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{fetched} of {total} fetched'**
  String neighbors_fetchedOfTotal(int fetched, int total);

  /// No description provided for @neighbors_retryRemaining.
  ///
  /// In en, this message translates to:
  /// **'Retry remaining'**
  String get neighbors_retryRemaining;

  /// No description provided for @neighbors_mapNoNeighborLocations.
  ///
  /// In en, this message translates to:
  /// **'No neighbors have a location to map.'**
  String get neighbors_mapNoNeighborLocations;

  /// No description provided for @neighbors_mapHiddenWithoutLocation.
  ///
  /// In en, this message translates to:
  /// **'{count} neighbors without location hidden.'**
  String neighbors_mapHiddenWithoutLocation(int count);

  /// No description provided for @channelPath_title.
  ///
  /// In en, this message translates to:
  /// **'Packet Path'**
  String get channelPath_title;

  /// No description provided for @channelPath_viewMap.
  ///
  /// In en, this message translates to:
  /// **'View map'**
  String get channelPath_viewMap;

  /// No description provided for @channelPath_otherObservedPaths.
  ///
  /// In en, this message translates to:
  /// **'Other Observed Paths'**
  String get channelPath_otherObservedPaths;

  /// No description provided for @channelPath_repeaterHops.
  ///
  /// In en, this message translates to:
  /// **'Repeater Hops'**
  String get channelPath_repeaterHops;

  /// No description provided for @channelPath_noHopDetails.
  ///
  /// In en, this message translates to:
  /// **'Hop details are not provided for this packet.'**
  String get channelPath_noHopDetails;

  /// No description provided for @channelPath_tooLongForRoute.
  ///
  /// In en, this message translates to:
  /// **'This message was too long for the radio to report its route.'**
  String get channelPath_tooLongForRoute;

  /// No description provided for @channelPath_loadingOnlineMap.
  ///
  /// In en, this message translates to:
  /// **'Loading repeater locations from the online map...'**
  String get channelPath_loadingOnlineMap;

  /// No description provided for @channelPath_messageDetails.
  ///
  /// In en, this message translates to:
  /// **'Message Details'**
  String get channelPath_messageDetails;

  /// No description provided for @channelPath_senderLabel.
  ///
  /// In en, this message translates to:
  /// **'Sender'**
  String get channelPath_senderLabel;

  /// No description provided for @channelPath_timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get channelPath_timeLabel;

  /// No description provided for @channelPath_repeatsLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeats'**
  String get channelPath_repeatsLabel;

  /// No description provided for @channelPath_pathLabel.
  ///
  /// In en, this message translates to:
  /// **'Path {index}'**
  String channelPath_pathLabel(int index);

  /// No description provided for @channelPath_observedLabel.
  ///
  /// In en, this message translates to:
  /// **'Observed'**
  String get channelPath_observedLabel;

  /// No description provided for @channelPath_observedPathTitle.
  ///
  /// In en, this message translates to:
  /// **'Observed path {index} • {hops}'**
  String channelPath_observedPathTitle(int index, String hops);

  /// No description provided for @channelPath_noLocationData.
  ///
  /// In en, this message translates to:
  /// **'No location data'**
  String get channelPath_noLocationData;

  /// No description provided for @channelPath_timeWithDate.
  ///
  /// In en, this message translates to:
  /// **'{day}/{month} {time}'**
  String channelPath_timeWithDate(int day, int month, String time);

  /// No description provided for @channelPath_timeOnly.
  ///
  /// In en, this message translates to:
  /// **'{time}'**
  String channelPath_timeOnly(String time);

  /// No description provided for @channelPath_unknownPath.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get channelPath_unknownPath;

  /// No description provided for @channelPath_floodPath.
  ///
  /// In en, this message translates to:
  /// **'Flood'**
  String get channelPath_floodPath;

  /// No description provided for @channelPath_directPath.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get channelPath_directPath;

  /// No description provided for @channelPath_observedZeroOf.
  ///
  /// In en, this message translates to:
  /// **'0 of {total} hops'**
  String channelPath_observedZeroOf(int total);

  /// No description provided for @channelPath_observedSomeOf.
  ///
  /// In en, this message translates to:
  /// **'{observed} of {total} hops'**
  String channelPath_observedSomeOf(int observed, int total);

  /// No description provided for @channelPath_mapTitle.
  ///
  /// In en, this message translates to:
  /// **'Path Map'**
  String get channelPath_mapTitle;

  /// No description provided for @channelPath_noRepeaterLocations.
  ///
  /// In en, this message translates to:
  /// **'No repeater locations available for this path.'**
  String get channelPath_noRepeaterLocations;

  /// No description provided for @channelPath_primaryPath.
  ///
  /// In en, this message translates to:
  /// **'Path {index} (Primary)'**
  String channelPath_primaryPath(int index);

  /// No description provided for @channelPath_pathLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get channelPath_pathLabelTitle;

  /// No description provided for @channelPath_observedPathHeader.
  ///
  /// In en, this message translates to:
  /// **'Observed Path'**
  String get channelPath_observedPathHeader;

  /// No description provided for @channelPath_selectedPathLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} • {prefixes}'**
  String channelPath_selectedPathLabel(String label, String prefixes);

  /// No description provided for @channelPath_noHopDetailsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No hop details available for this packet.'**
  String get channelPath_noHopDetailsAvailable;

  /// No description provided for @channelPath_unknownRepeater.
  ///
  /// In en, this message translates to:
  /// **'Unknown Repeater'**
  String get channelPath_unknownRepeater;

  /// No description provided for @community_title.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get community_title;

  /// No description provided for @community_create.
  ///
  /// In en, this message translates to:
  /// **'Create Community'**
  String get community_create;

  /// No description provided for @community_createDesc.
  ///
  /// In en, this message translates to:
  /// **'Create a new community and share via QR code.'**
  String get community_createDesc;

  /// No description provided for @community_join.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get community_join;

  /// No description provided for @community_joinTitle.
  ///
  /// In en, this message translates to:
  /// **'Join Community'**
  String get community_joinTitle;

  /// No description provided for @community_joinConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to join the community \"{name}\"?'**
  String community_joinConfirmation(String name);

  /// No description provided for @community_scanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan Community QR'**
  String get community_scanQr;

  /// No description provided for @community_scanInstructions.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at a community QR code'**
  String get community_scanInstructions;

  /// No description provided for @community_showQr.
  ///
  /// In en, this message translates to:
  /// **'Show QR Code'**
  String get community_showQr;

  /// No description provided for @community_publicChannel.
  ///
  /// In en, this message translates to:
  /// **'Community Public'**
  String get community_publicChannel;

  /// No description provided for @community_hashtagChannel.
  ///
  /// In en, this message translates to:
  /// **'Community Hashtag'**
  String get community_hashtagChannel;

  /// No description provided for @community_name.
  ///
  /// In en, this message translates to:
  /// **'Community Name'**
  String get community_name;

  /// No description provided for @community_enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter community name'**
  String get community_enterName;

  /// No description provided for @community_created.
  ///
  /// In en, this message translates to:
  /// **'Community \"{name}\" created'**
  String community_created(String name);

  /// No description provided for @community_joined.
  ///
  /// In en, this message translates to:
  /// **'Joined community \"{name}\"'**
  String community_joined(String name);

  /// No description provided for @community_qrTitle.
  ///
  /// In en, this message translates to:
  /// **'Share Community'**
  String get community_qrTitle;

  /// No description provided for @community_qrInstructions.
  ///
  /// In en, this message translates to:
  /// **'Scan this QR code to join \"{name}\"'**
  String community_qrInstructions(String name);

  /// No description provided for @community_hashtagPrivacyHint.
  ///
  /// In en, this message translates to:
  /// **'Community hashtag channels are only joinable by members of the community'**
  String get community_hashtagPrivacyHint;

  /// No description provided for @community_invalidQrCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid community QR code'**
  String get community_invalidQrCode;

  /// No description provided for @community_alreadyMember.
  ///
  /// In en, this message translates to:
  /// **'Already a Member'**
  String get community_alreadyMember;

  /// No description provided for @community_alreadyMemberMessage.
  ///
  /// In en, this message translates to:
  /// **'You are already a member of \"{name}\".'**
  String community_alreadyMemberMessage(String name);

  /// No description provided for @community_addPublicChannel.
  ///
  /// In en, this message translates to:
  /// **'Add Community Public Channel'**
  String get community_addPublicChannel;

  /// No description provided for @community_addPublicChannelHint.
  ///
  /// In en, this message translates to:
  /// **'Automatically add the public channel for this community'**
  String get community_addPublicChannelHint;

  /// No description provided for @community_noCommunities.
  ///
  /// In en, this message translates to:
  /// **'No communities joined yet'**
  String get community_noCommunities;

  /// No description provided for @community_scanOrCreate.
  ///
  /// In en, this message translates to:
  /// **'Scan a QR code or create a community to get started'**
  String get community_scanOrCreate;

  /// No description provided for @community_manageCommunities.
  ///
  /// In en, this message translates to:
  /// **'Manage Communities'**
  String get community_manageCommunities;

  /// No description provided for @community_delete.
  ///
  /// In en, this message translates to:
  /// **'Leave Community'**
  String get community_delete;

  /// No description provided for @community_deleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Leave \"{name}\"?'**
  String community_deleteConfirm(String name);

  /// No description provided for @community_deleteChannelsWarning.
  ///
  /// In en, this message translates to:
  /// **'This will also delete {count} channel(s) and their messages.'**
  String community_deleteChannelsWarning(int count);

  /// No description provided for @community_deleted.
  ///
  /// In en, this message translates to:
  /// **'Left community \"{name}\"'**
  String community_deleted(String name);

  /// No description provided for @community_regenerateSecret.
  ///
  /// In en, this message translates to:
  /// **'Regenerate Secret'**
  String get community_regenerateSecret;

  /// No description provided for @community_regenerateSecretConfirm.
  ///
  /// In en, this message translates to:
  /// **'Regenerate the secret key for \"{name}\"? All members will need to scan the new QR code to continue communicating.'**
  String community_regenerateSecretConfirm(String name);

  /// No description provided for @community_regenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get community_regenerate;

  /// No description provided for @community_secretRegenerated.
  ///
  /// In en, this message translates to:
  /// **'Secret regenerated for \"{name}\"'**
  String community_secretRegenerated(String name);

  /// No description provided for @community_updateSecret.
  ///
  /// In en, this message translates to:
  /// **'Update Secret'**
  String get community_updateSecret;

  /// No description provided for @community_secretUpdated.
  ///
  /// In en, this message translates to:
  /// **'Secret updated for \"{name}\"'**
  String community_secretUpdated(String name);

  /// No description provided for @community_scanToUpdateSecret.
  ///
  /// In en, this message translates to:
  /// **'Scan the new QR code to update the secret for \"{name}\"'**
  String community_scanToUpdateSecret(String name);

  /// No description provided for @community_addHashtagChannel.
  ///
  /// In en, this message translates to:
  /// **'Add Community Hashtag'**
  String get community_addHashtagChannel;

  /// No description provided for @community_addHashtagChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Add a hashtag channel for this community'**
  String get community_addHashtagChannelDesc;

  /// No description provided for @community_selectCommunity.
  ///
  /// In en, this message translates to:
  /// **'Select Community'**
  String get community_selectCommunity;

  /// No description provided for @community_regularHashtag.
  ///
  /// In en, this message translates to:
  /// **'Regular Hashtag'**
  String get community_regularHashtag;

  /// No description provided for @community_regularHashtagDesc.
  ///
  /// In en, this message translates to:
  /// **'Public hashtag (anyone can join)'**
  String get community_regularHashtagDesc;

  /// No description provided for @community_communityHashtag.
  ///
  /// In en, this message translates to:
  /// **'Community Hashtag'**
  String get community_communityHashtag;

  /// No description provided for @community_communityHashtagDesc.
  ///
  /// In en, this message translates to:
  /// **'Private to community members'**
  String get community_communityHashtagDesc;

  /// No description provided for @community_forCommunity.
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String community_forCommunity(String name);

  /// No description provided for @listFilter_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter and sort'**
  String get listFilter_tooltip;

  /// No description provided for @listFilter_sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get listFilter_sortBy;

  /// No description provided for @listFilter_latestMessages.
  ///
  /// In en, this message translates to:
  /// **'Latest messages'**
  String get listFilter_latestMessages;

  /// No description provided for @listFilter_heardRecently.
  ///
  /// In en, this message translates to:
  /// **'Heard recently'**
  String get listFilter_heardRecently;

  /// No description provided for @listFilter_az.
  ///
  /// In en, this message translates to:
  /// **'A-Z'**
  String get listFilter_az;

  /// No description provided for @listFilter_filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get listFilter_filters;

  /// No description provided for @listFilter_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get listFilter_all;

  /// No description provided for @listFilter_favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get listFilter_favorites;

  /// No description provided for @listFilter_addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get listFilter_addToFavorites;

  /// No description provided for @listFilter_removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get listFilter_removeFromFavorites;

  /// No description provided for @listFilter_users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get listFilter_users;

  /// No description provided for @listFilter_repeaters.
  ///
  /// In en, this message translates to:
  /// **'Repeaters'**
  String get listFilter_repeaters;

  /// No description provided for @listFilter_roomServers.
  ///
  /// In en, this message translates to:
  /// **'Room servers'**
  String get listFilter_roomServers;

  /// No description provided for @listFilter_unreadOnly.
  ///
  /// In en, this message translates to:
  /// **'Unread only'**
  String get listFilter_unreadOnly;

  /// No description provided for @listFilter_newGroup.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get listFilter_newGroup;

  /// No description provided for @pathTrace_you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get pathTrace_you;

  /// No description provided for @pathTrace_failed.
  ///
  /// In en, this message translates to:
  /// **'Path trace failed.'**
  String get pathTrace_failed;

  /// No description provided for @pathTrace_notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Path trace not available.'**
  String get pathTrace_notAvailable;

  /// No description provided for @pathTrace_refreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh Path Trace.'**
  String get pathTrace_refreshTooltip;

  /// No description provided for @pathTrace_someHopsNoLocation.
  ///
  /// In en, this message translates to:
  /// **'One or more of the hops is missing a location!'**
  String get pathTrace_someHopsNoLocation;

  /// No description provided for @pathTrace_clearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear path.'**
  String get pathTrace_clearTooltip;

  /// No description provided for @losSelectStartEnd.
  ///
  /// In en, this message translates to:
  /// **'Select start and end nodes for LOS.'**
  String get losSelectStartEnd;

  /// No description provided for @losRunFailed.
  ///
  /// In en, this message translates to:
  /// **'Line-of-sight check failed: {error}'**
  String losRunFailed(String error);

  /// No description provided for @losClearAllPoints.
  ///
  /// In en, this message translates to:
  /// **'Clear all points'**
  String get losClearAllPoints;

  /// No description provided for @losRunToViewElevationProfile.
  ///
  /// In en, this message translates to:
  /// **'Run LOS to view elevation profile'**
  String get losRunToViewElevationProfile;

  /// No description provided for @losMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'LOS Menu'**
  String get losMenuTitle;

  /// No description provided for @losMenuSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap nodes or long-press map for custom points'**
  String get losMenuSubtitle;

  /// No description provided for @losShowDisplayNodes.
  ///
  /// In en, this message translates to:
  /// **'Show display nodes'**
  String get losShowDisplayNodes;

  /// No description provided for @losCustomPoints.
  ///
  /// In en, this message translates to:
  /// **'Custom points'**
  String get losCustomPoints;

  /// No description provided for @losCustomPointLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom {index}'**
  String losCustomPointLabel(int index);

  /// No description provided for @losPointA.
  ///
  /// In en, this message translates to:
  /// **'Point A'**
  String get losPointA;

  /// No description provided for @losPointB.
  ///
  /// In en, this message translates to:
  /// **'Point B'**
  String get losPointB;

  /// No description provided for @losAntennaA.
  ///
  /// In en, this message translates to:
  /// **'Antenna A: {value} {unit}'**
  String losAntennaA(String value, String unit);

  /// No description provided for @losAntennaB.
  ///
  /// In en, this message translates to:
  /// **'Antenna B: {value} {unit}'**
  String losAntennaB(String value, String unit);

  /// No description provided for @losRun.
  ///
  /// In en, this message translates to:
  /// **'Run LOS'**
  String get losRun;

  /// No description provided for @losNoElevationData.
  ///
  /// In en, this message translates to:
  /// **'No elevation data'**
  String get losNoElevationData;

  /// No description provided for @losProfileClear.
  ///
  /// In en, this message translates to:
  /// **'{distance} {distanceUnit}, clear LOS, min clearance {clearance} {heightUnit}'**
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  );

  /// No description provided for @losProfileBlocked.
  ///
  /// In en, this message translates to:
  /// **'{distance} {distanceUnit}, blocked by {obstruction} {heightUnit}'**
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  );

  /// No description provided for @losStatusChecking.
  ///
  /// In en, this message translates to:
  /// **'LOS: checking...'**
  String get losStatusChecking;

  /// No description provided for @losStatusNoData.
  ///
  /// In en, this message translates to:
  /// **'LOS: no data'**
  String get losStatusNoData;

  /// No description provided for @losStatusSummary.
  ///
  /// In en, this message translates to:
  /// **'LOS: {clear}/{total} clear, {blocked} blocked, {unknown} unknown'**
  String losStatusSummary(int clear, int total, int blocked, int unknown);

  /// No description provided for @losErrorElevationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Elevation data unavailable for one or more samples.'**
  String get losErrorElevationUnavailable;

  /// No description provided for @losErrorInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid points/elevation data for LOS calculation.'**
  String get losErrorInvalidInput;

  /// No description provided for @losRenameCustomPoint.
  ///
  /// In en, this message translates to:
  /// **'Rename custom point'**
  String get losRenameCustomPoint;

  /// No description provided for @losPointName.
  ///
  /// In en, this message translates to:
  /// **'Point name'**
  String get losPointName;

  /// No description provided for @losShowPanelTooltip.
  ///
  /// In en, this message translates to:
  /// **'Show LOS panel'**
  String get losShowPanelTooltip;

  /// No description provided for @losHidePanelTooltip.
  ///
  /// In en, this message translates to:
  /// **'Hide LOS panel'**
  String get losHidePanelTooltip;

  /// No description provided for @losElevationAttribution.
  ///
  /// In en, this message translates to:
  /// **'Elevation data: Open-Meteo (CC BY 4.0)'**
  String get losElevationAttribution;

  /// No description provided for @losLegendRadioHorizon.
  ///
  /// In en, this message translates to:
  /// **'Radio horizon'**
  String get losLegendRadioHorizon;

  /// No description provided for @losLegendLosBeam.
  ///
  /// In en, this message translates to:
  /// **'LOS beam'**
  String get losLegendLosBeam;

  /// No description provided for @losLegendTerrain.
  ///
  /// In en, this message translates to:
  /// **'Terrain'**
  String get losLegendTerrain;

  /// No description provided for @losBlockedSpotsTitle.
  ///
  /// In en, this message translates to:
  /// **'Blocked spots'**
  String get losBlockedSpotsTitle;

  /// No description provided for @losBlockedSpotsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a blocked spot to highlight it on the map.'**
  String get losBlockedSpotsHint;

  /// No description provided for @losBlockedSpotChip.
  ///
  /// In en, this message translates to:
  /// **'{distance} {distanceUnit} • {obstruction} {heightUnit}'**
  String losBlockedSpotChip(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  );

  /// No description provided for @losSelectedObstructionTitle.
  ///
  /// In en, this message translates to:
  /// **'Selected obstruction'**
  String get losSelectedObstructionTitle;

  /// No description provided for @losSelectedObstructionDetails.
  ///
  /// In en, this message translates to:
  /// **'Blocked by {obstruction} {heightUnit}, {distanceFromA} from A and {distanceFromB} from B ({distanceUnit}).'**
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  );

  /// No description provided for @losFrequencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get losFrequencyLabel;

  /// No description provided for @losFrequencyInfoTooltip.
  ///
  /// In en, this message translates to:
  /// **'View calculation details'**
  String get losFrequencyInfoTooltip;

  /// No description provided for @losFrequencyDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Radio horizon calculation'**
  String get losFrequencyDialogTitle;

  /// Explain how the calculation uses the baseline frequency and derived k-factor.
  ///
  /// In en, this message translates to:
  /// **'Starting from k={baselineK} at {baselineFreq} MHz, the calculation adjusts the k-factor for the current {frequencyMHz} MHz band, which defines the curved radio horizon cap.'**
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  );

  /// No description provided for @contacts_pathTrace.
  ///
  /// In en, this message translates to:
  /// **'Path Trace'**
  String get contacts_pathTrace;

  /// No description provided for @contacts_ping.
  ///
  /// In en, this message translates to:
  /// **'Ping'**
  String get contacts_ping;

  /// No description provided for @contacts_repeaterPathTrace.
  ///
  /// In en, this message translates to:
  /// **'Path trace to repeater'**
  String get contacts_repeaterPathTrace;

  /// No description provided for @contacts_repeaterPing.
  ///
  /// In en, this message translates to:
  /// **'Ping repeater'**
  String get contacts_repeaterPing;

  /// No description provided for @contacts_roomPathTrace.
  ///
  /// In en, this message translates to:
  /// **'Path trace to room server'**
  String get contacts_roomPathTrace;

  /// No description provided for @contacts_roomPing.
  ///
  /// In en, this message translates to:
  /// **'Ping room server'**
  String get contacts_roomPing;

  /// No description provided for @contacts_chatTraceRoute.
  ///
  /// In en, this message translates to:
  /// **'Path trace route'**
  String get contacts_chatTraceRoute;

  /// No description provided for @contacts_pathTraceTo.
  ///
  /// In en, this message translates to:
  /// **'Trace route to {name}'**
  String contacts_pathTraceTo(String name);

  /// No description provided for @contacts_clipboardEmpty.
  ///
  /// In en, this message translates to:
  /// **'Clipboard is empty.'**
  String get contacts_clipboardEmpty;

  /// Snackbar on Add Contact when Add Contact from Clipboard cannot read the clipboard. Mostly web: the browser refused the read (permission denied or not given). Also shown in the rare case Windows cannot open the clipboard.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the clipboard. Allow clipboard access in the browser and try again.'**
  String get contacts_clipboardReadFailed;

  /// No description provided for @contacts_invalidAdvertFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid contact data'**
  String get contacts_invalidAdvertFormat;

  /// No description provided for @contacts_contactImported.
  ///
  /// In en, this message translates to:
  /// **'Contact has been imported.'**
  String get contacts_contactImported;

  /// No description provided for @contacts_contactImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to import contact.'**
  String get contacts_contactImportFailed;

  /// No description provided for @discoveredContacts_export.
  ///
  /// In en, this message translates to:
  /// **'Export discovered contacts'**
  String get discoveredContacts_export;

  /// No description provided for @discoveredContacts_import.
  ///
  /// In en, this message translates to:
  /// **'Import discovered contacts'**
  String get discoveredContacts_import;

  /// No description provided for @discoveredContacts_exported.
  ///
  /// In en, this message translates to:
  /// **'Exported discovered contacts to {path}.'**
  String discoveredContacts_exported(String path);

  /// No description provided for @discoveredContacts_exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to export discovered contacts: {error}'**
  String discoveredContacts_exportFailed(String error);

  /// No description provided for @discoveredContacts_imported.
  ///
  /// In en, this message translates to:
  /// **'Imported {count} discovered contacts.'**
  String discoveredContacts_imported(int count);

  /// No description provided for @discoveredContacts_importNoContacts.
  ///
  /// In en, this message translates to:
  /// **'No contacts found in import file.'**
  String get discoveredContacts_importNoContacts;

  /// No description provided for @discoveredContacts_importSummary.
  ///
  /// In en, this message translates to:
  /// **'Imported {imported} discovered contacts. Skipped {skipped} already known and {invalid} unreadable entries.'**
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  );

  /// No description provided for @discoveredContacts_importInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'The file is not a discovered contacts export.'**
  String get discoveredContacts_importInvalidFile;

  /// No description provided for @discoveredContacts_importTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The import file is too large (maximum {maxMb} MB).'**
  String discoveredContacts_importTooLarge(int maxMb);

  /// No description provided for @discoveredContacts_importFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to import discovered contacts: {error}'**
  String discoveredContacts_importFailed(String error);

  /// No description provided for @contacts_zeroHopAdvert.
  ///
  /// In en, this message translates to:
  /// **'Zero Hop Advert'**
  String get contacts_zeroHopAdvert;

  /// No description provided for @contacts_floodAdvert.
  ///
  /// In en, this message translates to:
  /// **'Flood Advert'**
  String get contacts_floodAdvert;

  /// No description provided for @contacts_copyAdvertToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copy Advert to Clipboard'**
  String get contacts_copyAdvertToClipboard;

  /// No description provided for @contacts_addContactFromClipboard.
  ///
  /// In en, this message translates to:
  /// **'Add Contact from Clipboard'**
  String get contacts_addContactFromClipboard;

  /// No description provided for @contacts_scanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get contacts_scanQrCode;

  /// No description provided for @contacts_scanQrInstructions.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at a MeshCore contact QR code'**
  String get contacts_scanQrInstructions;

  /// No description provided for @contacts_qrFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Scan QR from Gallery'**
  String get contacts_qrFromGallery;

  /// No description provided for @contacts_noQrCodeFound.
  ///
  /// In en, this message translates to:
  /// **'No QR code found in the selected image.'**
  String get contacts_noQrCodeFound;

  /// No description provided for @contacts_qrGalleryFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the gallery.'**
  String get contacts_qrGalleryFailed;

  /// No description provided for @contacts_ShareContact.
  ///
  /// In en, this message translates to:
  /// **'Copy contact to Clipboard'**
  String get contacts_ShareContact;

  /// No description provided for @contacts_ShareContactZeroHop.
  ///
  /// In en, this message translates to:
  /// **'Share contact by advert'**
  String get contacts_ShareContactZeroHop;

  /// No description provided for @contacts_zeroHopContactAdvertSent.
  ///
  /// In en, this message translates to:
  /// **'Sent contact by advert.'**
  String get contacts_zeroHopContactAdvertSent;

  /// No description provided for @contacts_zeroHopContactAdvertFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send contact.'**
  String get contacts_zeroHopContactAdvertFailed;

  /// No description provided for @contacts_contactAdvertCopied.
  ///
  /// In en, this message translates to:
  /// **'Advert copied to Clipboard.'**
  String get contacts_contactAdvertCopied;

  /// No description provided for @contacts_contactAdvertCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Copying advert to Clipboard failed.'**
  String get contacts_contactAdvertCopyFailed;

  /// No description provided for @notification_activityTitle.
  ///
  /// In en, this message translates to:
  /// **'MeshCore Activity'**
  String get notification_activityTitle;

  /// Title of the low battery notification
  ///
  /// In en, this message translates to:
  /// **'Low battery'**
  String get notification_lowBatteryTitle;

  /// Body of the low battery notification; deviceName is the connected radio's node name
  ///
  /// In en, this message translates to:
  /// **'{deviceName} battery is at {percent}%'**
  String notification_lowBatteryBody(String deviceName, int percent);

  /// No description provided for @notification_messagesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{message} other{messages}}'**
  String notification_messagesCount(int count);

  /// No description provided for @notification_channelMessagesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{channel message} other{channel messages}}'**
  String notification_channelMessagesCount(int count);

  /// No description provided for @notification_newNodesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{new node} other{new nodes}}'**
  String notification_newNodesCount(int count);

  /// No description provided for @notification_newTypeDiscovered.
  ///
  /// In en, this message translates to:
  /// **'New {contactType} discovered'**
  String notification_newTypeDiscovered(String contactType);

  /// No description provided for @notification_receivedNewMessage.
  ///
  /// In en, this message translates to:
  /// **'Received new message'**
  String get notification_receivedNewMessage;

  /// No description provided for @notification_sharedLocation.
  ///
  /// In en, this message translates to:
  /// **'Shared a location'**
  String get notification_sharedLocation;

  /// No description provided for @notification_sharedLocationNamed.
  ///
  /// In en, this message translates to:
  /// **'Shared a location: {label}'**
  String notification_sharedLocationNamed(String label);

  /// No description provided for @notification_reacted.
  ///
  /// In en, this message translates to:
  /// **'Reacted {emoji}'**
  String notification_reacted(String emoji);

  /// No description provided for @notification_sentGif.
  ///
  /// In en, this message translates to:
  /// **'Sent a GIF'**
  String get notification_sentGif;

  /// No description provided for @notification_sentImage.
  ///
  /// In en, this message translates to:
  /// **'Sent an image'**
  String get notification_sentImage;

  /// No description provided for @notification_actionReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get notification_actionReply;

  /// No description provided for @notification_actionMarkRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get notification_actionMarkRead;

  /// No description provided for @notification_actionMuteChannel.
  ///
  /// In en, this message translates to:
  /// **'Mute channel'**
  String get notification_actionMuteChannel;

  /// No description provided for @notification_replyHint.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get notification_replyHint;

  /// No description provided for @notification_you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get notification_you;

  /// No description provided for @notification_replyFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Reply not sent'**
  String get notification_replyFailedTitle;

  /// No description provided for @notification_replyNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected to a radio. Reconnect in MeshCore Open and send your reply again.'**
  String get notification_replyNotConnected;

  /// No description provided for @notification_replyTooLong.
  ///
  /// In en, this message translates to:
  /// **'Your reply is too long to send from a notification. Send it from MeshCore Open instead.'**
  String get notification_replyTooLong;

  /// No description provided for @notification_replyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This conversation is no longer on the connected radio.'**
  String get notification_replyUnavailable;

  /// No description provided for @notification_replySendFailed.
  ///
  /// In en, this message translates to:
  /// **'Your reply may not have been sent. Check in MeshCore Open and try again.'**
  String get notification_replySendFailed;

  /// No description provided for @notification_replyAppNotRunning.
  ///
  /// In en, this message translates to:
  /// **'MeshCore Open isn\'t running. Open it and send your reply again.'**
  String get notification_replyAppNotRunning;

  /// No description provided for @export_messagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get export_messagesTitle;

  /// No description provided for @export_messagesDescription.
  ///
  /// In en, this message translates to:
  /// **'Bookmarked messages, saved as a Markdown file.'**
  String get export_messagesDescription;

  /// No description provided for @export_locationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact locations'**
  String get export_locationsTitle;

  /// No description provided for @export_locationsDescription.
  ///
  /// In en, this message translates to:
  /// **'Contacts with a known location, saved as a GPX file for map apps.'**
  String get export_locationsDescription;

  /// No description provided for @settings_exportBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get settings_exportBookmarks;

  /// No description provided for @settings_exportBookmarksSuccess.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks exported.'**
  String get settings_exportBookmarksSuccess;

  /// No description provided for @settings_exportBookmarksNoBookmarks.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks to export.'**
  String get settings_exportBookmarksNoBookmarks;

  /// No description provided for @settings_gpxExportRepeaters.
  ///
  /// In en, this message translates to:
  /// **'Repeaters and Rooms'**
  String get settings_gpxExportRepeaters;

  /// No description provided for @settings_gpxExportContacts.
  ///
  /// In en, this message translates to:
  /// **'Users / Companions'**
  String get settings_gpxExportContacts;

  /// No description provided for @settings_gpxExportAll.
  ///
  /// In en, this message translates to:
  /// **'All contacts'**
  String get settings_gpxExportAll;

  /// No description provided for @settings_gpxExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Successfully exported GPX file.'**
  String get settings_gpxExportSuccess;

  /// No description provided for @settings_gpxExportNoContacts.
  ///
  /// In en, this message translates to:
  /// **'No contacts to export.'**
  String get settings_gpxExportNoContacts;

  /// No description provided for @settings_gpxExportError.
  ///
  /// In en, this message translates to:
  /// **'There was an error when exporting.'**
  String get settings_gpxExportError;

  /// No description provided for @settings_gpxExportRepeatersRoom.
  ///
  /// In en, this message translates to:
  /// **'Repeater & room server locations'**
  String get settings_gpxExportRepeatersRoom;

  /// No description provided for @settings_gpxExportChat.
  ///
  /// In en, this message translates to:
  /// **'Companion locations'**
  String get settings_gpxExportChat;

  /// No description provided for @settings_gpxExportAllContacts.
  ///
  /// In en, this message translates to:
  /// **'All contacts locations'**
  String get settings_gpxExportAllContacts;

  /// No description provided for @settings_gpxExportShareText.
  ///
  /// In en, this message translates to:
  /// **'Map data exported from meshcore-open'**
  String get settings_gpxExportShareText;

  /// No description provided for @settings_gpxExportShareSubject.
  ///
  /// In en, this message translates to:
  /// **'meshcore-open GPX map data export'**
  String get settings_gpxExportShareSubject;

  /// No description provided for @snrIndicator_lastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen'**
  String get snrIndicator_lastSeen;

  /// No description provided for @snrIndicator_unknownRepeater.
  ///
  /// In en, this message translates to:
  /// **'Unknown repeater'**
  String get snrIndicator_unknownRepeater;

  /// No description provided for @snrIndicator_unknownRepeaterHint.
  ///
  /// In en, this message translates to:
  /// **'This repeater isn\'t in your contacts yet. Its name, location and options appear once your radio receives its advert.'**
  String get snrIndicator_unknownRepeaterHint;

  /// No description provided for @contactsSettings_title.
  ///
  /// In en, this message translates to:
  /// **'Contacts settings'**
  String get contactsSettings_title;

  /// No description provided for @contactsSettings_autoAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-add contacts'**
  String get contactsSettings_autoAddTitle;

  /// No description provided for @contactsSettings_autoAddDescription.
  ///
  /// In en, this message translates to:
  /// **'Add newly heard nodes of these types to the radio\'s contacts. Others can be added later from Discovered Contacts.'**
  String get contactsSettings_autoAddDescription;

  /// No description provided for @contactsSettings_otherTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact List Limits'**
  String get contactsSettings_otherTitle;

  /// No description provided for @contactsSettings_autoAddUsersTitle.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get contactsSettings_autoAddUsersTitle;

  /// No description provided for @contactsSettings_autoAddRepeatersTitle.
  ///
  /// In en, this message translates to:
  /// **'Repeaters'**
  String get contactsSettings_autoAddRepeatersTitle;

  /// No description provided for @contactsSettings_autoAddRoomServersTitle.
  ///
  /// In en, this message translates to:
  /// **'Room servers'**
  String get contactsSettings_autoAddRoomServersTitle;

  /// No description provided for @contactsSettings_autoAddSensorsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sensors'**
  String get contactsSettings_autoAddSensorsTitle;

  /// No description provided for @contactsSettings_overwriteOldestTitle.
  ///
  /// In en, this message translates to:
  /// **'Overwrite oldest'**
  String get contactsSettings_overwriteOldestTitle;

  /// No description provided for @contactsSettings_overwriteOldestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Replace the oldest non-favorited contact when the radio\'s contact list is full.'**
  String get contactsSettings_overwriteOldestSubtitle;

  /// No description provided for @contactsSettings_hopLimit.
  ///
  /// In en, this message translates to:
  /// **'Hop limit'**
  String get contactsSettings_hopLimit;

  /// No description provided for @contactsSettings_hopLimitOption.
  ///
  /// In en, this message translates to:
  /// **'{hops, plural, =0{No limit} =1{1 (direct only)} other{{hops}}}'**
  String contactsSettings_hopLimitOption(int hops);

  /// No description provided for @contactsSettings_hopLimitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The radio only auto-adds contacts under this many hops. Discovered Contacts still saves them all.'**
  String get contactsSettings_hopLimitSubtitle;

  /// No description provided for @contactsSettings_evictDiscoveredContactsTitle.
  ///
  /// In en, this message translates to:
  /// **'Limit discovered contacts'**
  String get contactsSettings_evictDiscoveredContactsTitle;

  /// No description provided for @contactsSettings_evictDiscoveredContactsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The app sets a {limit} entry limit to the discovered contacts list, older contacts are evicted when the limit is reached. Disable to have no limits.'**
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit);

  /// No description provided for @discoveredContacts_Title.
  ///
  /// In en, this message translates to:
  /// **'Discovered Contacts'**
  String get discoveredContacts_Title;

  /// No description provided for @discoveredContacts_noMatching.
  ///
  /// In en, this message translates to:
  /// **'No matching contacts'**
  String get discoveredContacts_noMatching;

  /// No description provided for @discoveredContacts_searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search discovered contacts'**
  String get discoveredContacts_searchHint;

  /// No description provided for @discoveredContacts_contactAdded.
  ///
  /// In en, this message translates to:
  /// **'Contact added'**
  String get discoveredContacts_contactAdded;

  /// No description provided for @discoveredContacts_addContact.
  ///
  /// In en, this message translates to:
  /// **'Add Contact'**
  String get discoveredContacts_addContact;

  /// No description provided for @discoveredContacts_copyContact.
  ///
  /// In en, this message translates to:
  /// **'Copy Contact to clipboard'**
  String get discoveredContacts_copyContact;

  /// No description provided for @discoveredContacts_deleteContact.
  ///
  /// In en, this message translates to:
  /// **'Delete Discovered Contact'**
  String get discoveredContacts_deleteContact;

  /// No description provided for @discoveredContacts_deleteContactAll.
  ///
  /// In en, this message translates to:
  /// **'Delete All Discovered Contacts'**
  String get discoveredContacts_deleteContactAll;

  /// No description provided for @discoveredContacts_deleteContactAllContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all discovered contacts?'**
  String get discoveredContacts_deleteContactAllContent;

  /// No description provided for @discoveredContacts_scan.
  ///
  /// In en, this message translates to:
  /// **'Scan for nearby nodes'**
  String get discoveredContacts_scan;

  /// No description provided for @discoveredContacts_scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Nearby nodes'**
  String get discoveredContacts_scanTitle;

  /// No description provided for @discoveredContacts_scanExplanation.
  ///
  /// In en, this message translates to:
  /// **'Asks nodes within direct radio range to identify themselves. Repeaters and sensors answer. Room servers and companions usually don\'t.'**
  String get discoveredContacts_scanExplanation;

  /// No description provided for @discoveredContacts_scanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning…'**
  String get discoveredContacts_scanning;

  /// No description provided for @discoveredContacts_scanFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 node found} other{{count} nodes found}}'**
  String discoveredContacts_scanFound(int count);

  /// No description provided for @discoveredContacts_scanNoResults.
  ///
  /// In en, this message translates to:
  /// **'No nodes answered. Repeaters limit how often they reply, so try again in a minute.'**
  String get discoveredContacts_scanNoResults;

  /// No description provided for @discoveredContacts_scanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get discoveredContacts_scanAgain;

  /// No description provided for @discoveredContacts_scanFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the scan request.'**
  String get discoveredContacts_scanFailed;

  /// No description provided for @discoveredContacts_scanSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal {snr} dB · they heard us at {remoteSnr} dB'**
  String discoveredContacts_scanSignal(String snr, String remoteSnr);

  /// No description provided for @discoveredContacts_scanInContacts.
  ///
  /// In en, this message translates to:
  /// **'Already in contacts'**
  String get discoveredContacts_scanInContacts;

  /// No description provided for @discoveredContacts_scanNameLater.
  ///
  /// In en, this message translates to:
  /// **'Name appears after its next advert'**
  String get discoveredContacts_scanNameLater;

  /// No description provided for @chat_sendCooldown.
  ///
  /// In en, this message translates to:
  /// **'Please wait a moment before sending again.'**
  String get chat_sendCooldown;

  /// No description provided for @appSettings_jumpToOldestUnread.
  ///
  /// In en, this message translates to:
  /// **'Jump to oldest unread'**
  String get appSettings_jumpToOldestUnread;

  /// No description provided for @appSettings_jumpToOldestUnreadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When opening a chat with unread messages, scroll to the first unread instead of the latest.'**
  String get appSettings_jumpToOldestUnreadSubtitle;

  /// No description provided for @appSettings_autoFetchRepeaterSettings.
  ///
  /// In en, this message translates to:
  /// **'Auto-fetch repeater settings'**
  String get appSettings_autoFetchRepeaterSettings;

  /// No description provided for @appSettings_autoFetchRepeaterSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Request every setting when opening a repeater\'s settings. Each one is a separate request over LoRa, so this is slow and uses airtime. When off, tap Refresh All or refresh individual sections.'**
  String get appSettings_autoFetchRepeaterSettingsSubtitle;

  /// No description provided for @appSettings_languageHu.
  ///
  /// In en, this message translates to:
  /// **'Hungarian'**
  String get appSettings_languageHu;

  /// No description provided for @appSettings_languageJa.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get appSettings_languageJa;

  /// No description provided for @appSettings_languageKo.
  ///
  /// In en, this message translates to:
  /// **'Korean'**
  String get appSettings_languageKo;

  /// No description provided for @radioStats_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Radio & mesh stats'**
  String get radioStats_tooltip;

  /// No description provided for @radioStats_screenTitle.
  ///
  /// In en, this message translates to:
  /// **'Radio Stats'**
  String get radioStats_screenTitle;

  /// No description provided for @radioStats_sectionSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get radioStats_sectionSignal;

  /// No description provided for @radioStats_sectionAirtime.
  ///
  /// In en, this message translates to:
  /// **'Airtime'**
  String get radioStats_sectionAirtime;

  /// No description provided for @radioStats_firmwareTooOld.
  ///
  /// In en, this message translates to:
  /// **'Radio Stats needs companion firmware v1.11 or newer'**
  String get radioStats_firmwareTooOld;

  /// No description provided for @radioStats_waiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for data'**
  String get radioStats_waiting;

  /// No description provided for @radioStats_stripNoise.
  ///
  /// In en, this message translates to:
  /// **'Noise floor: {noiseDbm} dBm'**
  String radioStats_stripNoise(int noiseDbm);

  /// No description provided for @radioStats_stripWaiting.
  ///
  /// In en, this message translates to:
  /// **'Fetching radio stats…'**
  String get radioStats_stripWaiting;

  /// No description provided for @radioStats_settingsTile.
  ///
  /// In en, this message translates to:
  /// **'Radio Stats'**
  String get radioStats_settingsTile;

  /// No description provided for @translation_title.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get translation_title;

  /// No description provided for @imageMessages_enableTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable image messages'**
  String get imageMessages_enableTitle;

  /// No description provided for @imageMessages_enableSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send images over the mesh. Requires a one-time image model download.'**
  String get imageMessages_enableSubtitle;

  /// No description provided for @imageMessages_modelSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Image model'**
  String get imageMessages_modelSectionTitle;

  /// No description provided for @imageMessages_downloadModel.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get imageMessages_downloadModel;

  /// No description provided for @imageMessages_cancelDownload.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get imageMessages_cancelDownload;

  /// No description provided for @imageMessages_removeModel.
  ///
  /// In en, this message translates to:
  /// **'Remove model'**
  String get imageMessages_removeModel;

  /// No description provided for @imageMessages_modelReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get imageMessages_modelReady;

  /// No description provided for @imageMessages_modelNotPublished.
  ///
  /// In en, this message translates to:
  /// **'Not published yet — this build cannot download it.'**
  String get imageMessages_modelNotPublished;

  /// No description provided for @imageMessages_downloadFailed.
  ///
  /// In en, this message translates to:
  /// **'The image model could not be downloaded.'**
  String get imageMessages_downloadFailed;

  /// No description provided for @imageMessages_autoProcessTitle.
  ///
  /// In en, this message translates to:
  /// **'Process images automatically'**
  String get imageMessages_autoProcessTitle;

  /// No description provided for @imageMessages_autoProcessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reconstruct every image as soon as it arrives. Uses about 2 GB of memory for a second each time; leave off to reconstruct with a tap instead.'**
  String get imageMessages_autoProcessSubtitle;

  /// No description provided for @translation_enableTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable translation'**
  String get translation_enableTitle;

  /// No description provided for @translation_enableSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Translate incoming messages and allow pre-send translation.'**
  String get translation_enableSubtitle;

  /// No description provided for @translation_composerTitle.
  ///
  /// In en, this message translates to:
  /// **'Translate before sending'**
  String get translation_composerTitle;

  /// No description provided for @translation_composerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Controls the default state of the composer translation icon.'**
  String get translation_composerSubtitle;

  /// No description provided for @translation_autoIncomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-translate incoming messages'**
  String get translation_autoIncomingTitle;

  /// No description provided for @translation_autoIncomingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Translates Messages for notification and for chat or channel automatically.'**
  String get translation_autoIncomingSubtitle;

  /// No description provided for @translation_translateMessage.
  ///
  /// In en, this message translates to:
  /// **'Translate message'**
  String get translation_translateMessage;

  /// No description provided for @translation_targetLanguage.
  ///
  /// In en, this message translates to:
  /// **'Target language'**
  String get translation_targetLanguage;

  /// No description provided for @translation_useAppLanguage.
  ///
  /// In en, this message translates to:
  /// **'Use app language'**
  String get translation_useAppLanguage;

  /// No description provided for @translation_downloadedModelLabel.
  ///
  /// In en, this message translates to:
  /// **'Downloaded model'**
  String get translation_downloadedModelLabel;

  /// No description provided for @translation_presetModelLabel.
  ///
  /// In en, this message translates to:
  /// **'Preset Hugging Face model'**
  String get translation_presetModelLabel;

  /// No description provided for @translation_manualUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual model URL'**
  String get translation_manualUrlLabel;

  /// No description provided for @translation_downloadModel.
  ///
  /// In en, this message translates to:
  /// **'Download model'**
  String get translation_downloadModel;

  /// No description provided for @translation_downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get translation_downloading;

  /// No description provided for @translation_working.
  ///
  /// In en, this message translates to:
  /// **'Working...'**
  String get translation_working;

  /// No description provided for @translation_stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get translation_stop;

  /// No description provided for @translation_mergingChunks.
  ///
  /// In en, this message translates to:
  /// **'Merging downloaded chunks into final file...'**
  String get translation_mergingChunks;

  /// No description provided for @translation_downloadedModels.
  ///
  /// In en, this message translates to:
  /// **'Downloaded models'**
  String get translation_downloadedModels;

  /// No description provided for @translation_deleteModel.
  ///
  /// In en, this message translates to:
  /// **'Delete model'**
  String get translation_deleteModel;

  /// No description provided for @translation_modelDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Translation model downloaded.'**
  String get translation_modelDownloaded;

  /// No description provided for @translation_downloadStopped.
  ///
  /// In en, this message translates to:
  /// **'Download stopped.'**
  String get translation_downloadStopped;

  /// No description provided for @translation_downloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed: {error}'**
  String translation_downloadFailed(String error);

  /// No description provided for @translation_enterUrlFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter a model URL first.'**
  String get translation_enterUrlFirst;

  /// No description provided for @scanner_linuxPairingShowPin.
  ///
  /// In en, this message translates to:
  /// **'Show PIN'**
  String get scanner_linuxPairingShowPin;

  /// No description provided for @scanner_linuxPairingHidePin.
  ///
  /// In en, this message translates to:
  /// **'Hide PIN'**
  String get scanner_linuxPairingHidePin;

  /// No description provided for @scanner_linuxPairingPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth Pairing PIN'**
  String get scanner_linuxPairingPinTitle;

  /// No description provided for @scanner_linuxPairingPinPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN for {deviceName} (leave blank if none).'**
  String scanner_linuxPairingPinPrompt(String deviceName);

  /// No description provided for @translation_messageTranslation.
  ///
  /// In en, this message translates to:
  /// **'Message translation'**
  String get translation_messageTranslation;

  /// No description provided for @translation_translateBeforeSending.
  ///
  /// In en, this message translates to:
  /// **'Translate before sending'**
  String get translation_translateBeforeSending;

  /// No description provided for @translation_composerEnabledHint.
  ///
  /// In en, this message translates to:
  /// **'Messages will be translated before send.'**
  String get translation_composerEnabledHint;

  /// No description provided for @translation_composerDisabledHint.
  ///
  /// In en, this message translates to:
  /// **'Send messages in the original typed language.'**
  String get translation_composerDisabledHint;

  /// No description provided for @translation_translateTo.
  ///
  /// In en, this message translates to:
  /// **'Translate to {language}'**
  String translation_translateTo(String language);

  /// No description provided for @translation_translationOptions.
  ///
  /// In en, this message translates to:
  /// **'Translation options'**
  String get translation_translationOptions;

  /// No description provided for @translation_systemLanguage.
  ///
  /// In en, this message translates to:
  /// **'System language'**
  String get translation_systemLanguage;

  /// No description provided for @background_serviceTitle.
  ///
  /// In en, this message translates to:
  /// **'MeshCore running'**
  String get background_serviceTitle;

  /// No description provided for @background_serviceText.
  ///
  /// In en, this message translates to:
  /// **'Keeping radio connected'**
  String get background_serviceText;

  /// No description provided for @appSettings_translationModelDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted {name}'**
  String appSettings_translationModelDeleted(String name);

  /// No description provided for @appSettings_translationModelDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete: {error}'**
  String appSettings_translationModelDeleteFailed(String error);

  /// No description provided for @channels_channelUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update channel: {error}'**
  String channels_channelUpdateFailed(String error);

  /// No description provided for @contact_typeChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get contact_typeChat;

  /// No description provided for @contact_typeRepeater.
  ///
  /// In en, this message translates to:
  /// **'Repeater'**
  String get contact_typeRepeater;

  /// No description provided for @contact_typeRoom.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get contact_typeRoom;

  /// No description provided for @contact_typeSensor.
  ///
  /// In en, this message translates to:
  /// **'Sensor'**
  String get contact_typeSensor;

  /// No description provided for @contact_typeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get contact_typeUnknown;

  /// No description provided for @map_zoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get map_zoomIn;

  /// No description provided for @map_zoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get map_zoomOut;

  /// No description provided for @map_centerMap.
  ///
  /// In en, this message translates to:
  /// **'Center map'**
  String get map_centerMap;

  /// No description provided for @channels_communityShortId.
  ///
  /// In en, this message translates to:
  /// **'ID: {id}...'**
  String channels_communityShortId(String id);

  /// No description provided for @pathTrace_legendGpsConfirmed.
  ///
  /// In en, this message translates to:
  /// **'GPS confirmed'**
  String get pathTrace_legendGpsConfirmed;

  /// No description provided for @pathTrace_legendInferred.
  ///
  /// In en, this message translates to:
  /// **'Inferred position'**
  String get pathTrace_legendInferred;

  /// No description provided for @pathMap_viewSingle.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get pathMap_viewSingle;

  /// No description provided for @pathMap_viewCombined.
  ///
  /// In en, this message translates to:
  /// **'Combined'**
  String get pathMap_viewCombined;

  /// No description provided for @pathMap_play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get pathMap_play;

  /// No description provided for @pathMap_pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pathMap_pause;

  /// No description provided for @pathMap_replay.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get pathMap_replay;

  /// No description provided for @pathMap_stepBack.
  ///
  /// In en, this message translates to:
  /// **'Previous hop'**
  String get pathMap_stepBack;

  /// No description provided for @pathMap_stepForward.
  ///
  /// In en, this message translates to:
  /// **'Next hop'**
  String get pathMap_stepForward;

  /// No description provided for @pathMap_animationOn.
  ///
  /// In en, this message translates to:
  /// **'Show packet animation'**
  String get pathMap_animationOn;

  /// No description provided for @pathMap_animationOff.
  ///
  /// In en, this message translates to:
  /// **'Hide packet animation'**
  String get pathMap_animationOff;

  /// No description provided for @pathMap_hopOf.
  ///
  /// In en, this message translates to:
  /// **'Hop {current} of {total}'**
  String pathMap_hopOf(int current, int total);

  /// No description provided for @pathMap_observedPaths.
  ///
  /// In en, this message translates to:
  /// **'Observed paths: {count}'**
  String pathMap_observedPaths(int count);

  /// No description provided for @pathMap_primary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get pathMap_primary;

  /// No description provided for @pathMap_alternate.
  ///
  /// In en, this message translates to:
  /// **'Alt {index}'**
  String pathMap_alternate(int index);

  /// No description provided for @pathMap_hopCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hop} other{{count} hops}}'**
  String pathMap_hopCount(int count);

  /// No description provided for @pathMap_gpsCount.
  ///
  /// In en, this message translates to:
  /// **'{confirmed}/{total} GPS'**
  String pathMap_gpsCount(int confirmed, int total);

  /// No description provided for @pathMap_legendShared.
  ///
  /// In en, this message translates to:
  /// **'Shared segment'**
  String get pathMap_legendShared;

  /// No description provided for @pathMap_legendEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated segment'**
  String get pathMap_legendEstimated;

  /// No description provided for @pathMap_sharedNodeCount.
  ///
  /// In en, this message translates to:
  /// **'Used by {count} paths'**
  String pathMap_sharedNodeCount(int count);

  /// No description provided for @pathMap_partialAnimation.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hop has no location — the shown path is partial} other{{count} hops have no location — the shown path is partial}}'**
  String pathMap_partialAnimation(int count);

  /// No description provided for @pathMap_showAllPaths.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get pathMap_showAllPaths;

  /// No description provided for @pathMap_hidePath.
  ///
  /// In en, this message translates to:
  /// **'Hide path'**
  String get pathMap_hidePath;

  /// No description provided for @pathMap_showPath.
  ///
  /// In en, this message translates to:
  /// **'Show path'**
  String get pathMap_showPath;

  /// No description provided for @pathMap_collapsePanel.
  ///
  /// In en, this message translates to:
  /// **'Collapse panel'**
  String get pathMap_collapsePanel;

  /// No description provided for @pathMap_expandPanel.
  ///
  /// In en, this message translates to:
  /// **'Expand panel'**
  String get pathMap_expandPanel;

  /// No description provided for @pathMap_expandHopList.
  ///
  /// In en, this message translates to:
  /// **'Expand hop list'**
  String get pathMap_expandHopList;

  /// No description provided for @pathMap_showMap.
  ///
  /// In en, this message translates to:
  /// **'Show map'**
  String get pathMap_showMap;

  /// No description provided for @pathMap_noLocation.
  ///
  /// In en, this message translates to:
  /// **'No location'**
  String get pathMap_noLocation;

  /// No description provided for @pathMap_followPacket.
  ///
  /// In en, this message translates to:
  /// **'Lock view to packet'**
  String get pathMap_followPacket;

  /// No description provided for @pathMap_unfollowPacket.
  ///
  /// In en, this message translates to:
  /// **'Unlock view from packet'**
  String get pathMap_unfollowPacket;

  /// No description provided for @imageSend_title.
  ///
  /// In en, this message translates to:
  /// **'Send image'**
  String get imageSend_title;

  /// No description provided for @imageSend_cropNote.
  ///
  /// In en, this message translates to:
  /// **'Resized to 512 × 512 · aspect ratio not preserved'**
  String get imageSend_cropNote;

  /// No description provided for @imageSend_lossyNote.
  ///
  /// In en, this message translates to:
  /// **'Compressed to about {bytes} bytes. The receiver\'s model reconstructs it, so details will differ.'**
  String imageSend_lossyNote(int bytes);

  /// No description provided for @imageSend_viewOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get imageSend_viewOriginal;

  /// No description provided for @imageSend_viewReconstruction.
  ///
  /// In en, this message translates to:
  /// **'What recipients see'**
  String get imageSend_viewReconstruction;

  /// No description provided for @imageSend_reconstructionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This device can\'t preview the reconstruction.'**
  String get imageSend_reconstructionUnavailable;

  /// No description provided for @receivedImage_packetEchoes.
  ///
  /// In en, this message translates to:
  /// **'Packet {number}: {count, plural, =0{no repeater heard} =1{repeated once} other{repeated {count} times}}'**
  String receivedImage_packetEchoes(int number, int count);

  /// No description provided for @receivedImage_recoveryPacketEchoes.
  ///
  /// In en, this message translates to:
  /// **'Recovery packet: {count, plural, =0{no repeater heard} =1{repeated once} other{repeated {count} times}}'**
  String receivedImage_recoveryPacketEchoes(int count);

  /// No description provided for @imageSend_preparingPreview.
  ///
  /// In en, this message translates to:
  /// **'Preparing preview…'**
  String get imageSend_preparingPreview;

  /// No description provided for @imageSend_tryAnother.
  ///
  /// In en, this message translates to:
  /// **'Try another version'**
  String get imageSend_tryAnother;

  /// No description provided for @imageSend_versionsHint.
  ///
  /// In en, this message translates to:
  /// **'Each version is reconstructed a little differently. Pick the one that looks most like your photo.'**
  String get imageSend_versionsHint;

  /// No description provided for @imageSend_versionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {number}'**
  String imageSend_versionLabel(int number);

  /// No description provided for @imageSend_versionPackets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 packet} other{{count} packets}}'**
  String imageSend_versionPackets(int count);

  /// No description provided for @imageSend_modelNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'The image model isn\'t downloaded yet. Download it in Settings to send images.'**
  String get imageSend_modelNotDownloaded;

  /// No description provided for @imageSend_originalSize.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get imageSend_originalSize;

  /// No description provided for @imageSend_onAirSize.
  ///
  /// In en, this message translates to:
  /// **'On air'**
  String get imageSend_onAirSize;

  /// No description provided for @imageSend_quality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get imageSend_quality;

  /// No description provided for @imageSend_qualityStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get imageSend_qualityStandard;

  /// No description provided for @imageSend_qualityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get imageSend_qualityHigh;

  /// No description provided for @imageSend_packetsLabel.
  ///
  /// In en, this message translates to:
  /// **'Packets'**
  String get imageSend_packetsLabel;

  /// No description provided for @imageSend_airtimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time on air'**
  String get imageSend_airtimeLabel;

  /// No description provided for @imageSend_sizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Payload'**
  String get imageSend_sizeLabel;

  /// No description provided for @imageSend_packetsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{packet} other{packets}}'**
  String imageSend_packetsCount(int count);

  /// No description provided for @imageSend_range.
  ///
  /// In en, this message translates to:
  /// **'{min}–{max}'**
  String imageSend_range(String min, String max);

  /// No description provided for @imageSend_unknownValue.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get imageSend_unknownValue;

  /// No description provided for @imageSend_radioUnknownTitle.
  ///
  /// In en, this message translates to:
  /// **'Radio settings unknown'**
  String get imageSend_radioUnknownTitle;

  /// No description provided for @imageSend_radioUnknownBody.
  ///
  /// In en, this message translates to:
  /// **'Connect to a device so the time on air can be calculated.'**
  String get imageSend_radioUnknownBody;

  /// No description provided for @imageSend_longSendTitle.
  ///
  /// In en, this message translates to:
  /// **'Long transmission'**
  String get imageSend_longSendTitle;

  /// No description provided for @imageSend_longSendBody.
  ///
  /// In en, this message translates to:
  /// **'This will hold the channel for about {duration}.'**
  String imageSend_longSendBody(String duration);

  /// No description provided for @imageSend_floodNote.
  ///
  /// In en, this message translates to:
  /// **'Flood routing: every repeater in range retransmits each packet, so the channel stays busy longer than this.'**
  String get imageSend_floodNote;

  /// No description provided for @imageSend_parityTitle.
  ///
  /// In en, this message translates to:
  /// **'Add recovery packet'**
  String get imageSend_parityTitle;

  /// No description provided for @imageSend_paritySubtitle.
  ///
  /// In en, this message translates to:
  /// **'One extra packet. Group messages are not acknowledged, so this lets the receiver rebuild the image if a single packet is lost.'**
  String get imageSend_paritySubtitle;

  /// No description provided for @imageSend_send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get imageSend_send;

  /// No description provided for @imageSend_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get imageSend_cancel;

  /// No description provided for @imageSend_encodeFailed.
  ///
  /// In en, this message translates to:
  /// **'This image could not be encoded.'**
  String get imageSend_encodeFailed;

  /// No description provided for @imageSend_codecDownloading.
  ///
  /// In en, this message translates to:
  /// **'The image model is still downloading.'**
  String get imageSend_codecDownloading;

  /// No description provided for @imageSend_codecUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Image sending is not available on this device.'**
  String get imageSend_codecUnavailable;

  /// No description provided for @imageSend_codecDisabled.
  ///
  /// In en, this message translates to:
  /// **'Image messages are turned off in settings.'**
  String get imageSend_codecDisabled;

  /// No description provided for @imageSend_deviceUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This radio cannot send image packets. Connect a device running companion firmware 13 or newer.'**
  String get imageSend_deviceUnsupported;

  /// No description provided for @imageSend_directMessagesUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Images travel as group data, so they can only be sent to a channel — not in a direct message.'**
  String get imageSend_directMessagesUnsupported;

  /// No description provided for @imageSend_tooLarge.
  ///
  /// In en, this message translates to:
  /// **'That image encoded to more packets than the mesh format allows.'**
  String get imageSend_tooLarge;

  /// No description provided for @imageSend_sentConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Image sent as {count} {count, plural, =1{packet} other{packets}}.'**
  String imageSend_sentConfirmation(int count);

  /// No description provided for @imageSend_sendFailed.
  ///
  /// In en, this message translates to:
  /// **'The image could not be sent: {error}'**
  String imageSend_sendFailed(String error);

  /// No description provided for @imageSend_sendingProgress.
  ///
  /// In en, this message translates to:
  /// **'Sending image — packet {sent} of {total}'**
  String imageSend_sendingProgress(int sent, int total);

  /// No description provided for @receivedImage_senderPrefix.
  ///
  /// In en, this message translates to:
  /// **'Node {prefix}'**
  String receivedImage_senderPrefix(String prefix);

  /// No description provided for @receivedImage_incoming.
  ///
  /// In en, this message translates to:
  /// **'{received} of {total} packets'**
  String receivedImage_incoming(int received, int total);

  /// No description provided for @receivedImage_queued.
  ///
  /// In en, this message translates to:
  /// **'Waiting to decode'**
  String get receivedImage_queued;

  /// No description provided for @receivedImage_tapToDecode.
  ///
  /// In en, this message translates to:
  /// **'Tap to decode'**
  String get receivedImage_tapToDecode;

  /// No description provided for @receivedImage_decoding.
  ///
  /// In en, this message translates to:
  /// **'Reconstructing… about 1 s'**
  String get receivedImage_decoding;

  /// No description provided for @receivedImage_incomplete.
  ///
  /// In en, this message translates to:
  /// **'Image incomplete — {received} of {total} packets arrived'**
  String receivedImage_incomplete(int received, int total);

  /// No description provided for @receivedImage_corrupt.
  ///
  /// In en, this message translates to:
  /// **'Image could not be reconstructed'**
  String get receivedImage_corrupt;

  /// No description provided for @receivedImage_decoderMissing.
  ///
  /// In en, this message translates to:
  /// **'Image received — image decoding is off'**
  String get receivedImage_decoderMissing;

  /// No description provided for @receivedImage_evicted.
  ///
  /// In en, this message translates to:
  /// **'Image no longer stored'**
  String get receivedImage_evicted;

  /// No description provided for @receivedImage_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get receivedImage_retry;

  /// No description provided for @receivedImage_decodeAgain.
  ///
  /// In en, this message translates to:
  /// **'Decode again'**
  String get receivedImage_decodeAgain;

  /// No description provided for @receivedImage_openSettings.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get receivedImage_openSettings;

  /// No description provided for @receivedImage_tapToProcess.
  ///
  /// In en, this message translates to:
  /// **'Tap to process'**
  String get receivedImage_tapToProcess;

  /// No description provided for @receivedImage_save.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get receivedImage_save;

  /// No description provided for @receivedImage_shareCaption.
  ///
  /// In en, this message translates to:
  /// **'AI-reconstructed from {bytes} bytes; fine detail is generated, not transmitted.'**
  String receivedImage_shareCaption(int bytes);

  /// Permanent label burnt into the bottom of every received image that an AI model reconstructed from a tiny bitstream. Must never be empty; keep it short (one line over a narrow image).
  ///
  /// In en, this message translates to:
  /// **'AI-reconstructed'**
  String get receivedImage_syntheticBadge;

  /// No description provided for @receivedImage_packetInfo.
  ///
  /// In en, this message translates to:
  /// **'Packet info'**
  String get receivedImage_packetInfo;

  /// No description provided for @receivedImage_parityRecovered.
  ///
  /// In en, this message translates to:
  /// **'One packet was rebuilt from the recovery packet.'**
  String get receivedImage_parityRecovered;

  /// No description provided for @receivedImage_decodeTime.
  ///
  /// In en, this message translates to:
  /// **'Reconstructed in {ms} ms'**
  String receivedImage_decodeTime(int ms);

  /// No description provided for @receivedImage_saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the image'**
  String get receivedImage_saveFailed;

  /// No description provided for @receivedImage_awaiting.
  ///
  /// In en, this message translates to:
  /// **'{bytes} bytes · {packets} {packets, plural, =1{packet} other{packets}}'**
  String receivedImage_awaiting(int bytes, int packets);

  /// No description provided for @imageSend_secondsValue.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String imageSend_secondsValue(String seconds);

  /// No description provided for @imageSend_minutesSecondsValue.
  ///
  /// In en, this message translates to:
  /// **'{minutes} m {seconds} s'**
  String imageSend_minutesSecondsValue(String minutes, String seconds);

  /// Shown under the DM composer when the message is too long for the firmware's later retry attempts
  ///
  /// In en, this message translates to:
  /// **'Over 158 bytes: sent at most {count} times'**
  String chat_longMessageRetryNote(int count);

  /// Title of the review mode confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Enter review mode?'**
  String get reviewMode_dialogTitle;

  /// Body of the review mode confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Review mode connects to a simulated radio with sample contacts, channels and messages. No real radio is needed.'**
  String get reviewMode_dialogBody;

  /// Confirm button of the review mode dialog
  ///
  /// In en, this message translates to:
  /// **'Enter'**
  String get reviewMode_confirm;

  /// Cancel button of the review mode dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get reviewMode_cancel;

  /// Label of the banner shown while review mode is active
  ///
  /// In en, this message translates to:
  /// **'Review mode — simulated data'**
  String get reviewMode_banner;

  /// Banner action that makes the simulated radio deliver a message
  ///
  /// In en, this message translates to:
  /// **'Send test message'**
  String get reviewMode_sendTest;

  /// Snackbar shown after requesting a test message
  ///
  /// In en, this message translates to:
  /// **'A test message will arrive shortly.'**
  String get reviewMode_testSent;

  /// Banner action that leaves review mode
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get reviewMode_exit;

  /// Snackbar shown when review mode fails to connect
  ///
  /// In en, this message translates to:
  /// **'Could not start review mode: {error}'**
  String reviewMode_connectFailed(String error);

  /// Snackbar when the user tries to add a channel before the channel list has fully synced
  ///
  /// In en, this message translates to:
  /// **'Channels are still loading from the radio. Try again when the sync finishes.'**
  String get channels_waitForSync;

  /// Snackbar when a channel name would not fit on the radio
  ///
  /// In en, this message translates to:
  /// **'Name is too long (max {maxBytes} bytes).'**
  String channels_nameTooLong(int maxBytes);

  /// Save error when a changed repeater setting was left empty
  ///
  /// In en, this message translates to:
  /// **'{field}: enter a value'**
  String repeater_valueRequired(String field);

  /// No description provided for @repeater_floodMaxAdvert.
  ///
  /// In en, this message translates to:
  /// **'Advert flood max hops'**
  String get repeater_floodMaxAdvert;

  /// No description provided for @repeater_floodMaxAdvertHelper.
  ///
  /// In en, this message translates to:
  /// **'Maximum hops a flooded advert may travel (0-64, default 8)'**
  String get repeater_floodMaxAdvertHelper;

  /// No description provided for @repeater_floodMaxUnscoped.
  ///
  /// In en, this message translates to:
  /// **'Unscoped flood max hops'**
  String get repeater_floodMaxUnscoped;

  /// No description provided for @repeater_floodMaxUnscopedHelper.
  ///
  /// In en, this message translates to:
  /// **'Maximum hops for floods without a region scope (0-64, default 64). A low value such as 3 keeps unscoped traffic local.'**
  String get repeater_floodMaxUnscopedHelper;

  /// No description provided for @repeater_floodMaxUnscopedUnset.
  ///
  /// In en, this message translates to:
  /// **'Same as flood max'**
  String get repeater_floodMaxUnscopedUnset;

  /// No description provided for @repeater_rxDelay.
  ///
  /// In en, this message translates to:
  /// **'Receive delay'**
  String get repeater_rxDelay;

  /// No description provided for @repeater_rxDelayHelper.
  ///
  /// In en, this message translates to:
  /// **'Holds flood packets heard with a weak signal before forwarding, so strong-signal paths go first and fewer duplicates are sent (0-20, 0 turns it off).'**
  String get repeater_rxDelayHelper;

  /// No description provided for @repeater_cad.
  ///
  /// In en, this message translates to:
  /// **'Channel activity detection'**
  String get repeater_cad;

  /// No description provided for @repeater_cadHelper.
  ///
  /// In en, this message translates to:
  /// **'Listen for activity before transmitting and wait while the channel is busy. Works alongside the interference threshold.'**
  String get repeater_cadHelper;

  /// No description provided for @repeater_adcMultiplier.
  ///
  /// In en, this message translates to:
  /// **'Battery voltage calibration'**
  String get repeater_adcMultiplier;

  /// No description provided for @repeater_adcMultiplierHelper.
  ///
  /// In en, this message translates to:
  /// **'Multiplier for the battery voltage reading (0-10). 0 uses the board\'s default.'**
  String get repeater_adcMultiplierHelper;

  /// No description provided for @repeater_boardSupportNote.
  ///
  /// In en, this message translates to:
  /// **'Not every board supports this. Unsupported boards reject the change.'**
  String get repeater_boardSupportNote;

  /// No description provided for @repeater_extraSf.
  ///
  /// In en, this message translates to:
  /// **'Extra spreading factors'**
  String get repeater_extraSf;

  /// No description provided for @repeater_extraSfHelper.
  ///
  /// In en, this message translates to:
  /// **'Up to 3 more spreading factors to listen on at the same time, separated by commas (for example 9,10). Leave empty to turn off.'**
  String get repeater_extraSfHelper;

  /// No description provided for @repeater_lr2021Only.
  ///
  /// In en, this message translates to:
  /// **'Only for repeaters with an LR2021 radio. Other repeaters don\'t have this setting and reject it.'**
  String get repeater_lr2021Only;

  /// No description provided for @losMapDetailTooltip.
  ///
  /// In en, this message translates to:
  /// **'Map detail'**
  String get losMapDetailTooltip;

  /// No description provided for @losUnitsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get losUnitsTooltip;

  /// No description provided for @losDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get losDistance;

  /// No description provided for @losClearance.
  ///
  /// In en, this message translates to:
  /// **'Clearance'**
  String get losClearance;

  /// No description provided for @losBlockedBy.
  ///
  /// In en, this message translates to:
  /// **'Blocked by'**
  String get losBlockedBy;

  /// No description provided for @losObstruction.
  ///
  /// In en, this message translates to:
  /// **'Obstruction'**
  String get losObstruction;

  /// Distance of the worst obstruction from point A, e.g. "1.2 km from A"
  ///
  /// In en, this message translates to:
  /// **'{distance} from A'**
  String losDistanceFromA(String distance);

  /// Badge on the worst obstruction in the list
  ///
  /// In en, this message translates to:
  /// **'WORST'**
  String get losWorstBadge;

  /// How much an obstruction blocks the beam, e.g. "Blocked 12 m"
  ///
  /// In en, this message translates to:
  /// **'Blocked {amount}'**
  String losBlockedAmount(String amount);

  /// No description provided for @losFromA.
  ///
  /// In en, this message translates to:
  /// **'From A'**
  String get losFromA;

  /// No description provided for @losFromB.
  ///
  /// In en, this message translates to:
  /// **'From B'**
  String get losFromB;

  /// No description provided for @losElevation.
  ///
  /// In en, this message translates to:
  /// **'Elevation'**
  String get losElevation;

  /// No description provided for @losCenterOnMap.
  ///
  /// In en, this message translates to:
  /// **'Center on map'**
  String get losCenterOnMap;

  /// Line-of-sight status
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get losStatusClear;

  /// Line-of-sight status
  ///
  /// In en, this message translates to:
  /// **'Marginal'**
  String get losStatusMarginal;

  /// Line-of-sight status and legend entry
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get losStatusBlocked;

  /// Line-of-sight status while the check runs
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get losStatusCheckingShort;

  /// Line-of-sight status when there is no result
  ///
  /// In en, this message translates to:
  /// **'No result'**
  String get losStatusNoResult;

  /// Label drawn on the elevation chart at the selected point
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get losSelectedPill;

  /// No description provided for @gif_tapToLoad.
  ///
  /// In en, this message translates to:
  /// **'Tap to load GIF'**
  String get gif_tapToLoad;

  /// No description provided for @gif_loadFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Can\'t load GIF\nTap to retry'**
  String get gif_loadFailedRetry;

  /// No description provided for @qr_cameraPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera permission denied.\nPlease enable camera access in settings.'**
  String get qr_cameraPermissionDenied;

  /// No description provided for @qr_cameraUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Camera not supported on this device.'**
  String get qr_cameraUnsupported;

  /// No description provided for @qr_cameraUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera not available'**
  String get qr_cameraUnavailableTitle;

  /// No description provided for @qr_cameraUnavailableDesktop.
  ///
  /// In en, this message translates to:
  /// **'The app can\'t use the camera on Windows and Linux. Scan a QR code from a picture instead.'**
  String get qr_cameraUnavailableDesktop;

  /// No description provided for @qr_cameraStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to start camera.\n{details}'**
  String qr_cameraStartFailed(String details);

  /// QR scanner: tooltip and screen-reader name of the camera flash (torch) button
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get qr_flash;

  /// QR scanner: tooltip and screen-reader name of the button that switches between the front and back camera
  ///
  /// In en, this message translates to:
  /// **'Switch camera'**
  String get qr_switchCamera;

  /// No description provided for @imageMessages_downloadFailedWithError.
  ///
  /// In en, this message translates to:
  /// **'The image model could not be downloaded: {error}'**
  String imageMessages_downloadFailedWithError(String error);

  /// No description provided for @map_nodeId.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get map_nodeId;

  /// No description provided for @map_markerHideHint.
  ///
  /// In en, this message translates to:
  /// **'Hide: hidden until you leave the map.'**
  String get map_markerHideHint;

  /// No description provided for @map_markerRemoveHint.
  ///
  /// In en, this message translates to:
  /// **'Remove: stays hidden until you restore it from the filter menu.'**
  String get map_markerRemoveHint;

  /// No description provided for @map_markerRemoved.
  ///
  /// In en, this message translates to:
  /// **'Marker removed'**
  String get map_markerRemoved;

  /// No description provided for @map_restoreRemovedMarkers.
  ///
  /// In en, this message translates to:
  /// **'Restore removed markers'**
  String get map_restoreRemovedMarkers;

  /// No description provided for @map_restoreRemovedMarkersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count} removed'**
  String map_restoreRemovedMarkersSubtitle(int count);

  /// No description provided for @map_markersRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored {count} markers'**
  String map_markersRestored(int count);

  /// No description provided for @map_setLocationConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Set as your location?'**
  String get map_setLocationConfirmTitle;

  /// No description provided for @map_setLocationConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your node will advertise this position:\n{lat}, {lon}'**
  String map_setLocationConfirmBody(String lat, String lon);

  /// No description provided for @map_setLocationAction.
  ///
  /// In en, this message translates to:
  /// **'Set location'**
  String get map_setLocationAction;

  /// No description provided for @map_locationSetSuccess.
  ///
  /// In en, this message translates to:
  /// **'Node location updated'**
  String get map_locationSetSuccess;

  /// No description provided for @map_locationSetFailed.
  ///
  /// In en, this message translates to:
  /// **'The device did not confirm the new location. Try again.'**
  String get map_locationSetFailed;

  /// No description provided for @map_poiClusterTitle.
  ///
  /// In en, this message translates to:
  /// **'{count} markers here'**
  String map_poiClusterTitle(int count);

  /// No description provided for @map_poiClusterSemantics.
  ///
  /// In en, this message translates to:
  /// **'{count} shared markers. Tap to list them.'**
  String map_poiClusterSemantics(int count);

  /// No description provided for @map_youWithMarkers.
  ///
  /// In en, this message translates to:
  /// **'You and {count} markers'**
  String map_youWithMarkers(int count);

  /// No description provided for @map_sharedMarkerSemantics.
  ///
  /// In en, this message translates to:
  /// **'Shared marker: {label}'**
  String map_sharedMarkerSemantics(String label);

  /// No description provided for @map_nodeMarkerSemantics.
  ///
  /// In en, this message translates to:
  /// **'{name}, {type}, {status}'**
  String map_nodeMarkerSemantics(String name, String type, String status);

  /// No description provided for @map_requestLocation.
  ///
  /// In en, this message translates to:
  /// **'Update location'**
  String get map_requestLocation;

  /// No description provided for @map_locationUpdated.
  ///
  /// In en, this message translates to:
  /// **'Location updated'**
  String get map_locationUpdated;

  /// No description provided for @map_locationNotShared.
  ///
  /// In en, this message translates to:
  /// **'{name} replied without a location'**
  String map_locationNotShared(String name);

  /// No description provided for @map_locationRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'No reply from {name}'**
  String map_locationRequestFailed(String name);

  /// No description provided for @mapCache_zoomLevel.
  ///
  /// In en, this message translates to:
  /// **'Zoom {zoom}'**
  String mapCache_zoomLevel(int zoom);

  /// No description provided for @mapCache_sizeBytes.
  ///
  /// In en, this message translates to:
  /// **'{size} B'**
  String mapCache_sizeBytes(String size);

  /// No description provided for @mapCache_sizeKilobytes.
  ///
  /// In en, this message translates to:
  /// **'{size} KB'**
  String mapCache_sizeKilobytes(String size);

  /// No description provided for @mapCache_sizeMegabytes.
  ///
  /// In en, this message translates to:
  /// **'{size} MB'**
  String mapCache_sizeMegabytes(String size);

  /// No description provided for @mapCache_sizeGigabytes.
  ///
  /// In en, this message translates to:
  /// **'{size} GB'**
  String mapCache_sizeGigabytes(String size);

  /// No description provided for @mapCache_downloadCancelled.
  ///
  /// In en, this message translates to:
  /// **'Download cancelled. Cached {count} tiles.'**
  String mapCache_downloadCancelled(int count);

  /// No description provided for @mapCache_tooManyTilesTitle.
  ///
  /// In en, this message translates to:
  /// **'Area too large'**
  String get mapCache_tooManyTilesTitle;

  /// No description provided for @mapCache_tooManyTiles.
  ///
  /// In en, this message translates to:
  /// **'This area needs {count} tiles, more than the limit of {max}. Pick a smaller area or lower the maximum zoom.'**
  String mapCache_tooManyTiles(int count, int max);

  /// No description provided for @chat_clearChatConfirm.
  ///
  /// In en, this message translates to:
  /// **'This erases every message in this conversation from this device. It cannot be undone.'**
  String get chat_clearChatConfirm;

  /// No description provided for @channels_clearChatConfirm.
  ///
  /// In en, this message translates to:
  /// **'This erases every message in this channel from this device, including received images. It cannot be undone.'**
  String get channels_clearChatConfirm;

  /// No description provided for @channels_timeNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get channels_timeNow;

  /// No description provided for @channels_timeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String channels_timeMinutes(int minutes);

  /// No description provided for @channels_timeHours.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String channels_timeHours(int hours);

  /// No description provided for @channels_timeDays.
  ///
  /// In en, this message translates to:
  /// **'{days}d'**
  String channels_timeDays(int days);

  /// No description provided for @channels_indexChip.
  ///
  /// In en, this message translates to:
  /// **'CH {index}'**
  String channels_indexChip(int index);

  /// No description provided for @reaction_unknownSender.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get reaction_unknownSender;

  /// No description provided for @pathMap_noSelfGpsFix.
  ///
  /// In en, this message translates to:
  /// **'Local node has no GPS fix'**
  String get pathMap_noSelfGpsFix;

  /// No description provided for @pathTrace_sendFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the path trace: {error}'**
  String pathTrace_sendFailed(String error);

  /// No description provided for @losErrorNoInternet.
  ///
  /// In en, this message translates to:
  /// **'Elevation data needs an internet connection'**
  String get losErrorNoInternet;

  /// No description provided for @losResultStale.
  ///
  /// In en, this message translates to:
  /// **'Out of date: antenna height changed'**
  String get losResultStale;

  /// No description provided for @losSnrValue.
  ///
  /// In en, this message translates to:
  /// **'{snr} dB'**
  String losSnrValue(String snr);

  /// No description provided for @losFrequencyValue.
  ///
  /// In en, this message translates to:
  /// **'{frequency} MHz'**
  String losFrequencyValue(String frequency);

  /// No description provided for @losKFactorValue.
  ///
  /// In en, this message translates to:
  /// **'k={kFactor}'**
  String losKFactorValue(String kFactor);

  /// No description provided for @losEndpointA.
  ///
  /// In en, this message translates to:
  /// **'A'**
  String get losEndpointA;

  /// No description provided for @losEndpointB.
  ///
  /// In en, this message translates to:
  /// **'B'**
  String get losEndpointB;

  /// No description provided for @units_km.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get units_km;

  /// No description provided for @units_mi.
  ///
  /// In en, this message translates to:
  /// **'mi'**
  String get units_mi;

  /// No description provided for @units_m.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get units_m;

  /// No description provided for @units_ft.
  ///
  /// In en, this message translates to:
  /// **'ft'**
  String get units_ft;

  /// No description provided for @telemetry_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading telemetry…'**
  String get telemetry_loading;

  /// No description provided for @telemetry_axisValue.
  ///
  /// In en, this message translates to:
  /// **'X: {x}, Y: {y}, Z: {z}'**
  String telemetry_axisValue(String x, String y, String z);

  /// No description provided for @telemetry_colourValue.
  ///
  /// In en, this message translates to:
  /// **'R: {red}, G: {green}, B: {blue}'**
  String telemetry_colourValue(String red, String green, String blue);

  /// No description provided for @telemetry_altitudeValueFeet.
  ///
  /// In en, this message translates to:
  /// **'{feet} ft'**
  String telemetry_altitudeValueFeet(String feet);

  /// No description provided for @telemetry_distanceValueFeet.
  ///
  /// In en, this message translates to:
  /// **'{feet} ft'**
  String telemetry_distanceValueFeet(String feet);

  /// No description provided for @settings_notConnectedError.
  ///
  /// In en, this message translates to:
  /// **'Not connected to a radio. Connect and try again.'**
  String get settings_notConnectedError;

  /// No description provided for @settings_requiresConnection.
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to use this'**
  String get settings_requiresConnection;

  /// No description provided for @settings_txPowerInvalidRange.
  ///
  /// In en, this message translates to:
  /// **'Invalid TX power ({min} to {max} dBm)'**
  String settings_txPowerInvalidRange(int min, int max);

  /// No description provided for @settings_contactSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Contact settings saved'**
  String get settings_contactSettingsSaved;

  /// No description provided for @settings_locationClearHelper.
  ///
  /// In en, this message translates to:
  /// **'Leave both fields empty to remove your location.'**
  String get settings_locationClearHelper;

  /// No description provided for @settings_locationCleared.
  ///
  /// In en, this message translates to:
  /// **'Location removed'**
  String get settings_locationCleared;

  /// No description provided for @settings_regionFetchDiscovering.
  ///
  /// In en, this message translates to:
  /// **'Looking for nearby repeaters…'**
  String get settings_regionFetchDiscovering;

  /// No description provided for @settings_regionFetchProgress.
  ///
  /// In en, this message translates to:
  /// **'Asking repeater {current} of {total}…'**
  String settings_regionFetchProgress(int current, int total);

  /// No description provided for @settings_regionFetchNoRepeaters.
  ///
  /// In en, this message translates to:
  /// **'No repeaters are known yet. Add a repeater as a contact or wait for one to advertise, then try again.'**
  String get settings_regionFetchNoRepeaters;

  /// No description provided for @settings_regionFetchNoneResponded.
  ///
  /// In en, this message translates to:
  /// **'No nearby repeaters answered. Move closer to a repeater and try again.'**
  String get settings_regionFetchNoneResponded;

  /// No description provided for @appSettings_sourceSummary.
  ///
  /// In en, this message translates to:
  /// **'{label} - {description}'**
  String appSettings_sourceSummary(String label, String description);

  /// No description provided for @appSettings_routingSection.
  ///
  /// In en, this message translates to:
  /// **'Routing'**
  String get appSettings_routingSection;

  /// No description provided for @appSettings_resetRoutingToDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset routing settings to defaults'**
  String get appSettings_resetRoutingToDefault;

  /// No description provided for @appSettings_resetRoutingToDefaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore the routing settings in this section to their defaults'**
  String get appSettings_resetRoutingToDefaultSubtitle;

  /// No description provided for @appSettings_routingResetToDefault.
  ///
  /// In en, this message translates to:
  /// **'Routing settings reset to defaults'**
  String get appSettings_routingResetToDefault;

  /// No description provided for @appSettings_imageMessagesSection.
  ///
  /// In en, this message translates to:
  /// **'Image messages'**
  String get appSettings_imageMessagesSection;

  /// No description provided for @appSettings_showApiKey.
  ///
  /// In en, this message translates to:
  /// **'Show API key'**
  String get appSettings_showApiKey;

  /// No description provided for @appSettings_hideApiKey.
  ///
  /// In en, this message translates to:
  /// **'Hide API key'**
  String get appSettings_hideApiKey;

  /// No description provided for @translation_defaultModelName.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get translation_defaultModelName;

  /// No description provided for @translation_downloadProgressBytes.
  ///
  /// In en, this message translates to:
  /// **'{fileName}: {current} MB'**
  String translation_downloadProgressBytes(String fileName, String current);

  /// No description provided for @translation_downloadProgressTotal.
  ///
  /// In en, this message translates to:
  /// **'{fileName}: {current} / {total} MB ({percent}%)'**
  String translation_downloadProgressTotal(
    String fileName,
    String current,
    String total,
    String percent,
  );

  /// No description provided for @translation_downloadedModelDetails.
  ///
  /// In en, this message translates to:
  /// **'{size} MB • {source}'**
  String translation_downloadedModelDetails(String size, String source);

  /// No description provided for @repeater_radioDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Radio disconnected'**
  String get repeater_radioDisconnected;

  /// No description provided for @repeater_radioDisconnectedHint.
  ///
  /// In en, this message translates to:
  /// **'Reconnect to your radio to send commands, refresh or save changes.'**
  String get repeater_radioDisconnectedHint;

  /// No description provided for @repeater_cliSend.
  ///
  /// In en, this message translates to:
  /// **'Send command'**
  String get repeater_cliSend;

  /// No description provided for @repeater_cliCopyTranscript.
  ///
  /// In en, this message translates to:
  /// **'Copy transcript'**
  String get repeater_cliCopyTranscript;

  /// No description provided for @repeater_cliShareTranscript.
  ///
  /// In en, this message translates to:
  /// **'Share transcript'**
  String get repeater_cliShareTranscript;

  /// No description provided for @repeater_cliTranscriptCopied.
  ///
  /// In en, this message translates to:
  /// **'Transcript copied'**
  String get repeater_cliTranscriptCopied;

  /// No description provided for @repeater_cliClearHistoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear the command history? This cannot be undone.'**
  String get repeater_cliClearHistoryConfirm;

  /// No description provided for @repeater_cliSearchCommands.
  ///
  /// In en, this message translates to:
  /// **'Search commands'**
  String get repeater_cliSearchCommands;

  /// No description provided for @repeater_cliNoMatchingCommands.
  ///
  /// In en, this message translates to:
  /// **'No matching commands'**
  String get repeater_cliNoMatchingCommands;

  /// No description provided for @debugLog_clearConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear all log entries? This cannot be undone.'**
  String get debugLog_clearConfirm;

  /// No description provided for @repeater_unsavedChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get repeater_unsavedChangesTitle;

  /// No description provided for @repeater_unsavedChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'You have changes that haven\'t been saved to the repeater.'**
  String get repeater_unsavedChangesMessage;

  /// No description provided for @repeater_discardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get repeater_discardChanges;

  /// No description provided for @repeater_actionSentNoReply.
  ///
  /// In en, this message translates to:
  /// **'{action}: command sent. The repeater does not reply to this command.'**
  String repeater_actionSentNoReply(String action);

  /// No description provided for @repeater_invalidSettingValue.
  ///
  /// In en, this message translates to:
  /// **'{setting}: {value} is not valid'**
  String repeater_invalidSettingValue(String setting, String value);

  /// No description provided for @repeater_prvKeyLengthError.
  ///
  /// In en, this message translates to:
  /// **'Private key must be exactly {length} hex characters'**
  String repeater_prvKeyLengthError(int length);

  /// No description provided for @contacts_advertFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send advertisement'**
  String get contacts_advertFailed;

  /// No description provided for @contacts_manageGroups.
  ///
  /// In en, this message translates to:
  /// **'Manage groups'**
  String get contacts_manageGroups;

  /// No description provided for @contacts_keyPrefixSemantics.
  ///
  /// In en, this message translates to:
  /// **'Key prefix {prefix}'**
  String contacts_keyPrefixSemantics(String prefix);

  /// No description provided for @community_shortId.
  ///
  /// In en, this message translates to:
  /// **'ID: {id}…'**
  String community_shortId(String id);

  /// No description provided for @tcpConnectedToHeader.
  ///
  /// In en, this message translates to:
  /// **'Connected to'**
  String get tcpConnectedToHeader;

  /// No description provided for @usbChooseSerialPort.
  ///
  /// In en, this message translates to:
  /// **'Choose serial port'**
  String get usbChooseSerialPort;

  /// No description provided for @neighbors_durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String neighbors_durationSeconds(String seconds);

  /// No description provided for @neighbors_durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m {seconds}s'**
  String neighbors_durationMinutes(int minutes, String seconds);

  /// No description provided for @neighbors_durationHours.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String neighbors_durationHours(int hours, int minutes);

  /// No description provided for @neighbors_durationDays.
  ///
  /// In en, this message translates to:
  /// **'{days}d {hours}h'**
  String neighbors_durationDays(int days, int hours);

  /// No description provided for @networkMap_settingsSection.
  ///
  /// In en, this message translates to:
  /// **'Network map'**
  String get networkMap_settingsSection;

  /// No description provided for @networkMap_uploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Share what my radio hears'**
  String get networkMap_uploadTitle;

  /// No description provided for @networkMap_uploadExplanation.
  ///
  /// In en, this message translates to:
  /// **'When this is on and your radio is connected, the app sends a short summary of the packets your radio hears to the MeshCore Open network map, so everyone can see which repeaters exist and how they link up. It sends each packet\'s type, route, hops, signal strength and size, plus repeater names and rough locations from their own adverts. It never sends message text, who is talking to whom, channel names, your contacts or your exact position: locations are rounded to about 2 km, and your app gets a new random ID every day.'**
  String get networkMap_uploadExplanation;

  /// No description provided for @networkMap_whatWeCollect.
  ///
  /// In en, this message translates to:
  /// **'What we collect'**
  String get networkMap_whatWeCollect;

  /// No description provided for @networkMap_promptTitle.
  ///
  /// In en, this message translates to:
  /// **'Help build the network map?'**
  String get networkMap_promptTitle;

  /// No description provided for @networkMap_promptBody.
  ///
  /// In en, this message translates to:
  /// **'MeshCore Open can share what your radio hears with the public network map at map.meshcoreopen.org, so everyone can see which repeaters exist and how they link up.\n\nIt never sends message text, who is talking to whom, channel names, your contacts or your exact position. Locations are rounded to about 2 km.'**
  String get networkMap_promptBody;

  /// No description provided for @networkMap_promptSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'You can change this any time in Settings → App settings → Network map.'**
  String get networkMap_promptSettingsHint;

  /// No description provided for @networkMap_promptAccept.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get networkMap_promptAccept;

  /// No description provided for @networkMap_promptDecline.
  ///
  /// In en, this message translates to:
  /// **'No thanks'**
  String get networkMap_promptDecline;

  /// No description provided for @networkMap_statusOff.
  ///
  /// In en, this message translates to:
  /// **'Off. Nothing is sent.'**
  String get networkMap_statusOff;

  /// No description provided for @networkMap_statusWaiting.
  ///
  /// In en, this message translates to:
  /// **'On. Waiting for a radio connection.'**
  String get networkMap_statusWaiting;

  /// No description provided for @networkMap_statusNothingSent.
  ///
  /// In en, this message translates to:
  /// **'On. Nothing sent yet.'**
  String get networkMap_statusNothingSent;

  /// No description provided for @networkMap_statusLastSent.
  ///
  /// In en, this message translates to:
  /// **'Last sent {time}. {count} packets today.'**
  String networkMap_statusLastSent(String time, int count);

  /// No description provided for @networkMap_sourceLocal.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get networkMap_sourceLocal;

  /// No description provided for @networkMap_sourceOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get networkMap_sourceOnline;

  /// No description provided for @networkMap_sourceBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get networkMap_sourceBoth;

  /// No description provided for @networkMap_sourceLocalHint.
  ///
  /// In en, this message translates to:
  /// **'Nodes your radio has heard'**
  String get networkMap_sourceLocalHint;

  /// No description provided for @networkMap_sourceOnlineHint.
  ///
  /// In en, this message translates to:
  /// **'Repeaters from the online network map'**
  String get networkMap_sourceOnlineHint;

  /// No description provided for @networkMap_sourceBothHint.
  ///
  /// In en, this message translates to:
  /// **'Your radio\'s nodes plus the online network map'**
  String get networkMap_sourceBothHint;

  /// No description provided for @networkMap_zoomInHint.
  ///
  /// In en, this message translates to:
  /// **'Zoom in to see the online network map'**
  String get networkMap_zoomInHint;

  /// No description provided for @networkMap_loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the online network map'**
  String get networkMap_loadFailed;

  /// No description provided for @networkMap_inYourContacts.
  ///
  /// In en, this message translates to:
  /// **'In your contacts'**
  String get networkMap_inYourContacts;

  /// No description provided for @networkMap_status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get networkMap_status;

  /// No description provided for @networkMap_statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active in the last hour'**
  String get networkMap_statusActive;

  /// No description provided for @networkMap_statusRecent.
  ///
  /// In en, this message translates to:
  /// **'Heard in the last day'**
  String get networkMap_statusRecent;

  /// No description provided for @networkMap_statusStale.
  ///
  /// In en, this message translates to:
  /// **'Not heard lately'**
  String get networkMap_statusStale;

  /// No description provided for @networkMap_confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get networkMap_confirmed;

  /// No description provided for @networkMap_singleSource.
  ///
  /// In en, this message translates to:
  /// **'Single source, not yet confirmed'**
  String get networkMap_singleSource;

  /// No description provided for @networkMap_reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get networkMap_reports;

  /// No description provided for @networkMap_locationEstimated.
  ///
  /// In en, this message translates to:
  /// **'Rough location, estimated from who heard it'**
  String get networkMap_locationEstimated;

  /// No description provided for @networkMap_locationAdvertised.
  ///
  /// In en, this message translates to:
  /// **'Rough location, from its own advert'**
  String get networkMap_locationAdvertised;

  /// No description provided for @networkMap_heardByRadio.
  ///
  /// In en, this message translates to:
  /// **'Heard by your radio'**
  String get networkMap_heardByRadio;

  /// No description provided for @networkMap_inYourArea.
  ///
  /// In en, this message translates to:
  /// **'In your area'**
  String get networkMap_inYourArea;

  /// No description provided for @networkMap_farAway.
  ///
  /// In en, this message translates to:
  /// **'Far away. Management won\'t reach it.'**
  String get networkMap_farAway;

  /// No description provided for @networkMap_addToContacts.
  ///
  /// In en, this message translates to:
  /// **'Add to contacts'**
  String get networkMap_addToContacts;

  /// No description provided for @networkMap_manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get networkMap_manage;

  /// No description provided for @networkMap_addedToContacts.
  ///
  /// In en, this message translates to:
  /// **'Added to contacts'**
  String get networkMap_addedToContacts;

  /// No description provided for @networkMap_addFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add to contacts'**
  String get networkMap_addFailed;

  /// No description provided for @networkMap_unnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed repeater'**
  String get networkMap_unnamed;

  /// Holiday greeting that plays the Halloween bats animation when it appears in a chat message. Matched in every app language and ignoring case and punctuation, so translate it as people actually write the greeting. Separate alternative phrasings with |.
  ///
  /// In en, this message translates to:
  /// **'Happy Halloween'**
  String get holidayGreeting_halloween;

  /// Holiday greeting that plays the Thanksgiving turkey animation when it appears in a chat message. Matched in every app language and ignoring case and punctuation, so translate it as people actually write the greeting. Separate alternative phrasings with |.
  ///
  /// In en, this message translates to:
  /// **'Happy Thanksgiving'**
  String get holidayGreeting_thanksgiving;

  /// Holiday greeting that plays the Christmas Santa animation when it appears in a chat message. Matched in every app language and ignoring case and punctuation, so translate it as people actually write the greeting. Separate alternative phrasings with |.
  ///
  /// In en, this message translates to:
  /// **'Merry Christmas|Merry Xmas|Happy Christmas'**
  String get holidayGreeting_christmas;

  /// Holiday greeting that plays the New Year's fireworks animation when it appears in a chat message. Matched in every app language and ignoring case and punctuation, so translate it as people actually write the greeting. Separate alternative phrasings with |.
  ///
  /// In en, this message translates to:
  /// **'Happy New Year|Happy New Year\'s'**
  String get holidayGreeting_newYear;

  /// Button on an empty channel when filtered messages hide the loaded ones and older history may exist
  ///
  /// In en, this message translates to:
  /// **'Load older messages'**
  String get chat_loadOlderMessages;

  /// Message filter: Message filter
  ///
  /// In en, this message translates to:
  /// **'Message Filter'**
  String get messageFilter_title;

  /// Message filter: Hide spam and repeated messages
  ///
  /// In en, this message translates to:
  /// **'Hide spam and repeated messages'**
  String get messageFilter_settingsSubtitle;

  /// Message filter: master switch at the top of the Message Filter page
  ///
  /// In en, this message translates to:
  /// **'Filter Messages'**
  String get messageFilter_enabled;

  /// Message filter: section header above the Filter Messages switch
  ///
  /// In en, this message translates to:
  /// **'Filtering'**
  String get messageFilter_filteringSection;

  /// Message filter: subtitle of the Filter Messages switch; each channel can turn filtering off in its chat menu
  ///
  /// In en, this message translates to:
  /// **'Applies to every channel unless turned off in its menu'**
  String get messageFilter_enabledSubtitle;

  /// Message filter: note at the top of the Message Filter page
  ///
  /// In en, this message translates to:
  /// **'Hides spam and repeated messages in channels. It runs in the app only and doesn\'t affect your companion radio.'**
  String get messageFilter_info;

  /// Message filter: section header and title of the Filtered Messages list
  ///
  /// In en, this message translates to:
  /// **'Filtered Messages'**
  String get messageFilter_displayTitle;

  /// Message filter: switch that hides filtered messages without a placeholder
  ///
  /// In en, this message translates to:
  /// **'Hide Completely'**
  String get messageFilter_displayHide;

  /// Message filter: description of the Hide Completely switch
  ///
  /// In en, this message translates to:
  /// **'Hide filtered messages instead of showing a placeholder'**
  String get messageFilter_displayHideSubtitle;

  /// Message filter: section header above the Rules (N) row on the Message Filter page
  ///
  /// In en, this message translates to:
  /// **'Your Rules'**
  String get messageFilter_rulesSection;

  /// Message filter: title of the row under the Your Rules header that opens the Rules page, with the number of rules
  ///
  /// In en, this message translates to:
  /// **'Rules ({count})'**
  String messageFilter_rulesCount(int count);

  /// Message filter: title of the Rules page, opened from the Rules (N) row
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get messageFilter_rulesTitle;

  /// Message filter: subtitle of the row that opens the Rules page
  ///
  /// In en, this message translates to:
  /// **'Hide messages by word, phrase or sender name'**
  String get messageFilter_rulesHint;

  /// Message filter: title of the empty Rules page
  ///
  /// In en, this message translates to:
  /// **'No rules yet'**
  String get messageFilter_rulesEmptyTitle;

  /// Message filter: text on the empty Rules page
  ///
  /// In en, this message translates to:
  /// **'Add a word, phrase or sender name to hide messages that match it'**
  String get messageFilter_rulesEmpty;

  /// Message filter: Add rule button on the Rules page and title of the dialog that adds a rule
  ///
  /// In en, this message translates to:
  /// **'Add rule'**
  String get messageFilter_addRule;

  /// Message filter: Edit rule
  ///
  /// In en, this message translates to:
  /// **'Edit rule'**
  String get messageFilter_editRule;

  /// Message filter: Word, phrase or name
  ///
  /// In en, this message translates to:
  /// **'Word, phrase or name'**
  String get messageFilter_rulePattern;

  /// Message filter: e.g. meshos
  ///
  /// In en, this message translates to:
  /// **'e.g. meshos'**
  String get messageFilter_rulePatternHint;

  /// Message filter: Look in
  ///
  /// In en, this message translates to:
  /// **'Look in'**
  String get messageFilter_ruleWhere;

  /// Message filter: Message text
  ///
  /// In en, this message translates to:
  /// **'Message text'**
  String get messageFilter_ruleFieldText;

  /// Message filter: Sender name
  ///
  /// In en, this message translates to:
  /// **'Sender name'**
  String get messageFilter_ruleFieldSender;

  /// Message filter: Both
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get messageFilter_ruleFieldBoth;

  /// Message filter: Match
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get messageFilter_ruleMatch;

  /// Message filter: Contains
  ///
  /// In en, this message translates to:
  /// **'Contains'**
  String get messageFilter_ruleMatchContains;

  /// Message filter: Whole word
  ///
  /// In en, this message translates to:
  /// **'Whole word'**
  String get messageFilter_ruleMatchWholeWord;

  /// Message filter: Exact
  ///
  /// In en, this message translates to:
  /// **'Exact'**
  String get messageFilter_ruleMatchExact;

  /// Message filter: Rule deleted
  ///
  /// In en, this message translates to:
  /// **'Rule deleted'**
  String get messageFilter_ruleDeleted;

  /// Message filter: Rule saved
  ///
  /// In en, this message translates to:
  /// **'Rule saved'**
  String get messageFilter_ruleSaved;

  /// Message filter: snackbar after deleting the selected rules on the Rules page
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 rule deleted} other{{count} rules deleted}}'**
  String messageFilter_rulesDeleted(int count);

  /// Message filter: title of the dialog that confirms deleting the selected rules on the Rules page
  ///
  /// In en, this message translates to:
  /// **'Delete rules?'**
  String get messageFilter_deleteRulesTitle;

  /// Message filter: text of the dialog that confirms deleting the selected rules on the Rules page
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 rule from the message filter?} other{Delete {count} rules from the message filter?}}'**
  String messageFilter_deleteRulesConfirm(int count);

  /// Message filter: snackbar after turning on the selected rules on the Rules page
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 rule turned on} other{{count} rules turned on}}'**
  String messageFilter_rulesTurnedOn(int count);

  /// Message filter: snackbar after turning off the selected rules on the Rules page
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 rule turned off} other{{count} rules turned off}}'**
  String messageFilter_rulesTurnedOff(int count);

  /// Message filter: tooltip of the search button on the Rules page and hint of its search field
  ///
  /// In en, this message translates to:
  /// **'Search rules'**
  String get messageFilter_searchRules;

  /// Message filter: shown on the Rules page when no rule matches the search
  ///
  /// In en, this message translates to:
  /// **'No matching rules'**
  String get messageFilter_rulesNoResults;

  /// Message filter: tooltip of the button that starts selecting rules on the Rules page
  ///
  /// In en, this message translates to:
  /// **'Select rules'**
  String get messageFilter_selectRules;

  /// Message filter: menu item that turns on the selected rules
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get messageFilter_turnOn;

  /// Message filter: menu item that turns off the selected rules
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get messageFilter_turnOff;

  /// Message filter: Automatic
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get messageFilter_automaticSection;

  /// Message filter: switch for the repeated message checks
  ///
  /// In en, this message translates to:
  /// **'Repeated Messages'**
  String get messageFilter_duplicates;

  /// Message filter: subtitle of the Repeated Messages switch
  ///
  /// In en, this message translates to:
  /// **'Sent again by one person, or by 3 or more people'**
  String get messageFilter_duplicatesSubtitle;

  /// Message filter: title of the slider for how many sends of the same message by the same sender hide it as a repeat
  ///
  /// In en, this message translates to:
  /// **'Sends to Count as a Repeat: {count}'**
  String messageFilter_repeatSendsCount(int count);

  /// Message filter: subtitle of the Sends to Count as a Repeat slider
  ///
  /// In en, this message translates to:
  /// **'One person, each send within 10 minutes of the last'**
  String get messageFilter_repeatSendsHint;

  /// Message filter: switch for the repeated characters check
  ///
  /// In en, this message translates to:
  /// **'Repeated Characters'**
  String get messageFilter_repeatedCharacters;

  /// Message filter: subtitle of the Repeated Characters switch
  ///
  /// In en, this message translates to:
  /// **'Long runs of one character, like \"aaaaaaaaaaaaaaaaaaaa\"'**
  String get messageFilter_repeatedCharactersSubtitle;

  /// Message filter: switch for hiding messages whose send time is in the future
  ///
  /// In en, this message translates to:
  /// **'Future Message Times'**
  String get messageFilter_futureTimestamps;

  /// Message filter: subtitle of the Future Message Times switch
  ///
  /// In en, this message translates to:
  /// **'Sent with a time more than 5 minutes ahead. Also hides people whose radio clock is wrong.'**
  String get messageFilter_futureTimestampsSubtitle;

  /// Message filter: switch that lets the filter learn from the messages the user marks as spam or not spam
  ///
  /// In en, this message translates to:
  /// **'Learn from Spam Reports'**
  String get messageFilter_learning;

  /// Message filter: subtitle of Learn from Spam Reports; how many messages are currently marked as spam and as not spam
  ///
  /// In en, this message translates to:
  /// **'{spam} marked as spam, {notSpam} as not spam'**
  String messageFilter_learningSubtitle(int spam, int notSpam);

  /// Message filter: title of the Reset Learning row and of its confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Reset Learning'**
  String get messageFilter_resetLearning;

  /// Message filter: description of the Reset Learning row
  ///
  /// In en, this message translates to:
  /// **'Forget everything learned from messages marked as spam and recent messages'**
  String get messageFilter_resetLearningSubtitle;

  /// Message filter: Reset Learning row description while nothing has been learned
  ///
  /// In en, this message translates to:
  /// **'Nothing learned yet'**
  String get messageFilter_resetLearningNothing;

  /// Message filter: message of the Reset Learning confirmation
  ///
  /// In en, this message translates to:
  /// **'Forget everything the filter has learned? Your rules are kept.'**
  String get messageFilter_resetLearningConfirm;

  /// Message filter: title of the row that opens the Filtered Messages list, with the number of messages in it
  ///
  /// In en, this message translates to:
  /// **'Filtered Messages ({count})'**
  String messageFilter_filteredMessages(int count);

  /// Message filter: description of the row that opens the Filtered Messages list
  ///
  /// In en, this message translates to:
  /// **'List of up to 200 recent filtered messages from all channels'**
  String get messageFilter_filteredMessagesSubtitle;

  /// Message filter: empty state of the Filtered Messages list
  ///
  /// In en, this message translates to:
  /// **'No filtered messages'**
  String get messageFilter_filteredMessagesEmpty;

  /// Message filter: Hidden message · Tap to view
  ///
  /// In en, this message translates to:
  /// **'Hidden message · Tap to view'**
  String get messageFilter_ghostSingle;

  /// Message filter: {count, plural, one{{count} hidden message · Tap to view} other{{count} hidden messages · Tap to view}}
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} hidden message · Tap to view} other{{count} hidden messages · Tap to view}}'**
  String messageFilter_ghostMany(int count);

  /// Header above one revealed filtered message; tapping it hides the message again
  ///
  /// In en, this message translates to:
  /// **'Showing hidden message · Tap to hide'**
  String get messageFilter_ghostSingleExpanded;

  /// Header above a revealed run of filtered messages; tapping it hides them again
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Showing 1 hidden message · Tap to hide} other{Showing {count} hidden messages · Tap to hide}}'**
  String messageFilter_ghostManyExpanded(int count);

  /// Message filter: Filtered: matches "{pattern}"
  ///
  /// In en, this message translates to:
  /// **'Filtered: matches \"{pattern}\"'**
  String messageFilter_reasonTextRule(String pattern);

  /// Message filter: Filtered: sender "{pattern}"
  ///
  /// In en, this message translates to:
  /// **'Filtered: sender \"{pattern}\"'**
  String messageFilter_reasonSenderRule(String pattern);

  /// Message filter: Filtered: repeated characters
  ///
  /// In en, this message translates to:
  /// **'Filtered: repeated characters'**
  String get messageFilter_reasonRepeatedCharacters;

  /// Message filter: Filtered: repeated message
  ///
  /// In en, this message translates to:
  /// **'Filtered: repeated message'**
  String get messageFilter_reasonDuplicate;

  /// Message filter: Filtered: same message from several senders
  ///
  /// In en, this message translates to:
  /// **'Filtered: same message from several senders'**
  String get messageFilter_reasonCrossSenderDuplicate;

  /// Message filter: reason shown on a message hidden because its send time is in the future
  ///
  /// In en, this message translates to:
  /// **'Filtered: sent with a time in the future'**
  String get messageFilter_reasonFutureTimestamp;

  /// Message filter: Filtered: looks like messages you marked as spam
  ///
  /// In en, this message translates to:
  /// **'Filtered: looks like messages you marked as spam'**
  String get messageFilter_reasonLearned;

  /// Message filter: Filtered: you marked this as spam
  ///
  /// In en, this message translates to:
  /// **'Filtered: you marked this as spam'**
  String get messageFilter_reasonManual;

  /// Message filter: Not spam
  ///
  /// In en, this message translates to:
  /// **'Not spam'**
  String get messageFilter_notSpam;

  /// Message filter: Hide
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get messageFilter_hideAgain;

  /// Message filter: Mark as spam
  ///
  /// In en, this message translates to:
  /// **'Mark as spam'**
  String get messageFilter_markSpam;

  /// Message filter: Marked as spam
  ///
  /// In en, this message translates to:
  /// **'Marked as spam'**
  String get messageFilter_markedSpam;

  /// Message filter: Marked as not spam
  ///
  /// In en, this message translates to:
  /// **'Marked as not spam'**
  String get messageFilter_markedNotSpam;

  /// Message filter: Filter this sender
  ///
  /// In en, this message translates to:
  /// **'Filter this sender'**
  String get messageFilter_filterSender;

  /// Message filter: Hide all messages from "{name}"?
  ///
  /// In en, this message translates to:
  /// **'Hide all messages from \"{name}\"?'**
  String messageFilter_filterSenderConfirm(String name);

  /// Message filter: Filter messages like this…
  ///
  /// In en, this message translates to:
  /// **'Filter messages like this…'**
  String get messageFilter_filterLikeThis;

  /// Message filter: Filter messages in this channel
  ///
  /// In en, this message translates to:
  /// **'Filter messages in this channel'**
  String get messageFilter_channelToggle;

  /// Message filter: Hidden by your message filter
  ///
  /// In en, this message translates to:
  /// **'Hidden by your message filter'**
  String get messageFilter_ghostIconTooltip;

  /// App bar subtitle while no radio is connected; name is the last connected radio
  ///
  /// In en, this message translates to:
  /// **'Offline · {name}'**
  String appBar_offlineSubtitle(String name);

  /// App bar subtitle while no radio is connected and no radio name is known
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get appBar_offline;

  /// App bar chip while the app is reconnecting to the radio
  ///
  /// In en, this message translates to:
  /// **'Reconnecting…'**
  String get appBar_reconnecting;

  /// Title of the sheet opened by the Connect button
  ///
  /// In en, this message translates to:
  /// **'Connect a radio'**
  String get connectSheet_title;

  /// Connect sheet option that reconnects to the last radio
  ///
  /// In en, this message translates to:
  /// **'Reconnect to {name}'**
  String connectSheet_reconnect(String name);

  /// Connect sheet option that opens the radio scanner
  ///
  /// In en, this message translates to:
  /// **'Choose a radio'**
  String get connectSheet_chooseRadio;

  /// Subtitle of the Choose a radio option
  ///
  /// In en, this message translates to:
  /// **'Bluetooth, USB or TCP'**
  String get connectSheet_chooseRadioSubtitle;

  /// Connect sheet option that cancels the automatic reconnect
  ///
  /// In en, this message translates to:
  /// **'Stop reconnecting'**
  String get connectSheet_stopReconnecting;

  /// Shown when reconnecting to the last radio fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach {name}. Make sure it is on and nearby.'**
  String connectSheet_reconnectFailed(String name);

  /// Shown in place of the message box while no radio is connected
  ///
  /// In en, this message translates to:
  /// **'Connect to a radio to send messages'**
  String get chat_composerOffline;

  /// No description provided for @modelDownload_notDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get modelDownload_notDownloaded;

  /// No description provided for @modelDownload_downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get modelDownload_downloading;

  /// No description provided for @modelDownload_active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get modelDownload_active;

  /// No description provided for @modelDownload_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download'**
  String get modelDownload_failed;

  /// No description provided for @modelDownload_incomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get modelDownload_incomplete;

  /// No description provided for @modelDownload_verifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying the download'**
  String get modelDownload_verifying;

  /// No description provided for @modelDownload_useModel.
  ///
  /// In en, this message translates to:
  /// **'Use this model'**
  String get modelDownload_useModel;

  /// No description provided for @modelDownload_removeFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t remove the model: {error}'**
  String modelDownload_removeFailed(String error);

  /// No description provided for @modelDownload_progress.
  ///
  /// In en, this message translates to:
  /// **'{current} / {total} MB ({percent}%)'**
  String modelDownload_progress(String current, String total, String percent);

  /// No description provided for @chatCompression_title.
  ///
  /// In en, this message translates to:
  /// **'Compression'**
  String get chatCompression_title;

  /// Chat menu item that opens the compression page; mode is Off, SMAZ or Cyr2Lat
  ///
  /// In en, this message translates to:
  /// **'Compression: {mode}'**
  String chatCompression_label(String mode);

  /// No description provided for @chatCompression_off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get chatCompression_off;

  /// No description provided for @chatCompression_smaz.
  ///
  /// In en, this message translates to:
  /// **'SMAZ'**
  String get chatCompression_smaz;

  /// No description provided for @chatCompression_cyr2lat.
  ///
  /// In en, this message translates to:
  /// **'Cyr2Lat'**
  String get chatCompression_cyr2lat;

  /// No description provided for @chatCompression_sheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Applies to messages you send in this chat. Saved on this phone.'**
  String get chatCompression_sheetSubtitle;

  /// No description provided for @chatCompression_offDescription.
  ///
  /// In en, this message translates to:
  /// **'Sends your text as typed. Every app can read it.'**
  String get chatCompression_offDescription;

  /// No description provided for @chatCompression_smazDescription.
  ///
  /// In en, this message translates to:
  /// **'Shrinks English text. Used only when the message gets shorter. Apps without SMAZ show \"s:…\" instead of your text.'**
  String get chatCompression_smazDescription;

  /// No description provided for @chatCompression_cyr2latDescription.
  ///
  /// In en, this message translates to:
  /// **'Swaps Cyrillic letters for similar Latin ones (А→A). Every app can read it, but the characters change. Not lossless.'**
  String get chatCompression_cyr2latDescription;

  /// No description provided for @chatCompression_profile.
  ///
  /// In en, this message translates to:
  /// **'Cyr2Lat profile'**
  String get chatCompression_profile;

  /// No description provided for @chatCompression_noStorageId.
  ///
  /// In en, this message translates to:
  /// **'Can\'t change compression until this channel has synced from the radio.'**
  String get chatCompression_noStorageId;

  /// No description provided for @chatCompression_saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the compression setting. Showing the saved setting.'**
  String get chatCompression_saveFailed;

  /// No description provided for @messageMeta_smazCompressed.
  ///
  /// In en, this message translates to:
  /// **'SMAZ compressed'**
  String get messageMeta_smazCompressed;

  /// No description provided for @addContact_title.
  ///
  /// In en, this message translates to:
  /// **'Add Contact'**
  String get addContact_title;

  /// No description provided for @addContact_infoBanner.
  ///
  /// In en, this message translates to:
  /// **'If you know the public key of someone you want to contact, you can add them manually without waiting for them to advert.'**
  String get addContact_infoBanner;

  /// No description provided for @addContact_contactType.
  ///
  /// In en, this message translates to:
  /// **'Contact Type'**
  String get addContact_contactType;

  /// No description provided for @addContact_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get addContact_name;

  /// No description provided for @addContact_nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get addContact_nameRequired;

  /// No description provided for @addContact_publicKeyHex.
  ///
  /// In en, this message translates to:
  /// **'Public Key (hex)'**
  String get addContact_publicKeyHex;

  /// No description provided for @addContact_publicKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a public key'**
  String get addContact_publicKeyRequired;

  /// No description provided for @addContact_publicKeyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Public key must be 64 hex characters (32 bytes)'**
  String get addContact_publicKeyInvalid;

  /// No description provided for @addContact_clipboardKeyLoaded.
  ///
  /// In en, this message translates to:
  /// **'Public key filled in. Choose a contact type, enter a name, and tap save.'**
  String get addContact_clipboardKeyLoaded;

  /// No description provided for @addContact_fromDiscovered.
  ///
  /// In en, this message translates to:
  /// **'Add from Discovered Contacts'**
  String get addContact_fromDiscovered;

  /// No description provided for @addContact_saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add contact.'**
  String get addContact_saveFailed;

  /// No description provided for @coordinateMap_title.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get coordinateMap_title;

  /// No description provided for @coordinate_copyLocation.
  ///
  /// In en, this message translates to:
  /// **'Copy location'**
  String get coordinate_copyLocation;

  /// No description provided for @coordinate_openInMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in maps'**
  String get coordinate_openInMaps;

  /// No description provided for @coordinate_copied.
  ///
  /// In en, this message translates to:
  /// **'Location copied'**
  String get coordinate_copied;

  /// No description provided for @chess_menuGames.
  ///
  /// In en, this message translates to:
  /// **'Chess games'**
  String get chess_menuGames;

  /// No description provided for @chess_menuGamesCount.
  ///
  /// In en, this message translates to:
  /// **'Chess games ({count})'**
  String chess_menuGamesCount(int count);

  /// No description provided for @chess_sheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Chess'**
  String get chess_sheetTitle;

  /// No description provided for @chess_sectionNewGame.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get chess_sectionNewGame;

  /// No description provided for @chess_sectionYourGames.
  ///
  /// In en, this message translates to:
  /// **'Your games'**
  String get chess_sectionYourGames;

  /// No description provided for @chess_sectionInvites.
  ///
  /// In en, this message translates to:
  /// **'Open invites'**
  String get chess_sectionInvites;

  /// No description provided for @chess_sectionLive.
  ///
  /// In en, this message translates to:
  /// **'Live games'**
  String get chess_sectionLive;

  /// No description provided for @chess_sectionFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get chess_sectionFinished;

  /// No description provided for @chess_newChallenge.
  ///
  /// In en, this message translates to:
  /// **'Challenge someone'**
  String get chess_newChallenge;

  /// No description provided for @chess_newChallengeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick someone recently heard on this channel'**
  String get chess_newChallengeSubtitle;

  /// No description provided for @chess_newOpenInvite.
  ///
  /// In en, this message translates to:
  /// **'Post an open invite'**
  String get chess_newOpenInvite;

  /// No description provided for @chess_newOpenInviteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Anyone on this channel can accept'**
  String get chess_newOpenInviteSubtitle;

  /// No description provided for @chess_emptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No games yet'**
  String get chess_emptyTitle;

  /// No description provided for @chess_emptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Challenge someone or post an open invite. Anyone on the channel can watch.'**
  String get chess_emptySubtitle;

  /// No description provided for @chess_vs.
  ///
  /// In en, this message translates to:
  /// **'{white} vs {black}'**
  String chess_vs(String white, String black);

  /// No description provided for @chess_unknownPlayer.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get chess_unknownPlayer;

  /// No description provided for @chess_rowChallenge.
  ///
  /// In en, this message translates to:
  /// **'{inviter} challenged {target}'**
  String chess_rowChallenge(String inviter, String target);

  /// No description provided for @chess_rowYourOpenInvite.
  ///
  /// In en, this message translates to:
  /// **'Your open invite'**
  String get chess_rowYourOpenInvite;

  /// No description provided for @chess_rowYourChallenge.
  ///
  /// In en, this message translates to:
  /// **'You challenged {name}'**
  String chess_rowYourChallenge(String name);

  /// No description provided for @chess_rowInviteFrom.
  ///
  /// In en, this message translates to:
  /// **'Game with {name}'**
  String chess_rowInviteFrom(String name);

  /// No description provided for @chess_rowStarting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the game to start'**
  String get chess_rowStarting;

  /// No description provided for @chess_rowMoveTurn.
  ///
  /// In en, this message translates to:
  /// **'Move {number} · {turn}'**
  String chess_rowMoveTurn(int number, String turn);

  /// No description provided for @chess_rowOpenInvite.
  ///
  /// In en, this message translates to:
  /// **'{name} is looking for a game'**
  String chess_rowOpenInvite(String name);

  /// No description provided for @chess_rowChallengedYou.
  ///
  /// In en, this message translates to:
  /// **'{name} challenged you'**
  String chess_rowChallengedYou(String name);

  /// No description provided for @chess_rowInviteDetails.
  ///
  /// In en, this message translates to:
  /// **'Time per move: {deadline}'**
  String chess_rowInviteDetails(String deadline);

  /// No description provided for @chess_accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get chess_accept;

  /// No description provided for @chess_decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get chess_decline;

  /// No description provided for @chess_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get chess_remove;

  /// No description provided for @chess_cancelInvite.
  ///
  /// In en, this message translates to:
  /// **'Cancel invite'**
  String get chess_cancelInvite;

  /// No description provided for @chess_cancelInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this invite?'**
  String get chess_cancelInviteTitle;

  /// No description provided for @chess_sendFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send. Check the radio connection.'**
  String get chess_sendFailed;

  /// No description provided for @chess_challengeSent.
  ///
  /// In en, this message translates to:
  /// **'Challenge sent to {name}'**
  String chess_challengeSent(String name);

  /// No description provided for @chess_inviteSent.
  ///
  /// In en, this message translates to:
  /// **'Open invite posted'**
  String get chess_inviteSent;

  /// No description provided for @chess_pickOpponent.
  ///
  /// In en, this message translates to:
  /// **'Who to challenge'**
  String get chess_pickOpponent;

  /// No description provided for @chess_noRecentSenders.
  ///
  /// In en, this message translates to:
  /// **'Nobody has posted on this channel recently.'**
  String get chess_noRecentSenders;

  /// No description provided for @chess_deadlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Time per move'**
  String get chess_deadlineLabel;

  /// No description provided for @chess_deadlineNone.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get chess_deadlineNone;

  /// No description provided for @chess_deadline15m.
  ///
  /// In en, this message translates to:
  /// **'15 minutes'**
  String get chess_deadline15m;

  /// No description provided for @chess_deadline1h.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get chess_deadline1h;

  /// No description provided for @chess_deadline6h.
  ///
  /// In en, this message translates to:
  /// **'6 hours'**
  String get chess_deadline6h;

  /// No description provided for @chess_deadline1d.
  ///
  /// In en, this message translates to:
  /// **'1 day'**
  String get chess_deadline1d;

  /// No description provided for @chess_deadline3d.
  ///
  /// In en, this message translates to:
  /// **'3 days'**
  String get chess_deadline3d;

  /// No description provided for @chess_colourLabel.
  ///
  /// In en, this message translates to:
  /// **'Your colour'**
  String get chess_colourLabel;

  /// No description provided for @chess_colourRandom.
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get chess_colourRandom;

  /// No description provided for @chess_colourWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get chess_colourWhite;

  /// No description provided for @chess_colourBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get chess_colourBlack;

  /// No description provided for @chess_sendChallenge.
  ///
  /// In en, this message translates to:
  /// **'Send challenge'**
  String get chess_sendChallenge;

  /// No description provided for @chess_postInvite.
  ///
  /// In en, this message translates to:
  /// **'Post invite'**
  String get chess_postInvite;

  /// No description provided for @chess_gameGone.
  ///
  /// In en, this message translates to:
  /// **'This game is no longer available.'**
  String get chess_gameGone;

  /// No description provided for @chess_playerYou.
  ///
  /// In en, this message translates to:
  /// **'{name} (you)'**
  String chess_playerYou(String name);

  /// No description provided for @chess_toMoveChip.
  ///
  /// In en, this message translates to:
  /// **'To move'**
  String get chess_toMoveChip;

  /// No description provided for @chess_statusYourMove.
  ///
  /// In en, this message translates to:
  /// **'Your move'**
  String get chess_statusYourMove;

  /// No description provided for @chess_statusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name}'**
  String chess_statusWaiting(String name);

  /// No description provided for @chess_statusToMove.
  ///
  /// In en, this message translates to:
  /// **'{name} to move'**
  String chess_statusToMove(String name);

  /// No description provided for @chess_statusTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left for this move'**
  String chess_statusTimeLeft(String time);

  /// No description provided for @chess_statusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Time for this move is up'**
  String get chess_statusOverdue;

  /// No description provided for @chess_statusDrawOffered.
  ///
  /// In en, this message translates to:
  /// **'{name} offers a draw'**
  String chess_statusDrawOffered(String name);

  /// No description provided for @chess_statusUnknownPosition.
  ///
  /// In en, this message translates to:
  /// **'The board appears with the next move.'**
  String get chess_statusUnknownPosition;

  /// No description provided for @chess_statusUnverified.
  ///
  /// In en, this message translates to:
  /// **'Players not confirmed yet. Ask for an update to check them.'**
  String get chess_statusUnverified;

  /// No description provided for @chess_statusPlayersUnchecked.
  ///
  /// In en, this message translates to:
  /// **'Players not confirmed: this phone didn\'t hear the invite.'**
  String get chess_statusPlayersUnchecked;

  /// No description provided for @chess_statusMoveUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'Your move may not have gone out. Tap Ask for update to send it again.'**
  String get chess_statusMoveUnconfirmed;

  /// No description provided for @chess_actionResign.
  ///
  /// In en, this message translates to:
  /// **'Resign'**
  String get chess_actionResign;

  /// No description provided for @chess_actionOfferDraw.
  ///
  /// In en, this message translates to:
  /// **'Offer draw'**
  String get chess_actionOfferDraw;

  /// No description provided for @chess_actionAcceptDraw.
  ///
  /// In en, this message translates to:
  /// **'Accept draw'**
  String get chess_actionAcceptDraw;

  /// No description provided for @chess_actionClaimTimeout.
  ///
  /// In en, this message translates to:
  /// **'Claim win on time'**
  String get chess_actionClaimTimeout;

  /// No description provided for @chess_actionNudge.
  ///
  /// In en, this message translates to:
  /// **'Ask for update'**
  String get chess_actionNudge;

  /// No description provided for @chess_actionNudgeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Ask the players to resend the latest move'**
  String get chess_actionNudgeTooltip;

  /// No description provided for @chess_resignConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Resign this game?'**
  String get chess_resignConfirmTitle;

  /// No description provided for @chess_resignConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your opponent wins.'**
  String get chess_resignConfirmBody;

  /// No description provided for @chess_movesTitle.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get chess_movesTitle;

  /// No description provided for @chess_noMovesYet.
  ///
  /// In en, this message translates to:
  /// **'No moves yet'**
  String get chess_noMovesYet;

  /// No description provided for @chess_movesMissed.
  ///
  /// In en, this message translates to:
  /// **'(missed)'**
  String get chess_movesMissed;

  /// No description provided for @chess_promoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Promote to'**
  String get chess_promoteTitle;

  /// No description provided for @chess_pieceQueen.
  ///
  /// In en, this message translates to:
  /// **'Queen'**
  String get chess_pieceQueen;

  /// No description provided for @chess_pieceRook.
  ///
  /// In en, this message translates to:
  /// **'Rook'**
  String get chess_pieceRook;

  /// No description provided for @chess_pieceBishop.
  ///
  /// In en, this message translates to:
  /// **'Bishop'**
  String get chess_pieceBishop;

  /// No description provided for @chess_pieceKnight.
  ///
  /// In en, this message translates to:
  /// **'Knight'**
  String get chess_pieceKnight;

  /// No description provided for @chess_pieceKing.
  ///
  /// In en, this message translates to:
  /// **'King'**
  String get chess_pieceKing;

  /// No description provided for @chess_piecePawn.
  ///
  /// In en, this message translates to:
  /// **'Pawn'**
  String get chess_piecePawn;

  /// No description provided for @chess_squareWhitePiece.
  ///
  /// In en, this message translates to:
  /// **'{square}: {piece}, white'**
  String chess_squareWhitePiece(String square, String piece);

  /// No description provided for @chess_squareBlackPiece.
  ///
  /// In en, this message translates to:
  /// **'{square}: {piece}, black'**
  String chess_squareBlackPiece(String square, String piece);

  /// No description provided for @chess_resultDraw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get chess_resultDraw;

  /// No description provided for @chess_resultWon.
  ///
  /// In en, this message translates to:
  /// **'{name} won'**
  String chess_resultWon(String name);

  /// No description provided for @chess_resultWithReason.
  ///
  /// In en, this message translates to:
  /// **'{result} · {reason}'**
  String chess_resultWithReason(String result, String reason);

  /// No description provided for @chess_endCheckmate.
  ///
  /// In en, this message translates to:
  /// **'Checkmate'**
  String get chess_endCheckmate;

  /// No description provided for @chess_endResignation.
  ///
  /// In en, this message translates to:
  /// **'Resignation'**
  String get chess_endResignation;

  /// No description provided for @chess_endTimeout.
  ///
  /// In en, this message translates to:
  /// **'On time'**
  String get chess_endTimeout;

  /// No description provided for @chess_endDrawAgreed.
  ///
  /// In en, this message translates to:
  /// **'Draw agreed'**
  String get chess_endDrawAgreed;

  /// No description provided for @chess_endStalemate.
  ///
  /// In en, this message translates to:
  /// **'Stalemate'**
  String get chess_endStalemate;

  /// No description provided for @chess_endInsufficient.
  ///
  /// In en, this message translates to:
  /// **'Not enough pieces to mate'**
  String get chess_endInsufficient;

  /// No description provided for @chess_endFiftyMoves.
  ///
  /// In en, this message translates to:
  /// **'50-move rule'**
  String get chess_endFiftyMoves;

  /// No description provided for @chess_endRepetition.
  ///
  /// In en, this message translates to:
  /// **'Repetition'**
  String get chess_endRepetition;

  /// No description provided for @chess_endCancelled.
  ///
  /// In en, this message translates to:
  /// **'Invite cancelled'**
  String get chess_endCancelled;

  /// No description provided for @chess_endDeclined.
  ///
  /// In en, this message translates to:
  /// **'Challenge declined'**
  String get chess_endDeclined;

  /// No description provided for @chess_endExpired.
  ///
  /// In en, this message translates to:
  /// **'Invite expired'**
  String get chess_endExpired;

  /// No description provided for @chess_endTaken.
  ///
  /// In en, this message translates to:
  /// **'Someone else accepted first'**
  String get chess_endTaken;

  /// No description provided for @chess_timeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String chess_timeMinutes(int minutes);

  /// No description provided for @chess_timeHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String chess_timeHours(int hours, int minutes);

  /// No description provided for @chess_timeDays.
  ///
  /// In en, this message translates to:
  /// **'{days} d {hours} h'**
  String chess_timeDays(int days, int hours);

  /// No description provided for @chess_notificationSender.
  ///
  /// In en, this message translates to:
  /// **'Chess'**
  String get chess_notificationSender;

  /// No description provided for @chess_notifyChallenge.
  ///
  /// In en, this message translates to:
  /// **'{name} challenged you to a game'**
  String chess_notifyChallenge(String name);

  /// No description provided for @chess_notifyAccepted.
  ///
  /// In en, this message translates to:
  /// **'{name} accepted your game'**
  String chess_notifyAccepted(String name);

  /// No description provided for @chess_notifyAcceptedYourMove.
  ///
  /// In en, this message translates to:
  /// **'{name} accepted your game. You play white, your move.'**
  String chess_notifyAcceptedYourMove(String name);

  /// No description provided for @chess_notifyDeclined.
  ///
  /// In en, this message translates to:
  /// **'{name} declined your challenge'**
  String chess_notifyDeclined(String name);

  /// No description provided for @chess_notifyTaken.
  ///
  /// In en, this message translates to:
  /// **'Someone else accepted that game first'**
  String get chess_notifyTaken;

  /// No description provided for @chess_notifyGameStartedYourMove.
  ///
  /// In en, this message translates to:
  /// **'Your game started. You play white, your move.'**
  String get chess_notifyGameStartedYourMove;

  /// No description provided for @chess_notifyYourMove.
  ///
  /// In en, this message translates to:
  /// **'{name} played {move}. Your move.'**
  String chess_notifyYourMove(String name, String move);

  /// No description provided for @chess_notifyGameOver.
  ///
  /// In en, this message translates to:
  /// **'Your game with {name} is over'**
  String chess_notifyGameOver(String name);

  /// No description provided for @chess_notifyResigned.
  ///
  /// In en, this message translates to:
  /// **'{name} resigned. You win.'**
  String chess_notifyResigned(String name);

  /// No description provided for @chess_notifyDrawOffered.
  ///
  /// In en, this message translates to:
  /// **'{name} offers a draw'**
  String chess_notifyDrawOffered(String name);

  /// No description provided for @chess_notifyDrawAccepted.
  ///
  /// In en, this message translates to:
  /// **'{name} accepted the draw'**
  String chess_notifyDrawAccepted(String name);

  /// No description provided for @chess_notifyTimeout.
  ///
  /// In en, this message translates to:
  /// **'{name} claimed a win on time'**
  String chess_notifyTimeout(String name);

  /// Shown in a message bubble when a linked image fails to load
  ///
  /// In en, this message translates to:
  /// **'Unable to load image'**
  String get messageUrlImageLoadFailed;

  /// No description provided for @repeater_accessRegionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Access and regions'**
  String get repeater_accessRegionsTitle;

  /// No description provided for @repeater_aclAdd.
  ///
  /// In en, this message translates to:
  /// **'Add companion'**
  String get repeater_aclAdd;

  /// No description provided for @repeater_aclAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add companion'**
  String get repeater_aclAddAction;

  /// No description provided for @repeater_aclEmpty.
  ///
  /// In en, this message translates to:
  /// **'No companions in the ACL'**
  String get repeater_aclEmpty;

  /// No description provided for @repeater_aclInvalidPubkey.
  ///
  /// In en, this message translates to:
  /// **'Enter the full public key (64 hex characters)'**
  String get repeater_aclInvalidPubkey;

  /// No description provided for @repeater_aclLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the ACL: {error}'**
  String repeater_aclLoadFailed(String error);

  /// No description provided for @repeater_aclLoadHint.
  ///
  /// In en, this message translates to:
  /// **'Tap refresh to load the ACL from the repeater'**
  String get repeater_aclLoadHint;

  /// No description provided for @repeater_aclManualAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get repeater_aclManualAdd;

  /// No description provided for @repeater_aclManualEntry.
  ///
  /// In en, this message translates to:
  /// **'Public key'**
  String get repeater_aclManualEntry;

  /// No description provided for @repeater_aclManualEntryHelper.
  ///
  /// In en, this message translates to:
  /// **'Full public key in hex (64 characters)'**
  String get repeater_aclManualEntryHelper;

  /// No description provided for @repeater_aclNoCompanionsFound.
  ///
  /// In en, this message translates to:
  /// **'No companions found'**
  String get repeater_aclNoCompanionsFound;

  /// No description provided for @repeater_aclRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh ACL'**
  String get repeater_aclRefresh;

  /// No description provided for @repeater_aclRemoveAction.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String repeater_aclRemoveAction(String name);

  /// No description provided for @repeater_aclRemoveConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from the ACL?'**
  String repeater_aclRemoveConfirmMessage(String name);

  /// No description provided for @repeater_aclRemoveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from ACL'**
  String get repeater_aclRemoveConfirmTitle;

  /// No description provided for @repeater_aclRemoveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove from ACL'**
  String get repeater_aclRemoveTooltip;

  /// No description provided for @repeater_aclRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get repeater_aclRole;

  /// No description provided for @repeater_aclRoleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get repeater_aclRoleAdmin;

  /// No description provided for @repeater_aclRoleGuest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get repeater_aclRoleGuest;

  /// No description provided for @repeater_aclRoleReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read-only'**
  String get repeater_aclRoleReadOnly;

  /// No description provided for @repeater_aclRoleReadWrite.
  ///
  /// In en, this message translates to:
  /// **'Read-write'**
  String get repeater_aclRoleReadWrite;

  /// No description provided for @repeater_aclScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Access control list'**
  String get repeater_aclScreenTitle;

  /// No description provided for @repeater_aclSearch.
  ///
  /// In en, this message translates to:
  /// **'Search companions'**
  String get repeater_aclSearch;

  /// No description provided for @repeater_aclTileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Companions allowed to log in to this repeater'**
  String get repeater_aclTileSubtitle;

  /// No description provided for @repeater_aclTitle.
  ///
  /// In en, this message translates to:
  /// **'Access control'**
  String get repeater_aclTitle;

  /// No description provided for @repeater_aclUnknownNode.
  ///
  /// In en, this message translates to:
  /// **'Unknown node'**
  String get repeater_aclUnknownNode;

  /// No description provided for @repeater_cliCommandCopied.
  ///
  /// In en, this message translates to:
  /// **'Command copied'**
  String get repeater_cliCommandCopied;

  /// No description provided for @repeater_cliResendCommand.
  ///
  /// In en, this message translates to:
  /// **'Resend command'**
  String get repeater_cliResendCommand;

  /// No description provided for @repeater_regionsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add region'**
  String get repeater_regionsAdd;

  /// No description provided for @repeater_regionsAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add region'**
  String get repeater_regionsAddAction;

  /// No description provided for @repeater_regionsChildOf.
  ///
  /// In en, this message translates to:
  /// **'Child of {parent}'**
  String repeater_regionsChildOf(String parent);

  /// No description provided for @repeater_regionsDefault.
  ///
  /// In en, this message translates to:
  /// **'Default region'**
  String get repeater_regionsDefault;

  /// No description provided for @repeater_regionsDefaultHelper.
  ///
  /// In en, this message translates to:
  /// **'Scope used for this repeater\'s own traffic'**
  String get repeater_regionsDefaultHelper;

  /// No description provided for @repeater_regionsDefaultNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get repeater_regionsDefaultNone;

  /// No description provided for @repeater_regionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No regions defined'**
  String get repeater_regionsEmpty;

  /// No description provided for @repeater_regionsFloodAllowed.
  ///
  /// In en, this message translates to:
  /// **'Flood allowed'**
  String get repeater_regionsFloodAllowed;

  /// No description provided for @repeater_regionsFloodAllowTooltip.
  ///
  /// In en, this message translates to:
  /// **'Allow flooding'**
  String get repeater_regionsFloodAllowTooltip;

  /// No description provided for @repeater_regionsFloodDenied.
  ///
  /// In en, this message translates to:
  /// **'Flood denied'**
  String get repeater_regionsFloodDenied;

  /// No description provided for @repeater_regionsFloodDenyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Deny flooding'**
  String get repeater_regionsFloodDenyTooltip;

  /// No description provided for @repeater_regionsHasChildren.
  ///
  /// In en, this message translates to:
  /// **'it has child regions. Remove them first'**
  String get repeater_regionsHasChildren;

  /// No description provided for @repeater_regionsHome.
  ///
  /// In en, this message translates to:
  /// **'Home region'**
  String get repeater_regionsHome;

  /// No description provided for @repeater_regionsHomeHelper.
  ///
  /// In en, this message translates to:
  /// **'Where this repeater sits in the region tree'**
  String get repeater_regionsHomeHelper;

  /// No description provided for @repeater_regionsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load regions: {error}'**
  String repeater_regionsLoadFailed(String error);

  /// No description provided for @repeater_regionsLoadHint.
  ///
  /// In en, this message translates to:
  /// **'Tap refresh to load regions from the repeater'**
  String get repeater_regionsLoadHint;

  /// No description provided for @repeater_regionsParent.
  ///
  /// In en, this message translates to:
  /// **'Parent region'**
  String get repeater_regionsParent;

  /// No description provided for @repeater_regionsParentHelper.
  ///
  /// In en, this message translates to:
  /// **'Optional. Places the new region under an existing one'**
  String get repeater_regionsParentHelper;

  /// No description provided for @repeater_regionsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh regions'**
  String get repeater_regionsRefresh;

  /// No description provided for @repeater_regionsRemoveAction.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String repeater_regionsRemoveAction(String name);

  /// No description provided for @repeater_regionsRemoveConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from the repeater?'**
  String repeater_regionsRemoveConfirmMessage(String name);

  /// No description provided for @repeater_regionsRemoveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove region'**
  String get repeater_regionsRemoveConfirmTitle;

  /// No description provided for @repeater_regionsRemoveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove region'**
  String get repeater_regionsRemoveTooltip;

  /// No description provided for @repeater_regionsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Repeater regions'**
  String get repeater_regionsScreenTitle;

  /// No description provided for @repeater_regionsTileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Flood regions and home region for this repeater'**
  String get repeater_regionsTileSubtitle;

  /// No description provided for @repeater_regionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Regions'**
  String get repeater_regionsTitle;

  /// No description provided for @repeater_regionsWildcard.
  ///
  /// In en, this message translates to:
  /// **'Unscoped (*)'**
  String get repeater_regionsWildcard;

  /// No description provided for @repeater_startOta.
  ///
  /// In en, this message translates to:
  /// **'Start OTA'**
  String get repeater_startOta;

  /// No description provided for @repeater_startOtaConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will put the repeater into OTA mode. Continue?'**
  String get repeater_startOtaConfirm;

  /// No description provided for @repeater_startOtaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This will put the repeater into OTA mode'**
  String get repeater_startOtaSubtitle;

  /// No description provided for @deviceInfo_lastConnectedAgo.
  ///
  /// In en, this message translates to:
  /// **'Last connected {time}'**
  String deviceInfo_lastConnectedAgo(String time);

  /// No description provided for @deviceInfo_lastConnectedJustNow.
  ///
  /// In en, this message translates to:
  /// **'Last connected just now'**
  String get deviceInfo_lastConnectedJustNow;

  /// No description provided for @deviceInfo_storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get deviceInfo_storage;

  /// No description provided for @deviceInfo_storageOf.
  ///
  /// In en, this message translates to:
  /// **'/ {total}KB'**
  String deviceInfo_storageOf(String total);

  /// No description provided for @deviceInfo_ofMax.
  ///
  /// In en, this message translates to:
  /// **'/ {max}'**
  String deviceInfo_ofMax(String max);

  /// No description provided for @deviceInfo_volts.
  ///
  /// In en, this message translates to:
  /// **'{volts}V'**
  String deviceInfo_volts(String volts);

  /// No description provided for @deviceInfo_device.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get deviceInfo_device;

  /// No description provided for @deviceInfo_model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get deviceInfo_model;

  /// No description provided for @deviceInfo_buildDate.
  ///
  /// In en, this message translates to:
  /// **'Build Date'**
  String get deviceInfo_buildDate;

  /// No description provided for @deviceInfo_runningSince.
  ///
  /// In en, this message translates to:
  /// **'Running Since'**
  String get deviceInfo_runningSince;

  /// No description provided for @deviceInfo_radioClock.
  ///
  /// In en, this message translates to:
  /// **'Radio Clock'**
  String get deviceInfo_radioClock;

  /// No description provided for @deviceInfo_clockBehind.
  ///
  /// In en, this message translates to:
  /// **'{duration} behind'**
  String deviceInfo_clockBehind(String duration);

  /// No description provided for @deviceInfo_clockAhead.
  ///
  /// In en, this message translates to:
  /// **'{duration} ahead'**
  String deviceInfo_clockAhead(String duration);

  /// No description provided for @deviceInfo_clockInSync.
  ///
  /// In en, this message translates to:
  /// **'In sync'**
  String get deviceInfo_clockInSync;

  /// No description provided for @deviceInfo_connection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get deviceInfo_connection;

  /// No description provided for @deviceInfo_link.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get deviceInfo_link;

  /// No description provided for @deviceInfo_connectedSince.
  ///
  /// In en, this message translates to:
  /// **'Connected Since'**
  String get deviceInfo_connectedSince;

  /// No description provided for @deviceInfo_lastConnected.
  ///
  /// In en, this message translates to:
  /// **'Last Connected'**
  String get deviceInfo_lastConnected;

  /// No description provided for @deviceInfo_signal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get deviceInfo_signal;

  /// No description provided for @deviceInfo_signalUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated every 10s'**
  String get deviceInfo_signalUpdated;

  /// No description provided for @deviceInfo_dbm.
  ///
  /// In en, this message translates to:
  /// **'{dbm} dBm'**
  String deviceInfo_dbm(int dbm);

  /// No description provided for @deviceInfo_blePin.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth PIN'**
  String get deviceInfo_blePin;

  /// No description provided for @deviceInfo_pinFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get deviceInfo_pinFixed;

  /// No description provided for @deviceInfo_pinNotFixed.
  ///
  /// In en, this message translates to:
  /// **'Not fixed'**
  String get deviceInfo_pinNotFixed;

  /// No description provided for @deviceInfo_pinNotFixedHint.
  ///
  /// In en, this message translates to:
  /// **'Random or 123456'**
  String get deviceInfo_pinNotFixedHint;

  /// No description provided for @deviceInfo_reportPinNotFixed.
  ///
  /// In en, this message translates to:
  /// **'Not fixed (random or default)'**
  String get deviceInfo_reportPinNotFixed;

  /// No description provided for @deviceInfo_locationSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get deviceInfo_locationSet;

  /// No description provided for @deviceInfo_locationNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get deviceInfo_locationNotSet;

  /// No description provided for @deviceInfo_showPin.
  ///
  /// In en, this message translates to:
  /// **'Show PIN'**
  String get deviceInfo_showPin;

  /// No description provided for @deviceInfo_hidePin.
  ///
  /// In en, this message translates to:
  /// **'Hide PIN'**
  String get deviceInfo_hidePin;

  /// No description provided for @deviceInfo_frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get deviceInfo_frequency;

  /// No description provided for @deviceInfo_khz.
  ///
  /// In en, this message translates to:
  /// **'{khz} kHz'**
  String deviceInfo_khz(String khz);

  /// No description provided for @deviceInfo_txPower.
  ///
  /// In en, this message translates to:
  /// **'TX Power'**
  String get deviceInfo_txPower;

  /// No description provided for @deviceInfo_hashSize.
  ///
  /// In en, this message translates to:
  /// **'Hash Size'**
  String get deviceInfo_hashSize;

  /// No description provided for @deviceInfo_repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get deviceInfo_repeat;

  /// No description provided for @deviceInfo_on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get deviceInfo_on;

  /// No description provided for @deviceInfo_off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get deviceInfo_off;

  /// No description provided for @deviceInfo_airtimeDescription.
  ///
  /// In en, this message translates to:
  /// **'Total since the radio started'**
  String get deviceInfo_airtimeDescription;

  /// No description provided for @deviceInfo_privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get deviceInfo_privacy;

  /// No description provided for @deviceInfo_transmit.
  ///
  /// In en, this message translates to:
  /// **'Transmit'**
  String get deviceInfo_transmit;

  /// No description provided for @deviceInfo_receive.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get deviceInfo_receive;

  /// No description provided for @deviceInfo_telemetryDescription.
  ///
  /// In en, this message translates to:
  /// **'From your radio, updated when the page opens or is refreshed'**
  String get deviceInfo_telemetryDescription;

  /// No description provided for @deviceInfo_asText.
  ///
  /// In en, this message translates to:
  /// **'As Text'**
  String get deviceInfo_asText;

  /// No description provided for @deviceInfo_viewAsText.
  ///
  /// In en, this message translates to:
  /// **'View as Text'**
  String get deviceInfo_viewAsText;

  /// No description provided for @deviceInfo_copied.
  ///
  /// In en, this message translates to:
  /// **'Device info copied'**
  String get deviceInfo_copied;

  /// No description provided for @deviceInfo_saved.
  ///
  /// In en, this message translates to:
  /// **'Device info saved'**
  String get deviceInfo_saved;

  /// No description provided for @deviceInfo_reportGenerated.
  ///
  /// In en, this message translates to:
  /// **'Generated'**
  String get deviceInfo_reportGenerated;

  /// No description provided for @deviceInfo_protocolVersion.
  ///
  /// In en, this message translates to:
  /// **'Protocol Version'**
  String get deviceInfo_protocolVersion;

  /// No description provided for @deviceInfo_customVars.
  ///
  /// In en, this message translates to:
  /// **'Custom Variables'**
  String get deviceInfo_customVars;

  /// No description provided for @deviceInfo_maxTxPower.
  ///
  /// In en, this message translates to:
  /// **'Max TX Power'**
  String get deviceInfo_maxTxPower;

  /// No description provided for @deviceInfo_noiseFloor.
  ///
  /// In en, this message translates to:
  /// **'Noise Floor'**
  String get deviceInfo_noiseFloor;

  /// No description provided for @deviceInfo_lastRssi.
  ///
  /// In en, this message translates to:
  /// **'Last RSSI'**
  String get deviceInfo_lastRssi;

  /// No description provided for @deviceInfo_lastSnr.
  ///
  /// In en, this message translates to:
  /// **'Last SNR'**
  String get deviceInfo_lastSnr;

  /// No description provided for @deviceInfo_db.
  ///
  /// In en, this message translates to:
  /// **'{db} dB'**
  String deviceInfo_db(String db);

  /// No description provided for @deviceInfo_durationDays.
  ///
  /// In en, this message translates to:
  /// **'{days}d {hours}h'**
  String deviceInfo_durationDays(int days, int hours);

  /// No description provided for @deviceInfo_durationHours.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String deviceInfo_durationHours(int hours, int minutes);

  /// No description provided for @deviceInfo_durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m {seconds}s'**
  String deviceInfo_durationMinutes(int minutes, int seconds);

  /// No description provided for @deviceInfo_durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String deviceInfo_durationSeconds(int seconds);

  /// No description provided for @deviceInfo_forDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}} {hours, plural, =1{1 hour} other{{hours} hours}}'**
  String deviceInfo_forDays(int days, int hours);

  /// No description provided for @deviceInfo_forDaysOnly.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String deviceInfo_forDaysOnly(int days);

  /// No description provided for @deviceInfo_forHours.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{1 hour} other{{hours} hours}}'**
  String deviceInfo_forHours(int hours);

  /// No description provided for @deviceInfo_forMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String deviceInfo_forMinutes(int minutes);

  /// No description provided for @deviceInfo_forSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} sec'**
  String deviceInfo_forSeconds(int seconds);

  /// No description provided for @deviceInfo_dayTime.
  ///
  /// In en, this message translates to:
  /// **'{day}, {time}'**
  String deviceInfo_dayTime(String day, String time);

  /// No description provided for @deviceInfo_valueWithDetail.
  ///
  /// In en, this message translates to:
  /// **'{value} ({detail})'**
  String deviceInfo_valueWithDetail(String value, String detail);

  /// No description provided for @deviceInfo_app.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get deviceInfo_app;

  /// No description provided for @shareContact_title.
  ///
  /// In en, this message translates to:
  /// **'Share Contact'**
  String get shareContact_title;

  /// No description provided for @shareContact_scanHint.
  ///
  /// In en, this message translates to:
  /// **'Scan to add this contact'**
  String get shareContact_scanHint;

  /// No description provided for @shareContact_copyKey.
  ///
  /// In en, this message translates to:
  /// **'Copy Key'**
  String get shareContact_copyKey;

  /// No description provided for @shareContact_shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share the contact'**
  String get shareContact_shareFailed;

  /// No description provided for @shareContact_info.
  ///
  /// In en, this message translates to:
  /// **'To chat directly with someone, they must have you in their contacts and you must have them in yours.'**
  String get shareContact_info;

  /// Confirmation title when joining a hashtag mentioned in a message. tag does not include #.
  ///
  /// In en, this message translates to:
  /// **'Join #{tag}?'**
  String chat_joinHashtagTitle(String tag);

  /// Confirmation body when the hashtag will be a public channel
  ///
  /// In en, this message translates to:
  /// **'This adds a public hashtag channel. Anyone can join it.'**
  String get chat_joinHashtagPublicBody;

  /// Confirmation body when the hashtag will be a community channel
  ///
  /// In en, this message translates to:
  /// **'This adds a community hashtag channel for {community}. Only members of that community can join.'**
  String chat_joinHashtagCommunityBody(String community);

  /// Confirms joining the hashtag channel
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get chat_joinHashtagAction;

  /// Snackbar when adding the hashtag channel fails. tag does not include #.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t join #{tag}'**
  String chat_joinHashtagFailed(String tag);

  /// Accessibility label for the nickname list above the message composer
  ///
  /// In en, this message translates to:
  /// **'Mention suggestions'**
  String get mention_suggestions;

  /// Subtitle on a mention suggestion for someone who recently posted in this chat
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get mention_recent;

  /// No description provided for @repeater_deviceInfoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Firmware and operator info'**
  String get repeater_deviceInfoSubtitle;

  /// No description provided for @repeaterInfo_operatorInfo.
  ///
  /// In en, this message translates to:
  /// **'Operator Info'**
  String get repeaterInfo_operatorInfo;

  /// No description provided for @repeaterInfo_firmwareCopied.
  ///
  /// In en, this message translates to:
  /// **'Firmware version copied'**
  String get repeaterInfo_firmwareCopied;

  /// Under a forked firmware's version: the stock MeshCore version it is built on
  ///
  /// In en, this message translates to:
  /// **'Based on MeshCore {version}'**
  String repeaterInfo_basedOn(String version);

  /// Under the build date: a forked firmware's build hash
  ///
  /// In en, this message translates to:
  /// **'Build {id}'**
  String repeaterInfo_buildId(String id);

  /// No description provided for @repeaterInfo_operatorInfoCopied.
  ///
  /// In en, this message translates to:
  /// **'Operator info copied'**
  String get repeaterInfo_operatorInfoCopied;

  /// No description provided for @repeaterInfo_ownerInfoFailed.
  ///
  /// In en, this message translates to:
  /// **'No reply from the repeater'**
  String get repeaterInfo_ownerInfoFailed;

  /// No description provided for @repeaterInfo_needsFirmware.
  ///
  /// In en, this message translates to:
  /// **'This repeater\'s firmware doesn\'t share its version or operator info. It needs v1.12 or newer.'**
  String get repeaterInfo_needsFirmware;

  /// No description provided for @repeaterInfo_adminDetails.
  ///
  /// In en, this message translates to:
  /// **'Admin Details'**
  String get repeaterInfo_adminDetails;

  /// No description provided for @repeaterInfo_adminDetailsDescription.
  ///
  /// In en, this message translates to:
  /// **'Asked only when you tap one'**
  String get repeaterInfo_adminDetailsDescription;

  /// No description provided for @repeaterInfo_tapToLoad.
  ///
  /// In en, this message translates to:
  /// **'Tap to load'**
  String get repeaterInfo_tapToLoad;

  /// No description provided for @repeaterInfo_lastReset.
  ///
  /// In en, this message translates to:
  /// **'Last Reset'**
  String get repeaterInfo_lastReset;

  /// No description provided for @repeaterInfo_shutdownReason.
  ///
  /// In en, this message translates to:
  /// **'Shutdown: {reason}'**
  String repeaterInfo_shutdownReason(String reason);

  /// No description provided for @repeaterInfo_notOnFirmware.
  ///
  /// In en, this message translates to:
  /// **'Not on this firmware'**
  String get repeaterInfo_notOnFirmware;

  /// No description provided for @repeaterInfo_notOnBoard.
  ///
  /// In en, this message translates to:
  /// **'Not available on this board'**
  String get repeaterInfo_notOnBoard;

  /// The repeater's power supply: USB, solar, external power and charger
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get repeaterInfo_power;

  /// No description provided for @repeaterInfo_powerUsb.
  ///
  /// In en, this message translates to:
  /// **'USB: {state}'**
  String repeaterInfo_powerUsb(String state);

  /// No description provided for @repeaterInfo_powerSolar.
  ///
  /// In en, this message translates to:
  /// **'Solar: {state}'**
  String repeaterInfo_powerSolar(String state);

  /// External power supply
  ///
  /// In en, this message translates to:
  /// **'External: {state}'**
  String repeaterInfo_powerExternal(String state);

  /// Whether the battery is charging
  ///
  /// In en, this message translates to:
  /// **'Charging: {state}'**
  String repeaterInfo_powerCharger(String state);

  /// No description provided for @repeaterInfo_noReply.
  ///
  /// In en, this message translates to:
  /// **'{item}: no reply'**
  String repeaterInfo_noReply(String item);

  /// No description provided for @common_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get common_yes;

  /// No description provided for @common_no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get common_no;

  /// Value of the Operator Info cell when the node's owner never set any
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get repeaterInfo_operatorInfoNotSet;

  /// Composer action that opens the MCOimg drawing editor
  ///
  /// In en, this message translates to:
  /// **'Draw image (MCOimg)'**
  String get mcoimg_drawAction;

  /// Notification summary for a received MCOimg image
  ///
  /// In en, this message translates to:
  /// **'Image received'**
  String get mcoimg_received;

  /// Shown when an MCOimg image is too large to send
  ///
  /// In en, this message translates to:
  /// **'MCOimg does not fit in one packet'**
  String get mcoimg_cannotSend;

  /// Confirmation after saving an MCOimg image as PNG
  ///
  /// In en, this message translates to:
  /// **'Image saved'**
  String get mcoimg_saved;

  /// No description provided for @mcoimg_startTitle.
  ///
  /// In en, this message translates to:
  /// **'Send a drawing'**
  String get mcoimg_startTitle;

  /// Option to start a blank MCOimg drawing
  ///
  /// In en, this message translates to:
  /// **'Draw a new MCOimg'**
  String get mcoimg_drawNew;

  /// No description provided for @mcoimg_drawShapes.
  ///
  /// In en, this message translates to:
  /// **'Draw with shapes and text'**
  String get mcoimg_drawShapes;

  /// Option to import a picture as an MCOimg
  ///
  /// In en, this message translates to:
  /// **'Import a picture'**
  String get mcoimg_importPicture;

  /// Shown when a picked image cannot be decoded
  ///
  /// In en, this message translates to:
  /// **'Could not read that image'**
  String get mcoimg_couldNotReadImage;

  /// Encoding choice label: format version and byte size
  ///
  /// In en, this message translates to:
  /// **'{version} ({bytes}B)'**
  String mcoimg_versionSizeChoice(String version, int bytes);

  /// Import dialog title
  ///
  /// In en, this message translates to:
  /// **'Import image'**
  String get mcoimg_importTitle;

  /// Label for image dimensions or byte size
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get mcoimg_size;

  /// Label for the color palette
  ///
  /// In en, this message translates to:
  /// **'Palette'**
  String get mcoimg_palette;

  /// Monochrome palette option
  ///
  /// In en, this message translates to:
  /// **'Monochrome'**
  String get mcoimg_paletteMonochrome;

  /// Master palette option with color count
  ///
  /// In en, this message translates to:
  /// **'Master {colors}'**
  String mcoimg_paletteMaster(int colors);

  /// Dithering switch label
  ///
  /// In en, this message translates to:
  /// **'Dither'**
  String get mcoimg_dither;

  /// Image dimensions
  ///
  /// In en, this message translates to:
  /// **'{width} × {height}'**
  String mcoimg_dimensions(int width, int height);

  /// Note that the palette or size was reduced to fit one packet
  ///
  /// In en, this message translates to:
  /// **'Using {profile}, {width} × {height} to fit one packet'**
  String mcoimg_usingProfileToFit(String profile, int width, int height);

  /// Encoding summary in the import dialog
  ///
  /// In en, this message translates to:
  /// **'{version} · {transport}\n{bytes} / {budget} bytes · 1 packet'**
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  );

  /// Encoding summary when the image is too large
  ///
  /// In en, this message translates to:
  /// **'{version} · {transport}\n{bytes} / {budget} bytes · 1 packet · DOES NOT FIT'**
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  );

  /// Accept the imported image and open it in the editor
  ///
  /// In en, this message translates to:
  /// **'Use in editor'**
  String get mcoimg_useInEditor;

  /// Transport label for binary channel messages
  ///
  /// In en, this message translates to:
  /// **'Channel data'**
  String get mcoimg_transportChannelData;

  /// Transport label for text channel messages
  ///
  /// In en, this message translates to:
  /// **'Channel text'**
  String get mcoimg_transportChannelText;

  /// Transport label for direct messages
  ///
  /// In en, this message translates to:
  /// **'Direct message'**
  String get mcoimg_transportDirectMessage;

  /// Title of the send preview sheet
  ///
  /// In en, this message translates to:
  /// **'Send MCOimg'**
  String get mcoimg_sendTitle;

  /// Format row label
  ///
  /// In en, this message translates to:
  /// **'MCOimg {version}'**
  String mcoimg_formatLabel(String version);

  /// Byte usage of the encoded image
  ///
  /// In en, this message translates to:
  /// **'{bytes} / {budget} bytes'**
  String mcoimg_bytesUsed(int bytes, int budget);

  /// Estimated radio airtime label
  ///
  /// In en, this message translates to:
  /// **'Airtime'**
  String get mcoimg_airtime;

  /// Shown when airtime cannot be estimated
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get mcoimg_airtimeUnknown;

  /// Warning shown when the chosen encoding is not equivalent to the drawing
  ///
  /// In en, this message translates to:
  /// **'This encoding converts the drawing; colors or editability may change.'**
  String get mcoimg_conversionWarning;

  /// Send button label when the image is too large
  ///
  /// In en, this message translates to:
  /// **'Does not fit'**
  String get mcoimg_doesNotFit;

  /// Tooltip for saving an image as PNG
  ///
  /// In en, this message translates to:
  /// **'Save as PNG'**
  String get mcoimg_saveAsPng;

  /// Tooltip for copying the raw image payload
  ///
  /// In en, this message translates to:
  /// **'Copy payload'**
  String get mcoimg_copyPayload;

  /// Confirmation after copying the payload
  ///
  /// In en, this message translates to:
  /// **'Image payload copied'**
  String get mcoimg_payloadCopied;

  /// Placeholder for an image format that cannot be shown
  ///
  /// In en, this message translates to:
  /// **'Unsupported image format'**
  String get mcoimg_unsupportedFormat;

  /// Placeholder for a received image whose decoding timed out or failed; a Retry button follows
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t show this image'**
  String get mcoimg_decodeFailed;

  /// Title of the drawing editor
  ///
  /// In en, this message translates to:
  /// **'Draw MCOimg'**
  String get mcoimg_editorTitle;

  /// Title of the text prompt and the text tool
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get mcoimg_textTitle;

  /// Hint in the text prompt
  ///
  /// In en, this message translates to:
  /// **'Text to draw'**
  String get mcoimg_textHint;

  /// Canvas size menu item and dialog title
  ///
  /// In en, this message translates to:
  /// **'Canvas size'**
  String get mcoimg_canvasSize;

  /// Button that opens the send preview
  ///
  /// In en, this message translates to:
  /// **'Preview & send'**
  String get mcoimg_previewAndSend;

  /// Pencil tool
  ///
  /// In en, this message translates to:
  /// **'Pencil'**
  String get mcoimg_toolPencil;

  /// Eraser tool
  ///
  /// In en, this message translates to:
  /// **'Eraser'**
  String get mcoimg_toolEraser;

  /// Fill tool
  ///
  /// In en, this message translates to:
  /// **'Fill'**
  String get mcoimg_toolFill;

  /// Color picker tool
  ///
  /// In en, this message translates to:
  /// **'Pick color'**
  String get mcoimg_toolPickColor;

  /// Dot tool
  ///
  /// In en, this message translates to:
  /// **'Dot'**
  String get mcoimg_toolDot;

  /// Line tool
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get mcoimg_toolLine;

  /// Rectangle tool
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get mcoimg_toolRectangle;

  /// Ellipse tool
  ///
  /// In en, this message translates to:
  /// **'Ellipse'**
  String get mcoimg_toolEllipse;

  /// Redo action tooltip
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get mcoimg_redo;

  /// How many bytes an image is over its one-packet budget
  ///
  /// In en, this message translates to:
  /// **'{bytes} bytes over'**
  String mcoimg_bytesOver(int bytes);

  /// Label for the local one-packet airtime estimate of an image
  ///
  /// In en, this message translates to:
  /// **'Estimated airtime (1 packet, this radio)'**
  String get mcoimg_airtimeOnePacket;

  /// Shown while the image send preview is being encoded
  ///
  /// In en, this message translates to:
  /// **'Encoding…'**
  String get mcoimg_encoding;

  /// Send preview: a slower, stronger compression is running in the background while the current result can already be sent
  ///
  /// In en, this message translates to:
  /// **'Looking for a smaller encoding. You can send now.'**
  String get mcoimg_compressingFurther;

  /// Why image Send is disabled while the radio name is unknown
  ///
  /// In en, this message translates to:
  /// **'Send is available once the radio\'s name is known.'**
  String get mcoimg_senderNameUnknown;

  /// Why image Send is disabled while disconnected
  ///
  /// In en, this message translates to:
  /// **'Connect a radio to send this image.'**
  String get mcoimg_radioDisconnected;

  /// Why image Send is disabled when the encoded image fails its decode check
  ///
  /// In en, this message translates to:
  /// **'This encoding didn\'t decode back correctly, so it can\'t be sent.'**
  String get mcoimg_previewFailed;

  /// Shown when no image encoding could be made from the drawing
  ///
  /// In en, this message translates to:
  /// **'This drawing can\'t be encoded. Try fewer colors or less text.'**
  String get mcoimg_encodeFailed;

  /// Explicit choice to send a drawing with lines, shapes or text as a flattened v3 raster
  ///
  /// In en, this message translates to:
  /// **'Flatten to v3 (not editable, text becomes pixels)'**
  String get mcoimg_flattenToV3;

  /// Warning under the flattened v3 image choice
  ///
  /// In en, this message translates to:
  /// **'Lines, shapes and text become pixels. Receivers can\'t edit them.'**
  String get mcoimg_flattenWarning;

  /// Button that closes the image send preview and returns to the editor
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get mcoimg_keepEditing;

  /// Snackbar when sending an image failed
  ///
  /// In en, this message translates to:
  /// **'The image wasn\'t sent. Your drawing is kept.'**
  String get mcoimg_sendFailed;

  /// Snackbar when the radio did not confirm an image send in time
  ///
  /// In en, this message translates to:
  /// **'The radio didn\'t confirm the image, so it may not have been sent. Your drawing is kept.'**
  String get mcoimg_sendUnconfirmed;

  /// Snackbar when an image no longer fits its packet at send time
  ///
  /// In en, this message translates to:
  /// **'The image no longer fits one packet. Your drawing is kept.'**
  String get mcoimg_sendNoLongerFits;

  /// Snackbar when the radio connection or transport changed before an image was sent
  ///
  /// In en, this message translates to:
  /// **'The connection changed. Check the preview and send again.'**
  String get mcoimg_sendConnectionChanged;

  /// Channel list preview and viewer title for an MCOimg image message
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get mcoimg_imagePreview;

  /// Signal-to-noise ratio of a received image packet
  ///
  /// In en, this message translates to:
  /// **'SNR {snr} dB'**
  String mcoimg_snr(String snr);

  /// Label above the original text of an image message this app cannot show
  ///
  /// In en, this message translates to:
  /// **'Original text'**
  String get mcoimg_unsupportedTokenText;

  /// Shown on an outgoing image whose send failed
  ///
  /// In en, this message translates to:
  /// **'Not sent'**
  String get mcoimg_sendFailedRow;

  /// Under an image the radio did not confirm sending; it may or may not have gone out
  ///
  /// In en, this message translates to:
  /// **'Not confirmed'**
  String get mcoimg_sendUnconfirmedRow;

  /// Editor tool that selects and moves shapes
  ///
  /// In en, this message translates to:
  /// **'Select and move'**
  String get mcoimg_toolSelect;

  /// Editor tool that pans the zoomed canvas
  ///
  /// In en, this message translates to:
  /// **'Move view'**
  String get mcoimg_toolPan;

  /// Editor tool that draws a polyline by tapping its corners
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get mcoimg_toolPath;

  /// Editor tool that draws a curved line
  ///
  /// In en, this message translates to:
  /// **'Curve'**
  String get mcoimg_toolWave;

  /// Style button for the outline color of new shapes; also the pencil color
  ///
  /// In en, this message translates to:
  /// **'Line color'**
  String get mcoimg_strokeColor;

  /// Style button for the inside color of new shapes
  ///
  /// In en, this message translates to:
  /// **'Fill color'**
  String get mcoimg_fillColor;

  /// Fill choice that leaves the inside of a shape empty
  ///
  /// In en, this message translates to:
  /// **'No fill'**
  String get mcoimg_noFill;

  /// Current outline width of new shapes
  ///
  /// In en, this message translates to:
  /// **'Line width {width}'**
  String mcoimg_strokeWidthValue(int width);

  /// Button that makes the line width smaller
  ///
  /// In en, this message translates to:
  /// **'Thinner line'**
  String get mcoimg_thinner;

  /// Button that makes the line width larger
  ///
  /// In en, this message translates to:
  /// **'Thicker line'**
  String get mcoimg_thicker;

  /// Option that joins the last corner of a path or curve back to the first
  ///
  /// In en, this message translates to:
  /// **'Closed shape'**
  String get mcoimg_closedShape;

  /// Button that ends the path being drawn
  ///
  /// In en, this message translates to:
  /// **'Finish path'**
  String get mcoimg_finishPath;

  /// Title of the editor layers panel
  ///
  /// In en, this message translates to:
  /// **'Layers'**
  String get mcoimg_layers;

  /// Name of the raster layer in the layers panel
  ///
  /// In en, this message translates to:
  /// **'Pixel layer'**
  String get mcoimg_pixelLayer;

  /// Name of a text layer in the layers panel
  ///
  /// In en, this message translates to:
  /// **'Text: {text}'**
  String mcoimg_layerText(String text);

  /// Name of a group of shapes in the layers panel
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get mcoimg_layerGroup;

  /// Moves the selected layer one step up
  ///
  /// In en, this message translates to:
  /// **'Bring forward'**
  String get mcoimg_bringForward;

  /// Moves the selected layer one step down
  ///
  /// In en, this message translates to:
  /// **'Send backward'**
  String get mcoimg_sendBackward;

  /// Makes a hidden layer visible
  ///
  /// In en, this message translates to:
  /// **'Show layer'**
  String get mcoimg_showLayer;

  /// Hides a layer; hidden layers are not sent
  ///
  /// In en, this message translates to:
  /// **'Hide layer'**
  String get mcoimg_hideLayer;

  /// Note in the layers panel
  ///
  /// In en, this message translates to:
  /// **'Hidden layers stay here but are not sent.'**
  String get mcoimg_hiddenNotSent;

  /// Applies the current line color, fill and width to the selected shape
  ///
  /// In en, this message translates to:
  /// **'Use current colors and width'**
  String get mcoimg_applyStyle;

  /// Edits the selected text
  ///
  /// In en, this message translates to:
  /// **'Edit text'**
  String get mcoimg_editText;

  /// Makes the selected curve bend more
  ///
  /// In en, this message translates to:
  /// **'Deeper curve'**
  String get mcoimg_deeperCurve;

  /// Makes the selected curve bend less
  ///
  /// In en, this message translates to:
  /// **'Shallower curve'**
  String get mcoimg_shallowerCurve;

  /// Bends the selected curve to the other side
  ///
  /// In en, this message translates to:
  /// **'Flip curve'**
  String get mcoimg_flipCurve;

  /// Editor zoom button
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get mcoimg_zoomIn;

  /// Editor zoom button
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get mcoimg_zoomOut;

  /// Shows the whole canvas
  ///
  /// In en, this message translates to:
  /// **'Fit to view'**
  String get mcoimg_fitToView;

  /// Shows or hides grid lines between pixels
  ///
  /// In en, this message translates to:
  /// **'Pixel grid'**
  String get mcoimg_pixelGrid;

  /// Heading for entering any canvas width and height
  ///
  /// In en, this message translates to:
  /// **'Custom size'**
  String get mcoimg_customSize;

  /// Canvas width field
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get mcoimg_width;

  /// Canvas height field
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get mcoimg_height;

  /// Allowed range for a canvas width or height
  ///
  /// In en, this message translates to:
  /// **'1 to 256'**
  String get mcoimg_sizeRange;

  /// Applies the entered canvas size
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get mcoimg_apply;

  /// Heading for small canvas sizes suited to pixel art
  ///
  /// In en, this message translates to:
  /// **'Pixel drawing'**
  String get mcoimg_pixelPresets;

  /// Heading for large canvas sizes suited to shapes and text
  ///
  /// In en, this message translates to:
  /// **'Shapes and text'**
  String get mcoimg_vectorPresets;

  /// Grayscale palette with this many shades
  ///
  /// In en, this message translates to:
  /// **'Grayscale {colors}'**
  String mcoimg_paletteGrayscale(int colors);

  /// Palette picked from a wide range of colors, with this many colors
  ///
  /// In en, this message translates to:
  /// **'Wide range {colors}'**
  String mcoimg_paletteDynamic(int colors);

  /// Marks the palette the drawing uses
  ///
  /// In en, this message translates to:
  /// **'Current palette'**
  String get mcoimg_paletteCurrent;

  /// Note in the palette picker
  ///
  /// In en, this message translates to:
  /// **'Colors already drawn change to the nearest color in the new palette.'**
  String get mcoimg_paletteRemapNote;

  /// Opens the custom color picker
  ///
  /// In en, this message translates to:
  /// **'Custom color'**
  String get mcoimg_customColor;

  /// Label of the color the user mixed
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get mcoimg_customColorRequested;

  /// Label of the palette color that will be used
  ///
  /// In en, this message translates to:
  /// **'Nearest in palette'**
  String get mcoimg_customColorNearest;

  /// Red slider
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get mcoimg_red;

  /// Green slider
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get mcoimg_green;

  /// Blue slider
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get mcoimg_blue;

  /// Picks the nearest palette color
  ///
  /// In en, this message translates to:
  /// **'Use color'**
  String get mcoimg_useColor;

  /// Screen-reader label of a color swatch
  ///
  /// In en, this message translates to:
  /// **'Color {hex}'**
  String mcoimg_colorSwatch(String hex);

  /// Label of the transparent color
  ///
  /// In en, this message translates to:
  /// **'Transparent'**
  String get mcoimg_transparent;

  /// Title of the clear canvas confirmation
  ///
  /// In en, this message translates to:
  /// **'Clear the canvas?'**
  String get mcoimg_clearTitle;

  /// Body of the clear canvas confirmation
  ///
  /// In en, this message translates to:
  /// **'Everything you drew will be removed.'**
  String get mcoimg_clearMessage;

  /// Title of the leave-editor confirmation
  ///
  /// In en, this message translates to:
  /// **'Discard this drawing?'**
  String get mcoimg_discardTitle;

  /// Body of the leave-editor confirmation
  ///
  /// In en, this message translates to:
  /// **'Your changes to this drawing will be lost.'**
  String get mcoimg_discardMessage;

  /// Leaves the editor without keeping the drawing
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get mcoimg_discard;

  /// Shown when a drawing with shapes or text would go over 64 colors
  ///
  /// In en, this message translates to:
  /// **'This drawing already uses 64 colors. Pick a color it already uses.'**
  String get mcoimg_tooManyColors;

  /// Shown when the eraser cannot reserve a transparent color
  ///
  /// In en, this message translates to:
  /// **'Every color of this palette is in the picture, so none is left to mark as transparent.'**
  String get mcoimg_noTransparentColor;

  /// Shown when a palette change has to fill transparent pixels because the new palette has no free color
  ///
  /// In en, this message translates to:
  /// **'This palette has no color to spare for transparency, so see-through parts are now white.'**
  String get mcoimg_transparencyDropped;

  /// Error under the text field when MCOtxt cannot encode the text
  ///
  /// In en, this message translates to:
  /// **'This text has characters that can\'t be sent.'**
  String get mcoimg_textUnsupported;

  /// Current text size in canvas cells
  ///
  /// In en, this message translates to:
  /// **'Text size {size}'**
  String mcoimg_fontSize(int size);

  /// Option that makes the text box run to the right edge of the canvas
  ///
  /// In en, this message translates to:
  /// **'Box reaches the right edge'**
  String get mcoimg_textBoxFullWidth;

  /// Width of the text box in canvas cells
  ///
  /// In en, this message translates to:
  /// **'Box width {width}'**
  String mcoimg_textBoxWidth(int width);

  /// Text alignment
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get mcoimg_alignLeft;

  /// Text alignment
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get mcoimg_alignCenter;

  /// Text alignment
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get mcoimg_alignRight;

  /// Shown while the drawing's encoded size is being measured
  ///
  /// In en, this message translates to:
  /// **'Measuring size…'**
  String get mcoimg_sizePending;

  /// Live encoded size of the drawing when it fits one packet
  ///
  /// In en, this message translates to:
  /// **'MCOimg {version} · {bytes} / {budget} bytes · fits'**
  String mcoimg_sizeFits(String version, int bytes, int budget);

  /// Live encoded size of the drawing when it is too large
  ///
  /// In en, this message translates to:
  /// **'MCOimg {version} · {bytes} / {budget} bytes · {over} over'**
  String mcoimg_sizeOver(String version, int bytes, int budget, int over);

  /// Screen-reader label of the editor canvas
  ///
  /// In en, this message translates to:
  /// **'Drawing canvas, {width} × {height}'**
  String mcoimg_canvasLabel(int width, int height);

  /// Editor overflow menu
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get mcoimg_moreOptions;

  /// Title of the add or edit text sheet
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get mcoimg_textSheetTitle;

  /// Snackbar when an imported picture is over the file size or pixel limit
  ///
  /// In en, this message translates to:
  /// **'That picture is too large to import'**
  String get mcoimg_importTooLarge;

  /// Section header for the crop controls in the import screen
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get mcoimg_importCrop;

  /// Crop aspect ratio option: same shape as the picture
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get mcoimg_cropAspectOriginal;

  /// Crop aspect ratio option: 1:1
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get mcoimg_cropAspectSquare;

  /// Crop aspect ratio option: any shape
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get mcoimg_cropAspectFree;

  /// Button that selects the whole picture again
  ///
  /// In en, this message translates to:
  /// **'Reset crop'**
  String get mcoimg_cropReset;

  /// Screen reader label for the crop rectangle
  ///
  /// In en, this message translates to:
  /// **'Crop area. Drag to move it, or drag a corner to resize it.'**
  String get mcoimg_cropAreaLabel;

  /// Section header for the original and result previews
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get mcoimg_importPreview;

  /// Caption under the original picture
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get mcoimg_importOriginal;

  /// Caption under the decoded MCOimg result
  ///
  /// In en, this message translates to:
  /// **'As sent'**
  String get mcoimg_importResult;

  /// Section header for size, palette and scaling controls
  ///
  /// In en, this message translates to:
  /// **'Size and colors'**
  String get mcoimg_importQuality;

  /// Label for the pixel art / photo scaling choice
  ///
  /// In en, this message translates to:
  /// **'Scaling'**
  String get mcoimg_scaling;

  /// Scaling option that keeps hard edges
  ///
  /// In en, this message translates to:
  /// **'Pixel art'**
  String get mcoimg_scalingPixelArt;

  /// Scaling option that blends pixels smoothly
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get mcoimg_scalingPhoto;

  /// Explains the scaling options
  ///
  /// In en, this message translates to:
  /// **'Pixel art keeps hard edges and exact colors. Photo blends neighboring pixels for smoother shading.'**
  String get mcoimg_scalingHelp;

  /// Palette name: standard color palette
  ///
  /// In en, this message translates to:
  /// **'{count} colors'**
  String mcoimg_paletteColors(int count);

  /// Palette name: grayscale palette
  ///
  /// In en, this message translates to:
  /// **'{count} shades of gray'**
  String mcoimg_paletteGrays(int count);

  /// Palette name: color set taken from the 512-color table
  ///
  /// In en, this message translates to:
  /// **'{count} colors, extended set'**
  String mcoimg_paletteExtended(int count);

  /// Note under the palette when no color changes
  ///
  /// In en, this message translates to:
  /// **'This palette has every color in the picture.'**
  String get mcoimg_paletteExact;

  /// Section header for transparency controls
  ///
  /// In en, this message translates to:
  /// **'Transparency'**
  String get mcoimg_transparency;

  /// Explains how partial transparency is handled
  ///
  /// In en, this message translates to:
  /// **'MCOimg pixels are either fully see-through or solid. Partly see-through pixels become transparent or are blended onto a background color.'**
  String get mcoimg_transparencyHelp;

  /// Transparency option: keep see-through pixels
  ///
  /// In en, this message translates to:
  /// **'Keep transparent'**
  String get mcoimg_transparencyKeep;

  /// Transparency option: blend onto a background color
  ///
  /// In en, this message translates to:
  /// **'Fill background'**
  String get mcoimg_transparencyFill;

  /// Slider title for the transparency threshold
  ///
  /// In en, this message translates to:
  /// **'Transparent below {percent}% opacity'**
  String mcoimg_transparencyThreshold(int percent);

  /// Label for the background color swatches
  ///
  /// In en, this message translates to:
  /// **'Background color'**
  String get mcoimg_backgroundColor;

  /// Color name
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get mcoimg_colorWhite;

  /// Color name
  ///
  /// In en, this message translates to:
  /// **'Light gray'**
  String get mcoimg_colorLightGray;

  /// Color name
  ///
  /// In en, this message translates to:
  /// **'Dark gray'**
  String get mcoimg_colorDarkGray;

  /// Color name
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get mcoimg_colorBlack;

  /// Color name
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get mcoimg_colorRed;

  /// Color name
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get mcoimg_colorGreen;

  /// Color name
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get mcoimg_colorBlue;

  /// Color name
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get mcoimg_colorYellow;

  /// Label for the encoded size in bytes
  ///
  /// In en, this message translates to:
  /// **'Bytes'**
  String get mcoimg_bytesLabel;

  /// Label for the MCOimg version and transport
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get mcoimg_format;

  /// Version and transport, e.g. MCOimg v3 · Channel data
  ///
  /// In en, this message translates to:
  /// **'MCOimg {version} · {transport}'**
  String mcoimg_formatValue(String version, String transport);

  /// Shown while the preview is being recalculated
  ///
  /// In en, this message translates to:
  /// **'Updating preview…'**
  String get mcoimg_updatingPreview;

  /// Button that runs a slower search for a smaller encoding
  ///
  /// In en, this message translates to:
  /// **'Try harder'**
  String get mcoimg_tryHarder;

  /// Explains the Try harder button
  ///
  /// In en, this message translates to:
  /// **'Searches longer for a smaller encoding. This can take a while.'**
  String get mcoimg_tryHarderHelp;

  /// Shown while the slower search runs
  ///
  /// In en, this message translates to:
  /// **'Trying harder…'**
  String get mcoimg_tryingHarder;

  /// Title of the notice when the image does not fit one packet
  ///
  /// In en, this message translates to:
  /// **'Too big to send as is'**
  String get mcoimg_tooBigTitle;

  /// Explains what to do when the image does not fit
  ///
  /// In en, this message translates to:
  /// **'It is {over} bytes over the one-packet limit. You can still open it in the editor and simplify it, or pick a smaller size or palette.'**
  String mcoimg_tooBigBody(int over);

  /// Button that switches to the photo image sender
  ///
  /// In en, this message translates to:
  /// **'Send as a photo instead'**
  String get mcoimg_sendAsPhoto;

  /// Title and button for finding a version of the drawing that fits one packet
  ///
  /// In en, this message translates to:
  /// **'Optimize to fit'**
  String get mcoimg_optimizeToFit;

  /// Explains the Optimize to fit screen
  ///
  /// In en, this message translates to:
  /// **'The drawing does not fit in one packet. Pick a version that does. Nothing changes until you choose one.'**
  String get mcoimg_optimizeToFitHelp;

  /// Caption under the current drawing
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get mcoimg_optimizeToFitCurrent;

  /// Alternative that keeps every color
  ///
  /// In en, this message translates to:
  /// **'Same colors, smaller palette'**
  String get mcoimg_fitExactPalette;

  /// Alternative with a smaller palette
  ///
  /// In en, this message translates to:
  /// **'Fewer colors: {palette}'**
  String mcoimg_fitPalette(String palette);

  /// Alternative with a smaller canvas
  ///
  /// In en, this message translates to:
  /// **'Smaller: {width} × {height}'**
  String mcoimg_fitSize(int width, int height);

  /// Alternative with a smaller canvas and palette
  ///
  /// In en, this message translates to:
  /// **'{width} × {height}, {palette}'**
  String mcoimg_fitSizeAndPalette(int width, int height, String palette);

  /// Shown when no alternative fits
  ///
  /// In en, this message translates to:
  /// **'No smaller version fits. Simplify the drawing or use fewer colors.'**
  String get mcoimg_fitNone;

  /// Shown while alternatives are calculated
  ///
  /// In en, this message translates to:
  /// **'Looking for versions that fit…'**
  String get mcoimg_fitSearching;

  /// Button that applies the chosen alternative
  ///
  /// In en, this message translates to:
  /// **'Use this version'**
  String get mcoimg_useThisVersion;

  /// Live encoded size of the drawing when the transport is not known yet
  ///
  /// In en, this message translates to:
  /// **'MCOimg {version} · {bytes} bytes'**
  String mcoimg_sizeBody(String version, int bytes);

  /// Channel notice when a chess game begins
  ///
  /// In en, this message translates to:
  /// **'{name} started a chess game with {opponent}'**
  String chess_noticeStarted(String name, String opponent);

  /// Channel notice for the latest chess move
  ///
  /// In en, this message translates to:
  /// **'{name} played {move}'**
  String chess_noticePlayed(String name, String move);

  /// Channel notice when a player resigns
  ///
  /// In en, this message translates to:
  /// **'{name} resigned'**
  String chess_noticeResigned(String name);

  /// Button that opens a chess game to watch
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get chess_noticeWatch;

  /// Settings switch for chess notices in channel chats
  ///
  /// In en, this message translates to:
  /// **'Game notices in channels'**
  String get appSettings_gameNotices;

  /// Explains the chess notice switch and that hiding notices does not stop the game
  ///
  /// In en, this message translates to:
  /// **'Show chess games in the channel chat. Hide them for one channel from its menu. Hiding them does not stop the game.'**
  String get appSettings_gameNoticesSubtitle;

  /// Channel menu item that shows or hides chess notices
  ///
  /// In en, this message translates to:
  /// **'Game notices'**
  String get channels_gameNotices;

  /// This channel shows chess notices, overriding the app default
  ///
  /// In en, this message translates to:
  /// **'Shown in this channel'**
  String get channels_gameNoticesShown;

  /// This channel hides chess notices, overriding the app default
  ///
  /// In en, this message translates to:
  /// **'Hidden in this channel'**
  String get channels_gameNoticesHidden;

  /// This channel follows the app default for chess notices
  ///
  /// In en, this message translates to:
  /// **'Using the app default'**
  String get channels_gameNoticesDefault;

  /// Title of the dialog shown before a chess move is sent
  ///
  /// In en, this message translates to:
  /// **'Play this move?'**
  String get chess_moveConfirmTitle;

  /// Asks the player to confirm the chosen chess move
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to play {move}?'**
  String chess_moveConfirmBody(String move);

  /// Confirms and sends the chosen chess move
  ///
  /// In en, this message translates to:
  /// **'Play move'**
  String get chess_moveConfirmPlay;

  /// No description provided for @companionCli_title.
  ///
  /// In en, this message translates to:
  /// **'Companion CLI'**
  String get companionCli_title;

  /// No description provided for @companionCli_noReply.
  ///
  /// In en, this message translates to:
  /// **'No reply received.'**
  String get companionCli_noReply;

  /// No description provided for @companionCli_requiresFirmware.
  ///
  /// In en, this message translates to:
  /// **'Requires firmware v1.18+ (ver code 14+)'**
  String get companionCli_requiresFirmware;

  /// No description provided for @settings_companionCliSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Run commands on this companion radio'**
  String get settings_companionCliSubtitle;

  /// Settings screen: header above the Contact Settings and Privacy Settings rows
  ///
  /// In en, this message translates to:
  /// **'Contacts & Privacy'**
  String get settings_contactsAndPrivacy;

  /// App Settings: title of the chat text size slider
  ///
  /// In en, this message translates to:
  /// **'Chat text size: {percent}%'**
  String appSettings_chatTextSize(int percent);

  /// App Settings: hint under the chat text size title
  ///
  /// In en, this message translates to:
  /// **'You can also pinch with two fingers in a chat'**
  String get appSettings_chatTextSizeSubtitle;

  /// App Settings: sample chat message shown at the chosen text size
  ///
  /// In en, this message translates to:
  /// **'This is how your messages will look.'**
  String get appSettings_chatTextSizeSample;

  /// App Settings: button that sets the chat text size back to 100%
  ///
  /// In en, this message translates to:
  /// **'Reset to default size'**
  String get appSettings_chatTextSizeReset;

  /// No description provided for @chat_messagePrivately.
  ///
  /// In en, this message translates to:
  /// **'Message privately'**
  String get chat_messagePrivately;

  /// No description provided for @chat_senderNotHeard.
  ///
  /// In en, this message translates to:
  /// **'No advert heard from {name} yet, so they can\'t be messaged privately.'**
  String chat_senderNotHeard(String name);

  /// No description provided for @chat_addSenderTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to contacts?'**
  String get chat_addSenderTitle;

  /// No description provided for @chat_addSenderToMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} isn\'t in your contacts. Add them to send a private message?'**
  String chat_addSenderToMessage(String name);

  /// No description provided for @chat_pickSenderTitle.
  ///
  /// In en, this message translates to:
  /// **'Which {name}?'**
  String chat_pickSenderTitle(String name);

  /// No description provided for @chat_pickSenderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'More than one node uses this name'**
  String get chat_pickSenderSubtitle;

  /// No description provided for @chat_contactsFullTitle.
  ///
  /// In en, this message translates to:
  /// **'Contacts full ({count}/{max})'**
  String chat_contactsFullTitle(int count, int max);

  /// No description provided for @chat_contactsFullSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a contact to replace with {name}'**
  String chat_contactsFullSubtitle(String name);

  /// No description provided for @chat_contactsFullNoRoom.
  ///
  /// In en, this message translates to:
  /// **'Contacts are full and every contact is a favorite. Remove one first.'**
  String get chat_contactsFullNoRoom;

  /// No description provided for @chat_leastRecentlyActive.
  ///
  /// In en, this message translates to:
  /// **'least recently active'**
  String get chat_leastRecentlyActive;

  /// No description provided for @chat_replaceContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace contact?'**
  String get chat_replaceContactTitle;

  /// No description provided for @chat_replaceContactMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove {oldName} from the radio\'s contacts and add {newName}? Chat history with {oldName} is kept.'**
  String chat_replaceContactMessage(String oldName, String newName);

  /// No description provided for @chat_replaceContactConfirm.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get chat_replaceContactConfirm;

  /// No description provided for @shareChannel_title.
  ///
  /// In en, this message translates to:
  /// **'Share channel'**
  String get shareChannel_title;

  /// No description provided for @shareChannel_scanHint.
  ///
  /// In en, this message translates to:
  /// **'Scan this code to join the channel'**
  String get shareChannel_scanHint;

  /// No description provided for @shareChannel_warning.
  ///
  /// In en, this message translates to:
  /// **'Anyone with this code can read and write in this channel. Share it only with people you trust.'**
  String get shareChannel_warning;

  /// No description provided for @shareChannel_copyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get shareChannel_copyLink;

  /// No description provided for @shareChannel_linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Channel link copied'**
  String get shareChannel_linkCopied;

  /// No description provided for @shareChannel_shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share the channel'**
  String get shareChannel_shareFailed;

  /// Screen reader label of the sender's picture beside a channel message; opens message privately and add to contacts
  ///
  /// In en, this message translates to:
  /// **'Options for {name}'**
  String channelSender_options(String name);

  /// No description provided for @scanner_noRadiosTitle.
  ///
  /// In en, this message translates to:
  /// **'No radios found'**
  String get scanner_noRadiosTitle;

  /// No description provided for @scanner_checkRadioOn.
  ///
  /// In en, this message translates to:
  /// **'Is the radio switched on and close by?'**
  String get scanner_checkRadioOn;

  /// No description provided for @scanner_checkNotInUse.
  ///
  /// In en, this message translates to:
  /// **'Is it already connected to another phone or app? Disconnect it there first.'**
  String get scanner_checkNotInUse;

  /// No description provided for @scanner_checkBluetoothAllowed.
  ///
  /// In en, this message translates to:
  /// **'Is Bluetooth on, and is this app allowed to use it?'**
  String get scanner_checkBluetoothAllowed;

  /// No description provided for @scanner_scanFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'The scan didn\'t work'**
  String get scanner_scanFailedTitle;

  /// No description provided for @scanner_scanFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Turn Bluetooth off and on again, then tap Scan.'**
  String get scanner_scanFailedMessage;

  /// No description provided for @scanner_locationOffMessage.
  ///
  /// In en, this message translates to:
  /// **'This version of Android needs Location to find Bluetooth devices. Turn on Location, then tap Scan.'**
  String get scanner_locationOffMessage;

  /// No description provided for @scanner_notAllowedTitle.
  ///
  /// In en, this message translates to:
  /// **'This app isn\'t allowed to use Bluetooth'**
  String get scanner_notAllowedTitle;

  /// No description provided for @scanner_notAllowedMessage.
  ///
  /// In en, this message translates to:
  /// **'Open your device\'s settings, allow Bluetooth for this app, then tap Scan again.'**
  String get scanner_notAllowedMessage;

  /// No description provided for @scanner_notAllowedAndroidMessage.
  ///
  /// In en, this message translates to:
  /// **'Open Android settings, then Apps, then this app, then Permissions. Allow Nearby devices (on Android 11 or older, allow Location), then tap Scan again.'**
  String get scanner_notAllowedAndroidMessage;

  /// No description provided for @login_passwordRejected.
  ///
  /// In en, this message translates to:
  /// **'That password was not accepted. Check it and try again.'**
  String get login_passwordRejected;

  /// No description provided for @login_noAnswer.
  ///
  /// In en, this message translates to:
  /// **'No answer. It may be off or out of range, or the password may be wrong: a wrong password often gets no reply. Check the password, or change the routing here, then try again.'**
  String get login_noAnswer;

  /// No description provided for @login_notSent.
  ///
  /// In en, this message translates to:
  /// **'The login could not be sent. Check that your radio is still connected, then try again.'**
  String get login_notSent;

  /// No description provided for @login_usingSavedPassword.
  ///
  /// In en, this message translates to:
  /// **'Logging in with your saved password…'**
  String get login_usingSavedPassword;

  /// No description provided for @snrIndicator_about.
  ///
  /// In en, this message translates to:
  /// **'This icon shows how well your radio hears nearby repeaters. More bars mean a stronger signal.'**
  String get snrIndicator_about;

  /// No description provided for @snrIndicator_noneHeard.
  ///
  /// In en, this message translates to:
  /// **'Your radio has not heard a repeater directly yet. When it does, the signal shows here and you can tap it to see the list.'**
  String get snrIndicator_noneHeard;

  /// No description provided for @contacts_showOnMap.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get contacts_showOnMap;

  /// No description provided for @contacts_myCode.
  ///
  /// In en, this message translates to:
  /// **'My code'**
  String get contacts_myCode;

  /// No description provided for @nav_chats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get nav_chats;

  /// No description provided for @chats_search.
  ///
  /// In en, this message translates to:
  /// **'Search chats and messages'**
  String get chats_search;

  /// No description provided for @chats_filterPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get chats_filterPeople;

  /// No description provided for @chats_noUnread.
  ///
  /// In en, this message translates to:
  /// **'Nothing unread'**
  String get chats_noUnread;

  /// No description provided for @chats_noPeople.
  ///
  /// In en, this message translates to:
  /// **'No messages with people yet'**
  String get chats_noPeople;

  /// No description provided for @chats_noPeopleHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a contact to write to. Your conversations then show up here.'**
  String get chats_noPeopleHint;

  /// No description provided for @chats_empty.
  ///
  /// In en, this message translates to:
  /// **'No chats yet'**
  String get chats_empty;

  /// No description provided for @chats_emptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap + to write to someone or add a channel. Your conversations show up here.'**
  String get chats_emptyHint;

  /// No description provided for @chats_new.
  ///
  /// In en, this message translates to:
  /// **'New chat or channel'**
  String get chats_new;

  /// No description provided for @chats_messageContact.
  ///
  /// In en, this message translates to:
  /// **'Message a contact'**
  String get chats_messageContact;

  /// No description provided for @chats_noContactsHint.
  ///
  /// In en, this message translates to:
  /// **'Add a contact first, then you can write to them.'**
  String get chats_noContactsHint;

  /// No description provided for @chats_manageChannels.
  ///
  /// In en, this message translates to:
  /// **'Manage channels'**
  String get chats_manageChannels;

  /// No description provided for @chats_pin.
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get chats_pin;

  /// No description provided for @chats_unpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get chats_unpin;

  /// No description provided for @chats_pinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get chats_pinned;

  /// No description provided for @chats_markAllReadConfirm.
  ///
  /// In en, this message translates to:
  /// **'Mark every chat and channel as read? This cannot be undone.'**
  String get chats_markAllReadConfirm;

  /// No description provided for @chats_previewFrom.
  ///
  /// In en, this message translates to:
  /// **'{name}: {message}'**
  String chats_previewFrom(String name, String message);

  /// No description provided for @chats_messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get chats_messages;

  /// No description provided for @chats_nothingFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get chats_nothingFound;

  /// No description provided for @chats_showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count})'**
  String chats_showAll(int count);

  /// No description provided for @chats_moreMatches.
  ///
  /// In en, this message translates to:
  /// **'Showing the newest {count} messages. Type more to narrow the search.'**
  String chats_moreMatches(int count);

  /// No description provided for @radioStats_dotHint.
  ///
  /// In en, this message translates to:
  /// **'The dot in the top bar blinks while your radio is sending or receiving.'**
  String get radioStats_dotHint;

  /// No description provided for @pathTrace_notAvailableHint.
  ///
  /// In en, this message translates to:
  /// **'A node on the route may be out of range or switched off.'**
  String get pathTrace_notAvailableHint;

  /// No description provided for @settingsSearch_hint.
  ///
  /// In en, this message translates to:
  /// **'Search settings'**
  String get settingsSearch_hint;

  /// No description provided for @settingsSearch_noResults.
  ///
  /// In en, this message translates to:
  /// **'No matching settings'**
  String get settingsSearch_noResults;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Node Name; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'my name, username, nickname, rename'**
  String get settingsSearch_wordsNodeName;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Radio Settings; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'LoRa, preset, range'**
  String get settingsSearch_wordsRadio;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting TX Power; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'transmit power, signal strength, range'**
  String get settingsSearch_wordsTxPower;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Location; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'position, GPS, coordinates, where I am'**
  String get settingsSearch_wordsLocation;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Advert Location; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'share my location, hide my location, position, tracking'**
  String get settingsSearch_wordsShareLocation;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Telemetry; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'sensors, temperature, battery'**
  String get settingsSearch_wordsTelemetry;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Auto-add contacts; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'add people automatically, new contacts'**
  String get settingsSearch_wordsAutoAdd;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Theme; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'dark mode, night mode, light mode, appearance'**
  String get settingsSearch_wordsTheme;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Color theme; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'colors, style, background'**
  String get settingsSearch_wordsColorTheme;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Chat text size; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'font size, bigger text, larger letters, zoom'**
  String get settingsSearch_wordsTextSize;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Language; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'change language, English'**
  String get settingsSearch_wordsLanguage;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Enable Notifications; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'alerts, sounds, mute, silence'**
  String get settingsSearch_wordsNotifications;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Enable image messages; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'pictures, photos, camera'**
  String get settingsSearch_wordsImages;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Battery Chemistry; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'battery percentage, wrong battery level, charge'**
  String get settingsSearch_wordsBattery;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Units; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'kilometers, miles, distance, meters, feet'**
  String get settingsSearch_wordsUnits;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Offline Map Cache; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'download map, save map, no internet'**
  String get settingsSearch_wordsOfflineMap;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting map tile source; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'satellite, map style, map type, topographic'**
  String get settingsSearch_wordsMapType;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Message Filter; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'spam, block, hide messages, junk, mute words'**
  String get settingsSearch_wordsFilter;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Translation; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'translate messages, foreign language'**
  String get settingsSearch_wordsTranslation;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Create Backup and Restore Backup; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'save my data, transfer, new phone, import, export'**
  String get settingsSearch_wordsBackup;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Reboot Device; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'restart, reset, frozen, not responding'**
  String get settingsSearch_wordsReboot;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Delete All Contacts / Paths; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'remove, clear, erase, reset'**
  String get settingsSearch_wordsDelete;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting Sync Time; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'clock, wrong time, date'**
  String get settingsSearch_wordsClock;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting debug logs; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'report a problem, troubleshooting, diagnostics, errors'**
  String get settingsSearch_wordsLogs;

  /// Hidden search words for Settings search, comma-separated, never shown. Everyday words people might type for the setting About the App; add natural synonyms in your language rather than translating word for word.
  ///
  /// In en, this message translates to:
  /// **'app version, licenses, help'**
  String get settingsSearch_wordsAbout;

  /// Empty repeater list on Repeaters Heard
  ///
  /// In en, this message translates to:
  /// **'None in the last 30 minutes'**
  String get radioStats_noRepeaters;

  /// No description provided for @radioStats_packetCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 packet} other{{count} packets}}'**
  String radioStats_packetCount(int count);

  /// No description provided for @repeatersHeard_title.
  ///
  /// In en, this message translates to:
  /// **'Repeaters Heard'**
  String get repeatersHeard_title;

  /// Info box on Repeaters Heard and in the signal icon popup; scan answers are replies to Scan for nearby nodes or Send Request
  ///
  /// In en, this message translates to:
  /// **'Repeaters your radio heard in the last 30 minutes (adverts, flood packets and scan answers)'**
  String get repeatersHeard_info;

  /// Label above the list, with how many repeaters it shows
  ///
  /// In en, this message translates to:
  /// **'Repeaters ({count})'**
  String repeatersHeard_listTitle(int count);

  /// {order} is the Packets or Last Heard sort name
  ///
  /// In en, this message translates to:
  /// **'Sort: {order}'**
  String repeatersHeard_sortButton(String order);

  /// This repeater's packets out of all listed, e.g. 20 of 50
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String repeatersHeard_countOfTotal(int count, int total);

  /// Screen reader text for the visible "20 of 50"
  ///
  /// In en, this message translates to:
  /// **'{total, plural, =1{{count} of 1 packet} other{{count} of {total} packets}}'**
  String repeatersHeard_countOfTotalLabel(int count, int total);

  /// A repeater's name when two contacts share its ID, e.g. Hilltop or Ridge
  ///
  /// In en, this message translates to:
  /// **'{first} or {second}'**
  String repeatersHeard_twoNames(String first, String second);

  /// A repeater's name when three or more contacts share its ID, e.g. Hilltop or 2 more
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{first} or {count} more}}'**
  String repeatersHeard_moreNames(String first, int count);

  /// Title of a sheet listing the repeater and room contacts that share one ID; the user picks one
  ///
  /// In en, this message translates to:
  /// **'Which one?'**
  String get repeatersHeard_chooserTitle;

  /// {id} is a hex ID such as 5E
  ///
  /// In en, this message translates to:
  /// **'These contacts share the ID {id}, so the app can\'t tell which one your radio heard'**
  String repeatersHeard_chooserInfo(String id);

  /// Section title above the Send Request button; the button asks nearby repeaters to identify themselves
  ///
  /// In en, this message translates to:
  /// **'Identify Repeaters'**
  String get repeatersHeard_identifyTitle;

  /// Under Identify Repeaters; quiet ones are repeaters in range that passed on no packets; ID means the short hex ID shown on each repeater card
  ///
  /// In en, this message translates to:
  /// **'Asks the repeaters in range to identify themselves, so quiet ones are listed and shared IDs can be named'**
  String get repeatersHeard_identifyDescription;

  /// Button that sends one nearby node discovery request; disabled for 30 seconds after
  ///
  /// In en, this message translates to:
  /// **'Send Request'**
  String get repeatersHeard_identifySend;

  /// Snackbar after Send Request; keep both full stops
  ///
  /// In en, this message translates to:
  /// **'Request sent. Answers can take a few seconds to arrive.'**
  String get repeatersHeard_identifySent;

  /// No description provided for @repeatersHeard_sortPackets.
  ///
  /// In en, this message translates to:
  /// **'Packets'**
  String get repeatersHeard_sortPackets;

  /// No description provided for @repeatersHeard_sortLastHeard.
  ///
  /// In en, this message translates to:
  /// **'Last Heard'**
  String get repeatersHeard_sortLastHeard;

  /// A repeater's share of the packets when it is above 0 but under {percent}; {percent} is 0.1% formatted for the language
  ///
  /// In en, this message translates to:
  /// **'<{percent}'**
  String repeatersHeard_shareBelow(String percent);

  /// Title of the page that lists every packet the radio heard
  ///
  /// In en, this message translates to:
  /// **'Packets Heard'**
  String get packetsHeard_title;

  /// Description under the packet list header; count is how many packets the app keeps
  ///
  /// In en, this message translates to:
  /// **'Newest first. The app keeps the last {count}'**
  String packetsHeard_description(int count);

  /// Shown while no packet was heard
  ///
  /// In en, this message translates to:
  /// **'Packets your radio hears appear here'**
  String get packetsHeard_empty;

  /// Shown when a packet type or Duplicates filter hides every packet
  ///
  /// In en, this message translates to:
  /// **'No packets match your filter'**
  String get packetsHeard_noMatches;

  /// Button floating at the top of the packet list while a card is open: how many packets were heard since then and are not shown yet. Keep it short
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new} other{{count} new}}'**
  String packetsHeard_newPackets(int count);

  /// Screen reader label of the button with the number of new packets (packetsHeard_newPackets)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Show 1 new packet} other{Show {count} new packets}}'**
  String packetsHeard_showNewPackets(int count);

  /// Label of the tile with the number of packets heard, and of the list header
  ///
  /// In en, this message translates to:
  /// **'Packets'**
  String get packetsHeard_packets;

  /// Header of the packet list with how many packets it shows
  ///
  /// In en, this message translates to:
  /// **'Packets ({count})'**
  String packetsHeard_listTitle(int count);

  /// Header of the packet list while a filter is on: how many packets are shown out of all
  ///
  /// In en, this message translates to:
  /// **'Packets ({shown} of {total})'**
  String packetsHeard_listTitleFiltered(int shown, int total);

  /// Unit after the packet count: the minutes from the first packet shown to the last
  ///
  /// In en, this message translates to:
  /// **'in {minutes} min'**
  String packetsHeard_inMinutes(int minutes);

  /// Unit after the packet count from an hour up: the time from the first packet shown to the last, such as 2h 28m
  ///
  /// In en, this message translates to:
  /// **'in {duration}'**
  String packetsHeard_inDuration(String duration);

  /// Packets Heard tile: how many packets were heard again (the same packet through another repeater); MeshCore calls these duplicates
  ///
  /// In en, this message translates to:
  /// **'Duplicates'**
  String get packetsHeard_duplicates;

  /// Under the Duplicates count: the duplicates as a share of every packet heard, and that total
  ///
  /// In en, this message translates to:
  /// **'{percent}% of {total}'**
  String packetsHeard_duplicateShare(int percent, int total);

  /// Screen reader hint for the Duplicates tile, which filters the list
  ///
  /// In en, this message translates to:
  /// **'Show only packets heard more than once'**
  String get packetsHeard_duplicatesHint;

  /// Packets Heard tile: average number of repeaters flood packets came through. Keep it short, abbreviated like packetsHeard_average
  ///
  /// In en, this message translates to:
  /// **'Avg Hops'**
  String get packetsHeard_averageHops;

  /// Under Average Hops: the most hops any flood packet came through
  ///
  /// In en, this message translates to:
  /// **'max {count}'**
  String packetsHeard_maxHops(int count);

  /// Label of the tile with the average number of packets per minute
  ///
  /// In en, this message translates to:
  /// **'Per Minute'**
  String get packetsHeard_perMinute;

  /// Short for average, the unit after the packets per minute
  ///
  /// In en, this message translates to:
  /// **'avg'**
  String get packetsHeard_average;

  /// Label of the card with a bar of the packet types heard
  ///
  /// In en, this message translates to:
  /// **'Types'**
  String get packetsHeard_types;

  /// Hint beside the Types label: tapping a type shows only packets of that type
  ///
  /// In en, this message translates to:
  /// **'Tap to filter'**
  String get packetsHeard_tapToFilter;

  /// Short codes of packet types in the type bar legend, after the firmware names (GRP_TXT, ADVERT, TXT_MSG...); keep them 3 to 5 characters. bad is a packet too short or broken to read
  ///
  /// In en, this message translates to:
  /// **'{type, select, grp{GRP} dat{DAT} adv{ADV} dm{DM} ack{ACK} multi{MULTI} pth{PTH} req{REQ} rsp{RSP} anon{ANON} trc{TRC} ctl{CTL} raw{RAW} bad{BAD} other{?}}'**
  String packetsHeard_typeCode(String type);

  /// Short code in the type bar legend for a packet type this app does not know, by its number
  ///
  /// In en, this message translates to:
  /// **'T{number}'**
  String packetsHeard_typeCodeOther(int number);

  /// Button beside the packet list header that shows every packet again
  ///
  /// In en, this message translates to:
  /// **'Clear Filter'**
  String get packetsHeard_clearFilter;

  /// Packet type: a node announcing itself
  ///
  /// In en, this message translates to:
  /// **'Advert'**
  String get packetsHeard_typeAdvert;

  /// Packet type: a message on a channel
  ///
  /// In en, this message translates to:
  /// **'Channel Message'**
  String get packetsHeard_typeChannelMessage;

  /// Packet type: data on a channel, such as a picture part
  ///
  /// In en, this message translates to:
  /// **'Channel Data'**
  String get packetsHeard_typeChannelData;

  /// Packet type: a message between two nodes
  ///
  /// In en, this message translates to:
  /// **'Direct Message'**
  String get packetsHeard_typeDirectMessage;

  /// Packet type: confirms a message was received
  ///
  /// In en, this message translates to:
  /// **'ACK'**
  String get packetsHeard_typeAck;

  /// Packet type: a route sent back to a node
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get packetsHeard_typePath;

  /// Packet type: a route test that collects the SNR at each repeater
  ///
  /// In en, this message translates to:
  /// **'Trace'**
  String get packetsHeard_typeTrace;

  /// Packet type: a request to a node (status, telemetry, login)
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get packetsHeard_typeRequest;

  /// Packet type: the answer to a request
  ///
  /// In en, this message translates to:
  /// **'Response'**
  String get packetsHeard_typeResponse;

  /// Packet type: a request carrying the sender key, such as a login
  ///
  /// In en, this message translates to:
  /// **'Anonymous Request'**
  String get packetsHeard_typeAnonRequest;

  /// Packet type: control packets such as node discovery
  ///
  /// In en, this message translates to:
  /// **'Control'**
  String get packetsHeard_typeControl;

  /// Packet type: one of several parts
  ///
  /// In en, this message translates to:
  /// **'Multipart'**
  String get packetsHeard_typeMultipart;

  /// Packet type: data defined by an app
  ///
  /// In en, this message translates to:
  /// **'Raw'**
  String get packetsHeard_typeRaw;

  /// Packet type this app does not know, by its number
  ///
  /// In en, this message translates to:
  /// **'Type {number}'**
  String packetsHeard_typeOther(int number);

  /// Label of a packet too short or broken to read
  ///
  /// In en, this message translates to:
  /// **'Unreadable'**
  String get packetsHeard_typeUnreadable;

  /// SNR value with its unit, no space (compact list)
  ///
  /// In en, this message translates to:
  /// **'{value}dB'**
  String packetsHeard_db(String value);

  /// RSSI value with its unit, no space (compact list)
  ///
  /// In en, this message translates to:
  /// **'{value}dBm'**
  String packetsHeard_dbm(int value);

  /// A size in bytes, short, no space
  ///
  /// In en, this message translates to:
  /// **'{count}B'**
  String packetsHeard_byteCount(int count);

  /// Airtime in milliseconds, short, no space
  ///
  /// In en, this message translates to:
  /// **'{ms}ms'**
  String packetsHeard_ms(int ms);

  /// Airtime in seconds, short, no space
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String packetsHeard_seconds(String seconds);

  /// Screen reader label of the SNR of a packet
  ///
  /// In en, this message translates to:
  /// **'SNR {value} dB'**
  String packetsHeard_snrLabel(String value);

  /// Screen reader label of the RSSI of a packet
  ///
  /// In en, this message translates to:
  /// **'RSSI {value} dBm'**
  String packetsHeard_rssiLabel(int value);

  /// Copy mark on a packet heard more than once: which copy of how many
  ///
  /// In en, this message translates to:
  /// **'{number}/{total}'**
  String packetsHeard_copyMark(int number, int total);

  /// Screen reader label for the 1/3 mark: which arrival of the same packet this is
  ///
  /// In en, this message translates to:
  /// **'Heard {number} of {total}'**
  String packetsHeard_heardOf(int number, int total);

  /// Screen reader label of a later arrival of a packet heard before (shown as packetsHeard_copyNumber); number counts the arrivals, the first being 1
  ///
  /// In en, this message translates to:
  /// **'Duplicate {number}'**
  String packetsHeard_duplicateNumber(int number);

  /// Short number on a later arrival of a packet heard before, such as #2; screen readers hear packetsHeard_duplicateNumber instead. Keep the # form
  ///
  /// In en, this message translates to:
  /// **'#{number}'**
  String packetsHeard_copyNumber(int number);

  /// How long after the first copy a later copy was heard, such as +3s
  ///
  /// In en, this message translates to:
  /// **'+{time}'**
  String packetsHeard_after(String time);

  /// Before the ID of the repeater a copy came through
  ///
  /// In en, this message translates to:
  /// **'via'**
  String get packetsHeard_via;

  /// Screen reader label of the ellipsis between the first and last repeater IDs
  ///
  /// In en, this message translates to:
  /// **'{count} more'**
  String packetsHeard_moreHops(int count);

  /// Mark on a packet your radio sent, heard back after a repeater passed it on
  ///
  /// In en, this message translates to:
  /// **'Yours'**
  String get packetsHeard_markYours;

  /// Mark on an answer to a nearby node scan this app sent
  ///
  /// In en, this message translates to:
  /// **'Your Scan'**
  String get packetsHeard_markYourScan;

  /// Mark on an advert from a node that is not in your contacts
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get packetsHeard_markNew;

  /// Mark on an advert whose signature does not match its key; the app ignores it
  ///
  /// In en, this message translates to:
  /// **'Bad Signature'**
  String get packetsHeard_markBadSignature;

  /// Channel of a channel packet that is not one of yours
  ///
  /// In en, this message translates to:
  /// **'Other channel'**
  String get packetsHeard_otherChannel;

  /// A channel you do not have, by its 1-byte hash in hex
  ///
  /// In en, this message translates to:
  /// **'Channel {hash}'**
  String packetsHeard_channelHash(String hash);

  /// Screen reader label of the lock before the size of an encrypted packet
  ///
  /// In en, this message translates to:
  /// **'encrypted'**
  String get packetsHeard_encrypted;

  /// A part of a picture sent on a channel; sender is the ID of the sending node
  ///
  /// In en, this message translates to:
  /// **'Picture from {sender} · part {part} of {total}'**
  String packetsHeard_picturePart(String sender, int part, int total);

  /// The extra part of a picture that lets the receiver rebuild one lost part
  ///
  /// In en, this message translates to:
  /// **'Picture from {sender} · repair part'**
  String packetsHeard_pictureRepairPart(String sender);

  /// Channel data that is a picture
  ///
  /// In en, this message translates to:
  /// **'Picture'**
  String get packetsHeard_picture;

  /// Channel data of another kind, by its type number in hex
  ///
  /// In en, this message translates to:
  /// **'Data type {type}'**
  String packetsHeard_dataType(String type);

  /// An ACK for one of your messages
  ///
  /// In en, this message translates to:
  /// **'Confirms your message'**
  String get packetsHeard_confirmsYours;

  /// How many parts follow a multipart packet
  ///
  /// In en, this message translates to:
  /// **'{count} more {count, plural, =1{part} other{parts}}'**
  String packetsHeard_moreParts(int count);

  /// How far a trace got along its route
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} {total, plural, =1{hop} other{hops}}'**
  String packetsHeard_traceProgress(int done, int total);

  /// A trace that passed every repeater on its route
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get packetsHeard_traceDone;

  /// A node scan asking nearby nodes to answer
  ///
  /// In en, this message translates to:
  /// **'Discover Request'**
  String get packetsHeard_discoverRequest;

  /// A node answering a node scan
  ///
  /// In en, this message translates to:
  /// **'Discover Answer'**
  String get packetsHeard_discoverAnswer;

  /// The tag of a scan or trace, in hex
  ///
  /// In en, this message translates to:
  /// **'tag {tag}'**
  String packetsHeard_tag(String tag);

  /// The SNR at which the answering node heard your scan
  ///
  /// In en, this message translates to:
  /// **'heard you at {snr}'**
  String packetsHeard_heardYouAt(String snr);

  /// Detail label: when the packet was heard
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get packetsHeard_time;

  /// Detail label: the repeaters of the packet, by ID
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get packetsHeard_path;

  /// Path of a packet no repeater passed on
  ///
  /// In en, this message translates to:
  /// **'Heard straight from the sender'**
  String get packetsHeard_pathZeroHop;

  /// Detail label: flood or direct, hops and region
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get packetsHeard_route;

  /// Repeaters a direct packet must still pass
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{hop} other{hops}} to go'**
  String packetsHeard_hopsToGo(int count);

  /// The region a packet was sent to; name is a saved region name
  ///
  /// In en, this message translates to:
  /// **'region {name}'**
  String packetsHeard_regionNamed(String name);

  /// A region flood sent to a region this app does not know
  ///
  /// In en, this message translates to:
  /// **'Unknown region'**
  String get packetsHeard_regionUnknown;

  /// A packet whose transport codes are 0, 0: firmware means send to nowhere, so repeaters do not pass it on
  ///
  /// In en, this message translates to:
  /// **'Not passed on'**
  String get packetsHeard_regionNowhere;

  /// A flood packet sent to every region
  ///
  /// In en, this message translates to:
  /// **'all regions'**
  String get packetsHeard_allRegions;

  /// Detail label: SNR, RSSI and noise floor
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get packetsHeard_signal;

  /// SNR and RSSI of a packet, units without a space
  ///
  /// In en, this message translates to:
  /// **'SNR {snr}dB · RSSI {rssi}dBm'**
  String packetsHeard_signalValue(String snr, int rssi);

  /// Detail label of a later copy: when and through which repeater the first copy was heard
  ///
  /// In en, this message translates to:
  /// **'First Heard'**
  String get packetsHeard_firstHeard;

  /// Detail label: the time on the sender clock inside a channel message
  ///
  /// In en, this message translates to:
  /// **'Sent At'**
  String get packetsHeard_sentAt;

  /// Packets Heard details label: how a channel message's text was compressed by its sender
  ///
  /// In en, this message translates to:
  /// **'Compression'**
  String get packetsHeard_compression;

  /// Name of the SMAZ text compression; usually kept as is
  ///
  /// In en, this message translates to:
  /// **'SMAZ'**
  String get packetsHeard_smaz;

  /// Detail label: the packet hash, the same for every copy
  ///
  /// In en, this message translates to:
  /// **'Hash'**
  String get packetsHeard_hash;

  /// Detail label: a public key
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get packetsHeard_key;

  /// Packets Heard details label: the node's name, from its own advert or a known node with the same full key
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get packetsHeard_name;

  /// Detail label: where an advert says the node is
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get packetsHeard_location;

  /// An advert without a location
  ///
  /// In en, this message translates to:
  /// **'Not shared'**
  String get packetsHeard_locationNotShared;

  /// Detail label: when the node signed its advert, by its own clock
  ///
  /// In en, this message translates to:
  /// **'Signed At'**
  String get packetsHeard_signedAt;

  /// Detail label: the SNR each repeater on a trace heard it with
  ///
  /// In en, this message translates to:
  /// **'SNR per Hop'**
  String get packetsHeard_snrPerHop;

  /// Label of the folded row with every byte of the packet; keep it one short word
  ///
  /// In en, this message translates to:
  /// **'Bytes'**
  String get packetsHeard_bytes;

  /// A size in bytes
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{byte} other{bytes}}'**
  String packetsHeard_sizeBytes(int count);

  /// Screen reader text: the estimated airtime of the packet
  ///
  /// In en, this message translates to:
  /// **'about {ms} ms on air'**
  String packetsHeard_airtimeMs(int ms);

  /// Screen reader text: the estimated airtime of the packet
  ///
  /// In en, this message translates to:
  /// **'about {seconds} s on air'**
  String packetsHeard_airtimeSeconds(String seconds);

  /// Names of the fields of a packet in the byte view
  ///
  /// In en, this message translates to:
  /// **'{field, select, header{Header} transportCodes{Transport Codes} pathLength{Path Length} path{Path} snrs{SNRs} destination{Destination} source{Source} senderKey{Sender Key} mac{MAC} encrypted{Encrypted} channelHash{Channel Hash} publicKey{Public Key} timestamp{Timestamp} signature{Signature} flags{Flags} location{Location} features{Features} name{Name} ackCode{ACK Code} multipart{Parts} tag{Tag} authCode{Auth Code} traceFlags{Flags} traceRoute{Route} controlType{Subtype} typeFilter{Type Filter} since{Since} snr{SNR} key{Key} other{Data}}'**
  String packetsHeard_field(String field);

  /// Route type in the packet header
  ///
  /// In en, this message translates to:
  /// **'{route, select, transportFlood{Transport Flood} flood{Flood} direct{Direct} other{Transport Direct}}'**
  String packetsHeard_routeType(String route);

  /// Meaning of the header byte: route type, packet type and payload version
  ///
  /// In en, this message translates to:
  /// **'{route} · {type} · v{version}'**
  String packetsHeard_headerValue(String route, String type, int version);

  /// Meaning of the path length byte: how many IDs of how many bytes
  ///
  /// In en, this message translates to:
  /// **'{count} x {width} {width, plural, =1{byte} other{bytes}}'**
  String packetsHeard_pathLengthValue(int count, int width);

  /// Meaning of a trace flags byte: the size of the IDs on its route
  ///
  /// In en, this message translates to:
  /// **'{width}-byte IDs'**
  String packetsHeard_idBytes(int width);

  /// The encrypted part was read with your channel key
  ///
  /// In en, this message translates to:
  /// **'decrypted'**
  String get packetsHeard_decrypted;

  /// An advert signature that matches its key
  ///
  /// In en, this message translates to:
  /// **'Matches the key'**
  String get packetsHeard_signatureValid;

  /// A node scan asking for nodes heard at any time
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get packetsHeard_sinceAny;

  /// Button that copies every byte of the packet
  ///
  /// In en, this message translates to:
  /// **'Copy All'**
  String get packetsHeard_copyAll;

  /// Tooltip of a copy button; name is the label of what it copies, such as Path or Hash
  ///
  /// In en, this message translates to:
  /// **'Copy {name}'**
  String packetsHeard_copyValue(String name);

  /// Shown after copying a value; name is the label of what was copied
  ///
  /// In en, this message translates to:
  /// **'{name} copied'**
  String packetsHeard_valueCopied(String name);

  /// Shown after copying every byte of the packet
  ///
  /// In en, this message translates to:
  /// **'Packet bytes copied'**
  String get packetsHeard_bytesCopied;

  /// Button that opens the contact of an advert
  ///
  /// In en, this message translates to:
  /// **'Open Contact'**
  String get packetsHeard_openContact;

  /// Button that draws the path on a map, sending nothing
  ///
  /// In en, this message translates to:
  /// **'View Path'**
  String get packetsHeard_viewPath;

  /// No description provided for @radioStats_sectionRepeaters.
  ///
  /// In en, this message translates to:
  /// **'Repeaters Seen'**
  String get radioStats_sectionRepeaters;

  /// Subtitle of the Radio Stats row in Settings
  ///
  /// In en, this message translates to:
  /// **'Signal, packets, repeaters, and airtime'**
  String get radioStats_settingsSummary;

  /// No description provided for @radioStats_noReply.
  ///
  /// In en, this message translates to:
  /// **'No reply from the radio yet. Radio Stats needs companion firmware v1.11 or newer'**
  String get radioStats_noReply;

  /// No description provided for @radioStats_signalDescription.
  ///
  /// In en, this message translates to:
  /// **'Noise floor and the packets your radio heard, {span}'**
  String radioStats_signalDescription(String span);

  /// No description provided for @radioStats_signalChart.
  ///
  /// In en, this message translates to:
  /// **'Noise floor and packet RSSI, {span}'**
  String radioStats_signalChart(String span);

  /// No description provided for @radioStats_noiseRange.
  ///
  /// In en, this message translates to:
  /// **'Noise floor {min} to {max} dBm'**
  String radioStats_noiseRange(int min, int max);

  /// No description provided for @radioStats_rssiRange.
  ///
  /// In en, this message translates to:
  /// **'Packet RSSI {min} to {max} dBm'**
  String radioStats_rssiRange(int min, int max);

  /// No description provided for @radioStats_legendNoise.
  ///
  /// In en, this message translates to:
  /// **'Noise floor'**
  String get radioStats_legendNoise;

  /// No description provided for @radioStats_legendPackets.
  ///
  /// In en, this message translates to:
  /// **'Packet RSSI'**
  String get radioStats_legendPackets;

  /// No description provided for @radioStats_axisMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes}min'**
  String radioStats_axisMinutes(int minutes);

  /// No description provided for @radioStats_axisSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String radioStats_axisSeconds(int seconds);

  /// No description provided for @radioStats_axisNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get radioStats_axisNow;

  /// No description provided for @radioStats_axisDbm.
  ///
  /// In en, this message translates to:
  /// **'dBm'**
  String get radioStats_axisDbm;

  /// No description provided for @radioStats_axisPacketsPerMinute.
  ///
  /// In en, this message translates to:
  /// **'packets per minute'**
  String get radioStats_axisPacketsPerMinute;

  /// No description provided for @radioStats_axisSecondsPerMinute.
  ///
  /// In en, this message translates to:
  /// **'seconds on air per minute'**
  String get radioStats_axisSecondsPerMinute;

  /// No description provided for @radioStats_sectionPackets.
  ///
  /// In en, this message translates to:
  /// **'Recent Packets'**
  String get radioStats_sectionPackets;

  /// No description provided for @radioStats_packetsDescription.
  ///
  /// In en, this message translates to:
  /// **'Packets your radio heard, {span}'**
  String radioStats_packetsDescription(String span);

  /// No description provided for @radioStats_lastPacket.
  ///
  /// In en, this message translates to:
  /// **'Last Packet'**
  String get radioStats_lastPacket;

  /// No description provided for @radioStats_secondsAgo.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s ago'**
  String radioStats_secondsAgo(int seconds);

  /// No description provided for @radioStats_heard.
  ///
  /// In en, this message translates to:
  /// **'Heard'**
  String get radioStats_heard;

  /// Keep the non-breaking space between the number and the unit
  ///
  /// In en, this message translates to:
  /// **'/ {minutes} min'**
  String radioStats_perMinutes(int minutes);

  /// No description provided for @radioStats_packetsChart.
  ///
  /// In en, this message translates to:
  /// **'Packets heard each minute, {span}'**
  String radioStats_packetsChart(String span);

  /// No description provided for @radioStats_mostInMinute.
  ///
  /// In en, this message translates to:
  /// **'Most in one minute: {count}'**
  String radioStats_mostInMinute(int count);

  /// Empty Repeaters Seen list on Radio Stats, for the same minutes as the section's description ('last 10 min'). Keep the non-breaking space between the number and the unit
  ///
  /// In en, this message translates to:
  /// **'None in the last {minutes} min'**
  String radioStats_noRepeatersIn(int minutes);

  /// No description provided for @radioStats_repeatersDescription.
  ///
  /// In en, this message translates to:
  /// **'Repeaters your radio heard, {span}'**
  String radioStats_repeatersDescription(String span);

  /// No description provided for @radioStats_moreRepeaters.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String radioStats_moreRepeaters(int count);

  /// No description provided for @radioStats_timeOnAir.
  ///
  /// In en, this message translates to:
  /// **'Time on Air'**
  String get radioStats_timeOnAir;

  /// Unit under the Time on Air percentage: how many minutes the average is over, the same minutes as the Heard tile. Keep the non-breaking space between the number and the unit
  ///
  /// In en, this message translates to:
  /// **'average over {minutes} min'**
  String radioStats_averageOver(int minutes);

  /// No description provided for @radioStats_averageSinceStart.
  ///
  /// In en, this message translates to:
  /// **'average, since start'**
  String get radioStats_averageSinceStart;

  /// No description provided for @radioStats_airtimeDescription.
  ///
  /// In en, this message translates to:
  /// **'Time your radio spent sending and receiving, {span}'**
  String radioStats_airtimeDescription(String span);

  /// No description provided for @radioStats_sectionSinceStart.
  ///
  /// In en, this message translates to:
  /// **'Airtime Since Start'**
  String get radioStats_sectionSinceStart;

  /// No description provided for @radioStats_sinceStartDescription.
  ///
  /// In en, this message translates to:
  /// **'Totals since your radio started {duration} ago'**
  String radioStats_sinceStartDescription(String duration);

  /// Keep the non-breaking space between the number and the unit
  ///
  /// In en, this message translates to:
  /// **'last {minutes} min'**
  String radioStats_lastMinutes(int minutes);

  /// Keep the non-breaking space between the number and the unit
  ///
  /// In en, this message translates to:
  /// **'last {seconds} s'**
  String radioStats_lastSeconds(int seconds);

  /// No description provided for @radioStats_accuracyNote.
  ///
  /// In en, this message translates to:
  /// **'Data is most detailed when this window is open (read every 1s instead of 30s in the background)'**
  String get radioStats_accuracyNote;

  /// No description provided for @radioStats_airtimeChart.
  ///
  /// In en, this message translates to:
  /// **'Seconds on air each minute, {span}'**
  String radioStats_airtimeChart(String span);

  /// No description provided for @radioStats_airtimeTotals.
  ///
  /// In en, this message translates to:
  /// **'Transmit {tx} s, receive {rx} s'**
  String radioStats_airtimeTotals(int tx, int rx);

  /// The noise floor when the packet was heard
  ///
  /// In en, this message translates to:
  /// **'noise floor {dbm}dBm'**
  String packetsHeard_noiseFloor(int dbm);

  /// Counter under the message field when compression is on: bytes used, most bytes allowed, and the radio packets the message takes (1 or 2)
  ///
  /// In en, this message translates to:
  /// **'{used} / {max} · {packets, plural, =1{1 packet} other{{packets} packets}}'**
  String chat_byteCountPackets(int used, int max, int packets);

  /// No description provided for @telemetry_repeatedLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} {number}'**
  String telemetry_repeatedLabel(String label, int number);

  /// No description provided for @telemetry_requests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get telemetry_requests;

  /// No description provided for @telemetry_intervalValue.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String telemetry_intervalValue(int seconds);

  /// No description provided for @telemetry_shorterInterval.
  ///
  /// In en, this message translates to:
  /// **'Shorter interval'**
  String get telemetry_shorterInterval;

  /// No description provided for @telemetry_longerInterval.
  ///
  /// In en, this message translates to:
  /// **'Longer interval'**
  String get telemetry_longerInterval;

  /// No description provided for @telemetry_fewerRequests.
  ///
  /// In en, this message translates to:
  /// **'Fewer requests'**
  String get telemetry_fewerRequests;

  /// No description provided for @telemetry_moreRequests.
  ///
  /// In en, this message translates to:
  /// **'More requests'**
  String get telemetry_moreRequests;

  /// No description provided for @telemetry_valueRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from {min} to {max}'**
  String telemetry_valueRange(int min, int max);

  /// No description provided for @telemetry_start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get telemetry_start;

  /// No description provided for @telemetry_stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get telemetry_stop;

  /// No description provided for @telemetry_autoProgress.
  ///
  /// In en, this message translates to:
  /// **'Request {current} of {total}'**
  String telemetry_autoProgress(int current, int total);

  /// No description provided for @telemetry_autoNext.
  ///
  /// In en, this message translates to:
  /// **'Next in {seconds}s'**
  String telemetry_autoNext(int seconds);

  /// No description provided for @telemetry_autoWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting…'**
  String get telemetry_autoWaiting;

  /// No description provided for @telemetry_autoNoReply.
  ///
  /// In en, this message translates to:
  /// **'No reply to the last request'**
  String get telemetry_autoNoReply;

  /// No description provided for @telemetry_autoSummary.
  ///
  /// In en, this message translates to:
  /// **'Every {seconds}s, {count, plural, =1{1 request} other{{count} requests}}'**
  String telemetry_autoSummary(int seconds, int count);

  /// No description provided for @telemetry_updated.
  ///
  /// In en, this message translates to:
  /// **'Updated {time}'**
  String telemetry_updated(String time);

  /// No description provided for @telemetry_history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get telemetry_history;

  /// No description provided for @telemetry_historySubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 reply since {time}} other{{count} replies since {time}}}'**
  String telemetry_historySubtitle(int count, String time);

  /// No description provided for @telemetry_chartsNeedTwo.
  ///
  /// In en, this message translates to:
  /// **'Charts start with the second reply'**
  String get telemetry_chartsNeedTwo;

  /// No description provided for @telemetry_moreRepliesHint.
  ///
  /// In en, this message translates to:
  /// **'Charts start with the second reply. Start Autorefresh, or refresh, to collect more.'**
  String get telemetry_moreRepliesHint;

  /// No description provided for @telemetry_noReplyTitle.
  ///
  /// In en, this message translates to:
  /// **'No reply'**
  String get telemetry_noReplyTitle;

  /// No description provided for @telemetry_rememberReplies.
  ///
  /// In en, this message translates to:
  /// **'Remember Replies'**
  String get telemetry_rememberReplies;

  /// No description provided for @telemetry_rememberDescription.
  ///
  /// In en, this message translates to:
  /// **'Last {count} replies, with GPS'**
  String telemetry_rememberDescription(int count);

  /// No description provided for @telemetry_nothingSaved.
  ///
  /// In en, this message translates to:
  /// **'Nothing saved yet'**
  String get telemetry_nothingSaved;

  /// No description provided for @telemetry_savedSince.
  ///
  /// In en, this message translates to:
  /// **'{count} saved, since {date}'**
  String telemetry_savedSince(int count, String date);

  /// No description provided for @telemetry_clearSaved.
  ///
  /// In en, this message translates to:
  /// **'Clear Saved Replies'**
  String get telemetry_clearSaved;

  /// No description provided for @telemetry_clearSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear saved replies?'**
  String get telemetry_clearSavedTitle;

  /// No description provided for @telemetry_clearSavedBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This deletes 1 saved reply from this node.} other{This deletes {count} saved replies from this node.}}'**
  String telemetry_clearSavedBody(int count);

  /// No description provided for @telemetry_stopRememberingTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop remembering replies?'**
  String get telemetry_stopRememberingTitle;

  /// No description provided for @telemetry_stopRememberingBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Turning this off deletes 1 saved reply from this node.} other{Turning this off deletes {count} saved replies from this node.}}'**
  String telemetry_stopRememberingBody(int count);

  /// No description provided for @telemetry_turnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn Off'**
  String get telemetry_turnOff;

  /// No description provided for @telemetry_rangeVisit.
  ///
  /// In en, this message translates to:
  /// **'This Visit'**
  String get telemetry_rangeVisit;

  /// No description provided for @telemetry_rangeDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Day} other{{count} Days}}'**
  String telemetry_rangeDays(int count);

  /// No description provided for @telemetry_rangeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get telemetry_rangeAll;

  /// No description provided for @telemetry_table.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get telemetry_table;

  /// No description provided for @telemetry_charts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get telemetry_charts;

  /// No description provided for @telemetry_joinDots.
  ///
  /// In en, this message translates to:
  /// **'Join the Dots'**
  String get telemetry_joinDots;

  /// No description provided for @telemetry_min.
  ///
  /// In en, this message translates to:
  /// **'Min {value}'**
  String telemetry_min(String value);

  /// No description provided for @telemetry_avg.
  ///
  /// In en, this message translates to:
  /// **'Avg {value}'**
  String telemetry_avg(String value);

  /// No description provided for @telemetry_max.
  ///
  /// In en, this message translates to:
  /// **'Max {value}'**
  String telemetry_max(String value);

  /// No description provided for @telemetry_visitsNote.
  ///
  /// In en, this message translates to:
  /// **'A dashed line marks a new visit.'**
  String get telemetry_visitsNote;

  /// No description provided for @telemetry_positions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 position} other{{count} positions}}'**
  String telemetry_positions(int count);

  /// No description provided for @telemetry_chartDescription.
  ///
  /// In en, this message translates to:
  /// **'{label}: {count} replies, from {min} to {max}, latest {latest}'**
  String telemetry_chartDescription(
    String label,
    int count,
    String min,
    String max,
    String latest,
  );

  /// No description provided for @backupRestore_telemetryHistory.
  ///
  /// In en, this message translates to:
  /// **'Telemetry History'**
  String get backupRestore_telemetryHistory;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'bg',
    'cs',
    'de',
    'en',
    'es',
    'fr',
    'hu',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'sk',
    'sl',
    'sv',
    'uk',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bg':
      return AppLocalizationsBg();
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hu':
      return AppLocalizationsHu();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sv':
      return AppLocalizationsSv();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
