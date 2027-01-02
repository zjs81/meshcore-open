// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Kontakter';

  @override
  String get nav_channels => 'Kanaler';

  @override
  String get nav_map => 'Karta';

  @override
  String get common_cancel => 'Avbryt';

  @override
  String get common_ok => 'OK';

  @override
  String get common_connect => 'Anslut';

  @override
  String get common_unknownDevice => 'Okänd enhet';

  @override
  String get common_save => 'Spara';

  @override
  String get common_delete => 'Radera';

  @override
  String get common_deleteAll => 'Ta bort alla';

  @override
  String get common_close => 'Stäng';

  @override
  String get common_done => 'Klar';

  @override
  String get common_edit => 'Redigera';

  @override
  String get common_add => 'Lägg till';

  @override
  String get common_settings => 'Inställningar';

  @override
  String get common_disconnect => 'Koppla från';

  @override
  String get common_connected => 'Ansluten';

  @override
  String get common_disconnected => 'Frånkopplad';

  @override
  String get common_create => 'Skapa';

  @override
  String get common_continue => 'Fortsätt';

  @override
  String get common_share => 'Dela';

  @override
  String get common_copy => 'Kopiera';

  @override
  String get common_retry => 'Försök igen';

  @override
  String get common_hide => 'Dölj';

  @override
  String get common_remove => 'Ta bort';

  @override
  String get common_undo => 'Ångra';

  @override
  String get messageStatus_sent => 'Skickat';

  @override
  String get messageStatus_delivered => 'Levererat';

  @override
  String get messageStatus_pending => 'Skickar';

  @override
  String get messageStatus_failed => 'Misslyckades med att skicka';

  @override
  String get messageStatus_repeated => 'Hördes upprepade gånger';

  @override
  String get messageStatus_failedChannel =>
      'Din radio kunde inte skicka det här meddelandet.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Har inte hörts via tillräckligt många repeatrar ännu. Skickat om $resends av $maxResends gånger.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Skickat, men endast hört tillbaka via $hops av $required repeatrar. Det kan ha kommit längre än din radio kan höra.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Skickat. Kanaler bekräftar inte leverans, så det betyder bara att din radio har skickat det.';

  @override
  String get messageStatus_sentDirect =>
      'Skickat. Väntar på bekräftelse från kontakten.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gånger',
      one: 'en gång',
    );
    return 'Hördes $_temp0. Repeatrar i närheten har vidarebefordrat det.';
  }

  @override
  String get urlImage_enable => 'Aktivera URL-bilder';

  @override
  String get urlImage_possible =>
      'Möjlig URL-bild; aktivera den i Inställningar.';

  @override
  String get urlImage_disabledInAppSettings => 'Avstängt i appinställningarna';

  @override
  String get common_reboot => 'Starta om';

  @override
  String get common_loading => 'Laddar...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Automatisk uppdatering';

  @override
  String get common_interval => 'Intervall';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'IP-adress';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'IP-adress krävs.';

  @override
  String get tcpErrorPortInvalid => 'Porten måste vara mellan 1 och 65535.';

  @override
  String get tcpErrorUnsupported =>
      'TCP-transport fungerar inte på denna plattform.';

  @override
  String get tcpErrorTimedOut => 'Tidsgränsen för TCP-anslutningen överskreds.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Fel vid TCP-anslutning: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Välj en detekterad seriell enhet och anslut direkt till din MeshCore-nod.';

  @override
  String get usbScreenStatus => 'Välj en USB-enhet';

  @override
  String get usbScreenNote =>
      'USB-seriell kommunikation är aktiv på stödda Android-enheter och på skrivbordsplattformar.';

  @override
  String get usbScreenEmptyState =>
      'Inga USB-enheter hittades. Anslut en och uppdatera.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Inga USB-enheter hittades. Anslut en så visas den här.';

  @override
  String get usbErrorPermissionDenied => 'Tillgången via USB nekas.';

  @override
  String get usbErrorDeviceMissing =>
      'Den valda USB-enheten är inte längre tillgänglig.';

  @override
  String get usbErrorInvalidPort => 'Välj en giltig USB-enhet.';

  @override
  String get usbErrorBusy =>
      'En annan förfrågan om USB-anslutning är redan pågående.';

  @override
  String get usbErrorNotConnected => 'Ingen USB-enhet är ansluten.';

  @override
  String get usbErrorOpenFailed =>
      'Det gick inte att öppna den valda USB-enheten.';

  @override
  String get usbErrorConnectFailed =>
      'Det gick inte att ansluta till den valda USB-enheten.';

  @override
  String get usbErrorUnsupported =>
      'USB-seriell kommunikation stöds inte på denna plattform.';

  @override
  String get usbErrorAlreadyActive => 'En USB-anslutning är redan aktiv.';

  @override
  String get usbErrorNoDeviceSelected => 'Ingen USB-enhet valdes.';

  @override
  String get usbErrorPortClosed => 'USB-anslutningen är inte aktiv.';

  @override
  String get usbErrorConnectTimedOut =>
      'Anslutningen tog för lång tid. Kontrollera att enheten har USB Companion-firmware.';

  @override
  String get usbFallbackDeviceName => 'Web Serial-enhet';

  @override
  String get usbStatus_searching => 'Söker efter USB-enheter...';

  @override
  String usbConnectionFailed(String error) {
    return 'Fel vid USB-anslutning: $error';
  }

  @override
  String get scanner_scanning => 'Söker efter enheter...';

  @override
  String get scanner_connecting => 'Ansluter...';

  @override
  String get scanner_disconnecting => 'Anslutning bryts...';

  @override
  String get scanner_notConnected => 'Inte ansluten';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Ansluten till $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Söker efter MeshCore-enheter...';

  @override
  String get scanner_tapToScan => 'Tryck Skanna för att hitta MeshCore-enheter';

  @override
  String scanner_connectionFailed(String error) {
    return 'Anslutning misslyckades: $error';
  }

  @override
  String get scanner_stop => 'Stoppa';

  @override
  String get scanner_scan => 'Skanna';

  @override
  String get scanner_bluetoothOff => 'Bluetooth är avstängt';

  @override
  String get scanner_bluetoothOffMessage =>
      'Vänligen aktivera Bluetooth för att söka efter enheter.';

  @override
  String get scanner_browserCannotConnect =>
      'Den här webbläsaren kan inte ansluta till en radio';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Öppna den här sidan via HTTPS i Chrome eller Edge på en dator, eller i Chrome på Android. Eller använd appen MeshCore Open.';

  @override
  String get scanner_enableBluetooth => 'Aktivera Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Behöver du en ny nod?';

  @override
  String get scanner_getNodeBody =>
      'Plånboksstorlek, kör MeshCore, GPS med dubbla band, vattentät, 5 dagars batteritid.';

  @override
  String get scanner_getNodeAction => 'Skaffa en här';

  @override
  String get scanner_getNodeDisclosure =>
      'Affiliatelänk: varje köp stöder MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth är inte tillgängligt i den här webbläsaren eller på den här enheten. Anslut via USB i stället.';

  @override
  String get scanner_webNoAnswer =>
      'Inget svar från radion. Kontrollera att den är påslagen, inom räckhåll och inte ansluten till en annan enhet. Om den har parkopplats med den här enheten tidigare, ta bort den i systemets Bluetooth-inställningar och försök igen.';

  @override
  String get scanner_webPairingFailed =>
      'Parkopplingen slutfördes inte. Försök igen och ange radions PIN när systemet ber om den.';

  @override
  String get scanner_webPickAgain =>
      'Webbläsaren hittar inte längre radion. Tryck på Skanna och välj den igen.';

  @override
  String get device_quickSwitch => 'Snabb växling';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Inställningar';

  @override
  String get settings_deviceInfo => 'Enhetsinformation';

  @override
  String get settings_appSettings => 'Appinställningar';

  @override
  String get settings_appSettingsSubtitle =>
      'Notifieringar, meddelanden och kartinställningar';

  @override
  String get settings_exportData => 'Exportera data';

  @override
  String get settings_exportSubtitle => 'Bokmärken och kontakters platser';

  @override
  String get backupRestore_title => 'Säkerhetskopia och återställning';

  @override
  String get backupRestore_backupSubtitle =>
      'Spara appdata och radioinställningar till en fil';

  @override
  String get backupRestore_restoreTitle => 'Återställ säkerhetskopia';

  @override
  String get backupRestore_restoreSubtitle =>
      'Läs in appdata och radioinställningar från en fil';

  @override
  String get backupRestore_backupWarning =>
      'Säkerhetskopior kan innehålla radions privata nyckel, kanalnycklar, meddelandehistorik, sparade lösenord och API-nycklar. Förvara filen på ett säkert ställe.';

  @override
  String get backupRestore_passwordOptional =>
      'Valfritt: ett lösenord krypterar filen. Utan lösenord sparas filen okrypterad.';

  @override
  String get backupRestore_importUnavailable =>
      'Kontrollera lösenordet eller välj en fil som stöds.';

  @override
  String get backupRestore_unsupportedFile =>
      'Filen är inte en säkerhetskopia som stöds.';

  @override
  String get backupRestore_restoreInfo =>
      'Återställda objekt ersätter det som finns i appen och på radion. De flesta objekt kräver en ansluten radio.';

  @override
  String get backupRestore_fileHeader => 'Säkerhetskopiefil';

  @override
  String get backupRestore_chooseFile => 'Välj fil';

  @override
  String get backupRestore_chooseFileHint =>
      'Tryck för att öppna en säkerhetskopia';

  @override
  String get backupRestore_deviceName => 'Enhetsnamn';

  @override
  String get backupRestore_privateKey => 'Privat nyckel (känslig)';

  @override
  String get backupRestore_publicKey => 'Publik nyckel';

  @override
  String get backupRestore_radioSettings => 'Radioinställningar';

  @override
  String get backupRestore_regions => 'Regioner';

  @override
  String get backupRestore_location => 'Plats';

  @override
  String get backupRestore_contactSettings => 'Kontaktinställningar';

  @override
  String get backupRestore_privacySettings => 'Integritetsinställningar';

  @override
  String get backupRestore_contactsData => 'Kontakter';

  @override
  String get backupRestore_perContactSettings => 'Inställningar per kontakt';

  @override
  String get backupRestore_contactGroups => 'Kontaktgrupper';

  @override
  String get backupRestore_contactHistory => 'Kontakthistorik';

  @override
  String get backupRestore_channelsData => 'Kanaler';

  @override
  String get backupRestore_channelFilters =>
      'Inställningar för meddelandefilter';

  @override
  String get backupRestore_channelSettings => 'Kanalinställningar';

  @override
  String get backupRestore_communities => 'Communityn';

  @override
  String get backupRestore_channelHistory => 'Kanalhistorik';

  @override
  String get backupRestore_appSettings => 'Appinställningar';

  @override
  String get backupRestore_ipfsKey => 'IPFS API-nyckel (känslig)';

  @override
  String get backupRestore_stadiaMapKey =>
      'API-nyckel för Stadia Maps (känslig)';

  @override
  String get backupRestore_contacts => 'Kontakter';

  @override
  String get backupRestore_discoveredContacts => 'Upptäckta kontakter';

  @override
  String get backupRestore_bookmarks => 'Bokmärken';

  @override
  String get backupRestore_messages => 'Meddelanden';

  @override
  String get backupRestore_itemsHeader => 'Objekt';

  @override
  String get backupRestore_selectAll => 'Markera alla';

  @override
  String get backupRestore_channels => 'Kanaler';

  @override
  String get backupRestore_backup => 'Skapa säkerhetskopia';

  @override
  String get backupRestore_restore => 'Återställ markerade';

  @override
  String get backupRestore_backupComplete => 'Säkerhetskopia skapad.';

  @override
  String get backupRestore_restoreComplete =>
      'Återställningen är klar. Återanslut om du återställde radions identitet.';

  @override
  String get backupRestore_missingModelsTitle => 'Modeller inte nedladdade';

  @override
  String get backupRestore_missingModelsMessage =>
      'De återställda inställningarna väljer modeller som inte finns på den här enheten. Ladda ned dem nu?';

  @override
  String get backupRestore_downloadModels => 'Ladda ned modeller';

  @override
  String get backupRestore_downloading => 'Laddar ned…';

  @override
  String get backupRestore_cancelDownload => 'Avbryt nedladdning';

  @override
  String backupRestore_failed(String error) {
    return 'Säkerhetskopieringen misslyckades: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'Säkerhetskopian är större än gränsen på 100 MB.';

  @override
  String get backupRestore_replaceIdentityTitle => 'Ersätta radions identitet?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Detta ersätter den anslutna radions privata nyckel och ändrar dess identitet. Fortsätt bara om det är avsett.';

  @override
  String get backupRestore_confirmRestoreTitle =>
      'Återställa markerade objekt?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'De markerade objekten ersätter de nuvarande i appen och på radion. Detta kan inte ångras.';

  @override
  String get settings_nodeSettings => 'Nodinställningar';

  @override
  String get settings_nodeName => 'Nodnamn';

  @override
  String get settings_nodeNameNotSet => 'Inte angivet';

  @override
  String get settings_nodeNameHint => 'Ange nodnamn';

  @override
  String get nodeName_info =>
      'Varje byte i ditt namn är en byte mindre för kanalmeddelanden. Specialtecken som å, ä och ö samt emojis kan ta mer än en byte.';

  @override
  String get nodeName_messageLength => 'Meddelandelängd';

  @override
  String get nodeName_channelMessages => 'Kanalmeddelanden';

  @override
  String get nodeName_channelMessagesSubtitle => 'Minskas av ditt namn';

  @override
  String get nodeName_directMessages => 'Direktmeddelanden';

  @override
  String get nodeName_directMessagesSubtitle => 'Påverkas inte av ditt namn';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count byte tillgängliga',
      one: '1 byte tillgänglig',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count byte över gränsen',
      one: '1 byte över gränsen',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Namn uppdaterat';

  @override
  String get settings_radioSettings => 'Radioinställningar';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frekvens, effekt, spridningsfaktor';

  @override
  String get settings_unsavedChangesMessage =>
      'Du har ändringar som inte har sparats på radion.';

  @override
  String get settings_radioSettingsUpdated =>
      'Radioinställningarna har uppdaterats';

  @override
  String get settings_radioSettingsNotApplied =>
      'Radion tillämpade inte dessa inställningar';

  @override
  String get settings_pathHashModeNotApplied =>
      'Radioinställningarna tillämpades, men radion bekräftade inte den nya storleken på ruttens hash';

  @override
  String get settings_regionSettings => 'Regioner';

  @override
  String get settings_regionSettingsSubtitle => 'Hämtade regioner';

  @override
  String get settings_regionEmptyExplanation =>
      'Regioner begränsar flood-meddelanden till repeatrar inom ett område. Hämta dem från repeatrar i närheten eller lägg till en med namn.';

  @override
  String get settings_regionFetchFromRepeaters => 'Hämta från repeatrar';

  @override
  String get settings_regionDefault => 'Standardregion';

  @override
  String get settings_regionDefaultSubtitle =>
      'Används av kanaler som saknar egen region';

  @override
  String get settings_regionDefaultNone => 'Ingen';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Radions standard ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Ingen region (utan begränsning)';

  @override
  String get settings_regionRadioDefault => 'Radions standardregion';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Sparas på radion. Floods som skickas utan region använder den, från den här appen och från alla andra appar som är anslutna till radion.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Radions standardregion uppdaterad';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Det gick inte att uppdatera radions standardregion';

  @override
  String get settings_regionManagement_screenTitle => 'Regionhantering';

  @override
  String get settings_regionNameHint => 'Ange regionnamn';

  @override
  String get settings_regionAddRegion => 'Lägg till region';

  @override
  String get settings_regionFetchRegions => 'Hämta regioner från repeaters';

  @override
  String get settings_regionFetchRegionsFail => 'Ingen region hittades';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Den här regionen har redan lagts till';

  @override
  String get settings_regionName => 'Regionnamn';

  @override
  String get settings_regionDeleted => 'Regionen har tagits bort';

  @override
  String get settings_deleteRegion => 'Radera region';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Ta bort “$region” från regionlistan?';
  }

  @override
  String get settings_location => 'Plats';

  @override
  String get settings_locationSubtitle => 'GPS-koordinater';

  @override
  String get location_coordinates => 'Koordinater';

  @override
  String get location_coordinatesDescription =>
      'Din nods position. Den visas på kartan, används när du delar din plats och skickas i annonser när Plats i annons är på (Inställningar för sekretess).';

  @override
  String get location_pickOnMap => 'Välj på kartan';

  @override
  String get locationPicker_hint =>
      'Dra kartan eller tryck för att placera markören.';

  @override
  String get locationPicker_useLocation => 'Använd den här platsen';

  @override
  String get settings_locationUpdated => 'Plats uppdaterad';

  @override
  String get settings_locationBothRequired => 'Ange både latitud och longitud.';

  @override
  String get settings_locationInvalid => 'Ogiltig latitud eller longitud.';

  @override
  String get settings_locationGPSEnable => 'Aktivera GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Håller platsen uppdaterad från radions GPS.';

  @override
  String get settings_locationIntervalSec => 'Uppdateringsintervall (sekunder)';

  @override
  String get settings_locationIntervalHelper => '60 till 86399 sekunder';

  @override
  String get settings_locationIntervalInvalid =>
      'Intervalet måste vara minst 60 sekunder och mindre än 86400 sekunder.';

  @override
  String get settings_latitude => 'Latitud';

  @override
  String get settings_longitude => 'Longitud';

  @override
  String get settings_contactSettings => 'Kontaktinställningar';

  @override
  String get settings_contactSettingsSubtitle =>
      'Inställningar för hur kontakter läggs till';

  @override
  String get settings_privacyMode => 'Privatläge';

  @override
  String get settings_privacyModeSubtitle => 'Dölj namn/plats i annonser';

  @override
  String get settings_privacyModeToggle =>
      'Aktivera privatläge för att dölja ditt namn och din plats i annonser.';

  @override
  String get settings_privacyModeEnabled => 'Privatläget är aktiverat';

  @override
  String get settings_privacyModeDisabled => 'Privatläge är avstängt';

  @override
  String get settings_privacy => 'Inställningar för sekretess';

  @override
  String get settings_privacySubtitle =>
      'Kontrollera vilken information som delas';

  @override
  String get settings_privacySettingsDescription =>
      'Välj vilken information din enhet delar med andra.';

  @override
  String get settings_denyAll => 'Neka alla';

  @override
  String get settings_allowByContact => 'Tillåt via kontaktflaggor';

  @override
  String get settings_allowAll => 'Tillåt alla';

  @override
  String get settings_telemetryBaseMode => 'Telemetribasläge';

  @override
  String get settings_telemetryLocationMode => 'Telemetriläge för position';

  @override
  String get settings_telemetryEnvironmentMode => 'Telemetriläge för miljö';

  @override
  String get settings_telemetryPerContactHint =>
      'För att tillåta en specifik kontakt öppnar du chatten och väljer Kontaktinställningar i menyn.';

  @override
  String get settings_advertLocation => 'Plats i annons';

  @override
  String get settings_advertLocationSubtitle => 'Inkludera plats i annonsen';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatisk nollhoppsannons vid GPS-uppdatering';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'När GPS-positionen ändras skickas en nollhoppsannons (kräver plats i annonsen).';

  @override
  String get settings_multiAck => 'Flera bekräftelser';

  @override
  String get settings_multiAckSubtitle =>
      'Skicka 2 bekräftelser (ACK) i stället för 1 när bekräftelsen går tillbaka via en direkt rutt. Mer tillförlitligt, men använder mer sändningstid.';

  @override
  String get settings_telemetryModeUpdated => 'Telemetri-läge uppdaterat';

  @override
  String get settings_actions => 'Åtgärder';

  @override
  String get settings_deleteAllPaths => 'Radera alla rutter';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Rensa appens rutthistorik för alla kontakter';

  @override
  String get settings_allPathsDeleted => 'Rutter raderade';

  @override
  String get settings_deleteAllTelemetry => 'Radera all telemetrihistorik';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Radera sparade telemetrisvar för alla noder';

  @override
  String get settings_allTelemetryDeleted => 'Telemetrihistorik raderad';

  @override
  String get settings_deleteAllContacts => 'Radera alla kontakter';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Ta bort alla kontakter som finns lagrade i radion';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Alla kontakter tas bort från radion, chatthistoriken och telemetrin tas bort och det går inte att ångra.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Tar bort $done av $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakter borttagna',
      one: '1 kontakt borttagen',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Kontakter uppdaterade';

  @override
  String get settings_rebootSent => 'Omstart skickad. Radion kopplas från.';

  @override
  String get settings_sendAdvertisement => 'Skicka annons';

  @override
  String get settings_sendAdvertisementSubtitle => 'Sänd din närvaro nu';

  @override
  String get settings_advertisementSent => 'Annons skickad';

  @override
  String get settings_syncTime => 'Synkronisera tid';

  @override
  String get settings_syncTimeSubtitle => 'Ställ enheten till telefonens tid';

  @override
  String get settings_timeSent => 'Tid skickad till radion';

  @override
  String get settings_radioNoReply => 'Inget svar från radion';

  @override
  String get settings_refreshContacts => 'Uppdatera Kontakter';

  @override
  String get settings_refreshContactsSubtitle =>
      'Ladda om kontaktlistan från enheten';

  @override
  String get settings_rebootDevice => 'Starta om enheten';

  @override
  String get settings_rebootDeviceSubtitle => 'Starta om MeshCore-enheten';

  @override
  String get settings_rebootDeviceConfirm =>
      'Är du säker på att du vill starta om enheten? Du kommer att bli avkopplad.';

  @override
  String get settings_debug => 'Felsök';

  @override
  String get settings_companionDebugLog => 'Companion-felsökningslogg';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB-kommandon, svar och rådata';

  @override
  String get settings_appDebugLog => 'Appens felsökningslogg';

  @override
  String get settings_appDebugLogSubtitle =>
      'Felsökningsmeddelanden från appen';

  @override
  String get settings_about => 'Om';

  @override
  String get settings_aboutTheApp => 'Om appen';

  @override
  String settings_aboutLegalese(String year) {
    return '$year MeshCore Open Source-projekt';
  }

  @override
  String get settings_aboutDescription =>
      'En Flutter-klient med öppen källkod för MeshCore-enheter i LoRa-meshnät.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS-höjddata: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Projekt';

  @override
  String get about_sourceCode => 'Källkod';

  @override
  String get about_license => 'Licens';

  @override
  String get about_openSourceLicenses => 'Licenser för öppen källkod';

  @override
  String get about_credits => 'Erkännanden';

  @override
  String get about_contributors => 'Bidragsgivare';

  @override
  String get settings_infoName => 'Namn';

  @override
  String get settings_infoStatus => 'Status';

  @override
  String get settings_infoBattery => 'Batteri';

  @override
  String get settings_infoPublicKey => 'Publik nyckel';

  @override
  String get settings_publicKeyCopied => 'Publik nyckel kopierad';

  @override
  String get settings_infoFirmware => 'Firmware';

  @override
  String get settings_presets => 'Fördefinierade inställningar';

  @override
  String get settings_radioParameters => 'Parametrar';

  @override
  String get settings_presetCustom => 'Anpassad';

  @override
  String get settings_frequency => 'Frekvens (MHz)';

  @override
  String get settings_frequencyHelper => '150,0 - 2500,0 MHz';

  @override
  String get settings_frequencyInvalid => 'Ogiltig frekvens (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bandbredd';

  @override
  String get settings_spreadingFactor => 'Spridningsfaktor';

  @override
  String get settings_codingRate => 'Kodningsgrad';

  @override
  String get settings_txPower => 'TX-effekt (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min till $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Ogiltig TX-effekt (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Off-grid-repeteringsläge';

  @override
  String get settings_clientRepeatDescription =>
      'Låter den här enheten repetera paket. Avsett för platser utan repeatertäckning.\n\nDet här läget använder ett begränsat urval av frekvenser. Om du slår PÅ det kopplas du troligen bort från resten av meshnätet. Alla noder du pratar med måste använda samma frekvens, bandbredd och spridningsfaktor (SF). Endast kodningsgraden (CR) får skilja sig åt.';

  @override
  String get settings_clientRepeatSwitch => 'Repeteringsläge';

  @override
  String get settings_clientRepeatNote =>
      'Obs: Om du slår AV det återställs den tidigare frekvensen. Kontrollera fördefinierade inställningar/parametrar om du inte kan ansluta till meshnätet efteråt.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frekvensen är satt till $freq MHz för upprepning utan elnät';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'För att kunna kommunicera utanför elnätet krävs frekvenserna 433, 869 eller 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Fel: $message';
  }

  @override
  String get appSettings_title => 'Appinställningar';

  @override
  String get appSettings_appearance => 'Utseende';

  @override
  String get appSettings_theme => 'Tema';

  @override
  String get appSettings_themeSystem => 'Systemstandard';

  @override
  String get appSettings_themeLight => 'Ljust';

  @override
  String get appSettings_themeDark => 'Mörkt';

  @override
  String get appSettings_colorTheme => 'Färgtema';

  @override
  String get appSettings_holidayAnimations => 'Helganimationer i meddelanden';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Fladdermöss, en kalkon, tomten eller fyrverkerier när någon skickar en helghälsning';

  @override
  String get themes_title => 'Teman';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standardfärger, följer inställningen Ljust / Mörkt';

  @override
  String get themes_builtIn => 'Inbyggda';

  @override
  String get themes_holidays => 'Helger';

  @override
  String get themes_holidayAutoSwitch => 'Byt automatiskt';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Använder varje helgs tema från 17 dagar före till själva dagen';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Temat $holiday är på automatiskt. Ditt eget tema kommer tillbaka efter helgen.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'På automatiskt';

  @override
  String get themes_myThemes => 'Mina teman';

  @override
  String get themes_myThemesEmpty =>
      'Skapa ett eget tema genom att välja en bakgrund och en accentfärg.';

  @override
  String get themes_create => 'Skapa tema';

  @override
  String get themes_import => 'Importera tema';

  @override
  String get themes_importHint => 'Klistra in en temakod';

  @override
  String get themes_importInvalid => 'Det där är ingen giltig temakod';

  @override
  String themes_imported(String name) {
    return 'Lade till temat \"$name\"';
  }

  @override
  String get themes_customize => 'Anpassa en kopia';

  @override
  String get themes_copyCode => 'Kopiera temakod';

  @override
  String get themes_codeCopied => 'Temakoden kopierades';

  @override
  String themes_deleteConfirm(String name) {
    return 'Radera temat \"$name\"?';
  }

  @override
  String themes_copyName(String name) {
    return 'Kopia av $name';
  }

  @override
  String get themes_newTitle => 'Nytt tema';

  @override
  String get themes_editTitle => 'Redigera tema';

  @override
  String get themes_name => 'Namn';

  @override
  String get themes_nameRequired => 'Ge ditt tema ett namn';

  @override
  String get themes_background => 'Bakgrund';

  @override
  String get themes_backgroundHelp => 'En mörk bakgrund ger ett mörkt tema';

  @override
  String get themes_accent => 'Accentfärg';

  @override
  String get themes_accentHelp => 'Knappar, markeringar och dina chattbubblor';

  @override
  String get themes_hexColor => 'Hex-färg';

  @override
  String get themes_preview => 'Förhandsvisning';

  @override
  String get themes_previewIncoming => 'Är det någon på nätet ikväll?';

  @override
  String get themes_previewOutgoing => 'Hör dig tydligt!';

  @override
  String get themes_previewSwitch => 'Aviseringar';

  @override
  String get themes_lowContrast =>
      'Accentfärgen syns dåligt mot den här bakgrunden';

  @override
  String get themes_saveAndUse => 'Spara och använd';

  @override
  String get themes_icons => 'Ikoner';

  @override
  String get themes_iconsHelp =>
      'Tryck på en ikon för att byta ut den mot en annan ikon eller en egen bild';

  @override
  String get themes_iconChanged => 'Ändrad';

  @override
  String get themes_iconSend => 'Skickaknapp';

  @override
  String get themes_iconRepeater => 'Repeaters';

  @override
  String get themes_iconRoom => 'Rum';

  @override
  String get themes_iconSensor => 'Sensorer';

  @override
  String get themes_mapMarkers => 'Kartmarkörer';

  @override
  String get themes_mapMarkersHelp =>
      'Byt ut markörerna för noder och för dig själv på kartan';

  @override
  String get themes_iconUsePicture => 'Använd en bild';

  @override
  String get themes_iconReset => 'Använd standardikonen';

  @override
  String get themes_iconPictureFailed => 'Kunde inte använda den bilden';

  @override
  String get themes_exportFile => 'Exportera till fil';

  @override
  String get themes_exportAll => 'Exportera mina teman';

  @override
  String get themes_importFile => 'Importera från fil';

  @override
  String get themes_pasteCode => 'Klistra in temakod';

  @override
  String get themes_exportFailed => 'Kunde inte exportera teman';

  @override
  String themes_importFileResult(int count) {
    return 'Importerade $count teman';
  }

  @override
  String get themes_importFileNone => 'Inga teman hittades i filen';

  @override
  String get chatBackground_title => 'Chattbakgrund';

  @override
  String get chatBackground_thisChatOnly => 'Endast för den här chatten';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Ditt tema \"$name\" anger bakgrunden i alla chattar. Stäng av det i temat för att använda den här.';
  }

  @override
  String get chatBackground_none => 'Ingen';

  @override
  String get chatBackground_picture => 'Bild';

  @override
  String get chatBackground_choosePicture => 'Välj en bild';

  @override
  String get chatBackground_pictureFailed => 'Kunde inte använda den bilden';

  @override
  String get chatBackground_fade => 'Tona ut';

  @override
  String get themes_chatBackground => 'Chattbakgrund';

  @override
  String get themes_chatBackgroundHelp =>
      'Visas i chattar som inte har en egen bakgrund';

  @override
  String get themes_chatBackgroundEverywhere => 'Använd i alla chattar';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Ersätter även bakgrunder som är inställda för enskilda chattar';

  @override
  String get appSettings_language => 'Språk';

  @override
  String get appSettings_languageSystem => 'Systemstandard';

  @override
  String get appSettings_languageEn => 'Engelska';

  @override
  String get appSettings_languageFr => 'Franska';

  @override
  String get appSettings_languageEs => 'Spanska';

  @override
  String get appSettings_languageDe => 'Tyska';

  @override
  String get appSettings_languagePl => 'Polska';

  @override
  String get appSettings_languageSl => 'Sloveniska';

  @override
  String get appSettings_languagePt => 'Portugisiska (Brasilien)';

  @override
  String get appSettings_languagePtPt => 'Portugisiska (Portugal)';

  @override
  String get appSettings_languageIt => 'Italienska';

  @override
  String get appSettings_languageZh => 'Kinesiska';

  @override
  String get appSettings_languageSv => 'Svenska';

  @override
  String get appSettings_languageNl => 'Nederländska';

  @override
  String get appSettings_languageSk => 'Slovakiska';

  @override
  String get appSettings_languageBg => 'Bulgariska';

  @override
  String get appSettings_languageRu => 'Ryska';

  @override
  String get appSettings_languageUk => 'Ukrainska';

  @override
  String get appSettings_languageCs => 'Tjeckiska';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 byte';

  @override
  String get repeater_pathHashModeOption1 => '1 - 2 byte';

  @override
  String get repeater_pathHashModeOption2 => '2 - 3 byte';

  @override
  String get repeater_pathHashModeOption3 => '3 - 4 byte';

  @override
  String get settings_pathHashModeHelper =>
      'Storleken på varje nods ID som sparas i rutten för flood-paket som den här radion skickar:\n\n- 1 byte: 256 unika ID:n, upp till 64 hopp. \"ab\".\n- 2 byte: 65K unika ID:n, upp till 32 hopp. \"ab12\".\n- 3 byte: 16M unika ID:n, upp till 21 hopp. \"ab12cd\".\n\nStörre ID:n minskar kollisioner, men repeatrar med firmware äldre än v1.14 tappar paket med 2- och 3-byte-ID:n.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Kräver firmware $version eller senare';
  }

  @override
  String get appSettings_channelMinHops =>
      'Skicka om kanalmeddelanden tills de kommer tillräckligt långt';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Om ditt meddelande inte hörs tillbaka via tillräckligt många repeatrar skickar du om det. Använder mer sändningstid.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Nödvändiga hopp: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gånger',
      one: '1 gång',
    );
    return 'Skicka om upp till $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Räkna även olika repeatrar i närheten';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count olika repeatrar i närheten',
      one: '1 repeater i närheten',
    );
    return 'Betrakta meddelandet som skickat när $_temp0 upprepar det, även om du inte hör det färdas vidare.';
  }

  @override
  String get appSettings_enableMessageTracing => 'Aktivera meddelandespårning';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Visa detaljerad routing- och tidsmetadata för meddelanden';

  @override
  String get appSettings_regionOnHopsLine => 'Region bredvid hoppantal';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Visa ett kanalmeddelandes region på samma rad som dess hoppantal i stället för under det.';

  @override
  String get appSettings_showCompressionIndicator => 'Komprimeringsindikator';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Visa en ikon på meddelanden som komprimerats med SMAZ.';

  @override
  String get appSettings_notifications => 'Notifieringar';

  @override
  String get appSettings_enableNotifications => 'Aktivera notifieringar';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Ta emot notifieringar för meddelanden och annonser';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Tillåtelse för notifikationer nekad';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Blockerat i den här webbläsaren. Tillåt notifieringar för den här webbplatsen i webbläsarens inställningar';

  @override
  String get notificationHint_title => 'Få notifieringar om nya meddelanden';

  @override
  String get notificationHint_body =>
      'Webbläsaren frågar om du vill tillåta notifieringar';

  @override
  String get notificationHint_turnOn => 'Slå på';

  @override
  String get appSettings_notificationsEnabled => 'Notifieringar aktiverade';

  @override
  String get appSettings_notificationsDisabled => 'Notifieringar inaktiverade';

  @override
  String get appSettings_messageNotifications => 'Meddelandenotifieringar';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Visa en notifiering när nya meddelanden tas emot';

  @override
  String get appSettings_batteryOptimization => 'Bakgrundsaktivitet';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Sätt MeshCore Open till “Inte optimera” i batteriinställningarna så att meddelanden fortsätter att komma i bakgrunden';

  @override
  String get appSettings_channelMessageNotifications => 'Kanalnotifieringar';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Visa en notifiering när kanalmeddelanden tas emot';

  @override
  String get appSettings_advertisementNotifications => 'Annonsnotifieringar';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Visa en notifiering när nya noder upptäcks';

  @override
  String get appLock_title => 'Applås';

  @override
  String get appLock_enable => 'Lås MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'Be om fingeravtryck, ansikte eller enhetskod när appen öppnas';

  @override
  String get appLock_delay => 'Lås efter';

  @override
  String get appLock_immediately => 'Direkt';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuter',
      one: '$count minut',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timmar',
      one: '$count timme',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Lås upp';

  @override
  String get appLock_reason => 'Lås upp MeshCore Open';

  @override
  String get appLock_tooManyAttempts => 'För många försök. Försök igen senare.';

  @override
  String get appLock_noScreenLock =>
      'Ställ först in ett skärmlås på den här enheten.';

  @override
  String get appLock_systemAndroid =>
      'Enheten kan låsa appar själv. Öppna dess inställningar';

  @override
  String get appLock_systemIos =>
      'Håll appsymbolen på hemskärmen nedtryckt och välj att kräva Face ID, Touch ID eller din kod. Det döljer också förhandsvisningar av notiser.';

  @override
  String get appSettings_messaging => 'Meddelanden';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Rensa rutt efter maximalt antal försök';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Återställ kontaktens sparade rutt när alla sändningsförsök misslyckas';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Rutter rensas när alla sändningsförsök misslyckas';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Rutter rensas inte automatiskt';

  @override
  String get appSettings_autoRouteRotation => 'Automatisk ruttrotation';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Vid varje direkt försök, prova en annan känd rutt. Senare försök är Flood. Av behåller kontaktens aktuella rutt.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Automatisk ruttrotation är aktiverad';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Automatisk ruttrotation är avstängd';

  @override
  String get appSettings_maxMessageRetries => 'Maximalt antal försök';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Antal försök att skicka om ett meddelande innan det markeras som misslyckat.';

  @override
  String appSettings_directRetries(int count) {
    return 'Direkta försök: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Hur många gånger en känd rutt provas. Finns kvar även när automatisk ruttrotation är av.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Flood-försök: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Hur många gånger Flood används. Flood tar mer sändningstid. Med rotation på kommer de efter de direkta försöken.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Inloggningsförsök: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Hur många gånger inloggning till en repeater eller room-server provas innan den ger upp.';

  @override
  String get appSettings_repeatersAndRooms => 'Repeatrar och rum';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Synka repeaterklockan vid inloggning';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Efter en lyckad repeaterinloggning skickas clock sync. Varje repeater kan fortfarande välja Standard, På eller Av.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Fokusera lösenordsfältet';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'När en repeater- eller ruminloggning öppnas hamnar markören i lösenordsfältet om det är tomt. Av lämnar dialogrutan synlig tills du trycker på fältet.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Återställ repeater- och ruminställningar';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Återställer inställningarna i det här avsnittet. Val som sparats på enskilda repeatrar blir kvar.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Repeater- och ruminställningar återställda';

  @override
  String get appSettings_ipfsImageLinks => 'Konfiguration av IPFS-leverantör';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Uppladdning av URL-bilder (eller filer) via IPFS-leverantör och standardgateway för mottagning';

  @override
  String get appSettings_loadLinkImages => 'Ladda bilder från länkar';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Visa bilder från länkar i meddelanden. När en bild laddas delas din IP-adress med webbplatsen som hostar den.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Visa länkbilder i alla chattar som standard';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Ladda länkbilder i alla chattar om du inte har stängt av det där. Det delar din IP-adress med bildhostar i varje chatt.';

  @override
  String get appSettings_publicIpfsGateway => 'Offentlig gateway';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Avaktiverad';

  @override
  String get appSettings_ipfsGatewayCustom => 'Egen (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Uppladdningsleverantör';

  @override
  String get appSettings_uploadIpfsGateway => 'Uppladdningsgateway';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Gateway för att dela bild eller fil som URL-länk. Lämna tomt för att använda formatet ipfs:, som kanske inte kan öppnas av andra klienter.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Uppladdningsslutpunkt';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'API-slutpunkten som används för att ladda upp filer';

  @override
  String get appSettings_uploadIpfsApiKey => 'API-nyckel för uppladdning';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'Den offentliga gatewayen laddar ned bilder i formatet ipfs:. Uppladdningsgatewayen används för att skapa delningslänkar till uppladdade URL-bilder eller filer.';

  @override
  String get appSettings_battery => 'Batteri';

  @override
  String get appSettings_batteryChemistry => 'Batterikemi';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Ställ in per enhet ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Anslut till en enhet för att välja';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6–3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (urladdningskurva)';

  @override
  String get appSettings_batteryFullReference => 'Referens för full laddning';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Inte inställd, avläsningar används som de rapporteras';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV räknas som 100 %';
  }

  @override
  String get appSettings_batteryFullReferenceSet => 'Använd aktuell avläsning';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Rensa referens för full laddning';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Rensa referensen? En ny kan bara tas direkt efter en full laddning.';

  @override
  String get appSettings_mapDisplay => 'Kartvisning';

  @override
  String get appSettings_showRepeaters => 'Visa repeaters';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Visa repeaternoder på kartan';

  @override
  String get appSettings_showChatNodes => 'Visa Chattnoder';

  @override
  String get appSettings_showChatNodesSubtitle => 'Visa chattnoder på kartan';

  @override
  String get appSettings_showOtherNodes => 'Visa andra noder';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Visa andra nodtyper på kartan';

  @override
  String get appSettings_showOnlineLinks =>
      'Visa anslutningar från onlinekartan';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Visa anslutningslinjer mellan noder från onlinekartan';

  @override
  String get appSettings_useOnlineMapForPaths => 'Använd onlinekarta för vägar';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Använd repeaterplatser från onlinekartan när meddelandevägar rekonstrueras';

  @override
  String get appSettings_timeFilter => 'Tidsfilter';

  @override
  String get appSettings_timeFilterShowAll => 'Visa alla noder';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Visa noder från de senaste $hours timmarna';
  }

  @override
  String get appSettings_mapTimeFilter => 'Tidsfilter för kartan';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Visa noder som upptäckts inom:';

  @override
  String get appSettings_allTime => 'Alla tider';

  @override
  String get appSettings_lastHour => 'Sista timmen';

  @override
  String get appSettings_last6Hours => 'De senaste 6 timmarna';

  @override
  String get appSettings_last24Hours => 'De senaste 24 timmarna';

  @override
  String get appSettings_lastWeek => 'Förra veckan';

  @override
  String get appSettings_rasterTileSource => 'Källa för rasterplattor';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia-slutpunkt';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API-nyckel';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Krävs för att använda Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Konfigurerad: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Ange din Stadia Maps API-nyckel. Appen använder den för förfrågningar om rasterplattor.';

  @override
  String get appSettings_offlineMapCache => 'Offline Kartcache';

  @override
  String get appSettings_unitsTitle => 'Enheter';

  @override
  String get appSettings_unitsMetric => 'Metriskt (m/km)';

  @override
  String get appSettings_unitsImperial => 'Imperialt (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Ingen area markerad';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Område markerat (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Felsök';

  @override
  String get appSettings_appDebugLogging => 'App-felsökning och loggning';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Logga appens felsökningsmeddelanden för felsökning';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'App felsökning loggning aktiverad';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'App felsökning är avstängd';

  @override
  String get contacts_title => 'Kontakter';

  @override
  String get contacts_noContacts => 'Inga kontakter ännu';

  @override
  String get contacts_contactsWillAppear =>
      'Kontakter kommer att visas när enheter annonserar.';

  @override
  String get contacts_unread => 'Oläst';

  @override
  String get contacts_searchContactsNoNumber => 'Sök kontakter...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Sök $number$str kontakter…';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Sök $number$str Favoriter...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Sök $number$str användare...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Sök $number$str repeaters…';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Sök $number$str rumsservrar…';
  }

  @override
  String get contacts_noUnreadContacts => 'Inga oinlästa kontakter';

  @override
  String get contacts_noContactsFound =>
      'Inga kontakter eller grupper hittades.';

  @override
  String get contacts_storageFull =>
      'Kontaktlagringen på noden är full. Nya noder kan inte läggas till förrän kontakter har tagits bort.';

  @override
  String get contacts_deleteContact => 'Ta bort Kontakt';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Ta bort $contactName från kontakter?';
  }

  @override
  String get contacts_removeFromContacts => 'Ta bort från kontakter';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName flyttas till Upptäckta kontakter. Chatthistoriken och telemetrin tas bort.';
  }

  @override
  String get contacts_keepChatHistory => 'Behåll chatthistorik';

  @override
  String get contacts_remove => 'Ta bort';

  @override
  String get contacts_removeAutoAddNote =>
      'Din radio lägger automatiskt till den här kontakttypen, så den kommer tillbaka nästa gång den skickar en annons. Stäng av automatisk tillägg i kontaktinställningarna för att behålla den borttagen.';

  @override
  String get contacts_removeFailed =>
      'Radion bekräftade inte borttagningen. Kontakten togs inte bort.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Upptäckt i närheten ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Noder som din radio hör men ännu inte har lagt till visas under Upptäckta kontakter';

  @override
  String get contacts_manageRepeater => 'Hantera repeater';

  @override
  String get contacts_manageRoom => 'Hantera rumsserver';

  @override
  String get contacts_roomLogin => 'Inloggning på rumsserver';

  @override
  String get contacts_openChat => 'Öppna chatt';

  @override
  String get contacts_editGroup => 'Redigera Grupp';

  @override
  String get contacts_deleteGroup => 'Ta bort Grupp';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Ta bort $groupName?';
  }

  @override
  String get contacts_newGroup => 'Ny grupp';

  @override
  String get contacts_moreOptions => 'Fler alternativ';

  @override
  String get contacts_searchOpen => 'Sök efter kontakter';

  @override
  String get contacts_searchClose => 'Stäng sökning';

  @override
  String get contacts_groupName => 'Gruppnamn';

  @override
  String get contacts_groupNameRequired => 'Gruppnamnet är obligatoriskt';

  @override
  String get contacts_groupNameReserved => 'Detta gruppnamn är reserverat';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Gruppen \"$name\" finns redan.';
  }

  @override
  String get contacts_filterContacts => 'Filtrera kontakter...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Inga kontakter matchar ditt filter';

  @override
  String get contacts_noMembers => 'Inga medlemmar';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Nuvarande medlemmar ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Lägg till kontakter';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Ta bort $name från gruppen';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Lägg till $name i gruppen';
  }

  @override
  String get contacts_lastSeenNow => 'nyss';

  @override
  String get contacts_lastSeenNever => 'inte hörd ännu';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 timme';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours timmar';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 dag';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days dagar';
  }

  @override
  String get contact_info => 'Kontaktinformation';

  @override
  String get contact_settings => 'Kontaktinställningar';

  @override
  String get contact_telemetry => 'Telemetri';

  @override
  String get contact_lastSeen => 'Senast sedd';

  @override
  String get contact_clearChat => 'Rensa Chatt';

  @override
  String get contact_teleBase => 'Telemetribas';

  @override
  String get contact_teleBaseSubtitle =>
      'Tillåt delning av batterinivå och grundläggande telemetri';

  @override
  String get contact_teleLoc => 'Telemetridata plats';

  @override
  String get contact_teleLocSubtitle => 'Tillåt delning av platsdata';

  @override
  String get contact_teleEnv => 'Telemetri Miljö';

  @override
  String get contact_teleEnvSubtitle => 'Tillåt delning av miljösensordata';

  @override
  String get channels_title => 'Kanaler';

  @override
  String get channels_noChannelsConfigured => 'Inga kanaler konfigurerade';

  @override
  String get channels_addPublicChannel => 'Lägg till publik kanal';

  @override
  String get channels_searchChannels => 'Sök kanaler...';

  @override
  String get channels_noChannelsFound => 'Inga kanaler hittades';

  @override
  String channels_channelIndex(int index) {
    return 'Kanal $index';
  }

  @override
  String get channels_public => 'Publik';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Privat';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Gå med i befintlig';

  @override
  String get channels_addSectionCreate => 'Skapa ny';

  @override
  String get channels_dragToReorder => 'Dra för att ordna om';

  @override
  String get channels_editChannel => 'Redigera kanal';

  @override
  String get channels_notificationSettings => 'Aviseringsinställningar';

  @override
  String get channels_notifyAll => 'Alla meddelanden';

  @override
  String get channels_notifyMentionsOnly => 'Endast omnämnanden';

  @override
  String get channels_notifyNone => 'Tyst';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notiser: $mode';
  }

  @override
  String get channels_muteChannel => 'Tysta kanal';

  @override
  String get channels_unmuteChannel => 'Slå på ljud för kanal';

  @override
  String get channels_markRead => 'Markera som läst';

  @override
  String get channels_markedRead => 'Kanalen markerad som läst';

  @override
  String get channels_markAllRead => 'Markera alla som lästa';

  @override
  String get channels_markAllReadConfirm =>
      'Markera alla kanaler som lästa? Detta kan inte ångras.';

  @override
  String get channels_deleteChannel => 'Ta bort kanal';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Radera \"$name\"? Detta kan inte ångras.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Det gick inte att ta bort kanalen \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanalen \"$name\" raderad';
  }

  @override
  String get channels_addChannel => 'Lägg till kanal';

  @override
  String get channels_channelIndexLabel => 'Kanalindex';

  @override
  String get channels_channelName => 'Kanalnamn';

  @override
  String get channels_usePublicChannel => 'Använd publik kanal';

  @override
  String get channels_standardPublicPsk => 'Standard-PSK för publik kanal';

  @override
  String get channels_pskHex => 'PSK (hex)';

  @override
  String get channels_generateRandomPsk => 'Generera slumpmässig PSK';

  @override
  String get channels_enterChannelName => 'Ange ett kanalnamn';

  @override
  String get channels_pskMustBe32Hex => 'PSK måste vara 32 hexadecimala tecken';

  @override
  String channels_channelAdded(String name) {
    return 'Kanalen \"$name\" har lagts till';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Redigera Kanal $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Inställningar för Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Ersättningslista';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Redigera JSON-konfigurationen för teckenersättning';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON-ersättningskarta';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Felaktig JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanalen \"$name\" har uppdaterats';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Lägg till Cyr2Lat-profil';

  @override
  String get settings_cyr2latProfileName => 'Profilnamn';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Profilnamnet får inte vara tomt';

  @override
  String get settings_cyr2latProfileAdded => 'Profilen har lagts till';

  @override
  String get settings_cyr2latProfileUpdated => 'Profilen har uppdaterats';

  @override
  String get settings_cyr2latProfileEdit => 'Redigera Cyr2Lat-profil';

  @override
  String get settings_cyr2latProfileDelete => 'Ta bort Cyr2Lat-profil';

  @override
  String get settings_cyr2latProfileDeleted => 'Profilen har tagits bort';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Är du säker på att du vill ta bort profilen \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Publik kanal har lagts till';

  @override
  String get channels_noFreeSlots => 'Alla kanalplatser är upptagna';

  @override
  String get channels_sortBy => 'Sortera efter';

  @override
  String get channels_sortManual => 'Manuell';

  @override
  String get channels_sortAZ => 'A-Ö';

  @override
  String get channels_sortLatestMessages => 'Senaste meddelanden';

  @override
  String get channels_sortUnread => 'Oläst';

  @override
  String get channels_createPrivateChannel => 'Skapa en privat kanal';

  @override
  String get channels_createPrivateChannelDesc =>
      'Säkrad med en hemlig nyckel.';

  @override
  String get channels_joinPrivateChannel => 'Gå med i en privat kanal';

  @override
  String get channels_joinPrivateChannelDesc => 'Skriv in nyckeln manuellt.';

  @override
  String get channels_joinPublicChannel => 'Gå med i den publika kanalen';

  @override
  String get channels_joinPublicChannelDesc =>
      'Alla kan gå med i den här kanalen.';

  @override
  String get channels_joinHashtagChannel => 'Gå med i en hashtagkanal';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Vem som helst kan gå med i hashtagkanaler.';

  @override
  String get channels_scanQrCode => 'Skanna en QR-kod';

  @override
  String get channels_scanQrCodeComingSoon => 'Kommer snart';

  @override
  String get channels_scanQrCodeDesc =>
      'Gå med i en kanal eller community med dess QR-kod.';

  @override
  String get channels_scanQrInstructions =>
      'Rikta kameran mot en kanal- eller community-QR-kod';

  @override
  String get channels_invalidQrCode =>
      'Inte en MeshCore-QR-kod för kanal eller community';

  @override
  String get channels_qrAddFailed =>
      'Det gick inte att lägga till kanalen eller gå med i communityn';

  @override
  String get channels_joinChannelTitle => 'Gå med i kanal';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Lägga till \"$name\" på din radio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" finns redan på din radio';
  }

  @override
  String get channels_enterHashtag => 'Ange hashtag';

  @override
  String get channels_hashtagHint => 't.ex. #team';

  @override
  String channels_regionSetTo(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_regionNotSet => 'Region: ingen';

  @override
  String get channels_regionSelect_Title => 'Välj en region';

  @override
  String get channels_clearRegion => 'Rensa region';

  @override
  String get channels_regionDefaultSuffix => '(standard)';

  @override
  String get channels_regionRadioDefaultSuffix => '(radions standard)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Den här radion skickar floods utan region i sin standardregion: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Flood-meddelanden i den här kanalen vidarebefordras bara av repeatrar i den valda regionen.';

  @override
  String get channels_regionEmpty => 'Inga regioner ännu.';

  @override
  String get channels_manageRegions => 'Hantera regioner';

  @override
  String get chat_noMessages => 'Inga meddelanden ännu';

  @override
  String get chatSearch_tooltip => 'Sök i meddelanden';

  @override
  String get chatSearch_hint => 'Sök i meddelanden';

  @override
  String get chatSearch_close => 'Stäng sökning';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count träffar',
      one: '1 träff',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Inga matchande meddelanden';

  @override
  String get chatSearch_noResultsHint =>
      'Prova ett annat ord eller kontrollera stavningen';

  @override
  String get chatSearch_jumpFailed =>
      'Det gick inte att hitta meddelandet i chatten';

  @override
  String get chat_sendMessage => 'Skicka meddelande';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Skicka ett meddelande till $contactName';
  }

  @override
  String get chat_sendMessageToStart =>
      'Skicka ett meddelande för att komma igång';

  @override
  String get chat_originalMessageNotFound =>
      'Originalt meddelande hittades inte';

  @override
  String chat_replyingTo(String name) {
    return 'Svara till $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Svara till $name';
  }

  @override
  String get chat_location => 'Plats';

  @override
  String get chat_typeMessage => 'Skriv ett meddelande...';

  @override
  String get chat_futureTimestampWarning =>
      'Det här meddelandets tid ligger i framtiden, så avsändarens klocka kan vara fel. Det visas i den ordning det kom in.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Meddelandet är för långt (max $maxBytes byte).';
  }

  @override
  String get chat_messageCopied => 'Meddelandet kopierades';

  @override
  String get chat_messageDeleted => 'Meddelandet raderat';

  @override
  String get chat_bookmark => 'Bokmärke';

  @override
  String get chat_removeBookmark => 'Ta bort bokmärke';

  @override
  String get chat_showBookmarks => 'Visa bokmärken';

  @override
  String get bookmarks_title => 'Bokmärken';

  @override
  String get bookmarks_empty => 'Inga bokmärkta meddelanden';

  @override
  String get bookmarks_channel => 'Kanal';

  @override
  String get bookmarks_contact => 'Kontakt';

  @override
  String get bookmarks_remove => 'Ta bort bokmärke';

  @override
  String get bookmarks_removeConfirmTitle => 'Ta bort bokmärke';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Ta bort det här meddelandet från dina bokmärken?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Ta bort bokmärken';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Ta bort $count meddelanden från dina bokmärken?';
  }

  @override
  String get chat_selectMessages => 'Markera meddelanden';

  @override
  String chat_selectedCount(int count) {
    return '$count markerade';
  }

  @override
  String get chat_selectAll => 'Markera alla';

  @override
  String get chat_clearSelection => 'Rensa markering';

  @override
  String get chat_deleteSelectedTitle => 'Radera meddelanden?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Radera $count meddelanden från den här enheten?',
      one: 'Radera 1 meddelande från den här enheten?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meddelanden raderade',
      one: '1 meddelande raderat',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meddelanden markerade som skräppost',
      one: '1 meddelande markerat som skräppost',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meddelanden markerade som inte skräppost',
      one: '1 meddelande markerat som inte skräppost',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Försöker igen';

  @override
  String chat_retryCount(int current, int max) {
    return 'Försök igen $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Välj sändningsåtgärd';

  @override
  String get chat_sendGif => 'Skicka GIF';

  @override
  String get chat_shareMyLocation => 'Dela min plats';

  @override
  String get chat_noRadioLocation => 'Din radio har ingen plats inställd';

  @override
  String get chat_removeGif => 'Ta bort GIF';

  @override
  String get chat_cancelReply => 'Avbryt svar';

  @override
  String get chat_sendImageLora => 'Skicka lågupplöst bild via radio';

  @override
  String get chat_sendImageIpfs => 'Skicka bild eller fil via IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'IPFS-uppladdningen misslyckades: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Konfigurera först en IPFS-uppladdningsleverantör i appinställningarna.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'Den valda filen är tom.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'IPFS-uppladdningsslutpunkten måste vara en fullständig http://- eller https://-adress. Kontrollera den i appinställningarna.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata behöver en API-nyckel eller JWT. Lägg till den i appinställningarna.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase behöver en API-token. Lägg till den i appinställningarna.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Kubo-uppladdningsslutpunkten måste sluta med /api/v0/add. Kontrollera den i appinställningarna.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Det finns inte plats för bildlänken. Korta ned meddelandet och försök igen.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Bildlänken lades till, men meddelandet är nu för långt. Korta ned det innan du skickar.';

  @override
  String get chat_imagePickFailed => 'Kunde inte öppna bilden';

  @override
  String get chat_receivedGif => 'Mottagit en GIF';

  @override
  String get chat_reply => 'Svara';

  @override
  String get chat_resend => 'Skicka igen';

  @override
  String get chat_resendSelectedTitle => 'Skicka meddelanden igen?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Skicka $count markerade utgående meddelanden igen till den här kontakten?',
      one: 'Skicka 1 markerat utgående meddelande igen till den här kontakten?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Lägg till reaktion';

  @override
  String get chat_me => 'Mig';

  @override
  String get reaction_report => 'Emoji-reaktioner';

  @override
  String get emojiCategorySmileys => 'Emojis';

  @override
  String get emojiCategoryGestures => 'Gestikuleringar';

  @override
  String get emojiCategoryHearts => 'Hjärtan';

  @override
  String get emojiCategoryObjects => 'Objekt';

  @override
  String get gifPicker_title => 'Välj en GIF';

  @override
  String get gifPicker_searchHint => 'Sök GIF:ar...';

  @override
  String get gifPicker_poweredBy => 'Drivet av GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Inga GIF-filer hittades';

  @override
  String get gifPicker_failedLoad => 'Kunde inte ladda GIF-filer';

  @override
  String get gifPicker_failedSearch => 'Sökningen misslyckades.';

  @override
  String get gifPicker_noInternet => 'Ingen internetanslutning';

  @override
  String get debugLog_appTitle => 'Appfelsökning';

  @override
  String get debugLog_bleTitle => 'BLE-felsökning';

  @override
  String get debugLog_copyLog => 'Kopiera logg';

  @override
  String get debugLog_clearLog => 'Rensa logg';

  @override
  String get debugLog_copied => 'Felsökningslogg kopierad';

  @override
  String get debugLog_bleCopied => 'BLE-logg kopierad';

  @override
  String get debugLog_noEntries => 'Inga felsökningsloggar ännu';

  @override
  String get debugLog_enableInSettings =>
      'Aktivera appens felsökningsloggning i inställningarna';

  @override
  String get debugLog_frames => 'Ramar';

  @override
  String get debugLog_rawLogRx => 'Rå Log-RX';

  @override
  String get debugLog_noBleActivity => 'Ingen BLE-aktivitet ännu';

  @override
  String debugFrame_length(int count) {
    return 'Ramstorlek: $count byte';
  }

  @override
  String debugFrame_command(String value) {
    return 'Kommando: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Textmeddelandefält:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '– Destination PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Tidsstämpel: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flaggor: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Texttyp: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Kommandorad';

  @override
  String get debugFrame_textTypePlain => 'Enkel';

  @override
  String debugFrame_text(String text) {
    return '- Text: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hexdump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hopp',
      one: 'hopp',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Ta bort rutt';

  @override
  String get chat_noPathHistoryYet =>
      'Ingen rutthistorik ännu.\nSkicka ett meddelande för att upptäcka rutter.';

  @override
  String get chat_pathCleared =>
      'Rutten rensades. Nästa meddelande kommer att upptäcka rutten på nytt.';

  @override
  String get chat_fullPath => 'Fullständig rutt';

  @override
  String get routing_title => 'Ruttplanering';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Manuell';

  @override
  String get routing_modeDirect => 'Direkt';

  @override
  String get routing_modeAutoHint =>
      'Väljer automatiskt den bästa kända rutten och använder flood när ingen rutt är känd.';

  @override
  String get routing_modeFloodHint =>
      'Sänder via alla repeatrar. Mest tillförlitligt, men använder mer sändningstid.';

  @override
  String get routing_modeManualHint =>
      'Skickar alltid längs exakt den rutt du anger.';

  @override
  String get routing_modeDirectHint =>
      'Skickar alltid direkt till den här kontakten utan repeaterhopp. Använd när kontakten är inom radioräckvidd.';

  @override
  String get routing_currentRoute => 'Nuvarande rutt';

  @override
  String get routing_directNoHops => 'Direkt — inga repeaterhopp';

  @override
  String get routing_noPathYet =>
      'Ingen rutt ännu. Nästa meddelande floodas tills en rutt hittas.';

  @override
  String get routing_floodBroadcast => 'Sänd via varje repeater';

  @override
  String get routing_editPath => 'Redigera rutt';

  @override
  String get routing_forgetPath => 'Glöm rutt';

  @override
  String get routing_knownPaths => 'Kända rutter';

  @override
  String get routing_knownPathsHint =>
      'Tryck på en rutt för att byta till den.';

  @override
  String get routing_inUse => 'I användning';

  @override
  String get routing_qualityStrong => 'Starkt första hopp';

  @override
  String get routing_qualityGood => 'Bra första hopp';

  @override
  String get routing_qualityFair => 'Bra första hopp';

  @override
  String get routing_qualityWorked => 'Har levererat';

  @override
  String get routing_qualityFlood => 'Hörd via flood';

  @override
  String get routing_qualityUntested => 'Ej testat';

  @override
  String routing_lastWorked(String when) {
    return 'fungerade $when';
  }

  @override
  String get routing_neverWorked => 'aldrig bekräftat';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes levererade, $failures misslyckade';
  }

  @override
  String get routing_floodDelivery => 'Flood-leverans';

  @override
  String get pathEditor_title => 'Skapa rutt';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count av 64 hopp';
  }

  @override
  String get pathEditor_noHops =>
      'Inga hopp ännu. Tryck på repeaters nedan för att lägga till dem i ordning, eller spara utan hopp för att skicka direkt.';

  @override
  String get pathEditor_addHops => 'Lägg till hopp i ordning';

  @override
  String get pathEditor_searchRepeaters => 'Sök repeaters';

  @override
  String get pathEditor_advancedHex => 'Avancerat: rå rutt i hexformat';

  @override
  String get pathEditor_hexLabel => 'Hex-prefikser';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count hextecken per hopp, separerade med kommatecken';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Ogiltigt: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximalt 64 hopp';

  @override
  String get pathEditor_usePath => 'Använd den här rutten';

  @override
  String get pathEditor_removeHop => 'Ta bort hopp';

  @override
  String get pathEditor_unknownHop => 'Okänd repeater';

  @override
  String get chat_pathSavedLocally =>
      'Sparat lokalt. Anslut för att synkronisera.';

  @override
  String get chat_pathDeviceConfirmed => 'Enheten bekräftad.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Enheten har inte bekräftats ännu.';

  @override
  String get chat_type => 'Typ';

  @override
  String get chat_path => 'Rutt';

  @override
  String get chat_viewPathOnMap => 'Visa rutt på kartan';

  @override
  String get chat_publicKey => 'Publik nyckel';

  @override
  String get chat_floodForced => 'Flood (tvingad)';

  @override
  String get chat_directForced => 'Direkt (tvingad)';

  @override
  String chat_hopsForced(int count) {
    return '$count hopp (tvingat)';
  }

  @override
  String get chat_floodAuto => 'Flood (automatisk)';

  @override
  String get chat_direct => 'Direkt';

  @override
  String get chat_poiShared => 'Delad POI';

  @override
  String get contactShare_headerOutgoing => 'Du delade en kontakt';

  @override
  String get contactShare_headerIncoming => 'Delade en kontakt';

  @override
  String get contactShare_add => 'Lägg till kontakt';

  @override
  String get contactShare_adding => 'Lägger till kontakt...';

  @override
  String get contactShare_saved => 'Sparad';

  @override
  String get contactShare_addAgain => 'Lägg till igen';

  @override
  String get contactShare_isYou => 'Det här är du';

  @override
  String get contactShare_shareAction => 'Dela kontakt';

  @override
  String get contactShare_pickerTitle => 'Dela en kontakt';

  @override
  String get contactShare_myContact => 'Min kontakt';

  @override
  String get contactShare_searchHint => 'Sök bland kontakter';

  @override
  String get contactShare_noContacts => 'Inga kontakter hittades';

  @override
  String contactShare_preview(String name) {
    return 'Delad kontakt: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Delade en kontakt: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Olästa: $count';
  }

  @override
  String get chat_markAsUnread => 'Markera som oläst';

  @override
  String get chat_newMessages => 'Nya meddelanden';

  @override
  String get chat_today => 'Idag';

  @override
  String get chat_yesterday => 'Igår';

  @override
  String get chat_openLink => 'Öppna länk?';

  @override
  String get chat_openLinkConfirmation =>
      'Vill du öppna den här länken i din webbläsare?';

  @override
  String get chat_open => 'Öppna';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Kunde inte öppna länken: $url';
  }

  @override
  String get chat_invalidLink => 'Ogiltigt länkformat';

  @override
  String get map_title => 'Nodkarta';

  @override
  String get map_searchHint => 'Sök efter nodens namn eller ID';

  @override
  String get map_activity => 'Aktivitet';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Nyligen';

  @override
  String get map_stale => 'Inaktuell';

  @override
  String get map_visible => 'Synlig';

  @override
  String get map_hidden => 'Dold';

  @override
  String get map_centerOnNode => 'Centrera på nod';

  @override
  String get map_centerOnMe => 'Centrera på min plats';

  @override
  String get map_details => 'Detaljer';

  @override
  String map_contactRemoved(String name) {
    return '$name togs bort från kontakter';
  }

  @override
  String get map_noGps => 'Ingen GPS';

  @override
  String get map_noResults => 'Inga matchande noder';

  @override
  String get map_lineOfSight => 'Siktlinje';

  @override
  String get map_losScreenTitle => 'Siktlinje';

  @override
  String get map_noNodesWithLocation => 'Inga noder med platsinformation';

  @override
  String get map_noNodesLocationHint =>
      'Inga noder med en aktuell plats. Widga tidsfiltret eller ange din egen plats i Inställningar.';

  @override
  String get map_nodesNeedGps =>
      'Noder måste dela sina GPS-koordinater\nför att visas på kartan';

  @override
  String map_nodesCount(int count) {
    return 'Noder: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Markörer: $count';
  }

  @override
  String get map_chat => 'Chatt';

  @override
  String get map_repeater => 'Repeater';

  @override
  String get map_room => 'Rum';

  @override
  String get map_sensor => 'Sensor';

  @override
  String get map_pinDm => 'Markör (DM)';

  @override
  String get map_pinPrivate => 'Markör (privat)';

  @override
  String get map_pinPublic => 'Markör (offentlig)';

  @override
  String get map_lastSeen => 'Senast sedd';

  @override
  String get map_from => 'Från';

  @override
  String get map_source => 'Källa';

  @override
  String get map_flags => 'Flaggor';

  @override
  String get map_type => 'Typ';

  @override
  String get map_path => 'Rutt';

  @override
  String get map_location => 'Plats';

  @override
  String get map_estLocation => 'Uppskattad plats';

  @override
  String get map_publicKey => 'Publik nyckel';

  @override
  String get map_publicKeyPrefixHint => 't.ex. ab12';

  @override
  String get map_shareMarkerHere => 'Dela markeringen här';

  @override
  String get map_setAsMyLocation => 'Ange som min plats';

  @override
  String get map_pinLabel => 'Fästetikett';

  @override
  String get map_label => 'Etikett';

  @override
  String get map_labelUpdateHint =>
      'Om du använder samma etikett som tidigare uppdateras markören för mottagare med MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Plats av intresse';

  @override
  String get map_sendToContact => 'Skicka till kontakt';

  @override
  String get map_sendToChannel => 'Skicka till kanal';

  @override
  String get map_noChannelsAvailable => 'Inga kanaler tillgängliga';

  @override
  String get map_publicLocationShare => 'Dela offentlig plats';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Du håller på att dela en plats i $channelLabel. Denna kanal är offentlig och alla med PSK kan se den.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Anslut till en enhet för att dela markörer';

  @override
  String get map_filterNodes => 'Filtrera noder';

  @override
  String get map_nodeTypes => 'Nodtyper';

  @override
  String get map_chatNodes => 'Chatnoder';

  @override
  String get map_repeaters => 'Repeatrar';

  @override
  String get map_otherNodes => 'Andra noder';

  @override
  String get map_showOnlineLinks => 'Visa anslutningar från onlinekartan';

  @override
  String get map_showOverlaps => 'Repeater-nyckelöverlappningar';

  @override
  String get map_keyPrefix => 'Nyckelprefix';

  @override
  String get map_filterByKeyPrefix => 'Filtrera efter nyckelprefix';

  @override
  String get map_publicKeyPrefix => 'Prefix för publik nyckel';

  @override
  String get map_markers => 'Markörer';

  @override
  String get map_showSharedMarkers => 'Visa delade markörer';

  @override
  String get map_showGuessedLocations =>
      'Visa upp de antagna nodernas placeringar';

  @override
  String get map_clusterNodes => 'Gruppera noder i närheten';

  @override
  String get map_groupChip => 'Grupp';

  @override
  String get map_clusterNodesSubtitle =>
      'Visa noder i närheten som en numrerad cirkel när du zoomar ut';

  @override
  String get map_showDiscoveryContacts => 'Visa Discovery-kontakter';

  @override
  String get map_guessedLocation => 'Gissad plats';

  @override
  String get map_lastSeenTime => 'Senast sedd';

  @override
  String get map_sharedPin => 'Delad PIN';

  @override
  String get map_sharedAt => 'Delad';

  @override
  String get map_joinRoom => 'Gå med i rum';

  @override
  String get map_manageRepeater => 'Hantera repeater';

  @override
  String get map_manageServer => 'Hantera server';

  @override
  String get map_tapToAdd => 'Tryck på noder för att lägga till dem i rutten.';

  @override
  String get map_runTrace => 'Kör ruttspårning';

  @override
  String get map_runTraceWithReturnPath => 'Återvänd längs samma rutt.';

  @override
  String get map_removeLast => 'Ta bort sista';

  @override
  String get map_pathTraceCancelled => 'Ruttspårningen avbröts.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Tryck på fler noder för att lägga till hopp, välj hur spårningen returneras och tryck sedan på Kör ruttspårning.';

  @override
  String get map_pathTraceModeRoundTrip => 'Tur och retur';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Spårningen går ut via dessa hopp och kommer tillbaka samma väg.';

  @override
  String get map_pathTraceModeAsEntered => 'Som inmatat';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Spårningen följer exakt dessa hopp. Lägg själv till hoppen tillbaka till dig.';

  @override
  String get map_pathTraceViewLast => 'Visa senaste resultat';

  @override
  String get manualTrace_menuItem => 'Ruttspårning via hashar';

  @override
  String get manualTrace_inputLabel => 'Repeater-hashar';

  @override
  String manualTrace_helper(String example) {
    return 'Exempel: $example. Separera med kommatecken eller mellanslag.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Hopp ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Okänd nod';

  @override
  String get manualTrace_enterHashes => 'Ange hashar';

  @override
  String get manualTrace_run => 'Kör ruttspårning';

  @override
  String get manualTrace_notConnected =>
      'Anslut till en radio för att köra en spårning';

  @override
  String get manualTrace_errorInvalidHex =>
      'Endast hex-tecken (0-9, A-F) är tillåtna';

  @override
  String get manualTrace_errorOddLength =>
      'Varje hash måste ha ett jämnt antal hex-tecken, som matchar hoppstorleken';

  @override
  String get manualTrace_errorMixedWidths => 'Alla hashar måste ha samma längd';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Hashar måste vara 1, 2 eller 3 byte (2, 4 eller 6 hex-tecken)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Rutten är för lång (högst $max byte)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'För många hopp för att spåra i en enda förfrågan. Ta bort några hopp eller välj ”Som inmatat”.';

  @override
  String get mapCache_title => 'Offline Kartcache';

  @override
  String get mapCache_selectAreaFirst => 'Välj ett område att cachera först';

  @override
  String get mapCache_noTilesToDownload =>
      'Inga kartplattor att ladda ned för det här området';

  @override
  String get mapCache_downloadTilesTitle => 'Ladda ned kartplattor';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Ladda ned $count kartplattor för offlineanvändning?';
  }

  @override
  String get mapCache_downloadAction => 'Ladda ned';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count kartplattor cachelagrade';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded kartplattor cachelagrade ($failed misslyckades)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Rensa offline-cache';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Ta bort alla cachelagrade kartplattor?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline-cache rensad';

  @override
  String get mapCache_noAreaSelected => 'Ingen area markerad';

  @override
  String get mapCache_cacheArea => 'Cacheområde';

  @override
  String get mapCache_useCurrentView => 'Använd Aktuell Visning';

  @override
  String get mapCache_zoomRange => 'Zoombegränsning';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Uppskattat antal kartplattor: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Nedladdade $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Ladda ned kartplattor';

  @override
  String get mapCache_clearCacheButton => 'Rensa Cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Misslyckade nedladdningar: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Cachelagrade kartplattor';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Sammanfattning av cachelagrade kartplattor';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Massnedladdning för offlinebruk är inaktiverad för $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Massnedladdning för offlinebruk är inaktiverad för $source i appens konfiguration.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Källa: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Cachelagrade kartplattor för källan: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Cachelagrat i valt område/zoom: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Ungefärlig cachestorlek: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, S $south, Ö $east, V $west';
  }

  @override
  String get time_justNow => 'Precis nu';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes min sedan';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours timmar sedan';
  }

  @override
  String time_daysAgo(int days) {
    return '$days dagar sedan';
  }

  @override
  String get time_hour => 'timme';

  @override
  String get time_hours => 'timmar';

  @override
  String get time_day => 'dag';

  @override
  String get time_days => 'dagar';

  @override
  String get time_week => 'vecka';

  @override
  String get time_weeks => 'veckor';

  @override
  String get time_month => 'månad';

  @override
  String get time_months => 'månader';

  @override
  String get time_minutes => 'minuter';

  @override
  String get time_allTime => 'Alla tider';

  @override
  String get dialog_disconnect => 'Koppla från';

  @override
  String get dialog_disconnectConfirm =>
      'Är du säker på att du vill koppla från enheten?';

  @override
  String get login_repeaterLogin => 'Repeaterinloggning';

  @override
  String get login_roomLogin => 'Inloggning på rumsserver';

  @override
  String get login_password => 'Lösenord';

  @override
  String get login_enterPassword => 'Ange lösenord';

  @override
  String get login_showPassword => 'Visa lösenord';

  @override
  String get login_hidePassword => 'Dölj lösenord';

  @override
  String get login_savePassword => 'Spara lösenord';

  @override
  String get login_savePasswordSubtitle => 'Lösenordet sparas på enheten';

  @override
  String get login_repeaterDescription =>
      'Ange repeaterns lösenord för gäst- eller administratörsåtkomst.';

  @override
  String get login_roomDescription =>
      'Ange rummets lösenord för att komma åt inställningar och status.';

  @override
  String get login_advanced => 'Avancerat';

  @override
  String get login_routing => 'Ruttning';

  @override
  String get login_routingMode => 'Ruttläge';

  @override
  String get login_autoUseSavedPath => 'Automatisk (använd sparad rutt)';

  @override
  String get login_forceFloodMode => 'Tvinga flood-läge';

  @override
  String get login_managePaths => 'Hantera rutter';

  @override
  String get login_login => 'Logga in';

  @override
  String login_attempt(int current, int max) {
    return 'Försök $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Inloggning misslyckades: $error';
  }

  @override
  String get login_failedMessage =>
      'Inloggning misslyckades. Antingen är lösenordet fel eller så går det inte att nå repeatern.';

  @override
  String get common_reload => 'Ladda om';

  @override
  String get common_clear => 'Rensa';

  @override
  String get common_reset => 'Återställ';

  @override
  String get common_clearSearch => 'Rensa sökning';

  @override
  String get path_currentPathLabel => 'Aktuell rutt';

  @override
  String get path_noRepeatersFound =>
      'Inga repeatrar eller rumsservrar hittades.';

  @override
  String get repeater_management => 'Repeaterhantering';

  @override
  String get room_management => 'Rumsserverhantering';

  @override
  String get repeater_guest => 'Repeaterinformation';

  @override
  String get room_guest => 'Rumsserverinformation';

  @override
  String get repeater_managementTools => 'Administrationsverktyg';

  @override
  String get repeater_guestTools => 'Gästverktyg';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GÄST';

  @override
  String get repeater_status => 'Status';

  @override
  String get repeater_statusSubtitle =>
      'Visa repeaterstatus, statistik och grannar';

  @override
  String get repeater_telemetry => 'Telemetri';

  @override
  String get repeater_telemetrySubtitle =>
      'Visa telemetri för sensorer och systemstatistik';

  @override
  String get repeater_cli => 'Kommandoradgränssnitt';

  @override
  String get repeater_cliSubtitle => 'Skicka kommandon till repeatern';

  @override
  String get repeater_neighbors => 'Grannar';

  @override
  String get repeater_neighborsSubtitle => 'Visa nollhoppsgrannar.';

  @override
  String get repeater_settings => 'Inställningar';

  @override
  String get repeater_settingsSubtitle => 'Konfigurera repeaterparametrar';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Synkronisera klockan efter inloggning';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Standard följer Repeatrar och rum i appinställningarna. På och Av gäller bara den här repeatern.';

  @override
  String get repeater_clockSyncDefault => 'Standard';

  @override
  String get repeater_clockSyncOn => 'På';

  @override
  String get repeater_clockSyncOff => 'Av';

  @override
  String get repeater_statusTitle => 'Repeaterstatus';

  @override
  String get repeater_routingMode => 'Ruttläge';

  @override
  String get repeater_refresh => 'Uppdatera';

  @override
  String get repeater_statusRequestTimeout =>
      'Statusförfrågan gick inte att hämta.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Fel vid inläsning av status: $error';
  }

  @override
  String get repeater_systemInformation => 'Systeminformation';

  @override
  String get repeater_battery => 'Batteri';

  @override
  String get repeater_clockAtLogin => 'Klocka (vid inloggning)';

  @override
  String get repeater_uptime => 'Drifttid';

  @override
  String get repeater_queueLength => 'Kölängd';

  @override
  String get repeater_debugFlags => 'Debugflaggor';

  @override
  String get repeater_radioStatistics => 'Radiostatistik';

  @override
  String get repeater_lastRssi => 'Senaste RSSI';

  @override
  String get repeater_lastSnr => 'Senaste SNR';

  @override
  String get repeater_noiseFloor => 'Brusgolv';

  @override
  String get repeater_txAirtime => 'TX-sändningstid';

  @override
  String get repeater_rxAirtime => 'RX-sändningstid';

  @override
  String get repeater_chanUtil => 'Användning av kanal';

  @override
  String get repeater_packetStatistics => 'Paketstatistik';

  @override
  String get repeater_sent => 'Skickat';

  @override
  String get repeater_received => 'Mottaget';

  @override
  String get repeater_duplicates => 'Dubbletter';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days dagar $hours timmar $minutes minuter $seconds sekunder';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '$hours timmar $minutes minuter $seconds sekunder';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Totalt: $total, Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Totalt: $total, Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Totalt: $total';
  }

  @override
  String get repeater_settingsTitle => 'Repeaterinställningar';

  @override
  String get repeater_basicSettings => 'Grundinställningar';

  @override
  String get repeater_repeaterName => 'Repeaternamn';

  @override
  String get repeater_repeaterNameHelper =>
      'Visningsnamn för den här repeatern';

  @override
  String get repeater_adminPassword => 'Administratörslösenord';

  @override
  String get repeater_adminPasswordHelper => 'Fullständig åtkomstlösenord';

  @override
  String get repeater_guestPassword => 'Gästlösenord';

  @override
  String get repeater_guestPasswordHelper =>
      'Lösenord för skrivskyddad åtkomst';

  @override
  String get repeater_radioSettings => 'Radioinställningar';

  @override
  String get repeater_frequencyMhz => 'Frekvens (MHz)';

  @override
  String get repeater_frequencyHelper => '300–2500 MHz';

  @override
  String get repeater_txPower => 'TX-effekt';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Bandbredd';

  @override
  String get repeater_spreadingFactor => 'Spridningsfaktor';

  @override
  String get repeater_codingRate => 'Kodningsgrad';

  @override
  String get repeater_locationSettings => 'Platsinställningar';

  @override
  String get repeater_latitude => 'Latitud';

  @override
  String get repeater_latitudeHelper => 'Decimalgrader (t.ex. 37.7749)';

  @override
  String get repeater_longitude => 'Longitud';

  @override
  String get repeater_longitudeHelper => 'Decimalgrader (t.ex. -122.4194)';

  @override
  String get repeater_features => 'Funktioner';

  @override
  String get repeater_packetForwarding => 'Vidarebefordran av paket';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Låt repeatern vidarebefordra paket';

  @override
  String get repeater_guestAccess => 'Gäståtkomst';

  @override
  String get repeater_guestAccessSubtitle =>
      'Tillåt läsbehörigheter för gäster.';

  @override
  String get repeater_privacyMode => 'Privatläge';

  @override
  String get repeater_privacyModeSubtitle => 'Dölj namn/plats i annonser';

  @override
  String get repeater_advertisementSettings => 'Annonsinställningar';

  @override
  String get repeater_localAdvertInterval => 'Intervall för lokal annonsering';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minuter';
  }

  @override
  String get repeater_floodAdvertInterval => 'Intervall för flood-annonsering';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours timmar';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Intervall för krypterad annonsering';

  @override
  String get repeater_dangerZone => 'Faraområde';

  @override
  String get repeater_rebootRepeater => 'Starta om repeater';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Starta om repeatern';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Är du säker på att du vill starta om denna repeater?';

  @override
  String get repeater_regenerateIdentityKey => 'Generera Identitetsknyckel';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Generera ny publik/privat nyckelpar';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Detta genererar en ny identitet för repeatern. Fortsätta?';

  @override
  String get repeater_eraseFileSystem => 'Radera Filsystem';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formatera repeaterns filsystem';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'VARNING: Detta kommer att radera all data på repeatern. Detta kan inte ångras!';

  @override
  String get repeater_eraseSerialOnly =>
      'Rensa är endast tillgängligt via seriell konsol.';

  @override
  String repeater_commandSent(String command) {
    return 'Kommandot skickades: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Fel vid skickande av kommando: $error';
  }

  @override
  String get repeater_confirm => 'Bekräfta';

  @override
  String get repeater_settingsSaved =>
      'Inställningarna sparades framgångsrikt.';

  @override
  String get repeater_rxGain => 'Ökad RX-vinst';

  @override
  String get repeater_rxGainHelper =>
      'Ökad känslighet, högre strömförbrukning (endast för SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Flera bekräftelser';

  @override
  String get repeater_multiAcksSubtitle =>
      'Kvittera meddelanden via flera rutter för säkrare leverans';

  @override
  String get repeater_networkHealth => 'Nätverkets hälsa';

  @override
  String get repeater_loopDetect => 'Identifiering av loopar';

  @override
  String get repeater_loopDetectHelper =>
      'Släpp flood-paket som ser ut att ingå i routingloopar';

  @override
  String get repeater_loopDetectOff => 'Av';

  @override
  String get repeater_loopDetectMinimal => 'Minimal';

  @override
  String get repeater_loopDetectModerate => 'Måttlig';

  @override
  String get repeater_loopDetectStrict => 'Strikt';

  @override
  String get repeater_dutyCycle => 'Arbetscykel';

  @override
  String get repeater_dutyCycleHelper => 'Maximal procentandel av sändningstid';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Operatörsinformation';

  @override
  String get repeater_ownerInfoHelper =>
      'Publik metadata för den här repeatern';

  @override
  String get repeater_floodMax => 'Max antal flood-hopp';

  @override
  String get repeater_floodMaxHelper =>
      'Maximalt antal hopp som ett flood-paket får färdas (0–64)';

  @override
  String get repeater_advancedSettings => 'Avancerad';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Ställjusteringsknappar för erfarna användare';

  @override
  String get repeater_pathHashMode => 'ID-hashstorlek';

  @override
  String get repeater_pathHashModeHelper =>
      'Byte som används för att koda repeaterns ID i flood-ruttens/loopdetekteringens taggar. 0=1 byte (256 ID:n, upp till 64 hopp), 1=2 byte (65K ID:n, upp till 32 hopp), 2=3 byte (16M ID:n, upp till 21 hopp). Firmware före v1.14 använde alltid 1-byte-rutter; v1.14 och senare kan konfigureras för 2- eller 3-byte-rutter.';

  @override
  String get repeater_keySettings => 'Ändra identitetsnyckel';

  @override
  String get repeater_keySettingsSubtitle =>
      'Ändra det publika/privata nyckelparet';

  @override
  String get repeater_prvKey => 'Privat nyckel';

  @override
  String get repeater_prvKeyHelper =>
      'En ny privat nyckel för repeatern, en hexsträng med 128 tecken.';

  @override
  String get repeater_generatePrvKey => 'Generera ett slumpmässigt nyckelpar';

  @override
  String get repeater_stopGeneratingPrvKey => 'Avbryt sökning efter nyckelpar';

  @override
  String get repeater_pubKey => 'Publik nyckel';

  @override
  String get repeater_pubKeyHelper =>
      'Det här är den publika nyckeln som hör till den genererade privata nyckeln. Den kan inte anges direkt.';

  @override
  String get repeater_pubKeyPrefix => 'Önskad prefix';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Hitta en publik nyckel som börjar med dessa hexsiffror. Förväntat antal försök: $tries.';
  }

  @override
  String get repeater_txDelay => 'Flood-TX-fördröjning';

  @override
  String get repeater_txDelayHelper =>
      'Intervall mellan vidarebefordringar för flood-trafik, som en multiplikator av paketets sändningstid (0–2, standard 0,5). Högre = färre kollisioner men långsammare leverans.';

  @override
  String get repeater_directTxDelay => 'Direkt TX-fördröjning';

  @override
  String get repeater_directTxDelayHelper =>
      'Intervall mellan vidarebefordringar för direkt trafik (icke-flood), som en multiplikator av paketets sändningstid (0–2, standard 0,3).';

  @override
  String get repeater_intThresh => 'Tröskelvärde för störning';

  @override
  String get repeater_intThreshHelper =>
      'Tröskelvärdet har ställts in så att den filtrerar bort störningar som överstiger detta värde. 0 stänger av – aktivera endast om du ser RX-fel i ett störningsfyllt frekvensområde.';

  @override
  String get repeater_agcResetInterval => 'Återställningsintervall för AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Hur ofta ska man återställa radioens automatiska förstärkning för att återhämta sig från ett tillstånd där förstärkningen är fast? Sekunder, inställda till en multipel av 4. 0 stänger av periodiska återställningar.';

  @override
  String get repeater_actionsTitle => 'Åtgärder';

  @override
  String get repeater_sendAdvert => 'Skicka flood-annonsering';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Sänd en flood-annonsering genom nätverket';

  @override
  String get repeater_sendAdvertZeroHop => 'Skicka nollhoppsannons';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Sänd en nollhoppsannons (inga vidarebefordringar)';

  @override
  String get repeater_clockSync => 'Synkronisera klockan nu';

  @override
  String get repeater_clockSyncSubtitle =>
      'Ställ din telefons tid till repeatern.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action lyckades';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action misslyckades: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Inställningarna har sparats — starta om repeatern för att tillämpa dem';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Vissa inställningar misslyckades: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Fel vid sparande av inställningar: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Uppdatera radioinställningar';

  @override
  String get repeater_refreshPrivacyMode => 'Uppdatera privatläge';

  @override
  String get repeater_refreshAll => 'Uppdatera alla';

  @override
  String get repeater_settingsNotLoaded =>
      'Inställningarna har ännu inte hämtats från den här repeatern.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Vissa inställningar kunde inte hämtas. Använd uppdateringsknapparna för att försöka igen.';

  @override
  String repeater_refreshed(String label) {
    return '$label har uppdaterats';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Fel vid uppdatering av $label';
  }

  @override
  String get repeater_cliTitle => 'Repeater-CLI';

  @override
  String get repeater_debugNextCommand => 'Felsök Nästa Kommando';

  @override
  String get repeater_commandHelp => 'Kommandohjälp';

  @override
  String get repeater_clearHistory => 'Rensa Historik';

  @override
  String get repeater_noCommandsSent => 'Inga kommandon skickats ännu';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Skriv en kommando nedan eller använd snabba kommandon';

  @override
  String get repeater_enterCommandHint => 'Ange kommando...';

  @override
  String get repeater_previousCommand => 'Tidigare kommando';

  @override
  String get repeater_nextCommand => 'Nästa kommando';

  @override
  String get repeater_enterCommandFirst => 'Ange en kommando först';

  @override
  String get repeater_cliCommandFrameTitle => 'Kommandofönster';

  @override
  String repeater_cliCommandError(String error) {
    return 'Fel: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Hämta namn';

  @override
  String get repeater_cliQuickGetRadio => 'Få Radio';

  @override
  String get repeater_cliQuickGetTx => 'Hämta TX';

  @override
  String get repeater_cliQuickNeighbors => 'Grannar';

  @override
  String get repeater_cliQuickVersion => 'Version';

  @override
  String get repeater_cliQuickAdvertise => 'Annonsera';

  @override
  String get repeater_cliQuickClock => 'Klocka';

  @override
  String get repeater_cliQuickClockSync => 'Synkronisera klocka';

  @override
  String get repeater_cliQuickDiscovery => 'Upptäck grannar';

  @override
  String get repeater_cliHelpAdvert => 'Skickar ett annonspaket';

  @override
  String get repeater_cliHelpReboot =>
      'Startar om enheten. (notera, du får kanske \'Timeout\' vilket är normalt)';

  @override
  String get repeater_cliHelpClock => 'Visar aktuell tid per enhetens klocka.';

  @override
  String get repeater_cliHelpPassword =>
      'Ställer in ett nytt administratörslösenord för enheten.';

  @override
  String get repeater_cliHelpVersion =>
      'Visar enhetsversion och firmwarebyggnadsdatum.';

  @override
  String get repeater_cliHelpClearStats =>
      'Återställer olika statistikräknare till noll.';

  @override
  String get repeater_cliHelpSetAf => 'Ställer in lufttidsfaktor.';

  @override
  String get repeater_cliHelpSetTx =>
      'Ställer LoRa-sändningseffekten i dBm. (starta om för att tillämpa)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Aktiverar eller inaktiverar repeaterrollen för den här noden.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Rumsserver) Om detta är på tillåts inloggning med tomt lösenord, men det går inte att posta till rummet (endast läsning).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Anger maximalt antal hopp för inkommande flood-paket (om >= max vidarebefordras inte paketet).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Ställer Interferensgränsen (i dB). Standardvärdet är 14. Ställ in den på 0 för att inaktivera detektion av kanalinterferens.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Ställer in intervallet för att återställa Auto Gain-kontrollen. Ställ in till 0 för att inaktivera.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Aktiverar eller inaktiverar funktionen \'dubbla ACKs\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Anger tidsintervallet i minuter för att skicka ett lokalt nollhopps-annonseringspaket. Ange 0 för att inaktivera.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Anger tidsintervallet i timmar för att skicka ett flood-annonseringspaket. Ange 0 för att inaktivera.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Anger/uppdaterar gästlösenordet. (För repeatrar kan gästinloggningar skicka begäran \"Get Stats\".)';

  @override
  String get repeater_cliHelpSetName =>
      'Anger namnet som används i annonseringen.';

  @override
  String get repeater_cliHelpSetLat =>
      'Ställer in annonskartans latitud. (decimalgrader)';

  @override
  String get repeater_cliHelpSetLon =>
      'Ställer in annonskartans longitud (decimalgrader).';

  @override
  String get repeater_cliHelpSetRadio =>
      'Ställer helt nya radioparametrar och sparar dem i inställningar. Kräver en \"omstart\" för att tillämpa.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Ställer (experimentell) basvärde (måste vara > 1 för effekt) för att applicera en liten fördröjning på mottagna paket, baserat på signalstyrka/poäng. Ställ in på 0 för att inaktivera.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Anger en faktor som multipliceras med sändningstiden för ett paket i flood-läge och används med ett slumpmässigt slotsystem för att fördröja vidarebefordran (för att minska risken för kollisioner).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Samma som txdelay, men för att applicera en slumpmässig fördröjning vid vidarebefordran av direktlägespaket.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Aktivera/Inaktivera brygga.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Ställ in fördröjning innan paket åter sänder.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Välj om bron ska återända mottagna paket eller sända paket.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Ställ baudgränsen för rs232-bryggarna.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Ställ bro-hemlighet för espnow-broar.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Ställer in anpassad faktor för att justera rapporterad batterispänning (endast stödd på utvalda kort).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Ställer temporära radioparametrar för det angivna antalet minuter, vilket återgår till de ursprungliga radioparametrarna efteråt. (sparar inte i inställningar).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifierar ACL. Tar bort matchande post (genom pubkey-prefiks) om \"permissions\" är noll. Lägger till ny post om pubkey-hex är full längd och inte redan finns i ACL. Uppdaterar posten genom matchande pubkey-prefiks. Tillståndsbiten varierar per firmware-roll, men de låga 2 bitarna är: 0 (Gäst), 1 (endast läsa), 2 (läs- och skrivskydd), 3 (administratör).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Får brotyperna ingen, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart => 'Starta paketloggning till filsystem.';

  @override
  String get repeater_cliHelpLogStop => 'Stoppar paketloggning till filsystem.';

  @override
  String get repeater_cliHelpLogErase =>
      'Raderar pakets loggar från filsystemet.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Visar en lista över andra repeaternoder som hörts via nollhoppsannonser. Varje rad är id-prefix-hex:timestamp:snr-times-4.';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Tar bort det första matchande inlägget (genom pubkey-prefiks (hex)) från grannlistan.';

  @override
  String get repeater_cliHelpRegion =>
      '(Endast seriell anslutning) Listar alla definierade regioner och aktuella behörigheter för flood-trafik.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'MEDDELANDE: detta är ett specialkommando med flera kommandon. Varje efterföljande kommando är ett regionsnamn (indenterat med blanksteg för att indikera en hierarkisk relation, med minst ett blanksteg). Avslutas genom att skicka en tom rad/kommando.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Söker efter region med given namnprefiks (eller \"\" för det globala scopet). Svarar med \"-> regionnamn (föräldernamn) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Lägger till eller uppdaterar en regionsdefinition med det angivna namnet.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Tar bort en regionsdefinition med det angivna namnet. (måste matcha exakt och inte ha några barnregioner)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Ställer \'Flöde\'-behörighet för det angivna området. (\'\' för det globala/gamla scopet)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Tar bort \'F\'lood-behörigheten för det angivna området. (OBS: rekommenderas inte att använda detta i detta skede på den globala/gamla omfattningen!!).';

  @override
  String get repeater_cliHelpRegionHome =>
      'Svarar med den aktuella \'hem\'-regionen. (Notera att detta ännu inte har tillämpats, reserverat för framtida användning).';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Ställer in \'hemregionen\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Sparar regionlistan/kartan till lagring.';

  @override
  String get repeater_cliHelpGps =>
      'Visar GPS-status. Om GPS är avstängd svarar den endast med \"av\", annars svarar den med \"på\", status, fix, antal satelliter.';

  @override
  String get repeater_cliHelpGpsOnOff =>
      'Aktiverar/inaktiverar GPS-strömsättningen.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synkroniserar nätverks tid med GPS-klockan.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Ställer nodens position till GPS-koordinater och sparar inställningar.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Ger platsannonskonfigurationen för noden:\n- ingen: inkludera inte plats i annonser\n- dela: dela gps-plats (från SensorManager)\n- inställningar: annonsera platsen som sparats i inställningar';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Anger konfigurationen för plats i annonser.';

  @override
  String get repeater_commandsListTitle => 'Inställningslista';

  @override
  String get repeater_commandsListNote =>
      'OBS: för de olika \"set ...\" -kommandon finns det även ett \"get ...\" -kommando.';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Ogiltig frekvens (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 till 30 dBm';

  @override
  String get repeater_recvErrors => 'Mottagningsfel';

  @override
  String get room_postsStored => 'Inlägg';

  @override
  String get room_postsPushed => 'Skickade inlägg';

  @override
  String get repeater_cliRegionLoadActive =>
      'Regionladdningsläge: skicka ett regionnamn per rad, indraget med blanksteg under sin förälder (lägg till F efter namnet för att tillåta flood). Rader får inget svar. Skicka en tom rad för att avsluta, och sedan \"region save\" för att spara resultatet.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Regionrad, eller tom för att avsluta';

  @override
  String get repeater_cliRegionLoadEnd => '(slut på regionladdning)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definierar en kedja av regioner i ett kommando: varje namn läggs till under det föregående; \"name,parent\" lägger till namnet och fortsätter sedan under den angivna föräldern. Svarar med regionlistan.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Anger det maximala antalet hopp för vidarebefordran av flood-paket utan regionscope (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Anger det maximala antalet hopp för vidarebefordran av flood-annonser (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Visar det maximala antalet hopp för flood-paket utan regionscope.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Visar det maximala antalet hopp för flood-annonser.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Växlar LoRa-frontändmodulens RX-gain (LNA). Kort utan denna modul svarar \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Växlar LoRa-frontändmodulens TX-gain (PA). Kort utan denna modul svarar \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Visar om LoRa-frontändmodulens RX-gain är påslagen.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Visar om LoRa-frontändmodulens TX-gain är påslagen.';

  @override
  String get repeater_bridgeNote =>
      'Endast tillgängligt på firmware byggd med en brygga (RS232 eller ESP-NOW).';

  @override
  String get repeater_general => 'Allmänt';

  @override
  String get repeater_settingsCategory => 'Inställningar';

  @override
  String get repeater_bridge => 'Bro';

  @override
  String get repeater_logging => 'Logga';

  @override
  String get repeater_neighborsRepeaterOnly => 'Grannar (endast repeater)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Regionhantering (endast repeater)';

  @override
  String get repeater_regionNote =>
      'Regionkommandon har införts för att hantera regiondefinitioner och behörigheter.';

  @override
  String get repeater_gpsManagement => 'GPS Hantering';

  @override
  String get repeater_gpsNote =>
      'GPS-kommando har introducerats för att hantera platsrelaterade ämnen.';

  @override
  String get repeater_getCategory => 'Hämta värden';

  @override
  String get repeater_powerMgmt => 'Effektstyrning';

  @override
  String get repeater_sensors => 'Sensorer';

  @override
  String get repeater_cliHelpPowerOff =>
      'Stänger av enheten. (ingen respons förväntas)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Återställer klockan till en känd tidpunkt och startar om enheten.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Skickar en nollhoppsannons (endast direkta grannar).';

  @override
  String get repeater_cliHelpStartOta =>
      'Startar en firmware-uppdatering via luft, på kompatibla enheter.';

  @override
  String get repeater_cliHelpTime =>
      'Ställer enheten till den angivna Unix-epokens tid. Klockan kan inte gå bakåt.';

  @override
  String get repeater_cliHelpBoard =>
      'Visar tillverkaren av moderkortet / hårdvaru-identifieraren.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Skickar en begäran om nodupptäckt till närliggande grannar. (Endast repeater.)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Visar om energisparläget är aktiverat eller avstängt.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Aktiverar eller inaktiverar energisparläget (om det stöds).';

  @override
  String get repeater_cliHelpErase =>
      '(Endast för seriell kommunikation) Formaterar enhetens filsystem. Raderar alla inställningar och kontakter.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Anger den maximala tillåtna överföringsfrekvensen som en procent (1-100). Justerar automatiskt tidsfaktorn.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Endast för seriell användning) Ersätter enhetsens privata nyckel. Återstart krävs för att tillämpa. Genererar en ny publik nyckel.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Endast SX126x) Aktiverar förstärkt mottagargain för förbättrad känslighet vid högre strömförbrukning.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Anger kontaktinformationen som ska inkluderas i annonserna. Använd \'|\' för att separera olika fält.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Definierar läget för hash-baserad ruttning. 0 = äldre läge, 1 = standard, 2 = strikt. Påverkar hur ruttvägar matchas.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Ställer in känsligheten för detektering av routingloopar: av, minimal, måttlig eller strikt.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Endast för seriell kommunikation) Ställer snabbt bara frekvensen. Kräver omstart. Föredrar \"ställ radio\" för att få full kontroll över radioinställningarna.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Endast ESPNow-brygga) Anger WiFi-kanalen (1-14) som används av bryggan.';

  @override
  String get repeater_cliHelpGetName => 'Visar det konfigurerade nodnamnet.';

  @override
  String get repeater_cliHelpGetRole =>
      'Visar firmware-rollen (repeater, rumsserver osv.).';

  @override
  String get repeater_cliHelpGetPublicKey => 'Visar enhetens publika nyckel.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Endast för seriell användning) Visar enheters privata nyckel. Behandla detta som en hemlighet.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Visar om funktionen för att vidarebefordra paket (som en repeater) är aktiverad eller inaktiverad.';

  @override
  String get repeater_cliHelpGetTx => 'Visar aktuell TX-effekt i dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Visar den konfigurerade radiofrekvensen i MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Visar alla radioparametrar: frekvens, bandbredd, spridningsfaktor, kodningshastighet.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Endast för SX126x) Visar RX:s förstärkningstillstånd.';

  @override
  String get repeater_cliHelpGetAf => 'Visar aktuell tidssats.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Visar den aktuella tillåtna arbetscykeln i procent.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Visar gränsen för kanalinterferens i dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Visar återställningsintervallet för AGC i sekunder.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Visar om dubbelbekräftelseläget är aktiverat (1) eller avstängt (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Visar om gäst har tillåtelse att endast läsa.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Visar intervallet för lokala annonseringar i minuter.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Visar intervallet för flood-annonseringar i timmar.';

  @override
  String get repeater_cliHelpGetGuestPassword => 'Visar det angivna gästlösen.';

  @override
  String get repeater_cliHelpGetLat => 'Visar den angivna latituden.';

  @override
  String get repeater_cliHelpGetLon => 'Visar den angivna longituden.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Visar grundvärdet för rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Visar txdelay-faktorn för flood-läge.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Visar faktorn för fördröjning i direktläge.';

  @override
  String get repeater_cliHelpGetFloodMax => 'Visar maximalt antal flood-hopp.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Visar strängen med kontaktinformation för ägaren.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Visar läget för rutthash (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Visar känsligheten för att detektera loopar.';

  @override
  String get repeater_cliHelpGetAcl =>
      'Visar åtkomstkontrollposterna på en repeater. (Endast seriell anslutning.)';

  @override
  String get repeater_cliHelpGetBridgeEnabled => 'Visar om bron är aktiverad.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Visar fördröjningen i bron i millisekunder.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Visar om bron skickar RX- eller TX-paket.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Enbart RS232-brygga) Visar bryggans baud-hastighet.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Endast ESPNow-brygga) Visar WiFi-kanal för bryggan.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Endast ESPNow-brygga) Visar bryggans delade hemlighet.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Endast för NRF52) Visar versionen av bootloadern.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Visar ADC-multiplikatorn (skalning av batterispänning).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Anger om kortet har stöd för strömhantering.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Visar aktuell strömkälla: extern eller batteri.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Visar de senaste orsakerna till återställning och avstängning.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Visar batterispänningen vid start i millivolt (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Läser en anpassad sensorinställning via nyckel.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Skapar en anpassad inställning för en sensor.';

  @override
  String get repeater_cliHelpSensorList =>
      'Visar alla anpassade sensorinställningar, sorterade från ett valfritt startindex.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Visar det aktuella standardområde.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Definierar standardområde. Använd \"<null>\" för att återställa till standard.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Listar regioner som tillåter flood-trafik.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Listar regioner som blockerar flood-trafik.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Endast för seriell kommunikation) Visar statistik på paketnivå.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Endast seriell anslutning) Visar radiostatistik.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Enbart för seriell kommunikation) Visar grundläggande firmware-statistik.';

  @override
  String get telemetry_receivedData => 'Mottagen Telemetridata';

  @override
  String get telemetry_requestTimeout => 'Telemetryförfrågan gick ut.';

  @override
  String get telemetry_noData => 'Inga telemetridata tillgängliga.';

  @override
  String get telemetryProfile_title => 'Telemetrietiketter';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Etiketter: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Firmware: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'Firmware har inte lästs än. Den läses efter en administratörsinloggning.';

  @override
  String get telemetryProfile_automatic => 'Automatiskt';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Passar denna firmware: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Ingen profil passar denna firmware';

  @override
  String get telemetryProfile_none => 'Ingen';

  @override
  String get telemetryProfile_noneSubtitle => 'Vanliga kanaletiketter';

  @override
  String get telemetryProfile_empty =>
      'Inga etikettprofiler än: Öppna fil eller Klistra in JSON';

  @override
  String get telemetryProfile_importFile => 'Öppna fil';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Kunde inte importera: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Spara fil';

  @override
  String telemetryProfile_saved(String file) {
    return 'Sparade $file';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Kunde inte spara: $error';
  }

  @override
  String get telemetryProfile_import => 'Klistra in JSON';

  @override
  String get telemetryProfile_importHint =>
      'Klistra in en telemetrietikettprofil (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return 'Importerade $name';
  }

  @override
  String get telemetryProfile_export => 'Kopiera JSON';

  @override
  String telemetryProfile_exported(String name) {
    return '$name kopierades som JSON';
  }

  @override
  String get telemetryProfile_importedTag => 'Importerad';

  @override
  String get telemetryProfile_remove => 'Ta bort importerad profil';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (sensorn skickade $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batteri';

  @override
  String get telemetry_voltageLabel => 'Spänning';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU Temperatur';

  @override
  String get telemetry_temperatureLabel => 'Temperatur';

  @override
  String get telemetry_currentLabel => 'Ström';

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
  String get telemetry_digitalInputLabel => 'Digital ingång';

  @override
  String get telemetry_digitalOutputLabel => 'Digital utgång';

  @override
  String get telemetry_analogInputLabel => 'Analog ingång';

  @override
  String get telemetry_analogOutputLabel => 'Analog utgång';

  @override
  String get telemetry_genericLabel => 'Allmän sensor';

  @override
  String get telemetry_luminosityLabel => 'Ljusstyrka';

  @override
  String get telemetry_presenceLabel => 'Närvaro';

  @override
  String get telemetry_humidityLabel => 'Luftfuktighet';

  @override
  String get telemetry_accelerometerLabel => 'Accelerometer';

  @override
  String get telemetry_pressureLabel => 'Tryck';

  @override
  String get telemetry_altitudeLabel => 'Höjd';

  @override
  String get telemetry_frequencyLabel => 'Frekvens';

  @override
  String get telemetry_percentageLabel => 'Procent';

  @override
  String get telemetry_concentrationLabel => 'Koncentration';

  @override
  String get telemetry_powerLabel => 'Effekt';

  @override
  String get telemetry_distanceLabel => 'Avstånd';

  @override
  String get telemetry_energyLabel => 'Energi';

  @override
  String get telemetry_directionLabel => 'Riktning';

  @override
  String get telemetry_timeLabel => 'Tid';

  @override
  String get telemetry_gyrometerLabel => 'Gyrometer';

  @override
  String get telemetry_colourLabel => 'Färg';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Brytare';

  @override
  String get telemetry_polylineLabel => 'Polylinje';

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
  String get telemetry_error => 'Det gick inte att hämta data';

  @override
  String get neighbors_receivedData => 'Mottagna grannars data';

  @override
  String get neighbors_requestTimedOut =>
      'Tidsgränsen för grannförfrågan överskreds.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Fel vid inläsning av grannar: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Repeatergrannar';

  @override
  String get neighbors_noData => 'Inga grannuppgifter finns tillgängliga.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Okänd $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Hördes: $time sedan';
  }

  @override
  String get neighbors_tabList => 'Lista';

  @override
  String get neighbors_tabMap => 'Karta';

  @override
  String get neighbors_discoverTooltip => 'Skicka upptäcktsförfrågan';

  @override
  String get neighbors_discoverySent =>
      'Upptäcktsförfrågan skickad till repeatern.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Upptäckten misslyckades: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Radera alla grannar';

  @override
  String get neighbors_eraseConfirm =>
      'Detta tar bort alla grannar från repeatern. De dyker upp igen när adverts tas emot.';

  @override
  String get neighbors_erased => 'Alla grannar raderade.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Det gick inte att radera grannar: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$fetched av $total hämtade';
  }

  @override
  String get neighbors_retryRemaining => 'Försök igen med resten';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Ingen granne har en plats att visa på kartan.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '$count grannar utan plats är dolda.';
  }

  @override
  String get channelPath_title => 'Paketrutt';

  @override
  String get channelPath_viewMap => 'Visa karta';

  @override
  String get channelPath_otherObservedPaths => 'Andra observerade rutter';

  @override
  String get channelPath_repeaterHops => 'Repeaterhopp';

  @override
  String get channelPath_noHopDetails =>
      'Hoppdetaljer anges inte för det här paketet.';

  @override
  String get channelPath_tooLongForRoute =>
      'Det här meddelandet var för långt för att radion skulle kunna rapportera dess rutt.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Laddar repeaterplatser från onlinekartan...';

  @override
  String get channelPath_messageDetails => 'Meddelandets detaljer';

  @override
  String get channelPath_senderLabel => 'Avsändare';

  @override
  String get channelPath_timeLabel => 'Tid';

  @override
  String get channelPath_repeatsLabel => 'Upprepa';

  @override
  String channelPath_pathLabel(int index) {
    return 'Rutt $index';
  }

  @override
  String get channelPath_observedLabel => 'Observerat';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Observerad rutt $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Ingen platsdata';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month kl. $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Okänd';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Direkt';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 av $total hopp';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed av $total hopp';
  }

  @override
  String get channelPath_mapTitle => 'Ruttkarta';

  @override
  String get channelPath_noRepeaterLocations =>
      'Inga repeaterpositioner är tillgängliga för den här rutten.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Rutt $index (primär)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Rutt';

  @override
  String get channelPath_observedPathHeader => 'Observerad rutt';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Inga hoppdetaljer finns tillgängliga för detta paket.';

  @override
  String get channelPath_unknownRepeater => 'Okänd repeater';

  @override
  String get community_title => 'Gemenskap';

  @override
  String get community_create => 'Skapa Gemenskap';

  @override
  String get community_createDesc =>
      'Skapa en ny gemenskap och dela via QR-kod.';

  @override
  String get community_join => 'Gå med';

  @override
  String get community_joinTitle => 'Gå med i gemenskapen';

  @override
  String community_joinConfirmation(String name) {
    return 'Vill du gå med i communityn \"$name\"?';
  }

  @override
  String get community_scanQr => 'Skanna Gemenskapens QR';

  @override
  String get community_scanInstructions =>
      'Rikta kameran mot en QR-kod i communityn';

  @override
  String get community_showQr => 'Visa QR-kod';

  @override
  String get community_publicChannel => 'Publik communitykanal';

  @override
  String get community_hashtagChannel => 'Hashtag för gemenskapen';

  @override
  String get community_name => 'Gemenskapens namn';

  @override
  String get community_enterName => 'Ange communityns namn';

  @override
  String community_created(String name) {
    return 'Community \"$name\" har skapats';
  }

  @override
  String community_joined(String name) {
    return 'Medlem i communityn \"$name\"';
  }

  @override
  String get community_qrTitle => 'Dela Gemenskap';

  @override
  String community_qrInstructions(String name) {
    return 'Skanna denna QR-kod för att gå med i \"$name\"';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Community-hashtagkanaler kan endast nås av medlemmar i communityn';

  @override
  String get community_invalidQrCode => 'Ogiltig community QR-kod';

  @override
  String get community_alreadyMember => 'Är redan medlem';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Du är redan medlem av \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Lägg till publik communitykanal';

  @override
  String get community_addPublicChannelHint =>
      'Lägg automatiskt till den publika kanalen för den här communityn';

  @override
  String get community_noCommunities => 'Inga gemenskaper har anslutats ännu';

  @override
  String get community_scanOrCreate =>
      'Skanna en QR-kod eller skapa en community för att komma igång';

  @override
  String get community_manageCommunities => 'Hantera Gemenskaper';

  @override
  String get community_delete => 'Lämna Gemenskap';

  @override
  String community_deleteConfirm(String name) {
    return 'Lämna \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Detta kommer också att radera $count kanal/kanaler och deras meddelanden.';
  }

  @override
  String community_deleted(String name) {
    return 'Lämnade community \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Regenerera hemlig kod';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Regenerera den hemliga nyckeln för \"$name\"? Alla medlemmar måste scanna den nya QR-koden för att fortsätta kommunicera.';
  }

  @override
  String get community_regenerate => 'Regenerera';

  @override
  String community_secretRegenerated(String name) {
    return 'Hemligheten har genererats om för “$name”';
  }

  @override
  String get community_updateSecret => 'Uppdatera hemlighet';

  @override
  String community_secretUpdated(String name) {
    return 'Hemlighet uppdaterad för \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Skanna den nya QR-koden för att uppdatera hemligheten för \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Lägg till Gemenskapens Hashtag';

  @override
  String get community_addHashtagChannelDesc =>
      'Lägg till en hashtag-kanal för denna community';

  @override
  String get community_selectCommunity => 'Välj Gemenskap';

  @override
  String get community_regularHashtag => 'Vanlig Hash Tag';

  @override
  String get community_regularHashtagDesc =>
      'Offentlig hashtag (alla kan gå med)';

  @override
  String get community_communityHashtag => 'Gemenskaps-hashtag';

  @override
  String get community_communityHashtagDesc => 'Endast för medlemmar';

  @override
  String community_forCommunity(String name) {
    return 'För $name';
  }

  @override
  String get listFilter_tooltip => 'Filtrera och sortera';

  @override
  String get listFilter_sortBy => 'Sortera efter';

  @override
  String get listFilter_latestMessages => 'Senaste meddelanden';

  @override
  String get listFilter_heardRecently => 'Nyligen hörd';

  @override
  String get listFilter_az => 'A-Ö';

  @override
  String get listFilter_filters => 'Filteralternativ';

  @override
  String get listFilter_all => 'Alla';

  @override
  String get listFilter_favorites => 'Favoriter';

  @override
  String get listFilter_addToFavorites => 'Lägg till i favoriter';

  @override
  String get listFilter_removeFromFavorites => 'Ta bort från favoriter';

  @override
  String get listFilter_users => 'Användare';

  @override
  String get listFilter_repeaters => 'Repeatrar';

  @override
  String get listFilter_roomServers => 'Rumsservrar';

  @override
  String get listFilter_unreadOnly => 'Endast oinlästa';

  @override
  String get listFilter_newGroup => 'Ny grupp';

  @override
  String get pathTrace_you => 'Du';

  @override
  String get pathTrace_failed => 'Ruttspårningen misslyckades.';

  @override
  String get pathTrace_notAvailable => 'Ruttspårning är inte tillgänglig.';

  @override
  String get pathTrace_refreshTooltip => 'Uppdatera ruttspårning.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Ett eller flera hopp saknar position!';

  @override
  String get pathTrace_clearTooltip => 'Rensa rutt';

  @override
  String get losSelectStartEnd => 'Välj start- och slutnoder för LOS.';

  @override
  String losRunFailed(String error) {
    return 'Synlinjekontroll misslyckades: $error';
  }

  @override
  String get losClearAllPoints => 'Rensa alla punkter';

  @override
  String get losRunToViewElevationProfile => 'Kör LOS för att se höjdprofil';

  @override
  String get losMenuTitle => 'LOS-menyn';

  @override
  String get losMenuSubtitle =>
      'Tryck på noder eller tryck länge på kartan för anpassade punkter';

  @override
  String get losShowDisplayNodes => 'Visa displaynoder';

  @override
  String get losCustomPoints => 'Anpassade punkter';

  @override
  String losCustomPointLabel(int index) {
    return 'Anpassad $index';
  }

  @override
  String get losPointA => 'Punkt A';

  @override
  String get losPointB => 'Punkt B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenn A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenn B: $value $unit';
  }

  @override
  String get losRun => 'Kör LOS';

  @override
  String get losNoElevationData => 'Inga höjddata';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, fri siktlinje, minsta frigång $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, blockerad av $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: kollar...';

  @override
  String get losStatusNoData => 'LOS: inga data';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total fria, $blocked blockerade, $unknown okända';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Höjddata är inte tillgänglig för ett eller flera prover.';

  @override
  String get losErrorInvalidInput =>
      'Ogiltiga poäng/höjddata för LOS-beräkning.';

  @override
  String get losRenameCustomPoint => 'Byt namn på anpassad punkt';

  @override
  String get losPointName => 'Punktnamn';

  @override
  String get losShowPanelTooltip => 'Visa LOS-panelen';

  @override
  String get losHidePanelTooltip => 'Dölj LOS-panelen';

  @override
  String get losElevationAttribution => 'Höjddata: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Radiohorisont';

  @override
  String get losLegendLosBeam => 'Siktlinje';

  @override
  String get losLegendTerrain => 'Terräng';

  @override
  String get losBlockedSpotsTitle => 'Blockerade punkter';

  @override
  String get losBlockedSpotsHint =>
      'Klicka på en markerad plats för att framhäva den på kartan.';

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
  String get losSelectedObstructionTitle => 'Valt hinder';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Blockerad av $obstruction $heightUnit, $distanceFromA från A och $distanceFromB från B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frekvens';

  @override
  String get losFrequencyInfoTooltip => 'Visa detaljer om beräkningen';

  @override
  String get losFrequencyDialogTitle => 'Beräkning av radiohorisonten';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Med start från k=$baselineK vid $baselineFreq MHz, justerar beräkningen k-faktorn för det aktuella $frequencyMHz MHz-bandet, som definierar den böjda radiohorisonten.';
  }

  @override
  String get contacts_pathTrace => 'Ruttspårning';

  @override
  String get contacts_ping => 'Pinga';

  @override
  String get contacts_repeaterPathTrace => 'Ruttspårning till repeater';

  @override
  String get contacts_repeaterPing => 'Ping-repeater';

  @override
  String get contacts_roomPathTrace => 'Ruttspårning till rumsserver';

  @override
  String get contacts_roomPing => 'Pinga rumsserver';

  @override
  String get contacts_chatTraceRoute => 'Spåra rutt';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Spåra rutt till $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Urklipp är tomt.';

  @override
  String get contacts_clipboardReadFailed =>
      'Kunde inte läsa Urklipp. Tillåt åtkomst till Urklipp i webbläsaren och försök igen.';

  @override
  String get contacts_invalidAdvertFormat => 'Ogiltiga kontaktuppgifter';

  @override
  String get contacts_contactImported => 'Kontakt har importerats.';

  @override
  String get contacts_contactImportFailed => 'Kontakt kunde inte importeras.';

  @override
  String get discoveredContacts_export => 'Exportera upptäckta kontakter';

  @override
  String get discoveredContacts_import => 'Importera upptäckta kontakter';

  @override
  String discoveredContacts_exported(String path) {
    return 'Upptäckta kontakter exporterades till $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Det gick inte att exportera upptäckta kontakter: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Importerade $count upptäckta kontakter.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Inga kontakter hittades i importfilen.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Importerade: $imported, hoppade över redan kända: $skipped, oläsliga poster: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Filen är inte en export av upptäckta kontakter.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Importfilen är för stor (högst $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Det gick inte att importera upptäckta kontakter: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Nollhoppsannons';

  @override
  String get contacts_floodAdvert => 'Flood-annonsering';

  @override
  String get contacts_copyAdvertToClipboard => 'Kopiera annons till urklipp';

  @override
  String get contacts_addContactFromClipboard =>
      'Lägg till kontakt från urklipp';

  @override
  String get contacts_scanQrCode => 'Skanna QR-kod';

  @override
  String get contacts_scanQrInstructions =>
      'Rikta kameran mot en QR-kod för en MeshCore-kontakt';

  @override
  String get contacts_qrFromGallery => 'Skanna QR från galleriet';

  @override
  String get contacts_noQrCodeFound =>
      'Ingen QR-kod hittades i den valda bilden.';

  @override
  String get contacts_qrGalleryFailed => 'Kunde inte öppna galleriet.';

  @override
  String get contacts_ShareContact => 'Kopiera kontakt till Urklipp';

  @override
  String get contacts_ShareContactZeroHop => 'Dela kontakt via annons';

  @override
  String get contacts_zeroHopContactAdvertSent => 'Skickat kontakt via annons.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Misslyckades med att skicka kontakt.';

  @override
  String get contacts_contactAdvertCopied => 'Annons kopierad till Urklipp.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopiering av annons till Urklipp misslyckades.';

  @override
  String get notification_activityTitle => 'MeshCore Aktivitet';

  @override
  String get notification_lowBatteryTitle => 'Lågt batteri';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Batteriet i $deviceName är på $percent %';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meddelanden',
      one: 'meddelande',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kanalmeddelanden',
      one: 'kanalmeddelande',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nya noder',
      one: 'ny nod',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Ny $contactType upptäckt';
  }

  @override
  String get notification_receivedNewMessage => 'Nytt meddelande mottaget';

  @override
  String get notification_sharedLocation => 'Delade en plats';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Delade en plats: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reagerade med $emoji';
  }

  @override
  String get notification_sentGif => 'Skickade en GIF';

  @override
  String get notification_sentImage => 'Skickade en bild';

  @override
  String get notification_actionReply => 'Svara';

  @override
  String get notification_actionMarkRead => 'Markera som läst';

  @override
  String get notification_actionMuteChannel => 'Tysta kanalen';

  @override
  String get notification_replyHint => 'Meddelande';

  @override
  String get notification_you => 'Du';

  @override
  String get notification_replyFailedTitle => 'Svaret skickades inte';

  @override
  String get notification_replyNotConnected =>
      'Ingen anslutning till en radio. Anslut igen i MeshCore Open och skicka ditt svar igen.';

  @override
  String get notification_replyTooLong =>
      'Ditt svar är för långt för att skickas från en notis. Skicka det från MeshCore Open i stället.';

  @override
  String get notification_replyUnavailable =>
      'Det här samtalet finns inte längre på den anslutna radion.';

  @override
  String get notification_replySendFailed =>
      'Ditt svar har kanske inte skickats. Kontrollera i MeshCore Open och försök igen.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open är inte igång. Öppna appen och skicka ditt svar igen.';

  @override
  String get export_messagesTitle => 'Meddelanden';

  @override
  String get export_messagesDescription =>
      'Bokmärkta meddelanden, sparade som en Markdown-fil.';

  @override
  String get export_locationsTitle => 'Kontakters platser';

  @override
  String get export_locationsDescription =>
      'Kontakter med känd plats, sparade som en GPX-fil för kartappar.';

  @override
  String get settings_exportBookmarks => 'Bokmärken';

  @override
  String get settings_exportBookmarksSuccess => 'Bokmärken exporterade.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Inga bokmärken att exportera.';

  @override
  String get settings_gpxExportRepeaters => 'Repeatrar och rum';

  @override
  String get settings_gpxExportContacts => 'Användare / Companions';

  @override
  String get settings_gpxExportAll => 'Alla kontakter';

  @override
  String get settings_gpxExportSuccess => 'Har exporterat GPX-fil med framgång';

  @override
  String get settings_gpxExportNoContacts => 'Inga kontakter att exportera.';

  @override
  String get settings_gpxExportError =>
      'Det uppstod ett fel när data exporterades.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Repeater- och rumsserverplatser';

  @override
  String get settings_gpxExportChat => 'Companion-positioner';

  @override
  String get settings_gpxExportAllContacts => 'Alla kontakters platser';

  @override
  String get settings_gpxExportShareText =>
      'Kartdata exporterad från meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open export av GPX-kartdata';

  @override
  String get snrIndicator_lastSeen => 'Senast sedd';

  @override
  String get snrIndicator_unknownRepeater => 'Okänd repeater';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Den här repeatern finns inte bland dina kontakter än. Dess namn, plats och alternativ visas när din radio tar emot dess annons.';

  @override
  String get contactsSettings_title => 'Kontaktinställningar';

  @override
  String get contactsSettings_autoAddTitle => 'Lägg till kontakter automatiskt';

  @override
  String get contactsSettings_autoAddDescription =>
      'Lägg till nyligen hörda noder av dessa typer i radions kontakter. Andra kan läggas till senare från Upptäckta kontakter.';

  @override
  String get contactsSettings_otherTitle => 'Kontaktlistgränser';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Användare';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Repeatrar';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Rumsservrar';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Sensorer';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Skriv över äldsta';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'När radions kontaktlista är full ersätts den äldsta kontakten som inte är en favorit.';

  @override
  String get contactsSettings_hopLimit => 'Hoppgräns';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (endast direkt)',
      zero: 'Ingen gräns',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'Radion lägger bara till kontakter automatiskt om de har färre hopp än detta värde. Alla sparas ändå i Upptäckta kontakter.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Begränsa upptäckta kontakter';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Appen begränsar listan ”Upptäckta kontakter” till $limit poster. När gränsen nås tas äldre kontakter bort. Stäng av för att ta bort gränsen.';
  }

  @override
  String get discoveredContacts_Title => 'Upptäckta kontakter';

  @override
  String get discoveredContacts_noMatching => 'Inga matchande kontakter';

  @override
  String get discoveredContacts_searchHint => 'Sök bland upptäckta kontakter';

  @override
  String get discoveredContacts_contactAdded => 'Kontakt tillagd';

  @override
  String get discoveredContacts_addContact => 'Lägg till kontakt';

  @override
  String get discoveredContacts_copyContact => 'Kopiera kontakt till urklipp';

  @override
  String get discoveredContacts_deleteContact => 'Ta bort kontakt';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Ta bort alla upptäckta kontakter';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Är du säker på att du vill ta bort alla upptäckta kontakter?';

  @override
  String get discoveredContacts_scan => 'Sök efter noder i närheten';

  @override
  String get discoveredContacts_scanTitle => 'Noder i närheten';

  @override
  String get discoveredContacts_scanExplanation =>
      'Ber noder inom direkt radioräckvidd att identifiera sig. Repeatrar och sensorer svarar. Rumsservrar och companions gör det oftast inte.';

  @override
  String get discoveredContacts_scanning => 'Söker…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noder hittades',
      one: '1 nod hittades',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Inga noder svarade. Repeatrar begränsar hur ofta de svarar, så försök igen om en minut.';

  @override
  String get discoveredContacts_scanAgain => 'Sök igen';

  @override
  String get discoveredContacts_scanFailed =>
      'Det gick inte att skicka sökförfrågan.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signal $snr dB · de hörde oss med $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Finns redan i kontakter';

  @override
  String get discoveredContacts_scanNameLater =>
      'Namnet visas efter nästa annons';

  @override
  String get chat_sendCooldown =>
      'Vänligen vänta en stund innan du skickar igen.';

  @override
  String get appSettings_jumpToOldestUnread => 'Gå till äldsta olästa';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'När du öppnar en chatt med oinlästa meddelanden, scrolla till det första oinlästa meddelandet istället för det senaste.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Hämta repeaterinställningar automatiskt';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Begär alla inställningar när en repeaters inställningar öppnas. Varje inställning är en separat begäran över LoRa, så det är långsamt och använder sändningstid. När det är av, tryck på Uppdatera alla eller uppdatera enskilda sektioner.';

  @override
  String get appSettings_languageHu => 'Ungerska';

  @override
  String get appSettings_languageJa => 'Japanska';

  @override
  String get appSettings_languageKo => 'Koreanska';

  @override
  String get radioStats_tooltip => 'Radio- och mesh-statistik';

  @override
  String get radioStats_screenTitle => 'Radiostatistik';

  @override
  String get radioStats_sectionSignal => 'Signal';

  @override
  String get radioStats_sectionAirtime => 'Sändningstid';

  @override
  String get radioStats_firmwareTooOld =>
      'Radiostatistik kräver Companion-firmware v1.11 eller senare.';

  @override
  String get radioStats_waiting => 'Väntar på data…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Bakgrundsnivå: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Hämtar radiostatistik…';

  @override
  String get radioStats_settingsTile => 'Radiostatistik';

  @override
  String get translation_title => 'Översättning';

  @override
  String get imageMessages_enableTitle => 'Aktivera bildmeddelanden';

  @override
  String get imageMessages_enableSubtitle =>
      'Skicka bilder över meshnätet. Kräver en engångsnedladdning av bildmodellen.';

  @override
  String get imageMessages_modelSectionTitle => 'Bildmodell';

  @override
  String get imageMessages_downloadModel => 'Ladda ned';

  @override
  String get imageMessages_cancelDownload => 'Avbryt';

  @override
  String get imageMessages_removeModel => 'Ta bort modellen';

  @override
  String get imageMessages_modelReady => 'Färdig';

  @override
  String get imageMessages_modelNotPublished =>
      'Inte publicerad ännu — den här versionen kan inte ladda ned den.';

  @override
  String get imageMessages_downloadFailed =>
      'Bildmodellen kunde inte laddas ner.';

  @override
  String get imageMessages_autoProcessTitle => 'Bearbeta bilder automatiskt';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Rekonstruera varje bild så snart den kommer. Använder cirka 2 GB minne i ungefär en sekund varje gång; låt detta vara avstängt om du hellre vill rekonstruera med ett tryck.';

  @override
  String get translation_enableTitle => 'Aktivera översättning';

  @override
  String get translation_enableSubtitle =>
      'Översätt inkommande meddelanden och möjliggör översättning före avsändning.';

  @override
  String get translation_composerTitle => 'Översätt innan du skickar';

  @override
  String get translation_composerSubtitle =>
      'Styr standardtillståndet för kompositorns översättningsikon.';

  @override
  String get translation_autoIncomingTitle =>
      'Översätt meddelanden automatiskt';

  @override
  String get translation_autoIncomingSubtitle =>
      'Översätter meddelanden automatiskt för notifieringar samt för chattar och kanaler.';

  @override
  String get translation_translateMessage => 'Översätt meddelande';

  @override
  String get translation_targetLanguage => 'Målspråk';

  @override
  String get translation_useAppLanguage => 'Använd appens språk';

  @override
  String get translation_downloadedModelLabel => 'Nedladdad modell';

  @override
  String get translation_presetModelLabel =>
      'Fördefinierad Hugging Face-modell';

  @override
  String get translation_manualUrlLabel => 'Manuell modell-URL';

  @override
  String get translation_downloadModel => 'Ladda ner modellen';

  @override
  String get translation_downloading => 'Nedladdning...';

  @override
  String get translation_working => 'Arbetar…';

  @override
  String get translation_stop => 'Stopp';

  @override
  String get translation_mergingChunks =>
      'Slå samman de nedladdade delarna till en slutlig fil...';

  @override
  String get translation_downloadedModels => 'Nedladdade modeller';

  @override
  String get translation_deleteModel => 'Ta bort modell';

  @override
  String get translation_modelDownloaded =>
      'Översättningsmodellen har laddats ner.';

  @override
  String get translation_downloadStopped => 'Nedladdningen avbruten.';

  @override
  String translation_downloadFailed(String error) {
    return 'Nedladdning misslyckades: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Ange först en URL för en specifik modell.';

  @override
  String get scanner_linuxPairingShowPin => 'Visa PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Dölj PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth‑parnings‑PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Ange PIN för $deviceName (lämna tomt om ingen).';
  }

  @override
  String get translation_messageTranslation => 'Meddelandets översättning';

  @override
  String get translation_translateBeforeSending => 'Översätt innan du skickar';

  @override
  String get translation_composerEnabledHint =>
      'Meddelandena kommer att översättas innan de skickas.';

  @override
  String get translation_composerDisabledHint =>
      'Skicka meddelanden på det ursprungliga, stavade språket.';

  @override
  String translation_translateTo(String language) {
    return 'Översätt till $language';
  }

  @override
  String get translation_translationOptions => 'Översättningsalternativ';

  @override
  String get translation_systemLanguage => 'Språk för systemet';

  @override
  String get background_serviceTitle => 'MeshCore körs';

  @override
  String get background_serviceText => 'Håller radion ansluten';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Tog bort $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Det gick inte att ta bort: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Det gick inte att uppdatera kanalen: $error';
  }

  @override
  String get contact_typeChat => 'Chatt';

  @override
  String get contact_typeRepeater => 'Repeater';

  @override
  String get contact_typeRoom => 'Rum';

  @override
  String get contact_typeSensor => 'Sensor';

  @override
  String get contact_typeUnknown => 'Okänd';

  @override
  String get map_zoomIn => 'Zooma in';

  @override
  String get map_zoomOut => 'Zooma ut';

  @override
  String get map_centerMap => 'Centrera kartan';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS-verifierat';

  @override
  String get pathTrace_legendInferred => 'Antagen position';

  @override
  String get pathMap_viewSingle => 'Enkel';

  @override
  String get pathMap_viewCombined => 'Kombinerat';

  @override
  String get pathMap_play => 'Spela';

  @override
  String get pathMap_pause => 'Pausa';

  @override
  String get pathMap_replay => 'Återspela';

  @override
  String get pathMap_stepBack => 'Föregående hopp';

  @override
  String get pathMap_stepForward => 'Nästa hopp';

  @override
  String get pathMap_animationOn => 'Visa paketanimering';

  @override
  String get pathMap_animationOff => 'Dölj paketanimering';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Hopp $current av $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Observerade rutter: $count';
  }

  @override
  String get pathMap_primary => 'Primär';

  @override
  String pathMap_alternate(int index) {
    return 'Alternativ $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hopp',
      one: '1 hopp',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Delat segment';

  @override
  String get pathMap_legendEstimated => 'Uppskattat segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Används av $count rutter';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hopp saknar position — den visade rutten är ofullständig',
      one: '1 hopp saknar position — den visade rutten är ofullständig',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Visa allt';

  @override
  String get pathMap_hidePath => 'Dölj rutt';

  @override
  String get pathMap_showPath => 'Visa rutt';

  @override
  String get pathMap_collapsePanel => 'Fäll ihop panel';

  @override
  String get pathMap_expandPanel => 'Expandera panel';

  @override
  String get pathMap_expandHopList => 'Expandera hopplistan';

  @override
  String get pathMap_showMap => 'Visa karta';

  @override
  String get pathMap_noLocation => 'Ingen position';

  @override
  String get pathMap_followPacket => 'Lås vy till paket';

  @override
  String get pathMap_unfollowPacket => 'Lås upp vy från paket';

  @override
  String get imageSend_title => 'Skicka bild';

  @override
  String get imageSend_cropNote =>
      'Storleksändrad till 512 × 512 · bildförhållandet bevaras inte';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Komprimerat till ungefär $bytes byte. Mottagarens modell rekonstruerar bilden, så detaljerna skiljer sig.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'Vad mottagarna ser';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Enheten kan inte förhandsgranska rekonstruktionen.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'upprepat $count gånger',
      one: 'upprepat en gång',
      zero: 'ingen repeater hörd',
    );
    return 'Paket $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'upprepat $count gånger',
      one: 'upprepat en gång',
      zero: 'ingen repeater hörd',
    );
    return 'Återställningspaket: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Förbereder förhandsvisning…';

  @override
  String get imageSend_tryAnother => 'Prova en annan version';

  @override
  String get imageSend_versionsHint =>
      'Varje version rekonstrueras lite olika. Välj den som liknar ditt foto mest.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Version $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paket',
      one: '1 paket',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Bildmodellen har ännu inte laddats ner. Ladda ner den i Inställningar för att skicka bilder.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'Överförd storlek';

  @override
  String get imageSend_quality => 'Kvalitet';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Hög';

  @override
  String get imageSend_packetsLabel => 'Paket';

  @override
  String get imageSend_airtimeLabel => 'Sändningstid';

  @override
  String get imageSend_sizeLabel => 'Nyttolast';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paket',
      one: 'paket',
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
  String get imageSend_radioUnknownTitle => 'Radioinställningarna är okända';

  @override
  String get imageSend_radioUnknownBody =>
      'Anslut till en enhet så att sändningstiden kan beräknas.';

  @override
  String get imageSend_longSendTitle => 'Lång överföring';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Det här kommer att hålla kanalen upptagen i ungefär $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood-routing: varje repeater inom räckvidd sänder om varje paket, så kanalen hålls upptagen längre än så här.';

  @override
  String get imageSend_parityTitle => 'Lägg till återställningspaket';

  @override
  String get imageSend_paritySubtitle =>
      'Ett extra paket. Gruppmeddelanden kvitteras inte, så mottagaren kan återskapa bilden om ett enda paket går förlorat.';

  @override
  String get imageSend_send => 'Skicka';

  @override
  String get imageSend_cancel => 'Avbryt';

  @override
  String get imageSend_encodeFailed => 'Denna bild kan inte kodas.';

  @override
  String get imageSend_codecDownloading =>
      'Bildmodellen laddas fortfarande ned.';

  @override
  String get imageSend_codecUnavailable =>
      'Bildsändning är inte tillgänglig på den här enheten.';

  @override
  String get imageSend_codecDisabled =>
      'Bildmeddelanden är avstängda i inställningarna.';

  @override
  String get imageSend_deviceUnsupported =>
      'Den här radion kan inte skicka bildpaket. Anslut en enhet med Companion-firmware 13 eller senare.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Bilder skickas som gruppdata och kan därför bara skickas till en kanal — inte som direktmeddelande.';

  @override
  String get imageSend_tooLarge =>
      'Bilden kodades till fler paket än meshformatet tillåter.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paket',
      one: 'paket',
    );
    return 'Bilden skickades som $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Bilden kunde inte skickas: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Skickar bild — paket $sent av $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nod $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received av $total paket';
  }

  @override
  String get receivedImage_queued => 'Väntar på avkodning';

  @override
  String get receivedImage_tapToDecode => 'Tryck för att avkoda';

  @override
  String get receivedImage_decoding => 'Rekonstruerar… cirka 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Bilden är ofullständig — $received av $total paket kom fram';
  }

  @override
  String get receivedImage_corrupt => 'Bilden kunde inte rekonstrueras';

  @override
  String get receivedImage_decoderMissing =>
      'Bild mottagen — bildavkodning är avstängd';

  @override
  String get receivedImage_evicted => 'Bilden lagras inte längre';

  @override
  String get receivedImage_retry => 'Försök igen';

  @override
  String get receivedImage_decodeAgain => 'Avkoda igen';

  @override
  String get receivedImage_openSettings => 'Konfigurera';

  @override
  String get receivedImage_tapToProcess => 'Tryck för att bearbeta';

  @override
  String get receivedImage_save => 'Spara bild';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'AI-rekonstruerad från $bytes byte; fina detaljer skapas av modellen och överförs inte.';
  }

  @override
  String get receivedImage_syntheticBadge => 'AI-rekonstruerad';

  @override
  String get receivedImage_packetInfo => 'Paketinformation';

  @override
  String get receivedImage_parityRecovered =>
      'Ett paket återskapades från återställningspaketet.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Rekonstruerad på $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Kunde inte spara bilden';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'paket',
      one: 'paket',
    );
    return '$bytes byte · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds s';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Över 158 byte: skickas högst $count gånger';
  }

  @override
  String get reviewMode_dialogTitle => 'Aktivera granskningsläge?';

  @override
  String get reviewMode_dialogBody =>
      'Granskningsläget ansluter till en simulerad radio med exempelkontakter, kanaler och meddelanden. Ingen riktig radio behövs.';

  @override
  String get reviewMode_confirm => 'Aktivera';

  @override
  String get reviewMode_cancel => 'Avbryt';

  @override
  String get reviewMode_banner => 'Granskningsläge — simulerad data';

  @override
  String get reviewMode_sendTest => 'Skicka testmeddelande';

  @override
  String get reviewMode_testSent => 'Ett testmeddelande kommer snart.';

  @override
  String get reviewMode_exit => 'Avsluta';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Det gick inte att starta granskningsläget: $error';
  }

  @override
  String get channels_waitForSync =>
      'Kanalerna laddas fortfarande från radion. Försök igen när synkroniseringen är klar.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'Namnet är för långt (max $maxBytes byte).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: ange ett värde';
  }

  @override
  String get repeater_floodMaxAdvert => 'Max antal flood-hopp för advert';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maximalt antal hopp som en flood-advert får färdas (0–64, standard 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Max antal flood-hopp utan region';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maximalt antal hopp för flood utan regionomfång (0–64, standard 64). Ett lågt värde som 3 håller trafik utan region lokal.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Samma som flood max';

  @override
  String get repeater_rxDelay => 'Mottagningsfördröjning';

  @override
  String get repeater_rxDelayHelper =>
      'Håller tillbaka flood-paket som hörs med svag signal innan de vidarebefordras, så att vägar med stark signal går först och färre dubbletter skickas (0–20, 0 stänger av det).';

  @override
  String get repeater_cad => 'Kanalaktivitetsdetektering';

  @override
  String get repeater_cadHelper =>
      'Lyssnar efter aktivitet före sändning och väntar medan kanalen är upptagen. Fungerar tillsammans med störningströskeln.';

  @override
  String get repeater_adcMultiplier => 'Kalibrering av batterispänning';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplikator för avläsningen av batterispänningen (0–10). 0 använder kortets standardvärde.';

  @override
  String get repeater_boardSupportNote =>
      'Alla kort stöder inte detta. Kort som inte stöder det avvisar ändringen.';

  @override
  String get repeater_extraSf => 'Extra spridningsfaktorer';

  @override
  String get repeater_extraSfHelper =>
      'Upp till 3 extra spridningsfaktorer att lyssna på samtidigt, separerade med kommatecken (till exempel 9,10). Lämna tomt för att stänga av.';

  @override
  String get repeater_lr2021Only =>
      'Endast för repeatrar med LR2021-radio. Andra repeatrar har inte den här inställningen och avvisar den.';

  @override
  String get losMapDetailTooltip => 'Kartdetaljer';

  @override
  String get losUnitsTooltip => 'Enheter';

  @override
  String get losDistance => 'Avstånd';

  @override
  String get losClearance => 'Frigång';

  @override
  String get losBlockedBy => 'Blockeras av';

  @override
  String get losObstruction => 'Hinder';

  @override
  String losDistanceFromA(String distance) {
    return '$distance från A';
  }

  @override
  String get losWorstBadge => 'VÄRST';

  @override
  String losBlockedAmount(String amount) {
    return 'Blockerad $amount';
  }

  @override
  String get losFromA => 'Från A';

  @override
  String get losFromB => 'Från B';

  @override
  String get losElevation => 'Höjd';

  @override
  String get losCenterOnMap => 'Centrera på kartan';

  @override
  String get losStatusClear => 'Fri';

  @override
  String get losStatusMarginal => 'Marginell';

  @override
  String get losStatusBlocked => 'Blockerad';

  @override
  String get losStatusCheckingShort => 'Kontrollerar';

  @override
  String get losStatusNoResult => 'Inget resultat';

  @override
  String get losSelectedPill => 'Vald';

  @override
  String get gif_tapToLoad => 'Tryck för att ladda GIF';

  @override
  String get gif_loadFailedRetry =>
      'Det gick inte att ladda GIF\nTryck för att försöka igen';

  @override
  String get qr_cameraPermissionDenied =>
      'Kamerabehörighet nekades.\nAktivera kameraåtkomst i inställningarna.';

  @override
  String get qr_cameraUnsupported => 'Kameran stöds inte på den här enheten.';

  @override
  String get qr_cameraUnavailableTitle => 'Kameran är inte tillgänglig';

  @override
  String get qr_cameraUnavailableDesktop =>
      'Appen kan inte använda kameran på Windows och Linux. Skanna en QR-kod från en bild i stället.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Det gick inte att starta kameran.\n$details';
  }

  @override
  String get qr_flash => 'Blixt';

  @override
  String get qr_switchCamera => 'Byt kamera';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Bildmodellen kunde inte laddas ned: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => 'Dölj: dold tills du lämnar kartan.';

  @override
  String get map_markerRemoveHint =>
      'Ta bort: förblir dold tills du återställer den från filtermenyn.';

  @override
  String get map_markerRemoved => 'Markör borttagen';

  @override
  String get map_restoreRemovedMarkers => 'Återställ borttagna markörer';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count borttagna';
  }

  @override
  String map_markersRestored(int count) {
    return 'Återställde $count markörer';
  }

  @override
  String get map_setLocationConfirmTitle => 'Ange som din plats?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Din nod kommer att annonsera denna position:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Ange plats';

  @override
  String get map_locationSetSuccess => 'Nodens plats uppdaterad';

  @override
  String get map_locationSetFailed =>
      'Enheten bekräftade inte den nya platsen. Försök igen.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count markörer här';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count delade markörer. Tryck för att visa dem.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Du och $count markörer';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Delad markör: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Uppdatera plats';

  @override
  String get map_locationUpdated => 'Platsen uppdaterad';

  @override
  String map_locationNotShared(String name) {
    return '$name svarade utan plats';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Inget svar från $name';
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
    return 'Nedladdningen avbröts. $count brickor cachades.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Området är för stort';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Det här området kräver $count brickor, vilket överskrider gränsen på $max. Välj ett mindre område eller sänk maximal zoom.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Detta raderar alla meddelanden i den här konversationen från den här enheten. Det går inte att ångra.';

  @override
  String get channels_clearChatConfirm =>
      'Detta raderar alla meddelanden i den här kanalen från den här enheten, inklusive mottagna bilder. Det går inte att ångra.';

  @override
  String get channels_timeNow => 'nu';

  @override
  String channels_timeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String channels_timeHours(int hours) {
    return '$hours h';
  }

  @override
  String channels_timeDays(int days) {
    return '$days d';
  }

  @override
  String channels_indexChip(int index) {
    return 'KAN $index';
  }

  @override
  String get reaction_unknownSender => 'Okänd';

  @override
  String get pathMap_noSelfGpsFix => 'Den lokala noden har ingen GPS-fix';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Kunde inte skicka sökvägsspårningen: $error';
  }

  @override
  String get losErrorNoInternet => 'Höjddata kräver internetanslutning';

  @override
  String get losResultStale => 'Föråldrat: antennhöjden har ändrats';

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
  String get telemetry_loading => 'Läser in telemetri…';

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
      'Inte ansluten till en radio. Anslut och försök igen.';

  @override
  String get settings_requiresConnection =>
      'Anslut till en radio för att använda detta';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Ogiltig TX-effekt ($min till $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Kontaktinställningar sparade';

  @override
  String get settings_locationClearHelper =>
      'Lämna båda fälten tomma för att ta bort din plats.';

  @override
  String get settings_locationCleared => 'Platsen borttagen';

  @override
  String get settings_regionFetchDiscovering =>
      'Söker efter repeatrar i närheten…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Frågar repeater $current av $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Inga repeatrar är kända ännu. Lägg till en repeater som kontakt eller vänta tills en annonserar, och försök sedan igen.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Ingen repeater i närheten svarade. Flytta dig närmare en repeater och försök igen.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Routing';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Återställ rutningsinställningar till standard';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Återställ routningsinställningarna i det här avsnittet till standardvärden';

  @override
  String get appSettings_routingResetToDefault =>
      'Rutningsinställningar återställda till standard';

  @override
  String get appSettings_imageMessagesSection => 'Bildmeddelanden';

  @override
  String get appSettings_showApiKey => 'Visa API-nyckel';

  @override
  String get appSettings_hideApiKey => 'Dölj API-nyckel';

  @override
  String get translation_defaultModelName => 'Modell';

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
  String get repeater_radioDisconnected => 'Radion frånkopplad';

  @override
  String get repeater_radioDisconnectedHint =>
      'Återanslut till din radio för att skicka kommandon, uppdatera eller spara ändringar.';

  @override
  String get repeater_cliSend => 'Skicka kommando';

  @override
  String get repeater_cliCopyTranscript => 'Kopiera utskrift';

  @override
  String get repeater_cliShareTranscript => 'Dela utskrift';

  @override
  String get repeater_cliTranscriptCopied => 'Utskrift kopierad';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Rensa kommandohistoriken? Det går inte att ångra.';

  @override
  String get repeater_cliSearchCommands => 'Sök kommandon';

  @override
  String get repeater_cliNoMatchingCommands => 'Inga matchande kommandon';

  @override
  String get debugLog_clearConfirm =>
      'Rensa alla loggposter? Det går inte att ångra.';

  @override
  String get repeater_unsavedChangesTitle => 'Osparade ändringar';

  @override
  String get repeater_unsavedChangesMessage =>
      'Du har ändringar som inte har sparats i repeatern.';

  @override
  String get repeater_discardChanges => 'Förkasta';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: kommando skickat. Repeatern svarar inte på detta kommando.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value är inte giltigt';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'Privat nyckel måste vara exakt $length hexadecimala tecken';
  }

  @override
  String get contacts_advertFailed => 'Kunde inte skicka annonsen';

  @override
  String get contacts_manageGroups => 'Hantera grupper';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Nyckelprefix $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Ansluten till';

  @override
  String get usbChooseSerialPort => 'Välj serieport';

  @override
  String neighbors_durationSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String neighbors_durationMinutes(int minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '$days d $hours h';
  }

  @override
  String get networkMap_settingsSection => 'Nätverkskarta';

  @override
  String get networkMap_uploadTitle => 'Dela vad min radio hör';

  @override
  String get networkMap_uploadExplanation =>
      'När detta är på och din radio är ansluten skickar appen en kort sammanfattning av paketen som din radio hör till MeshCore Opens nätverkskarta, så att alla kan se vilka repeaters som finns och hur de hänger ihop. Den skickar varje pakets typ, rutt, antal hopp, signalstyrka och storlek, plus repeaternamn och ungefärliga platser från deras egna annonser. Den skickar aldrig meddelandetext, vem som pratar med vem, kanalnamn, dina kontakter eller din exakta position: platser avrundas till cirka 2 km, och din app får ett nytt slumpmässigt ID varje dag.';

  @override
  String get networkMap_whatWeCollect => 'Vad vi samlar in';

  @override
  String get networkMap_promptTitle => 'Hjälpa till att bygga nätverkskartan?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open kan dela vad din radio hör med den offentliga nätverkskartan på map.meshcoreopen.org, så att alla kan se vilka repeaters som finns och hur de hänger ihop.\n\nDen skickar aldrig meddelandetext, vem som pratar med vem, kanalnamn, dina kontakter eller din exakta position. Platser avrundas till cirka 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Du kan ändra detta när som helst under Inställningar → Appinställningar → Nätverkskarta.';

  @override
  String get networkMap_promptAccept => 'Dela';

  @override
  String get networkMap_promptDecline => 'Nej tack';

  @override
  String get networkMap_statusOff => 'Av. Inget skickas.';

  @override
  String get networkMap_statusWaiting => 'På. Väntar på radioanslutning.';

  @override
  String get networkMap_statusNothingSent => 'På. Inget skickat ännu.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Senast skickat $time. $count paket idag.';
  }

  @override
  String get networkMap_sourceLocal => 'Lokal';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Båda';

  @override
  String get networkMap_sourceLocalHint => 'Noder som din radio har hört';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repeatrar från den online-baserade nätverkskartan';

  @override
  String get networkMap_sourceBothHint =>
      'Din radios noder plus den online-baserade nätverkskartan';

  @override
  String get networkMap_zoomInHint =>
      'Zooma in för att se nätverkskartan online';

  @override
  String get networkMap_loadFailed =>
      'Det gick inte att ladda nätverkskartan online';

  @override
  String get networkMap_inYourContacts => 'I dina kontakter';

  @override
  String get networkMap_status => 'Status';

  @override
  String get networkMap_statusActive => 'Aktiv den senaste timmen';

  @override
  String get networkMap_statusRecent => 'Hörd under det senaste dygnet';

  @override
  String get networkMap_statusStale => 'Inte hörd på sistone';

  @override
  String get networkMap_confirmed => 'Bekräftad';

  @override
  String get networkMap_singleSource => 'Enskild källa, ännu inte bekräftad';

  @override
  String get networkMap_reports => 'Rapporter';

  @override
  String get networkMap_locationEstimated =>
      'Ungefärlig plats, uppskattad utifrån vilka som hörde den';

  @override
  String get networkMap_locationAdvertised =>
      'Ungefärlig plats, från dess egen annons';

  @override
  String get networkMap_heardByRadio => 'Hörd av din radio';

  @override
  String get networkMap_inYourArea => 'I ditt område';

  @override
  String get networkMap_farAway => 'Långt bort. Hantering når inte dit.';

  @override
  String get networkMap_addToContacts => 'Lägg till i kontakter';

  @override
  String get networkMap_manage => 'Hantera';

  @override
  String get networkMap_addedToContacts => 'Tillagd i kontakter';

  @override
  String get networkMap_addFailed => 'Det gick inte att lägga till i kontakter';

  @override
  String get networkMap_unnamed => 'Namnlös repeater';

  @override
  String get holidayGreeting_halloween =>
      'Glad Halloween|Trevlig Halloween|Happy Halloween|Gott Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Glad Thanksgiving|Trevlig Thanksgiving|Happy Thanksgiving|Glad tacksägelsedag';

  @override
  String get holidayGreeting_christmas =>
      'God jul|Glad jul|Trevlig jul|Merry Christmas|God jul och gott nytt år';

  @override
  String get holidayGreeting_newYear =>
      'Gott nytt år|Happy New Year|Ett gott nytt år';

  @override
  String get chat_loadOlderMessages => 'Ladda äldre meddelanden';

  @override
  String get messageFilter_title => 'Meddelandefilter';

  @override
  String get messageFilter_settingsSubtitle =>
      'Dölj skräppost och upprepade meddelanden';

  @override
  String get messageFilter_enabled => 'Filtrera meddelanden';

  @override
  String get messageFilter_filteringSection => 'Filtrering';

  @override
  String get messageFilter_enabledSubtitle =>
      'Gäller alla kanaler om det inte stängs av i kanalens meny';

  @override
  String get messageFilter_info =>
      'Döljer skräppost och upprepade meddelanden i kanaler. Körs bara i appen och påverkar inte din Companion-radio.';

  @override
  String get messageFilter_displayTitle => 'Filtrerade meddelanden';

  @override
  String get messageFilter_displayHide => 'Dölj helt';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Dölj filtrerade meddelanden i stället för att visa en platshållare';

  @override
  String get messageFilter_rulesSection => 'Dina regler';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Regler ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Regler';

  @override
  String get messageFilter_rulesHint =>
      'Dölj meddelanden efter ord, fras eller avsändarnamn';

  @override
  String get messageFilter_rulesEmptyTitle => 'Inga regler ännu';

  @override
  String get messageFilter_rulesEmpty =>
      'Lägg till ett ord, en fras eller ett avsändarnamn för att dölja matchande meddelanden';

  @override
  String get messageFilter_addRule => 'Lägg till regel';

  @override
  String get messageFilter_editRule => 'Redigera regel';

  @override
  String get messageFilter_rulePattern => 'Ord, fras eller namn';

  @override
  String get messageFilter_rulePatternHint => 't.ex. meshos';

  @override
  String get messageFilter_ruleWhere => 'Sök i';

  @override
  String get messageFilter_ruleFieldText => 'Meddelandetext';

  @override
  String get messageFilter_ruleFieldSender => 'Avsändarnamn';

  @override
  String get messageFilter_ruleFieldBoth => 'Båda';

  @override
  String get messageFilter_ruleMatch => 'Matchning';

  @override
  String get messageFilter_ruleMatchContains => 'Innehåller';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Helt ord';

  @override
  String get messageFilter_ruleMatchExact => 'Exakt';

  @override
  String get messageFilter_ruleDeleted => 'Regeln har raderats';

  @override
  String get messageFilter_ruleSaved => 'Regeln har sparats';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regler raderade',
      one: '1 regel raderad',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Radera regler?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Radera $count regler från meddelandefiltret?',
      one: 'Radera 1 regel från meddelandefiltret?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regler aktiverade',
      one: '1 regel aktiverad',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regler inaktiverade',
      one: '1 regel inaktiverad',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Sök i regler';

  @override
  String get messageFilter_rulesNoResults => 'Inga matchande regler';

  @override
  String get messageFilter_selectRules => 'Markera regler';

  @override
  String get messageFilter_turnOn => 'Aktivera';

  @override
  String get messageFilter_turnOff => 'Inaktivera';

  @override
  String get messageFilter_automaticSection => 'Automatiskt';

  @override
  String get messageFilter_duplicates => 'Upprepade meddelanden';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Skickat igen av en person, eller av 3 eller fler personer';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Utskick som räknas som upprepning: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'En person, varje utskick inom 10 minuter från det förra';

  @override
  String get messageFilter_repeatedCharacters => 'Upprepade tecken';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Långa följder av samma tecken, som ”aaaaaaaaaaaaaaaaaaaa”';

  @override
  String get messageFilter_futureTimestamps => 'Meddelanden från framtiden';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Skickade med en tid mer än 5 minuter framåt. Döljer även personer vars radio har fel klocka.';

  @override
  String get messageFilter_learning => 'Lär av skräppostanmälningar';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Markerade som skräppost: $spam, som inte skräppost: $notSpam';
  }

  @override
  String get messageFilter_resetLearning => 'Återställ inlärning';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Glöm allt som lärts från meddelanden markerade som skräppost och de senaste meddelandena';

  @override
  String get messageFilter_resetLearningNothing => 'Inget inlärt ännu';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Glömma allt som filtret har lärt sig? Dina regler behålls.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Filtrerade meddelanden ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Lista över upp till 200 nyligen filtrerade meddelanden från alla kanaler';

  @override
  String get messageFilter_filteredMessagesEmpty =>
      'Inga filtrerade meddelanden';

  @override
  String get messageFilter_ghostSingle =>
      'Dolt meddelande · Tryck för att visa';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dolda meddelanden · Tryck för att visa',
      one: '$count dolt meddelande · Tryck för att visa',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Visar dolt meddelande · Tryck för att dölja';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visar $count dolda meddelanden · Tryck för att dölja',
      one: 'Visar $count dolt meddelande · Tryck för att dölja',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Filtrerat: matchar ”$pattern”';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Filtrerat: avsändare ”$pattern”';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Filtrerat: upprepade tecken';

  @override
  String get messageFilter_reasonDuplicate => 'Filtrerat: upprepat meddelande';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Filtrerat: samma meddelande från flera avsändare';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Filtrerat: skickat med en tid i framtiden';

  @override
  String get messageFilter_reasonLearned =>
      'Filtrerat: liknar meddelanden du markerat som skräppost';

  @override
  String get messageFilter_reasonManual =>
      'Filtrerat: du markerade detta som skräppost';

  @override
  String get messageFilter_notSpam => 'Inte skräppost';

  @override
  String get messageFilter_hideAgain => 'Dölj';

  @override
  String get messageFilter_markSpam => 'Markera som skräppost';

  @override
  String get messageFilter_markedSpam => 'Markerat som skräppost';

  @override
  String get messageFilter_markedNotSpam => 'Markerat som inte skräppost';

  @override
  String get messageFilter_filterSender => 'Filtrera denna avsändare';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Dölja alla meddelanden från ”$name”?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Filtrera meddelanden som detta…';

  @override
  String get messageFilter_channelToggle =>
      'Filtrera meddelanden i den här kanalen';

  @override
  String get messageFilter_ghostIconTooltip => 'Dolt av ditt meddelandefilter';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Återansluter…';

  @override
  String get connectSheet_title => 'Anslut en radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Återanslut till $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Välj en radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB eller TCP';

  @override
  String get connectSheet_stopReconnecting => 'Sluta återansluta';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Kunde inte nå $name. Kontrollera att den är påslagen och i närheten.';
  }

  @override
  String get chat_composerOffline =>
      'Anslut till en radio för att skicka meddelanden';

  @override
  String get modelDownload_notDownloaded => 'Inte nedladdad';

  @override
  String get modelDownload_downloading => 'Laddar ner';

  @override
  String get modelDownload_active => 'Aktiv';

  @override
  String get modelDownload_failed => 'Kunde inte ladda ner';

  @override
  String get modelDownload_incomplete => 'Ofullständig';

  @override
  String get modelDownload_verifying => 'Verifierar nedladdningen';

  @override
  String get modelDownload_useModel => 'Använd den här modellen';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Det gick inte att ta bort modellen: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Komprimering';

  @override
  String chatCompression_label(String mode) {
    return 'Komprimering: $mode';
  }

  @override
  String get chatCompression_off => 'Av';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'Gäller meddelanden du skickar i den här chatten. Sparas på den här telefonen.';

  @override
  String get chatCompression_offDescription =>
      'Ingen komprimering. Din text skickas exakt som du skrev den. Alla appar kan läsa den. Sparar inga byte.';

  @override
  String get chatCompression_smazDescription =>
      'Förlustfri komprimering för kort text. Mottagarens app måste stödja SMAZ; andra appar visar oläsbar text som \"s:…\". Används bara när meddelandet blir mindre, så alla meddelanden komprimeras inte.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Inte förlustfri. Byter vissa kyrilliska bokstäver mot liknande latinska (А→A, З→3) för att spara byte. Läsbart i alla appar utan avkodning, men de exakta tecknen ändras, även i dina egna skickade meddelanden här. Kopiering, sökning och teknisk text kan påverkas. Resultatet beror på vald profil.';

  @override
  String get chatCompression_profile => 'Cyr2Lat-profil';

  @override
  String get chatCompression_noStorageId =>
      'Komprimering kan inte ändras förrän den här kanalen har synkroniserats från radion.';

  @override
  String get chatCompression_saveFailed =>
      'Det gick inte att spara komprimeringsinställningen. Den sparade inställningen visas.';

  @override
  String get messageMeta_smazCompressed => 'SMAZ-komprimerad';

  @override
  String get addContact_title => 'Lägg till kontakt';

  @override
  String get addContact_infoBanner =>
      'Om du känner till den publika nyckeln för någon du vill kontakta kan du lägga till dem manuellt utan att vänta på att de skickar en advert.';

  @override
  String get addContact_contactType => 'Kontakttyp';

  @override
  String get addContact_name => 'Namn';

  @override
  String get addContact_nameRequired => 'Ange ett namn';

  @override
  String get addContact_publicKeyHex => 'Publik nyckel (hex)';

  @override
  String get addContact_publicKeyRequired => 'Ange en publik nyckel';

  @override
  String get addContact_publicKeyInvalid =>
      'Den publika nyckeln måste vara 64 hex-tecken (32 byte)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Publik nyckel ifylld. Välj en kontakttyp, ange ett namn och tryck på spara.';

  @override
  String get addContact_fromDiscovered => 'Lägg till från upptäckta kontakter';

  @override
  String get addContact_saveFailed => 'Det gick inte att lägga till kontakten.';

  @override
  String get coordinateMap_title => 'Plats';

  @override
  String get coordinate_copyLocation => 'Kopiera plats';

  @override
  String get coordinate_openInMaps => 'Öppna i kartor';

  @override
  String get coordinate_copied => 'Plats kopierad';

  @override
  String get chess_menuGames => 'Schackpartier';

  @override
  String chess_menuGamesCount(int count) {
    return 'Schackpartier ($count)';
  }

  @override
  String get chess_sheetTitle => 'Schack';

  @override
  String get chess_sectionNewGame => 'Nytt parti';

  @override
  String get chess_sectionYourGames => 'Dina partier';

  @override
  String get chess_sectionInvites => 'Öppna inbjudningar';

  @override
  String get chess_sectionLive => 'Pågående partier';

  @override
  String get chess_sectionFinished => 'Avslutade';

  @override
  String get chess_newChallenge => 'Utmana någon';

  @override
  String get chess_newChallengeSubtitle =>
      'Välj någon som nyligen hörts på den här kanalen';

  @override
  String get chess_newOpenInvite => 'Skicka en öppen inbjudan';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Vem som helst på den här kanalen kan acceptera';

  @override
  String get chess_emptyTitle => 'Inga partier ännu';

  @override
  String get chess_emptySubtitle =>
      'Utmana någon eller skicka en öppen inbjudan. Alla på kanalen kan titta på.';

  @override
  String chess_vs(String white, String black) {
    return '$white mot $black';
  }

  @override
  String get chess_unknownPlayer => 'Okänd';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter utmanade $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Din öppna inbjudan';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Du utmanade $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Parti med $name';
  }

  @override
  String get chess_rowStarting => 'Väntar på att partiet ska starta';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Drag $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name söker ett parti';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name utmanade dig';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Tid per drag: $deadline';
  }

  @override
  String get chess_accept => 'Acceptera';

  @override
  String get chess_decline => 'Avböj';

  @override
  String get chess_remove => 'Ta bort';

  @override
  String get chess_cancelInvite => 'Dra tillbaka inbjudan';

  @override
  String get chess_cancelInviteTitle => 'Dra tillbaka den här inbjudan?';

  @override
  String get chess_sendFailed =>
      'Det gick inte att skicka. Kontrollera radioanslutningen.';

  @override
  String chess_challengeSent(String name) {
    return 'Utmaning skickad till $name';
  }

  @override
  String get chess_inviteSent => 'Öppen inbjudan skickad';

  @override
  String get chess_pickOpponent => 'Vem vill du utmana?';

  @override
  String get chess_noRecentSenders =>
      'Ingen har skrivit på den här kanalen nyligen.';

  @override
  String get chess_deadlineLabel => 'Tid per drag';

  @override
  String get chess_deadlineNone => 'Ingen gräns';

  @override
  String get chess_deadline15m => '15 minuter';

  @override
  String get chess_deadline1h => '1 timme';

  @override
  String get chess_deadline6h => '6 timmar';

  @override
  String get chess_deadline1d => '1 dag';

  @override
  String get chess_deadline3d => '3 dagar';

  @override
  String get chess_colourLabel => 'Din färg';

  @override
  String get chess_colourRandom => 'Slumpmässig';

  @override
  String get chess_colourWhite => 'Vit';

  @override
  String get chess_colourBlack => 'Svart';

  @override
  String get chess_sendChallenge => 'Skicka utmaning';

  @override
  String get chess_postInvite => 'Skicka inbjudan';

  @override
  String get chess_gameGone => 'Det här partiet finns inte längre.';

  @override
  String chess_playerYou(String name) {
    return '$name (du)';
  }

  @override
  String get chess_toMoveChip => 'Vid draget';

  @override
  String get chess_statusYourMove => 'Din tur';

  @override
  String chess_statusWaiting(String name) {
    return 'Väntar på $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name är vid draget';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '$time kvar för det här draget';
  }

  @override
  String get chess_statusOverdue => 'Tiden för det här draget har gått ut';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name erbjuder remi';
  }

  @override
  String get chess_statusUnknownPosition => 'Brädet visas vid nästa drag.';

  @override
  String get chess_statusUnverified =>
      'Spelarna är inte bekräftade ännu. Be om en uppdatering för att kontrollera dem.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Spelare ej bekräftade: den här telefonen hörde inte inbjudan.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Ditt drag kanske inte gick iväg. Tryck på ”Be om uppdatering” för att skicka det igen.';

  @override
  String get chess_actionResign => 'Ge upp';

  @override
  String get chess_actionOfferDraw => 'Erbjud remi';

  @override
  String get chess_actionAcceptDraw => 'Acceptera remi';

  @override
  String get chess_actionClaimTimeout => 'Kräv vinst på tid';

  @override
  String get chess_actionNudge => 'Be om uppdatering';

  @override
  String get chess_actionNudgeTooltip =>
      'Be spelarna skicka det senaste draget igen';

  @override
  String get chess_resignConfirmTitle => 'Ge upp partiet?';

  @override
  String get chess_resignConfirmBody => 'Din motståndare vinner.';

  @override
  String get chess_movesTitle => 'Drag';

  @override
  String get chess_noMovesYet => 'Inga drag ännu';

  @override
  String get chess_movesMissed => '(missat)';

  @override
  String get chess_promoteTitle => 'Förvandla till';

  @override
  String get chess_pieceQueen => 'Dam';

  @override
  String get chess_pieceRook => 'Torn';

  @override
  String get chess_pieceBishop => 'Löpare';

  @override
  String get chess_pieceKnight => 'Springare';

  @override
  String get chess_pieceKing => 'Kung';

  @override
  String get chess_piecePawn => 'Bonde';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, vit';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, svart';
  }

  @override
  String get chess_resultDraw => 'Remi';

  @override
  String chess_resultWon(String name) {
    return '$name vann';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Schackmatt';

  @override
  String get chess_endResignation => 'Uppgivning';

  @override
  String get chess_endTimeout => 'På tid';

  @override
  String get chess_endDrawAgreed => 'Remi överenskommen';

  @override
  String get chess_endStalemate => 'Patt';

  @override
  String get chess_endInsufficient => 'För få pjäser för matt';

  @override
  String get chess_endFiftyMoves => '50-dragsregeln';

  @override
  String get chess_endRepetition => 'Upprepning';

  @override
  String get chess_endCancelled => 'Inbjudan tillbakadragen';

  @override
  String get chess_endDeclined => 'Utmaning avböjd';

  @override
  String get chess_endExpired => 'Inbjudan har gått ut';

  @override
  String get chess_endTaken => 'Någon annan accepterade först';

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
  String get chess_notificationSender => 'Schack';

  @override
  String chess_notifyChallenge(String name) {
    return '$name utmanade dig på ett parti';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name accepterade ditt parti';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name accepterade ditt parti. Du spelar vit, och det är ditt drag.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name avböjde din utmaning';
  }

  @override
  String get chess_notifyTaken => 'Någon annan accepterade partiet först';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Ditt parti har startat. Du spelar vit, och det är ditt drag.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name spelade $move. Din tur.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Ditt parti med $name är slut';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name gav upp. Du vinner.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name erbjuder remi';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name accepterade remin';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name krävde vinst på tid';
  }

  @override
  String get messageUrlImageLoadFailed => 'Det går inte att ladda bilden';

  @override
  String get repeater_accessRegionsTitle => 'Åtkomst och regioner';

  @override
  String get repeater_aclAdd => 'Lägg till companion';

  @override
  String get repeater_aclAddAction => 'Lägg till companion';

  @override
  String get repeater_aclEmpty => 'Inga companions i ACL';

  @override
  String get repeater_aclInvalidPubkey =>
      'Ange hela den publika nyckeln (64 hex-tecken)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'Det gick inte att ladda ACL: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Tryck på uppdatera för att ladda ACL från repeatern';

  @override
  String get repeater_aclManualAdd => 'Lägg till';

  @override
  String get repeater_aclManualEntry => 'Publik nyckel';

  @override
  String get repeater_aclManualEntryHelper =>
      'Hela den publika nyckeln i hex (64 tecken)';

  @override
  String get repeater_aclNoCompanionsFound => 'Inga companions hittades';

  @override
  String get repeater_aclRefresh => 'Uppdatera ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Ta bort $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Ta bort $name från ACL?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Ta bort från ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Ta bort från ACL';

  @override
  String get repeater_aclRole => 'Roll';

  @override
  String get repeater_aclRoleAdmin => 'Administratör';

  @override
  String get repeater_aclRoleGuest => 'Gäst';

  @override
  String get repeater_aclRoleReadOnly => 'Endast läsning';

  @override
  String get repeater_aclRoleReadWrite => 'Läsa och skriva';

  @override
  String get repeater_aclScreenTitle => 'Åtkomstkontrollista';

  @override
  String get repeater_aclSearch => 'Sök companions';

  @override
  String get repeater_aclTileSubtitle =>
      'Companions som får logga in på den här repeatern';

  @override
  String get repeater_aclTitle => 'Åtkomstkontroll';

  @override
  String get repeater_aclUnknownNode => 'Okänd nod';

  @override
  String get repeater_cliCommandCopied => 'Kommandot kopierat';

  @override
  String get repeater_cliResendCommand => 'Skicka kommandot igen';

  @override
  String get repeater_regionsAdd => 'Lägg till region';

  @override
  String get repeater_regionsAddAction => 'Lägg till region';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Underregion till $parent';
  }

  @override
  String get repeater_regionsDefault => 'Standardregion';

  @override
  String get repeater_regionsDefaultHelper =>
      'Område som används för den här repeaterns egen trafik';

  @override
  String get repeater_regionsDefaultNone => 'Ingen';

  @override
  String get repeater_regionsEmpty => 'Inga regioner definierade';

  @override
  String get repeater_regionsFloodAllowed => 'Flood tillåten';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Tillåt flooding';

  @override
  String get repeater_regionsFloodDenied => 'Flood nekad';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Neka flooding';

  @override
  String get repeater_regionsHasChildren =>
      'den har underregioner. Ta bort dem först';

  @override
  String get repeater_regionsHome => 'Hemregion';

  @override
  String get repeater_regionsHomeHelper =>
      'Var den här repeatern finns i regionträdet';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Det gick inte att ladda regioner: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Tryck på uppdatera för att ladda regioner från repeatern';

  @override
  String get repeater_regionsParent => 'Överordnad region';

  @override
  String get repeater_regionsParentHelper =>
      'Valfritt. Placerar den nya regionen under en befintlig';

  @override
  String get repeater_regionsRefresh => 'Uppdatera regioner';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Ta bort $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Ta bort $name från repeatern?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Ta bort region';

  @override
  String get repeater_regionsRemoveTooltip => 'Ta bort region';

  @override
  String get repeater_regionsScreenTitle => 'Repeaterregioner';

  @override
  String get repeater_regionsTileSubtitle =>
      'Flood-regioner och hemregion för den här repeatern';

  @override
  String get repeater_regionsTitle => 'Regioner';

  @override
  String get repeater_regionsWildcard => 'Utan område (*)';

  @override
  String get repeater_startOta => 'Starta OTA';

  @override
  String get repeater_startOtaConfirm =>
      'Detta sätter repeatern i OTA-läge. Fortsätt?';

  @override
  String get repeater_startOtaSubtitle => 'Detta sätter repeatern i OTA-läge';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Senast ansluten $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => 'Senast ansluten precis nu';

  @override
  String get deviceInfo_storage => 'Lagring';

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
  String get deviceInfo_device => 'Enhet';

  @override
  String get deviceInfo_model => 'Modell';

  @override
  String get deviceInfo_buildDate => 'Byggdatum';

  @override
  String get deviceInfo_runningSince => 'Igång sedan';

  @override
  String get deviceInfo_radioClock => 'Radions klocka';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration efter';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration före';
  }

  @override
  String get deviceInfo_clockInSync => 'Synkad';

  @override
  String get deviceInfo_connection => 'Anslutning';

  @override
  String get deviceInfo_link => 'Anslutningstyp';

  @override
  String get deviceInfo_connectedSince => 'Ansluten sedan';

  @override
  String get deviceInfo_lastConnected => 'Senast ansluten';

  @override
  String get deviceInfo_signal => 'Signal';

  @override
  String get deviceInfo_signalUpdated => 'Uppdateras var 10s';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'Bluetooth-PIN';

  @override
  String get deviceInfo_pinFixed => 'Fast';

  @override
  String get deviceInfo_pinNotFixed => 'Inte fast';

  @override
  String get deviceInfo_pinNotFixedHint => 'Slumpmässig eller 123456';

  @override
  String get deviceInfo_reportPinNotFixed =>
      'Inte fast (slumpmässig eller standard)';

  @override
  String get deviceInfo_locationSet => 'Angiven';

  @override
  String get deviceInfo_locationNotSet => 'Inte angiven';

  @override
  String get deviceInfo_showPin => 'Visa PIN';

  @override
  String get deviceInfo_hidePin => 'Dölj PIN';

  @override
  String get deviceInfo_frequency => 'Frekvens';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'TX-effekt';

  @override
  String get deviceInfo_hashSize => 'Hashstorlek';

  @override
  String get deviceInfo_repeat => 'Repetering';

  @override
  String get deviceInfo_on => 'På';

  @override
  String get deviceInfo_off => 'Av';

  @override
  String get deviceInfo_airtimeDescription => 'Totalt sedan radion startade';

  @override
  String get deviceInfo_privacy => 'Sekretess';

  @override
  String get deviceInfo_transmit => 'Sändning';

  @override
  String get deviceInfo_receive => 'Mottagning';

  @override
  String get deviceInfo_telemetryDescription =>
      'Från din radio, uppdateras när sidan öppnas eller läses in igen';

  @override
  String get deviceInfo_asText => 'Som text';

  @override
  String get deviceInfo_viewAsText => 'Visa som text';

  @override
  String get deviceInfo_copied => 'Enhetsinformation kopierad';

  @override
  String get deviceInfo_saved => 'Enhetsinformation sparad';

  @override
  String get deviceInfo_reportGenerated => 'Skapad';

  @override
  String get deviceInfo_protocolVersion => 'Protokollversion';

  @override
  String get deviceInfo_customVars => 'Anpassade variabler';

  @override
  String get deviceInfo_maxTxPower => 'Max TX-effekt';

  @override
  String get deviceInfo_noiseFloor => 'Brusgolv';

  @override
  String get deviceInfo_lastRssi => 'Senaste RSSI';

  @override
  String get deviceInfo_lastSnr => 'Senaste SNR';

  @override
  String deviceInfo_db(String db) {
    return '$db dB';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '$days d $hours h';
  }

  @override
  String deviceInfo_durationHours(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String deviceInfo_durationMinutes(int minutes, int seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String deviceInfo_durationSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String deviceInfo_forDays(int days, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar',
      one: '1 dag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours timmar',
      one: '1 timme',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours timmar',
      one: '1 timme',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String deviceInfo_forSeconds(int seconds) {
    return '$seconds sek';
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
  String get shareContact_title => 'Dela kontakt';

  @override
  String get shareContact_scanHint => 'Skanna för att lägga till kontakten';

  @override
  String get shareContact_copyKey => 'Kopiera nyckel';

  @override
  String get shareContact_shareFailed => 'Det gick inte att dela kontakten';

  @override
  String get shareContact_info =>
      'För att chatta direkt med någon måste ni ha varandra bland era kontakter.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Gå med i #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'Det här lägger till en offentlig hashtagkanal. Vem som helst kan gå med.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'Det här lägger till en gemenskapshashtagkanal för $community. Bara medlemmar i den gemenskapen kan gå med.';
  }

  @override
  String get chat_joinHashtagAction => 'Gå med';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Det gick inte att gå med i #$tag';
  }

  @override
  String get mention_suggestions => 'Förslag på omnämnanden';

  @override
  String get mention_recent => 'Senaste';

  @override
  String get repeater_deviceInfoSubtitle => 'Firmware och operatörsinformation';

  @override
  String get repeaterInfo_operatorInfo => 'Operatörsinformation';

  @override
  String get repeaterInfo_firmwareCopied => 'Firmwareversion kopierad';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Bygger på MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Bygge $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied => 'Operatörsinformation kopierad';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Inget svar från repeatern';

  @override
  String get repeaterInfo_needsFirmware =>
      'Den här repeaterns firmware delar inte sin version eller operatörsinformation. Kräver v1.12 eller senare.';

  @override
  String get repeaterInfo_adminDetails => 'Administratörsdetaljer';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Hämtas bara när du trycker på en';

  @override
  String get repeaterInfo_tapToLoad => 'Tryck för att hämta';

  @override
  String get repeaterInfo_lastReset => 'Senaste omstart';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Avstängning: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Stöds inte av den här firmwaren';

  @override
  String get repeaterInfo_notOnBoard => 'Inte tillgängligt på det här kortet';

  @override
  String get repeaterInfo_power => 'Strömförsörjning';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Solpanel: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Extern: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Laddning: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: inget svar';
  }

  @override
  String get common_yes => 'Ja';

  @override
  String get common_no => 'Nej';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Inte angiven';

  @override
  String get mcoimg_drawAction => 'Rita bild (MCOimg)';

  @override
  String get mcoimg_received => 'Bild mottagen';

  @override
  String get mcoimg_cannotSend => 'MCOimg ryms inte i ett paket';

  @override
  String get mcoimg_saved => 'Bild sparad';

  @override
  String get mcoimg_startTitle => 'Skicka en teckning';

  @override
  String get mcoimg_drawNew => 'Rita en ny MCOimg';

  @override
  String get mcoimg_drawShapes => 'Rita med former och text';

  @override
  String get mcoimg_importPicture => 'Importera en bild';

  @override
  String get mcoimg_couldNotReadImage => 'Den bilden gick inte att läsa';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes B)';
  }

  @override
  String get mcoimg_importTitle => 'Importera bild';

  @override
  String get mcoimg_size => 'Storlek';

  @override
  String get mcoimg_palette => 'Palett';

  @override
  String get mcoimg_paletteMonochrome => 'Enfärgad';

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
    return 'Använder $profile, $width × $height för att rymmas i ett paket';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget byte · 1 paket';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget byte · 1 paket · RYMS INTE';
  }

  @override
  String get mcoimg_useInEditor => 'Använd i redigeraren';

  @override
  String get mcoimg_transportChannelData => 'Kanaldata';

  @override
  String get mcoimg_transportChannelText => 'Kanaltext';

  @override
  String get mcoimg_transportDirectMessage => 'Direktmeddelande';

  @override
  String get mcoimg_sendTitle => 'Skicka MCOimg';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget byte';
  }

  @override
  String get mcoimg_airtime => 'Sändningstid';

  @override
  String get mcoimg_airtimeUnknown => 'okänd';

  @override
  String get mcoimg_conversionWarning =>
      'Den här kodningen omvandlar teckningen; färger eller redigerbarhet kan ändras.';

  @override
  String get mcoimg_doesNotFit => 'Ryms inte';

  @override
  String get mcoimg_saveAsPng => 'Spara som PNG';

  @override
  String get mcoimg_copyPayload => 'Kopiera nyttolast';

  @override
  String get mcoimg_payloadCopied => 'Bildens nyttolast kopierad';

  @override
  String get mcoimg_unsupportedFormat => 'Bildformatet stöds inte';

  @override
  String get mcoimg_decodeFailed => 'Det går inte att visa den här bilden';

  @override
  String get mcoimg_editorTitle => 'Rita MCOimg';

  @override
  String get mcoimg_textTitle => 'Text';

  @override
  String get mcoimg_textHint => 'Text att rita';

  @override
  String get mcoimg_canvasSize => 'Ritytans storlek';

  @override
  String get mcoimg_previewAndSend => 'Förhandsvisa och skicka';

  @override
  String get mcoimg_toolPencil => 'Penna';

  @override
  String get mcoimg_toolEraser => 'Suddgummi';

  @override
  String get mcoimg_toolFill => 'Fyll';

  @override
  String get mcoimg_toolPickColor => 'Välj färg';

  @override
  String get mcoimg_toolDot => 'Punkt';

  @override
  String get mcoimg_toolLine => 'Linje';

  @override
  String get mcoimg_toolRectangle => 'Rektangel';

  @override
  String get mcoimg_toolEllipse => 'Ellips';

  @override
  String get mcoimg_redo => 'Gör om';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes byte för mycket';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Uppskattad sändningstid (1 paket, den här radion)';

  @override
  String get mcoimg_encoding => 'Kodar…';

  @override
  String get mcoimg_compressingFurther =>
      'Söker efter en mindre kodning. Du kan skicka nu.';

  @override
  String get mcoimg_senderNameUnknown =>
      'Du kan skicka när radions namn är känt.';

  @override
  String get mcoimg_radioDisconnected =>
      'Anslut en radio för att skicka den här bilden.';

  @override
  String get mcoimg_previewFailed =>
      'Den här kodningen avkodades inte korrekt och kan inte skickas.';

  @override
  String get mcoimg_encodeFailed =>
      'Den här teckningen kan inte kodas. Försök med färre färger eller mindre text.';

  @override
  String get mcoimg_flattenToV3 =>
      'Platta ut till v3 (inte redigerbar, text blir pixlar)';

  @override
  String get mcoimg_flattenWarning =>
      'Linjer, former och text blir pixlar. Mottagare kan inte redigera dem.';

  @override
  String get mcoimg_keepEditing => 'Fortsätt redigera';

  @override
  String get mcoimg_sendFailed =>
      'Bilden skickades inte. Din teckning är kvar.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'Radion bekräftade inte bilden, så den kan ha skickats eller inte. Din teckning är kvar.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'Bilden ryms inte längre i ett paket. Din teckning är kvar.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'Anslutningen ändrades. Kontrollera förhandsvisningen och skicka igen.';

  @override
  String get mcoimg_imagePreview => 'Bild';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Originaltext';

  @override
  String get mcoimg_sendFailedRow => 'Ej skickad';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Ej bekräftad';

  @override
  String get mcoimg_toolSelect => 'Markera och flytta';

  @override
  String get mcoimg_toolPan => 'Flytta vyn';

  @override
  String get mcoimg_toolPath => 'Bana';

  @override
  String get mcoimg_toolWave => 'Kurva';

  @override
  String get mcoimg_strokeColor => 'Linjefärg';

  @override
  String get mcoimg_fillColor => 'Fyllnadsfärg';

  @override
  String get mcoimg_noFill => 'Ingen fyllning';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Linjebredd $width';
  }

  @override
  String get mcoimg_thinner => 'Tunnare linje';

  @override
  String get mcoimg_thicker => 'Tjockare linje';

  @override
  String get mcoimg_closedShape => 'Sluten form';

  @override
  String get mcoimg_finishPath => 'Avsluta banan';

  @override
  String get mcoimg_layers => 'Lager';

  @override
  String get mcoimg_pixelLayer => 'Pixellager';

  @override
  String mcoimg_layerText(String text) {
    return 'Text: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Grupp';

  @override
  String get mcoimg_bringForward => 'Flytta framåt';

  @override
  String get mcoimg_sendBackward => 'Flytta bakåt';

  @override
  String get mcoimg_showLayer => 'Visa lager';

  @override
  String get mcoimg_hideLayer => 'Dölj lager';

  @override
  String get mcoimg_hiddenNotSent =>
      'Dolda lager finns kvar här men skickas inte.';

  @override
  String get mcoimg_applyStyle => 'Använd aktuella färger och bredd';

  @override
  String get mcoimg_editText => 'Redigera text';

  @override
  String get mcoimg_deeperCurve => 'Kraftigare kurva';

  @override
  String get mcoimg_shallowerCurve => 'Svagare kurva';

  @override
  String get mcoimg_flipCurve => 'Vänd kurvan';

  @override
  String get mcoimg_zoomIn => 'Zooma in';

  @override
  String get mcoimg_zoomOut => 'Zooma ut';

  @override
  String get mcoimg_fitToView => 'Anpassa till vyn';

  @override
  String get mcoimg_pixelGrid => 'Pixelrutnät';

  @override
  String get mcoimg_customSize => 'Egen storlek';

  @override
  String get mcoimg_width => 'Bredd';

  @override
  String get mcoimg_height => 'Höjd';

  @override
  String get mcoimg_sizeRange => '1 till 256';

  @override
  String get mcoimg_apply => 'Verkställ';

  @override
  String get mcoimg_pixelPresets => 'Pixelteckning';

  @override
  String get mcoimg_vectorPresets => 'Former och text';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Gråskala $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Brett urval $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Aktuell palett';

  @override
  String get mcoimg_paletteRemapNote =>
      'Färger som redan ritats ändras till närmaste färg i den nya paletten.';

  @override
  String get mcoimg_customColor => 'Egen färg';

  @override
  String get mcoimg_customColorRequested => 'Önskad';

  @override
  String get mcoimg_customColorNearest => 'Närmaste i paletten';

  @override
  String get mcoimg_red => 'Röd';

  @override
  String get mcoimg_green => 'Grön';

  @override
  String get mcoimg_blue => 'Blå';

  @override
  String get mcoimg_useColor => 'Använd färg';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Färg $hex';
  }

  @override
  String get mcoimg_transparent => 'Genomskinlig';

  @override
  String get mcoimg_clearTitle => 'Rensa ritytan?';

  @override
  String get mcoimg_clearMessage => 'Allt du ritat tas bort.';

  @override
  String get mcoimg_discardTitle => 'Kassera den här teckningen?';

  @override
  String get mcoimg_discardMessage =>
      'Dina ändringar i teckningen går förlorade.';

  @override
  String get mcoimg_discard => 'Kassera';

  @override
  String get mcoimg_tooManyColors =>
      'Den här teckningen använder redan 64 färger. Välj en färg som redan används.';

  @override
  String get mcoimg_noTransparentColor =>
      'Alla färger i den här paletten finns i bilden, så ingen är kvar att markera som genomskinlig.';

  @override
  String get mcoimg_transparencyDropped =>
      'Den här paletten har ingen ledig färg för genomskinlighet, så genomskinliga delar är nu vita.';

  @override
  String get mcoimg_textUnsupported =>
      'Texten innehåller tecken som inte kan skickas.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Textstorlek $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'Rutan når högerkanten';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Rutans bredd $width';
  }

  @override
  String get mcoimg_alignLeft => 'Vänster';

  @override
  String get mcoimg_alignCenter => 'Centrerad';

  @override
  String get mcoimg_alignRight => 'Höger';

  @override
  String get mcoimg_sizePending => 'Mäter storlek…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget byte · ryms';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget byte · $over för mycket';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Ritytan, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Fler alternativ';

  @override
  String get mcoimg_textSheetTitle => 'Text';

  @override
  String get mcoimg_importTooLarge =>
      'Den bilden är för stor för att importeras';

  @override
  String get mcoimg_importCrop => 'Beskär';

  @override
  String get mcoimg_cropAspectOriginal => 'Original';

  @override
  String get mcoimg_cropAspectSquare => 'Kvadrat';

  @override
  String get mcoimg_cropAspectFree => 'Fri';

  @override
  String get mcoimg_cropReset => 'Återställ beskärning';

  @override
  String get mcoimg_cropAreaLabel =>
      'Beskärningsområde. Dra för att flytta det, eller dra i ett hörn för att ändra storleken.';

  @override
  String get mcoimg_importPreview => 'Förhandsvisning';

  @override
  String get mcoimg_importOriginal => 'Original';

  @override
  String get mcoimg_importResult => 'Som skickad';

  @override
  String get mcoimg_importQuality => 'Storlek och färger';

  @override
  String get mcoimg_scaling => 'Skalning';

  @override
  String get mcoimg_scalingPixelArt => 'Pixelkonst';

  @override
  String get mcoimg_scalingPhoto => 'Foto';

  @override
  String get mcoimg_scalingHelp =>
      'Pixelkonst behåller hårda kanter och exakta färger. Foto blandar närliggande pixlar för mjukare toner.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count färger';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count gråtoner';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count färger, utökad uppsättning';
  }

  @override
  String get mcoimg_paletteExact =>
      'Den här paletten har alla färger i bilden.';

  @override
  String get mcoimg_transparency => 'Genomskinlighet';

  @override
  String get mcoimg_transparencyHelp =>
      'MCOimg-pixlar är antingen helt genomskinliga eller solida. Delvis genomskinliga pixlar blir genomskinliga eller blandas med en bakgrundsfärg.';

  @override
  String get mcoimg_transparencyKeep => 'Behåll genomskinlighet';

  @override
  String get mcoimg_transparencyFill => 'Fyll bakgrund';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Genomskinlig under $percent % opacitet';
  }

  @override
  String get mcoimg_backgroundColor => 'Bakgrundsfärg';

  @override
  String get mcoimg_colorWhite => 'Vit';

  @override
  String get mcoimg_colorLightGray => 'Ljusgrå';

  @override
  String get mcoimg_colorDarkGray => 'Mörkgrå';

  @override
  String get mcoimg_colorBlack => 'Svart';

  @override
  String get mcoimg_colorRed => 'Röd';

  @override
  String get mcoimg_colorGreen => 'Grön';

  @override
  String get mcoimg_colorBlue => 'Blå';

  @override
  String get mcoimg_colorYellow => 'Gul';

  @override
  String get mcoimg_bytesLabel => 'Byte';

  @override
  String get mcoimg_format => 'Format';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Uppdaterar förhandsvisning…';

  @override
  String get mcoimg_tryHarder => 'Sök grundligare';

  @override
  String get mcoimg_tryHarderHelp =>
      'Söker längre efter en mindre kodning. Det kan ta en stund.';

  @override
  String get mcoimg_tryingHarder => 'Söker grundligare…';

  @override
  String get mcoimg_tooBigTitle => 'För stor för att skickas som den är';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Den är $over byte över gränsen för ett paket. Du kan ändå öppna den i redigeraren och förenkla den, eller välja en mindre storlek eller palett.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Skicka som foto i stället';

  @override
  String get mcoimg_optimizeToFit => 'Optimera för ett paket';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'Teckningen ryms inte i ett paket. Välj en version som gör det. Inget ändras förrän du väljer en.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Nu';

  @override
  String get mcoimg_fitExactPalette => 'Samma färger, mindre palett';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Färre färger: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Mindre: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Ingen mindre version ryms. Förenkla teckningen eller använd färre färger.';

  @override
  String get mcoimg_fitSearching => 'Söker efter versioner som ryms…';

  @override
  String get mcoimg_useThisVersion => 'Använd den här versionen';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes byte';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name startade ett schackparti med $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name spelade $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name gav upp';
  }

  @override
  String get chess_noticeWatch => 'Titta';

  @override
  String get appSettings_gameNotices => 'Spelaviseringar i kanaler';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Visar schackpartier i kanalschatten. Du kan dölja dem för en kanal i dess meny. Att dölja dem stoppar inte partiet.';

  @override
  String get channels_gameNotices => 'Spelaviseringar';

  @override
  String get channels_gameNoticesShown => 'Visas i den här kanalen';

  @override
  String get channels_gameNoticesHidden => 'Dolda i den här kanalen';

  @override
  String get channels_gameNoticesDefault => 'Enligt appens inställning';

  @override
  String get chess_moveConfirmTitle => 'Spela detta drag?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Är du säker på att du vill spela $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Spela draget';

  @override
  String get companionCli_title => 'Companion-CLI';

  @override
  String get companionCli_noReply => 'Inget svar mottaget.';

  @override
  String get companionCli_requiresFirmware =>
      'Kräver firmware v1.18+ (versionskod 14+)';

  @override
  String get settings_companionCliSubtitle => 'Kör kommandon på den här radion';

  @override
  String get settings_contactsAndPrivacy => 'Kontakter och sekretess';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Textstorlek i chatten: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'Du kan också nypa med två fingrar i en chatt';

  @override
  String get appSettings_chatTextSizeSample =>
      'Så här kommer dina meddelanden att se ut.';

  @override
  String get appSettings_chatTextSizeReset => 'Återställ standardstorlek';

  @override
  String get chat_messagePrivately => 'Skriv privat';

  @override
  String chat_senderNotHeard(String name) {
    return 'Ingen annons har hörts från $name än, så det går inte att skriva privat.';
  }

  @override
  String get chat_addSenderTitle => 'Lägg till i kontakter?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name finns inte bland dina kontakter. Lägga till för att skicka ett privat meddelande?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Vilken $name?';
  }

  @override
  String get chat_pickSenderSubtitle => 'Flera noder använder det här namnet';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Kontakterna är fulla ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Välj en kontakt att ersätta med $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'Kontakterna är fulla och alla är favoriter. Ta bort en först.';

  @override
  String get chat_leastRecentlyActive => 'minst nyligen aktiv';

  @override
  String get chat_replaceContactTitle => 'Ersätta kontakt?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Ta bort $oldName från radions kontakter och lägga till $newName? Chatthistoriken med $oldName sparas.';
  }

  @override
  String get chat_replaceContactConfirm => 'Ersätt';

  @override
  String get shareChannel_title => 'Dela kanal';

  @override
  String get shareChannel_scanHint => 'Skanna koden för att gå med i kanalen';

  @override
  String get shareChannel_warning =>
      'Alla med den här koden kan läsa och skriva i kanalen. Dela den bara med personer du litar på.';

  @override
  String get shareChannel_copyLink => 'Kopiera länk';

  @override
  String get shareChannel_linkCopied => 'Kanallänken kopierad';

  @override
  String get shareChannel_shareFailed => 'Det gick inte att dela kanalen';

  @override
  String channelSender_options(String name) {
    return 'Alternativ för $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Inga radior hittades';

  @override
  String get scanner_checkRadioOn => 'Är radion påslagen och i närheten?';

  @override
  String get scanner_checkNotInUse =>
      'Är den redan ansluten till en annan telefon eller app? Koppla från den där först.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Är Bluetooth på, och får den här appen använda det?';

  @override
  String get scanner_scanFailedTitle => 'Sökningen fungerade inte';

  @override
  String get scanner_scanFailedMessage =>
      'Stäng av Bluetooth och slå på det igen, tryck sedan på Skanna.';

  @override
  String get scanner_locationOffMessage =>
      'Den här Android-versionen behöver Plats för att hitta Bluetooth-enheter. Slå på Plats och tryck sedan på Skanna.';

  @override
  String get scanner_notAllowedTitle =>
      'Den här appen får inte använda Bluetooth';

  @override
  String get scanner_notAllowedMessage =>
      'Öppna enhetens inställningar, tillåt Bluetooth för appen och tryck på Skanna igen.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Öppna Androids inställningar, sedan Appar, den här appen och Behörigheter. Tillåt Enheter i närheten (på Android 11 eller äldre, tillåt Plats) och tryck på Skanna igen.';

  @override
  String get login_passwordRejected =>
      'Lösenordet godkändes inte. Kontrollera det och försök igen.';

  @override
  String get login_noAnswer =>
      'Inget svar. Den kan vara avstängd eller utom räckhåll, eller så är lösenordet fel: ett fel lösenord får ofta inget svar. Kontrollera lösenordet, eller ändra ruttningen här, och försök igen.';

  @override
  String get login_notSent =>
      'Inloggningen kunde inte skickas. Kontrollera att radion fortfarande är ansluten och försök igen.';

  @override
  String get login_usingSavedPassword => 'Loggar in med ditt sparade lösenord…';

  @override
  String get snrIndicator_about =>
      'Ikonen visar hur bra din radio hör repeatrar i närheten. Fler staplar betyder starkare signal.';

  @override
  String get snrIndicator_noneHeard =>
      'Din radio har inte hört någon repeater direkt än. När den gör det visas signalen här, och du kan trycka på den för att se listan.';

  @override
  String get contacts_showOnMap => 'Visa på kartan';

  @override
  String get contacts_myCode => 'Min kod';

  @override
  String get nav_chats => 'Chattar';

  @override
  String get chats_search => 'Sök chattar och meddelanden';

  @override
  String get chats_filterPeople => 'Personer';

  @override
  String get chats_noUnread => 'Inget oläst';

  @override
  String get chats_noPeople => 'Inga meddelanden med personer än';

  @override
  String get chats_noPeopleHint =>
      'Välj en kontakt att skriva till. Dina konversationer visas sedan här.';

  @override
  String get chats_empty => 'Inga chattar än';

  @override
  String get chats_emptyHint =>
      'Tryck på + för att skriva till någon eller lägga till en kanal. Dina konversationer visas här.';

  @override
  String get chats_new => 'Ny chatt eller kanal';

  @override
  String get chats_messageContact => 'Skriv till en kontakt';

  @override
  String get chats_noContactsHint =>
      'Lägg först till en kontakt, sedan kan du skriva till den.';

  @override
  String get chats_manageChannels => 'Hantera kanaler';

  @override
  String get chats_pin => 'Fäst överst';

  @override
  String get chats_unpin => 'Lossa';

  @override
  String get chats_pinned => 'Fästa';

  @override
  String get chats_markAllReadConfirm =>
      'Markera alla chattar och kanaler som lästa? Det går inte att ångra.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Meddelanden';

  @override
  String get chats_nothingFound => 'Inget hittades';

  @override
  String chats_showAll(int count) {
    return 'Visa alla ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'Visar de $count nyaste meddelandena. Skriv mer för att begränsa sökningen.';
  }

  @override
  String get radioStats_dotHint =>
      'Pricken i det övre fältet blinkar medan din radio sänder eller tar emot.';

  @override
  String get pathTrace_notAvailableHint =>
      'En nod längs vägen kan vara utom räckhåll eller avstängd.';

  @override
  String get settingsSearch_hint => 'Sök i inställningar';

  @override
  String get settingsSearch_noResults => 'Inga matchande inställningar';

  @override
  String get settingsSearch_wordsNodeName =>
      'mitt namn, användarnamn, smeknamn, byt namn, döp om';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, frekvens, räckvidd, förval, band';

  @override
  String get settingsSearch_wordsTxPower =>
      'signalstyrka, sändning, sändare, räckvidd, svag signal';

  @override
  String get settingsSearch_wordsLocation =>
      'position, GPS, koordinater, var jag är';

  @override
  String get settingsSearch_wordsShareLocation =>
      'dela min plats, dölj min plats, position, spårning, integritet';

  @override
  String get settingsSearch_wordsTelemetry =>
      'sensorer, temperatur, batteri, mätvärden, luftfuktighet';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'lägg till personer, nya kontakter, automatiskt, vänner, spara folk';

  @override
  String get settingsSearch_wordsTheme =>
      'mörkt läge, nattläge, ljust läge, utseende, svart bakgrund';

  @override
  String get settingsSearch_wordsColorTheme =>
      'färger, färg, stil, bakgrund, utseende';

  @override
  String get settingsSearch_wordsTextSize =>
      'teckenstorlek, större text, stora bokstäver, förstora, zoom';

  @override
  String get settingsSearch_wordsLanguage =>
      'byt språk, svenska, engelska, ändra språk';

  @override
  String get settingsSearch_wordsNotifications =>
      'aviseringar, ljud, tysta, ljudlös, varningar';

  @override
  String get settingsSearch_wordsImages =>
      'bilder, foton, kamera, fotografier, bild';

  @override
  String get settingsSearch_wordsBattery =>
      'batteriprocent, fel batterinivå, laddning, ackumulator, battericell';

  @override
  String get settingsSearch_wordsUnits =>
      'kilometer, engelska mil, avstånd, meter, fot';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'ladda ner karta, spara karta, utan internet, utan täckning';

  @override
  String get settingsSearch_wordsMapType =>
      'satellit, kartstil, karttyp, topografisk, terräng';

  @override
  String get settingsSearch_wordsFilter =>
      'skräppost, spam, blockera, dölj meddelanden, tysta ord';

  @override
  String get settingsSearch_wordsTranslation =>
      'översätt meddelanden, främmande språk, översättare, engelska';

  @override
  String get settingsSearch_wordsBackup =>
      'spara mina data, överföra, ny telefon, importera, exportera';

  @override
  String get settingsSearch_wordsReboot =>
      'omstart, återställ, hängt sig, svarar inte, fryst';

  @override
  String get settingsSearch_wordsDelete =>
      'ta bort, rensa, sudda, nollställ, återställ';

  @override
  String get settingsSearch_wordsClock =>
      'klocka, fel tid, datum, ställa klockan';

  @override
  String get settingsSearch_wordsLogs =>
      'rapportera problem, felsökning, diagnostik, fel, loggar';

  @override
  String get settingsSearch_wordsAbout =>
      'appversion, licenser, hjälp, information';

  @override
  String get radioStats_noRepeaters => 'Inga de senaste 30 minuterna';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString paket',
      one: '1 paket',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Hörda repeatrar';

  @override
  String get repeatersHeard_info =>
      'Repeatrar som din radio hört de senaste 30 minuterna (annonser, flood-paket och skanningssvar)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Repeatrar ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Sortera: $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString av $totalString';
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
      other: '$countString av $totalString paket',
      one: '$countString av 1 paket',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first eller $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first eller $count till',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Vilken?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Dessa kontakter delar ID $id, så appen kan inte avgöra vilken din radio hörde';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Identifiera repeatrar';

  @override
  String get repeatersHeard_identifyDescription =>
      'Ber repeatrar inom räckvidd att identifiera sig, så att tysta repeatrar listas och delade ID:n kan få namn';

  @override
  String get repeatersHeard_identifySend => 'Skicka förfrågan';

  @override
  String get repeatersHeard_identifySent =>
      'Förfrågan skickad. Svar kan ta några sekunder att komma fram.';

  @override
  String get repeatersHeard_sortPackets => 'Paket';

  @override
  String get repeatersHeard_sortLastHeard => 'Senast hörd';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Hörda paket';

  @override
  String packetsHeard_description(int count) {
    return 'Nyaste först. Appen sparar de senaste $count';
  }

  @override
  String get packetsHeard_empty => 'Paket som din radio hör visas här';

  @override
  String get packetsHeard_noMatches => 'Inga paket matchar filtret';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nya',
      one: '1 nytt',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visa $count nya paket',
      one: 'Visa 1 nytt paket',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Paket';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Paket ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Paket ($shown av $total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return 'på $minutes min';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return 'på $duration';
  }

  @override
  String get packetsHeard_duplicates => 'Dubbletter';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent% av $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Visa bara paket som hörts mer än en gång';

  @override
  String get packetsHeard_averageHops => 'Snitt hopp';

  @override
  String packetsHeard_maxHops(int count) {
    return 'max $count';
  }

  @override
  String get packetsHeard_perMinute => 'Per minut';

  @override
  String get packetsHeard_average => 'snitt';

  @override
  String get packetsHeard_types => 'Typer';

  @override
  String get packetsHeard_tapToFilter => 'Tryck för att filtrera';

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
  String get packetsHeard_clearFilter => 'Rensa filter';

  @override
  String get packetsHeard_typeAdvert => 'Annons';

  @override
  String get packetsHeard_typeChannelMessage => 'Kanalmeddelande';

  @override
  String get packetsHeard_typeChannelData => 'Kanaldata';

  @override
  String get packetsHeard_typeDirectMessage => 'Direktmeddelande';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Rutt';

  @override
  String get packetsHeard_typeTrace => 'Spårning';

  @override
  String get packetsHeard_typeRequest => 'Förfrågan';

  @override
  String get packetsHeard_typeResponse => 'Svar';

  @override
  String get packetsHeard_typeAnonRequest => 'Anonym förfrågan';

  @override
  String get packetsHeard_typeControl => 'Kontroll';

  @override
  String get packetsHeard_typeMultipart => 'Flerdelad';

  @override
  String get packetsHeard_typeRaw => 'Rådata';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Typ $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Oläsligt';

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
    return 'Hörd $number av $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Dubblett $number';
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
    return '$count till';
  }

  @override
  String get packetsHeard_markYours => 'Ditt';

  @override
  String get packetsHeard_markYourScan => 'Din skanning';

  @override
  String get packetsHeard_markNew => 'Ny';

  @override
  String get packetsHeard_markBadSignature => 'Ogiltig signatur';

  @override
  String get packetsHeard_otherChannel => 'Annan kanal';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Kanal $hash';
  }

  @override
  String get packetsHeard_encrypted => 'krypterat';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Bild från $sender · del $part av $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Bild från $sender · reparationsdel';
  }

  @override
  String get packetsHeard_picture => 'Bild';

  @override
  String packetsHeard_dataType(String type) {
    return 'Datatyp $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Bekräftar ditt meddelande';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'delar',
      one: 'del',
    );
    return '$count $_temp0 till';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'hopp',
      one: 'hopp',
    );
    return '$done av $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'klar';

  @override
  String get packetsHeard_discoverRequest => 'Upptäcktsförfrågan';

  @override
  String get packetsHeard_discoverAnswer => 'Upptäcktssvar';

  @override
  String packetsHeard_tag(String tag) {
    return 'tagg $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'hörde dig på $snr';
  }

  @override
  String get packetsHeard_time => 'Tid';

  @override
  String get packetsHeard_path => 'Rutt';

  @override
  String get packetsHeard_pathZeroHop => 'Hört direkt från avsändaren';

  @override
  String get packetsHeard_route => 'Routning';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hopp',
      one: 'hopp',
    );
    return '$count $_temp0 kvar';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'region $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Okänd region';

  @override
  String get packetsHeard_regionNowhere => 'Vidarebefordras inte';

  @override
  String get packetsHeard_allRegions => 'alla regioner';

  @override
  String get packetsHeard_signal => 'Signal';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Först hörd';

  @override
  String get packetsHeard_sentAt => 'Skickad';

  @override
  String get packetsHeard_compression => 'Komprimering';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Nyckel';

  @override
  String get packetsHeard_name => 'Namn';

  @override
  String get packetsHeard_location => 'Plats';

  @override
  String get packetsHeard_locationNotShared => 'Inte delad';

  @override
  String get packetsHeard_signedAt => 'Signerad';

  @override
  String get packetsHeard_snrPerHop => 'SNR per hopp';

  @override
  String get packetsHeard_bytes => 'Byte';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'byte',
      one: 'byte',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return 'cirka $ms ms i etern';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'cirka $seconds s i etern';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Huvud',
      'transportCodes': 'Transportkoder',
      'pathLength': 'Ruttlängd',
      'path': 'Rutt',
      'snrs': 'SNR-värden',
      'destination': 'Mål',
      'source': 'Källa',
      'senderKey': 'Avsändarnyckel',
      'mac': 'MAC',
      'encrypted': 'Krypterat',
      'channelHash': 'Kanalhash',
      'publicKey': 'Publik nyckel',
      'timestamp': 'Tidsstämpel',
      'signature': 'Signatur',
      'flags': 'Flaggor',
      'location': 'Plats',
      'features': 'Funktioner',
      'name': 'Namn',
      'ackCode': 'ACK-kod',
      'multipart': 'Delar',
      'tag': 'Tagg',
      'authCode': 'Auth-kod',
      'traceFlags': 'Flaggor',
      'traceRoute': 'Rutt',
      'controlType': 'Undertyp',
      'typeFilter': 'Typfilter',
      'since': 'Sedan',
      'snr': 'SNR',
      'key': 'Nyckel',
      'other': 'Data',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Transport-flood',
      'flood': 'Flood',
      'direct': 'Direkt',
      'other': 'Transport-direkt',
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
      other: 'byte',
      one: 'byte',
    );
    return '$count x $width $_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    return 'ID:n på $width byte';
  }

  @override
  String get packetsHeard_decrypted => 'dekrypterat';

  @override
  String get packetsHeard_signatureValid => 'Matchar nyckeln';

  @override
  String get packetsHeard_sinceAny => 'När som helst';

  @override
  String get packetsHeard_copyAll => 'Kopiera allt';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Kopiera $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return '$name kopierades';
  }

  @override
  String get packetsHeard_bytesCopied => 'Paketets byte kopierades';

  @override
  String get packetsHeard_openContact => 'Öppna kontakt';

  @override
  String get packetsHeard_viewPath => 'Visa rutt';

  @override
  String get radioStats_sectionRepeaters => 'Sedda repeatrar';

  @override
  String get radioStats_settingsSummary =>
      'Signal, paket, repeatrar och sändningstid';

  @override
  String get radioStats_noReply =>
      'Inget svar från radion ännu. Radiostatistik kräver Companion-firmware v1.11 eller senare';

  @override
  String radioStats_signalDescription(String span) {
    return 'Brusgolv och paket som din radio hört, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Brusgolv och paket-RSSI, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Brusgolv $min till $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'Paket-RSSI $min till $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Brusgolv';

  @override
  String get radioStats_legendPackets => 'Paket-RSSI';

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
  String get radioStats_axisPacketsPerMinute => 'paket per minut';

  @override
  String get radioStats_axisSecondsPerMinute => 'sekunder i etern per minut';

  @override
  String get radioStats_sectionPackets => 'Senaste paketen';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Paket som din radio hört, $span';
  }

  @override
  String get radioStats_lastPacket => 'Senaste paketet';

  @override
  String radioStats_secondsAgo(int seconds) {
    return '${seconds}s sedan';
  }

  @override
  String get radioStats_heard => 'Hörda';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes min';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Hörda paket per minut, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Flest på en minut: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Inga de senaste $minutes min';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Repeatrar som din radio hört, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString till';
  }

  @override
  String get radioStats_timeOnAir => 'Tid i etern';

  @override
  String radioStats_averageOver(int minutes) {
    return 'snitt över $minutes min';
  }

  @override
  String get radioStats_averageSinceStart => 'snitt sedan start';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Tid din radio har sänt och tagit emot, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Sändningstid sedan start';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Totalt sedan din radio startade för $duration sedan';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return 'senaste $minutes min';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return 'senaste $seconds s';
  }

  @override
  String get radioStats_accuracyNote =>
      'Data är mest detaljerad när det här fönstret är öppet (läses varje sekund i stället för var 30:e sekund i bakgrunden)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Sekunder i etern per minut, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Sändning $tx s, mottagning $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'brusgolv ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets paket',
      one: '1 paket',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Förfrågningar';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}s';
  }

  @override
  String get telemetry_shorterInterval => 'Kortare intervall';

  @override
  String get telemetry_longerInterval => 'Längre intervall';

  @override
  String get telemetry_fewerRequests => 'Färre förfrågningar';

  @override
  String get telemetry_moreRequests => 'Fler förfrågningar';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Ange ett tal från $min till $max';
  }

  @override
  String get telemetry_start => 'Starta';

  @override
  String get telemetry_stop => 'Stoppa';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Förfrågan $current av $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Nästa om ${seconds}s';
  }

  @override
  String get telemetry_autoWaiting => 'Väntar…';

  @override
  String get telemetry_autoNoReply => 'Inget svar på den senaste förfrågan';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count förfrågningar',
      one: '1 förfrågan',
    );
    return 'Var ${seconds}s, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Uppdaterad $time';
  }

  @override
  String get telemetry_history => 'Historik';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count svar sedan $time',
      one: '1 svar sedan $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'Diagrammen visas från det andra svaret';

  @override
  String get telemetry_moreRepliesHint =>
      'Diagrammen visas från det andra svaret. Starta automatisk uppdatering, eller uppdatera, för att samla fler.';

  @override
  String get telemetry_noReplyTitle => 'Inget svar';

  @override
  String get telemetry_rememberReplies => 'Spara svar';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Senaste $count svaren, med GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Inget sparat ännu';

  @override
  String telemetry_savedSince(int count, String date) {
    return 'Sparade: $count, sedan $date';
  }

  @override
  String get telemetry_clearSaved => 'Rensa sparade svar';

  @override
  String get telemetry_clearSavedTitle => 'Rensa sparade svar?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Detta raderar $count sparade svar från den här noden.',
      one: 'Detta raderar 1 sparat svar från den här noden.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle => 'Sluta spara svar?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Om du stänger av detta raderas $count sparade svar från den här noden.',
      one: 'Om du stänger av detta raderas 1 sparat svar från den här noden.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Stäng av';

  @override
  String get telemetry_rangeVisit => 'Detta besök';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Alla';

  @override
  String get telemetry_table => 'Tabell';

  @override
  String get telemetry_charts => 'Diagram';

  @override
  String get telemetry_joinDots => 'Förbind punkterna';

  @override
  String telemetry_min(String value) {
    return 'Min $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Medel $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Max $value';
  }

  @override
  String get telemetry_visitsNote =>
      'En streckad linje markerar ett nytt besök.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positioner',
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
    return '$label: $count svar, från $min till $max, senaste $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Telemetrihistorik';
}
