// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Contacten';

  @override
  String get nav_channels => 'Kanalen';

  @override
  String get nav_map => 'Kaart';

  @override
  String get common_cancel => 'Annuleren';

  @override
  String get common_ok => 'OK';

  @override
  String get common_connect => 'Verbinden';

  @override
  String get common_unknownDevice => 'Onbekend apparaat';

  @override
  String get common_save => 'Opslaan';

  @override
  String get common_delete => 'Verwijderen';

  @override
  String get common_deleteAll => 'Alles verwijderen';

  @override
  String get common_close => 'Sluiten';

  @override
  String get common_done => 'Klaar';

  @override
  String get common_edit => 'Bewerken';

  @override
  String get common_add => 'Toevoegen';

  @override
  String get common_settings => 'Instellingen';

  @override
  String get common_disconnect => 'Verbinding verbreken';

  @override
  String get common_connected => 'Verbonden';

  @override
  String get common_disconnected => 'Verbinding verbroken';

  @override
  String get common_create => 'Aanmaken';

  @override
  String get common_continue => 'Doorgaan';

  @override
  String get common_share => 'Delen';

  @override
  String get common_copy => 'Kopiëren';

  @override
  String get common_retry => 'Nogmaals proberen';

  @override
  String get common_hide => 'Verbergen';

  @override
  String get common_remove => 'Verwijderen';

  @override
  String get common_undo => 'Ongedaan maken';

  @override
  String get messageStatus_sent => 'Verzonden';

  @override
  String get messageStatus_delivered =>
      'Afgeleverd. Het contact heeft de ontvangst bevestigd.';

  @override
  String get messageStatus_pending => 'Verzenden';

  @override
  String get messageStatus_failed => 'Niet verzonden';

  @override
  String get messageStatus_repeated => 'Herhaald gehoord';

  @override
  String get messageStatus_failedChannel =>
      'Je radio kon dit bericht niet verzenden.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Nog niet via genoeg repeaters gehoord. $resends van $maxResends keer opnieuw verzonden.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Verzonden, maar slechts via $hops van $required repeaters teruggehoord. Het kan verder zijn gekomen dan je radio kan horen.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Verzonden. Kanalen bevestigen geen aflevering, dus dit betekent alleen dat je radio het heeft verzonden.';

  @override
  String get messageStatus_sentDirect =>
      'Verzonden. Wachten op bevestiging van het contact.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer',
      one: 'Eén keer',
    );
    return '$_temp0 herhaald gehoord. Repeaters in de buurt hebben het doorgestuurd.';
  }

  @override
  String get urlImage_enable => 'URL-afbeeldingen inschakelen';

  @override
  String get urlImage_possible =>
      'Mogelijke URL-afbeelding; schakel dit in bij Instellingen.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Uitgeschakeld in app-instellingen';

  @override
  String get common_reboot => 'Herstarten';

  @override
  String get common_loading => 'Laden...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Automatisch vernieuwen';

  @override
  String get common_interval => 'Tijdsinterval';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'Eindpunt';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Poort';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'Host is vereist.';

  @override
  String get tcpErrorPortInvalid =>
      'De poortwaarde moet tussen 1 en 65535 liggen.';

  @override
  String get tcpErrorUnsupported =>
      'TCP-transport wordt niet ondersteund op dit platform.';

  @override
  String get tcpErrorTimedOut => 'Time-out bij TCP-verbinding.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Verbinding met TCP mislukt: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Selecteer een gedetecteerd serieel apparaat en maak direct verbinding met je MeshCore-node.';

  @override
  String get usbScreenStatus => 'Selecteer een USB-apparaat';

  @override
  String get usbScreenNote =>
      'USB-serieel is actief op ondersteunde Android-apparaten en desktop-platforms.';

  @override
  String get usbScreenEmptyState =>
      'Geen USB-apparaten gevonden. Sluit er een aan en herlaad.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Geen USB-apparaten gevonden. Sluit er een aan en het verschijnt hier.';

  @override
  String get usbErrorPermissionDenied => 'Toegang via USB is geweigerd.';

  @override
  String get usbErrorDeviceMissing =>
      'Het geselecteerde USB-apparaat is niet meer beschikbaar.';

  @override
  String get usbErrorInvalidPort => 'Selecteer een geldig USB-apparaat.';

  @override
  String get usbErrorBusy => 'Er loopt al een ander USB-verbindingsverzoek.';

  @override
  String get usbErrorNotConnected => 'Er is geen USB-apparaat aangesloten.';

  @override
  String get usbErrorOpenFailed =>
      'Kon het geselecteerde USB-apparaat niet openen.';

  @override
  String get usbErrorConnectFailed =>
      'Kon geen verbinding maken met het geselecteerde USB-apparaat.';

  @override
  String get usbErrorUnsupported =>
      'USB-serieel wordt niet ondersteund op dit platform.';

  @override
  String get usbErrorAlreadyActive => 'Een USB-verbinding is al actief.';

  @override
  String get usbErrorNoDeviceSelected => 'Geen USB-apparaat is geselecteerd.';

  @override
  String get usbErrorPortClosed => 'De USB-verbinding is niet actief.';

  @override
  String get usbErrorConnectTimedOut =>
      'Time-out bij verbinden. Zorg dat het apparaat USB Companion-firmware heeft.';

  @override
  String get usbFallbackDeviceName => 'Web Serial-apparaat';

  @override
  String get usbStatus_searching => 'Zoeken naar USB-apparaten...';

  @override
  String usbConnectionFailed(String error) {
    return 'Fout bij de USB-verbinding: $error';
  }

  @override
  String get scanner_scanning => 'Scannen naar apparaten...';

  @override
  String get scanner_connecting => 'Verbinden...';

  @override
  String get scanner_disconnecting => 'Verbinding verbreken...';

  @override
  String get scanner_notConnected => 'Niet verbonden';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Verbonden met $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Zoeken naar MeshCore apparaten...';

  @override
  String get scanner_tapToScan => 'Tik Scan om MeshCore apparaten te vinden';

  @override
  String scanner_connectionFailed(String error) {
    return 'Verbinding mislukt: $error';
  }

  @override
  String get scanner_stop => 'Stoppen';

  @override
  String get scanner_scan => 'Scannen';

  @override
  String get scanner_bluetoothOff => 'Bluetooth is uitgeschakeld';

  @override
  String get scanner_bluetoothOffMessage =>
      'Zorg ervoor dat Bluetooth is ingeschakeld om naar apparaten te zoeken.';

  @override
  String get scanner_browserCannotConnect =>
      'Deze browser kan geen verbinding maken met een radio';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Open deze pagina via HTTPS in Chrome of Edge op een computer, of in Chrome op Android. Of gebruik de MeshCore Open-app.';

  @override
  String get scanner_enableBluetooth => 'Activeer Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Een nieuwe node nodig?';

  @override
  String get scanner_getNodeBody =>
      'Zo klein als een portemonnee, draait MeshCore, dual-band GPS, waterdicht, 5 dagen accuduur.';

  @override
  String get scanner_getNodeAction => 'Haal er hier een';

  @override
  String get scanner_getNodeDisclosure =>
      'Affiliatelink: elke aankoop steunt MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth is niet beschikbaar in deze browser of op dit apparaat. Maak in plaats daarvan verbinding via USB.';

  @override
  String get scanner_webNoAnswer =>
      'Geen antwoord van de radio. Controleer of hij aan staat, binnen bereik is en niet met een ander apparaat is verbonden. Als hij eerder met dit apparaat was gekoppeld, verwijder hem dan uit de Bluetooth-instellingen van het systeem en probeer het opnieuw.';

  @override
  String get scanner_webPairingFailed =>
      'Het koppelen is niet voltooid. Probeer het opnieuw en voer de PIN van de radio in wanneer het systeem erom vraagt.';

  @override
  String get scanner_webPickAgain =>
      'De browser kan de radio niet meer vinden. Tik op Scannen en kies hem opnieuw.';

  @override
  String get device_quickSwitch => 'Snel wisselen';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Instellingen';

  @override
  String get settings_deviceInfo => 'Apparaatinformatie';

  @override
  String get settings_appSettings => 'App Instellingen';

  @override
  String get settings_appSettingsSubtitle =>
      'Notificaties, berichten en kaartinstellingen';

  @override
  String get settings_exportData => 'Gegevens exporteren';

  @override
  String get settings_exportSubtitle => 'Bladwijzers en contactlocaties';

  @override
  String get backupRestore_title => 'Back-up en herstel';

  @override
  String get backupRestore_backupSubtitle =>
      'App-gegevens en radio-instellingen opslaan in een bestand';

  @override
  String get backupRestore_restoreTitle => 'Back-up herstellen';

  @override
  String get backupRestore_restoreSubtitle =>
      'App-gegevens en radio-instellingen laden uit een bestand';

  @override
  String get backupRestore_backupWarning =>
      'Back-ups kunnen de privésleutel van je radio, kanaalsleutels, berichtgeschiedenis, opgeslagen wachtwoorden en API-sleutels bevatten. Bewaar het bestand op een veilige plek.';

  @override
  String get backupRestore_passwordOptional =>
      'Optioneel: een wachtwoord versleutelt het bestand. Zonder wachtwoord wordt het bestand onversleuteld opgeslagen.';

  @override
  String get backupRestore_importUnavailable =>
      'Controleer het wachtwoord of kies een ondersteund back-upbestand.';

  @override
  String get backupRestore_unsupportedFile =>
      'Het bestand is geen ondersteunde back-up.';

  @override
  String get backupRestore_restoreInfo =>
      'Herstelde items vervangen wat er in de app en op je radio staat. De meeste items hebben een verbonden radio nodig.';

  @override
  String get backupRestore_fileHeader => 'Back-upbestand';

  @override
  String get backupRestore_chooseFile => 'Bestand kiezen';

  @override
  String get backupRestore_chooseFileHint =>
      'Tik om een back-upbestand te openen';

  @override
  String get backupRestore_deviceName => 'Apparaatnaam';

  @override
  String get backupRestore_privateKey => 'Privésleutel (gevoelig)';

  @override
  String get backupRestore_publicKey => 'Openbare sleutel';

  @override
  String get backupRestore_radioSettings => 'Radio-instellingen';

  @override
  String get backupRestore_regions => 'Regio\'s';

  @override
  String get backupRestore_location => 'Locatie';

  @override
  String get backupRestore_contactSettings => 'Contactinstellingen';

  @override
  String get backupRestore_privacySettings => 'Privacy-instellingen';

  @override
  String get backupRestore_contactsData => 'Contacten';

  @override
  String get backupRestore_perContactSettings => 'Instellingen per contact';

  @override
  String get backupRestore_contactGroups => 'Contactgroepen';

  @override
  String get backupRestore_contactHistory => 'Contactgeschiedenis';

  @override
  String get backupRestore_channelsData => 'Kanalen';

  @override
  String get backupRestore_channelFilters => 'Instellingen berichtfilter';

  @override
  String get backupRestore_channelSettings => 'Kanaalinstellingen';

  @override
  String get backupRestore_communities => 'Communities';

  @override
  String get backupRestore_channelHistory => 'Kanaalgeschiedenis';

  @override
  String get backupRestore_appSettings => 'App-instellingen';

  @override
  String get backupRestore_ipfsKey => 'IPFS API-sleutel (gevoelig)';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API-sleutel (gevoelig)';

  @override
  String get backupRestore_contacts => 'Contacten';

  @override
  String get backupRestore_discoveredContacts => 'Ontdekte contacten';

  @override
  String get backupRestore_bookmarks => 'Bladwijzers';

  @override
  String get backupRestore_messages => 'Berichten';

  @override
  String get backupRestore_itemsHeader => 'Items';

  @override
  String get backupRestore_selectAll => 'Alles selecteren';

  @override
  String get backupRestore_channels => 'Kanalen';

  @override
  String get backupRestore_backup => 'Back-up maken';

  @override
  String get backupRestore_restore => 'Selectie herstellen';

  @override
  String get backupRestore_backupComplete => 'Back-upbestand gemaakt.';

  @override
  String get backupRestore_restoreComplete =>
      'Herstel voltooid. Verbind opnieuw als je de radio-identiteit hebt hersteld.';

  @override
  String get backupRestore_missingModelsTitle => 'Modellen niet gedownload';

  @override
  String get backupRestore_missingModelsMessage =>
      'De herstelde instellingen selecteren modellen die op dit apparaat niet beschikbaar zijn. Nu downloaden?';

  @override
  String get backupRestore_downloadModels => 'Modellen downloaden';

  @override
  String get backupRestore_downloading => 'Downloaden…';

  @override
  String get backupRestore_cancelDownload => 'Download annuleren';

  @override
  String backupRestore_failed(String error) {
    return 'Back-upbewerking mislukt: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'Het back-upbestand is groter dan de limiet van 100 MB.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      'Radio-identiteit vervangen?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Dit vervangt de privésleutel van de verbonden radio en wijzigt de identiteit ervan. Ga alleen door als dit de bedoeling is.';

  @override
  String get backupRestore_confirmRestoreTitle =>
      'Geselecteerde items herstellen?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'De geselecteerde items vervangen de huidige in de app en op je radio. Dit kan niet worden teruggedraaid.';

  @override
  String get settings_nodeSettings => 'Node Instellingen';

  @override
  String get settings_nodeName => 'Nodenaam';

  @override
  String get settings_nodeNameNotSet => 'Niet ingesteld';

  @override
  String get settings_nodeNameHint => 'Voer nodenaam in';

  @override
  String get nodeName_info =>
      'Elke byte in je naam is er één minder voor kanaalberichten. Speciale tekens en emoji\'s kunnen meer dan één byte gebruiken.';

  @override
  String get nodeName_messageLength => 'Berichtlengte';

  @override
  String get nodeName_channelMessages => 'Kanaalberichten';

  @override
  String get nodeName_channelMessagesSubtitle => 'Kleiner door je naam';

  @override
  String get nodeName_directMessages => 'Directe berichten';

  @override
  String get nodeName_directMessagesSubtitle => 'Niet beïnvloed door je naam';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes beschikbaar',
      one: '1 byte beschikbaar',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes boven de limiet',
      one: '1 byte boven de limiet',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Naam bijgewerkt';

  @override
  String get settings_radioSettings => 'Radio Instellingen';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frequentie, vermogen, spreadingfactor';

  @override
  String get settings_unsavedChangesMessage =>
      'Je hebt wijzigingen die niet zijn opgeslagen op de radio.';

  @override
  String get settings_radioSettingsUpdated => 'Radio instellingen bijgewerkt';

  @override
  String get settings_radioSettingsNotApplied =>
      'De radio heeft deze instellingen niet toegepast';

  @override
  String get settings_pathHashModeNotApplied =>
      'Radio-instellingen zijn toegepast, maar de radio heeft de nieuwe padhashgrootte niet bevestigd';

  @override
  String get settings_regionSettings => 'Regio\'s';

  @override
  String get settings_regionSettingsSubtitle =>
      'Beperk kanaal-floods tot een gebied';

  @override
  String get settings_regionEmptyExplanation =>
      'Regio\'s beperken flood-berichten tot repeaters in een gebied. Haal ze op bij repeaters in de buurt of voeg er een toe op naam.';

  @override
  String get settings_regionFetchFromRepeaters => 'Ophalen bij repeaters';

  @override
  String get settings_regionDefault => 'Standaardregio';

  @override
  String get settings_regionDefaultSubtitle =>
      'Gebruikt door kanalen zonder eigen regio';

  @override
  String get settings_regionDefaultNone => 'Geen';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Standaard van radio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Geen regio (onbeperkt)';

  @override
  String get settings_regionRadioDefault => 'Standaardregio van radio';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Opgeslagen op de radio. Floods zonder regio gebruiken deze, vanuit deze app en vanuit elke andere app die met de radio is verbonden.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Standaardregio van radio bijgewerkt';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Kan de standaardregio van de radio niet bijwerken';

  @override
  String get settings_regionManagement_screenTitle => 'Regiobeheer';

  @override
  String get settings_regionNameHint => 'Voer regionaam in';

  @override
  String get settings_regionAddRegion => 'Regio toevoegen';

  @override
  String get settings_regionFetchRegions => 'Regio\'s ophalen bij repeaters';

  @override
  String get settings_regionFetchRegionsFail =>
      'Er zijn geen regio\'s gevonden';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Deze regio is al toegevoegd.';

  @override
  String get settings_regionName => 'Regionaam';

  @override
  String get settings_regionDeleted => 'Regio verwijderd';

  @override
  String get settings_deleteRegion => 'Regio verwijderen';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Verwijder \"$region\" uit de regio-lijst?';
  }

  @override
  String get settings_location => 'Locatie';

  @override
  String get settings_locationSubtitle => 'GPS coördinaten';

  @override
  String get location_coordinates => 'Coördinaten';

  @override
  String get location_coordinatesDescription =>
      'De positie van je node. Deze wordt op de kaart getoond, gebruikt als je je locatie deelt en in adverts verzonden als Advert-locatie aanstaat (Privacyinstellingen).';

  @override
  String get location_pickOnMap => 'Op kaart kiezen';

  @override
  String get locationPicker_hint =>
      'Versleep de kaart of tik om de pin te plaatsen.';

  @override
  String get locationPicker_useLocation => 'Deze locatie gebruiken';

  @override
  String get settings_locationUpdated =>
      'Locatie- en GPS-instellingen bijgewerkt';

  @override
  String get settings_locationBothRequired =>
      'Voer zowel breedte- als lengtegraad in.';

  @override
  String get settings_locationInvalid =>
      'Ongeldige breedtegraad of lengtegraad.';

  @override
  String get settings_locationGPSEnable => 'GPS inschakelen';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Houdt de locatie bijgewerkt via de GPS van de radio.';

  @override
  String get settings_locationIntervalSec => 'Update-interval (seconden)';

  @override
  String get settings_locationIntervalHelper => '60 tot 86399 seconden';

  @override
  String get settings_locationIntervalInvalid =>
      'Het interval moet minstens 60 seconden en minder dan 86400 seconden zijn.';

  @override
  String get settings_latitude => 'Breedtegraad';

  @override
  String get settings_longitude => 'Lengtegraad';

  @override
  String get settings_contactSettings => 'Contactinstellingen';

  @override
  String get settings_contactSettingsSubtitle =>
      'Instellingen voor het toevoegen van contacten';

  @override
  String get settings_privacyMode => 'Privacy-modus';

  @override
  String get settings_privacyModeSubtitle =>
      'Naam/locatie verbergen in adverts';

  @override
  String get settings_privacyModeToggle =>
      'Schakel privacy modus in om je naam en locatie in adverts te verbergen.';

  @override
  String get settings_privacyModeEnabled => 'Privacy modus is ingeschakeld';

  @override
  String get settings_privacyModeDisabled => 'Privacy modus is uitgeschakeld';

  @override
  String get settings_privacy => 'Privacyinstellingen';

  @override
  String get settings_privacySubtitle =>
      'Beheer welke informatie wordt gedeeld';

  @override
  String get settings_privacySettingsDescription =>
      'Kies welke informatie je apparaat met anderen deelt.';

  @override
  String get settings_denyAll => 'Weiger alles';

  @override
  String get settings_allowByContact => 'Alleen contacten die ik toesta';

  @override
  String get settings_allowAll => 'Alles toestaan';

  @override
  String get settings_telemetryBaseMode =>
      'Wie mag batterij en status opvragen';

  @override
  String get settings_telemetryLocationMode => 'Wie mag mijn locatie opvragen';

  @override
  String get settings_telemetryEnvironmentMode => 'Wie mag sensordata opvragen';

  @override
  String get settings_telemetryPerContactHint =>
      'Om een specifiek contact toe te staan, open je de chat en kies je Contactinstellingen in het menu.';

  @override
  String get settings_advertLocation => 'Advert-locatie';

  @override
  String get settings_advertLocationSubtitle => 'Locatie opnemen in advert';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatische zero-hop-advert bij GPS-update';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Wanneer de GPS-locatie verandert, een zero-hop-advert verzenden (vereist locatie in advert).';

  @override
  String get settings_multiAck => 'Multi-ACKs';

  @override
  String get settings_multiAckSubtitle =>
      'Stuur 2 bevestigingen (ACKs) in plaats van 1 wanneer de bevestiging via een direct pad teruggaat. Betrouwbaarder, maar gebruikt meer zendtijd.';

  @override
  String get settings_telemetryModeUpdated => 'Telemetrie-modus bijgewerkt';

  @override
  String get settings_actions => 'Acties';

  @override
  String get settings_deleteAllPaths => 'Alle paden verwijderen';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Wis de padgeschiedenis van de app voor alle contacten';

  @override
  String get settings_allPathsDeleted => 'Paden verwijderd';

  @override
  String get settings_deleteAllTelemetry =>
      'Alle telemetriegeschiedenis verwijderen';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Verwijder de opgeslagen telemetrie-antwoorden van alle nodes';

  @override
  String get settings_allTelemetryDeleted =>
      'Telemetriegeschiedenis verwijderd';

  @override
  String get settings_deleteAllContacts => 'Alle contacten verwijderen';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Alle op de radio opgeslagen contacten verwijderen';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Alle contacten worden van de radio verwijderd, de chatgeschiedenis en telemetrie worden verwijderd en dit kan niet ongedaan worden gemaakt.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return '$done van $total verwijderen';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacten verwijderd',
      one: '1 contact verwijderd',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Contacten vernieuwd';

  @override
  String get settings_rebootSent =>
      'Herstart verzonden. De radio verbreekt de verbinding.';

  @override
  String get settings_sendAdvertisement => 'Advert verzenden';

  @override
  String get settings_sendAdvertisementSubtitle => 'Nu aanwezigheid uitzenden';

  @override
  String get settings_advertisementSent => 'Advert verzonden';

  @override
  String get settings_syncTime => 'Tijd Synchroniseren';

  @override
  String get settings_syncTimeSubtitle =>
      'Stel de apparaatklok in op de tijd van de telefoon';

  @override
  String get settings_timeSent => 'Tijd naar de radio verzonden';

  @override
  String get settings_radioNoReply => 'Geen antwoord van de radio';

  @override
  String get settings_refreshContacts => 'Contacten vernieuwen';

  @override
  String get settings_refreshContactsSubtitle =>
      'Contactlijst opnieuw laden van het apparaat';

  @override
  String get settings_rebootDevice => 'Apparaat opnieuw opstarten';

  @override
  String get settings_rebootDeviceSubtitle => 'Herstart het MeshCore-apparaat';

  @override
  String get settings_rebootDeviceConfirm =>
      'Ben je er zeker van dat je het apparaat opnieuw wilt opstarten? Je wordt losgekoppeld.';

  @override
  String get settings_debug => 'Foutopsporing';

  @override
  String get settings_companionDebugLog => 'Companion-debuglog';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB commando\'s, antwoorden en ruwe data';

  @override
  String get settings_appDebugLog => 'Debuglog van de app';

  @override
  String get settings_appDebugLogSubtitle => 'Toepassingsdebugberichten';

  @override
  String get settings_about => 'Over';

  @override
  String get settings_aboutTheApp => 'Over de app';

  @override
  String settings_aboutLegalese(String year) {
    return '$year MeshCore open-sourceproject';
  }

  @override
  String get settings_aboutDescription =>
      'Een open-source Flutter client voor MeshCore LoRa mesh netwerkapparaten.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS-hoogtegegevens: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Project';

  @override
  String get about_sourceCode => 'Broncode';

  @override
  String get about_license => 'Licentie';

  @override
  String get about_openSourceLicenses => 'Opensourcelicenties';

  @override
  String get about_credits => 'Credits';

  @override
  String get about_contributors => 'Bijdragers';

  @override
  String get settings_infoName => 'Naam';

  @override
  String get settings_infoStatus => 'Status';

  @override
  String get settings_infoBattery => 'Batterij';

  @override
  String get settings_infoPublicKey => 'Openbare Sleutel';

  @override
  String get settings_publicKeyCopied => 'Openbare sleutel gekopieerd';

  @override
  String get settings_infoFirmware => 'Firmware';

  @override
  String get settings_presets => 'Voorinstellingen';

  @override
  String get settings_radioParameters => 'Parameters';

  @override
  String get settings_presetCustom => 'Aangepast';

  @override
  String get settings_frequency => 'Frequentie (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0 MHz';

  @override
  String get settings_frequencyInvalid => 'Ongeldige frequentie (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bandbreedte';

  @override
  String get settings_spreadingFactor => 'Spreadingfactor';

  @override
  String get settings_codingRate => 'Coding rate';

  @override
  String get settings_txPower => 'TX-Vermogen (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min tot $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Ongeldig TX-vermogen';

  @override
  String get settings_clientRepeat => 'Off-Grid Herhaalmodus';

  @override
  String get settings_clientRepeatDescription =>
      'Laat dit apparaat pakketten herhalen. Bedoeld voor plekken zonder repeaterdekking.\n\nDeze modus gebruikt een beperkte set frequenties. Zet je hem AAN, dan verlies je waarschijnlijk de verbinding met de rest van de mesh. Alle nodes waarmee je communiceert moeten dezelfde frequentie, bandbreedte en spreadingfactor (SF) gebruiken. Alleen de coding rate (CR) mag verschillen.';

  @override
  String get settings_clientRepeatSwitch => 'Herhaalmodus';

  @override
  String get settings_clientRepeatNote =>
      'Let op: zet je hem UIT, dan wordt de vorige frequentie hersteld. Kun je daarna geen verbinding maken met de mesh, controleer dan je voorinstellingen/parameters.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frequentie ingesteld op $freq MHz voor off-grid herhalen';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'Off-grid herhalen vereist een frequentie van 433, 869,495 of 918 MHz';

  @override
  String settings_error(String message) {
    return 'Fout: $message';
  }

  @override
  String get appSettings_title => 'App Instellingen';

  @override
  String get appSettings_appearance => 'Uiterlijk';

  @override
  String get appSettings_theme => 'Thema';

  @override
  String get appSettings_themeSystem => 'Systeemstandaard';

  @override
  String get appSettings_themeLight => 'Licht';

  @override
  String get appSettings_themeDark => 'Donker';

  @override
  String get appSettings_colorTheme => 'Kleurthema';

  @override
  String get appSettings_holidayAnimations => 'Feestdaganimaties in berichten';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Vleermuizen, een kalkoen, de Kerstman of vuurwerk wanneer iemand een feestdagwens stuurt';

  @override
  String get themes_title => 'Thema\'s';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standaardkleuren, volgt de instelling Licht / Donker';

  @override
  String get themes_builtIn => 'Ingebouwd';

  @override
  String get themes_holidays => 'Feestdagen';

  @override
  String get themes_holidayAutoSwitch => 'Automatisch wisselen';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Gebruikt het thema van elke feestdag vanaf 17 dagen ervoor tot de dag zelf';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Het thema $holiday staat automatisch aan. Na de feestdag komt je eigen thema terug.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Automatisch aan';

  @override
  String get themes_myThemes => 'Mijn thema\'s';

  @override
  String get themes_myThemesEmpty =>
      'Maak je eigen thema door een achtergrond en een accentkleur te kiezen.';

  @override
  String get themes_create => 'Thema maken';

  @override
  String get themes_import => 'Thema importeren';

  @override
  String get themes_importHint => 'Plak een themacode';

  @override
  String get themes_importInvalid => 'Dit is geen geldige themacode';

  @override
  String themes_imported(String name) {
    return 'Thema \"$name\" toegevoegd';
  }

  @override
  String get themes_customize => 'Kopie aanpassen';

  @override
  String get themes_copyCode => 'Themacode kopiëren';

  @override
  String get themes_codeCopied => 'Themacode gekopieerd';

  @override
  String themes_deleteConfirm(String name) {
    return 'Thema \"$name\" verwijderen?';
  }

  @override
  String themes_copyName(String name) {
    return 'Kopie van $name';
  }

  @override
  String get themes_newTitle => 'Nieuw thema';

  @override
  String get themes_editTitle => 'Thema bewerken';

  @override
  String get themes_name => 'Naam';

  @override
  String get themes_nameRequired => 'Geef je thema een naam';

  @override
  String get themes_background => 'Achtergrond';

  @override
  String get themes_backgroundHelp =>
      'Een donkere achtergrond geeft een donker thema';

  @override
  String get themes_accent => 'Accent';

  @override
  String get themes_accentHelp => 'Knoppen, markeringen en je chatballonnen';

  @override
  String get themes_hexColor => 'Hexkleur';

  @override
  String get themes_preview => 'Voorbeeld';

  @override
  String get themes_previewIncoming => 'Is er vanavond iemand op de mesh?';

  @override
  String get themes_previewOutgoing => 'Luid en duidelijk!';

  @override
  String get themes_previewSwitch => 'Meldingen';

  @override
  String get themes_lowContrast =>
      'Het accent is slecht te zien op deze achtergrond';

  @override
  String get themes_saveAndUse => 'Opslaan en gebruiken';

  @override
  String get themes_icons => 'Pictogrammen';

  @override
  String get themes_iconsHelp =>
      'Tik op een pictogram om het te vervangen door een ander pictogram of je eigen afbeelding';

  @override
  String get themes_iconChanged => 'Gewijzigd';

  @override
  String get themes_iconSend => 'Verzendknop';

  @override
  String get themes_iconRepeater => 'Repeaters';

  @override
  String get themes_iconRoom => 'Rooms';

  @override
  String get themes_iconSensor => 'Sensoren';

  @override
  String get themes_mapMarkers => 'Kaartmarkeringen';

  @override
  String get themes_mapMarkersHelp =>
      'Vervang de markeringen voor nodes en voor jezelf op de kaart';

  @override
  String get themes_iconUsePicture => 'Een afbeelding gebruiken';

  @override
  String get themes_iconReset => 'Standaardpictogram gebruiken';

  @override
  String get themes_iconPictureFailed =>
      'Die afbeelding kon niet worden gebruikt';

  @override
  String get themes_exportFile => 'Exporteren naar bestand';

  @override
  String get themes_exportAll => 'Mijn thema\'s exporteren';

  @override
  String get themes_importFile => 'Importeren uit bestand';

  @override
  String get themes_pasteCode => 'Themacode plakken';

  @override
  String get themes_exportFailed => 'Thema\'s konden niet worden geëxporteerd';

  @override
  String themes_importFileResult(int count) {
    return '$count thema\'s geïmporteerd';
  }

  @override
  String get themes_importFileNone => 'Geen thema\'s gevonden in dat bestand';

  @override
  String get chatBackground_title => 'Chatachtergrond';

  @override
  String get chatBackground_thisChatOnly => 'Alleen voor deze chat';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Je thema \"$name\" stelt de achtergrond in voor elke chat. Zet dat uit in het thema om deze te gebruiken.';
  }

  @override
  String get chatBackground_none => 'Geen';

  @override
  String get chatBackground_picture => 'Afbeelding';

  @override
  String get chatBackground_choosePicture => 'Kies een afbeelding';

  @override
  String get chatBackground_pictureFailed =>
      'Die afbeelding kon niet worden gebruikt';

  @override
  String get chatBackground_fade => 'Vervagen';

  @override
  String get themes_chatBackground => 'Chatachtergrond';

  @override
  String get themes_chatBackgroundHelp =>
      'Getoond in chats die geen eigen achtergrond hebben';

  @override
  String get themes_chatBackgroundEverywhere => 'In elke chat gebruiken';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Vervangt ook achtergronden die voor afzonderlijke chats zijn ingesteld';

  @override
  String get appSettings_language => 'Taal';

  @override
  String get appSettings_languageSystem => 'Systeemstandaard';

  @override
  String get appSettings_languageEn => 'Engels';

  @override
  String get appSettings_languageFr => 'Frans';

  @override
  String get appSettings_languageEs => 'Spaans';

  @override
  String get appSettings_languageDe => 'Duits';

  @override
  String get appSettings_languagePl => 'Pools';

  @override
  String get appSettings_languageSl => 'Sloveens';

  @override
  String get appSettings_languagePt => 'Portugees (Brazilië)';

  @override
  String get appSettings_languagePtPt => 'Portugees (Portugal)';

  @override
  String get appSettings_languageIt => 'Italiaans';

  @override
  String get appSettings_languageZh => 'Chinees';

  @override
  String get appSettings_languageSv => 'Zweeds';

  @override
  String get appSettings_languageNl => 'Nederlands';

  @override
  String get appSettings_languageSk => 'Slowaaks';

  @override
  String get appSettings_languageBg => 'Bulgaars';

  @override
  String get appSettings_languageRu => 'Russisch';

  @override
  String get appSettings_languageUk => 'Oekraïens';

  @override
  String get appSettings_languageCs => 'Tsjechisch';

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
      'Grootte van elke node-ID die wordt vastgelegd in het pad van flood-pakketten die deze radio verzendt:\n\n- 1 byte: 256 unieke ID\'s, tot 64 hops. \"ab\".\n- 2 bytes: 65K unieke ID\'s, tot 32 hops. \"ab12\".\n- 3 bytes: 16M unieke ID\'s, tot 21 hops. \"ab12cd\".\n\nGrotere ID\'s verminderen botsingen, maar repeaters met firmware ouder dan v1.14 laten pakketten met 2- en 3-byte-ID\'s vallen.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Vereist firmware $version of nieuwer';
  }

  @override
  String get appSettings_channelMinHops =>
      'Kanaalberichten opnieuw verzenden tot ze ver genoeg komen';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Als je bericht niet via genoeg repeaters terug wordt gehoord, verstuur het dan opnieuw. Gebruikt meer zendtijd.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Vereiste hops: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer',
      one: '1 keer',
    );
    return 'Maximaal $_temp0 opnieuw verzenden';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Tel ook verschillende repeaters in de buurt mee';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verschillende repeaters in de buurt',
      one: '1 repeater in de buurt',
    );
    return 'Beschouw het bericht als verzonden wanneer $_temp0 het herhalen, ook als je niet hoort dat het verder reist.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Volledig repeaterpad in berichten tonen';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Toont ook herhalingsaantallen en reistijden. Houd een bericht ingedrukt en kies Pad voor alle details.';

  @override
  String get appSettings_regionOnHopsLine => 'Regio naast aantal hops';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Toon de regio van een kanaalbericht op dezelfde regel als het aantal hops in plaats van eronder.';

  @override
  String get appSettings_showCompressionIndicator => 'Compressie-indicator';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Toon een pictogram bij berichten die met SMAZ zijn gecomprimeerd.';

  @override
  String get appSettings_notifications => 'Notificaties';

  @override
  String get appSettings_enableNotifications => 'Notificaties inschakelen';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Ontvang meldingen voor berichten en adverts';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Toestemming voor notificaties geweigerd';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Geblokkeerd in deze browser. Sta notificaties voor deze site toe in de browserinstellingen';

  @override
  String get notificationHint_title =>
      'Ontvang een notificatie bij nieuwe berichten';

  @override
  String get notificationHint_body =>
      'Je browser vraagt toestemming voor notificaties';

  @override
  String get notificationHint_turnOn => 'Inschakelen';

  @override
  String get appSettings_notificationsEnabled =>
      'Notificaties zijn ingeschakeld';

  @override
  String get appSettings_notificationsDisabled =>
      'Notificaties zijn uitgeschakeld';

  @override
  String get appSettings_messageNotifications => 'Berichtnotificaties';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Toon notificatie bij het ontvangen van nieuwe berichten';

  @override
  String get appSettings_batteryOptimization => 'Achtergrondactiviteit';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Zet MeshCore Open op \"Niet optimaliseren\" in de batterij-instellingen zodat berichten op de achtergrond blijven binnenkomen';

  @override
  String get appSettings_channelMessageNotifications =>
      'Kanaalberichtnotificaties';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Toon notificatie bij het ontvangen van kanaalberichten';

  @override
  String get appSettings_advertisementNotifications => 'Advert-notificaties';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Toon notificatie wanneer nieuwe nodes worden ontdekt';

  @override
  String get appLock_title => 'App-vergrendeling';

  @override
  String get appLock_enable => 'MeshCore Open vergrendelen';

  @override
  String get appLock_enableSubtitle =>
      'Vraag bij het openen om vingerafdruk, gezicht of apparaatcode';

  @override
  String get appLock_delay => 'Vergrendelen na';

  @override
  String get appLock_immediately => 'Meteen';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten',
      one: '$count minuut',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur',
      one: '$count uur',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Ontgrendelen';

  @override
  String get appLock_reason => 'MeshCore Open ontgrendelen';

  @override
  String get appLock_tooManyAttempts =>
      'Te veel pogingen. Probeer het later opnieuw.';

  @override
  String get appLock_noScreenLock =>
      'Stel eerst een schermvergrendeling in op dit apparaat.';

  @override
  String get appLock_systemAndroid =>
      'Je apparaat kan zelf apps vergrendelen. Open de instellingen daarvoor';

  @override
  String get appLock_systemIos =>
      'Houd het app-pictogram op het beginscherm ingedrukt en kies dat Face ID, Touch ID of je toegangscode nodig is. Dit verbergt ook meldingsvoorbeelden.';

  @override
  String get appSettings_messaging => 'Berichten';

  @override
  String get appSettings_clearPathOnMaxRetry => 'Pad wissen na max. pogingen';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Het opgeslagen pad van het contact resetten als alle verzendpogingen mislukken';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Paden worden gewist als alle verzendpogingen mislukken';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Paden worden niet automatisch gewist';

  @override
  String get appSettings_autoRouteRotation => 'Route Automatisch Roteren';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Bij elke directe poging een andere bekende route proberen. Latere pogingen zijn Flood. Uit houdt het huidige pad van het contact.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Automatische route rotatie ingeschakeld';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Automatische route rotatie is uitgeschakeld';

  @override
  String get appSettings_maxMessageRetries => 'Max. aantal nieuwe pogingen';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Aantal pogingen om een bericht opnieuw te versturen voordat het als mislukt wordt gemarkeerd';

  @override
  String appSettings_directRetries(int count) {
    return 'Directe pogingen: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Hoe vaak een bekende route wordt geprobeerd. Blijft beschikbaar als automatische routerotatie uit staat.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Flood-pogingen: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Hoe vaak Flood wordt gebruikt. Flood kost meer zendtijd. Met rotatie aan volgen ze op de directe pogingen.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Inlogpogingen: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Hoe vaak wordt geprobeerd in te loggen op een repeater of roomserver voordat het stopt.';

  @override
  String get appSettings_repeatersAndRooms => 'Repeaters en rooms';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Repeaterklok synchroniseren bij aanmelden';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Na een geslaagde repeater-aanmelding wordt clock sync gestuurd. Elke repeater kan nog Standaard, Aan of Uit kiezen.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Wachtwoordveld focussen';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'Bij het openen van een repeater- of room-aanmelding staat de cursor in het lege wachtwoordveld. Uit laat het venster zichtbaar tot je het veld aantikt.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Repeater- en roominstellingen resetten';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Zet de instellingen in deze sectie terug. Keuzes die per repeater zijn opgeslagen blijven staan.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Repeater- en roominstellingen gereset';

  @override
  String get appSettings_ipfsImageLinks => 'IPFS-providerconfiguratie';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Upload voor URL-afbeeldingen (of bestanden) via een IPFS-provider en standaardgateway om te ontvangen';

  @override
  String get appSettings_loadLinkImages => 'Afbeeldingen uit links laden';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Toon afbeeldingen uit links in berichten. Bij het laden van een afbeelding wordt je IP-adres gedeeld met de site die de afbeelding host.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Linkafbeeldingen standaard in alle chats tonen';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Laad linkafbeeldingen in elke chat, tenzij je ze daar hebt uitgezet. Hierdoor wordt je IP-adres in elke chat gedeeld met afbeeldingshosts.';

  @override
  String get appSettings_publicIpfsGateway => 'Publieke gateway';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Uitgeschakeld';

  @override
  String get appSettings_ipfsGatewayCustom => 'Aangepast (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Uploadprovider';

  @override
  String get appSettings_uploadIpfsGateway => 'Uploadgateway';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Gateway om afbeeldingen of bestanden als URL-link te delen. Laat leeg om het ipfs:-formaat te gebruiken, dat andere clients mogelijk niet kunnen openen.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Upload-endpoint';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'Het API-endpoint dat wordt gebruikt om bestanden te uploaden';

  @override
  String get appSettings_uploadIpfsApiKey => 'Upload-API-sleutel';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'De publieke gateway downloadt afbeeldingen in ipfs:-formaat. De uploadgateway maakt deellinks voor geüploade afbeeldingen of bestanden.';

  @override
  String get appSettings_battery => 'Batterij';

  @override
  String get appSettings_batteryChemistry => 'Batterijchemie';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Instellen per apparaat ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Verbind met een apparaat om te selecteren';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (ontlaadcurve)';

  @override
  String get appSettings_batteryFullReference => 'Referentie volle lading';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Niet ingesteld, metingen worden ongewijzigd gebruikt';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV geldt als 100%';
  }

  @override
  String get appSettings_batteryFullReferenceSet => 'Huidige meting gebruiken';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Referentie volle lading wissen';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Referentie wissen? Een nieuwe kan alleen direct na een volledige lading worden vastgelegd.';

  @override
  String get appSettings_mapDisplay => 'Kaartweergave';

  @override
  String get appSettings_showRepeaters => 'Toon Repeaters';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Toon repeaternodes op de kaart';

  @override
  String get appSettings_showChatNodes => 'Chat Nodes tonen';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Chatnodes weergeven op de kaart';

  @override
  String get appSettings_showOtherNodes => 'Toon Andere Nodes';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Toon andere nodetypes op de kaart';

  @override
  String get appSettings_showOnlineLinks =>
      'Verbindingen van de online kaart tonen';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Verbindingslijnen tussen nodes van de online kaart tonen';

  @override
  String get appSettings_useOnlineMapForPaths =>
      'Online kaart gebruiken voor paden';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Gebruik repeaterlocaties van de online kaart bij het reconstrueren van berichtpaden';

  @override
  String get appSettings_timeFilter => 'Filter op tijd';

  @override
  String get appSettings_timeFilterShowAll => 'Alle nodes tonen';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Toon nodes van de laatste $hours uur';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filter tijd op kaart';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Toon nodes ontdekt binnen:';

  @override
  String get appSettings_allTime => 'Altijd';

  @override
  String get appSettings_lastHour => 'Afgelopen uur';

  @override
  String get appSettings_last6Hours => 'Afgelopen 6 uur';

  @override
  String get appSettings_last24Hours => 'Afgelopen 24 uur';

  @override
  String get appSettings_lastWeek => 'Afgelopen week';

  @override
  String get appSettings_rasterTileSource => 'Rastertegelbron';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia-eindpunt';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API-sleutel';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Vereist voor gebruik van Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Geconfigureerd: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Voer je Stadia Maps API-sleutel in. De app gebruikt die voor rastertegelverzoeken.';

  @override
  String get appSettings_offlineMapCache => 'Offline Kaartcache';

  @override
  String get appSettings_unitsTitle => 'Eenheden';

  @override
  String get appSettings_unitsMetric => 'Metrisch (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperiaal (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Geen gebied geselecteerd';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Geselecteerd gebied (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Foutopsporing';

  @override
  String get appSettings_appDebugLogging => 'App-debuglogging';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Log app debugberichten voor probleemoplossing';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'App debug logging is ingeschakeld';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'App debug logging is uitgeschakeld';

  @override
  String get contacts_title => 'Contacten';

  @override
  String get contacts_noContacts => 'Nog geen contacten.';

  @override
  String get contacts_contactsWillAppear =>
      'Contacten verschijnen wanneer apparaten een advert uitzenden';

  @override
  String get contacts_unread => 'Ongelezen';

  @override
  String get contacts_searchContactsNoNumber => 'Zoek contacten...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Zoek $number$str contacten...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Zoek $number$str favorieten...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Zoek $number$str gebruikers...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Zoek $number$str Repeaters...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Zoek $number$str Room servers...';
  }

  @override
  String get contacts_noUnreadContacts => 'Geen ongelezen contacten';

  @override
  String get contacts_noContactsFound => 'Geen contacten of groepen gevonden.';

  @override
  String get contacts_storageFull =>
      'De contactopslag op de node is vol. Nieuwe nodes kunnen pas worden toegevoegd als er contacten zijn verwijderd.';

  @override
  String get contacts_deleteContact => 'Verwijder Contact';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Verwijder $contactName uit de contacten?';
  }

  @override
  String get contacts_removeFromContacts => 'Verwijderen uit contacten';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName wordt verplaatst naar Ontdekte contacten. De chatgeschiedenis en telemetrie worden verwijderd.';
  }

  @override
  String get contacts_keepChatHistory => 'Chatgeschiedenis behouden';

  @override
  String get contacts_remove => 'Verwijderen';

  @override
  String get contacts_removeAutoAddNote =>
      'Je radio voegt dit contacttype automatisch toe, dus het komt terug zodra het weer een advert verstuurt. Zet automatisch toevoegen uit in de Contactinstellingen om het verwijderd te houden.';

  @override
  String get contacts_removeFailed =>
      'De radio heeft de verwijdering niet bevestigd. Het contact is niet verwijderd.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'In de buurt ontdekt ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Nodes die je radio hoort maar nog niet heeft toegevoegd, staan bij Ontdekte contacten';

  @override
  String get contacts_manageRepeater => 'Beheer Repeater';

  @override
  String get contacts_manageRoom => 'Roomserver beheren';

  @override
  String get contacts_roomLogin => 'Inloggen op roomserver';

  @override
  String get contacts_openChat => 'Open gesprek';

  @override
  String get contacts_editGroup => 'Groep bewerken';

  @override
  String get contacts_deleteGroup => 'Groep verwijderen';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return '\"$groupName\" verwijderen?';
  }

  @override
  String get contacts_newGroup => 'Nieuwe Groep';

  @override
  String get contacts_moreOptions => 'Meer opties';

  @override
  String get contacts_searchOpen => 'Zoek contactpersonen';

  @override
  String get contacts_searchClose => 'Zoeken sluiten';

  @override
  String get contacts_groupName => 'Groepnaam';

  @override
  String get contacts_groupNameRequired => 'De groepnaam is verplicht.';

  @override
  String get contacts_groupNameReserved => 'Deze groepsnaam is gereserveerd';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'De groep \"$name\" bestaat al.';
  }

  @override
  String get contacts_filterContacts => 'Contacten filteren...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Geen contacten komen overeen met je filter';

  @override
  String get contacts_noMembers => 'Geen leden';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Huidige leden ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Contacten toevoegen';

  @override
  String contacts_groupRemoveMember(String name) {
    return '$name uit groep verwijderen';
  }

  @override
  String contacts_groupAddMember(String name) {
    return '$name aan groep toevoegen';
  }

  @override
  String get contacts_lastSeenNow => 'recent';

  @override
  String get contacts_lastSeenNever => 'nog niet gehoord';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 uur';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours uur';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 dag';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days dagen';
  }

  @override
  String get contact_info => 'Contactinformatie';

  @override
  String get contact_settings => 'Contactinstellingen';

  @override
  String get contact_telemetry => 'Telemetrie';

  @override
  String get contact_lastSeen => 'Laatst gezien';

  @override
  String get contact_clearChat => 'Chat leegmaken';

  @override
  String get contact_teleBase => 'Basistelemetrie';

  @override
  String get contact_teleBaseSubtitle =>
      'Delen van batterijniveau en basistelemetrie toestaan';

  @override
  String get contact_teleLoc => 'Telemetrielocatie';

  @override
  String get contact_teleLocSubtitle => 'Locatiegegevens delen toestaan';

  @override
  String get contact_teleEnv => 'Telemetrieomgeving';

  @override
  String get contact_teleEnvSubtitle => 'Delen van omgevingsensordata toestaan';

  @override
  String get channels_title => 'Kanalen';

  @override
  String get channels_noChannelsConfigured => 'Geen kanalen geconfigureerd';

  @override
  String get channels_addPublicChannel => 'Openbaar kanaal toevoegen';

  @override
  String get channels_searchChannels => 'Zoek kanalen...';

  @override
  String get channels_noChannelsFound => 'Geen kanalen gevonden';

  @override
  String channels_channelIndex(int index) {
    return 'Kanaal $index';
  }

  @override
  String get channels_public => 'Openbaar';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Privé';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Deelnemen aan bestaand';

  @override
  String get channels_addSectionCreate => 'Nieuw aanmaken';

  @override
  String get channels_dragToReorder => 'Sleep om te herschikken';

  @override
  String get channels_editChannel => 'Kanaal bewerken';

  @override
  String get channels_notificationSettings => 'Meldingsinstellingen';

  @override
  String get channels_notifyAll => 'Alle berichten';

  @override
  String get channels_notifyMentionsOnly => 'Alleen vermeldingen';

  @override
  String get channels_notifyNone => 'Gedempt';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Meldingen: $mode';
  }

  @override
  String get channels_muteChannel => 'Kanaal dempen';

  @override
  String get channels_unmuteChannel => 'Kanaal dempen opheffen';

  @override
  String get channels_markRead => 'Als gelezen markeren';

  @override
  String get channels_markedRead => 'Kanaal gemarkeerd als gelezen';

  @override
  String get channels_markAllRead => 'Alles als gelezen markeren';

  @override
  String get channels_markAllReadConfirm =>
      'Alle kanalen als gelezen markeren? Dit kan niet worden teruggedraaid.';

  @override
  String get channels_deleteChannel => 'Kanaal verwijderen';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Verwijderen \"$name\"? Dit kan niet worden teruggedraaid.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Kan kanaal \"$name\" niet verwijderen';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanaal \"$name\" verwijderd';
  }

  @override
  String get channels_addChannel => 'Kanaal toevoegen';

  @override
  String get channels_channelIndexLabel => 'Kanaalindex';

  @override
  String get channels_channelName => 'Kanaalnaam';

  @override
  String get channels_usePublicChannel => 'Openbaar kanaal gebruiken';

  @override
  String get channels_standardPublicPsk => 'Standaard openbare PSK';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Willekeurige PSK genereren';

  @override
  String get channels_enterChannelName => 'Voer een kanaalnaam in';

  @override
  String get channels_pskMustBe32Hex =>
      'De PSK moet 32 hexadecimale tekens zijn.';

  @override
  String channels_channelAdded(String name) {
    return 'Kanaal \"$name\" toegevoegd';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Bewerk Kanaal $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Instellingen Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Lijst met vervangingen';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Bewerk de JSON-configuratie voor tekenvervanging';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON-vervangingskaart';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Onjuiste JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanaal \"$name\" is bijgewerkt';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat-profiel toevoegen';

  @override
  String get settings_cyr2latProfileName => 'Profielnaam';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Profielnaam mag niet leeg zijn';

  @override
  String get settings_cyr2latProfileAdded => 'Profiel succesvol toegevoegd';

  @override
  String get settings_cyr2latProfileUpdated => 'Profiel succesvol bijgewerkt';

  @override
  String get settings_cyr2latProfileEdit => 'Cyr2Lat-profiel bewerken';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat-profiel verwijderen';

  @override
  String get settings_cyr2latProfileDeleted => 'Profiel succesvol verwijderd';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Weet je zeker dat je het profiel \"$name\" wilt verwijderen?';
  }

  @override
  String get channels_publicChannelAdded => 'Openbaar kanaal toegevoegd';

  @override
  String get channels_noFreeSlots => 'Alle kanaalslots zijn bezet';

  @override
  String get channels_sortBy => 'Sorteren op';

  @override
  String get channels_sortManual => 'Handmatig';

  @override
  String get channels_sortAZ => 'Alfabetisch';

  @override
  String get channels_sortLatestMessages => 'Recente berichten';

  @override
  String get channels_sortUnread => 'Ongelezen';

  @override
  String get channels_createPrivateChannel => 'Privékanaal aanmaken';

  @override
  String get channels_createPrivateChannelDesc =>
      'Beveiligd met een geheime sleutel.';

  @override
  String get channels_joinPrivateChannel => 'Deelnemen aan privékanaal';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Voer handmatig een geheime sleutel in.';

  @override
  String get channels_joinPublicChannel => 'Deelnemen aan openbaar kanaal';

  @override
  String get channels_joinPublicChannelDesc =>
      'Iedereen kan toetreden tot dit kanaal.';

  @override
  String get channels_joinHashtagChannel => 'Deelnemen aan hashtagkanaal';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Iedereen kan toetreden tot hashtag-kanalen.';

  @override
  String get channels_scanQrCode => 'Scan een QR-code';

  @override
  String get channels_scanQrCodeComingSoon => 'Binnenkort beschikbaar';

  @override
  String get channels_scanQrCodeDesc =>
      'Word lid van een kanaal of community via de QR-code.';

  @override
  String get channels_scanQrInstructions =>
      'Richt de camera op een kanaal- of community-QR-code';

  @override
  String get channels_invalidQrCode =>
      'Geen MeshCore-kanaal- of community-QR-code';

  @override
  String get channels_qrAddFailed =>
      'Kanaal toevoegen of deelnemen aan community mislukt';

  @override
  String get channels_joinChannelTitle => 'Lid worden van kanaal';

  @override
  String channels_joinChannelConfirm(String name) {
    return '\"$name\" aan je radio toevoegen?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" staat al op je radio';
  }

  @override
  String get channels_enterHashtag => 'Voer hashtag in';

  @override
  String get channels_hashtagHint => 'bijv. #team';

  @override
  String channels_regionSetTo(String region) {
    return 'Regio: $region';
  }

  @override
  String get channels_regionNotSet => 'Regio: geen';

  @override
  String get channels_regionSelect_Title => 'Kies een regio';

  @override
  String get channels_clearRegion => 'Regio wissen';

  @override
  String get channels_regionDefaultSuffix => '(standaard)';

  @override
  String get channels_regionRadioDefaultSuffix => '(standaard van radio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Deze radio verstuurt floods zonder regio in zijn standaardregio: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Flood-berichten op dit kanaal worden alleen doorgestuurd door repeaters in de geselecteerde regio.';

  @override
  String get channels_regionEmpty => 'Nog geen regio\'s.';

  @override
  String get channels_manageRegions => 'Regio\'s beheren';

  @override
  String get chat_noMessages => 'Nog geen berichten.';

  @override
  String get chatSearch_tooltip => 'Berichten zoeken';

  @override
  String get chatSearch_hint => 'Berichten zoeken';

  @override
  String get chatSearch_close => 'Zoeken sluiten';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultaten',
      one: '1 resultaat',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Geen overeenkomende berichten';

  @override
  String get chatSearch_noResultsHint =>
      'Probeer een ander woord of controleer de spelling';

  @override
  String get chatSearch_jumpFailed => 'Dat bericht is niet gevonden in de chat';

  @override
  String get chat_sendMessage => 'Verzend bericht';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Verstuur een bericht naar $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Stuur een bericht om te beginnen';

  @override
  String get chat_originalMessageNotFound => 'Originele bericht niet gevonden';

  @override
  String chat_replyingTo(String name) {
    return 'Reageren op $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Reageer op $name';
  }

  @override
  String get chat_location => 'Locatie';

  @override
  String get chat_typeMessage => 'Typ een bericht...';

  @override
  String get chat_futureTimestampWarning =>
      'De tijd van dit bericht ligt in de toekomst, dus de klok van de afzender klopt mogelijk niet. Het wordt getoond in de volgorde van ontvangst.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Bericht is te lang (max $maxBytes bytes).';
  }

  @override
  String get chat_messageCopied => 'Bericht gekopieerd';

  @override
  String get chat_messageDeleted => 'Bericht verwijderd';

  @override
  String get chat_bookmark => 'Bladwijzer';

  @override
  String get chat_removeBookmark => 'Bladwijzer verwijderen';

  @override
  String get chat_showBookmarks => 'Bladwijzers tonen';

  @override
  String get bookmarks_title => 'Bladwijzers';

  @override
  String get bookmarks_empty => 'Geen berichten met bladwijzer';

  @override
  String get bookmarks_channel => 'Kanaal';

  @override
  String get bookmarks_contact => 'Contact';

  @override
  String get bookmarks_remove => 'Bladwijzer verwijderen';

  @override
  String get bookmarks_removeConfirmTitle => 'Bladwijzer verwijderen';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Dit bericht uit je bladwijzers verwijderen?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Bladwijzers verwijderen';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return '$count berichten uit je bladwijzers verwijderen?';
  }

  @override
  String get chat_selectMessages => 'Berichten selecteren';

  @override
  String chat_selectedCount(int count) {
    return '$count geselecteerd';
  }

  @override
  String get chat_selectAll => 'Alles selecteren';

  @override
  String get chat_clearSelection => 'Selectie wissen';

  @override
  String get chat_deleteSelectedTitle => 'Berichten verwijderen?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berichten van dit apparaat verwijderen?',
      one: '1 bericht van dit apparaat verwijderen?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berichten verwijderd',
      one: '1 bericht verwijderd',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berichten gemarkeerd als spam',
      one: '1 bericht gemarkeerd als spam',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berichten gemarkeerd als geen spam',
      one: '1 bericht gemarkeerd als geen spam',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Bericht opnieuw verzenden';

  @override
  String chat_retryCount(int current, int max) {
    return 'Poging $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Verzendactie selecteren';

  @override
  String get chat_sendGif => 'GIF verzenden';

  @override
  String get chat_shareMyLocation => 'Mijn locatie delen';

  @override
  String get chat_noRadioLocation => 'Je radio heeft geen locatie ingesteld';

  @override
  String get chat_removeGif => 'GIF verwijderen';

  @override
  String get chat_cancelReply => 'Antwoord annuleren';

  @override
  String get chat_sendImageLora =>
      'Afbeelding in lage resolutie via radio verzenden';

  @override
  String get chat_sendImageIpfs => 'Afbeelding of bestand versturen via IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'IPFS-upload mislukt: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Configureer eerst een IPFS-uploadprovider in de App-instellingen.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'Het geselecteerde bestand is leeg.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'Het IPFS-upload-endpoint moet een volledig http://- of https://-adres zijn. Controleer het in de App-instellingen.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata heeft een API-sleutel of JWT nodig. Voeg die toe in de App-instellingen.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase heeft een API-token nodig. Voeg dat toe in de App-instellingen.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Het Kubo-upload-endpoint moet eindigen op /api/v0/add. Controleer het in de App-instellingen.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Niet genoeg ruimte voor de afbeeldingslink. Kort je bericht in en probeer het opnieuw.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Afbeeldingslink toegevoegd, maar het bericht is nu te lang. Kort het in voordat je het verstuurt.';

  @override
  String get chat_imagePickFailed => 'Kon die afbeelding niet openen';

  @override
  String get chat_receivedGif => 'GIF ontvangen';

  @override
  String get chat_reply => 'Reageren';

  @override
  String get chat_resend => 'Opnieuw verzenden';

  @override
  String get chat_resendSelectedTitle => 'Berichten opnieuw verzenden?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count geselecteerde uitgaande berichten opnieuw naar dit contact verzenden?',
      one:
          '1 geselecteerd uitgaand bericht opnieuw naar dit contact verzenden?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Reactie toevoegen';

  @override
  String get chat_me => 'Ik';

  @override
  String get reaction_report => 'Emoji-reacties';

  @override
  String get emojiCategorySmileys => 'Smileys';

  @override
  String get emojiCategoryGestures => 'Gebaren';

  @override
  String get emojiCategoryHearts => 'Hartjes';

  @override
  String get emojiCategoryObjects => 'Objecten';

  @override
  String get gifPicker_title => 'Kies een GIF';

  @override
  String get gifPicker_searchHint => 'Zoek GIFs...';

  @override
  String get gifPicker_poweredBy => 'Mogelijk gemaakt door GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Geen GIFs gevonden';

  @override
  String get gifPicker_failedLoad => 'GIF\'s konden niet worden geladen';

  @override
  String get gifPicker_failedSearch => 'Zoeken naar GIF\'s mislukt';

  @override
  String get gifPicker_noInternet => 'Geen internetverbinding';

  @override
  String get debugLog_appTitle => 'Debuglog van de app';

  @override
  String get debugLog_bleTitle => 'BLE-debuglog';

  @override
  String get debugLog_copyLog => 'Kopieer log';

  @override
  String get debugLog_clearLog => 'Log wissen';

  @override
  String get debugLog_copied => 'Debuglog gekopieerd';

  @override
  String get debugLog_bleCopied => 'BLE log gekopieerd';

  @override
  String get debugLog_noEntries => 'Nog geen debug logs beschikbaar.';

  @override
  String get debugLog_enableInSettings =>
      'Schakel app-debuglogging in via de instellingen';

  @override
  String get debugLog_frames => 'Frames';

  @override
  String get debugLog_rawLogRx => 'Ruwe log-RX';

  @override
  String get debugLog_noBleActivity => 'Geen BLE-activiteit nog.';

  @override
  String debugFrame_length(int count) {
    return 'Frame Lengte: $count bytes';
  }

  @override
  String debugFrame_command(String value) {
    return 'Commando: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Tekstbericht-frame:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Bestemming PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Tijdstempel: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Vlaggen: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Teksttype: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Platte tekst';

  @override
  String debugFrame_text(String text) {
    return '- Tekst: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hex-dump:';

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
  String get chat_removePath => 'Pad verwijderen';

  @override
  String get chat_noPathHistoryYet =>
      'Nog geen padgeschiedenis.\nStuur een bericht om paden te ontdekken.';

  @override
  String get chat_pathCleared =>
      'Pad gewist. Het volgende bericht zoekt de route opnieuw.';

  @override
  String get chat_fullPath => 'Volledig pad';

  @override
  String get routing_title => 'Routering';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Handmatig';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeAutoHint =>
      'Kiest automatisch het beste bekende pad en gebruikt flood als er geen bekend is.';

  @override
  String get routing_modeFloodHint =>
      'Zendt uit via elke repeater. Meest betrouwbaar, maar gebruikt meer zendtijd.';

  @override
  String get routing_modeManualHint =>
      'Verstuurt altijd via het exacte pad dat je hebt ingesteld.';

  @override
  String get routing_modeDirectHint =>
      'Verstuurt altijd rechtstreeks naar dit contact, zonder repeater-hops. Gebruik dit als diegene binnen radiobereik is.';

  @override
  String get routing_currentRoute => 'Huidige route';

  @override
  String get routing_directNoHops => 'Direct — geen repeater-hops';

  @override
  String get routing_noPathYet =>
      'Nog geen pad. Het volgende bericht gebruikt flood totdat een route is gevonden.';

  @override
  String get routing_floodBroadcast => 'Uitzenden via elke repeater';

  @override
  String get routing_editPath => 'Pad bewerken';

  @override
  String get routing_forgetPath => 'Vergeet het pad';

  @override
  String get routing_knownPaths => 'Bekende paden';

  @override
  String get routing_knownPathsHint =>
      'Tik op een pad om ernaar over te schakelen.';

  @override
  String get routing_inUse => 'In gebruik';

  @override
  String get routing_qualityStrong => 'Sterke eerste hop';

  @override
  String get routing_qualityGood => 'Goede eerste hop';

  @override
  String get routing_qualityFair => 'Redelijke eerste hop';

  @override
  String get routing_qualityWorked => 'Heeft afgeleverd';

  @override
  String get routing_qualityFlood => 'Gehoord via flood';

  @override
  String get routing_qualityUntested => 'Niet getest';

  @override
  String routing_lastWorked(String when) {
    return 'werkte $when';
  }

  @override
  String get routing_neverWorked => 'nooit bevestigd';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes afgeleverd, $failures mislukt';
  }

  @override
  String get routing_floodDelivery => 'Flood-levering';

  @override
  String get pathEditor_title => 'Pad samenstellen';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count van 64 hops';
  }

  @override
  String get pathEditor_noHops =>
      'Nog geen hops. Tik hieronder op repeaters om ze op volgorde toe te voegen, of sla op zonder hops om direct te verzenden.';

  @override
  String get pathEditor_addHops => 'Hops op volgorde toevoegen';

  @override
  String get pathEditor_searchRepeaters => 'Repeaters zoeken';

  @override
  String get pathEditor_advancedHex => 'Geavanceerd: ruwe hex-pad';

  @override
  String get pathEditor_hexLabel => 'Hex-prefixen';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count hex-tekens per hop, gescheiden door komma\'s';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Ongeldig: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximaal 64 hops';

  @override
  String get pathEditor_usePath => 'Dit pad gebruiken';

  @override
  String get pathEditor_removeHop => 'Hop verwijderen';

  @override
  String get pathEditor_unknownHop => 'Onbekende repeater';

  @override
  String get chat_pathSavedLocally =>
      'Lokaal opgeslagen. Verbind om te synchroniseren.';

  @override
  String get chat_pathDeviceConfirmed => 'Apparaat bevestigd.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Apparaat nog niet bevestigd.';

  @override
  String get chat_type => 'Type';

  @override
  String get chat_path => 'Pad';

  @override
  String get chat_viewPathOnMap => 'Pad op kaart bekijken';

  @override
  String get chat_publicKey => 'Openbare Sleutel';

  @override
  String get chat_floodForced => 'Flood (afgedwongen)';

  @override
  String get chat_directForced => 'Direct (afgedwongen)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hops',
      one: 'hop',
    );
    return '$count $_temp0 (afgedwongen)';
  }

  @override
  String get chat_floodAuto => 'Flood (automatisch)';

  @override
  String get chat_direct => 'Direct';

  @override
  String get chat_poiShared => 'Gedeelde POI';

  @override
  String get contactShare_headerOutgoing => 'Je hebt een contact gedeeld';

  @override
  String get contactShare_headerIncoming => 'Heeft een contact gedeeld';

  @override
  String get contactShare_add => 'Contact toevoegen';

  @override
  String get contactShare_adding => 'Contact toevoegen...';

  @override
  String get contactShare_saved => 'Opgeslagen';

  @override
  String get contactShare_addAgain => 'Opnieuw toevoegen';

  @override
  String get contactShare_isYou => 'Dit ben jij';

  @override
  String get contactShare_shareAction => 'Contact delen';

  @override
  String get contactShare_pickerTitle => 'Een contact delen';

  @override
  String get contactShare_myContact => 'Mijn contact';

  @override
  String get contactShare_searchHint => 'Contacten zoeken';

  @override
  String get contactShare_noContacts => 'Geen contacten gevonden';

  @override
  String contactShare_preview(String name) {
    return 'Gedeeld contact: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Heeft een contact gedeeld: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Ongelezen: $count';
  }

  @override
  String get chat_markAsUnread => 'Markeer als ongelezen';

  @override
  String get chat_newMessages => 'Nieuwe berichten';

  @override
  String get chat_today => 'Vandaag';

  @override
  String get chat_yesterday => 'Gisteren';

  @override
  String get chat_openLink => 'Link openen?';

  @override
  String get chat_openLinkConfirmation =>
      'Wil je deze link in je browser openen?';

  @override
  String get chat_open => 'Openen';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Kan link niet openen: $url';
  }

  @override
  String get chat_invalidLink => 'Ongeldig linkformaat';

  @override
  String get map_title => 'Nodekaart';

  @override
  String get map_searchHint => 'Zoek op nodenaam of ID';

  @override
  String get map_activity => 'Activiteit';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Recent';

  @override
  String get map_stale => 'Verouderd';

  @override
  String get map_visible => 'Zichtbaar';

  @override
  String get map_hidden => 'Verborgen';

  @override
  String get map_centerOnNode => 'Centreer op node';

  @override
  String get map_centerOnMe => 'Centreren op mijn locatie';

  @override
  String get map_details => 'Details';

  @override
  String map_contactRemoved(String name) {
    return '$name verwijderd uit contacten';
  }

  @override
  String get map_noGps => 'Geen GPS';

  @override
  String get map_noResults => 'Geen overeenkomende nodes';

  @override
  String get map_lineOfSight => 'Zichtlijn';

  @override
  String get map_losScreenTitle => 'Zichtlijn';

  @override
  String get map_noNodesWithLocation => 'Geen nodes met locatiegegevens';

  @override
  String get map_noNodesLocationHint =>
      'Geen nodes met een recente locatie. Verruim het tijdfilter of stel je eigen locatie in bij Instellingen.';

  @override
  String get map_nodesNeedGps =>
      'Nodes moeten hun GPS-coördinaten delen\nom op de kaart te verschijnen';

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
  String get map_pinPrivate => 'Pin (privé)';

  @override
  String get map_pinPublic => 'Pin (openbaar)';

  @override
  String get map_lastSeen => 'Laatst gezien';

  @override
  String get map_from => 'Van';

  @override
  String get map_source => 'Bron';

  @override
  String get map_flags => 'Vlaggen';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Pad';

  @override
  String get map_location => 'Locatie';

  @override
  String get map_estLocation => 'Geschatte locatie';

  @override
  String get map_publicKey => 'Openbare sleutel';

  @override
  String get map_publicKeyPrefixHint => 'bijv. ab12';

  @override
  String get map_shareMarkerHere => 'Deel marker hier';

  @override
  String get map_setAsMyLocation => 'Stel dit in als mijn locatie';

  @override
  String get map_pinLabel => 'Pinlabel';

  @override
  String get map_label => 'Label';

  @override
  String get map_labelUpdateHint =>
      'Als je hetzelfde label als eerder gebruikt, wordt de markering bijgewerkt voor ontvangers met MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Interessepunt';

  @override
  String get map_sendToContact => 'Verzenden naar contact';

  @override
  String get map_sendToChannel => 'Verzenden naar kanaal';

  @override
  String get map_noChannelsAvailable => 'Geen kanalen beschikbaar';

  @override
  String get map_publicLocationShare => 'Openbare locatie delen';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Je gaat een locatie delen in $channelLabel. Dit kanaal is openbaar en iedereen met de PSK kan het zien.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Verbind met een apparaat om markers te delen';

  @override
  String get map_filterNodes => 'Nodes filteren';

  @override
  String get map_nodeTypes => 'Nodetypes';

  @override
  String get map_chatNodes => 'Chatnodes';

  @override
  String get map_repeaters => 'Repeaters';

  @override
  String get map_otherNodes => 'Andere Nodes';

  @override
  String get map_showOnlineLinks => 'Verbindingen van de online kaart tonen';

  @override
  String get map_showOverlaps => 'Overlappende repeatersleutels';

  @override
  String get map_keyPrefix => 'Sleutelprefix';

  @override
  String get map_filterByKeyPrefix => 'Filteren op sleutelprefix';

  @override
  String get map_publicKeyPrefix => 'Prefix openbare sleutel';

  @override
  String get map_markers => 'Markeringen';

  @override
  String get map_showSharedMarkers => 'Toon gedeelde markeringen';

  @override
  String get map_showGuessedLocations => 'Geschatte nodelocaties tonen';

  @override
  String get map_clusterNodes => 'Nodes in de buurt groeperen';

  @override
  String get map_groupChip => 'Groep';

  @override
  String get map_clusterNodesSubtitle =>
      'Toon nodes in de buurt bij uitzoomen als één genummerde cirkel';

  @override
  String get map_showDiscoveryContacts => 'Ontdekte contacten tonen';

  @override
  String get map_guessedLocation => 'Geschatte locatie';

  @override
  String get map_lastSeenTime => 'Laatst gezien';

  @override
  String get map_sharedPin => 'Gedeelde pin';

  @override
  String get map_sharedAt => 'Gedeeld';

  @override
  String get map_joinRoom => 'Room betreden';

  @override
  String get map_manageRepeater => 'Beheer Repeater';

  @override
  String get map_manageServer => 'Server beheren';

  @override
  String get map_tapToAdd => 'Tik op nodes om ze aan het pad toe te voegen.';

  @override
  String get map_runTrace => 'Padtrace uitvoeren';

  @override
  String get map_runTraceWithReturnPath => 'Terugkeren op hetzelfde pad.';

  @override
  String get map_removeLast => 'Verwijder Laatste';

  @override
  String get map_pathTraceCancelled => 'Pad traceren geannuleerd';

  @override
  String get map_pathTraceAddMoreHint =>
      'Tik op meer nodes om hops toe te voegen, kies hoe de trace terugkomt en tik dan op Padtrace uitvoeren.';

  @override
  String get map_pathTraceModeRoundTrip => 'Heen en terug';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'De trace gaat via deze hops heen en komt op dezelfde weg terug.';

  @override
  String get map_pathTraceModeAsEntered => 'Zoals ingevoerd';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'De trace volgt precies deze hops. Voeg zelf de hops terug naar jou toe.';

  @override
  String get map_pathTraceViewLast => 'Laatste resultaat bekijken';

  @override
  String get manualTrace_menuItem => 'Padtrace via hashes';

  @override
  String get manualTrace_inputLabel => 'Repeater-hashes';

  @override
  String manualTrace_helper(String example) {
    return 'Voorbeeld: $example. Scheid met komma\'s of spaties.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Hops ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Onbekende node';

  @override
  String get manualTrace_enterHashes => 'Voer hashes in';

  @override
  String get manualTrace_run => 'Padtrace uitvoeren';

  @override
  String get manualTrace_notConnected =>
      'Maak verbinding met een radio om een trace uit te voeren';

  @override
  String get manualTrace_errorInvalidHex =>
      'Alleen hex-tekens (0-9, A-F) zijn toegestaan';

  @override
  String get manualTrace_errorOddLength =>
      'Elke hash heeft een even aantal hex-tekens nodig, passend bij de hopgrootte';

  @override
  String get manualTrace_errorMixedWidths =>
      'Alle hashes moeten even lang zijn';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Hashes moeten 1, 2 of 3 bytes zijn (2, 4 of 6 hex-tekens)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Pad is te lang (maximaal $max bytes)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Te veel hops om in één verzoek te tracen. Verwijder enkele hops of kies „Zoals ingevoerd”.';

  @override
  String get mapCache_title => 'Offline Kaarten Cache';

  @override
  String get mapCache_selectAreaFirst =>
      'Selecteer eerst een gebied om te cachen';

  @override
  String get mapCache_noTilesToDownload =>
      'Geen tegels te downloaden voor dit gebied.';

  @override
  String get mapCache_downloadTilesTitle => 'Tegels downloaden';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Download $count tegels voor offline gebruik?';
  }

  @override
  String get mapCache_downloadAction => 'Downloaden';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count tegels gecachet';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded tegels gecachet ($failed mislukt)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Offline cache wissen';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Alle gecachete kaarttegels verwijderen?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline cache gewist';

  @override
  String get mapCache_noAreaSelected => 'Geen gebied geselecteerd';

  @override
  String get mapCache_cacheArea => 'Cache-gebied';

  @override
  String get mapCache_useCurrentView => 'Gebruik Huidige Weergave';

  @override
  String get mapCache_zoomRange => 'Zoom Bereik';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Geschatte tegels: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Gedownload $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Tegels downloaden';

  @override
  String get mapCache_clearCacheButton => 'Cache legen';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Mislukte downloads: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Gecachete tegels';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Overzicht gecachete tegels';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Offline bulkdownloads zijn uitgeschakeld voor $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Offline bulkdownloads zijn uitgeschakeld voor $source in deze app-configuratie.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Bron: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Gecachete tegels voor bron: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Gecachet in geselecteerd gebied/zoom: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Geschatte cachegrootte: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, Z $south, O $east, W $west';
  }

  @override
  String get time_justNow => 'Net nu';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minuten geleden';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours uur geleden';
  }

  @override
  String time_daysAgo(int days) {
    return '$days dagen geleden';
  }

  @override
  String get time_hour => 'uur';

  @override
  String get time_hours => 'uren';

  @override
  String get time_day => 'dag';

  @override
  String get time_days => 'dagen';

  @override
  String get time_week => 'week';

  @override
  String get time_weeks => 'weken';

  @override
  String get time_month => 'maand';

  @override
  String get time_months => 'maanden';

  @override
  String get time_minutes => 'minuten';

  @override
  String get time_allTime => 'Altijd';

  @override
  String get dialog_disconnect => 'Verbinding verbreken';

  @override
  String get dialog_disconnectConfirm =>
      'Ben je er zeker van dat je verbinding met dit apparaat wilt verbreken?';

  @override
  String get login_repeaterLogin => 'Inloggen Repeater';

  @override
  String get login_roomLogin => 'Inloggen op roomserver';

  @override
  String get login_password => 'Wachtwoord';

  @override
  String get login_enterPassword => 'Wachtwoord invoeren';

  @override
  String get login_showPassword => 'Wachtwoord tonen';

  @override
  String get login_hidePassword => 'Wachtwoord verbergen';

  @override
  String get login_savePassword => 'Wachtwoord opslaan';

  @override
  String get login_savePasswordSubtitle =>
      'Het wachtwoord wordt op dit apparaat opgeslagen';

  @override
  String get login_repeaterDescription =>
      'Het beheerderswachtwoord geeft toegang tot instellingen en de CLI. Een gastwachtwoord (of leeg) toont alleen de status.';

  @override
  String get login_roomDescription =>
      'Voer het wachtwoord van de room in voor gast- of beheerderstoegang.';

  @override
  String get login_advanced => 'Geavanceerd';

  @override
  String get login_routing => 'Routering';

  @override
  String get login_routingMode => 'Routeerwijze';

  @override
  String get login_autoUseSavedPath => 'Automatisch (gebruik opgeslagen pad)';

  @override
  String get login_forceFloodMode => 'Floodmodus afdwingen';

  @override
  String get login_managePaths => 'Padbeheer';

  @override
  String get login_login => 'Inloggen';

  @override
  String login_attempt(int current, int max) {
    return 'Poging $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Inloggen mislukt: $error';
  }

  @override
  String get login_failedMessage =>
      'Inloggen mislukt. Het wachtwoord is onjuist of de repeater is niet bereikbaar.';

  @override
  String get common_reload => 'Opnieuw laden';

  @override
  String get common_clear => 'Wissen';

  @override
  String get common_reset => 'Resetten';

  @override
  String get common_clearSearch => 'Zoekopdracht wissen';

  @override
  String get path_currentPathLabel => 'Huidig pad';

  @override
  String get path_noRepeatersFound => 'Geen repeaters of roomservers gevonden.';

  @override
  String get repeater_management => 'Repeaterbeheer';

  @override
  String get room_management => 'Roomserverbeheer';

  @override
  String get repeater_guest => 'Repeaterinformatie';

  @override
  String get room_guest => 'Roomserverinformatie';

  @override
  String get repeater_managementTools => 'Beheerfuncties';

  @override
  String get repeater_guestTools => 'Gastenfuncties';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GAST';

  @override
  String get repeater_status => 'Status';

  @override
  String get repeater_statusSubtitle =>
      'Status, statistieken en buren bekijken';

  @override
  String get repeater_telemetry => 'Telemetrie';

  @override
  String get repeater_telemetrySubtitle =>
      'Bekijk telemetrie van sensoren en systeemgegevens';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Verzend commando\'s naar de repeater';

  @override
  String get repeater_neighbors => 'Buren';

  @override
  String get repeater_neighborsSubtitle => 'Bekijk zero-hop-buren.';

  @override
  String get repeater_settings => 'Instellingen';

  @override
  String get repeater_settingsSubtitle => 'Configureer repeaterparameters';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Na het inloggen, klok synchroniseren';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Standaard volgt Repeaters en rooms in de app-instellingen. Aan en Uit gelden alleen voor deze repeater.';

  @override
  String get repeater_clockSyncDefault => 'Standaard';

  @override
  String get repeater_clockSyncOn => 'Aan';

  @override
  String get repeater_clockSyncOff => 'Uit';

  @override
  String get repeater_statusTitle => 'Status repeater';

  @override
  String get repeater_routingMode => 'Routeerwijze';

  @override
  String get repeater_refresh => 'Vernieuwen';

  @override
  String get repeater_statusRequestTimeout => 'Time-out bij statusverzoek.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Fout bij het laden van de status: $error';
  }

  @override
  String get repeater_systemInformation => 'Systeeminformatie';

  @override
  String get repeater_battery => 'Batterij';

  @override
  String get repeater_clockAtLogin => 'Tijd (bij aanmelden)';

  @override
  String get repeater_uptime => 'Uptime';

  @override
  String get repeater_queueLength => 'Wachtrijlengte';

  @override
  String get repeater_debugFlags => 'Debugvlaggen';

  @override
  String get repeater_radioStatistics => 'Radiostatistieken';

  @override
  String get repeater_lastRssi => 'Laatste RSSI';

  @override
  String get repeater_lastSnr => 'Laatste SNR';

  @override
  String get repeater_noiseFloor => 'Ruisvloer';

  @override
  String get repeater_txAirtime => 'TX-zendtijd';

  @override
  String get repeater_rxAirtime => 'RX-tijd';

  @override
  String get repeater_chanUtil => 'Kanaalbezetting';

  @override
  String get repeater_packetStatistics => 'Pakketstatistieken';

  @override
  String get repeater_sent => 'Verzonden';

  @override
  String get repeater_received => 'Ontvangen';

  @override
  String get repeater_duplicates => 'Duplicaten';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days dagen $hours uur $minutes minuten $seconds seconden';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '$hours uur $minutes minuten $seconds seconden';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Totaal: $total, Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Totaal: $total, Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Totaal: $total';
  }

  @override
  String get repeater_settingsTitle => 'Repeaterinstellingen';

  @override
  String get repeater_basicSettings => 'Basisinstellingen';

  @override
  String get repeater_repeaterName => 'Repeaternaam';

  @override
  String get repeater_repeaterNameHelper => 'Weergavenaam voor deze repeater';

  @override
  String get repeater_adminPassword => 'Admin wachtwoord';

  @override
  String get repeater_adminPasswordHelper =>
      'Wachtwoord voor volledige toegang';

  @override
  String get repeater_guestPassword => 'Gast wachtwoord';

  @override
  String get repeater_guestPasswordHelper =>
      'Wachtwoord voor alleen-lezen toegang';

  @override
  String get repeater_radioSettings => 'Radio Instellingen';

  @override
  String get repeater_frequencyMhz => 'Frequentie (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX-vermogen';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Bandbreedte';

  @override
  String get repeater_spreadingFactor => 'Spreadingfactor';

  @override
  String get repeater_codingRate => 'Coding rate';

  @override
  String get repeater_locationSettings => 'Locatie-instellingen';

  @override
  String get repeater_latitude => 'Breedtegraad';

  @override
  String get repeater_latitudeHelper => 'Decimale graden (bijv. 37.7749)';

  @override
  String get repeater_longitude => 'Lengtegraad';

  @override
  String get repeater_longitudeHelper => 'Decimale graden (bijv. -122.4194)';

  @override
  String get repeater_features => 'Kenmerken';

  @override
  String get repeater_packetForwarding => 'Pakketten doorsturen';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Laat de repeater pakketten doorsturen';

  @override
  String get repeater_guestAccess => 'Toegang voor Gasten';

  @override
  String get repeater_guestAccessSubtitle =>
      'Alleen-lezen toegang voor gasten toestaan';

  @override
  String get repeater_privacyMode => 'Privacymodus';

  @override
  String get repeater_privacyModeSubtitle =>
      'Naam/locatie verbergen in adverts';

  @override
  String get repeater_advertisementSettings => 'Advert-instellingen';

  @override
  String get repeater_localAdvertInterval => 'Lokaal advert-interval';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minuten';
  }

  @override
  String get repeater_floodAdvertInterval => 'Flood-advert-interval';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours uur';
  }

  @override
  String get repeater_encryptedAdvertInterval => 'Versleuteld advert-interval';

  @override
  String get repeater_dangerZone => 'Gevaarzone';

  @override
  String get repeater_rebootRepeater => 'Herstart Repeater';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Herstart het repeaterapparaat';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Ben je er zeker van dat je deze repeater opnieuw wilt opstarten?';

  @override
  String get repeater_regenerateIdentityKey =>
      'Identiteitssleutel opnieuw genereren';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Nieuw openbaar/privé-sleutelpaar genereren';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Dit genereert een nieuwe identiteit voor de repeater. Doorgaan?';

  @override
  String get repeater_eraseFileSystem => 'Bestandssysteem wissen';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formatteer het bestandssysteem van de repeater';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'WAARSCHUWING: Dit zal alle gegevens op de repeater wissen. Dit kan niet worden teruggedraaid!';

  @override
  String get repeater_eraseSerialOnly =>
      'Verwijderen is alleen beschikbaar via de seriële console.';

  @override
  String repeater_commandSent(String command) {
    return 'Commando verzonden: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Fout bij het verzenden van de opdracht: $error';
  }

  @override
  String get repeater_confirm => 'Bevestigen';

  @override
  String get repeater_settingsSaved => 'Instellingen succesvol opgeslagen';

  @override
  String get repeater_rxGain => 'Verhoogde RX-versterking';

  @override
  String get repeater_rxGainHelper =>
      'Hogere gevoeligheid, meer stroomverbruik (alleen SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Multi-ACKs';

  @override
  String get repeater_multiAcksSubtitle =>
      'Bevestig berichten via meerdere paden voor betere aflevering';

  @override
  String get repeater_networkHealth => 'Netwerkgezondheid';

  @override
  String get repeater_loopDetect => 'Lusdetectie';

  @override
  String get repeater_loopDetectHelper =>
      'Flood-pakketten negeren die op routeringslussen lijken';

  @override
  String get repeater_loopDetectOff => 'Uit';

  @override
  String get repeater_loopDetectMinimal => 'Minimaal';

  @override
  String get repeater_loopDetectModerate => 'Matig';

  @override
  String get repeater_loopDetectStrict => 'Strikt';

  @override
  String get repeater_dutyCycle => 'Duty cycle';

  @override
  String get repeater_dutyCycleHelper => 'Maximaal percentage zendtijd';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informatie over de operator';

  @override
  String get repeater_ownerInfoHelper => 'Openbare metadata voor deze repeater';

  @override
  String get repeater_floodMax => 'Max. flood-hops';

  @override
  String get repeater_floodMaxHelper =>
      'Maximaal aantal hops dat een flood-pakket mag afleggen (0-64)';

  @override
  String get repeater_advancedSettings => 'Geavanceerd';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Afstelopties voor ervaren operators';

  @override
  String get repeater_pathHashMode => 'ID-hashgrootte';

  @override
  String get repeater_pathHashModeHelper =>
      'Grootte van de ID van deze repeater in de paden van de adverts die hij verzendt: 1 byte (256 ID\'s, tot 64 hops), 2 bytes (65K ID\'s, tot 32 hops), 3 bytes (16M ID\'s, tot 21 hops). Heeft geen invloed op doorsturen; repeaters met v1.14+ sturen alle groottes door, maar oudere firmware laat pakketten met 2- of 3-byte-ID\'s vallen.';

  @override
  String get repeater_keySettings => 'Identiteitssleutels wijzigen';

  @override
  String get repeater_keySettingsSubtitle =>
      'Wijzig het openbare/privé-sleutelpaar';

  @override
  String get repeater_prvKey => 'Privésleutel';

  @override
  String get repeater_prvKeyHelper =>
      'Een nieuwe privésleutel voor de repeater: een hexadecimale string van 128 tekens.';

  @override
  String get repeater_generatePrvKey => 'Willekeurig sleutelpaar genereren';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Zoeken naar sleutelpaar onderbreken';

  @override
  String get repeater_pubKey => 'Openbare sleutel';

  @override
  String get repeater_pubKeyHelper =>
      'Dit is de openbare sleutel die bij de gegenereerde privésleutel hoort. Je kunt deze niet direct instellen.';

  @override
  String get repeater_pubKeyPrefix => 'Gewenst prefix';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Zoek een openbare sleutel die begint met deze hexadecimale cijfers. Verwacht aantal pogingen: $tries.';
  }

  @override
  String get repeater_txDelay => 'Flood-TX-vertraging';

  @override
  String get repeater_txDelayHelper =>
      'Tussenruimte bij het herzenden van flood-verkeer, als veelvoud van de zendtijd van het pakket (0-2, standaard 0,5). Hoger = minder botsingen maar tragere aflevering.';

  @override
  String get repeater_directTxDelay => 'Direct-TX-vertraging';

  @override
  String get repeater_directTxDelayHelper =>
      'Tussenruimte bij het herzenden van direct (niet-flood) verkeer, als veelvoud van de zendtijd van het pakket (0-2, standaard 0,3).';

  @override
  String get repeater_intThresh => 'Grenswaarde voor interferentie';

  @override
  String get repeater_intThreshHelper =>
      'Drempel die aan de ruisvloerkalibratie van de radio wordt doorgegeven, zodat interferentie boven dit niveau wordt geweigerd. 0 schakelt dit uit — verhoog alleen als je RX-fouten ziet in een drukke band.';

  @override
  String get repeater_agcResetInterval => 'AGC-resetinterval';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Hoe vaak de automatische versterkingsregeling (AGC) van de radio wordt gereset om te herstellen van een vastgelopen versterking. In seconden, naar beneden afgerond op een veelvoud van 4. 0 schakelt periodieke resets uit.';

  @override
  String get repeater_actionsTitle => 'Acties';

  @override
  String get repeater_sendAdvert => 'Verzend flood-advert';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Zend een flood-advert uit via het netwerk.';

  @override
  String get repeater_sendAdvertZeroHop => 'Zero-hop-advert verzenden';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Zend een advert over één hop uit (geen doorgifte)';

  @override
  String get repeater_clockSync => 'Synchroniseer klok nu';

  @override
  String get repeater_clockSyncSubtitle =>
      'Stuur de tijd van je telefoon naar de repeater';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action is gelukt';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action mislukt: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Instellingen opgeslagen — herstart de repeater om ze toe te passen';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Sommige instellingen zijn mislukt: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Fout bij het opslaan van de instellingen: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Radio-instellingen vernieuwen';

  @override
  String get repeater_refreshPrivacyMode => 'Privacymodus vernieuwen';

  @override
  String get repeater_refreshAll => 'Alles vernieuwen';

  @override
  String get repeater_settingsNotLoaded =>
      'De instellingen van deze repeater zijn nog niet geladen.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Sommige instellingen konden niet worden geladen. Gebruik de vernieuwknoppen om het opnieuw te proberen.';

  @override
  String repeater_refreshed(String label) {
    return '$label is vernieuwd';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Fout bij het vernieuwen van $label';
  }

  @override
  String get repeater_cliTitle => 'Repeater-CLI';

  @override
  String get repeater_debugNextCommand => 'Debug Volgende Commando';

  @override
  String get repeater_commandHelp => 'Commandohulp';

  @override
  String get repeater_clearHistory => 'Geschiedenis Verwijderen';

  @override
  String get repeater_noCommandsSent => 'Nog geen commando\'s verzonden.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Typ een opdracht hieronder of gebruik snelle commando\'s';

  @override
  String get repeater_enterCommandHint => 'Voer commando in...';

  @override
  String get repeater_previousCommand => 'Vorige opdracht';

  @override
  String get repeater_nextCommand => 'Volgende opdracht';

  @override
  String get repeater_enterCommandFirst => 'Voer eerst een commando in';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI Commando Frame';

  @override
  String repeater_cliCommandError(String error) {
    return 'Fout: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Naam opvragen';

  @override
  String get repeater_cliQuickGetRadio => 'Radio-instellingen opvragen';

  @override
  String get repeater_cliQuickGetTx => 'TX opvragen';

  @override
  String get repeater_cliQuickNeighbors => 'Buren';

  @override
  String get repeater_cliQuickVersion => 'Versie';

  @override
  String get repeater_cliQuickAdvertise => 'Advert';

  @override
  String get repeater_cliQuickClock => 'Klok';

  @override
  String get repeater_cliQuickClockSync => 'Kloksynchronisatie';

  @override
  String get repeater_cliQuickDiscovery => 'Ontdek Buren';

  @override
  String get repeater_cliHelpAdvert => 'Advert uitzenden';

  @override
  String get repeater_cliHelpReboot =>
      'Herstart het apparaat. (let op, je krijgt mogelijk een \'Timeout\', wat normaal is)';

  @override
  String get repeater_cliHelpClock =>
      'Toont de huidige tijd volgens de klok van het apparaat.';

  @override
  String get repeater_cliHelpPassword =>
      'Stelt een nieuw beheerderswachtwoord in voor het apparaat.';

  @override
  String get repeater_cliHelpVersion =>
      'Toont de apparaatversie en firmware-bouwdatum.';

  @override
  String get repeater_cliHelpClearStats =>
      'Reset verschillende statistiek-tellers naar nul.';

  @override
  String get repeater_cliHelpSetAf => 'Stelt de airtime-factor in.';

  @override
  String get repeater_cliHelpSetTx =>
      'Stelt het LoRa-zendvermogen in dBm in. (herstart om toe te passen)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Activeert of deactiveert de repeater rol van deze node.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Roomserver) Indien \'on\' is inloggen met een leeg wachtwoord toegestaan, maar kan er niet in de room gepost worden. (alleen lezen)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Stelt het maximale aantal hops van een inkomend floodpakket in (indien >= max, wordt het pakket niet doorgestuurd)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Stelt de Interferentiewaarde (in dB) in. Standaardwaarde is 14. Stel in op 0 om het detecteren van kanaalinterferentie uit te schakelen.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Stelt het interval in om de Auto Gain Controller te resetten. Stel in op 0 om dit uit te schakelen.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Schakelt de functie \'double ACKs\' in of uit.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Stelt het timerinterval in minuten in om een lokaal (zero-hop) advertpakket te versturen. Stel in op 0 om uit te schakelen.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Stelt het timerinterval in uren in om een flood-advertpakket te versturen. Stel in op 0 om dit uit te schakelen.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Stelt het gastwachtwoord in of werkt het bij. (bij repeaters kunnen gastlogins het verzoek \"Get Stats\" versturen)';

  @override
  String get repeater_cliHelpSetName => 'Stelt de advert-naam in.';

  @override
  String get repeater_cliHelpSetLat =>
      'Stelt de breedtegraad voor de advert-kaart in. (decimale graden)';

  @override
  String get repeater_cliHelpSetLon =>
      'Stelt de lengtegraad voor de advert-kaart in. (decimale graden)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Stelt volledig nieuwe radio parameters in en slaat deze op in de instellingen. Vereist een \"reboot\" commando om toe te passen.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Stelt (experimenteel) de basis in (moet > 1 zijn voor effect) voor een lichte vertraging van ontvangen pakketten, op basis van signaalsterkte/score. Stel in op 0 om uit te schakelen.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Stelt een factor in die wordt vermenigvuldigd met de zendtijd van een flood-pakket en met een willekeurig slotsysteem, om het doorsturen te vertragen (om de kans op botsingen te verkleinen).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Vergelijkbaar met txdelay, maar voor het toepassen van een willekeurige vertraging bij het doorsturen van pakketten in directe modus.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Brug in-/uitschakelen.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Stel de vertraging in voordat pakketten opnieuw worden verzonden.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Kies of de brug ontvangen pakketten of verzonden pakketten opnieuw moet versturen.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Stel de seriële link baudrate in voor rs232 bruggen.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Stel het brug-geheim in voor ESP-NOW-bruggen.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Stelt een aangepaste factor in om de gerapporteerde batterijspanning aan te passen (alleen ondersteund op bepaalde boards).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Stelt tijdelijke radio parameters in voor het opgegeven aantal minuten, en keert daarna terug naar de originele radio parameters. (wordt niet opgeslagen in de voorkeuren).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Wijzigt de ACL. Verwijdert de overeenkomende entry (op pubkey-prefix) als \"permissions\" nul is. Voegt een nieuwe entry toe als pubkey-hex de volledige lengte heeft en nog niet in de ACL staat. Werkt de entry bij op overeenkomend pubkey-prefix. Rechtenbits verschillen per firmwarerol, maar de laagste 2 bits zijn: 0 (Gast), 1 (Alleen lezen), 2 (Lezen/schrijven), 3 (Admin)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Toont het brugtype: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Start pakketlogging naar het bestandssysteem.';

  @override
  String get repeater_cliHelpLogStop =>
      'Stoppen met het loggen van pakketten naar het bestandssysteem.';

  @override
  String get repeater_cliHelpLogErase =>
      'Verwijdert de pakketlogs uit het bestandssysteem.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Toont een lijst met andere repeater-nodes die via zero-hop-adverts zijn gehoord. Elke regel is id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Verwijdert de eerste overeenkomende vermelding (via pubkey prefix (hex)) uit de lijst van buren.';

  @override
  String get repeater_cliHelpRegion =>
      '(Alleen serieel) Lijst alle gedefinieerde regio\'s en huidige floodrechten.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'LET OP: dit is een speciale multi-command-aanroep. Elk volgend commando is een regionaam (ingesprongen met spaties om de bovenliggende hiërarchie aan te geven, met minimaal één spatie). Beëindigd door een lege regel/commando te sturen.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Zoekt naar een regio met het opgegeven naamprefix (of \"*\" voor de globale scope). Antwoordt met \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Voegt of wijzigt een regio-definitie met de gegeven naam.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Verwijdert een regio-definitie met de gegeven naam. (moet exact overeenkomen en geen kindregio\'s hebben)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Stelt de \'F\'lood-toestemming in voor de opgegeven regio. (\'*\' voor de globale/oude scope)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Verwijdert de \'F\'lood-toestemming voor de gegeven regio. (LET OP: op dit moment niet aanbevolen om dit op de globale/oude scope te gebruiken!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Antwoordt met de huidige \'thuis\'-regio. (Nog nergens toegepast, gereserveerd voor de toekomst)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Stelt de \'thuis\'-regio in.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Slaat de regiolijst/-kaart op in de opslag.';

  @override
  String get repeater_cliHelpGps =>
      'Geeft de status van de GPS. Wanneer de GPS uit staat, antwoordt het alleen met \"uit\", als het aan staat, antwoordt het met \"aan\", status, fix, sat count.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Schakelt de GPS in of uit.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synchroniseert de nodetijd met de GPS-klok.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Stel de positie van de node vast als GPS-coördinaten en sla de voorkeuren op.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Geeft de locatie advert-configuratie van de node:\n- none: locatie niet in adverts opnemen\n- share: gps locatie delen (van SensorManager)\n- prefs: locatie adverteren die in de voorkeuren is opgeslagen';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Stelt advert locatie configuratie in.';

  @override
  String get repeater_commandsListTitle => 'Commandolijst';

  @override
  String get repeater_commandsListNote =>
      'LET OP: voor de verschillende \"set ...\" commando\'s is er ook een \"get ...\" commando.';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Ongeldige frequentie (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 tot 30 dBm';

  @override
  String get repeater_recvErrors => 'Ontvangstfouten';

  @override
  String get room_postsStored => 'Opgeslagen posts';

  @override
  String get room_postsPushed => 'Verzonden posts';

  @override
  String get repeater_cliRegionLoadActive =>
      'Regio-laadmodus: verstuur per regel één regionaam, ingesprongen met spaties onder de bovenliggende regio (voeg F toe na de naam om flood toe te staan). Regels krijgen geen antwoord. Verstuur een lege regel om te voltooien en dan \"region save\" om het resultaat te bewaren.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Regioregel, of leeg om te voltooien';

  @override
  String get repeater_cliRegionLoadEnd => '(einde van regio-laadmodus)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definieert een keten van regio\'s in één commando: elke naam wordt onder de vorige toegevoegd; \"name,parent\" voegt de naam toe en gaat dan verder onder de opgegeven bovenliggende regio. Antwoordt met de regiolijst.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Stelt het maximale aantal hops in voor het doorsturen van flood-pakketten zonder regio-scope (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Stelt het maximale aantal hops in voor het doorsturen van flood-adverts (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Toont het maximale aantal hops voor flood-pakketten zonder regio-scope.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Toont het maximale aantal hops voor flood-adverts.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Schakelt de RX-versterking (LNA) van de LoRa-frontendmodule. Boards zonder deze module antwoorden met \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Schakelt de TX-versterking (PA) van de LoRa-frontendmodule. Boards zonder deze module antwoorden met \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Toont of de RX-versterking van de LoRa-frontendmodule aan staat.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Toont of de TX-versterking van de LoRa-frontendmodule aan staat.';

  @override
  String get repeater_bridgeNote =>
      'Alleen beschikbaar op firmware die met een brug (RS232 of ESP-NOW) is gebouwd.';

  @override
  String get repeater_general => 'Algemeen';

  @override
  String get repeater_settingsCategory => 'Instellingen';

  @override
  String get repeater_bridge => 'Brug';

  @override
  String get repeater_logging => 'Loggen';

  @override
  String get repeater_neighborsRepeaterOnly => 'Buren (Alleen repeaters)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Regiobeheer (Alleen Repeater)';

  @override
  String get repeater_regionNote =>
      'Regio-commando\'s zijn geïntroduceerd om regio-definities en permissies te beheren.';

  @override
  String get repeater_gpsManagement => 'Beheer GPS';

  @override
  String get repeater_gpsNote =>
      'Het gps-commando is geïntroduceerd om locatiegerelateerde zaken te beheren.';

  @override
  String get repeater_getCategory => 'Waarden verkrijgen';

  @override
  String get repeater_powerMgmt => 'Energiebeheer';

  @override
  String get repeater_sensors => 'Sensoren';

  @override
  String get repeater_cliHelpPowerOff =>
      'Zorgt ervoor dat het apparaat wordt uitgeschakeld. (geen reactie verwacht)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Stelt de klok terug naar een bekende tijd en start het apparaat opnieuw op.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Verstuurt een advert die alleen naar directe buren wordt gericht (geen tussenliggende stops).';

  @override
  String get repeater_cliHelpStartOta =>
      'Start een firmware-update via de lucht op ondersteunde boards.';

  @override
  String get repeater_cliHelpTime =>
      'Stelt de klok van het apparaat in op de gegeven Unix-tijd (aantal seconden vanaf de Unix-epoch). De klok kan niet teruggedraaid worden.';

  @override
  String get repeater_cliHelpBoard =>
      'Geeft de fabrikant van het bord en/of de hardware-identificatie weer.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Stuurt een verzoek om buren in de buurt te ontdekken. (Alleen van toepassing op een repeater)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Geeft aan of de energiebesparingsmodus is ingeschakeld of uitgeschakeld.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Activeert of deactiveert de energiebesparingsmodus (indien ondersteund).';

  @override
  String get repeater_cliHelpErase =>
      '(Alleen serieel) Formateert het bestandssysteem van het apparaat. Verwijdert alle instellingen en contacten.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Stelt de maximaal toegestane zend-duty-cycle in als percentage (1-100). Past intern de airtime-factor aan.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Vervangt de privésleutel van de apparaatidentiteit. Herstart vereist om toe te passen. Genereert een nieuwe openbare sleutel.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Alleen voor SX126x-chips) Schakelt de versterkte RX-gain in om de gevoeligheid te verbeteren bij een hoger stroomverbruik.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Definieert de string met contactgegevens van de eigenaar, die in de adverts wordt opgenomen. Gebruik \'|\' voor nieuwe regels.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Stelt de node-ID-grootte in die in de adverts van deze repeater wordt gebruikt: 0 = 1 byte (tot 64 hops), 1 = 2 bytes (tot 32 hops), 2 = 3 bytes (tot 21 hops). 3 is gereserveerd. Heeft geen invloed op welke groottes worden doorgestuurd. Vereist firmware v1.14+.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Stelt de gevoeligheid voor het detecteren van een lus in de routing in: uit, minimaal, matig of strikt.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Alleen serieel) Stelt snel alleen de frequentie in. Herstart vereist. Gebruik bij voorkeur \"set radio\" voor alle radioparameters.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Alleen voor ESPNow-brug) Stelt het WiFi-kanaal (1-14) in dat door de brug wordt gebruikt.';

  @override
  String get repeater_cliHelpGetName => 'Toont de ingestelde nodenaam.';

  @override
  String get repeater_cliHelpGetRole =>
      'Toont de firmwarerol (Repeater, Room Server, enz.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Toont de openbare sleutel van het apparaat.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Alleen serieel) Toont de private sleutel van het apparaat. Behandel dit als een geheim.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Geeft aan of het doorsturen van pakketten (als repeater) is ingeschakeld of uitgeschakeld.';

  @override
  String get repeater_cliHelpGetTx => 'Toont het huidige zendvermogen in dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Toont de geconfigureerde frequentie in MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Toont alle radioparameters: frequentie, bandbreedte, spreadingfactor, coding rate.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Alleen SX126x) Toont de status van de verhoogde RX-versterking.';

  @override
  String get repeater_cliHelpGetAf => 'Toont de huidige airtime-factor.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Toont de huidige toegestane duty cycle als een percentage.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Toont de drempelwaarde voor kanaalinterferentie in dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Geeft het interval in seconden aan voor het resetten van de AGC (Automatic Gain Control).';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Geeft aan of de modus \"dubbele bevestiging\" is ingeschakeld (1) of uitgeschakeld (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Toont of alleen-lezen toegang voor gasten is toegestaan.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Geeft de duur van het lokale advert-interval in minuten aan.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Geeft de duur van het flood-advert-interval in uren aan.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Toont het ingestelde gastwachtwoord.';

  @override
  String get repeater_cliHelpGetLat => 'Toont de ingestelde breedtegraad.';

  @override
  String get repeater_cliHelpGetLon => 'Toont de ingestelde lengtegraad.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Toont de basiswaarde van de rx-vertraging.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Geeft de factor weer die de vertraging in de flood-modus bepaalt.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Geeft de factor voor de vertraging in de directe modus weer.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Toont het maximale aantal hops voor flood-pakketten.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Toont de string met contactgegevens van de eigenaar.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Toont de node-ID-groottemodus die in adverts wordt gebruikt (0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Geeft de gevoeligheid voor het detecteren van lusvorming weer.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Alleen serieel) Geeft de toegangscontroles weer op een repeater.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Geeft aan of de brug is ingeschakeld.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Geeft de vertraging van de brug in milliseconden weer.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Toont of de brug RX- of TX-pakketten logt.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Alleen RS232-brug) Toont de baud-snelheid van de brug.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Alleen voor ESPNow-brug) Toont het WiFi-kanaal van de brug.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Alleen ESP-NOW-brug) Toont het gedeelde geheim van de brug.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Alleen voor NRF52) Toont de versie van de bootloader.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Toont de ADC-vermenigvuldiging (schalen van de batterijspanning).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Meldt of het board ondersteuning heeft voor energiebeheer.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Geeft de huidige stroombron aan: extern of batterij.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Geeft de meest recente redenen voor het opnieuw opstarten en afsluiten weer.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Geeft de batterijspanning in mV weer, direct na het opstarten.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Leest een aangepaste sensorinstelling op sleutel.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Schrijft een aangepaste sensorinstelling.';

  @override
  String get repeater_cliHelpSensorList =>
      'Toont alle aangepaste sensorinstellingen, gepagineerd vanaf een optionele startindex.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Toont het huidige standaard regio-bereik.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Stelt de standaard regio-omvang in. Gebruik \"<null>\" om deze te resetten.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Geeft een lijst van regio\'s die flood-verkeer toestaan.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Geeft een lijst van regio\'s die flood-verkeer verbieden.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Alleen serieel) Toont statistieken op pakketniveau.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Alleen serieel) Toont radio-statistieken.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Alleen serieel) Toont de belangrijkste firmware-statistieken.';

  @override
  String get telemetry_receivedData => 'Ontvangen Telemetriedata';

  @override
  String get telemetry_requestTimeout => 'Time-out bij telemetrieverzoek.';

  @override
  String get telemetry_noData => 'Geen telemetriedata beschikbaar.';

  @override
  String get telemetryProfile_title => 'Telemetrielabels';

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
      'Firmware nog niet uitgelezen. Dat gebeurt na een admin-login.';

  @override
  String get telemetryProfile_automatic => 'Automatisch';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Past bij deze firmware: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Geen profiel past bij deze firmware';

  @override
  String get telemetryProfile_none => 'Geen';

  @override
  String get telemetryProfile_noneSubtitle => 'Gewone kanaallabels';

  @override
  String get telemetryProfile_empty =>
      'Nog geen labelprofielen: open een bestand of plak JSON';

  @override
  String get telemetryProfile_importFile => 'Bestand openen';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Importeren mislukt: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Bestand opslaan';

  @override
  String telemetryProfile_saved(String file) {
    return '$file opgeslagen';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Opslaan mislukt: $error';
  }

  @override
  String get telemetryProfile_import => 'JSON plakken';

  @override
  String get telemetryProfile_importHint =>
      'Plak een profiel met telemetrielabels (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return '$name geïmporteerd';
  }

  @override
  String get telemetryProfile_export => 'JSON kopiëren';

  @override
  String telemetryProfile_exported(String name) {
    return '$name gekopieerd als JSON';
  }

  @override
  String get telemetryProfile_importedTag => 'Geïmporteerd';

  @override
  String get telemetryProfile_remove => 'Geïmporteerd profiel verwijderen';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (sensor stuurde $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanaal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batterij';

  @override
  String get telemetry_voltageLabel => 'Spanning';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU-temperatuur';

  @override
  String get telemetry_temperatureLabel => 'Temperatuur';

  @override
  String get telemetry_currentLabel => 'Stroom';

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
  String get telemetry_digitalInputLabel => 'Digitale ingang';

  @override
  String get telemetry_digitalOutputLabel => 'Digitale uitgang';

  @override
  String get telemetry_analogInputLabel => 'Analoge ingang';

  @override
  String get telemetry_analogOutputLabel => 'Analoge uitgang';

  @override
  String get telemetry_genericLabel => 'Algemene sensor';

  @override
  String get telemetry_luminosityLabel => 'Lichtsterkte';

  @override
  String get telemetry_presenceLabel => 'Aanwezigheid';

  @override
  String get telemetry_humidityLabel => 'Luchtvochtigheid';

  @override
  String get telemetry_accelerometerLabel => 'Versnellingsmeter';

  @override
  String get telemetry_pressureLabel => 'Druk';

  @override
  String get telemetry_altitudeLabel => 'Hoogte';

  @override
  String get telemetry_frequencyLabel => 'Frequentie';

  @override
  String get telemetry_percentageLabel => 'Percentage';

  @override
  String get telemetry_concentrationLabel => 'Concentratie';

  @override
  String get telemetry_powerLabel => 'Vermogen';

  @override
  String get telemetry_distanceLabel => 'Afstand';

  @override
  String get telemetry_energyLabel => 'Energie';

  @override
  String get telemetry_directionLabel => 'Richting';

  @override
  String get telemetry_timeLabel => 'Tijd';

  @override
  String get telemetry_gyrometerLabel => 'Gyrometer';

  @override
  String get telemetry_colourLabel => 'Kleur';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Schakelaar';

  @override
  String get telemetry_polylineLabel => 'Polylijn';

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
  String get telemetry_error => 'Kan gegevens niet ophalen';

  @override
  String get neighbors_receivedData => 'Ontvangen burengegevens';

  @override
  String get neighbors_requestTimedOut => 'Time-out bij burenverzoek.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Fout bij het laden van buren: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Buren van repeaters';

  @override
  String get neighbors_noData => 'Geen gegevens van buren beschikbaar.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Onbekende $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Gehoord: $time geleden';
  }

  @override
  String get neighbors_tabList => 'Lijst';

  @override
  String get neighbors_tabMap => 'Kaart';

  @override
  String get neighbors_discoverTooltip => 'Ontdekkingsverzoek verzenden';

  @override
  String get neighbors_discoverySent =>
      'Ontdekkingsverzoek naar de repeater verzonden.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Ontdekken mislukt: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Alle buren wissen';

  @override
  String get neighbors_eraseConfirm =>
      'Hiermee worden alle buren van de repeater verwijderd. Ze verschijnen weer zodra adverts worden ontvangen.';

  @override
  String get neighbors_erased => 'Alle buren gewist.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Buren wissen mislukt: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$fetched van $total opgehaald';
  }

  @override
  String get neighbors_retryRemaining => 'Rest opnieuw proberen';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Geen enkele buur heeft een locatie om op de kaart te tonen.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '$count buren zonder locatie verborgen.';
  }

  @override
  String get channelPath_title => 'Pakketpad';

  @override
  String get channelPath_viewMap => 'Kaart bekijken';

  @override
  String get channelPath_otherObservedPaths => 'Overige Waargenomen Paden';

  @override
  String get channelPath_repeaterHops => 'Repeater-hops';

  @override
  String get channelPath_noHopDetails =>
      'Voor dit pakket zijn geen hopdetails beschikbaar.';

  @override
  String get channelPath_tooLongForRoute =>
      'Dit bericht was te lang, waardoor de radio het pad niet kon doorgeven.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Repeaterlocaties laden van de online kaart...';

  @override
  String get channelPath_messageDetails => 'Details Bericht';

  @override
  String get channelPath_senderLabel => 'Afzender';

  @override
  String get channelPath_timeLabel => 'Tijd';

  @override
  String get channelPath_repeatsLabel => 'Herhalingen';

  @override
  String channelPath_pathLabel(int index) {
    return 'Pad $index';
  }

  @override
  String get channelPath_observedLabel => 'Waargenomen';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Waargenomen pad $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Geen locatiegegevens';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Onbekend';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Direct';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 van $total hops';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed van $total hops';
  }

  @override
  String get channelPath_mapTitle => 'Padkaart';

  @override
  String get channelPath_noRepeaterLocations =>
      'Geen repeaterlocaties beschikbaar voor dit pad.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Pad $index (primair)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Pad';

  @override
  String get channelPath_observedPathHeader => 'Waargenomen Pad';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Geen details beschikbaar voor dit pakket.';

  @override
  String get channelPath_unknownRepeater => 'Onbekende repeater';

  @override
  String get community_title => 'Community';

  @override
  String get community_create => 'Community aanmaken';

  @override
  String get community_createDesc =>
      'Maak een nieuwe community en deel deze via QR-code.';

  @override
  String get community_join => 'Deelnemen';

  @override
  String get community_joinTitle => 'Deelnemen aan community';

  @override
  String community_joinConfirmation(String name) {
    return 'Wil je je aansluiten bij de community \"$name\"?';
  }

  @override
  String get community_scanQr => 'Community-QR scannen';

  @override
  String get community_scanInstructions =>
      'Richt de camera op een community-QR-code';

  @override
  String get community_showQr => 'Toon QR-code';

  @override
  String get community_publicChannel => 'Community openbaar';

  @override
  String get community_hashtagChannel => 'Community-hashtag';

  @override
  String get community_name => 'Communitynaam';

  @override
  String get community_enterName => 'Voer de communitynaam in';

  @override
  String community_created(String name) {
    return 'Community \"$name\" aangemaakt';
  }

  @override
  String community_joined(String name) {
    return 'Deelgenomen aan community \"$name\"';
  }

  @override
  String get community_qrTitle => 'Community delen';

  @override
  String community_qrInstructions(String name) {
    return 'Scan deze QR-code om deel te nemen aan \"$name\"';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Community hashtag-kanalen zijn alleen toegankelijk voor leden van de community';

  @override
  String get community_invalidQrCode => 'Ongeldige community QR-code';

  @override
  String get community_alreadyMember => 'Al lid';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Je bent al lid van \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Openbaar communitykanaal toevoegen';

  @override
  String get community_addPublicChannelHint =>
      'Voeg automatisch het openbare kanaal van deze community toe';

  @override
  String get community_noCommunities => 'Nog geen communities';

  @override
  String get community_scanOrCreate =>
      'Scan een QR-code of maak een community aan om te beginnen';

  @override
  String get community_manageCommunities => 'Communities beheren';

  @override
  String get community_delete => 'Community verlaten';

  @override
  String community_deleteConfirm(String name) {
    return '\"$name\" verlaten?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Dit verwijdert ook $count kanaal/kanalen en hun berichten.';
  }

  @override
  String community_deleted(String name) {
    return 'Community \"$name\" verlaten';
  }

  @override
  String get community_regenerateSecret => 'Geheim opnieuw genereren';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'De geheime sleutel voor \"$name\" opnieuw genereren? Alle leden moeten de nieuwe QR-code scannen om te blijven communiceren.';
  }

  @override
  String get community_regenerate => 'Opnieuw genereren';

  @override
  String community_secretRegenerated(String name) {
    return 'Geheim opnieuw gegenereerd voor \"$name\"';
  }

  @override
  String get community_updateSecret => 'Geheim bijwerken';

  @override
  String community_secretUpdated(String name) {
    return 'Geheim gewijzigd voor \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scan de nieuwe QR-code om het geheim voor \"$name\" bij te werken';
  }

  @override
  String get community_addHashtagChannel => 'Voeg Community Hashtag toe';

  @override
  String get community_addHashtagChannelDesc =>
      'Voeg een hashtag-kanaal toe aan deze community';

  @override
  String get community_selectCommunity => 'Community selecteren';

  @override
  String get community_regularHashtag => 'Gewone Hashtag';

  @override
  String get community_regularHashtagDesc =>
      'Open hashtag (iedereen kan deelnemen)';

  @override
  String get community_communityHashtag => 'Community-hashtag';

  @override
  String get community_communityHashtagDesc =>
      'Alleen zichtbaar voor leden van de community';

  @override
  String community_forCommunity(String name) {
    return 'Voor $name';
  }

  @override
  String get listFilter_tooltip => 'Filteren en sorteren';

  @override
  String get listFilter_sortBy => 'Sorteren op';

  @override
  String get listFilter_latestMessages => 'Recente berichten';

  @override
  String get listFilter_heardRecently => 'Recent gehoord';

  @override
  String get listFilter_az => 'Alfabetisch';

  @override
  String get listFilter_filters => 'Filters';

  @override
  String get listFilter_all => 'Alles';

  @override
  String get listFilter_favorites => 'Favorieten';

  @override
  String get listFilter_addToFavorites => 'Toevoegen aan favorieten';

  @override
  String get listFilter_removeFromFavorites => 'Verwijderen uit favorieten';

  @override
  String get listFilter_users => 'Gebruikers';

  @override
  String get listFilter_repeaters => 'Repeaters';

  @override
  String get listFilter_roomServers => 'Roomservers';

  @override
  String get listFilter_unreadOnly => 'Alleen ongelezen';

  @override
  String get listFilter_newGroup => 'Nieuwe groep';

  @override
  String get pathTrace_you => 'Jij';

  @override
  String get pathTrace_failed => 'Padtrace mislukt.';

  @override
  String get pathTrace_notAvailable => 'Padtrace niet beschikbaar.';

  @override
  String get pathTrace_refreshTooltip => 'Padtrace vernieuwen.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Van een of meer hops ontbreekt de locatie!';

  @override
  String get pathTrace_clearTooltip => 'Pad wissen.';

  @override
  String get losSelectStartEnd => 'Selecteer begin- en eindnode voor LOS.';

  @override
  String losRunFailed(String error) {
    return 'Zichtlijncontrole mislukt: $error';
  }

  @override
  String get losClearAllPoints => 'Wis alle punten';

  @override
  String get losRunToViewElevationProfile =>
      'Voer LOS uit om het hoogteprofiel te bekijken';

  @override
  String get losMenuTitle => 'LOS-menu';

  @override
  String get losMenuSubtitle =>
      'Tik op nodes of druk lang op de kaart voor aangepaste punten';

  @override
  String get losShowDisplayNodes => 'Weergavenodes tonen';

  @override
  String get losCustomPoints => 'Aangepaste punten';

  @override
  String losCustomPointLabel(int index) {
    return 'Aangepast $index';
  }

  @override
  String get losPointA => 'Punt A';

  @override
  String get losPointB => 'Punt B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenne A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenne B: $value $unit';
  }

  @override
  String get losRun => 'Voer LOS uit';

  @override
  String get losNoElevationData => 'Geen hoogtegegevens';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, vrije LOS, min. vrije ruimte $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, geblokkeerd door $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: controleren...';

  @override
  String get losStatusNoData => 'LOS: geen gegevens';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total vrij, $blocked geblokkeerd, $unknown onbekend';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Hoogtegegevens niet beschikbaar voor een of meer meetpunten.';

  @override
  String get losErrorInvalidInput =>
      'Ongeldige punten/hoogtegegevens voor LOS-berekening.';

  @override
  String get losRenameCustomPoint => 'Hernoem aangepast punt';

  @override
  String get losPointName => 'Puntnaam';

  @override
  String get losShowPanelTooltip => 'Toon LOS-paneel';

  @override
  String get losHidePanelTooltip => 'LOS-paneel verbergen';

  @override
  String get losElevationAttribution =>
      'Hoogtegegevens: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Radiohorizon';

  @override
  String get losLegendLosBeam => 'Zichtlijn';

  @override
  String get losLegendTerrain => 'Terrein';

  @override
  String get losBlockedSpotsTitle => 'Geblokkeerde punten';

  @override
  String get losBlockedSpotsHint =>
      'Tik op een geblokkeerd punt om het op de kaart te markeren.';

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
  String get losSelectedObstructionTitle => 'Geselecteerd obstakel';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Geblokkeerd door $obstruction $heightUnit, $distanceFromA van A en $distanceFromB van B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frequentie';

  @override
  String get losFrequencyInfoTooltip => 'Bekijk details van de berekening';

  @override
  String get losFrequencyDialogTitle => 'Berekening van de radiohorizon';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Beginnend met k=$baselineK bij $baselineFreq MHz, wordt bij de berekening de k-factor aangepast voor de huidige $frequencyMHz MHz-band, die de gebogen radiohorizonkap definieert.';
  }

  @override
  String get contacts_pathTrace => 'Padtrace';

  @override
  String get contacts_ping => 'Pingen';

  @override
  String get contacts_repeaterPathTrace => 'Pad traceren naar repeater';

  @override
  String get contacts_repeaterPing => 'Ping repeater';

  @override
  String get contacts_roomPathTrace => 'Padtrace naar roomserver';

  @override
  String get contacts_roomPing => 'Ping roomserver';

  @override
  String get contacts_chatTraceRoute => 'Route traceren';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Route traceren naar $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Klembord is leeg.';

  @override
  String get contacts_clipboardReadFailed =>
      'Kan het klembord niet lezen. Sta toegang tot het klembord toe in de browser en probeer het opnieuw.';

  @override
  String get contacts_invalidAdvertFormat => 'Ongeldige contactgegevens';

  @override
  String get contacts_contactImported => 'Contact is geïmporteerd.';

  @override
  String get contacts_contactImportFailed =>
      'Contact kon niet geïmporteerd worden.';

  @override
  String get discoveredContacts_export => 'Ontdekte contacten exporteren';

  @override
  String get discoveredContacts_import => 'Ontdekte contacten importeren';

  @override
  String discoveredContacts_exported(String path) {
    return 'Ontdekte contacten geëxporteerd naar $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Exporteren van ontdekte contacten mislukt: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count ontdekte contacten geïmporteerd.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Geen contacten gevonden in het importbestand.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return '$imported ontdekte contacten geïmporteerd. $skipped al bekende en $invalid onleesbare items overgeslagen.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Het bestand is geen export van ontdekte contacten.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Het importbestand is te groot (maximaal $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Importeren van ontdekte contacten mislukt: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero-hop-advert';

  @override
  String get contacts_floodAdvert => 'Flood-advert';

  @override
  String get contacts_copyAdvertToClipboard => 'Advert naar klembord kopiëren';

  @override
  String get contacts_addContactFromClipboard =>
      'Contact uit klembord toevoegen';

  @override
  String get contacts_scanQrCode => 'QR-code scannen';

  @override
  String get contacts_scanQrInstructions =>
      'Richt de camera op een QR-code van een MeshCore-contact';

  @override
  String get contacts_qrFromGallery => 'QR scannen uit galerij';

  @override
  String get contacts_noQrCodeFound =>
      'Geen QR-code gevonden in de geselecteerde afbeelding.';

  @override
  String get contacts_qrGalleryFailed => 'Kon de galerij niet openen.';

  @override
  String get contacts_ShareContact => 'Contact naar klembord kopiëren';

  @override
  String get contacts_ShareContactZeroHop => 'Contact delen via advert';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Contact verzonden via advert';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Contact verzenden mislukt.';

  @override
  String get contacts_contactAdvertCopied => 'Advert gekopieerd naar klembord.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopiëren van advert naar klembord is mislukt.';

  @override
  String get notification_activityTitle => 'MeshCore Activiteit';

  @override
  String get notification_lowBatteryTitle => 'Batterij bijna leeg';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Batterij van $deviceName staat op $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'berichten',
      one: 'bericht',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kanaalberichten',
      one: 'kanaalbericht',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nieuwe nodes',
      one: 'nieuwe node',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nieuw $contactType ontdekt';
  }

  @override
  String get notification_receivedNewMessage => 'Nieuw bericht ontvangen';

  @override
  String get notification_sharedLocation => 'Locatie gedeeld';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Locatie gedeeld: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reageerde $emoji';
  }

  @override
  String get notification_sentGif => 'GIF verstuurd';

  @override
  String get notification_sentImage => 'Afbeelding verstuurd';

  @override
  String get notification_actionReply => 'Reageren';

  @override
  String get notification_actionMarkRead => 'Markeer als gelezen';

  @override
  String get notification_actionMuteChannel => 'Kanaal dempen';

  @override
  String get notification_replyHint => 'Bericht';

  @override
  String get notification_you => 'Jij';

  @override
  String get notification_replyFailedTitle => 'Antwoord niet verzonden';

  @override
  String get notification_replyNotConnected =>
      'Niet verbonden met een radio. Maak opnieuw verbinding in MeshCore Open en verzend je antwoord opnieuw.';

  @override
  String get notification_replyTooLong =>
      'Je antwoord is te lang om vanuit een melding te verzenden. Verzend het vanuit MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Dit gesprek staat niet meer op de verbonden radio.';

  @override
  String get notification_replySendFailed =>
      'Je antwoord is mogelijk niet verzonden. Controleer dit in MeshCore Open en probeer het opnieuw.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open is niet actief. Open de app en verzend je antwoord opnieuw.';

  @override
  String get export_messagesTitle => 'Berichten';

  @override
  String get export_messagesDescription =>
      'Berichten met een bladwijzer, opgeslagen als Markdown-bestand.';

  @override
  String get export_locationsTitle => 'Contactlocaties';

  @override
  String get export_locationsDescription =>
      'Contacten met een bekende locatie, opgeslagen als GPX-bestand voor kaartapps.';

  @override
  String get settings_exportBookmarks => 'Bladwijzers';

  @override
  String get settings_exportBookmarksSuccess => 'Bladwijzers geëxporteerd.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Geen bladwijzers om te exporteren.';

  @override
  String get settings_gpxExportRepeaters => 'Repeaters en rooms';

  @override
  String get settings_gpxExportContacts => 'Gebruikers / Companions';

  @override
  String get settings_gpxExportAll => 'Alle contacten';

  @override
  String get settings_gpxExportSuccess => 'GPX-bestand succesvol geëxporteerd.';

  @override
  String get settings_gpxExportNoContacts => 'Geen contacten om te exporteren.';

  @override
  String get settings_gpxExportError => 'Er was een fout bij het exporteren.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Locaties van repeaters en roomservers';

  @override
  String get settings_gpxExportChat => 'Locaties van companions';

  @override
  String get settings_gpxExportAllContacts => 'Alle contactlocaties';

  @override
  String get settings_gpxExportShareText =>
      'Kaartgegevens geëxporteerd uit meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open GPX kaartgegevens exporteren';

  @override
  String get snrIndicator_lastSeen => 'Laatst gezien';

  @override
  String get snrIndicator_unknownRepeater => 'Onbekende repeater';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Deze repeater staat nog niet in je contacten. Naam, locatie en opties verschijnen zodra je radio zijn advert ontvangt.';

  @override
  String get contactsSettings_title => 'Instellingen voor contacten';

  @override
  String get contactsSettings_autoAddTitle => 'Contacten automatisch toevoegen';

  @override
  String get contactsSettings_autoAddDescription =>
      'Nieuw gehoorde nodes van deze typen toevoegen aan de contacten van de radio. Andere kun je later toevoegen via Ontdekte contacten.';

  @override
  String get contactsSettings_otherTitle => 'Contactlijstlimieten';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Gebruikers';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Repeaters';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Roomservers';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Sensoren';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Oudste overschrijven';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Als de contactenlijst van de radio vol is, het oudste contact vervangen dat geen favoriet is.';

  @override
  String get contactsSettings_hopLimit => 'Hoplimiet';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (alleen direct)',
      zero: 'Geen limiet',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'De radio voegt alleen contacten met minder hops dan deze waarde automatisch toe. In Ontdekte contacten worden ze nog steeds allemaal opgeslagen.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Ontdekte contacten beperken';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'De app beperkt de lijst \"Ontdekte contacten\" tot $limit items. Bij het bereiken van de limiet worden oudere contacten verwijderd. Schakel uit om de limiet op te heffen.';
  }

  @override
  String get discoveredContacts_Title => 'Ontdekte contacten';

  @override
  String get discoveredContacts_noMatching => 'Geen overeenkomende contacten';

  @override
  String get discoveredContacts_searchHint => 'Ontdekte contacten zoeken';

  @override
  String get discoveredContacts_contactAdded => 'Contact toegevoegd';

  @override
  String get discoveredContacts_addContact => 'Contact toevoegen';

  @override
  String get discoveredContacts_copyContact => 'Kopieer contact naar klembord';

  @override
  String get discoveredContacts_deleteContact => 'Ontdekt contact verwijderen';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Verwijder alle ontdekte contacten';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Weet je zeker dat je alle ontdekte contacten wilt verwijderen?';

  @override
  String get discoveredContacts_scan => 'Zoeken naar nodes in de buurt';

  @override
  String get discoveredContacts_scanTitle => 'Nodes in de buurt';

  @override
  String get discoveredContacts_scanExplanation =>
      'Vraagt nodes binnen direct radiobereik zich bekend te maken. Repeaters en sensoren antwoorden. Room servers en companions meestal niet.';

  @override
  String get discoveredContacts_scanning => 'Zoeken…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes gevonden',
      one: '1 node gevonden',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Geen enkele node antwoordde. Repeaters beperken hoe vaak ze antwoorden, dus probeer het over een minuut opnieuw.';

  @override
  String get discoveredContacts_scanAgain => 'Opnieuw zoeken';

  @override
  String get discoveredContacts_scanFailed =>
      'Kan het zoekverzoek niet verzenden.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signaal $snr dB · zij hoorden ons met $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Al in contacten';

  @override
  String get discoveredContacts_scanNameLater =>
      'Naam verschijnt na de volgende advert';

  @override
  String get chat_sendCooldown => 'Wacht even voordat je opnieuw verzendt.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Ga naar het oudste ongelezen bericht';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Bij het openen van een chat met ongelezen berichten, scroll dan naar het eerste ongelezen bericht, in plaats van naar het meest recente.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Repeaterinstellingen automatisch ophalen';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Vraag alle instellingen op wanneer je de instellingen van een repeater opent. Elke instelling is een apart verzoek via LoRa, dus dit is traag en gebruikt zendtijd. Als dit uit staat, tik je op Alles vernieuwen of vernieuw je afzonderlijke secties.';

  @override
  String get appSettings_languageHu => 'Hongaars';

  @override
  String get appSettings_languageJa => 'Japans';

  @override
  String get appSettings_languageKo => 'Koreaans';

  @override
  String get radioStats_tooltip => 'Radio- en meshstatistieken';

  @override
  String get radioStats_screenTitle => 'Radiostatistieken';

  @override
  String get radioStats_sectionSignal => 'Signaal';

  @override
  String get radioStats_sectionAirtime => 'Zendtijd';

  @override
  String get radioStats_firmwareTooOld =>
      'Radiostatistieken vereisen companion-firmware v1.11 of nieuwer.';

  @override
  String get radioStats_waiting => 'Wachten op gegevens…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Ruisvloer: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Radio-statistieken ophalen…';

  @override
  String get radioStats_settingsTile => 'Radiostatistieken';

  @override
  String get translation_title => 'Vertaling';

  @override
  String get imageMessages_enableTitle => 'Afbeeldingsberichten inschakelen';

  @override
  String get imageMessages_enableSubtitle =>
      'Verstuur afbeeldingen via de mesh. Vereist een eenmalige download van een afbeeldingsmodel.';

  @override
  String get imageMessages_modelSectionTitle => 'Afbeeldingsmodel';

  @override
  String get imageMessages_downloadModel => 'Downloaden';

  @override
  String get imageMessages_cancelDownload => 'Annuleren';

  @override
  String get imageMessages_removeModel => 'Model verwijderen';

  @override
  String get imageMessages_modelReady => 'Klaar';

  @override
  String get imageMessages_modelNotPublished =>
      'Nog niet gepubliceerd — deze versie kan dit niet downloaden.';

  @override
  String get imageMessages_downloadFailed =>
      'Het afbeeldingsmodel kon niet worden gedownload.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Afbeeldingen automatisch verwerken';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstrueer elke afbeelding zodra deze binnenkomt. Gebruikt elke keer ongeveer een seconde lang zo\'n 2 GB geheugen; laat uit om in plaats daarvan met een tik te reconstrueren.';

  @override
  String get translation_enableTitle => 'Activeer vertaling';

  @override
  String get translation_enableSubtitle =>
      'Vertaal inkomende berichten en maak het mogelijk om berichten vooraf te vertalen.';

  @override
  String get translation_composerTitle => 'Vertaal voor verzending';

  @override
  String get translation_composerSubtitle =>
      'Bepaalt de standaardstatus van het vertaalpictogram in het invoerveld.';

  @override
  String get translation_autoIncomingTitle => 'Berichten automatisch vertalen';

  @override
  String get translation_autoIncomingSubtitle =>
      'Vertaalt berichten automatisch voor meldingen en voor chats of kanalen.';

  @override
  String get translation_translateMessage => 'Bericht vertalen';

  @override
  String get translation_targetLanguage => 'Doeltaal';

  @override
  String get translation_useAppLanguage => 'Gebruik de taal van de app';

  @override
  String get translation_downloadedModelLabel => 'Gedownload model';

  @override
  String get translation_presetModelLabel =>
      'Vooraf ingesteld Hugging Face-model';

  @override
  String get translation_manualUrlLabel => 'Handmatige model-URL';

  @override
  String get translation_downloadModel => 'Download het model';

  @override
  String get translation_downloading => 'Downloaden...';

  @override
  String get translation_working => 'Bezig...';

  @override
  String get translation_stop => 'Stoppen';

  @override
  String get translation_mergingChunks =>
      'Het samenvoegen van de gedownloade stukken tot één eindbestand...';

  @override
  String get translation_downloadedModels => 'Gedownloade modellen';

  @override
  String get translation_deleteModel => 'Model verwijderen';

  @override
  String get translation_modelDownloaded => 'Vertaalmodel gedownload.';

  @override
  String get translation_downloadStopped => 'Download is afgebroken.';

  @override
  String translation_downloadFailed(String error) {
    return 'Download mislukt: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Voer eerst een URL van een model in.';

  @override
  String get scanner_linuxPairingShowPin => 'Toon PIN';

  @override
  String get scanner_linuxPairingHidePin => 'PIN verbergen';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth‑koppelings‑PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Voer PIN in voor $deviceName (laat leeg als er geen is).';
  }

  @override
  String get translation_messageTranslation => 'Berichtvertaling';

  @override
  String get translation_translateBeforeSending => 'Vertaal voor verzending';

  @override
  String get translation_composerEnabledHint =>
      'De berichten worden vertaald voordat ze verzonden worden.';

  @override
  String get translation_composerDisabledHint =>
      'Stuur berichten in de oorspronkelijke, getypte taal.';

  @override
  String translation_translateTo(String language) {
    return 'Vertalen naar $language';
  }

  @override
  String get translation_translationOptions => 'Opties voor vertaling';

  @override
  String get translation_systemLanguage => 'Taal van het systeem';

  @override
  String get background_serviceTitle => 'MeshCore actief';

  @override
  String get background_serviceText => 'Radio blijft verbonden';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name verwijderd';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Verwijderen mislukt: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Kanaal bijwerken mislukt: $error';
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
  String get contact_typeUnknown => 'Onbekend';

  @override
  String get map_zoomIn => 'Inzoomen';

  @override
  String get map_zoomOut => 'Uitzoomen';

  @override
  String get map_centerMap => 'Kaart centreren';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS-locatie bevestigd';

  @override
  String get pathTrace_legendInferred => 'Afgeleide positie';

  @override
  String get pathMap_viewSingle => 'Enkel';

  @override
  String get pathMap_viewCombined => 'Gezamenlijk';

  @override
  String get pathMap_play => 'Afspelen';

  @override
  String get pathMap_pause => 'Pauze';

  @override
  String get pathMap_replay => 'Herhalen';

  @override
  String get pathMap_stepBack => 'Vorige hop';

  @override
  String get pathMap_stepForward => 'Volgende hop';

  @override
  String get pathMap_animationOn => 'Pakketanimatie tonen';

  @override
  String get pathMap_animationOff => 'Pakketanimatie verbergen';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Hop $current van $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Waargenomen paden: $count';
  }

  @override
  String get pathMap_primary => 'Primair';

  @override
  String pathMap_alternate(int index) {
    return 'Alternatief $index';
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
  String get pathMap_legendShared => 'Gedeeld segment';

  @override
  String get pathMap_legendEstimated => 'Geschat segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Gebruikt door $count paden';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count hops hebben geen locatie — het weergegeven pad is onvolledig',
      one: '1 hop heeft geen locatie — het weergegeven pad is onvolledig',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Toon alles';

  @override
  String get pathMap_hidePath => 'Verberg pad';

  @override
  String get pathMap_showPath => 'Toon pad';

  @override
  String get pathMap_collapsePanel => 'Paneel inklappen';

  @override
  String get pathMap_expandPanel => 'Paneel uitklappen';

  @override
  String get pathMap_expandHopList => 'Hoplijst uitklappen';

  @override
  String get pathMap_showMap => 'Kaart tonen';

  @override
  String get pathMap_noLocation => 'Geen locatie';

  @override
  String get pathMap_followPacket => 'Weergave vergrendelen op pakket';

  @override
  String get pathMap_unfollowPacket => 'Weergave ontgrendelen van pakket';

  @override
  String get imageSend_title => 'Afbeelding verzenden';

  @override
  String get imageSend_cropNote =>
      'Geschaald naar 512 × 512 · beeldverhouding niet behouden';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Gecomprimeerd tot ongeveer $bytes bytes. Het model van de ontvanger reconstrueert de afbeelding, dus details zullen afwijken.';
  }

  @override
  String get imageSend_viewOriginal => 'Origineel';

  @override
  String get imageSend_viewReconstruction => 'Wat ontvangers zien';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Dit apparaat kan geen voorbeeld van de reconstructie tonen.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer herhaald',
      one: 'eenmaal herhaald',
      zero: 'geen repeater gehoord',
    );
    return 'Pakket $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer herhaald',
      one: 'eenmaal herhaald',
      zero: 'geen repeater gehoord',
    );
    return 'Herstelpakket: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Voorbeeld voorbereiden…';

  @override
  String get imageSend_tryAnother => 'Probeer een andere versie';

  @override
  String get imageSend_versionsHint =>
      'Elke versie wordt iets anders gereconstrueerd. Kies de versie die het meest op je foto lijkt.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Versie $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pakketten',
      one: '1 pakket',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Het afbeeldingsmodel is nog niet gedownload. Download het in Instellingen om afbeeldingen te verzenden.';

  @override
  String get imageSend_originalSize => 'Origineel';

  @override
  String get imageSend_onAirSize => 'Via radio';

  @override
  String get imageSend_quality => 'Kwaliteit';

  @override
  String get imageSend_qualityStandard => 'Standaard';

  @override
  String get imageSend_qualityHigh => 'Hoog';

  @override
  String get imageSend_packetsLabel => 'Pakketten';

  @override
  String get imageSend_airtimeLabel => 'Zendtijd';

  @override
  String get imageSend_sizeLabel => 'Gegevens';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pakketten',
      one: 'pakket',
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
  String get imageSend_radioUnknownTitle => 'Radio-instellingen onbekend';

  @override
  String get imageSend_radioUnknownBody =>
      'Verbind met een apparaat, zodat de zendtijd kan worden berekend.';

  @override
  String get imageSend_longSendTitle => 'Lange transmissie';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Dit bezet het kanaal ongeveer $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood-routing: elke repeater binnen bereik herzendt elk pakket, waardoor het kanaal langer bezet blijft dan dit.';

  @override
  String get imageSend_parityTitle => 'Herstelpakket toevoegen';

  @override
  String get imageSend_paritySubtitle =>
      'Eén extra pakket. Groepsberichten worden niet bevestigd, dus zo kan de ontvanger de afbeelding herstellen als één pakket verloren gaat.';

  @override
  String get imageSend_send => 'Verzenden';

  @override
  String get imageSend_cancel => 'Annuleren';

  @override
  String get imageSend_encodeFailed =>
      'Deze afbeelding kon niet worden gecodeerd.';

  @override
  String get imageSend_codecDownloading =>
      'Het afbeeldingsmodel wordt nog gedownload.';

  @override
  String get imageSend_codecUnavailable =>
      'Afbeeldingen verzenden is niet beschikbaar op dit apparaat.';

  @override
  String get imageSend_codecDisabled =>
      'Afbeeldingsberichten zijn uitgeschakeld in de instellingen.';

  @override
  String get imageSend_deviceUnsupported =>
      'Deze radio kan geen afbeeldingspakketten verzenden. Verbind een apparaat met companion-firmware 13 of nieuwer.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Afbeeldingen worden verzonden als groepsgegevens, dus ze kunnen alleen naar een kanaal worden gestuurd — niet in een direct bericht.';

  @override
  String get imageSend_tooLarge =>
      'Die afbeelding werd gecodeerd in meer pakketten dan het mesh-formaat toelaat.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pakketten',
      one: 'pakket',
    );
    return 'Afbeelding verzonden als $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'De afbeelding kon niet worden verzonden: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Afbeelding verzenden — pakket $sent van $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Node $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received van $total pakketten';
  }

  @override
  String get receivedImage_queued => 'Wachten op decoderen';

  @override
  String get receivedImage_tapToDecode => 'Tik om te decoderen';

  @override
  String get receivedImage_decoding => 'Reconstrueren… ongeveer 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Afbeelding onvolledig — $received van $total pakketten ontvangen';
  }

  @override
  String get receivedImage_corrupt =>
      'Afbeelding kon niet worden gereconstrueerd';

  @override
  String get receivedImage_decoderMissing =>
      'Afbeelding ontvangen — afbeeldingsdecodering staat uit';

  @override
  String get receivedImage_evicted => 'Afbeelding niet langer opgeslagen';

  @override
  String get receivedImage_retry => 'Probeer het opnieuw';

  @override
  String get receivedImage_decodeAgain => 'Opnieuw decoderen';

  @override
  String get receivedImage_openSettings => 'Instellen';

  @override
  String get receivedImage_tapToProcess => 'Tik om te verwerken';

  @override
  String get receivedImage_save => 'Afbeelding opslaan';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Door AI gereconstrueerd uit $bytes bytes; fijne details zijn gegenereerd, niet verzonden.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Door AI gereconstrueerd';

  @override
  String get receivedImage_packetInfo => 'Pakketinfo';

  @override
  String get receivedImage_parityRecovered =>
      'Eén pakket is hersteld met het herstelpakket.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Gereconstrueerd in $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Kon de afbeelding niet opslaan';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'pakketten',
      one: 'pakket',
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
    return 'Meer dan 158 bytes: maximaal $count keer verzonden';
  }

  @override
  String get reviewMode_dialogTitle => 'Beoordelingsmodus starten?';

  @override
  String get reviewMode_dialogBody =>
      'De beoordelingsmodus maakt verbinding met een gesimuleerde radio met voorbeeldcontacten, kanalen en berichten. Een echte radio is niet nodig.';

  @override
  String get reviewMode_confirm => 'Starten';

  @override
  String get reviewMode_cancel => 'Annuleren';

  @override
  String get reviewMode_banner => 'Beoordelingsmodus — gesimuleerde gegevens';

  @override
  String get reviewMode_sendTest => 'Testbericht sturen';

  @override
  String get reviewMode_testSent => 'Er komt zo een testbericht binnen.';

  @override
  String get reviewMode_exit => 'Afsluiten';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Beoordelingsmodus kon niet worden gestart: $error';
  }

  @override
  String get channels_waitForSync =>
      'Kanalen worden nog van de radio geladen. Probeer het opnieuw als de synchronisatie klaar is.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'Naam is te lang (max. $maxBytes bytes).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: voer een waarde in';
  }

  @override
  String get repeater_floodMaxAdvert => 'Max. flood-hops voor adverts';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maximaal aantal hops dat een geflooded advert mag afleggen (0-64, standaard 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Max. flood-hops zonder scope';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maximaal aantal hops voor floods zonder regioscope (0-64, standaard 64). Een lage waarde zoals 3 houdt verkeer zonder scope lokaal.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Gelijk aan flood-max';

  @override
  String get repeater_rxDelay => 'Ontvangstvertraging';

  @override
  String get repeater_rxDelayHelper =>
      'Houdt flood-pakketten die met een zwak signaal zijn ontvangen even vast voordat ze worden doorgestuurd, zodat paden met een sterk signaal voorgaan en er minder duplicaten worden verzonden (0-20, 0 schakelt het uit).';

  @override
  String get repeater_cad => 'Kanaalactiviteitsdetectie';

  @override
  String get repeater_cadHelper =>
      'Luister naar activiteit voordat er wordt gezonden en wacht zolang het kanaal bezet is. Werkt samen met de grenswaarde voor interferentie.';

  @override
  String get repeater_adcMultiplier => 'Kalibratie batterijspanning';

  @override
  String get repeater_adcMultiplierHelper =>
      'Vermenigvuldigingsfactor voor de uitgelezen batterijspanning (0-10). 0 gebruikt de standaardwaarde van het bord.';

  @override
  String get repeater_boardSupportNote =>
      'Niet elk bord ondersteunt dit. Niet-ondersteunde borden weigeren de wijziging.';

  @override
  String get repeater_extraSf => 'Extra spreadingfactors';

  @override
  String get repeater_extraSfHelper =>
      'Tot 3 extra spreadingfactors om tegelijk op te luisteren, gescheiden door komma\'s (bijvoorbeeld 9,10). Laat leeg om uit te schakelen.';

  @override
  String get repeater_lr2021Only =>
      'Alleen voor repeaters met een LR2021-radio. Andere repeaters hebben deze instelling niet en weigeren haar.';

  @override
  String get losMapDetailTooltip => 'Kaartdetail';

  @override
  String get losUnitsTooltip => 'Eenheden';

  @override
  String get losDistance => 'Afstand';

  @override
  String get losClearance => 'Vrije ruimte';

  @override
  String get losBlockedBy => 'Geblokkeerd door';

  @override
  String get losObstruction => 'Obstakel';

  @override
  String losDistanceFromA(String distance) {
    return '$distance van A';
  }

  @override
  String get losWorstBadge => 'SLECHTST';

  @override
  String losBlockedAmount(String amount) {
    return '$amount geblokkeerd';
  }

  @override
  String get losFromA => 'Van A';

  @override
  String get losFromB => 'Van B';

  @override
  String get losElevation => 'Hoogte';

  @override
  String get losCenterOnMap => 'Centreren op kaart';

  @override
  String get losStatusClear => 'Vrij';

  @override
  String get losStatusMarginal => 'Marginaal';

  @override
  String get losStatusBlocked => 'Geblokkeerd';

  @override
  String get losStatusCheckingShort => 'Controleren';

  @override
  String get losStatusNoResult => 'Geen resultaat';

  @override
  String get losSelectedPill => 'Geselecteerd';

  @override
  String get gif_tapToLoad => 'Tik om GIF te laden';

  @override
  String get gif_loadFailedRetry =>
      'Kan GIF niet laden\nTik om opnieuw te proberen';

  @override
  String get qr_cameraPermissionDenied =>
      'Cameratoestemming geweigerd.\nSchakel cameratoegang in bij de instellingen.';

  @override
  String get qr_cameraUnsupported =>
      'Camera wordt niet ondersteund op dit apparaat.';

  @override
  String get qr_cameraUnavailableTitle => 'Camera niet beschikbaar';

  @override
  String get qr_cameraUnavailableDesktop =>
      'De app kan de camera niet gebruiken op Windows en Linux. Scan in plaats daarvan een QR-code uit een afbeelding.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Kan de camera niet starten.\n$details';
  }

  @override
  String get qr_flash => 'Flitser';

  @override
  String get qr_switchCamera => 'Camera wisselen';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Het afbeeldingsmodel kon niet worden gedownload: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Verbergen: verborgen totdat je de kaart verlaat.';

  @override
  String get map_markerRemoveHint =>
      'Verwijderen: blijft verborgen totdat je het herstelt via het filtermenu.';

  @override
  String get map_markerRemoved => 'Markering verwijderd';

  @override
  String get map_restoreRemovedMarkers => 'Verwijderde markeringen herstellen';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count verwijderd';
  }

  @override
  String map_markersRestored(int count) {
    return '$count markeringen hersteld';
  }

  @override
  String get map_setLocationConfirmTitle => 'Instellen als jouw locatie?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Je node adverteert deze positie:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Locatie instellen';

  @override
  String get map_locationSetSuccess => 'Nodelocatie bijgewerkt';

  @override
  String get map_locationSetFailed =>
      'Het apparaat heeft de nieuwe locatie niet bevestigd. Probeer het opnieuw.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count markeringen hier';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count gedeelde markeringen. Tik om ze weer te geven.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Jij en $count markeringen';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Gedeelde markering: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Locatie bijwerken';

  @override
  String get map_locationUpdated => 'Locatie bijgewerkt';

  @override
  String map_locationNotShared(String name) {
    return '$name antwoordde zonder locatie';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Geen antwoord van $name';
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
    return 'Download geannuleerd. $count tegels in cache opgeslagen.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Gebied te groot';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Dit gebied vereist $count tegels, meer dan de limiet van $max. Kies een kleiner gebied of verlaag de maximale zoom.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Hiermee worden alle berichten in dit gesprek van dit apparaat gewist. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get channels_clearChatConfirm =>
      'Hiermee worden alle berichten in dit kanaal van dit apparaat gewist, inclusief ontvangen afbeeldingen. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get channels_timeNow => 'nu';

  @override
  String channels_timeMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String channels_timeHours(int hours) {
    return '${hours}u';
  }

  @override
  String channels_timeDays(int days) {
    return '${days}d';
  }

  @override
  String channels_indexChip(int index) {
    return 'KN $index';
  }

  @override
  String get reaction_unknownSender => 'Onbekend';

  @override
  String get pathMap_noSelfGpsFix => 'Lokale node heeft geen GPS-fix';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Padtracering kon niet worden verzonden: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Hoogtegegevens vereisen een internetverbinding';

  @override
  String get losResultStale => 'Verouderd: antennehoogte is gewijzigd';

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
  String get telemetry_loading => 'Telemetrie laden…';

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
      'Niet verbonden met een radio. Maak verbinding en probeer het opnieuw.';

  @override
  String get settings_requiresConnection =>
      'Maak verbinding met een radio om dit te gebruiken';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Ongeldig TX-vermogen ($min tot $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Contactinstellingen opgeslagen';

  @override
  String get settings_locationClearHelper =>
      'Laat beide velden leeg om je locatie te verwijderen.';

  @override
  String get settings_locationCleared => 'Locatie verwijderd';

  @override
  String get settings_regionFetchDiscovering => 'Repeaters in de buurt zoeken…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Repeater $current van $total wordt gevraagd…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Er zijn nog geen repeaters bekend. Voeg een repeater toe als contact of wacht tot er een adverteert en probeer het dan opnieuw.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Geen repeaters in de buurt hebben geantwoord. Ga dichter bij een repeater staan en probeer het opnieuw.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Routering';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Routeringsinstellingen resetten naar standaard';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'De routeringsinstellingen in dit gedeelte terugzetten naar de standaardwaarden';

  @override
  String get appSettings_routingResetToDefault =>
      'Routeringsinstellingen gereset naar standaard';

  @override
  String get appSettings_imageMessagesSection => 'Afbeeldingsberichten';

  @override
  String get appSettings_showApiKey => 'API-sleutel tonen';

  @override
  String get appSettings_hideApiKey => 'API-sleutel verbergen';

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
  String get repeater_radioDisconnected => 'Radio losgekoppeld';

  @override
  String get repeater_radioDisconnectedHint =>
      'Maak opnieuw verbinding met je radio om commando\'s te verzenden, te vernieuwen of wijzigingen op te slaan.';

  @override
  String get repeater_cliSend => 'Commando verzenden';

  @override
  String get repeater_cliCopyTranscript => 'Transcript kopiëren';

  @override
  String get repeater_cliShareTranscript => 'Transcript delen';

  @override
  String get repeater_cliTranscriptCopied => 'Transcript gekopieerd';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Commandogeschiedenis wissen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String get repeater_cliSearchCommands => 'Commando\'s zoeken';

  @override
  String get repeater_cliNoMatchingCommands =>
      'Geen overeenkomende commando\'s';

  @override
  String get debugLog_clearConfirm =>
      'Alle logboekvermeldingen wissen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String get repeater_unsavedChangesTitle => 'Niet-opgeslagen wijzigingen';

  @override
  String get repeater_unsavedChangesMessage =>
      'Je hebt wijzigingen die niet zijn opgeslagen op de repeater.';

  @override
  String get repeater_discardChanges => 'Verwerpen';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: commando verzonden. De repeater antwoordt niet op dit commando.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value is niet geldig';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'De privésleutel moet precies $length hexadecimale tekens bevatten';
  }

  @override
  String get contacts_advertFailed => 'Advertentie kon niet worden verzonden';

  @override
  String get contacts_manageGroups => 'Groepen beheren';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Sleutelprefix $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Verbonden met';

  @override
  String get usbChooseSerialPort => 'Seriële poort kiezen';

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
    return '${hours}u ${minutes}m';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '${days}d ${hours}u';
  }

  @override
  String get networkMap_settingsSection => 'Netwerkkaart';

  @override
  String get networkMap_uploadTitle => 'Delen wat mijn radio hoort';

  @override
  String get networkMap_uploadExplanation =>
      'Als dit aan staat en je radio verbonden is, stuurt de app een korte samenvatting van de pakketten die je radio hoort naar de MeshCore Open-netwerkkaart, zodat iedereen kan zien welke repeaters er zijn en hoe ze met elkaar verbonden zijn. Per pakket wordt het type, de route, het aantal hops, de signaalsterkte en de grootte verstuurd, plus repeaternamen en globale locaties uit hun eigen adverts. Er worden nooit berichttekst, wie met wie praat, kanaalnamen, je contacten of je exacte positie verstuurd: locaties worden afgerond op ongeveer 2 km en je app krijgt elke dag een nieuw willekeurig ID.';

  @override
  String get networkMap_whatWeCollect => 'Wat we verzamelen';

  @override
  String get networkMap_promptTitle => 'Helpen de netwerkkaart te bouwen?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open kan delen wat je radio hoort met de openbare netwerkkaart op map.meshcoreopen.org, zodat iedereen kan zien welke repeaters er zijn en hoe ze met elkaar verbonden zijn.\n\nEr worden nooit berichttekst, wie met wie praat, kanaalnamen, je contacten of je exacte positie verstuurd. Locaties worden afgerond op ongeveer 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Je kunt dit op elk moment wijzigen via Instellingen → App Instellingen → Netwerkkaart.';

  @override
  String get networkMap_promptAccept => 'Delen';

  @override
  String get networkMap_promptDecline => 'Nee, bedankt';

  @override
  String get networkMap_statusOff => 'Uit. Er wordt niets verstuurd.';

  @override
  String get networkMap_statusWaiting => 'Aan. Wachten op een radioverbinding.';

  @override
  String get networkMap_statusNothingSent => 'Aan. Nog niets verstuurd.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Laatst verstuurd $time. $count pakketten vandaag.';
  }

  @override
  String get networkMap_sourceLocal => 'Lokaal';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Beide';

  @override
  String get networkMap_sourceLocalHint => 'Nodes die je radio heeft gehoord';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repeaters van de online netwerkkaart';

  @override
  String get networkMap_sourceBothHint =>
      'De nodes van je radio plus de online netwerkkaart';

  @override
  String get networkMap_zoomInHint =>
      'Zoom in om de online netwerkkaart te zien';

  @override
  String get networkMap_loadFailed => 'Kan de online netwerkkaart niet laden';

  @override
  String get networkMap_inYourContacts => 'In je contacten';

  @override
  String get networkMap_status => 'Status';

  @override
  String get networkMap_statusActive => 'Actief in het laatste uur';

  @override
  String get networkMap_statusRecent => 'Gehoord in de afgelopen dag';

  @override
  String get networkMap_statusStale => 'Onlangs niet gehoord';

  @override
  String get networkMap_confirmed => 'Bevestigd';

  @override
  String get networkMap_singleSource => 'Eén bron, nog niet bevestigd';

  @override
  String get networkMap_reports => 'Meldingen';

  @override
  String get networkMap_locationEstimated =>
      'Globale locatie, geschat op basis van wie het hoorde';

  @override
  String get networkMap_locationAdvertised =>
      'Globale locatie, uit zijn eigen advert';

  @override
  String get networkMap_heardByRadio => 'Gehoord door je radio';

  @override
  String get networkMap_inYourArea => 'In jouw omgeving';

  @override
  String get networkMap_farAway => 'Ver weg. Beheer bereikt het niet.';

  @override
  String get networkMap_addToContacts => 'Toevoegen aan contacten';

  @override
  String get networkMap_manage => 'Beheren';

  @override
  String get networkMap_addedToContacts => 'Toegevoegd aan contacten';

  @override
  String get networkMap_addFailed => 'Kan niet aan contacten toevoegen';

  @override
  String get networkMap_unnamed => 'Naamloze repeater';

  @override
  String get holidayGreeting_halloween =>
      'Fijne Halloween|Gelukkige Halloween|Happy Halloween|Gruwelijke Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Fijne Thanksgiving|Gelukkige Thanksgiving|Happy Thanksgiving|Fijne Thanksgiving Day';

  @override
  String get holidayGreeting_christmas =>
      'Vrolijk kerstfeest|Fijne kerst|Prettige kerstdagen|Zalig kerstfeest|Vrolijk kerst|Zalig kerst|Merry Christmas|Fijne feestdagen|Prettige feestdagen';

  @override
  String get holidayGreeting_newYear =>
      'Gelukkig Nieuwjaar|Gelukkig nieuw jaar|Prettig nieuwjaar|Een gelukkig nieuwjaar|Happy New Year|Zalig nieuwjaar|Fijne jaarwisseling';

  @override
  String get chat_loadOlderMessages => 'Oudere berichten laden';

  @override
  String get messageFilter_title => 'Berichtenfilter';

  @override
  String get messageFilter_settingsSubtitle =>
      'Spam en herhaalde berichten verbergen';

  @override
  String get messageFilter_enabled => 'Berichten filteren';

  @override
  String get messageFilter_filteringSection => 'Filteren';

  @override
  String get messageFilter_enabledSubtitle =>
      'Geldt voor alle kanalen, tenzij uitgeschakeld in het kanaalmenu';

  @override
  String get messageFilter_info =>
      'Verbergt spam en herhaalde berichten in kanalen. Werkt alleen in de app en heeft geen invloed op je companion-radio.';

  @override
  String get messageFilter_displayTitle => 'Gefilterde berichten';

  @override
  String get messageFilter_displayHide => 'Helemaal verbergen';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Gefilterde berichten verbergen in plaats van een plaatsaanduiding te tonen';

  @override
  String get messageFilter_rulesSection => 'Jouw regels';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Regels ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Regels';

  @override
  String get messageFilter_rulesHint =>
      'Berichten verbergen op woord, zin of afzendernaam';

  @override
  String get messageFilter_rulesEmptyTitle => 'Nog geen regels';

  @override
  String get messageFilter_rulesEmpty =>
      'Voeg een woord, zin of afzendernaam toe om passende berichten te verbergen';

  @override
  String get messageFilter_addRule => 'Regel toevoegen';

  @override
  String get messageFilter_editRule => 'Regel bewerken';

  @override
  String get messageFilter_rulePattern => 'Woord, zin of naam';

  @override
  String get messageFilter_rulePatternHint => 'bijv. meshos';

  @override
  String get messageFilter_ruleWhere => 'Zoeken in';

  @override
  String get messageFilter_ruleFieldText => 'Berichttekst';

  @override
  String get messageFilter_ruleFieldSender => 'Afzendernaam';

  @override
  String get messageFilter_ruleFieldBoth => 'Beide';

  @override
  String get messageFilter_ruleMatch => 'Overeenkomst';

  @override
  String get messageFilter_ruleMatchContains => 'Bevat';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Heel woord';

  @override
  String get messageFilter_ruleMatchExact => 'Exact';

  @override
  String get messageFilter_ruleDeleted => 'Regel verwijderd';

  @override
  String get messageFilter_ruleSaved => 'Regel opgeslagen';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regels verwijderd',
      one: '1 regel verwijderd',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Regels verwijderen?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regels uit het berichtenfilter verwijderen?',
      one: '1 regel uit het berichtenfilter verwijderen?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regels ingeschakeld',
      one: '1 regel ingeschakeld',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regels uitgeschakeld',
      one: '1 regel uitgeschakeld',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Regels zoeken';

  @override
  String get messageFilter_rulesNoResults => 'Geen overeenkomende regels';

  @override
  String get messageFilter_selectRules => 'Regels selecteren';

  @override
  String get messageFilter_turnOn => 'Inschakelen';

  @override
  String get messageFilter_turnOff => 'Uitschakelen';

  @override
  String get messageFilter_automaticSection => 'Automatisch';

  @override
  String get messageFilter_duplicates => 'Herhaalde berichten';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Opnieuw verstuurd door één persoon, of door 3 of meer personen';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Verzendingen die als herhaling tellen: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'Eén persoon, telkens binnen 10 minuten na de vorige keer';

  @override
  String get messageFilter_repeatedCharacters => 'Herhaalde tekens';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Lange reeksen van hetzelfde teken, zoals „aaaaaaaaaaaaaaaaaaaa”';

  @override
  String get messageFilter_futureTimestamps => 'Tijden in de toekomst';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Verzonden met een tijd meer dan 5 minuten vooruit. Verbergt ook mensen bij wie de radioklok verkeerd staat.';

  @override
  String get messageFilter_learning => 'Leren van spammeldingen';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return '$spam gemarkeerd als spam, $notSpam als geen spam';
  }

  @override
  String get messageFilter_resetLearning => 'Geleerde gegevens wissen';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Alles vergeten wat is geleerd van als spam gemarkeerde berichten en recente berichten';

  @override
  String get messageFilter_resetLearningNothing => 'Nog niets geleerd';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Alles vergeten wat het filter heeft geleerd? Je regels blijven behouden.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Gefilterde berichten ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Lijst van maximaal 200 recent gefilterde berichten uit alle kanalen';

  @override
  String get messageFilter_filteredMessagesEmpty => 'Geen gefilterde berichten';

  @override
  String get messageFilter_ghostSingle =>
      'Verborgen bericht · Tik om te bekijken';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verborgen berichten · Tik om te bekijken',
      one: '$count verborgen bericht · Tik om te bekijken',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Verborgen bericht wordt getoond · Tik om te verbergen';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verborgen berichten worden getoond · Tik om te verbergen',
      one: '1 verborgen bericht wordt getoond · Tik om te verbergen',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Gefilterd: komt overeen met „$pattern”';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Gefilterd: afzender „$pattern”';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Gefilterd: herhaalde tekens';

  @override
  String get messageFilter_reasonDuplicate => 'Gefilterd: herhaald bericht';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Gefilterd: hetzelfde bericht van meerdere afzenders';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Gefilterd: verzonden met een tijd in de toekomst';

  @override
  String get messageFilter_reasonLearned =>
      'Gefilterd: lijkt op berichten die je als spam hebt gemarkeerd';

  @override
  String get messageFilter_reasonManual =>
      'Gefilterd: je hebt dit als spam gemarkeerd';

  @override
  String get messageFilter_notSpam => 'Geen spam';

  @override
  String get messageFilter_hideAgain => 'Verbergen';

  @override
  String get messageFilter_markSpam => 'Markeren als spam';

  @override
  String get messageFilter_markedSpam => 'Gemarkeerd als spam';

  @override
  String get messageFilter_markedNotSpam => 'Gemarkeerd als geen spam';

  @override
  String get messageFilter_filterSender => 'Deze afzender filteren';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Alle berichten van „$name” verbergen?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Berichten zoals dit filteren…';

  @override
  String get messageFilter_channelToggle => 'Berichten in dit kanaal filteren';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Verborgen door je berichtenfilter';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Opnieuw verbinden…';

  @override
  String get connectSheet_title => 'Radio verbinden';

  @override
  String connectSheet_reconnect(String name) {
    return 'Opnieuw verbinden met $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Kies een radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB of TCP';

  @override
  String get connectSheet_stopReconnecting => 'Opnieuw verbinden stoppen';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Kan $name niet bereiken. Controleer of het aan staat en in de buurt is.';
  }

  @override
  String get chat_composerOffline =>
      'Verbind met een radio om berichten te versturen';

  @override
  String get modelDownload_notDownloaded => 'Niet gedownload';

  @override
  String get modelDownload_downloading => 'Downloaden';

  @override
  String get modelDownload_active => 'Actief';

  @override
  String get modelDownload_failed => 'Downloaden mislukt';

  @override
  String get modelDownload_incomplete => 'Onvolledig';

  @override
  String get modelDownload_verifying => 'Download controleren';

  @override
  String get modelDownload_useModel => 'Dit model gebruiken';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Het model kon niet worden verwijderd: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Compressie';

  @override
  String chatCompression_label(String mode) {
    return 'Compressie: $mode';
  }

  @override
  String get chatCompression_off => 'Uit';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'Geldt voor berichten die je in deze chat verstuurt. Opgeslagen op deze telefoon.';

  @override
  String get chatCompression_offDescription =>
      'Geen compressie. Je tekst wordt precies zo verstuurd als getypt. Elke app kan het lezen. Bespaart geen bytes.';

  @override
  String get chatCompression_smazDescription =>
      'Verliesvrije compressie voor korte tekst. De app van de ontvanger moet SMAZ ondersteunen; andere apps tonen onleesbare tekst zoals \"s:…\". Wordt alleen gebruikt als het bericht er kleiner van wordt, dus niet elk bericht wordt gecomprimeerd.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Niet verliesvrij. Vervangt sommige Cyrillische letters door op Latijnse letters lijkende tekens (А→A, З→3) om bytes te besparen. Leesbaar in elke app zonder decodering, maar de exacte tekens veranderen, ook bij je eigen verstuurde berichten hier. Kopiëren, zoeken en technische tekst kunnen worden beïnvloed. Het resultaat hangt af van het gekozen profiel.';

  @override
  String get chatCompression_profile => 'Cyr2Lat-profiel';

  @override
  String get chatCompression_noStorageId =>
      'Compressie kan pas worden gewijzigd als dit kanaal met de radio is gesynchroniseerd.';

  @override
  String get chatCompression_saveFailed =>
      'De compressie-instelling kon niet worden opgeslagen. De opgeslagen instelling wordt getoond.';

  @override
  String get messageMeta_smazCompressed => 'SMAZ-gecomprimeerd';

  @override
  String get addContact_title => 'Contact toevoegen';

  @override
  String get addContact_infoBanner =>
      'Als je de publieke sleutel kent van iemand die je wilt bereiken, kun je diegene handmatig toevoegen zonder te wachten op een advert.';

  @override
  String get addContact_contactType => 'Contacttype';

  @override
  String get addContact_name => 'Naam';

  @override
  String get addContact_nameRequired => 'Voer een naam in';

  @override
  String get addContact_publicKeyHex => 'Publieke sleutel (hex)';

  @override
  String get addContact_publicKeyRequired => 'Voer een publieke sleutel in';

  @override
  String get addContact_publicKeyInvalid =>
      'De publieke sleutel moet uit 64 hex-tekens (32 bytes) bestaan';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Publieke sleutel ingevuld. Kies een contacttype, voer een naam in en tik op opslaan.';

  @override
  String get addContact_fromDiscovered => 'Toevoegen uit ontdekte contacten';

  @override
  String get addContact_saveFailed => 'Contact toevoegen mislukt.';

  @override
  String get coordinateMap_title => 'Locatie';

  @override
  String get coordinate_copyLocation => 'Locatie kopiëren';

  @override
  String get coordinate_openInMaps => 'Openen in kaarten';

  @override
  String get coordinate_copied => 'Locatie gekopieerd';

  @override
  String get chess_menuGames => 'Schaakpartijen';

  @override
  String chess_menuGamesCount(int count) {
    return 'Schaakpartijen ($count)';
  }

  @override
  String get chess_sheetTitle => 'Schaken';

  @override
  String get chess_sectionNewGame => 'Nieuwe partij';

  @override
  String get chess_sectionYourGames => 'Je partijen';

  @override
  String get chess_sectionInvites => 'Open uitnodigingen';

  @override
  String get chess_sectionLive => 'Lopende partijen';

  @override
  String get chess_sectionFinished => 'Beëindigd';

  @override
  String get chess_newChallenge => 'Iemand uitdagen';

  @override
  String get chess_newChallengeSubtitle =>
      'Kies iemand die recent op dit kanaal te horen was';

  @override
  String get chess_newOpenInvite => 'Open uitnodiging plaatsen';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Iedereen op dit kanaal kan accepteren';

  @override
  String get chess_emptyTitle => 'Nog geen partijen';

  @override
  String get chess_emptySubtitle =>
      'Daag iemand uit of plaats een open uitnodiging. Iedereen op het kanaal kan meekijken.';

  @override
  String chess_vs(String white, String black) {
    return '$white tegen $black';
  }

  @override
  String get chess_unknownPlayer => 'Onbekend';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter heeft $target uitgedaagd';
  }

  @override
  String get chess_rowYourOpenInvite => 'Je open uitnodiging';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Je hebt $name uitgedaagd';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Partij met $name';
  }

  @override
  String get chess_rowStarting => 'Wachten tot de partij begint';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Zet $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name zoekt een tegenstander';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name heeft je uitgedaagd';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Tijd per zet: $deadline';
  }

  @override
  String get chess_accept => 'Accepteren';

  @override
  String get chess_decline => 'Weigeren';

  @override
  String get chess_remove => 'Verwijderen';

  @override
  String get chess_cancelInvite => 'Uitnodiging intrekken';

  @override
  String get chess_cancelInviteTitle => 'Deze uitnodiging intrekken?';

  @override
  String get chess_sendFailed =>
      'Verzenden mislukt. Controleer de radioverbinding.';

  @override
  String chess_challengeSent(String name) {
    return 'Uitdaging verstuurd naar $name';
  }

  @override
  String get chess_inviteSent => 'Open uitnodiging geplaatst';

  @override
  String get chess_pickOpponent => 'Wie uitdagen';

  @override
  String get chess_noRecentSenders =>
      'Er heeft recent niemand op dit kanaal gepost.';

  @override
  String get chess_deadlineLabel => 'Tijd per zet';

  @override
  String get chess_deadlineNone => 'Geen limiet';

  @override
  String get chess_deadline15m => '15 minuten';

  @override
  String get chess_deadline1h => '1 uur';

  @override
  String get chess_deadline6h => '6 uur';

  @override
  String get chess_deadline1d => '1 dag';

  @override
  String get chess_deadline3d => '3 dagen';

  @override
  String get chess_colourLabel => 'Je kleur';

  @override
  String get chess_colourRandom => 'Willekeurig';

  @override
  String get chess_colourWhite => 'Wit';

  @override
  String get chess_colourBlack => 'Zwart';

  @override
  String get chess_sendChallenge => 'Uitdaging versturen';

  @override
  String get chess_postInvite => 'Uitnodiging plaatsen';

  @override
  String get chess_gameGone => 'Deze partij is niet meer beschikbaar.';

  @override
  String chess_playerYou(String name) {
    return '$name (jij)';
  }

  @override
  String get chess_toMoveChip => 'Aan zet';

  @override
  String get chess_statusYourMove => 'Jij bent aan zet';

  @override
  String chess_statusWaiting(String name) {
    return 'Wachten op $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name is aan zet';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Nog $time voor deze zet';
  }

  @override
  String get chess_statusOverdue => 'De tijd voor deze zet is om';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name biedt remise aan';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Het bord verschijnt bij de volgende zet.';

  @override
  String get chess_statusUnverified =>
      'Spelers nog niet bevestigd. Vraag om een update om ze te controleren.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Spelers niet bevestigd: deze telefoon heeft de uitnodiging niet gehoord.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Je zet is mogelijk niet verstuurd. Tik op ‘Om update vragen’ om hem opnieuw te versturen.';

  @override
  String get chess_actionResign => 'Opgeven';

  @override
  String get chess_actionOfferDraw => 'Remise aanbieden';

  @override
  String get chess_actionAcceptDraw => 'Remise accepteren';

  @override
  String get chess_actionClaimTimeout => 'Winst op tijd claimen';

  @override
  String get chess_actionNudge => 'Om update vragen';

  @override
  String get chess_actionNudgeTooltip =>
      'Vraag de spelers de laatste zet opnieuw te sturen';

  @override
  String get chess_resignConfirmTitle => 'Deze partij opgeven?';

  @override
  String get chess_resignConfirmBody => 'Je tegenstander wint.';

  @override
  String get chess_movesTitle => 'Zetten';

  @override
  String get chess_noMovesYet => 'Nog geen zetten';

  @override
  String get chess_movesMissed => '(gemist)';

  @override
  String get chess_promoteTitle => 'Promoveren tot';

  @override
  String get chess_pieceQueen => 'Dame';

  @override
  String get chess_pieceRook => 'Toren';

  @override
  String get chess_pieceBishop => 'Loper';

  @override
  String get chess_pieceKnight => 'Paard';

  @override
  String get chess_pieceKing => 'Koning';

  @override
  String get chess_piecePawn => 'Pion';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, wit';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, zwart';
  }

  @override
  String get chess_resultDraw => 'Remise';

  @override
  String chess_resultWon(String name) {
    return '$name heeft gewonnen';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Schaakmat';

  @override
  String get chess_endResignation => 'Opgave';

  @override
  String get chess_endTimeout => 'Op tijd';

  @override
  String get chess_endDrawAgreed => 'Remise overeengekomen';

  @override
  String get chess_endStalemate => 'Pat';

  @override
  String get chess_endInsufficient => 'Te weinig stukken voor mat';

  @override
  String get chess_endFiftyMoves => '50-zettenregel';

  @override
  String get chess_endRepetition => 'Herhaling';

  @override
  String get chess_endCancelled => 'Uitnodiging ingetrokken';

  @override
  String get chess_endDeclined => 'Uitdaging geweigerd';

  @override
  String get chess_endExpired => 'Uitnodiging verlopen';

  @override
  String get chess_endTaken => 'Iemand anders was eerder';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours u $minutes min';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days d $hours u';
  }

  @override
  String get chess_notificationSender => 'Schaken';

  @override
  String chess_notifyChallenge(String name) {
    return '$name heeft je uitgedaagd voor een partij';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name heeft je partij geaccepteerd';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name heeft je partij geaccepteerd. Je speelt wit en bent aan zet.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name heeft je uitdaging geweigerd';
  }

  @override
  String get chess_notifyTaken =>
      'Iemand anders heeft die partij eerder geaccepteerd';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Je partij is begonnen. Je speelt wit en bent aan zet.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name speelde $move. Je bent aan zet.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Je partij met $name is afgelopen';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name heeft opgegeven. Jij wint.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name biedt remise aan';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name heeft de remise geaccepteerd';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name heeft winst op tijd geclaimd';
  }

  @override
  String get messageUrlImageLoadFailed => 'Afbeelding kan niet worden geladen';

  @override
  String get repeater_accessRegionsTitle => 'Toegang en regio\'s';

  @override
  String get repeater_aclAdd => 'Companion toevoegen';

  @override
  String get repeater_aclAddAction => 'Companion toevoegen';

  @override
  String get repeater_aclEmpty => 'Geen companions in de ACL';

  @override
  String get repeater_aclInvalidPubkey =>
      'Voer de volledige openbare sleutel in (64 hex-tekens)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'ACL kan niet worden geladen: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Tik op vernieuwen om de ACL van de repeater te laden';

  @override
  String get repeater_aclManualAdd => 'Toevoegen';

  @override
  String get repeater_aclManualEntry => 'Openbare sleutel';

  @override
  String get repeater_aclManualEntryHelper =>
      'Volledige openbare sleutel in hex (64 tekens)';

  @override
  String get repeater_aclNoCompanionsFound => 'Geen companions gevonden';

  @override
  String get repeater_aclRefresh => 'ACL vernieuwen';

  @override
  String repeater_aclRemoveAction(String name) {
    return '$name verwijderen';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return '$name uit de ACL verwijderen?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Uit ACL verwijderen';

  @override
  String get repeater_aclRemoveTooltip => 'Uit ACL verwijderen';

  @override
  String get repeater_aclRole => 'Rol';

  @override
  String get repeater_aclRoleAdmin => 'Beheerder';

  @override
  String get repeater_aclRoleGuest => 'Gast';

  @override
  String get repeater_aclRoleReadOnly => 'Alleen lezen';

  @override
  String get repeater_aclRoleReadWrite => 'Lezen en schrijven';

  @override
  String get repeater_aclScreenTitle => 'Toegangscontrolelijst';

  @override
  String get repeater_aclSearch => 'Companions zoeken';

  @override
  String get repeater_aclTileSubtitle =>
      'Companions die op deze repeater mogen inloggen';

  @override
  String get repeater_aclTitle => 'Toegangscontrole';

  @override
  String get repeater_aclUnknownNode => 'Onbekende node';

  @override
  String get repeater_cliCommandCopied => 'Opdracht gekopieerd';

  @override
  String get repeater_cliResendCommand => 'Opdracht opnieuw verzenden';

  @override
  String get repeater_regionsAdd => 'Regio toevoegen';

  @override
  String get repeater_regionsAddAction => 'Regio toevoegen';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Subregio van $parent';
  }

  @override
  String get repeater_regionsDefault => 'Standaardregio';

  @override
  String get repeater_regionsDefaultHelper =>
      'Bereik dat wordt gebruikt voor het eigen verkeer van deze repeater';

  @override
  String get repeater_regionsDefaultNone => 'Geen';

  @override
  String get repeater_regionsEmpty => 'Geen regio\'s gedefinieerd';

  @override
  String get repeater_regionsFloodAllowed => 'Flood toegestaan';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Flooding toestaan';

  @override
  String get repeater_regionsFloodDenied => 'Flood geweigerd';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Flooding weigeren';

  @override
  String get repeater_regionsHasChildren =>
      'er zijn subregio\'s. Verwijder die eerst';

  @override
  String get repeater_regionsHome => 'Thuisregio';

  @override
  String get repeater_regionsHomeHelper =>
      'Waar deze repeater in de regioboom staat';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Regio\'s laden mislukt: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Tik op vernieuwen om regio\'s van de repeater te laden';

  @override
  String get repeater_regionsParent => 'Bovenliggende regio';

  @override
  String get repeater_regionsParentHelper =>
      'Optioneel. Plaatst de nieuwe regio onder een bestaande';

  @override
  String get repeater_regionsRefresh => 'Regio\'s vernieuwen';

  @override
  String repeater_regionsRemoveAction(String name) {
    return '$name verwijderen';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return '$name van de repeater verwijderen?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Regio verwijderen';

  @override
  String get repeater_regionsRemoveTooltip => 'Regio verwijderen';

  @override
  String get repeater_regionsScreenTitle => 'Repeaterregio\'s';

  @override
  String get repeater_regionsTileSubtitle =>
      'Flood-regio\'s en thuisregio van deze repeater';

  @override
  String get repeater_regionsTitle => 'Regio\'s';

  @override
  String get repeater_regionsWildcard => 'Zonder bereik (*)';

  @override
  String get repeater_startOta => 'OTA starten';

  @override
  String get repeater_startOtaConfirm =>
      'Hierdoor gaat de repeater naar de OTA-modus. Doorgaan?';

  @override
  String get repeater_startOtaSubtitle =>
      'Hierdoor gaat de repeater naar de OTA-modus';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Laatst verbonden $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => 'Net nog verbonden';

  @override
  String get deviceInfo_storage => 'Opslag';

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
  String get deviceInfo_device => 'Apparaat';

  @override
  String get deviceInfo_model => 'Model';

  @override
  String get deviceInfo_buildDate => 'Builddatum';

  @override
  String get deviceInfo_runningSince => 'Actief sinds';

  @override
  String get deviceInfo_radioClock => 'Apparaatklok';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration achter';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration voor';
  }

  @override
  String get deviceInfo_clockInSync => 'Synchroon';

  @override
  String get deviceInfo_connection => 'Verbinding';

  @override
  String get deviceInfo_link => 'Type';

  @override
  String get deviceInfo_connectedSince => 'Verbonden sinds';

  @override
  String get deviceInfo_lastConnected => 'Laatst verbonden';

  @override
  String get deviceInfo_signal => 'Signaal';

  @override
  String get deviceInfo_signalUpdated => 'Elke 10s bijgewerkt';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'Bluetooth-PIN';

  @override
  String get deviceInfo_pinFixed => 'Vast';

  @override
  String get deviceInfo_pinNotFixed => 'Niet vast';

  @override
  String get deviceInfo_pinNotFixedHint => 'Willekeurig of 123456';

  @override
  String get deviceInfo_reportPinNotFixed =>
      'Niet vast (willekeurig of standaard)';

  @override
  String get deviceInfo_locationSet => 'Ingesteld';

  @override
  String get deviceInfo_locationNotSet => 'Niet ingesteld';

  @override
  String get deviceInfo_showPin => 'PIN tonen';

  @override
  String get deviceInfo_hidePin => 'PIN verbergen';

  @override
  String get deviceInfo_frequency => 'Frequentie';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'TX-vermogen';

  @override
  String get deviceInfo_hashSize => 'Hashgrootte';

  @override
  String get deviceInfo_repeat => 'Herhalen';

  @override
  String get deviceInfo_on => 'Aan';

  @override
  String get deviceInfo_off => 'Uit';

  @override
  String get deviceInfo_airtimeDescription =>
      'Totaal sinds de radio is gestart';

  @override
  String get deviceInfo_privacy => 'Privacy';

  @override
  String get deviceInfo_transmit => 'Zenden';

  @override
  String get deviceInfo_receive => 'Ontvangen';

  @override
  String get deviceInfo_telemetryDescription =>
      'Van je radio, bijgewerkt als de pagina opent of wordt vernieuwd';

  @override
  String get deviceInfo_asText => 'Als tekst';

  @override
  String get deviceInfo_viewAsText => 'Bekijken als tekst';

  @override
  String get deviceInfo_copied => 'Apparaatinformatie gekopieerd';

  @override
  String get deviceInfo_saved => 'Apparaatinformatie opgeslagen';

  @override
  String get deviceInfo_reportGenerated => 'Aangemaakt';

  @override
  String get deviceInfo_protocolVersion => 'Protocolversie';

  @override
  String get deviceInfo_customVars => 'Aangepaste variabelen';

  @override
  String get deviceInfo_maxTxPower => 'Max. TX-vermogen';

  @override
  String get deviceInfo_noiseFloor => 'Ruisvloer';

  @override
  String get deviceInfo_lastRssi => 'Laatste RSSI';

  @override
  String get deviceInfo_lastSnr => 'Laatste SNR';

  @override
  String deviceInfo_db(String db) {
    return '$db dB';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '${days}d ${hours}u';
  }

  @override
  String deviceInfo_durationHours(int hours, int minutes) {
    return '${hours}u ${minutes}m';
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
      other: '$days dagen',
      one: '$days dag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen',
      one: '$days dag',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forMinutes(int minutes) {
    return '$minutes min.';
  }

  @override
  String deviceInfo_forSeconds(int seconds) {
    return '$seconds sec.';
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
  String get shareContact_title => 'Contact delen';

  @override
  String get shareContact_scanHint => 'Scan om dit contact toe te voegen';

  @override
  String get shareContact_copyKey => 'Sleutel kopiëren';

  @override
  String get shareContact_shareFailed => 'Kan het contact niet delen';

  @override
  String get shareContact_info =>
      'Om rechtstreeks met iemand te chatten, moeten jullie elkaar allebei in je contacten hebben.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Deelnemen aan #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'Dit voegt een openbaar hashtagkanaal toe. Iedereen kan deelnemen.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'Dit voegt een community-hashtagkanaal toe voor $community. Alleen leden van die community kunnen deelnemen.';
  }

  @override
  String get chat_joinHashtagAction => 'Deelnemen';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Deelnemen aan #$tag is mislukt';
  }

  @override
  String get mention_suggestions => 'Vermeldingssuggesties';

  @override
  String get mention_recent => 'Recent';

  @override
  String get repeater_deviceInfoSubtitle =>
      'Firmware en informatie over de operator';

  @override
  String get repeaterInfo_operatorInfo => 'Informatie over de operator';

  @override
  String get repeaterInfo_firmwareCopied => 'Firmwareversie gekopieerd';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Gebaseerd op MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Build $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied =>
      'Informatie over de operator gekopieerd';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Geen antwoord van de repeater';

  @override
  String get repeaterInfo_needsFirmware =>
      'De firmware van deze repeater deelt geen versie of informatie over de operator. Hiervoor is v1.12 of nieuwer nodig.';

  @override
  String get repeaterInfo_adminDetails => 'Beheerdersdetails';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Alleen opgevraagd als je erop tikt';

  @override
  String get repeaterInfo_tapToLoad => 'Tik om op te vragen';

  @override
  String get repeaterInfo_lastReset => 'Laatste herstart';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Uitschakeling: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware =>
      'Niet ondersteund door deze firmware';

  @override
  String get repeaterInfo_notOnBoard => 'Niet beschikbaar op dit board';

  @override
  String get repeaterInfo_power => 'Voeding';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Zonnepaneel: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Extern: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Opladen: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: geen antwoord';
  }

  @override
  String get common_yes => 'Ja';

  @override
  String get common_no => 'Nee';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Niet ingesteld';

  @override
  String get mcoimg_drawAction => 'Afbeelding tekenen (MCOimg)';

  @override
  String get mcoimg_received => 'Afbeelding ontvangen';

  @override
  String get mcoimg_cannotSend => 'MCOimg past niet in één pakket';

  @override
  String get mcoimg_saved => 'Afbeelding opgeslagen';

  @override
  String get mcoimg_startTitle => 'Een tekening verzenden';

  @override
  String get mcoimg_drawNew => 'Een nieuwe MCOimg tekenen';

  @override
  String get mcoimg_drawShapes => 'Tekenen met vormen en tekst';

  @override
  String get mcoimg_importPicture => 'Een afbeelding importeren';

  @override
  String get mcoimg_couldNotReadImage =>
      'Die afbeelding kan niet worden gelezen';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes B)';
  }

  @override
  String get mcoimg_importTitle => 'Afbeelding importeren';

  @override
  String get mcoimg_size => 'Grootte';

  @override
  String get mcoimg_palette => 'Palet';

  @override
  String get mcoimg_paletteMonochrome => 'Monochroom';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => 'Dithering';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return '$profile, $width × $height gebruikt om in één pakket te passen';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bytes · 1 pakket';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bytes · 1 pakket · PAST NIET';
  }

  @override
  String get mcoimg_useInEditor => 'Gebruiken in editor';

  @override
  String get mcoimg_transportChannelData => 'Kanaaldata';

  @override
  String get mcoimg_transportChannelText => 'Kanaaltekst';

  @override
  String get mcoimg_transportDirectMessage => 'Direct bericht';

  @override
  String get mcoimg_sendTitle => 'MCOimg verzenden';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget bytes';
  }

  @override
  String get mcoimg_airtime => 'Zendtijd';

  @override
  String get mcoimg_airtimeUnknown => 'onbekend';

  @override
  String get mcoimg_conversionWarning =>
      'Deze codering zet de tekening om; kleuren of bewerkbaarheid kunnen veranderen.';

  @override
  String get mcoimg_doesNotFit => 'Past niet';

  @override
  String get mcoimg_saveAsPng => 'Opslaan als PNG';

  @override
  String get mcoimg_copyPayload => 'Payload kopiëren';

  @override
  String get mcoimg_payloadCopied => 'Afbeeldingspayload gekopieerd';

  @override
  String get mcoimg_unsupportedFormat => 'Afbeeldingsformaat niet ondersteund';

  @override
  String get mcoimg_decodeFailed => 'Deze afbeelding kan niet worden getoond';

  @override
  String get mcoimg_editorTitle => 'MCOimg tekenen';

  @override
  String get mcoimg_textTitle => 'Tekst';

  @override
  String get mcoimg_textHint => 'Te tekenen tekst';

  @override
  String get mcoimg_canvasSize => 'Tekenvlak';

  @override
  String get mcoimg_previewAndSend => 'Voorbeeld & verzenden';

  @override
  String get mcoimg_toolPencil => 'Potlood';

  @override
  String get mcoimg_toolEraser => 'Gum';

  @override
  String get mcoimg_toolFill => 'Vullen';

  @override
  String get mcoimg_toolPickColor => 'Kleur kiezen';

  @override
  String get mcoimg_toolDot => 'Punt';

  @override
  String get mcoimg_toolLine => 'Lijn';

  @override
  String get mcoimg_toolRectangle => 'Rechthoek';

  @override
  String get mcoimg_toolEllipse => 'Ellips';

  @override
  String get mcoimg_redo => 'Opnieuw';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes bytes te veel';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Geschatte zendtijd (1 pakket, deze radio)';

  @override
  String get mcoimg_encoding => 'Coderen…';

  @override
  String get mcoimg_compressingFurther =>
      'Er wordt gezocht naar een kleinere codering. Je kunt nu al verzenden.';

  @override
  String get mcoimg_senderNameUnknown =>
      'Verzenden kan zodra de naam van de radio bekend is.';

  @override
  String get mcoimg_radioDisconnected =>
      'Verbind een radio om deze afbeelding te verzenden.';

  @override
  String get mcoimg_previewFailed =>
      'Deze codering werd niet correct teruggedecodeerd en kan niet worden verzonden.';

  @override
  String get mcoimg_encodeFailed =>
      'Deze tekening kan niet worden gecodeerd. Probeer minder kleuren of minder tekst.';

  @override
  String get mcoimg_flattenToV3 =>
      'Platmaken naar v3 (niet bewerkbaar, tekst wordt pixels)';

  @override
  String get mcoimg_flattenWarning =>
      'Lijnen, vormen en tekst worden pixels. Ontvangers kunnen ze niet bewerken.';

  @override
  String get mcoimg_keepEditing => 'Verder bewerken';

  @override
  String get mcoimg_sendFailed =>
      'De afbeelding is niet verzonden. Je tekening blijft bewaard.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'De radio heeft de afbeelding niet bevestigd, dus mogelijk is die niet verzonden. Je tekening blijft bewaard.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'De afbeelding past niet meer in één pakket. Je tekening blijft bewaard.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'De verbinding is gewijzigd. Controleer het voorbeeld en verzend opnieuw.';

  @override
  String get mcoimg_imagePreview => 'Afbeelding';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Originele tekst';

  @override
  String get mcoimg_sendFailedRow => 'Niet verzonden';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Niet bevestigd';

  @override
  String get mcoimg_toolSelect => 'Selecteren en verplaatsen';

  @override
  String get mcoimg_toolPan => 'Weergave verplaatsen';

  @override
  String get mcoimg_toolPath => 'Pad';

  @override
  String get mcoimg_toolWave => 'Curve';

  @override
  String get mcoimg_strokeColor => 'Lijnkleur';

  @override
  String get mcoimg_fillColor => 'Vulkleur';

  @override
  String get mcoimg_noFill => 'Geen vulling';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Lijndikte $width';
  }

  @override
  String get mcoimg_thinner => 'Dunnere lijn';

  @override
  String get mcoimg_thicker => 'Dikkere lijn';

  @override
  String get mcoimg_closedShape => 'Gesloten vorm';

  @override
  String get mcoimg_finishPath => 'Pad afronden';

  @override
  String get mcoimg_layers => 'Lagen';

  @override
  String get mcoimg_pixelLayer => 'Pixellaag';

  @override
  String mcoimg_layerText(String text) {
    return 'Tekst: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Groep';

  @override
  String get mcoimg_bringForward => 'Naar voren';

  @override
  String get mcoimg_sendBackward => 'Naar achteren';

  @override
  String get mcoimg_showLayer => 'Laag tonen';

  @override
  String get mcoimg_hideLayer => 'Laag verbergen';

  @override
  String get mcoimg_hiddenNotSent =>
      'Verborgen lagen blijven hier, maar worden niet verzonden.';

  @override
  String get mcoimg_applyStyle => 'Huidige kleuren en dikte gebruiken';

  @override
  String get mcoimg_editText => 'Tekst bewerken';

  @override
  String get mcoimg_deeperCurve => 'Diepere curve';

  @override
  String get mcoimg_shallowerCurve => 'Ondiepere curve';

  @override
  String get mcoimg_flipCurve => 'Curve omdraaien';

  @override
  String get mcoimg_zoomIn => 'Inzoomen';

  @override
  String get mcoimg_zoomOut => 'Uitzoomen';

  @override
  String get mcoimg_fitToView => 'Passend maken';

  @override
  String get mcoimg_pixelGrid => 'Pixelraster';

  @override
  String get mcoimg_customSize => 'Eigen formaat';

  @override
  String get mcoimg_width => 'Breedte';

  @override
  String get mcoimg_height => 'Hoogte';

  @override
  String get mcoimg_sizeRange => '1 tot 256';

  @override
  String get mcoimg_apply => 'Toepassen';

  @override
  String get mcoimg_pixelPresets => 'Pixeltekening';

  @override
  String get mcoimg_vectorPresets => 'Vormen en tekst';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Grijstinten $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Breed bereik $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Huidig palet';

  @override
  String get mcoimg_paletteRemapNote =>
      'Al getekende kleuren veranderen in de dichtstbijzijnde kleur van het nieuwe palet.';

  @override
  String get mcoimg_customColor => 'Eigen kleur';

  @override
  String get mcoimg_customColorRequested => 'Gevraagd';

  @override
  String get mcoimg_customColorNearest => 'Dichtstbijzijnde in palet';

  @override
  String get mcoimg_red => 'Rood';

  @override
  String get mcoimg_green => 'Groen';

  @override
  String get mcoimg_blue => 'Blauw';

  @override
  String get mcoimg_useColor => 'Kleur gebruiken';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Kleur $hex';
  }

  @override
  String get mcoimg_transparent => 'Transparant';

  @override
  String get mcoimg_clearTitle => 'Tekenvlak wissen?';

  @override
  String get mcoimg_clearMessage =>
      'Alles wat je hebt getekend wordt verwijderd.';

  @override
  String get mcoimg_discardTitle => 'Deze tekening weggooien?';

  @override
  String get mcoimg_discardMessage =>
      'Je wijzigingen in deze tekening gaan verloren.';

  @override
  String get mcoimg_discard => 'Weggooien';

  @override
  String get mcoimg_tooManyColors =>
      'Deze tekening gebruikt al 64 kleuren. Kies een kleur die al wordt gebruikt.';

  @override
  String get mcoimg_noTransparentColor =>
      'Elke kleur van dit palet komt in de afbeelding voor, dus er is er geen over om als transparant te markeren.';

  @override
  String get mcoimg_transparencyDropped =>
      'Dit palet heeft geen kleur over voor transparantie, dus doorzichtige delen zijn nu wit.';

  @override
  String get mcoimg_textUnsupported =>
      'Deze tekst bevat tekens die niet kunnen worden verzonden.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Tekstgrootte $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'Vak reikt tot de rechterrand';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Vakbreedte $width';
  }

  @override
  String get mcoimg_alignLeft => 'Links';

  @override
  String get mcoimg_alignCenter => 'Midden';

  @override
  String get mcoimg_alignRight => 'Rechts';

  @override
  String get mcoimg_sizePending => 'Grootte meten…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget bytes · past';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget bytes · $over te veel';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Tekenvlak, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Meer opties';

  @override
  String get mcoimg_textSheetTitle => 'Tekst';

  @override
  String get mcoimg_importTooLarge =>
      'Die afbeelding is te groot om te importeren';

  @override
  String get mcoimg_importCrop => 'Bijsnijden';

  @override
  String get mcoimg_cropAspectOriginal => 'Origineel';

  @override
  String get mcoimg_cropAspectSquare => 'Vierkant';

  @override
  String get mcoimg_cropAspectFree => 'Vrij';

  @override
  String get mcoimg_cropReset => 'Bijsnijden resetten';

  @override
  String get mcoimg_cropAreaLabel =>
      'Bijsnijdgebied. Sleep om te verplaatsen, of sleep een hoek om het formaat te wijzigen.';

  @override
  String get mcoimg_importPreview => 'Voorbeeld';

  @override
  String get mcoimg_importOriginal => 'Origineel';

  @override
  String get mcoimg_importResult => 'Zoals verzonden';

  @override
  String get mcoimg_importQuality => 'Grootte en kleuren';

  @override
  String get mcoimg_scaling => 'Schaling';

  @override
  String get mcoimg_scalingPixelArt => 'Pixelart';

  @override
  String get mcoimg_scalingPhoto => 'Foto';

  @override
  String get mcoimg_scalingHelp =>
      'Pixelart behoudt harde randen en exacte kleuren. Foto mengt naburige pixels voor zachtere overgangen.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count kleuren';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count grijstinten';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count kleuren, uitgebreide set';
  }

  @override
  String get mcoimg_paletteExact =>
      'Dit palet bevat elke kleur van de afbeelding.';

  @override
  String get mcoimg_transparency => 'Transparantie';

  @override
  String get mcoimg_transparencyHelp =>
      'MCOimg-pixels zijn ofwel volledig doorzichtig ofwel dekkend. Deels doorzichtige pixels worden transparant of gemengd met een achtergrondkleur.';

  @override
  String get mcoimg_transparencyKeep => 'Transparant houden';

  @override
  String get mcoimg_transparencyFill => 'Achtergrond vullen';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Transparant onder $percent% dekking';
  }

  @override
  String get mcoimg_backgroundColor => 'Achtergrondkleur';

  @override
  String get mcoimg_colorWhite => 'Wit';

  @override
  String get mcoimg_colorLightGray => 'Lichtgrijs';

  @override
  String get mcoimg_colorDarkGray => 'Donkergrijs';

  @override
  String get mcoimg_colorBlack => 'Zwart';

  @override
  String get mcoimg_colorRed => 'Rood';

  @override
  String get mcoimg_colorGreen => 'Groen';

  @override
  String get mcoimg_colorBlue => 'Blauw';

  @override
  String get mcoimg_colorYellow => 'Geel';

  @override
  String get mcoimg_bytesLabel => 'Bytes';

  @override
  String get mcoimg_format => 'Formaat';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Voorbeeld bijwerken…';

  @override
  String get mcoimg_tryHarder => 'Beter zoeken';

  @override
  String get mcoimg_tryHarderHelp =>
      'Zoekt langer naar een kleinere codering. Dit kan even duren.';

  @override
  String get mcoimg_tryingHarder => 'Beter zoeken…';

  @override
  String get mcoimg_tooBigTitle => 'Te groot om zo te verzenden';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Het is $over bytes boven de limiet voor één pakket. Je kunt het nog steeds in de editor openen en vereenvoudigen, of een kleiner formaat of palet kiezen.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'In plaats daarvan als foto verzenden';

  @override
  String get mcoimg_optimizeToFit => 'Optimaliseren voor één pakket';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'De tekening past niet in één pakket. Kies een versie die wel past. Er verandert niets totdat je er een kiest.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Nu';

  @override
  String get mcoimg_fitExactPalette => 'Zelfde kleuren, kleiner palet';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Minder kleuren: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Kleiner: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Geen kleinere versie past. Vereenvoudig de tekening of gebruik minder kleuren.';

  @override
  String get mcoimg_fitSearching => 'Passende versies zoeken…';

  @override
  String get mcoimg_useThisVersion => 'Deze versie gebruiken';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes bytes';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name begon een schaakpartij met $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name speelde $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name gaf op';
  }

  @override
  String get chess_noticeWatch => 'Kijken';

  @override
  String get appSettings_gameNotices => 'Spelmeldingen in kanalen';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Toont schaakpartijen in de kanaalchat. Je kunt ze voor één kanaal verbergen via het menu. Verbergen stopt het spel niet.';

  @override
  String get channels_gameNotices => 'Spelmeldingen';

  @override
  String get channels_gameNoticesShown => 'Zichtbaar in dit kanaal';

  @override
  String get channels_gameNoticesHidden => 'Verborgen in dit kanaal';

  @override
  String get channels_gameNoticesDefault => 'Volgens de app-instelling';

  @override
  String get chess_moveConfirmTitle => 'Deze zet spelen?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Weet je zeker dat je $move wilt spelen?';
  }

  @override
  String get chess_moveConfirmPlay => 'Zet spelen';

  @override
  String get companionCli_title => 'Companion-CLI';

  @override
  String get companionCli_noReply => 'Geen antwoord ontvangen.';

  @override
  String get companionCli_requiresFirmware =>
      'Vereist firmware v1.18+ (ver code 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Opdrachten uitvoeren op deze companion-radio';

  @override
  String get settings_contactsAndPrivacy => 'Contacten en privacy';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Tekstgrootte in chats: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'Je kunt ook met twee vingers knijpen in een chat';

  @override
  String get appSettings_chatTextSizeSample => 'Zo zien je berichten eruit.';

  @override
  String get appSettings_chatTextSizeReset => 'Standaardgrootte herstellen';

  @override
  String get chat_messagePrivately => 'Privé bericht sturen';

  @override
  String chat_senderNotHeard(String name) {
    return 'Nog geen advert van $name ontvangen, dus je kunt geen privébericht sturen.';
  }

  @override
  String get chat_addSenderTitle => 'Aan contacten toevoegen?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name staat niet in je contacten. Toevoegen om een privébericht te sturen?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Welke $name?';
  }

  @override
  String get chat_pickSenderSubtitle => 'Meer dan één node gebruikt deze naam';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Contacten vol ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Kies een contact om te vervangen door $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'De contacten zijn vol en allemaal favoriet. Verwijder er eerst een.';

  @override
  String get chat_leastRecentlyActive => 'langst niet actief';

  @override
  String get chat_replaceContactTitle => 'Contact vervangen?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return '$oldName uit de contacten van de radio verwijderen en $newName toevoegen? De chatgeschiedenis met $oldName blijft bewaard.';
  }

  @override
  String get chat_replaceContactConfirm => 'Vervangen';

  @override
  String get shareChannel_title => 'Kanaal delen';

  @override
  String get shareChannel_scanHint =>
      'Scan deze code om mee te doen met het kanaal';

  @override
  String get shareChannel_warning =>
      'Iedereen met deze code kan in dit kanaal lezen en schrijven. Deel hem alleen met mensen die je vertrouwt.';

  @override
  String get shareChannel_copyLink => 'Link kopiëren';

  @override
  String get shareChannel_linkCopied => 'Kanaallink gekopieerd';

  @override
  String get shareChannel_shareFailed => 'Kanaal delen is niet gelukt';

  @override
  String channelSender_options(String name) {
    return 'Opties voor $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Geen radio\'s gevonden';

  @override
  String get scanner_checkRadioOn => 'Staat de radio aan en is hij dichtbij?';

  @override
  String get scanner_checkNotInUse =>
      'Is hij al verbonden met een andere telefoon of app? Verbreek daar eerst de verbinding.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Staat Bluetooth aan en mag deze app het gebruiken?';

  @override
  String get scanner_scanFailedTitle => 'Het scannen is niet gelukt';

  @override
  String get scanner_scanFailedMessage =>
      'Zet Bluetooth uit en weer aan en tik dan op Scannen.';

  @override
  String get scanner_locationOffMessage =>
      'Deze Android-versie heeft Locatie nodig om Bluetooth-apparaten te vinden. Zet Locatie aan en tik dan op Scannen.';

  @override
  String get scanner_notAllowedTitle => 'Deze app mag Bluetooth niet gebruiken';

  @override
  String get scanner_notAllowedMessage =>
      'Open de instellingen van je apparaat, sta Bluetooth toe voor deze app en tik dan weer op Scannen.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Open de Android-instellingen, dan Apps, deze app en Rechten. Sta Apparaten in de buurt toe (op Android 11 of ouder: Locatie) en tik dan weer op Scannen.';

  @override
  String get login_passwordRejected =>
      'Dat wachtwoord is niet geaccepteerd. Controleer het en probeer opnieuw.';

  @override
  String get login_noAnswer =>
      'Geen antwoord. Misschien staat het uit of is het buiten bereik, of is het wachtwoord fout: dan komt er vaak geen antwoord. Controleer het wachtwoord of wijzig hier de routering en probeer opnieuw.';

  @override
  String get login_notSent =>
      'De login kon niet worden verzonden. Controleer of je radio nog verbonden is en probeer opnieuw.';

  @override
  String get login_usingSavedPassword =>
      'Inloggen met je opgeslagen wachtwoord…';

  @override
  String get snrIndicator_about =>
      'Dit pictogram laat zien hoe goed je radio repeaters in de buurt hoort. Meer streepjes betekent een sterker signaal.';

  @override
  String get snrIndicator_noneHeard =>
      'Je radio heeft nog geen repeater rechtstreeks gehoord. Gebeurt dat, dan zie je hier het signaal en kun je erop tikken voor de lijst.';

  @override
  String get contacts_showOnMap => 'Op kaart tonen';

  @override
  String get contacts_myCode => 'Mijn code';

  @override
  String get nav_chats => 'Chats';

  @override
  String get chats_search => 'Zoek in chats en berichten';

  @override
  String get chats_filterPeople => 'Mensen';

  @override
  String get chats_noUnread => 'Niets ongelezen';

  @override
  String get chats_noPeople => 'Nog geen berichten met mensen';

  @override
  String get chats_noPeopleHint =>
      'Kies een contact om te schrijven. Je gesprekken verschijnen dan hier.';

  @override
  String get chats_empty => 'Nog geen chats';

  @override
  String get chats_emptyHint =>
      'Tik op + om iemand te schrijven of een kanaal toe te voegen. Je gesprekken verschijnen hier.';

  @override
  String get chats_new => 'Nieuwe chat of kanaal';

  @override
  String get chats_messageContact => 'Bericht aan een contact';

  @override
  String get chats_noContactsHint =>
      'Voeg eerst een contact toe, dan kun je dat schrijven.';

  @override
  String get chats_manageChannels => 'Kanalen beheren';

  @override
  String get chats_pin => 'Bovenaan vastzetten';

  @override
  String get chats_unpin => 'Losmaken';

  @override
  String get chats_pinned => 'Vastgezet';

  @override
  String get chats_markAllReadConfirm =>
      'Alle chats en kanalen als gelezen markeren? Dit kan niet ongedaan worden gemaakt.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Berichten';

  @override
  String get chats_nothingFound => 'Niets gevonden';

  @override
  String chats_showAll(int count) {
    return 'Alles tonen ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'De nieuwste berichten worden getoond: $count. Typ meer om verder te zoeken.';
  }

  @override
  String get radioStats_dotHint =>
      'De stip in de bovenbalk knippert terwijl je radio zendt of ontvangt.';

  @override
  String get pathTrace_notAvailableHint =>
      'Een knooppunt op de route is mogelijk buiten bereik of uitgeschakeld.';

  @override
  String get settingsSearch_hint => 'Instellingen zoeken';

  @override
  String get settingsSearch_noResults => 'Geen overeenkomende instellingen';

  @override
  String get settingsSearch_wordsNodeName =>
      'mijn naam, gebruikersnaam, bijnaam, hernoemen, naam wijzigen';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, frequentie, bereik, voorinstelling, band';

  @override
  String get settingsSearch_wordsTxPower =>
      'zendvermogen, signaalsterkte, bereik, zender';

  @override
  String get settingsSearch_wordsLocation =>
      'positie, GPS, coördinaten, waar ik ben, plek';

  @override
  String get settingsSearch_wordsShareLocation =>
      'mijn locatie delen, mijn locatie verbergen, positie, volgen, tracking';

  @override
  String get settingsSearch_wordsTelemetry =>
      'sensoren, temperatuur, batterij, accu, metingen';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'mensen toevoegen, nieuwe contacten, personen opslaan, automatisch accepteren';

  @override
  String get settingsSearch_wordsTheme =>
      'donkere modus, nachtmodus, lichte modus, uiterlijk, weergave';

  @override
  String get settingsSearch_wordsColorTheme =>
      'kleuren, kleur, stijl, achtergrond';

  @override
  String get settingsSearch_wordsTextSize =>
      'lettergrootte, grotere tekst, grote letters, vergroten, zoom';

  @override
  String get settingsSearch_wordsLanguage =>
      'taal wijzigen, Nederlands, Engels, spraak';

  @override
  String get settingsSearch_wordsNotifications =>
      'meldingen, geluiden, geluid, dempen, stil';

  @override
  String get settingsSearch_wordsImages =>
      'foto\'s, foto, plaatjes, afbeelding, camera';

  @override
  String get settingsSearch_wordsBattery =>
      'batterijpercentage, verkeerd batterijniveau, lading, opladen, accu';

  @override
  String get settingsSearch_wordsUnits =>
      'kilometers, mijlen, afstand, meters, voet';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'kaart downloaden, kaart opslaan, geen internet, zonder bereik';

  @override
  String get settingsSearch_wordsMapType =>
      'satelliet, kaartstijl, kaarttype, topografisch, terrein';

  @override
  String get settingsSearch_wordsFilter =>
      'spam, blokkeren, berichten verbergen, rommel, reclame, woorden dempen';

  @override
  String get settingsSearch_wordsTranslation =>
      'vertalen, vertaler, vreemde taal, berichten vertalen';

  @override
  String get settingsSearch_wordsBackup =>
      'gegevens opslaan, overzetten, nieuwe telefoon, importeren, exporteren, reservekopie';

  @override
  String get settingsSearch_wordsReboot =>
      'herstarten, resetten, vastgelopen, bevroren, reageert niet';

  @override
  String get settingsSearch_wordsDelete =>
      'verwijderen, wissen, leegmaken, opschonen, resetten';

  @override
  String get settingsSearch_wordsClock =>
      'klok, verkeerde tijd, datum, klok gelijkzetten';

  @override
  String get settingsSearch_wordsLogs =>
      'probleem melden, problemen oplossen, diagnose, fouten, bug';

  @override
  String get settingsSearch_wordsAbout => 'appversie, licenties, hulp, info';

  @override
  String get radioStats_noRepeaters => 'Geen in de laatste 30 minuten';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pakketten',
      one: '1 pakket',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Gehoorde repeaters';

  @override
  String get repeatersHeard_info =>
      'Repeaters die je radio in de laatste 30 minuten hoorde (adverts, flood-pakketten en zoekantwoorden)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Repeaters ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Sorteren: $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString van $totalString';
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
      other: '$countString van $totalString pakketten',
      one: '$countString van 1 pakket',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first of $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first of $count meer',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Welke?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Deze contacten delen de ID $id, dus de app kan niet zien welke je radio hoorde';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Repeaters identificeren';

  @override
  String get repeatersHeard_identifyDescription =>
      'Vraagt repeaters binnen bereik zich bekend te maken, zodat stille repeaters in de lijst komen en gedeelde ID\'s een naam krijgen';

  @override
  String get repeatersHeard_identifySend => 'Verzoek verzenden';

  @override
  String get repeatersHeard_identifySent =>
      'Verzoek verzonden. Antwoorden kunnen een paar seconden duren.';

  @override
  String get repeatersHeard_sortPackets => 'Pakketten';

  @override
  String get repeatersHeard_sortLastHeard => 'Laatst gehoord';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Gehoorde pakketten';

  @override
  String packetsHeard_description(int count) {
    return 'Nieuwste eerst. De app bewaart de laatste $count';
  }

  @override
  String get packetsHeard_empty =>
      'Pakketten die je radio hoort, verschijnen hier';

  @override
  String get packetsHeard_noMatches =>
      'Geen pakketten komen overeen met je filter';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieuw',
      one: '1 nieuw',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieuwe pakketten tonen',
      one: '1 nieuw pakket tonen',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Pakketten';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Pakketten ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Pakketten ($shown van $total)';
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
  String get packetsHeard_duplicates => 'Duplicaten';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent% van $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Alleen pakketten tonen die meer dan eens zijn gehoord';

  @override
  String get packetsHeard_averageHops => 'Gem. hops';

  @override
  String packetsHeard_maxHops(int count) {
    return 'max. $count';
  }

  @override
  String get packetsHeard_perMinute => 'Per minuut';

  @override
  String get packetsHeard_average => 'gem.';

  @override
  String get packetsHeard_types => 'Types';

  @override
  String get packetsHeard_tapToFilter => 'Tik om te filteren';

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
  String get packetsHeard_clearFilter => 'Filter wissen';

  @override
  String get packetsHeard_typeAdvert => 'Advert';

  @override
  String get packetsHeard_typeChannelMessage => 'Kanaalbericht';

  @override
  String get packetsHeard_typeChannelData => 'Kanaaldata';

  @override
  String get packetsHeard_typeDirectMessage => 'Direct bericht';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Pad';

  @override
  String get packetsHeard_typeTrace => 'Trace';

  @override
  String get packetsHeard_typeRequest => 'Verzoek';

  @override
  String get packetsHeard_typeResponse => 'Antwoord';

  @override
  String get packetsHeard_typeAnonRequest => 'Anoniem verzoek';

  @override
  String get packetsHeard_typeControl => 'Besturing';

  @override
  String get packetsHeard_typeMultipart => 'Meerdelig';

  @override
  String get packetsHeard_typeRaw => 'Ruw';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Type $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Onleesbaar';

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
    return 'Gehoord $number van $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Duplicaat $number';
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
    return '$count meer';
  }

  @override
  String get packetsHeard_markYours => 'Van jou';

  @override
  String get packetsHeard_markYourScan => 'Jouw zoekactie';

  @override
  String get packetsHeard_markNew => 'Nieuw';

  @override
  String get packetsHeard_markBadSignature => 'Ongeldige handtekening';

  @override
  String get packetsHeard_otherChannel => 'Ander kanaal';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Kanaal $hash';
  }

  @override
  String get packetsHeard_encrypted => 'versleuteld';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Afbeelding van $sender · deel $part van $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Afbeelding van $sender · hersteldeel';
  }

  @override
  String get packetsHeard_picture => 'Afbeelding';

  @override
  String packetsHeard_dataType(String type) {
    return 'Datatype $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Bevestigt je bericht';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'delen',
      one: 'deel',
    );
    return 'nog $count $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'hops',
      one: 'hop',
    );
    return '$done van $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'klaar';

  @override
  String get packetsHeard_discoverRequest => 'Zoekverzoek';

  @override
  String get packetsHeard_discoverAnswer => 'Zoekantwoord';

  @override
  String packetsHeard_tag(String tag) {
    return 'tag $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'hoorde je met $snr';
  }

  @override
  String get packetsHeard_time => 'Tijd';

  @override
  String get packetsHeard_path => 'Pad';

  @override
  String get packetsHeard_pathZeroHop => 'Rechtstreeks van de afzender gehoord';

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
    return 'nog $count $_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'regio $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Onbekende regio';

  @override
  String get packetsHeard_regionNowhere => 'Niet doorgestuurd';

  @override
  String get packetsHeard_allRegions => 'alle regio\'s';

  @override
  String get packetsHeard_signal => 'Signaal';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Eerst gehoord';

  @override
  String get packetsHeard_sentAt => 'Verzonden om';

  @override
  String get packetsHeard_compression => 'Compressie';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Sleutel';

  @override
  String get packetsHeard_name => 'Naam';

  @override
  String get packetsHeard_location => 'Locatie';

  @override
  String get packetsHeard_locationNotShared => 'Niet gedeeld';

  @override
  String get packetsHeard_signedAt => 'Ondertekend om';

  @override
  String get packetsHeard_snrPerHop => 'SNR per hop';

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
    return 'ongeveer $ms ms zendtijd';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'ongeveer $seconds s zendtijd';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Header',
      'transportCodes': 'Transportcodes',
      'pathLength': 'Padlengte',
      'path': 'Pad',
      'snrs': 'SNR\'s',
      'destination': 'Bestemming',
      'source': 'Bron',
      'senderKey': 'Afzendersleutel',
      'mac': 'MAC',
      'encrypted': 'Versleuteld',
      'channelHash': 'Kanaalhash',
      'publicKey': 'Openbare sleutel',
      'timestamp': 'Tijdstempel',
      'signature': 'Handtekening',
      'flags': 'Vlaggen',
      'location': 'Locatie',
      'features': 'Functies',
      'name': 'Naam',
      'ackCode': 'ACK-code',
      'multipart': 'Delen',
      'tag': 'Tag',
      'authCode': 'Auth-code',
      'traceFlags': 'Vlaggen',
      'traceRoute': 'Route',
      'controlType': 'Subtype',
      'typeFilter': 'Typefilter',
      'since': 'Sinds',
      'snr': 'SNR',
      'key': 'Sleutel',
      'other': 'Data',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Transport-flood',
      'flood': 'Flood',
      'direct': 'Direct',
      'other': 'Transport-direct',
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
    return '$width-byte-ID\'s';
  }

  @override
  String get packetsHeard_decrypted => 'ontsleuteld';

  @override
  String get packetsHeard_signatureValid => 'Komt overeen met de sleutel';

  @override
  String get packetsHeard_sinceAny => 'Altijd';

  @override
  String get packetsHeard_copyAll => 'Alles kopiëren';

  @override
  String packetsHeard_copyValue(String name) {
    return '$name kopiëren';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return '$name gekopieerd';
  }

  @override
  String get packetsHeard_bytesCopied => 'Pakketbytes gekopieerd';

  @override
  String get packetsHeard_openContact => 'Contact openen';

  @override
  String get packetsHeard_viewPath => 'Pad bekijken';

  @override
  String get radioStats_sectionRepeaters => 'Geziene repeaters';

  @override
  String get radioStats_settingsSummary =>
      'Signaal, pakketten, repeaters en zendtijd';

  @override
  String get radioStats_noReply =>
      'Nog geen antwoord van de radio. Radiostatistieken vereisen companion-firmware v1.11 of nieuwer';

  @override
  String radioStats_signalDescription(String span) {
    return 'Ruisvloer en de pakketten die je radio hoorde, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Ruisvloer en pakket-RSSI, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Ruisvloer $min tot $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'Pakket-RSSI $min tot $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Ruisvloer';

  @override
  String get radioStats_legendPackets => 'Pakket-RSSI';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get radioStats_axisNow => 'nu';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'pakketten per minuut';

  @override
  String get radioStats_axisSecondsPerMinute => 'seconden zendtijd per minuut';

  @override
  String get radioStats_sectionPackets => 'Recente pakketten';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Pakketten die je radio hoorde, $span';
  }

  @override
  String get radioStats_lastPacket => 'Laatste pakket';

  @override
  String radioStats_secondsAgo(int seconds) {
    return '${seconds}s geleden';
  }

  @override
  String get radioStats_heard => 'Gehoord';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes min';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Gehoorde pakketten per minuut, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Meeste in één minuut: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Geen in de laatste $minutes min';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Repeaters die je radio hoorde, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString meer';
  }

  @override
  String get radioStats_timeOnAir => 'Time on Air';

  @override
  String radioStats_averageOver(int minutes) {
    return 'gemiddeld over $minutes min';
  }

  @override
  String get radioStats_averageSinceStart => 'gemiddeld, sinds start';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Tijd die je radio zond en ontving, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Zendtijd sinds start';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Totalen sinds je radio $duration geleden startte';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return 'laatste $minutes min';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return 'laatste $seconds s';
  }

  @override
  String get radioStats_accuracyNote =>
      'Gegevens zijn het meest gedetailleerd als dit venster open is (elke 1s uitgelezen in plaats van elke 30s op de achtergrond)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Seconden zendtijd per minuut, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Zenden $tx s, ontvangen $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'ruisvloer ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets pakketten',
      one: '1 pakket',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Aanvragen';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}s';
  }

  @override
  String get telemetry_shorterInterval => 'Korter interval';

  @override
  String get telemetry_longerInterval => 'Langer interval';

  @override
  String get telemetry_fewerRequests => 'Minder aanvragen';

  @override
  String get telemetry_moreRequests => 'Meer aanvragen';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Voer een getal in van $min tot $max';
  }

  @override
  String get telemetry_start => 'Starten';

  @override
  String get telemetry_stop => 'Stoppen';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Aanvraag $current van $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Volgende over ${seconds}s';
  }

  @override
  String get telemetry_autoWaiting => 'Wachten…';

  @override
  String get telemetry_autoNoReply => 'Geen antwoord op de laatste aanvraag';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aanvragen',
      one: '1 aanvraag',
    );
    return 'Elke ${seconds}s, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Bijgewerkt: $time';
  }

  @override
  String get telemetry_history => 'Geschiedenis';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count antwoorden sinds $time',
      one: '1 antwoord sinds $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'Grafieken beginnen bij het tweede antwoord';

  @override
  String get telemetry_moreRepliesHint =>
      'Grafieken beginnen bij het tweede antwoord. Start automatisch vernieuwen of vernieuw handmatig om meer antwoorden te verzamelen.';

  @override
  String get telemetry_noReplyTitle => 'Geen antwoord';

  @override
  String get telemetry_rememberReplies => 'Antwoorden onthouden';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Laatste $count antwoorden, met GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Nog niets opgeslagen';

  @override
  String telemetry_savedSince(int count, String date) {
    return '$count opgeslagen, sinds $date';
  }

  @override
  String get telemetry_clearSaved => 'Opgeslagen antwoorden wissen';

  @override
  String get telemetry_clearSavedTitle => 'Opgeslagen antwoorden wissen?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hiermee worden $count opgeslagen antwoorden van deze node verwijderd.',
      one: 'Hiermee wordt 1 opgeslagen antwoord van deze node verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle =>
      'Antwoorden niet meer onthouden?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Als je dit uitzet, worden $count opgeslagen antwoorden van deze node verwijderd.',
      one:
          'Als je dit uitzet, wordt 1 opgeslagen antwoord van deze node verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Uitzetten';

  @override
  String get telemetry_rangeVisit => 'Dit bezoek';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Alle';

  @override
  String get telemetry_table => 'Tabel';

  @override
  String get telemetry_charts => 'Grafieken';

  @override
  String get telemetry_joinDots => 'Punten verbinden';

  @override
  String telemetry_min(String value) {
    return 'Min. $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Gem. $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Max. $value';
  }

  @override
  String get telemetry_visitsNote =>
      'Een stippellijn markeert een nieuw bezoek.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posities',
      one: '1 positie',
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
    return '$label: $count antwoorden, van $min tot $max, laatste $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Telemetriegeschiedenis';
}
