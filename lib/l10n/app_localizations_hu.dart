// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Kapcsolatok';

  @override
  String get nav_channels => 'Csatornák';

  @override
  String get nav_map => 'Térkép';

  @override
  String get common_cancel => 'Mégsem';

  @override
  String get common_ok => 'RENDBEN';

  @override
  String get common_connect => 'Csatlakozás';

  @override
  String get common_unknownDevice => 'Ismeretlen eszköz';

  @override
  String get common_save => 'Megtakarítás';

  @override
  String get common_delete => 'Töröl';

  @override
  String get common_deleteAll => 'Összes törlése';

  @override
  String get common_close => 'Közeli';

  @override
  String get common_done => 'Kész';

  @override
  String get common_edit => 'Szerkesztés';

  @override
  String get common_add => 'Hozzáadás';

  @override
  String get common_settings => 'Beállítások elemre';

  @override
  String get common_disconnect => 'Leválasztás';

  @override
  String get common_connected => 'Csatlakozva';

  @override
  String get common_disconnected => 'Szétkapcsolt';

  @override
  String get common_create => 'Teremt';

  @override
  String get common_continue => 'Folytatás';

  @override
  String get common_share => 'Részesedés';

  @override
  String get common_copy => 'Másolat';

  @override
  String get common_retry => 'Próbálja újra';

  @override
  String get common_hide => 'Elrejt';

  @override
  String get common_remove => 'Távolítsa el';

  @override
  String get common_undo => 'Visszavonás';

  @override
  String get messageStatus_sent => 'Küldött';

  @override
  String get messageStatus_delivered => 'Szállítva';

  @override
  String get messageStatus_pending => 'Küldés';

  @override
  String get messageStatus_failed => 'Nem sikerült elküldeni';

  @override
  String get messageStatus_repeated => '– ismételte Heard';

  @override
  String get messageStatus_failedChannel =>
      'A rádió nem tudta elküldeni ezt az üzenetet.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Még nem hallották vissza elég átjátszó segítségével. Újraküldve $resends alkalomból $maxResends alkalomból.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Elküldve, de csak $hops / $required átjátszón keresztül hallották vissza. Lehet, hogy a rádió hatókörénél tovább is eljutott.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Elküldve. A csatornák nem erősítik meg a kézbesítést, ezért ez csak azt jelenti, hogy a rádió elküldötte.';

  @override
  String get messageStatus_sentDirect =>
      'Elküldve. Várakozás a névjegy megerősítésére.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alkalommal',
      one: 'egyszer',
    );
    return '$_temp0 hallották vissza. A közeli átjátszók továbbították.';
  }

  @override
  String get urlImage_enable => 'URL-képek engedélyezése';

  @override
  String get urlImage_possible =>
      'Lehetséges URL-kép; engedélyezze a Beállításokban.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Kikapcsolva az alkalmazásbeállításokban';

  @override
  String get common_reboot => 'Indítsa újra';

  @override
  String get common_loading => 'Terhelés...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Automatikus frissítés';

  @override
  String get common_interval => 'Intervallum';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'Végpont';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Kikötő';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'Házigazda szükséges.';

  @override
  String get tcpErrorPortInvalid => 'A portnak 1 és 65535 között kell lennie.';

  @override
  String get tcpErrorUnsupported =>
      'A TCP-átvitel nem támogatott ezen a platformon.';

  @override
  String get tcpErrorTimedOut => 'A TCP-kapcsolat időtúllépése lejárt.';

  @override
  String tcpConnectionFailed(String error) {
    return 'A TCP-kapcsolat sikertelen: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Válasszon egy észlelt soros eszközt, és csatlakozzon közvetlenül a MeshCore csomóponthoz.';

  @override
  String get usbScreenStatus => 'Válasszon ki egy USB-eszközt';

  @override
  String get usbScreenNote =>
      'Az USB-soros aktív a támogatott Android-eszközökön és asztali platformokon.';

  @override
  String get usbScreenEmptyState =>
      'Nem található USB-eszköz. Csatlakoztasson egyet, és frissítse.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Nem található USB-eszköz. Csatlakoztasson egyet, és megjelenik itt.';

  @override
  String get usbErrorPermissionDenied => 'Az USB-engedély megtagadva.';

  @override
  String get usbErrorDeviceMissing =>
      'A kiválasztott USB-eszköz már nem érhető el.';

  @override
  String get usbErrorInvalidPort => 'Válasszon ki egy érvényes USB-eszközt.';

  @override
  String get usbErrorBusy =>
      'Egy másik USB-csatlakozási kérelem már folyamatban van.';

  @override
  String get usbErrorNotConnected => 'Nincs USB-eszköz csatlakoztatva.';

  @override
  String get usbErrorOpenFailed =>
      'Nem sikerült megnyitni a kiválasztott USB-eszközt.';

  @override
  String get usbErrorConnectFailed =>
      'Nem sikerült csatlakozni a kiválasztott USB-eszközhöz.';

  @override
  String get usbErrorUnsupported =>
      'Az USB-soros nem támogatott ezen a platformon.';

  @override
  String get usbErrorAlreadyActive => 'Az USB-kapcsolat már aktív.';

  @override
  String get usbErrorNoDeviceSelected => 'Nem lett kiválasztva USB-eszköz.';

  @override
  String get usbErrorPortClosed => 'Az USB-csatlakozás nincs nyitva.';

  @override
  String get usbErrorConnectTimedOut =>
      'A kapcsolat időtúllépése lejárt. Győződjön meg arról, hogy az eszköz rendelkezik USB Companion firmware-rel.';

  @override
  String get usbFallbackDeviceName => 'Web soros eszköz';

  @override
  String get usbStatus_searching => 'USB-eszközök keresése...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB csatlakozás sikertelen: $error';
  }

  @override
  String get scanner_scanning => 'Eszközök keresése...';

  @override
  String get scanner_connecting => 'Csatlakozás...';

  @override
  String get scanner_disconnecting => 'Leválasztás...';

  @override
  String get scanner_notConnected => 'Nincs csatlakoztatva';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Csatlakozva a következőhöz: $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'MeshCore eszközök keresése...';

  @override
  String get scanner_tapToScan =>
      'Koppintson a Keresés elemre a MeshCore-eszközök megkereséséhez';

  @override
  String scanner_connectionFailed(String error) {
    return 'A csatlakozás sikertelen: $error';
  }

  @override
  String get scanner_stop => 'Leállítás';

  @override
  String get scanner_scan => 'Keresés';

  @override
  String get scanner_bluetoothOff => 'Bluetooth ki van kapcsolva';

  @override
  String get scanner_bluetoothOffMessage =>
      'Kérjük, kapcsolja be a Bluetooth-t az eszközök kereséséhez';

  @override
  String get scanner_browserCannotConnect =>
      'Ez a böngésző nem tud rádióhoz csatlakozni';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Nyissa meg ezt az oldalt HTTPS-en keresztül Chrome vagy Edge böngészőben számítógépen, vagy Chrome böngészőben Androidon. Vagy használja a MeshCore Open alkalmazást.';

  @override
  String get scanner_enableBluetooth => 'Bluetooth engedélyezése';

  @override
  String get scanner_getNodeTitle => 'Új csomópontra van szükséged?';

  @override
  String get scanner_getNodeBody =>
      'Pénztárca méretű, MeshCore-t futtat, kétsávos GPS, vízálló, 5 napos akkumulátor.';

  @override
  String get scanner_getNodeAction => 'Itt szerezhetsz egyet';

  @override
  String get scanner_getNodeDisclosure =>
      'Partnerlink: minden vásárlás a MeshCore Opent támogatja.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'A Bluetooth nem érhető el ebben a böngészőben vagy ezen az eszközön. Csatlakozzon inkább USB-n keresztül.';

  @override
  String get scanner_webNoAnswer =>
      'Nincs válasz a rádiótól. Ellenőrizze, hogy be van-e kapcsolva, hatótávolságon belül van-e, és nincs-e más eszközhöz csatlakoztatva. Ha korábban párosítva volt ezzel az eszközzel, távolítsa el a rendszer Bluetooth-beállításaiból, majd próbálja újra.';

  @override
  String get scanner_webPairingFailed =>
      'A párosítás nem fejeződött be. Próbálja újra, és adja meg a rádió PIN-kódját, amikor a rendszer kéri.';

  @override
  String get scanner_webPickAgain =>
      'A böngésző már nem találja a rádiót. Koppintson a Keresés elemre, és válassza ki újra.';

  @override
  String get device_quickSwitch => 'Gyors váltás';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Beállítások elemre';

  @override
  String get settings_deviceInfo => 'Készülék Info';

  @override
  String get settings_appSettings => 'Alkalmazásbeállítások';

  @override
  String get settings_appSettingsSubtitle =>
      'Értesítések, üzenetküldés és térképbeállítások';

  @override
  String get settings_exportData => 'Adatok exportálása';

  @override
  String get settings_exportSubtitle => 'Könyvjelzők és kapcsolatok helyadatai';

  @override
  String get backupRestore_title => 'Mentés és visszaállítás';

  @override
  String get backupRestore_backupSubtitle =>
      'Alkalmazásadatok és rádióbeállítások mentése fájlba';

  @override
  String get backupRestore_restoreTitle => 'Mentés visszaállítása';

  @override
  String get backupRestore_restoreSubtitle =>
      'Alkalmazásadatok és rádióbeállítások betöltése fájlból';

  @override
  String get backupRestore_backupWarning =>
      'A mentések tartalmazhatják a rádió privát kulcsát, a csatornakulcsokat, az üzenetelőzményeket, a mentett jelszavakat és az API-kulcsokat. Tárolja a fájlt biztonságos helyen.';

  @override
  String get backupRestore_passwordOptional =>
      'Opcionális: a jelszó titkosítja a fájlt. Jelszó nélkül a fájl titkosítatlanul lesz mentve.';

  @override
  String get backupRestore_importUnavailable =>
      'Ellenőrizze a jelszót, vagy válasszon támogatott mentési fájlt.';

  @override
  String get backupRestore_unsupportedFile => 'A fájl nem támogatott mentés.';

  @override
  String get backupRestore_restoreInfo =>
      'A visszaállított elemek lecserélik az alkalmazásban és a rádión lévő adatokat. A legtöbb elemhez csatlakoztatott rádió szükséges.';

  @override
  String get backupRestore_fileHeader => 'Mentési fájl';

  @override
  String get backupRestore_chooseFile => 'Fájl kiválasztása';

  @override
  String get backupRestore_chooseFileHint =>
      'Koppintson egy mentési fájl megnyitásához';

  @override
  String get backupRestore_deviceName => 'Eszköznév';

  @override
  String get backupRestore_privateKey => 'Privát kulcs (érzékeny)';

  @override
  String get backupRestore_publicKey => 'Nyilvános kulcs';

  @override
  String get backupRestore_radioSettings => 'Rádióbeállítások';

  @override
  String get backupRestore_regions => 'Régiók';

  @override
  String get backupRestore_location => 'Hely';

  @override
  String get backupRestore_contactSettings => 'Névjegybeállítások';

  @override
  String get backupRestore_privacySettings => 'Adatvédelmi beállítások';

  @override
  String get backupRestore_contactsData => 'Névjegyek';

  @override
  String get backupRestore_perContactSettings => 'Névjegyenkénti beállítások';

  @override
  String get backupRestore_contactGroups => 'Névjegycsoportok';

  @override
  String get backupRestore_contactHistory => 'Névjegyek előzményei';

  @override
  String get backupRestore_channelsData => 'Csatornák';

  @override
  String get backupRestore_channelFilters => 'Üzenetszűrő beállításai';

  @override
  String get backupRestore_channelSettings => 'Csatornabeállítások';

  @override
  String get backupRestore_communities => 'Közösségek';

  @override
  String get backupRestore_channelHistory => 'Csatornaelőzmények';

  @override
  String get backupRestore_appSettings => 'Alkalmazásbeállítások';

  @override
  String get backupRestore_ipfsKey => 'IPFS API-kulcs (érzékeny)';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API-kulcs (érzékeny)';

  @override
  String get backupRestore_contacts => 'Névjegyek';

  @override
  String get backupRestore_discoveredContacts => 'Felfedezett névjegyek';

  @override
  String get backupRestore_bookmarks => 'Könyvjelzők';

  @override
  String get backupRestore_messages => 'Üzenetek';

  @override
  String get backupRestore_itemsHeader => 'Elemek';

  @override
  String get backupRestore_selectAll => 'Összes kijelölése';

  @override
  String get backupRestore_channels => 'Csatornák';

  @override
  String get backupRestore_backup => 'Mentés létrehozása';

  @override
  String get backupRestore_restore => 'Kijelöltek visszaállítása';

  @override
  String get backupRestore_backupComplete => 'A mentési fájl elkészült.';

  @override
  String get backupRestore_restoreComplete =>
      'A visszaállítás kész. Csatlakozzon újra, ha a rádió azonosítóját is visszaállította.';

  @override
  String get backupRestore_missingModelsTitle =>
      'A modellek nincsenek letöltve';

  @override
  String get backupRestore_missingModelsMessage =>
      'A visszaállított beállítások olyan modelleket választanak, amelyek nem érhetők el ezen az eszközön. Letölti őket most?';

  @override
  String get backupRestore_downloadModels => 'Modellek letöltése';

  @override
  String get backupRestore_downloading => 'Letöltés…';

  @override
  String get backupRestore_cancelDownload => 'Letöltés megszakítása';

  @override
  String backupRestore_failed(String error) {
    return 'A mentési művelet sikertelen: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'A mentési fájl nagyobb a 100 MB-os korlátnál.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      'Lecseréli a rádió azonosítóját?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Ez lecseréli a csatlakoztatott rádió privát kulcsát és megváltoztatja az azonosítóját. Csak szándékosan folytassa.';

  @override
  String get backupRestore_confirmRestoreTitle =>
      'Visszaállítja a kijelölt elemeket?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'A kijelölt elemek lecserélik a jelenlegieket az alkalmazásban és a rádión. Ezt nem lehet visszavonni.';

  @override
  String get settings_nodeSettings => 'Csomópont beállításai';

  @override
  String get settings_nodeName => 'Csomópont neve';

  @override
  String get settings_nodeNameNotSet => 'Nincs beállítva';

  @override
  String get settings_nodeNameHint => 'Írja be a csomópont nevét';

  @override
  String get nodeName_info =>
      'A neve minden bájtjával egy bájttal kevesebb marad a csatornaüzeneteknek. Az ékezetes betűk, a speciális karakterek és az emojik egynél több bájtot foglalhatnak.';

  @override
  String get nodeName_messageLength => 'Üzenethossz';

  @override
  String get nodeName_channelMessages => 'Csatornaüzenetek';

  @override
  String get nodeName_channelMessagesSubtitle => 'A neve csökkenti';

  @override
  String get nodeName_directMessages => 'Közvetlen üzenetek';

  @override
  String get nodeName_directMessagesSubtitle => 'A neve nem befolyásolja';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bájt elérhető',
      one: '1 bájt elérhető',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bájttal túllépi a korlátot',
      one: '1 bájttal túllépi a korlátot',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Név frissítve';

  @override
  String get settings_radioSettings => 'Rádióbeállítások';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frekvencia, teljesítmény, szórási tényező';

  @override
  String get settings_unsavedChangesMessage =>
      'Vannak módosítások, amelyek nincsenek elmentve a rádióra.';

  @override
  String get settings_radioSettingsUpdated => 'A rádió beállításai frissítve';

  @override
  String get settings_radioSettingsNotApplied =>
      'A rádió nem alkalmazta ezeket a beállításokat';

  @override
  String get settings_pathHashModeNotApplied =>
      'A rádióbeállítások érvénybe léptek, de a rádió nem erősítette meg az új útvonal-hash méretet';

  @override
  String get settings_regionSettings => 'Tájak';

  @override
  String get settings_regionSettingsSubtitle =>
      'Kincstani megjelenítette gyakorlatos területeket';

  @override
  String get settings_regionEmptyExplanation =>
      'A tájak a megadott terület átjátszóira korlátozzák a flood üzeneteket. Töltse le őket a közeli átjátszókról, vagy adjon hozzá tájat név szerint.';

  @override
  String get settings_regionFetchFromRepeaters => 'Lekérés az átjátszókról';

  @override
  String get settings_regionDefault => 'Alapértelmezett táj';

  @override
  String get settings_regionDefaultSubtitle =>
      'Azok a csatornák használják, amelyeknek nincs saját tájuk';

  @override
  String get settings_regionDefaultNone => 'Nincs';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Rádió alapértelmezése ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Nincs táj (korlátlan)';

  @override
  String get settings_regionRadioDefault => 'A rádió alapértelmezett tája';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'A rádión van tárolva. A táj nélkül küldött flood üzenetekhez ezt használja, ebből az alkalmazásból és a rádióhoz csatlakozó bármely másik alkalmazásból is.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'A rádió alapértelmezett tája frissítve';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Nem sikerült frissíteni a rádió alapértelmezett tájat';

  @override
  String get settings_regionManagement_screenTitle => 'Regionális Kezelés';

  @override
  String get settings_regionNameHint => 'Felhasználja a regioni név';

  @override
  String get settings_regionAddRegion => 'Egyes region';

  @override
  String get settings_regionFetchRegions => 'Féregelmezők a repeaterekból';

  @override
  String get settings_regionFetchRegionsFail => 'Nem található egyéb területek';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Ez a terítet nemisértették meg.';

  @override
  String get settings_regionName => 'Feldúr Neve';

  @override
  String get settings_regionDeleted => 'Felült region';

  @override
  String get settings_deleteRegion => 'Felajánlatos Tér';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Kell kiszámítsd a ${region}ot a részekre?';
  }

  @override
  String get settings_location => 'hely';

  @override
  String get settings_locationSubtitle => 'GPS koordináták';

  @override
  String get location_coordinates => 'Koordináták';

  @override
  String get location_coordinatesDescription =>
      'A csomópont pozíciója. Megjelenik a térképen, ezt használja a helymegosztás, és a hirdetésekben is szerepel, ha be van kapcsolva a „Hirdetés helye” (Adatvédelmi beállítások).';

  @override
  String get location_pickOnMap => 'Kiválasztás a térképen';

  @override
  String get locationPicker_hint =>
      'Húzza a térképet, vagy koppintson a jelölő elhelyezéséhez.';

  @override
  String get locationPicker_useLocation => 'A kijelölt hely használata';

  @override
  String get settings_locationUpdated => 'A hely- és GPS-beállítások frissítve';

  @override
  String get settings_locationBothRequired =>
      'Adja meg a szélességi és hosszúsági fokokat is.';

  @override
  String get settings_locationInvalid =>
      'Érvénytelen szélesség vagy hosszúság.';

  @override
  String get settings_locationGPSEnable => 'GPS engedélyezése';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Folyamatosan frissíti a helyet a rádió GPS-e alapján.';

  @override
  String get settings_locationIntervalSec =>
      'Frissítési intervallum (másodperc)';

  @override
  String get settings_locationIntervalHelper => '60-tól 86399 másodpercig';

  @override
  String get settings_locationIntervalInvalid =>
      'Az intervallumnak legalább 60 másodpercnek kell lennie, és kevesebbnek kell lennie 86 400 másodpercnél.';

  @override
  String get settings_latitude => 'Szélesség';

  @override
  String get settings_longitude => 'Hosszúság';

  @override
  String get settings_contactSettings => 'Kapcsolati beállítások';

  @override
  String get settings_contactSettingsSubtitle =>
      'A névjegyek hozzáadásának beállításai';

  @override
  String get settings_privacyMode => 'Adatvédelmi mód';

  @override
  String get settings_privacyModeSubtitle =>
      'Név/hely elrejtése a hirdetésekben';

  @override
  String get settings_privacyModeToggle =>
      'Kapcsolja be az adatvédelmi módot, hogy elrejtse nevét és tartózkodási helyét a hirdetésekben.';

  @override
  String get settings_privacyModeEnabled => 'Az adatvédelmi mód engedélyezve';

  @override
  String get settings_privacyModeDisabled => 'Az adatvédelmi mód letiltva';

  @override
  String get settings_privacy => 'Adatvédelmi beállítások';

  @override
  String get settings_privacySubtitle =>
      'Szabályozza, hogy milyen információkat osztanak meg';

  @override
  String get settings_privacySettingsDescription =>
      'Válassza ki, hogy eszköze milyen információkat ossza meg másokkal.';

  @override
  String get settings_denyAll => 'Mindent tagadni';

  @override
  String get settings_allowByContact => 'Engedélyezés kapcsolatjelző jelzőkkel';

  @override
  String get settings_allowAll => 'Minden engedélyezése';

  @override
  String get settings_telemetryBaseMode => 'Telemetriai alapmód';

  @override
  String get settings_telemetryLocationMode =>
      'Telemetriás helymeghatározási mód';

  @override
  String get settings_telemetryEnvironmentMode => 'Telemetriás környezeti mód';

  @override
  String get settings_telemetryPerContactHint =>
      'Ha engedélyezni szeretne egy adott kapcsolatot, nyissa meg a csevegését, és válassza a menüben a Kapcsolati beállítások lehetőséget.';

  @override
  String get settings_advertLocation => 'Hirdetés helye';

  @override
  String get settings_advertLocationSubtitle =>
      'A hirdetésben szerepeljen a helyszín.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatikus zero-hop hirdetés GPS-frissítéskor';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Ha a GPS-helyzet megváltozik, küldjön zero-hop hirdetést (a hirdetésben helymegadás szükséges).';

  @override
  String get settings_multiAck => 'Multi-ACK';

  @override
  String get settings_multiAckSubtitle =>
      '2 nyugtát (ACK) küld 1 helyett, ha a nyugta közvetlen úton megy vissza. Megbízhatóbb, de több adásidőt használ.';

  @override
  String get settings_telemetryModeUpdated => 'Telemetriai mód frissítve';

  @override
  String get settings_actions => 'Akciók';

  @override
  String get settings_deleteAllPaths => 'Az összes elérési út törlése';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Az alkalmazás elérési út előzményeinek törlése minden kapcsolatnál';

  @override
  String get settings_allPathsDeleted => 'Elérési utak törölve';

  @override
  String get settings_deleteAllTelemetry =>
      'Az összes telemetriai előzmény törlése';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Az összes csomópont mentett telemetriai válaszainak törlése';

  @override
  String get settings_allTelemetryDeleted => 'Telemetriai előzmények törölve';

  @override
  String get settings_deleteAllContacts => 'Az összes névjegy törlése';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'A rádión tárolt összes névjegy eltávolítása';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Minden névjegy törlődik a rádióról, a csevegési előzmények és a telemetria törlődnek, és ezt nem lehet visszavonni.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Törlés: $done / $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count névjegy törölve',
      one: '1 névjegy törölve',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Névjegyek frissítve';

  @override
  String get settings_rebootSent =>
      'Újraindítás elküldve. A rádió bontja a kapcsolatot.';

  @override
  String get settings_sendAdvertisement => 'Hirdetés küldése';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Jelenlét a közvetítésben most';

  @override
  String get settings_advertisementSent => 'Hirdetés elküldve';

  @override
  String get settings_syncTime => 'Szinkronizálási idő';

  @override
  String get settings_syncTimeSubtitle =>
      'Az eszköz órájának beállítása a telefon idejére';

  @override
  String get settings_timeSent => 'Idő elküldve a rádiónak';

  @override
  String get settings_radioNoReply => 'Nincs válasz a rádiótól';

  @override
  String get settings_refreshContacts => 'Névjegyek frissítése';

  @override
  String get settings_refreshContactsSubtitle =>
      'Névjegylista újratöltése az eszközről';

  @override
  String get settings_rebootDevice => 'Eszköz újraindítása';

  @override
  String get settings_rebootDeviceSubtitle => 'Indítsa újra a MeshCore eszközt';

  @override
  String get settings_rebootDeviceConfirm =>
      'Biztosan újra akarja indítani az eszközt? Megszakad a kapcsolat.';

  @override
  String get settings_debug => 'Hibakeresés';

  @override
  String get settings_companionDebugLog => 'Companion hibaelhárítási napló';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB parancsok, válaszok és nyers adatok';

  @override
  String get settings_appDebugLog => 'Alkalmazás hibakeresési naplója';

  @override
  String get settings_appDebugLogSubtitle => 'Alkalmazás hibakeresési üzenetei';

  @override
  String get settings_about => 'Névjegy';

  @override
  String get settings_aboutTheApp => 'Az alkalmazásról';

  @override
  String settings_aboutLegalese(String year) {
    return '$year MeshCore nyílt forráskódú projekt';
  }

  @override
  String get settings_aboutDescription =>
      'Nyílt forráskódú Flutter kliens MeshCore LoRa mesh hálózati eszközökhöz.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS magassági adatok: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Projekt';

  @override
  String get about_sourceCode => 'Forráskód';

  @override
  String get about_license => 'Licenc';

  @override
  String get about_openSourceLicenses => 'Nyílt forráskódú licencek';

  @override
  String get about_credits => 'Köszönetnyilvánítás';

  @override
  String get about_contributors => 'Közreműködők';

  @override
  String get settings_infoName => 'Név';

  @override
  String get settings_infoStatus => 'Állapot';

  @override
  String get settings_infoBattery => 'Akkumulátor';

  @override
  String get settings_infoPublicKey => 'Nyilvános kulcs';

  @override
  String get settings_publicKeyCopied => 'Nyilvános kulcs másolva';

  @override
  String get settings_infoFirmware => 'Firmver';

  @override
  String get settings_presets => 'Előbeállítások';

  @override
  String get settings_radioParameters => 'Paraméterek';

  @override
  String get settings_presetCustom => 'Egyéni';

  @override
  String get settings_frequency => 'Frekvencia (MHz)';

  @override
  String get settings_frequencyHelper => '150,0 - 2500,0 MHz';

  @override
  String get settings_frequencyInvalid =>
      'Érvénytelen frekvencia (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Sávszélesség';

  @override
  String get settings_spreadingFactor => 'Szórási tényező';

  @override
  String get settings_codingRate => 'Kódolási sebesség';

  @override
  String get settings_txPower => 'TX teljesítmény (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min–$max dBm';
  }

  @override
  String get settings_txPowerInvalid =>
      'Érvénytelen TX teljesítmény (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Hálózaton kívüli ismétlési mód';

  @override
  String get settings_clientRepeatDescription =>
      'Lehetővé teszi, hogy ez az eszköz továbbítsa a csomagokat. Olyan helyeken való használatra készült, ahol nincs átjátszó-lefedettség.\n\nEz a mód korlátozott frekvenciakészletet használ. Ha BEKAPCSOLJA, valószínűleg elveszíti a kapcsolatot a tágabb mesh hálózattal. Minden csomópontnak, amellyel kommunikál, ugyanazt a frekvenciát, sávszélességet és szórási tényezőt (SF) kell használnia. Csak a kódolási sebesség (CR) térhet el.';

  @override
  String get settings_clientRepeatSwitch => 'Ismétlési mód';

  @override
  String get settings_clientRepeatNote =>
      'Megjegyzés: Ha KIKAPCSOLJA, visszaáll az előző frekvencia. Ha ezután nem tud csatlakozni a mesh hálózathoz, ellenőrizze az előbeállításokat/paramétereket.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return '$freq MHz frekvencia beállítva a hálózaton kívüli ismétléshez';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'A hálózaton kívüli ismétlés 433, 869 vagy 918 MHz frekvenciát igényel';

  @override
  String settings_error(String message) {
    return 'Hiba: $message';
  }

  @override
  String get appSettings_title => 'Alkalmazásbeállítások';

  @override
  String get appSettings_appearance => 'Megjelenés';

  @override
  String get appSettings_theme => 'Téma';

  @override
  String get appSettings_themeSystem => 'Rendszer alapértelmezett';

  @override
  String get appSettings_themeLight => 'Világos';

  @override
  String get appSettings_themeDark => 'Sötét';

  @override
  String get appSettings_colorTheme => 'Színtéma';

  @override
  String get appSettings_holidayAnimations => 'Ünnepi üzenet-animációk';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Denevérek, pulyka, Mikulás vagy tűzijáték, ha valaki ünnepi jókívánságot küld';

  @override
  String get themes_title => 'Témák';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Alapszínek, a Világos / Sötét beállítást követi';

  @override
  String get themes_builtIn => 'Beépített';

  @override
  String get themes_holidays => 'Ünnepek';

  @override
  String get themes_holidayAutoSwitch => 'Automatikus váltás';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Minden ünnep témáját használja az ünnep előtt 17 nappal kezdve, magán az ünnepen is';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'A(z) $holiday téma automatikusan be van kapcsolva. Az ünnep után visszaáll a saját témád.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Automatikusan bekapcsolva';

  @override
  String get themes_myThemes => 'Saját témáim';

  @override
  String get themes_myThemesEmpty =>
      'Készíts saját témát egy háttér és egy kiemelőszín kiválasztásával.';

  @override
  String get themes_create => 'Téma létrehozása';

  @override
  String get themes_import => 'Téma importálása';

  @override
  String get themes_importHint => 'Illeszd be a téma kódját';

  @override
  String get themes_importInvalid => 'Ez nem érvényes témakód';

  @override
  String themes_imported(String name) {
    return 'A(z) „$name” téma hozzáadva';
  }

  @override
  String get themes_customize => 'Másolat testreszabása';

  @override
  String get themes_copyCode => 'Témakód másolása';

  @override
  String get themes_codeCopied => 'Témakód másolva';

  @override
  String themes_deleteConfirm(String name) {
    return 'Törlöd a(z) „$name” témát?';
  }

  @override
  String themes_copyName(String name) {
    return '$name másolata';
  }

  @override
  String get themes_newTitle => 'Új téma';

  @override
  String get themes_editTitle => 'Téma szerkesztése';

  @override
  String get themes_name => 'Név';

  @override
  String get themes_nameRequired => 'Adj nevet a témádnak';

  @override
  String get themes_background => 'Háttér';

  @override
  String get themes_backgroundHelp => 'Sötét háttérrel sötét téma lesz';

  @override
  String get themes_accent => 'Kiemelőszín';

  @override
  String get themes_accentHelp =>
      'Gombok, kiemelések és a saját üzenetbuborékaid';

  @override
  String get themes_hexColor => 'Hexa színkód';

  @override
  String get themes_preview => 'Előnézet';

  @override
  String get themes_previewIncoming => 'Van valaki a hálón ma este?';

  @override
  String get themes_previewOutgoing => 'Hangosan és tisztán!';

  @override
  String get themes_previewSwitch => 'Értesítések';

  @override
  String get themes_lowContrast =>
      'A kiemelőszín nehezen látszik ezen a háttéren';

  @override
  String get themes_saveAndUse => 'Mentés és használat';

  @override
  String get themes_icons => 'Ikonok';

  @override
  String get themes_iconsHelp =>
      'Koppints egy ikonra, hogy másik ikonra vagy saját képre cseréld';

  @override
  String get themes_iconChanged => 'Módosítva';

  @override
  String get themes_iconSend => 'Küldés gomb';

  @override
  String get themes_iconRepeater => 'Átjátszók';

  @override
  String get themes_iconRoom => 'Szobák';

  @override
  String get themes_iconSensor => 'Érzékelők';

  @override
  String get themes_mapMarkers => 'Térképjelölők';

  @override
  String get themes_mapMarkersHelp =>
      'Cseréld le a csomópontok és a te jelölődet a térképen';

  @override
  String get themes_iconUsePicture => 'Kép használata';

  @override
  String get themes_iconReset => 'Alapértelmezett ikon használata';

  @override
  String get themes_iconPictureFailed => 'Ezt a képet nem sikerült használni';

  @override
  String get themes_exportFile => 'Exportálás fájlba';

  @override
  String get themes_exportAll => 'Témáim exportálása';

  @override
  String get themes_importFile => 'Importálás fájlból';

  @override
  String get themes_pasteCode => 'Témakód beillesztése';

  @override
  String get themes_exportFailed => 'A témákat nem sikerült exportálni';

  @override
  String themes_importFileResult(int count) {
    return '$count téma importálva';
  }

  @override
  String get themes_importFileNone => 'Nem található téma ebben a fájlban';

  @override
  String get chatBackground_title => 'Csevegés háttere';

  @override
  String get chatBackground_thisChatOnly => 'Csak ennél a csevegésnél';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'A(z) „$name” témád minden csevegésben beállítja a hátteret. Kapcsold ki ezt a témában, hogy ezt használhasd.';
  }

  @override
  String get chatBackground_none => 'Nincs';

  @override
  String get chatBackground_picture => 'Kép';

  @override
  String get chatBackground_choosePicture => 'Kép kiválasztása';

  @override
  String get chatBackground_pictureFailed =>
      'Ezt a képet nem sikerült használni';

  @override
  String get chatBackground_fade => 'Halványítás';

  @override
  String get themes_chatBackground => 'Csevegés háttere';

  @override
  String get themes_chatBackgroundHelp =>
      'Azokban a csevegésekben jelenik meg, amelyeknek nincs saját hátterük';

  @override
  String get themes_chatBackgroundEverywhere => 'Használat minden csevegésben';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Az egyes csevegésekhez beállított hátteret is felülírja';

  @override
  String get appSettings_language => 'Nyelv';

  @override
  String get appSettings_languageSystem => 'Rendszer alapértelmezett';

  @override
  String get appSettings_languageEn => 'angol';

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
  String get repeater_pathHashModeOption0 => '1 bájt';

  @override
  String get repeater_pathHashModeOption1 => '2 bájt';

  @override
  String get repeater_pathHashModeOption2 => '3 bájt';

  @override
  String get repeater_pathHashModeOption3 => '4 bájt';

  @override
  String get settings_pathHashModeHelper =>
      'Az egyes csomópontok azonosítójának mérete az ezen rádió által küldött flood csomagok útvonalában:\n\n- 1 bájt: 256 egyedi azonosító, legfeljebb 64 ugrás. \"ab\".\n- 2 bájt: 65 ezer egyedi azonosító, legfeljebb 32 ugrás. \"ab12\".\n- 3 bájt: 16 millió egyedi azonosító, legfeljebb 21 ugrás. \"ab12cd\".\n\nA nagyobb azonosítók csökkentik az ütközéseket, de a v1.14-nél régebbi firmware-t futtató átjátszók eldobják a 2 és 3 bájtos azonosítót használó csomagokat.';

  @override
  String settings_requiresFirmware(String version) {
    return '$version vagy újabb firmware szükséges';
  }

  @override
  String get appSettings_channelMinHops =>
      'A csatornaüzenetek újraküldése, amíg elég messzire nem jutnak';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Ha az üzenet nem érkezik vissza elég átjátszón keresztül, küldje el újra. Több adásidőt igényel.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Szükséges ugrások: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-szer',
      one: '1-szer',
    );
    return 'Legfeljebb $_temp0 újraküldés';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'A közeli különböző átjátszókat is számolja';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count különböző közeli átjátszó',
      one: '1 közeli átjátszó',
    );
    return 'Az üzenetet elküldöttnek tekinti, ha $_temp0 továbbítja, még ha nem is hallja, hogy tovább halad.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Teljes átjátszó útvonal megjelenítése az üzenetekben';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Az ismétlések számát és az átviteli időket is megjeleníti. Hosszan nyomja meg az üzenetet, majd válassza az Útvonal lehetőséget a teljes részletekért.';

  @override
  String get appSettings_regionOnHopsLine => 'Régió az ugrásszám mellett';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'A csatornaüzenet régiója az ugrásszámmal azonos sorban jelenik meg, nem alatta.';

  @override
  String get appSettings_showCompressionIndicator => 'Tömörítésjelző';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Ikon megjelenítése a SMAZ-szal tömörített üzeneteken.';

  @override
  String get appSettings_notifications => 'Értesítések';

  @override
  String get appSettings_enableNotifications => 'Értesítések engedélyezése';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Értesítések fogadása üzenetekről és hirdetésekről';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Értesítési engedély megtagadva';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Letiltva ebben a böngészőben. Engedélyezze az értesítéseket ehhez a webhelyhez a böngésző beállításaiban';

  @override
  String get notificationHint_title => 'Kapjon értesítést az új üzenetekről';

  @override
  String get notificationHint_body =>
      'A böngésző engedélyt kér az értesítésekhez';

  @override
  String get notificationHint_turnOn => 'Bekapcsolás';

  @override
  String get appSettings_notificationsEnabled => 'Értesítések engedélyezve';

  @override
  String get appSettings_notificationsDisabled => 'Az értesítések letiltva';

  @override
  String get appSettings_messageNotifications => 'Üzenetértesítések';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Értesítés megjelenítése új üzenetek fogadásakor';

  @override
  String get appSettings_batteryOptimization => 'Háttérben futó tevékenység';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Állítsa be a MeshCore Open alkalmazást az akkumulátorbeállításokban a „Ne optimalizálja” értékre, hogy az üzenetek a háttérben is érkezzenek';

  @override
  String get appSettings_channelMessageNotifications =>
      'Csatorna üzenetek értesítései';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Értesítés megjelenítése csatornaüzenetek fogadásakor';

  @override
  String get appSettings_advertisementNotifications => 'Hirdetési értesítések';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Értesítés megjelenítése új csomópontok felfedezésekor';

  @override
  String get appLock_title => 'Alkalmazászár';

  @override
  String get appLock_enable => 'MeshCore Open zárolása';

  @override
  String get appLock_enableSubtitle =>
      'Megnyitáskor ujjlenyomat, arc vagy eszközkód kérése';

  @override
  String get appLock_delay => 'Zárolás ennyi idő után';

  @override
  String get appLock_immediately => 'Azonnal';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perc',
      one: '$count perc',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count óra',
      one: '$count óra',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Feloldás';

  @override
  String get appLock_reason => 'MeshCore Open feloldása';

  @override
  String get appLock_tooManyAttempts =>
      'Túl sok próbálkozás. Próbálja újra később.';

  @override
  String get appLock_noScreenLock =>
      'Először állítson be képernyőzárat ezen az eszközön.';

  @override
  String get appLock_systemAndroid =>
      'Az eszköz maga is tud alkalmazásokat zárolni. Beállításainak megnyitása';

  @override
  String get appLock_systemIos =>
      'Tartsd lenyomva az alkalmazás ikonját a Főképernyőn, majd válaszd a Face ID, a Touch ID vagy a jelkód megkövetelését. Ez az értesítések előnézetét is elrejti.';

  @override
  String get appSettings_messaging => 'Üzenetküldés';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Útvonal törlése a Max. újrapróbálkozásnál';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'A kapcsolat mentett útvonalának visszaállítása, ha minden küldési próbálkozás sikertelen';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Az útvonalak törlődnek, ha minden küldési próbálkozás sikertelen';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Az útvonalak nem törlődnek automatikusan';

  @override
  String get appSettings_autoRouteRotation => 'Automatikus útvonalváltás';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Minden közvetlen próbálkozásnál másik ismert útvonalat próbál. A későbbiek Flood. Kikapcsolva a kapcsolat jelenlegi útvonalát használja.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Az automatikus útvonalforgatás engedélyezve';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Az automatikus útvonalforgatás letiltva';

  @override
  String get appSettings_maxMessageRetries =>
      'Üzenet újrapróbálkozások maximális száma';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Az üzenet sikertelenként való megjelölése előtti újrapróbálkozások száma';

  @override
  String appSettings_directRetries(int count) {
    return 'Közvetlen próbálkozások: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Hányszor próbáljon ismert útvonalat. Akkor is beállítható, ha az automatikus útvonalváltás ki van kapcsolva.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Flood próbálkozások: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Hányszor használjon Floodot. A Flood több adásidőt használ. Bekapcsolt váltásnál a közvetlen próbálkozások után jönnek.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Bejelentkezési próbálkozások: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Hányszor próbáljon bejelentkezni egy átjátszóra vagy room szerverre, mielőtt feladja.';

  @override
  String get appSettings_repeatersAndRooms => 'Átjátszók és szobák';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Átjátszó órájának szinkronizálása belépéskor';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Sikeres átjátszó-belépés után clock sync megy ki. Minden átjátszó továbbra lehet Alapértelmezett, Be vagy Ki.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Jelszómező fókuszba';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'Átjátszó vagy szoba belépésének megnyitásakor a kurzor az üres jelszómezőbe kerül. Kikapcsolva a párbeszéd látható marad, amíg meg nem érinti a mezőt.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Átjátszó- és szobabeállítások visszaállítása';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Visszaállítja a szakasz beállításait. Az egyes átjátszóknál mentett választás megmarad.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Átjátszó- és szobabeállítások visszaállítva';

  @override
  String get appSettings_ipfsImageLinks => 'IPFS-szolgáltató beállítása';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'URL-képek (vagy fájlok) feltöltése IPFS-szolgáltatóval, fogadás az alapértelmezett átjárón keresztül';

  @override
  String get appSettings_loadLinkImages => 'Képek betöltése hivatkozásokból';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'A hivatkozásokban lévő képek megjelenítése az üzenetekben. A kép betöltése megosztja az IP-címét a képet tároló webhellyel.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Hivatkozott képek megjelenítése minden csevegésben';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'A hivatkozott képek betöltése minden csevegésben, ha ott nem kapcsolta ki. Ez minden csevegésben megosztja az IP-címét a képtárolókkal.';

  @override
  String get appSettings_publicIpfsGateway => 'Nyilvános átjáró';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Kikapcsolva';

  @override
  String get appSettings_ipfsGatewayCustom => 'Egyéni (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Feltöltési szolgáltató';

  @override
  String get appSettings_uploadIpfsGateway => 'Feltöltési átjáró';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Átjáró a kép vagy fájl URL-hivatkozásként való megosztásához. Hagyja üresen az ipfs: formátumhoz, amelyet más kliensek esetleg nem tudnak megnyitni.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Feltöltési végpont';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'A fájlok feltöltéséhez használt API-végpont';

  @override
  String get appSettings_uploadIpfsApiKey => 'Feltöltési API-kulcs';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'A nyilvános átjáró az ipfs: formátumú képeket tölti le. A feltöltési átjáró a feltöltött URL-képek vagy fájlok megosztási hivatkozásait hozza létre.';

  @override
  String get appSettings_battery => 'Akkumulátor';

  @override
  String get appSettings_batteryChemistry => 'Akkumulátor kémia';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Beállítás eszközenként ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'A választáshoz csatlakozzon egy eszközhöz';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2 V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2 V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (kisütési görbe)';

  @override
  String get appSettings_batteryFullReference =>
      'Teljes töltés referenciaértéke';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Nincs beállítva, a mért értékek változatlanul kerülnek felhasználásra';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV számít 100%-nak';
  }

  @override
  String get appSettings_batteryFullReferenceSet =>
      'Jelenlegi érték használata';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Teljes töltés referenciaértékének törlése';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Törli a referenciaértéket? Újat csak közvetlenül teljes feltöltés után lehet felvenni.';

  @override
  String get appSettings_mapDisplay => 'Térkép megjelenítése';

  @override
  String get appSettings_showRepeaters => 'Átjátszók megjelenítése';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Az átjátszó csomópontok megjelenítése a térképen';

  @override
  String get appSettings_showChatNodes => 'Chat csomópontok megjelenítése';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'A csevegési csomópontok megjelenítése a térképen';

  @override
  String get appSettings_showOtherNodes => 'Más csomópontok megjelenítése';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Más csomóponttípusok megjelenítése a térképen';

  @override
  String get appSettings_showOnlineLinks =>
      'Online térkép kapcsolatainak megjelenítése';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'A csomópontok közötti kapcsolatvonalak megjelenítése az online térképről';

  @override
  String get appSettings_useOnlineMapForPaths =>
      'Online térkép használata az útvonalakhoz';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Az üzenetek útvonalának összeállításakor az online térképen szereplő ismétlők helyét használja';

  @override
  String get appSettings_timeFilter => 'Időszűrő';

  @override
  String get appSettings_timeFilterShowAll =>
      'Az összes csomópont megjelenítése';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Az elmúlt $hours óra csomópontjainak megjelenítése';
  }

  @override
  String get appSettings_mapTimeFilter => 'Térkép időszűrő';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Ezen az időn belül felfedezett csomópontok megjelenítése:';

  @override
  String get appSettings_allTime => 'Mindig';

  @override
  String get appSettings_lastHour => 'Utolsó óra';

  @override
  String get appSettings_last6Hours => 'Utolsó 6 óra';

  @override
  String get appSettings_last24Hours => 'Az elmúlt 24 óra';

  @override
  String get appSettings_lastWeek => 'Elmúlt hét';

  @override
  String get appSettings_rasterTileSource => 'Raszteres csempeforrás';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia végpont';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API-kulcs';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'A Stadia Maps használatához kötelező';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Konfigurálva: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Adja meg a Stadia Maps API-kulcsát. Az alkalmazás ezt használja raszteres csempekérésekhez.';

  @override
  String get appSettings_offlineMapCache => 'Offline térképgyorsítótár';

  @override
  String get appSettings_unitsTitle => 'Egységek';

  @override
  String get appSettings_unitsMetric => 'Metrikus (m/km)';

  @override
  String get appSettings_unitsImperial => 'Angolszász (ft/mi)';

  @override
  String get appSettings_noAreaSelected => 'Nincs kiválasztott terület';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Kijelölt terület (nagyítás $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Hibakeresés';

  @override
  String get appSettings_appDebugLogging =>
      'Alkalmazások hibakeresési naplózása';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'A hibaelhárításhoz naplózza az alkalmazás hibakeresési üzeneteit';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Alkalmazások hibakeresési naplózása engedélyezve';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Az alkalmazáshibakeresési naplózás letiltva';

  @override
  String get contacts_title => 'Kapcsolatok';

  @override
  String get contacts_noContacts => 'Még nincsenek elérhetőségek';

  @override
  String get contacts_contactsWillAppear =>
      'A névjegyek akkor jelennek meg, amikor az eszközök hirdetnek';

  @override
  String get contacts_unread => 'Nem olvasott';

  @override
  String get contacts_searchContactsNoNumber => 'Névjegyek keresése...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Keresés a $number$str névjegyekben...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Keresés a $number$str Kedvencek között...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Keresés a $number$str felhasználók között...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Keresés a $number$str átjátszók között...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Keresés a $number$str szobaszervereken...';
  }

  @override
  String get contacts_noUnreadContacts => 'Nincsenek olvasatlan névjegyek';

  @override
  String get contacts_noContactsFound => 'Nem található névjegy vagy csoport';

  @override
  String get contacts_storageFull =>
      'A csomópont névjegytárhelye megtelt. Új csomópontokat nem lehet hozzáadni, amíg nem távolít el névjegyeket.';

  @override
  String get contacts_deleteContact => 'Névjegy törlése';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Eltávolítja a $contactName alkalmazást a névjegyek közül?';
  }

  @override
  String get contacts_removeFromContacts => 'Eltávolítás a névjegyek közül';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName átkerül a Felfedezett kapcsolatok közé. A csevegési előzmények és a telemetria törlődnek.';
  }

  @override
  String get contacts_keepChatHistory => 'A csevegés előzményeinek megőrzése';

  @override
  String get contacts_remove => 'Eltávolítás';

  @override
  String get contacts_removeAutoAddNote =>
      'A rádiód automatikusan hozzáadja ezt a névjegytípust, ezért a következő hirdetésekor visszakerül. Az eltávolítás megtartásához kapcsold ki az automatikus hozzáadást a Névjegyek beállításaiban.';

  @override
  String get contacts_removeFailed =>
      'A rádió nem erősítette meg az eltávolítást. A névjegy nem lett eltávolítva.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Közelben felfedezve ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Azok a csomópontok, amelyeket a rádió hall, de még nem adt hozzá, a Felfedezett kapcsolatok listáján szerepelnek';

  @override
  String get contacts_manageRepeater => 'Repeater kezelése';

  @override
  String get contacts_manageRoom => 'Szobaszerver kezelése';

  @override
  String get contacts_roomLogin => 'Szobaszerver bejelentkezés';

  @override
  String get contacts_openChat => 'Nyissa meg a Chat lehetőséget';

  @override
  String get contacts_editGroup => 'Csoport szerkesztése';

  @override
  String get contacts_deleteGroup => 'Csoport törlése';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Eltávolítja a következőt: \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Új csoport';

  @override
  String get contacts_moreOptions => 'További lehetőségek';

  @override
  String get contacts_searchOpen => 'Névjegyek keresése';

  @override
  String get contacts_searchClose => 'Keresés bezárása';

  @override
  String get contacts_groupName => 'Csoport neve';

  @override
  String get contacts_groupNameRequired => 'A csoportnév megadása kötelező';

  @override
  String get contacts_groupNameReserved => 'Ez a csoportnév fenntartva';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'A \"$name\" csoport már létezik';
  }

  @override
  String get contacts_filterContacts => 'Névjegyek szűrése...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Egyetlen névjegy sem felel meg a szűrőnek';

  @override
  String get contacts_noMembers => 'Nincsenek tagok';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Jelenlegi tagok ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Kapcsolatok hozzáadása';

  @override
  String contacts_groupRemoveMember(String name) {
    return '$name eltávolítása a csoportból';
  }

  @override
  String contacts_groupAddMember(String name) {
    return '$name hozzáadása a csoporthoz';
  }

  @override
  String get contacts_lastSeenNow => 'nemrég';

  @override
  String get contacts_lastSeenNever => 'még nem hallották';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 óra';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours óra';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 nap';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days nap';
  }

  @override
  String get contact_info => 'Elérhetőségi adatok';

  @override
  String get contact_settings => 'Kapcsolati beállítások';

  @override
  String get contact_telemetry => 'Telemetria';

  @override
  String get contact_lastSeen => 'Utoljára látott';

  @override
  String get contact_clearChat => 'Csevegés törlése';

  @override
  String get contact_teleBase => 'Telemetriai bázis';

  @override
  String get contact_teleBaseSubtitle =>
      'Az akkumulátor töltöttségi szintjének és az alapvető telemetria megosztásának engedélyezése';

  @override
  String get contact_teleLoc => 'Telemetriás hely';

  @override
  String get contact_teleLocSubtitle =>
      'Helyadatok megosztásának engedélyezése';

  @override
  String get contact_teleEnv => 'Telemetriai környezet';

  @override
  String get contact_teleEnvSubtitle =>
      'A környezetérzékelő adatainak megosztásának engedélyezése';

  @override
  String get channels_title => 'Csatornák';

  @override
  String get channels_noChannelsConfigured =>
      'Nincsenek konfigurálva csatornák';

  @override
  String get channels_addPublicChannel => 'Nyilvános csatorna hozzáadása';

  @override
  String get channels_searchChannels => 'Csatornák keresése...';

  @override
  String get channels_noChannelsFound => 'Nem található csatorna';

  @override
  String channels_channelIndex(int index) {
    return 'Csatorna $index';
  }

  @override
  String get channels_public => 'Nyilvános';

  @override
  String channels_via(String path) {
    return 'ezen keresztül: $path';
  }

  @override
  String get channels_private => 'Magán';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Csatlakozás meglévőhöz';

  @override
  String get channels_addSectionCreate => 'Új létrehozása';

  @override
  String get channels_dragToReorder => 'Húzza az átrendezéshez';

  @override
  String get channels_editChannel => 'Csatorna szerkesztése';

  @override
  String get channels_notificationSettings => 'Értesítési beállítások';

  @override
  String get channels_notifyAll => 'Összes üzenet';

  @override
  String get channels_notifyMentionsOnly => 'Csak említések';

  @override
  String get channels_notifyNone => 'Némít';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Értesítések: $mode';
  }

  @override
  String get channels_muteChannel => 'Csatorna némítása';

  @override
  String get channels_unmuteChannel => 'Csatorna némításának feloldása';

  @override
  String get channels_markRead => 'Megjelölés olvasottként';

  @override
  String get channels_markedRead => 'A csatorna olvasottként megjelölve';

  @override
  String get channels_markAllRead => 'Összes megjelölése olvasottként';

  @override
  String get channels_markAllReadConfirm =>
      'Megjelöli az összes csatornát olvasottként? Ezt nem lehet visszavonni.';

  @override
  String get channels_deleteChannel => 'Csatorna törlése';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Törli a következőt: \"$name\"? Ezt nem lehet visszavonni.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Nem sikerült törölni a \"$name\" csatornát';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'A \"$name\" csatorna törölve';
  }

  @override
  String get channels_addChannel => 'Csatorna hozzáadása lehetőségre';

  @override
  String get channels_channelIndexLabel => 'Csatorna indexe';

  @override
  String get channels_channelName => 'Csatorna neve';

  @override
  String get channels_usePublicChannel => 'Nyilvános csatorna használata';

  @override
  String get channels_standardPublicPsk => 'Normál nyilvános PSK';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Véletlenszerű PSK generálása';

  @override
  String get channels_enterChannelName => 'Kérjük, adja meg a csatorna nevét';

  @override
  String get channels_pskMustBe32Hex =>
      'A PSK-nak 32 hexadecimális karakterből kell állnia';

  @override
  String channels_channelAdded(String name) {
    return 'A \"$name\" csatorna hozzáadva';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Csatorna szerkesztése $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat beállítás';

  @override
  String get channels_cyr2latSettingsSubheading => 'A helyettesítők listája';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Szerkessze a karaktercsere JSON-konfigurációját';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON cseretérkép';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Érvénytelen JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'A \"$name\" csatorna frissítve';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat profil hozzáadása';

  @override
  String get settings_cyr2latProfileName => 'Profil neve';

  @override
  String get settings_cyr2latProfileNameEmpty => 'A profilnév nem lehet üres';

  @override
  String get settings_cyr2latProfileAdded => 'A profil sikeresen hozzáadva';

  @override
  String get settings_cyr2latProfileUpdated => 'A profil sikeresen frissítve';

  @override
  String get settings_cyr2latProfileEdit => 'Szerkessze a Cyr2Lat profilt';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat profil törlése';

  @override
  String get settings_cyr2latProfileDeleted => 'A profil sikeresen törölve';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Biztos benne, hogy törölni kívánja a(z) \"$name\" profilt?';
  }

  @override
  String get channels_publicChannelAdded => 'Nyilvános csatorna hozzáadva';

  @override
  String get channels_noFreeSlots => 'Minden csatornahely foglalt';

  @override
  String get channels_sortBy => 'Rendezés';

  @override
  String get channels_sortManual => 'Kézikönyv';

  @override
  String get channels_sortAZ => 'A-Z';

  @override
  String get channels_sortLatestMessages => 'Legújabb üzenetek';

  @override
  String get channels_sortUnread => 'Nem olvasott';

  @override
  String get channels_createPrivateChannel =>
      'Hozzon létre egy privát csatornát';

  @override
  String get channels_createPrivateChannelDesc => 'Titkos kulccsal biztosítva.';

  @override
  String get channels_joinPrivateChannel => 'Csatlakozz egy privát csatornához';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Adjon meg kézzel egy titkos kulcsot.';

  @override
  String get channels_joinPublicChannel =>
      'Csatlakozzon a nyilvános csatornához';

  @override
  String get channels_joinPublicChannelDesc =>
      'Bárki csatlakozhat ehhez a csatornához.';

  @override
  String get channels_joinHashtagChannel =>
      'Csatlakozz egy Hashtag csatornához';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Bárki csatlakozhat a hashtag csatornákhoz.';

  @override
  String get channels_scanQrCode => 'QR-kód beolvasása';

  @override
  String get channels_scanQrCodeComingSoon => 'Hamarosan';

  @override
  String get channels_scanQrCodeDesc =>
      'Csatlakozz csatornához vagy közösséghez a QR-kódja alapján.';

  @override
  String get channels_scanQrInstructions =>
      'Irányítsd a kamerát egy csatorna vagy közösség QR-kódjára';

  @override
  String get channels_invalidQrCode =>
      'Nem MeshCore csatorna vagy közösség QR-kódja';

  @override
  String get channels_qrAddFailed =>
      'Nem sikerült hozzáadni a csatornát vagy csatlakozni a közösséghez';

  @override
  String get channels_joinChannelTitle => 'Csatlakozás csatornához';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Hozzáadod a(z) \"$name\" csatornát a rádiódhoz?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return 'A(z) \"$name\" már a rádiódon van';
  }

  @override
  String get channels_enterHashtag => 'Írja be a hashtaget';

  @override
  String get channels_hashtagHint => 'például #csapat';

  @override
  String channels_regionSetTo(String region) {
    return 'Régió: $region';
  }

  @override
  String get channels_regionNotSet => 'Tájékoztetés: nem';

  @override
  String get channels_regionSelect_Title => 'Válassz egy regionot';

  @override
  String get channels_clearRegion => 'Kéres kör';

  @override
  String get channels_regionDefaultSuffix => '(alapértelmezett)';

  @override
  String get channels_regionRadioDefaultSuffix => '(rádió alapértelmezése)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Ez a rádió a táj nélküli flood üzeneteket az alapértelmezett tájában küldi: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'A csatorna flood üzeneteit csak a kiválasztott táj átjátszói továbbítják.';

  @override
  String get channels_regionEmpty => 'Még nincsenek tájak.';

  @override
  String get channels_manageRegions => 'Tájak kezelése';

  @override
  String get chat_noMessages => 'Még nincsenek üzenetek';

  @override
  String get chatSearch_tooltip => 'Üzenetek keresése';

  @override
  String get chatSearch_hint => 'Üzenetek keresése';

  @override
  String get chatSearch_close => 'Keresés bezárása';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count találat',
      one: '1 találat',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Nincs egyező üzenet';

  @override
  String get chatSearch_noResultsHint =>
      'Próbálj másik szót, vagy ellenőrizd a helyesírást';

  @override
  String get chatSearch_jumpFailed =>
      'Ez az üzenet nem található a csevegésben';

  @override
  String get chat_sendMessage => 'Üzenet küldése';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Üzenet küldése a következő címre: $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'A kezdéshez küldjön üzenetet';

  @override
  String get chat_originalMessageNotFound => 'Az eredeti üzenet nem található';

  @override
  String chat_replyingTo(String name) {
    return 'Válasz erre: $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Válasz erre: $name';
  }

  @override
  String get chat_location => 'hely';

  @override
  String get chat_typeMessage => 'Írjon be egy üzenetet...';

  @override
  String get chat_futureTimestampWarning =>
      'Az üzenet időpontja a jövőben van, ezért a feladó órája hibás lehet. Az érkezés sorrendjében látható.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Az üzenet túl hosszú (max. $maxBytes bájt).';
  }

  @override
  String get chat_messageCopied => 'Üzenet másolva';

  @override
  String get chat_messageDeleted => 'Üzenet törölve';

  @override
  String get chat_bookmark => 'Könyvjelző';

  @override
  String get chat_removeBookmark => 'Könyvjelző eltávolítása';

  @override
  String get chat_showBookmarks => 'Könyvjelzők megjelenítése';

  @override
  String get bookmarks_title => 'Könyvjelzők';

  @override
  String get bookmarks_empty => 'Nincs könyvjelzős üzenet';

  @override
  String get bookmarks_channel => 'Csatorna';

  @override
  String get bookmarks_contact => 'Kapcsolat';

  @override
  String get bookmarks_remove => 'Könyvjelző eltávolítása';

  @override
  String get bookmarks_removeConfirmTitle => 'Könyvjelző eltávolítása';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Eltávolítja ezt az üzenetet a könyvjelzők közül?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Könyvjelzők eltávolítása';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Eltávolít $count üzenetet a könyvjelzők közül?';
  }

  @override
  String get chat_selectMessages => 'Üzenetek kijelölése';

  @override
  String chat_selectedCount(int count) {
    return '$count kijelölve';
  }

  @override
  String get chat_selectAll => 'Összes kijelölése';

  @override
  String get chat_clearSelection => 'Kijelölés törlése';

  @override
  String get chat_deleteSelectedTitle => 'Törli az üzeneteket?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Törli a(z) $count üzenetet erről az eszközről?',
      one: 'Törli az 1 üzenetet erről az eszközről?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üzenet törölve',
      one: '1 üzenet törölve',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üzenet spamként megjelölve',
      one: '1 üzenet spamként megjelölve',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üzenet nem spamként megjelölve',
      one: '1 üzenet nem spamként megjelölve',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Üzenet újrapróbálkozása';

  @override
  String chat_retryCount(int current, int max) {
    return 'Próbálja újra $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Küldési művelet kiválasztása';

  @override
  String get chat_sendGif => 'GIF küldése';

  @override
  String get chat_shareMyLocation => 'Saját helyem megosztása';

  @override
  String get chat_noRadioLocation => 'A rádiónak nincs beállított helye';

  @override
  String get chat_removeGif => 'GIF eltávolítása';

  @override
  String get chat_cancelReply => 'Válasz visszavonása';

  @override
  String get chat_sendImageLora => 'Kis felbontású kép küldése rádión';

  @override
  String get chat_sendImageIpfs => 'Kép vagy fájl küldése IPFS-en';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Az IPFS-feltöltés sikertelen: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Először állítson be egy IPFS-feltöltési szolgáltatót az Alkalmazásbeállításokban.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'A kiválasztott fájl üres.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'Az IPFS-feltöltési végpontnak teljes http:// vagy https:// címnek kell lennie. Ellenőrizze az Alkalmazásbeállításokban.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'A Pinatához API-kulcs vagy JWT szükséges. Adja meg az Alkalmazásbeállításokban.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'A Filebase-hez API-token szükséges. Adja meg az Alkalmazásbeállításokban.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'A Kubo feltöltési végpontnak /api/v0/add-ra kell végződnie. Ellenőrizze az Alkalmazásbeállításokban.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Nincs elég hely a képhivatkozásnak. Rövidítse az üzenetet, majd próbálja újra.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'A képhivatkozás hozzáadva, de az üzenet túl hosszú lett. Küldés előtt rövidítse le.';

  @override
  String get chat_imagePickFailed => 'Ezt a képet nem sikerült megnyitni';

  @override
  String get chat_receivedGif => 'GIF-ot kapott';

  @override
  String get chat_reply => 'Válasz';

  @override
  String get chat_resend => 'Újraküldés';

  @override
  String get chat_resendSelectedTitle => 'Újraküldi az üzeneteket?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Újraküldi a kijelölt $count kimenő üzenetet ennek a névjegynek?',
      one: 'Újraküldi a kijelölt 1 kimenő üzenetet ennek a névjegynek?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Reakció hozzáadása';

  @override
  String get chat_me => 'Nekem';

  @override
  String get reaction_report => 'Emoji reakciók';

  @override
  String get emojiCategorySmileys => 'Hangulatjelek';

  @override
  String get emojiCategoryGestures => 'Gesztusok';

  @override
  String get emojiCategoryHearts => 'Szívek';

  @override
  String get emojiCategoryObjects => 'Objektumok';

  @override
  String get gifPicker_title => 'Válassz egy GIF-et';

  @override
  String get gifPicker_searchHint => 'GIF-ek keresése...';

  @override
  String get gifPicker_poweredBy => 'Üzemeltető: GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Nem található GIF';

  @override
  String get gifPicker_failedLoad => 'Nem sikerült betölteni a GIF-eket';

  @override
  String get gifPicker_failedSearch => 'Nem sikerült a GIF-ek keresése';

  @override
  String get gifPicker_noInternet => 'Nincs internet kapcsolat';

  @override
  String get debugLog_appTitle => 'Alkalmazás hibakeresési naplója';

  @override
  String get debugLog_bleTitle => 'BLE hibakeresési napló';

  @override
  String get debugLog_copyLog => 'Napló másolása';

  @override
  String get debugLog_clearLog => 'Napló törlése';

  @override
  String get debugLog_copied => 'Hibakeresési napló másolva';

  @override
  String get debugLog_bleCopied => 'BLE napló másolva';

  @override
  String get debugLog_noEntries => 'Még nincsenek hibakeresési naplók';

  @override
  String get debugLog_enableInSettings =>
      'Engedélyezze az alkalmazás hibakeresési bejelentkezési beállításait';

  @override
  String get debugLog_frames => 'Keretek';

  @override
  String get debugLog_rawLogRx => 'Nyers Log-RX';

  @override
  String get debugLog_noBleActivity => 'Még nincs BLE tevékenység';

  @override
  String debugFrame_length(int count) {
    return 'Keret hossza: $count bájt';
  }

  @override
  String debugFrame_command(String value) {
    return 'Parancs: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Szöveges üzenet keret:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Cél PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Időbélyeg: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Zászlók: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Szöveg típusa: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Egyszerű';

  @override
  String debugFrame_text(String text) {
    return '- Szöveg: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hex dump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ugrások',
      one: 'ugrás',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Távolítsa el az útvonalat';

  @override
  String get chat_noPathHistoryYet =>
      'Még nincs úttörténet.\nÜzenet küldése utak felfedezéséhez.';

  @override
  String get chat_pathCleared =>
      'Út megtisztítva. A következő üzenet újra felfedezi az útvonalat.';

  @override
  String get chat_fullPath => 'Teljes útvonal';

  @override
  String get routing_title => 'Útválasztás';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Kézi';

  @override
  String get routing_modeDirect => 'Közvetlen';

  @override
  String get routing_modeAutoHint =>
      'Automatikusan kiválasztja a legismertebb utat, és flood módot használ, ha nem ismert.';

  @override
  String get routing_modeFloodHint =>
      'Minden átjátszón keresztül sugároz. A legmegbízhatóbb, de több műsoridőt használ.';

  @override
  String get routing_modeManualHint =>
      'Mindig pontosan az Ön által megadott útvonalon küld.';

  @override
  String get routing_modeDirectHint =>
      'Mindig közvetlenül ennek a névjegynek küld, átjátszó ugrások nélkül. Akkor használja, ha rádiótávolságon belül van.';

  @override
  String get routing_currentRoute => 'Jelenlegi útvonal';

  @override
  String get routing_directNoHops => 'Közvetlen – nincs átjátszó ugrás';

  @override
  String get routing_noPathYet =>
      'Még nincs út. A következő üzenet flood módban megy.';

  @override
  String get routing_floodBroadcast => 'Minden átjátszón keresztül sugározd';

  @override
  String get routing_editPath => 'Útvonal szerkesztése';

  @override
  String get routing_forgetPath => 'Felejtsd el az utat';

  @override
  String get routing_knownPaths => 'Ismert utak';

  @override
  String get routing_knownPathsHint =>
      'Koppintson egy elérési útra a váltáshoz.';

  @override
  String get routing_inUse => 'Használatban';

  @override
  String get routing_qualityStrong => 'Erős első ugrás';

  @override
  String get routing_qualityGood => 'Jó első ugrás';

  @override
  String get routing_qualityFair => 'Tisztességes első ugrás';

  @override
  String get routing_qualityWorked => 'Szállított';

  @override
  String get routing_qualityFlood => 'Flood útján hallott';

  @override
  String get routing_qualityUntested => 'Nem tesztelt';

  @override
  String routing_lastWorked(String when) {
    return 'dolgozott $when';
  }

  @override
  String get routing_neverWorked => 'soha nem erősítették meg';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes kézbesítve, $failures sikertelen';
  }

  @override
  String get routing_floodDelivery => 'Flood szállítás';

  @override
  String get pathEditor_title => 'Építsd meg az útvonalat';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count 64 ugrásból';
  }

  @override
  String get pathEditor_noHops =>
      'Még nincs ugrás. Koppintson az alábbi átjátszókra, ha sorrendben szeretné felvenni őket, vagy mentse ugrás nélkül a közvetlen küldéshez.';

  @override
  String get pathEditor_addHops => 'Sorrendben adjuk hozzá az ugrásokat';

  @override
  String get pathEditor_searchRepeaters => 'Ismétlő keresése';

  @override
  String get pathEditor_advancedHex => 'Haladó: nyers hexadecimális útvonal';

  @override
  String get pathEditor_hexLabel => 'Hexadecimális előtagok';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count hexadecimális karakter ugrásonként, vesszővel elválasztva';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Érvénytelen: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximum 64 ugrás';

  @override
  String get pathEditor_usePath => 'Használja ezt az utat';

  @override
  String get pathEditor_removeHop => 'Távolítsa el az ugrást';

  @override
  String get pathEditor_unknownHop => 'Ismeretlen átjátszó';

  @override
  String get chat_pathSavedLocally =>
      'Helyben mentve. Csatlakozás a szinkronizáláshoz.';

  @override
  String get chat_pathDeviceConfirmed => 'Az eszköz megerősítve.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Az eszköz még nincs megerősítve.';

  @override
  String get chat_type => 'Írja be';

  @override
  String get chat_path => 'Útvonal';

  @override
  String get chat_viewPathOnMap => 'Útvonal megtekintése a térképen';

  @override
  String get chat_publicKey => 'Nyilvános kulcs';

  @override
  String get chat_floodForced => 'Flood (kényszerített)';

  @override
  String get chat_directForced => 'Közvetlen (kényszerített)';

  @override
  String chat_hopsForced(int count) {
    return '$count ugrás (kényszerített)';
  }

  @override
  String get chat_floodAuto => 'Flood (automatikus)';

  @override
  String get chat_direct => 'Közvetlen';

  @override
  String get chat_poiShared => 'POI megosztva';

  @override
  String get contactShare_headerOutgoing => 'Megosztottál egy névjegyet';

  @override
  String get contactShare_headerIncoming => 'Megosztott egy névjegyet';

  @override
  String get contactShare_add => 'Névjegy hozzáadása';

  @override
  String get contactShare_adding => 'Névjegy hozzáadása...';

  @override
  String get contactShare_saved => 'Mentve';

  @override
  String get contactShare_addAgain => 'Hozzáadás újra';

  @override
  String get contactShare_isYou => 'Ez te vagy';

  @override
  String get contactShare_shareAction => 'Névjegy megosztása';

  @override
  String get contactShare_pickerTitle => 'Névjegy megosztása';

  @override
  String get contactShare_myContact => 'Saját névjegyem';

  @override
  String get contactShare_searchHint => 'Névjegyek keresése';

  @override
  String get contactShare_noContacts => 'Nem található névjegy';

  @override
  String contactShare_preview(String name) {
    return 'Megosztott névjegy: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Megosztott egy névjegyet: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Olvasatlan: $count';
  }

  @override
  String get chat_markAsUnread => 'Megjelölés olvasatlanként';

  @override
  String get chat_newMessages => 'Új üzenetek';

  @override
  String get chat_today => 'Ma';

  @override
  String get chat_yesterday => 'Tegnap';

  @override
  String get chat_openLink => 'Link megnyitása?';

  @override
  String get chat_openLinkConfirmation =>
      'Meg akarja nyitni ezt a hivatkozást a böngészőjében?';

  @override
  String get chat_open => 'Nyitott';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Nem sikerült megnyitni a linket: $url';
  }

  @override
  String get chat_invalidLink => 'Érvénytelen linkformátum';

  @override
  String get map_title => 'Csomópont térkép';

  @override
  String get map_searchHint =>
      'Keresés a csomópont nevében vagy azonosítójában';

  @override
  String get map_activity => 'Tevékenység';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Legutóbbi';

  @override
  String get map_stale => 'Állott';

  @override
  String get map_visible => 'Látható';

  @override
  String get map_hidden => 'Rejtett';

  @override
  String get map_centerOnNode => 'Középre a csomóponton';

  @override
  String get map_centerOnMe => 'Középre a saját helyemre';

  @override
  String get map_details => 'Részletek';

  @override
  String map_contactRemoved(String name) {
    return '$name eltávolítva a névjegyek közül';
  }

  @override
  String get map_noGps => 'Nincs GPS';

  @override
  String get map_noResults => 'Nincsenek megfelelő csomópontok';

  @override
  String get map_lineOfSight => 'Látóvonal';

  @override
  String get map_losScreenTitle => 'Látóvonal';

  @override
  String get map_noNodesWithLocation =>
      'Nincsenek helyadatokkal rendelkező csomópontok';

  @override
  String get map_noNodesLocationHint =>
      'Nincsenek friss helyzetű csomópontok. Bővítse az időszűrőt, vagy állítsa be a saját helyét a Beállításokban.';

  @override
  String get map_nodesNeedGps =>
      'A csomópontoknak meg kell osztaniuk GPS-koordinátáikat\nhogy megjelenjen a térképen';

  @override
  String map_nodesCount(int count) {
    return 'Csomópontok: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pins: $count';
  }

  @override
  String get map_chat => 'Csevegés';

  @override
  String get map_repeater => 'Ismétlő';

  @override
  String get map_room => 'Szoba';

  @override
  String get map_sensor => 'Érzékelő';

  @override
  String get map_pinDm => 'Pin (DM)';

  @override
  String get map_pinPrivate => 'Pin (privát)';

  @override
  String get map_pinPublic => 'Pin (nyilvános)';

  @override
  String get map_lastSeen => 'Utoljára látott';

  @override
  String get map_from => 'Tól';

  @override
  String get map_source => 'Forrás';

  @override
  String get map_flags => 'Zászlók';

  @override
  String get map_type => 'Írja be';

  @override
  String get map_path => 'Útvonal';

  @override
  String get map_location => 'hely';

  @override
  String get map_estLocation => 'Becsült hely';

  @override
  String get map_publicKey => 'Nyilvános kulcs';

  @override
  String get map_publicKeyPrefixHint => 'pl. ab12';

  @override
  String get map_shareMarkerHere => 'Oszd meg a jelölőt itt';

  @override
  String get map_setAsMyLocation => 'Beállítás helyemként';

  @override
  String get map_pinLabel => 'Kitűzött címke';

  @override
  String get map_label => 'Címke';

  @override
  String get map_labelUpdateHint =>
      'Ha ugyanazt a címkét használja, mint korábban, a jelölő frissül a MeshCore Open-t használó címzetteknél.';

  @override
  String get map_pointOfInterest => 'Érdekes pont';

  @override
  String get map_sendToContact => 'Elküldés a kapcsolattartónak';

  @override
  String get map_sendToChannel => 'Küldés a csatornára';

  @override
  String get map_noChannelsAvailable => 'Nincs elérhető csatorna';

  @override
  String get map_publicLocationShare => 'Nyilvános helymegosztás';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Arra készül, hogy megosszon egy helyet itt: $channelLabel. Ez a csatorna nyilvános, és a PSK birtokában bárki láthatja.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Csatlakozzon egy eszközhöz a jelölők megosztásához';

  @override
  String get map_filterNodes => 'Csomópontok szűrése';

  @override
  String get map_nodeTypes => 'Csomópont típusok';

  @override
  String get map_chatNodes => 'Chat csomópontok';

  @override
  String get map_repeaters => 'Ismétlők';

  @override
  String get map_otherNodes => 'Egyéb csomópontok';

  @override
  String get map_showOnlineLinks =>
      'Online térkép kapcsolatainak megjelenítése';

  @override
  String get map_showOverlaps => 'Repeater Key átfedések';

  @override
  String get map_keyPrefix => 'Kulcselőtag';

  @override
  String get map_filterByKeyPrefix => 'Szűrés kulcs előtagja szerint';

  @override
  String get map_publicKeyPrefix => 'Nyilvános kulcs előtagja';

  @override
  String get map_markers => 'Jelölők';

  @override
  String get map_showSharedMarkers => 'Megosztott jelölők megjelenítése';

  @override
  String get map_showGuessedLocations =>
      'Talált csomópont-helyek megjelenítése';

  @override
  String get map_clusterNodes => 'Közeli csomópontok csoportosítása';

  @override
  String get map_groupChip => 'Csoportok';

  @override
  String get map_clusterNodesSubtitle =>
      'Kicsinyített nézetben a közeli csomópontok egyetlen számozott körként jelennek meg';

  @override
  String get map_showDiscoveryContacts => 'Felfedezési névjegyek megjelenítése';

  @override
  String get map_guessedLocation => 'Talált hely';

  @override
  String get map_lastSeenTime => 'Utoljára látott időpont';

  @override
  String get map_sharedPin => 'Megosztott gombostű';

  @override
  String get map_sharedAt => 'Megosztva';

  @override
  String get map_joinRoom => 'Csatlakozz a szobához';

  @override
  String get map_manageRepeater => 'Repeater kezelése';

  @override
  String get map_manageServer => 'Kiszolgáló kezelése';

  @override
  String get map_tapToAdd =>
      'Érintse meg a csomópontokat, hogy hozzáadja őket az útvonalhoz.';

  @override
  String get map_runTrace => 'Futtatási útvonal nyomkövetése';

  @override
  String get map_runTraceWithReturnPath => 'Térj vissza ugyanazon az úton.';

  @override
  String get map_removeLast => 'Utolsó eltávolítása';

  @override
  String get map_pathTraceCancelled => 'Útvonal nyomkövetés törölve.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Koppints további csomópontokra ugrások hozzáadásához, válaszd ki a nyomkövetés visszatérését, majd koppints az Útvonal-nyomkövetés indítása gombra.';

  @override
  String get map_pathTraceModeRoundTrip => 'Oda-vissza';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'A nyomkövetés ezeken az ugrásokon át megy ki, és ugyanazon az úton jön vissza.';

  @override
  String get map_pathTraceModeAsEntered => 'Megadott sorrendben';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'A nyomkövetés pontosan ezeket az ugrásokat követi. A hozzád visszavezető ugrásokat magadnak kell hozzáadnod.';

  @override
  String get map_pathTraceViewLast => 'Utolsó eredmény megtekintése';

  @override
  String get manualTrace_menuItem => 'Útvonal-nyomkövetés hashek alapján';

  @override
  String get manualTrace_inputLabel => 'Átjátszó hashek';

  @override
  String manualTrace_helper(String example) {
    return 'Példa: $example. Vesszővel vagy szóközzel válaszd el.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Ugrások ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Ismeretlen csomópont';

  @override
  String get manualTrace_enterHashes => 'Add meg a hasheket';

  @override
  String get manualTrace_run => 'Útvonal-nyomkövetés indítása';

  @override
  String get manualTrace_notConnected =>
      'Csatlakozz egy rádióhoz a nyomkövetés indításához';

  @override
  String get manualTrace_errorInvalidHex =>
      'Csak hexadecimális karakterek (0-9, A-F) engedélyezettek';

  @override
  String get manualTrace_errorOddLength =>
      'Minden hashnek páros számú hexadecimális karakterből kell állnia, az ugrásmérettel egyezően';

  @override
  String get manualTrace_errorMixedWidths =>
      'Minden hashnek azonos hosszúságúnak kell lennie';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'A hasheknek 1, 2 vagy 3 bájtosnak kell lenniük (2, 4 vagy 6 hexadecimális karakter)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Az útvonal túl hosszú (legfeljebb $max bájt)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Túl sok ugrás egyetlen nyomkövetési kéréshez. Távolíts el néhány ugrást, vagy válaszd a „Megadott sorrendben” lehetőséget.';

  @override
  String get mapCache_title => 'Offline térképgyorsítótár';

  @override
  String get mapCache_selectAreaFirst =>
      'Válassza ki a gyorsítótárba helyezendő területet';

  @override
  String get mapCache_noTilesToDownload =>
      'Ehhez a területhez nem lehet letölteni csempét';

  @override
  String get mapCache_downloadTilesTitle => 'Csempe letöltése';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Letölti a $count csempét offline használatra?';
  }

  @override
  String get mapCache_downloadAction => 'Letöltés';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Gyorsítótárazott $count csempe';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Gyorsítótárazott $downloaded csempe ($failed sikertelen)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Offline gyorsítótár törlése';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Eltávolítja az összes gyorsítótárazott térképcsempét?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline gyorsítótár törölve';

  @override
  String get mapCache_noAreaSelected => 'Nincs kiválasztott terület';

  @override
  String get mapCache_cacheArea => 'Gyorsítótár terület';

  @override
  String get mapCache_useCurrentView => 'Az aktuális nézet használata';

  @override
  String get mapCache_zoomRange => 'Zoom tartomány';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Becsült csempék: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Letöltve $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Letöltés csempe';

  @override
  String get mapCache_clearCacheButton => 'Törölje a gyorsítótárat';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Sikertelen letöltések: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Gyorsítótárazott csempék';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Gyorsítótárazott csempék összegzése';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Az offline tömeges letöltés le van tiltva ehhez: $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Az offline tömeges letöltés le van tiltva ehhez: $source az alkalmazás ezen konfigurációjában.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Forrás: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Gyorsítótárazott csempék a forráshoz: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Gyorsítótárazva a kijelölt területen/nagyításnál: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Becsült gyorsítótár-méret: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'É $north, D $south, K $east, Ny $west';
  }

  @override
  String get time_justNow => 'Éppen most';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes perce';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hoursórája';
  }

  @override
  String time_daysAgo(int days) {
    return '${days}napja';
  }

  @override
  String get time_hour => 'óra';

  @override
  String get time_hours => 'óra';

  @override
  String get time_day => 'nap';

  @override
  String get time_days => 'napokon';

  @override
  String get time_week => 'hét';

  @override
  String get time_weeks => 'hét';

  @override
  String get time_month => 'hónap';

  @override
  String get time_months => 'hónap';

  @override
  String get time_minutes => 'jegyzőkönyv';

  @override
  String get time_allTime => 'Minden idők';

  @override
  String get dialog_disconnect => 'Leválasztás';

  @override
  String get dialog_disconnectConfirm =>
      'Biztosan le akarja kapcsolni ezt az eszközt?';

  @override
  String get login_repeaterLogin => 'Ismétlő bejelentkezés';

  @override
  String get login_roomLogin => 'Szobaszerver bejelentkezés';

  @override
  String get login_password => 'Jelszó';

  @override
  String get login_enterPassword => 'Adja meg a jelszót';

  @override
  String get login_showPassword => 'Jelszó megjelenítése';

  @override
  String get login_hidePassword => 'Jelszó elrejtése';

  @override
  String get login_savePassword => 'Jelszó mentése';

  @override
  String get login_savePasswordSubtitle =>
      'A jelszó el lesz mentve ezen az eszközön';

  @override
  String get login_repeaterDescription =>
      'Az adminisztrátori jelszó feloldja a beállításokat és a CLI-t. A vendégjelszó (vagy üresen hagyva) csak az állapotot mutatja.';

  @override
  String get login_roomDescription =>
      'Adja meg a szoba jelszavát a vendég vagy adminisztrátori hozzáféréshez.';

  @override
  String get login_advanced => 'Fejlett';

  @override
  String get login_routing => 'Útválasztás';

  @override
  String get login_routingMode => 'Útválasztási mód';

  @override
  String get login_autoUseSavedPath =>
      'Automatikus (mentett útvonal használata)';

  @override
  String get login_forceFloodMode => 'Flood mód kényszerítése';

  @override
  String get login_managePaths => 'Útvonalak kezelése';

  @override
  String get login_login => 'Bejelentkezés';

  @override
  String login_attempt(int current, int max) {
    return 'Kísérlet $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Sikertelen bejelentkezés: $error';
  }

  @override
  String get login_failedMessage =>
      'Sikertelen bejelentkezés. Vagy hibás a jelszó, vagy az átjátszó nem érhető el.';

  @override
  String get common_reload => 'Újratöltés';

  @override
  String get common_clear => 'Világos';

  @override
  String get common_reset => 'Visszaállítás';

  @override
  String get common_clearSearch => 'Keresés törlése';

  @override
  String get path_currentPathLabel => 'Jelenlegi útvonal';

  @override
  String get path_noRepeatersFound =>
      'Nem található átjátszó vagy szobaszerver.';

  @override
  String get repeater_management => 'Átjátszó kezelése';

  @override
  String get room_management => 'Szobaszerver-kezelés';

  @override
  String get repeater_guest => 'Átjátszó információ';

  @override
  String get room_guest => 'Szobaszerver információ';

  @override
  String get repeater_managementTools => 'Kezelőeszközök';

  @override
  String get repeater_guestTools => 'Vendégeszközök';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'VENDÉG';

  @override
  String get repeater_status => 'Állapot';

  @override
  String get repeater_statusSubtitle =>
      'Tekintse meg az átjátszó állapotát, a statisztikákat és a szomszédokat';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Tekintse meg az érzékelők telemetriáját és a rendszerstatisztikát';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Parancsok küldése az átjátszónak';

  @override
  String get repeater_neighbors => 'Szomszédok';

  @override
  String get repeater_neighborsSubtitle =>
      'Tekintse meg a nulla ugrású szomszédokat.';

  @override
  String get repeater_settings => 'Beállítások';

  @override
  String get repeater_settingsSubtitle => 'Állítsa be az átjátszó paramétereit';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Óra szinkronizálás bejelentkezés után';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Az Alapértelmezett az alkalmazás Átjátszók és szobák beállítását követi. A Be és a Ki csak erre az átjátszóra vonatkozik.';

  @override
  String get repeater_clockSyncDefault => 'Alapért.';

  @override
  String get repeater_clockSyncOn => 'Be';

  @override
  String get repeater_clockSyncOff => 'Ki';

  @override
  String get repeater_statusTitle => 'Átjátszó állapota';

  @override
  String get repeater_routingMode => 'Útválasztási mód';

  @override
  String get repeater_refresh => 'Frissítés';

  @override
  String get repeater_statusRequestTimeout =>
      'Az állapotkérés túllépte az időkorlátot.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Hiba az állapot betöltésekor: $error';
  }

  @override
  String get repeater_systemInformation => 'Rendszerinformációk';

  @override
  String get repeater_battery => 'Akkumulátor';

  @override
  String get repeater_clockAtLogin => 'Óra (bejelentkezéskor)';

  @override
  String get repeater_uptime => 'Üzemidő';

  @override
  String get repeater_queueLength => 'Sor hossza';

  @override
  String get repeater_debugFlags => 'Hibakeresési jelzők';

  @override
  String get repeater_radioStatistics => 'Rádióstatisztika';

  @override
  String get repeater_lastRssi => 'Utolsó RSSI';

  @override
  String get repeater_lastSnr => 'Utolsó SNR';

  @override
  String get repeater_noiseFloor => 'Zajpadló';

  @override
  String get repeater_txAirtime => 'TX adásidő';

  @override
  String get repeater_rxAirtime => 'RX adásidő';

  @override
  String get repeater_chanUtil => 'Csatornahasználat';

  @override
  String get repeater_packetStatistics => 'Csomagstatisztika';

  @override
  String get repeater_sent => 'Küldött';

  @override
  String get repeater_received => 'Fogadva';

  @override
  String get repeater_duplicates => 'Ismétlődések';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days nap $hoursó ${minutes}p ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '$hoursó ${minutes}p ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Összesen: $total, Flood: $flood, Közvetlen: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Összesen: $total, Flood: $flood, Közvetlen: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Közvetlen: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Összesen: $total';
  }

  @override
  String get repeater_settingsTitle => 'Átjátszó beállításai';

  @override
  String get repeater_basicSettings => 'Alapbeállítások';

  @override
  String get repeater_repeaterName => 'Átjátszó neve';

  @override
  String get repeater_repeaterNameHelper => 'Az átjátszó megjelenítési neve';

  @override
  String get repeater_adminPassword => 'Admin jelszó';

  @override
  String get repeater_adminPasswordHelper => 'Teljes hozzáférési jelszó';

  @override
  String get repeater_guestPassword => 'Vendégjelszó';

  @override
  String get repeater_guestPasswordHelper =>
      'Csak olvasható hozzáférési jelszó';

  @override
  String get repeater_radioSettings => 'Rádióbeállítások';

  @override
  String get repeater_frequencyMhz => 'Frekvencia (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX teljesítmény';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Sávszélesség';

  @override
  String get repeater_spreadingFactor => 'Szórási tényező';

  @override
  String get repeater_codingRate => 'Kódolási arány';

  @override
  String get repeater_locationSettings => 'Helybeállítások';

  @override
  String get repeater_latitude => 'Földrajzi szélesség';

  @override
  String get repeater_latitudeHelper => 'Tizedfokok (pl. 37,7749)';

  @override
  String get repeater_longitude => 'Földrajzi hosszúság';

  @override
  String get repeater_longitudeHelper => 'Tizedfokok (pl. -122,4194)';

  @override
  String get repeater_features => 'Jellemzők';

  @override
  String get repeater_packetForwarding => 'Csomagtovábbítás';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Az átjátszó engedélyezése a csomagok továbbításához';

  @override
  String get repeater_guestAccess => 'Vendég hozzáférés';

  @override
  String get repeater_guestAccessSubtitle =>
      'Csak olvasási hozzáférés engedélyezése a vendégek számára';

  @override
  String get repeater_privacyMode => 'Adatvédelmi mód';

  @override
  String get repeater_privacyModeSubtitle =>
      'Név/hely elrejtése a hirdetésekben';

  @override
  String get repeater_advertisementSettings => 'Hirdetésbeállítások';

  @override
  String get repeater_localAdvertInterval => 'Helyi hirdetési intervallum';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String get repeater_floodAdvertInterval => 'Flood hirdetési intervallum';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours óra';
  }

  @override
  String get repeater_encryptedAdvertInterval => 'Titkosított hirdetési időköz';

  @override
  String get repeater_dangerZone => 'Veszélyzóna';

  @override
  String get repeater_rebootRepeater => 'Átjátszó újraindítása';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Indítsa újra az átjátszó eszközt';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Biztosan újraindítja ezt az átjátszót?';

  @override
  String get repeater_regenerateIdentityKey => 'Identitáskulcs újragenerálása';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Új nyilvános/privát kulcspár létrehozása';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Ez új identitást generál az átjátszó számára. Folytatja?';

  @override
  String get repeater_eraseFileSystem => 'Fájlrendszer törlése';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formázza meg az átjátszó fájlrendszert';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'FIGYELMEZTETÉS: Ezzel törli az átjátszón lévő összes adatot. Ezt nem lehet visszavonni!';

  @override
  String get repeater_eraseSerialOnly =>
      'A törlés csak soros konzolon érhető el.';

  @override
  String repeater_commandSent(String command) {
    return 'Parancs elküldve: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Hiba a parancs küldésekor: $error';
  }

  @override
  String get repeater_confirm => 'Erősítse meg';

  @override
  String get repeater_settingsSaved => 'A beállítások sikeresen elmentve';

  @override
  String get repeater_rxGain => 'Megnövelt RX erősítés';

  @override
  String get repeater_rxGainHelper =>
      'Nagyobb érzékenység, nagyobb áramfelvétel (csak SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Multi-ACK';

  @override
  String get repeater_multiAcksSubtitle =>
      'Nyugtázza az üzeneteket több úton a jobb kézbesítés érdekében';

  @override
  String get repeater_networkHealth => 'Hálózat állapota';

  @override
  String get repeater_loopDetect => 'Hurokérzékelés';

  @override
  String get repeater_loopDetectHelper =>
      'Dobd el az útválasztó huroknak tűnő flood csomagokat';

  @override
  String get repeater_loopDetectOff => 'Ki';

  @override
  String get repeater_loopDetectMinimal => 'Minimális';

  @override
  String get repeater_loopDetectModerate => 'Mérsékelt';

  @override
  String get repeater_loopDetectStrict => 'Szigorú';

  @override
  String get repeater_dutyCycle => 'Üzemi ciklus';

  @override
  String get repeater_dutyCycleHelper => 'Az adásidő maximális százaléka';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Üzemeltető információ';

  @override
  String get repeater_ownerInfoHelper =>
      'Nyilvános metaadatok ehhez az átjátszóhoz';

  @override
  String get repeater_floodMax => 'Flood max ugrás';

  @override
  String get repeater_floodMaxHelper =>
      'Maximum ugrások, amelyeket egy flood csomag utazhat (0-64)';

  @override
  String get repeater_advancedSettings => 'Speciális';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Finomhangolási beállítások tapasztalt üzemeltetőknek';

  @override
  String get repeater_pathHashMode => 'Azonosító-hash mérete';

  @override
  String get repeater_pathHashModeHelper =>
      'Ennek az átjátszónak az azonosítója az általa küldött hirdetések útvonalában: 1 bájt (256 azonosító, legfeljebb 64 ugrás), 2 bájt (65 ezer azonosító, legfeljebb 32 ugrás), 3 bájt (16 millió azonosító, legfeljebb 21 ugrás). A továbbítást nem befolyásolja; a v1.14+ átjátszók minden méretet továbbítanak, de a régebbi firmware eldobja a 2 vagy 3 bájtos azonosítójú csomagokat.';

  @override
  String get repeater_keySettings => 'Azonosítókulcsok módosítása';

  @override
  String get repeater_keySettingsSubtitle =>
      'A nyilvános/privát kulcspár módosítása';

  @override
  String get repeater_prvKey => 'Privát kulcs';

  @override
  String get repeater_prvKeyHelper =>
      'Új privát kulcs az átjátszóhoz, 128 karakteres hexadecimális karakterlánc.';

  @override
  String get repeater_generatePrvKey => 'Véletlenszerű kulcspár generálása';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Kulcspár keresésének megszakítása';

  @override
  String get repeater_pubKey => 'Nyilvános kulcs';

  @override
  String get repeater_pubKeyHelper =>
      'Ez a létrehozott privát kulcshoz tartozó nyilvános kulcs. Közvetlenül nem állítható be.';

  @override
  String get repeater_pubKeyPrefix => 'Kívánt előtag';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Olyan nyilvános kulcsot keres, amely ezekkel a hexadecimális számjegyekkel kezdődik. Várható próbálkozások száma: $tries.';
  }

  @override
  String get repeater_txDelay => 'Flood TX késleltetés';

  @override
  String get repeater_txDelayHelper =>
      'Újraküldési térköz a flood forgalomhoz, a csomag adásidejének szorzójaként (0-2, alapértelmezett 0,5). Magasabb = kevesebb ütközés, de lassabb szállítás.';

  @override
  String get repeater_directTxDelay => 'Közvetlen TX késleltetés';

  @override
  String get repeater_directTxDelayHelper =>
      'A közvetlen (nem flood) forgalom újraküldési térköze a csomag adásidejének szorzójaként (0-2, alapértelmezett 0,3).';

  @override
  String get repeater_intThresh => 'Interferencia küszöb';

  @override
  String get repeater_intThreshHelper =>
      'A rádió zajszint-kalibrációjának átadott küszöbérték, amely felett a rádió elutasítja az interferenciát. A 0 letiltja – csak akkor emelje, ha zajos sávban RX hibákat lát.';

  @override
  String get repeater_agcResetInterval => 'AGC reset intervallum';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Milyen gyakran kell visszaállítani a rádió automatikus erősítésszabályozását, hogy helyreálljon a beragadt erősítési állapotból. A másodpercek, 4 többszörösére csökkentve. 0 letiltja az időszakos visszaállításokat.';

  @override
  String get repeater_actionsTitle => 'Műveletek';

  @override
  String get repeater_sendAdvert => 'Flood hirdetés küldése';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Küldjön flood hirdetést a hálózaton keresztül';

  @override
  String get repeater_sendAdvertZeroHop => 'Zéró ugrású hirdetés küldése';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Egyugrásos hirdetés sugárzása (közvetítés nélkül)';

  @override
  String get repeater_clockSync => 'Óra szinkronizálása most';

  @override
  String get repeater_clockSyncSubtitle =>
      'A telefon idejének átküldése az átjátszóra';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action sikerült';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action sikertelen: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'A beállítások mentve – az érvénybe lépéshez indítsa újra az átjátszót';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Néhány beállítás nem sikerült: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Hiba a beállítások mentésekor: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Frissítse a rádióbeállításokat';

  @override
  String get repeater_refreshPrivacyMode => 'Frissítse az adatvédelmi módot';

  @override
  String get repeater_refreshAll => 'Összes frissítése';

  @override
  String get repeater_settingsNotLoaded =>
      'A beállításokat még nem töltöttük le erről az átjátszóról.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Néhány beállítást nem sikerült betölteni. Az újrapróbálkozáshoz használja a frissítés gombokat.';

  @override
  String repeater_refreshed(String label) {
    return '$label frissítve';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Hiba a $label frissítésekor';
  }

  @override
  String get repeater_cliTitle => 'Átjátszó CLI';

  @override
  String get repeater_debugNextCommand => 'Következő parancs hibakeresése';

  @override
  String get repeater_commandHelp => 'Parancssúgó';

  @override
  String get repeater_clearHistory => 'Törölje az előzményeket';

  @override
  String get repeater_noCommandsSent => 'Még nem küldtek parancsot';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Írjon be egy parancsot alább, vagy használjon gyorsparancsokat';

  @override
  String get repeater_enterCommandHint => 'Írja be a parancsot...';

  @override
  String get repeater_previousCommand => 'Előző parancs';

  @override
  String get repeater_nextCommand => 'Következő parancs';

  @override
  String get repeater_enterCommandFirst => 'Először írjon be egy parancsot';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI parancskeret';

  @override
  String repeater_cliCommandError(String error) {
    return 'Hiba: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Név lekérése';

  @override
  String get repeater_cliQuickGetRadio => 'Rádió lekérése';

  @override
  String get repeater_cliQuickGetTx => 'TX lekérése';

  @override
  String get repeater_cliQuickNeighbors => 'Szomszédok';

  @override
  String get repeater_cliQuickVersion => 'Verzió';

  @override
  String get repeater_cliQuickAdvertise => 'Hirdetés';

  @override
  String get repeater_cliQuickClock => 'Óra';

  @override
  String get repeater_cliQuickClockSync => 'Óra szinkronizálás';

  @override
  String get repeater_cliQuickDiscovery => 'Fedezze fel a szomszédokat';

  @override
  String get repeater_cliHelpAdvert => 'Hirdetési csomagot küld';

  @override
  String get repeater_cliHelpReboot =>
      'Újraindítja az eszközt. (megjegyzendő, hogy \"Időtúllépés\" jelenik meg, ami normális)';

  @override
  String get repeater_cliHelpClock =>
      'Megjeleníti az aktuális időt az eszköz órájánként.';

  @override
  String get repeater_cliHelpPassword =>
      'Új rendszergazdai jelszót állít be az eszközhöz.';

  @override
  String get repeater_cliHelpVersion =>
      'Megmutatja az eszköz verzióját és a firmware felépítési dátumát.';

  @override
  String get repeater_cliHelpClearStats =>
      'Nullára állítja a különböző statisztikai számlálókat.';

  @override
  String get repeater_cliHelpSetAf => 'Beállítja az adásidő-tényezőt.';

  @override
  String get repeater_cliHelpSetTx =>
      'A LoRa adási teljesítményét dBm-ben állítja be. (újraindítás az alkalmazáshoz)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Engedélyezi vagy letiltja a csomópont átjátszó szerepét.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Szobaszerver) Ha \'be\', akkor az üres jelszó bejelentkezés engedélyezett, de nem lehet postázni a szobába. (csak olvasható)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Beállítja a bejövő flood csomag ugrásainak maximális számát (ha >= max, a csomag nem kerül továbbításra)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Beállítja az interferencia küszöböt (DB-ben). Az alapértelmezett érték 14. Állítsa 0-ra a csatornainterferencia-érzékelés letiltásához.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Beállítja az Auto Gain Controller alaphelyzetbe állításának intervallumát. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Engedélyezi vagy letiltja a „dupla ACK” funkciót.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Beállítja a helyi (nulla ugrású) hirdetési csomag küldésének időzítési időközét percekben. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Beállítja az időzítő intervallumát órákban a flood hirdetési csomag küldéséhez. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Beállítja/frissíti a vendég jelszavát. (Átjátszók esetén a vendégbejelentkezés elküldheti a \"Statisztikák lekérése\" kérést)';

  @override
  String get repeater_cliHelpSetName => 'Beállítja a hirdetés nevét.';

  @override
  String get repeater_cliHelpSetLat =>
      'Beállítja a hirdetéstérkép szélességi fokát. (tizedes fok)';

  @override
  String get repeater_cliHelpSetLon =>
      'Beállítja a hirdetési térkép hosszúsági fokát. (tizedes fok)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Teljesen új rádióparamétereket állít be, és elmenti a beállításokhoz. Az alkalmazáshoz \"reboot\" parancs szükséges.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Beállítja a (kísérleti) bázist (az effektushoz > 1-nek kell lennie) a fogadott csomagok enyhe késleltetéséhez, a jelerősség/pontszám alapján. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Beállít egy tényezőt, megszorozva az adásidővel egy flood módú csomaghoz és egy véletlenszerű résrendszerhez, hogy késleltesse a továbbítását. (az ütközések valószínűségének csökkentése érdekében)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Ugyanaz, mint a txdelay, de véletlenszerű késleltetés alkalmazására a közvetlen módú csomagok továbbítására.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Híd engedélyezése/letiltása.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Állítsa be a késleltetést a csomagok újraküldése előtt.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Válassza ki, hogy a híd a fogadott vagy az elküldött csomagokat küldje-e újra.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Soros kapcsolat átviteli sebességének beállítása rs232 hidakhoz.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Állítsa be a hídtitkot espnow hidakhoz.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Egyéni tényezőt állít be a jelentett akkumulátorfeszültség beállításához (csak bizonyos paneleken támogatott).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Ideiglenes rádióparamétereket állít be a megadott számú percre, majd visszaáll az eredeti rádióparaméterekre. (NEM menti a beállításokba).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Módosítja az ACL-t. Eltávolítja a megfelelő bejegyzést (pubkey előtag alapján), ha az „engedélyek” értéke nulla. Új bejegyzést ad hozzá, ha a pubkey-hex teljes hosszúságú, és jelenleg nincs az ACL-ben. Frissíti a bejegyzést a pubkey előtag egyeztetésével. Az engedélybitek firmware-szerepkörönként változnak, de az alacsony 2 bit a következő: 0 (Vendég), 1 (Csak olvasható), 2 (Olvasás, írás), 3 (Adminisztrátor)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Megjeleníti a híd típusát: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Elindítja a csomagnaplózást a fájlrendszerbe.';

  @override
  String get repeater_cliHelpLogStop =>
      'Leállítja a csomagok naplózását a fájlrendszerbe.';

  @override
  String get repeater_cliHelpLogErase =>
      'Törli a csomagnaplókat a fájlrendszerből.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Megjeleníti a nulla ugrású hirdetéseken keresztül hallható egyéb átjátszó csomópontok listáját. Minden sor id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Eltávolítja az első egyező bejegyzést (a pubkey előtag (hex) alapján) a szomszédok listájából.';

  @override
  String get repeater_cliHelpRegion =>
      '(csak soros) Felsorolja az összes meghatározott régiót és az aktuális flood engedélyeket.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'MEGJEGYZÉS: ez egy speciális többparancsos hívás. Minden következő parancs egy régiónév (szóközökkel behúzva a szülőhierarchiát jelölve, legalább egy szóközzel). Üres sor/parancs küldésével zárható le.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Régiót keres adott név előtaggal (vagy \"*\" a globális hatókörhöz). A válasz a következővel: \"-> régiónév (szülőnév) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Adott névvel rendelkező régiódefiníció hozzáadása vagy frissítése.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Eltávolítja a megadott nevű régiódefiníciót. (pontosan meg kell egyeznie, és nem lehetnek alárendelt régiók)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Beállítja az \'F\'lood engedélyt az adott régióhoz. (\"*\" a globális/örökölt hatókörre)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Eltávolítja az \'F\'lood engedélyt az adott régióhoz. (MEGJEGYZÉS: ebben a szakaszban NEM tanácsos ezt használni a globális/örökölt hatókörön!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Az aktuális „otthoni” régióval válaszol. (Egyelőre sehol nincs alkalmazva, a jövőre fenntartva)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Beállítja az „otthoni” régiót.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Megőrzi a régiólistát/leképezést a tárhelyen.';

  @override
  String get repeater_cliHelpGps =>
      'Megadja a gps állapotát. Ha a gps ki van kapcsolva, csak azt válaszolja, hogy ki; ha be van kapcsolva, akkor ezt válaszolja: be, állapot, fix, műholdak száma';

  @override
  String get repeater_cliHelpGpsOnOff => 'Ki-/bekapcsolja a gps tápellátását.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Szinkronizálja a csomópont idejét a gps órával.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Beállítja a csomópont pozícióját a gps koordinátákra és menti a beállításokat.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Megadja a csomópont helyhirdetési konfigurációját:\n- nincs: ne adja meg a helyet a hirdetésekben\n- megosztás: GPS hely megosztása (a SensorManagerből)\n- preferenciák: a beállításokban tárolt hely hirdetése';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Beállítja a helyhirdetés konfigurációját.';

  @override
  String get repeater_commandsListTitle => 'Parancslista';

  @override
  String get repeater_commandsListNote =>
      'MEGJEGYZÉS: a különféle \"set ...\" parancsokhoz van egy \"get ...\" parancs is.';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid =>
      'Érvénytelen frekvencia (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9-től 30 dBm-ig';

  @override
  String get repeater_recvErrors => 'Vételi hibák';

  @override
  String get room_postsStored => 'Bejegyzések';

  @override
  String get room_postsPushed => 'Kiküldött bejegyzések';

  @override
  String get repeater_cliRegionLoadActive =>
      'Régióbetöltési mód: soronként küldjön egy régiónevet, szóközökkel behúzva a szülője alá (a név után F hozzáadásával engedélyezhető a flood). A sorokra nem érkezik válasz. Egy üres sor küldésével fejezze be, majd a \"region save\" paranccsal mentse az eredményt.';

  @override
  String get repeater_cliRegionLoadHint => 'Régiósor, vagy üres a befejezéshez';

  @override
  String get repeater_cliRegionLoadEnd => '(régióbetöltés vége)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Egy paranccsal régiók láncát határozza meg: minden név az előző alá kerül; a \"name,parent\" hozzáadja a nevet, majd a megadott szülő alatt folytatja. Válaszként a régiólistát adja.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Beállítja a hatókör nélküli flood csomagok továbbításának maximális ugrásszámát (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Beállítja a flood hirdetések továbbításának maximális ugrásszámát (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Megjeleníti a hatókör nélküli flood csomagok maximális ugrásszámát.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Megjeleníti a flood hirdetések maximális ugrásszámát.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Ki-/bekapcsolja a LoRa front-end modul RX erősítését (LNA). Az ezzel nem rendelkező áramkörök válasza \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Ki-/bekapcsolja a LoRa front-end modul TX erősítését (PA). Az ezzel nem rendelkező áramkörök válasza \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Megjeleníti, hogy a LoRa front-end modul RX erősítése be van-e kapcsolva.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Megjeleníti, hogy a LoRa front-end modul TX erősítése be van-e kapcsolva.';

  @override
  String get repeater_bridgeNote =>
      'Csak híddal (RS232 vagy ESP-NOW) épített firmware-en érhető el.';

  @override
  String get repeater_general => 'Általános';

  @override
  String get repeater_settingsCategory => 'Beállítások';

  @override
  String get repeater_bridge => 'Híd';

  @override
  String get repeater_logging => 'Naplózás';

  @override
  String get repeater_neighborsRepeaterOnly => 'Szomszédok (csak átjátszó)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Régiókezelés (csak átjátszó)';

  @override
  String get repeater_regionNote =>
      'Régióparancsok kerültek bevezetésre a régiódefiníciók és engedélyek kezelésére.';

  @override
  String get repeater_gpsManagement => 'GPS kezelés';

  @override
  String get repeater_gpsNote =>
      'A gps parancs bevezetésre került a helyhez kapcsolódó témák kezeléséhez.';

  @override
  String get repeater_getCategory => 'Értékek lekérése';

  @override
  String get repeater_powerMgmt => 'Energiagazdálkodás';

  @override
  String get repeater_sensors => 'Érzékelők';

  @override
  String get repeater_cliHelpPowerOff =>
      'Kikapcsolja a készüléket. (nem várható válasz)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Visszaállítja az órát egy ismert kezdőidőpontra, és újraindítja az eszközt.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Zéró ugrású hirdetést küld (csak a közvetlen szomszédok számára).';

  @override
  String get repeater_cliHelpStartOta =>
      'Elindít egy vezeték nélküli firmware-frissítést a támogatott paneleken.';

  @override
  String get repeater_cliHelpTime =>
      'Beállítja az eszköz óráját a megadott Unix-időbélyegre (másodpercben). Az óra nem állítható visszafelé.';

  @override
  String get repeater_cliHelpBoard =>
      'Megmutatja a panel gyártóját/hardverazonosítóját.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Csomópont-felderítési kérelmet küld a közeli szomszédoknak. (Csak átjátszó)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Megmutatja, hogy az energiatakarékos mód be vagy ki van-e kapcsolva.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Engedélyezi vagy letiltja az energiatakarékos módot (ahol támogatott).';

  @override
  String get repeater_cliHelpErase =>
      '(Csak soros) Formázza az eszköz fájlrendszerét. Törli az összes beállítást és névjegyet.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Beállítja a maximális megengedett adási munkaciklust százalékban (1-100). Belsőleg állítja be az adásidő-tényezőt.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Lecseréli az eszközazonosító privát kulcsot. Az érvénybe lépéshez újraindítás szükséges. Új nyilvános kulcsot generál.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(csak SX126x) Bekapcsolja a megnövelt RX-erősítést a jobb érzékenység érdekében nagyobb áramfelvétel mellett.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Beállítja a hirdetésekben szereplő tulajdonos elérhetőségi adatait. Új sorokhoz használja a „|” jelet.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Beállítja az átjátszó hirdetéseiben használt csomópont-azonosító méretét: 0 = 1 bájt (legfeljebb 64 ugrás), 1 = 2 bájt (legfeljebb 32 ugrás), 2 = 3 bájt (legfeljebb 21 ugrás). A 3 fenntartott. Nem befolyásolja, hogy mely méreteket továbbítja. v1.14+ firmware szükséges.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Beállítja az útválasztási hurok észlelésének érzékenységét: ki, minimális, közepes vagy szigorú.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Csak soros) Gyorsan beállítja csak a frekvenciát. Újraindítás szükséges. A teljes rádióparaméterekhez inkább a „set radio” parancsot használja.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Csak ESPNow bridge) Beállítja a híd által használt WiFi csatornát (1-14).';

  @override
  String get repeater_cliHelpGetName =>
      'Megjeleníti a konfigurált csomópont nevét.';

  @override
  String get repeater_cliHelpGetRole =>
      'Megmutatja a firmware szerepkörét (Repeater, Room Server stb.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Megjeleníti az eszköz nyilvános kulcsát.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Csak soros) Az eszköz privát kulcsát mutatja. Kezelje titokként.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Megmutatja, hogy a csomagtovábbítás (átjátszó szerepkör) be vagy ki van-e kapcsolva.';

  @override
  String get repeater_cliHelpGetTx =>
      'Az aktuális TX teljesítményt mutatja dBm-ben.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Megjeleníti a beállított rádiófrekvenciát MHz-ben.';

  @override
  String get repeater_cliHelpGetRadio =>
      'A teljes rádióparamétereket mutatja: frekvencia, sávszélesség, szórási tényező, kódolási arány.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(csak SX126x) Megjeleníti az RX megnövelt erősítési állapotát.';

  @override
  String get repeater_cliHelpGetAf =>
      'Megmutatja az aktuális adásidő-tényezőt.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Megjeleníti az aktuális megengedett munkaciklust százalékban.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'A csatorna interferencia küszöbértékét mutatja dB-ben.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Az AGC reset intervallumát mutatja másodpercben.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Megmutatja, hogy a dupla ACK mód be van-e kapcsolva (1) vagy ki (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Megmutatja, hogy a vendégek csak olvasási hozzáférése engedélyezett-e.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'A helyi hirdetési intervallumot mutatja percben.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Megjeleníti a flood hirdetés intervallumát órákban.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Megjeleníti a beállított vendégjelszót.';

  @override
  String get repeater_cliHelpGetLat =>
      'Megjeleníti a beállított szélességi fokot.';

  @override
  String get repeater_cliHelpGetLon => 'A beállított hosszúságot mutatja.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Az rxdelay alapértékét mutatja.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Megjeleníti a flood mód txdelay tényezőjét.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'A közvetlen módú txdelay tényezőt mutatja.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Megmutatja a maximális flood ugrás számát.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Megjeleníti a tulajdonos kapcsolatfelvételi adatait.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Megjeleníti a hirdetésekben használt csomópont-azonosító méretét (0 = 1 bájt, 1 = 2 bájt, 2 = 3 bájt).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'A hurokérzékelés érzékenységét mutatja.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Csak soros) Felsorolja a hozzáférés-vezérlési bejegyzéseket az átjátszón.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Megmutatja, hogy a híd engedélyezve van-e.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'A híd késleltetését mutatja ms-ban.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Megmutatja, hogy a híd RX vagy TX csomagokat naplóz-e.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(csak RS232 híd) A híd adatátviteli sebességét mutatja.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(csak ESPNow bridge) A híd WiFi csatornáját mutatja.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Csak ESPNow bridge) Megjeleníti a híd megosztott titkát.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Csak NRF52) A rendszerbetöltő verzióját mutatja.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Az ADC szorzót mutatja (akkumulátor-feszültség skálázás).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Jelzi, hogy a panel támogatja-e az energiagazdálkodást.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Az aktuális áramforrást mutatja: külső vagy akkumulátor.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Megmutatja a legutóbbi alaphelyzetbe állítás és leállítás okait.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Megmutatja a rendszerindítási akkumulátorfeszültséget mV-ban.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Kulcs segítségével beolvassa az egyéni szenzorbeállítást.';

  @override
  String get repeater_cliHelpSensorSet => 'Egyéni szenzorbeállítást ír.';

  @override
  String get repeater_cliHelpSensorList =>
      'Felsorolja az összes egyéni érzékelőbeállítást, oldalszámozással az opcionális kezdőindexből.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Megjeleníti az aktuális alapértelmezett régióhatókört.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Beállítja az alapértelmezett régió hatókört. A törléshez használja a \"<null>\" parancsot.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Felsorolja azokat a régiókat, amelyek lehetővé teszik a flood forgalmat.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Felsorolja azokat a régiókat, amelyek megtagadják a flood forgalmat.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Csak soros) Csomag szintű statisztikákat jelenít meg.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Csak soros) Rádióstatisztikák megjelenítése.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Csak soros) Az alapvető firmware-statisztikák megjelenítése.';

  @override
  String get telemetry_receivedData => 'Fogadott telemetriai adatok';

  @override
  String get telemetry_requestTimeout =>
      'A telemetriai kérés időtúllépése lejárt.';

  @override
  String get telemetry_noData => 'Nincsenek telemetriai adatok.';

  @override
  String get telemetryProfile_title => 'Telemetria-címkék';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Címkék: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Firmware: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'A firmware még nincs beolvasva. Rendszergazdai bejelentkezés után olvassa be.';

  @override
  String get telemetryProfile_automatic => 'Automatikus';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Ehhez a firmware-hez illik: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Egy profil sem illik ehhez a firmware-hez';

  @override
  String get telemetryProfile_none => 'Nincs';

  @override
  String get telemetryProfile_noneSubtitle => 'Egyszerű csatornacímkék';

  @override
  String get telemetryProfile_empty =>
      'Még nincs címkeprofil: nyisson meg fájlt vagy illesszen be JSON-t';

  @override
  String get telemetryProfile_importFile => 'Fájl megnyitása';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Az importálás nem sikerült: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Fájl mentése';

  @override
  String telemetryProfile_saved(String file) {
    return 'Mentve: $file';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'A mentés nem sikerült: $error';
  }

  @override
  String get telemetryProfile_import => 'JSON beillesztése';

  @override
  String get telemetryProfile_importHint =>
      'Illesszen be egy telemetria-címkeprofilt (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return 'Importálva: $name';
  }

  @override
  String get telemetryProfile_export => 'JSON másolása';

  @override
  String telemetryProfile_exported(String name) {
    return '$name JSON-ként másolva';
  }

  @override
  String get telemetryProfile_importedTag => 'Importált';

  @override
  String get telemetryProfile_remove => 'Importált profil eltávolítása';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (az érzékelő ezt küldte: $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Csatorna $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Akkumulátor';

  @override
  String get telemetry_voltageLabel => 'Feszültség';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU hőmérséklet';

  @override
  String get telemetry_temperatureLabel => 'Hőmérséklet';

  @override
  String get telemetry_currentLabel => 'Jelenlegi';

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
  String get telemetry_digitalInputLabel => 'Digitális bemenet';

  @override
  String get telemetry_digitalOutputLabel => 'Digitális kimenet';

  @override
  String get telemetry_analogInputLabel => 'Analóg bemenet';

  @override
  String get telemetry_analogOutputLabel => 'Analóg kimenet';

  @override
  String get telemetry_genericLabel => 'Általános érzékelő';

  @override
  String get telemetry_luminosityLabel => 'Fényesség';

  @override
  String get telemetry_presenceLabel => 'Jelenlét';

  @override
  String get telemetry_humidityLabel => 'Nedvesség';

  @override
  String get telemetry_accelerometerLabel => 'Gyorsulásmérő';

  @override
  String get telemetry_pressureLabel => 'Nyomás';

  @override
  String get telemetry_altitudeLabel => 'Magasság';

  @override
  String get telemetry_frequencyLabel => 'Frekvencia';

  @override
  String get telemetry_percentageLabel => 'Százalék';

  @override
  String get telemetry_concentrationLabel => 'Koncentráció';

  @override
  String get telemetry_powerLabel => 'Hatalom';

  @override
  String get telemetry_distanceLabel => 'Távolság';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Irány';

  @override
  String get telemetry_timeLabel => 'Idő';

  @override
  String get telemetry_gyrometerLabel => 'Girométer';

  @override
  String get telemetry_colourLabel => 'Szín';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Kapcsoló';

  @override
  String get telemetry_polylineLabel => 'Vonallánc';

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
  String get telemetry_error => 'Nem sikerült lekérni az adatokat';

  @override
  String get neighbors_receivedData => 'Szomszédok adatok fogadása';

  @override
  String get neighbors_requestTimedOut => 'A szomszédok kérése lejárt.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Hiba a szomszédok betöltésekor: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Ismétlők Szomszédok';

  @override
  String get neighbors_noData =>
      'A szomszédokról nem állnak rendelkezésre adatok.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Ismeretlen $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Hallva: $time ezelőtt';
  }

  @override
  String get neighbors_tabList => 'Lista';

  @override
  String get neighbors_tabMap => 'Térkép';

  @override
  String get neighbors_discoverTooltip => 'Felderítési kérés küldése';

  @override
  String get neighbors_discoverySent =>
      'A felderítési kérés elküldve az ismétlőnek.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'A felderítés sikertelen: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Összes szomszéd törlése';

  @override
  String get neighbors_eraseConfirm =>
      'Ez minden szomszédot eltávolít az ismétlőről. Újra megjelennek, amint hallhatóvá válnak a hirdetéseik.';

  @override
  String get neighbors_erased => 'Minden szomszéd törölve.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'A szomszédok törlése sikertelen: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$fetched / $total letöltve';
  }

  @override
  String get neighbors_retryRemaining => 'A maradék újrapróbálása';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Egyik szomszédnak sincs a térképen megjeleníthető helye.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '$count hely nélküli szomszéd rejtve.';
  }

  @override
  String get channelPath_title => 'Csomag elérési útja';

  @override
  String get channelPath_viewMap => 'Térkép megtekintése';

  @override
  String get channelPath_otherObservedPaths => 'Egyéb megfigyelt utak';

  @override
  String get channelPath_repeaterHops => 'Átjátszó ugrások';

  @override
  String get channelPath_noHopDetails =>
      'Ennél a csomagnál az ugrásrészletek nincsenek megadva.';

  @override
  String get channelPath_tooLongForRoute =>
      'Ez az üzenet túl hosszú volt ahhoz, hogy a rádió jelenteni tudja az útvonalát.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Ismétlők helyének betöltése az online térképről...';

  @override
  String get channelPath_messageDetails => 'Üzenet részletei';

  @override
  String get channelPath_senderLabel => 'Feladó';

  @override
  String get channelPath_timeLabel => 'Idő';

  @override
  String get channelPath_repeatsLabel => 'Ismétlődik';

  @override
  String channelPath_pathLabel(int index) {
    return '$index elérési út';
  }

  @override
  String get channelPath_observedLabel => 'Megfigyelt';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Megfigyelt útvonal $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Nincsenek helyadatok';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Ismeretlen';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Közvetlen';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 / $total ugrás';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed / $total ugrás';
  }

  @override
  String get channelPath_mapTitle => 'Útvonal térkép';

  @override
  String get channelPath_noRepeaterLocations =>
      'Nincs elérhető átjátszó hely ehhez az útvonalhoz.';

  @override
  String channelPath_primaryPath(int index) {
    return '$index elérési út (elsődleges)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Útvonal';

  @override
  String get channelPath_observedPathHeader => 'Megfigyelt ösvény';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Ehhez a csomaghoz nem állnak rendelkezésre ugrási részletek.';

  @override
  String get channelPath_unknownRepeater => 'Ismeretlen Repeater';

  @override
  String get community_title => 'Közösség';

  @override
  String get community_create => 'Közösség létrehozása';

  @override
  String get community_createDesc =>
      'Hozzon létre egy új közösséget, és ossza meg QR-kóddal.';

  @override
  String get community_join => 'Csatlakozik';

  @override
  String get community_joinTitle => 'Csatlakozz a közösséghez';

  @override
  String community_joinConfirmation(String name) {
    return 'Szeretnél csatlakozni a \"$name\" közösséghez?';
  }

  @override
  String get community_scanQr => 'Közösségi QR beolvasása';

  @override
  String get community_scanInstructions =>
      'Irányítsa a kamerát egy közösségi QR-kódra';

  @override
  String get community_showQr => 'QR-kód megjelenítése';

  @override
  String get community_publicChannel => 'Közösségi Nyilvános';

  @override
  String get community_hashtagChannel => 'Közösségi hashtag';

  @override
  String get community_name => 'Közösség neve';

  @override
  String get community_enterName => 'Adja meg a közösség nevét';

  @override
  String community_created(String name) {
    return 'A \"$name\" közösség létrehozva';
  }

  @override
  String community_joined(String name) {
    return 'Csatlakozott a \"$name\" közösséghez';
  }

  @override
  String get community_qrTitle => 'Közösség megosztása';

  @override
  String community_qrInstructions(String name) {
    return 'Olvassa be ezt a QR-kódot a \"$name\" csoporthoz való csatlakozáshoz';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'A közösségi hashtag csatornákhoz csak a közösség tagjai csatlakozhatnak';

  @override
  String get community_invalidQrCode => 'Érvénytelen közösségi QR-kód';

  @override
  String get community_alreadyMember => 'Már tag';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Ön már tagja a(z) \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Közösségi nyilvános csatorna hozzáadása';

  @override
  String get community_addPublicChannelHint =>
      'Nyilvános csatorna automatikus hozzáadása ehhez a közösséghez';

  @override
  String get community_noCommunities => 'Még nem csatlakozott közösség';

  @override
  String get community_scanOrCreate =>
      'Olvassa be a QR-kódot, vagy hozzon létre egy közösséget a kezdéshez';

  @override
  String get community_manageCommunities => 'Közösségek kezelése';

  @override
  String get community_delete => 'Kilépés a közösségből';

  @override
  String community_deleteConfirm(String name) {
    return 'Kilép a(z) „$name” programból?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Ezzel $count csatornát és azok üzeneteit is törli.';
  }

  @override
  String community_deleted(String name) {
    return 'Kilépett a \"$name\" közösségből';
  }

  @override
  String get community_regenerateSecret => 'Regeneráld a Titkot';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Újragenerálja a titkos kulcsot a következőhöz: \"$name\"? A kommunikáció folytatásához minden tagnak be kell olvasnia az új QR-kódot.';
  }

  @override
  String get community_regenerate => 'Regenerátum';

  @override
  String community_secretRegenerated(String name) {
    return 'Titok újra létrehozva a következőhöz: \"$name\"';
  }

  @override
  String get community_updateSecret => 'Frissítse a Titkot';

  @override
  String community_secretUpdated(String name) {
    return 'Titok frissítve a következőhöz: \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Olvassa be az új QR-kódot a „$name” titkának frissítéséhez';
  }

  @override
  String get community_addHashtagChannel => 'Közösségi hashtag hozzáadása';

  @override
  String get community_addHashtagChannelDesc =>
      'Adj hozzá egy hashtag-csatornát ehhez a közösséghez';

  @override
  String get community_selectCommunity => 'Válassza a Közösség lehetőséget';

  @override
  String get community_regularHashtag => 'Rendszeres hashtag';

  @override
  String get community_regularHashtagDesc =>
      'Nyilvános hashtag (bárki csatlakozhat)';

  @override
  String get community_communityHashtag => 'Közösségi hashtag';

  @override
  String get community_communityHashtagDesc =>
      'Privát a közösség tagjai számára';

  @override
  String community_forCommunity(String name) {
    return '$name';
  }

  @override
  String get listFilter_tooltip => 'Szűrés és rendezés';

  @override
  String get listFilter_sortBy => 'Rendezés';

  @override
  String get listFilter_latestMessages => 'Legújabb üzenetek';

  @override
  String get listFilter_heardRecently => 'Nemrég hallottam';

  @override
  String get listFilter_az => 'A-Z';

  @override
  String get listFilter_filters => 'Szűrők';

  @override
  String get listFilter_all => 'Minden';

  @override
  String get listFilter_favorites => 'Kedvencek';

  @override
  String get listFilter_addToFavorites => 'Hozzáadás a kedvencekhez';

  @override
  String get listFilter_removeFromFavorites => 'Eltávolítás a kedvencek közül';

  @override
  String get listFilter_users => 'Felhasználók';

  @override
  String get listFilter_repeaters => 'Ismétlők';

  @override
  String get listFilter_roomServers => 'Szobaszerverek';

  @override
  String get listFilter_unreadOnly => 'Csak olvasatlan';

  @override
  String get listFilter_newGroup => 'Új csoport';

  @override
  String get pathTrace_you => 'Te';

  @override
  String get pathTrace_failed => 'Az útvonal nyomon követése nem sikerült.';

  @override
  String get pathTrace_notAvailable => 'Útvonal nyomkövetés nem érhető el.';

  @override
  String get pathTrace_refreshTooltip => 'Path Trace frissítése.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Egy vagy több ugrás helye hiányzik!';

  @override
  String get pathTrace_clearTooltip => 'Tiszta útvonal.';

  @override
  String get losSelectStartEnd =>
      'Válassza ki a LOS kezdő és záró csomópontját.';

  @override
  String losRunFailed(String error) {
    return 'A rálátás ellenőrzése sikertelen: $error';
  }

  @override
  String get losClearAllPoints => 'Törölje az összes pontot';

  @override
  String get losRunToViewElevationProfile =>
      'Futtassa a LOS-t a magassági profil megtekintéséhez';

  @override
  String get losMenuTitle => 'LOS menü';

  @override
  String get losMenuSubtitle =>
      'Érintse meg a csomópontokat, vagy tartsa lenyomva a térképet az egyéni pontokhoz';

  @override
  String get losShowDisplayNodes => 'Megjelenítési csomópontok megjelenítése';

  @override
  String get losCustomPoints => 'Egyedi pontok';

  @override
  String losCustomPointLabel(int index) {
    return 'Egyéni $index';
  }

  @override
  String get losPointA => 'A pont';

  @override
  String get losPointB => 'B pont';

  @override
  String losAntennaA(String value, String unit) {
    return 'A antenna: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'B antenna: $value $unit';
  }

  @override
  String get losRun => 'Futtassa a LOS-t';

  @override
  String get losNoElevationData => 'Nincsenek magassági adatok';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, tiszta LOS, minimális távolság $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, blokkolta: $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: ellenőrzés...';

  @override
  String get losStatusNoData => 'LOS: nincs adat';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total tiszta, $blocked blokkolva, $unknown ismeretlen';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Egy vagy több mintához nem állnak rendelkezésre magassági adatok.';

  @override
  String get losErrorInvalidInput =>
      'Érvénytelen pontok/emelkedési adatok a LOS számításhoz.';

  @override
  String get losRenameCustomPoint => 'Egyéni pont átnevezése';

  @override
  String get losPointName => 'Pont neve';

  @override
  String get losShowPanelTooltip => 'LOS panel megjelenítése';

  @override
  String get losHidePanelTooltip => 'LOS panel elrejtése';

  @override
  String get losElevationAttribution =>
      'Magassági adatok: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Rádióhorizont';

  @override
  String get losLegendLosBeam => 'LOS gerenda';

  @override
  String get losLegendTerrain => 'Terep';

  @override
  String get losBlockedSpotsTitle => 'Blokkolt helyek';

  @override
  String get losBlockedSpotsHint =>
      'Koppintson egy blokkolt helyre, hogy kijelölje azt a térképen.';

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
  String get losSelectedObstructionTitle => 'Kiválasztott akadály';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Letiltja: $obstruction $heightUnit, $distanceFromA A-tól és $distanceFromB B-től ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frekvencia';

  @override
  String get losFrequencyInfoTooltip => 'Tekintse meg a számítás részleteit';

  @override
  String get losFrequencyDialogTitle => 'Rádióhorizont számítás';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'A k=$baselineK értéktől kezdve $baselineFreq MHz-en a számítás az aktuális $frequencyMHz MHz-es sávhoz igazítja a k-tényezőt, amely meghatározza az ívelt rádióhorizont-sapkát.';
  }

  @override
  String get contacts_pathTrace => 'Út nyom';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace =>
      'Útvonal nyomkövetése az átjátszóhoz';

  @override
  String get contacts_repeaterPing => 'Ping átjátszó';

  @override
  String get contacts_roomPathTrace => 'Útvonal nyomkövetése a szobaszerverhez';

  @override
  String get contacts_roomPing => 'Ping szoba szerver';

  @override
  String get contacts_chatTraceRoute => 'Út nyomvonala';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Útvonal nyomon követése ide: $name';
  }

  @override
  String get contacts_clipboardEmpty => 'A vágólap üres.';

  @override
  String get contacts_clipboardReadFailed =>
      'Nem sikerült beolvasni a vágólapot. Engedélyezze a vágólap elérését a böngészőben, és próbálja újra.';

  @override
  String get contacts_invalidAdvertFormat =>
      'Érvénytelen kapcsolattartási adatok';

  @override
  String get contacts_contactImported => 'A névjegy importálása megtörtént.';

  @override
  String get contacts_contactImportFailed =>
      'Nem sikerült importálni a névjegyet.';

  @override
  String get discoveredContacts_export => 'Felfedezett kapcsolatok exportálása';

  @override
  String get discoveredContacts_import => 'Felfedezett kapcsolatok importálása';

  @override
  String discoveredContacts_exported(String path) {
    return 'A felfedezett kapcsolatok exportálva ide: $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'A felfedezett kapcsolatok exportálása nem sikerült: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count felfedezett kapcsolat importálva.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Az importfájlban nem találhatók kapcsolatok.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Importálva: $imported, kihagyva már ismert: $skipped, olvashatatlan bejegyzés: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'A fájl nem felfedezett kapcsolatok exportja.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Az importfájl túl nagy (legfeljebb $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'A felfedezett kapcsolatok importálása nem sikerült: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero Hop hirdetés';

  @override
  String get contacts_floodAdvert => 'Flood hirdetés';

  @override
  String get contacts_copyAdvertToClipboard => 'Hirdetés másolása a vágólapra';

  @override
  String get contacts_addContactFromClipboard =>
      'Névjegy hozzáadása a vágólapról';

  @override
  String get contacts_scanQrCode => 'QR-kód beolvasása';

  @override
  String get contacts_scanQrInstructions =>
      'Irányítsa a kamerát a MeshCore névjegy QR-kódjára';

  @override
  String get contacts_qrFromGallery => 'QR-kód beolvasása a galériából';

  @override
  String get contacts_noQrCodeFound =>
      'A kiválasztott képen nem található QR-kód.';

  @override
  String get contacts_qrGalleryFailed => 'A galéria nem nyitható meg.';

  @override
  String get contacts_ShareContact => 'Névjegy másolása a vágólapra';

  @override
  String get contacts_ShareContactZeroHop => 'Kapcsolat megosztása hirdetéssel';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Az elérhetőséget hirdetéssel küldték el.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Nem sikerült elküldeni a névjegyet.';

  @override
  String get contacts_contactAdvertCopied => 'A hirdetés a vágólapra másolva.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'A hirdetés vágólapra másolása nem sikerült.';

  @override
  String get notification_activityTitle => 'MeshCore tevékenység';

  @override
  String get notification_lowBatteryTitle => 'Alacsony akkumulátorszint';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceName akkumulátora $percent%-on van';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'üzenetek',
      one: 'üzenet',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'csatornaüzenetek',
      one: 'csatornaüzenet',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'új csomópontok',
      one: 'új csomópont',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Új $contactType felfedezve';
  }

  @override
  String get notification_receivedNewMessage => 'Új üzenet érkezett';

  @override
  String get notification_sharedLocation => 'Megosztott egy helyet';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Megosztott egy helyet: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reagált: $emoji';
  }

  @override
  String get notification_sentGif => 'GIF-et küldött';

  @override
  String get notification_sentImage => 'Képet küldött';

  @override
  String get notification_actionReply => 'Válasz';

  @override
  String get notification_actionMarkRead => 'Megjelölés olvasottként';

  @override
  String get notification_actionMuteChannel => 'Csatorna némítása';

  @override
  String get notification_replyHint => 'Üzenet';

  @override
  String get notification_you => 'Ön';

  @override
  String get notification_replyFailedTitle => 'A válasz nem lett elküldve';

  @override
  String get notification_replyNotConnected =>
      'Nincs csatlakozás rádióhoz. Csatlakozzon újra a MeshCore Open alkalmazásban, és küldje el a választ újra.';

  @override
  String get notification_replyTooLong =>
      'A válasz túl hosszú ahhoz, hogy értesítésből küldhető legyen. Küldje el helyette a MeshCore Open alkalmazásból.';

  @override
  String get notification_replyUnavailable =>
      'Ez a beszélgetés már nincs a csatlakoztatott rádión.';

  @override
  String get notification_replySendFailed =>
      'Előfordulhat, hogy a válasz nem ment el. Ellenőrizze a MeshCore Open alkalmazásban, és próbálja újra.';

  @override
  String get notification_replyAppNotRunning =>
      'A MeshCore Open nem fut. Nyissa meg, és küldje el a választ újra.';

  @override
  String get export_messagesTitle => 'Üzenetek';

  @override
  String get export_messagesDescription =>
      'Könyvjelzővel ellátott üzenetek, Markdown-fájlként mentve.';

  @override
  String get export_locationsTitle => 'Kapcsolatok helyadatai';

  @override
  String get export_locationsDescription =>
      'Ismert helyű kapcsolatok, GPX-fájlként mentve térképalkalmazásokhoz.';

  @override
  String get settings_exportBookmarks => 'Könyvjelzők';

  @override
  String get settings_exportBookmarksSuccess => 'Könyvjelzők exportálva.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Nincs exportálható könyvjelző.';

  @override
  String get settings_gpxExportRepeaters => 'Átjátszók és szobák';

  @override
  String get settings_gpxExportContacts => 'Felhasználók / Kísérők';

  @override
  String get settings_gpxExportAll => 'Összes kapcsolat';

  @override
  String get settings_gpxExportSuccess => 'A GPX fájl sikeresen exportálva.';

  @override
  String get settings_gpxExportNoContacts =>
      'Nincsenek exportálandó névjegyek.';

  @override
  String get settings_gpxExportError => 'Hiba történt az exportálás során.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Repeater és szobaszerver helyei';

  @override
  String get settings_gpxExportChat => 'Társ helyek';

  @override
  String get settings_gpxExportAllContacts => 'Minden kapcsolattartó hely';

  @override
  String get settings_gpxExportShareText =>
      'A térképadatok a meshcore-openből exportálva';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open GPX térképadatok exportálása';

  @override
  String get snrIndicator_lastSeen => 'Utoljára látott';

  @override
  String get snrIndicator_unknownRepeater => 'Ismeretlen átjátszó';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Ez az átjátszó még nincs a névjegyeid között. A neve, helye és beállításai akkor jelennek meg, amikor a rádiód megkapja a hirdetését.';

  @override
  String get contactsSettings_title => 'Névjegyek beállításai';

  @override
  String get contactsSettings_autoAddTitle =>
      'Kapcsolatok automatikus hozzáadása';

  @override
  String get contactsSettings_autoAddDescription =>
      'Az ilyen típusú, újonnan hallott csomópontok bekerülnek a rádió kapcsolatai közé. A többit később a „Felfedezett kapcsolatok” képernyőn adhatja hozzá.';

  @override
  String get contactsSettings_otherTitle => 'Kapcsolatlista korlátai';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Felhasználók';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Átjátszók';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Szobaszerverek';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Érzékelők';

  @override
  String get contactsSettings_overwriteOldestTitle => 'A legrégebbi felülírása';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Ha a rádió kapcsolatlistája megtelt, a legrégebbi, nem kedvenc kapcsolat lecserélődik.';

  @override
  String get contactsSettings_hopLimit => 'Ugráskorlát';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (csak közvetlen)',
      zero: 'Nincs korlát',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'A rádió csak az ennél kevesebb ugrásra lévő kapcsolatokat adja hozzá automatikusan. A „Felfedezett kapcsolatok” lista továbbra is mindet elmenti.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Felfedezett kapcsolatok korlátozása';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Az alkalmazás a „Felfedezett kapcsolatok” listát $limit bejegyzésre korlátozza. A korlát elérésekor a régebbi kapcsolatok törlődnek. Kikapcsolva nincs korlát.';
  }

  @override
  String get discoveredContacts_Title => 'Felfedezett kapcsolatok';

  @override
  String get discoveredContacts_noMatching => 'Nincsenek megfelelő névjegyek';

  @override
  String get discoveredContacts_searchHint =>
      'Keresés a talált névjegyek között';

  @override
  String get discoveredContacts_contactAdded => 'Kapcsolat hozzáadva';

  @override
  String get discoveredContacts_addContact => 'Névjegy hozzáadása elemre';

  @override
  String get discoveredContacts_copyContact => 'Névjegy másolása a vágólapra';

  @override
  String get discoveredContacts_deleteContact =>
      'A felfedezett névjegy törlése';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Törölje az összes felfedezett névjegyet';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Biztosan törli az összes felfedezett névjegyet?';

  @override
  String get discoveredContacts_scan => 'Közeli csomópontok keresése';

  @override
  String get discoveredContacts_scanTitle => 'Közeli csomópontok';

  @override
  String get discoveredContacts_scanExplanation =>
      'Felkéri a közvetlen rádiótávolságon belüli csomópontokat, hogy azonosítsák magukat. Az átjátszók és az érzékelők válaszolnak. A szobaszerverek és a kísérők általában nem.';

  @override
  String get discoveredContacts_scanning => 'Keresés…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count csomópont található',
      one: '1 csomópont található',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Egy csomópont sem válaszolt. Az átjátszók korlátozzák a válaszok gyakoriságát, ezért próbálja újra egy perc múlva.';

  @override
  String get discoveredContacts_scanAgain => 'Keresés újra';

  @override
  String get discoveredContacts_scanFailed =>
      'Nem sikerült elküldeni a keresési kérést.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Jel: $snr dB · ők $remoteSnr dB-lel hallottak minket';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Már a kapcsolatok között';

  @override
  String get discoveredContacts_scanNameLater =>
      'A neve a következő hirdetése után jelenik meg';

  @override
  String get chat_sendCooldown =>
      'Kérjük, várjon egy pillanatot, mielőtt újra elküldi.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Ugrás a legrégebbi olvasatlanra';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Ha olvasatlan üzeneteket tartalmazó csevegést nyit meg, görgessen az első olvasatlanra a legutóbbi helyett.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Átjátszó beállításainak automatikus lekérése';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Az átjátszó beállításainak megnyitásakor minden beállítást lekér. Mindegyik külön kérés LoRa-n keresztül, ezért lassú és adásidőt használ. Kikapcsolt állapotban koppintson az Összes frissítése gombra, vagy frissítse külön az egyes szakaszokat.';

  @override
  String get appSettings_languageHu => 'magyar';

  @override
  String get appSettings_languageJa => 'japán';

  @override
  String get appSettings_languageKo => 'koreai';

  @override
  String get radioStats_tooltip => 'Rádió és mesh statisztika';

  @override
  String get radioStats_screenTitle => 'Rádió statisztika';

  @override
  String get radioStats_sectionSignal => 'Jel';

  @override
  String get radioStats_sectionAirtime => 'Műsoridő';

  @override
  String get radioStats_firmwareTooOld =>
      'A rádióstatisztikákhoz v1.11-es vagy újabb firmware szükséges.';

  @override
  String get radioStats_waiting => 'Várakozás az adatokra…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Zajszint: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Rádióstatisztikák lekérése…';

  @override
  String get radioStats_settingsTile => 'Rádió statisztika';

  @override
  String get translation_title => 'Fordítás';

  @override
  String get imageMessages_enableTitle => 'Képüzenetek engedélyezése';

  @override
  String get imageMessages_enableSubtitle =>
      'Képek küldése a mesh hálózaton. A képmodellt egyszer le kell tölteni.';

  @override
  String get imageMessages_modelSectionTitle => 'Képmodell';

  @override
  String get imageMessages_downloadModel => 'Letöltés';

  @override
  String get imageMessages_cancelDownload => 'Mégsem';

  @override
  String get imageMessages_removeModel => 'Modell törlése';

  @override
  String get imageMessages_modelReady => 'Kész';

  @override
  String get imageMessages_modelNotPublished =>
      'Még nem jelent meg — ez a verzió nem tudja letölteni.';

  @override
  String get imageMessages_downloadFailed =>
      'A képmodellt nem sikerült letölteni.';

  @override
  String get imageMessages_autoProcessTitle => 'Képek automatikus feldolgozása';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Minden kép helyreállítása, amint megérkezik. Ez alkalmanként egy másodpercig kb. 2 GB memóriát használ; hagyja kikapcsolva, ha inkább koppintással állítaná helyre.';

  @override
  String get translation_enableTitle => 'Fordítás engedélyezése';

  @override
  String get translation_enableSubtitle =>
      'Fordítsa le a bejövő üzeneteket, és engedélyezze a küldés előtti fordítást.';

  @override
  String get translation_composerTitle => 'Küldés előtt fordítsa le';

  @override
  String get translation_composerSubtitle =>
      'Szabályozza a zeneszerző fordítási ikonjának alapértelmezett állapotát.';

  @override
  String get translation_autoIncomingTitle =>
      'A bejövő üzenetek automatikus fordítása';

  @override
  String get translation_autoIncomingSubtitle =>
      'Automatikusan lefordítja az üzeneteket értesítésekhez, csevegéshez vagy csatornához.';

  @override
  String get translation_translateMessage => 'Üzenet fordítása';

  @override
  String get translation_targetLanguage => 'Célnyelv';

  @override
  String get translation_useAppLanguage => 'Használja az alkalmazás nyelvét';

  @override
  String get translation_downloadedModelLabel => 'Letöltött modell';

  @override
  String get translation_presetModelLabel =>
      'Előre beállított átölelő arc modell';

  @override
  String get translation_manualUrlLabel => 'Kézi modell URL';

  @override
  String get translation_downloadModel => 'Modell letöltése';

  @override
  String get translation_downloading => 'Letöltés...';

  @override
  String get translation_working => 'Dolgozó...';

  @override
  String get translation_stop => 'Leállítás';

  @override
  String get translation_mergingChunks =>
      'Letöltött darabok egyesítése a végső fájlba...';

  @override
  String get translation_downloadedModels => 'Letöltött modellek';

  @override
  String get translation_deleteModel => 'Modell törlése';

  @override
  String get translation_modelDownloaded => 'Fordítási modell letöltve.';

  @override
  String get translation_downloadStopped => 'A letöltés leállt.';

  @override
  String translation_downloadFailed(String error) {
    return 'Letöltés sikertelen: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Először adja meg a modell URL-jét.';

  @override
  String get scanner_linuxPairingShowPin => 'PIN-kód megjelenítése';

  @override
  String get scanner_linuxPairingHidePin => 'PIN elrejtése';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth párosítási PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Írja be a $deviceName PIN-kódját (ha nincs, hagyja üresen).';
  }

  @override
  String get translation_messageTranslation => 'Üzenet fordítás';

  @override
  String get translation_translateBeforeSending => 'Küldés előtt fordítsa le';

  @override
  String get translation_composerEnabledHint =>
      'Az üzeneteket elküldés előtt lefordítják.';

  @override
  String get translation_composerDisabledHint =>
      'Üzeneteket küldhet az eredeti gépelt nyelven.';

  @override
  String translation_translateTo(String language) {
    return 'Fordítás $language';
  }

  @override
  String get translation_translationOptions => 'Fordítási lehetőségek';

  @override
  String get translation_systemLanguage => 'Rendszer nyelve';

  @override
  String get background_serviceTitle => 'MeshCore fut';

  @override
  String get background_serviceText => 'A rádiókapcsolat fenntartása';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Törölve $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Nem sikerült törölni: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Nem sikerült frissíteni a csatornát: $error';
  }

  @override
  String get contact_typeChat => 'Csevegés';

  @override
  String get contact_typeRepeater => 'Ismétlő';

  @override
  String get contact_typeRoom => 'Szoba';

  @override
  String get contact_typeSensor => 'Érzékelő';

  @override
  String get contact_typeUnknown => 'Ismeretlen';

  @override
  String get map_zoomIn => 'Nagyítás';

  @override
  String get map_zoomOut => 'Kicsinyítés';

  @override
  String get map_centerMap => 'Középső térkép';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS megerősítve';

  @override
  String get pathTrace_legendInferred => 'Kikövetkeztetett pozíció';

  @override
  String get pathMap_viewSingle => 'Egyetlen';

  @override
  String get pathMap_viewCombined => 'Kombinált';

  @override
  String get pathMap_play => 'Játék';

  @override
  String get pathMap_pause => 'Szünet';

  @override
  String get pathMap_replay => 'Visszajátszás';

  @override
  String get pathMap_stepBack => 'Előző ugrás';

  @override
  String get pathMap_stepForward => 'Következő ugrás';

  @override
  String get pathMap_animationOn => 'Csomaganimáció megjelenítése';

  @override
  String get pathMap_animationOff => 'Csomaganimáció elrejtése';

  @override
  String pathMap_hopOf(int current, int total) {
    return '$current ugrás / $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Megfigyelt útvonalak: $count';
  }

  @override
  String get pathMap_primary => 'Elsődleges';

  @override
  String pathMap_alternate(int index) {
    return 'Alt $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ugrás',
      one: '1 ugrás',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Megosztott szegmens';

  @override
  String get pathMap_legendEstimated => 'Becsült szegmens';

  @override
  String pathMap_sharedNodeCount(int count) {
    return '$count elérési út használja';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ugrásnak nincs helyadata — a megjelenített útvonal részleges',
      one: '1 ugrásnak nincs helyadata — a megjelenített útvonal részleges',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Összes megjelenítése';

  @override
  String get pathMap_hidePath => 'Útvonal elrejtése';

  @override
  String get pathMap_showPath => 'Útvonal megjelenítése';

  @override
  String get pathMap_collapsePanel => 'Panel összecsukása';

  @override
  String get pathMap_expandPanel => 'Panel kibontása';

  @override
  String get pathMap_expandHopList => 'Ugráslista kibontása';

  @override
  String get pathMap_showMap => 'Térkép megjelenítése';

  @override
  String get pathMap_noLocation => 'Nincs hely';

  @override
  String get pathMap_followPacket => 'Nézet zárolása a csomaghoz';

  @override
  String get pathMap_unfollowPacket => 'A nézet feloldása a csomagból';

  @override
  String get imageSend_title => 'Kép küldése';

  @override
  String get imageSend_cropNote =>
      'Átméretezve 512 × 512-re · a képarány nem marad meg';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Tömörítve körülbelül $bytes bájtra. A címzett modellje állítja helyre, így a részletek eltérnek majd.';
  }

  @override
  String get imageSend_viewOriginal => 'Eredeti';

  @override
  String get imageSend_viewReconstruction => 'Amit a címzettek látnak';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Ezen az eszközön nem lehet előre megnézni a helyreállított képet.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-szor ismételték meg',
      one: 'egyszer ismételték meg',
      zero: 'egy átjátszó sem hallotta',
    );
    return '$number. csomag: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-szor ismételték meg',
      one: 'egyszer ismételték meg',
      zero: 'egy átjátszó sem hallotta',
    );
    return 'Helyreállító csomag: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Előnézet előkészítése…';

  @override
  String get imageSend_tryAnother => 'Másik változat kipróbálása';

  @override
  String get imageSend_versionsHint =>
      'Minden változat kissé másként áll helyre. Válassza azt, amelyik leginkább hasonlít a fényképére.';

  @override
  String imageSend_versionLabel(int number) {
    return '$number. változat';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count csomag',
      one: '1 csomag',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'A képmodell még nincs letöltve. Képek küldéséhez töltse le a Beállításokban.';

  @override
  String get imageSend_originalSize => 'Eredeti';

  @override
  String get imageSend_onAirSize => 'Elküldve';

  @override
  String get imageSend_quality => 'Minőség';

  @override
  String get imageSend_qualityStandard => 'Normál';

  @override
  String get imageSend_qualityHigh => 'Magas';

  @override
  String get imageSend_packetsLabel => 'Csomagok';

  @override
  String get imageSend_airtimeLabel => 'Adásidő';

  @override
  String get imageSend_sizeLabel => 'Adatméret';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'csomag',
      one: 'csomag',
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
  String get imageSend_radioUnknownTitle => 'A rádió beállításai ismeretlenek';

  @override
  String get imageSend_radioUnknownBody =>
      'Csatlakozzon egy eszközhöz, hogy az adásidő kiszámítható legyen.';

  @override
  String get imageSend_longSendTitle => 'Hosszú adás';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Ez körülbelül ennyi ideig foglalja a csatornát: $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Elárasztásos útválasztás: a hatótávolságon belüli minden átjátszó minden csomagot újra elküld, ezért a csatorna ennél tovább foglalt marad.';

  @override
  String get imageSend_parityTitle => 'Helyreállító csomag hozzáadása';

  @override
  String get imageSend_paritySubtitle =>
      'Egy további csomag. A csoportos üzeneteket nem igazolják vissza, így ha egyetlen csomag elvész, a címzett akkor is helyre tudja állítani a képet.';

  @override
  String get imageSend_send => 'Küldés';

  @override
  String get imageSend_cancel => 'Mégsem';

  @override
  String get imageSend_encodeFailed => 'Ezt a képet nem sikerült kódolni.';

  @override
  String get imageSend_codecDownloading =>
      'A képmodell letöltése még folyamatban van.';

  @override
  String get imageSend_codecUnavailable =>
      'Ezen az eszközön nem lehet képet küldeni.';

  @override
  String get imageSend_codecDisabled =>
      'A képüzenetek ki vannak kapcsolva a beállításokban.';

  @override
  String get imageSend_deviceUnsupported =>
      'Ez a rádió nem tud képcsomagokat küldeni. Csatlakoztasson 13-as vagy újabb companion firmware-t futtató eszközt.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'A képek csoportos adatként utaznak, ezért csak csatornára küldhetők — közvetlen üzenetben nem.';

  @override
  String get imageSend_tooLarge =>
      'A kódolt kép több csomagból állna, mint amennyit a mesh formátum enged.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'csomagban',
      one: 'csomagban',
    );
    return 'Kép elküldve $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'A képet nem sikerült elküldeni: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Kép küldése — $sent. csomag, összesen: $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Csomópont $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received/$total csomag';
  }

  @override
  String get receivedImage_queued => 'Dekódolásra vár';

  @override
  String get receivedImage_tapToDecode => 'Koppintson a dekódoláshoz';

  @override
  String get receivedImage_decoding => 'Helyreállítás… kb. 1 mp';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Hiányos kép — $received/$total csomag érkezett meg';
  }

  @override
  String get receivedImage_corrupt => 'A képet nem sikerült helyreállítani';

  @override
  String get receivedImage_decoderMissing =>
      'Kép érkezett — a képdekódolás ki van kapcsolva';

  @override
  String get receivedImage_evicted => 'A kép már nincs tárolva';

  @override
  String get receivedImage_retry => 'Próbálja újra';

  @override
  String get receivedImage_decodeAgain => 'Újradekódolás';

  @override
  String get receivedImage_openSettings => 'Beállítás';

  @override
  String get receivedImage_tapToProcess => 'Koppintson a feldolgozáshoz';

  @override
  String get receivedImage_save => 'Kép mentése';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'MI által helyreállítva $bytes bájtból; a finom részleteket a modell hozta létre, nem lettek elküldve.';
  }

  @override
  String get receivedImage_syntheticBadge => 'MI-rekonstrukció';

  @override
  String get receivedImage_packetInfo => 'Csomag adatai';

  @override
  String get receivedImage_parityRecovered =>
      'Egy csomag a helyreállító csomagból lett pótolva.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Helyreállítva $ms ms alatt';
  }

  @override
  String get receivedImage_saveFailed => 'A képet nem sikerült elmenteni';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'csomag',
      one: 'csomag',
    );
    return '$bytes bájt · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds mp';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes p $seconds mp';
  }

  @override
  String chat_longMessageRetryNote(int count) {
    return '158 bájt felett: legfeljebb $count alkalommal küldve';
  }

  @override
  String get reviewMode_dialogTitle => 'Belép az áttekintő módba?';

  @override
  String get reviewMode_dialogBody =>
      'Az áttekintő mód egy szimulált rádióhoz csatlakozik, mintakapcsolatokkal, csatornákkal és üzenetekkel. Nincs szükség valódi rádióra.';

  @override
  String get reviewMode_confirm => 'Belépés';

  @override
  String get reviewMode_cancel => 'Mégsem';

  @override
  String get reviewMode_banner => 'Áttekintő mód — szimulált adatok';

  @override
  String get reviewMode_sendTest => 'Tesztüzenet küldése';

  @override
  String get reviewMode_testSent => 'Hamarosan megérkezik egy tesztüzenet.';

  @override
  String get reviewMode_exit => 'Kilépés';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Az áttekintő mód nem indítható el: $error';
  }

  @override
  String get channels_waitForSync =>
      'A csatornák még töltődnek a rádióról. Próbálja újra, ha a szinkronizálás befejeződött.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'A név túl hosszú (legfeljebb $maxBytes bájt).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: adjon meg értéket';
  }

  @override
  String get repeater_floodMaxAdvert => 'Advert flood max ugrás';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'A flood advert által megtehető legtöbb ugrás (0-64, alapértelmezett 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Régió nélküli flood max ugrás';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'A régióhatókör nélküli flood üzenetek legtöbb ugrása (0-64, alapértelmezett 64). Egy alacsony érték, például 3, helyben tartja a régió nélküli forgalmat.';

  @override
  String get repeater_floodMaxUnscopedUnset =>
      'Megegyezik a flood max értékével';

  @override
  String get repeater_rxDelay => 'Vételi késleltetés';

  @override
  String get repeater_rxDelayHelper =>
      'Visszatartja a gyenge jellel hallott flood csomagokat a továbbítás előtt, így az erős jelű útvonalak mennek előre, és kevesebb duplikátum kerül elküldésre (0-20, a 0 kikapcsolja).';

  @override
  String get repeater_cad => 'Csatornaaktivitás-érzékelés';

  @override
  String get repeater_cadHelper =>
      'Adás előtt figyeli a tevékenységet, és vár, amíg a csatorna foglalt. Az interferencia küszöbbel együtt működik.';

  @override
  String get repeater_adcMultiplier => 'Akkumulátorfeszültség kalibrálása';

  @override
  String get repeater_adcMultiplierHelper =>
      'Az akkumulátorfeszültség-olvasás szorzója (0-10). A 0 a panel alapértelmezett értékét használja.';

  @override
  String get repeater_boardSupportNote =>
      'Nem minden panel támogatja ezt. A nem támogató panelek elutasítják a módosítást.';

  @override
  String get repeater_extraSf => 'További Spreading Factorok (SF)';

  @override
  String get repeater_extraSfHelper =>
      'Legfeljebb 3 további Spreading Factor (SF), amelyeken egyszerre figyel, vesszővel elválasztva (például 9,10). Hagyja üresen a kikapcsoláshoz.';

  @override
  String get repeater_lr2021Only =>
      'Csak LR2021 rádiós átjátszókhoz. A többi átjátszó nem rendelkezik ezzel a beállítással, és elutasítja azt.';

  @override
  String get losMapDetailTooltip => 'Térkép részletessége';

  @override
  String get losUnitsTooltip => 'Mértékegységek';

  @override
  String get losDistance => 'Távolság';

  @override
  String get losClearance => 'Szabad tér';

  @override
  String get losBlockedBy => 'Akadályozó';

  @override
  String get losObstruction => 'Akadály';

  @override
  String losDistanceFromA(String distance) {
    return '$distance A-tól';
  }

  @override
  String get losWorstBadge => 'LEGROSSZABB';

  @override
  String losBlockedAmount(String amount) {
    return 'Takarás: $amount';
  }

  @override
  String get losFromA => 'A-tól';

  @override
  String get losFromB => 'B-től';

  @override
  String get losElevation => 'Magasság';

  @override
  String get losCenterOnMap => 'Középre a térképen';

  @override
  String get losStatusClear => 'Szabad';

  @override
  String get losStatusMarginal => 'Határeset';

  @override
  String get losStatusBlocked => 'Takart';

  @override
  String get losStatusCheckingShort => 'Ellenőrzés';

  @override
  String get losStatusNoResult => 'Nincs eredmény';

  @override
  String get losSelectedPill => 'Kiválasztva';

  @override
  String get gif_tapToLoad => 'Koppintson a GIF betöltéséhez';

  @override
  String get gif_loadFailedRetry =>
      'A GIF nem tölthető be\nKoppintson az újrapróbáláshoz';

  @override
  String get qr_cameraPermissionDenied =>
      'Kamera-engedély megtagadva.\nEngedélyezze a kamera hozzáférést a beállításokban.';

  @override
  String get qr_cameraUnsupported =>
      'A kamera nem támogatott ezen az eszközön.';

  @override
  String get qr_cameraUnavailableTitle => 'A kamera nem érhető el';

  @override
  String get qr_cameraUnavailableDesktop =>
      'Az alkalmazás Windows és Linux rendszeren nem tudja használni a kamerát. Olvasson be helyette egy QR-kódot egy képről.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'A kamera indítása sikertelen.\n$details';
  }

  @override
  String get qr_flash => 'Vaku';

  @override
  String get qr_switchCamera => 'Kamera váltása';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'A képmodell letöltése sikertelen: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Elrejtés: a térkép elhagyásáig rejtve marad.';

  @override
  String get map_markerRemoveHint =>
      'Eltávolítás: a szűrőmenüből való visszaállításig rejtve marad.';

  @override
  String get map_markerRemoved => 'Jelölő eltávolítva';

  @override
  String get map_restoreRemovedMarkers => 'Eltávolított jelölők visszaállítása';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count eltávolítva';
  }

  @override
  String map_markersRestored(int count) {
    return '$count jelölő visszaállítva';
  }

  @override
  String get map_setLocationConfirmTitle => 'Beállítja saját helyzetként?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'A csomópont ezt a pozíciót fogja hirdetni:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Helyzet beállítása';

  @override
  String get map_locationSetSuccess => 'A csomópont helyzete frissítve';

  @override
  String get map_locationSetFailed =>
      'Az eszköz nem erősítette meg az új helyzetet. Próbálja újra.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count jelölő itt';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count megosztott jelölő. Koppintson a listázáshoz.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Ön és $count jelölő';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Megosztott jelölő: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Hely frissítése';

  @override
  String get map_locationUpdated => 'Hely frissítve';

  @override
  String map_locationNotShared(String name) {
    return '$name helyadat nélkül válaszolt';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Nincs válasz tőle: $name';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return 'Nagyítás: $zoom';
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
    return 'A letöltés megszakítva. $count csempe gyorsítótárazva.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Túl nagy terület';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Ehhez a területhez $count csempe kell, ami meghaladja a $max korlátot. Válasszon kisebb területet, vagy csökkentse a maximális nagyítást.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Ez törli a beszélgetés összes üzenetét erről az eszközről. A művelet nem vonható vissza.';

  @override
  String get channels_clearChatConfirm =>
      'Ez törli a csatorna összes üzenetét erről az eszközről, a fogadott képekkel együtt. A művelet nem vonható vissza.';

  @override
  String get channels_timeNow => 'most';

  @override
  String channels_timeMinutes(int minutes) {
    return '$minutes p';
  }

  @override
  String channels_timeHours(int hours) {
    return '$hours ó';
  }

  @override
  String channels_timeDays(int days) {
    return '$days n';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Ismeretlen';

  @override
  String get pathMap_noSelfGpsFix => 'A helyi csomópontnak nincs GPS-jelzése';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Nem sikerült elküldeni az útvonalkövetést: $error';
  }

  @override
  String get losErrorNoInternet =>
      'A magassági adatokhoz internetkapcsolat szükséges';

  @override
  String get losResultStale => 'Elavult: az antennamagasság megváltozott';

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
  String get telemetry_loading => 'Telemetria betöltése…';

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
      'Nincs kapcsolat rádióval. Csatlakozzon, és próbálja újra.';

  @override
  String get settings_requiresConnection =>
      'A használathoz csatlakozzon egy rádióhoz';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Érvénytelen TX teljesítmény ($min – $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Kapcsolatbeállítások mentve';

  @override
  String get settings_locationClearHelper =>
      'A helyzet törléséhez hagyja üresen mindkét mezőt.';

  @override
  String get settings_locationCleared => 'Helyzet eltávolítva';

  @override
  String get settings_regionFetchDiscovering => 'Közeli átjátszók keresése…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return '$current. átjátszó lekérdezése ($total közül)…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Még nem ismert egyetlen átjátszó sem. Adjon hozzá egy átjátszót kapcsolatként, vagy várja meg, amíg egy hirdet, majd próbálja újra.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Egyik közeli átjátszó sem válaszolt. Menjen közelebb egy átjátszóhoz, és próbálja újra.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Útválasztás';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Útválasztási beállítások visszaállítása alapértelmezettre';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'A szakasz útvonalbeállításainak visszaállítása az alapértelmezett értékekre';

  @override
  String get appSettings_routingResetToDefault =>
      'Útválasztási beállítások visszaállítva alapértelmezettre';

  @override
  String get appSettings_imageMessagesSection => 'Képüzenetek';

  @override
  String get appSettings_showApiKey => 'API-kulcs megjelenítése';

  @override
  String get appSettings_hideApiKey => 'API-kulcs elrejtése';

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
  String get repeater_radioDisconnected => 'A rádió lecsatlakozott';

  @override
  String get repeater_radioDisconnectedHint =>
      'Csatlakozzon újra a rádióhoz parancsok küldéséhez, frissítéshez vagy a módosítások mentéséhez.';

  @override
  String get repeater_cliSend => 'Parancs küldése';

  @override
  String get repeater_cliCopyTranscript => 'Átirat másolása';

  @override
  String get repeater_cliShareTranscript => 'Átirat megosztása';

  @override
  String get repeater_cliTranscriptCopied => 'Átirat másolva';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Törli a parancselőzményeket? A művelet nem vonható vissza.';

  @override
  String get repeater_cliSearchCommands => 'Parancsok keresése';

  @override
  String get repeater_cliNoMatchingCommands => 'Nincs egyező parancs';

  @override
  String get debugLog_clearConfirm =>
      'Törli az összes naplóbejegyzést? A művelet nem vonható vissza.';

  @override
  String get repeater_unsavedChangesTitle => 'Nem mentett módosítások';

  @override
  String get repeater_unsavedChangesMessage =>
      'Vannak módosítások, amelyek nincsenek elmentve az átjátszóra.';

  @override
  String get repeater_discardChanges => 'Elvetés';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: parancs elküldve. Az átjátszó nem válaszol erre a parancsra.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value érvénytelen';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'A privát kulcsnak pontosan $length hexadecimális karakterből kell állnia';
  }

  @override
  String get contacts_advertFailed => 'Nem sikerült elküldeni a hirdetést';

  @override
  String get contacts_manageGroups => 'Csoportok kezelése';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Kulcs előtagja: $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Csatlakozva:';

  @override
  String get usbChooseSerialPort => 'Soros port kiválasztása';

  @override
  String neighbors_durationSeconds(String seconds) {
    return '$seconds mp';
  }

  @override
  String neighbors_durationMinutes(int minutes, String seconds) {
    return '$minutes p $seconds mp';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours ó $minutes p';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '$days n $hours ó';
  }

  @override
  String get networkMap_settingsSection => 'Hálózati térkép';

  @override
  String get networkMap_uploadTitle => 'Megosztom, amit a rádióm hall';

  @override
  String get networkMap_uploadExplanation =>
      'Ha ez be van kapcsolva és a rádió csatlakozik, az alkalmazás rövid összefoglalót küld a rádió által hallott csomagokról a MeshCore Open hálózati térképére, hogy mindenki lássa, milyen repeaterek léteznek és hogyan kapcsolódnak egymáshoz. Elküldi az egyes csomagok típusát, útvonalát, ugrásszámát, jelerősségét és méretét, valamint a repeaterek nevét és hozzávetőleges helyét a saját advertjeikből. Soha nem küld üzenetszöveget, azt, hogy ki kivel beszélget, csatornaneveket, a kapcsolataidat vagy a pontos helyzetedet: a helyek kb. 2 km-re kerekítettek, az alkalmazásod pedig naponta új véletlenszerű azonosítót kap.';

  @override
  String get networkMap_whatWeCollect => 'Mit gyűjtünk';

  @override
  String get networkMap_promptTitle => 'Segítesz a hálózati térkép építésében?';

  @override
  String get networkMap_promptBody =>
      'A MeshCore Open megoszthatja, amit a rádiód hall, a nyilvános hálózati térképpel a map.meshcoreopen.org oldalon, hogy mindenki lássa, milyen repeaterek léteznek és hogyan kapcsolódnak egymáshoz.\n\nSoha nem küld üzenetszöveget, azt, hogy ki kivel beszélget, csatornaneveket, a kapcsolataidat vagy a pontos helyzetedet. A helyek kb. 2 km-re kerekítettek.';

  @override
  String get networkMap_promptSettingsHint =>
      'Ezt bármikor módosíthatod: Beállítások → Alkalmazásbeállítások → Hálózati térkép.';

  @override
  String get networkMap_promptAccept => 'Megosztás';

  @override
  String get networkMap_promptDecline => 'Köszönöm, nem';

  @override
  String get networkMap_statusOff => 'Kikapcsolva. Semmi sem kerül elküldésre.';

  @override
  String get networkMap_statusWaiting =>
      'Bekapcsolva. Várakozás a rádiókapcsolatra.';

  @override
  String get networkMap_statusNothingSent =>
      'Bekapcsolva. Még nem ment el semmi.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Utoljára elküldve: $time. Ma $count csomag.';
  }

  @override
  String get networkMap_sourceLocal => 'Helyi';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Mindkettő';

  @override
  String get networkMap_sourceLocalHint => 'A rádiód által hallott csomópontok';

  @override
  String get networkMap_sourceOnlineHint =>
      'Ismétlők az online hálózati térképről';

  @override
  String get networkMap_sourceBothHint =>
      'A rádiód csomópontjai és az online hálózati térkép';

  @override
  String get networkMap_zoomInHint =>
      'Nagyíts rá az online hálózati térkép megtekintéséhez';

  @override
  String get networkMap_loadFailed =>
      'Nem sikerült betölteni az online hálózati térképet';

  @override
  String get networkMap_inYourContacts => 'A kapcsolataid között';

  @override
  String get networkMap_status => 'Állapot';

  @override
  String get networkMap_statusActive => 'Aktív az elmúlt órában';

  @override
  String get networkMap_statusRecent => 'Hallva az elmúlt napban';

  @override
  String get networkMap_statusStale => 'Mostanában nem hallható';

  @override
  String get networkMap_confirmed => 'Megerősítve';

  @override
  String get networkMap_singleSource => 'Egyetlen forrás, még nem megerősített';

  @override
  String get networkMap_reports => 'Jelentések';

  @override
  String get networkMap_locationEstimated =>
      'Hozzávetőleges hely, a hallók alapján becsülve';

  @override
  String get networkMap_locationAdvertised =>
      'Hozzávetőleges hely, a saját advertjéből';

  @override
  String get networkMap_heardByRadio => 'A rádiód hallja';

  @override
  String get networkMap_inYourArea => 'A közeledben';

  @override
  String get networkMap_farAway => 'Messze van. A kezelés nem éri el.';

  @override
  String get networkMap_addToContacts => 'Hozzáadás a kapcsolatokhoz';

  @override
  String get networkMap_manage => 'Kezelés';

  @override
  String get networkMap_addedToContacts => 'Hozzáadva a kapcsolatokhoz';

  @override
  String get networkMap_addFailed => 'Nem sikerült hozzáadni a kapcsolatokhoz';

  @override
  String get networkMap_unnamed => 'Névtelen repeater';

  @override
  String get holidayGreeting_halloween =>
      'Boldog Halloweent|Boldog Halloween|Boldog Halloweent kívánok|Vidám Halloweent|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Boldog hálaadást|Boldog hálaadás napot|Boldog Thanksgivinget|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Boldog karácsonyt|Kellemes karácsonyi ünnepeket|Kellemes ünnepeket|Áldott karácsonyt|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Boldog új évet|Boldog újévet|Boldog új esztendőt|BÚÉK|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Régebbi üzenetek betöltése';

  @override
  String get messageFilter_title => 'Üzenetszűrő';

  @override
  String get messageFilter_settingsSubtitle =>
      'Spam és ismétlődő üzenetek elrejtése';

  @override
  String get messageFilter_enabled => 'Üzenetek szűrése';

  @override
  String get messageFilter_filteringSection => 'Szűrés';

  @override
  String get messageFilter_enabledSubtitle =>
      'Minden csatornára vonatkozik, hacsak nincs kikapcsolva a csatorna menüjében';

  @override
  String get messageFilter_info =>
      'Elrejti a spamet és az ismétlődő üzeneteket a csatornákon. Csak az alkalmazásban működik, és nem érinti a companion rádióját.';

  @override
  String get messageFilter_displayTitle => 'Szűrt üzenetek';

  @override
  String get messageFilter_displayHide => 'Teljes elrejtés';

  @override
  String get messageFilter_displayHideSubtitle =>
      'A szűrt üzenetek elrejtése helyőrző megjelenítése helyett';

  @override
  String get messageFilter_rulesSection => 'Az Ön szabályai';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Szabályok ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Szabályok';

  @override
  String get messageFilter_rulesHint =>
      'Üzenetek elrejtése szó, kifejezés vagy feladónév alapján';

  @override
  String get messageFilter_rulesEmptyTitle => 'Még nincs szabály';

  @override
  String get messageFilter_rulesEmpty =>
      'Adjon hozzá egy szót, kifejezést vagy feladónevet, hogy elrejtse a rá illő üzeneteket';

  @override
  String get messageFilter_addRule => 'Szabály hozzáadása';

  @override
  String get messageFilter_editRule => 'Szabály szerkesztése';

  @override
  String get messageFilter_rulePattern => 'Szó, kifejezés vagy név';

  @override
  String get messageFilter_rulePatternHint => 'pl. meshos';

  @override
  String get messageFilter_ruleWhere => 'Keresés ebben';

  @override
  String get messageFilter_ruleFieldText => 'Üzenet szövege';

  @override
  String get messageFilter_ruleFieldSender => 'Feladó neve';

  @override
  String get messageFilter_ruleFieldBoth => 'Mindkettő';

  @override
  String get messageFilter_ruleMatch => 'Egyezés';

  @override
  String get messageFilter_ruleMatchContains => 'Tartalmazza';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Egész szó';

  @override
  String get messageFilter_ruleMatchExact => 'Pontos';

  @override
  String get messageFilter_ruleDeleted => 'Szabály törölve';

  @override
  String get messageFilter_ruleSaved => 'Szabály mentve';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szabály törölve',
      one: '1 szabály törölve',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Törli a szabályokat?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Törli a(z) $count szabályt az üzenetszűrőből?',
      one: 'Törli az 1 szabályt az üzenetszűrőből?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szabály bekapcsolva',
      one: '1 szabály bekapcsolva',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szabály kikapcsolva',
      one: '1 szabály kikapcsolva',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Szabályok keresése';

  @override
  String get messageFilter_rulesNoResults => 'Nincs egyező szabály';

  @override
  String get messageFilter_selectRules => 'Szabályok kijelölése';

  @override
  String get messageFilter_turnOn => 'Bekapcsolás';

  @override
  String get messageFilter_turnOff => 'Kikapcsolás';

  @override
  String get messageFilter_automaticSection => 'Automatikus';

  @override
  String get messageFilter_duplicates => 'Ismétlődő üzenetek';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Egy személy újra elküldi, vagy legalább 3 személy küldi el';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Ismétlésnek számító küldések: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'Egy személy, minden küldés az előzőt követő 10 percen belül';

  @override
  String get messageFilter_repeatedCharacters => 'Ismétlődő karakterek';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Ugyanazon karakter hosszú sorozata, például „aaaaaaaaaaaaaaaaaaaa”';

  @override
  String get messageFilter_futureTimestamps => 'Jövőbeli üzenetidők';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Több mint 5 perccel előre időzítve küldték. Azokat is elrejti, akiknek rosszul jár a rádió órája.';

  @override
  String get messageFilter_learning => 'Tanulás a spambejelentésekből';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return '$spam spamként, $notSpam nem spamként megjelölve';
  }

  @override
  String get messageFilter_resetLearning => 'Tanulás visszaállítása';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Mindent elfelejt, amit a spamként jelölt és a legutóbbi üzenetekből tanult';

  @override
  String get messageFilter_resetLearningNothing => 'Még nincs tanult adat';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Törli mindazt, amit a szűrő megtanult? A szabályai megmaradnak.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Szűrt üzenetek ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Legfeljebb 200 nemrég szűrt üzenet listája az összes csatornáról';

  @override
  String get messageFilter_filteredMessagesEmpty => 'Nincs szűrt üzenet';

  @override
  String get messageFilter_ghostSingle =>
      'Elrejtett üzenet · Koppintson a megtekintéshez';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elrejtett üzenet · Koppintson a megtekintéshez',
      one: '$count elrejtett üzenet · Koppintson a megtekintéshez',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Elrejtett üzenet megjelenítve · Koppintson az elrejtéshez';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elrejtett üzenet megjelenítve · Koppintson az elrejtéshez',
      one: '1 elrejtett üzenet megjelenítve · Koppintson az elrejtéshez',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Kiszűrve: egyezik ezzel: „$pattern”';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Kiszűrve: feladó „$pattern”';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Kiszűrve: ismétlődő karakterek';

  @override
  String get messageFilter_reasonDuplicate => 'Kiszűrve: ismétlődő üzenet';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Kiszűrve: ugyanaz az üzenet több feladótól';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Kiszűrve: jövőbeli idővel küldték';

  @override
  String get messageFilter_reasonLearned =>
      'Kiszűrve: hasonlít az Ön által spamnek jelölt üzenetekhez';

  @override
  String get messageFilter_reasonManual => 'Kiszűrve: Ön spamnek jelölte';

  @override
  String get messageFilter_notSpam => 'Nem spam';

  @override
  String get messageFilter_hideAgain => 'Elrejtés';

  @override
  String get messageFilter_markSpam => 'Jelölés spamként';

  @override
  String get messageFilter_markedSpam => 'Spamként megjelölve';

  @override
  String get messageFilter_markedNotSpam => 'Nem spamként megjelölve';

  @override
  String get messageFilter_filterSender => 'E feladó szűrése';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Elrejti a(z) „$name” összes üzenetét?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Ehhez hasonló üzenetek szűrése…';

  @override
  String get messageFilter_channelToggle => 'Üzenetek szűrése ezen a csatornán';

  @override
  String get messageFilter_ghostIconTooltip => 'Az üzenetszűrő elrejtette';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Újracsatlakozás…';

  @override
  String get connectSheet_title => 'Rádió csatlakoztatása';

  @override
  String connectSheet_reconnect(String name) {
    return 'Újracsatlakozás: $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Rádió kiválasztása';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB vagy TCP';

  @override
  String get connectSheet_stopReconnecting => 'Újracsatlakozás leállítása';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Nem érhető el: $name. Ellenőrizze, hogy be van-e kapcsolva és a közelben van-e.';
  }

  @override
  String get chat_composerOffline => 'Üzenetküldéshez csatlakozzon rádióhoz';

  @override
  String get modelDownload_notDownloaded => 'Nincs letöltve';

  @override
  String get modelDownload_downloading => 'Letöltés';

  @override
  String get modelDownload_active => 'Aktív';

  @override
  String get modelDownload_failed => 'A letöltés sikertelen';

  @override
  String get modelDownload_incomplete => 'Hiányos';

  @override
  String get modelDownload_verifying => 'A letöltés ellenőrzése';

  @override
  String get modelDownload_useModel => 'Ezt a modellt használja';

  @override
  String modelDownload_removeFailed(String error) {
    return 'A modellt nem sikerült eltávolítani: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Tömörítés';

  @override
  String chatCompression_label(String mode) {
    return 'Tömörítés: $mode';
  }

  @override
  String get chatCompression_off => 'Ki';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'Az ebben a csevegésben küldött üzenetekre vonatkozik. Ezen a telefonon van mentve.';

  @override
  String get chatCompression_offDescription =>
      'Nincs tömörítés. A szöveg pontosan úgy megy el, ahogy beírta. Minden alkalmazás el tudja olvasni. Nem takarít meg bájtokat.';

  @override
  String get chatCompression_smazDescription =>
      'Veszteségmentes tömörítés rövid szövegekhez. A címzett alkalmazásának támogatnia kell a SMAZ-ot, más alkalmazások olvashatatlan „s:…” szöveget mutatnak. Csak akkor használja, ha kisebb lesz tőle az üzenet, így nem minden üzenet tömörített.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Nem veszteségmentes. Néhány cirill betűt hasonlóan kinéző latinra cserél (А→A, З→3) a bájtok megtakarítására. Dekódolás nélkül olvasható bármely alkalmazásban, de a pontos karakterek megváltoznak, az itt elküldött saját üzeneteit is beleértve. Hatással lehet a másolásra, a keresésre és a műszaki szövegekre. Az eredmény a választott profiltól függ.';

  @override
  String get chatCompression_profile => 'Cyr2Lat profil';

  @override
  String get chatCompression_noStorageId =>
      'A tömörítés nem módosítható, amíg ez a csatorna nem szinkronizált a rádióról.';

  @override
  String get chatCompression_saveFailed =>
      'A tömörítési beállítást nem sikerült menteni. A mentett beállítás látható.';

  @override
  String get messageMeta_smazCompressed => 'SMAZ-szal tömörítve';

  @override
  String get addContact_title => 'Kapcsolat hozzáadása';

  @override
  String get addContact_infoBanner =>
      'Ha ismeri annak a nyilvános kulcsát, akivel kapcsolatba szeretne lépni, kézzel is hozzáadhatja, anélkül hogy meg kellene várnia a hirdetését.';

  @override
  String get addContact_contactType => 'Kapcsolat típusa';

  @override
  String get addContact_name => 'Név';

  @override
  String get addContact_nameRequired => 'Adjon meg egy nevet';

  @override
  String get addContact_publicKeyHex => 'Nyilvános kulcs (hex)';

  @override
  String get addContact_publicKeyRequired => 'Adjon meg egy nyilvános kulcsot';

  @override
  String get addContact_publicKeyInvalid =>
      'A nyilvános kulcsnak 64 hexadecimális karakterből (32 bájt) kell állnia';

  @override
  String get addContact_clipboardKeyLoaded =>
      'A nyilvános kulcs kitöltve. Válasszon kapcsolattípust, adjon meg egy nevet, és koppintson a Mentés gombra.';

  @override
  String get addContact_fromDiscovered =>
      'Hozzáadás a felfedezett kapcsolatok közül';

  @override
  String get addContact_saveFailed => 'A kapcsolat hozzáadása nem sikerült.';

  @override
  String get coordinateMap_title => 'Hely';

  @override
  String get coordinate_copyLocation => 'Hely másolása';

  @override
  String get coordinate_openInMaps => 'Megnyitás a térképeken';

  @override
  String get coordinate_copied => 'Hely másolva';

  @override
  String get chess_menuGames => 'Sakkjátszmák';

  @override
  String chess_menuGamesCount(int count) {
    return 'Sakkjátszmák ($count)';
  }

  @override
  String get chess_sheetTitle => 'Sakk';

  @override
  String get chess_sectionNewGame => 'Új játszma';

  @override
  String get chess_sectionYourGames => 'Játszmáid';

  @override
  String get chess_sectionInvites => 'Nyitott felkérések';

  @override
  String get chess_sectionLive => 'Élő játszmák';

  @override
  String get chess_sectionFinished => 'Befejezett';

  @override
  String get chess_newChallenge => 'Kihívás valakinek';

  @override
  String get chess_newChallengeSubtitle =>
      'Válassz valakit, akit nemrég hallottál ezen a csatornán';

  @override
  String get chess_newOpenInvite => 'Nyitott felkérés közzététele';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Bárki elfogadhatja ezen a csatornán';

  @override
  String get chess_emptyTitle => 'Még nincs játszma';

  @override
  String get chess_emptySubtitle =>
      'Hívj ki valakit, vagy tegyél közzé nyitott felkérést. A csatornán bárki nézheti.';

  @override
  String chess_vs(String white, String black) {
    return '$white – $black';
  }

  @override
  String get chess_unknownPlayer => 'Ismeretlen';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter kihívta: $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Nyitott felkérésed';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Kihívtad: $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Játszma vele: $name';
  }

  @override
  String get chess_rowStarting => 'Várakozás a játszma kezdetére';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return '$number. lépés · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name ellenfelet keres';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name kihívott téged';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Idő lépésenként: $deadline';
  }

  @override
  String get chess_accept => 'Elfogadás';

  @override
  String get chess_decline => 'Elutasítás';

  @override
  String get chess_remove => 'Eltávolítás';

  @override
  String get chess_cancelInvite => 'Felkérés visszavonása';

  @override
  String get chess_cancelInviteTitle => 'Visszavonod ezt a felkérést?';

  @override
  String get chess_sendFailed =>
      'A küldés nem sikerült. Ellenőrizd a rádiókapcsolatot.';

  @override
  String chess_challengeSent(String name) {
    return 'Kihívás elküldve: $name';
  }

  @override
  String get chess_inviteSent => 'Nyitott felkérés közzétéve';

  @override
  String get chess_pickOpponent => 'Kit hívsz ki?';

  @override
  String get chess_noRecentSenders => 'Ezen a csatornán nemrég senki sem írt.';

  @override
  String get chess_deadlineLabel => 'Idő lépésenként';

  @override
  String get chess_deadlineNone => 'Nincs korlát';

  @override
  String get chess_deadline15m => '15 perc';

  @override
  String get chess_deadline1h => '1 óra';

  @override
  String get chess_deadline6h => '6 óra';

  @override
  String get chess_deadline1d => '1 nap';

  @override
  String get chess_deadline3d => '3 nap';

  @override
  String get chess_colourLabel => 'Színed';

  @override
  String get chess_colourRandom => 'Véletlen';

  @override
  String get chess_colourWhite => 'Világos';

  @override
  String get chess_colourBlack => 'Sötét';

  @override
  String get chess_sendChallenge => 'Kihívás küldése';

  @override
  String get chess_postInvite => 'Felkérés közzététele';

  @override
  String get chess_gameGone => 'Ez a játszma már nem elérhető.';

  @override
  String chess_playerYou(String name) {
    return '$name (te)';
  }

  @override
  String get chess_toMoveChip => 'Lépésen van';

  @override
  String get chess_statusYourMove => 'Te lépsz';

  @override
  String chess_statusWaiting(String name) {
    return 'Várakozás rá: $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name lép';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Erre a lépésre még $time van hátra';
  }

  @override
  String get chess_statusOverdue => 'Az erre a lépésre szánt idő lejárt';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name döntetlent ajánl';
  }

  @override
  String get chess_statusUnknownPosition =>
      'A tábla a következő lépéssel jelenik meg.';

  @override
  String get chess_statusUnverified =>
      'A játékosok még nincsenek megerősítve. Kérj frissítést az ellenőrzésükhöz.';

  @override
  String get chess_statusPlayersUnchecked =>
      'A játékosok nincsenek megerősítve: ez a telefon nem hallotta a felkérést.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Előfordulhat, hogy a lépésed nem ment el. Koppints a „Frissítés kérése” gombra az újraküldéshez.';

  @override
  String get chess_actionResign => 'Feladás';

  @override
  String get chess_actionOfferDraw => 'Döntetlen ajánlása';

  @override
  String get chess_actionAcceptDraw => 'Döntetlen elfogadása';

  @override
  String get chess_actionClaimTimeout => 'Nyerés követelése időtúllépés miatt';

  @override
  String get chess_actionNudge => 'Frissítés kérése';

  @override
  String get chess_actionNudgeTooltip =>
      'Kérd meg a játékosokat, hogy küldjék el újra a legutóbbi lépést';

  @override
  String get chess_resignConfirmTitle => 'Feladod ezt a játszmát?';

  @override
  String get chess_resignConfirmBody => 'Az ellenfeled nyer.';

  @override
  String get chess_movesTitle => 'Lépések';

  @override
  String get chess_noMovesYet => 'Még nincs lépés';

  @override
  String get chess_movesMissed => '(kimaradt)';

  @override
  String get chess_promoteTitle => 'Átváltozás';

  @override
  String get chess_pieceQueen => 'Vezér';

  @override
  String get chess_pieceRook => 'Bástya';

  @override
  String get chess_pieceBishop => 'Futó';

  @override
  String get chess_pieceKnight => 'Huszár';

  @override
  String get chess_pieceKing => 'Király';

  @override
  String get chess_piecePawn => 'Gyalog';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, világos';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, sötét';
  }

  @override
  String get chess_resultDraw => 'Döntetlen';

  @override
  String chess_resultWon(String name) {
    return '$name nyert';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Matt';

  @override
  String get chess_endResignation => 'Feladás';

  @override
  String get chess_endTimeout => 'Időtúllépés';

  @override
  String get chess_endDrawAgreed => 'Megegyezéses döntetlen';

  @override
  String get chess_endStalemate => 'Patt';

  @override
  String get chess_endInsufficient => 'Nincs elég figura a mattadáshoz';

  @override
  String get chess_endFiftyMoves => 'Ötvenlépéses szabály';

  @override
  String get chess_endRepetition => 'Állásismétlés';

  @override
  String get chess_endCancelled => 'Felkérés visszavonva';

  @override
  String get chess_endDeclined => 'Kihívás elutasítva';

  @override
  String get chess_endExpired => 'A felkérés lejárt';

  @override
  String get chess_endTaken => 'Valaki más előbb elfogadta';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours ó $minutes perc';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days n $hours ó';
  }

  @override
  String get chess_notificationSender => 'Sakk';

  @override
  String chess_notifyChallenge(String name) {
    return '$name kihívott egy játszmára';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name elfogadta a játszmádat';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name elfogadta a játszmádat. Világossal játszol, te lépsz.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name elutasította a kihívásodat';
  }

  @override
  String get chess_notifyTaken => 'Valaki más előbb elfogadta ezt a játszmát';

  @override
  String get chess_notifyGameStartedYourMove =>
      'A játszmád elindult. Világossal játszol, te lépsz.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name lépett: $move. Te jössz.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'A $name elleni játszmád véget ért';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name feladta. Te nyertél.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name döntetlent ajánl';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name elfogadta a döntetlent';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name időtúllépés miatt nyerést követelt';
  }

  @override
  String get messageUrlImageLoadFailed => 'A kép nem tölthető be';

  @override
  String get repeater_accessRegionsTitle => 'Hozzáférés és régiók';

  @override
  String get repeater_aclAdd => 'Társ hozzáadása';

  @override
  String get repeater_aclAddAction => 'Társ hozzáadása';

  @override
  String get repeater_aclEmpty => 'Nincs társ az ACL-ben';

  @override
  String get repeater_aclInvalidPubkey =>
      'Adja meg a teljes nyilvános kulcsot (64 hexadecimális karakter)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'Az ACL nem tölthető be: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Koppintson a frissítésre az ACL ismétlőről való betöltéséhez';

  @override
  String get repeater_aclManualAdd => 'Hozzáadás';

  @override
  String get repeater_aclManualEntry => 'Nyilvános kulcs';

  @override
  String get repeater_aclManualEntryHelper =>
      'Teljes nyilvános kulcs hexadecimálisan (64 karakter)';

  @override
  String get repeater_aclNoCompanionsFound => 'Nem található társ';

  @override
  String get repeater_aclRefresh => 'ACL frissítése';

  @override
  String repeater_aclRemoveAction(String name) {
    return '$name eltávolítása';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Eltávolítja $name nevű társat az ACL-ből?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Eltávolítás az ACL-ből';

  @override
  String get repeater_aclRemoveTooltip => 'Eltávolítás az ACL-ből';

  @override
  String get repeater_aclRole => 'Szerepkör';

  @override
  String get repeater_aclRoleAdmin => 'Rendszergazda';

  @override
  String get repeater_aclRoleGuest => 'Vendég';

  @override
  String get repeater_aclRoleReadOnly => 'Csak olvasható';

  @override
  String get repeater_aclRoleReadWrite => 'Olvasás és írás';

  @override
  String get repeater_aclScreenTitle => 'Hozzáférés-vezérlési lista';

  @override
  String get repeater_aclSearch => 'Társak keresése';

  @override
  String get repeater_aclTileSubtitle =>
      'Társak, akik bejelentkezhetnek erre az ismétlőre';

  @override
  String get repeater_aclTitle => 'Hozzáférés-vezérlés';

  @override
  String get repeater_aclUnknownNode => 'Ismeretlen csomópont';

  @override
  String get repeater_cliCommandCopied => 'Parancs másolva';

  @override
  String get repeater_cliResendCommand => 'Parancs újraküldése';

  @override
  String get repeater_regionsAdd => 'Régió hozzáadása';

  @override
  String get repeater_regionsAddAction => 'Régió hozzáadása';

  @override
  String repeater_regionsChildOf(String parent) {
    return '$parent alrégiója';
  }

  @override
  String get repeater_regionsDefault => 'Alapértelmezett régió';

  @override
  String get repeater_regionsDefaultHelper =>
      'Az ismétlő saját forgalmához használt hatókör';

  @override
  String get repeater_regionsDefaultNone => 'Nincs';

  @override
  String get repeater_regionsEmpty => 'Nincs megadva régió';

  @override
  String get repeater_regionsFloodAllowed => 'Flood engedélyezve';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Flood engedélyezése';

  @override
  String get repeater_regionsFloodDenied => 'Flood tiltva';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Flood tiltása';

  @override
  String get repeater_regionsHasChildren =>
      'alrégiói vannak. Előbb távolítsa el azokat';

  @override
  String get repeater_regionsHome => 'Saját régió';

  @override
  String get repeater_regionsHomeHelper =>
      'Hol helyezkedik el az ismétlő a régiófában';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'A régiók nem tölthetők be: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Koppintson a frissítésre a régiók ismétlőről való betöltéséhez';

  @override
  String get repeater_regionsParent => 'Szülőrégió';

  @override
  String get repeater_regionsParentHelper =>
      'Nem kötelező. Az új régiót egy meglévő alá helyezi';

  @override
  String get repeater_regionsRefresh => 'Régiók frissítése';

  @override
  String repeater_regionsRemoveAction(String name) {
    return '$name eltávolítása';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Eltávolítja $name régiót az ismétlőről?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Régió eltávolítása';

  @override
  String get repeater_regionsRemoveTooltip => 'Régió eltávolítása';

  @override
  String get repeater_regionsScreenTitle => 'Ismétlő régiói';

  @override
  String get repeater_regionsTileSubtitle =>
      'Az ismétlő flood régiói és saját régiója';

  @override
  String get repeater_regionsTitle => 'Régiók';

  @override
  String get repeater_regionsWildcard => 'Hatókör nélkül (*)';

  @override
  String get repeater_startOta => 'OTA indítása';

  @override
  String get repeater_startOtaConfirm =>
      'Az átjátszó OTA módba kerül. Folytatja?';

  @override
  String get repeater_startOtaSubtitle => 'Az átjátszó OTA módba kerül';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Utoljára csatlakozva $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => 'Utoljára csatlakozva az imént';

  @override
  String get deviceInfo_storage => 'Tárhely';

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
  String get deviceInfo_device => 'Eszköz';

  @override
  String get deviceInfo_model => 'Modell';

  @override
  String get deviceInfo_buildDate => 'Build dátuma';

  @override
  String get deviceInfo_runningSince => 'Indítás ideje';

  @override
  String get deviceInfo_radioClock => 'Rádió órája';

  @override
  String deviceInfo_clockBehind(String duration) {
    return 'Késik $duration';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return 'Siet $duration';
  }

  @override
  String get deviceInfo_clockInSync => 'Szinkronban';

  @override
  String get deviceInfo_connection => 'Kapcsolat';

  @override
  String get deviceInfo_link => 'Típus';

  @override
  String get deviceInfo_connectedSince => 'Csatlakozás ideje';

  @override
  String get deviceInfo_lastConnected => 'Utolsó csatlakozás';

  @override
  String get deviceInfo_signal => 'Jel';

  @override
  String get deviceInfo_signalUpdated => '10mp-enként frissül';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'Bluetooth PIN';

  @override
  String get deviceInfo_pinFixed => 'Rögzített';

  @override
  String get deviceInfo_pinNotFixed => 'Nem rögzített';

  @override
  String get deviceInfo_pinNotFixedHint => 'Véletlenszerű vagy 123456';

  @override
  String get deviceInfo_reportPinNotFixed =>
      'Nem rögzített (véletlenszerű vagy alapértelmezett)';

  @override
  String get deviceInfo_locationSet => 'Beállítva';

  @override
  String get deviceInfo_locationNotSet => 'Nincs beállítva';

  @override
  String get deviceInfo_showPin => 'PIN megjelenítése';

  @override
  String get deviceInfo_hidePin => 'PIN elrejtése';

  @override
  String get deviceInfo_frequency => 'Frekvencia';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'TX teljesítmény';

  @override
  String get deviceInfo_hashSize => 'Hash mérete';

  @override
  String get deviceInfo_repeat => 'Ismétlés';

  @override
  String get deviceInfo_on => 'Be';

  @override
  String get deviceInfo_off => 'Ki';

  @override
  String get deviceInfo_airtimeDescription => 'Összesen a rádió indítása óta';

  @override
  String get deviceInfo_privacy => 'Adatvédelem';

  @override
  String get deviceInfo_transmit => 'Adás';

  @override
  String get deviceInfo_receive => 'Vétel';

  @override
  String get deviceInfo_telemetryDescription =>
      'A saját rádióból, az oldal megnyitásakor vagy frissítésekor frissül';

  @override
  String get deviceInfo_asText => 'Szövegként';

  @override
  String get deviceInfo_viewAsText => 'Megtekintés szövegként';

  @override
  String get deviceInfo_copied => 'Eszközadatok másolva';

  @override
  String get deviceInfo_saved => 'Eszközadatok mentve';

  @override
  String get deviceInfo_reportGenerated => 'Létrehozva';

  @override
  String get deviceInfo_protocolVersion => 'Protokollverzió';

  @override
  String get deviceInfo_customVars => 'Egyéni változók';

  @override
  String get deviceInfo_maxTxPower => 'Max. TX teljesítmény';

  @override
  String get deviceInfo_noiseFloor => 'Zajszint';

  @override
  String get deviceInfo_lastRssi => 'Utolsó RSSI';

  @override
  String get deviceInfo_lastSnr => 'Utolsó SNR';

  @override
  String deviceInfo_db(String db) {
    return '$db dB';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '${days}n $hoursó';
  }

  @override
  String deviceInfo_durationHours(int hours, int minutes) {
    return '$hoursó ${minutes}p';
  }

  @override
  String deviceInfo_durationMinutes(int minutes, int seconds) {
    return '${minutes}p ${seconds}s';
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
      other: '$days nap',
      one: '$days nap',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours óra',
      one: '$hours óra',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days nap',
      one: '$days nap',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours óra',
      one: '$hours óra',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String deviceInfo_forSeconds(int seconds) {
    return '$seconds mp';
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
  String get deviceInfo_app => 'Alkalmazás';

  @override
  String get shareContact_title => 'Névjegy megosztása';

  @override
  String get shareContact_scanHint => 'Beolvasással hozzáadható ez a névjegy';

  @override
  String get shareContact_copyKey => 'Kulcs másolása';

  @override
  String get shareContact_shareFailed => 'Nem sikerült megosztani a névjegyet';

  @override
  String get shareContact_info =>
      'A közvetlen csevegéshez mindkét félnek szerepelnie kell a másik kapcsolatai között.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Csatlakozol a #$tag csatornához?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'Ez egy nyilvános hashtagcsatornát ad hozzá. Bárki csatlakozhat.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'Ez egy közösségi hashtagcsatornát ad hozzá ehhez: $community. Csak a közösség tagjai csatlakozhatnak.';
  }

  @override
  String get chat_joinHashtagAction => 'Csatlakozás';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Nem sikerült csatlakozni ehhez: #$tag';
  }

  @override
  String get mention_suggestions => 'Említési javaslatok';

  @override
  String get mention_recent => 'Legutóbbi';

  @override
  String get repeater_deviceInfoSubtitle => 'Firmware és üzemeltető információ';

  @override
  String get repeaterInfo_operatorInfo => 'Üzemeltető információ';

  @override
  String get repeaterInfo_firmwareCopied => 'Firmware-verzió másolva';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Alapja: MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Build: $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied => 'Üzemeltető információ másolva';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Nincs válasz az átjátszótól';

  @override
  String get repeaterInfo_needsFirmware =>
      'Ennek az átjátszónak a firmware-e nem osztja meg sem a verzióját, sem az üzemeltető információt. Ehhez v1.12 vagy újabb firmware szükséges.';

  @override
  String get repeaterInfo_adminDetails => 'Admin adatok';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Minden értéket csak koppintásra kér le';

  @override
  String get repeaterInfo_tapToLoad => 'Koppintson a betöltéshez';

  @override
  String get repeaterInfo_lastReset => 'Utolsó újraindulás';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Leállás: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Ebben a firmware-ben nem érhető el';

  @override
  String get repeaterInfo_notOnBoard => 'Ezen a panelen nem érhető el';

  @override
  String get repeaterInfo_power => 'Tápellátás';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Napelem: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Külső: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Töltés: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: nincs válasz';
  }

  @override
  String get common_yes => 'Igen';

  @override
  String get common_no => 'Nem';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Nincs beállítva';

  @override
  String get mcoimg_drawAction => 'Kép rajzolása (MCOimg)';

  @override
  String get mcoimg_received => 'Kép érkezett';

  @override
  String get mcoimg_cannotSend => 'Az MCOimg nem fér el egyetlen csomagban';

  @override
  String get mcoimg_saved => 'Kép mentve';

  @override
  String get mcoimg_startTitle => 'Rajz küldése';

  @override
  String get mcoimg_drawNew => 'Új MCOimg rajzolása';

  @override
  String get mcoimg_drawShapes => 'Rajzolás alakzatokkal és szöveggel';

  @override
  String get mcoimg_importPicture => 'Kép importálása';

  @override
  String get mcoimg_couldNotReadImage => 'Ezt a képet nem sikerült beolvasni';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes B)';
  }

  @override
  String get mcoimg_importTitle => 'Kép importálása';

  @override
  String get mcoimg_size => 'Méret';

  @override
  String get mcoimg_palette => 'Paletta';

  @override
  String get mcoimg_paletteMonochrome => 'Egyszínű';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => 'Raszterezés';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return '$profile használata, $width × $height, hogy elférjen egy csomagban';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bájt · 1 csomag';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bájt · 1 csomag · NEM FÉR EL';
  }

  @override
  String get mcoimg_useInEditor => 'Használat a szerkesztőben';

  @override
  String get mcoimg_transportChannelData => 'Csatornaadat';

  @override
  String get mcoimg_transportChannelText => 'Csatornaszöveg';

  @override
  String get mcoimg_transportDirectMessage => 'Közvetlen üzenet';

  @override
  String get mcoimg_sendTitle => 'MCOimg küldése';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget bájt';
  }

  @override
  String get mcoimg_airtime => 'Adásidő';

  @override
  String get mcoimg_airtimeUnknown => 'ismeretlen';

  @override
  String get mcoimg_conversionWarning =>
      'Ez a kódolás átalakítja a rajzot; a színek vagy a szerkeszthetőség megváltozhat.';

  @override
  String get mcoimg_doesNotFit => 'Nem fér el';

  @override
  String get mcoimg_saveAsPng => 'Mentés PNG-ként';

  @override
  String get mcoimg_copyPayload => 'Adatok másolása';

  @override
  String get mcoimg_payloadCopied => 'A kép adatai átmásolva';

  @override
  String get mcoimg_unsupportedFormat => 'Nem támogatott képformátum';

  @override
  String get mcoimg_decodeFailed => 'Ezt a képet nem sikerült megjeleníteni';

  @override
  String get mcoimg_editorTitle => 'MCOimg rajzolása';

  @override
  String get mcoimg_textTitle => 'Szöveg';

  @override
  String get mcoimg_textHint => 'Rajzolandó szöveg';

  @override
  String get mcoimg_canvasSize => 'Vászon mérete';

  @override
  String get mcoimg_previewAndSend => 'Előnézet és küldés';

  @override
  String get mcoimg_toolPencil => 'Ceruza';

  @override
  String get mcoimg_toolEraser => 'Radír';

  @override
  String get mcoimg_toolFill => 'Kitöltés';

  @override
  String get mcoimg_toolPickColor => 'Szín felvétele';

  @override
  String get mcoimg_toolDot => 'Pont';

  @override
  String get mcoimg_toolLine => 'Vonal';

  @override
  String get mcoimg_toolRectangle => 'Téglalap';

  @override
  String get mcoimg_toolEllipse => 'Ellipszis';

  @override
  String get mcoimg_redo => 'Újra';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes bájttal túl nagy';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Becsült adásidő (1 csomag, ez a rádió)';

  @override
  String get mcoimg_encoding => 'Kódolás…';

  @override
  String get mcoimg_compressingFurther =>
      'Kisebb kódolás keresése folyik. Már most elküldheti.';

  @override
  String get mcoimg_senderNameUnknown =>
      'A küldés akkor érhető el, ha a rádió neve ismert.';

  @override
  String get mcoimg_radioDisconnected =>
      'A kép küldéséhez csatlakoztasson egy rádiót.';

  @override
  String get mcoimg_previewFailed =>
      'Ez a kódolás visszafejtve nem egyezett, ezért nem küldhető el.';

  @override
  String get mcoimg_encodeFailed =>
      'Ezt a rajzot nem lehet kódolni. Próbáljon kevesebb színt vagy kevesebb szöveget.';

  @override
  String get mcoimg_flattenToV3 =>
      'Lapítás v3-ba (nem szerkeszthető, a szöveg képponttá válik)';

  @override
  String get mcoimg_flattenWarning =>
      'A vonalak, alakzatok és a szöveg képponttá válnak. A fogadók nem tudják szerkeszteni őket.';

  @override
  String get mcoimg_keepEditing => 'Szerkesztés folytatása';

  @override
  String get mcoimg_sendFailed => 'A kép nem lett elküldve. A rajz megmaradt.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'A rádió nem erősítette meg a képet, ezért lehet, hogy nem ment el. A rajz megmaradt.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'A kép már nem fér el egyetlen csomagban. A rajz megmaradt.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'A kapcsolat megváltozott. Ellenőrizze az előnézetet, és küldje el újra.';

  @override
  String get mcoimg_imagePreview => 'Kép';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Eredeti szöveg';

  @override
  String get mcoimg_sendFailedRow => 'Nem elküldve';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Nincs megerősítve';

  @override
  String get mcoimg_toolSelect => 'Kijelölés és mozgatás';

  @override
  String get mcoimg_toolPan => 'Nézet mozgatása';

  @override
  String get mcoimg_toolPath => 'Töröttvonal';

  @override
  String get mcoimg_toolWave => 'Görbe';

  @override
  String get mcoimg_strokeColor => 'Vonal színe';

  @override
  String get mcoimg_fillColor => 'Kitöltés színe';

  @override
  String get mcoimg_noFill => 'Nincs kitöltés';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Vonalvastagság $width';
  }

  @override
  String get mcoimg_thinner => 'Vékonyabb vonal';

  @override
  String get mcoimg_thicker => 'Vastagabb vonal';

  @override
  String get mcoimg_closedShape => 'Zárt alakzat';

  @override
  String get mcoimg_finishPath => 'Töröttvonal befejezése';

  @override
  String get mcoimg_layers => 'Rétegek';

  @override
  String get mcoimg_pixelLayer => 'Képpontréteg';

  @override
  String mcoimg_layerText(String text) {
    return 'Szöveg: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Csoport';

  @override
  String get mcoimg_bringForward => 'Előrehozás';

  @override
  String get mcoimg_sendBackward => 'Hátraküldés';

  @override
  String get mcoimg_showLayer => 'Réteg megjelenítése';

  @override
  String get mcoimg_hideLayer => 'Réteg elrejtése';

  @override
  String get mcoimg_hiddenNotSent =>
      'Az elrejtett rétegek itt maradnak, de nem lesznek elküldve.';

  @override
  String get mcoimg_applyStyle => 'Jelenlegi színek és vastagság használata';

  @override
  String get mcoimg_editText => 'Szöveg szerkesztése';

  @override
  String get mcoimg_deeperCurve => 'Mélyebb görbe';

  @override
  String get mcoimg_shallowerCurve => 'Laposabb görbe';

  @override
  String get mcoimg_flipCurve => 'Görbe megfordítása';

  @override
  String get mcoimg_zoomIn => 'Nagyítás';

  @override
  String get mcoimg_zoomOut => 'Kicsinyítés';

  @override
  String get mcoimg_fitToView => 'Illesztés a nézethez';

  @override
  String get mcoimg_pixelGrid => 'Képpontrács';

  @override
  String get mcoimg_customSize => 'Egyéni méret';

  @override
  String get mcoimg_width => 'Szélesség';

  @override
  String get mcoimg_height => 'Magasság';

  @override
  String get mcoimg_sizeRange => '1 és 256 között';

  @override
  String get mcoimg_apply => 'Alkalmaz';

  @override
  String get mcoimg_pixelPresets => 'Képpontos rajz';

  @override
  String get mcoimg_vectorPresets => 'Alakzatok és szöveg';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Szürkeárnyalatok $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Széles tartomány $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Jelenlegi paletta';

  @override
  String get mcoimg_paletteRemapNote =>
      'A már megrajzolt színek az új paletta legközelebbi színére változnak.';

  @override
  String get mcoimg_customColor => 'Egyéni szín';

  @override
  String get mcoimg_customColorRequested => 'Kért';

  @override
  String get mcoimg_customColorNearest => 'Legközelebbi a palettán';

  @override
  String get mcoimg_red => 'Piros';

  @override
  String get mcoimg_green => 'Zöld';

  @override
  String get mcoimg_blue => 'Kék';

  @override
  String get mcoimg_useColor => 'Szín használata';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Szín: $hex';
  }

  @override
  String get mcoimg_transparent => 'Átlátszó';

  @override
  String get mcoimg_clearTitle => 'Törli a vásznat?';

  @override
  String get mcoimg_clearMessage => 'Minden, amit rajzolt, törlődik.';

  @override
  String get mcoimg_discardTitle => 'Elveti ezt a rajzot?';

  @override
  String get mcoimg_discardMessage => 'A rajzon végzett módosítások elvesznek.';

  @override
  String get mcoimg_discard => 'Elvetés';

  @override
  String get mcoimg_tooManyColors =>
      'Ez a rajz már 64 színt használ. Válasszon egy már használt színt.';

  @override
  String get mcoimg_noTransparentColor =>
      'A paletta minden színe szerepel a képen, így nem maradt szabad szín az átlátszóság jelölésére.';

  @override
  String get mcoimg_transparencyDropped =>
      'Ennek a palettának nincs szabad színe az átlátszóságra, ezért az átlátszó részek most fehérek.';

  @override
  String get mcoimg_textUnsupported =>
      'Ez a szöveg olyan karaktereket tartalmaz, amelyek nem küldhetők el.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Szövegméret $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'A keret a jobb szélig ér';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Keret szélessége $width';
  }

  @override
  String get mcoimg_alignLeft => 'Balra';

  @override
  String get mcoimg_alignCenter => 'Középre';

  @override
  String get mcoimg_alignRight => 'Jobbra';

  @override
  String get mcoimg_sizePending => 'Méret mérése…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget bájt · elfér';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget bájt · $over bájttal több';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Rajzvászon, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'További lehetőségek';

  @override
  String get mcoimg_textSheetTitle => 'Szöveg';

  @override
  String get mcoimg_importTooLarge => 'Ez a kép túl nagy az importáláshoz';

  @override
  String get mcoimg_importCrop => 'Vágás';

  @override
  String get mcoimg_cropAspectOriginal => 'Eredeti';

  @override
  String get mcoimg_cropAspectSquare => 'Négyzet';

  @override
  String get mcoimg_cropAspectFree => 'Szabad';

  @override
  String get mcoimg_cropReset => 'Vágás visszaállítása';

  @override
  String get mcoimg_cropAreaLabel =>
      'Vágási terület. Húzza az áthelyezéshez, vagy húzzon egy sarkot az átméretezéshez.';

  @override
  String get mcoimg_importPreview => 'Előnézet';

  @override
  String get mcoimg_importOriginal => 'Eredeti';

  @override
  String get mcoimg_importResult => 'Ahogy elküldjük';

  @override
  String get mcoimg_importQuality => 'Méret és színek';

  @override
  String get mcoimg_scaling => 'Méretezés';

  @override
  String get mcoimg_scalingPixelArt => 'Pixelgrafika';

  @override
  String get mcoimg_scalingPhoto => 'Fénykép';

  @override
  String get mcoimg_scalingHelp =>
      'A pixelgrafika megtartja az éles széleket és a pontos színeket. A fénykép összemossa a szomszédos képpontokat a simább árnyalatokért.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count szín';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count szürkeárnyalat';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count szín, bővített készlet';
  }

  @override
  String get mcoimg_paletteExact =>
      'Ez a paletta a kép minden színét tartalmazza.';

  @override
  String get mcoimg_transparency => 'Átlátszóság';

  @override
  String get mcoimg_transparencyHelp =>
      'Az MCOimg képpontjai vagy teljesen átlátszók, vagy tömörek. A részben átlátszó képpontok átlátszóvá válnak, vagy összemosódnak egy háttérszínnel.';

  @override
  String get mcoimg_transparencyKeep => 'Átlátszó marad';

  @override
  String get mcoimg_transparencyFill => 'Háttér kitöltése';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Átlátszó $percent% átlátszatlanság alatt';
  }

  @override
  String get mcoimg_backgroundColor => 'Háttérszín';

  @override
  String get mcoimg_colorWhite => 'Fehér';

  @override
  String get mcoimg_colorLightGray => 'Világosszürke';

  @override
  String get mcoimg_colorDarkGray => 'Sötétszürke';

  @override
  String get mcoimg_colorBlack => 'Fekete';

  @override
  String get mcoimg_colorRed => 'Piros';

  @override
  String get mcoimg_colorGreen => 'Zöld';

  @override
  String get mcoimg_colorBlue => 'Kék';

  @override
  String get mcoimg_colorYellow => 'Sárga';

  @override
  String get mcoimg_bytesLabel => 'Bájtok';

  @override
  String get mcoimg_format => 'Formátum';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Előnézet frissítése…';

  @override
  String get mcoimg_tryHarder => 'Alaposabb keresés';

  @override
  String get mcoimg_tryHarderHelp =>
      'Tovább keres kisebb kódolást. Ez eltarthat egy ideig.';

  @override
  String get mcoimg_tryingHarder => 'Alaposabb keresés folyamatban…';

  @override
  String get mcoimg_tooBigTitle => 'Túl nagy a küldéshez';

  @override
  String mcoimg_tooBigBody(int over) {
    return '$over bájttal meghaladja az egy csomagra jutó korlátot. Megnyithatja a szerkesztőben és egyszerűsítheti, vagy választhat kisebb méretet vagy palettát.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Küldés inkább fényképként';

  @override
  String get mcoimg_optimizeToFit => 'Optimalizálás az elférésért';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'A rajz nem fér el egyetlen csomagban. Válasszon olyan változatot, amely elfér. Semmi sem változik, amíg nem választ.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Most';

  @override
  String get mcoimg_fitExactPalette => 'Ugyanazok a színek, kisebb paletta';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Kevesebb szín: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Kisebb: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Nincs olyan kisebb változat, amely elférne. Egyszerűsítse a rajzot, vagy használjon kevesebb színt.';

  @override
  String get mcoimg_fitSearching => 'Elférő változatok keresése…';

  @override
  String get mcoimg_useThisVersion => 'Ennek a változatnak a használata';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes bájt';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name sakkjátszmát kezdett $opponent ellen';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name ezt lépte: $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name feladta';
  }

  @override
  String get chess_noticeWatch => 'Megtekintés';

  @override
  String get appSettings_gameNotices => 'Játszmaértesítések a csatornákon';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Megjeleníti a sakkjátszmákat a csatorna csevegésében. Egy csatornán a menüjéből elrejtheted. Az elrejtés nem állítja le a játszmát.';

  @override
  String get channels_gameNotices => 'Játszmaértesítések';

  @override
  String get channels_gameNoticesShown => 'Látszik ezen a csatornán';

  @override
  String get channels_gameNoticesHidden => 'Rejtve ezen a csatornán';

  @override
  String get channels_gameNoticesDefault => 'Az alkalmazás alapértelmezése';

  @override
  String get chess_moveConfirmTitle => 'Meglépi ezt a lépést?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Biztosan ezt szeretnéd lépni: $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Lépés';

  @override
  String get companionCli_title => 'Companion CLI';

  @override
  String get companionCli_noReply => 'Nem érkezett válasz.';

  @override
  String get companionCli_requiresFirmware =>
      'v1.18+ firmware szükséges (ver code 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Parancsok futtatása ezen a companion rádión';

  @override
  String get settings_contactsAndPrivacy => 'Kapcsolatok és adatvédelem';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Csevegés szövegmérete: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'A csevegésben két ujjal is nagyíthat';

  @override
  String get appSettings_chatTextSizeSample =>
      'Így fognak kinézni az üzenetei.';

  @override
  String get appSettings_chatTextSizeReset => 'Alapméret visszaállítása';

  @override
  String get chat_messagePrivately => 'Privát üzenet';

  @override
  String chat_senderNotHeard(String name) {
    return '$name hirdetése még nem érkezett meg, ezért nem küldhet neki privát üzenetet.';
  }

  @override
  String get chat_addSenderTitle => 'Hozzáadja a kapcsolatokhoz?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name nincs a kapcsolatai között. Hozzáadja, hogy privát üzenetet küldhessen?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Melyik $name?';
  }

  @override
  String get chat_pickSenderSubtitle =>
      'Több csomópont is ezt a nevet használja';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Kapcsolatok megteltek ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Válasszon kapcsolatot, amelyet erre cserél: $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'A kapcsolatlista tele van, és mind kedvenc. Előbb távolítson el egyet.';

  @override
  String get chat_leastRecentlyActive => 'legrégebben aktív';

  @override
  String get chat_replaceContactTitle => 'Lecseréli a kapcsolatot?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Eltávolítja $oldName kapcsolatot a rádióról, és hozzáadja ezt: $newName? A(z) $oldName csevegési előzményei megmaradnak.';
  }

  @override
  String get chat_replaceContactConfirm => 'Csere';

  @override
  String get shareChannel_title => 'Csatorna megosztása';

  @override
  String get shareChannel_scanHint =>
      'Olvassa be a kódot a csatornához való csatlakozáshoz';

  @override
  String get shareChannel_warning =>
      'A kód birtokában bárki olvashat és írhat ebben a csatornában. Csak megbízható emberekkel ossza meg.';

  @override
  String get shareChannel_copyLink => 'Link másolása';

  @override
  String get shareChannel_linkCopied => 'Csatornalink másolva';

  @override
  String get shareChannel_shareFailed => 'A csatornát nem sikerült megosztani';

  @override
  String channelSender_options(String name) {
    return 'Lehetőségek: $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Nem található rádió';

  @override
  String get scanner_checkRadioOn =>
      'Be van kapcsolva a rádió, és a közelben van?';

  @override
  String get scanner_checkNotInUse =>
      'Nem csatlakozik már másik telefonhoz vagy alkalmazáshoz? Előbb ott válassza le.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Be van kapcsolva a Bluetooth, és használhatja ez az alkalmazás?';

  @override
  String get scanner_scanFailedTitle => 'A keresés nem sikerült';

  @override
  String get scanner_scanFailedMessage =>
      'Kapcsolja ki, majd be a Bluetooth-t, aztán koppintson a Keresés gombra.';

  @override
  String get scanner_locationOffMessage =>
      'Az Android ezen verziójának a Helyadatokra van szüksége a Bluetooth-eszközök megkereséséhez. Kapcsolja be a Helyadatokat, majd koppintson a Keresés gombra.';

  @override
  String get scanner_notAllowedTitle =>
      'Az alkalmazás nem használhatja a Bluetooth-t';

  @override
  String get scanner_notAllowedMessage =>
      'Nyissa meg az eszköz beállításait, engedélyezze a Bluetooth-t ennek az alkalmazásnak, majd koppintson újra a Keresés gombra.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Nyissa meg az Android beállításait, majd az Alkalmazások, ez az alkalmazás, Engedélyek menüt. Engedélyezze a Közeli eszközöket (Android 11 vagy régebbi esetén a Helyet), majd koppintson újra a Keresés gombra.';

  @override
  String get login_passwordRejected =>
      'A jelszót nem fogadta el. Ellenőrizze, és próbálja újra.';

  @override
  String get login_noAnswer =>
      'Nincs válasz. Lehet kikapcsolva, hatótávon kívül, vagy hibás a jelszó: hibás jelszóra gyakran nem jön válasz. Ellenőrizze a jelszót, vagy módosítsa itt az útválasztást, majd próbálja újra.';

  @override
  String get login_notSent =>
      'A bejelentkezést nem sikerült elküldeni. Ellenőrizze, hogy a rádió még csatlakozik-e, majd próbálja újra.';

  @override
  String get login_usingSavedPassword => 'Bejelentkezés a mentett jelszóval…';

  @override
  String get snrIndicator_about =>
      'Ez az ikon mutatja, milyen jól hallja a rádiója a közeli átjátszókat. Több vonal erősebb jelet jelent.';

  @override
  String get snrIndicator_noneHeard =>
      'A rádiója még nem hallott közvetlenül átjátszót. Amikor hall, itt megjelenik a jel, és rákoppintva láthatja a listát.';

  @override
  String get contacts_showOnMap => 'Mutatás a térképen';

  @override
  String get contacts_myCode => 'Saját kódom';

  @override
  String get nav_chats => 'Csevegések';

  @override
  String get chats_search => 'Keresés csevegésekben és üzenetekben';

  @override
  String get chats_filterPeople => 'Emberek';

  @override
  String get chats_noUnread => 'Nincs olvasatlan';

  @override
  String get chats_noPeople => 'Még nincs üzenetváltás senkivel';

  @override
  String get chats_noPeopleHint =>
      'Válasszon egy kapcsolatot, akinek írna. A beszélgetései ezután itt jelennek meg.';

  @override
  String get chats_empty => 'Még nincs csevegés';

  @override
  String get chats_emptyHint =>
      'Koppintson a + gombra, hogy írjon valakinek vagy csatornát adjon hozzá. A beszélgetései itt jelennek meg.';

  @override
  String get chats_new => 'Új csevegés vagy csatorna';

  @override
  String get chats_messageContact => 'Üzenet egy kapcsolatnak';

  @override
  String get chats_noContactsHint =>
      'Előbb adjon hozzá egy kapcsolatot, utána írhat neki.';

  @override
  String get chats_manageChannels => 'Csatornák kezelése';

  @override
  String get chats_pin => 'Rögzítés felülre';

  @override
  String get chats_unpin => 'Feloldás';

  @override
  String get chats_pinned => 'Rögzítve';

  @override
  String get chats_markAllReadConfirm =>
      'Minden csevegést és csatornát olvasottnak jelöl? Ez nem vonható vissza.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Üzenetek';

  @override
  String get chats_nothingFound => 'Nincs találat';

  @override
  String chats_showAll(int count) {
    return 'Összes mutatása ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'A legújabb $count üzenet látható. A szűkítéshez írjon be többet.';
  }

  @override
  String get radioStats_dotHint =>
      'A felső sávban lévő pont villog, amíg a rádió ad vagy vesz.';

  @override
  String get pathTrace_notAvailableHint =>
      'Előfordulhat, hogy az útvonal egyik csomópontja hatótávon kívül van vagy ki van kapcsolva.';

  @override
  String get settingsSearch_hint => 'Keresés a beállításokban';

  @override
  String get settingsSearch_noResults => 'Nincs egyező beállítás';

  @override
  String get settingsSearch_wordsNodeName =>
      'saját nevem, felhasználónév, becenév, átnevezés, név módosítása';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, frekvencia, hatótáv, előbeállítás, sáv';

  @override
  String get settingsSearch_wordsTxPower =>
      'adóteljesítmény, jelerősség, hatótáv, adó';

  @override
  String get settingsSearch_wordsLocation =>
      'pozíció, GPS, koordináták, hol vagyok, helyzet';

  @override
  String get settingsSearch_wordsShareLocation =>
      'helyzet megosztása, helyzet elrejtése, pozíció, követés, hol vagyok';

  @override
  String get settingsSearch_wordsTelemetry =>
      'szenzorok, érzékelők, hőmérséklet, akkumulátor, mérések';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'emberek hozzáadása, új névjegyek, ismerősök mentése, automatikus elfogadás';

  @override
  String get settingsSearch_wordsTheme =>
      'sötét mód, éjszakai mód, világos mód, megjelenés, kinézet';

  @override
  String get settingsSearch_wordsColorTheme => 'színek, szín, stílus, háttér';

  @override
  String get settingsSearch_wordsTextSize =>
      'betűméret, nagyobb szöveg, nagy betűk, nagyítás, zoom';

  @override
  String get settingsSearch_wordsLanguage =>
      'nyelv váltása, magyar, angol, átállítás';

  @override
  String get settingsSearch_wordsNotifications =>
      'riasztások, figyelmeztetések, hangok, hang, némítás, csend';

  @override
  String get settingsSearch_wordsImages => 'képek, kép, fotók, fénykép, kamera';

  @override
  String get settingsSearch_wordsBattery =>
      'akku százalék, rossz töltöttségi szint, töltés, töltöttség, elem';

  @override
  String get settingsSearch_wordsUnits =>
      'kilométer, mérföld, távolság, méter, láb';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'térkép letöltése, térkép mentése, nincs internet, internet nélkül';

  @override
  String get settingsSearch_wordsMapType =>
      'műhold, műholdas, térképstílus, térkép típusa, domborzati, turistatérkép';

  @override
  String get settingsSearch_wordsFilter =>
      'spam, tiltás, üzenetek elrejtése, kéretlen, szemét, tiltott szavak';

  @override
  String get settingsSearch_wordsTranslation =>
      'lefordítás, fordító, idegen nyelv, üzenetek fordítása';

  @override
  String get settingsSearch_wordsBackup =>
      'adatok mentése, átvitel, új telefon, importálás, exportálás, biztonsági másolat';

  @override
  String get settingsSearch_wordsReboot =>
      'újraindítás, alaphelyzet, lefagyott, nem válaszol, akadozik';

  @override
  String get settingsSearch_wordsDelete =>
      'eltávolítás, törlés, kiürítés, takarítás, nullázás';

  @override
  String get settingsSearch_wordsClock =>
      'óra, rossz idő, dátum, pontos idő, óra beállítása';

  @override
  String get settingsSearch_wordsLogs =>
      'hiba jelentése, hibaelhárítás, diagnosztika, hibák, probléma';

  @override
  String get settingsSearch_wordsAbout =>
      'alkalmazás verziója, licencek, súgó, segítség, névjegy';

  @override
  String get radioStats_noRepeaters => 'Egy sem az elmúlt 30 percben';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString csomag',
      one: '1 csomag',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Hallott átjátszók';

  @override
  String get repeatersHeard_info =>
      'A rádió által az elmúlt 30 percben hallott átjátszók (hirdetések, flood csomagok és keresési válaszok)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Átjátszók ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Rendezés: $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString / $totalString';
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
      other: '$totalString csomagból $countString',
      one: '1 csomagból $countString',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first vagy $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first vagy még $count',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Melyik?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Ezeknek a névjegyeknek közös az azonosítója ($id), így az alkalmazás nem tudja, melyiket hallotta a rádió';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Átjátszók azonosítása';

  @override
  String get repeatersHeard_identifyDescription =>
      'Felkéri a hatótávon belüli átjátszókat, hogy azonosítsák magukat, így a csendesek is listázódnak, és a közös azonosítók nevet kaphatnak';

  @override
  String get repeatersHeard_identifySend => 'Kérés küldése';

  @override
  String get repeatersHeard_identifySent =>
      'Kérés elküldve. A válaszok néhány másodperc múlva érkezhetnek.';

  @override
  String get repeatersHeard_sortPackets => 'Csomagok';

  @override
  String get repeatersHeard_sortLastHeard => 'Utoljára hallva';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Hallott csomagok';

  @override
  String packetsHeard_description(int count) {
    return 'Legújabb elöl. Az alkalmazás az utolsó $count csomagot őrzi meg';
  }

  @override
  String get packetsHeard_empty =>
      'A rádió által hallott csomagok itt jelennek meg';

  @override
  String get packetsHeard_noMatches => 'Egy csomag sem felel meg a szűrőnek';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count új',
      one: '1 új',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count új csomag megjelenítése',
      one: '1 új csomag megjelenítése',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Csomagok';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Csomagok ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Csomagok ($shown / $total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return '$minutes perc alatt';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return '$duration alatt';
  }

  @override
  String get packetsHeard_duplicates => 'Ismétlődések';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$totalString közül $percent%';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Csak a többször hallott csomagok megjelenítése';

  @override
  String get packetsHeard_averageHops => 'Átl. ugrásszám';

  @override
  String packetsHeard_maxHops(int count) {
    return 'max. $count';
  }

  @override
  String get packetsHeard_perMinute => 'Percenként';

  @override
  String get packetsHeard_average => 'átl.';

  @override
  String get packetsHeard_types => 'Típusok';

  @override
  String get packetsHeard_tapToFilter => 'Koppintson a szűréshez';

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
  String get packetsHeard_clearFilter => 'Szűrő törlése';

  @override
  String get packetsHeard_typeAdvert => 'Hirdetés';

  @override
  String get packetsHeard_typeChannelMessage => 'Csatornaüzenet';

  @override
  String get packetsHeard_typeChannelData => 'Csatornaadat';

  @override
  String get packetsHeard_typeDirectMessage => 'Közvetlen üzenet';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Útvonal';

  @override
  String get packetsHeard_typeTrace => 'Nyomkövetés';

  @override
  String get packetsHeard_typeRequest => 'Kérés';

  @override
  String get packetsHeard_typeResponse => 'Válasz';

  @override
  String get packetsHeard_typeAnonRequest => 'Névtelen kérés';

  @override
  String get packetsHeard_typeControl => 'Vezérlés';

  @override
  String get packetsHeard_typeMultipart => 'Többrészes';

  @override
  String get packetsHeard_typeRaw => 'Nyers';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Típus $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Olvashatatlan';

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
    return 'Hallva: $number / $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Ismétlődés $number';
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
    return 'még $count';
  }

  @override
  String get packetsHeard_markYours => 'Saját';

  @override
  String get packetsHeard_markYourScan => 'Saját keresés';

  @override
  String get packetsHeard_markNew => 'Új';

  @override
  String get packetsHeard_markBadSignature => 'Hibás aláírás';

  @override
  String get packetsHeard_otherChannel => 'Más csatorna';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Csatorna $hash';
  }

  @override
  String get packetsHeard_encrypted => 'titkosított';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Kép: $sender · $part/$total. rész';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Kép: $sender · javítórész';
  }

  @override
  String get packetsHeard_picture => 'Kép';

  @override
  String packetsHeard_dataType(String type) {
    return 'Adattípus $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Nyugtázza az üzenetét';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'rész',
      one: 'rész',
    );
    return 'még $count $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'ugrás',
      one: 'ugrás',
    );
    return '$done / $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'kész';

  @override
  String get packetsHeard_discoverRequest => 'Felfedezési kérés';

  @override
  String get packetsHeard_discoverAnswer => 'Felfedezési válasz';

  @override
  String packetsHeard_tag(String tag) {
    return 'címke $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return '$snr jellel hallott minket';
  }

  @override
  String get packetsHeard_time => 'Idő';

  @override
  String get packetsHeard_path => 'Útvonal';

  @override
  String get packetsHeard_pathZeroHop => 'Közvetlenül a feladótól hallva';

  @override
  String get packetsHeard_route => 'Útválasztás';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ugrás',
      one: 'ugrás',
    );
    return 'még $count $_temp0 van hátra';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'régió: $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Ismeretlen régió';

  @override
  String get packetsHeard_regionNowhere => 'Nem továbbítják';

  @override
  String get packetsHeard_allRegions => 'minden régió';

  @override
  String get packetsHeard_signal => 'Jel';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Először hallva';

  @override
  String get packetsHeard_sentAt => 'Küldés ideje';

  @override
  String get packetsHeard_compression => 'Tömörítés';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Kulcs';

  @override
  String get packetsHeard_name => 'Név';

  @override
  String get packetsHeard_location => 'Hely';

  @override
  String get packetsHeard_locationNotShared => 'Nincs megosztva';

  @override
  String get packetsHeard_signedAt => 'Aláírás ideje';

  @override
  String get packetsHeard_snrPerHop => 'SNR ugrásonként';

  @override
  String get packetsHeard_bytes => 'Bájtok';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bájt',
      one: 'bájt',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return 'kb. $ms ms adásidő';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'kb. $seconds s adásidő';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Fejléc',
      'transportCodes': 'Átviteli kódok',
      'pathLength': 'Útvonalhossz',
      'path': 'Útvonal',
      'snrs': 'SNR-ek',
      'destination': 'Cél',
      'source': 'Forrás',
      'senderKey': 'Feladó kulcsa',
      'mac': 'MAC',
      'encrypted': 'Titkosított',
      'channelHash': 'Csatorna-hash',
      'publicKey': 'Nyilvános kulcs',
      'timestamp': 'Időbélyeg',
      'signature': 'Aláírás',
      'flags': 'Jelzők',
      'location': 'Hely',
      'features': 'Funkciók',
      'name': 'Név',
      'ackCode': 'ACK-kód',
      'multipart': 'Részek',
      'tag': 'Címke',
      'authCode': 'Hitelesítési kód',
      'traceFlags': 'Jelzők',
      'traceRoute': 'Útvonal',
      'controlType': 'Altípus',
      'typeFilter': 'Típusszűrő',
      'since': 'Mióta',
      'snr': 'SNR',
      'key': 'Kulcs',
      'other': 'Adat',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Transport Flood',
      'flood': 'Flood',
      'direct': 'Közvetlen',
      'other': 'Transport közvetlen',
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
      other: 'bájt',
      one: 'bájt',
    );
    return '$count x $width $_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    return '$width bájtos azonosítók';
  }

  @override
  String get packetsHeard_decrypted => 'visszafejtve';

  @override
  String get packetsHeard_signatureValid => 'Egyezik a kulccsal';

  @override
  String get packetsHeard_sinceAny => 'Bármikor';

  @override
  String get packetsHeard_copyAll => 'Összes másolása';

  @override
  String packetsHeard_copyValue(String name) {
    return '$name másolása';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return '$name másolva';
  }

  @override
  String get packetsHeard_bytesCopied => 'Csomag bájtjai másolva';

  @override
  String get packetsHeard_openContact => 'Névjegy megnyitása';

  @override
  String get packetsHeard_viewPath => 'Útvonal megtekintése';

  @override
  String get radioStats_sectionRepeaters => 'Látott átjátszók';

  @override
  String get radioStats_settingsSummary =>
      'Jel, csomagok, átjátszók és adásidő';

  @override
  String get radioStats_noReply =>
      'Még nincs válasz a rádiótól. A Rádió statisztikához v1.11-es vagy újabb companion firmware szükséges';

  @override
  String radioStats_signalDescription(String span) {
    return 'Zajszint és a rádió által hallott csomagok, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Zajszint és csomag-RSSI, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Zajszint $min és $max dBm között';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'Csomag-RSSI $min és $max dBm között';
  }

  @override
  String get radioStats_legendNoise => 'Zajszint';

  @override
  String get radioStats_legendPackets => 'Csomag-RSSI';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get radioStats_axisNow => 'most';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'csomag percenként';

  @override
  String get radioStats_axisSecondsPerMinute =>
      'adásban töltött másodperc percenként';

  @override
  String get radioStats_sectionPackets => 'Legutóbbi csomagok';

  @override
  String radioStats_packetsDescription(String span) {
    return 'A rádió által hallott csomagok, $span';
  }

  @override
  String get radioStats_lastPacket => 'Utolsó csomag';

  @override
  String radioStats_secondsAgo(int seconds) {
    return '$seconds mp-e';
  }

  @override
  String get radioStats_heard => 'Hallott';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes perc';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Percenként hallott csomagok, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Legtöbb egy perc alatt: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Egy sem az elmúlt $minutes percben';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'A rádió által hallott átjátszók, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString további';
  }

  @override
  String get radioStats_timeOnAir => 'Adásidő';

  @override
  String radioStats_averageOver(int minutes) {
    return '$minutes perces átlag';
  }

  @override
  String get radioStats_averageSinceStart => 'átlag, indulás óta';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'A rádió adással és vétellel töltött ideje, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Adásidő indulás óta';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Összesítés a rádió indulása óta ($duration ezelőtt)';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return 'utolsó $minutes perc';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return 'utolsó $seconds mp';
  }

  @override
  String get radioStats_accuracyNote =>
      'Az adatok akkor a legrészletesebbek, ha ez az ablak nyitva van (1 mp-enként olvas, háttérben 30 mp-enként)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Percenként adásban töltött másodpercek, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Adás $tx s, vétel $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'zajszint ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets csomag',
      one: '1 csomag',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Kérések';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}mp';
  }

  @override
  String get telemetry_shorterInterval => 'Rövidebb intervallum';

  @override
  String get telemetry_longerInterval => 'Hosszabb intervallum';

  @override
  String get telemetry_fewerRequests => 'Kevesebb kérés';

  @override
  String get telemetry_moreRequests => 'Több kérés';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Adjon meg egy számot $min és $max között';
  }

  @override
  String get telemetry_start => 'Indítás';

  @override
  String get telemetry_stop => 'Leállítás';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Kérés: $current/$total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Következő ${seconds}mp múlva';
  }

  @override
  String get telemetry_autoWaiting => 'Várakozás…';

  @override
  String get telemetry_autoNoReply => 'Nem jött válasz az utolsó kérésre';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kérés',
      one: '1 kérés',
    );
    return '${seconds}mp-enként, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Frissítve: $time';
  }

  @override
  String get telemetry_history => 'Előzmények';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count válasz $time óta',
      one: '1 válasz $time óta',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'A grafikonok a második választól jelennek meg';

  @override
  String get telemetry_moreRepliesHint =>
      'A grafikonok a második választól jelennek meg. Indítsa el az automatikus frissítést, vagy frissítsen, hogy több választ gyűjtsön.';

  @override
  String get telemetry_noReplyTitle => 'Nincs válasz';

  @override
  String get telemetry_rememberReplies => 'Válaszok megőrzése';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Utolsó $count válasz, GPS-szel';
  }

  @override
  String get telemetry_nothingSaved => 'Még nincs mentett válasz';

  @override
  String telemetry_savedSince(int count, String date) {
    return '$count mentve, $date óta';
  }

  @override
  String get telemetry_clearSaved => 'Mentett válaszok törlése';

  @override
  String get telemetry_clearSavedTitle => 'Törli a mentett válaszokat?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ezzel törli a csomópont $count mentett válaszát.',
      one: 'Ezzel törli a csomópont 1 mentett válaszát.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle =>
      'Leállítja a válaszok megőrzését?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A kikapcsolás törli a csomópont $count mentett válaszát.',
      one: 'A kikapcsolás törli a csomópont 1 mentett válaszát.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Kikapcsolás';

  @override
  String get telemetry_rangeVisit => 'Ez a látogatás';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap',
      one: '$count nap',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Összes';

  @override
  String get telemetry_table => 'Táblázat';

  @override
  String get telemetry_charts => 'Grafikonok';

  @override
  String get telemetry_joinDots => 'Pontok összekötése';

  @override
  String telemetry_min(String value) {
    return 'Min. $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Átl. $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Max. $value';
  }

  @override
  String get telemetry_visitsNote => 'A szaggatott vonal új látogatást jelöl.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozíció',
      one: '1 pozíció',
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
    return '$label: $count válasz, $min és $max között, legutóbbi $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Telemetria-előzmények';
}
