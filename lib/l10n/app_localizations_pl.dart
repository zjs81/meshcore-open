// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Kontakty';

  @override
  String get nav_channels => 'Kanały';

  @override
  String get nav_map => 'Mapa';

  @override
  String get common_cancel => 'Anuluj';

  @override
  String get common_ok => 'Dobrze';

  @override
  String get common_connect => 'Połącz';

  @override
  String get common_unknownDevice => 'Nieznane urządzenie';

  @override
  String get common_save => 'Zapisz';

  @override
  String get common_delete => 'Usuń';

  @override
  String get common_deleteAll => 'Usuń wszystko';

  @override
  String get common_close => 'Zamknij';

  @override
  String get common_done => 'Gotowe';

  @override
  String get common_edit => 'Edytuj';

  @override
  String get common_add => 'Dodaj';

  @override
  String get common_settings => 'Ustawienia';

  @override
  String get common_disconnect => 'Odłącz';

  @override
  String get common_connected => 'Połączono';

  @override
  String get common_disconnected => 'Odłączony';

  @override
  String get common_create => 'Utwórz';

  @override
  String get common_continue => 'Kontynuuj';

  @override
  String get common_share => 'Udostępnij';

  @override
  String get common_copy => 'Kopiuj';

  @override
  String get common_retry => 'Ponów';

  @override
  String get common_hide => 'Ukryj';

  @override
  String get common_remove => 'Usuń';

  @override
  String get common_undo => 'Wycofaj';

  @override
  String get messageStatus_sent => 'Wysłane';

  @override
  String get messageStatus_delivered => 'Dostarczone';

  @override
  String get messageStatus_pending => 'Wysyłanie';

  @override
  String get messageStatus_failed => 'Nie udało się wysłać';

  @override
  String get messageStatus_repeated => 'Usłyszałem to wielokrotnie';

  @override
  String get messageStatus_failedChannel =>
      'Twoje radio nie mogło wysłać tej wiadomości.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Za mało przekaźników jeszcze nie usłyszało. Wysłano ponownie $resends z $maxResends razy.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Wysłane, ale odpowiedź usłyszano tylko przez $hops z $required przekaźników. Mogła jednak dotrzeć dalej, niż Twoje radio jest w stanie usłyszeć.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Wysłane. Kanały nie potwierdzają dostarczenia, więc to oznacza tylko, że Twoje radio je wysłało.';

  @override
  String get messageStatus_sentDirect =>
      'Wysłane. Oczekiwanie na potwierdzenie od kontaktu.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razy',
      many: '$count razy',
      few: '$count razy',
      one: '1 raz',
    );
    return 'Usłyszano powtórnie $_temp0. Pobliskie przekaźniki przekazały je dalej.';
  }

  @override
  String get urlImage_enable => 'Włącz obrazy z URL';

  @override
  String get urlImage_possible =>
      'Możliwy obraz z URL; włącz go w Ustawieniach.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Wyłączone w ustawieniach aplikacji';

  @override
  String get common_reboot => 'Uruchom ponownie';

  @override
  String get common_loading => 'Ładowanie...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Automatyczne odświeżanie';

  @override
  String get common_interval => 'Interwał';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'Adres IP';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'Wymagana jest adresa IP.';

  @override
  String get tcpErrorPortInvalid =>
      'Numer portu musi mieścić się w zakresie od 1 do 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Transport TCP nie jest obsługiwany na tej platformie.';

  @override
  String get tcpErrorTimedOut =>
      'Połączenie TCP zakończyło się bez powodzenia.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Błąd połączenia TCP: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Wybierz wykryte urządzenie szeregowe i połącz się bezpośrednio ze swoim węzłem MeshCore.';

  @override
  String get usbScreenStatus => 'Wybierz urządzenie USB';

  @override
  String get usbScreenNote =>
      'Port szeregowy USB jest aktywny na urządzeniach z systemem Android i platformach stacjonarnych, które go obsługują.';

  @override
  String get usbScreenEmptyState =>
      'Nie znaleziono żadnych urządzeń USB. Podłącz jedno i zaktualizuj.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Nie znaleziono żadnych urządzeń USB. Podłącz jedno, a pojawi się tutaj.';

  @override
  String get usbErrorPermissionDenied =>
      'Zostało odrzucone żądanie dostępu przez USB.';

  @override
  String get usbErrorDeviceMissing =>
      'Wybór urządzenia USB już nie jest dostępny.';

  @override
  String get usbErrorInvalidPort => 'Wybierz prawidłowe urządzenie USB.';

  @override
  String get usbErrorBusy =>
      'Kolejne żądanie połączenia przez USB jest już w trakcie realizacji.';

  @override
  String get usbErrorNotConnected => 'Brak podłączonego urządzenia USB.';

  @override
  String get usbErrorOpenFailed =>
      'Nie udało się otworzyć wybranego urządzenia USB.';

  @override
  String get usbErrorConnectFailed =>
      'Nie udało się połączyć z wybranym urządzeniem USB.';

  @override
  String get usbErrorUnsupported =>
      'Port szeregowy USB nie jest obsługiwany na tym urządzeniu.';

  @override
  String get usbErrorAlreadyActive => 'Połączenie USB jest już aktywne.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Nie został wybrany żaden urządzenie USB.';

  @override
  String get usbErrorPortClosed => 'Połączenie USB nie jest aktywne.';

  @override
  String get usbErrorConnectTimedOut =>
      'Połączenie nie zostało nawiązane. Upewnij się, że urządzenie posiada oprogramowanie \"USB Companion\".';

  @override
  String get usbFallbackDeviceName =>
      'Urządzenie do komunikacji przez sieć (seria)';

  @override
  String get usbStatus_searching => 'Wyszukiwanie urządzeń USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Błąd połączenia USB: $error';
  }

  @override
  String get scanner_scanning => 'Skanowanie urządzeń...';

  @override
  String get scanner_connecting => 'Łączenie...';

  @override
  String get scanner_disconnecting => 'Odłączanie...';

  @override
  String get scanner_notConnected => 'Nie połączono';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Połączono z $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Wyszukiwanie urządzeń MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Naciśnij Skan, aby znaleźć urządzenia MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Połączenie nieudane: $error';
  }

  @override
  String get scanner_stop => 'Zatrzymaj';

  @override
  String get scanner_scan => 'Przeskanuj';

  @override
  String get scanner_bluetoothOff => 'Bluetooth jest wyłączony';

  @override
  String get scanner_bluetoothOffMessage =>
      'Prosimy włączyć Bluetooth, aby przeskanować urządzenia.';

  @override
  String get scanner_browserCannotConnect =>
      'Ta przeglądarka nie może połączyć się z radiem';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Otwórz tę stronę przez HTTPS w przeglądarce Chrome lub Edge na komputerze albo w Chrome na Androidzie. Możesz też użyć aplikacji MeshCore Open.';

  @override
  String get scanner_enableBluetooth => 'Włącz Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Potrzebujesz nowego węzła?';

  @override
  String get scanner_getNodeBody =>
      'Wielkości portfela, z MeshCore, dwuzakresowy GPS, wodoodporny, bateria na 5 dni.';

  @override
  String get scanner_getNodeAction => 'Kup tutaj';

  @override
  String get scanner_getNodeDisclosure =>
      'Link partnerski: każdy zakup wspiera MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth nie jest dostępny w tej przeglądarce ani na tym urządzeniu. Połącz się przez USB.';

  @override
  String get scanner_webNoAnswer =>
      'Brak odpowiedzi z radia. Upewnij się, że jest włączone, w zasięgu i nie jest połączone z innym urządzeniem. Jeśli było wcześniej sparowane z tym urządzeniem, usuń je z ustawień Bluetooth systemu i spróbuj ponownie.';

  @override
  String get scanner_webPairingFailed =>
      'Parowanie nie zostało ukończone. Spróbuj ponownie i wprowadź kod PIN radia, gdy system o niego poprosi.';

  @override
  String get scanner_webPickAgain =>
      'Przeglądarka nie widzi już radia. Naciśnij Przeskanuj i wybierz je ponownie.';

  @override
  String get device_quickSwitch => 'Szybka zmiana';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Ustawienia';

  @override
  String get settings_deviceInfo => 'Informacje o urządzeniu';

  @override
  String get settings_appSettings => 'Ustawienia aplikacji';

  @override
  String get settings_appSettingsSubtitle =>
      'Powiadomienia, wiadomości i preferencje mapy';

  @override
  String get settings_exportData => 'Eksportuj dane';

  @override
  String get settings_exportSubtitle => 'Zakładki i lokalizacje kontaktów';

  @override
  String get backupRestore_title => 'Kopia zapasowa i przywracanie';

  @override
  String get backupRestore_backupSubtitle =>
      'Zapisz dane aplikacji i ustawienia radia w pliku';

  @override
  String get backupRestore_restoreTitle => 'Przywróć kopię zapasową';

  @override
  String get backupRestore_restoreSubtitle =>
      'Wczytaj dane aplikacji i ustawienia radia z pliku';

  @override
  String get backupRestore_backupWarning =>
      'Kopie zapasowe mogą zawierać klucz prywatny radia, klucze kanałów, historię wiadomości, zapisane hasła i klucze API. Przechowuj plik w bezpiecznym miejscu.';

  @override
  String get backupRestore_passwordOptional =>
      'Opcjonalnie: hasło szyfruje plik. Bez hasła plik jest zapisywany bez szyfrowania.';

  @override
  String get backupRestore_importUnavailable =>
      'Sprawdź hasło lub wybierz obsługiwany plik kopii zapasowej.';

  @override
  String get backupRestore_unsupportedFile =>
      'Ten plik nie jest obsługiwaną kopią zapasową.';

  @override
  String get backupRestore_restoreInfo =>
      'Przywrócone elementy zastępują to, co jest w aplikacji i w radiu. Większość elementów wymaga podłączonego radia.';

  @override
  String get backupRestore_fileHeader => 'Plik kopii zapasowej';

  @override
  String get backupRestore_chooseFile => 'Wybierz plik';

  @override
  String get backupRestore_chooseFileHint =>
      'Dotknij, aby otworzyć plik kopii zapasowej';

  @override
  String get backupRestore_deviceName => 'Nazwa urządzenia';

  @override
  String get backupRestore_privateKey => 'Klucz prywatny (wrażliwy)';

  @override
  String get backupRestore_publicKey => 'Klucz publiczny';

  @override
  String get backupRestore_radioSettings => 'Ustawienia radia';

  @override
  String get backupRestore_regions => 'Regiony';

  @override
  String get backupRestore_location => 'Lokalizacja';

  @override
  String get backupRestore_contactSettings => 'Ustawienia kontaktów';

  @override
  String get backupRestore_privacySettings => 'Ustawienia prywatności';

  @override
  String get backupRestore_contactsData => 'Kontakty';

  @override
  String get backupRestore_perContactSettings =>
      'Ustawienia poszczególnych kontaktów';

  @override
  String get backupRestore_contactGroups => 'Grupy kontaktów';

  @override
  String get backupRestore_contactHistory => 'Historia kontaktów';

  @override
  String get backupRestore_channelsData => 'Kanały';

  @override
  String get backupRestore_channelFilters => 'Ustawienia filtra wiadomości';

  @override
  String get backupRestore_channelSettings => 'Ustawienia kanałów';

  @override
  String get backupRestore_communities => 'Społeczności';

  @override
  String get backupRestore_channelHistory => 'Historia kanałów';

  @override
  String get backupRestore_appSettings => 'Ustawienia aplikacji';

  @override
  String get backupRestore_ipfsKey => 'Klucz API IPFS (wrażliwy)';

  @override
  String get backupRestore_stadiaMapKey => 'Klucz API Stadia Maps (wrażliwy)';

  @override
  String get backupRestore_contacts => 'Kontakty';

  @override
  String get backupRestore_discoveredContacts => 'Wykryte kontakty';

  @override
  String get backupRestore_bookmarks => 'Zakładki';

  @override
  String get backupRestore_messages => 'Wiadomości';

  @override
  String get backupRestore_itemsHeader => 'Elementy';

  @override
  String get backupRestore_selectAll => 'Zaznacz wszystko';

  @override
  String get backupRestore_channels => 'Kanały';

  @override
  String get backupRestore_backup => 'Utwórz kopię zapasową';

  @override
  String get backupRestore_restore => 'Przywróć wybrane';

  @override
  String get backupRestore_backupComplete =>
      'Plik kopii zapasowej został utworzony.';

  @override
  String get backupRestore_restoreComplete =>
      'Przywracanie zakończone. Połącz się ponownie, jeśli przywrócono tożsamość radia.';

  @override
  String get backupRestore_missingModelsTitle => 'Modele nie zostały pobrane';

  @override
  String get backupRestore_missingModelsMessage =>
      'Przywrócone ustawienia wybierają modele, które nie są dostępne na tym urządzeniu. Pobrać je teraz?';

  @override
  String get backupRestore_downloadModels => 'Pobierz modele';

  @override
  String get backupRestore_downloading => 'Pobieranie…';

  @override
  String get backupRestore_cancelDownload => 'Anuluj pobieranie';

  @override
  String backupRestore_failed(String error) {
    return 'Operacja kopii zapasowej nie powiodła się: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'Plik kopii zapasowej przekracza limit 100 MB.';

  @override
  String get backupRestore_replaceIdentityTitle => 'Zastąpić tożsamość radia?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'To zastępuje klucz prywatny podłączonego radia i zmienia jego tożsamość. Kontynuuj tylko, jeśli to zamierzone.';

  @override
  String get backupRestore_confirmRestoreTitle =>
      'Przywrócić wybrane elementy?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'Wybrane elementy zastąpią obecne w aplikacji i w radiu. Nie można tego cofnąć.';

  @override
  String get settings_nodeSettings => 'Ustawienia węzła';

  @override
  String get settings_nodeName => 'Nazwa węzła';

  @override
  String get settings_nodeNameNotSet => 'Nie ustawione';

  @override
  String get settings_nodeNameHint => 'Wprowadź nazwę węzła';

  @override
  String get nodeName_info =>
      'Każdy bajt nazwy to o bajt mniej w wiadomościach na kanałach. Polskie litery, znaki specjalne i emoji mogą zajmować więcej niż jeden bajt.';

  @override
  String get nodeName_messageLength => 'Długość wiadomości';

  @override
  String get nodeName_channelMessages => 'Wiadomości na kanałach';

  @override
  String get nodeName_channelMessagesSubtitle => 'Nazwa je skraca';

  @override
  String get nodeName_directMessages => 'Wiadomości prywatne';

  @override
  String get nodeName_directMessagesSubtitle => 'Nazwa nie ma na nie wpływu';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bajta dostępnego',
      many: '$count bajtów dostępnych',
      few: '$count bajty dostępne',
      one: '1 bajt dostępny',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bajta ponad limit',
      many: '$count bajtów ponad limit',
      few: '$count bajty ponad limit',
      one: '1 bajt ponad limit',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Nazwa zaktualizowana';

  @override
  String get settings_radioSettings => 'Ustawienia radia';

  @override
  String get settings_radioSettingsSubtitle =>
      'Częstotliwość, moc, współczynnik rozpraszania';

  @override
  String get settings_unsavedChangesMessage =>
      'Masz zmiany, które nie zostały zapisane w radiu.';

  @override
  String get settings_radioSettingsUpdated =>
      'Ustawienia radia zostały zaktualizowane';

  @override
  String get settings_radioSettingsNotApplied =>
      'Radio nie zastosowało tych ustawień';

  @override
  String get settings_pathHashModeNotApplied =>
      'Ustawienia radia zastosowano, ale radio nie potwierdziło nowego rozmiaru skrótu ścieżki';

  @override
  String get settings_regionSettings => 'Regiony';

  @override
  String get settings_regionSettingsSubtitle =>
      'Zarządzanie zapisanymi regionami';

  @override
  String get settings_regionEmptyExplanation =>
      'Regiony ograniczają wiadomości flood do przekaźników z danego obszaru. Pobierz je z pobliskich przekaźników lub dodaj region po nazwie.';

  @override
  String get settings_regionFetchFromRepeaters => 'Pobierz z przekaźników';

  @override
  String get settings_regionDefault => 'Domyślny region';

  @override
  String get settings_regionDefaultSubtitle =>
      'Używany przez kanały bez własnego regionu';

  @override
  String get settings_regionDefaultNone => 'Brak';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Domyślny region radia ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Brak regionu (bez ograniczenia)';

  @override
  String get settings_regionRadioDefault => 'Domyślny region radia';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Zapisany w radiu. Używają go floody wysłane bez regionu, z tej aplikacji i z każdej innej aplikacji połączonej z radiem.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Zaktualizowano domyślny region radia';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Nie udało się zaktualizować domyślnego regionu radia';

  @override
  String get settings_regionManagement_screenTitle => 'Zarządzanie Regionami';

  @override
  String get settings_regionNameHint => 'Wprowadź nazwę regionu';

  @override
  String get settings_regionAddRegion => 'Dodaj region';

  @override
  String get settings_regionFetchRegions => 'Pobierz regiony z repeaterów';

  @override
  String get settings_regionFetchRegionsFail =>
      'Nie znaleziono żadnych regionów';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Ten region został już dodany';

  @override
  String get settings_regionName => 'Nazwa Regionu';

  @override
  String get settings_regionDeleted => 'Region usunięto';

  @override
  String get settings_deleteRegion => 'Usuń Region';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Czy usunąć \"$region\" z listy regionów?';
  }

  @override
  String get settings_location => 'Lokalizacja';

  @override
  String get settings_locationSubtitle => 'Koordynaty GPS';

  @override
  String get location_coordinates => 'Współrzędne';

  @override
  String get location_coordinatesDescription =>
      'Pozycja Twojego węzła. Jest widoczna na mapie, używana przy udostępnianiu lokalizacji i wysyłana w rozgłoszeniach, gdy włączona jest „Lokalizacja rozgłoszenia” (Ustawienia prywatności).';

  @override
  String get location_pickOnMap => 'Wybierz na mapie';

  @override
  String get locationPicker_hint =>
      'Przesuń mapę lub dotknij, aby umieścić pinezkę.';

  @override
  String get locationPicker_useLocation => 'Użyj tej lokalizacji';

  @override
  String get settings_locationUpdated => 'Lokalizacja zaktualizowana';

  @override
  String get settings_locationBothRequired =>
      'Wprowadź zarówno szerokość, jak i długość geograficzną.';

  @override
  String get settings_locationInvalid =>
      'Nieprawidłowa szerokość geograficzna lub długość geograficzna.';

  @override
  String get settings_locationGPSEnable => 'Włącz GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Na bieżąco aktualizuje pozycję z GPS radia.';

  @override
  String get settings_locationIntervalSec => 'Interwał aktualizacji (sekundy)';

  @override
  String get settings_locationIntervalHelper => 'od 60 do 86399 sekund';

  @override
  String get settings_locationIntervalInvalid =>
      'Interwał musi wynosić co najmniej 60 sekund i mniej niż 86400 sekund.';

  @override
  String get settings_latitude => 'Szerokość';

  @override
  String get settings_longitude => 'Długość';

  @override
  String get settings_contactSettings => 'Ustawienia kontaktów';

  @override
  String get settings_contactSettingsSubtitle =>
      'Ustawienia dotyczące sposobu dodawania kontaktów';

  @override
  String get settings_privacyMode => 'Tryb prywatności';

  @override
  String get settings_privacyModeSubtitle =>
      'Ukryj imię/lokalizację w rozgłoszeniach';

  @override
  String get settings_privacyModeToggle =>
      'Włącz tryb prywatności, aby ukryć swoje imię i lokalizację w rozgłoszeniach.';

  @override
  String get settings_privacyModeEnabled => 'Tryb prywatności włączony';

  @override
  String get settings_privacyModeDisabled => 'Tryb prywatności wyłączony';

  @override
  String get settings_privacy => 'Ustawienia prywatności';

  @override
  String get settings_privacySubtitle =>
      'Kontroluj jakie informacje są udostępniane';

  @override
  String get settings_privacySettingsDescription =>
      'Wybierz jakie informacje urządzenie udostępni innym.';

  @override
  String get settings_denyAll => 'Odmów wszystkim';

  @override
  String get settings_allowByContact => 'Zezwalaj według flag kontaktowych';

  @override
  String get settings_allowAll => 'Zezwalaj na wszystko';

  @override
  String get settings_telemetryBaseMode => 'Tryb podstawowy telemetrii';

  @override
  String get settings_telemetryLocationMode => 'Tryb położenia telemetrycznego';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Tryb środowiska telemetrycznego';

  @override
  String get settings_telemetryPerContactHint =>
      'Aby zezwolić konkretnemu kontaktowi, otwórz jego czat i wybierz Ustawienia kontaktów z menu.';

  @override
  String get settings_advertLocation => 'Lokalizacja rozgłoszenia';

  @override
  String get settings_advertLocationSubtitle =>
      'Uwzględnij lokalizację w ogłoszeniu';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatyczne ogłoszenie zero-hop przy aktualizacji GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Gdy lokalizacja GPS się zmieni, wyślij ogłoszenie zero-hop (wymaga lokalizacji w ogłoszeniu).';

  @override
  String get settings_multiAck => 'Wielokrotne potwierdzenia odbioru';

  @override
  String get settings_multiAckSubtitle =>
      'Wysyłaj 2 potwierdzenia (ACK) zamiast 1, gdy potwierdzenie wraca ścieżką bezpośrednią. Zwiększa niezawodność, ale zużywa więcej czasu w eterze.';

  @override
  String get settings_telemetryModeUpdated =>
      'Tryb telemetryczny zaktualizowany';

  @override
  String get settings_actions => 'Działania';

  @override
  String get settings_deleteAllPaths => 'Usuń wszystkie ścieżki';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Wyczyść historię ścieżek w aplikacji dla wszystkich kontaktów';

  @override
  String get settings_allPathsDeleted => 'Ścieżki usunięte';

  @override
  String get settings_deleteAllTelemetry => 'Usuń całą historię telemetrii';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Usuń zapisane odpowiedzi telemetrii ze wszystkich węzłów';

  @override
  String get settings_allTelemetryDeleted => 'Historia telemetrii usunięta';

  @override
  String get settings_deleteAllContacts => 'Usuń wszystkie kontakty';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Usuń wszystkie kontakty zapisane w radiu';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Wszystkie kontakty zostaną usunięte z radia, historia czatu i telemetria zostaną usunięte i tej operacji nie można cofnąć.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Usuwanie $done z $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count kontaktu',
      many: 'Usunięto $count kontaktów',
      few: 'Usunięto $count kontakty',
      one: 'Usunięto 1 kontakt',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Kontakty odświeżone';

  @override
  String get settings_rebootSent => 'Wysłano restart. Radio się rozłączy.';

  @override
  String get settings_sendAdvertisement => 'Wyślij rozgłoszenie';

  @override
  String get settings_sendAdvertisementSubtitle => 'Nadaj obecność teraz';

  @override
  String get settings_advertisementSent => 'Rozgłoszenie wysłane';

  @override
  String get settings_syncTime => 'Synchronizacja czasu';

  @override
  String get settings_syncTimeSubtitle =>
      'Ustaw zegar urządzenia na czas telefonu';

  @override
  String get settings_timeSent => 'Czas wysłany do radia';

  @override
  String get settings_radioNoReply => 'Brak odpowiedzi z radia';

  @override
  String get settings_refreshContacts => 'Odśwież Kontakty';

  @override
  String get settings_refreshContactsSubtitle =>
      'Odśwież listę kontaktów z urządzenia';

  @override
  String get settings_rebootDevice => 'Zrestartuj Urządzenie';

  @override
  String get settings_rebootDeviceSubtitle => 'Zrestartuj urządzenie MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Czy na pewno chcesz zrestartować urządzenie? Będziesz odłączony.';

  @override
  String get settings_debug => 'Naprawianie błędów';

  @override
  String get settings_companionDebugLog =>
      'Log debugowania (dla pomocy w rozwiązywaniu problemów)';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Polecenia, odpowiedzi i surowe dane związane z protokołami BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Dziennik debugowania aplikacji';

  @override
  String get settings_appDebugLogSubtitle => 'Komunikaty debugowania aplikacji';

  @override
  String get settings_about => 'O aplikacji';

  @override
  String get settings_aboutTheApp => 'O aplikacji';

  @override
  String settings_aboutLegalese(String year) {
    return 'Projekt MeshCore Open Source $year';
  }

  @override
  String get settings_aboutDescription =>
      'Otwartoźródłowy klient Flutter dla urządzeń MeshCore LoRa do sieci mesh.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Dane wysokościowe LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Projekt';

  @override
  String get about_sourceCode => 'Kod źródłowy';

  @override
  String get about_license => 'Licencja';

  @override
  String get about_openSourceLicenses => 'Licencje open source';

  @override
  String get about_credits => 'Podziękowania';

  @override
  String get about_contributors => 'Współtwórcy';

  @override
  String get settings_infoName => 'Nazwa';

  @override
  String get settings_infoStatus => 'Stan';

  @override
  String get settings_infoBattery => 'Bateria';

  @override
  String get settings_infoPublicKey => 'Klucz Publiczny';

  @override
  String get settings_publicKeyCopied => 'Skopiowano klucz publiczny';

  @override
  String get settings_infoFirmware => 'Oprogramowanie wbudowane';

  @override
  String get settings_presets => 'Presety';

  @override
  String get settings_radioParameters => 'Parametry';

  @override
  String get settings_presetCustom => 'Niestandardowy';

  @override
  String get settings_frequency => 'Częstotliwość (MHz)';

  @override
  String get settings_frequencyHelper => '150,0 - 2500,0 MHz';

  @override
  String get settings_frequencyInvalid =>
      'Nieprawidłowa częstotliwość (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Przepustowość';

  @override
  String get settings_spreadingFactor => 'Współczynnik rozpraszania';

  @override
  String get settings_codingRate => 'Współczynnik kodowania';

  @override
  String get settings_txPower => 'Moc TX (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min do $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Nieprawidłowa moc TX (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Tryb powtarzania poza siecią';

  @override
  String get settings_clientRepeatDescription =>
      'Pozwala temu urządzeniu retransmitować pakiety. Jest przeznaczony do użytku tam, gdzie nie ma zasięgu przekaźników.\n\nTen tryb korzysta z ograniczonego zestawu częstotliwości. Po jego WŁĄCZENIU prawdopodobnie stracisz połączenie z szerszą siecią mesh. Wszystkie węzły, z którymi się komunikujesz, muszą używać tej samej częstotliwości, przepustowości i współczynnika rozpraszania (SF). Różnić się może tylko współczynnik kodowania (CR).';

  @override
  String get settings_clientRepeatSwitch => 'Tryb powtarzania';

  @override
  String get settings_clientRepeatNote =>
      'Uwaga: Po WYŁĄCZENIU zostanie przywrócona poprzednia częstotliwość. Jeśli potem nie możesz połączyć się z siecią mesh, sprawdź presety/parametry.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Częstotliwość ustawiona na $freq MHz dla powtórzeń poza siecią';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'Powtórka poza siecią wymaga częstotliwości 433, 869 lub 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Błąd: $message';
  }

  @override
  String get appSettings_title => 'Ustawienia aplikacji';

  @override
  String get appSettings_appearance => 'Wygląd';

  @override
  String get appSettings_theme => 'Motyw';

  @override
  String get appSettings_themeSystem => 'Jak w systemie';

  @override
  String get appSettings_themeLight => 'Jasne';

  @override
  String get appSettings_themeDark => 'Ciemne';

  @override
  String get appSettings_colorTheme => 'Motyw kolorystyczny';

  @override
  String get appSettings_holidayAnimations =>
      'Animacje świątecznych wiadomości';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Nietoperze, indyk, Mikołaj lub fajerwerki, gdy ktoś wyśle świąteczne życzenia';

  @override
  String get themes_title => 'Motywy';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standardowe kolory, zależą od ustawienia Jasny / Ciemny';

  @override
  String get themes_builtIn => 'Wbudowane';

  @override
  String get themes_holidays => 'Święta';

  @override
  String get themes_holidayAutoSwitch => 'Przełączaj automatycznie';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Używa motywu każdego święta od 17 dni przed nim aż do samego dnia';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Motyw $holiday jest włączony automatycznie. Twój własny motyw wróci po świętach.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Włączony automatycznie';

  @override
  String get themes_myThemes => 'Moje motywy';

  @override
  String get themes_myThemesEmpty =>
      'Stwórz własny motyw, wybierając tło i kolor akcentu.';

  @override
  String get themes_create => 'Utwórz motyw';

  @override
  String get themes_import => 'Importuj motyw';

  @override
  String get themes_importHint => 'Wklej kod motywu';

  @override
  String get themes_importInvalid => 'To nie jest prawidłowy kod motywu';

  @override
  String themes_imported(String name) {
    return 'Dodano motyw „$name”';
  }

  @override
  String get themes_customize => 'Dostosuj kopię';

  @override
  String get themes_copyCode => 'Kopiuj kod motywu';

  @override
  String get themes_codeCopied => 'Skopiowano kod motywu';

  @override
  String themes_deleteConfirm(String name) {
    return 'Usunąć motyw „$name”?';
  }

  @override
  String themes_copyName(String name) {
    return '$name – kopia';
  }

  @override
  String get themes_newTitle => 'Nowy motyw';

  @override
  String get themes_editTitle => 'Edytuj motyw';

  @override
  String get themes_name => 'Nazwa';

  @override
  String get themes_nameRequired => 'Nadaj motywowi nazwę';

  @override
  String get themes_background => 'Tło';

  @override
  String get themes_backgroundHelp => 'Ciemne tło tworzy ciemny motyw';

  @override
  String get themes_accent => 'Akcent';

  @override
  String get themes_accentHelp => 'Przyciski, wyróżnienia i Twoje dymki czatu';

  @override
  String get themes_hexColor => 'Kolor szesnastkowy';

  @override
  String get themes_preview => 'Podgląd';

  @override
  String get themes_previewIncoming => 'Ktoś jest dziś wieczorem w sieci?';

  @override
  String get themes_previewOutgoing => 'Odbiór głośny i wyraźny!';

  @override
  String get themes_previewSwitch => 'Powiadomienia';

  @override
  String get themes_lowContrast =>
      'Kolor akcentu jest słabo widoczny na tym tle';

  @override
  String get themes_saveAndUse => 'Zapisz i użyj';

  @override
  String get themes_icons => 'Ikony';

  @override
  String get themes_iconsHelp =>
      'Dotknij ikony, aby zamienić ją na inną ikonę lub własne zdjęcie';

  @override
  String get themes_iconChanged => 'Zmieniono';

  @override
  String get themes_iconSend => 'Przycisk wysyłania';

  @override
  String get themes_iconRepeater => 'Przekaźniki';

  @override
  String get themes_iconRoom => 'Pokoje';

  @override
  String get themes_iconSensor => 'Czujniki';

  @override
  String get themes_mapMarkers => 'Znaczniki na mapie';

  @override
  String get themes_mapMarkersHelp =>
      'Zamień znaczniki węzłów i swojej pozycji na mapie';

  @override
  String get themes_iconUsePicture => 'Użyj zdjęcia';

  @override
  String get themes_iconReset => 'Użyj domyślnej ikony';

  @override
  String get themes_iconPictureFailed => 'Nie udało się użyć tego zdjęcia';

  @override
  String get themes_exportFile => 'Eksportuj do pliku';

  @override
  String get themes_exportAll => 'Eksportuj moje motywy';

  @override
  String get themes_importFile => 'Importuj z pliku';

  @override
  String get themes_pasteCode => 'Wklej kod motywu';

  @override
  String get themes_exportFailed => 'Nie udało się wyeksportować motywów';

  @override
  String themes_importFileResult(int count) {
    return 'Zaimportowano motywy: $count';
  }

  @override
  String get themes_importFileNone => 'Nie znaleziono motywów w tym pliku';

  @override
  String get chatBackground_title => 'Tło czatu';

  @override
  String get chatBackground_thisChatOnly => 'Tylko w tym czacie';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Twój motyw „$name” ustawia tło w każdym czacie. Wyłącz to w motywie, aby użyć tego tła.';
  }

  @override
  String get chatBackground_none => 'Brak';

  @override
  String get chatBackground_picture => 'Zdjęcie';

  @override
  String get chatBackground_choosePicture => 'Wybierz zdjęcie';

  @override
  String get chatBackground_pictureFailed => 'Nie udało się użyć tego zdjęcia';

  @override
  String get chatBackground_fade => 'Zanikanie';

  @override
  String get themes_chatBackground => 'Tło czatu';

  @override
  String get themes_chatBackgroundHelp =>
      'Pokazywane w czatach, które nie mają własnego tła';

  @override
  String get themes_chatBackgroundEverywhere => 'Użyj w każdym czacie';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Zastępuje też tła ustawione w pojedynczych czatach';

  @override
  String get appSettings_language => 'Język';

  @override
  String get appSettings_languageSystem => 'Domyślny systemowy';

  @override
  String get appSettings_languageEn => 'Angielski';

  @override
  String get appSettings_languageFr => 'Francuski';

  @override
  String get appSettings_languageEs => 'Hiszpański';

  @override
  String get appSettings_languageDe => 'Niemiecki';

  @override
  String get appSettings_languagePl => 'Polski';

  @override
  String get appSettings_languageSl => 'Słoweński';

  @override
  String get appSettings_languagePt => 'Portugalski (Brazylia)';

  @override
  String get appSettings_languagePtPt => 'Portugalski (Portugalia)';

  @override
  String get appSettings_languageIt => 'Włoski';

  @override
  String get appSettings_languageZh => 'Chiński';

  @override
  String get appSettings_languageSv => 'Szwedzki';

  @override
  String get appSettings_languageNl => 'Niderlandzki';

  @override
  String get appSettings_languageSk => 'Słowacki';

  @override
  String get appSettings_languageBg => 'Bułgarski';

  @override
  String get appSettings_languageRu => 'Rosyjski';

  @override
  String get appSettings_languageUk => 'Ukraiński';

  @override
  String get appSettings_languageCs => 'Czeski';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 bajt';

  @override
  String get repeater_pathHashModeOption1 => '1 - 2 bity';

  @override
  String get repeater_pathHashModeOption2 => '2 - 3 bajty';

  @override
  String get repeater_pathHashModeOption3 => '3 - 4 bajty';

  @override
  String get settings_pathHashModeHelper =>
      'Rozmiar identyfikatora każdego węzła w ścieżce pakietów flood wysyłanych przez to radio:\n\n- 1 bajt: 256 unikalnych identyfikatorów, do 64 skoków. \"ab\".\n- 2 bajty: 65 tys. unikalnych identyfikatorów, do 32 skoków. \"ab12\".\n- 3 bajty: 16 mln unikalnych identyfikatorów, do 21 skoków. \"ab12cd\".\n\nWiększe identyfikatory zmniejszają kolizje, ale przekaźniki z oprogramowaniem starszym niż v1.14 odrzucają pakiety z identyfikatorami 2- i 3-bajtowymi.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Wymaga oprogramowania w wersji $version lub nowszej';
  }

  @override
  String get appSettings_channelMinHops =>
      'Wysyłaj ponownie wiadomości kanału, aż przejdą wystarczająco daleko';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Jeśli Twoja wiadomość nie wraca przez wystarczającą liczbę przekaźników, wyślij ją ponownie. Zużywa więcej czasu w eterze.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Wymagane skoki: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razy',
      many: '$count razy',
      few: '$count razy',
      one: '1 raz',
    );
    return 'Wyślij ponownie maksymalnie $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Licz także różne pobliskie przekaźniki';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count różnego pobliskiego przekaźnika',
      many: '$count różnych pobliskich przekaźników',
      few: '$count różne pobliskie przekaźniki',
      one: '1 pobliski przekaźnik',
    );
    return 'Uznaj wiadomość za wysłaną, gdy powtórzy ją $_temp0, nawet jeśli nie słyszysz, jak idzie dalej.';
  }

  @override
  String get appSettings_enableMessageTracing => 'Włącz śledzenie wiadomości';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Pokaż szczegółowe metadane trasowania i czasu dla wiadomości';

  @override
  String get appSettings_regionOnHopsLine => 'Region obok liczby hopów';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Pokaż region wiadomości kanału w tym samym wierszu co liczba hopów, zamiast pod nią.';

  @override
  String get appSettings_showCompressionIndicator => 'Wskaźnik kompresji';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Pokazuje ikonę przy wiadomościach skompresowanych za pomocą SMAZ.';

  @override
  String get appSettings_notifications => 'Powiadomienia';

  @override
  String get appSettings_enableNotifications => 'Włącz Powiadomienia';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Otrzymuj powiadomienia o wiadomościach i rozgłoszeniach.';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Odmowa zezwolenia na powiadomienia';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Zablokowane w tej przeglądarce. Zezwól na powiadomienia dla tej witryny w ustawieniach przeglądarki';

  @override
  String get notificationHint_title =>
      'Otrzymuj powiadomienia o nowych wiadomościach';

  @override
  String get notificationHint_body =>
      'Przeglądarka poprosi o zgodę na powiadomienia';

  @override
  String get notificationHint_turnOn => 'Włącz';

  @override
  String get appSettings_notificationsEnabled => 'Powiadomienia włączone';

  @override
  String get appSettings_notificationsDisabled => 'Powiadomienia wyłączone';

  @override
  String get appSettings_messageNotifications =>
      'Powiadomienia o wiadomościach';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Pokaż powiadomienie przy otrzymywaniu nowych wiadomości';

  @override
  String get appSettings_batteryOptimization => 'Działanie w tle';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Ustaw w ustawieniach baterii aplikacji MeshCore Open opcję „Nie optymalizuj”, aby wiadomości przychodziły w tle';

  @override
  String get appSettings_channelMessageNotifications =>
      'Powiadomienia o Wiadomościach na Kanałach';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Pokaż powiadomienie przy odbieraniu wiadomości z kanału';

  @override
  String get appSettings_advertisementNotifications =>
      'Powiadomienia o rozgłoszeniach';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Wyświetl powiadomienie, gdy zostaną wykryte nowe węzły.';

  @override
  String get appLock_title => 'Blokada aplikacji';

  @override
  String get appLock_enable => 'Blokuj MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'Przy otwieraniu pytaj o odcisk palca, twarz lub kod urządzenia';

  @override
  String get appLock_delay => 'Blokuj po';

  @override
  String get appLock_immediately => 'Natychmiast';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutach',
      many: '$count minutach',
      few: '$count minutach',
      one: '$count minucie',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godzinach',
      many: '$count godzinach',
      few: '$count godzinach',
      one: '$count godzinie',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Odblokuj';

  @override
  String get appLock_reason => 'Odblokuj MeshCore Open';

  @override
  String get appLock_tooManyAttempts =>
      'Zbyt wiele prób. Spróbuj ponownie później.';

  @override
  String get appLock_noScreenLock =>
      'Najpierw ustaw blokadę ekranu na tym urządzeniu.';

  @override
  String get appLock_systemAndroid =>
      'Urządzenie może samo blokować aplikacje. Otwórz jego ustawienia';

  @override
  String get appLock_systemIos =>
      'Przytrzymaj ikonę aplikacji na ekranie początkowym i wybierz wymaganie Face ID, Touch ID lub kodu. Ukrywa to także podgląd powiadomień.';

  @override
  String get appSettings_messaging => 'Wiadomości';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Wyczyść ścieżkę po maks. liczbie prób';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Resetuj zapisaną ścieżkę kontaktu, gdy wszystkie próby wysłania się nie powiodą';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Ścieżki zostaną wyczyszczone, gdy wszystkie próby wysłania się nie powiodą';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Ścieżka nie zostanie automatycznie wyczyszczona.';

  @override
  String get appSettings_autoRouteRotation => 'Automatyczna rotacja trasy';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Przy każdej próbie bezpośredniej wypróbuj inną znaną trasę. Późniejsze próby to Flood. Wyłączone zostawia bieżącą ścieżkę kontaktu.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Automatyczne obracanie tras włączone';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Automatyczne obracanie tras wyłączone';

  @override
  String get appSettings_maxMessageRetries =>
      'Maksymalna liczba prób wysłania wiadomości';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Liczba prób ponownego wysłania wiadomości przed oznaczaniem jej jako nieudanej';

  @override
  String appSettings_directRetries(int count) {
    return 'Próby bezpośrednie: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Ile razy próbować znanej trasy. Dostępne także przy wyłączonej automatycznej rotacji trasy.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Próby Flood: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Ile razy użyć Flood. Flood zużywa więcej czasu antenowego. Przy włączonej rotacji następują po próbach bezpośrednich.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Próby logowania: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Ile razy próbować logowania do przemiennika lub serwera room, zanim aplikacja zrezygnuje.';

  @override
  String get appSettings_repeatersAndRooms => 'Przemienniki i pokoje';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Synchronizuj zegar przemiennika przy logowaniu';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Po udanym logowaniu do przemiennika wysyłane jest clock sync. Każdy przemiennik może nadal wybrać Domyślnie, Wł. lub Wył.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Uaktywnij pole hasła';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'Przy otwieraniu logowania do przemiennika lub pokoju kursor trafia w puste pole hasła. Wyłączenie zostawia okno widoczne, aż dotkniesz pola.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Resetuj ustawienia przemienników i pokoi';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Przywraca ustawienia w tej sekcji. Wybory zapisane przy poszczególnych przemiennikach zostają.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Ustawienia przemienników i pokoi zresetowane';

  @override
  String get appSettings_ipfsImageLinks => 'Konfiguracja dostawcy IPFS';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Wysyłanie obrazów z URL (lub plików) przez dostawcę IPFS; odbiór przez domyślną bramkę';

  @override
  String get appSettings_loadLinkImages => 'Wczytuj obrazy z linków';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Pokazuj obrazy z linków w wiadomościach. Wczytanie obrazu ujawnia Twój adres IP witrynie, która go hostuje.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Domyślnie pokazuj obrazy z linków we wszystkich czatach';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Wczytuj obrazy z linków w każdym czacie, chyba że je tam wyłączono. Ujawnia to Twój adres IP hostom obrazów w każdym czacie.';

  @override
  String get appSettings_publicIpfsGateway => 'Publiczna bramka';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Wyłączona';

  @override
  String get appSettings_ipfsGatewayCustom => 'Własna (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Dostawca wysyłania';

  @override
  String get appSettings_uploadIpfsGateway => 'Bramka wysyłania';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Bramka do udostępniania obrazu lub pliku jako linku URL. Zostaw puste, aby użyć formatu ipfs:, którego inni klienci mogą nie otworzyć.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Punkt końcowy wysyłania';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'Punkt końcowy API używany do wysyłania plików';

  @override
  String get appSettings_uploadIpfsApiKey => 'Klucz API wysyłania';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'Publiczna bramka pobiera obrazy w formacie ipfs:. Bramka wysyłania służy do tworzenia linków udostępniania wysłanych obrazów lub plików z URL.';

  @override
  String get appSettings_battery => 'Bateria';

  @override
  String get appSettings_batteryChemistry => 'Chemia Baterii';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Ustaw dla urządzenia ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Połącz się z urządzeniem, aby wybrać';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_batteryLipoHv => 'Bateria LiPo HV (3,0-4,35 V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (krzywa rozładowania)';

  @override
  String get appSettings_batteryFullReference =>
      'Punkt odniesienia pełnego naładowania';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Nie ustawiono, odczyty są używane bez zmian';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV oznacza 100%';
  }

  @override
  String get appSettings_batteryFullReferenceSet => 'Użyj bieżącego odczytu';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Wyczyść punkt odniesienia pełnego naładowania';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Wyczyścić punkt odniesienia? Nowy można ustawić tylko zaraz po pełnym naładowaniu.';

  @override
  String get appSettings_mapDisplay => 'Wyświetlanie mapy';

  @override
  String get appSettings_showRepeaters => 'Pokaż przekaźniki';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Wyświetl węzły przekaźników na mapie';

  @override
  String get appSettings_showChatNodes => 'Pokaż Węzły Rozmowy';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Wyświetl węzły czatu na mapie';

  @override
  String get appSettings_showOtherNodes => 'Pokaż inne węzły';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Wyświetl inne typy węzłów na mapie';

  @override
  String get appSettings_showOnlineLinks => 'Pokaż połączenia z mapy online';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Wyświetlaj linie połączeń między węzłami z mapy online';

  @override
  String get appSettings_useOnlineMapForPaths => 'Użyj mapy online do ścieżek';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Używaj lokalizacji repeaterów z mapy online przy odtwarzaniu ścieżek wiadomości';

  @override
  String get appSettings_timeFilter => 'Filtrowanie Czasu';

  @override
  String get appSettings_timeFilterShowAll => 'Pokaż wszystkie węzły';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Pokaż węzły z ostatnich $hours godzin';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtr czasu mapy';

  @override
  String get appSettings_showNodesDiscoveredWithin => 'Pokaż węzły odkryte w:';

  @override
  String get appSettings_allTime => 'Cały czas';

  @override
  String get appSettings_lastHour => 'Ostatnia godzina';

  @override
  String get appSettings_last6Hours => 'Ostatnie 6 godzin';

  @override
  String get appSettings_last24Hours => 'Ostatnie 24 godziny';

  @override
  String get appSettings_lastWeek => 'Ostatni tydzień';

  @override
  String get appSettings_rasterTileSource => 'Źródło kafelków rastrowych';

  @override
  String get appSettings_stadiaEndpoint => 'Punkt końcowy Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Klucz API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Wymagane do korzystania ze Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Skonfigurowano: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Wprowadź swój klucz API Stadia Maps. Aplikacja używa go do żądań kafelków rastrowych.';

  @override
  String get appSettings_offlineMapCache => 'Pamięć podręczna map offline';

  @override
  String get appSettings_unitsTitle => 'Jednostki';

  @override
  String get appSettings_unitsMetric => 'Metryczne (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperialne (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Nie wybrano żadnego obszaru.';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Wybrany obszar (skala $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Naprawianie błędów';

  @override
  String get appSettings_appDebugLogging => 'Logowanie Debugowania Aplikacji';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Rejestruj komunikaty debugowania aplikacji w celu diagnozowania problemów.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Logowanie debugowania aplikacji włączone';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Logowanie debugowania aplikacji wyłączone.';

  @override
  String get contacts_title => 'Kontakty';

  @override
  String get contacts_noContacts => 'Brak jeszcze kontaktów.';

  @override
  String get contacts_contactsWillAppear =>
      'Kontakty będą wyświetlane, gdy urządzenia nadają rozgłoszenia.';

  @override
  String get contacts_unread => 'Nieprzeczytane';

  @override
  String get contacts_searchContactsNoNumber => 'Wyszukaj kontakty...';

  @override
  String contacts_searchContacts(int number, String str) {
    String _temp0 = intl.Intl.pluralLogic(
      number,
      locale: localeName,
      other: 'kontaktu',
      many: 'kontaktów',
      few: 'kontakty',
      one: 'kontakt',
    );
    return 'Wyszukaj $number$str $_temp0...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Wyszukaj $number$str ulubione...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Wyszukaj $number$str Użytkowników...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Wyszukaj $number$str przekaźników...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Wyszukaj $number$str serwerów Room...';
  }

  @override
  String get contacts_noUnreadContacts => 'Brak nieprzeczytanych kontaktów';

  @override
  String get contacts_noContactsFound =>
      'Brak znalezionych kontaktów ani grup.';

  @override
  String get contacts_storageFull =>
      'Pamięć kontaktów w węźle jest pełna. Nowe węzły nie mogą być dodane, dopóki nie usuniesz kontaktów.';

  @override
  String get contacts_deleteContact => 'Usuń Kontakt';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Usunąć $contactName z kontaktów?';
  }

  @override
  String get contacts_removeFromContacts => 'Usuń z kontaktów';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName trafi do Odkrytych kontaktów. Historia czatu i telemetria zostaną usunięte.';
  }

  @override
  String get contacts_keepChatHistory => 'Zachowaj historię czatu';

  @override
  String get contacts_remove => 'Usuń';

  @override
  String get contacts_removeAutoAddNote =>
      'Twoje radio automatycznie dodaje ten typ kontaktu, więc wróci przy następnym rozgłoszeniu. Wyłącz automatyczne dodawanie w ustawieniach Kontaktów, aby go usunąć na stałe.';

  @override
  String get contacts_removeFailed =>
      'Radio nie potwierdziło usunięcia. Kontakt nie został usunięty.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Odkryte w pobliżu ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Węzły, które słyszy Twoje radio, ale nie zostały jeszcze dodane, znajdziesz w Odkrytych kontaktach';

  @override
  String get contacts_manageRepeater => 'Zarządzaj przekaźnikiem';

  @override
  String get contacts_manageRoom => 'Zarządzaj Serwerem Pokoju';

  @override
  String get contacts_roomLogin => 'Logowanie do pokoju';

  @override
  String get contacts_openChat => 'Otwórz czat';

  @override
  String get contacts_editGroup => 'Edytuj Grupę';

  @override
  String get contacts_deleteGroup => 'Usuń Grupę';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Usuń \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Nowa Grupa';

  @override
  String get contacts_moreOptions => 'Więcej opcji';

  @override
  String get contacts_searchOpen => 'Wyszukaj kontakty';

  @override
  String get contacts_searchClose => 'Zaawansowane wyszukiwanie';

  @override
  String get contacts_groupName => 'Nazwa grupy';

  @override
  String get contacts_groupNameRequired => 'Nazwa grupy jest wymagana';

  @override
  String get contacts_groupNameReserved => 'Ta nazwa grupy jest zastrzeżona';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Grupa \"$name\" już istnieje';
  }

  @override
  String get contacts_filterContacts => 'Filtruj kontakty...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Brak pasujących kontaktów do Twojego filtra';

  @override
  String get contacts_noMembers => 'Brak członków';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Obecni członkowie ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Dodaj kontakty';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Usuń $name z grupy';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Dodaj $name do grupy';
  }

  @override
  String get contacts_lastSeenNow => 'niedawno';

  @override
  String get contacts_lastSeenNever => 'jeszcze niesłyszany';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 godz.';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours godz.';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 dzień';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days dni';
  }

  @override
  String get contact_info => 'Informacje kontaktowe';

  @override
  String get contact_settings => 'Ustawienia kontaktowe';

  @override
  String get contact_telemetry => 'Telemetryka';

  @override
  String get contact_lastSeen => 'Ostatnio widziany';

  @override
  String get contact_clearChat => 'Wyczyść czat';

  @override
  String get contact_teleBase => 'Baza telemetryczna';

  @override
  String get contact_teleBaseSubtitle =>
      'Pozwól na udostępnianie poziomu naładowania baterii i podstawowych danych telemetrycznych';

  @override
  String get contact_teleLoc => 'Lokalizacja telemetryczna';

  @override
  String get contact_teleLocSubtitle =>
      'Zezwalaj na udostępnianie danych lokalizacji';

  @override
  String get contact_teleEnv => 'Środowisko telemetryczne';

  @override
  String get contact_teleEnvSubtitle =>
      'Zezwalaj na udostępnianie danych czujników środowiskowych';

  @override
  String get channels_title => 'Kanały';

  @override
  String get channels_noChannelsConfigured => 'Brak skonfigurowanych kanałów';

  @override
  String get channels_addPublicChannel => 'Dodaj kanał publiczny';

  @override
  String get channels_searchChannels => 'Wyszukaj kanały...';

  @override
  String get channels_noChannelsFound => 'Brak znalezionych kanałów';

  @override
  String channels_channelIndex(int index) {
    return 'Kanał $index';
  }

  @override
  String get channels_public => 'Publiczny';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Prywatny';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Dołącz do istniejącego';

  @override
  String get channels_addSectionCreate => 'Utwórz nowy';

  @override
  String get channels_dragToReorder => 'Przeciągnij, aby zmienić kolejność';

  @override
  String get channels_editChannel => 'Edytuj kanał';

  @override
  String get channels_notificationSettings => 'Ustawienia powiadomień';

  @override
  String get channels_notifyAll => 'Wszystkie wiadomości';

  @override
  String get channels_notifyMentionsOnly => 'Tylko wzmianki';

  @override
  String get channels_notifyNone => 'Wyciszone';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Powiadomienia: $mode';
  }

  @override
  String get channels_muteChannel => 'Wycisz kanał';

  @override
  String get channels_unmuteChannel => 'Wyłącz wyciszenie kanału';

  @override
  String get channels_markRead => 'Oznacz jako przeczytane';

  @override
  String get channels_markedRead => 'Kanał oznaczony jako przeczytany';

  @override
  String get channels_markAllRead => 'Oznacz wszystkie jako przeczytane';

  @override
  String get channels_markAllReadConfirm =>
      'Oznaczyć wszystkie kanały jako przeczytane? Nie można tego cofnąć.';

  @override
  String get channels_deleteChannel => 'Usuń kanał';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Usuń \"$name\"? Nie można tego cofnąć.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Nie udało się usunąć kanału \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanał \"$name\" usunięto';
  }

  @override
  String get channels_addChannel => 'Dodaj Kanał';

  @override
  String get channels_channelIndexLabel => 'Indeks kanału';

  @override
  String get channels_channelName => 'Nazwa kanału';

  @override
  String get channels_usePublicChannel => 'Użyj kanału publicznego';

  @override
  String get channels_standardPublicPsk => 'Standardowy publiczny PSK';

  @override
  String get channels_pskHex => 'PSK (heksadecymalne)';

  @override
  String get channels_generateRandomPsk => 'Wygeneruj losowy klucz PSK';

  @override
  String get channels_enterChannelName => 'Proszę podać nazwę kanału.';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK musi składać się z 32 znaków szesnastkowych.';

  @override
  String channels_channelAdded(String name) {
    return 'Kanał \"$name\" dodany';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Edytuj Kanał $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Ustawienia Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Lista zamian';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Edytuj konfigurację JSON zamiany znaków';

  @override
  String get channels_cyr2latSettingsDialogHint => 'Mapa zamian JSON';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Nieprawidłowy JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanał \"$name\" został zaktualizowany';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Dodaj profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nazwa profilu';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Nazwa profilu nie może być pusta';

  @override
  String get settings_cyr2latProfileAdded => 'Profil dodano pomyślnie';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Profil został pomyślnie zaktualizowany';

  @override
  String get settings_cyr2latProfileEdit => 'Edytuj profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Usuń profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted =>
      'Profil został pomyślnie usunięty';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Czy na pewno chcesz usunąć profil \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Kanał publiczny dodany';

  @override
  String get channels_noFreeSlots => 'Wszystkie miejsca na kanały są zajęte';

  @override
  String get channels_sortBy => 'Sortuj po';

  @override
  String get channels_sortManual => 'Ręczna';

  @override
  String get channels_sortAZ => 'Od A do Z';

  @override
  String get channels_sortLatestMessages => 'Najnowsze wiadomości';

  @override
  String get channels_sortUnread => 'Nieprzeczytane';

  @override
  String get channels_createPrivateChannel => 'Utwórz Prywatny Kanał';

  @override
  String get channels_createPrivateChannelDesc =>
      'Zabezpieczone kluczem szyfrowym.';

  @override
  String get channels_joinPrivateChannel => 'Dołącz do Prywatnego Kanału';

  @override
  String get channels_joinPrivateChannelDesc => 'Ręcznie wprowadź klucz tajny.';

  @override
  String get channels_joinPublicChannel => 'Dołącz do kanału publicznego.';

  @override
  String get channels_joinPublicChannelDesc =>
      'Każdy może dołączyć do tego kanału.';

  @override
  String get channels_joinHashtagChannel =>
      'Dołącz do kanału oznaczanego hashtagiem';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Każdy może dołączyć do kanałów z hashtagami.';

  @override
  String get channels_scanQrCode => 'Skanuj kod QR';

  @override
  String get channels_scanQrCodeComingSoon => 'Wkrótce';

  @override
  String get channels_scanQrCodeDesc =>
      'Dołącz do kanału lub społeczności za pomocą kodu QR.';

  @override
  String get channels_scanQrInstructions =>
      'Skieruj aparat na kod QR kanału lub społeczności';

  @override
  String get channels_invalidQrCode =>
      'To nie jest kod QR kanału ani społeczności MeshCore';

  @override
  String get channels_qrAddFailed =>
      'Nie udało się dodać kanału ani dołączyć do społeczności';

  @override
  String get channels_joinChannelTitle => 'Dołącz do kanału';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Dodać \"$name\" do Twojego radia?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" jest już w Twoim radiu';
  }

  @override
  String get channels_enterHashtag => 'Wprowadź hashtag';

  @override
  String get channels_hashtagHint => 'np. #zespół';

  @override
  String channels_regionSetTo(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_regionNotSet => 'Region: brak';

  @override
  String get channels_regionSelect_Title => 'Wybierz region';

  @override
  String get channels_clearRegion => 'Przejrzyste obszar';

  @override
  String get channels_regionDefaultSuffix => '(domyślny)';

  @override
  String get channels_regionRadioDefaultSuffix => '(domyślny radia)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'To radio wysyła floody bez regionu w swoim regionie domyślnym: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Wiadomości flood na tym kanale będą przekazywane tylko przez przekaźniki z wybranego regionu.';

  @override
  String get channels_regionEmpty => 'Nie ma jeszcze regionów.';

  @override
  String get channels_manageRegions => 'Zarządzaj regionami';

  @override
  String get chat_noMessages => 'Brak jeszcze wiadomości';

  @override
  String get chatSearch_tooltip => 'Szukaj wiadomości';

  @override
  String get chatSearch_hint => 'Szukaj wiadomości';

  @override
  String get chatSearch_close => 'Zamknij wyszukiwanie';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyniku',
      many: '$count wyników',
      few: '$count wyniki',
      one: '$count wynik',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Brak pasujących wiadomości';

  @override
  String get chatSearch_noResultsHint =>
      'Spróbuj innego słowa lub sprawdź pisownię';

  @override
  String get chatSearch_jumpFailed => 'Nie znaleziono tej wiadomości w czacie';

  @override
  String get chat_sendMessage => 'Wyślij wiadomość';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Wyślij wiadomość do $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Wyślij wiadomość, aby rozpocząć.';

  @override
  String get chat_originalMessageNotFound =>
      'Błąd: Nie znaleziono oryginalnego komunikatu';

  @override
  String chat_replyingTo(String name) {
    return 'Odpowiadanie na $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Odpowiedz do $name';
  }

  @override
  String get chat_location => 'Lokalizacja';

  @override
  String get chat_typeMessage => 'Wpisz wiadomość...';

  @override
  String get chat_futureTimestampWarning =>
      'Czas tej wiadomości jest w przyszłości, więc zegar nadawcy może być błędny. Wiadomość jest pokazana w kolejności odbioru.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Wiadomość jest za długa (maksymalnie $maxBytes bajtów).';
  }

  @override
  String get chat_messageCopied => 'Wiadomość skopiowana';

  @override
  String get chat_messageDeleted => 'Wiadomość usunięta';

  @override
  String get chat_bookmark => 'Dodaj zakładkę';

  @override
  String get chat_removeBookmark => 'Usuń zakładkę';

  @override
  String get chat_showBookmarks => 'Pokaż zakładki';

  @override
  String get bookmarks_title => 'Zakładki';

  @override
  String get bookmarks_empty => 'Brak wiadomości w zakładkach';

  @override
  String get bookmarks_channel => 'Kanał';

  @override
  String get bookmarks_contact => 'Kontakt';

  @override
  String get bookmarks_remove => 'Usuń zakładkę';

  @override
  String get bookmarks_removeConfirmTitle => 'Usuń zakładkę';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Usunąć tę wiadomość z zakładek?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Usuń zakładki';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Usunąć wiadomości z zakładek? Liczba: $count';
  }

  @override
  String get chat_selectMessages => 'Wybierz wiadomości';

  @override
  String chat_selectedCount(int count) {
    return 'Wybrano: $count';
  }

  @override
  String get chat_selectAll => 'Zaznacz wszystko';

  @override
  String get chat_clearSelection => 'Wyczyść zaznaczenie';

  @override
  String get chat_deleteSelectedTitle => 'Usunąć wiadomości?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunąć $count wiadomości z tego urządzenia?',
      many: 'Usunąć $count wiadomości z tego urządzenia?',
      few: 'Usunąć $count wiadomości z tego urządzenia?',
      one: 'Usunąć 1 wiadomość z tego urządzenia?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count wiadomości',
      many: 'Usunięto $count wiadomości',
      few: 'Usunięto $count wiadomości',
      one: 'Usunięto 1 wiadomość',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oznaczono $count wiadomości jako spam',
      many: 'Oznaczono $count wiadomości jako spam',
      few: 'Oznaczono $count wiadomości jako spam',
      one: 'Oznaczono 1 wiadomość jako spam',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oznaczono $count wiadomości jako nie spam',
      many: 'Oznaczono $count wiadomości jako nie spam',
      few: 'Oznaczono $count wiadomości jako nie spam',
      one: 'Oznaczono 1 wiadomość jako nie spam',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Ponawianie wiadomości';

  @override
  String chat_retryCount(int current, int max) {
    return 'Próba $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Wybierz czynność wysyłania';

  @override
  String get chat_sendGif => 'Wyślij GIF';

  @override
  String get chat_shareMyLocation => 'Udostępnij moją lokalizację';

  @override
  String get chat_noRadioLocation =>
      'Twoje radio nie ma ustawionej lokalizacji';

  @override
  String get chat_removeGif => 'Usuń GIF';

  @override
  String get chat_cancelReply => 'Anuluj odpowiedź';

  @override
  String get chat_sendImageLora =>
      'Wyślij obraz w niskiej rozdzielczości przez radio';

  @override
  String get chat_sendImageIpfs => 'Wyślij obraz lub plik przez IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Wysyłanie przez IPFS nie powiodło się: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Najpierw skonfiguruj dostawcę wysyłania IPFS w Ustawieniach aplikacji.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'Wybrany plik jest pusty.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'Punkt końcowy wysyłania IPFS musi być pełnym adresem http:// lub https://. Sprawdź go w Ustawieniach aplikacji.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata wymaga klucza API lub JWT. Dodaj go w Ustawieniach aplikacji.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase wymaga tokenu API. Dodaj go w Ustawieniach aplikacji.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Punkt końcowy wysyłania Kubo musi kończyć się na /api/v0/add. Sprawdź go w Ustawieniach aplikacji.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Za mało miejsca na link do obrazu. Skróć wiadomość i spróbuj ponownie.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Link do obrazu dodano, ale wiadomość jest teraz za długa. Skróć ją przed wysłaniem.';

  @override
  String get chat_imagePickFailed => 'Nie udało się otworzyć tego obrazu';

  @override
  String get chat_receivedGif => 'Otrzymano GIF';

  @override
  String get chat_reply => 'Odpowiedz';

  @override
  String get chat_resend => 'Wyślij ponownie';

  @override
  String get chat_resendSelectedTitle => 'Wysłać wiadomości ponownie?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Wysłać ponownie $count zaznaczonych wiadomości wychodzących do tego kontaktu?',
      many:
          'Wysłać ponownie $count zaznaczonych wiadomości wychodzących do tego kontaktu?',
      few:
          'Wysłać ponownie $count zaznaczone wiadomości wychodzące do tego kontaktu?',
      one:
          'Wysłać ponownie $count zaznaczoną wiadomość wychodzącą do tego kontaktu?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Dodaj Reakcję';

  @override
  String get chat_me => 'Ja';

  @override
  String get reaction_report => 'Reakcje Emoji';

  @override
  String get emojiCategorySmileys => 'Emoji';

  @override
  String get emojiCategoryGestures => 'Gesty';

  @override
  String get emojiCategoryHearts => 'Serca';

  @override
  String get emojiCategoryObjects => 'Obiekty';

  @override
  String get gifPicker_title => 'Wybierz GIF';

  @override
  String get gifPicker_searchHint => 'Wyszukaj GIF-y...';

  @override
  String get gifPicker_poweredBy => 'Zasilane przez GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Nie znaleziono GIF-ów';

  @override
  String get gifPicker_failedLoad => 'Nie udało się załadować GIF-ów';

  @override
  String get gifPicker_failedSearch => 'Nie udało się znaleźć GIF-ów';

  @override
  String get gifPicker_noInternet => 'Brak połączenia internetowego';

  @override
  String get debugLog_appTitle => 'Log Wykonywania Aplikacji';

  @override
  String get debugLog_bleTitle => 'Log błędów BLE';

  @override
  String get debugLog_copyLog => 'Kopiuj log';

  @override
  String get debugLog_clearLog => 'Wyczyść dziennik';

  @override
  String get debugLog_copied => 'Skopiowano dziennik debugowania';

  @override
  String get debugLog_bleCopied => 'Skopiowany log BLE';

  @override
  String get debugLog_noEntries => 'Nie ma jeszcze żadnych logów debugowania.';

  @override
  String get debugLog_enableInSettings =>
      'Włącz logowanie debugowania aplikacji w ustawieniach';

  @override
  String get debugLog_frames => 'Ramki';

  @override
  String get debugLog_rawLogRx => 'Surowy log RX';

  @override
  String get debugLog_noBleActivity => 'Brak aktywności BLE.';

  @override
  String debugFrame_length(int count) {
    return 'Długość ramy: $count bajtów';
  }

  @override
  String debugFrame_command(String value) {
    return 'Polecenie: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Wiadomość tekstowa:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Docelowy klucz publiczny: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Znacznik czasu: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flagi: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Typ tekstu: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Interfejs wiersza poleceń';

  @override
  String get debugFrame_textTypePlain => 'Zwykły';

  @override
  String debugFrame_text(String text) {
    return '- Tekst: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Zrzut hex:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'skoków',
      many: 'skoków',
      few: 'skoki',
      one: 'skok',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Usuń ścieżkę';

  @override
  String get chat_noPathHistoryYet =>
      'Brak historii ścieżek.\nWyślij wiadomość, aby odkryć ścieżki.';

  @override
  String get chat_pathCleared =>
      'Ścieżka wyczyszczona. Następna wiadomość odnajdzie trasę.';

  @override
  String get chat_fullPath => 'Pełna ścieżka';

  @override
  String get routing_title => 'Planowanie tras';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Ręcznie';

  @override
  String get routing_modeDirect => 'Bezpośrednio';

  @override
  String get routing_modeAutoHint =>
      'Automatycznie wybiera najlepszą znaną ścieżkę, a gdy żadnej nie zna, używa flood.';

  @override
  String get routing_modeFloodHint =>
      'Transmisje za pośrednictwem każdego repeatera. Najbardziej niezawodna metoda, ale zużywa więcej czasu transmisji.';

  @override
  String get routing_modeManualHint =>
      'Zawsze prowadzi dokładnie po trasie, którą określiłeś.';

  @override
  String get routing_modeDirectHint =>
      'Zawsze wysyła prosto do tego kontaktu, bez przeskoków przez repeatery. Użyj, gdy kontakt jest w zasięgu radia.';

  @override
  String get routing_currentRoute => 'Obecna trasa';

  @override
  String get routing_directNoHops =>
      'Bezpośrednio – bez pośrednictwa repeaterów';

  @override
  String get routing_noPathYet =>
      'Na razie nie ma żadnej ścieżki. Komunikacja trwa do momentu, gdy zostanie odkryta trasa.';

  @override
  String get routing_floodBroadcast =>
      'Transmisja za pośrednictwem każdego urządzenia powielającego';

  @override
  String get routing_editPath => 'Edytuj ścieżkę';

  @override
  String get routing_forgetPath => 'Zapomnij o ścieżce';

  @override
  String get routing_knownPaths => 'Znane trasy';

  @override
  String get routing_knownPathsHint =>
      'Wybierz ścieżkę, aby przełączyć się na nią.';

  @override
  String get routing_inUse => 'W użyciu';

  @override
  String get routing_qualityStrong => 'Silny pierwszy skok';

  @override
  String get routing_qualityGood => 'Świetny początek';

  @override
  String get routing_qualityFair => 'Świetny pierwszy krzak';

  @override
  String get routing_qualityWorked => 'Zostało dostarczone';

  @override
  String get routing_qualityFlood => 'Usłyszano przez flood';

  @override
  String get routing_qualityUntested => 'Nieużywany';

  @override
  String routing_lastWorked(String when) {
    return 'pracował $when';
  }

  @override
  String get routing_neverWorked => 'nigdy nie zostało potwierdzone';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes dostarczono, $failures nie powiodło się';
  }

  @override
  String get routing_floodDelivery => 'Dostawa flood';

  @override
  String get pathEditor_title => 'Stworzenie ścieżki';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count z 64 skoków';
  }

  @override
  String get pathEditor_noHops =>
      'Nie dodano jeszcze żadnych skoków. Stuknij przekaźniki poniżej, aby dodać je w kolejności, lub zapisz bez skoków, aby wysłać bezpośrednio.';

  @override
  String get pathEditor_addHops => 'Dodawaj skoki w kolejności.';

  @override
  String get pathEditor_searchRepeaters => 'Funkcje powtarzania';

  @override
  String get pathEditor_advancedHex =>
      'Zaawansowane: ścieżka w formacie szesnastkowym';

  @override
  String get pathEditor_hexLabel => 'Prefiksy heksadecymalne';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count znaki szesnastkowe na każdym kroku, oddzielone przecinkami';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Nieprawidłowe: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maksymalnie 64 hopów';

  @override
  String get pathEditor_usePath => 'Użyj tej ścieżki.';

  @override
  String get pathEditor_removeHop => 'Usuń skok';

  @override
  String get pathEditor_unknownHop => 'Nieznany repeater';

  @override
  String get chat_pathSavedLocally =>
      'Zapisano lokalnie. Połącz się, aby zsynchronizować.';

  @override
  String get chat_pathDeviceConfirmed => 'Urządzenie potwierdzone.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'Urządzenie nie zostało jeszcze potwierdzone.';

  @override
  String get chat_type => 'Typ';

  @override
  String get chat_path => 'Ścieżka';

  @override
  String get chat_viewPathOnMap => 'Pokaż ścieżkę na mapie';

  @override
  String get chat_publicKey => 'Klucz Publiczny';

  @override
  String get chat_floodForced => 'Flood (wymuszony)';

  @override
  String get chat_directForced => 'Bezpośrednio (wymuszono)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'skoków (wymuszonych)',
      many: 'skoków (wymuszonych)',
      few: 'skoki (wymuszone)',
      one: 'skok (wymuszony)',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_floodAuto => 'Flood (automatyczny)';

  @override
  String get chat_direct => 'Bezpośrednio';

  @override
  String get chat_poiShared => 'Wspólny POI';

  @override
  String get contactShare_headerOutgoing => 'Udostępniono kontakt';

  @override
  String get contactShare_headerIncoming => 'Udostępnił(a) kontakt';

  @override
  String get contactShare_add => 'Dodaj kontakt';

  @override
  String get contactShare_adding => 'Dodawanie kontaktu...';

  @override
  String get contactShare_saved => 'Zapisano';

  @override
  String get contactShare_addAgain => 'Dodaj ponownie';

  @override
  String get contactShare_isYou => 'To Ty';

  @override
  String get contactShare_shareAction => 'Udostępnij kontakt';

  @override
  String get contactShare_pickerTitle => 'Udostępnij kontakt';

  @override
  String get contactShare_myContact => 'Mój kontakt';

  @override
  String get contactShare_searchHint => 'Szukaj kontaktów';

  @override
  String get contactShare_noContacts => 'Nie znaleziono kontaktów';

  @override
  String contactShare_preview(String name) {
    return 'Udostępniony kontakt: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Udostępnił(a) kontakt: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Nieprzeczytane: $count';
  }

  @override
  String get chat_markAsUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get chat_newMessages => 'Nowe wiadomości';

  @override
  String get chat_today => 'Dzisiaj';

  @override
  String get chat_yesterday => 'Wczoraj';

  @override
  String get chat_openLink => 'Otworzyć link?';

  @override
  String get chat_openLinkConfirmation =>
      'Czy chcesz otworzyć ten link w przeglądarce?';

  @override
  String get chat_open => 'Otwórz';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Nie można otworzyć linku: $url';
  }

  @override
  String get chat_invalidLink => 'Nieprawidłowy format linku';

  @override
  String get map_title => 'Mapa węzłów';

  @override
  String get map_searchHint => 'Wyszukaj nazwę lub identyfikator węzła';

  @override
  String get map_activity => 'Aktywność';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Ostatnie';

  @override
  String get map_stale => 'Nieaktualne';

  @override
  String get map_visible => 'Widoczny';

  @override
  String get map_hidden => 'Ukryty';

  @override
  String get map_centerOnNode => 'Wyśrodkuj na węźle';

  @override
  String get map_centerOnMe => 'Wyśrodkuj na mojej lokalizacji';

  @override
  String get map_details => 'Szczegóły';

  @override
  String map_contactRemoved(String name) {
    return 'Usunięto $name z kontaktów';
  }

  @override
  String get map_noGps => 'Brak GPS';

  @override
  String get map_noResults => 'Brak pasujących węzłów';

  @override
  String get map_lineOfSight => 'Linia wzroku';

  @override
  String get map_losScreenTitle => 'Linia wzroku';

  @override
  String get map_noNodesWithLocation => 'Brak węzłów z danymi lokalizacyjnymi';

  @override
  String get map_noNodesLocationHint =>
      'Brak węzłów z ostatnią lokalizacją. Poszerz filtr czasu lub ustaw własną lokalizację w Ustawieniach.';

  @override
  String get map_nodesNeedGps =>
      'Węzły muszą udostępniać swoje współrzędne GPS,\naby pojawić się na mapie.';

  @override
  String map_nodesCount(int count) {
    return 'Węzły: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pinezki: $count';
  }

  @override
  String get map_chat => 'Rozmowa';

  @override
  String get map_repeater => 'Przekaźnik';

  @override
  String get map_room => 'Pokój';

  @override
  String get map_sensor => 'Czujnik';

  @override
  String get map_pinDm => 'Pinezka (DM)';

  @override
  String get map_pinPrivate => 'Pinezka (prywatna)';

  @override
  String get map_pinPublic => 'Pinezka (publiczna)';

  @override
  String get map_lastSeen => 'Ostatni raz widziany';

  @override
  String get map_from => 'Od';

  @override
  String get map_source => 'Źródło';

  @override
  String get map_flags => 'Flagi';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Ścieżka';

  @override
  String get map_location => 'Lokalizacja';

  @override
  String get map_estLocation => 'Szac. lokalizacja';

  @override
  String get map_publicKey => 'Klucz publiczny';

  @override
  String get map_publicKeyPrefixHint => 'e.g. ab12';

  @override
  String get map_shareMarkerHere => 'Udostępnij znacznik tutaj';

  @override
  String get map_setAsMyLocation => 'Ustaw jako moją lokalizację';

  @override
  String get map_pinLabel => 'Etykieta pinezki';

  @override
  String get map_label => 'Etykieta';

  @override
  String get map_labelUpdateHint =>
      'Użycie tej samej etykiety co wcześniej zaktualizuje znacznik u odbiorców korzystających z MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Punkt zainteresowań';

  @override
  String get map_sendToContact => 'Wyślij do kontaktu';

  @override
  String get map_sendToChannel => 'Wyślij do kanału';

  @override
  String get map_noChannelsAvailable => 'Brak dostępnych kanałów';

  @override
  String get map_publicLocationShare => 'Udostępnij lokalizację publicznie';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Zamierzasz udostępnić lokalizację w $channelLabel. Ten kanał jest publiczny i każdy z PSK może go zobaczyć.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Połącz się z urządzeniem, aby udostępniać znaczniki.';

  @override
  String get map_filterNodes => 'Filtruj Węzły';

  @override
  String get map_nodeTypes => 'Typy węzłów';

  @override
  String get map_chatNodes => 'Węzły czatu';

  @override
  String get map_repeaters => 'Przekaźniki';

  @override
  String get map_otherNodes => 'Inne węzły';

  @override
  String get map_showOnlineLinks => 'Pokaż połączenia z mapy online';

  @override
  String get map_showOverlaps => 'Nakładające się klucze przekaźników';

  @override
  String get map_keyPrefix => 'Prefiks klucza';

  @override
  String get map_filterByKeyPrefix => 'Filtruj po prefiksie klucza';

  @override
  String get map_publicKeyPrefix => 'Prefiks klucza publicznego';

  @override
  String get map_markers => 'Znaczniki';

  @override
  String get map_showSharedMarkers => 'Pokaż udostępnione znaczniki.';

  @override
  String get map_showGuessedLocations =>
      'Pokaż przypuszczalne lokalizacje węzłów';

  @override
  String get map_clusterNodes => 'Grupuj pobliskie węzły';

  @override
  String get map_groupChip => 'Grupy';

  @override
  String get map_clusterNodesSubtitle =>
      'Przy małym powiększeniu pobliskie węzły są pokazywane jako jedno numerowane kółko';

  @override
  String get map_showDiscoveryContacts => 'Pokaż odkryte kontakty';

  @override
  String get map_guessedLocation => 'Przypuszczalna lokalizacja';

  @override
  String get map_lastSeenTime => 'Ostatni raz widziany';

  @override
  String get map_sharedPin => 'Udostępniona pinezka';

  @override
  String get map_sharedAt => 'Udostępnione';

  @override
  String get map_joinRoom => 'Dołącz do pokoju';

  @override
  String get map_manageRepeater => 'Zarządzaj przekaźnikiem';

  @override
  String get map_manageServer => 'Zarządzaj serwerem';

  @override
  String get map_tapToAdd => 'Kliknij na węzły, aby dodać je do ścieżki.';

  @override
  String get map_runTrace => 'Uruchom ślad ścieżki';

  @override
  String get map_runTraceWithReturnPath => 'Wróć tą samą ścieżką';

  @override
  String get map_removeLast => 'Usuń ostatni';

  @override
  String get map_pathTraceCancelled => 'Śledzenie ścieżki anulowano.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Dotknij kolejnych węzłów, aby dodać skoki, wybierz sposób powrotu śledzenia, a potem dotknij Uruchom śledzenie ścieżki.';

  @override
  String get map_pathTraceModeRoundTrip => 'Tam i z powrotem';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Śledzenie idzie przez te skoki i wraca tą samą drogą.';

  @override
  String get map_pathTraceModeAsEntered => 'Jak wprowadzono';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Śledzenie przechodzi dokładnie przez te skoki. Skoki powrotne do siebie dodaj samodzielnie.';

  @override
  String get map_pathTraceViewLast => 'Zobacz ostatni wynik';

  @override
  String get manualTrace_menuItem => 'Śledzenie ścieżki po hashach';

  @override
  String get manualTrace_inputLabel => 'Hasze przekaźników';

  @override
  String manualTrace_helper(String example) {
    return 'Przykład: $example. Oddziel przecinkami lub spacjami.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Skoki ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Nieznany węzeł';

  @override
  String get manualTrace_enterHashes => 'Wpisz hasze';

  @override
  String get manualTrace_run => 'Uruchom śledzenie ścieżki';

  @override
  String get manualTrace_notConnected =>
      'Połącz się z radiem, aby uruchomić śledzenie';

  @override
  String get manualTrace_errorInvalidHex =>
      'Dozwolone są tylko znaki szesnastkowe (0-9, A-F)';

  @override
  String get manualTrace_errorOddLength =>
      'Każdy hasz musi mieć parzystą liczbę znaków szesnastkowych, zgodną z rozmiarem skoku';

  @override
  String get manualTrace_errorMixedWidths =>
      'Wszystkie hasze muszą mieć tę samą długość';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Hasze muszą mieć 1, 2 lub 3 bajty (2, 4 lub 6 znaków szesnastkowych)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Ścieżka jest zbyt długa (maksymalnie $max bajtów)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Zbyt wiele skoków do prześledzenia w jednym żądaniu. Usuń część skoków lub wybierz „Jak wprowadzono”.';

  @override
  String get mapCache_title => 'Pamięć podręczna map offline';

  @override
  String get mapCache_selectAreaFirst =>
      'Najpierw wybierz obszar do zapisania w pamięci podręcznej.';

  @override
  String get mapCache_noTilesToDownload =>
      'Brak kafelków do pobrania dla tego obszaru.';

  @override
  String get mapCache_downloadTilesTitle => 'Pobierz kafelki';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Pobrać $count kafelków do użytku offline?';
  }

  @override
  String get mapCache_downloadAction => 'Pobierz';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Zapisano w pamięci podręcznej $count kafelków';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Zapisano w pamięci podręcznej $downloaded kafelków ($failed nieudanych)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle =>
      'Wyczyść pamięć podręczną offline';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Usunąć wszystkie zapisane kafelki mapy?';

  @override
  String get mapCache_offlineCacheCleared =>
      'Wyczyszczono pamięć podręczną offline';

  @override
  String get mapCache_noAreaSelected => 'Nie wybrano żadnego obszaru.';

  @override
  String get mapCache_cacheArea => 'Obszar pamięci podręcznej';

  @override
  String get mapCache_useCurrentView => 'Użyj aktualnego widoku';

  @override
  String get mapCache_zoomRange => 'Zakres przybliżenia';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Szacowana liczba kafelków: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Pobrano $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Pobierz kafelki';

  @override
  String get mapCache_clearCacheButton => 'Wyczyść pamięć podręczną';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Nieudane pobrania: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Zapisane kafelki';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Podsumowanie zapisanych kafelków';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Zbiorcze pobieranie offline jest wyłączone dla źródła $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Zbiorcze pobieranie offline jest wyłączone dla źródła $source w tej konfiguracji aplikacji.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Źródło: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Zapisane kafelki dla źródła: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Zapisano w wybranym obszarze/zoomie: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Przybliżony rozmiar pamięci podręcznej: $size';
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
  String get time_justNow => 'Właśnie teraz';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minut temu';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h temu';
  }

  @override
  String time_daysAgo(int days) {
    return '$days dni temu';
  }

  @override
  String get time_hour => 'godzina';

  @override
  String get time_hours => 'godziny';

  @override
  String get time_day => 'dzień';

  @override
  String get time_days => 'dni';

  @override
  String get time_week => 'tydzień';

  @override
  String get time_weeks => 'tygodnie';

  @override
  String get time_month => 'miesiąc';

  @override
  String get time_months => 'miesiące';

  @override
  String get time_minutes => 'minuty';

  @override
  String get time_allTime => 'Cały czas';

  @override
  String get dialog_disconnect => 'Odłącz';

  @override
  String get dialog_disconnectConfirm =>
      'Czy na pewno chcesz się odłączyć od tego urządzenia?';

  @override
  String get login_repeaterLogin => 'Logowanie do przekaźnika';

  @override
  String get login_roomLogin => 'Logowanie do pokoju';

  @override
  String get login_password => 'Hasło';

  @override
  String get login_enterPassword => 'Wprowadź hasło';

  @override
  String get login_showPassword => 'Pokaż hasło';

  @override
  String get login_hidePassword => 'Ukryj hasło';

  @override
  String get login_savePassword => 'Zapisz hasło';

  @override
  String get login_savePasswordSubtitle =>
      'Hasło zostanie zapisane na tym urządzeniu';

  @override
  String get login_repeaterDescription =>
      'Wprowadź hasło do przekaźnika, aby uzyskać dostęp do ustawień i stanu.';

  @override
  String get login_roomDescription =>
      'Wprowadź hasło do pokoju, aby uzyskać dostęp do ustawień i statusu.';

  @override
  String get login_advanced => 'Zaawansowany';

  @override
  String get login_routing => 'Trasowanie';

  @override
  String get login_routingMode => 'Tryb routingu';

  @override
  String get login_autoUseSavedPath => 'Automatycznie (użyj zapisanej ścieżki)';

  @override
  String get login_forceFloodMode => 'Wymuś tryb flood';

  @override
  String get login_managePaths => 'Zarządzaj Ścieżkami';

  @override
  String get login_login => 'Zaloguj się';

  @override
  String login_attempt(int current, int max) {
    return 'Próba $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Zalogowanie się nie powiodło: $error';
  }

  @override
  String get login_failedMessage =>
      'Logowanie nie powiodło się. Hasło jest nieprawidłowe albo przekaźnik jest nieosiągalny.';

  @override
  String get common_reload => 'Odśwież';

  @override
  String get common_clear => 'Wyczyść';

  @override
  String get common_reset => 'Zresetuj';

  @override
  String get common_clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get path_currentPathLabel => 'Aktualna ścieżka';

  @override
  String get path_noRepeatersFound =>
      'Nie znaleziono przekaźników ani serwerów pokoi.';

  @override
  String get repeater_management => 'Zarządzanie przekaźnikami';

  @override
  String get room_management => 'Zarządzanie Serwerem Pokoju';

  @override
  String get repeater_guest => 'Informacje dotyczące urządzenia powtarzającego';

  @override
  String get room_guest => 'Informacje o serwerze';

  @override
  String get repeater_managementTools => 'Narzędzia Zarządzania';

  @override
  String get repeater_guestTools => 'Narzędzia dla gości';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GOŚĆ';

  @override
  String get repeater_status => 'Stan';

  @override
  String get repeater_statusSubtitle =>
      'Wyświetl status przekaźnika, statystyki i sąsiadów.';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Wyświetl dane telemetryczne z czujników i statystyki systemu';

  @override
  String get repeater_cli => 'Interfejs wiersza poleceń';

  @override
  String get repeater_cliSubtitle => 'Wyślij polecenia do przekaźnika';

  @override
  String get repeater_neighbors => 'Sąsiedzi';

  @override
  String get repeater_neighborsSubtitle => 'Wyświetl sąsiadów zero-hop.';

  @override
  String get repeater_settings => 'Ustawienia';

  @override
  String get repeater_settingsSubtitle => 'Skonfiguruj parametry przekaźnika';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Synchronizacja zegara po zalogowaniu';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Domyślnie podąża za Przemienniki i pokoje w ustawieniach. Wł. i Wył. dotyczą tylko tego przemiennika.';

  @override
  String get repeater_clockSyncDefault => 'Domyślnie';

  @override
  String get repeater_clockSyncOn => 'Wł.';

  @override
  String get repeater_clockSyncOff => 'Wył.';

  @override
  String get repeater_statusTitle => 'Status przekaźnika';

  @override
  String get repeater_routingMode => 'Tryb routingu';

  @override
  String get repeater_refresh => 'Odśwież';

  @override
  String get repeater_statusRequestTimeout =>
      'Przekroczono czas oczekiwania na status.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Błąd podczas ładowania statusu: $error';
  }

  @override
  String get repeater_systemInformation => 'Informacje o systemie';

  @override
  String get repeater_battery => 'Bateria';

  @override
  String get repeater_clockAtLogin => 'Godzina (przy logowaniu)';

  @override
  String get repeater_uptime => 'Czas pracy';

  @override
  String get repeater_queueLength => 'Długość kolejki';

  @override
  String get repeater_debugFlags => 'Opcje debugowania';

  @override
  String get repeater_radioStatistics => 'Statystyki Radia';

  @override
  String get repeater_lastRssi => 'Ostatni RSSI';

  @override
  String get repeater_lastSnr => 'Ostatnie SNR';

  @override
  String get repeater_noiseFloor => 'Poziom Szumów';

  @override
  String get repeater_txAirtime => 'Czas nadawania TX';

  @override
  String get repeater_rxAirtime => 'Czas odbioru RX';

  @override
  String get repeater_chanUtil => 'Wykorzystanie kanału';

  @override
  String get repeater_packetStatistics => 'Statystyki pakietów';

  @override
  String get repeater_sent => 'Wysłane';

  @override
  String get repeater_received => 'Otrzymano';

  @override
  String get repeater_duplicates => 'Powtórzenia';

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
    return 'Razem: $total, Flood: $flood, Bezpośrednio: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Razem: $total, Flood: $flood, Bezpośrednio: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Bezpośrednie: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Razem: $total';
  }

  @override
  String get repeater_settingsTitle => 'Ustawienia przekaźnika';

  @override
  String get repeater_basicSettings => 'Podstawowe Ustawienia';

  @override
  String get repeater_repeaterName => 'Nazwa przekaźnika';

  @override
  String get repeater_repeaterNameHelper => 'Wyświetl nazwę tego przekaźnika';

  @override
  String get repeater_adminPassword => 'Hasło Administracyjne';

  @override
  String get repeater_adminPasswordHelper => 'Hasło z pełnym dostępem';

  @override
  String get repeater_guestPassword => 'Hasło gościa';

  @override
  String get repeater_guestPasswordHelper => 'Hasło tylko do odczytu';

  @override
  String get repeater_radioSettings => 'Ustawienia radia';

  @override
  String get repeater_frequencyMhz => 'Częstotliwość (MHz)';

  @override
  String get repeater_frequencyHelper => '300–2500 MHz';

  @override
  String get repeater_txPower => 'Moc TX';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Przepustowość';

  @override
  String get repeater_spreadingFactor => 'Współczynnik rozpraszania';

  @override
  String get repeater_codingRate => 'Współczynnik kodowania';

  @override
  String get repeater_locationSettings => 'Ustawienia Lokalizacji';

  @override
  String get repeater_latitude => 'Szerokość';

  @override
  String get repeater_latitudeHelper => 'Stopnie dziesiętne (np. 37.7749)';

  @override
  String get repeater_longitude => 'Długość';

  @override
  String get repeater_longitudeHelper => 'Stopnie dziesiętne (np. -122,4194)';

  @override
  String get repeater_features => 'Funkcje';

  @override
  String get repeater_packetForwarding => 'Przekierowanie pakietów';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Włącz przekaźnik, aby przekazywać pakiety.';

  @override
  String get repeater_guestAccess => 'Dostęp dla gości';

  @override
  String get repeater_guestAccessSubtitle =>
      'Umożliw dostęp tylko do odczytu dla gości.';

  @override
  String get repeater_privacyMode => 'Tryb prywatności';

  @override
  String get repeater_privacyModeSubtitle =>
      'Ukryj imię/lokalizację w rozgłoszeniach';

  @override
  String get repeater_advertisementSettings => 'Ustawienia rozgłoszeń';

  @override
  String get repeater_localAdvertInterval => 'Interwał rozgłoszenia lokalnego';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minut';
  }

  @override
  String get repeater_floodAdvertInterval => 'Interwał rozgłoszenia flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours godzin';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Interwał Zaszyfrowanego Rozgłoszenia';

  @override
  String get repeater_dangerZone => 'Strefa Zagrożeń';

  @override
  String get repeater_rebootRepeater => 'Zrestartuj Przekaźnik';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Zrestartuj przekaźnik.';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Czy na pewno chcesz zrestartować ten przekaźnik?';

  @override
  String get repeater_regenerateIdentityKey => 'Wygeneruj klucz tożsamości';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Wygeneruj nową parę kluczy publicznych/prywatnych';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Zostanie wygenerowana nowa tożsamość dla przekaźnika. Kontynuować?';

  @override
  String get repeater_eraseFileSystem => 'Wyczyść System Plików';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Sformatuj system plików przekaźnika';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'OSTRZEŻENIE: To spowoduje usunięcie wszystkich danych z przekaźnika. Nie da się tego cofnąć!';

  @override
  String get repeater_eraseSerialOnly =>
      'Usunięcie jest dostępne tylko przez konsolę szeregową.';

  @override
  String repeater_commandSent(String command) {
    return 'Polecenie wysłane: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Błąd podczas wysyłania polecenia: $error';
  }

  @override
  String get repeater_confirm => 'Potwierdź';

  @override
  String get repeater_settingsSaved => 'Ustawienia zostały pomyślnie zapisane.';

  @override
  String get repeater_rxGain => 'Zwiększony zysk RX';

  @override
  String get repeater_rxGainHelper =>
      'Większa czułość, większe pobieranie prądu (dotyczy tylko SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Wielokrotne potwierdzenia odbioru';

  @override
  String get repeater_multiAcksSubtitle =>
      'Potwierdź odbiór wiadomości za pomocą różnych ścieżek, aby zapewnić lepszą dostawę.';

  @override
  String get repeater_networkHealth => 'Stan sieci';

  @override
  String get repeater_loopDetect => 'Wykrywanie pętli';

  @override
  String get repeater_loopDetectHelper =>
      'Wysyłaj pakiety, które wyglądają jak pętle routingu.';

  @override
  String get repeater_loopDetectOff => 'Wyłączone';

  @override
  String get repeater_loopDetectMinimal => 'Minimalny';

  @override
  String get repeater_loopDetectModerate => 'Umiarkowany';

  @override
  String get repeater_loopDetectStrict => 'Surowe';

  @override
  String get repeater_dutyCycle => 'Cykl pracy';

  @override
  String get repeater_dutyCycleHelper =>
      'Maksymalny procent czasu, który stacja może wykorzystać.';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informacje o operatorze';

  @override
  String get repeater_ownerInfoHelper =>
      'Publiczne metadane dla tego urządzenia powielającego';

  @override
  String get repeater_floodMax => 'Maksymalna liczba skoków flood';

  @override
  String get repeater_floodMaxHelper =>
      'Maksymalna liczba pakietów, które mogą przemieszczać się w jednym strumieniu (0-64)';

  @override
  String get repeater_advancedSettings => 'Zaawansowany';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Regulowane pokrętła dla doświadczonych operatorów';

  @override
  String get repeater_pathHashMode => 'Rozmiar hasza ID';

  @override
  String get repeater_pathHashModeHelper =>
      'Bajty używane do kodowania identyfikatora tego repeatera w tagach ścieżki flood/wykrywania pętli. 0=1 bajt (256 identyfikatorów, do 64 skoków), 1=2 bajty (65 000 identyfikatorów, do 32 skoków), 2=3 bajty (16 milionów identyfikatorów, do 21 skoków). Firmware sprzed v1.14 zawsze używał ścieżek 1-bajtowych; v1.14 i nowsze można skonfigurować na ścieżki 2- lub 3-bajtowe.';

  @override
  String get repeater_keySettings => 'Zmiana kluczy tożsamości';

  @override
  String get repeater_keySettingsSubtitle =>
      'Zmień parę kluczy publiczną/prywatną';

  @override
  String get repeater_prvKey => 'Klucz prywatny';

  @override
  String get repeater_prvKeyHelper =>
      'Nowy klucz prywatny dla wzmacniacza, 128-znakowa string hexadecyimalny.';

  @override
  String get repeater_generatePrvKey => 'Wygeneruj losowy klucz parowy';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Przerwij wyszukiwanie kluczowego paru';

  @override
  String get repeater_pubKey => 'Klucz publiczny';

  @override
  String get repeater_pubKeyHelper =>
      'To jest klucz publiczny, który odpowiada wygenerowanemu kluczowi prywatnemu. Nie można go ustawić bezpośrednio.';

  @override
  String get repeater_pubKeyPrefix => 'Pożądane przedrostek';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Znajdź klucz publiczny, który zaczyna się od tych cyfr hex. Oczekiwana liczba prób: $tries.';
  }

  @override
  String get repeater_txDelay => 'Opóźnienie w Flood, TX';

  @override
  String get repeater_txDelayHelper =>
      'Ustawienie odstępu dla ruchu flood, jako mnożnik czasu przesyłania pakietu (0-2, domyślnie 0,5). Wyższe wartości oznaczają mniejszą liczbę kolizji, ale wolniejszą prędkość przesyłania.';

  @override
  String get repeater_directTxDelay => 'Bezpośrednie opóźnienie sygnału TX';

  @override
  String get repeater_directTxDelayHelper =>
      'Ustawienie odstępu dla ruchu bezpośredniego (bez rozgłaszania), jako mnożnika czasu przesyłania pakietu (0-2, domyślnie 0,3).';

  @override
  String get repeater_intThresh => 'Próg zakłóceń';

  @override
  String get repeater_intThreshHelper =>
      'Próg został ustawiony na poziom szumów w radiu, dzięki czemu odrzuca sygnały zakłócające powyżej tego poziomu. 0 oznacza wyłączenie – ustaw tylko wtedy, gdy występują błędy odbierania w szumie.';

  @override
  String get repeater_agcResetInterval => 'Interwał resetowania AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Jak często należy resetować automatyczną regulację głośności radia, aby odzyskać z sytuacji, w której głośność jest ustawiona na stałe. Ustawienie \"0\" dezaktywuje okresowe resetowanie.';

  @override
  String get repeater_actionsTitle => 'Działania';

  @override
  String get repeater_sendAdvert => 'Wysłać rozgłoszenie flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Wyemituj rozgłoszenie flood w sieci.';

  @override
  String get repeater_sendAdvertZeroHop => 'Wysłać rozgłoszenie zero-hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Wyemituj rozgłoszenie jednoskokowe (bez pośredników).';

  @override
  String get repeater_clockSync => 'Synchronizuj zegar';

  @override
  String get repeater_clockSyncSubtitle =>
      'Przekaż czas z telefonu do urządzenia powielającego';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action zakończyło się pomyślnie';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action nie powiodło się: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Ustawienia zapisane – uruchom ponownie repeater, aby zastosować zmiany.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Niektóre ustawienia nie zostały zaimplementowane: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Błąd zapisu ustawień: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Odśwież ustawienia radia';

  @override
  String get repeater_refreshPrivacyMode => 'Odśwież Tryb Prywatności';

  @override
  String get repeater_refreshAll => 'Odśwież wszystko';

  @override
  String get repeater_settingsNotLoaded =>
      'Ustawienia nie zostały jeszcze wczytane z tego przekaźnika.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Nie udało się wczytać niektórych ustawień. Użyj przycisków odświeżania, aby spróbować ponownie.';

  @override
  String repeater_refreshed(String label) {
    return '$label odświeżone';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Błąd podczas odświeżania $label';
  }

  @override
  String get repeater_cliTitle => 'Przekaźnik CLI';

  @override
  String get repeater_debugNextCommand => 'Debug Następną Komendę';

  @override
  String get repeater_commandHelp => 'Pomoc';

  @override
  String get repeater_clearHistory => 'Wyczyść historię';

  @override
  String get repeater_noCommandsSent => 'Nie wysłano jeszcze żadnych poleceń';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Wprowadź polecenie poniżej lub użyj szybkich poleceń';

  @override
  String get repeater_enterCommandHint => 'Wprowadź polecenie...';

  @override
  String get repeater_previousCommand => 'Poprzednia komenda';

  @override
  String get repeater_nextCommand => 'Następna komenda';

  @override
  String get repeater_enterCommandFirst => 'Wprowadź najpierw polecenie';

  @override
  String get repeater_cliCommandFrameTitle => 'Ramka polecenia CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Błąd: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Pobierz nazwę';

  @override
  String get repeater_cliQuickGetRadio => 'Pobierz radio';

  @override
  String get repeater_cliQuickGetTx => 'Pobierz TX';

  @override
  String get repeater_cliQuickNeighbors => 'Sąsiedzi';

  @override
  String get repeater_cliQuickVersion => 'Wersja';

  @override
  String get repeater_cliQuickAdvertise => 'Rozgłoś';

  @override
  String get repeater_cliQuickClock => 'Godzina';

  @override
  String get repeater_cliQuickClockSync => 'Synchronizacja zegara';

  @override
  String get repeater_cliQuickDiscovery => 'Odkryj Sąsiadów';

  @override
  String get repeater_cliHelpAdvert => 'Wysyła pakiet rozgłoszeniowy';

  @override
  String get repeater_cliHelpReboot =>
      'Zresetuj urządzenie. (Uwaga, może pojawić się \'Timeout\', co jest normalne)';

  @override
  String get repeater_cliHelpClock =>
      'Wyświetla aktualny czas zgodnie z zegarem urządzenia.';

  @override
  String get repeater_cliHelpPassword =>
      'Ustawia nowe hasło administratora dla urządzenia.';

  @override
  String get repeater_cliHelpVersion =>
      'Wyświetla wersję urządzenia i datę budowy oprogramowania.';

  @override
  String get repeater_cliHelpClearStats =>
      'Resetuje różne wskaźniki statystyk do zera.';

  @override
  String get repeater_cliHelpSetAf => 'Ustawia czynnik czasu powietrznego.';

  @override
  String get repeater_cliHelpSetTx =>
      'Ustawia moc transmisji LoRa w dBm. (zrestartuj, aby zastosować)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Włącza lub wyłącza rolę przekaźnika dla tego węzła.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Serwer pokoju) Jeśli \'włączone\', to logowanie z pustym hasłem będzie dozwolone, ale nie można publikować w pokoju (tylko czytać).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Ustawia maksymalną liczbę skoków pakietu flood (jeśli >= max, pakiet nie jest przekierowywany)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Ustawia Próg Interferencji (w dB). Domyślnie wynosi 14. Ustaw na 0, aby wyłączyć wykrywanie zakłóceń kanału.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Ustawia interwał do zresetowania automatycznego wzmocnienia (AGC). Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Włącza lub wyłącza funkcję \'podwójnych potwierdzeń\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Ustawia interwał timera w minutach do wysyłania pakietu rozgłoszenia lokalnego (bezpośredniego). Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Ustawia interwał timera w godzinach do wysłania pakietu rozgłoszeniowego typu \"flood\". Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Ustawia/aktualizuje hasło gościa. (dla przekaźników loginy gości mogą wysyłać żądanie \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Ustawia nazwę rozgłoszenia.';

  @override
  String get repeater_cliHelpSetLat =>
      'Ustawia współrzędną geograficzną (w stopniach dziesiętnych) mapy rozgłoszeń.';

  @override
  String get repeater_cliHelpSetLon =>
      'Ustawia współrzędną długościową mapy rozgłoszeń. (stopnie dziesiętne)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Ustawia nowe parametry radia i zapisuje je w preferencjach. Wymaga polecenia \"reboot\" do zastosowania.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Ustawienia (eksperymentalne) bazowe (muszą być > 1, aby działać) do stosowania lekkiego opóźnienia dla odebranych pakietów, w oparciu o siłę sygnału/wynik. Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Ustawia czynnik mnożony przez czas utrzymania w trybie flood dla pakietu oraz z wykorzystaniem losowego systemu slotów, aby opóźnić jego przesyłanie (zmniejszając prawdopodobieństwo kolizji).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Taki sam jak txdelay, ale dla stosowania losowej opóźnienia przy przekazywaniu pakietów w trybie bezpośrednim.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Włącz/Wyłącz mostek.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Ustaw czas opóźnienia przed ponownym wysyłaniem pakietów.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Wybierz, czy most będzie ponownie transmitował otrzymywane pakiety, czy też wysyłane.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Ustaw prędkość transmisji magistrali szeregowej dla mostów rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Ustaw sekret dla mostów ESPNOW.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Ustawia niestandardowy współczynnik do korekty zgłaszanego napięcia baterii (obsługa tylko na wybranych płytach).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Ustawia tymczasowe parametry radia na podany czas trwania w minutach, a następnie powraca do oryginalnych parametrów radia. (nie zapisuje zmian w preferencjach).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modyfikuje ACL. Usuwa dopasowaną wpis (z prefiksem pubkey), jeśli \"permissions\" wynosi zero. Dodaje nowy wpis, jeśli pubkey-hex ma pełną długość i nie znajduje się obecnie w ACL. Aktualizuje wpis, dopasowując prefiks pubkey. Bit uprawnień zależy od roli firmware, ale dolne 2 bity to: 0 (Gość), 1 (tylko odczyt), 2 (odczyt i zapis), 3 (administrator).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Pobiera typ mostka: brak, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Rozpoczyna się logowanie pakietów do systemu plików.';

  @override
  String get repeater_cliHelpLogStop =>
      'Zatrzymuje logowanie pakietów do systemu plików.';

  @override
  String get repeater_cliHelpLogErase =>
      'Usuwa logi pakietów z systemu plików.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Wyświetla listę innych węzłów przekaźnikowych usłyszanych przez rozgłoszenia zero-hop. Każda linia to: id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Usuwa pierwszy pasujący wpis (z prefiksem pubkey (hex)) z listy sąsiadów.';

  @override
  String get repeater_cliHelpRegion =>
      '(tylko port szeregowy) Wyświetla wszystkie zdefiniowane regiony i aktualne uprawnienia flood.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'UWAGA: to jest specjalne wywołanie wielokomendowe. Każda następna komenda jest nazwą regionu (wcięta spacjami, aby wskazywać hierarchię nadrzędną, z minimum jedną spacją). Zakończona wysłaniem pustej linii/komendy.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Wyszukuje region o podanej nazwie prefiksu (lub \"\" dla zakresu globalnego). Odpowiada \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Dodaje lub aktualizuje definicję regionu z podaną nazwą.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Usuwa definicję regionu o podanej nazwie. (musi się dokładnie zgadzać i nie może mieć podregionów).';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Ustawia uprawnienia \'F\' (flood) dla podanego regionu. (\'\' dla zakresu globalnego/starszego)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Usuwa uprawnienie \'F\' (flood) dla podanej strefy. (ZALECANE: na tym etapie NIE zaleca się używania tego na globalnym/starszym zakresie!!).';

  @override
  String get repeater_cliHelpRegionHome =>
      'Odpowiada z aktualnej \'home\' region. (Uwaga: nie zostało jeszcze zastosowane, zarezerwowane na przyszłość).';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Ustawia region \'domowe\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Zapisuje listę/mapę regionów do pamięci.';

  @override
  String get repeater_cliHelpGps =>
      'Wyświetla status GPS. Jeśli GPS jest wyłączony, odpowiada tylko \"off\", jeśli jest włączony, odpowiada z \"on\", \"status\", \"fix\", liczbą satelitów.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Włącza/wyłącza nawigację GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synchronizuje czas węzła z zegarem GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Ustawia pozycję węzła na współrzędne GPS i zapisuje preferencje.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Udostępnia konfigurację rozgłoszeń lokalizacji węzła:\n- brak: nie uwzględniaj lokalizacji w rozgłoszeniach\n- udostępnia: udostępnia lokalizację GPS (z SensorManager)\n- ustawienia: rozgłaszaj lokalizację przechowywaną w ustawieniach';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Ustawia konfigurację rozgłoszeń lokalizacji.';

  @override
  String get repeater_commandsListTitle => 'Lista poleceń';

  @override
  String get repeater_commandsListNote =>
      'UWAGA: dla różnych poleceń \"set ...\" istnieje również polecenie \"get ...\".';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid =>
      'Nieprawidłowa częstotliwość (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 do 30 dBm';

  @override
  String get repeater_recvErrors => 'Błędy Odbioru';

  @override
  String get room_postsStored => 'Posty';

  @override
  String get room_postsPushed => 'Wysłane Posty';

  @override
  String get repeater_cliRegionLoadActive =>
      'Tryb wczytywania regionów: wysyłaj po jednej nazwie regionu w linii, wcięte spacjami pod regionem nadrzędnym (dodaj F po nazwie, aby zezwolić na flood). Linie nie otrzymują odpowiedzi. Wyślij pustą linię, aby zakończyć, a następnie \"region save\", aby zachować wynik.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Linia regionu lub pusta, aby zakończyć';

  @override
  String get repeater_cliRegionLoadEnd => '(koniec wczytywania regionów)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definiuje łańcuch regionów w jednej komendzie: każda nazwa jest dodawana pod poprzednią; \"name,parent\" dodaje nazwę, a następnie kontynuuje pod podanym regionem nadrzędnym. Odpowiada listą regionów.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Ustawia maksymalną liczbę skoków przy przekazywaniu pakietów flood bez przypisanego regionu (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Ustawia maksymalną liczbę skoków przy przekazywaniu rozgłoszeń flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Pokazuje maksymalną liczbę skoków dla pakietów flood bez przypisanego regionu.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Pokazuje maksymalną liczbę skoków dla rozgłoszeń flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Przełącza wzmocnienie RX (LNA) modułu front-end LoRa. Płytki bez tej funkcji odpowiadają \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Przełącza wzmocnienie TX (PA) modułu front-end LoRa. Płytki bez tej funkcji odpowiadają \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Pokazuje, czy wzmocnienie RX modułu front-end LoRa jest włączone.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Pokazuje, czy wzmocnienie TX modułu front-end LoRa jest włączone.';

  @override
  String get repeater_bridgeNote =>
      'Dostępne tylko w firmware zbudowanym z mostkiem (RS232 lub ESP-NOW).';

  @override
  String get repeater_general => 'Ogólne';

  @override
  String get repeater_settingsCategory => 'Ustawienia';

  @override
  String get repeater_bridge => 'Most';

  @override
  String get repeater_logging => 'Rejestrowanie';

  @override
  String get repeater_neighborsRepeaterOnly => 'Sąsiedzi (tylko przekaźnik)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Zarządzanie Regionem (tylko Przekaźnik)';

  @override
  String get repeater_regionNote =>
      'Wprowadzono komendy regionalne w celu zarządzania definicjami i uprawnieniami regionów.';

  @override
  String get repeater_gpsManagement => 'Zarządzanie GPS';

  @override
  String get repeater_gpsNote =>
      'Polecenie GPS zostało wprowadzone w celu zarządzania tematami związanymi z lokalizacją.';

  @override
  String get repeater_getCategory => 'Uzyskaj wartości';

  @override
  String get repeater_powerMgmt => 'Zarządzanie energią';

  @override
  String get repeater_sensors => 'Czujniki';

  @override
  String get repeater_cliHelpPowerOff =>
      'Wyłącza urządzenie. (oczekiwanie na brak reakcji)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Przywraca zegar do znanego punktu odniesienia i resetuje urządzenie.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Wysyła rozgłoszenie, które dociera bezpośrednio do sąsiadów (bez pośrednictwa).';

  @override
  String get repeater_cliHelpStartOta =>
      'Rozpoczyna aktualizację oprogramowania przez sieć (bezpośrednio z urządzenia).';

  @override
  String get repeater_cliHelpTime =>
      'Ustawia zegar urządzenia na określone sekundy od epoki Unix. Zegar nie może się cofać.';

  @override
  String get repeater_cliHelpBoard =>
      'Wyświetla informacje o producencie płyty głównej / identyfikator sprzętu.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Wysyła żądanie wykrywania sąsiednich węzłów. (Działa tylko w urządzeniu powielającym sygnał)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Pokazuje, czy tryb oszczędzania energii jest włączony, czy wyłączony.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Umożliwia lub wyłącza tryb oszczędzania energii (jeśli jest obsługiwany).';

  @override
  String get repeater_cliHelpErase =>
      '(Dla urządzeń) Formatuje system plików urządzenia. Usuwa wszystkie ustawienia i kontakty.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Ustawia maksymalny dopuszczalny cykl przesyłania w procentach (1-100). Automatycznie dostosowuje współczynnik czasu przesyłania.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Dla urządzeń) Zastępuje klucz prywatny identyfikujący urządzenie. Wymagana jest ponowna uruchomienie urządzenia, aby zastosować zmianę. Generuje nowy klucz publiczny.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(tylko SX126x) Włącza wzmocniony sygnał RX, co poprawia czułość przy wyższym poborze prądu.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Określa ciąg znaków zawierający dane kontaktowe właściciela, który znajduje się w ogłoszeniach. Użyj \'|\' jako separatora wierszy.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Ustawia tryb haszowania ścieżki. 0 = stary, 1 = standardowy, 2 = restrykcyjny. Wpływa na sposób dopasowywania ścieżek routingu.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Ustawia czułość detekcji pętli routingu: wyłączona, minimalna, umiarkowana lub rygorystyczna.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Dla urządzeń szeregowych) Szybko ustawia tylko częstotliwość. Wymagana ponowna uruchomienie. Zaleca się użycie opcji \"ustawienie radia\" w celu ustawienia wszystkich parametrów radia.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Tylko most ESPNow) Ustawia kanał WiFi (od 1 do 14), który jest wykorzystywany przez most.';

  @override
  String get repeater_cliHelpGetName =>
      'Wyświetla nazwę skonfigurowanego węzła.';

  @override
  String get repeater_cliHelpGetRole =>
      'Pokazuje rolę oprogramowania (np. repeater, serwer dla pokoju).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Wyświetla publiczny klucz urządzenia.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Tylko dla serialu) Wyświetla prywatny klucz urządzenia. Traktuj go jako poufny.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Pokazuje, czy funkcja przekierowywania pakietów (funkcja repeatera) jest włączona lub wyłączona.';

  @override
  String get repeater_cliHelpGetTx => 'Pokazuje aktualną moc transmisji w dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Pokazuje skonfigurowaną częstotliwość radiową w MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Wyświetla pełne parametry radia: częstotliwość, szerokość pasma, współczynnik modulacji, stopień kodowania.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(tylko SX126x) Wyświetla stan wzmocnienia sygnału RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Pokazuje aktualny współczynnik czasu emisji.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Pokazuje aktualny dopuszczalny cykl pracy w procentach.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Pokazuje próg zakłóceń kanału w dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Pokazuje interwał resetowania AGC w sekundach.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Pokazuje, czy tryb podwójnego potwierdzania jest włączony (1) czy wyłączony (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Pokazuje, czy dostęp dla gości jest ograniczony do odczytu tylko.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Pokazuje interwał lokalnego rozgłoszenia w minutach.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Pokazuje interwał rozgłoszenia flood w godzinach.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Wyświetla ustawione hasło dla gościa.';

  @override
  String get repeater_cliHelpGetLat =>
      'Pokazuje ustawioną szerokość geograficzną.';

  @override
  String get repeater_cliHelpGetLon =>
      'Pokazuje ustawioną długość geograficzną.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Pokazuje bazową wartość opóźnienia RX.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Pokazuje współczynnik opóźnienia transmisji w trybie flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Pokazuje współczynnik opóźnienia w trybie bezpośrednim.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Pokazuje maksymalną liczbę skoków flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Wyświetla ciąg znaków zawierający dane kontaktowe właściciela.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Pokazuje tryb haszujący ścieżkę (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Pokazuje czułość detekcji pętli.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Tylko dla seriali) Wyświetla wpisy kontroli dostępu w repeaterze.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Pokazuje, czy most jest włączony.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Pokazuje opóźnienie mostu w milisekundach.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Pokazuje, czy most odbiera pakiety RX lub TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Tylko interfejs RS232) Wyświetla prędkość transmisji na interfejsie RS232.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Tylko moduł ESPNow) Wyświetla kanał WiFi modułu.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Tylko most ESPNow) Wyświetla sekret udostępniony przez most.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(tylko dla NRF52) Wyświetla wersję bootloadera.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Pokazuje wzmacniacz ADC (skalowanie napięcia baterii).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Informuje, czy rada nadzorcza posiada wsparcie w zakresie zarządzania energią.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Pokazuje aktualne źródło zasilania: zewnętrzne lub bateryjne.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Pokazuje najnowsze przyczyny resetowania i wyłączania.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Pokazuje napięcie baterii podczas uruchamiania systemu w milivoltach (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Odczytuje ustawienie czujnika zdefiniowane za pomocą klawisza.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Tworzy niestandardowe ustawienia dla czujnika.';

  @override
  String get repeater_cliHelpSensorList =>
      'Wyświetla wszystkie ustawienia dla niestandardowych czujników, podzielone na strony, z opcjonalnym indeksem początkowym.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Pokazuje aktualny domyślny zakres regionu.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Ustawia domyślny zakres regionu. Użyj wartości \"<null>\", aby go zresetować.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Wymienia regiony, w których dozwolony jest ruch flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Wymienia regiony, w których ruch flood jest zabroniony.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Tylko dla serialu) Prezentuje statystyki na poziomie pakietów.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Tylko serial) Prezentuje statystyki dotyczące nadawania radiowego.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Tylko wersja serialowa) Wyświetla podstawowe statystyki o oprogramowaniu.';

  @override
  String get telemetry_receivedData => 'Odebrane dane telemetrii';

  @override
  String get telemetry_requestTimeout =>
      'Przekroczono czas oczekiwania na telemetrię.';

  @override
  String get telemetry_noData => 'Brak dostępnych danych telemetrycznych.';

  @override
  String get telemetryProfile_title => 'Etykiety telemetrii';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Etykiety: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Firmware: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'Jeszcze nie odczytano wersji firmware. Odczyt następuje po zalogowaniu jako administrator.';

  @override
  String get telemetryProfile_automatic => 'Automatycznie';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Pasuje do tego firmware: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Żaden profil nie pasuje do tego firmware';

  @override
  String get telemetryProfile_none => 'Brak';

  @override
  String get telemetryProfile_noneSubtitle => 'Zwykłe etykiety kanałów';

  @override
  String get telemetryProfile_empty =>
      'Brak profili etykiet: Otwórz plik lub Wklej JSON';

  @override
  String get telemetryProfile_importFile => 'Otwórz plik';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Nie można zaimportować: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Zapisz plik';

  @override
  String telemetryProfile_saved(String file) {
    return 'Zapisano $file';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Nie można zapisać: $error';
  }

  @override
  String get telemetryProfile_import => 'Wklej JSON';

  @override
  String get telemetryProfile_importHint =>
      'Wklej profil etykiet telemetrii (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return 'Zaimportowano $name';
  }

  @override
  String get telemetryProfile_export => 'Kopiuj JSON';

  @override
  String telemetryProfile_exported(String name) {
    return 'Skopiowano $name jako JSON';
  }

  @override
  String get telemetryProfile_importedTag => 'Zaimportowany';

  @override
  String get telemetryProfile_remove => 'Usuń zaimportowany profil';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (czujnik wysłał $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanał $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Bateria';

  @override
  String get telemetry_voltageLabel => 'Napięcie';

  @override
  String get telemetry_mcuTemperatureLabel => 'Temperatura MCU';

  @override
  String get telemetry_temperatureLabel => 'Temperatura';

  @override
  String get telemetry_currentLabel => 'Prąd';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / $volts W';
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
  String get telemetry_digitalInputLabel => 'Wejście cyfrowe';

  @override
  String get telemetry_digitalOutputLabel => 'Wyjście cyfrowe';

  @override
  String get telemetry_analogInputLabel => 'Wejście analogowe';

  @override
  String get telemetry_analogOutputLabel => 'Wyjście analogowe';

  @override
  String get telemetry_genericLabel => 'Czujnik ogólny';

  @override
  String get telemetry_luminosityLabel => 'Jasność';

  @override
  String get telemetry_presenceLabel => 'Obecność';

  @override
  String get telemetry_humidityLabel => 'Wilgotność';

  @override
  String get telemetry_accelerometerLabel => 'Akcelerometr';

  @override
  String get telemetry_pressureLabel => 'Ciśnienie';

  @override
  String get telemetry_altitudeLabel => 'Wysokość';

  @override
  String get telemetry_frequencyLabel => 'Częstotliwość';

  @override
  String get telemetry_percentageLabel => 'Procent';

  @override
  String get telemetry_concentrationLabel => 'Stężenie';

  @override
  String get telemetry_powerLabel => 'Moc';

  @override
  String get telemetry_distanceLabel => 'Odległość';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Kierunek';

  @override
  String get telemetry_timeLabel => 'Czas';

  @override
  String get telemetry_gyrometerLabel => 'Żyrometr';

  @override
  String get telemetry_colourLabel => 'Kolor';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Przełącznik';

  @override
  String get telemetry_polylineLabel => 'Polilinia';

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
  String get telemetry_error => 'Nie udało się pobrać danych';

  @override
  String get neighbors_receivedData => 'Otrzymano dane sąsiedztwa';

  @override
  String get neighbors_requestTimedOut =>
      'Sąsiedzi proszą o wyłączenie timingu.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Błąd podczas ładowania sąsiadów: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Sąsiedzi przekaźników';

  @override
  String get neighbors_noData => 'Brak danych dotyczących sąsiadów.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Nieznana $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Usłyszano: $time temu';
  }

  @override
  String get neighbors_tabList => 'Lista';

  @override
  String get neighbors_tabMap => 'Mapa';

  @override
  String get neighbors_discoverTooltip => 'Wyślij żądanie wykrywania';

  @override
  String get neighbors_discoverySent =>
      'Żądanie wykrywania wysłane do repeatera.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Wykrywanie nie powiodło się: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Usuń wszystkich sąsiadów';

  @override
  String get neighbors_eraseConfirm =>
      'Spowoduje to usunięcie wszystkich sąsiadów z repeatera. Pojawią się ponownie, gdy zostaną odebrane adverty.';

  @override
  String get neighbors_erased => 'Usunięto wszystkich sąsiadów.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Nie udało się usunąć sąsiadów: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return 'Pobrano $fetched z $total';
  }

  @override
  String get neighbors_retryRemaining => 'Ponów dla pozostałych';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Żaden sąsiad nie ma lokalizacji do pokazania na mapie.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return 'Ukryto sąsiadów bez lokalizacji: $count.';
  }

  @override
  String get channelPath_title => 'Ścieżka pakietu';

  @override
  String get channelPath_viewMap => 'Wyświetl mapę';

  @override
  String get channelPath_otherObservedPaths => 'Inne zaobserwowane ścieżki';

  @override
  String get channelPath_repeaterHops => 'Skoki przekaźników';

  @override
  String get channelPath_noHopDetails =>
      'Szczegóły dotyczące tego pakietu nie zostały podane.';

  @override
  String get channelPath_tooLongForRoute =>
      'Ta wiadomość była zbyt długa, aby radio mogło przekazać jej ścieżkę.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Wczytywanie lokalizacji repeaterów z mapy online...';

  @override
  String get channelPath_messageDetails => 'Szczegóły wiadomości';

  @override
  String get channelPath_senderLabel => 'Nadawca';

  @override
  String get channelPath_timeLabel => 'Czas';

  @override
  String get channelPath_repeatsLabel => 'Powtórzenia';

  @override
  String channelPath_pathLabel(int index) {
    return 'Ścieżka $index';
  }

  @override
  String get channelPath_observedLabel => 'Obserwowane';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Obserwowana ścieżka $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Brak danych lokalizacyjnych';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Nieznane';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Bezpośrednio';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 z $total skoków';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed z $total skoków';
  }

  @override
  String get channelPath_mapTitle => 'Mapa ścieżek';

  @override
  String get channelPath_noRepeaterLocations =>
      'Brak dostępnych lokalizacji przekaźników dla tej ścieżki.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Ścieżka $index (Główna)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Ścieżka';

  @override
  String get channelPath_observedPathHeader => 'Obserwowana ścieżka';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Brak dostępnych szczegółów hopa dla tego pakietu.';

  @override
  String get channelPath_unknownRepeater => 'Nieznany Przekaźnik';

  @override
  String get community_title => 'Społeczność';

  @override
  String get community_create => 'Utwórz Społeczność';

  @override
  String get community_createDesc =>
      'Utwórz nową społeczność i udostępnij za pomocą kodu QR.';

  @override
  String get community_join => 'Dołącz';

  @override
  String get community_joinTitle => 'Dołącz do społeczności';

  @override
  String community_joinConfirmation(String name) {
    return 'Czy chcesz dołączyć do społeczności \"$name\"?';
  }

  @override
  String get community_scanQr => 'Skanuj QR kod społeczności';

  @override
  String get community_scanInstructions =>
      'Skieruj kamerę w kierunku kodu QR społeczności.';

  @override
  String get community_showQr => 'Pokaż kod QR';

  @override
  String get community_publicChannel => 'Społeczność Publiczna';

  @override
  String get community_hashtagChannel => 'Hashtag Społeczności';

  @override
  String get community_name => 'Nazwa Społeczności';

  @override
  String get community_enterName => 'Wprowadź nazwę społeczności';

  @override
  String community_created(String name) {
    return 'Społeczność \"$name\" została utworzona';
  }

  @override
  String community_joined(String name) {
    return 'Dołączył do społeczności \"$name\"';
  }

  @override
  String get community_qrTitle => 'Dziel się Społecznością';

  @override
  String community_qrInstructions(String name) {
    return 'Skanuj ten kod QR, aby dołączyć $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Kanały hashtagowe społeczności są dostępne tylko dla członków społeczności';

  @override
  String get community_invalidQrCode => 'Nieprawidłowy kod QR społeczności.';

  @override
  String get community_alreadyMember => 'Już jesteś członkiem.';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Jesteś już członkiem \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Dodaj Kanał Publiczny Społeczności';

  @override
  String get community_addPublicChannelHint =>
      'Automatycznie dodaj kanał publiczny dla tej społeczności.';

  @override
  String get community_noCommunities =>
      'Nie dołączono jeszcze żadnych społeczności.';

  @override
  String get community_scanOrCreate =>
      'Skanuj kod QR lub utwórz społeczność, aby zacząć.';

  @override
  String get community_manageCommunities => 'Zarządzaj Grupami';

  @override
  String get community_delete => 'Opuszczenie Społeczności';

  @override
  String community_deleteConfirm(String name) {
    return 'Opuścić \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Spowoduje to również usunięcie $count kanału/kanałów i ich wiadomości.';
  }

  @override
  String community_deleted(String name) {
    return 'Opuszczono społeczność \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Zregeneruj sekret';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Regeneruj tajny klucz dla \"$name\"? Wszyscy członkowie będą musieli zeskanować nowy kod QR, aby kontynuować komunikację.';
  }

  @override
  String get community_regenerate => 'Zregeneruj';

  @override
  String community_secretRegenerated(String name) {
    return 'Hasło ponownie wygenerowane dla \"$name\"';
  }

  @override
  String get community_updateSecret => 'Zaktualizuj tajny klucz';

  @override
  String community_secretUpdated(String name) {
    return 'Hasło zaktualizowane dla \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Skanuj nowy kod QR, aby zaktualizować sekret dla \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Dodaj hashtag społeczności';

  @override
  String get community_addHashtagChannelDesc =>
      'Dodaj kanał z hashtagiem dla tej społeczności';

  @override
  String get community_selectCommunity => 'Wybierz społeczność';

  @override
  String get community_regularHashtag => 'Hashtag regular';

  @override
  String get community_regularHashtagDesc =>
      'Publiczny hashtag (każdy może dołączyć)';

  @override
  String get community_communityHashtag => 'Hashtag Społeczności';

  @override
  String get community_communityHashtagDesc =>
      'Dostępne tylko dla członków społeczności';

  @override
  String community_forCommunity(String name) {
    return 'Dla $name';
  }

  @override
  String get listFilter_tooltip => 'Filtruj i sortuj';

  @override
  String get listFilter_sortBy => 'Sortuj po';

  @override
  String get listFilter_latestMessages => 'Najnowsze wiadomości';

  @override
  String get listFilter_heardRecently => 'Słyszano niedawno';

  @override
  String get listFilter_az => 'Od A do Z';

  @override
  String get listFilter_filters => 'Filtry';

  @override
  String get listFilter_all => 'Wszystko';

  @override
  String get listFilter_favorites => 'Ulubione';

  @override
  String get listFilter_addToFavorites => 'Dodaj do ulubionych';

  @override
  String get listFilter_removeFromFavorites => 'Usuń z ulubionych';

  @override
  String get listFilter_users => 'Użytkownicy';

  @override
  String get listFilter_repeaters => 'Przekaźniki';

  @override
  String get listFilter_roomServers => 'Serwery pokoju';

  @override
  String get listFilter_unreadOnly => 'Tylko nieprzeczytane';

  @override
  String get listFilter_newGroup => 'Nowa grupa';

  @override
  String get pathTrace_you => 'Ty';

  @override
  String get pathTrace_failed => 'Śledzenie ścieżki nie powiodło się.';

  @override
  String get pathTrace_notAvailable => 'Ścieżka śledzenia niedostępna.';

  @override
  String get pathTrace_refreshTooltip => 'Odśwież ścieżkę.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Jeden lub więcej skoków nie ma określonej lokalizacji!';

  @override
  String get pathTrace_clearTooltip => 'Wyczyść ścieżkę';

  @override
  String get losSelectStartEnd => 'Wybierz węzły początkowe i końcowe dla LOS.';

  @override
  String losRunFailed(String error) {
    return 'Sprawdzenie pola widzenia nie powiodło się: $error';
  }

  @override
  String get losClearAllPoints => 'Wyczyść wszystkie punkty';

  @override
  String get losRunToViewElevationProfile =>
      'Uruchom LOS, aby wyświetlić profil wysokości';

  @override
  String get losMenuTitle => 'Menu LOS';

  @override
  String get losMenuSubtitle =>
      'Stuknij węzły lub naciśnij i przytrzymaj mapę, aby uzyskać niestandardowe punkty';

  @override
  String get losShowDisplayNodes => 'Pokaż węzły wyświetlające';

  @override
  String get losCustomPoints => 'Punkty niestandardowe';

  @override
  String losCustomPointLabel(int index) {
    return 'Niestandardowe $index';
  }

  @override
  String get losPointA => 'Punkt A';

  @override
  String get losPointB => 'Punkt B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antena A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antena B: $value $unit';
  }

  @override
  String get losRun => 'Uruchom LOS-a';

  @override
  String get losNoElevationData => 'Brak danych o wysokości';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, czysty LOS, minimalny prześwit $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, zablokowane przez $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: sprawdzam...';

  @override
  String get losStatusNoData => 'LOS: brak danych';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total jasne, $blocked zablokowane, $unknown nieznane';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Dane dotyczące wysokości są niedostępne dla jednej lub większej liczby próbek.';

  @override
  String get losErrorInvalidInput =>
      'Nieprawidłowe dane punktów/wysokości do obliczenia LOS.';

  @override
  String get losRenameCustomPoint => 'Zmień nazwę punktu niestandardowego';

  @override
  String get losPointName => 'Nazwa punktu';

  @override
  String get losShowPanelTooltip => 'Pokaż panel LOS';

  @override
  String get losHidePanelTooltip => 'Ukryj panel LOS';

  @override
  String get losElevationAttribution =>
      'Dane dotyczące wysokości: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Horyzont radiowy';

  @override
  String get losLegendLosBeam => 'Linia widoczności';

  @override
  String get losLegendTerrain => 'Teren';

  @override
  String get losBlockedSpotsTitle => 'Zablokowane miejsca';

  @override
  String get losBlockedSpotsHint =>
      'Kliknij zablokowane miejsce, aby je zaznaczyć na mapie.';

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
  String get losSelectedObstructionTitle => 'Wybór przeszkody';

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
  String get losFrequencyLabel => 'Częstotliwość';

  @override
  String get losFrequencyInfoTooltip => 'Zobacz szczegóły obliczenia';

  @override
  String get losFrequencyDialogTitle => 'Obliczanie horyzontu radiowego';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Zaczynając od k=$baselineK przy $baselineFreq MHz, obliczenia korygują współczynnik k dla bieżącego pasma $frequencyMHz MHz, które definiuje zakrzywiony limit horyzontu radiowego.';
  }

  @override
  String get contacts_pathTrace => 'Śledzenie Ścieżek';

  @override
  String get contacts_ping => 'Pingować';

  @override
  String get contacts_repeaterPathTrace => 'Śledzenie ścieżki do przekaźnika';

  @override
  String get contacts_repeaterPing => 'Ping przekaźnika';

  @override
  String get contacts_roomPathTrace =>
      'Śledzenie ścieżki do serwera pokojowego';

  @override
  String get contacts_roomPing => 'Pinguj serwer pokoju';

  @override
  String get contacts_chatTraceRoute => 'Śledź trasę promienia';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Śledź trasę do $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Schowek jest pusty.';

  @override
  String get contacts_clipboardReadFailed =>
      'Nie można odczytać schowka. Zezwól na dostęp do schowka w przeglądarce i spróbuj ponownie.';

  @override
  String get contacts_invalidAdvertFormat => 'Nieprawidłowe dane kontaktowe';

  @override
  String get contacts_contactImported => 'Kontakt został zaimportowany.';

  @override
  String get contacts_contactImportFailed =>
      'Kontakt nie został zaimportowany.';

  @override
  String get discoveredContacts_export => 'Eksportuj odkryte kontakty';

  @override
  String get discoveredContacts_import => 'Importuj odkryte kontakty';

  @override
  String discoveredContacts_exported(String path) {
    return 'Wyeksportowano odkryte kontakty do $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Nie udało się wyeksportować odkrytych kontaktów: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Zaimportowano $count odkrytych kontaktów.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Nie znaleziono kontaktów w pliku importu.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Zaimportowano: $imported, pominięto już znane: $skipped, nieczytelne wpisy: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Ten plik nie jest eksportem odkrytych kontaktów.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Plik importu jest zbyt duży (maksymalnie $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Nie udało się zaimportować odkrytych kontaktów: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Rozgłoszenie zero-hop';

  @override
  String get contacts_floodAdvert => 'Rozgłoszenie flood';

  @override
  String get contacts_copyAdvertToClipboard => 'Kopiuj rozgłoszenie do schowka';

  @override
  String get contacts_addContactFromClipboard => 'Dodaj kontakt z schowka';

  @override
  String get contacts_scanQrCode => 'Skanuj kod QR';

  @override
  String get contacts_scanQrInstructions =>
      'Skieruj kamerę na kod QR kontaktu MeshCore';

  @override
  String get contacts_qrFromGallery => 'Skanuj kod QR z galerii';

  @override
  String get contacts_noQrCodeFound =>
      'Nie znaleziono kodu QR na wybranym obrazie.';

  @override
  String get contacts_qrGalleryFailed => 'Nie udało się otworzyć galerii.';

  @override
  String get contacts_ShareContact => 'Kopiuj kontakt do schowka';

  @override
  String get contacts_ShareContactZeroHop =>
      'Udostępnij kontakt przez rozgłoszenie';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Wysłano kontakt przez rozgłoszenie.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Nie udało się wysłać kontaktu.';

  @override
  String get contacts_contactAdvertCopied =>
      'Rozgłoszenie skopiowano do schowka.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopiowanie rozgłoszenia do schowka nie powiodło się.';

  @override
  String get notification_activityTitle => 'Aktywność MeshCore';

  @override
  String get notification_lowBatteryTitle => 'Niski poziom baterii';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Bateria urządzenia $deviceName ma $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'wiadomości',
      many: 'wiadomości',
      few: 'wiadomości',
      one: 'wiadomość',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'wiadomości kanału',
      many: 'wiadomości kanału',
      few: 'wiadomości kanału',
      one: 'wiadomość kanału',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nowych węzłów',
      many: 'nowych węzłów',
      few: 'nowe węzły',
      one: 'nowy węzeł',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nowy $contactType wykryty';
  }

  @override
  String get notification_receivedNewMessage => 'Otrzymano nową wiadomość';

  @override
  String get notification_sharedLocation => 'Udostępnił(a) lokalizację';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Udostępnił(a) lokalizację: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Zareagował(a) $emoji';
  }

  @override
  String get notification_sentGif => 'Wysłał(a) GIF';

  @override
  String get notification_sentImage => 'Wysłał(a) obraz';

  @override
  String get notification_actionReply => 'Odpowiedz';

  @override
  String get notification_actionMarkRead => 'Oznacz jako przeczytane';

  @override
  String get notification_actionMuteChannel => 'Wycisz kanał';

  @override
  String get notification_replyHint => 'Wiadomość';

  @override
  String get notification_you => 'Ty';

  @override
  String get notification_replyFailedTitle => 'Odpowiedź nie została wysłana';

  @override
  String get notification_replyNotConnected =>
      'Brak połączenia z radiem. Połącz się ponownie w MeshCore Open i wyślij odpowiedź jeszcze raz.';

  @override
  String get notification_replyTooLong =>
      'Twoja odpowiedź jest za długa, aby wysłać ją z powiadomienia. Wyślij ją zamiast tego z MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Tej rozmowy nie ma już na podłączonym radiu.';

  @override
  String get notification_replySendFailed =>
      'Twoja odpowiedź mogła nie zostać wysłana. Sprawdź w MeshCore Open i spróbuj ponownie.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open nie jest uruchomiony. Otwórz go i wyślij odpowiedź jeszcze raz.';

  @override
  String get export_messagesTitle => 'Wiadomości';

  @override
  String get export_messagesDescription =>
      'Wiadomości dodane do zakładek, zapisane jako plik Markdown.';

  @override
  String get export_locationsTitle => 'Lokalizacje kontaktów';

  @override
  String get export_locationsDescription =>
      'Kontakty ze znaną lokalizacją, zapisane jako plik GPX dla aplikacji z mapami.';

  @override
  String get settings_exportBookmarks => 'Zakładki';

  @override
  String get settings_exportBookmarksSuccess => 'Wyeksportowano zakładki.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Brak zakładek do wyeksportowania.';

  @override
  String get settings_gpxExportRepeaters => 'Przekaźniki i pokoje';

  @override
  String get settings_gpxExportContacts => 'Użytkownicy / Companiony';

  @override
  String get settings_gpxExportAll => 'Wszystkie kontakty';

  @override
  String get settings_gpxExportSuccess => 'Pomyślnie wyeksportowano plik GPX.';

  @override
  String get settings_gpxExportNoContacts =>
      'Brak kontaktów do wyeksportowania.';

  @override
  String get settings_gpxExportError => 'Wystąpił błąd podczas eksportowania.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Lokalizacje przekaźników i roomserverów';

  @override
  String get settings_gpxExportChat => 'Lokalizacje towarzyszy';

  @override
  String get settings_gpxExportAllContacts => 'Wszystkie lokalizacje kontaktów';

  @override
  String get settings_gpxExportShareText =>
      'Dane mapy wyeksportowane z meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'Eksport danych mapy GPX meshcore-open';

  @override
  String get snrIndicator_lastSeen => 'Ostatnio widziany';

  @override
  String get snrIndicator_unknownRepeater => 'Nieznany przekaźnik';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Tego przekaźnika nie ma jeszcze w Twoich kontaktach. Jego nazwa, lokalizacja i opcje pojawią się, gdy radio odbierze jego rozgłoszenie.';

  @override
  String get contactsSettings_title => 'Ustawienia kontaktów';

  @override
  String get contactsSettings_autoAddTitle =>
      'Automatyczne dodawanie kontaktów';

  @override
  String get contactsSettings_autoAddDescription =>
      'Nowo usłyszane węzły tych typów zostaną dodane do kontaktów radia. Pozostałe możesz dodać później z ekranu „Odkryte Kontakty”.';

  @override
  String get contactsSettings_otherTitle => 'Limity listy kontaktów';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Użytkownicy';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Przekaźniki';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Serwery pokoju';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Czujniki';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Nadpisuj najstarsze';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Gdy lista kontaktów w radiu jest pełna, najstarszy kontakt spoza ulubionych zostanie zastąpiony.';

  @override
  String get contactsSettings_hopLimit => 'Limit skoków';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (tylko bezpośrednio)',
      zero: 'Bez limitu',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'Radio automatycznie dodaje tylko kontakty z mniejszą liczbą skoków niż ta wartość. Lista „Odkryte Kontakty” nadal zapisuje wszystkie.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Ogranicz odkryte kontakty';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Aplikacja ogranicza listę „Odkryte Kontakty” do $limit pozycji. Po osiągnięciu limitu starsze kontakty są usuwane. Wyłącz, aby znieść limit.';
  }

  @override
  String get discoveredContacts_Title => 'Odkryte Kontakty';

  @override
  String get discoveredContacts_noMatching => 'Brak pasujących kontaktów';

  @override
  String get discoveredContacts_searchHint => 'Wyszukaj odkryte kontakty';

  @override
  String get discoveredContacts_contactAdded => 'Kontakt dodany';

  @override
  String get discoveredContacts_addContact => 'Dodaj kontakt';

  @override
  String get discoveredContacts_copyContact => 'Kopiuj kontakt do schowka';

  @override
  String get discoveredContacts_deleteContact => 'Usuń kontakt';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Usuń wszystkie odkryte kontakty';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Czy na pewno chcesz usunąć wszystkie znalezione kontakty?';

  @override
  String get discoveredContacts_scan => 'Skanuj pobliskie węzły';

  @override
  String get discoveredContacts_scanTitle => 'Pobliskie węzły';

  @override
  String get discoveredContacts_scanExplanation =>
      'Prosi węzły w bezpośrednim zasięgu radia o zgłoszenie się. Odpowiadają przekaźniki i czujniki. Serwery pokoi i companiony zwykle nie.';

  @override
  String get discoveredContacts_scanning => 'Skanowanie…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Znaleziono $count węzła',
      many: 'Znaleziono $count węzłów',
      few: 'Znaleziono $count węzły',
      one: 'Znaleziono 1 węzeł',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Żaden węzeł nie odpowiedział. Przekaźniki ograniczają częstotliwość odpowiedzi, więc spróbuj ponownie za minutę.';

  @override
  String get discoveredContacts_scanAgain => 'Skanuj ponownie';

  @override
  String get discoveredContacts_scanFailed =>
      'Nie udało się wysłać żądania skanowania.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Sygnał $snr dB · usłyszeli nas z $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Już w kontaktach';

  @override
  String get discoveredContacts_scanNameLater =>
      'Nazwa pojawi się po następnym ogłoszeniu';

  @override
  String get chat_sendCooldown =>
      'Prosimy o chwilowe oczekiwanie przed ponownym wysłaniem.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Przejdź do najstarszego nieodczytanej wiadomości';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Przy otwieraniu czatu z nieodczytanymi wiadomościami, przewijaj, aby przejść do pierwszej nieodczytanej wiadomości, zamiast do najnowszej.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Automatycznie pobieraj ustawienia przekaźnika';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Żądaj wszystkich ustawień po otwarciu ustawień przekaźnika. Każde z nich to osobne żądanie przez LoRa, więc jest to wolne i zużywa czas antenowy. Gdy wyłączone, dotknij Odśwież wszystko lub odśwież poszczególne sekcje.';

  @override
  String get appSettings_languageHu => 'Węgierski';

  @override
  String get appSettings_languageJa => 'Japoński';

  @override
  String get appSettings_languageKo => 'Koreański';

  @override
  String get radioStats_tooltip => 'Statystyki dotyczące radia i siatki';

  @override
  String get radioStats_screenTitle => 'Statystyki radiowe';

  @override
  String get radioStats_sectionSignal => 'Sygnał';

  @override
  String get radioStats_sectionAirtime => 'Czas w eterze';

  @override
  String get radioStats_firmwareTooOld =>
      'Statystyki radiowe wymagają towarzyszącej oprogramowania w wersji 1.11 lub nowszej.';

  @override
  String get radioStats_waiting => 'Czekam na dane…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Poziom szumów: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Pobieranie danych dotyczących radia…';

  @override
  String get radioStats_settingsTile => 'Statystyki radiowe';

  @override
  String get translation_title => 'Tłumaczenie';

  @override
  String get imageMessages_enableTitle => 'Włącz wiadomości z obrazami';

  @override
  String get imageMessages_enableSubtitle =>
      'Wysyłaj obrazy przez sieć mesh. Wymaga jednorazowego pobrania modelu obrazów.';

  @override
  String get imageMessages_modelSectionTitle => 'Model obrazów';

  @override
  String get imageMessages_downloadModel => 'Pobierz';

  @override
  String get imageMessages_cancelDownload => 'Anuluj';

  @override
  String get imageMessages_removeModel => 'Usuń model';

  @override
  String get imageMessages_modelReady => 'Gotowy';

  @override
  String get imageMessages_modelNotPublished =>
      'Jeszcze nieopublikowany — ta wersja aplikacji nie może go pobrać.';

  @override
  String get imageMessages_downloadFailed =>
      'Nie udało się pobrać modelu obrazów.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Przetwarzaj obrazy automatycznie';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Odtwarzaj każdy obraz zaraz po odebraniu. Za każdym razem zajmuje na sekundę około 2 GB pamięci; zostaw wyłączone, aby odtwarzać dotknięciem.';

  @override
  String get translation_enableTitle => 'Włącz tłumaczenie';

  @override
  String get translation_enableSubtitle =>
      'Tłumaczenie otrzymywanych wiadomości oraz umożliwienie tłumaczenia przed wysłaniem.';

  @override
  String get translation_composerTitle => 'Przekład przed wysłaniem';

  @override
  String get translation_composerSubtitle =>
      'Kontroluje domyślny stan ikony tłumaczenia w edytorze.';

  @override
  String get translation_autoIncomingTitle =>
      'Automatycznie tłumacz wiadomości';

  @override
  String get translation_autoIncomingSubtitle =>
      'Automatycznie tłumaczy wiadomości do powiadomień oraz do czatów lub kanałów.';

  @override
  String get translation_translateMessage => 'Przetłumacz wiadomość';

  @override
  String get translation_targetLanguage => 'Język docelowy';

  @override
  String get translation_useAppLanguage => 'Użyj języka aplikacji';

  @override
  String get translation_downloadedModelLabel => 'Pobudowany model';

  @override
  String get translation_presetModelLabel => 'Wspólny model Hugging Face';

  @override
  String get translation_manualUrlLabel => 'Adres URL do wersji manualnej';

  @override
  String get translation_downloadModel => 'Pobierz model';

  @override
  String get translation_downloading => 'Pobieranie...';

  @override
  String get translation_working => 'Praca...';

  @override
  String get translation_stop => 'Zatrzymaj się';

  @override
  String get translation_mergingChunks =>
      'Scalanie pobranych fragmentów w jeden plik końcowy...';

  @override
  String get translation_downloadedModels => 'Pobrane modele';

  @override
  String get translation_deleteModel => 'Usuń model';

  @override
  String get translation_modelDownloaded => 'Model tłumaczenia został pobrany.';

  @override
  String get translation_downloadStopped => 'Pobieranie zakończone.';

  @override
  String translation_downloadFailed(String error) {
    return 'Nie udało się pobrać: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Najpierw wprowadź adres URL modelu.';

  @override
  String get scanner_linuxPairingShowPin => 'Pokaż PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Ukryj PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'Kod PIN parowania Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Wprowadź kod PIN dla $deviceName (pozostaw puste, jeśli brak).';
  }

  @override
  String get translation_messageTranslation => 'Tłumaczenie wiadomości';

  @override
  String get translation_translateBeforeSending => 'Przekład przed wysłaniem';

  @override
  String get translation_composerEnabledHint =>
      'Komunikaty zostaną przetłumaczone przed wysłaniem.';

  @override
  String get translation_composerDisabledHint =>
      'Wysyłaj wiadomości w oryginalnym, wpisanym formacie.';

  @override
  String translation_translateTo(String language) {
    return 'Tłumacz na $language';
  }

  @override
  String get translation_translationOptions => 'Opcje tłumaczenia';

  @override
  String get translation_systemLanguage => 'Język systemu';

  @override
  String get background_serviceTitle => 'MeshCore działa';

  @override
  String get background_serviceText => 'Utrzymuje połączenie z radiem';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Usunięto $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Nie udało się usunąć: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Nie udało się zaktualizować kanału: $error';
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
  String get contact_typeUnknown => 'Nieznany';

  @override
  String get map_zoomIn => 'Przybliż';

  @override
  String get map_zoomOut => 'Przybliż z powrotem';

  @override
  String get map_centerMap => 'Mapa centrum';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS potwierdzone';

  @override
  String get pathTrace_legendInferred => 'Wywnioskowana pozycja';

  @override
  String get pathMap_viewSingle => 'Pojedyncza';

  @override
  String get pathMap_viewCombined => 'Połączone';

  @override
  String get pathMap_play => 'Odtwórz';

  @override
  String get pathMap_pause => 'Wstrzymaj';

  @override
  String get pathMap_replay => 'Odtwórz ponownie';

  @override
  String get pathMap_stepBack => 'Poprzedni skok';

  @override
  String get pathMap_stepForward => 'Następny skok';

  @override
  String get pathMap_animationOn => 'Pokaż animację pakietu';

  @override
  String get pathMap_animationOff => 'Ukryj animację pakietu';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Skok $current z $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Obserwowane trasy: $count';
  }

  @override
  String get pathMap_primary => 'Główna';

  @override
  String pathMap_alternate(int index) {
    return 'Alt. $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skoku',
      many: '$count skoków',
      few: '$count skoki',
      one: '1 skok',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Wspólny segment';

  @override
  String get pathMap_legendEstimated => 'Szacunkowy segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Wykorzystywane przez $count ścieżek';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count skoku nie ma lokalizacji — pokazana ścieżka jest niekompletna',
      many:
          '$count skoków nie ma lokalizacji — pokazana ścieżka jest niekompletna',
      few:
          '$count skoki nie mają lokalizacji — pokazana ścieżka jest niekompletna',
      one: '1 skok nie ma lokalizacji — pokazana ścieżka jest niekompletna',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Pokaż wszystkie';

  @override
  String get pathMap_hidePath => 'Ukryj ścieżkę';

  @override
  String get pathMap_showPath => 'Wyświetl trasę';

  @override
  String get pathMap_collapsePanel => 'Zwiń panel';

  @override
  String get pathMap_expandPanel => 'Rozwiń panel';

  @override
  String get pathMap_expandHopList => 'Rozwiń listę przeskoków';

  @override
  String get pathMap_showMap => 'Pokaż mapę';

  @override
  String get pathMap_noLocation => 'Brak lokalizacji';

  @override
  String get pathMap_followPacket => 'Śledź pakiet';

  @override
  String get pathMap_unfollowPacket => 'Przestań śledzić pakiet';

  @override
  String get imageSend_title => 'Wyślij obraz';

  @override
  String get imageSend_cropNote =>
      'Zmniejszone do 512 × 512 · proporcje nie zostały zachowane';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Skompresowano do około $bytes bajtów. Model odbiorcy odtworzy obraz, więc szczegóły będą się różnić.';
  }

  @override
  String get imageSend_viewOriginal => 'Oryginał';

  @override
  String get imageSend_viewReconstruction => 'Co widzą odbiorcy';

  @override
  String get imageSend_reconstructionUnavailable =>
      'To urządzenie nie może wyświetlić podglądu rekonstrukcji.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'powtórzony $count razy',
      many: 'powtórzony $count razy',
      few: 'powtórzony $count razy',
      one: 'powtórzony raz',
      zero: 'żaden przekaźnik nie usłyszał',
    );
    return 'Pakiet $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'powtórzony $count razy',
      many: 'powtórzony $count razy',
      few: 'powtórzony $count razy',
      one: 'powtórzony raz',
      zero: 'żaden przekaźnik nie usłyszał',
    );
    return 'Pakiet odzyskiwania: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Przygotowywanie podglądu…';

  @override
  String get imageSend_tryAnother => 'Spróbuj innej wersji';

  @override
  String get imageSend_versionsHint =>
      'Każda wersja jest odtwarzana nieco inaczej. Wybierz tę, która najbardziej przypomina Twoje zdjęcie.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Wersja $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pakietu',
      many: '$count pakietów',
      few: '$count pakiety',
      one: '1 pakiet',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Model obrazów nie jest jeszcze pobrany. Pobierz go w Ustawieniach, aby wysyłać obrazy.';

  @override
  String get imageSend_originalSize => 'Oryginał';

  @override
  String get imageSend_onAirSize => 'W eterze';

  @override
  String get imageSend_quality => 'Jakość';

  @override
  String get imageSend_qualityStandard => 'Standardowa';

  @override
  String get imageSend_qualityHigh => 'Wysoka';

  @override
  String get imageSend_packetsLabel => 'Pakiety';

  @override
  String get imageSend_airtimeLabel => 'Czas w eterze';

  @override
  String get imageSend_sizeLabel => 'Dane';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pakietu',
      many: 'pakietów',
      few: 'pakiety',
      one: 'pakiet',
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
  String get imageSend_radioUnknownTitle => 'Ustawienia radia nieznane';

  @override
  String get imageSend_radioUnknownBody =>
      'Połącz się z urządzeniem, aby można było obliczyć czas w eterze.';

  @override
  String get imageSend_longSendTitle => 'Długa transmisja';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Zajmie to kanał na około $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Routing flood: każdy przekaźnik w zasięgu retransmituje każdy pakiet, przez co kanał pozostaje zajęty dłużej niż ten czas.';

  @override
  String get imageSend_parityTitle => 'Dodaj pakiet odzyskiwania';

  @override
  String get imageSend_paritySubtitle =>
      'Jeden dodatkowy pakiet. Wiadomości grupowe nie są potwierdzane, więc dzięki niemu odbiorca może odbudować obraz, jeśli zginie jeden pakiet.';

  @override
  String get imageSend_send => 'Wyślij';

  @override
  String get imageSend_cancel => 'Anuluj';

  @override
  String get imageSend_encodeFailed => 'Ten obraz nie mógł zostać zakodowany.';

  @override
  String get imageSend_codecDownloading =>
      'Model obrazów jest nadal pobierany.';

  @override
  String get imageSend_codecUnavailable =>
      'Wysyłanie obrazu nie jest dostępne na tym urządzeniu.';

  @override
  String get imageSend_codecDisabled =>
      'Wiadomości z obrazami są wyłączone w ustawieniach.';

  @override
  String get imageSend_deviceUnsupported =>
      'To radio nie może wysyłać pakietów obrazu. Podłącz urządzenie z firmware companion 13 lub nowszym.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Obrazy są przesyłane jako dane grupowe, więc można je wysłać tylko do kanału — nie w wiadomości prywatnej.';

  @override
  String get imageSend_tooLarge =>
      'Zakodowany obraz wymaga więcej pakietów, niż pozwala format sieci mesh.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pakietu',
      many: 'pakietów',
      few: 'pakiety',
      one: 'pakiet',
    );
    return 'Obraz wysłany jako $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Nie udało się wysłać obrazu: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Wysyłanie obrazu — pakiet $sent z $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Węzeł $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return 'Otrzymano: $received z $total pakietów';
  }

  @override
  String get receivedImage_queued => 'Oczekiwanie na dekodowanie';

  @override
  String get receivedImage_tapToDecode => 'Dotknij, aby zdekodować';

  @override
  String get receivedImage_decoding => 'Odtwarzanie… około 1 sekundy';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Obraz niepełny — $received z $total pakietów dotarło';
  }

  @override
  String get receivedImage_corrupt => 'Nie udało się odtworzyć obrazu';

  @override
  String get receivedImage_decoderMissing =>
      'Odebrano obraz — dekodowanie obrazów jest wyłączone';

  @override
  String get receivedImage_evicted => 'Obraz nie jest już przechowywany';

  @override
  String get receivedImage_retry => 'Spróbuj ponownie';

  @override
  String get receivedImage_decodeAgain => 'Zdekoduj ponownie';

  @override
  String get receivedImage_openSettings => 'Skonfiguruj';

  @override
  String get receivedImage_tapToProcess => 'Dotknij, aby przetworzyć';

  @override
  String get receivedImage_save => 'Zapisz obraz';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Odtworzony przez AI z $bytes bajtów; drobne szczegóły są generowane, a nie przesyłane.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Odtworzone przez AI';

  @override
  String get receivedImage_packetInfo => 'Informacje o pakiecie';

  @override
  String get receivedImage_parityRecovered =>
      'Jeden pakiet został odtworzony z pakietu odzyskiwania.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Odtworzono w $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Nie udało się zapisać obrazu';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'pakietu',
      many: 'pakietów',
      few: 'pakiety',
      one: 'pakiet',
    );
    return '$bytes bajtów · $packets $_temp0';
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
    return 'Powyżej 158 bajtów: wysyłane maksymalnie $count razy';
  }

  @override
  String get reviewMode_dialogTitle => 'Włączyć tryb recenzji?';

  @override
  String get reviewMode_dialogBody =>
      'Tryb recenzji łączy się z symulowanym radiem z przykładowymi kontaktami, kanałami i wiadomościami. Prawdziwe radio nie jest potrzebne.';

  @override
  String get reviewMode_confirm => 'Włącz';

  @override
  String get reviewMode_cancel => 'Anuluj';

  @override
  String get reviewMode_banner => 'Tryb recenzji — dane symulowane';

  @override
  String get reviewMode_sendTest => 'Wyślij wiadomość testową';

  @override
  String get reviewMode_testSent => 'Wiadomość testowa wkrótce nadejdzie.';

  @override
  String get reviewMode_exit => 'Wyjdź';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Nie udało się uruchomić trybu recenzji: $error';
  }

  @override
  String get channels_waitForSync =>
      'Kanały są jeszcze wczytywane z radia. Spróbuj ponownie po zakończeniu synchronizacji.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'Nazwa jest za długa (maks. $maxBytes bajtów).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: wpisz wartość';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Maks. liczba skoków flood dla advertów';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maksymalna liczba skoków, które może pokonać rozgłaszany (flood) advert (0-64, domyślnie 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Maks. liczba skoków flood bez zakresu';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maksymalna liczba skoków dla floodów bez zakresu regionu (0-64, domyślnie 64). Niska wartość, np. 3, utrzymuje ruch bez zakresu lokalnie.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Jak maks. flood';

  @override
  String get repeater_rxDelay => 'Opóźnienie odbioru';

  @override
  String get repeater_rxDelayHelper =>
      'Wstrzymuje pakiety flood odebrane ze słabym sygnałem przed przekazaniem dalej, dzięki czemu ścieżki z silnym sygnałem są pierwsze i wysyłanych jest mniej duplikatów (0-20, 0 wyłącza).';

  @override
  String get repeater_cad => 'Wykrywanie aktywności kanału';

  @override
  String get repeater_cadHelper =>
      'Nasłuchuje aktywności przed nadawaniem i czeka, dopóki kanał jest zajęty. Działa razem z progiem zakłóceń.';

  @override
  String get repeater_adcMultiplier => 'Kalibracja napięcia baterii';

  @override
  String get repeater_adcMultiplierHelper =>
      'Mnożnik odczytu napięcia baterii (0-10). 0 używa wartości domyślnej płytki.';

  @override
  String get repeater_boardSupportNote =>
      'Nie każda płytka to obsługuje. Nieobsługiwane płytki odrzucają zmianę.';

  @override
  String get repeater_extraSf => 'Dodatkowe współczynniki rozpraszania';

  @override
  String get repeater_extraSfHelper =>
      'Do 3 dodatkowych współczynników rozpraszania, na których nasłuchiwać jednocześnie, oddzielonych przecinkami (na przykład 9,10). Pozostaw puste, aby wyłączyć.';

  @override
  String get repeater_lr2021Only =>
      'Tylko dla przekaźników z radiem LR2021. Inne przekaźniki nie mają tego ustawienia i je odrzucają.';

  @override
  String get losMapDetailTooltip => 'Szczegóły mapy';

  @override
  String get losUnitsTooltip => 'Jednostki';

  @override
  String get losDistance => 'Odległość';

  @override
  String get losClearance => 'Prześwit';

  @override
  String get losBlockedBy => 'Zablokowane przez';

  @override
  String get losObstruction => 'Przeszkoda';

  @override
  String losDistanceFromA(String distance) {
    return '$distance od A';
  }

  @override
  String get losWorstBadge => 'NAJGORSZA';

  @override
  String losBlockedAmount(String amount) {
    return 'Zablokowane $amount';
  }

  @override
  String get losFromA => 'Od A';

  @override
  String get losFromB => 'Od B';

  @override
  String get losElevation => 'Wysokość';

  @override
  String get losCenterOnMap => 'Wyśrodkuj na mapie';

  @override
  String get losStatusClear => 'Wolne';

  @override
  String get losStatusMarginal => 'Graniczne';

  @override
  String get losStatusBlocked => 'Zablokowane';

  @override
  String get losStatusCheckingShort => 'Sprawdzanie';

  @override
  String get losStatusNoResult => 'Brak wyniku';

  @override
  String get losSelectedPill => 'Wybrano';

  @override
  String get gif_tapToLoad => 'Dotknij, aby wczytać GIF';

  @override
  String get gif_loadFailedRetry =>
      'Nie można wczytać GIF-a\nDotknij, aby spróbować ponownie';

  @override
  String get qr_cameraPermissionDenied =>
      'Odmowa dostępu do aparatu.\nWłącz dostęp do aparatu w ustawieniach.';

  @override
  String get qr_cameraUnsupported =>
      'Aparat nie jest obsługiwany na tym urządzeniu.';

  @override
  String get qr_cameraUnavailableTitle => 'Aparat niedostępny';

  @override
  String get qr_cameraUnavailableDesktop =>
      'Aplikacja nie może używać aparatu w systemach Windows i Linux. Zamiast tego zeskanuj kod QR z obrazu.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Nie udało się uruchomić aparatu.\n$details';
  }

  @override
  String get qr_flash => 'Lampa błyskowa';

  @override
  String get qr_switchCamera => 'Przełącz aparat';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Nie udało się pobrać modelu obrazów: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => 'Ukryj: ukryty do czasu opuszczenia mapy.';

  @override
  String get map_markerRemoveHint =>
      'Usuń: pozostaje ukryty, dopóki nie przywrócisz go z menu filtrów.';

  @override
  String get map_markerRemoved => 'Znacznik usunięty';

  @override
  String get map_restoreRemovedMarkers => 'Przywróć usunięte znaczniki';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return 'Usunięto: $count';
  }

  @override
  String map_markersRestored(int count) {
    return 'Przywrócono znaczniki: $count';
  }

  @override
  String get map_setLocationConfirmTitle => 'Ustawić jako Twoją lokalizację?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Twój węzeł będzie ogłaszał tę pozycję:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Ustaw lokalizację';

  @override
  String get map_locationSetSuccess => 'Zaktualizowano lokalizację węzła';

  @override
  String get map_locationSetFailed =>
      'Urządzenie nie potwierdziło nowej lokalizacji. Spróbuj ponownie.';

  @override
  String map_poiClusterTitle(int count) {
    return 'Znaczniki tutaj: $count';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return 'Udostępnione znaczniki: $count. Dotknij, aby je wyświetlić.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Ty i znaczniki: $count';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Udostępniony znacznik: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Zaktualizuj lokalizację';

  @override
  String get map_locationUpdated => 'Lokalizacja zaktualizowana';

  @override
  String map_locationNotShared(String name) {
    return '$name odpowiedział bez lokalizacji';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Brak odpowiedzi od $name';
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
    return 'Pobieranie anulowane. Zapisano w pamięci podręcznej kafelki: $count.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Obszar zbyt duży';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Ten obszar wymaga $count kafelków, co przekracza limit $max. Wybierz mniejszy obszar lub zmniejsz maksymalny zoom.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Spowoduje to usunięcie z tego urządzenia wszystkich wiadomości w tej rozmowie. Tej operacji nie można cofnąć.';

  @override
  String get channels_clearChatConfirm =>
      'Spowoduje to usunięcie z tego urządzenia wszystkich wiadomości w tym kanale, w tym odebranych obrazów. Tej operacji nie można cofnąć.';

  @override
  String get channels_timeNow => 'teraz';

  @override
  String channels_timeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String channels_timeHours(int hours) {
    return '$hours godz.';
  }

  @override
  String channels_timeDays(int days) {
    return '$days d';
  }

  @override
  String channels_indexChip(int index) {
    return 'KN $index';
  }

  @override
  String get reaction_unknownSender => 'Nieznany';

  @override
  String get pathMap_noSelfGpsFix => 'Lokalny węzeł nie ma pozycji GPS';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Nie udało się wysłać śledzenia trasy: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Dane wysokościowe wymagają połączenia z internetem';

  @override
  String get losResultStale => 'Nieaktualne: zmieniono wysokość anteny';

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
  String get telemetry_loading => 'Wczytywanie telemetrii…';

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
      'Brak połączenia z radiem. Połącz się i spróbuj ponownie.';

  @override
  String get settings_requiresConnection =>
      'Połącz się z radiem, aby z tego korzystać';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Nieprawidłowa moc TX (od $min do $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Zapisano ustawienia kontaktu';

  @override
  String get settings_locationClearHelper =>
      'Pozostaw oba pola puste, aby usunąć swoją lokalizację.';

  @override
  String get settings_locationCleared => 'Lokalizacja usunięta';

  @override
  String get settings_regionFetchDiscovering =>
      'Wyszukiwanie pobliskich przekaźników…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Odpytywanie przekaźnika $current z $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Nie są jeszcze znane żadne przekaźniki. Dodaj przekaźnik jako kontakt lub poczekaj, aż któryś się ogłosi, a następnie spróbuj ponownie.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Żaden pobliski przekaźnik nie odpowiedział. Zbliż się do przekaźnika i spróbuj ponownie.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Routing';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Resetuj ustawienia trasowania do domyślnych';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Przywróć ustawienia trasowania w tej sekcji do wartości domyślnych';

  @override
  String get appSettings_routingResetToDefault =>
      'Ustawienia trasowania zresetowane do domyślnych';

  @override
  String get appSettings_imageMessagesSection => 'Wiadomości z obrazami';

  @override
  String get appSettings_showApiKey => 'Pokaż klucz API';

  @override
  String get appSettings_hideApiKey => 'Ukryj klucz API';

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
  String get repeater_radioDisconnected => 'Radio rozłączone';

  @override
  String get repeater_radioDisconnectedHint =>
      'Połącz się ponownie z radiem, aby wysyłać polecenia, odświeżać lub zapisywać zmiany.';

  @override
  String get repeater_cliSend => 'Wyślij polecenie';

  @override
  String get repeater_cliCopyTranscript => 'Kopiuj zapis';

  @override
  String get repeater_cliShareTranscript => 'Udostępnij zapis';

  @override
  String get repeater_cliTranscriptCopied => 'Skopiowano zapis';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Wyczyścić historię poleceń? Tej operacji nie można cofnąć.';

  @override
  String get repeater_cliSearchCommands => 'Szukaj poleceń';

  @override
  String get repeater_cliNoMatchingCommands => 'Brak pasujących poleceń';

  @override
  String get debugLog_clearConfirm =>
      'Wyczyścić wszystkie wpisy dziennika? Tej operacji nie można cofnąć.';

  @override
  String get repeater_unsavedChangesTitle => 'Niezapisane zmiany';

  @override
  String get repeater_unsavedChangesMessage =>
      'Masz zmiany, które nie zostały zapisane w przekaźniku.';

  @override
  String get repeater_discardChanges => 'Odrzuć';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: polecenie wysłane. Przekaźnik nie odpowiada na to polecenie.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value jest nieprawidłowe';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'Klucz prywatny musi mieć dokładnie $length znaków szesnastkowych';
  }

  @override
  String get contacts_advertFailed => 'Nie udało się wysłać ogłoszenia';

  @override
  String get contacts_manageGroups => 'Zarządzaj grupami';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Prefiks klucza $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Połączono z';

  @override
  String get usbChooseSerialPort => 'Wybierz port szeregowy';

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
    return '$hours godz. $minutes min';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '$days d $hours godz.';
  }

  @override
  String get networkMap_settingsSection => 'Mapa sieci';

  @override
  String get networkMap_uploadTitle => 'Udostępniaj to, co słyszy moje radio';

  @override
  String get networkMap_uploadExplanation =>
      'Gdy ta opcja jest włączona, a radio połączone, aplikacja wysyła krótkie podsumowanie pakietów słyszanych przez radio do mapy sieci MeshCore Open, aby każdy mógł zobaczyć, jakie repeatery istnieją i jak się łączą. Wysyłany jest typ, trasa, liczba skoków, siła sygnału i rozmiar każdego pakietu oraz nazwy repeaterów i przybliżone lokalizacje z ich własnych rozgłoszeń. Nigdy nie wysyła treści wiadomości, informacji o tym, kto z kim rozmawia, nazw kanałów, Twoich kontaktów ani Twojej dokładnej pozycji: lokalizacje są zaokrąglane do około 2 km, a aplikacja co dzień dostaje nowy losowy identyfikator.';

  @override
  String get networkMap_whatWeCollect => 'Co zbieramy';

  @override
  String get networkMap_promptTitle => 'Pomóc w budowie mapy sieci?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open może udostępniać to, co słyszy Twoje radio, publicznej mapie sieci na map.meshcoreopen.org, aby każdy mógł zobaczyć, jakie repeatery istnieją i jak się łączą.\n\nNigdy nie wysyła treści wiadomości, informacji o tym, kto z kim rozmawia, nazw kanałów, Twoich kontaktów ani Twojej dokładnej pozycji. Lokalizacje są zaokrąglane do około 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Możesz to zmienić w dowolnym momencie w Ustawienia → Ustawienia aplikacji → Mapa sieci.';

  @override
  String get networkMap_promptAccept => 'Udostępnij';

  @override
  String get networkMap_promptDecline => 'Nie, dziękuję';

  @override
  String get networkMap_statusOff => 'Wyłączone. Nic nie jest wysyłane.';

  @override
  String get networkMap_statusWaiting =>
      'Włączone. Oczekiwanie na połączenie z radiem.';

  @override
  String get networkMap_statusNothingSent =>
      'Włączone. Nic jeszcze nie wysłano.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Ostatnio wysłano $time. Pakiety dzisiaj: $count.';
  }

  @override
  String get networkMap_sourceLocal => 'Lokalna';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Obie';

  @override
  String get networkMap_sourceLocalHint => 'Węzły słyszane przez Twoje radio';

  @override
  String get networkMap_sourceOnlineHint => 'Przekaźniki z mapy sieci online';

  @override
  String get networkMap_sourceBothHint =>
      'Węzły Twojego radia oraz mapa sieci online';

  @override
  String get networkMap_zoomInHint =>
      'Przybliż, aby zobaczyć mapę sieci online';

  @override
  String get networkMap_loadFailed => 'Nie udało się wczytać mapy sieci online';

  @override
  String get networkMap_inYourContacts => 'W Twoich kontaktach';

  @override
  String get networkMap_status => 'Stan';

  @override
  String get networkMap_statusActive => 'Aktywny w ostatniej godzinie';

  @override
  String get networkMap_statusRecent => 'Słyszany w ostatniej dobie';

  @override
  String get networkMap_statusStale => 'Dawno niesłyszany';

  @override
  String get networkMap_confirmed => 'Potwierdzony';

  @override
  String get networkMap_singleSource => 'Jedno źródło, jeszcze niepotwierdzone';

  @override
  String get networkMap_reports => 'Raporty';

  @override
  String get networkMap_locationEstimated =>
      'Przybliżona lokalizacja, oszacowana na podstawie tego, kto go słyszał';

  @override
  String get networkMap_locationAdvertised =>
      'Przybliżona lokalizacja, z jego własnego rozgłoszenia';

  @override
  String get networkMap_heardByRadio => 'Słyszany przez Twoje radio';

  @override
  String get networkMap_inYourArea => 'W Twojej okolicy';

  @override
  String get networkMap_farAway => 'Daleko. Zarządzanie tam nie dotrze.';

  @override
  String get networkMap_addToContacts => 'Dodaj do kontaktów';

  @override
  String get networkMap_manage => 'Zarządzaj';

  @override
  String get networkMap_addedToContacts => 'Dodano do kontaktów';

  @override
  String get networkMap_addFailed => 'Nie udało się dodać do kontaktów';

  @override
  String get networkMap_unnamed => 'Repeater bez nazwy';

  @override
  String get holidayGreeting_halloween =>
      'Wesołego Halloween|Szczęśliwego Halloween|Straszne Halloween|Cukierek albo psikus|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Szczęśliwego Święta Dziękczynienia|Wesołego Święta Dziękczynienia|Szczęśliwego Dnia Dziękczynienia|Wesołego Dnia Dziękczynienia|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Wesołych Świąt|Wesołych Świąt Bożego Narodzenia|Wesołej Gwiazdki|Radosnych Świąt|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Szczęśliwego Nowego Roku|Dobrego Nowego Roku|Udanego Nowego Roku|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Wczytaj starsze wiadomości';

  @override
  String get messageFilter_title => 'Filtr wiadomości';

  @override
  String get messageFilter_settingsSubtitle =>
      'Ukrywaj spam i powtarzające się wiadomości';

  @override
  String get messageFilter_enabled => 'Filtruj wiadomości';

  @override
  String get messageFilter_filteringSection => 'Filtrowanie';

  @override
  String get messageFilter_enabledSubtitle =>
      'Dotyczy wszystkich kanałów, chyba że wyłączysz go w menu kanału';

  @override
  String get messageFilter_info =>
      'Ukrywa spam i powtarzające się wiadomości na kanałach. Działa tylko w aplikacji i nie wpływa na Twoje radio companion.';

  @override
  String get messageFilter_displayTitle => 'Przefiltrowane wiadomości';

  @override
  String get messageFilter_displayHide => 'Ukryj całkowicie';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Ukryj przefiltrowane wiadomości zamiast pokazywać znacznik';

  @override
  String get messageFilter_rulesSection => 'Twoje reguły';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Reguły ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Reguły';

  @override
  String get messageFilter_rulesHint =>
      'Ukrywaj wiadomości według słowa, wyrażenia lub nazwy nadawcy';

  @override
  String get messageFilter_rulesEmptyTitle => 'Brak reguł';

  @override
  String get messageFilter_rulesEmpty =>
      'Dodaj słowo, wyrażenie lub nazwę nadawcy, aby ukrywać pasujące wiadomości';

  @override
  String get messageFilter_addRule => 'Dodaj regułę';

  @override
  String get messageFilter_editRule => 'Edytuj regułę';

  @override
  String get messageFilter_rulePattern => 'Słowo, wyrażenie lub nazwa';

  @override
  String get messageFilter_rulePatternHint => 'np. meshos';

  @override
  String get messageFilter_ruleWhere => 'Szukaj w';

  @override
  String get messageFilter_ruleFieldText => 'Treść wiadomości';

  @override
  String get messageFilter_ruleFieldSender => 'Nazwa nadawcy';

  @override
  String get messageFilter_ruleFieldBoth => 'Oba';

  @override
  String get messageFilter_ruleMatch => 'Dopasowanie';

  @override
  String get messageFilter_ruleMatchContains => 'Zawiera';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Całe słowo';

  @override
  String get messageFilter_ruleMatchExact => 'Dokładne';

  @override
  String get messageFilter_ruleDeleted => 'Reguła usunięta';

  @override
  String get messageFilter_ruleSaved => 'Reguła zapisana';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count reguły',
      many: 'Usunięto $count reguł',
      few: 'Usunięto $count reguły',
      one: 'Usunięto 1 regułę',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Usunąć reguły?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunąć $count reguły z filtra wiadomości?',
      many: 'Usunąć $count reguł z filtra wiadomości?',
      few: 'Usunąć $count reguły z filtra wiadomości?',
      one: 'Usunąć 1 regułę z filtra wiadomości?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Włączono $count reguły',
      many: 'Włączono $count reguł',
      few: 'Włączono $count reguły',
      one: 'Włączono 1 regułę',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyłączono $count reguły',
      many: 'Wyłączono $count reguł',
      few: 'Wyłączono $count reguły',
      one: 'Wyłączono 1 regułę',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Szukaj reguł';

  @override
  String get messageFilter_rulesNoResults => 'Brak pasujących reguł';

  @override
  String get messageFilter_selectRules => 'Wybierz reguły';

  @override
  String get messageFilter_turnOn => 'Włącz';

  @override
  String get messageFilter_turnOff => 'Wyłącz';

  @override
  String get messageFilter_automaticSection => 'Automatyczne';

  @override
  String get messageFilter_duplicates => 'Powtarzające się wiadomości';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Wysłana ponownie przez jedną osobę lub co najmniej 3 osoby';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Liczba wysłań uznawana za powtórkę: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'Jedna osoba, każde wysłanie w ciągu 10 minut od poprzedniego';

  @override
  String get messageFilter_repeatedCharacters => 'Powtarzające się znaki';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Długie ciągi jednego znaku, np. „aaaaaaaaaaaaaaaaaaaa”';

  @override
  String get messageFilter_futureTimestamps => 'Wiadomości z przyszłości';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Wysłane z czasem o ponad 5 minut do przodu. Ukrywa też osoby, których radio ma źle ustawiony zegar.';

  @override
  String get messageFilter_learning => 'Ucz się ze zgłoszeń spamu';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Oznaczone jako spam: $spam, jako nie spam: $notSpam';
  }

  @override
  String get messageFilter_resetLearning => 'Zresetuj naukę';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Zapomnij wszystko, czego filtr nauczył się z wiadomości oznaczonych jako spam i ostatnich wiadomości';

  @override
  String get messageFilter_resetLearningNothing => 'Jeszcze nic nie nauczono';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Zapomnieć wszystko, czego nauczył się filtr? Twoje reguły zostaną zachowane.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Przefiltrowane wiadomości ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Lista maksymalnie 200 ostatnio przefiltrowanych wiadomości ze wszystkich kanałów';

  @override
  String get messageFilter_filteredMessagesEmpty =>
      'Brak przefiltrowanych wiadomości';

  @override
  String get messageFilter_ghostSingle =>
      'Ukryta wiadomość · Dotknij, aby zobaczyć';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ukrytej wiadomości · Dotknij, aby zobaczyć',
      many: '$count ukrytych wiadomości · Dotknij, aby zobaczyć',
      few: '$count ukryte wiadomości · Dotknij, aby zobaczyć',
      one: '$count ukryta wiadomość · Dotknij, aby zobaczyć',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Pokazano ukrytą wiadomość · Dotknij, aby ukryć';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pokazano $count ukrytej wiadomości · Dotknij, aby ukryć',
      many: 'Pokazano $count ukrytych wiadomości · Dotknij, aby ukryć',
      few: 'Pokazano $count ukryte wiadomości · Dotknij, aby ukryć',
      one: 'Pokazano 1 ukrytą wiadomość · Dotknij, aby ukryć',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Przefiltrowano: pasuje do „$pattern”';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Przefiltrowano: nadawca „$pattern”';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Przefiltrowano: powtarzające się znaki';

  @override
  String get messageFilter_reasonDuplicate =>
      'Przefiltrowano: powtórzona wiadomość';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Przefiltrowano: ta sama wiadomość od kilku nadawców';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Odfiltrowano: wysłano z czasem z przyszłości';

  @override
  String get messageFilter_reasonLearned =>
      'Przefiltrowano: podobna do wiadomości oznaczonych jako spam';

  @override
  String get messageFilter_reasonManual =>
      'Przefiltrowano: oznaczyłeś to jako spam';

  @override
  String get messageFilter_notSpam => 'Nie spam';

  @override
  String get messageFilter_hideAgain => 'Ukryj';

  @override
  String get messageFilter_markSpam => 'Oznacz jako spam';

  @override
  String get messageFilter_markedSpam => 'Oznaczono jako spam';

  @override
  String get messageFilter_markedNotSpam => 'Oznaczono jako nie spam';

  @override
  String get messageFilter_filterSender => 'Filtruj tego nadawcę';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Ukryć wszystkie wiadomości od „$name”?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Filtruj podobne wiadomości…';

  @override
  String get messageFilter_channelToggle => 'Filtruj wiadomości na tym kanale';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Ukryte przez Twój filtr wiadomości';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Ponowne łączenie…';

  @override
  String get connectSheet_title => 'Połącz z radiem';

  @override
  String connectSheet_reconnect(String name) {
    return 'Połącz ponownie z $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Wybierz radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB lub TCP';

  @override
  String get connectSheet_stopReconnecting => 'Zatrzymaj ponowne łączenie';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Nie można połączyć z $name. Upewnij się, że jest włączone i w pobliżu.';
  }

  @override
  String get chat_composerOffline =>
      'Połącz się z radiem, aby wysyłać wiadomości';

  @override
  String get modelDownload_notDownloaded => 'Nie pobrano';

  @override
  String get modelDownload_downloading => 'Pobieranie';

  @override
  String get modelDownload_active => 'Aktywny';

  @override
  String get modelDownload_failed => 'Nie udało się pobrać';

  @override
  String get modelDownload_incomplete => 'Niekompletny';

  @override
  String get modelDownload_verifying => 'Sprawdzanie pobierania';

  @override
  String get modelDownload_useModel => 'Użyj tego modelu';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Nie udało się usunąć modelu: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Kompresja';

  @override
  String chatCompression_label(String mode) {
    return 'Kompresja: $mode';
  }

  @override
  String get chatCompression_off => 'Wyłączona';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'Dotyczy wiadomości wysyłanych w tej rozmowie. Zapisane na tym telefonie.';

  @override
  String get chatCompression_offDescription =>
      'Bez kompresji. Wysyła tekst dokładnie tak, jak go wpisano. Każda aplikacja może go odczytać. Nie oszczędza bajtów.';

  @override
  String get chatCompression_smazDescription =>
      'Bezstratna kompresja krótkich tekstów. Aplikacja odbiorcy musi obsługiwać SMAZ; inne aplikacje pokażą nieczytelny tekst \"s:…\". Używana tylko wtedy, gdy zmniejsza wiadomość, więc nie każda wiadomość jest kompresowana.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Stratna. Zamienia niektóre litery cyrylicy na podobne litery łacińskie (А→A, З→3), aby oszczędzić bajty. Czytelna w każdej aplikacji bez dekodowania, ale dokładne znaki się zmieniają, także w Twoich własnych wysłanych tu wiadomościach. Kopiowanie, wyszukiwanie i tekst techniczny mogą być zaburzone. Wyniki zależą od wybranego profilu.';

  @override
  String get chatCompression_profile => 'Profil Cyr2Lat';

  @override
  String get chatCompression_noStorageId =>
      'Nie można zmienić kompresji, dopóki ten kanał nie zsynchronizuje się z radiem.';

  @override
  String get chatCompression_saveFailed =>
      'Nie udało się zapisać ustawienia kompresji. Pokazano zapisane ustawienie.';

  @override
  String get messageMeta_smazCompressed => 'Skompresowano SMAZ';

  @override
  String get addContact_title => 'Dodaj kontakt';

  @override
  String get addContact_infoBanner =>
      'Jeśli znasz klucz publiczny osoby, z którą chcesz się skontaktować, możesz dodać ją ręcznie, nie czekając na jej anons.';

  @override
  String get addContact_contactType => 'Typ kontaktu';

  @override
  String get addContact_name => 'Nazwa';

  @override
  String get addContact_nameRequired => 'Wpisz nazwę';

  @override
  String get addContact_publicKeyHex => 'Klucz publiczny (hex)';

  @override
  String get addContact_publicKeyRequired => 'Wpisz klucz publiczny';

  @override
  String get addContact_publicKeyInvalid =>
      'Klucz publiczny musi mieć 64 znaki szesnastkowe (32 bajty)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Klucz publiczny wypełniony. Wybierz typ kontaktu, wpisz nazwę i dotknij zapisz.';

  @override
  String get addContact_fromDiscovered => 'Dodaj z odkrytych kontaktów';

  @override
  String get addContact_saveFailed => 'Nie udało się dodać kontaktu.';

  @override
  String get coordinateMap_title => 'Lokalizacja';

  @override
  String get coordinate_copyLocation => 'Kopiuj lokalizację';

  @override
  String get coordinate_openInMaps => 'Otwórz w mapach';

  @override
  String get coordinate_copied => 'Skopiowano lokalizację';

  @override
  String get chess_menuGames => 'Gry w szachy';

  @override
  String chess_menuGamesCount(int count) {
    return 'Gry w szachy ($count)';
  }

  @override
  String get chess_sheetTitle => 'Szachy';

  @override
  String get chess_sectionNewGame => 'Nowa gra';

  @override
  String get chess_sectionYourGames => 'Twoje gry';

  @override
  String get chess_sectionInvites => 'Otwarte zaproszenia';

  @override
  String get chess_sectionLive => 'Gry w toku';

  @override
  String get chess_sectionFinished => 'Zakończone';

  @override
  String get chess_newChallenge => 'Rzuć komuś wyzwanie';

  @override
  String get chess_newChallengeSubtitle =>
      'Wybierz kogoś ostatnio słyszanego na tym kanale';

  @override
  String get chess_newOpenInvite => 'Opublikuj otwarte zaproszenie';

  @override
  String get chess_newOpenInviteSubtitle => 'Każdy na tym kanale może przyjąć';

  @override
  String get chess_emptyTitle => 'Brak gier';

  @override
  String get chess_emptySubtitle =>
      'Rzuć komuś wyzwanie lub opublikuj otwarte zaproszenie. Każdy na kanale może oglądać.';

  @override
  String chess_vs(String white, String black) {
    return '$white vs $black';
  }

  @override
  String get chess_unknownPlayer => 'Nieznany';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter rzuca wyzwanie: $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Twoje otwarte zaproszenie';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Rzucono wyzwanie: $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Gra z $name';
  }

  @override
  String get chess_rowStarting => 'Oczekiwanie na początek gry';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Ruch $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name szuka partii';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name rzuca Ci wyzwanie';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Czas na ruch: $deadline';
  }

  @override
  String get chess_accept => 'Przyjmij';

  @override
  String get chess_decline => 'Odrzuć';

  @override
  String get chess_remove => 'Usuń';

  @override
  String get chess_cancelInvite => 'Anuluj zaproszenie';

  @override
  String get chess_cancelInviteTitle => 'Anulować to zaproszenie?';

  @override
  String get chess_sendFailed =>
      'Nie udało się wysłać. Sprawdź połączenie z radiem.';

  @override
  String chess_challengeSent(String name) {
    return 'Wyzwanie wysłane do: $name';
  }

  @override
  String get chess_inviteSent => 'Otwarte zaproszenie opublikowane';

  @override
  String get chess_pickOpponent => 'Kogo wyzwać';

  @override
  String get chess_noRecentSenders => 'Nikt ostatnio nie pisał na tym kanale.';

  @override
  String get chess_deadlineLabel => 'Czas na ruch';

  @override
  String get chess_deadlineNone => 'Bez limitu';

  @override
  String get chess_deadline15m => '15 minut';

  @override
  String get chess_deadline1h => '1 godzina';

  @override
  String get chess_deadline6h => '6 godzin';

  @override
  String get chess_deadline1d => '1 dzień';

  @override
  String get chess_deadline3d => '3 dni';

  @override
  String get chess_colourLabel => 'Twój kolor';

  @override
  String get chess_colourRandom => 'Losowy';

  @override
  String get chess_colourWhite => 'Białe';

  @override
  String get chess_colourBlack => 'Czarne';

  @override
  String get chess_sendChallenge => 'Wyślij wyzwanie';

  @override
  String get chess_postInvite => 'Opublikuj zaproszenie';

  @override
  String get chess_gameGone => 'Ta gra jest już niedostępna.';

  @override
  String chess_playerYou(String name) {
    return '$name (Ty)';
  }

  @override
  String get chess_toMoveChip => 'Na ruchu';

  @override
  String get chess_statusYourMove => 'Twój ruch';

  @override
  String chess_statusWaiting(String name) {
    return 'Oczekiwanie na: $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Ruch: $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Pozostało $time na ten ruch';
  }

  @override
  String get chess_statusOverdue => 'Czas na ten ruch minął';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name proponuje remis';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Szachownica pojawi się wraz z następnym ruchem.';

  @override
  String get chess_statusUnverified =>
      'Gracze nie zostali jeszcze potwierdzeni. Poproś o aktualizację, aby ich sprawdzić.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Gracze niepotwierdzeni: ten telefon nie słyszał zaproszenia.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Twój ruch mógł nie zostać wysłany. Dotknij „Poproś o aktualizację”, aby wysłać go ponownie.';

  @override
  String get chess_actionResign => 'Poddaj się';

  @override
  String get chess_actionOfferDraw => 'Zaproponuj remis';

  @override
  String get chess_actionAcceptDraw => 'Przyjmij remis';

  @override
  String get chess_actionClaimTimeout => 'Zgłoś wygraną na czas';

  @override
  String get chess_actionNudge => 'Poproś o aktualizację';

  @override
  String get chess_actionNudgeTooltip =>
      'Poproś graczy o ponowne wysłanie ostatniego ruchu';

  @override
  String get chess_resignConfirmTitle => 'Poddać tę grę?';

  @override
  String get chess_resignConfirmBody => 'Przeciwnik wygrywa.';

  @override
  String get chess_movesTitle => 'Ruchy';

  @override
  String get chess_noMovesYet => 'Brak ruchów';

  @override
  String get chess_movesMissed => '(pominięty)';

  @override
  String get chess_promoteTitle => 'Promuj na';

  @override
  String get chess_pieceQueen => 'Hetman';

  @override
  String get chess_pieceRook => 'Wieża';

  @override
  String get chess_pieceBishop => 'Goniec';

  @override
  String get chess_pieceKnight => 'Skoczek';

  @override
  String get chess_pieceKing => 'Król';

  @override
  String get chess_piecePawn => 'Pion';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, białe';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, czarne';
  }

  @override
  String get chess_resultDraw => 'Remis';

  @override
  String chess_resultWon(String name) {
    return 'Wygrywa $name';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Szach mat';

  @override
  String get chess_endResignation => 'Poddanie';

  @override
  String get chess_endTimeout => 'Na czas';

  @override
  String get chess_endDrawAgreed => 'Remis za zgodą';

  @override
  String get chess_endStalemate => 'Pat';

  @override
  String get chess_endInsufficient => 'Zbyt mało figur do mata';

  @override
  String get chess_endFiftyMoves => 'Reguła 50 posunięć';

  @override
  String get chess_endRepetition => 'Powtórzenie pozycji';

  @override
  String get chess_endCancelled => 'Zaproszenie anulowane';

  @override
  String get chess_endDeclined => 'Wyzwanie odrzucone';

  @override
  String get chess_endExpired => 'Zaproszenie wygasło';

  @override
  String get chess_endTaken => 'Ktoś inny przyjął pierwszy';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours godz. $minutes min';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days d $hours godz.';
  }

  @override
  String get chess_notificationSender => 'Szachy';

  @override
  String chess_notifyChallenge(String name) {
    return '$name rzuca Ci wyzwanie w szachy';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name przyjął(-ęła) Twoją grę';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name przyjął(-ęła) Twoją grę. Grasz białymi, Twój ruch.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name odrzucił(a) Twoje wyzwanie';
  }

  @override
  String get chess_notifyTaken => 'Ktoś inny przyjął tę grę pierwszy';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Twoja gra się rozpoczęła. Grasz białymi, Twój ruch.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name zagrał(a) $move. Twój ruch.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Twoja gra z $name dobiegła końca';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name poddał(a) się. Wygrywasz.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name proponuje remis';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name przyjął(-ęła) remis';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name zgłosił(a) wygraną na czas';
  }

  @override
  String get messageUrlImageLoadFailed => 'Nie można wczytać obrazu';

  @override
  String get repeater_accessRegionsTitle => 'Dostęp i regiony';

  @override
  String get repeater_aclAdd => 'Dodaj companiona';

  @override
  String get repeater_aclAddAction => 'Dodaj companiona';

  @override
  String get repeater_aclEmpty => 'Brak companionów na liście ACL';

  @override
  String get repeater_aclInvalidPubkey =>
      'Wpisz pełny klucz publiczny (64 znaki szesnastkowe)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'Nie udało się wczytać listy ACL: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Dotknij odśwież, aby wczytać listę ACL z repeatera';

  @override
  String get repeater_aclManualAdd => 'Dodaj';

  @override
  String get repeater_aclManualEntry => 'Klucz publiczny';

  @override
  String get repeater_aclManualEntryHelper =>
      'Pełny klucz publiczny szesnastkowo (64 znaki)';

  @override
  String get repeater_aclNoCompanionsFound => 'Nie znaleziono companionów';

  @override
  String get repeater_aclRefresh => 'Odśwież ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Usuń $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Usunąć $name z listy ACL?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Usuń z ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Usuń z ACL';

  @override
  String get repeater_aclRole => 'Rola';

  @override
  String get repeater_aclRoleAdmin => 'Administrator';

  @override
  String get repeater_aclRoleGuest => 'Gość';

  @override
  String get repeater_aclRoleReadOnly => 'Tylko odczyt';

  @override
  String get repeater_aclRoleReadWrite => 'Odczyt i zapis';

  @override
  String get repeater_aclScreenTitle => 'Lista kontroli dostępu';

  @override
  String get repeater_aclSearch => 'Szukaj companionów';

  @override
  String get repeater_aclTileSubtitle =>
      'Companiony, które mogą logować się do tego repeatera';

  @override
  String get repeater_aclTitle => 'Kontrola dostępu';

  @override
  String get repeater_aclUnknownNode => 'Nieznany węzeł';

  @override
  String get repeater_cliCommandCopied => 'Polecenie skopiowane';

  @override
  String get repeater_cliResendCommand => 'Wyślij polecenie ponownie';

  @override
  String get repeater_regionsAdd => 'Dodaj region';

  @override
  String get repeater_regionsAddAction => 'Dodaj region';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Podregion regionu $parent';
  }

  @override
  String get repeater_regionsDefault => 'Region domyślny';

  @override
  String get repeater_regionsDefaultHelper =>
      'Zasięg używany dla własnego ruchu tego repeatera';

  @override
  String get repeater_regionsDefaultNone => 'Brak';

  @override
  String get repeater_regionsEmpty => 'Brak zdefiniowanych regionów';

  @override
  String get repeater_regionsFloodAllowed => 'Flood dozwolony';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Zezwól na flooding';

  @override
  String get repeater_regionsFloodDenied => 'Flood zablokowany';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Zablokuj flooding';

  @override
  String get repeater_regionsHasChildren => 'ma podregiony. Najpierw je usuń';

  @override
  String get repeater_regionsHome => 'Region macierzysty';

  @override
  String get repeater_regionsHomeHelper =>
      'Miejsce tego repeatera w drzewie regionów';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Nie udało się wczytać regionów: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Dotknij odśwież, aby wczytać regiony z repeatera';

  @override
  String get repeater_regionsParent => 'Region nadrzędny';

  @override
  String get repeater_regionsParentHelper =>
      'Opcjonalne. Umieszcza nowy region pod istniejącym';

  @override
  String get repeater_regionsRefresh => 'Odśwież regiony';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Usuń $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Usunąć $name z repeatera?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Usuń region';

  @override
  String get repeater_regionsRemoveTooltip => 'Usuń region';

  @override
  String get repeater_regionsScreenTitle => 'Regiony repeatera';

  @override
  String get repeater_regionsTileSubtitle =>
      'Regiony flood i region macierzysty tego repeatera';

  @override
  String get repeater_regionsTitle => 'Regiony';

  @override
  String get repeater_regionsWildcard => 'Bez zasięgu (*)';

  @override
  String get repeater_startOta => 'Rozpocznij OTA';

  @override
  String get repeater_startOtaConfirm =>
      'To przełączy przekaźnik w tryb OTA. Kontynuować?';

  @override
  String get repeater_startOtaSubtitle => 'To przełączy przekaźnik w tryb OTA';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Ostatnie połączenie $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow =>
      'Ostatnie połączenie przed chwilą';

  @override
  String get deviceInfo_storage => 'Pamięć';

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
  String get deviceInfo_device => 'Urządzenie';

  @override
  String get deviceInfo_model => 'Model';

  @override
  String get deviceInfo_buildDate => 'Data kompilacji';

  @override
  String get deviceInfo_runningSince => 'Działa od';

  @override
  String get deviceInfo_radioClock => 'Zegar radia';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration do tyłu';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration do przodu';
  }

  @override
  String get deviceInfo_clockInSync => 'Zsynchronizowany';

  @override
  String get deviceInfo_connection => 'Połączenie';

  @override
  String get deviceInfo_link => 'Typ';

  @override
  String get deviceInfo_connectedSince => 'Połączone od';

  @override
  String get deviceInfo_lastConnected => 'Ostatnie połączenie';

  @override
  String get deviceInfo_signal => 'Sygnał';

  @override
  String get deviceInfo_signalUpdated => 'Aktualizacja co 10s';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'PIN Bluetooth';

  @override
  String get deviceInfo_pinFixed => 'Stały';

  @override
  String get deviceInfo_pinNotFixed => 'Niestały';

  @override
  String get deviceInfo_pinNotFixedHint => 'Losowy lub 123456';

  @override
  String get deviceInfo_reportPinNotFixed => 'Niestały (losowy lub domyślny)';

  @override
  String get deviceInfo_locationSet => 'Ustawiona';

  @override
  String get deviceInfo_locationNotSet => 'Nieustawiona';

  @override
  String get deviceInfo_showPin => 'Pokaż PIN';

  @override
  String get deviceInfo_hidePin => 'Ukryj PIN';

  @override
  String get deviceInfo_frequency => 'Częstotliwość';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'Moc TX';

  @override
  String get deviceInfo_hashSize => 'Rozmiar hasza';

  @override
  String get deviceInfo_repeat => 'Powtarzanie';

  @override
  String get deviceInfo_on => 'Włączone';

  @override
  String get deviceInfo_off => 'Wyłączone';

  @override
  String get deviceInfo_airtimeDescription => 'Łącznie od uruchomienia radia';

  @override
  String get deviceInfo_privacy => 'Prywatność';

  @override
  String get deviceInfo_transmit => 'Nadawanie';

  @override
  String get deviceInfo_receive => 'Odbiór';

  @override
  String get deviceInfo_telemetryDescription =>
      'Z Twojego radia, aktualizowana po otwarciu lub odświeżeniu strony';

  @override
  String get deviceInfo_asText => 'Jako tekst';

  @override
  String get deviceInfo_viewAsText => 'Pokaż jako tekst';

  @override
  String get deviceInfo_copied => 'Skopiowano informacje o urządzeniu';

  @override
  String get deviceInfo_saved => 'Zapisano informacje o urządzeniu';

  @override
  String get deviceInfo_reportGenerated => 'Wygenerowano';

  @override
  String get deviceInfo_protocolVersion => 'Wersja protokołu';

  @override
  String get deviceInfo_customVars => 'Zmienne niestandardowe';

  @override
  String get deviceInfo_maxTxPower => 'Maks. moc TX';

  @override
  String get deviceInfo_noiseFloor => 'Poziom szumów';

  @override
  String get deviceInfo_lastRssi => 'Ostatni RSSI';

  @override
  String get deviceInfo_lastSnr => 'Ostatni SNR';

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
      other: '$days dnia',
      many: '$days dni',
      few: '$days dni',
      one: '$days dzień',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godziny',
      many: '$hours godzin',
      few: '$hours godziny',
      one: '$hours godzina',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dnia',
      many: '$days dni',
      few: '$days dni',
      one: '$days dzień',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godziny',
      many: '$hours godzin',
      few: '$hours godziny',
      one: '$hours godzina',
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
  String get deviceInfo_app => 'Aplikacja';

  @override
  String get shareContact_title => 'Udostępnij kontakt';

  @override
  String get shareContact_scanHint => 'Zeskanuj, aby dodać ten kontakt';

  @override
  String get shareContact_copyKey => 'Kopiuj klucz';

  @override
  String get shareContact_shareFailed => 'Nie udało się udostępnić kontaktu';

  @override
  String get shareContact_info =>
      'Aby pisać z kimś bezpośrednio, ta osoba musi mieć Cię w kontaktach, a Ty ją w swoich.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Dołączyć do #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'To dodaje publiczny kanał hashtag. Każdy może do niego dołączyć.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'To dodaje kanał hashtag społeczności $community. Tylko członkowie tej społeczności mogą dołączyć.';
  }

  @override
  String get chat_joinHashtagAction => 'Dołącz';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Nie udało się dołączyć do #$tag';
  }

  @override
  String get mention_suggestions => 'Podpowiedzi wzmianek';

  @override
  String get mention_recent => 'Ostatnie';

  @override
  String get repeater_deviceInfoSubtitle =>
      'Oprogramowanie i informacje o operatorze';

  @override
  String get repeaterInfo_operatorInfo => 'Informacje o operatorze';

  @override
  String get repeaterInfo_firmwareCopied => 'Skopiowano wersję oprogramowania';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Oparte na MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Kompilacja $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied =>
      'Skopiowano informacje o operatorze';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Brak odpowiedzi od przekaźnika';

  @override
  String get repeaterInfo_needsFirmware =>
      'Oprogramowanie tego przekaźnika nie udostępnia wersji ani informacji o operatorze. Wymagana jest wersja v1.12 lub nowsza.';

  @override
  String get repeaterInfo_adminDetails => 'Szczegóły dla administratora';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Pobierane dopiero po dotknięciu';

  @override
  String get repeaterInfo_tapToLoad => 'Dotknij, aby pobrać';

  @override
  String get repeaterInfo_lastReset => 'Ostatni restart';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Wyłączenie: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Niedostępne w tym oprogramowaniu';

  @override
  String get repeaterInfo_notOnBoard => 'Niedostępne na tej płytce';

  @override
  String get repeaterInfo_power => 'Zasilanie';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Panel słoneczny: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Zewnętrzne: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Ładowanie: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: brak odpowiedzi';
  }

  @override
  String get common_yes => 'Tak';

  @override
  String get common_no => 'Nie';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Nieustawione';

  @override
  String get mcoimg_drawAction => 'Narysuj obraz (MCOimg)';

  @override
  String get mcoimg_received => 'Odebrano obraz';

  @override
  String get mcoimg_cannotSend => 'MCOimg nie mieści się w jednym pakiecie';

  @override
  String get mcoimg_saved => 'Obraz zapisany';

  @override
  String get mcoimg_startTitle => 'Wyślij rysunek';

  @override
  String get mcoimg_drawNew => 'Narysuj nowy MCOimg';

  @override
  String get mcoimg_drawShapes => 'Rysuj kształtami i tekstem';

  @override
  String get mcoimg_importPicture => 'Importuj zdjęcie';

  @override
  String get mcoimg_couldNotReadImage => 'Nie można odczytać tego obrazu';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes B)';
  }

  @override
  String get mcoimg_importTitle => 'Importuj obraz';

  @override
  String get mcoimg_size => 'Rozmiar';

  @override
  String get mcoimg_palette => 'Paleta';

  @override
  String get mcoimg_paletteMonochrome => 'Monochromatyczna';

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
    return 'Użyto: $profile, $width × $height, aby zmieścić się w jednym pakiecie';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget B · 1 pakiet';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget B · 1 pakiet · NIE MIEŚCI SIĘ';
  }

  @override
  String get mcoimg_useInEditor => 'Użyj w edytorze';

  @override
  String get mcoimg_transportChannelData => 'Dane kanału';

  @override
  String get mcoimg_transportChannelText => 'Tekst kanału';

  @override
  String get mcoimg_transportDirectMessage => 'Wiadomość bezpośrednia';

  @override
  String get mcoimg_sendTitle => 'Wyślij MCOimg';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget B';
  }

  @override
  String get mcoimg_airtime => 'Czas w eterze';

  @override
  String get mcoimg_airtimeUnknown => 'nieznany';

  @override
  String get mcoimg_conversionWarning =>
      'To kodowanie przekształca rysunek; kolory lub możliwość edycji mogą się zmienić.';

  @override
  String get mcoimg_doesNotFit => 'Nie mieści się';

  @override
  String get mcoimg_saveAsPng => 'Zapisz jako PNG';

  @override
  String get mcoimg_copyPayload => 'Kopiuj dane';

  @override
  String get mcoimg_payloadCopied => 'Dane obrazu skopiowane';

  @override
  String get mcoimg_unsupportedFormat => 'Nieobsługiwany format obrazu';

  @override
  String get mcoimg_decodeFailed => 'Nie można pokazać tego obrazu';

  @override
  String get mcoimg_editorTitle => 'Rysuj MCOimg';

  @override
  String get mcoimg_textTitle => 'Tekst';

  @override
  String get mcoimg_textHint => 'Tekst do narysowania';

  @override
  String get mcoimg_canvasSize => 'Rozmiar płótna';

  @override
  String get mcoimg_previewAndSend => 'Podgląd i wysyłanie';

  @override
  String get mcoimg_toolPencil => 'Ołówek';

  @override
  String get mcoimg_toolEraser => 'Gumka';

  @override
  String get mcoimg_toolFill => 'Wypełnienie';

  @override
  String get mcoimg_toolPickColor => 'Wybierz kolor';

  @override
  String get mcoimg_toolDot => 'Punkt';

  @override
  String get mcoimg_toolLine => 'Linia';

  @override
  String get mcoimg_toolRectangle => 'Prostokąt';

  @override
  String get mcoimg_toolEllipse => 'Elipsa';

  @override
  String get mcoimg_redo => 'Ponów';

  @override
  String mcoimg_bytesOver(int bytes) {
    return 'Za dużo o $bytes B';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Szacowany czas w eterze (1 pakiet, to radio)';

  @override
  String get mcoimg_encoding => 'Kodowanie…';

  @override
  String get mcoimg_compressingFurther =>
      'Szukanie mniejszego kodowania. Możesz już wysłać.';

  @override
  String get mcoimg_senderNameUnknown =>
      'Wysyłanie będzie możliwe, gdy nazwa radia będzie znana.';

  @override
  String get mcoimg_radioDisconnected => 'Połącz radio, aby wysłać ten obraz.';

  @override
  String get mcoimg_previewFailed =>
      'To kodowanie nie zostało poprawnie odkodowane, więc nie można go wysłać.';

  @override
  String get mcoimg_encodeFailed =>
      'Nie można zakodować tego rysunku. Spróbuj użyć mniej kolorów lub mniej tekstu.';

  @override
  String get mcoimg_flattenToV3 =>
      'Spłaszcz do v3 (bez edycji, tekst zmieni się w piksele)';

  @override
  String get mcoimg_flattenWarning =>
      'Linie, kształty i tekst zmienią się w piksele. Odbiorcy nie mogą ich edytować.';

  @override
  String get mcoimg_keepEditing => 'Edytuj dalej';

  @override
  String get mcoimg_sendFailed =>
      'Obraz nie został wysłany. Twój rysunek został zachowany.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'Radio nie potwierdziło obrazu, więc mógł nie zostać wysłany. Twój rysunek został zachowany.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'Obraz już nie mieści się w jednym pakiecie. Twój rysunek został zachowany.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'Połączenie uległo zmianie. Sprawdź podgląd i wyślij ponownie.';

  @override
  String get mcoimg_imagePreview => 'Obraz';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Tekst oryginalny';

  @override
  String get mcoimg_sendFailedRow => 'Nie wysłano';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Niepotwierdzony';

  @override
  String get mcoimg_toolSelect => 'Zaznacz i przesuń';

  @override
  String get mcoimg_toolPan => 'Przesuń widok';

  @override
  String get mcoimg_toolPath => 'Ścieżka';

  @override
  String get mcoimg_toolWave => 'Krzywa';

  @override
  String get mcoimg_strokeColor => 'Kolor linii';

  @override
  String get mcoimg_fillColor => 'Kolor wypełnienia';

  @override
  String get mcoimg_noFill => 'Bez wypełnienia';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Grubość linii $width';
  }

  @override
  String get mcoimg_thinner => 'Cieńsza linia';

  @override
  String get mcoimg_thicker => 'Grubsza linia';

  @override
  String get mcoimg_closedShape => 'Kształt zamknięty';

  @override
  String get mcoimg_finishPath => 'Zakończ ścieżkę';

  @override
  String get mcoimg_layers => 'Warstwy';

  @override
  String get mcoimg_pixelLayer => 'Warstwa pikseli';

  @override
  String mcoimg_layerText(String text) {
    return 'Tekst: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Grupa';

  @override
  String get mcoimg_bringForward => 'Przesuń do przodu';

  @override
  String get mcoimg_sendBackward => 'Przesuń do tyłu';

  @override
  String get mcoimg_showLayer => 'Pokaż warstwę';

  @override
  String get mcoimg_hideLayer => 'Ukryj warstwę';

  @override
  String get mcoimg_hiddenNotSent =>
      'Ukryte warstwy zostają tutaj, ale nie są wysyłane.';

  @override
  String get mcoimg_applyStyle => 'Użyj bieżących kolorów i grubości';

  @override
  String get mcoimg_editText => 'Edytuj tekst';

  @override
  String get mcoimg_deeperCurve => 'Większe zakrzywienie';

  @override
  String get mcoimg_shallowerCurve => 'Mniejsze zakrzywienie';

  @override
  String get mcoimg_flipCurve => 'Odwróć krzywą';

  @override
  String get mcoimg_zoomIn => 'Powiększ';

  @override
  String get mcoimg_zoomOut => 'Pomniejsz';

  @override
  String get mcoimg_fitToView => 'Dopasuj do widoku';

  @override
  String get mcoimg_pixelGrid => 'Siatka pikseli';

  @override
  String get mcoimg_customSize => 'Własny rozmiar';

  @override
  String get mcoimg_width => 'Szerokość';

  @override
  String get mcoimg_height => 'Wysokość';

  @override
  String get mcoimg_sizeRange => 'od 1 do 256';

  @override
  String get mcoimg_apply => 'Zastosuj';

  @override
  String get mcoimg_pixelPresets => 'Rysunek z pikseli';

  @override
  String get mcoimg_vectorPresets => 'Kształty i tekst';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Skala szarości $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Szeroki zakres $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Bieżąca paleta';

  @override
  String get mcoimg_paletteRemapNote =>
      'Już narysowane kolory zmienią się na najbliższy kolor nowej palety.';

  @override
  String get mcoimg_customColor => 'Własny kolor';

  @override
  String get mcoimg_customColorRequested => 'Żądany';

  @override
  String get mcoimg_customColorNearest => 'Najbliższy w palecie';

  @override
  String get mcoimg_red => 'Czerwony';

  @override
  String get mcoimg_green => 'Zielony';

  @override
  String get mcoimg_blue => 'Niebieski';

  @override
  String get mcoimg_useColor => 'Użyj koloru';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Kolor $hex';
  }

  @override
  String get mcoimg_transparent => 'Przezroczysty';

  @override
  String get mcoimg_clearTitle => 'Wyczyścić płótno?';

  @override
  String get mcoimg_clearMessage =>
      'Wszystko, co narysowano, zostanie usunięte.';

  @override
  String get mcoimg_discardTitle => 'Odrzucić ten rysunek?';

  @override
  String get mcoimg_discardMessage => 'Zmiany w tym rysunku zostaną utracone.';

  @override
  String get mcoimg_discard => 'Odrzuć';

  @override
  String get mcoimg_tooManyColors =>
      'Ten rysunek używa już 64 kolorów. Wybierz kolor, który już jest użyty.';

  @override
  String get mcoimg_noTransparentColor =>
      'Każdy kolor tej palety występuje na obrazie, więc nie został żaden do oznaczenia jako przezroczysty.';

  @override
  String get mcoimg_transparencyDropped =>
      'Ta paleta nie ma wolnego koloru na przezroczystość, więc przezroczyste miejsca są teraz białe.';

  @override
  String get mcoimg_textUnsupported =>
      'Ten tekst zawiera znaki, których nie można wysłać.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Rozmiar tekstu $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'Pole sięga do prawej krawędzi';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Szerokość pola $width';
  }

  @override
  String get mcoimg_alignLeft => 'Do lewej';

  @override
  String get mcoimg_alignCenter => 'Do środka';

  @override
  String get mcoimg_alignRight => 'Do prawej';

  @override
  String get mcoimg_sizePending => 'Mierzenie rozmiaru…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget B · mieści się';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget B · za dużo o $over';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Płótno do rysowania, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Więcej opcji';

  @override
  String get mcoimg_textSheetTitle => 'Tekst';

  @override
  String get mcoimg_importTooLarge =>
      'To zdjęcie jest zbyt duże do zaimportowania';

  @override
  String get mcoimg_importCrop => 'Kadrowanie';

  @override
  String get mcoimg_cropAspectOriginal => 'Oryginalne';

  @override
  String get mcoimg_cropAspectSquare => 'Kwadrat';

  @override
  String get mcoimg_cropAspectFree => 'Dowolne';

  @override
  String get mcoimg_cropReset => 'Resetuj kadr';

  @override
  String get mcoimg_cropAreaLabel =>
      'Obszar kadrowania. Przeciągnij, aby go przesunąć, lub przeciągnij róg, aby zmienić rozmiar.';

  @override
  String get mcoimg_importPreview => 'Podgląd';

  @override
  String get mcoimg_importOriginal => 'Oryginał';

  @override
  String get mcoimg_importResult => 'Jak wysłane';

  @override
  String get mcoimg_importQuality => 'Rozmiar i kolory';

  @override
  String get mcoimg_scaling => 'Skalowanie';

  @override
  String get mcoimg_scalingPixelArt => 'Pixel art';

  @override
  String get mcoimg_scalingPhoto => 'Zdjęcie';

  @override
  String get mcoimg_scalingHelp =>
      'Pixel art zachowuje ostre krawędzie i dokładne kolory. Zdjęcie łączy sąsiednie piksele dla gładszych przejść.';

  @override
  String mcoimg_paletteColors(int count) {
    return 'Kolory: $count';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return 'Odcienie szarości: $count';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return 'Kolory: $count, zestaw rozszerzony';
  }

  @override
  String get mcoimg_paletteExact => 'Ta paleta zawiera każdy kolor obrazu.';

  @override
  String get mcoimg_transparency => 'Przezroczystość';

  @override
  String get mcoimg_transparencyHelp =>
      'Piksele MCOimg są albo całkowicie przezroczyste, albo pełne. Częściowo przezroczyste piksele stają się przezroczyste lub są mieszane z kolorem tła.';

  @override
  String get mcoimg_transparencyKeep => 'Zachowaj przezroczystość';

  @override
  String get mcoimg_transparencyFill => 'Wypełnij tło';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Przezroczyste poniżej $percent% krycia';
  }

  @override
  String get mcoimg_backgroundColor => 'Kolor tła';

  @override
  String get mcoimg_colorWhite => 'Biały';

  @override
  String get mcoimg_colorLightGray => 'Jasnoszary';

  @override
  String get mcoimg_colorDarkGray => 'Ciemnoszary';

  @override
  String get mcoimg_colorBlack => 'Czarny';

  @override
  String get mcoimg_colorRed => 'Czerwony';

  @override
  String get mcoimg_colorGreen => 'Zielony';

  @override
  String get mcoimg_colorBlue => 'Niebieski';

  @override
  String get mcoimg_colorYellow => 'Żółty';

  @override
  String get mcoimg_bytesLabel => 'Bajty';

  @override
  String get mcoimg_format => 'Format';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Aktualizowanie podglądu…';

  @override
  String get mcoimg_tryHarder => 'Szukaj dokładniej';

  @override
  String get mcoimg_tryHarderHelp =>
      'Szuka dłużej mniejszego kodowania. Może to chwilę potrwać.';

  @override
  String get mcoimg_tryingHarder => 'Dokładniejsze szukanie…';

  @override
  String get mcoimg_tooBigTitle => 'Za duży, by wysłać w obecnej postaci';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Przekracza limit jednego pakietu o $over B. Nadal możesz otworzyć go w edytorze i uprościć albo wybrać mniejszy rozmiar lub paletę.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Wyślij zamiast tego jako zdjęcie';

  @override
  String get mcoimg_optimizeToFit => 'Optymalizuj do jednego pakietu';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'Rysunek nie mieści się w jednym pakiecie. Wybierz wersję, która się zmieści. Nic się nie zmieni, dopóki jej nie wybierzesz.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Teraz';

  @override
  String get mcoimg_fitExactPalette => 'Te same kolory, mniejsza paleta';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Mniej kolorów: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Mniejszy: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Żadna mniejsza wersja się nie mieści. Uprość rysunek lub użyj mniej kolorów.';

  @override
  String get mcoimg_fitSearching => 'Szukanie wersji, które się zmieszczą…';

  @override
  String get mcoimg_useThisVersion => 'Użyj tej wersji';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes B';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name rozpoczął partię szachów z $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name zagrał $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name poddał się';
  }

  @override
  String get chess_noticeWatch => 'Oglądaj';

  @override
  String get appSettings_gameNotices => 'Powiadomienia o grach na kanałach';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Pokazuje partie szachów na czacie kanału. Możesz je ukryć dla jednego kanału w jego menu. Ukrycie nie przerywa gry.';

  @override
  String get channels_gameNotices => 'Powiadomienia o grach';

  @override
  String get channels_gameNoticesShown => 'Widoczne na tym kanale';

  @override
  String get channels_gameNoticesHidden => 'Ukryte na tym kanale';

  @override
  String get channels_gameNoticesDefault => 'Zgodnie z ustawieniem aplikacji';

  @override
  String get chess_moveConfirmTitle => 'Zagrać ten ruch?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Na pewno chcesz zagrać $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Zagraj';

  @override
  String get companionCli_title => 'CLI Companiona';

  @override
  String get companionCli_noReply => 'Nie otrzymano odpowiedzi.';

  @override
  String get companionCli_requiresFirmware =>
      'Wymaga firmware v1.18+ (kod wersji 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Uruchamiaj polecenia na tym radiu';

  @override
  String get settings_contactsAndPrivacy => 'Kontakty i prywatność';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Rozmiar tekstu czatu: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'Możesz też rozsunąć lub zsunąć dwa palce na czacie';

  @override
  String get appSettings_chatTextSizeSample =>
      'Tak będą wyglądać Twoje wiadomości.';

  @override
  String get appSettings_chatTextSizeReset => 'Przywróć domyślny rozmiar';

  @override
  String get chat_messagePrivately => 'Napisz prywatnie';

  @override
  String chat_senderNotHeard(String name) {
    return 'Nie odebrano jeszcze ogłoszenia od $name, więc nie można wysłać prywatnej wiadomości.';
  }

  @override
  String get chat_addSenderTitle => 'Dodać do kontaktów?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name nie ma w Twoich kontaktach. Dodać, aby wysłać prywatną wiadomość?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Który $name?';
  }

  @override
  String get chat_pickSenderSubtitle =>
      'Więcej niż jeden węzeł używa tej nazwy';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Kontakty pełne ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Wybierz kontakt do zastąpienia przez $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'Lista kontaktów jest pełna i wszystkie są ulubione. Najpierw usuń któryś.';

  @override
  String get chat_leastRecentlyActive => 'najdłużej nieaktywny';

  @override
  String get chat_replaceContactTitle => 'Zastąpić kontakt?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Usunąć $oldName z kontaktów radia i dodać $newName? Historia czatu z $oldName zostanie zachowana.';
  }

  @override
  String get chat_replaceContactConfirm => 'Zastąp';

  @override
  String get shareChannel_title => 'Udostępnij kanał';

  @override
  String get shareChannel_scanHint =>
      'Zeskanuj ten kod, aby dołączyć do kanału';

  @override
  String get shareChannel_warning =>
      'Każdy, kto ma ten kod, może czytać i pisać na tym kanale. Udostępniaj go tylko zaufanym osobom.';

  @override
  String get shareChannel_copyLink => 'Kopiuj link';

  @override
  String get shareChannel_linkCopied => 'Skopiowano link do kanału';

  @override
  String get shareChannel_shareFailed => 'Nie udało się udostępnić kanału';

  @override
  String channelSender_options(String name) {
    return 'Opcje dla $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Nie znaleziono radia';

  @override
  String get scanner_checkRadioOn => 'Czy radio jest włączone i blisko?';

  @override
  String get scanner_checkNotInUse =>
      'Czy jest już połączone z innym telefonem lub aplikacją? Najpierw je tam rozłącz.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Czy Bluetooth jest włączony i czy ta aplikacja może z niego korzystać?';

  @override
  String get scanner_scanFailedTitle => 'Skanowanie nie powiodło się';

  @override
  String get scanner_scanFailedMessage =>
      'Wyłącz i włącz Bluetooth, a potem dotknij Przeskanuj.';

  @override
  String get scanner_locationOffMessage =>
      'Ta wersja Androida wymaga Lokalizacji do wyszukiwania urządzeń Bluetooth. Włącz Lokalizację, a potem dotknij Przeskanuj.';

  @override
  String get scanner_notAllowedTitle =>
      'Ta aplikacja nie ma dostępu do Bluetooth';

  @override
  String get scanner_notAllowedMessage =>
      'Otwórz ustawienia urządzenia, zezwól tej aplikacji na Bluetooth, a potem ponownie dotknij Przeskanuj.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Otwórz ustawienia Androida, potem Aplikacje, potem tę aplikację i Uprawnienia. Zezwól na Urządzenia w pobliżu (w Androidzie 11 lub starszym zezwól na Lokalizację), a potem ponownie dotknij Przeskanuj.';

  @override
  String get login_passwordRejected =>
      'Hasło nie zostało przyjęte. Sprawdź je i spróbuj ponownie.';

  @override
  String get login_noAnswer =>
      'Brak odpowiedzi. Urządzenie może być wyłączone lub poza zasięgiem albo hasło jest błędne: na błędne hasło często nie ma odpowiedzi. Sprawdź hasło lub zmień tutaj trasowanie i spróbuj ponownie.';

  @override
  String get login_notSent =>
      'Nie udało się wysłać logowania. Sprawdź, czy radio jest nadal połączone, i spróbuj ponownie.';

  @override
  String get login_usingSavedPassword => 'Logowanie zapisanym hasłem…';

  @override
  String get snrIndicator_about =>
      'Ta ikona pokazuje, jak dobrze Twoje radio słyszy pobliskie przekaźniki. Więcej kresek to silniejszy sygnał.';

  @override
  String get snrIndicator_noneHeard =>
      'Twoje radio nie usłyszało jeszcze bezpośrednio żadnego przekaźnika. Gdy to nastąpi, pojawi się tu sygnał i możesz go dotknąć, aby zobaczyć listę.';

  @override
  String get contacts_showOnMap => 'Pokaż na mapie';

  @override
  String get contacts_myCode => 'Mój kod';

  @override
  String get nav_chats => 'Czaty';

  @override
  String get chats_search => 'Szukaj czatów i wiadomości';

  @override
  String get chats_filterPeople => 'Osoby';

  @override
  String get chats_noUnread => 'Brak nieprzeczytanych';

  @override
  String get chats_noPeople => 'Brak wiadomości z osobami';

  @override
  String get chats_noPeopleHint =>
      'Wybierz kontakt, do którego chcesz napisać. Rozmowy pojawią się tutaj.';

  @override
  String get chats_empty => 'Brak czatów';

  @override
  String get chats_emptyHint =>
      'Dotknij +, aby do kogoś napisać lub dodać kanał. Rozmowy pojawią się tutaj.';

  @override
  String get chats_new => 'Nowy czat lub kanał';

  @override
  String get chats_messageContact => 'Napisz do kontaktu';

  @override
  String get chats_noContactsHint =>
      'Najpierw dodaj kontakt, potem możesz do niego napisać.';

  @override
  String get chats_manageChannels => 'Zarządzaj kanałami';

  @override
  String get chats_pin => 'Przypnij na górze';

  @override
  String get chats_unpin => 'Odepnij';

  @override
  String get chats_pinned => 'Przypięte';

  @override
  String get chats_markAllReadConfirm =>
      'Oznaczyć wszystkie czaty i kanały jako przeczytane? Tego nie można cofnąć.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Wiadomości';

  @override
  String get chats_nothingFound => 'Nic nie znaleziono';

  @override
  String chats_showAll(int count) {
    return 'Pokaż wszystkie ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'Pokazano najnowsze wiadomości: $count. Wpisz więcej, aby zawęzić wyszukiwanie.';
  }

  @override
  String get radioStats_dotHint =>
      'Kropka na górnym pasku miga, gdy radio nadaje lub odbiera.';

  @override
  String get pathTrace_notAvailableHint =>
      'Któryś węzeł na trasie może być poza zasięgiem lub wyłączony.';

  @override
  String get settingsSearch_hint => 'Szukaj w ustawieniach';

  @override
  String get settingsSearch_noResults => 'Brak pasujących ustawień';

  @override
  String get settingsSearch_wordsNodeName =>
      'moja nazwa, pseudonim, nick, imię, zmień nazwę';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, częstotliwość, zasięg, preset, pasmo, kanał radiowy';

  @override
  String get settingsSearch_wordsTxPower =>
      'siła sygnału, nadawanie, nadajnik, zasięg, słaby sygnał';

  @override
  String get settingsSearch_wordsLocation =>
      'położenie, pozycja, GPS, współrzędne, gdzie jestem';

  @override
  String get settingsSearch_wordsShareLocation =>
      'udostępnij położenie, ukryj położenie, pozycja, śledzenie, GPS, prywatność';

  @override
  String get settingsSearch_wordsTelemetry =>
      'czujniki, temperatura, bateria, pomiary, wilgotność';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'dodawaj ludzi, nowe osoby, nowe kontakty, znajomi, samoczynnie';

  @override
  String get settingsSearch_wordsTheme =>
      'tryb ciemny, tryb nocny, tryb jasny, wygląd, czarne tło';

  @override
  String get settingsSearch_wordsColorTheme =>
      'kolory, barwy, styl, tło, wygląd';

  @override
  String get settingsSearch_wordsTextSize =>
      'czcionka, większy tekst, duże litery, powiększenie, zoom';

  @override
  String get settingsSearch_wordsLanguage =>
      'zmień język, polski, angielski, mowa';

  @override
  String get settingsSearch_wordsNotifications =>
      'alerty, dźwięki, wycisz, cisza, dzwonek';

  @override
  String get settingsSearch_wordsImages =>
      'obrazki, zdjęcia, fotki, aparat, obrazy';

  @override
  String get settingsSearch_wordsBattery =>
      'procent baterii, zły poziom baterii, naładowanie, akumulator, ogniwo';

  @override
  String get settingsSearch_wordsUnits =>
      'kilometry, mile, odległość, metry, stopy, dystans';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'pobierz mapę, zapisz mapę, bez internetu, mapa bez sieci, ściągnij';

  @override
  String get settingsSearch_wordsMapType =>
      'satelita, styl mapy, rodzaj mapy, topograficzna, widok mapy';

  @override
  String get settingsSearch_wordsFilter =>
      'spam, blokuj, ukryj wiadomości, śmieci, wycisz słowa';

  @override
  String get settingsSearch_wordsTranslation =>
      'przetłumacz wiadomości, obcy język, tłumacz, przekład';

  @override
  String get settingsSearch_wordsBackup =>
      'zapisz dane, przenoszenie, nowy telefon, import, eksport, kopia danych';

  @override
  String get settingsSearch_wordsReboot =>
      'restart, reset, zawieszone, nie odpowiada, uruchom ponownie';

  @override
  String get settingsSearch_wordsDelete =>
      'skasuj, wyczyść, wymaż, reset, kasowanie';

  @override
  String get settingsSearch_wordsClock =>
      'zegar, zła godzina, data, czas, ustaw godzinę';

  @override
  String get settingsSearch_wordsLogs =>
      'zgłoś problem, rozwiązywanie problemów, diagnostyka, błędy, logi';

  @override
  String get settingsSearch_wordsAbout => 'wersja, licencje, pomoc, informacje';

  @override
  String get radioStats_noRepeaters => 'Brak w ciągu ostatnich 30 minut';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pakietu',
      many: '$countString pakietów',
      few: '$countString pakiety',
      one: '1 pakiet',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Usłyszane przekaźniki';

  @override
  String get repeatersHeard_info =>
      'Przekaźniki usłyszane przez radio w ciągu ostatnich 30 minut (ogłoszenia, pakiety flood i odpowiedzi na skanowanie)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Przekaźniki ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Sortuj: $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString z $totalString';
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
      other: '$countString z $totalString pakietów',
      many: '$countString z $totalString pakietów',
      few: '$countString z $totalString pakietów',
      one: '$countString z 1 pakietu',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first lub $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first lub $count innych',
      many: '$first lub $count innych',
      few: '$first lub $count inne',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Który?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Te kontakty mają wspólne ID $id, więc aplikacja nie wie, który z nich usłyszało radio';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Identyfikacja przekaźników';

  @override
  String get repeatersHeard_identifyDescription =>
      'Prosi przekaźniki w zasięgu o zgłoszenie się, aby pokazać też te ciche i nazwać te ze wspólnym ID';

  @override
  String get repeatersHeard_identifySend => 'Wyślij żądanie';

  @override
  String get repeatersHeard_identifySent =>
      'Żądanie wysłane. Odpowiedzi mogą dotrzeć po kilku sekundach.';

  @override
  String get repeatersHeard_sortPackets => 'Pakiety';

  @override
  String get repeatersHeard_sortLastHeard => 'Ostatnio usłyszane';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Usłyszane pakiety';

  @override
  String packetsHeard_description(int count) {
    return 'Najnowsze na górze. Aplikacja przechowuje ostatnie $count';
  }

  @override
  String get packetsHeard_empty =>
      'Tu pojawią się pakiety usłyszane przez radio';

  @override
  String get packetsHeard_noMatches => 'Żaden pakiet nie pasuje do filtra';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nowego',
      many: '$count nowych',
      few: '$count nowe',
      one: '1 nowy',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pokaż $count nowego pakietu',
      many: 'Pokaż $count nowych pakietów',
      few: 'Pokaż $count nowe pakiety',
      one: 'Pokaż 1 nowy pakiet',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Pakiety';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Pakiety ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Pakiety ($shown z $total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return 'w $minutes min';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return 'w $duration';
  }

  @override
  String get packetsHeard_duplicates => 'Powtórzenia';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent% z $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Pokaż tylko pakiety usłyszane więcej niż raz';

  @override
  String get packetsHeard_averageHops => 'Śr. skoków';

  @override
  String packetsHeard_maxHops(int count) {
    return 'maks. $count';
  }

  @override
  String get packetsHeard_perMinute => 'Na minutę';

  @override
  String get packetsHeard_average => 'śr.';

  @override
  String get packetsHeard_types => 'Typy';

  @override
  String get packetsHeard_tapToFilter => 'Dotknij, aby filtrować';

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
  String get packetsHeard_clearFilter => 'Wyczyść filtr';

  @override
  String get packetsHeard_typeAdvert => 'Ogłoszenie';

  @override
  String get packetsHeard_typeChannelMessage => 'Wiadomość kanału';

  @override
  String get packetsHeard_typeChannelData => 'Dane kanału';

  @override
  String get packetsHeard_typeDirectMessage => 'Wiadomość prywatna';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Ścieżka';

  @override
  String get packetsHeard_typeTrace => 'Śledzenie';

  @override
  String get packetsHeard_typeRequest => 'Żądanie';

  @override
  String get packetsHeard_typeResponse => 'Odpowiedź';

  @override
  String get packetsHeard_typeAnonRequest => 'Żądanie anonimowe';

  @override
  String get packetsHeard_typeControl => 'Sterowanie';

  @override
  String get packetsHeard_typeMultipart => 'Wieloczęściowy';

  @override
  String get packetsHeard_typeRaw => 'Surowe';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Typ $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Nieczytelny';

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
    return 'Usłyszano $number z $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Powtórzenie $number';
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
  String get packetsHeard_via => 'przez';

  @override
  String packetsHeard_moreHops(int count) {
    return 'jeszcze $count';
  }

  @override
  String get packetsHeard_markYours => 'Twój';

  @override
  String get packetsHeard_markYourScan => 'Twój skan';

  @override
  String get packetsHeard_markNew => 'Nowy';

  @override
  String get packetsHeard_markBadSignature => 'Zły podpis';

  @override
  String get packetsHeard_otherChannel => 'Inny kanał';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Kanał $hash';
  }

  @override
  String get packetsHeard_encrypted => 'zaszyfrowany';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Zdjęcie od $sender · część $part z $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Zdjęcie od $sender · część naprawcza';
  }

  @override
  String get packetsHeard_picture => 'Zdjęcie';

  @override
  String packetsHeard_dataType(String type) {
    return 'Typ danych $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Potwierdza Twoją wiadomość';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'części',
      many: 'części',
      few: 'części',
      one: 'część',
    );
    return 'jeszcze $count $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'skoku',
      many: 'skoków',
      few: 'skoków',
      one: 'skoku',
    );
    return '$done z $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'ukończono';

  @override
  String get packetsHeard_discoverRequest => 'Żądanie wykrycia';

  @override
  String get packetsHeard_discoverAnswer => 'Odpowiedź na wykrycie';

  @override
  String packetsHeard_tag(String tag) {
    return 'tag $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'usłyszał nas z $snr';
  }

  @override
  String get packetsHeard_time => 'Czas';

  @override
  String get packetsHeard_path => 'Ścieżka';

  @override
  String get packetsHeard_pathZeroHop => 'Usłyszany bezpośrednio od nadawcy';

  @override
  String get packetsHeard_route => 'Trasa';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'skoku',
      many: 'skoków',
      few: 'skoki',
      one: 'skok',
    );
    return 'jeszcze $count $_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'region $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Nieznany region';

  @override
  String get packetsHeard_regionNowhere => 'Nieprzekazywany';

  @override
  String get packetsHeard_allRegions => 'wszystkie regiony';

  @override
  String get packetsHeard_signal => 'Sygnał';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Pierwszy odbiór';

  @override
  String get packetsHeard_sentAt => 'Wysłano';

  @override
  String get packetsHeard_compression => 'Kompresja';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Klucz';

  @override
  String get packetsHeard_name => 'Nazwa';

  @override
  String get packetsHeard_location => 'Lokalizacja';

  @override
  String get packetsHeard_locationNotShared => 'Nieudostępniona';

  @override
  String get packetsHeard_signedAt => 'Podpisano';

  @override
  String get packetsHeard_snrPerHop => 'SNR na skok';

  @override
  String get packetsHeard_bytes => 'Bajty';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bajta',
      many: 'bajtów',
      few: 'bajty',
      one: 'bajt',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return 'około $ms ms w eterze';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'około $seconds s w eterze';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Nagłówek',
      'transportCodes': 'Kody transportowe',
      'pathLength': 'Długość ścieżki',
      'path': 'Ścieżka',
      'snrs': 'SNR',
      'destination': 'Cel',
      'source': 'Źródło',
      'senderKey': 'Klucz nadawcy',
      'mac': 'MAC',
      'encrypted': 'Zaszyfrowane',
      'channelHash': 'Hash kanału',
      'publicKey': 'Klucz publiczny',
      'timestamp': 'Znacznik czasu',
      'signature': 'Podpis',
      'flags': 'Flagi',
      'location': 'Lokalizacja',
      'features': 'Funkcje',
      'name': 'Nazwa',
      'ackCode': 'Kod ACK',
      'multipart': 'Części',
      'tag': 'Tag',
      'authCode': 'Kod autoryzacji',
      'traceFlags': 'Flagi',
      'traceRoute': 'Trasa',
      'controlType': 'Podtyp',
      'typeFilter': 'Filtr typów',
      'since': 'Od',
      'snr': 'SNR',
      'key': 'Klucz',
      'other': 'Dane',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Transport Flood',
      'flood': 'Flood',
      'direct': 'Bezpośrednio',
      'other': 'Transport bezpośrednio',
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
      other: 'bajta',
      many: 'bajtów',
      few: 'bajty',
      one: 'bajt',
    );
    return '$count x $width $_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    return 'ID $width-bajtowe';
  }

  @override
  String get packetsHeard_decrypted => 'odszyfrowany';

  @override
  String get packetsHeard_signatureValid => 'Zgodny z kluczem';

  @override
  String get packetsHeard_sinceAny => 'Kiedykolwiek';

  @override
  String get packetsHeard_copyAll => 'Kopiuj wszystko';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Kopiuj: $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return 'Skopiowano: $name';
  }

  @override
  String get packetsHeard_bytesCopied => 'Skopiowano bajty pakietu';

  @override
  String get packetsHeard_openContact => 'Otwórz kontakt';

  @override
  String get packetsHeard_viewPath => 'Pokaż ścieżkę';

  @override
  String get radioStats_sectionRepeaters => 'Widziane przekaźniki';

  @override
  String get radioStats_settingsSummary =>
      'Sygnał, pakiety, przekaźniki i czas w eterze';

  @override
  String get radioStats_noReply =>
      'Radio jeszcze nie odpowiedziało. Statystyki radiowe wymagają oprogramowania companion v1.11 lub nowszego';

  @override
  String radioStats_signalDescription(String span) {
    return 'Poziom szumów i pakiety usłyszane przez radio, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Poziom szumów i RSSI pakietów, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Poziom szumów od $min do $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'RSSI pakietów od $min do $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Poziom szumów';

  @override
  String get radioStats_legendPackets => 'RSSI pakietów';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get radioStats_axisNow => 'teraz';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'pakiety na minutę';

  @override
  String get radioStats_axisSecondsPerMinute => 'sekundy w eterze na minutę';

  @override
  String get radioStats_sectionPackets => 'Ostatnie pakiety';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Pakiety usłyszane przez radio, $span';
  }

  @override
  String get radioStats_lastPacket => 'Ostatni pakiet';

  @override
  String radioStats_secondsAgo(int seconds) {
    return '${seconds}s temu';
  }

  @override
  String get radioStats_heard => 'Usłyszane';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes min';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Pakiety usłyszane w każdej minucie, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Najwięcej w minucie: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Brak w ciągu ostatnich $minutes min';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Przekaźniki usłyszane przez radio, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString więcej';
  }

  @override
  String get radioStats_timeOnAir => 'Czas w eterze';

  @override
  String radioStats_averageOver(int minutes) {
    return 'średnio z $minutes min';
  }

  @override
  String get radioStats_averageSinceStart => 'średnio, od startu';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Czas nadawania i odbioru radia, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Czas w eterze od startu';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Sumy od uruchomienia radia $duration temu';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return 'ostatnie $minutes min';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return 'ostatnie $seconds s';
  }

  @override
  String get radioStats_accuracyNote =>
      'Dane są najdokładniejsze, gdy to okno jest otwarte (odczyt co 1 s zamiast co 30 s w tle)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Sekundy w eterze w każdej minucie, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Nadawanie $tx s, odbiór $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'poziom szumów ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets pakietu',
      many: '$packets pakietów',
      few: '$packets pakiety',
      one: '1 pakiet',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Żądania';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}s';
  }

  @override
  String get telemetry_shorterInterval => 'Krótszy interwał';

  @override
  String get telemetry_longerInterval => 'Dłuższy interwał';

  @override
  String get telemetry_fewerRequests => 'Mniej żądań';

  @override
  String get telemetry_moreRequests => 'Więcej żądań';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Wprowadź liczbę od $min do $max';
  }

  @override
  String get telemetry_start => 'Uruchom';

  @override
  String get telemetry_stop => 'Zatrzymaj';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Żądanie $current z $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Następne za ${seconds}s';
  }

  @override
  String get telemetry_autoWaiting => 'Oczekiwanie…';

  @override
  String get telemetry_autoNoReply => 'Brak odpowiedzi na ostatnie żądanie';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count żądania',
      many: '$count żądań',
      few: '$count żądania',
      one: '1 żądanie',
    );
    return 'Co ${seconds}s, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Zaktualizowano $time';
  }

  @override
  String get telemetry_history => 'Historia';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odpowiedzi od $time',
      many: '$count odpowiedzi od $time',
      few: '$count odpowiedzi od $time',
      one: '1 odpowiedź od $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'Wykresy pojawiają się od drugiej odpowiedzi';

  @override
  String get telemetry_moreRepliesHint =>
      'Wykresy pojawiają się od drugiej odpowiedzi. Uruchom automatyczne odświeżanie lub odśwież, aby zebrać więcej.';

  @override
  String get telemetry_noReplyTitle => 'Brak odpowiedzi';

  @override
  String get telemetry_rememberReplies => 'Zapamiętuj odpowiedzi';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Ostatnie $count odpowiedzi, z GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Nic jeszcze nie zapisano';

  @override
  String telemetry_savedSince(int count, String date) {
    return 'Zapisane: $count, od $date';
  }

  @override
  String get telemetry_clearSaved => 'Wyczyść zapisane odpowiedzi';

  @override
  String get telemetry_clearSavedTitle => 'Wyczyścić zapisane odpowiedzi?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spowoduje to usunięcie $count zapisanej odpowiedzi z tego węzła.',
      many: 'Spowoduje to usunięcie $count zapisanych odpowiedzi z tego węzła.',
      few: 'Spowoduje to usunięcie $count zapisanych odpowiedzi z tego węzła.',
      one: 'Spowoduje to usunięcie 1 zapisanej odpowiedzi z tego węzła.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle =>
      'Przestać zapamiętywać odpowiedzi?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Wyłączenie tej opcji usunie $count zapisanej odpowiedzi z tego węzła.',
      many:
          'Wyłączenie tej opcji usunie $count zapisanych odpowiedzi z tego węzła.',
      few:
          'Wyłączenie tej opcji usunie $count zapisane odpowiedzi z tego węzła.',
      one: 'Wyłączenie tej opcji usunie 1 zapisaną odpowiedź z tego węzła.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Wyłącz';

  @override
  String get telemetry_rangeVisit => 'Ta sesja';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia',
      many: '$count dni',
      few: '$count dni',
      one: '$count dzień',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Wszystkie';

  @override
  String get telemetry_table => 'Tabela';

  @override
  String get telemetry_charts => 'Wykresy';

  @override
  String get telemetry_joinDots => 'Połącz punkty';

  @override
  String telemetry_min(String value) {
    return 'Min. $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Śr. $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Maks. $value';
  }

  @override
  String get telemetry_visitsNote => 'Linia przerywana oznacza nową sesję.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji',
      many: '$count pozycji',
      few: '$count pozycje',
      one: '1 pozycja',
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
    return '$label: liczba odpowiedzi $count, od $min do $max, ostatnia $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Historia telemetrii';
}
