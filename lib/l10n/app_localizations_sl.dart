// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Stiki';

  @override
  String get nav_channels => 'Kanali';

  @override
  String get nav_map => 'Karta';

  @override
  String get common_cancel => 'Prekliči';

  @override
  String get common_ok => 'V redu';

  @override
  String get common_connect => 'Poveži se';

  @override
  String get common_unknownDevice => 'Nepoznano naprave';

  @override
  String get common_save => 'Shrani';

  @override
  String get common_delete => 'Izbrisati';

  @override
  String get common_deleteAll => 'Izbriši vse';

  @override
  String get common_close => 'Zapri';

  @override
  String get common_done => 'Opravljeno';

  @override
  String get common_edit => 'Uredi';

  @override
  String get common_add => 'Dodaj';

  @override
  String get common_settings => 'Nastavitve';

  @override
  String get common_disconnect => 'Odklopiti';

  @override
  String get common_connected => 'Povezano';

  @override
  String get common_disconnected => 'Odprto';

  @override
  String get common_create => 'Ustvari';

  @override
  String get common_continue => 'Poudarki';

  @override
  String get common_share => 'Deliti';

  @override
  String get common_copy => 'Kopiraj';

  @override
  String get common_retry => 'Ponoviti';

  @override
  String get common_hide => 'Skrita';

  @override
  String get common_remove => 'Izbrisati';

  @override
  String get common_undo => 'Preobrn';

  @override
  String get messageStatus_sent => 'Pošljeno';

  @override
  String get messageStatus_delivered => 'Dostavljeno';

  @override
  String get messageStatus_pending => 'Pošiljanje';

  @override
  String get messageStatus_failed =>
      'Uspešno ni bilo mogo, da se sporočilo pošlje';

  @override
  String get messageStatus_repeated => 'Slišal sem večkrat';

  @override
  String get messageStatus_failedChannel =>
      'Vaše radio ni moglo poslati tega sporočila.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Še ni slišano skozi dovolj ponoviteljev. Poslano $resends od $maxResends-krat.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Poslano, a nazaj slišano le skozi $hops od $required ponoviteljev. Morda je odšlo še dlje, kot vaše radio sliši.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Poslano. Kanali ne potrjujejo dostave, zato to pomeni le, da je vaše radio poslalo sporočilo.';

  @override
  String get messageStatus_sentDirect => 'Poslano. Čaka se na potrditev stika.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-krat',
      few: '$count-krat',
      two: '2-krat',
      one: '1-krat',
    );
    return 'Slišano večkrat $_temp0. Bližnji ponovitelji so sporočilo posredovali naprej.';
  }

  @override
  String get urlImage_enable => 'Omogoči slike iz URL';

  @override
  String get urlImage_possible =>
      'Mogoča slika iz URL; omogočite jo v Nastavitvah.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Izklopljeno v nastavitvah aplikacije';

  @override
  String get common_reboot => 'Ponoviti';

  @override
  String get common_loading => 'Naložanje...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent %';
  }

  @override
  String get common_autoRefresh => 'Samodejno osveževanje';

  @override
  String get common_interval => 'Časovni interval';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'IP naslov';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Vrata';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'Potrebna je IP-naslov.';

  @override
  String get tcpErrorPortInvalid => 'Port mora biti med 1 in 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Transport preko protokola TCP ni podprt na tej platformi.';

  @override
  String get tcpErrorTimedOut => 'Povezava TCP je presegla časovno obdobje.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Napaka pri povezavi TCP: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Izberite zaznano serijsko napravo in se neposredno povežite z vašo MeshCore napravo.';

  @override
  String get usbScreenStatus => 'Izberite USB naprave';

  @override
  String get usbScreenNote =>
      'USB serijska povezava je aktivna na podprtih napravah Android in na desktop platformah.';

  @override
  String get usbScreenEmptyState =>
      'Niti en USB naprave niso najdeni. Povežite eno in posodobite.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Niti en USB naprave niso najdeni. Povežite eno in prikazala se bo tukaj.';

  @override
  String get usbErrorPermissionDenied =>
      'Dovoljenje za dostop preko USB-ja je bilo zavrnjeno.';

  @override
  String get usbErrorDeviceMissing => 'Izbrani USB napravej je več ne.';

  @override
  String get usbErrorInvalidPort => 'Izberite veljavno USB naprave.';

  @override
  String get usbErrorBusy => 'Že je v teku zahteva za povezavo preko USB.';

  @override
  String get usbErrorNotConnected => 'Ni priklopljenih USB naprave.';

  @override
  String get usbErrorOpenFailed =>
      'Uspešno ni bilo mogo, da se odpre izbran naprave USB.';

  @override
  String get usbErrorConnectFailed =>
      'Niso bilo mogoče uskladiti povezave z izbranim USB napom.';

  @override
  String get usbErrorUnsupported =>
      'USB serijska komunikacija ni podprta na tej platformi.';

  @override
  String get usbErrorAlreadyActive => 'USB povezava je že aktivirana.';

  @override
  String get usbErrorNoDeviceSelected => 'Ni bilo izbranega USB naprave.';

  @override
  String get usbErrorPortClosed => 'USB povezava ni aktivirana.';

  @override
  String get usbErrorConnectTimedOut =>
      'Vzpostavitve ni bilo mogo. Prosimo, da se prepričate, da ima naprave trenutno nameštan firmware USB Companion.';

  @override
  String get usbFallbackDeviceName =>
      'Naprave za serijsko komunikacijo preko spleta';

  @override
  String get usbStatus_searching => 'Iskanje USB naprav...';

  @override
  String usbConnectionFailed(String error) {
    return 'Napaka pri povezavi preko USB: $error';
  }

  @override
  String get scanner_scanning => 'Skeniram za naprave...';

  @override
  String get scanner_connecting => 'Povezujem se...';

  @override
  String get scanner_disconnecting => 'Odklapljam se...';

  @override
  String get scanner_notConnected => 'Ni povezave';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Povezan s $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Iskanje naprav MeshCore...';

  @override
  String get scanner_tapToScan => 'Tapnite Skeniraj za iskanje naprav MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Pošlo je z povezavo: $error';
  }

  @override
  String get scanner_stop => 'Prekliči';

  @override
  String get scanner_scan => 'Skeniraj';

  @override
  String get scanner_bluetoothOff => 'Bluetooth je izklopljen';

  @override
  String get scanner_bluetoothOffMessage =>
      'Prosimo, vklopite Bluetooth, da lahko poiščete naprave.';

  @override
  String get scanner_browserCannotConnect =>
      'Ta brskalnik se ne more povezati z radiem';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Odprite to stran prek HTTPS v brskalniku Chrome ali Edge na računalniku ali v brskalniku Chrome v sistemu Android. Lahko pa uporabite aplikacijo MeshCore Open.';

  @override
  String get scanner_enableBluetooth => 'Omogočite Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Potrebujete nov node?';

  @override
  String get scanner_getNodeBody =>
      'Velikosti denarnice, poganja MeshCore, dvopasovni GPS, vodoodporen, baterija za 5 dni.';

  @override
  String get scanner_getNodeAction => 'Oglejte si ga tukaj';

  @override
  String get scanner_getNodeDisclosure =>
      'Partnerska povezava: vsak nakup podpira MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Funkcija Bluetooth v tem brskalniku ali na tej napravi ni na voljo. Povežite se prek USB-ja.';

  @override
  String get scanner_webNoAnswer =>
      'Ni odgovora radia. Preverite, ali je vklopljen, v dosegu in ni povezan z drugo napravo. Če je bil prej seznanjen s to napravo, ga odstranite v sistemskih nastavitvah Bluetooth in poskusite znova.';

  @override
  String get scanner_webPairingFailed =>
      'Seznanjanje se ni dokončalo. Poskusite znova in vnesite PIN radia, ko ga sistem zahteva.';

  @override
  String get scanner_webPickAgain =>
      'Brskalnik radia ne najde več. Tapnite Skeniraj in ga znova izberite.';

  @override
  String get device_quickSwitch => 'Hitro preklop';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Nastavitve';

  @override
  String get settings_deviceInfo => 'Informacije o napravei';

  @override
  String get settings_appSettings => 'Nastavitve aplikacije';

  @override
  String get settings_appSettingsSubtitle =>
      'Obveščanja, sporoščanje in zemljevidi';

  @override
  String get settings_exportData => 'Izvozi podatke';

  @override
  String get settings_exportSubtitle => 'Zaznamki in lokacije stikov';

  @override
  String get backupRestore_title => 'Varnostna kopija in obnovitev';

  @override
  String get backupRestore_backupSubtitle =>
      'Shrani podatke aplikacije in nastavitve radia v datoteko';

  @override
  String get backupRestore_restoreTitle => 'Obnovi varnostno kopijo';

  @override
  String get backupRestore_restoreSubtitle =>
      'Naloži podatke aplikacije in nastavitve radia iz datoteke';

  @override
  String get backupRestore_backupWarning =>
      'Varnostne kopije lahko vsebujejo zasebni ključ radia, ključe kanalov, zgodovino sporočil, shranjena gesla in ključe API. Datoteko shranite na varno mesto.';

  @override
  String get backupRestore_passwordOptional =>
      'Neobvezno: geslo šifrira datoteko. Brez gesla se datoteka shrani nešifrirana.';

  @override
  String get backupRestore_importUnavailable =>
      'Preverite geslo ali izberite podprto datoteko varnostne kopije.';

  @override
  String get backupRestore_unsupportedFile =>
      'Datoteka ni podprta varnostna kopija.';

  @override
  String get backupRestore_restoreInfo =>
      'Obnovljeni elementi zamenjajo vsebino v aplikaciji in na radiu. Večina elementov potrebuje povezan radio.';

  @override
  String get backupRestore_fileHeader => 'Datoteka varnostne kopije';

  @override
  String get backupRestore_chooseFile => 'Odpri datoteko';

  @override
  String get backupRestore_chooseFileHint =>
      'Tapnite, da odprete datoteko varnostne kopije';

  @override
  String get backupRestore_deviceName => 'Ime naprave';

  @override
  String get backupRestore_privateKey => 'Zasebni ključ (občutljivo)';

  @override
  String get backupRestore_publicKey => 'Javni ključ';

  @override
  String get backupRestore_radioSettings => 'Nastavitve radia';

  @override
  String get backupRestore_regions => 'Regije';

  @override
  String get backupRestore_location => 'Lokacija';

  @override
  String get backupRestore_contactSettings => 'Nastavitve kontaktov';

  @override
  String get backupRestore_privacySettings => 'Nastavitve zasebnosti';

  @override
  String get backupRestore_contactsData => 'Kontakti';

  @override
  String get backupRestore_perContactSettings =>
      'Nastavitve posameznih kontaktov';

  @override
  String get backupRestore_contactGroups => 'Skupine kontaktov';

  @override
  String get backupRestore_contactHistory => 'Zgodovina kontaktov';

  @override
  String get backupRestore_channelsData => 'Kanali';

  @override
  String get backupRestore_channelFilters => 'Nastavitve filtra sporočil';

  @override
  String get backupRestore_channelSettings => 'Nastavitve kanalov';

  @override
  String get backupRestore_communities => 'Skupnosti';

  @override
  String get backupRestore_channelHistory => 'Zgodovina kanalov';

  @override
  String get backupRestore_appSettings => 'Nastavitve aplikacije';

  @override
  String get backupRestore_ipfsKey => 'Ključ API IPFS (občutljivo)';

  @override
  String get backupRestore_stadiaMapKey => 'Ključ API Stadia Maps (občutljivo)';

  @override
  String get backupRestore_contacts => 'Kontakti';

  @override
  String get backupRestore_discoveredContacts => 'Odkriti kontakti';

  @override
  String get backupRestore_bookmarks => 'Zaznamki';

  @override
  String get backupRestore_messages => 'Sporočila';

  @override
  String get backupRestore_itemsHeader => 'Elementi';

  @override
  String get backupRestore_selectAll => 'Izberi vse';

  @override
  String get backupRestore_channels => 'Kanali';

  @override
  String get backupRestore_backup => 'Ustvari varnostno kopijo';

  @override
  String get backupRestore_restore => 'Obnovi izbrano';

  @override
  String get backupRestore_backupComplete =>
      'Datoteka varnostne kopije je ustvarjena.';

  @override
  String get backupRestore_restoreComplete =>
      'Obnovitev je končana. Če ste obnovili identiteto radia, se znova povežite.';

  @override
  String get backupRestore_missingModelsTitle => 'Modeli niso preneseni';

  @override
  String get backupRestore_missingModelsMessage =>
      'Obnovljene nastavitve izbirajo modele, ki niso na voljo v tej napravi. Jih želite prenesti zdaj?';

  @override
  String get backupRestore_downloadModels => 'Prenesi modele';

  @override
  String get backupRestore_downloading => 'Prenašanje…';

  @override
  String get backupRestore_cancelDownload => 'Prekliči prenos';

  @override
  String backupRestore_failed(String error) {
    return 'Operacija varnostne kopije ni uspela: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'Datoteka varnostne kopije presega omejitev 100 MB.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      'Zamenjati identiteto radia?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'To zamenja zasebni ključ povezanega radia in spremeni njegovo identiteto. Nadaljujte le, če je to namerno.';

  @override
  String get backupRestore_confirmRestoreTitle => 'Obnoviti izbrane elemente?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'Izbrani elementi zamenjajo trenutne v aplikaciji in na radiu. Tega ni mogoče razveljaviti.';

  @override
  String get settings_nodeSettings => 'Nastavitev časa';

  @override
  String get settings_nodeName => 'Ime node-a';

  @override
  String get settings_nodeNameNotSet => 'Ni nastavljeno';

  @override
  String get settings_nodeNameHint => 'Vnesite ime node-a';

  @override
  String get nodeName_info =>
      'Vsak bajt v vašem imenu je en bajt manj za sporočila v kanalih. Črke s strešicami, posebni znaki in emoji lahko porabijo več kot en bajt.';

  @override
  String get nodeName_messageLength => 'Dolžina sporočila';

  @override
  String get nodeName_channelMessages => 'Sporočila v kanalih';

  @override
  String get nodeName_channelMessagesSubtitle => 'Vaše ime jih skrajša';

  @override
  String get nodeName_directMessages => 'Neposredna sporočila';

  @override
  String get nodeName_directMessagesSubtitle => 'Vaše ime nanje ne vpliva';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bajtov na voljo',
      few: '$count bajti na voljo',
      two: '$count bajta na voljo',
      one: '$count bajt na voljo',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bajtov čez omejitev',
      few: '$count bajti čez omejitev',
      two: '$count bajta čez omejitev',
      one: '$count bajt čez omejitev',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Ime posodobljeno';

  @override
  String get settings_radioSettings => 'Nastavitve radija';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frekvenca, moč, razširitveni faktor';

  @override
  String get settings_unsavedChangesMessage =>
      'Imate spremembe, ki niso shranjene v radiu.';

  @override
  String get settings_radioSettingsUpdated => 'Radio nastavitve posodobljene';

  @override
  String get settings_radioSettingsNotApplied =>
      'Radio teh nastavitev ni uveljavil';

  @override
  String get settings_pathHashModeNotApplied =>
      'Nastavitve radia so bile uporabljene, vendar radio ni potrdil nove velikosti zgoščene poti';

  @override
  String get settings_regionSettings => 'Regioni';

  @override
  String get settings_regionSettingsSubtitle => 'Upravljanje opisanih regionov';

  @override
  String get settings_regionEmptyExplanation =>
      'Regije omejujejo sporočila flood na ponovitelje na določenem območju. Pridobite jih iz bližnjih ponoviteljev ali dodajte regijo po imenu.';

  @override
  String get settings_regionFetchFromRepeaters => 'Pridobi iz ponoviteljev';

  @override
  String get settings_regionDefault => 'Privzeta regija';

  @override
  String get settings_regionDefaultSubtitle =>
      'Uporabljajo jo kanali brez lastne regije';

  @override
  String get settings_regionDefaultNone => 'Brez';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Privzeto za radio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Brez regije (neomejeno)';

  @override
  String get settings_regionRadioDefault => 'Privzeta regija radia';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Shranjeno v radiu. Uporabljajo jo flood sporočila, poslana brez regije, iz te aplikacije in iz vsake druge aplikacije, povezane z radiem.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Privzeta regija radia je posodobljena';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Privzete regije radia ni bilo mogoče posodobiti';

  @override
  String get settings_regionManagement_screenTitle => 'Regijonsko upravljanje';

  @override
  String get settings_regionNameHint => 'Naslov občine';

  @override
  String get settings_regionAddRegion => 'Dodaj region';

  @override
  String get settings_regionFetchRegions =>
      'Pobražujte izvajne področja iz ponavljalnikov';

  @override
  String get settings_regionFetchRegionsFail => 'Nižnih občin ni izkrali';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Taj oblasi je več pomanjkan.';

  @override
  String get settings_regionName => 'Naziv Regiona';

  @override
  String get settings_regionDeleted => 'Oblikačena regija';

  @override
  String get settings_deleteRegion => 'Prihoda Region';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Ostani $region iz listy regionov?';
  }

  @override
  String get settings_location => 'Lokacija';

  @override
  String get settings_locationSubtitle => 'GPS koordinate';

  @override
  String get location_coordinates => 'Koordinate';

  @override
  String get location_coordinatesDescription =>
      'Položaj vašega vozlišča. Prikazan je na zemljevidu, uporabljen pri deljenju lokacije in poslan v oglasih, ko je vklopljena »Lokacija oglasa« (Nastavitve zasebnosti).';

  @override
  String get location_pickOnMap => 'Izberi na zemljevidu';

  @override
  String get locationPicker_hint =>
      'Povlecite zemljevid ali tapnite, da postavite oznako.';

  @override
  String get locationPicker_useLocation => 'Uporabi to lokacijo';

  @override
  String get settings_locationUpdated => 'Lokacija posodobljena';

  @override
  String get settings_locationBothRequired => 'Vnesite širino in dolžino.';

  @override
  String get settings_locationInvalid =>
      'Neveljavna zemeljska širina ali dolžina.';

  @override
  String get settings_locationGPSEnable => 'Omogoči GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Sproti posodablja lokacijo iz GPS-a radia.';

  @override
  String get settings_locationIntervalSec => 'Interval posodabljanja (sekunde)';

  @override
  String get settings_locationIntervalHelper => 'od 60 do 86399 sekund';

  @override
  String get settings_locationIntervalInvalid =>
      'Intervallo mora biti vsaj 60 sekund in manj kot 86400 sekund.';

  @override
  String get settings_latitude => 'Širina';

  @override
  String get settings_longitude => 'Dolžina';

  @override
  String get settings_contactSettings => 'Nastavitve stika';

  @override
  String get settings_contactSettingsSubtitle =>
      'Nastavitve za dodajanje stikov';

  @override
  String get settings_privacyMode => 'Zasebnost';

  @override
  String get settings_privacyModeSubtitle => 'Skrita imena/lokacije v oglasih';

  @override
  String get settings_privacyModeToggle =>
      'Omogoči način zasebnosti, da skrijemo tvoje ime in lokacijo v oglasih.';

  @override
  String get settings_privacyModeEnabled => 'Privatni način je omogočen.';

  @override
  String get settings_privacyModeDisabled => 'Privatni način je onemogočen.';

  @override
  String get settings_privacy => 'Nastavitve zasebnosti';

  @override
  String get settings_privacySubtitle =>
      'Kontrolirajte, katere informacije so deljene';

  @override
  String get settings_privacySettingsDescription =>
      'Izberite, katere informacije vaš naprava deli z drugimi.';

  @override
  String get settings_denyAll => 'Zavrniti vse';

  @override
  String get settings_allowByContact => 'Dovoli po kontaktnih zastavah';

  @override
  String get settings_allowAll => 'Dovoli vse';

  @override
  String get settings_telemetryBaseMode => 'Osnovni način telemetrije';

  @override
  String get settings_telemetryLocationMode => 'Način delovanja telemetrije';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Način delovanja okolja telemetrije';

  @override
  String get settings_telemetryPerContactHint =>
      'Da določenemu stiku dovolite, odprite njegov klepet in v meniju izberite Nastavitve stika.';

  @override
  String get settings_advertLocation => 'Lokacija oglasa';

  @override
  String get settings_advertLocationSubtitle => 'Vključi lokacijo v oglas.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Samodejni zero-hop oglas ob posodobitvi GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Ko se GPS lokacija spremeni, pošlji zero-hop oglas (zahteva lokacijo v oglasu).';

  @override
  String get settings_multiAck => 'Več potrdil';

  @override
  String get settings_multiAckSubtitle =>
      'Pošlje 2 potrdili (ACK) namesto 1, ko se potrditev vrača po neposredni poti. Bolj zanesljivo, vendar porabi več časa v etru.';

  @override
  String get settings_telemetryModeUpdated => 'Način telemetrije posodobljen';

  @override
  String get settings_actions => 'Akcije';

  @override
  String get settings_deleteAllPaths => 'Izbriši vse poti';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Počisti zgodovino poti v aplikaciji za vse stike';

  @override
  String get settings_allPathsDeleted => 'Poti izbrisane';

  @override
  String get settings_deleteAllTelemetry => 'Izbriši vso zgodovino telemetrije';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Izbriši shranjene odgovore telemetrije za vsa vozlišča';

  @override
  String get settings_allTelemetryDeleted => 'Zgodovina telemetrije izbrisana';

  @override
  String get settings_deleteAllContacts => 'Izbriši vse stike';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Odstrani vse stike, shranjene na radiu';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Vsi stiki bodo odstranjeni z radia, zgodovina klepeta in telemetrija bosta izbrisani in tega ni mogoče razveljaviti.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Odstranjevanje $done od $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stikov odstranjenih',
      few: '$count stiki odstranjeni',
      two: '$count stika odstranjena',
      one: '$count stik odstranjen',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Stiki osveženi';

  @override
  String get settings_rebootSent =>
      'Ponovni zagon poslan. Radio se bo odklopil.';

  @override
  String get settings_sendAdvertisement => 'Pošlji Oglas';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Trenutna prisotnost v oddajah';

  @override
  String get settings_advertisementSent => 'Oglas poslan';

  @override
  String get settings_syncTime => 'Nastavi uro';

  @override
  String get settings_syncTimeSubtitle => 'Nastavi uro naprave na čas telefona';

  @override
  String get settings_timeSent => 'Čas poslan radiu';

  @override
  String get settings_radioNoReply => 'Ni odgovora radia';

  @override
  String get settings_refreshContacts => 'Ponovno obišči kontakte';

  @override
  String get settings_refreshContactsSubtitle =>
      'Ponovno naloži seznam stikov v napravi';

  @override
  String get settings_rebootDevice => 'Ponovni zagon naprave';

  @override
  String get settings_rebootDeviceSubtitle => 'Ponovno zaženi MeshCore napravo';

  @override
  String get settings_rebootDeviceConfirm =>
      'Ste prepričani, da želite ponovno zagnati napravo? Povezava bo prekinjena.';

  @override
  String get settings_debug => 'Odpravljanje napak';

  @override
  String get settings_companionDebugLog => 'Log zapis za odpravljanje napak';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Navodila, odgovori in surova podatka za BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Logi aplikacije';

  @override
  String get settings_appDebugLogSubtitle => 'Debug sporočila aplikacije';

  @override
  String get settings_about => 'O aplikaciji';

  @override
  String get settings_aboutTheApp => 'O aplikaciji';

  @override
  String settings_aboutLegalese(String year) {
    return 'Odprtokodni projekt MeshCore $year';
  }

  @override
  String get settings_aboutDescription =>
      'Odprtokodni Flutter klient za naprave za LoRa omrežje MeshCore.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Podatki o višini LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Projekt';

  @override
  String get about_sourceCode => 'Izvorna koda';

  @override
  String get about_license => 'Licenca';

  @override
  String get about_openSourceLicenses => 'Odprtokodne licence';

  @override
  String get about_credits => 'Zahvale';

  @override
  String get about_contributors => 'Sodelavci';

  @override
  String get settings_infoName => 'Ime';

  @override
  String get settings_infoStatus => 'Stanje';

  @override
  String get settings_infoBattery => 'Baterija';

  @override
  String get settings_infoPublicKey => 'Javni ključ';

  @override
  String get settings_publicKeyCopied => 'Javni ključ kopiran';

  @override
  String get settings_infoFirmware => 'Pravilnik';

  @override
  String get settings_presets => 'Prednastavitve';

  @override
  String get settings_radioParameters => 'Parametri';

  @override
  String get settings_presetCustom => 'Po meri';

  @override
  String get settings_frequency => 'Frekvenca (MHz)';

  @override
  String get settings_frequencyHelper => '150,00 - 2500,00 MHz';

  @override
  String get settings_frequencyInvalid => 'Neveljavna frekvenca (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Pasovna širina';

  @override
  String get settings_spreadingFactor => 'Razširitveni faktor';

  @override
  String get settings_codingRate => 'Kodirna hitrost';

  @override
  String get settings_txPower => 'TX Moč (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return 'Od $min do $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Neveljavna TX moč (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Način ponavljanja brez omrežja';

  @override
  String get settings_clientRepeatDescription =>
      'Tej napravi omogoča posredovanje paketov. Namenjen je uporabi tam, kjer ni pokritosti z repetitorji.\n\nTa način uporablja omejen nabor frekvenc. Ko ga VKLOPITE, boste verjetno izgubili povezavo s širšo mrežo mesh. Vsa vozlišča, s katerimi komunicirate, morajo uporabljati enako frekvenco, pasovno širino in razširitveni faktor (SF). Razlikuje se lahko le kodirna hitrost (CR).';

  @override
  String get settings_clientRepeatSwitch => 'Način ponavljanja';

  @override
  String get settings_clientRepeatNote =>
      'Opomba: Ko ga IZKLOPITE, se obnovi prejšnja frekvenca. Če se nato ne morete povezati z mrežo mesh, preverite prednastavitve/parametre.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frekvenca nastavljena na $freq MHz za ponavljanje brez omrežja';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'Za ponovni prenos na brezžični način so potrebne frekvence 433, 869 ali 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Napaka: $message';
  }

  @override
  String get appSettings_title => 'Nastavitve aplikacije';

  @override
  String get appSettings_appearance => 'Videz';

  @override
  String get appSettings_theme => 'Tema';

  @override
  String get appSettings_themeSystem => 'Sistemska tema';

  @override
  String get appSettings_themeLight => 'Svetlo';

  @override
  String get appSettings_themeDark => 'Temno';

  @override
  String get appSettings_colorTheme => 'Barvna tema';

  @override
  String get appSettings_holidayAnimations =>
      'Animacije praznikov v sporočilih';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Netopirji, puran, božiček ali ognjemet, ko nekdo pošlje praznično voščilo';

  @override
  String get themes_title => 'Teme';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standardne barve, sledi nastavitvi Svetlo / Temno';

  @override
  String get themes_builtIn => 'Vgrajene';

  @override
  String get themes_holidays => 'Prazniki';

  @override
  String get themes_holidayAutoSwitch => 'Samodejno preklopi';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Uporabi temo posameznega praznika od 17 dni prej do praznika samega';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Tema $holiday je vklopljena samodejno. Vaša tema se vrne po prazniku.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Samodejno vklopljeno';

  @override
  String get themes_myThemes => 'Moje teme';

  @override
  String get themes_myThemesEmpty =>
      'Ustvarite svojo temo z izbiro ozadja in poudarjene barve.';

  @override
  String get themes_create => 'Ustvari temo';

  @override
  String get themes_import => 'Uvozi temo';

  @override
  String get themes_importHint => 'Prilepite kodo teme';

  @override
  String get themes_importInvalid => 'To ni veljavna koda teme';

  @override
  String themes_imported(String name) {
    return 'Dodana tema »$name«';
  }

  @override
  String get themes_customize => 'Prilagodi kopijo';

  @override
  String get themes_copyCode => 'Kopiraj kodo teme';

  @override
  String get themes_codeCopied => 'Koda teme kopirana';

  @override
  String themes_deleteConfirm(String name) {
    return 'Izbrišem temo »$name«?';
  }

  @override
  String themes_copyName(String name) {
    return '$name (kopija)';
  }

  @override
  String get themes_newTitle => 'Nova tema';

  @override
  String get themes_editTitle => 'Uredi temo';

  @override
  String get themes_name => 'Ime';

  @override
  String get themes_nameRequired => 'Poimenujte svojo temo';

  @override
  String get themes_background => 'Ozadje';

  @override
  String get themes_backgroundHelp => 'Temno ozadje naredi temno temo';

  @override
  String get themes_accent => 'Poudarek';

  @override
  String get themes_accentHelp => 'Gumbi, označbe in vaši mehurčki s sporočili';

  @override
  String get themes_hexColor => 'Šestnajstiška barva';

  @override
  String get themes_preview => 'Predogled';

  @override
  String get themes_previewIncoming => 'Je kdo nocoj na mreži?';

  @override
  String get themes_previewOutgoing => 'Slišim vas glasno in jasno!';

  @override
  String get themes_previewSwitch => 'Obvestila';

  @override
  String get themes_lowContrast =>
      'Poudarjena barva je na tem ozadju slabo vidna';

  @override
  String get themes_saveAndUse => 'Shrani in uporabi';

  @override
  String get themes_icons => 'Ikone';

  @override
  String get themes_iconsHelp =>
      'Tapnite ikono, da jo zamenjate z drugo ikono ali svojo sliko';

  @override
  String get themes_iconChanged => 'Spremenjeno';

  @override
  String get themes_iconSend => 'Gumb za pošiljanje';

  @override
  String get themes_iconRepeater => 'Ponavljalniki';

  @override
  String get themes_iconRoom => 'Sobe';

  @override
  String get themes_iconSensor => 'Senzorji';

  @override
  String get themes_mapMarkers => 'Označbe na zemljevidu';

  @override
  String get themes_mapMarkersHelp =>
      'Zamenjajte označbe za vozlišča in zase na zemljevidu';

  @override
  String get themes_iconUsePicture => 'Uporabi sliko';

  @override
  String get themes_iconReset => 'Uporabi privzeto ikono';

  @override
  String get themes_iconPictureFailed => 'Te slike ni mogoče uporabiti';

  @override
  String get themes_exportFile => 'Izvozi v datoteko';

  @override
  String get themes_exportAll => 'Izvozi moje teme';

  @override
  String get themes_importFile => 'Uvozi iz datoteke';

  @override
  String get themes_pasteCode => 'Prilepi kodo teme';

  @override
  String get themes_exportFailed => 'Tem ni bilo mogoče izvoziti';

  @override
  String themes_importFileResult(int count) {
    return 'Uvoženih tem: $count';
  }

  @override
  String get themes_importFileNone => 'V tej datoteki ni najdenih tem';

  @override
  String get chatBackground_title => 'Ozadje klepeta';

  @override
  String get chatBackground_thisChatOnly => 'Samo za ta klepet';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Vaša tema »$name« nastavi ozadje v vseh klepetih. Izklopite to v temi, če želite uporabiti to ozadje.';
  }

  @override
  String get chatBackground_none => 'Brez';

  @override
  String get chatBackground_picture => 'Slika';

  @override
  String get chatBackground_choosePicture => 'Izberi sliko';

  @override
  String get chatBackground_pictureFailed => 'Te slike ni mogoče uporabiti';

  @override
  String get chatBackground_fade => 'Zbledelost';

  @override
  String get themes_chatBackground => 'Ozadje klepeta';

  @override
  String get themes_chatBackgroundHelp =>
      'Prikazano v klepetih, ki nimajo svojega ozadja';

  @override
  String get themes_chatBackgroundEverywhere => 'Uporabi v vseh klepetih';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Zamenja tudi ozadja, nastavljena v posameznih klepetih';

  @override
  String get appSettings_language => 'Jezik';

  @override
  String get appSettings_languageSystem => 'Sistemska privzeta vrednost';

  @override
  String get appSettings_languageEn => 'Angleščina';

  @override
  String get appSettings_languageFr => 'Francoščina';

  @override
  String get appSettings_languageEs => 'Španščina';

  @override
  String get appSettings_languageDe => 'Nemščina';

  @override
  String get appSettings_languagePl => 'Poljski';

  @override
  String get appSettings_languageSl => 'Slovenščina';

  @override
  String get appSettings_languagePt => 'Portugalski (Brazilija)';

  @override
  String get appSettings_languagePtPt => 'Portugalski (Portugalska)';

  @override
  String get appSettings_languageIt => 'Italijanščina';

  @override
  String get appSettings_languageZh => '中文';

  @override
  String get appSettings_languageSv => 'Švedščina';

  @override
  String get appSettings_languageNl => 'Nizozemščina';

  @override
  String get appSettings_languageSk => 'Slovaščina';

  @override
  String get appSettings_languageBg => 'Български';

  @override
  String get appSettings_languageRu => 'Ruščina';

  @override
  String get appSettings_languageUk => 'Ukrajinščina';

  @override
  String get appSettings_languageCs => 'Češčina';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 bajt';

  @override
  String get repeater_pathHashModeOption1 => '1 - 2 bite';

  @override
  String get repeater_pathHashModeOption2 => '2 - 3 bite';

  @override
  String get repeater_pathHashModeOption3 => '3 - 4 bite';

  @override
  String get settings_pathHashModeHelper =>
      'Velikost ID-ja vsakega vozlišča v poti paketov flood, ki jih pošilja ta radio:\n\n- 1 bajt: 256 edinstvenih ID-jev, do 64 skokov. \"ab\".\n- 2 bajta: 65 tisoč edinstvenih ID-jev, do 32 skokov. \"ab12\".\n- 3 bajti: 16 milijonov edinstvenih ID-jev, do 21 skokov. \"ab12cd\".\n\nVečji ID-ji zmanjšajo trke, vendar repetitorji z vdelano programsko opremo, starejšo od v1.14, zavržejo pakete z 2- in 3-bajtnimi ID-ji.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Zahteva vdelano programsko opremo $version ali novejšo';
  }

  @override
  String get appSettings_channelMinHops =>
      'Ponovno pošiljaj sporočila kanala, dokler ne pridejo dovolj daleč';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Če se vaše sporočilo ne vrne skozi dovolj repetitorjev, ga pošlite ponovno. Porabi več časa v etru.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Zahtevani skoki: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-krat',
      few: '$count-krat',
      one: '1-krat',
    );
    return 'Pošlite največ $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Štej tudi različne repetitore v bližini';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count različnih repetitorjev v bližini',
      few: '$count različni repetitori v bližini',
      two: '$count različna repetitora v bližini',
      one: '1 repetitor v bližini',
    );
    return 'Sporočilo štej za poslano, ko ga ponovi $_temp0, tudi če ne slišite, da potuje naprej.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Pokaži celotno pot prek repetitorjev v sporočilih';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Pokaži tudi število ponovitev in čase potovanja. Dolgo pritisnite sporočilo in izberite Pot za vse podrobnosti.';

  @override
  String get appSettings_regionOnHopsLine => 'Regija ob številu skokov';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Regijo sporočila kanala prikaži v isti vrstici kot število skokov, ne pod njim.';

  @override
  String get appSettings_showCompressionIndicator => 'Kazalnik stiskanja';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Pokaži ikono pri sporočilih, stisnjenih s SMAZ.';

  @override
  String get appSettings_notifications => 'Obvestila';

  @override
  String get appSettings_enableNotifications => 'Omogoči obvestila';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Prejmite obvestila o sporočilih in oglasih';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Odobritev obvestila zavrnjena';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Blokirano v tem brskalniku. Dovolite obvestila za to spletno mesto v nastavitvah brskalnika';

  @override
  String get notificationHint_title =>
      'Prejemajte obvestila o novih sporočilih';

  @override
  String get notificationHint_body =>
      'Brskalnik vas bo prosil za dovoljenje za obvestila';

  @override
  String get notificationHint_turnOn => 'Vklopi';

  @override
  String get appSettings_notificationsEnabled => 'Obvestila omogočena';

  @override
  String get appSettings_notificationsDisabled => 'Obvestila so izklopljena';

  @override
  String get appSettings_messageNotifications => 'Obvestila o sporočilih';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Pokaži obvestilo ob prejemu novih sporočil.';

  @override
  String get appSettings_batteryOptimization => 'Dejavnost v ozadju';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'V nastavitvah baterije nastavite MeshCore Open na „Ne optimiziraj“, da bodo sporočila še naprej prihajala v ozadju';

  @override
  String get appSettings_channelMessageNotifications =>
      'Obvestila o sporočilih kanala';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Pokaži obvestilo ob prejemanju sporočil kanala';

  @override
  String get appSettings_advertisementNotifications => 'Obvestila o oglasih';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Pokaži obvestilo, ko so najdene nove naprave.';

  @override
  String get appLock_title => 'Zaklep aplikacije';

  @override
  String get appLock_enable => 'Zakleni MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'Ob odprtju zahtevaj prstni odtis, obraz ali kodo naprave';

  @override
  String get appLock_delay => 'Zakleni po';

  @override
  String get appLock_immediately => 'Takoj';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutah',
      few: '$count minutah',
      two: '$count minutah',
      one: '$count minuti',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count urah',
      few: '$count urah',
      two: '$count urah',
      one: '$count uri',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Odkleni';

  @override
  String get appLock_reason => 'Odkleni MeshCore Open';

  @override
  String get appLock_tooManyAttempts =>
      'Preveč poskusov. Poskusite znova pozneje.';

  @override
  String get appLock_noScreenLock =>
      'Najprej na tej napravi nastavite zaklep zaslona.';

  @override
  String get appLock_systemAndroid =>
      'Naprava lahko sama zaklepa aplikacije. Odpri njene nastavitve';

  @override
  String get appLock_systemIos =>
      'Na začetnem zaslonu pridržite ikono aplikacije in izberite, da se zahteva Face ID, Touch ID ali vaša koda. S tem se skrijejo tudi predogledi obvestil.';

  @override
  String get appSettings_messaging => 'Komuniciranje';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Počisti pot ob največ poskusih';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Ponastavi shranjeno pot stika, ko spodletijo vsi poskusi pošiljanja';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Poti se počistijo, ko spodletijo vsi poskusi pošiljanja';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Poti ne bodo samodejno počiščene.';

  @override
  String get appSettings_autoRouteRotation => 'Samodejno kroženje poti';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Ob vsakem neposrednem poskusu preizkusi drugo znano pot. Kasnejši poskusi so Flood. Izklopljeno ohrani trenutno pot stika.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Samodejno kroženje poti omogočeno';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Samodejno kroženje poti onemogočeno';

  @override
  String get appSettings_maxMessageRetries =>
      'Največ poskusov pošiljanja sporočila';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Število poskusov ponovnega poslanja, preden se sporočilo označuje kot neuspešno';

  @override
  String appSettings_directRetries(int count) {
    return 'Neposredni poskusi: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Kolikokrat se preizkusi znana pot. Na voljo tudi, ko je samodejno kroženje poti izklopljeno.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Poskusi Flood: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Kolikokrat se uporabi Flood. Flood porabi več oddajnega časa. Ob vklopljenem kroženju sledijo neposrednim poskusom.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Poskusi prijave: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Kolikokrat se poskusi prijava v ponavljalnik ali room strežnik, preden obupa.';

  @override
  String get appSettings_repeatersAndRooms => 'Repetitorji in sobe';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Sinhroniziraj uro repetitorja ob prijavi';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Po uspešni prijavi v repetitor se pošlje clock sync. Vsak repetitor lahko še vedno izbere Privzeto, Vklop ali Izklop.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Fokus na polje gesla';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'Ob odprtju prijave v repetitor ali sobo gre kazalec v prazno polje gesla. Izklop pusti okno vidno, dokler se ne dotaknete polja.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Ponastavi nastavitve repetitorjev in sob';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Obnovi nastavitve v tem razdelku. Izbire, shranjene pri posameznih repetitorjih, ostanejo.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Nastavitve repetitorjev in sob so ponastavljene';

  @override
  String get appSettings_ipfsImageLinks => 'Konfiguracija ponudnika IPFS';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Nalaganje slik URL (ali datotek) prek ponudnika IPFS in privzeti prehod za prejemanje';

  @override
  String get appSettings_loadLinkImages => 'Naloži slike iz povezav';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Prikaži slike iz povezav v sporočilih. Nalaganje slike deli vaš naslov IP s spletiščem, ki jo gosti.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Privzeto prikaži slike iz povezav v vseh klepetih';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Naloži slike iz povezav v vsakem klepetu, razen če ste jih tam izklopili. To deli vaš naslov IP z gostitelji slik v vsakem klepetu.';

  @override
  String get appSettings_publicIpfsGateway => 'Javni prehod';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Deaktivirano';

  @override
  String get appSettings_ipfsGatewayCustom => 'Po meri (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Ponudnik nalaganja';

  @override
  String get appSettings_uploadIpfsGateway => 'Prehod za nalaganje';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Prehod za deljenje slike ali datoteke kot povezave URL. Pustite prazno za format ipfs:, ki ga drugi odjemalci morda ne bodo odprli.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Končna točka za nalaganje';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'Končna točka API za nalaganje datotek';

  @override
  String get appSettings_uploadIpfsApiKey => 'Ključ API za nalaganje';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'Javni prehod prenaša slike v formatu ipfs:. Prehod za nalaganje se uporablja za ustvarjanje povezav za deljenje naloženih slik ali datotek URL.';

  @override
  String get appSettings_battery => 'Baterija';

  @override
  String get appSettings_batteryChemistry => 'Kemija baterije';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Nastavitev za napravo ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Za izbiro se poveži z napravo';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6–3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0–4,35 V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (krivulja praznjenja)';

  @override
  String get appSettings_batteryFullReference =>
      'Referenca polne napolnjenosti';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Ni nastavljeno, odčitki se uporabijo, kot so sporočeni';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV pomeni 100 %';
  }

  @override
  String get appSettings_batteryFullReferenceSet => 'Uporabi trenutni odčitek';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Počisti referenco polne napolnjenosti';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Počistim referenco? Novo je mogoče zajeti le takoj po polnem polnjenju.';

  @override
  String get appSettings_mapDisplay => 'Prikaz zemljevida';

  @override
  String get appSettings_showRepeaters => 'Prikaži repetitorje';

  @override
  String get appSettings_showRepeatersSubtitle => 'Prikaži repetitorje na mapi';

  @override
  String get appSettings_showChatNodes => 'Prikaži naprave za klepet';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Prikaži naprave na zemljevidu';

  @override
  String get appSettings_showOtherNodes => 'Pokaži druge naprave';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Pokaži druge vrste naprav na zemljevidu.';

  @override
  String get appSettings_showOnlineLinks =>
      'Pokaži povezave spletnega zemljevida';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Prikaži povezovalne črte med napravami iz spletnega zemljevida';

  @override
  String get appSettings_useOnlineMapForPaths =>
      'Uporabi spletni zemljevid za poti';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Pri rekonstrukciji poti sporočil uporabi lokacije ponovitelnikov s spletnega zemljevida';

  @override
  String get appSettings_timeFilter => 'Filter po času';

  @override
  String get appSettings_timeFilterShowAll => 'Pokaži vse naprave';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Pokaži naprave v zadnjih $hours urah';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filter časa na zemljevidu';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Pokaži naprave odkrite v:';

  @override
  String get appSettings_allTime => 'Brez omejitev';

  @override
  String get appSettings_lastHour => 'V zadnji uri';

  @override
  String get appSettings_last6Hours => 'Zadnjih 6 ur';

  @override
  String get appSettings_last24Hours => 'Zadnjih 24 ur';

  @override
  String get appSettings_lastWeek => 'Prejšnji teden';

  @override
  String get appSettings_rasterTileSource => 'Vir rastrskih ploščic';

  @override
  String get appSettings_stadiaEndpoint => 'Končna točka Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Ključ API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Obvezno za uporabo Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Nastavljeno: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Vnesite svoj ključ API za Stadia Maps. Aplikacija ga uporablja za zahteve rastrskih ploščic.';

  @override
  String get appSettings_offlineMapCache => 'Shramba zemljevidov brez povezave';

  @override
  String get appSettings_unitsTitle => 'Enote';

  @override
  String get appSettings_unitsMetric => 'Metrična (m/km)';

  @override
  String get appSettings_unitsImperial => 'Imperialno (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Območje ni izbrano';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Izbrano območje (povečava $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Razhroščevanje';

  @override
  String get appSettings_appDebugLogging => 'Programski dnevnik';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Dnevnik debug sporočil za odpravljanje težav';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Beleženje napak v aplikaciji omogočeno';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Beleženje napak v aplikacije onemogočeno.';

  @override
  String get contacts_title => 'Stiki';

  @override
  String get contacts_noContacts => 'Ni stikov.';

  @override
  String get contacts_contactsWillAppear =>
      'Stiki se bodo prikazali, ko se naprave oglasijo.';

  @override
  String get contacts_unread => 'Neprebrano';

  @override
  String get contacts_searchContactsNoNumber => 'Iskanje stikov...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Iskanje po $number$str stikih...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Iskanje $number$str priljubljenih...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Išči $number$str uporabnikov...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Išči $number$str ponavljalnike...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Išči $number$str strežnikov sob...';
  }

  @override
  String get contacts_noUnreadContacts => 'Ne prebrani stiki.';

  @override
  String get contacts_noContactsFound => 'Stiki niso najdeni.';

  @override
  String get contacts_storageFull =>
      'Pomnilnik stikov v vozlišču je poln. Novih vozlišč ni mogoče dodati, dokler ne odstranite stikov.';

  @override
  String get contacts_deleteContact => 'Izbriši stik';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Izbrišem $contactName iz stikov?';
  }

  @override
  String get contacts_removeFromContacts => 'Odstrani iz stikov';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName bo prestavljen med odkriti stike. Zgodovina klepeta in telemetrija bosta izbrisani.';
  }

  @override
  String get contacts_keepChatHistory => 'Ohrani zgodovino klepeta';

  @override
  String get contacts_remove => 'Odstrani';

  @override
  String get contacts_removeAutoAddNote =>
      'Vaš radio samodejno doda to vrsto stika, zato se bo vrnil, ko bo naslednjič poslal oglas. Izklopite samodejno dodajanje v nastavitvah stikov, da ostane odstranjen.';

  @override
  String get contacts_removeFailed =>
      'Radio ni potrdil odstranitve. Stik ni bil odstranjen.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Odkriti v bližini ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Vozlišča, ki jih vaše radio sliši, še pa niste dodali, so navedena med odkritimi stiki';

  @override
  String get contacts_manageRepeater => 'Upravljaj Ponovitve';

  @override
  String get contacts_manageRoom => 'Upravljajte strežnik sobe';

  @override
  String get contacts_roomLogin => 'Prijava v sobo';

  @override
  String get contacts_openChat => 'Odpri klepet';

  @override
  String get contacts_editGroup => 'Uredi skupino';

  @override
  String get contacts_deleteGroup => 'Izbriši skupino';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Izbriši $groupName?';
  }

  @override
  String get contacts_newGroup => 'Nova skupina';

  @override
  String get contacts_moreOptions => 'Več možnosti';

  @override
  String get contacts_searchOpen => 'Iskanje kontaktov';

  @override
  String get contacts_searchClose => 'Izklopi iskanje';

  @override
  String get contacts_groupName => 'Ime skupine';

  @override
  String get contacts_groupNameRequired => 'Ime skupine je obvezno.';

  @override
  String get contacts_groupNameReserved => 'To ime skupine je rezervirano';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Skupina \"$name\" že obstaja';
  }

  @override
  String get contacts_filterContacts => 'Filtriraj stik\\,...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Noben stik ne ustreza vašemu kriteriju.';

  @override
  String get contacts_noMembers => 'Ni članov.';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Trenutni člani ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Dodaj stike';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Odstrani $name iz skupine';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Dodaj $name v skupino';
  }

  @override
  String get contacts_lastSeenNow => 'pravkar';

  @override
  String get contacts_lastSeenNever => 'še ni slišan';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 ura';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours ur';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 dan';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days dni';
  }

  @override
  String get contact_info => 'Kontaktni podatki';

  @override
  String get contact_settings => 'Nastavitve stika';

  @override
  String get contact_telemetry => 'Telemetrija';

  @override
  String get contact_lastSeen => 'Zadnjič videno';

  @override
  String get contact_clearChat => 'Počisti klepet';

  @override
  String get contact_teleBase => 'Baza telemetrije';

  @override
  String get contact_teleBaseSubtitle =>
      'Dovoli deljenje stanja baterije in osnovne telemetrije';

  @override
  String get contact_teleLoc => 'Lokacija telemetrije';

  @override
  String get contact_teleLocSubtitle => 'Dovoli deljenje podatkov o lokaciji';

  @override
  String get contact_teleEnv => 'Okolje telemetrije';

  @override
  String get contact_teleEnvSubtitle =>
      'Dovoli deljenje podatkov okoljskih senzorjev';

  @override
  String get channels_title => 'Kanali';

  @override
  String get channels_noChannelsConfigured => 'Kanali še niso konfigurirani';

  @override
  String get channels_addPublicChannel => 'Dodaj javni kanal';

  @override
  String get channels_searchChannels => 'Poišči kanale...';

  @override
  String get channels_noChannelsFound => 'Ne najdem kanalov.';

  @override
  String channels_channelIndex(int index) {
    return 'Kanal $index';
  }

  @override
  String get channels_public => 'Javni';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Zasebni';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Pridruži obstoječemu';

  @override
  String get channels_addSectionCreate => 'Ustvari novega';

  @override
  String get channels_dragToReorder => 'Povlecite za preureditev';

  @override
  String get channels_editChannel => 'Uredi kanal';

  @override
  String get channels_notificationSettings => 'Nastavitve obvestil';

  @override
  String get channels_notifyAll => 'Vsa sporočila';

  @override
  String get channels_notifyMentionsOnly => 'Samo omembe';

  @override
  String get channels_notifyNone => 'Utišano';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Obvestila: $mode';
  }

  @override
  String get channels_muteChannel => 'Utišaj kanal';

  @override
  String get channels_unmuteChannel => 'Vklopi obvestila kanala';

  @override
  String get channels_markRead => 'Označi kot prebrano';

  @override
  String get channels_markedRead => 'Kanal označen kot prebran';

  @override
  String get channels_markAllRead => 'Označi vse kot prebrano';

  @override
  String get channels_markAllReadConfirm =>
      'Označim vse kanale kot prebrane? To se ne da povrniti.';

  @override
  String get channels_deleteChannel => 'Pošlji kanal';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Izbrišem \"$name\"? To se ne da povrniti.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Kanala $name ni bilo mogoče izbrisati';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanal \"$name\" izbrisan.';
  }

  @override
  String get channels_addChannel => 'Dodaj Kanal';

  @override
  String get channels_channelIndexLabel => 'Indeks kanala';

  @override
  String get channels_channelName => 'Ime kanala';

  @override
  String get channels_usePublicChannel => 'Uporabi javni kanal';

  @override
  String get channels_standardPublicPsk => 'Standardni javni PSK';

  @override
  String get channels_pskHex => 'PSK (Šestnajstbinska)';

  @override
  String get channels_generateRandomPsk => 'Generiraj naključni PSK';

  @override
  String get channels_enterChannelName => 'Vnesi ime kanala';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK mora biti 32 heksadecimalnih znakov.';

  @override
  String channels_channelAdded(String name) {
    return 'Kanal \"$name\" dodan';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Uredi Kanal $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Nastavitve Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Seznam zamenjav';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Uredi JSON-konfiguracijo zamenjav znakov';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON-tabela zamenjav';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Nepravilen JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanal $name je bil posodobljen';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Dodaj profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Ime profila';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Ime profila ne sme biti prazno';

  @override
  String get settings_cyr2latProfileAdded => 'Profil je bil uspešno dodan';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Profil je bil uspešno posodobljen';

  @override
  String get settings_cyr2latProfileEdit => 'Uredi profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Izbriši profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Profil je bil uspešno izbrisan';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Ali res želite izbrisati profil \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'javna skupnost dodana';

  @override
  String get channels_noFreeSlots => 'Vsa mesta za kanale so zasedena';

  @override
  String get channels_sortBy => 'Sortiraj po';

  @override
  String get channels_sortManual => 'Ročno';

  @override
  String get channels_sortAZ => 'A do Z';

  @override
  String get channels_sortLatestMessages => 'Najnovejše sporočilo';

  @override
  String get channels_sortUnread => 'Nerešeno';

  @override
  String get channels_createPrivateChannel => 'Ustvari zasebno kanal.';

  @override
  String get channels_createPrivateChannelDesc =>
      'Varno zaklenjeno s skrivnim ključem.';

  @override
  String get channels_joinPrivateChannel => 'Pridružite se zasebni skupini';

  @override
  String get channels_joinPrivateChannelDesc => 'Ročno vnesite zaporni ključ.';

  @override
  String get channels_joinPublicChannel => 'Pridružite se javnemu kanalu';

  @override
  String get channels_joinPublicChannelDesc =>
      'Kdor karkoli je, lahko se pridruži tej skupini.';

  @override
  String get channels_joinHashtagChannel => 'Pridružite se Kanalu z Hashtagom';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Kdor karkoli, lahko se pridruži hashtag kanalom.';

  @override
  String get channels_scanQrCode => 'Skeniraj QR kodo';

  @override
  String get channels_scanQrCodeComingSoon => 'Kmalu';

  @override
  String get channels_scanQrCodeDesc =>
      'Pridružite se kanalu ali skupnosti s kodo QR.';

  @override
  String get channels_scanQrInstructions =>
      'Usmerite kamero v kodo QR kanala ali skupnosti';

  @override
  String get channels_invalidQrCode =>
      'To ni koda QR kanala ali skupnosti MeshCore';

  @override
  String get channels_qrAddFailed =>
      'Ni bilo mogoče dodati kanala ali se pridružiti skupnosti';

  @override
  String get channels_joinChannelTitle => 'Pridruži se kanalu';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Dodam »$name« na vaš radio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '»$name« je že na vašem radiu';
  }

  @override
  String get channels_enterHashtag => 'Vnesite hashtag';

  @override
  String get channels_hashtagHint => 'npr. #ekipa';

  @override
  String channels_regionSetTo(String region) {
    return 'Regija: $region';
  }

  @override
  String get channels_regionNotSet => 'Region: brak';

  @override
  String get channels_regionSelect_Title => 'Vablajte region';

  @override
  String get channels_clearRegion => 'Jasna regija';

  @override
  String get channels_regionDefaultSuffix => '(privzeta)';

  @override
  String get channels_regionRadioDefaultSuffix => '(privzeto za radio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'To radio pošilja flood sporočila brez regije v svoji privzeti regiji: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Sporočila flood na tem kanalu bodo posredovana samo s ponovitelji iz izbrane regije.';

  @override
  String get channels_regionEmpty => 'Regij še ni.';

  @override
  String get channels_manageRegions => 'Upravljaj regije';

  @override
  String get chat_noMessages => 'Še ni sporočil.';

  @override
  String get chatSearch_tooltip => 'Išči sporočila';

  @override
  String get chatSearch_hint => 'Išči sporočila';

  @override
  String get chatSearch_close => 'Zapri iskanje';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadetkov',
      few: '$count zadetki',
      two: '$count zadetka',
      one: '$count zadetek',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Ni ustreznih sporočil';

  @override
  String get chatSearch_noResultsHint =>
      'Poskusite z drugo besedo ali preverite črkovanje';

  @override
  String get chatSearch_jumpFailed =>
      'Sporočila ni bilo mogoče najti v klepetu';

  @override
  String get chat_sendMessage => 'Pošlji sporočilo';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Pošlji sporočilo $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Pošlji sporočilo za začetek.';

  @override
  String get chat_originalMessageNotFound =>
      'Opozorilo: Sporočilo ni bilo najdeno';

  @override
  String chat_replyingTo(String name) {
    return 'Odgovarjanje $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Odpošlji odgovor $name';
  }

  @override
  String get chat_location => 'Lokacija';

  @override
  String get chat_typeMessage => 'Vnesi sporočilo...';

  @override
  String get chat_futureTimestampWarning =>
      'Čas tega sporočila je v prihodnosti, zato je ura pošiljatelja morda napačna. Prikazano je v vrstnem redu prispetja.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Pošiljanje sporočila je onemogočeno, saj je preveliko (maksimalno $maxBytes byte-ov).';
  }

  @override
  String get chat_messageCopied => 'Sporočilo poslano';

  @override
  String get chat_messageDeleted => 'Sporočilo izbrisano';

  @override
  String get chat_bookmark => 'Zaznamek';

  @override
  String get chat_removeBookmark => 'Odstrani zaznamek';

  @override
  String get chat_showBookmarks => 'Pokaži zaznamke';

  @override
  String get bookmarks_title => 'Zaznamki';

  @override
  String get bookmarks_empty => 'Ni sporočil z zaznamki';

  @override
  String get bookmarks_channel => 'Kanal';

  @override
  String get bookmarks_contact => 'Stik';

  @override
  String get bookmarks_remove => 'Odstrani zaznamek';

  @override
  String get bookmarks_removeConfirmTitle => 'Odstrani zaznamek';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Odstranim to sporočilo iz zaznamkov?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Odstrani zaznamke';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Odstranim sporočila iz zaznamkov ($count)?';
  }

  @override
  String get chat_selectMessages => 'Izberi sporočila';

  @override
  String chat_selectedCount(int count) {
    return 'Izbrano: $count';
  }

  @override
  String get chat_selectAll => 'Izberi vse';

  @override
  String get chat_clearSelection => 'Počisti izbiro';

  @override
  String get chat_deleteSelectedTitle => 'Izbrisati sporočila?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Želite izbrisati $count sporočil iz te naprave?',
      few: 'Želite izbrisati $count sporočila iz te naprave?',
      two: 'Želite izbrisati $count sporočili iz te naprave?',
      one: 'Želite izbrisati $count sporočilo iz te naprave?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sporočil izbrisanih',
      few: '$count sporočila izbrisana',
      two: '$count sporočili izbrisani',
      one: '$count sporočilo izbrisano',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sporočil označenih kot neželeno',
      few: '$count sporočila označena kot neželeno',
      two: '$count sporočili označeni kot neželeno',
      one: '$count sporočilo označeno kot neželeno',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sporočil označenih kot ni neželeno',
      few: '$count sporočila označena kot ni neželeno',
      two: '$count sporočili označeni kot ni neželeno',
      one: '$count sporočilo označeno kot ni neželeno',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Ponovni poskus.';

  @override
  String chat_retryCount(int current, int max) {
    return 'Ponovit $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Izberite dejanje pošiljanja';

  @override
  String get chat_sendGif => 'Pošlji GIF';

  @override
  String get chat_shareMyLocation => 'Deli mojo lokacijo';

  @override
  String get chat_noRadioLocation => 'Vaš radio nima nastavljene lokacije';

  @override
  String get chat_removeGif => 'Odstrani GIF';

  @override
  String get chat_cancelReply => 'Prekliči odgovor';

  @override
  String get chat_sendImageLora => 'Pošlji sliko nizke ločljivosti prek radia';

  @override
  String get chat_sendImageIpfs => 'Pošlji sliko ali datoteko prek IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Nalaganje IPFS ni uspelo: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Najprej nastavite ponudnika nalaganja IPFS v nastavitvah aplikacije.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'Izbrana datoteka je prazna.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'Končna točka za nalaganje IPFS mora biti polni naslov http:// ali https://. Preverite jo v nastavitvah aplikacije.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata potrebuje ključ API ali JWT. Dodajte ga v nastavitvah aplikacije.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase potrebuje žeton API. Dodajte ga v nastavitvah aplikacije.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Končna točka za nalaganje Kubo se mora končati z /api/v0/add. Preverite jo v nastavitvah aplikacije.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Za povezavo slike ni dovolj prostora. Skrajšajte sporočilo in poskusite znova.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Povezava slike je dodana, vendar je sporočilo zdaj predolgo. Skrajšajte ga pred pošiljanjem.';

  @override
  String get chat_imagePickFailed => 'Te slike ni bilo mogoče odpreti';

  @override
  String get chat_receivedGif => 'Otrvljen GIF';

  @override
  String get chat_reply => 'Odgovori';

  @override
  String get chat_resend => 'Pošlji znova';

  @override
  String get chat_resendSelectedTitle => 'Ponovno pošljem sporočila?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ponovno pošljem $count izbranih odhodnih sporočil temu stiku?',
      few: 'Ponovno pošljem $count izbrana odhodna sporočila temu stiku?',
      two: 'Ponovno pošljem $count izbrani odhodni sporočili temu stiku?',
      one: 'Ponovno pošljem $count izbrano odhodno sporočilo temu stiku?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Dodaj reakcijo';

  @override
  String get chat_me => 'jaz';

  @override
  String get reaction_report => 'Emoji reakcije';

  @override
  String get emojiCategorySmileys => 'Emoji';

  @override
  String get emojiCategoryGestures => 'Gestikulacije';

  @override
  String get emojiCategoryHearts => 'Srce';

  @override
  String get emojiCategoryObjects => 'Predmeti';

  @override
  String get gifPicker_title => 'Izberi GIF';

  @override
  String get gifPicker_searchHint => 'Išči GIF-e...';

  @override
  String get gifPicker_poweredBy => 'Napredno z GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Ne najdem GIF-ov.';

  @override
  String get gifPicker_failedLoad => 'Neuspešno nalaganje GIF-a';

  @override
  String get gifPicker_failedSearch => 'Iskanje neuspešno.';

  @override
  String get gifPicker_noInternet => 'Ni internetne povezave';

  @override
  String get debugLog_appTitle => 'Log zapiske aplikacije';

  @override
  String get debugLog_bleTitle => 'Log zapis BLE';

  @override
  String get debugLog_copyLog => 'Kopiraj dnevnik';

  @override
  String get debugLog_clearLog => 'Briši log';

  @override
  String get debugLog_copied => 'Beležka kopirana.';

  @override
  String get debugLog_bleCopied => 'Kopirana beležka iz BLE';

  @override
  String get debugLog_noEntries => 'Ni ustvarjenih debug zapisov.';

  @override
  String get debugLog_enableInSettings =>
      'Omogoči beleženje napak v nastavitvah aplikacije';

  @override
  String get debugLog_frames => 'Okvirji';

  @override
  String get debugLog_rawLogRx => 'Svež Log-RX';

  @override
  String get debugLog_noBleActivity => 'Ni BLE aktivnosti.';

  @override
  String debugFrame_length(int count) {
    return 'Izhodni rob: $count bajtov';
  }

  @override
  String debugFrame_command(String value) {
    return 'Navodilo: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Obvestilo:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Destinirano Ključno Besedilo: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Časovnik: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Ploki: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Tip besedila: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Preprosto';

  @override
  String debugFrame_text(String text) {
    return '- Tekst: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Izpis heksadecimalnih vrednosti:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'skoki',
      one: 'skok',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Izbriši pot';

  @override
  String get chat_noPathHistoryYet =>
      'Ni shranjenih poti.\nPošlji sporočilo za odkrivanje poti.';

  @override
  String get chat_pathCleared =>
      'Pot je očiščena. Naslednje sporočilo bo ponovno odkril pot.';

  @override
  String get chat_fullPath => 'Polna pot';

  @override
  String get routing_title => 'Navigacija';

  @override
  String get routing_modeAuto => 'Samodejno';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Ročno';

  @override
  String get routing_modeDirect => 'Neposredno';

  @override
  String get routing_modeAutoHint =>
      'Samodejno izbere najboljšo znano pot, če je ni, uporabi flood.';

  @override
  String get routing_modeFloodHint =>
      'Prenosi preko vseh repetitorjev. Najzanesljivejši način, vendar zahteva več časa.';

  @override
  String get routing_modeManualHint =>
      'Vedno sledi natančni poti, ki jo ste določili.';

  @override
  String get routing_modeDirectHint =>
      'Vedno pošlje neposredno temu stiku, brez skokov prek repetitorjev. Uporabite, če je v radijskem dosegu.';

  @override
  String get routing_currentRoute => 'Trenutna pot';

  @override
  String get routing_directNoHops => 'Neposredno – brez prehodov';

  @override
  String get routing_noPathYet =>
      'Žep trenutno ni mogoče najti. Naslednje sporočilo bo posredovano, dokler ne bo ugotovljeno, kje je pot.';

  @override
  String get routing_floodBroadcast => 'Prenos preko vseh repetitiv';

  @override
  String get routing_editPath => 'Uredi pot';

  @override
  String get routing_forgetPath => 'Pozabi na pot';

  @override
  String get routing_knownPaths => 'Poznati poti';

  @override
  String get routing_knownPathsHint => 'Kliknite na pot, da jo izberete.';

  @override
  String get routing_inUse => 'V uporabi';

  @override
  String get routing_qualityStrong => 'Močan prvi korak';

  @override
  String get routing_qualityGood => 'Prva uspešna faza';

  @override
  String get routing_qualityFair => 'Prva, uspešna faza';

  @override
  String get routing_qualityWorked => 'Izpolnil';

  @override
  String get routing_qualityFlood => 'Slišano prek flooda';

  @override
  String get routing_qualityUntested => 'Ne preizkušen';

  @override
  String routing_lastWorked(String when) {
    return 'delal/a $when';
  }

  @override
  String get routing_neverWorked => 'nikoli ni bilo potrjeno';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes dostavljenih, $failures neuspelih';
  }

  @override
  String get routing_floodDelivery => 'Dostava prek flooda';

  @override
  String get pathEditor_title => 'Izgradnja poti';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count od 64 skokov';
  }

  @override
  String get pathEditor_noHops =>
      'Še niso dodani skoki. Za dodajanje skokov v vrstnem redu kliknite na ponovitelje spodaj, ali pa shranite brez dodanih skokov, da ga lahko posredujete neposredno.';

  @override
  String get pathEditor_addHops => 'Dodajte skoke v vrstnem redu.';

  @override
  String get pathEditor_searchRepeaters => 'Iskanje ponovitev';

  @override
  String get pathEditor_advancedHex => 'Napredno: surovi šestnajstni pot';

  @override
  String get pathEditor_hexLabel => 'Predfiks za heksadecimalno šifro';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count šestnajstiških znakov na vsak skok, ločenih z vejico';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Neveljaven: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Največ 64 hopov';

  @override
  String get pathEditor_usePath => 'Uporabite to poto';

  @override
  String get pathEditor_removeHop => 'Odstranite skok';

  @override
  String get pathEditor_unknownHop => 'Neznani ponovitelj';

  @override
  String get chat_pathSavedLocally =>
      'Shrano lokalno. Povežite se za sinhronizacijo.';

  @override
  String get chat_pathDeviceConfirmed => 'Naprave potrjeno.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Naprave še niso potrdile.';

  @override
  String get chat_type => 'Vnesite';

  @override
  String get chat_path => 'Pot';

  @override
  String get chat_viewPathOnMap => 'Pokaži pot na zemljevidu';

  @override
  String get chat_publicKey => 'Ključ javnega tipa';

  @override
  String get chat_floodForced => 'Flood (vsiljeno)';

  @override
  String get chat_directForced => 'Nezglašen (nasilje)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'skokov',
      few: 'skoki',
      two: 'skoka',
      one: 'skok',
    );
    return '$count $_temp0 (vsiljeno)';
  }

  @override
  String get chat_floodAuto => 'Flood (samodejno)';

  @override
  String get chat_direct => 'Neposredni';

  @override
  String get chat_poiShared => 'Deljeno točke MN';

  @override
  String get contactShare_headerOutgoing => 'Delili ste stik';

  @override
  String get contactShare_headerIncoming => 'Delil stik';

  @override
  String get contactShare_add => 'Dodaj stik';

  @override
  String get contactShare_adding => 'Dodajanje stika ...';

  @override
  String get contactShare_saved => 'Shranjeno';

  @override
  String get contactShare_addAgain => 'Dodaj znova';

  @override
  String get contactShare_isYou => 'To ste vi';

  @override
  String get contactShare_shareAction => 'Deli stik';

  @override
  String get contactShare_pickerTitle => 'Deli stik';

  @override
  String get contactShare_myContact => 'Moj stik';

  @override
  String get contactShare_searchHint => 'Išči stike';

  @override
  String get contactShare_noContacts => 'Ni najdenih stikov';

  @override
  String contactShare_preview(String name) {
    return 'Deljen stik: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Delil stik: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Nerešeno: $count';
  }

  @override
  String get chat_markAsUnread => 'Označiti kot neneobdelano';

  @override
  String get chat_newMessages => 'Nove novice';

  @override
  String get chat_today => 'Danes';

  @override
  String get chat_yesterday => 'Včeraj';

  @override
  String get chat_openLink => 'Odpreti povezavo?';

  @override
  String get chat_openLinkConfirmation =>
      'Ali želite odpreti to povezavo v brskalniku?';

  @override
  String get chat_open => 'Odpri';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Povezave ni bilo mogoče odpreti: $url';
  }

  @override
  String get chat_invalidLink => 'Neveljavna oblika povezave';

  @override
  String get map_title => 'Mapa omrežja';

  @override
  String get map_searchHint => 'Iščite ime ali ID vozlišča';

  @override
  String get map_activity => 'Dejavnost';

  @override
  String get map_online => 'V omrežju';

  @override
  String get map_recent => 'Nedavni';

  @override
  String get map_stale => 'Zastarelo';

  @override
  String get map_visible => 'Vidno';

  @override
  String get map_hidden => 'Skrit';

  @override
  String get map_centerOnNode => 'Centriraj na vozlišče';

  @override
  String get map_centerOnMe => 'Centriraj na mojo lokacijo';

  @override
  String get map_details => 'Podrobnosti';

  @override
  String map_contactRemoved(String name) {
    return '$name odstranjen iz stikov';
  }

  @override
  String get map_noGps => 'Brez GPS';

  @override
  String get map_noResults => 'Ni ujemajočih se vozlišč';

  @override
  String get map_lineOfSight => 'Linija vida';

  @override
  String get map_losScreenTitle => 'Linija vida';

  @override
  String get map_noNodesWithLocation =>
      'Nihče od notranjih elementov nima podatkov o lokaciji.';

  @override
  String get map_noNodesLocationHint =>
      'Ni vozlišč z zadnjo lokacijo. Razširite časovni filter ali v Nastavitvah nastavite svojo lokacijo.';

  @override
  String get map_nodesNeedGps =>
      'Omrežje morajo deliti svoje GPS koordinate,\nda se prikazao na zemljeobrazniku.';

  @override
  String map_nodesCount(int count) {
    return 'Omize: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Žigovi: $count';
  }

  @override
  String get map_chat => 'Čistemar';

  @override
  String get map_repeater => 'Ponovitelj';

  @override
  String get map_room => 'Soba';

  @override
  String get map_sensor => 'Senzor';

  @override
  String get map_pinDm => 'Zavežite (DM)';

  @override
  String get map_pinPrivate => 'Zasebno označit';

  @override
  String get map_pinPublic => 'Oznaka (javna)';

  @override
  String get map_lastSeen => 'Zadnjič Zazet';

  @override
  String get map_from => 'Od';

  @override
  String get map_source => 'Vir';

  @override
  String get map_flags => 'Zapestnice';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Pot';

  @override
  String get map_location => 'Lokacija';

  @override
  String get map_estLocation => 'Ocenjena lokacija';

  @override
  String get map_publicKey => 'Javni ključ';

  @override
  String get map_publicKeyPrefixHint => 'e.g. ab12';

  @override
  String get map_shareMarkerHere => 'Delite točke tukaj.';

  @override
  String get map_setAsMyLocation => 'Nastavite to kot mojo lokacijo';

  @override
  String get map_pinLabel => 'Oznaka za pritrditev';

  @override
  String get map_label => 'Oznaka';

  @override
  String get map_labelUpdateHint =>
      'Če uporabite enako oznako kot prej, se oznaka na zemljevidu posodobi pri prejemnikih MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Točka zanimivosti';

  @override
  String get map_sendToContact => 'Pošlji v kontakt';

  @override
  String get map_sendToChannel => 'Pošlji v kanal';

  @override
  String get map_noChannelsAvailable => 'Nihče kanalov na voljo.';

  @override
  String get map_publicLocationShare => 'Deljenje javne lokacije';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Kljubite boste delili lokacijo v $channelLabel. Ta kanal je javno dostopen in vsak, ki ima PSK, ga lahko vidi.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Povežite se z napravo za deljenje oznak.';

  @override
  String get map_filterNodes => 'Filtirirajte člene';

  @override
  String get map_nodeTypes => 'Vrste knope';

  @override
  String get map_chatNodes => 'Čuti zvezde';

  @override
  String get map_repeaters => 'Ponovljalniki';

  @override
  String get map_otherNodes => 'Druge vozlišča';

  @override
  String get map_showOnlineLinks => 'Pokaži povezave spletnega zemljevida';

  @override
  String get map_showOverlaps => 'Prekrivanje ključa ponovnega predvajanja';

  @override
  String get map_keyPrefix => 'Predpona ključa';

  @override
  String get map_filterByKeyPrefix => 'Filtri po predpomniku ključa';

  @override
  String get map_publicKeyPrefix => 'Predifika javnega ključa';

  @override
  String get map_markers => 'Označitelji';

  @override
  String get map_showSharedMarkers => 'Pokaži skupno označenja';

  @override
  String get map_showGuessedLocations => 'Pokaži lokacije domnevnih not.';

  @override
  String get map_clusterNodes => 'Združi bližnja vozlišča';

  @override
  String get map_groupChip => 'Skupine';

  @override
  String get map_clusterNodesSubtitle =>
      'Pri manjšem povečanju se bližnja vozlišča prikažejo kot en oštevilčen krog';

  @override
  String get map_showDiscoveryContacts => 'Prikaži odkritja kontaktov';

  @override
  String get map_guessedLocation => 'Predpostavljena lokacija';

  @override
  String get map_lastSeenTime => 'Datum zadnjega vpogleda';

  @override
  String get map_sharedPin => 'Deljeno naslovno geslo';

  @override
  String get map_sharedAt => 'Deljeno';

  @override
  String get map_joinRoom => 'Pridružiti sobo';

  @override
  String get map_manageRepeater => 'Upravljajte Ponovitve';

  @override
  String get map_manageServer => 'Upravljaj strežnik';

  @override
  String get map_tapToAdd => 'Pritisnite na vozlišča, da jih dodate poti.';

  @override
  String get map_runTrace => 'Zaženi sledenje poti';

  @override
  String get map_runTraceWithReturnPath => 'Vrni se nazaj po isti poti.';

  @override
  String get map_removeLast => 'Odstrani Zadnji';

  @override
  String get map_pathTraceCancelled => 'Spremljanje poti je prekinjeno.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Tapnite več vozlišč za dodajanje skokov, izberite, kako se sledenje vrne, nato tapnite Zaženi sledenje poti.';

  @override
  String get map_pathTraceModeRoundTrip => 'Povratna pot';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Sledenje gre skozi te skoke in se vrne po isti poti.';

  @override
  String get map_pathTraceModeAsEntered => 'Kot vneseno';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Sledenje sledi tem skokom natančno. Skoke nazaj k sebi dodajte sami.';

  @override
  String get map_pathTraceViewLast => 'Poglej zadnji rezultat';

  @override
  String get manualTrace_menuItem => 'Sledenje poti po zgoščenih vrednostih';

  @override
  String get manualTrace_inputLabel => 'Zgoščene vrednosti repetitorjev';

  @override
  String manualTrace_helper(String example) {
    return 'Primer: $example. Ločite z vejicami ali presledki.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Skoki ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Neznano vozlišče';

  @override
  String get manualTrace_enterHashes => 'Vnesite zgoščene vrednosti';

  @override
  String get manualTrace_run => 'Zaženi sledenje poti';

  @override
  String get manualTrace_notConnected =>
      'Za izvedbo sledenja se povežite z radiem';

  @override
  String get manualTrace_errorInvalidHex =>
      'Dovoljeni so samo šestnajstiški znaki (0-9, A-F)';

  @override
  String get manualTrace_errorOddLength =>
      'Vsaka zgoščena vrednost mora imeti sodo število šestnajstiških znakov, skladno z velikostjo skoka';

  @override
  String get manualTrace_errorMixedWidths =>
      'Vse zgoščene vrednosti morajo biti enake dolžine';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Zgoščene vrednosti morajo imeti 1, 2 ali 3 bajte (2, 4 ali 6 šestnajstiških znakov)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Pot je predolga (največ $max bajtov)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Preveč skokov za sledenje v eni zahtevi. Odstranite nekaj skokov ali izberite »Kot vneseno«.';

  @override
  String get mapCache_title =>
      'Omrezni predpomnilnik zemljeških zemljejevskih slik';

  @override
  String get mapCache_selectAreaFirst =>
      'Izberite območje za prvo predpomnilnik.';

  @override
  String get mapCache_noTilesToDownload =>
      'Nihče slik ne bo naložil za to območje.';

  @override
  String get mapCache_downloadTilesTitle => 'Naloži ploščice';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Naložiť $count plošč za uporabo v režimu brez povezave?';
  }

  @override
  String get mapCache_downloadAction => 'Naloži';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Pospešeno shranjeni $count plošč';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Shranjeni $downloaded ploščad ($failed neuspešno)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle =>
      'Ponovite arhiv za offline način';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Izbriši vse predpomnilnikovane kartografske ploščice?';

  @override
  String get mapCache_offlineCacheCleared =>
      'Omrezni predpomnik je bil izbrisal.';

  @override
  String get mapCache_noAreaSelected => 'Nizona označena površina';

  @override
  String get mapCache_cacheArea => 'Omanski prostor';

  @override
  String get mapCache_useCurrentView => 'Uporabi trenutni prikaz';

  @override
  String get mapCache_zoomRange => 'Občutek razpona';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Predvideni ploščadi: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Naloženo $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Naloži ploščice';

  @override
  String get mapCache_clearCacheButton => 'Ponoviti arhiv';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Poslovniški izniki: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Predpomnjene ploščice';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Povzetek predpomnjenih ploščic';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Množični prenosi za uporabo brez povezave so za vir $source onemogočeni.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Množični prenosi za uporabo brez povezave so za vir $source v tej konfiguraciji aplikacije onemogočeni.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Vir: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Predpomnjene ploščice za vir: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Predpomnjeno v izbranem območju/povečavi: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Približna velikost predpomnilnika: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'S $north, J $south, V $east, Z $west';
  }

  @override
  String get time_justNow => 'Takoj';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minut nazaj';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h nazaj';
  }

  @override
  String time_daysAgo(int days) {
    return '$days dni nazaj';
  }

  @override
  String get time_hour => 'ure';

  @override
  String get time_hours => 'ure';

  @override
  String get time_day => 'dan';

  @override
  String get time_days => 'dani';

  @override
  String get time_week => 'teden';

  @override
  String get time_weeks => 'tedne';

  @override
  String get time_month => 'mesec';

  @override
  String get time_months => 'mesi';

  @override
  String get time_minutes => 'minute';

  @override
  String get time_allTime => 'Vse časovno obdobje';

  @override
  String get dialog_disconnect => 'Odklopiti';

  @override
  String get dialog_disconnectConfirm =>
      'Ste prepričani, da želite se odklopiti s tega naprave?';

  @override
  String get login_repeaterLogin => 'Ponovni vnos';

  @override
  String get login_roomLogin => 'Vnos v sobo';

  @override
  String get login_password => 'Geslo';

  @override
  String get login_enterPassword => 'Vnesite geslo';

  @override
  String get login_showPassword => 'Prikaži geslo';

  @override
  String get login_hidePassword => 'Skrij geslo';

  @override
  String get login_savePassword => 'Shrani geslo';

  @override
  String get login_savePasswordSubtitle => 'Geslo bo shranjeno v tej napravi';

  @override
  String get login_repeaterDescription =>
      'Vnesite geslo za ponovljalnik, da dostopite do nastavitev in statusa.';

  @override
  String get login_roomDescription =>
      'Vnesite geslo v sobo za dostop do nastavitev in statusa.';

  @override
  String get login_advanced => 'Napredno';

  @override
  String get login_routing => 'Usmerjanje';

  @override
  String get login_routingMode => 'Navodilo za usmerjevalni način';

  @override
  String get login_autoUseSavedPath => 'Avto (uporabi shranjeno pot)';

  @override
  String get login_forceFloodMode => 'Vsili flood način';

  @override
  String get login_managePaths => 'Upravljajte Potniške Proti';

  @override
  String get login_login => 'Prijava';

  @override
  String login_attempt(int current, int max) {
    return 'Poskušajo $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Prijava je bila neuspešna: $error';
  }

  @override
  String get login_failedMessage =>
      'Prijava je bila neuspešna. Geslo je napačno ali pa je repetitor nedosegljiv.';

  @override
  String get common_reload => 'Ponovno naloži';

  @override
  String get common_clear => 'Ponoviti';

  @override
  String get common_reset => 'Ponastavi';

  @override
  String get common_clearSearch => 'Počisti iskanje';

  @override
  String get path_currentPathLabel => 'Trenutna pot';

  @override
  String get path_noRepeatersFound =>
      'Ne najdenih ponoviteljev ali strežnikov sob.';

  @override
  String get repeater_management => 'Upravljanje repetitorja';

  @override
  String get room_management => 'Upravljanje stremlišča';

  @override
  String get repeater_guest => 'Informacije o repetitorju';

  @override
  String get room_guest => 'Informacije o strežniku';

  @override
  String get repeater_managementTools => 'Orodja za upravljanje';

  @override
  String get repeater_guestTools => 'Orodja za goste';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GOST';

  @override
  String get repeater_status => 'Stanje';

  @override
  String get repeater_statusSubtitle =>
      'Poglej stanje, statistiko in sosede repetitorja';

  @override
  String get repeater_telemetry => 'Telemetrija';

  @override
  String get repeater_telemetrySubtitle =>
      'Poglej telemetrijo senzorjev in sistemsko statistiko';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Pošiljaj ukaze repetitorju';

  @override
  String get repeater_neighbors => 'Sosedi';

  @override
  String get repeater_neighborsSubtitle => 'Poglej sosede brez vmesnih skokov.';

  @override
  String get repeater_settings => 'Nastavitve';

  @override
  String get repeater_settingsSubtitle => 'Konfigurirajte parametre repetitora';

  @override
  String get repeater_clockSyncAfterLogin => 'Sinhronizacija ure po prijavi';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Privzeto sledi Repetitorjem in sobam v nastavitvah. Vklop in Izklop veljata samo za ta repetitor.';

  @override
  String get repeater_clockSyncDefault => 'Privzeto';

  @override
  String get repeater_clockSyncOn => 'Vklop';

  @override
  String get repeater_clockSyncOff => 'Izklop';

  @override
  String get repeater_statusTitle => 'Status repetitora';

  @override
  String get repeater_routingMode => 'Način usmerjanja';

  @override
  String get repeater_refresh => 'Osveži';

  @override
  String get repeater_statusRequestTimeout => 'Zahteva za stanje je potekla.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Napaka pri nalaganju stanja: $error';
  }

  @override
  String get repeater_systemInformation => 'Informacije o sistemu';

  @override
  String get repeater_battery => 'Baterija';

  @override
  String get repeater_clockAtLogin => 'Ure (pri prijavi)';

  @override
  String get repeater_uptime => 'Čas delovanja';

  @override
  String get repeater_queueLength => 'Dolžina čakalne vrste';

  @override
  String get repeater_debugFlags => 'Zastavice za razhroščevanje';

  @override
  String get repeater_radioStatistics => 'Statistika radia';

  @override
  String get repeater_lastRssi => 'Zadnji RSSI';

  @override
  String get repeater_lastSnr => 'Zadnji SNR';

  @override
  String get repeater_noiseFloor => 'Raven šuma';

  @override
  String get repeater_txAirtime => 'Čas oddajanja TX';

  @override
  String get repeater_rxAirtime => 'Čas sprejemanja RX';

  @override
  String get repeater_chanUtil => 'Uporaba kanala';

  @override
  String get repeater_packetStatistics => 'Statistika paketa';

  @override
  String get repeater_sent => 'Poslano';

  @override
  String get repeater_received => 'Prejeto';

  @override
  String get repeater_duplicates => 'Duplikati';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days dni ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Skupno: $total, Flood: $flood, Neposredno: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Skupno: $total, Flood: $flood, Neposredno: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Neposredni: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Skupno: $total';
  }

  @override
  String get repeater_settingsTitle => 'Nastavitve repetitora';

  @override
  String get repeater_basicSettings => 'Osnovne nastavitve';

  @override
  String get repeater_repeaterName => 'Ime repetitorja';

  @override
  String get repeater_repeaterNameHelper => 'Prikazno ime tega repetitorja';

  @override
  String get repeater_adminPassword => 'Admin geslo';

  @override
  String get repeater_adminPasswordHelper => 'Geslo za poln dostop';

  @override
  String get repeater_guestPassword => 'Geslo za goste';

  @override
  String get repeater_guestPasswordHelper => 'Geslo za dostop samo za branje';

  @override
  String get repeater_radioSettings => 'Nastavitve radia';

  @override
  String get repeater_frequencyMhz => 'Frekvenca (MHz)';

  @override
  String get repeater_frequencyHelper => '300–2500 MHz';

  @override
  String get repeater_txPower => 'Moč TX';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Pasovna širina';

  @override
  String get repeater_spreadingFactor => 'Razširitveni faktor';

  @override
  String get repeater_codingRate => 'Kodirna hitrost';

  @override
  String get repeater_locationSettings => 'Nastavitve lokacije';

  @override
  String get repeater_latitude => 'Zemljepisna širina';

  @override
  String get repeater_latitudeHelper => 'Decimalne stopinje (npr. 37.7749)';

  @override
  String get repeater_longitude => 'Zemljepisna dolžina';

  @override
  String get repeater_longitudeHelper => 'Decimalne stopinje (npr. -122.4194)';

  @override
  String get repeater_features => 'Funkcije';

  @override
  String get repeater_packetForwarding => 'Posredovanje paketov';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Omogoči repetitorju posredovanje paketov';

  @override
  String get repeater_guestAccess => 'Dostop za goste';

  @override
  String get repeater_guestAccessSubtitle =>
      'Dovoli dostop za goste samo za branje';

  @override
  String get repeater_privacyMode => 'Način zasebnosti';

  @override
  String get repeater_privacyModeSubtitle => 'Skrij ime/lokacijo v oglasih';

  @override
  String get repeater_advertisementSettings => 'Nastavitve oglasov';

  @override
  String get repeater_localAdvertInterval => 'Interval lokalnih oglasov';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minut';
  }

  @override
  String get repeater_floodAdvertInterval => 'Interval flood oglasov';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours ur';
  }

  @override
  String get repeater_encryptedAdvertInterval => 'Interval šifriranih oglasov';

  @override
  String get repeater_dangerZone => 'Nevarno območje';

  @override
  String get repeater_rebootRepeater => 'Znova zaženi repetitor';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Znova zaženi napravo repetitorja';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Ali res želite znova zagnati ta repetitor?';

  @override
  String get repeater_regenerateIdentityKey =>
      'Ponovno ustvari ključ identitete';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Ustvari nov par javnega/zasebnega ključa';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'To bo ustvarilo novo identiteto repetitorja. Nadaljujem?';

  @override
  String get repeater_eraseFileSystem => 'Izbriši datotečni sistem';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formatiraj datotečni sistem repetitorja';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'OPOZORILO: To bo izbrisalo vse podatke v repetitorju. Tega ni mogoče razveljaviti!';

  @override
  String get repeater_eraseSerialOnly =>
      'Brisanje je na voljo samo preko serijske konzole.';

  @override
  String repeater_commandSent(String command) {
    return 'Navodilo poslano: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Napaka pri pošiljanju ukaza: $error';
  }

  @override
  String get repeater_confirm => 'Potrdi';

  @override
  String get repeater_settingsSaved => 'Nastavitve so shranjene uspešno.';

  @override
  String get repeater_rxGain => 'Povečano ojačanje RX';

  @override
  String get repeater_rxGainHelper =>
      'Večja občutljivost, večja poraba toka (samo SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Več potrdil';

  @override
  String get repeater_multiAcksSubtitle =>
      'Potrdi sporočila prek več poti za boljšo dostavo';

  @override
  String get repeater_networkHealth => 'Zdravje omrežja';

  @override
  String get repeater_loopDetect => 'Zaznavanje zank';

  @override
  String get repeater_loopDetectHelper =>
      'Zavrzi flood pakete, ki so videti kot zanke v usmerjanju.';

  @override
  String get repeater_loopDetectOff => 'Izklopljeno';

  @override
  String get repeater_loopDetectMinimal => 'Minimalno';

  @override
  String get repeater_loopDetectModerate => 'Zmerno';

  @override
  String get repeater_loopDetectStrict => 'Strogo';

  @override
  String get repeater_dutyCycle => 'Ciklus delovanja';

  @override
  String get repeater_dutyCycleHelper => 'Najvišji odstotek časa oddajanja.';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent %';
  }

  @override
  String get repeater_ownerInfo => 'Informacije o operaterju';

  @override
  String get repeater_ownerInfoHelper => 'Javni podatki o tem repetitorju';

  @override
  String get repeater_floodMax => 'Največ skokov flood';

  @override
  String get repeater_floodMaxHelper =>
      'Največje število skokov, ki jih lahko prepotuje flood paket (0-64)';

  @override
  String get repeater_advancedSettings => 'Napredno';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Gumbi za nastavljanje za izkušene uporabnike';

  @override
  String get repeater_pathHashMode => 'Velikost zgoščene vrednosti ID-ja';

  @override
  String get repeater_pathHashModeHelper =>
      'Velikost ID-ja tega repetitorja v poteh oglasov, ki jih pošilja: 1 bajt (256 ID-jev, do 64 skokov), 2 bajta (65 tisoč ID-jev, do 32 skokov), 3 bajti (16 milijonov ID-jev, do 21 skokov). Ne vpliva na posredovanje; repetitorji v1.14+ posredujejo vse velikosti, starejša vdelana programska oprema pa zavrže pakete z 2- ali 3-bajtnimi ID-ji.';

  @override
  String get repeater_keySettings => 'Zamenjaj ključe identitete';

  @override
  String get repeater_keySettingsSubtitle =>
      'Zamenjaj javni/zasebni par ključev';

  @override
  String get repeater_prvKey => 'Zasebni ključ';

  @override
  String get repeater_prvKeyHelper =>
      'Nov zasebni ključ repetitorja, 128-mestni šestnajstiški niz.';

  @override
  String get repeater_generatePrvKey => 'Ustvari naključni par ključev';

  @override
  String get repeater_stopGeneratingPrvKey => 'Prekini iskanje para ključev';

  @override
  String get repeater_pubKey => 'Javni ključ';

  @override
  String get repeater_pubKeyHelper =>
      'To je javni ključ, ki pripada ustvarjenemu zasebnemu ključu. Nastavite ga ne morete neposredno.';

  @override
  String get repeater_pubKeyPrefix => 'Želena predpona';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Poišči javni ključ, ki se začne s temi šestnajstiškimi števkami. Pričakovano število poskusov: $tries.';
  }

  @override
  String get repeater_txDelay => 'Flood TX zakasnitev';

  @override
  String get repeater_txDelayHelper =>
      'Razmik med ponovnimi oddajami flood prometa kot množitelj časa oddajanja paketa (0-2, privzeto 0,5). Višje = manj trkov, a počasnejša dostava.';

  @override
  String get repeater_directTxDelay => 'Neposredna TX zakasnitev';

  @override
  String get repeater_directTxDelayHelper =>
      'Razmik med ponovnimi oddajami neposrednega (ne-flood) prometa kot množitelj časa oddajanja paketa (0-2, privzeto 0,3).';

  @override
  String get repeater_intThresh => 'Prag motenj';

  @override
  String get repeater_intThreshHelper =>
      'Prag, posredovan kalibraciji ravni šuma radia, da zavrne motnje nad to ravnjo. 0 izklopi – povečajte le, če v hrupnem pasu opazite napake RX.';

  @override
  String get repeater_agcResetInterval => 'Interval ponovne kalibracije AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Kako pogosto naj se ponastavi samodejni nadzor ojačenja radia, da si opomore iz zataknjenega stanja ojačenja. V sekundah, zaokroženo navzdol na večkratnik števila 4. 0 izklopi redne ponastavitve.';

  @override
  String get repeater_actionsTitle => 'Dejanja';

  @override
  String get repeater_sendAdvert => 'Pošlji flood oglas';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Razpošlji flood oglas preko omrežja.';

  @override
  String get repeater_sendAdvertZeroHop => 'Pošlji zero-hop oglas';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Razpošlji oglas z enim skokom (brez posrednikov)';

  @override
  String get repeater_clockSync => 'Sinhroniziraj uro zdaj';

  @override
  String get repeater_clockSyncSubtitle => 'Prenesi čas telefona v repetitor';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action je uspel';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action ni uspelo: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Nastavitve shranjene – za uveljavitev znova zaženite repetitor';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Nekatere nastavitve niso uspele: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Napaka pri shranjevanju nastavitev: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Osveži nastavitve radia';

  @override
  String get repeater_refreshPrivacyMode => 'Osveži način zasebnosti';

  @override
  String get repeater_refreshAll => 'Osveži vse';

  @override
  String get repeater_settingsNotLoaded =>
      'Nastavitve še niso naložene s tega repetitorja.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Nekaterih nastavitev ni bilo mogoče naložiti. Za poskus uporabite gumbe za osvežitev.';

  @override
  String repeater_refreshed(String label) {
    return '$label osveženo';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Napaka pri osveževanju $label';
  }

  @override
  String get repeater_cliTitle => 'CLI repetitorja';

  @override
  String get repeater_debugNextCommand => 'Razhrošči naslednji ukaz';

  @override
  String get repeater_commandHelp => 'Pomoč za ukaze';

  @override
  String get repeater_clearHistory => 'Počisti zgodovino';

  @override
  String get repeater_noCommandsSent => 'Noben ukaz še ni poslan.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Vnesite ukaz spodaj ali uporabite hitre ukaze';

  @override
  String get repeater_enterCommandHint => 'Vnesite ukaz...';

  @override
  String get repeater_previousCommand => 'Prejšnji ukaz';

  @override
  String get repeater_nextCommand => 'Naslednji ukaz';

  @override
  String get repeater_enterCommandFirst => 'Najprej vnesite ukaz';

  @override
  String get repeater_cliCommandFrameTitle => 'Okno ukazne vrstice';

  @override
  String repeater_cliCommandError(String error) {
    return 'Napaka: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Pridobi ime';

  @override
  String get repeater_cliQuickGetRadio => 'Pridobi radio';

  @override
  String get repeater_cliQuickGetTx => 'Pridobi TX';

  @override
  String get repeater_cliQuickNeighbors => 'Sosedi';

  @override
  String get repeater_cliQuickVersion => 'Različica';

  @override
  String get repeater_cliQuickAdvertise => 'Oglasite';

  @override
  String get repeater_cliQuickClock => 'Ura';

  @override
  String get repeater_cliQuickClockSync => 'Usklajevanje ure';

  @override
  String get repeater_cliQuickDiscovery => 'Odkrijte sosede';

  @override
  String get repeater_cliHelpAdvert => 'Pošlje paket oglasov';

  @override
  String get repeater_cliHelpReboot =>
      'Znova zažene napravo. (opomba: verjetno boste dobili \'Timeout\', kar je normalno)';

  @override
  String get repeater_cliHelpClock => 'Prikaže trenutno uro po uri naprave.';

  @override
  String get repeater_cliHelpPassword =>
      'Nastavi novo administratorsko geslo za napravo.';

  @override
  String get repeater_cliHelpVersion =>
      'Prikaže različico naprave in datum izdelave vdelane programske opreme.';

  @override
  String get repeater_cliHelpClearStats =>
      'Ponastavi različne statistične števke na nič.';

  @override
  String get repeater_cliHelpSetAf =>
      'Nastavi faktor časa oddajanja (air-time factor).';

  @override
  String get repeater_cliHelpSetTx =>
      'Nastavi moč oddajanja LoRa v dBm. (za uveljavitev znova zaženite)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Omogoči ali onemogoči vlogo repetitorja za to vozlišče.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Strežnik sobe) Če je \'on\', bo prijava s praznim geslom dovoljena, vendar ne bo mogoče objavljati v sobo. (samo branje)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Nastavi največje število skokov za vhodni flood paket (če je >= maks, paket ni posredovan)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Nastavi Prag Interferencij (v dB). Privzeto je 14. Nastavi na 0 za onemogočitev zaznavanja interferenc kanalov.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Nastavi interval za ponastavitev samodejnega nadzora ojačenja (AGC). Nastavi na 0 za onemogočanje.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Omogoči ali onemogoči funkcijo »dvojnih potrdil«.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Nastavi časovni interval v minutah za pošiljanje lokalnega (zero-hop) oglasnega paketa. Nastavi na 0 za onemogočanje.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Nastavi časovni interval v urah za pošiljanje flood oglasnega paketa. Nastavi na 0 za onemogočanje.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Nastavi/posodobi geslo za goste. (pri repetitorjih lahko prijave gostov pošljejo zahtevo \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Nastavi ime oglasnika.';

  @override
  String get repeater_cliHelpSetLat =>
      'Nastavi zemljepisno širino oglasa na zemljevidu. (decimalne stopinje)';

  @override
  String get repeater_cliHelpSetLon =>
      'Nastavi zemljepisno dolžino oglasa na zemljevidu. (decimalne stopinje)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Nastavi povsem nove radijske parametre in jih shrani v nastavitve. Za uveljavitev je potreben ukaz \"reboot\".';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Nastavi (eksperimentalno) osnovo (za učinek mora biti > 1) za rahlo zakasnitev prejetih paketov glede na moč signala/oceno. Nastavi na 0 za onemogočanje.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Nastavi faktor, ki se pomnoži s časom oddajanja paketa v flood načinu in z naključnim sistemom rež, da se zakasni njegovo posredovanje. (za zmanjšanje verjetnosti trkov)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Enako kot txdelay, vendar za naključno zakasnitev posredovanja paketov v neposrednem načinu.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Omogoči/onemogoči most.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Nastavi zamik pred ponovnim poslanjem paketov.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Izberi, ali bo most ponovno oddajal prejete ali oddane pakete.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Nastavi hitrost serijske povezave za mostove rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Nastavi skrivnost mostu za mostove ESP-NOW.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Nastavi lasten faktor za prilagoditev sporočene napetosti baterije (podprto samo na izbranih ploščah).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Nastavi začasne radijske parametre za podano število minut, nato se vrne na prvotne radijske parametre. (NE shrani v nastavitve).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Spremeni ACL. Odstrani ujemajoči se vnos (po predponi pubkey), če je \"permissions\" nič. Doda nov vnos, če je pubkey-hex polne dolžine in trenutno ni v ACL. Posodobi vnos z ujemanjem predpone pubkey. Biti dovoljenj se razlikujejo glede na vlogo vdelane programske opreme, nižja 2 bita pa sta: 0 (gost), 1 (samo branje), 2 (branje in pisanje), 3 (skrbnik)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Prikaže vrsto mostu: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Začne beleženje paketov v datotečni sistem.';

  @override
  String get repeater_cliHelpLogStop =>
      'Ustavi beleženje paketov v datotečni sistem.';

  @override
  String get repeater_cliHelpLogErase =>
      'Izbriše zapise paketov iz datotečnega sistema.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Prikaže seznam drugih repetitorjev, slišanih prek zero-hop oglasov. Vsaka vrstica je id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Odstrani prvi ujemajoči se vnos (po predponi pubkey (hex)) s seznama sosedov.';

  @override
  String get repeater_cliHelpRegion =>
      '(samo serijsko) Prikaže vse določene regije in trenutna dovoljenja za flood.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'OPOMBA: to je poseben klic z več ukazi. Vsak naslednji ukaz je ime regije (zamaknjeno s presledki za prikaz nadrejene hierarhije, vsaj z enim presledkom). Konča se s pošiljanjem prazne vrstice/ukaza.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Poišče regijo s podano predpono imena (ali \"*\" za globalni obseg). Odgovori z \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Doda ali posodobi definicijo regije s podanim imenom.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Izbriše definicijo regije s podanim imenom. (mora se popolnoma ujemati in ne sme imeti podregij)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Nastavi dovoljenje \'F\'lood za podano regijo. (\'*\' za globalni/stari obseg)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Odstrani dovoljenje \'F\'lood za podano regijo. (OPOMBA: na tej stopnji tega NI priporočljivo uporabljati na globalnem/starem obsegu!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Odgovori s trenutno \'domačo\' regijo. (Opomba: še se ne uporablja, rezervirano za prihodnost)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Nastavi \'domačo\' regijo.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Shrani seznam/zemljevid regij v pomnilnik.';

  @override
  String get repeater_cliHelpGps =>
      'Prikaže stanje GPS. Ko je GPS izklopljen, odgovori samo z off, ko je vklopljen, odgovori z on, stanjem, fix in številom satelitov';

  @override
  String get repeater_cliHelpGpsOnOff => 'Preklopi stanje napajanja GPS.';

  @override
  String get repeater_cliHelpGpsSync => 'Sinhronizira čas vozlišča z uro GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Nastavi položaj vozlišča na koordinate GPS in shrani nastavitve.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Prikaže konfiguracijo oglaševanja lokacije vozlišča:\n- none: ne vključi lokacije v oglase\n- share: deli lokacijo GPS (iz SensorManager)\n- prefs: oglašuj lokacijo, shranjeno v nastavitvah';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Nastavi konfiguracijo oglaševanja lokacije.';

  @override
  String get repeater_commandsListTitle => 'Seznam ukazov';

  @override
  String get repeater_commandsListNote =>
      'Opomba: za različne ukaze \"nastavi ...\" obstaja tudi ukaz \"dobi ...\".';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Neveljavna frekvenca (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 do 30 dBm';

  @override
  String get repeater_recvErrors => 'Napake sprejema';

  @override
  String get room_postsStored => 'Objave';

  @override
  String get room_postsPushed => 'Poslane objave';

  @override
  String get repeater_cliRegionLoadActive =>
      'Način nalaganja regij: pošljite eno ime regije na vrstico, zamaknjeno s presledki pod nadrejeno regijo (dodajte F za imenom, da dovolite flood). Vrstice ne prejmejo odgovora. Pošljite prazno vrstico za konec, nato pa \"region save\", da shranite rezultat.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Vrstica regije ali prazna vrstica za konec';

  @override
  String get repeater_cliRegionLoadEnd => '(konec nalaganja regij)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definira verigo regij z enim ukazom: vsako ime se doda pod prejšnje; \"name,parent\" doda ime in nato nadaljuje pod navedeno nadrejeno regijo. Odgovori s seznamom regij.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Nastavi največje število skokov za posredovanje flood paketov brez določenega regijskega obsega (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Nastavi največje število skokov za posredovanje flood oglasov (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Prikaže največje število skokov za flood pakete brez določenega regijskega obsega.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Prikaže največje število skokov za flood oglase.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Preklopi RX ojačanje (LNA) LoRa front-end modula. Plošče brez njega odgovorijo z \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Preklopi TX ojačanje (PA) LoRa front-end modula. Plošče brez njega odgovorijo z \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Prikaže, ali je RX ojačanje LoRa front-end modula vklopljeno.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Prikaže, ali je TX ojačanje LoRa front-end modula vklopljeno.';

  @override
  String get repeater_bridgeNote =>
      'Na voljo samo v vdelani programski opremi, zgrajeni z mostom (RS232 ali ESP-NOW).';

  @override
  String get repeater_general => 'Splošno';

  @override
  String get repeater_settingsCategory => 'Nastavitve';

  @override
  String get repeater_bridge => 'Most';

  @override
  String get repeater_logging => 'Beleženje';

  @override
  String get repeater_neighborsRepeaterOnly => 'Sosedi (le za repetitorje)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Upravljanje regij (zgolj za repetitorje)';

  @override
  String get repeater_regionNote =>
      'Ukazi za regije so bili uvedeni za upravljanje definicij in dovoljenj regij.';

  @override
  String get repeater_gpsManagement => 'Upravljanje GPS';

  @override
  String get repeater_gpsNote =>
      'Ukaz gps je bil uveden za upravljanje tem, povezanih z lokacijo.';

  @override
  String get repeater_getCategory => 'Pridobi vrednosti';

  @override
  String get repeater_powerMgmt => 'Upravljanje z energijo';

  @override
  String get repeater_sensors => 'Senzori';

  @override
  String get repeater_cliHelpPowerOff =>
      'Izklopi napravo. (odgovor ni pričakovan)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Ponastavi uro na znano epoho in znova zažene napravo.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Pošlje oglas, ki doseže samo neposredne sosede (brez posredovanja).';

  @override
  String get repeater_cliHelpStartOta =>
      'Zažene posodobitev vdelane programske opreme po zraku (OTA) na podprtih ploščah.';

  @override
  String get repeater_cliHelpTime =>
      'Nastavi uro naprave na podano število sekund Unix epohe. Ure ni mogoče premakniti nazaj.';

  @override
  String get repeater_cliHelpBoard =>
      'Prikaže proizvajalca plošče / identifikator strojne opreme.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Pošlje zahtevo za odkrivanje vozlišč bližnjim sosedom. (samo za repetitorje)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Prikaže, ali je vklopljen način varčevanja z energijo.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Omogoča ali onemogoča način varčevanja z energijo (če je podprt).';

  @override
  String get repeater_cliHelpErase =>
      '(Samo serijsko) Formatira datotečni sistem naprave. Izbriše vse nastavitve in stike.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Nastavi največji dovoljeni delovni cikel oddajanja v odstotkih (1-100). Interno prilagodi faktor časa oddajanja.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Zamenja zasebni ključ identitete naprave. Za uveljavitev je potreben ponovni zagon. Ustvari nov javni ključ.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Samo SX126x) Vklopi/izklopi povečano ojačanje RX za boljšo občutljivost ob večji porabi toka.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Nastavi niz s kontaktnimi podatki lastnika, vključen v oglase. Za nove vrstice uporabite \'|\'.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Nastavi velikost ID-ja vozlišča v oglasih tega repetitorja: 0 = 1 bajt (do 64 skokov), 1 = 2 bajta (do 32 skokov), 2 = 3 bajti (do 21 skokov).';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Nastavi občutljivost zaznavanja zank v usmerjanju: off, minimal, moderate ali strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Samo serijsko) Hitro nastavi samo frekvenco. Potreben je ponovni zagon. Za vse radijske parametre raje uporabite \"set radio\".';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Samo za most ESPNow) Nastavlja kanal WiFi-ja (1-14), ki ga uporablja most.';

  @override
  String get repeater_cliHelpGetName => 'Prikaže nastavljeno ime vozlišča.';

  @override
  String get repeater_cliHelpGetRole =>
      'Prikaže vlogo vdelane programske opreme (repetitor, strežnik sobe itd.).';

  @override
  String get repeater_cliHelpGetPublicKey => 'Prikazuje javni ključ naprave.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Samo za serijske naprave) Prikazuje zasebni ključ naprave. Sprejemajte ga kot skrivno informacijo.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Prikaže, ali je posredovanje paketov (vloga repetitorja) vklopljeno ali izklopljeno.';

  @override
  String get repeater_cliHelpGetTx => 'Prikazuje trenutno moč TX v dBm.';

  @override
  String get repeater_cliHelpGetFreq => 'Prikaže nastavljeno frekvenco v MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Prikaže vse radijske parametre: frekvenco, pasovno širino, spreading factor, coding rate.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Samo SX126x) Prikaže stanje povečanega ojačanja RX.';

  @override
  String get repeater_cliHelpGetAf => 'Prikaže trenutni faktor časa oddajanja.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Prikaže trenutni dovoljeni delovni cikel v odstotkih.';

  @override
  String get repeater_cliHelpGetIntThresh => 'Prikaže prag motenj kanala v dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Prikazuje interval ponovne kalibracije AGC v sekundah.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Prikaže, ali je način dvojnih potrdil vklopljen (1) ali izklopljen (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Prikaže, ali je dostop za goste samo za branje dovoljen.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Prikaže interval lokalnih oglasov v minutah.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Prikaže interval flood oglasov v urah.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Prikaže nastavljeno geslo za goste.';

  @override
  String get repeater_cliHelpGetLat =>
      'Prikaže nastavljeno zemljepisno širino.';

  @override
  String get repeater_cliHelpGetLon =>
      'Prikaže nastavljeno zemljepisno dolžino.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Prikaže osnovno vrednost rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Prikaže faktor txdelay v flood načinu.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Prikaže faktor txdelay v neposrednem načinu.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Prikaže največje število skokov za flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Prikazuje niz z informacijami o lastniku.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Prikaže velikost ID-ja vozlišča, uporabljeno v oglasih (0 = 1 bajt, 1 = 2 bajta, 2 = 3 bajti).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Prikaže občutljivost zaznavanja zank.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Samo serijsko) Našteje vnose za nadzor dostopa na repetitorju.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Pokaže, ali je most omogočen.';

  @override
  String get repeater_cliHelpGetBridgeDelay => 'Prikaže zamik mostu v ms.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Prikaže, ali most beleži pakete RX ali TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Samo most RS232) Prikaže hitrost prenosa (baud) mostu.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Samo za most ESPNow) Prikazuje kanal WiFi mosta.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Samo za most ESPNow) Prikazuje tajno, ki jo deli most.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Samo NRF52) Prikaže različico zagonskega nalagalnika.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Prikazuje pomnoževalnik ADC (skaliranje napetosti baterije).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Sporoči, ali plošča podpira upravljanje porabe energije.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Prikaže trenutni vir napajanja: zunanji ali baterija.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Prikaže najnovejša razloga za ponastavitev in izklop.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Prikazuje napetost baterije v mV ob zagonu.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Prebere nastavitev po meri za senzor glede na ključ.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Zapiše nastavitev po meri za senzor.';

  @override
  String get repeater_cliHelpSensorList =>
      'Našteje vse nastavitve senzorjev po meri, s paginacijo od neobveznega začetnega indeksa.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Prikaže trenutni privzeti obseg regije.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Nastavi privzeti obseg regije. Za izbris uporabite \"<null>\".';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Navaja regije, ki dovoljujejo flood promet.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Navaja regije, ki preprečujejo flood promet.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Samo serijsko) Prikaže statistiko na ravni paketov.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Samo serijsko) Prikaže statistiko radia.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Samo serijsko) Prikaže statistiko jedra vdelane programske opreme.';

  @override
  String get telemetry_receivedData => 'Prejeto Telemetrično podatke';

  @override
  String get telemetry_requestTimeout => 'Zahtev telemetrije je iztekla.';

  @override
  String get telemetry_noData => 'Niso na voljo podatki o telemetriji.';

  @override
  String get telemetryProfile_title => 'Oznake telemetrije';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Oznake: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Vdelana programska oprema: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'Vdelana programska oprema še ni prebrana. Prebere se po prijavi skrbnika.';

  @override
  String get telemetryProfile_automatic => 'Samodejno';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Ustreza tej programski opremi: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Noben profil ne ustreza tej programski opremi';

  @override
  String get telemetryProfile_none => 'Brez';

  @override
  String get telemetryProfile_noneSubtitle => 'Navadne oznake kanalov';

  @override
  String get telemetryProfile_empty =>
      'Profilov oznak še ni: Odpri datoteko ali Prilepi JSON';

  @override
  String get telemetryProfile_importFile => 'Odpri datoteko';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Uvoz ni uspel: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Shrani datoteko';

  @override
  String telemetryProfile_saved(String file) {
    return 'Shranjeno: $file';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Shranjevanje ni uspelo: $error';
  }

  @override
  String get telemetryProfile_import => 'Prilepi JSON';

  @override
  String get telemetryProfile_importHint =>
      'Prilepite profil oznak telemetrije (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return 'Uvoženo: $name';
  }

  @override
  String get telemetryProfile_export => 'Kopiraj JSON';

  @override
  String telemetryProfile_exported(String name) {
    return '$name: kopirano kot JSON';
  }

  @override
  String get telemetryProfile_importedTag => 'Uvožen';

  @override
  String get telemetryProfile_remove => 'Odstrani uvoženi profil';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (senzor je poslal $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Baterija';

  @override
  String get telemetry_voltageLabel => 'Napetost';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU Temperatura';

  @override
  String get telemetry_temperatureLabel => 'Temperatura';

  @override
  String get telemetry_currentLabel => 'Trenutno';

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
  String get telemetry_digitalInputLabel => 'Digitalni vhod';

  @override
  String get telemetry_digitalOutputLabel => 'Digitalni izhod';

  @override
  String get telemetry_analogInputLabel => 'Analogni vhod';

  @override
  String get telemetry_analogOutputLabel => 'Analogni izhod';

  @override
  String get telemetry_genericLabel => 'Splošni senzor';

  @override
  String get telemetry_luminosityLabel => 'Osvetljenost';

  @override
  String get telemetry_presenceLabel => 'Prisotnost';

  @override
  String get telemetry_humidityLabel => 'Vlažnost';

  @override
  String get telemetry_accelerometerLabel => 'Merilnik pospeška';

  @override
  String get telemetry_pressureLabel => 'Tlak';

  @override
  String get telemetry_altitudeLabel => 'Nadmorska višina';

  @override
  String get telemetry_frequencyLabel => 'Frekvenca';

  @override
  String get telemetry_percentageLabel => 'Odstotek';

  @override
  String get telemetry_concentrationLabel => 'Koncentracija';

  @override
  String get telemetry_powerLabel => 'Moč';

  @override
  String get telemetry_distanceLabel => 'Razdalja';

  @override
  String get telemetry_energyLabel => 'Energija';

  @override
  String get telemetry_directionLabel => 'Smer';

  @override
  String get telemetry_timeLabel => 'Čas';

  @override
  String get telemetry_gyrometerLabel => 'Žiroskop';

  @override
  String get telemetry_colourLabel => 'Barva';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Stikalo';

  @override
  String get telemetry_polylineLabel => 'Polilinija';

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
  String get telemetry_error => 'Podatkov ni bilo mogoče pridobiti';

  @override
  String get neighbors_receivedData => 'Prejeto podatke o sosedih';

  @override
  String get neighbors_requestTimedOut =>
      'Sosedi zahtevajo izklop po dogovoru.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Napaka pri obnašanju sosedov: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Ponovitve Sosedi';

  @override
  String get neighbors_noData => 'Niso na voljo podatki o sosedih.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Nepoznano $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Udeleženec je prejel sporočilo $time nazaj.';
  }

  @override
  String get neighbors_tabList => 'Seznam';

  @override
  String get neighbors_tabMap => 'Zemljevid';

  @override
  String get neighbors_discoverTooltip => 'Pošlji zahtevo za odkrivanje';

  @override
  String get neighbors_discoverySent =>
      'Zahteva za odkrivanje je poslana ponovitelju.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Odkrivanje ni uspelo: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Izbriši vse sosede';

  @override
  String get neighbors_eraseConfirm =>
      'S tem odstranite vse sosede iz ponovitelja. Znova se bodo pojavili, ko bodo zaznana njihova oglašanja.';

  @override
  String get neighbors_erased => 'Vsi sosedje so izbrisani.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Sosedov ni bilo mogoče izbrisati: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return 'Prenesenih $fetched od $total';
  }

  @override
  String get neighbors_retryRemaining => 'Ponovi preostale';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Noben sosed nima lokacije za prikaz na zemljevidu.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return 'Sosedje brez lokacije ($count) so skriti.';
  }

  @override
  String get channelPath_title => 'Pot do paketa';

  @override
  String get channelPath_viewMap => 'Prikaži zemljeznico';

  @override
  String get channelPath_otherObservedPaths => 'Drugi opazovani poti';

  @override
  String get channelPath_repeaterHops => 'Skoki ponovitelja';

  @override
  String get channelPath_noHopDetails =>
      'Podrobnosti o paketu za dostavo niso navedene.';

  @override
  String get channelPath_tooLongForRoute =>
      'To sporočilo je bilo predolgo, da bi radio lahko sporočil njegovo pot.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Nalaganje lokacij ponovitelnikov s spletnega zemljevida ...';

  @override
  String get channelPath_messageDetails => 'Podrobnosti sporočila';

  @override
  String get channelPath_senderLabel => 'Pošiljatelj';

  @override
  String get channelPath_timeLabel => 'Ura';

  @override
  String get channelPath_repeatsLabel => 'Ponovitve';

  @override
  String channelPath_pathLabel(int index) {
    return 'Pot $index';
  }

  @override
  String get channelPath_observedLabel => 'Opazovani';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Opazovana pot $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Nihče ni določil lokacije.';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Neznano';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Neposredni';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 iz $total skokov';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed iz $total skokov';
  }

  @override
  String get channelPath_mapTitle => 'Potni zemljevid';

  @override
  String get channelPath_noRepeaterLocations =>
      'Ni na voljo nobenih lokacij za ponovitelja za to pot.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Pot $index (Glavni)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Pot';

  @override
  String get channelPath_observedPathHeader => 'Opazovana pot';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Za ta paket ni podrobnosti o skokih.';

  @override
  String get channelPath_unknownRepeater => 'Nepoznati ponovitelj';

  @override
  String get community_title => 'Skupnost';

  @override
  String get community_create => 'Ustvari skupnost';

  @override
  String get community_createDesc =>
      'Ustvari novo skupnost in jo deli preko QR kode.';

  @override
  String get community_join => 'Pridružiti se';

  @override
  String get community_joinTitle => 'Pridružite se skupnosti';

  @override
  String community_joinConfirmation(String name) {
    return 'Želiš se pridružiti skupnosti \"$name\"?';
  }

  @override
  String get community_scanQr => 'Skeniraj QR kode skupnosti';

  @override
  String get community_scanInstructions =>
      'Nasmerite kamero s skupnostnim QR kodom.';

  @override
  String get community_showQr => 'Pokaži QR kodo';

  @override
  String get community_publicChannel => 'Skupnostna javna';

  @override
  String get community_hashtagChannel => 'Skupnostni hashtag';

  @override
  String get community_name => 'Komunitarne ime';

  @override
  String get community_enterName => 'Vnesite ime skupnosti';

  @override
  String community_created(String name) {
    return 'Skupnost \"$name\" je bila ustvarila.';
  }

  @override
  String community_joined(String name) {
    return 'Prilojen k skupnosti \"$name\"';
  }

  @override
  String get community_qrTitle => 'Delite skupnost';

  @override
  String community_qrInstructions(String name) {
    return 'Skenirajte to QR kodo za vključitev $name.';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Hashtag kanali skupnosti so dostopni samo članom skupnosti';

  @override
  String get community_invalidQrCode => 'Neveljaven QR koden skupnosti';

  @override
  String get community_alreadyMember => 'Že član';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Kljub temu ste že član/ka $name.';
  }

  @override
  String get community_addPublicChannel => 'Dodaj Objavni Kanal Komunitarja';

  @override
  String get community_addPublicChannelHint =>
      'Samodejno dodaj javni kanal za to skupnost.';

  @override
  String get community_noCommunities => 'Še nobena skupnost se ni pridružila.';

  @override
  String get community_scanOrCreate =>
      'Skeniraj QR kodo ali ustvari skupnost za začetek.';

  @override
  String get community_manageCommunities => 'Upravljanje skupnosti';

  @override
  String get community_delete => 'Opusti skupnost';

  @override
  String community_deleteConfirm(String name) {
    return 'Zapusti \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'To bo izbrisalo tudi $count kanal/kanalov in njihova sporočila.';
  }

  @override
  String community_deleted(String name) {
    return 'Zapustil skupnost \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Ponovno ustvari geslo';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Preberite novo tajno geslo za \"$name\"? Vsi članici morajo prebrati novo QR kodo, da lahko nadaljujejo s komunikacijo.';
  }

  @override
  String get community_regenerate => 'Preberi znova';

  @override
  String community_secretRegenerated(String name) {
    return 'Geslo za \"$name\" ponovno ustvarjeno';
  }

  @override
  String get community_updateSecret => 'Ažuriraj ključ';

  @override
  String community_secretUpdated(String name) {
    return 'Skrivnostno spremembo za \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Skeniraj novo QR kodo za posodabljanje ključa za $name';
  }

  @override
  String get community_addHashtagChannel => 'Dodaj hashtag kanal';

  @override
  String get community_addHashtagChannelDesc =>
      'Dodajte hashtag kanal za to skupnost.';

  @override
  String get community_selectCommunity => 'Izberi skupnost';

  @override
  String get community_regularHashtag => 'Oznaka s hashtagom';

  @override
  String get community_regularHashtagDesc =>
      'javna oznaka (kdorkoli lahko sodeluje)';

  @override
  String get community_communityHashtag => 'Skupnostni hashtag';

  @override
  String get community_communityHashtagDesc =>
      'Izključeno za uporabnike skupnosti';

  @override
  String community_forCommunity(String name) {
    return 'Za $name';
  }

  @override
  String get listFilter_tooltip => 'Filtri in vrstiči';

  @override
  String get listFilter_sortBy => 'Sortiraj po';

  @override
  String get listFilter_latestMessages => 'Najnovejše sporočilo';

  @override
  String get listFilter_heardRecently => 'Nedavno slišan';

  @override
  String get listFilter_az => 'A do Z';

  @override
  String get listFilter_filters => 'Filtri';

  @override
  String get listFilter_all => 'Vse';

  @override
  String get listFilter_favorites => 'Priljubljene';

  @override
  String get listFilter_addToFavorites => 'Dodaj v priljubljene';

  @override
  String get listFilter_removeFromFavorites => 'Odstrani iz priljubljenih';

  @override
  String get listFilter_users => 'Uporabniki';

  @override
  String get listFilter_repeaters => 'Ponovitve';

  @override
  String get listFilter_roomServers => 'Smeti za prostore';

  @override
  String get listFilter_unreadOnly => 'Nezbrani samo';

  @override
  String get listFilter_newGroup => 'Nova skupina';

  @override
  String get pathTrace_you => 'Ti';

  @override
  String get pathTrace_failed => 'Sledenje poti ni uspelo.';

  @override
  String get pathTrace_notAvailable => 'Potni sled ni na voljo.';

  @override
  String get pathTrace_refreshTooltip => 'Osveži Path Trace.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Enemu ali več skokom manjka lokacija!';

  @override
  String get pathTrace_clearTooltip => 'Počisti pot';

  @override
  String get losSelectStartEnd => 'Izberite začetno in končno vozlišče za LOS.';

  @override
  String losRunFailed(String error) {
    return 'Preverjanje vidnega polja ni uspelo: $error';
  }

  @override
  String get losClearAllPoints => 'Počisti vse točke';

  @override
  String get losRunToViewElevationProfile =>
      'Zaženite LOS za ogled višinskega profila';

  @override
  String get losMenuTitle => 'LOS meni';

  @override
  String get losMenuSubtitle =>
      'Tapnite vozlišča ali dolgo pritisnite na zemljevid za točke po meri';

  @override
  String get losShowDisplayNodes => 'Pokaži prikazna vozlišča';

  @override
  String get losCustomPoints => 'Točke po meri';

  @override
  String losCustomPointLabel(int index) {
    return 'Po meri $index';
  }

  @override
  String get losPointA => 'Točka A';

  @override
  String get losPointB => 'Točka B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antena A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antena B: $value $unit';
  }

  @override
  String get losRun => 'Zaženi LOS';

  @override
  String get losNoElevationData => 'Ni podatkov o višini';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, čisti LOS, najmanjša razdalja $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, blokiral $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: preverjam ...';

  @override
  String get losStatusNoData => 'LOS: ni podatkov';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total jasno, $blocked blokirano, $unknown neznano';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Podatki o nadmorski višini niso na voljo za enega ali več vzorcev.';

  @override
  String get losErrorInvalidInput =>
      'Neveljavni podatki o točkah/višini za izračun LOS.';

  @override
  String get losRenameCustomPoint => 'Preimenujte točko po meri';

  @override
  String get losPointName => 'Ime točke';

  @override
  String get losShowPanelTooltip => 'Pokaži ploščo LOS';

  @override
  String get losHidePanelTooltip => 'Skrij ploščo LOS';

  @override
  String get losElevationAttribution =>
      'Podatki o višini: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Radijski horizont';

  @override
  String get losLegendLosBeam => 'Linija vidnosti';

  @override
  String get losLegendTerrain => 'Teren';

  @override
  String get losBlockedSpotsTitle => 'Zasedena parkirišča';

  @override
  String get losBlockedSpotsHint =>
      'Dotaknite blokirano točko, da jo označite na zemljeplati.';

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
  String get losSelectedObstructionTitle => 'Izbrano ovire';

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
  String get losFrequencyLabel => 'Frekvenca';

  @override
  String get losFrequencyInfoTooltip => 'Prikaži podrobnosti izračuna';

  @override
  String get losFrequencyDialogTitle => 'Izračun radijskega horizonta';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Začenši od k=$baselineK pri $baselineFreq MHz, izračun prilagodi k-faktor za trenutni pas $frequencyMHz MHz, ki določa ukrivljeno zgornjo mejo radijskega horizonta.';
  }

  @override
  String get contacts_pathTrace => 'Sledenje poti';

  @override
  String get contacts_ping => 'Pingati';

  @override
  String get contacts_repeaterPathTrace => 'Sledi poti do ponavljalnika';

  @override
  String get contacts_repeaterPing => 'Pinguj ponavljalnik';

  @override
  String get contacts_roomPathTrace => 'Sledenje poti do strežnika sobe';

  @override
  String get contacts_roomPing => 'Ping strežnik sobe';

  @override
  String get contacts_chatTraceRoute => 'Slediti poti žarkov';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Sledi poti do $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Odložišče je prazno.';

  @override
  String get contacts_clipboardReadFailed =>
      'Odložišča ni bilo mogoče prebrati. V brskalniku dovolite dostop do odložišča in poskusite znova.';

  @override
  String get contacts_invalidAdvertFormat => 'Neveljavni kontaktne podatke';

  @override
  String get contacts_contactImported => 'Kontakt je bil uvožen.';

  @override
  String get contacts_contactImportFailed => 'Kontakt ni bil uspešno uvožen.';

  @override
  String get discoveredContacts_export => 'Izvozi odkrite stike';

  @override
  String get discoveredContacts_import => 'Uvozi odkrite stike';

  @override
  String discoveredContacts_exported(String path) {
    return 'Odkriti stiki so izvoženi v $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Izvoz odkritih stikov ni uspel: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Uvoženih je bilo $count odkritih stikov.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'V uvozni datoteki ni bilo najdenih stikov.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Uvoženo: $imported, preskočeno (že znani): $skipped, neberljivi vnosi: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Datoteka ni izvoz odkritih stikov.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Uvozna datoteka je prevelika (največ $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Uvoz odkritih stikov ni uspel: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero-hop oglas';

  @override
  String get contacts_floodAdvert => 'Flood oglas';

  @override
  String get contacts_copyAdvertToClipboard => 'Kopiraj oglas v odložišče';

  @override
  String get contacts_addContactFromClipboard => 'Dodaj stik iz odložišča';

  @override
  String get contacts_scanQrCode => 'Skeniraj QR kodo';

  @override
  String get contacts_scanQrInstructions =>
      'Usmerite kamero na QR kodo stika MeshCore';

  @override
  String get contacts_qrFromGallery => 'Skeniraj QR kodo iz galerije';

  @override
  String get contacts_noQrCodeFound =>
      'V izbrani sliki ni mogoče najti kode QR.';

  @override
  String get contacts_qrGalleryFailed => 'Galerije ni bilo mogoče odpreti.';

  @override
  String get contacts_ShareContact => 'Kopiraj stik v Odložišče';

  @override
  String get contacts_ShareContactZeroHop => 'Deliti kontakt prek oglasa';

  @override
  String get contacts_zeroHopContactAdvertSent => 'Poslano po oglasu.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Pošiljanje kontakta ni uspelo.';

  @override
  String get contacts_contactAdvertCopied =>
      'Oglas je bil kopiran v odložišče.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopiranje oglasa v odložišče je spodletelo.';

  @override
  String get notification_activityTitle => 'Aktivnost MeshCore';

  @override
  String get notification_lowBatteryTitle => 'Nizka baterija';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Baterija $deviceName je pri $percent %';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sporočil',
      few: 'sporočila',
      two: 'sporočili',
      one: 'sporočilo',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sporočil kanala',
      few: 'sporočila kanala',
      two: 'sporočili kanala',
      one: 'sporočilo kanala',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'novih vozlišč',
      few: 'nova vozlišča',
      two: 'novi vozlišči',
      one: 'novo vozlišče',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Odkrito novo $contactType';
  }

  @override
  String get notification_receivedNewMessage => 'Prejeto novo sporočilo';

  @override
  String get notification_sharedLocation => 'Delil(-a) lokacijo';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Delil(-a) lokacijo: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reakcija $emoji';
  }

  @override
  String get notification_sentGif => 'Poslal(-a) GIF';

  @override
  String get notification_sentImage => 'Poslal(-a) sliko';

  @override
  String get notification_actionReply => 'Odgovori';

  @override
  String get notification_actionMarkRead => 'Označi kot prebrano';

  @override
  String get notification_actionMuteChannel => 'Utišaj kanal';

  @override
  String get notification_replyHint => 'Sporočilo';

  @override
  String get notification_you => 'Vi';

  @override
  String get notification_replyFailedTitle => 'Odgovor ni bil poslan';

  @override
  String get notification_replyNotConnected =>
      'Ni povezave z radiom. Ponovno se povežite v MeshCore Open in ponovno pošite odgovor.';

  @override
  String get notification_replyTooLong =>
      'Vaš odgovor je predolg za pošiljanje iz obvestila. Pošite ga namesto tega iz MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Ta pogovor ni več na povezanem radiu.';

  @override
  String get notification_replySendFailed =>
      'Vaš odgovor morda ni bil poslan. Preverite v MeshCore Open in poskusite znova.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open ne teče. Odprite ga in ponovno pošite odgovor.';

  @override
  String get export_messagesTitle => 'Sporočila';

  @override
  String get export_messagesDescription =>
      'Sporočila z zaznamkom, shranjena kot datoteka Markdown.';

  @override
  String get export_locationsTitle => 'Lokacije stikov';

  @override
  String get export_locationsDescription =>
      'Stiki z znano lokacijo, shranjeni kot datoteka GPX za aplikacije z zemljevidi.';

  @override
  String get settings_exportBookmarks => 'Zaznamki';

  @override
  String get settings_exportBookmarksSuccess => 'Zaznamki so izvoženi.';

  @override
  String get settings_exportBookmarksNoBookmarks => 'Ni zaznamkov za izvoz.';

  @override
  String get settings_gpxExportRepeaters => 'Repetitorji in sobe';

  @override
  String get settings_gpxExportContacts => 'Uporabniki / Spremljevalci';

  @override
  String get settings_gpxExportAll => 'Vsi stiki';

  @override
  String get settings_gpxExportSuccess => 'Uspešno izvoz GPX datoteke.';

  @override
  String get settings_gpxExportNoContacts => 'Ni stikov za izvoz.';

  @override
  String get settings_gpxExportError => 'Pri izvozu je prišlo do napake.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Lokacije ponovljivca in strežnika sobe';

  @override
  String get settings_gpxExportChat => 'Lokacije spremljevalcev';

  @override
  String get settings_gpxExportAllContacts => 'Lokacije vseh stikov';

  @override
  String get settings_gpxExportShareText =>
      'Podatki kart izvoženi iz meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open izvoz podatkov GPX karte';

  @override
  String get snrIndicator_lastSeen => 'Zadnjič videno';

  @override
  String get snrIndicator_unknownRepeater => 'Neznan ponovitelj';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Ta ponovitelj še ni med vašimi stiki. Njegovo ime, lokacija in možnosti se prikažejo, ko vaš radio prejme njegov oglas.';

  @override
  String get contactsSettings_title => 'Nastavitve stikov';

  @override
  String get contactsSettings_autoAddTitle => 'Avtomatsko dodajanje stikov';

  @override
  String get contactsSettings_autoAddDescription =>
      'Na novo slišana vozlišča teh vrst se dodajo med stike radia. Druge lahko dodate pozneje na zaslonu »Odkriti stiki«.';

  @override
  String get contactsSettings_otherTitle => 'Omejitve seznama stikov';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Uporabniki';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Repetitorji';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Strežniki sob';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Senzorji';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Prepiši najstarejše';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Ko je seznam stikov v radiu poln, se zamenja najstarejši stik, ki ni med priljubljenimi.';

  @override
  String get contactsSettings_hopLimit => 'Omejitev skokov';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (samo neposredno)',
      zero: 'Brez omejitve',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'Radio avtomatsko doda le stike z manj skoki od te vrednosti. Seznam »Odkriti stiki« še vedno shrani vse.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Omeji odkrite stike';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Aplikacija omeji seznam »Odkriti stiki« na $limit vnosov. Ko je omejitev dosežena, se starejši stiki odstranijo. Izklopite za odpravo omejitve.';
  }

  @override
  String get discoveredContacts_Title => 'Odkriti stiki';

  @override
  String get discoveredContacts_noMatching => 'Ni ujemajočih stikov';

  @override
  String get discoveredContacts_searchHint => 'Najdeni stiki po iskanju';

  @override
  String get discoveredContacts_contactAdded => 'Kontakt dodan';

  @override
  String get discoveredContacts_addContact => 'Dodaj stik';

  @override
  String get discoveredContacts_copyContact => 'Kopiraj stik v odložišče';

  @override
  String get discoveredContacts_deleteContact => 'Izbriši stik';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Izbriši vse odkrite kontakte';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Ste prepričani, da želite izbrisati vse odkrite kontakte?';

  @override
  String get discoveredContacts_scan => 'Poišči vozlišča v bližini';

  @override
  String get discoveredContacts_scanTitle => 'Vozlišča v bližini';

  @override
  String get discoveredContacts_scanExplanation =>
      'Vozlišča v neposrednem dosegu radia prosi, naj se predstavijo. Odgovorijo ponovitelji in senzorji. Strežniki sob in spremljevalci običajno ne.';

  @override
  String get discoveredContacts_scanning => 'Iskanje …';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Najdenih $count vozlišč',
      few: 'Najdena $count vozlišča',
      two: 'Najdeni $count vozlišči',
      one: 'Najdeno 1 vozlišče',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Nobeno vozlišče ni odgovorilo. Ponovitelji omejujejo pogostost odgovorov, zato poskusite znova čez minuto.';

  @override
  String get discoveredContacts_scanAgain => 'Išči znova';

  @override
  String get discoveredContacts_scanFailed =>
      'Zahtevka za iskanje ni bilo mogoče poslati.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signal $snr dB · slišali so nas pri $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Že med stiki';

  @override
  String get discoveredContacts_scanNameLater =>
      'Ime se prikaže po naslednjem oglasu';

  @override
  String get chat_sendCooldown =>
      'Prosimo, počakajte trenutek, preden pošljete ponovno.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Skoči na najstarejše neprebrano';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Ko odpirate klepet z neprebranimi sporočili, se premaknite na prvo neprebrano sporočilo, namesto najnovejšega.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Samodejno pridobi nastavitve repetitorja';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Ob odprtju nastavitev repetitorja zahtevaj vse nastavitve. Vsaka je ločena zahteva prek LoRa, zato je počasno in porablja zračni čas. Ko je izklopljeno, tapnite Osveži vse ali osvežite posamezne razdelke.';

  @override
  String get appSettings_languageHu => 'Madžarski';

  @override
  String get appSettings_languageJa => 'Japonski';

  @override
  String get appSettings_languageKo => 'Korejski';

  @override
  String get radioStats_tooltip => 'Statistike za radio in mrežo';

  @override
  String get radioStats_screenTitle => 'Radijske statistike';

  @override
  String get radioStats_sectionSignal => 'Signal';

  @override
  String get radioStats_sectionAirtime => 'Čas v etru';

  @override
  String get radioStats_firmwareTooOld =>
      'Statistika za radio zahteva združljivo programsko opremo v1.11 ali kasnejše.';

  @override
  String get radioStats_waiting => 'Čakam na podatke…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Število šuma: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Prejemanje statistike o radiju…';

  @override
  String get radioStats_settingsTile => 'Radijske statistike';

  @override
  String get translation_title => 'Prevod';

  @override
  String get imageMessages_enableTitle => 'Omogoči sporočila s slikami';

  @override
  String get imageMessages_enableSubtitle =>
      'Pošiljajte slike po omrežju mesh. Potreben je enkraten prenos slikovnega modela.';

  @override
  String get imageMessages_modelSectionTitle => 'Slikovni model';

  @override
  String get imageMessages_downloadModel => 'Prenesi';

  @override
  String get imageMessages_cancelDownload => 'Prekliči';

  @override
  String get imageMessages_removeModel => 'Odstrani model';

  @override
  String get imageMessages_modelReady => 'Pripravljen';

  @override
  String get imageMessages_modelNotPublished =>
      'Še ni objavljen — ta različica ga ne more prenesti.';

  @override
  String get imageMessages_downloadFailed =>
      'Slikovnega modela ni bilo mogoče prenesti.';

  @override
  String get imageMessages_autoProcessTitle => 'Samodejna obdelava slik';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Vsako sliko rekonstruiraj takoj, ko prispe. Vsakič za sekundo porabi približno 2 GB pomnilnika; pustite izklopljeno, če želite rekonstruirati s tapom.';

  @override
  String get translation_enableTitle => 'Omogočite prevod';

  @override
  String get translation_enableSubtitle =>
      'Prevedite vstopne sporočila in omogočite predhodno prevajanje.';

  @override
  String get translation_composerTitle => 'Preprištejte, preden pošljete';

  @override
  String get translation_composerSubtitle =>
      'Ureja privzeto stanje ikone za prevod, ki jo uporablja avtor.';

  @override
  String get translation_autoIncomingTitle => 'Samodejno prevajaj sporočila';

  @override
  String get translation_autoIncomingSubtitle =>
      'Samodejno prevaja sporočila za obvestila ter za klepete ali kanale.';

  @override
  String get translation_translateMessage => 'Prevedi sporočilo';

  @override
  String get translation_targetLanguage => 'Ciljna jezika';

  @override
  String get translation_useAppLanguage => 'Uporabite jezik aplikacije';

  @override
  String get translation_downloadedModelLabel => 'Naložen model';

  @override
  String get translation_presetModelLabel =>
      'Prednastavljeni model Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL za ročni model';

  @override
  String get translation_downloadModel => 'Prenesite model';

  @override
  String get translation_downloading => 'Izvajanje...';

  @override
  String get translation_working => 'Delo...';

  @override
  String get translation_stop => 'Prekliji';

  @override
  String get translation_mergingChunks =>
      'Sklapljanje prenesenih delov v končni datoteko...';

  @override
  String get translation_downloadedModels => 'Naloženi modeli';

  @override
  String get translation_deleteModel => 'Izbrisati model';

  @override
  String get translation_modelDownloaded =>
      'Model za prevajanje je bil naložen.';

  @override
  String get translation_downloadStopped => 'Prenos je bil prekinjen.';

  @override
  String translation_downloadFailed(String error) {
    return 'Izgovoritev ni bila uspešna: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Najprej vnesite URL model.';

  @override
  String get scanner_linuxPairingShowPin => 'Prikaži PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Skrij PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth PIN za seznanjanje';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Vnesite PIN za $deviceName (pustite prazno, če ga ni).';
  }

  @override
  String get translation_messageTranslation => 'Prevod sporočila';

  @override
  String get translation_translateBeforeSending =>
      'Preprištejte, preden pošljete';

  @override
  String get translation_composerEnabledHint =>
      'Vsebina sporočil bo prevedena, preden jih pošljemo.';

  @override
  String get translation_composerDisabledHint =>
      'Pošljite sporočila v originalnem tipkanem jeziku.';

  @override
  String translation_translateTo(String language) {
    return 'Prevesti v $language';
  }

  @override
  String get translation_translationOptions => 'Možnosti prevoda';

  @override
  String get translation_systemLanguage => 'Jezik sistema';

  @override
  String get background_serviceTitle => 'MeshCore deluje';

  @override
  String get background_serviceText => 'Povezava z radiem ostaja aktivna';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Izbrisano: $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Brisanje ni uspelo: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Posodobitev kanala ni uspela: $error';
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
  String get contact_typeUnknown => 'Neznano';

  @override
  String get map_zoomIn => 'Povečaj';

  @override
  String get map_zoomOut => 'Povečajte pogled';

  @override
  String get map_centerMap => 'Krajšarska karta';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS potrdilo';

  @override
  String get pathTrace_legendInferred => 'Izpeljana lokacija';

  @override
  String get pathMap_viewSingle => 'Posamično';

  @override
  String get pathMap_viewCombined => 'Skupno';

  @override
  String get pathMap_play => 'Predvajaj';

  @override
  String get pathMap_pause => 'Premor';

  @override
  String get pathMap_replay => 'Ponovitev';

  @override
  String get pathMap_stepBack => 'Prejšnji skok';

  @override
  String get pathMap_stepForward => 'Naslednji skok';

  @override
  String get pathMap_animationOn => 'Prikaži animacijo paketa';

  @override
  String get pathMap_animationOff => 'Skrij animacijo paketa';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Skok $current od $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Opazovane poti: $count';
  }

  @override
  String get pathMap_primary => 'Primarna';

  @override
  String pathMap_alternate(int index) {
    return 'Alternativa $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skokov',
      few: '$count skoki',
      two: '2 skoka',
      one: '1 skok',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Deljen segment';

  @override
  String get pathMap_legendEstimated => 'Ocenjen segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Uporablja $count poti';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skokov nima lokacije — prikazana pot je delna',
      few: '$count skoki nimajo lokacije — prikazana pot je delna',
      two: '2 skoka nimata lokacije — prikazana pot je delna',
      one: '1 skok nima lokacije — prikazana pot je delna',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Pokaži vse';

  @override
  String get pathMap_hidePath => 'Skrij pot';

  @override
  String get pathMap_showPath => 'Pokaži pot';

  @override
  String get pathMap_collapsePanel => 'Strni ploščo';

  @override
  String get pathMap_expandPanel => 'Razširi ploščo';

  @override
  String get pathMap_expandHopList => 'Razširi seznam repetitorjev';

  @override
  String get pathMap_showMap => 'Pokaži zemljevid';

  @override
  String get pathMap_noLocation => 'Brez lokacije';

  @override
  String get pathMap_followPacket => 'Zakleni pogled na paket';

  @override
  String get pathMap_unfollowPacket => 'Odkleni pogled od paketa';

  @override
  String get imageSend_title => 'Pošlji sliko';

  @override
  String get imageSend_cropNote =>
      'Spremenjeno na 512 × 512 · razmerje stranic ni ohranjeno';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Stisnjeno na približno $bytes bajtov. Model prejemnika sliko rekonstruira, zato bodo podrobnosti različne.';
  }

  @override
  String get imageSend_viewOriginal => 'Izvirnik';

  @override
  String get imageSend_viewReconstruction => 'Kaj vidijo prejemniki';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Ta naprava ne more prikazati predogleda rekonstrukcije.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ponovljen $count-krat',
      few: 'ponovljen $count-krat',
      two: 'ponovljen $count-krat',
      one: 'ponovljen enkrat',
      zero: 'noben repetitor ni slišal',
    );
    return 'Paket $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ponovljen $count-krat',
      few: 'ponovljen $count-krat',
      two: 'ponovljen $count-krat',
      one: 'ponovljen enkrat',
      zero: 'noben repetitor ni slišal',
    );
    return 'Obnovitveni paket: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Priprava predogleda…';

  @override
  String get imageSend_tryAnother => 'Poskusi drugo različico';

  @override
  String get imageSend_versionsHint =>
      'Vsaka različica je rekonstruirana nekoliko drugače. Izberite tisto, ki je najbolj podobna vaši fotografiji.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Različica $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paketov',
      few: '$count paketi',
      two: '$count paketa',
      one: '1 paket',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Slikovni model še ni prenesen. Prenesite ga v Nastavitvah, da boste lahko pošiljali slike.';

  @override
  String get imageSend_originalSize => 'Izvirnik';

  @override
  String get imageSend_onAirSize => 'V etru';

  @override
  String get imageSend_quality => 'Kakovost';

  @override
  String get imageSend_qualityStandard => 'Standardna';

  @override
  String get imageSend_qualityHigh => 'Visoka';

  @override
  String get imageSend_packetsLabel => 'Paketi';

  @override
  String get imageSend_airtimeLabel => 'Čas v eteru';

  @override
  String get imageSend_sizeLabel => 'Velikost podatkov';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paketov',
      few: 'paketi',
      two: 'paketa',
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
  String get imageSend_radioUnknownTitle => 'Nastavitve radia niso znane';

  @override
  String get imageSend_radioUnknownBody =>
      'Povežite se z napravo, da bo mogoče izračunati čas v etru.';

  @override
  String get imageSend_longSendTitle => 'Dolg prenos';

  @override
  String imageSend_longSendBody(String duration) {
    return 'To bo zasedlo kanal za približno $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Poplavno usmerjanje: vsak repetitor v dosegu znova odda vsak paket, zato je kanal zaseden dlje od tega.';

  @override
  String get imageSend_parityTitle => 'Dodaj obnovitveni paket';

  @override
  String get imageSend_paritySubtitle =>
      'En dodaten paket. Skupinska sporočila se ne potrjujejo, zato lahko prejemnik z njim obnovi sliko, če se izgubi en paket.';

  @override
  String get imageSend_send => 'Pošlji';

  @override
  String get imageSend_cancel => 'Prekliči';

  @override
  String get imageSend_encodeFailed => 'Te slike ni bilo mogoče kodirati.';

  @override
  String get imageSend_codecDownloading => 'Slikovni model se še prenaša.';

  @override
  String get imageSend_codecUnavailable =>
      'Pošiljanje slik na tej napravi ni na voljo.';

  @override
  String get imageSend_codecDisabled =>
      'Sporočila s slikami so v nastavitvah izklopljena.';

  @override
  String get imageSend_deviceUnsupported =>
      'Ta radio ne more pošiljati slikovnih paketov. Povežite napravo s strojno programsko opremo companion 13 ali novejšo.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Slike potujejo kot skupinski podatki, zato jih je mogoče poslati le v kanal — ne v neposrednem sporočilu.';

  @override
  String get imageSend_tooLarge =>
      'Kodirana slika zahteva več paketov, kot jih dovoljuje oblika omrežja mesh.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paketov',
      few: 'paketi',
      two: 'paketa',
      one: 'paket',
    );
    return 'Slika poslana kot $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Slike ni bilo mogoče poslati: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Pošiljanje slike — paket $sent od $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Vozlišče $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received od $total paketov';
  }

  @override
  String get receivedImage_queued => 'Čaka na dekodiranje';

  @override
  String get receivedImage_tapToDecode => 'Tapnite za dekodiranje';

  @override
  String get receivedImage_decoding => 'Rekonstruiranje… približno 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Nepopolna slika — prispelo je $received od $total paketov';
  }

  @override
  String get receivedImage_corrupt => 'Slike ni bilo mogoče rekonstruirati';

  @override
  String get receivedImage_decoderMissing =>
      'Slika prejeta — dekodiranje slik je izklopljeno';

  @override
  String get receivedImage_evicted => 'Slika ni več shranjena';

  @override
  String get receivedImage_retry => 'Poskusi znova';

  @override
  String get receivedImage_decodeAgain => 'Dekodiraj ponovno';

  @override
  String get receivedImage_openSettings => 'Nastavi';

  @override
  String get receivedImage_tapToProcess => 'Tapnite za obdelavo';

  @override
  String get receivedImage_save => 'Shrani sliko';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Z umetno inteligenco rekonstruirano iz $bytes bajtov; drobni detajli so generirani, ne poslani.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Rekonstruirala UI';

  @override
  String get receivedImage_packetInfo => 'Podatki o paketu';

  @override
  String get receivedImage_parityRecovered =>
      'En paket je bil rekonstruiran iz obnovitvenega paketa.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Rekonstruirano v $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Slike ni bilo mogoče shraniti';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'paketov',
      few: 'paketi',
      two: 'paketa',
      one: 'paket',
    );
    return '$bytes bajtov · $packets $_temp0';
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
    return 'Nad 158 bajtov: poslano največ $count-krat';
  }

  @override
  String get reviewMode_dialogTitle => 'Vstop v način pregleda?';

  @override
  String get reviewMode_dialogBody =>
      'Način pregleda se poveže s simuliranim radiem z vzorčnimi stiki, kanali in sporočili. Pravi radio ni potreben.';

  @override
  String get reviewMode_confirm => 'Vstopi';

  @override
  String get reviewMode_cancel => 'Prekliči';

  @override
  String get reviewMode_banner => 'Način pregleda — simulirani podatki';

  @override
  String get reviewMode_sendTest => 'Pošlji testno sporočilo';

  @override
  String get reviewMode_testSent => 'Kmalu bo prispelo testno sporočilo.';

  @override
  String get reviewMode_exit => 'Izhod';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Načina pregleda ni bilo mogoče zagnati: $error';
  }

  @override
  String get channels_waitForSync =>
      'Kanali se še nalagajo iz radia. Poskusite znova, ko se sinhronizacija konča.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'Ime je predolgo (največ $maxBytes bajtov).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: vnesite vrednost';
  }

  @override
  String get repeater_floodMaxAdvert => 'Največ skokov flood za advert';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Največje število skokov, ki jih lahko prepotuje razposlani advert (0-64, privzeto 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Največ skokov flood brez regije';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Največje število skokov za flood brez regije (0-64, privzeto 64). Nizka vrednost, na primer 3, ohrani promet brez regije lokalen.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Enako kot flood max';

  @override
  String get repeater_rxDelay => 'Zakasnitev sprejema';

  @override
  String get repeater_rxDelayHelper =>
      'Zadrži flood pakete, ki so slišani s šibkim signalom, pred posredovanjem, da gredo najprej poti z močnim signalom in se pošlje manj dvojnikov (0-20, 0 ga izklopi).';

  @override
  String get repeater_cad => 'Zaznavanje aktivnosti kanala';

  @override
  String get repeater_cadHelper =>
      'Pred oddajanjem prisluhne aktivnosti in počaka, dokler je kanal zaseden. Deluje skupaj z mejo motenj.';

  @override
  String get repeater_adcMultiplier => 'Kalibracija napetosti baterije';

  @override
  String get repeater_adcMultiplierHelper =>
      'Množitelj za meritev napetosti baterije (0-10). 0 uporabi privzeto vrednost plošče.';

  @override
  String get repeater_boardSupportNote =>
      'Vsaka plošča tega ne podpira. Nepodprte plošče spremembo zavrnejo.';

  @override
  String get repeater_extraSf => 'Dodatni spreading faktorji';

  @override
  String get repeater_extraSfHelper =>
      'Do 3 dodatni spreading faktorji za hkratno poslušanje, ločeni z vejicami (na primer 9,10). Pustite prazno za izklop.';

  @override
  String get repeater_lr2021Only =>
      'Samo za repetitorje z radiem LR2021. Drugi repetitorji te nastavitve nimajo in jo zavrnejo.';

  @override
  String get losMapDetailTooltip => 'Podrobnost zemljevida';

  @override
  String get losUnitsTooltip => 'Enote';

  @override
  String get losDistance => 'Razdalja';

  @override
  String get losClearance => 'Prosti prostor';

  @override
  String get losBlockedBy => 'Blokirano';

  @override
  String get losObstruction => 'Ovira';

  @override
  String losDistanceFromA(String distance) {
    return '$distance od A';
  }

  @override
  String get losWorstBadge => 'NAJSLABŠA';

  @override
  String losBlockedAmount(String amount) {
    return 'Blokirano $amount';
  }

  @override
  String get losFromA => 'Od A';

  @override
  String get losFromB => 'Od B';

  @override
  String get losElevation => 'Višina';

  @override
  String get losCenterOnMap => 'Središči na zemljevidu';

  @override
  String get losStatusClear => 'Prosto';

  @override
  String get losStatusMarginal => 'Mejno';

  @override
  String get losStatusBlocked => 'Blokirano';

  @override
  String get losStatusCheckingShort => 'Preverjanje';

  @override
  String get losStatusNoResult => 'Ni rezultata';

  @override
  String get losSelectedPill => 'Izbrano';

  @override
  String get gif_tapToLoad => 'Tapnite za nalaganje GIF-a';

  @override
  String get gif_loadFailedRetry =>
      'GIF-a ni mogoče naložiti\nTapnite za ponovni poskus';

  @override
  String get qr_cameraPermissionDenied =>
      'Dovoljenje za kamero zavrnjeno.\nOmogočite dostop do kamere v nastavitvah.';

  @override
  String get qr_cameraUnsupported => 'Kamera na tej napravi ni podprta.';

  @override
  String get qr_cameraUnavailableTitle => 'Kamera ni na voljo';

  @override
  String get qr_cameraUnavailableDesktop =>
      'Aplikacija v sistemih Windows in Linux ne more uporabljati kamere. Namesto tega skenirajte kodo QR iz slike.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Kamere ni bilo mogoče zagnati.\n$details';
  }

  @override
  String get qr_flash => 'Bliskavica';

  @override
  String get qr_switchCamera => 'Preklopi kamero';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Slikovnega modela ni bilo mogoče prenesti: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Skrij: skrito, dokler ne zapustite zemljevida.';

  @override
  String get map_markerRemoveHint =>
      'Odstrani: ostane skrito, dokler ga ne obnovite v meniju filtra.';

  @override
  String get map_markerRemoved => 'Oznaka odstranjena';

  @override
  String get map_restoreRemovedMarkers => 'Obnovi odstranjene oznake';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return 'Odstranjenih: $count';
  }

  @override
  String map_markersRestored(int count) {
    return 'Obnovljenih oznak: $count';
  }

  @override
  String get map_setLocationConfirmTitle => 'Nastavim kot vašo lokacijo?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Vaše vozlišče bo oglaševalo ta položaj:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Nastavi lokacijo';

  @override
  String get map_locationSetSuccess => 'Lokacija vozlišča posodobljena';

  @override
  String get map_locationSetFailed =>
      'Naprava ni potrdila nove lokacije. Poskusite znova.';

  @override
  String map_poiClusterTitle(int count) {
    return 'Oznak tukaj: $count';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return 'Deljenih oznak: $count. Tapnite za prikaz seznama.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Vi in oznak: $count';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Deljena oznaka: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Posodobi lokacijo';

  @override
  String get map_locationUpdated => 'Lokacija posodobljena';

  @override
  String map_locationNotShared(String name) {
    return '$name je odgovoril brez lokacije';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Ni odgovora od $name';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return 'Povečava $zoom';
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
    return 'Prenos preklican. V predpomnilniku je $count ploščic.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Območje je preveliko';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'To območje potrebuje $count ploščic, kar presega omejitev $max. Izberite manjše območje ali zmanjšajte največjo povečavo.';
  }

  @override
  String get chat_clearChatConfirm =>
      'S te naprave bodo izbrisana vsa sporočila v tem pogovoru. Dejanja ni mogoče razveljaviti.';

  @override
  String get channels_clearChatConfirm =>
      'S te naprave bodo izbrisana vsa sporočila v tem kanalu, vključno s prejetimi slikami. Dejanja ni mogoče razveljaviti.';

  @override
  String get channels_timeNow => 'zdaj';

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
  String get reaction_unknownSender => 'Neznano';

  @override
  String get pathMap_noSelfGpsFix => 'Lokalno vozlišče nima GPS-a';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Poti ni bilo mogoče poslati: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Podatki o nadmorski višini zahtevajo internetno povezavo';

  @override
  String get losResultStale => 'Zastarelo: višina antene se je spremenila';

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
  String get telemetry_loading => 'Nalaganje telemetrije…';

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
      'Ni povezave z radiem. Povežite se in poskusite znova.';

  @override
  String get settings_requiresConnection => 'Za to se povežite z radiem';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Neveljavna moč TX ($min do $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Nastavitve stika shranjene';

  @override
  String get settings_locationClearHelper =>
      'Obe polji pustite prazni, če želite odstraniti svojo lokacijo.';

  @override
  String get settings_locationCleared => 'Lokacija odstranjena';

  @override
  String get settings_regionFetchDiscovering => 'Iskanje bližnjih ponovitelj…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Spraševanje ponovitelja $current od $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Zaenkrat ni znanih ponovitelj. Dodajte ponovitelj kot stik ali počakajte, da se oglasi, nato poskusite znova.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Noben bližnji ponovitelj ni odgovoril. Približajte se ponovitelju in poskusite znova.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Usmerjanje';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Ponastavi nastavitve usmerjanja na privzete';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Obnovi nastavitve usmerjanja v tem razdelku na privzete vrednosti';

  @override
  String get appSettings_routingResetToDefault =>
      'Nastavitve usmerjanja so ponastavljene na privzete';

  @override
  String get appSettings_imageMessagesSection => 'Sporočila s slikami';

  @override
  String get appSettings_showApiKey => 'Pokaži API ključ';

  @override
  String get appSettings_hideApiKey => 'Skrij API ključ';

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
  String get repeater_radioDisconnected => 'Radio odklopljen';

  @override
  String get repeater_radioDisconnectedHint =>
      'Znova se povežite z radiem, da pošljete ukaze, osvežite ali shranite spremembe.';

  @override
  String get repeater_cliSend => 'Pošlji ukaz';

  @override
  String get repeater_cliCopyTranscript => 'Kopiraj prepis';

  @override
  String get repeater_cliShareTranscript => 'Deli prepis';

  @override
  String get repeater_cliTranscriptCopied => 'Prepis kopiran';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Počistim zgodovino ukazov? Dejanja ni mogoče razveljaviti.';

  @override
  String get repeater_cliSearchCommands => 'Išči ukaze';

  @override
  String get repeater_cliNoMatchingCommands => 'Ni ustreznih ukazov';

  @override
  String get debugLog_clearConfirm =>
      'Počistim vse vnose dnevnika? Dejanja ni mogoče razveljaviti.';

  @override
  String get repeater_unsavedChangesTitle => 'Neshranjene spremembe';

  @override
  String get repeater_unsavedChangesMessage =>
      'Imate spremembe, ki niso shranjene v repetitorju.';

  @override
  String get repeater_discardChanges => 'Zavrzi';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: ukaz poslan. Repetitor na ta ukaz ne odgovori.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value ni veljavno';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'Zasebni ključ mora imeti točno $length šestnajstiških znakov';
  }

  @override
  String get contacts_advertFailed => 'Oglasa ni bilo mogoče poslati';

  @override
  String get contacts_manageGroups => 'Upravljaj skupine';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Predpona ključa $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Povezano z';

  @override
  String get usbChooseSerialPort => 'Izberite serijska vrata';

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
  String get networkMap_settingsSection => 'Omrežni zemljevid';

  @override
  String get networkMap_uploadTitle => 'Deli, kaj sliši moj radio';

  @override
  String get networkMap_uploadExplanation =>
      'Ko je to vklopljeno in je radio povezan, aplikacija na omrežni zemljevid MeshCore Open pošlje kratek povzetek paketov, ki jih sliši vaš radio, tako da vsi vidijo, kateri repeaterji obstajajo in kako so povezani. Pošlje vrsto, pot, število skokov, moč signala in velikost vsakega paketa ter imena in približne lokacije repeaterjev iz njihovih lastnih advertov. Nikoli ne pošlje besedila sporočil, kdo se s kom pogovarja, imen kanalov, vaših stikov ali vašega natančnega položaja: lokacije so zaokrožene na približno 2 km, aplikacija pa vsak dan dobi nov naključni ID.';

  @override
  String get networkMap_whatWeCollect => 'Kaj zbiramo';

  @override
  String get networkMap_promptTitle => 'Pomagate graditi omrežni zemljevid?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open lahko deli, kaj sliši vaš radio, z javnim omrežnim zemljevidom na map.meshcoreopen.org, tako da vsi vidijo, kateri repeaterji obstajajo in kako so povezani.\n\nNikoli ne pošlje besedila sporočil, kdo se s kom pogovarja, imen kanalov, vaših stikov ali vašega natančnega položaja. Lokacije so zaokrožene na približno 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'To lahko kadar koli spremenite v Nastavitve → Nastavitve aplikacije → Omrežni zemljevid.';

  @override
  String get networkMap_promptAccept => 'Deli';

  @override
  String get networkMap_promptDecline => 'Ne, hvala';

  @override
  String get networkMap_statusOff => 'Izklopljeno. Nič se ne pošilja.';

  @override
  String get networkMap_statusWaiting =>
      'Vklopljeno. Čakanje na povezavo z radiem.';

  @override
  String get networkMap_statusNothingSent => 'Vklopljeno. Še nič poslanega.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Nazadnje poslano $time. Paketov danes: $count.';
  }

  @override
  String get networkMap_sourceLocal => 'Lokalno';

  @override
  String get networkMap_sourceOnline => 'Na spletu';

  @override
  String get networkMap_sourceBoth => 'Oboje';

  @override
  String get networkMap_sourceLocalHint =>
      'Vozlišča, ki jih je slišal vaš radio';

  @override
  String get networkMap_sourceOnlineHint =>
      'Ponovitelji z spletnega zemljevida omrežja';

  @override
  String get networkMap_sourceBothHint =>
      'Vozlišča vašega radia in spletni zemljevid omrežja';

  @override
  String get networkMap_zoomInHint =>
      'Povečajte, da vidite spletni omrežni zemljevid';

  @override
  String get networkMap_loadFailed =>
      'Spletnega omrežnega zemljevida ni bilo mogoče naložiti';

  @override
  String get networkMap_inYourContacts => 'V vaših stikih';

  @override
  String get networkMap_status => 'Stanje';

  @override
  String get networkMap_statusActive => 'Aktiven v zadnji uri';

  @override
  String get networkMap_statusRecent => 'Slišan v zadnjem dnevu';

  @override
  String get networkMap_statusStale => 'V zadnjem času ni bil slišan';

  @override
  String get networkMap_confirmed => 'Potrjeno';

  @override
  String get networkMap_singleSource => 'En vir, še ni potrjeno';

  @override
  String get networkMap_reports => 'Poročila';

  @override
  String get networkMap_locationEstimated =>
      'Približna lokacija, ocenjena glede na to, kdo ga je slišal';

  @override
  String get networkMap_locationAdvertised =>
      'Približna lokacija, iz njegovega lastnega adverta';

  @override
  String get networkMap_heardByRadio => 'Sliši ga vaš radio';

  @override
  String get networkMap_inYourArea => 'V vaši bližini';

  @override
  String get networkMap_farAway => 'Daleč stran. Upravljanje ne bo doseglo.';

  @override
  String get networkMap_addToContacts => 'Dodaj med stike';

  @override
  String get networkMap_manage => 'Upravljaj';

  @override
  String get networkMap_addedToContacts => 'Dodano med stike';

  @override
  String get networkMap_addFailed => 'Dodajanje med stike ni uspelo';

  @override
  String get networkMap_unnamed => 'Repeater brez imena';

  @override
  String get holidayGreeting_halloween =>
      'Vesel Halloween|Srečen Halloween|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Vesel dan zahvalnosti|Srečen dan zahvalnosti|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Vesel božič|Srečen božič|Vesele božične praznike|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Srečno novo leto|Srečno v novem letu|Vse najboljše v novem letu|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Naloži starejša sporočila';

  @override
  String get messageFilter_title => 'Filter sporočil';

  @override
  String get messageFilter_settingsSubtitle =>
      'Skrij neželena in ponavljajoča se sporočila';

  @override
  String get messageFilter_enabled => 'Filtriraj sporočila';

  @override
  String get messageFilter_filteringSection => 'Filtriranje';

  @override
  String get messageFilter_enabledSubtitle =>
      'Velja za vse kanale, razen če ga izklopite v meniju kanala';

  @override
  String get messageFilter_info =>
      'Skrije neželena in ponavljajoča se sporočila v kanalih. Deluje samo v aplikaciji in ne vpliva na vaš spremljevalni radio.';

  @override
  String get messageFilter_displayTitle => 'Filtrirana sporočila';

  @override
  String get messageFilter_displayHide => 'Skrij popolnoma';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Skrij filtrirana sporočila namesto prikaza oznake';

  @override
  String get messageFilter_rulesSection => 'Vaša pravila';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Pravila ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Pravila';

  @override
  String get messageFilter_rulesHint =>
      'Skrij sporočila glede na besedo, frazo ali ime pošiljatelja';

  @override
  String get messageFilter_rulesEmptyTitle => 'Še ni pravil';

  @override
  String get messageFilter_rulesEmpty =>
      'Dodajte besedo, frazo ali ime pošiljatelja, da skrijete ujemajoča se sporočila';

  @override
  String get messageFilter_addRule => 'Dodaj pravilo';

  @override
  String get messageFilter_editRule => 'Uredi pravilo';

  @override
  String get messageFilter_rulePattern => 'Beseda, fraza ali ime';

  @override
  String get messageFilter_rulePatternHint => 'npr. meshos';

  @override
  String get messageFilter_ruleWhere => 'Išči v';

  @override
  String get messageFilter_ruleFieldText => 'Besedilo sporočila';

  @override
  String get messageFilter_ruleFieldSender => 'Ime pošiljatelja';

  @override
  String get messageFilter_ruleFieldBoth => 'Oboje';

  @override
  String get messageFilter_ruleMatch => 'Ujemanje';

  @override
  String get messageFilter_ruleMatchContains => 'Vsebuje';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Cela beseda';

  @override
  String get messageFilter_ruleMatchExact => 'Natančno';

  @override
  String get messageFilter_ruleDeleted => 'Pravilo izbrisano';

  @override
  String get messageFilter_ruleSaved => 'Pravilo shranjeno';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pravil izbrisanih',
      few: '$count pravila izbrisana',
      two: '$count pravili izbrisani',
      one: '$count pravilo izbrisano',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Izbrisati pravila?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Želite izbrisati $count pravil iz filtra sporočil?',
      few: 'Želite izbrisati $count pravila iz filtra sporočil?',
      two: 'Želite izbrisati $count pravili iz filtra sporočil?',
      one: 'Želite izbrisati $count pravilo iz filtra sporočil?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pravil vklopljenih',
      few: '$count pravila vklopljena',
      two: '$count pravili vklopljeni',
      one: '$count pravilo vklopljeno',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pravil izklopljenih',
      few: '$count pravila izklopljena',
      two: '$count pravili izklopljeni',
      one: '$count pravilo izklopljeno',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Išči pravila';

  @override
  String get messageFilter_rulesNoResults => 'Ni ustreznih pravil';

  @override
  String get messageFilter_selectRules => 'Izberi pravila';

  @override
  String get messageFilter_turnOn => 'Vklopi';

  @override
  String get messageFilter_turnOff => 'Izklopi';

  @override
  String get messageFilter_automaticSection => 'Samodejno';

  @override
  String get messageFilter_duplicates => 'Ponavljajoča se sporočila';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Ponovno poslano od ene osebe ali od 3 ali več oseb';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Število pošiljanj za ponovitev: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'Ena oseba, vsako pošiljanje v 10 minutah od prejšnjega';

  @override
  String get messageFilter_repeatedCharacters => 'Ponavljajoči se znaki';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Dolga zaporedja istega znaka, kot je „aaaaaaaaaaaaaaaaaaaa“';

  @override
  String get messageFilter_futureTimestamps => 'Sporočila iz prihodnosti';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Poslana s časom več kot 5 minut vnaprej. Skrije tudi ljudi, katerih radio ima napačno uro.';

  @override
  String get messageFilter_learning => 'Uči se iz prijav neželenih sporočil';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Označeno kot neželeno: $spam, kot ni neželeno: $notSpam';
  }

  @override
  String get messageFilter_resetLearning => 'Ponastavi učenje';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Pozabi vse, kar se je filter naučil iz sporočil, označenih kot neželeno, in nedavnih sporočil';

  @override
  String get messageFilter_resetLearningNothing => 'Nič še ni naučeno';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Želite pozabiti vse, kar se je filter naučil? Vaša pravila ostanejo.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Filtrirana sporočila ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Seznam največ 200 nedavno filtriranih sporočil iz vseh kanalov';

  @override
  String get messageFilter_filteredMessagesEmpty => 'Ni filtriranih sporočil';

  @override
  String get messageFilter_ghostSingle =>
      'Skrito sporočilo · Dotaknite se za ogled';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skritih sporočil · Dotaknite se za ogled',
      few: '$count skrita sporočila · Dotaknite se za ogled',
      two: '$count skriti sporočili · Dotaknite se za ogled',
      one: '$count skrito sporočilo · Dotaknite se za ogled',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Prikazano skrito sporočilo · Dotaknite se za skritje';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prikazanih $count skritih sporočil · Dotaknite se za skritje',
      few: 'Prikazana $count skrita sporočila · Dotaknite se za skritje',
      two: 'Prikazani $count skriti sporočili · Dotaknite se za skritje',
      one: 'Prikazano 1 skrito sporočilo · Dotaknite se za skritje',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Filtrirano: ujema se z „$pattern“';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Filtrirano: pošiljatelj „$pattern“';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Filtrirano: ponavljajoči se znaki';

  @override
  String get messageFilter_reasonDuplicate =>
      'Filtrirano: ponovljeno sporočilo';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Filtrirano: isto sporočilo od več pošiljateljev';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Filtrirano: poslano s časom v prihodnosti';

  @override
  String get messageFilter_reasonLearned =>
      'Filtrirano: podobno sporočilom, ki ste jih označili kot neželena';

  @override
  String get messageFilter_reasonManual =>
      'Filtrirano: to ste označili kot neželeno';

  @override
  String get messageFilter_notSpam => 'Ni neželeno';

  @override
  String get messageFilter_hideAgain => 'Skrij';

  @override
  String get messageFilter_markSpam => 'Označi kot neželeno';

  @override
  String get messageFilter_markedSpam => 'Označeno kot neželeno';

  @override
  String get messageFilter_markedNotSpam => 'Označeno kot ni neželeno';

  @override
  String get messageFilter_filterSender => 'Filtriraj tega pošiljatelja';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Skrijem vsa sporočila od „$name“?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Filtriraj podobna sporočila…';

  @override
  String get messageFilter_channelToggle => 'Filtriraj sporočila v tem kanalu';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Skrito z vašim filtrom sporočil';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Brez povezave · $name';
  }

  @override
  String get appBar_offline => 'Brez povezave';

  @override
  String get appBar_reconnecting => 'Ponovno povezovanje…';

  @override
  String get connectSheet_title => 'Poveži radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Ponovno poveži z $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Izberi radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB ali TCP';

  @override
  String get connectSheet_stopReconnecting => 'Ustavi ponovno povezovanje';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Ni mogoče doseči $name. Preverite, ali je vklopljen in v bližini.';
  }

  @override
  String get chat_composerOffline =>
      'Za pošiljanje sporočil se povežite z radiem';

  @override
  String get modelDownload_notDownloaded => 'Ni preneseno';

  @override
  String get modelDownload_downloading => 'Prenašanje';

  @override
  String get modelDownload_active => 'Aktiven';

  @override
  String get modelDownload_failed => 'Prenos ni uspel';

  @override
  String get modelDownload_incomplete => 'Nepopolno';

  @override
  String get modelDownload_verifying => 'Preverjanje prenosa';

  @override
  String get modelDownload_useModel => 'Uporabi ta model';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Modela ni bilo mogoče odstraniti: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Stiskanje';

  @override
  String chatCompression_label(String mode) {
    return 'Stiskanje: $mode';
  }

  @override
  String get chatCompression_off => 'Izklopljeno';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'Velja za sporočila, ki jih pošljete v tem klepetu. Shranjeno v tem telefonu.';

  @override
  String get chatCompression_offDescription =>
      'Brez stiskanja. Besedilo se pošlje natanko tako, kot ste ga vnesli. Vsaka aplikacija ga lahko prebere. Ne prihrani nobenega bajta.';

  @override
  String get chatCompression_smazDescription =>
      'Stiskanje brez izgub za kratka besedila. Aplikacija prejemnika mora podpirati SMAZ, druge aplikacije prikažejo neberljivo besedilo »s:…«. Uporabi se le, kadar sporočilo skrajša, zato ni stisnjeno vsako sporočilo.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Ni brez izgub. Nekatere cirilične črke zamenja s podobnimi latiničnimi (А→A, З→3), da prihrani bajte. Berljivo v vsaki aplikaciji brez dekodiranja, vendar se natančni znaki spremenijo, tudi v vaših poslanih sporočilih tukaj. Lahko vpliva na kopiranje, iskanje in tehnična besedila. Rezultat je odvisen od izbranega profila.';

  @override
  String get chatCompression_profile => 'Profil Cyr2Lat';

  @override
  String get chatCompression_noStorageId =>
      'Stiskanja ni mogoče spremeniti, dokler se ta kanal ne sinhronizira z radiem.';

  @override
  String get chatCompression_saveFailed =>
      'Nastavitve stiskanja ni bilo mogoče shraniti. Prikazana je shranjena nastavitev.';

  @override
  String get messageMeta_smazCompressed => 'Stisnjeno s SMAZ';

  @override
  String get addContact_title => 'Dodaj stik';

  @override
  String get addContact_infoBanner =>
      'Če poznate javni ključ osebe, s katero želite stopiti v stik, jo lahko dodate ročno, ne da bi čakali na njeno oglasitev.';

  @override
  String get addContact_contactType => 'Vrsta stika';

  @override
  String get addContact_name => 'Ime';

  @override
  String get addContact_nameRequired => 'Vnesite ime';

  @override
  String get addContact_publicKeyHex => 'Javni ključ (hex)';

  @override
  String get addContact_publicKeyRequired => 'Vnesite javni ključ';

  @override
  String get addContact_publicKeyInvalid =>
      'Javni ključ mora imeti 64 šestnajstiških znakov (32 bajtov)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Javni ključ je izpolnjen. Izberite vrsto stika, vnesite ime in tapnite Shrani.';

  @override
  String get addContact_fromDiscovered => 'Dodaj iz odkritih stikov';

  @override
  String get addContact_saveFailed => 'Stika ni bilo mogoče dodati.';

  @override
  String get coordinateMap_title => 'Lokacija';

  @override
  String get coordinate_copyLocation => 'Kopiraj lokacijo';

  @override
  String get coordinate_openInMaps => 'Odpri v zemljevidih';

  @override
  String get coordinate_copied => 'Lokacija kopirana';

  @override
  String get chess_menuGames => 'Šahovske igre';

  @override
  String chess_menuGamesCount(int count) {
    return 'Šahovske igre ($count)';
  }

  @override
  String get chess_sheetTitle => 'Šah';

  @override
  String get chess_sectionNewGame => 'Nova igra';

  @override
  String get chess_sectionYourGames => 'Vaše igre';

  @override
  String get chess_sectionInvites => 'Odprta povabila';

  @override
  String get chess_sectionLive => 'Igre v teku';

  @override
  String get chess_sectionFinished => 'Končane';

  @override
  String get chess_newChallenge => 'Izzovi nekoga';

  @override
  String get chess_newChallengeSubtitle =>
      'Izberite nekoga, ki se je nedavno oglasil na tem kanalu';

  @override
  String get chess_newOpenInvite => 'Objavi odprto povabilo';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Sprejme ga lahko kdorkoli na tem kanalu';

  @override
  String get chess_emptyTitle => 'Še ni iger';

  @override
  String get chess_emptySubtitle =>
      'Izzovite nekoga ali objavite odprto povabilo. Na kanalu lahko igro spremlja kdorkoli.';

  @override
  String chess_vs(String white, String black) {
    return '$white proti $black';
  }

  @override
  String get chess_unknownPlayer => 'Neznan';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter izziva igralca $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Vaše odprto povabilo';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Izzvali ste igralca $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Igra z igralcem $name';
  }

  @override
  String get chess_rowStarting => 'Čakanje na začetek igre';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Poteza $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name išče nasprotnika';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name vas izziva';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Čas za potezo: $deadline';
  }

  @override
  String get chess_accept => 'Sprejmi';

  @override
  String get chess_decline => 'Zavrni';

  @override
  String get chess_remove => 'Odstrani';

  @override
  String get chess_cancelInvite => 'Prekliči povabilo';

  @override
  String get chess_cancelInviteTitle => 'Preklicati to povabilo?';

  @override
  String get chess_sendFailed =>
      'Pošiljanje ni uspelo. Preverite povezavo z radiem.';

  @override
  String chess_challengeSent(String name) {
    return 'Izziv poslan igralcu $name';
  }

  @override
  String get chess_inviteSent => 'Odprto povabilo objavljeno';

  @override
  String get chess_pickOpponent => 'Koga izzvati';

  @override
  String get chess_noRecentSenders => 'Na tem kanalu nedavno ni nihče objavil.';

  @override
  String get chess_deadlineLabel => 'Čas za potezo';

  @override
  String get chess_deadlineNone => 'Brez omejitve';

  @override
  String get chess_deadline15m => '15 minut';

  @override
  String get chess_deadline1h => '1 ura';

  @override
  String get chess_deadline6h => '6 ur';

  @override
  String get chess_deadline1d => '1 dan';

  @override
  String get chess_deadline3d => '3 dni';

  @override
  String get chess_colourLabel => 'Vaša barva';

  @override
  String get chess_colourRandom => 'Naključna';

  @override
  String get chess_colourWhite => 'Bela';

  @override
  String get chess_colourBlack => 'Črna';

  @override
  String get chess_sendChallenge => 'Pošlji izziv';

  @override
  String get chess_postInvite => 'Objavi povabilo';

  @override
  String get chess_gameGone => 'Ta igra ni več na voljo.';

  @override
  String chess_playerYou(String name) {
    return '$name (vi)';
  }

  @override
  String get chess_toMoveChip => 'Na potezi';

  @override
  String get chess_statusYourMove => 'Vaša poteza';

  @override
  String chess_statusWaiting(String name) {
    return 'Čakanje na igralca $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Na potezi: $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Za to potezo je ostalo $time';
  }

  @override
  String get chess_statusOverdue => 'Čas za to potezo je potekel';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name ponuja remi';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Šahovnica se prikaže ob naslednji potezi.';

  @override
  String get chess_statusUnverified =>
      'Igralci še niso potrjeni. Zahtevajte posodobitev, da jih preverite.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Igralca nista potrjena: ta telefon povabila ni slišal.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Vaša poteza morda ni bila poslana. Tapnite »Zahtevaj posodobitev«, da jo pošljete znova.';

  @override
  String get chess_actionResign => 'Vdaj se';

  @override
  String get chess_actionOfferDraw => 'Ponudi remi';

  @override
  String get chess_actionAcceptDraw => 'Sprejmi remi';

  @override
  String get chess_actionClaimTimeout => 'Zahtevaj zmago na čas';

  @override
  String get chess_actionNudge => 'Zahtevaj posodobitev';

  @override
  String get chess_actionNudgeTooltip =>
      'Prosi igralca, naj ponovno pošljeta zadnjo potezo';

  @override
  String get chess_resignConfirmTitle => 'Se vdati v tej igri?';

  @override
  String get chess_resignConfirmBody => 'Nasprotnik zmaga.';

  @override
  String get chess_movesTitle => 'Poteze';

  @override
  String get chess_noMovesYet => 'Še ni potez';

  @override
  String get chess_movesMissed => '(zamujeno)';

  @override
  String get chess_promoteTitle => 'Promocija v';

  @override
  String get chess_pieceQueen => 'Dama';

  @override
  String get chess_pieceRook => 'Trdnjava';

  @override
  String get chess_pieceBishop => 'Tekač';

  @override
  String get chess_pieceKnight => 'Konj';

  @override
  String get chess_pieceKing => 'Kralj';

  @override
  String get chess_piecePawn => 'Kmet';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, bela';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, črna';
  }

  @override
  String get chess_resultDraw => 'Remi';

  @override
  String chess_resultWon(String name) {
    return 'Zmagal je $name';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Mat';

  @override
  String get chess_endResignation => 'Vdaja';

  @override
  String get chess_endTimeout => 'Na čas';

  @override
  String get chess_endDrawAgreed => 'Dogovorjen remi';

  @override
  String get chess_endStalemate => 'Pat';

  @override
  String get chess_endInsufficient => 'Premalo figur za mat';

  @override
  String get chess_endFiftyMoves => 'Pravilo 50 potez';

  @override
  String get chess_endRepetition => 'Ponovitev';

  @override
  String get chess_endCancelled => 'Povabilo preklicano';

  @override
  String get chess_endDeclined => 'Izziv zavrnjen';

  @override
  String get chess_endExpired => 'Povabilo je poteklo';

  @override
  String get chess_endTaken => 'Prej je sprejel nekdo drug';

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
  String get chess_notificationSender => 'Šah';

  @override
  String chess_notifyChallenge(String name) {
    return '$name vas izziva v igro';
  }

  @override
  String chess_notifyAccepted(String name) {
    return 'Igralec $name je sprejel vašo igro';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return 'Igralec $name je sprejel vašo igro. Igrate z belimi, ste na potezi.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return 'Igralec $name je zavrnil vaš izziv';
  }

  @override
  String get chess_notifyTaken => 'To igro je prej sprejel nekdo drug';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Vaša igra se je začela. Igrate z belimi, ste na potezi.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return 'Igralec $name je odigral $move. Ste na potezi.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Vaša igra z igralcem $name se je končala';
  }

  @override
  String chess_notifyResigned(String name) {
    return 'Igralec $name se je vdal. Zmagali ste.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name ponuja remi';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return 'Igralec $name je sprejel remi';
  }

  @override
  String chess_notifyTimeout(String name) {
    return 'Igralec $name je zahteval zmago na čas';
  }

  @override
  String get messageUrlImageLoadFailed => 'Slike ni mogoče naložiti';

  @override
  String get repeater_accessRegionsTitle => 'Dostop in regije';

  @override
  String get repeater_aclAdd => 'Dodaj spremljevalca';

  @override
  String get repeater_aclAddAction => 'Dodaj spremljevalca';

  @override
  String get repeater_aclEmpty => 'Na seznamu ACL ni spremljevalcev';

  @override
  String get repeater_aclInvalidPubkey =>
      'Vnesite celoten javni ključ (64 šestnajstiških znakov)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'Seznama ACL ni bilo mogoče naložiti: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Tapnite osveži, da naložite seznam ACL iz ponovitelja';

  @override
  String get repeater_aclManualAdd => 'Dodaj';

  @override
  String get repeater_aclManualEntry => 'Javni ključ';

  @override
  String get repeater_aclManualEntryHelper =>
      'Celoten javni ključ v šestnajstiški obliki (64 znakov)';

  @override
  String get repeater_aclNoCompanionsFound => 'Spremljevalcev ni bilo najdenih';

  @override
  String get repeater_aclRefresh => 'Osveži ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Odstrani $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Odstranim $name s seznama ACL?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Odstrani s seznama ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Odstrani s seznama ACL';

  @override
  String get repeater_aclRole => 'Vloga';

  @override
  String get repeater_aclRoleAdmin => 'Skrbnik';

  @override
  String get repeater_aclRoleGuest => 'Gost';

  @override
  String get repeater_aclRoleReadOnly => 'Samo branje';

  @override
  String get repeater_aclRoleReadWrite => 'Branje in pisanje';

  @override
  String get repeater_aclScreenTitle => 'Seznam nadzora dostopa';

  @override
  String get repeater_aclSearch => 'Išči spremljevalce';

  @override
  String get repeater_aclTileSubtitle =>
      'Spremljevalci, ki se lahko prijavijo v ta ponovitelj';

  @override
  String get repeater_aclTitle => 'Nadzor dostopa';

  @override
  String get repeater_aclUnknownNode => 'Neznano vozlišče';

  @override
  String get repeater_cliCommandCopied => 'Ukaz je kopiran';

  @override
  String get repeater_cliResendCommand => 'Ponovno pošlji ukaz';

  @override
  String get repeater_regionsAdd => 'Dodaj regijo';

  @override
  String get repeater_regionsAddAction => 'Dodaj regijo';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Podregija regije $parent';
  }

  @override
  String get repeater_regionsDefault => 'Privzeta regija';

  @override
  String get repeater_regionsDefaultHelper =>
      'Obseg za lasten promet tega ponovitelja';

  @override
  String get repeater_regionsDefaultNone => 'Brez';

  @override
  String get repeater_regionsEmpty => 'Ni določenih regij';

  @override
  String get repeater_regionsFloodAllowed => 'Flood dovoljen';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Dovoli flood';

  @override
  String get repeater_regionsFloodDenied => 'Flood zavrnjen';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Zavrni flood';

  @override
  String get repeater_regionsHasChildren =>
      'ima podregije. Najprej jih odstranite';

  @override
  String get repeater_regionsHome => 'Domača regija';

  @override
  String get repeater_regionsHomeHelper =>
      'Kje je ta ponovitelj v drevesu regij';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Regij ni bilo mogoče naložiti: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Tapnite osveži, da naložite regije iz ponovitelja';

  @override
  String get repeater_regionsParent => 'Nadrejena regija';

  @override
  String get repeater_regionsParentHelper =>
      'Neobvezno. Novo regijo umesti pod obstoječo';

  @override
  String get repeater_regionsRefresh => 'Osveži regije';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Odstrani $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Odstranim $name iz ponovitelja?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Odstrani regijo';

  @override
  String get repeater_regionsRemoveTooltip => 'Odstrani regijo';

  @override
  String get repeater_regionsScreenTitle => 'Regije ponovitelja';

  @override
  String get repeater_regionsTileSubtitle =>
      'Flood regije in domača regija tega ponovitelja';

  @override
  String get repeater_regionsTitle => 'Regije';

  @override
  String get repeater_regionsWildcard => 'Brez obsega (*)';

  @override
  String get repeater_startOta => 'Zaženi OTA';

  @override
  String get repeater_startOtaConfirm =>
      'To bo preklopilo repetitor v način OTA. Nadaljuj?';

  @override
  String get repeater_startOtaSubtitle =>
      'To bo preklopilo repetitor v način OTA';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Nazadnje povezano $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => 'Nazadnje povezano pravkar';

  @override
  String get deviceInfo_storage => 'Pomnilnik';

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
  String get deviceInfo_device => 'Naprava';

  @override
  String get deviceInfo_model => 'Model';

  @override
  String get deviceInfo_buildDate => 'Datum izdelave';

  @override
  String get deviceInfo_runningSince => 'Deluje od';

  @override
  String get deviceInfo_radioClock => 'Ura radia';

  @override
  String deviceInfo_clockBehind(String duration) {
    return 'Zaostaja $duration';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return 'Prehiteva $duration';
  }

  @override
  String get deviceInfo_clockInSync => 'Usklajeno';

  @override
  String get deviceInfo_connection => 'Povezava';

  @override
  String get deviceInfo_link => 'Vrsta povezave';

  @override
  String get deviceInfo_connectedSince => 'Povezano od';

  @override
  String get deviceInfo_lastConnected => 'Nazadnje povezano';

  @override
  String get deviceInfo_signal => 'Signal';

  @override
  String get deviceInfo_signalUpdated => 'Osvežuje se vsakih 10s';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'Bluetooth PIN';

  @override
  String get deviceInfo_pinFixed => 'Fiksen';

  @override
  String get deviceInfo_pinNotFixed => 'Ni fiksen';

  @override
  String get deviceInfo_pinNotFixedHint => 'Naključen ali 123456';

  @override
  String get deviceInfo_reportPinNotFixed =>
      'Ni fiksen (naključen ali privzet)';

  @override
  String get deviceInfo_locationSet => 'Nastavljena';

  @override
  String get deviceInfo_locationNotSet => 'Ni nastavljena';

  @override
  String get deviceInfo_showPin => 'Prikaži PIN';

  @override
  String get deviceInfo_hidePin => 'Skrij PIN';

  @override
  String get deviceInfo_frequency => 'Frekvenca';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'Moč TX';

  @override
  String get deviceInfo_hashSize => 'Velikost zgoščene poti';

  @override
  String get deviceInfo_repeat => 'Ponavljanje';

  @override
  String get deviceInfo_on => 'Vklopljeno';

  @override
  String get deviceInfo_off => 'Izklopljeno';

  @override
  String get deviceInfo_airtimeDescription => 'Skupno od zagona radia';

  @override
  String get deviceInfo_privacy => 'Zasebnost';

  @override
  String get deviceInfo_transmit => 'Oddajanje';

  @override
  String get deviceInfo_receive => 'Sprejemanje';

  @override
  String get deviceInfo_telemetryDescription =>
      'Z vašega radia, posodobljeno ob odprtju ali osvežitvi strani';

  @override
  String get deviceInfo_asText => 'Kot besedilo';

  @override
  String get deviceInfo_viewAsText => 'Prikaži kot besedilo';

  @override
  String get deviceInfo_copied => 'Informacije o napravi kopirane';

  @override
  String get deviceInfo_saved => 'Informacije o napravi shranjene';

  @override
  String get deviceInfo_reportGenerated => 'Ustvarjeno';

  @override
  String get deviceInfo_protocolVersion => 'Različica protokola';

  @override
  String get deviceInfo_customVars => 'Spremenljivke po meri';

  @override
  String get deviceInfo_maxTxPower => 'Največja moč TX';

  @override
  String get deviceInfo_noiseFloor => 'Raven šuma';

  @override
  String get deviceInfo_lastRssi => 'Zadnji RSSI';

  @override
  String get deviceInfo_lastSnr => 'Zadnji SNR';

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
      other: '$days dni',
      few: '$days dnevi',
      two: '$days dneva',
      one: '$days dan',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ur',
      few: '$hours ure',
      two: '$hours uri',
      one: '$hours ura',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dni',
      few: '$days dnevi',
      two: '$days dneva',
      one: '$days dan',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ur',
      few: '$hours ure',
      two: '$hours uri',
      one: '$hours ura',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String deviceInfo_forSeconds(int seconds) {
    return '$seconds s';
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
  String get deviceInfo_app => 'Aplikacija';

  @override
  String get shareContact_title => 'Deli stik';

  @override
  String get shareContact_scanHint => 'Skenirajte za dodajanje tega stika';

  @override
  String get shareContact_copyKey => 'Kopiraj ključ';

  @override
  String get shareContact_shareFailed => 'Stika ni bilo mogoče deliti';

  @override
  String get shareContact_info =>
      'Za neposreden klepet z nekom morata imeti drug drugega med stiki.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Se pridružim #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'To doda javni hashtag kanal. Pridruži se lahko kdorkoli.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'To doda hashtag kanal skupnosti $community. Pridružijo se lahko samo člani te skupnosti.';
  }

  @override
  String get chat_joinHashtagAction => 'Pridruži se';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Pridružitev #$tag ni uspela';
  }

  @override
  String get mention_suggestions => 'Predlogi omemb';

  @override
  String get mention_recent => 'Nedavno';

  @override
  String get repeater_deviceInfoSubtitle =>
      'Vdelana programska oprema in informacije o operaterju';

  @override
  String get repeaterInfo_operatorInfo => 'Informacije o operaterju';

  @override
  String get repeaterInfo_firmwareCopied =>
      'Različica vdelane programske opreme kopirana';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Temelji na MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Gradnja $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied =>
      'Informacije o operaterju kopirane';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Ni odgovora repetitorja';

  @override
  String get repeaterInfo_needsFirmware =>
      'Vdelana programska oprema tega repetitorja ne sporoča različice ali informacij o operaterju. Potrebna je v1.12 ali novejša.';

  @override
  String get repeaterInfo_adminDetails => 'Podrobnosti za skrbnika';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Zahtevajo se šele, ko jih tapnete';

  @override
  String get repeaterInfo_tapToLoad => 'Tapnite za nalaganje';

  @override
  String get repeaterInfo_lastReset => 'Zadnja ponastavitev';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Izklop: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Ni v tej vdelani programski opremi';

  @override
  String get repeaterInfo_notOnBoard => 'Ni na voljo na tej plošči';

  @override
  String get repeaterInfo_power => 'Napajanje';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Sončni panel: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Zunanje: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Polnjenje: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: ni odgovora';
  }

  @override
  String get common_yes => 'Da';

  @override
  String get common_no => 'Ne';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Niso nastavljene';

  @override
  String get mcoimg_drawAction => 'Nariši sliko (MCOimg)';

  @override
  String get mcoimg_received => 'Slika prejeta';

  @override
  String get mcoimg_cannotSend => 'MCOimg ne gre v en paket';

  @override
  String get mcoimg_saved => 'Slika shranjena';

  @override
  String get mcoimg_startTitle => 'Pošlji risbo';

  @override
  String get mcoimg_drawNew => 'Nariši nov MCOimg';

  @override
  String get mcoimg_drawShapes => 'Riši z liki in besedilom';

  @override
  String get mcoimg_importPicture => 'Uvozi sliko';

  @override
  String get mcoimg_couldNotReadImage => 'Te slike ni bilo mogoče prebrati';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes B)';
  }

  @override
  String get mcoimg_importTitle => 'Uvozi sliko';

  @override
  String get mcoimg_size => 'Velikost';

  @override
  String get mcoimg_palette => 'Paleta';

  @override
  String get mcoimg_paletteMonochrome => 'Enobarvna';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => 'Razpršitev';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return 'Uporabljen profil $profile, $width × $height, da gre v en paket';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bajtov · 1 paket';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bajtov · 1 paket · NE GRE';
  }

  @override
  String get mcoimg_useInEditor => 'Uporabi v urejevalniku';

  @override
  String get mcoimg_transportChannelData => 'Podatki kanala';

  @override
  String get mcoimg_transportChannelText => 'Besedilo kanala';

  @override
  String get mcoimg_transportDirectMessage => 'Neposredno sporočilo';

  @override
  String get mcoimg_sendTitle => 'Pošlji MCOimg';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget bajtov';
  }

  @override
  String get mcoimg_airtime => 'Čas oddajanja';

  @override
  String get mcoimg_airtimeUnknown => 'neznano';

  @override
  String get mcoimg_conversionWarning =>
      'To kodiranje risbo pretvori; barve ali možnost urejanja se lahko spremenijo.';

  @override
  String get mcoimg_doesNotFit => 'Ne gre';

  @override
  String get mcoimg_saveAsPng => 'Shrani kot PNG';

  @override
  String get mcoimg_copyPayload => 'Kopiraj podatke';

  @override
  String get mcoimg_payloadCopied => 'Podatki slike kopirani';

  @override
  String get mcoimg_unsupportedFormat => 'Nepodprta oblika slike';

  @override
  String get mcoimg_decodeFailed => 'Te slike ni bilo mogoče prikazati';

  @override
  String get mcoimg_editorTitle => 'Nariši MCOimg';

  @override
  String get mcoimg_textTitle => 'Besedilo';

  @override
  String get mcoimg_textHint => 'Besedilo za risanje';

  @override
  String get mcoimg_canvasSize => 'Velikost platna';

  @override
  String get mcoimg_previewAndSend => 'Predogled in pošiljanje';

  @override
  String get mcoimg_toolPencil => 'Svinčnik';

  @override
  String get mcoimg_toolEraser => 'Radirka';

  @override
  String get mcoimg_toolFill => 'Zapolni';

  @override
  String get mcoimg_toolPickColor => 'Izberi barvo';

  @override
  String get mcoimg_toolDot => 'Pika';

  @override
  String get mcoimg_toolLine => 'Črta';

  @override
  String get mcoimg_toolRectangle => 'Pravokotnik';

  @override
  String get mcoimg_toolEllipse => 'Elipsa';

  @override
  String get mcoimg_redo => 'Znova';

  @override
  String mcoimg_bytesOver(int bytes) {
    return 'Za $bytes bajtov preveliko';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Ocenjen čas oddajanja (1 paket, to radio)';

  @override
  String get mcoimg_encoding => 'Kodiranje ...';

  @override
  String get mcoimg_compressingFurther =>
      'Iščem manjše kodiranje. Pošljete lahko že zdaj.';

  @override
  String get mcoimg_senderNameUnknown =>
      'Pošiljanje je mogoče, ko je ime radia znano.';

  @override
  String get mcoimg_radioDisconnected =>
      'Za pošiljanje te slike povežite radio.';

  @override
  String get mcoimg_previewFailed =>
      'To kodiranje se po dekodiranju ni ujemalo, zato ga ni mogoče poslati.';

  @override
  String get mcoimg_encodeFailed =>
      'Te risbe ni mogoče kodirati. Poskusite z manj barvami ali manj besedila.';

  @override
  String get mcoimg_flattenToV3 =>
      'Sploščenje v v3 (ni urejljivo, besedilo postane slikovne pike)';

  @override
  String get mcoimg_flattenWarning =>
      'Črte, liki in besedilo postanejo slikovne pike. Prejemniki jih ne morejo urejati.';

  @override
  String get mcoimg_keepEditing => 'Nadaljuj z urejanjem';

  @override
  String get mcoimg_sendFailed =>
      'Slika ni bila poslana. Vaša risba je ohranjena.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'Radio slike ni potrdil, zato morda ni bila poslana. Vaša risba je ohranjena.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'Slika ne gre več v en paket. Vaša risba je ohranjena.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'Povezava se je spremenila. Preverite predogled in pošljite znova.';

  @override
  String get mcoimg_imagePreview => 'Slika';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Izvirno besedilo';

  @override
  String get mcoimg_sendFailedRow => 'Ni poslano';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Ni potrjeno';

  @override
  String get mcoimg_toolSelect => 'Izberi in premakni';

  @override
  String get mcoimg_toolPan => 'Premakni pogled';

  @override
  String get mcoimg_toolPath => 'Lomljena črta';

  @override
  String get mcoimg_toolWave => 'Krivulja';

  @override
  String get mcoimg_strokeColor => 'Barva črte';

  @override
  String get mcoimg_fillColor => 'Barva zapolnitve';

  @override
  String get mcoimg_noFill => 'Brez zapolnitve';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Debelina črte $width';
  }

  @override
  String get mcoimg_thinner => 'Tanjša črta';

  @override
  String get mcoimg_thicker => 'Debelejša črta';

  @override
  String get mcoimg_closedShape => 'Sklenjen lik';

  @override
  String get mcoimg_finishPath => 'Končaj lomljeno črto';

  @override
  String get mcoimg_layers => 'Plasti';

  @override
  String get mcoimg_pixelLayer => 'Plast slikovnih pik';

  @override
  String mcoimg_layerText(String text) {
    return 'Besedilo: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Skupina';

  @override
  String get mcoimg_bringForward => 'Premakni naprej';

  @override
  String get mcoimg_sendBackward => 'Premakni nazaj';

  @override
  String get mcoimg_showLayer => 'Pokaži plast';

  @override
  String get mcoimg_hideLayer => 'Skrij plast';

  @override
  String get mcoimg_hiddenNotSent =>
      'Skrite plasti ostanejo tukaj, vendar se ne pošljejo.';

  @override
  String get mcoimg_applyStyle => 'Uporabi trenutne barve in debelino';

  @override
  String get mcoimg_editText => 'Uredi besedilo';

  @override
  String get mcoimg_deeperCurve => 'Globlja krivulja';

  @override
  String get mcoimg_shallowerCurve => 'Plitvejša krivulja';

  @override
  String get mcoimg_flipCurve => 'Obrni krivuljo';

  @override
  String get mcoimg_zoomIn => 'Povečaj';

  @override
  String get mcoimg_zoomOut => 'Pomanjšaj';

  @override
  String get mcoimg_fitToView => 'Prilagodi pogledu';

  @override
  String get mcoimg_pixelGrid => 'Mreža slikovnih pik';

  @override
  String get mcoimg_customSize => 'Velikost po meri';

  @override
  String get mcoimg_width => 'Širina';

  @override
  String get mcoimg_height => 'Višina';

  @override
  String get mcoimg_sizeRange => 'od 1 do 256';

  @override
  String get mcoimg_apply => 'Uporabi';

  @override
  String get mcoimg_pixelPresets => 'Risanje s slikovnimi pikami';

  @override
  String get mcoimg_vectorPresets => 'Liki in besedilo';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Sivine $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Širok razpon $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Trenutna paleta';

  @override
  String get mcoimg_paletteRemapNote =>
      'Že narisane barve se spremenijo v najbližjo barvo nove palete.';

  @override
  String get mcoimg_customColor => 'Barva po meri';

  @override
  String get mcoimg_customColorRequested => 'Zahtevana';

  @override
  String get mcoimg_customColorNearest => 'Najbližja v paleti';

  @override
  String get mcoimg_red => 'Rdeča';

  @override
  String get mcoimg_green => 'Zelena';

  @override
  String get mcoimg_blue => 'Modra';

  @override
  String get mcoimg_useColor => 'Uporabi barvo';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Barva $hex';
  }

  @override
  String get mcoimg_transparent => 'Prosojna';

  @override
  String get mcoimg_clearTitle => 'Počistim platno?';

  @override
  String get mcoimg_clearMessage => 'Vse, kar ste narisali, bo odstranjeno.';

  @override
  String get mcoimg_discardTitle => 'Zavržem to risbo?';

  @override
  String get mcoimg_discardMessage =>
      'Vaše spremembe te risbe bodo izgubljene.';

  @override
  String get mcoimg_discard => 'Zavrzi';

  @override
  String get mcoimg_tooManyColors =>
      'Ta risba že uporablja 64 barv. Izberite barvo, ki jo že uporablja.';

  @override
  String get mcoimg_noTransparentColor =>
      'Vse barve te palete so v sliki, zato ni nobene proste za prosojnost.';

  @override
  String get mcoimg_transparencyDropped =>
      'Ta paleta nima proste barve za prosojnost, zato so prosojni deli zdaj beli.';

  @override
  String get mcoimg_textUnsupported =>
      'To besedilo vsebuje znake, ki jih ni mogoče poslati.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Velikost besedila $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'Okvir sega do desnega roba';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Širina okvirja $width';
  }

  @override
  String get mcoimg_alignLeft => 'Levo';

  @override
  String get mcoimg_alignCenter => 'Sredina';

  @override
  String get mcoimg_alignRight => 'Desno';

  @override
  String get mcoimg_sizePending => 'Merjenje velikosti ...';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget bajtov · gre';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget bajtov · $over preveč';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Platno za risanje, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Več možnosti';

  @override
  String get mcoimg_textSheetTitle => 'Besedilo';

  @override
  String get mcoimg_importTooLarge => 'Ta slika je prevelika za uvoz';

  @override
  String get mcoimg_importCrop => 'Obreži';

  @override
  String get mcoimg_cropAspectOriginal => 'Izvirnik';

  @override
  String get mcoimg_cropAspectSquare => 'Kvadrat';

  @override
  String get mcoimg_cropAspectFree => 'Prosto';

  @override
  String get mcoimg_cropReset => 'Ponastavi obrez';

  @override
  String get mcoimg_cropAreaLabel =>
      'Območje obreza. Povlecite ga za premik ali povlecite kot za spremembo velikosti.';

  @override
  String get mcoimg_importPreview => 'Predogled';

  @override
  String get mcoimg_importOriginal => 'Izvirnik';

  @override
  String get mcoimg_importResult => 'Kot poslano';

  @override
  String get mcoimg_importQuality => 'Velikost in barve';

  @override
  String get mcoimg_scaling => 'Prilagajanje velikosti';

  @override
  String get mcoimg_scalingPixelArt => 'Pixel art';

  @override
  String get mcoimg_scalingPhoto => 'Fotografija';

  @override
  String get mcoimg_scalingHelp =>
      'Pixel art ohrani ostre robove in natančne barve. Fotografija zmeša sosednje slikovne pike za mehkejše prehode.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count barv';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count odtenkov sive';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count barv, razširjen nabor';
  }

  @override
  String get mcoimg_paletteExact => 'Ta paleta vsebuje vse barve v sliki.';

  @override
  String get mcoimg_transparency => 'Prosojnost';

  @override
  String get mcoimg_transparencyHelp =>
      'Slikovne pike MCOimg so popolnoma prosojne ali polne. Delno prosojne pike postanejo prosojne ali pa se zmešajo z barvo ozadja.';

  @override
  String get mcoimg_transparencyKeep => 'Ohrani prosojno';

  @override
  String get mcoimg_transparencyFill => 'Zapolni ozadje';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Prosojno pod $percent % neprosojnosti';
  }

  @override
  String get mcoimg_backgroundColor => 'Barva ozadja';

  @override
  String get mcoimg_colorWhite => 'Bela';

  @override
  String get mcoimg_colorLightGray => 'Svetlosiva';

  @override
  String get mcoimg_colorDarkGray => 'Temnosiva';

  @override
  String get mcoimg_colorBlack => 'Črna';

  @override
  String get mcoimg_colorRed => 'Rdeča';

  @override
  String get mcoimg_colorGreen => 'Zelena';

  @override
  String get mcoimg_colorBlue => 'Modra';

  @override
  String get mcoimg_colorYellow => 'Rumena';

  @override
  String get mcoimg_bytesLabel => 'Bajti';

  @override
  String get mcoimg_format => 'Oblika';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Posodabljanje predogleda ...';

  @override
  String get mcoimg_tryHarder => 'Poskusi bolj temeljito';

  @override
  String get mcoimg_tryHarderHelp =>
      'Dlje išče manjše kodiranje. To lahko traja nekaj časa.';

  @override
  String get mcoimg_tryingHarder => 'Temeljitejše iskanje ...';

  @override
  String get mcoimg_tooBigTitle => 'Prevelika za pošiljanje';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Presega omejitev enega paketa za $over bajtov. Še vedno jo lahko odprete v urejevalniku in poenostavite ali izberete manjšo velikost ali paleto.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Raje pošlji kot fotografijo';

  @override
  String get mcoimg_optimizeToFit => 'Optimiraj, da gre';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'Risba ne gre v en paket. Izberite različico, ki gre. Nič se ne spremeni, dokler je ne izberete.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Zdaj';

  @override
  String get mcoimg_fitExactPalette => 'Enake barve, manjša paleta';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Manj barv: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Manjša: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Nobena manjša različica ne gre. Poenostavite risbo ali uporabite manj barv.';

  @override
  String get mcoimg_fitSearching => 'Iskanje različic, ki gredo ...';

  @override
  String get mcoimg_useThisVersion => 'Uporabi to različico';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes bajtov';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name je začel šahovsko partijo z $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name je odigral $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name je predal';
  }

  @override
  String get chess_noticeWatch => 'Glej';

  @override
  String get appSettings_gameNotices => 'Obvestila o igrah v kanalih';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Prikaže šahovske partije v klepetu kanala. Za en kanal jih lahko skrijete v njegovem meniju. Skrivanje igre ne ustavi.';

  @override
  String get channels_gameNotices => 'Obvestila o igrah';

  @override
  String get channels_gameNoticesShown => 'Prikazano v tem kanalu';

  @override
  String get channels_gameNoticesHidden => 'Skrito v tem kanalu';

  @override
  String get channels_gameNoticesDefault => 'Po nastavitvi aplikacije';

  @override
  String get chess_moveConfirmTitle => 'Odigrati to potezo?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Ali res želite odigrati $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Odigraj potezo';

  @override
  String get companionCli_title => 'CLI Companion';

  @override
  String get companionCli_noReply => 'Odgovora ni bilo.';

  @override
  String get companionCli_requiresFirmware =>
      'Zahteva programsko opremo v1.18+ (koda različice 14+)';

  @override
  String get settings_companionCliSubtitle => 'Zaganjanje ukazov na tem radiu';

  @override
  String get settings_contactsAndPrivacy => 'Stiki in zasebnost';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Velikost besedila v klepetu: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'V klepetu lahko velikost spremenite tudi z dvema prstoma';

  @override
  String get appSettings_chatTextSizeSample =>
      'Tako bodo videti vaša sporočila.';

  @override
  String get appSettings_chatTextSizeReset => 'Ponastavi na privzeto velikost';

  @override
  String get chat_messagePrivately => 'Piši zasebno';

  @override
  String chat_senderNotHeard(String name) {
    return 'Od $name še ni bil prejet noben oglas, zato mu ni mogoče pisati zasebno.';
  }

  @override
  String get chat_addSenderTitle => 'Dodam med stike?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name ni med vašimi stiki. Ga dodam, da pošljete zasebno sporočilo?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Kateri $name?';
  }

  @override
  String get chat_pickSenderSubtitle => 'To ime uporablja več vozlišč';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Stiki so polni ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Izberite stik, ki ga zamenja $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'Stiki so polni in vsi so priljubljeni. Najprej enega odstranite.';

  @override
  String get chat_leastRecentlyActive => 'najdlje neaktiven';

  @override
  String get chat_replaceContactTitle => 'Zamenjam stik?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Odstranim $oldName iz stikov radia in dodam $newName? Zgodovina klepeta z $oldName se ohrani.';
  }

  @override
  String get chat_replaceContactConfirm => 'Zamenjaj';

  @override
  String get shareChannel_title => 'Deli kanal';

  @override
  String get shareChannel_scanHint =>
      'Skenirajte to kodo za pridružitev kanalu';

  @override
  String get shareChannel_warning =>
      'Kdor ima to kodo, lahko bere in piše v tem kanalu. Delite jo le z ljudmi, ki jim zaupate.';

  @override
  String get shareChannel_copyLink => 'Kopiraj povezavo';

  @override
  String get shareChannel_linkCopied => 'Povezava do kanala kopirana';

  @override
  String get shareChannel_shareFailed => 'Kanala ni bilo mogoče deliti';

  @override
  String channelSender_options(String name) {
    return 'Možnosti za $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Ni najdenih radiev';

  @override
  String get scanner_checkRadioOn => 'Je radio vklopljen in v bližini?';

  @override
  String get scanner_checkNotInUse =>
      'Je že povezan z drugim telefonom ali aplikacijo? Najprej ga tam odklopite.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Je Bluetooth vklopljen in ga ta aplikacija sme uporabljati?';

  @override
  String get scanner_scanFailedTitle => 'Iskanje ni uspelo';

  @override
  String get scanner_scanFailedMessage =>
      'Izklopite in znova vklopite Bluetooth, nato tapnite Skeniraj.';

  @override
  String get scanner_locationOffMessage =>
      'Ta različica Androida za iskanje naprav Bluetooth potrebuje Lokacijo. Vklopite Lokacijo, nato tapnite Skeniraj.';

  @override
  String get scanner_notAllowedTitle =>
      'Ta aplikacija ne sme uporabljati Bluetootha';

  @override
  String get scanner_notAllowedMessage =>
      'Odprite nastavitve naprave, dovolite Bluetooth tej aplikaciji in znova tapnite Skeniraj.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Odprite nastavitve Androida, nato Aplikacije, to aplikacijo in Dovoljenja. Dovolite Naprave v bližini (v Androidu 11 ali starejšem dovolite Lokacijo) in znova tapnite Skeniraj.';

  @override
  String get login_passwordRejected =>
      'Geslo ni bilo sprejeto. Preverite ga in poskusite znova.';

  @override
  String get login_noAnswer =>
      'Ni odgovora. Naprava je morda izklopljena ali zunaj dosega, lahko pa je geslo napačno: na napačno geslo pogosto ni odgovora. Preverite geslo ali tukaj spremenite usmerjanje in poskusite znova.';

  @override
  String get login_notSent =>
      'Prijave ni bilo mogoče poslati. Preverite, da je radio še povezan, in poskusite znova.';

  @override
  String get login_usingSavedPassword => 'Prijava s shranjenim geslom…';

  @override
  String get snrIndicator_about =>
      'Ta ikona kaže, kako dobro vaš radio sliši bližnje repetitorje. Več črtic pomeni močnejši signal.';

  @override
  String get snrIndicator_noneHeard =>
      'Vaš radio še ni neposredno slišal nobenega repetitorja. Ko ga bo, se bo tu pokazal signal, s tapom nanj pa boste videli seznam.';

  @override
  String get contacts_showOnMap => 'Pokaži na zemljevidu';

  @override
  String get contacts_myCode => 'Moja koda';

  @override
  String get nav_chats => 'Klepeti';

  @override
  String get chats_search => 'Iskanje po klepetih in sporočilih';

  @override
  String get chats_filterPeople => 'Osebe';

  @override
  String get chats_noUnread => 'Nič neprebranega';

  @override
  String get chats_noPeople => 'Sporočil z osebami še ni';

  @override
  String get chats_noPeopleHint =>
      'Izberite stik, ki mu želite pisati. Vaši pogovori se bodo nato prikazali tukaj.';

  @override
  String get chats_empty => 'Klepetov še ni';

  @override
  String get chats_emptyHint =>
      'Tapnite +, da komu pišete ali dodate kanal. Vaši pogovori se prikažejo tukaj.';

  @override
  String get chats_new => 'Nov klepet ali kanal';

  @override
  String get chats_messageContact => 'Piši stiku';

  @override
  String get chats_noContactsHint =>
      'Najprej dodajte stik, nato mu lahko pišete.';

  @override
  String get chats_manageChannels => 'Upravljanje kanalov';

  @override
  String get chats_pin => 'Pripni na vrh';

  @override
  String get chats_unpin => 'Odpni';

  @override
  String get chats_pinned => 'Pripeto';

  @override
  String get chats_markAllReadConfirm =>
      'Označim vse klepete in kanale kot prebrane? Tega ni mogoče razveljaviti.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Sporočila';

  @override
  String get chats_nothingFound => 'Nič ni najdeno';

  @override
  String chats_showAll(int count) {
    return 'Pokaži vse ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'Prikazana so najnovejša sporočila: $count. Vnesite več, da zožite iskanje.';
  }

  @override
  String get radioStats_dotHint =>
      'Pika v zgornji vrstici utripa, ko radio oddaja ali sprejema.';

  @override
  String get pathTrace_notAvailableHint =>
      'Katero od vozlišč na poti je morda izven dosega ali izklopljeno.';

  @override
  String get settingsSearch_hint => 'Iskanje po nastavitvah';

  @override
  String get settingsSearch_noResults => 'Ni ustreznih nastavitev';

  @override
  String get settingsSearch_wordsNodeName =>
      'moje ime, vzdevek, uporabniško ime, preimenuj, spremeni ime';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, frekvenca, doseg, prednastavitev, pas';

  @override
  String get settingsSearch_wordsTxPower =>
      'moč signala, oddajanje, oddajnik, doseg, šibek signal';

  @override
  String get settingsSearch_wordsLocation =>
      'položaj, GPS, koordinate, kje sem, pozicija';

  @override
  String get settingsSearch_wordsShareLocation =>
      'deli lokacijo, skrij lokacijo, položaj, sledenje, zasebnost';

  @override
  String get settingsSearch_wordsTelemetry =>
      'senzorji, temperatura, baterija, meritve, vlaga';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'dodajaj ljudi, novi stiki, samodejno, prijatelji, shrani osebe';

  @override
  String get settingsSearch_wordsTheme =>
      'temni način, nočni način, svetli način, videz, črno ozadje';

  @override
  String get settingsSearch_wordsColorTheme =>
      'barve, barva, slog, ozadje, videz';

  @override
  String get settingsSearch_wordsTextSize =>
      'pisava, večje besedilo, velike črke, povečava, zoom';

  @override
  String get settingsSearch_wordsLanguage =>
      'spremeni jezik, slovenščina, angleščina, govor';

  @override
  String get settingsSearch_wordsNotifications =>
      'opozorila, zvoki, utišaj, tiho, zvonjenje';

  @override
  String get settingsSearch_wordsImages =>
      'slike, fotografije, fotke, kamera, fotoaparat';

  @override
  String get settingsSearch_wordsBattery =>
      'odstotek baterije, napačno stanje baterije, napolnjenost, polnjenje, akumulator';

  @override
  String get settingsSearch_wordsUnits =>
      'kilometri, milje, razdalja, metri, čevlji';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'prenesi zemljevid, shrani zemljevid, brez interneta, karta brez signala';

  @override
  String get settingsSearch_wordsMapType =>
      'satelit, slog zemljevida, vrsta zemljevida, topografski, relief';

  @override
  String get settingsSearch_wordsFilter =>
      'vsiljena pošta, spam, blokiraj, skrij sporočila, smeti, utišaj besede';

  @override
  String get settingsSearch_wordsTranslation =>
      'prevedi sporočila, tuj jezik, prevajalnik, angleščina';

  @override
  String get settingsSearch_wordsBackup =>
      'shrani podatke, prenos, nov telefon, uvoz, izvoz';

  @override
  String get settingsSearch_wordsReboot =>
      'ponovni zagon, ponastavitev, zamrznjeno, se ne odziva, resetiraj';

  @override
  String get settingsSearch_wordsDelete =>
      'odstrani, počisti, pobriši, ponastavi, brisanje';

  @override
  String get settingsSearch_wordsClock =>
      'ura, napačen čas, datum, nastavi čas';

  @override
  String get settingsSearch_wordsLogs =>
      'prijavi težavo, odpravljanje težav, diagnostika, napake, dnevniki';

  @override
  String get settingsSearch_wordsAbout =>
      'različica, licence, pomoč, informacije';

  @override
  String get radioStats_noRepeaters => 'Nobenega v zadnjih 30 minutah';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString paketov',
      few: '$countString paketi',
      two: '$countString paketa',
      one: '$countString paket',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Slišani ponovitelji';

  @override
  String get repeatersHeard_info =>
      'Ponovitelji, ki jih je vaš radio slišal v zadnjih 30 minutah (oglasi, flood paketi in odgovori na iskanje)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ponovitelji ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Razvrsti: $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString od $totalString';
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
      other: '$countString od $totalString paketov',
      one: '$countString od $totalString paketa',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first ali $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first ali še $count',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Kateri?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Ti stiki si delijo ID $id, zato aplikacija ne more vedeti, katerega je slišal vaš radio';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Prepoznaj ponovitelje';

  @override
  String get repeatersHeard_identifyDescription =>
      'Ponovitelje v dosegu prosi, naj se predstavijo, da so navedeni tudi tihi in da je mogoče poimenovati deljene ID-je';

  @override
  String get repeatersHeard_identifySend => 'Pošlji zahtevo';

  @override
  String get repeatersHeard_identifySent =>
      'Zahteva poslana. Odgovori lahko prispejo v nekaj sekundah.';

  @override
  String get repeatersHeard_sortPackets => 'Paketi';

  @override
  String get repeatersHeard_sortLastHeard => 'Zadnjič slišan';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Slišani paketi';

  @override
  String packetsHeard_description(int count) {
    return 'Najnovejši najprej. Aplikacija hrani zadnjih $count';
  }

  @override
  String get packetsHeard_empty =>
      'Tukaj se prikažejo paketi, ki jih sliši vaš radio';

  @override
  String get packetsHeard_noMatches => 'Noben paket se ne ujema s filtrom';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novih',
      few: '$count novi',
      two: '$count nova',
      one: '$count nov',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pokaži $count novih paketov',
      few: 'Pokaži $count nove pakete',
      two: 'Pokaži $count nova paketa',
      one: 'Pokaži $count nov paket',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Paketi';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Paketi ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Paketi ($shown od $total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return 'v $minutes min';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return 'v $duration';
  }

  @override
  String get packetsHeard_duplicates => 'Duplikati';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent % od $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Pokaži samo pakete, slišane večkrat';

  @override
  String get packetsHeard_averageHops => 'Povp. skoki';

  @override
  String packetsHeard_maxHops(int count) {
    return 'največ $count';
  }

  @override
  String get packetsHeard_perMinute => 'Na minuto';

  @override
  String get packetsHeard_average => 'povp.';

  @override
  String get packetsHeard_types => 'Vrste';

  @override
  String get packetsHeard_tapToFilter => 'Tapnite za filter';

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
  String get packetsHeard_clearFilter => 'Počisti filter';

  @override
  String get packetsHeard_typeAdvert => 'Oglas';

  @override
  String get packetsHeard_typeChannelMessage => 'Sporočilo kanala';

  @override
  String get packetsHeard_typeChannelData => 'Podatki kanala';

  @override
  String get packetsHeard_typeDirectMessage => 'Neposredno sporočilo';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Pot';

  @override
  String get packetsHeard_typeTrace => 'Sledenje';

  @override
  String get packetsHeard_typeRequest => 'Zahteva';

  @override
  String get packetsHeard_typeResponse => 'Odgovor';

  @override
  String get packetsHeard_typeAnonRequest => 'Anonimna zahteva';

  @override
  String get packetsHeard_typeControl => 'Nadzor';

  @override
  String get packetsHeard_typeMultipart => 'Večdelni';

  @override
  String get packetsHeard_typeRaw => 'Surovo';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Vrsta $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Neberljivo';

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
    return 'Prejem $number od $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Duplikat $number';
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
  String get packetsHeard_via => 'prek';

  @override
  String packetsHeard_moreHops(int count) {
    return 'še $count';
  }

  @override
  String get packetsHeard_markYours => 'Vaš';

  @override
  String get packetsHeard_markYourScan => 'Vaše iskanje';

  @override
  String get packetsHeard_markNew => 'Nov';

  @override
  String get packetsHeard_markBadSignature => 'Neveljaven podpis';

  @override
  String get packetsHeard_otherChannel => 'Drug kanal';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Kanal $hash';
  }

  @override
  String get packetsHeard_encrypted => 'šifrirano';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Slika od $sender · del $part od $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Slika od $sender · popravni del';
  }

  @override
  String get packetsHeard_picture => 'Slika';

  @override
  String packetsHeard_dataType(String type) {
    return 'Vrsta podatkov $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Potrjuje vaše sporočilo';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'delov',
      few: 'deli',
      two: 'dela',
      one: 'del',
    );
    return 'še $count $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'skokov',
      one: 'skoka',
    );
    return '$done od $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'končano';

  @override
  String get packetsHeard_discoverRequest => 'Zahteva za odkrivanje';

  @override
  String get packetsHeard_discoverAnswer => 'Odgovor na odkrivanje';

  @override
  String packetsHeard_tag(String tag) {
    return 'oznaka $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'vas je slišal pri $snr';
  }

  @override
  String get packetsHeard_time => 'Čas';

  @override
  String get packetsHeard_path => 'Pot';

  @override
  String get packetsHeard_pathZeroHop => 'Slišano neposredno od pošiljatelja';

  @override
  String get packetsHeard_route => 'Usmerjanje';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'skokov',
      few: 'skoki',
      two: 'skoka',
      one: 'skok',
    );
    return 'še $count $_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'regija $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Neznana regija';

  @override
  String get packetsHeard_regionNowhere => 'Ni posredovano';

  @override
  String get packetsHeard_allRegions => 'vse regije';

  @override
  String get packetsHeard_signal => 'Signal';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Prvič slišano';

  @override
  String get packetsHeard_sentAt => 'Poslano ob';

  @override
  String get packetsHeard_compression => 'Stiskanje';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Ključ';

  @override
  String get packetsHeard_name => 'Ime';

  @override
  String get packetsHeard_location => 'Lokacija';

  @override
  String get packetsHeard_locationNotShared => 'Ni deljena';

  @override
  String get packetsHeard_signedAt => 'Podpisano ob';

  @override
  String get packetsHeard_snrPerHop => 'SNR po skokih';

  @override
  String get packetsHeard_bytes => 'Bajti';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bajtov',
      few: 'bajti',
      two: 'bajta',
      one: 'bajt',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return 'približno $ms ms v etru';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'približno $seconds s v etru';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Glava',
      'transportCodes': 'Transportne kode',
      'pathLength': 'Dolžina poti',
      'path': 'Pot',
      'snrs': 'SNR-ji',
      'destination': 'Cilj',
      'source': 'Vir',
      'senderKey': 'Ključ pošiljatelja',
      'mac': 'MAC',
      'encrypted': 'Šifrirano',
      'channelHash': 'Hash kanala',
      'publicKey': 'Javni ključ',
      'timestamp': 'Časovni žig',
      'signature': 'Podpis',
      'flags': 'Zastavice',
      'location': 'Lokacija',
      'features': 'Funkcije',
      'name': 'Ime',
      'ackCode': 'Koda ACK',
      'multipart': 'Deli',
      'tag': 'Oznaka',
      'authCode': 'Koda avt.',
      'traceFlags': 'Zastavice',
      'traceRoute': 'Pot',
      'controlType': 'Podvrsta',
      'typeFilter': 'Filter vrst',
      'since': 'Od',
      'snr': 'SNR',
      'key': 'Ključ',
      'other': 'Podatki',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Transport Flood',
      'flood': 'Flood',
      'direct': 'Neposredno',
      'other': 'Transport neposredno',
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
      other: 'bajtov',
      few: 'bajti',
      two: 'bajta',
      one: 'bajt',
    );
    return '$count x $width $_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    return '$width-bajtni ID-ji';
  }

  @override
  String get packetsHeard_decrypted => 'dešifrirano';

  @override
  String get packetsHeard_signatureValid => 'Ujema se s ključem';

  @override
  String get packetsHeard_sinceAny => 'Kadar koli';

  @override
  String get packetsHeard_copyAll => 'Kopiraj vse';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Kopiraj $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return 'Kopirano: $name';
  }

  @override
  String get packetsHeard_bytesCopied => 'Bajti paketa kopirani';

  @override
  String get packetsHeard_openContact => 'Odpri stik';

  @override
  String get packetsHeard_viewPath => 'Pokaži pot';

  @override
  String get radioStats_sectionRepeaters => 'Zaznani ponovitelji';

  @override
  String get radioStats_settingsSummary =>
      'Signal, paketi, ponovitelji in čas v etru';

  @override
  String get radioStats_noReply =>
      'Radio še ni odgovoril. Radijske statistike potrebujejo companion vdelano programsko opremo v1.11 ali novejšo';

  @override
  String radioStats_signalDescription(String span) {
    return 'Raven šuma in paketi, ki jih je slišal vaš radio, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Raven šuma in RSSI paketov, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Raven šuma od $min do $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'RSSI paketov od $min do $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Raven šuma';

  @override
  String get radioStats_legendPackets => 'RSSI paketov';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get radioStats_axisNow => 'zdaj';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'paketi na minuto';

  @override
  String get radioStats_axisSecondsPerMinute => 'sekunde v etru na minuto';

  @override
  String get radioStats_sectionPackets => 'Nedavni paketi';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Paketi, ki jih je slišal vaš radio, $span';
  }

  @override
  String get radioStats_lastPacket => 'Zadnji paket';

  @override
  String radioStats_secondsAgo(int seconds) {
    return 'pred ${seconds}s';
  }

  @override
  String get radioStats_heard => 'Slišano';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes min';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Slišani paketi na minuto, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Največ v eni minuti: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Nobenega v zadnjih $minutes min';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Ponovitelji, ki jih je slišal vaš radio, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString več';
  }

  @override
  String get radioStats_timeOnAir => 'Čas v etru';

  @override
  String radioStats_averageOver(int minutes) {
    return 'povprečje za $minutes min';
  }

  @override
  String get radioStats_averageSinceStart => 'povprečje od zagona';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Čas, ko je vaš radio oddajal in sprejemal, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Čas v etru od zagona';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Skupaj od zagona radia pred $duration';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return 'zadnjih $minutes min';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return 'zadnjih $seconds s';
  }

  @override
  String get radioStats_accuracyNote =>
      'Podatki so najbolj podrobni, ko je to okno odprto (branje vsako 1 s namesto 30 s v ozadju)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Sekunde v etru na minuto, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Oddajanje $tx s, sprejem $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'raven šuma ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets paketov',
      few: '$packets paketi',
      two: '$packets paketa',
      one: '$packets paket',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Zahteve';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}s';
  }

  @override
  String get telemetry_shorterInterval => 'Krajši interval';

  @override
  String get telemetry_longerInterval => 'Daljši interval';

  @override
  String get telemetry_fewerRequests => 'Manj zahtev';

  @override
  String get telemetry_moreRequests => 'Več zahtev';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Vnesite število od $min do $max';
  }

  @override
  String get telemetry_start => 'Zaženi';

  @override
  String get telemetry_stop => 'Ustavi';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Zahteva $current od $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Naslednja čez ${seconds}s';
  }

  @override
  String get telemetry_autoWaiting => 'Čakanje…';

  @override
  String get telemetry_autoNoReply => 'Ni odgovora na zadnjo zahtevo';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zahtev',
      few: '$count zahteve',
      two: '$count zahtevi',
      one: '$count zahteva',
    );
    return 'Vsakih ${seconds}s, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Posodobljeno $time';
  }

  @override
  String get telemetry_history => 'Zgodovina';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odgovorov od $time',
      few: '$count odgovori od $time',
      two: '$count odgovora od $time',
      one: '$count odgovor od $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'Grafi se prikažejo od drugega odgovora naprej';

  @override
  String get telemetry_moreRepliesHint =>
      'Grafi se prikažejo od drugega odgovora naprej. Za več odgovorov zaženite samodejno osveževanje ali osvežite.';

  @override
  String get telemetry_noReplyTitle => 'Ni odgovora';

  @override
  String get telemetry_rememberReplies => 'Shranjevanje odgovorov';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Zadnjih $count odgovorov, z GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Nič še ni shranjeno';

  @override
  String telemetry_savedSince(int count, String date) {
    return 'Shranjeno: $count, od $date';
  }

  @override
  String get telemetry_clearSaved => 'Počisti shranjene odgovore';

  @override
  String get telemetry_clearSavedTitle => 'Počistim shranjene odgovore?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'S tem izbrišete $count shranjenih odgovorov tega vozlišča.',
      few: 'S tem izbrišete $count shranjene odgovore tega vozlišča.',
      two: 'S tem izbrišete $count shranjena odgovora tega vozlišča.',
      one: 'S tem izbrišete $count shranjen odgovor tega vozlišča.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle =>
      'Prenehati shranjevati odgovore?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izklop izbriše $count shranjenih odgovorov tega vozlišča.',
      few: 'Izklop izbriše $count shranjene odgovore tega vozlišča.',
      two: 'Izklop izbriše $count shranjena odgovora tega vozlišča.',
      one: 'Izklop izbriše $count shranjen odgovor tega vozlišča.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Izklopi';

  @override
  String get telemetry_rangeVisit => 'Ta obisk';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni',
      few: '$count dnevi',
      two: '$count dneva',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Vsi';

  @override
  String get telemetry_table => 'Tabela';

  @override
  String get telemetry_charts => 'Grafi';

  @override
  String get telemetry_joinDots => 'Poveži točke';

  @override
  String telemetry_min(String value) {
    return 'Min $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Povp. $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Maks. $value';
  }

  @override
  String get telemetry_visitsNote => 'Črtkana črta označuje nov obisk.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položajev',
      few: '$count položaji',
      two: '$count položaja',
      one: '$count položaj',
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
    return '$label: število odgovorov $count, od $min do $max, zadnja vrednost $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Zgodovina telemetrije';
}
