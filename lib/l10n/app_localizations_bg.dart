// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Контакти';

  @override
  String get nav_channels => 'Канали';

  @override
  String get nav_map => 'Карта';

  @override
  String get common_cancel => 'Отказ';

  @override
  String get common_ok => 'Добре';

  @override
  String get common_connect => 'Свържи се';

  @override
  String get common_unknownDevice => 'Неизвестно устройство';

  @override
  String get common_save => 'Запази';

  @override
  String get common_delete => 'Изтрий';

  @override
  String get common_deleteAll => 'Изтрий всичко';

  @override
  String get common_close => 'Затвори';

  @override
  String get common_done => 'Готово';

  @override
  String get common_edit => 'Редактирай';

  @override
  String get common_add => 'Добави';

  @override
  String get common_settings => 'Настройки';

  @override
  String get common_disconnect => 'Прекъсни';

  @override
  String get common_connected => 'Свързано';

  @override
  String get common_disconnected => 'Прекъснато';

  @override
  String get common_create => 'Създай';

  @override
  String get common_continue => 'Продължи';

  @override
  String get common_share => 'Сподели';

  @override
  String get common_copy => 'Копирай';

  @override
  String get common_retry => 'Опитай отново';

  @override
  String get common_hide => 'Скрий';

  @override
  String get common_remove => 'Изтрий';

  @override
  String get common_undo => 'Отмени';

  @override
  String get messageStatus_sent => 'Изпратено';

  @override
  String get messageStatus_delivered => 'Доставено';

  @override
  String get messageStatus_pending => 'Изпраща се';

  @override
  String get messageStatus_failed => 'Неуспешно изпращане';

  @override
  String get messageStatus_repeated => 'Повторно чуто';

  @override
  String get messageStatus_failedChannel =>
      'Вашето радио не успя да изпрати съобщението.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Още не е чуто през достатъчно повторители. Изпратено повторно $resends от $maxResends пъти.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Изпратено, но чуто обратно само през $hops от $required повторители. Възможно е съобщението да е стигнало по-нататък, отколкото вашето радио може да чуе.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Изпратено. Каналите не потвърждават доставката, затова това означава само че съобщението е изпратено от вашето радио.';

  @override
  String get messageStatus_sentDirect =>
      'Изпратено. Изчакване на потвърждение от контакта.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пъти',
      one: '1 път',
    );
    return 'Чуто повторно: $_temp0. Близките повторители предадоха съобщението нататък.';
  }

  @override
  String get urlImage_enable => 'Активиране на URL изображения';

  @override
  String get urlImage_possible =>
      'Възможно изображение от URL; активирайте го в Настройки.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Изключено в настройките на приложението';

  @override
  String get common_reboot => 'Рестартирай';

  @override
  String get common_loading => 'Зареждане...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Автоматично обновяване';

  @override
  String get common_interval => 'Интервал';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'IP адрес';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Пристанище';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'Необходим е IP адрес.';

  @override
  String get tcpErrorPortInvalid => 'Портът трябва да бъде между 1 и 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Транспортът чрез TCP не се поддържа на тази платформа.';

  @override
  String get tcpErrorTimedOut => 'Връзката TCP изтекла.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Неуспешно е установено TCP връзката: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Изберете открития сериен уред и свържете директно към вашия MeshCore възел.';

  @override
  String get usbScreenStatus => 'Изберете USB устройство';

  @override
  String get usbScreenNote =>
      'USB серийната връзка е активна на поддържаните Android устройства и настолни платформи.';

  @override
  String get usbScreenEmptyState =>
      'Няма открити USB устройства. Включете едно и опитайте отново.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Няма открити USB устройства. Включете едно и то ще се появи тук.';

  @override
  String get usbErrorPermissionDenied => 'Не беше разрешено достъпът през USB.';

  @override
  String get usbErrorDeviceMissing =>
      'Избраното USB устройство вече не е налично.';

  @override
  String get usbErrorInvalidPort => 'Изберете валитно USB устройство.';

  @override
  String get usbErrorBusy =>
      'Друг мол за свързване през USB вече е в процес на изпълнение.';

  @override
  String get usbErrorNotConnected => 'Няма свързано USB устройство.';

  @override
  String get usbErrorOpenFailed =>
      'Не успях да отворя избраното USB устройство.';

  @override
  String get usbErrorConnectFailed =>
      'Не успях да се свържа с избраното USB устройство.';

  @override
  String get usbErrorUnsupported =>
      'USB серийната комуникация не се поддържа на тази платформа.';

  @override
  String get usbErrorAlreadyActive => 'USB връзката вече е активирана.';

  @override
  String get usbErrorNoDeviceSelected => 'Няма избран USB устройство.';

  @override
  String get usbErrorPortClosed => 'USB връзката не е активна.';

  @override
  String get usbErrorConnectTimedOut =>
      'Връзката прекъсна. Уверете се, че устройството има софтуер за USB връзка.';

  @override
  String get usbFallbackDeviceName =>
      'Устройство за четене на уеб серийни данни';

  @override
  String get usbStatus_searching => 'Търсене на USB устройства...';

  @override
  String usbConnectionFailed(String error) {
    return 'Неуспешно свързване през USB: $error';
  }

  @override
  String get scanner_scanning => 'Сканиране за устройства...';

  @override
  String get scanner_connecting => 'Свързвам се...';

  @override
  String get scanner_disconnecting => 'Изключване...';

  @override
  String get scanner_notConnected => 'Не е свързан';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Свързано с $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Търсене на устройства MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Докоснете „Сканирай“, за да намерите устройства MeshCore.';

  @override
  String scanner_connectionFailed(String error) {
    return 'Връзката не успя: $error';
  }

  @override
  String get scanner_stop => 'Спрете';

  @override
  String get scanner_scan => 'Сканирай';

  @override
  String get scanner_bluetoothOff => 'Bluetooth е изключен.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Моля, активирайте Bluetooth, за да сканирате за устройства.';

  @override
  String get scanner_browserCannotConnect =>
      'Този браузър не може да се свърже с радио';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Отворете тази страница през HTTPS в Chrome или Edge на компютър или в Chrome на Android. Или използвайте приложението MeshCore Open.';

  @override
  String get scanner_enableBluetooth => 'Активирайте Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Нуждаете се от нов възел?';

  @override
  String get scanner_getNodeBody =>
      'Колкото портфейл, работи с MeshCore, двулентов GPS, водоустойчив, батерия за 5 дни.';

  @override
  String get scanner_getNodeAction => 'Вземете го тук';

  @override
  String get scanner_getNodeDisclosure =>
      'Партньорска връзка: всяка покупка подкрепя MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Функцията Bluetooth не е налична в този браузър или на това устройство. Свържете се чрез USB вместо това.';

  @override
  String get scanner_webNoAnswer =>
      'Няма отговор от радиото. Уверете се, че е включено, в обхват и не е свързано с друго устройство. Ако преди е било сдвоено с това устройство, премахнете го от настройките за Bluetooth на системата и опитайте отново.';

  @override
  String get scanner_webPairingFailed =>
      'Сдвояването не завърши. Опитайте отново и въведете PIN кода на радиото, когато системата го поиска.';

  @override
  String get scanner_webPickAgain =>
      'Браузърът вече не намира радиото. Докоснете „Сканирай“ и го изберете отново.';

  @override
  String get device_quickSwitch => 'Бързо превключване';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Настройки';

  @override
  String get settings_deviceInfo => 'Информация за устройството';

  @override
  String get settings_appSettings => 'Настройки на приложението';

  @override
  String get settings_appSettingsSubtitle =>
      'Уведомления, съобщения и предпочитания за карта';

  @override
  String get settings_exportData => 'Експорт на данни';

  @override
  String get settings_exportSubtitle => 'Отметки и местоположения на контакти';

  @override
  String get backupRestore_title => 'Резервно копие';

  @override
  String get backupRestore_backupSubtitle =>
      'Запазва данните на приложението и настройките на радиото във файл';

  @override
  String get backupRestore_restoreTitle => 'Възстанови резервно копие';

  @override
  String get backupRestore_restoreSubtitle =>
      'Зарежда данните на приложението и настройките на радиото от файл';

  @override
  String get backupRestore_backupWarning =>
      'Резервните копия може да съдържат частния ключ на радиото, ключовете на каналите, историята на съобщенията, запазените пароли и API ключове. Пазете файла на сигурно място.';

  @override
  String get backupRestore_passwordOptional =>
      'По избор: паролата шифрова файла. Без парола файлът се запазва нешифрован.';

  @override
  String get backupRestore_importUnavailable =>
      'Проверете паролата или изберете поддържан файл с резервно копие.';

  @override
  String get backupRestore_unsupportedFile =>
      'Файлът не е поддържано резервно копие.';

  @override
  String get backupRestore_restoreInfo =>
      'Възстановените елементи заменят наличното в приложението и на радиото. Повечето елементи изискват свързано радио.';

  @override
  String get backupRestore_fileHeader => 'Файл с резервно копие';

  @override
  String get backupRestore_chooseFile => 'Отвори файл';

  @override
  String get backupRestore_chooseFileHint =>
      'Докоснете, за да отворите файл с резервно копие';

  @override
  String get backupRestore_deviceName => 'Име на устройството';

  @override
  String get backupRestore_privateKey => 'Частен ключ (чувствителен)';

  @override
  String get backupRestore_publicKey => 'Публичен ключ';

  @override
  String get backupRestore_radioSettings => 'Настройки на радиото';

  @override
  String get backupRestore_regions => 'Региони';

  @override
  String get backupRestore_location => 'Местоположение';

  @override
  String get backupRestore_contactSettings => 'Настройки на контактите';

  @override
  String get backupRestore_privacySettings => 'Настройки за поверителност';

  @override
  String get backupRestore_contactsData => 'Контакти';

  @override
  String get backupRestore_perContactSettings => 'Настройки за всеки контакт';

  @override
  String get backupRestore_contactGroups => 'Групи контакти';

  @override
  String get backupRestore_contactHistory => 'История на контактите';

  @override
  String get backupRestore_channelsData => 'Канали';

  @override
  String get backupRestore_channelFilters =>
      'Настройки на филтъра за съобщения';

  @override
  String get backupRestore_channelSettings => 'Настройки на каналите';

  @override
  String get backupRestore_communities => 'Общности';

  @override
  String get backupRestore_channelHistory => 'История на каналите';

  @override
  String get backupRestore_appSettings => 'Настройки на приложението';

  @override
  String get backupRestore_ipfsKey => 'API ключ за IPFS (чувствителен)';

  @override
  String get backupRestore_stadiaMapKey =>
      'API ключ за Stadia Maps (чувствителен)';

  @override
  String get backupRestore_contacts => 'Контакти';

  @override
  String get backupRestore_discoveredContacts => 'Открити контакти';

  @override
  String get backupRestore_bookmarks => 'Отметки';

  @override
  String get backupRestore_messages => 'Съобщения';

  @override
  String get backupRestore_itemsHeader => 'Елементи';

  @override
  String get backupRestore_selectAll => 'Избери всички';

  @override
  String get backupRestore_channels => 'Канали';

  @override
  String get backupRestore_backup => 'Създай резервно копие';

  @override
  String get backupRestore_restore => 'Възстанови избраното';

  @override
  String get backupRestore_backupComplete =>
      'Файлът с резервно копие е създаден.';

  @override
  String get backupRestore_restoreComplete =>
      'Възстановяването приключи. Свържете се отново, ако сте възстановили идентичността на радиото.';

  @override
  String get backupRestore_missingModelsTitle => 'Моделите не са изтеглени';

  @override
  String get backupRestore_missingModelsMessage =>
      'Възстановените настройки избират модели, които не са налични на това устройство. Да се изтеглят ли сега?';

  @override
  String get backupRestore_downloadModels => 'Изтегли модели';

  @override
  String get backupRestore_downloading => 'Изтегляне…';

  @override
  String get backupRestore_cancelDownload => 'Отмени изтеглянето';

  @override
  String backupRestore_failed(String error) {
    return 'Операцията с резервно копие е неуспешна: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'Файлът с резервно копие е по-голям от лимита от 100 MB.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      'Да се замени ли идентичността на радиото?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Това заменя частния ключ на свързаното радио и променя идентичността му. Продължете само ако е нарочно.';

  @override
  String get backupRestore_confirmRestoreTitle =>
      'Да се възстановят ли избраните елементи?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'Избраните елементи заменят текущите в приложението и на радиото. Това не може да бъде отменено.';

  @override
  String get settings_nodeSettings => 'Настройки на възела';

  @override
  String get settings_nodeName => 'Име на възела';

  @override
  String get settings_nodeNameNotSet => 'Не е зададено';

  @override
  String get settings_nodeNameHint => 'Въведете име на възел';

  @override
  String get nodeName_info =>
      'Всеки байт от името ви отнема един байт от каналните съобщения. Кирилските букви, специалните символи и емоджи заемат повече от един байт.';

  @override
  String get nodeName_messageLength => 'Дължина на съобщението';

  @override
  String get nodeName_channelMessages => 'Канални съобщения';

  @override
  String get nodeName_channelMessagesSubtitle => 'Името ви ги скъсява';

  @override
  String get nodeName_directMessages => 'Лични съобщения';

  @override
  String get nodeName_directMessagesSubtitle => 'Името ви не им влияе';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count байта налични',
      one: '1 байт наличен',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count байта над лимита',
      one: '1 байт над лимита',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Името е актуализирано';

  @override
  String get settings_radioSettings => 'Настройки на радиопредавателя';

  @override
  String get settings_radioSettingsSubtitle =>
      'Честота, мощност, разпространяващ фактор';

  @override
  String get settings_unsavedChangesMessage =>
      'Имате промени, които не са запазени в радиопредавателя.';

  @override
  String get settings_radioSettingsUpdated =>
      'Радио настройките са актуализирани';

  @override
  String get settings_radioSettingsNotApplied =>
      'Радиото не приложи тези настройки';

  @override
  String get settings_pathHashModeNotApplied =>
      'Настройките на радиото бяха приложени, но радиото не потвърди новия размер на хеша на пътя';

  @override
  String get settings_regionSettings => 'Региони';

  @override
  String get settings_regionSettingsSubtitle =>
      'Управляне на хранилищни региони';

  @override
  String get settings_regionEmptyExplanation =>
      'Регионите ограничават разпространяването на съобщения само от повторители в определена област. Вземете ги от близките повторители или добавете по име.';

  @override
  String get settings_regionFetchFromRepeaters => 'Вземи от повторителите';

  @override
  String get settings_regionDefault => 'Регион по подразбиране';

  @override
  String get settings_regionDefaultSubtitle =>
      'Използва се от канали без собствен регион';

  @override
  String get settings_regionDefaultNone => 'Няма';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'По подразбиране на радиото ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Без регион (без ограничение)';

  @override
  String get settings_regionRadioDefault => 'Регион на радиото по подразбиране';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Запазва се на радиото. Използва се от flood съобщения без регион — от това и от всяко друго приложение, свързано с радиото.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Регионът на радиото по подразбиране е обновен';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Регионът на радиото по подразбиране не можа да се обнови';

  @override
  String get settings_regionManagement_screenTitle => 'Регионално управление';

  @override
  String get settings_regionNameHint => 'Възразна название на региона';

  @override
  String get settings_regionAddRegion => 'Добавете регион';

  @override
  String get settings_regionFetchRegions => 'Извън рептерите от региони';

  @override
  String get settings_regionFetchRegionsFail =>
      'Не бъде открити никако региони';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Тата регион е уже добавена';

  @override
  String get settings_regionName => 'Регионноименоване';

  @override
  String get settings_regionDeleted => 'Регион отстранен';

  @override
  String get settings_deleteRegion => 'Удаляне на регион';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Състрясна: отпиште \"$region\" от списка региони?';
  }

  @override
  String get settings_location => 'Местоположение';

  @override
  String get settings_locationSubtitle => 'GPS координати';

  @override
  String get location_coordinates => 'Координати';

  @override
  String get location_coordinatesDescription =>
      'Позицията на вашия възел. Показва се на картата, използва се при споделяне на местоположението ви и се изпраща в обявите, когато „Място на обявата“ е включено (Настройки на поверителността).';

  @override
  String get location_pickOnMap => 'Избор от картата';

  @override
  String get locationPicker_hint =>
      'Плъзнете картата или докоснете, за да поставите маркера.';

  @override
  String get locationPicker_useLocation => 'Използвай това местоположение';

  @override
  String get settings_locationUpdated => 'Местоположението е актуализирано';

  @override
  String get settings_locationBothRequired =>
      'Въведете както географска ширина, така и географска дължина.';

  @override
  String get settings_locationInvalid => 'Невалидна ширина или дължина.';

  @override
  String get settings_locationGPSEnable => 'Активиране на GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Поддържа местоположението актуално чрез GPS на радиото.';

  @override
  String get settings_locationIntervalSec =>
      'Интервал на актуализиране (секунди)';

  @override
  String get settings_locationIntervalHelper => 'от 60 до 86399 секунди';

  @override
  String get settings_locationIntervalInvalid =>
      'Интервалът трябва да бъде поне 60 секунди и по-малко от 86400 секунди.';

  @override
  String get settings_latitude => 'Широчина';

  @override
  String get settings_longitude => 'Дължина';

  @override
  String get settings_contactSettings => 'Настройки за контакти';

  @override
  String get settings_contactSettingsSubtitle =>
      'Настройки за добавяне на контакти';

  @override
  String get settings_privacyMode => 'Режим на поверителност';

  @override
  String get settings_privacyModeSubtitle =>
      'Скриване на име/местоположение в обявите';

  @override
  String get settings_privacyModeToggle =>
      'Активирайте режим на поверителност, за да скриете името и местоположението си в обявите.';

  @override
  String get settings_privacyModeEnabled =>
      'Режим на поверителност е активиран';

  @override
  String get settings_privacyModeDisabled =>
      'Режим на поверителност е деактивиран';

  @override
  String get settings_privacy => 'Настройки на поверителността';

  @override
  String get settings_privacySubtitle =>
      'Контролирайте каква информация се споделя';

  @override
  String get settings_privacySettingsDescription =>
      'Изберете каква информация устройството ви споделя с другите.';

  @override
  String get settings_denyAll => 'Откажи всичко';

  @override
  String get settings_allowByContact => 'Позволи по флагове за контакт';

  @override
  String get settings_allowAll => 'Позволи всичко';

  @override
  String get settings_telemetryBaseMode => 'Базов режим на телеметрия';

  @override
  String get settings_telemetryLocationMode =>
      'Режим на местоположение на телеметрията';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Режим на средата на телеметрията';

  @override
  String get settings_telemetryPerContactHint =>
      'За да разрешите конкретен контакт, отворете чата му и изберете „Настройки за контакти“ от менюто.';

  @override
  String get settings_advertLocation => 'Място на обявата';

  @override
  String get settings_advertLocationSubtitle =>
      'Включи местоположение в обявата';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Автоматична zero-hop обява при GPS обновяване';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Когато GPS местоположението се промени, изпрати zero-hop обява (изисква местоположение в обявата).';

  @override
  String get settings_multiAck => 'Множество ACK';

  @override
  String get settings_multiAckSubtitle =>
      'Изпраща 2 потвърждения (ACK) вместо 1, когато потвърждението се връща по директен път. По-надеждно, но използва повече време в ефира.';

  @override
  String get settings_telemetryModeUpdated => 'Режим на телеметрията е обновен';

  @override
  String get settings_actions => 'Действия';

  @override
  String get settings_deleteAllPaths => 'Изтрий всички пътища';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Изчисти историята на пътищата в приложението за всички контакти';

  @override
  String get settings_allPathsDeleted => 'Пътищата са изтрити';

  @override
  String get settings_deleteAllTelemetry =>
      'Изтрий цялата история на телеметрията';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Изтрий запазените телеметрични отговори за всички възли';

  @override
  String get settings_allTelemetryDeleted =>
      'Историята на телеметрията е изтрита';

  @override
  String get settings_deleteAllContacts => 'Изтрий всички контакти';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Премахни всеки контакт, записан на радиото';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Всеки контакт ще бъде премахнат от радиото, историята на чата и телеметрията ще бъдат изтрити и това не може да бъде отменено.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Премахване на $done от $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакта са премахнати',
      one: '1 контакт е премахнат',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Контактите са презаредени';

  @override
  String get settings_rebootSent =>
      'Рестартирането е изпратено. Радиото ще прекъсне връзката.';

  @override
  String get settings_sendAdvertisement => 'Изпрати обява';

  @override
  String get settings_sendAdvertisementSubtitle => 'Излъчи присъствието сега';

  @override
  String get settings_advertisementSent => 'Обявата е изпратена';

  @override
  String get settings_syncTime => 'Време за синхронизация';

  @override
  String get settings_syncTimeSubtitle =>
      'Задайте часовника на устройството да отговаря на времето на телефона';

  @override
  String get settings_timeSent => 'Часът е изпратен към радиото';

  @override
  String get settings_radioNoReply => 'Няма отговор от радиото';

  @override
  String get settings_refreshContacts => 'Презареди контакти';

  @override
  String get settings_refreshContactsSubtitle =>
      'Презареди списъка с контакти от устройството';

  @override
  String get settings_rebootDevice => 'Рестартирай устройството';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Рестартирай устройството MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Сигурни ли сте, че искате да рестартирате устройството? Ще бъдете прекъснати.';

  @override
  String get settings_debug => 'Отстрани';

  @override
  String get settings_companionDebugLog =>
      'Дневник за отстраняване на грешки на придружаващото приложение';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Команди, отговори и сурови данни за протоколите BLE/TCP/USB';

  @override
  String get settings_appDebugLog =>
      'Лог на отстраняване на грешки на приложението';

  @override
  String get settings_appDebugLogSubtitle =>
      'Съобщения за отстраняване на грешки на приложението';

  @override
  String get settings_about => 'Относно';

  @override
  String get settings_aboutTheApp => 'За приложението';

  @override
  String settings_aboutLegalese(String year) {
    return 'Проект MeshCore с отворен код $year г.';
  }

  @override
  String get settings_aboutDescription =>
      'Отворен Flutter клиент за MeshCore LoRa мрежови устройства.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Данни за надморска височина на LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Проект';

  @override
  String get about_sourceCode => 'Изходен код';

  @override
  String get about_license => 'Лиценз';

  @override
  String get about_openSourceLicenses => 'Лицензи за отворен код';

  @override
  String get about_credits => 'Благодарности';

  @override
  String get about_contributors => 'Сътрудници';

  @override
  String get settings_infoName => 'Име';

  @override
  String get settings_infoStatus => 'Статус';

  @override
  String get settings_infoBattery => 'Батерия';

  @override
  String get settings_infoPublicKey => 'Публичен ключ';

  @override
  String get settings_publicKeyCopied => 'Публичният ключ е копиран';

  @override
  String get settings_infoFirmware => 'Фърмуер';

  @override
  String get settings_presets => 'Предварителни настройки';

  @override
  String get settings_radioParameters => 'Параметри';

  @override
  String get settings_presetCustom => 'Персонализиран';

  @override
  String get settings_frequency => 'Честота (MHz)';

  @override
  String get settings_frequencyHelper => '150,0 - 2500,0 MHz';

  @override
  String get settings_frequencyInvalid => 'Невалидна честота (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Ширина на честотната лента';

  @override
  String get settings_spreadingFactor => 'Фактор на разпространение';

  @override
  String get settings_codingRate => 'Скорост на кодиране';

  @override
  String get settings_txPower => 'TX мощност (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return 'от $min до $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Невалидна мощност на TX (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Режим на повторение извън мрежата';

  @override
  String get settings_clientRepeatDescription =>
      'Позволява на това устройство да препраща пакети. Предназначен е за места без покритие от повторители.\n\nТози режим използва ограничен набор от честоти. Ако го ВКЛЮЧИТЕ, вероятно ще загубите връзка с по-широката mesh мрежа. Всички възли, с които комуникирате, трябва да използват една и съща честота, ширина на честотната лента и фактор на разпространение (SF). Само скоростта на кодиране (CR) може да се различава.';

  @override
  String get settings_clientRepeatSwitch => 'Режим на повторение';

  @override
  String get settings_clientRepeatNote =>
      'Забележка: Ако го ИЗКЛЮЧИТЕ, ще се възстанови предишната честота. Проверете предварителните настройки/параметрите, ако след това не можете да се свържете с mesh мрежата.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Честота $freq MHz за повторение извън мрежата';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'За повторение извън мрежата са необходими честоти от 433, 869 или 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Грешка: $message';
  }

  @override
  String get appSettings_title => 'Настройки на приложението';

  @override
  String get appSettings_appearance => 'Външен вид';

  @override
  String get appSettings_theme => 'Тема';

  @override
  String get appSettings_themeSystem => 'Система по подразбиране';

  @override
  String get appSettings_themeLight => 'Светла';

  @override
  String get appSettings_themeDark => 'Тъмна';

  @override
  String get appSettings_colorTheme => 'Цветова тема';

  @override
  String get appSettings_holidayAnimations =>
      'Анимации за празници в съобщенията';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Прилепи, пуйка, Дядо Коледа или фойерверки, когато някой изпрати празнично пожелание';

  @override
  String get themes_title => 'Теми';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Стандартни цветове, следва настройката Светла / Тъмна';

  @override
  String get themes_builtIn => 'Вградени';

  @override
  String get themes_holidays => 'Празници';

  @override
  String get themes_holidayAutoSwitch => 'Превключвай автоматично';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Използва темата на всеки празник от 17 дни преди него до самия ден';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Темата „$holiday“ е включена автоматично. Вашата тема се връща след празника.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Включена автоматично';

  @override
  String get themes_myThemes => 'Моите теми';

  @override
  String get themes_myThemesEmpty =>
      'Направете своя тема, като изберете фон и акцентен цвят.';

  @override
  String get themes_create => 'Създай тема';

  @override
  String get themes_import => 'Импортирай тема';

  @override
  String get themes_importHint => 'Поставете код на тема';

  @override
  String get themes_importInvalid => 'Това не е валиден код на тема';

  @override
  String themes_imported(String name) {
    return 'Добавена тема „$name“';
  }

  @override
  String get themes_customize => 'Персонализирай копие';

  @override
  String get themes_copyCode => 'Копирай кода на темата';

  @override
  String get themes_codeCopied => 'Кодът на темата е копиран';

  @override
  String themes_deleteConfirm(String name) {
    return 'Да изтрия ли темата „$name“?';
  }

  @override
  String themes_copyName(String name) {
    return '$name (копие)';
  }

  @override
  String get themes_newTitle => 'Нова тема';

  @override
  String get themes_editTitle => 'Редактиране на тема';

  @override
  String get themes_name => 'Име';

  @override
  String get themes_nameRequired => 'Дайте име на темата си';

  @override
  String get themes_background => 'Фон';

  @override
  String get themes_backgroundHelp => 'Тъмният фон прави тъмна тема';

  @override
  String get themes_accent => 'Акцент';

  @override
  String get themes_accentHelp =>
      'Бутони, подчертавания и вашите балончета със съобщения';

  @override
  String get themes_hexColor => 'Шестнадесетичен цвят';

  @override
  String get themes_preview => 'Преглед';

  @override
  String get themes_previewIncoming => 'Има ли някой в мрежата тази вечер?';

  @override
  String get themes_previewOutgoing => 'Чувам ви ясно и силно!';

  @override
  String get themes_previewSwitch => 'Известия';

  @override
  String get themes_lowContrast => 'Акцентът трудно се вижда на този фон';

  @override
  String get themes_saveAndUse => 'Запази и използвай';

  @override
  String get themes_icons => 'Икони';

  @override
  String get themes_iconsHelp =>
      'Докоснете икона, за да я смените с друга икона или със своя снимка';

  @override
  String get themes_iconChanged => 'Променена';

  @override
  String get themes_iconSend => 'Бутон за изпращане';

  @override
  String get themes_iconRepeater => 'Повторители';

  @override
  String get themes_iconRoom => 'Стаи';

  @override
  String get themes_iconSensor => 'Сензори';

  @override
  String get themes_mapMarkers => 'Маркери на картата';

  @override
  String get themes_mapMarkersHelp =>
      'Сменете маркерите за възлите и за вас на картата';

  @override
  String get themes_iconUsePicture => 'Използвай снимка';

  @override
  String get themes_iconReset => 'Използвай иконата по подразбиране';

  @override
  String get themes_iconPictureFailed => 'Тази снимка не може да се използва';

  @override
  String get themes_exportFile => 'Експортирай във файл';

  @override
  String get themes_exportAll => 'Експортирай моите теми';

  @override
  String get themes_importFile => 'Импортирай от файл';

  @override
  String get themes_pasteCode => 'Поставете код на тема';

  @override
  String get themes_exportFailed => 'Темите не можаха да се експортират';

  @override
  String themes_importFileResult(int count) {
    return 'Импортирани теми: $count';
  }

  @override
  String get themes_importFileNone => 'Във файла не са намерени теми';

  @override
  String get chatBackground_title => 'Фон на чата';

  @override
  String get chatBackground_thisChatOnly => 'Само за този чат';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Вашата тема „$name“ задава фона във всички чатове. Изключете това в темата, за да използвате този фон.';
  }

  @override
  String get chatBackground_none => 'Няма';

  @override
  String get chatBackground_picture => 'Снимка';

  @override
  String get chatBackground_choosePicture => 'Избери снимка';

  @override
  String get chatBackground_pictureFailed =>
      'Тази снимка не може да се използва';

  @override
  String get chatBackground_fade => 'Избледняване';

  @override
  String get themes_chatBackground => 'Фон на чата';

  @override
  String get themes_chatBackgroundHelp =>
      'Показва се в чатове, които нямат свой фон';

  @override
  String get themes_chatBackgroundEverywhere => 'Използвай във всички чатове';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Заменя и фоновете, зададени на отделни чатове';

  @override
  String get appSettings_language => 'Език';

  @override
  String get appSettings_languageSystem => 'Система по подразбиране';

  @override
  String get appSettings_languageEn => 'Английски';

  @override
  String get appSettings_languageFr => 'Френски';

  @override
  String get appSettings_languageEs => 'Испански';

  @override
  String get appSettings_languageDe => 'Немски';

  @override
  String get appSettings_languagePl => 'Полски';

  @override
  String get appSettings_languageSl => 'Словенски';

  @override
  String get appSettings_languagePt => 'Португалски (Бразилия)';

  @override
  String get appSettings_languagePtPt => 'Португалски (Португалия)';

  @override
  String get appSettings_languageIt => 'Италиански';

  @override
  String get appSettings_languageZh => 'Китайски';

  @override
  String get appSettings_languageSv => 'Шведски';

  @override
  String get appSettings_languageNl => 'Нидерландски';

  @override
  String get appSettings_languageSk => 'Словашки';

  @override
  String get appSettings_languageBg => 'Български';

  @override
  String get appSettings_languageRu => 'Руски';

  @override
  String get appSettings_languageUk => 'Украински';

  @override
  String get appSettings_languageCs => 'Чешки';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 байт';

  @override
  String get repeater_pathHashModeOption1 => '1 - 2 байта';

  @override
  String get repeater_pathHashModeOption2 => '2 - 3 байта';

  @override
  String get repeater_pathHashModeOption3 => '3 - 4 байта';

  @override
  String get settings_pathHashModeHelper =>
      'Размер на идентификатора на всеки възел в пътя на flood пакетите, изпращани от това радио:\n\n- 1 байт: 256 уникални идентификатора, до 64 скока. \"ab\".\n- 2 байта: 65 хил. уникални идентификатора, до 32 скока. \"ab12\".\n- 3 байта: 16 млн уникални идентификатора, до 21 скок. \"ab12cd\".\n\nПо-големите идентификатори намаляват сблъсъците, но повторителите с фърмуер, по-стар от v1.14, отхвърлят пакети с 2- и 3-байтови идентификатори.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Изисква се прошивка $version или по-нова';
  }

  @override
  String get appSettings_channelMinHops =>
      'Повторно изпращане на съобщенията в канала, докато не достигнат достатъчно далеч';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Ако вашето съобщение не се чуе обратно през достатъчно повторители, изпратете го отново. Използва повече време на излъчване.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Необходим брой скокове: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пъти',
      one: '1 път',
    );
    return 'Повторно изпращане до $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Отчитай и други близки повторители';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count различни близки повторители',
      one: '1 близък повторител',
    );
    return 'Смятай съобщението за изпратено, когато го повторят $_temp0, дори да не чуваш как продължава нататък.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Разрешаване на проследяване на съобщения';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Показване на подробни метаданни за маршрутизация и синхронизация за съобщения';

  @override
  String get appSettings_regionOnHopsLine => 'Регион до броя хопове';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Показвай региона на съобщението в канала на същия ред като броя хопове, а не под него.';

  @override
  String get appSettings_showCompressionIndicator => 'Индикатор за компресия';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Показва икона върху съобщенията, компресирани със SMAZ.';

  @override
  String get appSettings_notifications => 'Уведомления';

  @override
  String get appSettings_enableNotifications => 'Включи известията';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Получавайте известия за съобщения и обяви';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Отказвано е разрешение за известия';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Блокирани в този браузър. Разрешете известията за този сайт в настройките на браузъра';

  @override
  String get notificationHint_title => 'Получавайте известия за нови съобщения';

  @override
  String get notificationHint_body =>
      'Браузърът ще поиска разрешение за известия';

  @override
  String get notificationHint_turnOn => 'Включване';

  @override
  String get appSettings_notificationsEnabled => 'Известията са включени';

  @override
  String get appSettings_notificationsDisabled => 'Известията са изключени';

  @override
  String get appSettings_messageNotifications => 'Известия за съобщения';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Показвай известие при получаване на нови съобщения';

  @override
  String get appSettings_batteryOptimization => 'Дейност във фона';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Задайтете за MeshCore Open стойност „Не оптимизирай“ в настройките на батерията, за да продължават да пристигат съобщения във фона';

  @override
  String get appSettings_channelMessageNotifications =>
      'Известия за канални съобщения';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Показвай известие при получаване на съобщения от канали';

  @override
  String get appSettings_advertisementNotifications => 'Уведомления за обяви';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Покажи известие, когато бъдат открити нови възли.';

  @override
  String get appLock_title => 'Заключване на приложението';

  @override
  String get appLock_enable => 'Заключване на MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'При отваряне да се иска пръстов отпечатък, лице или код на устройството';

  @override
  String get appLock_delay => 'Заключване след';

  @override
  String get appLock_immediately => 'Веднага';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минути',
      one: '$count минута',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа',
      one: '$count час',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Отключване';

  @override
  String get appLock_reason => 'Отключване на MeshCore Open';

  @override
  String get appLock_tooManyAttempts =>
      'Твърде много опити. Опитайте по-късно.';

  @override
  String get appLock_noScreenLock =>
      'Първо задайте заключване на екрана на това устройство.';

  @override
  String get appLock_systemAndroid =>
      'Устройството ви може само да заключва приложения. Отваряне на настройките му';

  @override
  String get appLock_systemIos =>
      'Задръжте иконата на приложението на началния екран и изберете да се изисква Face ID, Touch ID или кодът ви. Така се скриват и визуализациите на известията.';

  @override
  String get appSettings_messaging => 'Съобщения';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Изчисти пътя при максимален брой опити';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Нулиране на записания път към контакта, когато всички опити за изпращане се провалят';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Пътищата се изчистват, когато всички опити за изпращане се провалят';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Пътищата няма да бъдат автоматично изчистени.';

  @override
  String get appSettings_autoRouteRotation =>
      'Автоматична ротация на маршрутите';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'При всеки директен опит се пробва друг известен маршрут. Следващите опити са Flood. Изключено запазва текущия път на контакта.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Автоматичната ротация на маршрутите е включена';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Автоматичната ротация на маршрутите е изключена';

  @override
  String get appSettings_maxMessageRetries =>
      'Максимален брой опити за изпращане на съобщение';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Брой опити за повторно изпращане, преди съобщението да бъде маркирано като неуспешно.';

  @override
  String appSettings_directRetries(int count) {
    return 'Директни опити: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Колко пъти да се пробва известен маршрут. Достъпно и когато автоматичната ротация е изключена.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Опити Flood: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Колко пъти да се използва Flood. Flood заема повече ефирно време. При включена ротация идват след директните опити.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Опити за вход: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Колко пъти да се опитва вход към ретранслатор или room сървър, преди да се откаже.';

  @override
  String get appSettings_repeatersAndRooms => 'Повторители и стаи';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Синхронизиране на часовника при вход';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'След успешен вход в повторител се изпраща clock sync. Всеки повторител пак може да е По подразбиране, Вкл. или Изкл.';

  @override
  String get appSettings_loginPasswordAutofocus =>
      'Фокус върху полето за парола';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'При отваряне на вход в повторител или стая курсорът отива в празното поле за парола. Изключено оставя диалога видим, докато не докоснете полето.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Нулиране на настройките за повторители и стаи';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Възстановява настройките в този раздел. Изборите за отделни повторители остават.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Настройките за повторители и стаи са нулирани';

  @override
  String get appSettings_ipfsImageLinks => 'Конфигурация на IPFS доставчик';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Качване на изображения (или файлове) по URL през IPFS доставчик и шлюз по подразбиране за получаване';

  @override
  String get appSettings_loadLinkImages =>
      'Зареждане на изображения от линкове';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Показва снимки от линкове в съобщенията. Зареждането на изображение споделя вашия IP адрес със сайта, който го хоства.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Показване на изображения от линкове във всички чатове по подразбиране';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Зарежда изображенията от линкове във всеки чат, освен ако не сте ги изключили там. Това споделя вашия IP адрес с хостовете на изображения във всеки чат.';

  @override
  String get appSettings_publicIpfsGateway => 'Публичен шлюз';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Деактивиран';

  @override
  String get appSettings_ipfsGatewayCustom => 'Собствен (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Доставчик за качване';

  @override
  String get appSettings_uploadIpfsGateway => 'Шлюз за качване';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Шлюз за споделяне на изображение или файл като URL линк. Оставете празно, за да се използва формат ipfs:, който може да не се отваря от други клиенти.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Адрес за качване';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'API адресът, използван за качване на файлове';

  @override
  String get appSettings_uploadIpfsApiKey => 'API ключ за качване';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'Публичният шлюз изтегля изображения във формат ipfs:. Шлюзът за качване се използва за създаване на линкове за споделяне на качени изображения или файлове по URL.';

  @override
  String get appSettings_battery => 'Батерия';

  @override
  String get appSettings_batteryChemistry => 'Химия на батерията';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Зададено за устройство ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Свържете се с устройство, за да изберете.';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => 'Литиево желязо фосфат (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => 'Литиев полимер (3.0-4.2V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo ВЗГ (3,0-4,35 В)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (крива на разреждане)';

  @override
  String get appSettings_batteryFullReference => 'Референция за пълен заряд';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Не е зададена, показанията се използват както са отчетени';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV се приемат за 100%';
  }

  @override
  String get appSettings_batteryFullReferenceSet =>
      'Използвай текущото показание';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Изчистване на референцията за пълен заряд';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Да се изчисти ли референцията? Нова може да се вземе само веднага след пълно зареждане.';

  @override
  String get appSettings_mapDisplay => 'Карта за показване';

  @override
  String get appSettings_showRepeaters => 'Показване на повторители';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Показване на възпроизвеждащи се възли на картата';

  @override
  String get appSettings_showChatNodes => 'Покажи Възли на Чат';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Показване на чат възли на картата';

  @override
  String get appSettings_showOtherNodes => 'Покажи други възли';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Покажи други типове възли на картата';

  @override
  String get appSettings_showOnlineLinks =>
      'Показвай връзките от онлайн картата';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Показва линии между възлите от онлайн картата';

  @override
  String get appSettings_useOnlineMapForPaths =>
      'Използвай онлайн картата за пътища';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Използвай местоположенията на повторителите от онлайн картата при възстановяване на пътищата на съобщенията';

  @override
  String get appSettings_timeFilter => 'Филтриране по време';

  @override
  String get appSettings_timeFilterShowAll => 'Покажи всички възли';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Покажи възли от последните $hours часа';
  }

  @override
  String get appSettings_mapTimeFilter => 'Филтри за време на картата';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Покажи възлите, открити в:';

  @override
  String get appSettings_allTime => 'Всичко време';

  @override
  String get appSettings_lastHour => 'Последната минута';

  @override
  String get appSettings_last6Hours => 'Последни 6 часа';

  @override
  String get appSettings_last24Hours => 'Последно 24 часа';

  @override
  String get appSettings_lastWeek => 'Миналата седмица';

  @override
  String get appSettings_rasterTileSource => 'Източник на растерни плочки';

  @override
  String get appSettings_stadiaEndpoint => 'Крайна точка на Stadia';

  @override
  String get appSettings_stadiaApiKey => 'API ключ за Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Задължително за използване на Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Конфигурирано: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Въведете своя API ключ за Stadia Maps. Приложението го използва за заявки за растерни плочки.';

  @override
  String get appSettings_offlineMapCache => 'Кеш на офлайн карти';

  @override
  String get appSettings_unitsTitle => 'единици';

  @override
  String get appSettings_unitsMetric => 'Метрика (m / km)';

  @override
  String get appSettings_unitsImperial => 'Имперска (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Няма избрана област';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Избрана е област (мащаб $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Отстрани';

  @override
  String get appSettings_appDebugLogging =>
      'Дневник за отстраняване на грешки на приложението';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Записвай съобщенията за отстраняване на грешки на приложението.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Дневникът за отстраняване на грешки на приложението е включен.';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Дневникът за отстраняване на грешки на приложението е изключен.';

  @override
  String get contacts_title => 'Контакти';

  @override
  String get contacts_noContacts => 'Няма контакти към момента.';

  @override
  String get contacts_contactsWillAppear =>
      'Контактите ще се появят, когато устройствата изпратят обява.';

  @override
  String get contacts_unread => 'Непрочетено';

  @override
  String get contacts_searchContactsNoNumber => 'Търси контакти...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Търсене в $number$str контакти...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Търсене на $number$str любими...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Търсене на $number$str потребители...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Търсене на $number$str повтарящи се...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Търсене на $number$str сървъри в стаята...';
  }

  @override
  String get contacts_noUnreadContacts => 'Няма непрочетени контакти';

  @override
  String get contacts_noContactsFound => 'Няма намерени контакти или групи.';

  @override
  String get contacts_storageFull =>
      'Паметта за контакти на възела е запълнена. Нови възли не могат да се добавят, докато контактите не бъдат премахнати.';

  @override
  String get contacts_deleteContact => 'Изтрий Контакт';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Изтрий $contactName от контактите?';
  }

  @override
  String get contacts_removeFromContacts => 'Премахни от контактите';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName ще бъде преместен в „Открити контакти“. Историята на чата и телеметрията ще бъдат изтрити.';
  }

  @override
  String get contacts_keepChatHistory => 'Запази историята на чата';

  @override
  String get contacts_remove => 'Премахни';

  @override
  String get contacts_removeAutoAddNote =>
      'Радиото ви автоматично добавя този тип контакт, така че той ще се върне при следващия му advert. Изключете автоматичното добавяне в настройките на контактите, за да остане премахнат.';

  @override
  String get contacts_removeFailed =>
      'Радиото не потвърди премахването. Контактът не беше премахнат.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Открити наблизо ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Възлите, които вашето радио чува, но които още не са добавени, се показват в раздел „Открити контакти“';

  @override
  String get contacts_manageRepeater => 'Управление на повторителя';

  @override
  String get contacts_manageRoom => 'Управление на сървър за стая';

  @override
  String get contacts_roomLogin => 'Вход в стаята';

  @override
  String get contacts_openChat => 'Отвори чат';

  @override
  String get contacts_editGroup => 'Редактирай Група';

  @override
  String get contacts_deleteGroup => 'Изтрий група';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Премахнете \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Нова група';

  @override
  String get contacts_moreOptions => 'Повече възможности';

  @override
  String get contacts_searchOpen => 'Търсене на контакти';

  @override
  String get contacts_searchClose => 'Затвори търсене';

  @override
  String get contacts_groupName => 'Име на групата';

  @override
  String get contacts_groupNameRequired => 'Името на групата е задължително.';

  @override
  String get contacts_groupNameReserved => 'Това име на група е запазено';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Групата \"$name\" вече съществува.';
  }

  @override
  String get contacts_filterContacts => 'Филтрирай контактите...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Няма съвпадения с вашия филтър.';

  @override
  String get contacts_noMembers => 'Няма членове';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Текущи членове ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Добавяне на контакти';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Премахни $name от групата';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Добави $name към групата';
  }

  @override
  String get contacts_lastSeenNow => 'наскоро';

  @override
  String get contacts_lastSeenNever => 'още не е чуван';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes мин.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 ч.';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours ч.';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 дн.';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days дн.';
  }

  @override
  String get contact_info => 'Контактна информация';

  @override
  String get contact_settings => 'Настройки за контакти';

  @override
  String get contact_telemetry => 'Телеметрия';

  @override
  String get contact_lastSeen => 'Последно видян';

  @override
  String get contact_clearChat => 'Изчисти чата';

  @override
  String get contact_teleBase => 'Базата данни за телеметрия';

  @override
  String get contact_teleBaseSubtitle =>
      'Позволи споделяне на ниво на батерията и основна телеметрия';

  @override
  String get contact_teleLoc => 'Местоположение на телеметрията';

  @override
  String get contact_teleLocSubtitle =>
      'Позволи споделяне на данни за местоположение';

  @override
  String get contact_teleEnv => 'Среда на телеметрия';

  @override
  String get contact_teleEnvSubtitle =>
      'Позволи споделяне на данни от средносферните датчици';

  @override
  String get channels_title => 'Канали';

  @override
  String get channels_noChannelsConfigured => 'Няма конфигурирани канали';

  @override
  String get channels_addPublicChannel => 'Добави публичен канал';

  @override
  String get channels_searchChannels => 'Търсене на канали...';

  @override
  String get channels_noChannelsFound => 'Няма намерени канали';

  @override
  String channels_channelIndex(int index) {
    return 'Канал $index';
  }

  @override
  String get channels_public => 'Публично';

  @override
  String channels_via(String path) {
    return 'чрез $path';
  }

  @override
  String get channels_private => 'Частен';

  @override
  String get channels_hashtag => 'Хаштаг';

  @override
  String get channels_addSectionJoin => 'Присъедини се';

  @override
  String get channels_addSectionCreate => 'Създай нов';

  @override
  String get channels_dragToReorder => 'Плъзнете, за да промените реда';

  @override
  String get channels_editChannel => 'Редактирай канал';

  @override
  String get channels_notificationSettings => 'Настройки за известия';

  @override
  String get channels_notifyAll => 'Всички съобщения';

  @override
  String get channels_notifyMentionsOnly => 'Само споменавания';

  @override
  String get channels_notifyNone => 'Заглушено';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Известия: $mode';
  }

  @override
  String get channels_muteChannel => 'Заглуши канала';

  @override
  String get channels_unmuteChannel => 'Включи известията на канала';

  @override
  String get channels_markRead => 'Отбележи като прочетен';

  @override
  String get channels_markedRead => 'Каналът е отбелязан като прочетен';

  @override
  String get channels_markAllRead => 'Отбележи всички като прочетени';

  @override
  String get channels_markAllReadConfirm =>
      'Да се отбележат ли всички канали като прочетени? Това не може да бъде отменено.';

  @override
  String get channels_deleteChannel => 'Изтрий канала';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Изтрий \"$name\"? Това не може да бъде отменено.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Неуспешно изтриване на канала \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Каналът \"$name\" е изтрит';
  }

  @override
  String get channels_addChannel => 'Добави Канал';

  @override
  String get channels_channelIndexLabel => 'Индекс на канал';

  @override
  String get channels_channelName => 'Име на канала';

  @override
  String get channels_usePublicChannel => 'Използвай публичен канал';

  @override
  String get channels_standardPublicPsk => 'Стандартен публичен PSK';

  @override
  String get channels_pskHex => 'PSK (шестнадесетичен код)';

  @override
  String get channels_generateRandomPsk => 'Генерирай случайна PSK';

  @override
  String get channels_enterChannelName => 'Моля, въведете име на канал.';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK трябва да бъде 32 шестнадесетични знака.';

  @override
  String channels_channelAdded(String name) {
    return 'Каналът \"$name\" е добавен';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Редактирай Канал $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Настройки на Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Списък със замествания';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Редактиране на JSON конфигурацията за заместване на символи';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON карта за замествания';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Неправилен JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Каналът \"$name\" е актуализиран';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Добавяне на профил Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Име на профила';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Името на профила не може да бъде празно';

  @override
  String get settings_cyr2latProfileAdded => 'Профилът е добавен успешно';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Профилът е актуализиран успешно';

  @override
  String get settings_cyr2latProfileEdit => 'Редактиране на Cyr2Lat профил';

  @override
  String get settings_cyr2latProfileDelete => 'Изтриване на профил Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Профилът беше изтрит успешно';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Сигурен ли сте, че искате да изтриете профила \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Публичен канал добавен';

  @override
  String get channels_noFreeSlots => 'Няма свободни канални места';

  @override
  String get channels_sortBy => 'Сортирай по';

  @override
  String get channels_sortManual => 'Ръчно';

  @override
  String get channels_sortAZ => 'От А до Я';

  @override
  String get channels_sortLatestMessages => 'Последни съобщения';

  @override
  String get channels_sortUnread => 'Непрочетено';

  @override
  String get channels_createPrivateChannel => 'Създай Частен Канал';

  @override
  String get channels_createPrivateChannelDesc => 'Защитено с таен ключ.';

  @override
  String get channels_joinPrivateChannel => 'Присъедини се към Частен Канал';

  @override
  String get channels_joinPrivateChannelDesc => 'Ръчно въведете таен ключ.';

  @override
  String get channels_joinPublicChannel =>
      'Присъединете се към Публичния канал';

  @override
  String get channels_joinPublicChannelDesc =>
      'Всеки може да се присъедини към този канал.';

  @override
  String get channels_joinHashtagChannel => 'Присъедини се към Хаштаг Канал';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Всеки може да се присъедини към хаштаговите канали.';

  @override
  String get channels_scanQrCode => 'Сканирайте QR код';

  @override
  String get channels_scanQrCodeComingSoon => 'Ще излезе скоро';

  @override
  String get channels_scanQrCodeDesc =>
      'Присъединете се към канал или общност чрез QR код.';

  @override
  String get channels_scanQrInstructions =>
      'Насочете камерата към QR код на канал или общност';

  @override
  String get channels_invalidQrCode =>
      'Не е QR код на MeshCore канал или общност';

  @override
  String get channels_qrAddFailed =>
      'Неуспешно добавяне на канала или присъединяване към общността';

  @override
  String get channels_joinChannelTitle => 'Присъединяване към канал';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Да се добави ли \"$name\" към радиото ви?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" вече е на радиото ви';
  }

  @override
  String get channels_enterHashtag => 'Въведете хаштаг';

  @override
  String get channels_hashtagHint => 'напр. #отбор';

  @override
  String channels_regionSetTo(String region) {
    return 'Регион: $region';
  }

  @override
  String get channels_regionNotSet => 'Регион: ние';

  @override
  String get channels_regionSelect_Title => 'Выберете регион';

  @override
  String get channels_clearRegion => 'Чиста зона';

  @override
  String get channels_regionDefaultSuffix => '(по подразбиране)';

  @override
  String get channels_regionRadioDefaultSuffix =>
      '(по подразбиране на радиото)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Това радио изпраща flood без регион в своя регион по подразбиране: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Разпространяваните в този канал съобщения ще се препращат само от повторители в избрания регион.';

  @override
  String get channels_regionEmpty => 'Още няма региони.';

  @override
  String get channels_manageRegions => 'Управление на региони';

  @override
  String get chat_noMessages => 'Няма съобщения.';

  @override
  String get chatSearch_tooltip => 'Търсене на съобщения';

  @override
  String get chatSearch_hint => 'Търсене на съобщения';

  @override
  String get chatSearch_close => 'Затвори търсенето';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count резултата',
      one: '1 резултат',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Няма съответстващи съобщения';

  @override
  String get chatSearch_noResultsHint =>
      'Опитайте с друга дума или проверете правописа';

  @override
  String get chatSearch_jumpFailed => 'Съобщението не беше намерено в чата';

  @override
  String get chat_sendMessage => 'Изпратете съобщение';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Изпрати съобщение на $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Изпрати съобщение, за да започнеш.';

  @override
  String get chat_originalMessageNotFound => 'Съобщението не е намерено';

  @override
  String chat_replyingTo(String name) {
    return 'Отговарям на $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Отговори на $name';
  }

  @override
  String get chat_location => 'Местоположение';

  @override
  String get chat_typeMessage => 'Въведете съобщение...';

  @override
  String get chat_futureTimestampWarning =>
      'Часът на това съобщение е в бъдещето, така че часовникът на подателя може да е грешен. Показано е по реда на получаване.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Съобщението е твърде дълго (макс $maxBytes байта).';
  }

  @override
  String get chat_messageCopied => 'Съобщението е копирано';

  @override
  String get chat_messageDeleted => 'Съобщението е изтрито';

  @override
  String get chat_bookmark => 'Добави в отметки';

  @override
  String get chat_removeBookmark => 'Премахни от отметките';

  @override
  String get chat_showBookmarks => 'Покажи отметките';

  @override
  String get bookmarks_title => 'Отметки';

  @override
  String get bookmarks_empty => 'Няма съобщения в отметките';

  @override
  String get bookmarks_channel => 'Канал';

  @override
  String get bookmarks_contact => 'Контакт';

  @override
  String get bookmarks_remove => 'Премахни от отметките';

  @override
  String get bookmarks_removeConfirmTitle => 'Премахване на отметка';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Да се премахне ли това съобщение от отметките?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Премахване на отметки';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Да се премахнат ли $count съобщения от отметките?';
  }

  @override
  String get chat_selectMessages => 'Избор на съобщения';

  @override
  String chat_selectedCount(int count) {
    return '$count избрани';
  }

  @override
  String get chat_selectAll => 'Избери всички';

  @override
  String get chat_clearSelection => 'Изчисти избора';

  @override
  String get chat_deleteSelectedTitle => 'Изтриване на съобщения?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Да се изтрият ли $count съобщения от това устройство?',
      one: 'Да се изтрие ли 1 съобщение от това устройство?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count съобщения са изтрити',
      one: '1 съобщение е изтрито',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count съобщения са отбелязани като спам',
      one: '1 съобщение е отбелязано като спам',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count съобщения са отбелязани като не е спам',
      one: '1 съобщение е отбелязано като не е спам',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Опитваме се отново.';

  @override
  String chat_retryCount(int current, int max) {
    return 'Опитай отново $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Изберете действие за изпращане';

  @override
  String get chat_sendGif => 'Изпрати GIF';

  @override
  String get chat_shareMyLocation => 'Споделяне на моето местоположение';

  @override
  String get chat_noRadioLocation => 'Радиото ви няма зададено местоположение';

  @override
  String get chat_removeGif => 'Премахни GIF';

  @override
  String get chat_cancelReply => 'Отмени отговора';

  @override
  String get chat_sendImageLora =>
      'Изпрати изображение с ниска резолюция по радиото';

  @override
  String get chat_sendImageIpfs =>
      'Изпращане на изображение или файл през IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Качването в IPFS е неуспешно: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Първо настройте доставчик за качване в IPFS в настройките на приложението.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'Избраният файл е празен.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'Адресът за качване в IPFS трябва да е пълен адрес с http:// или https://. Проверете го в настройките на приложението.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata изисква API ключ или JWT. Добавете го в настройките на приложението.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase изисква API токен. Добавете го в настройките на приложението.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Адресът за качване на Kubo трябва да завършва с /api/v0/add. Проверете го в настройките на приложението.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Няма достатъчно място за линка към изображението. Съкратете съобщението и опитайте отново.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Линкът към изображението е добавен, но съобщението вече е твърде дълго. Съкратете го преди изпращане.';

  @override
  String get chat_imagePickFailed => 'Изображението не можа да се отвори';

  @override
  String get chat_receivedGif => 'Получил GIF';

  @override
  String get chat_reply => 'Отговори';

  @override
  String get chat_resend => 'Изпрати отново';

  @override
  String get chat_resendSelectedTitle =>
      'Да се изпратят ли съобщенията отново?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Да се изпратят ли отново $count избрани изходящи съобщения до този контакт?',
      one:
          'Да се изпрати ли отново 1 избрано изходящо съобщение до този контакт?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Добави Реакция';

  @override
  String get chat_me => 'Аз';

  @override
  String get reaction_report => 'Емоджи реакции';

  @override
  String get emojiCategorySmileys => 'Емотикони';

  @override
  String get emojiCategoryGestures => 'Жестове';

  @override
  String get emojiCategoryHearts => 'Сърца';

  @override
  String get emojiCategoryObjects => 'Обекти';

  @override
  String get gifPicker_title => 'Изберете GIF';

  @override
  String get gifPicker_searchHint => 'Търсене на GIF-ове...';

  @override
  String get gifPicker_poweredBy => 'Задвижвано от GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Няма намерени GIF файлове.';

  @override
  String get gifPicker_failedLoad => 'Не можа да се заредят GIF файловете';

  @override
  String get gifPicker_failedSearch => 'Неуспешно търсене на GIF-ове';

  @override
  String get gifPicker_noInternet => 'Няма интернет връзка';

  @override
  String get debugLog_appTitle =>
      'Лог на отстраняване на грешки на приложението';

  @override
  String get debugLog_bleTitle => 'Лог за отстраняване на грешки на BLE';

  @override
  String get debugLog_copyLog => 'Копирай лог';

  @override
  String get debugLog_clearLog => 'Изчисти логовете';

  @override
  String get debugLog_copied => 'Копирано лого за отстраняване на грешки';

  @override
  String get debugLog_bleCopied => 'Копиран лог от BLE';

  @override
  String get debugLog_noEntries => 'Все още няма дебъг логове.';

  @override
  String get debugLog_enableInSettings =>
      'Активирайте отстраняване на грешки в настройките на приложението';

  @override
  String get debugLog_frames => 'Рамки';

  @override
  String get debugLog_rawLogRx => 'Необработен лог-RX';

  @override
  String get debugLog_noBleActivity => 'Няма BLE активност към момента.';

  @override
  String debugFrame_length(int count) {
    return 'Дължина на кадъра: $count байта';
  }

  @override
  String debugFrame_command(String value) {
    return 'Команда: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Съобщение:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Дестинация Публичен Ключ: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Време: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Флагове: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Тип текст: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Команден ред (CLI)';

  @override
  String get debugFrame_textTypePlain => 'Просто';

  @override
  String debugFrame_text(String text) {
    return '- Текст: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Хексадесетичен Dump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'скока',
      one: 'скок',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Премахни пътя';

  @override
  String get chat_noPathHistoryYet =>
      'Няма история на пътищата още.\nИзпратете съобщение, за да откриете пътища.';

  @override
  String get chat_pathCleared =>
      'Пътят е почистен. Следващото съобщение ще открие маршрута отново.';

  @override
  String get chat_fullPath => 'Пълен път';

  @override
  String get routing_title => 'Маршрутизиране';

  @override
  String get routing_modeAuto => 'Авто';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Ръчно';

  @override
  String get routing_modeDirect => 'Директно';

  @override
  String get routing_modeAutoHint =>
      'Автоматично избира най-добрия известен път, а при липса на такъв използва режим Flood.';

  @override
  String get routing_modeFloodHint =>
      'Излъчва през всички повторители. Най-надеждният начин, но изисква повече време в ефира.';

  @override
  String get routing_modeManualHint =>
      'Винаги следва точно пътя, който сте определили.';

  @override
  String get routing_modeDirectHint =>
      'Винаги изпраща направо към този контакт, без скокове през ретранслатори. Използвайте го, когато е в обхват на радиото.';

  @override
  String get routing_currentRoute => 'Текущ маршрут';

  @override
  String get routing_directNoHops => 'Директно - без скокове';

  @override
  String get routing_noPathYet =>
      'Все още няма път. Съобщението продължава да се изпраща, докато не бъде открит маршрут.';

  @override
  String get routing_floodBroadcast => 'Предаване през всички повторители';

  @override
  String get routing_editPath => 'Редактирай пътя';

  @override
  String get routing_forgetPath => 'Забрави пътя';

  @override
  String get routing_knownPaths => 'Известни пътища';

  @override
  String get routing_knownPathsHint =>
      'Докоснете бутона, за да превключите към него.';

  @override
  String get routing_inUse => 'В употреба';

  @override
  String get routing_qualityStrong => 'Силен първи скок';

  @override
  String get routing_qualityGood => 'Добър първи опит';

  @override
  String get routing_qualityFair => 'Приемлив първи скок';

  @override
  String get routing_qualityWorked => 'Работил';

  @override
  String get routing_qualityFlood => 'Получено чрез Flood';

  @override
  String get routing_qualityUntested => 'Нетестирано';

  @override
  String routing_lastWorked(String when) {
    return 'последно работил $when';
  }

  @override
  String get routing_neverWorked => 'Никога не е потвърдено';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes доставени, $failures неуспешни';
  }

  @override
  String get routing_floodDelivery => 'Доставка чрез Flood';

  @override
  String get pathEditor_title => 'Създаване на път';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count от 64 скока';
  }

  @override
  String get pathEditor_noHops =>
      'Все още няма добавени скокове. Можете да използвате бутоните по-долу, за да ги добавите по ред, или да запазите пътя без скокове, за да го изпратите директно.';

  @override
  String get pathEditor_addHops => 'Добавете скоковете в посочения ред.';

  @override
  String get pathEditor_searchRepeaters => 'Търсене на повторители';

  @override
  String get pathEditor_advancedHex => 'Разширено: суров шестнадесетичен път';

  @override
  String get pathEditor_hexLabel => 'Шестнадесетични префикси';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count шестнадесетични идентификатора на скок, разделени със запетаи';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Невалидни: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Максимум 64 скока';

  @override
  String get pathEditor_usePath => 'Използвай този маршрут.';

  @override
  String get pathEditor_removeHop => 'Премахни скока';

  @override
  String get pathEditor_unknownHop => 'Неизвестен повторител';

  @override
  String get chat_pathSavedLocally =>
      'Запазено локално. Свържете се за синхронизиране.';

  @override
  String get chat_pathDeviceConfirmed => 'Устройство потвърдено.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'Устройството все още не е потвърдено.';

  @override
  String get chat_type => 'Въведете';

  @override
  String get chat_path => 'Път';

  @override
  String get chat_viewPathOnMap => 'Покажи пътя на картата';

  @override
  String get chat_publicKey => 'Публичен ключ';

  @override
  String get chat_floodForced => 'Flood (принудително)';

  @override
  String get chat_directForced => 'Директно (принудително)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'скока',
      one: 'скок',
    );
    return '$count $_temp0 (принудително)';
  }

  @override
  String get chat_floodAuto => 'Flood (автоматично)';

  @override
  String get chat_direct => 'Директно';

  @override
  String get chat_poiShared => 'Споделена точка на интерес';

  @override
  String get contactShare_headerOutgoing => 'Споделихте контакт';

  @override
  String get contactShare_headerIncoming => 'Сподели контакт';

  @override
  String get contactShare_add => 'Добави контакт';

  @override
  String get contactShare_adding => 'Добавяне на контакт...';

  @override
  String get contactShare_saved => 'Запазен';

  @override
  String get contactShare_addAgain => 'Добави отново';

  @override
  String get contactShare_isYou => 'Това сте вие';

  @override
  String get contactShare_shareAction => 'Сподели контакт';

  @override
  String get contactShare_pickerTitle => 'Споделяне на контакт';

  @override
  String get contactShare_myContact => 'Моят контакт';

  @override
  String get contactShare_searchHint => 'Търсене на контакти';

  @override
  String get contactShare_noContacts => 'Не са намерени контакти';

  @override
  String contactShare_preview(String name) {
    return 'Споделен контакт: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Сподели контакт: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Непрочетени: $count';
  }

  @override
  String get chat_markAsUnread => 'Отбелязване като непрочетено';

  @override
  String get chat_newMessages => 'Нови съобщения';

  @override
  String get chat_today => 'Днес';

  @override
  String get chat_yesterday => 'Вчера';

  @override
  String get chat_openLink => 'Отворете връзката?';

  @override
  String get chat_openLinkConfirmation =>
      'Искате ли да отворите тази връзка в браузъра си?';

  @override
  String get chat_open => 'Отвори';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Не можа да се отвори връзката: $url';
  }

  @override
  String get chat_invalidLink => 'Невалиден формат на връзката';

  @override
  String get map_title => 'Карта на възлите';

  @override
  String get map_searchHint => 'Търсене по име или идентификатор на възел';

  @override
  String get map_activity => 'Дейност';

  @override
  String get map_online => 'Онлайн';

  @override
  String get map_recent => 'Скорошни';

  @override
  String get map_stale => 'Остарял';

  @override
  String get map_visible => 'Видими';

  @override
  String get map_hidden => 'Скрит';

  @override
  String get map_centerOnNode => 'Центрирай върху възела';

  @override
  String get map_centerOnMe => 'Центрирай върху моята позиция';

  @override
  String get map_details => 'Подробности';

  @override
  String map_contactRemoved(String name) {
    return '$name е премахнат от контактите';
  }

  @override
  String get map_noGps => 'Без GPS';

  @override
  String get map_noResults => 'Няма съвпадащи възли';

  @override
  String get map_lineOfSight => 'Линия на видимост';

  @override
  String get map_losScreenTitle => 'Линия на видимост';

  @override
  String get map_noNodesWithLocation => 'Няма възли с данни за местоположение.';

  @override
  String get map_noNodesLocationHint =>
      'Няма възли със скорошно местоположение. Разширете филтъра по време или задайте своето местоположение в настройките.';

  @override
  String get map_nodesNeedGps =>
      'Възлите трябва да споделят GPS координатите си,\nза да се появят на картата.';

  @override
  String map_nodesCount(int count) {
    return 'Възли: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Пинове: $count';
  }

  @override
  String get map_chat => 'Чат';

  @override
  String get map_repeater => 'Повторител';

  @override
  String get map_room => 'Стая';

  @override
  String get map_sensor => 'Сензор';

  @override
  String get map_pinDm => 'Пин (DM)';

  @override
  String get map_pinPrivate => 'Пин (личен)';

  @override
  String get map_pinPublic => 'Публичен пин';

  @override
  String get map_lastSeen => 'Последно видян';

  @override
  String get map_from => 'От';

  @override
  String get map_source => 'Източник';

  @override
  String get map_flags => 'Флагове';

  @override
  String get map_type => 'Тип';

  @override
  String get map_path => 'Път';

  @override
  String get map_location => 'Местоположение';

  @override
  String get map_estLocation => 'Прибл. местоположение';

  @override
  String get map_publicKey => 'Публичен ключ';

  @override
  String get map_publicKeyPrefixHint => 'напр. ab12';

  @override
  String get map_shareMarkerHere => 'Споделете маркер тук';

  @override
  String get map_setAsMyLocation => 'Задайте като моя местоположение';

  @override
  String get map_pinLabel => 'Етикет на пина';

  @override
  String get map_label => 'Етикет';

  @override
  String get map_labelUpdateHint =>
      'Ако използвате същия етикет като преди, маркерът ще се обнови за получателите с MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Точка на интерес';

  @override
  String get map_sendToContact => 'Изпрати на контакт';

  @override
  String get map_sendToChannel => 'Изпрати в канала';

  @override
  String get map_noChannelsAvailable => 'Няма налични канали';

  @override
  String get map_publicLocationShare => 'Споделяне на публично местоположение';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Ще споделите местоположение в $channelLabel. Този канал е публичен и всеки с PSK може да го види.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Свържете се с устройство, за да споделяте маркери.';

  @override
  String get map_filterNodes => 'Филтрирай възлите';

  @override
  String get map_nodeTypes => 'Типове възли';

  @override
  String get map_chatNodes => 'Възли на чата';

  @override
  String get map_repeaters => 'Повторители';

  @override
  String get map_otherNodes => 'Други възли';

  @override
  String get map_showOnlineLinks => 'Показвай връзките от онлайн картата';

  @override
  String get map_showOverlaps => 'Покриване на ключа на повтаряча';

  @override
  String get map_keyPrefix => 'Префикс на ключа';

  @override
  String get map_filterByKeyPrefix => 'Филтрирайте по префикс на ключ';

  @override
  String get map_publicKeyPrefix => 'Префикс на публичния ключ';

  @override
  String get map_markers => 'Маркери';

  @override
  String get map_showSharedMarkers => 'Показвай споделените маркери';

  @override
  String get map_showGuessedLocations =>
      'Покажете местоположенията на предположените възли.';

  @override
  String get map_clusterNodes => 'Групирай близките възли';

  @override
  String get map_groupChip => 'Група';

  @override
  String get map_clusterNodesSubtitle =>
      'При отдалечаване близките възли се показват като един кръг с номер';

  @override
  String get map_showDiscoveryContacts => 'Покажи контакти за откриване';

  @override
  String get map_guessedLocation => 'Предполагано местоположение';

  @override
  String get map_lastSeenTime => 'Последно видян';

  @override
  String get map_sharedPin => 'Споделен пин';

  @override
  String get map_sharedAt => 'Споделено';

  @override
  String get map_joinRoom => 'Присъедини се към стаята';

  @override
  String get map_manageRepeater => 'Управление на повторителя';

  @override
  String get map_manageServer => 'Управление на сървъра';

  @override
  String get map_tapToAdd => 'Докоснете възлите, за да ги добавите към пътя.';

  @override
  String get map_runTrace => 'Стартирай проследяването на пътя';

  @override
  String get map_runTraceWithReturnPath => 'Върни се по същия път.';

  @override
  String get map_removeLast => 'Премахни последното';

  @override
  String get map_pathTraceCancelled => 'Отменен е следването на пътя.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Докоснете още възли, за да добавите хопове, изберете как се връща трасето, след което докоснете Пусни трасиране на пътя.';

  @override
  String get map_pathTraceModeRoundTrip => 'Отиване и връщане';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Трасето минава през тези хопове и се връща по същия път.';

  @override
  String get map_pathTraceModeAsEntered => 'Както е въведено';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Трасето следва точно тези хопове. Добавете сами хоповете обратно към вас.';

  @override
  String get map_pathTraceViewLast => 'Преглед на последния резултат';

  @override
  String get manualTrace_menuItem => 'Трасиране на пътя по хешове';

  @override
  String get manualTrace_inputLabel => 'Хешове на репитери';

  @override
  String manualTrace_helper(String example) {
    return 'Пример: $example. Разделяйте със запетаи или интервали.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Хопове ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Непознат възел';

  @override
  String get manualTrace_enterHashes => 'Въведете хешове';

  @override
  String get manualTrace_run => 'Пусни трасиране на пътя';

  @override
  String get manualTrace_notConnected =>
      'Свържете се с радио, за да пуснете трасиране';

  @override
  String get manualTrace_errorInvalidHex =>
      'Позволени са само шестнадесетични знаци (0-9, A-F)';

  @override
  String get manualTrace_errorOddLength =>
      'Всеки хеш трябва да има четен брой шестнадесетични знаци, съответстващ на размера на хопа';

  @override
  String get manualTrace_errorMixedWidths =>
      'Всички хешове трябва да са с еднаква дължина';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Хешовете трябва да са 1, 2 или 3 байта (2, 4 или 6 шестнадесетични знаци)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Пътят е твърде дълъг (максимум $max байта)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Твърде много хопове за трасиране в една заявка. Премахнете няколко хопа или изберете „Както е въведено“.';

  @override
  String get mapCache_title => 'Кеш на офлайн карти';

  @override
  String get mapCache_selectAreaFirst => 'Изберете област за кеширане първа';

  @override
  String get mapCache_noTilesToDownload =>
      'Няма плочки за изтегляне за тази област.';

  @override
  String get mapCache_downloadTilesTitle => 'Изтегли плочки';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Изтегли $count плочки за офлайн употреба?';
  }

  @override
  String get mapCache_downloadAction => 'Изтегли';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Кеширани $count плочки';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Запазени $downloaded плочки ($failed неуспешни)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Изчисти офлайн кеша';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Премахнете всички кеширани плочки на картата?';

  @override
  String get mapCache_offlineCacheCleared =>
      'Кешът на устройството е изчистен.';

  @override
  String get mapCache_noAreaSelected => 'Няма избрана област';

  @override
  String get mapCache_cacheArea => 'Област с кеш';

  @override
  String get mapCache_useCurrentView => 'Използвайте текущия изглед';

  @override
  String get mapCache_zoomRange => 'Обхват на увеличението';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Очаквани плочки: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Изтеглено $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Изтегли плочките';

  @override
  String get mapCache_clearCacheButton => 'Изчисти кеша';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Неуспешни изтегляния: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Кеширани плочки';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Обобщение на кешираните плочки';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Офлайн масовото изтегляне е изключено за $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Офлайн масовото изтегляне е изключено за $source в тази конфигурация на приложението.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Източник: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Кеширани плочки за източника: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Кеширани в избраната област/мащаб: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Приблизителен размер на кеша: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'Север $north, Юг $south, Изток $east, Запад $west';
  }

  @override
  String get time_justNow => 'Току-що';

  @override
  String time_minutesAgo(int minutes) {
    return 'Преди $minutes минути';
  }

  @override
  String time_hoursAgo(int hours) {
    return 'Преди $hours часа';
  }

  @override
  String time_daysAgo(int days) {
    return 'Преди $days дни';
  }

  @override
  String get time_hour => 'час';

  @override
  String get time_hours => 'часове';

  @override
  String get time_day => 'ден';

  @override
  String get time_days => 'дни';

  @override
  String get time_week => 'седмица';

  @override
  String get time_weeks => 'седмици';

  @override
  String get time_month => 'месец';

  @override
  String get time_months => 'месеци';

  @override
  String get time_minutes => 'минути';

  @override
  String get time_allTime => 'За цялото време';

  @override
  String get dialog_disconnect => 'Прекъсни';

  @override
  String get dialog_disconnectConfirm =>
      'Сигурни ли сте, че искате да прекъснете връзката с това устройство?';

  @override
  String get login_repeaterLogin => 'Вход за повторител';

  @override
  String get login_roomLogin => 'Вход в стаята';

  @override
  String get login_password => 'Парола';

  @override
  String get login_enterPassword => 'Въведете парола';

  @override
  String get login_showPassword => 'Покажи паролата';

  @override
  String get login_hidePassword => 'Скрий паролата';

  @override
  String get login_savePassword => 'Запази паролата';

  @override
  String get login_savePasswordSubtitle =>
      'Паролата ще бъде запазена на това устройство';

  @override
  String get login_repeaterDescription =>
      'Въведете паролата на повторителя, за да получите достъп до настройките и статуса.';

  @override
  String get login_roomDescription =>
      'Въведете паролата на стаята, за да получите достъп до настройките и статуса.';

  @override
  String get login_advanced => 'Разширени';

  @override
  String get login_routing => 'Маршрутизиране';

  @override
  String get login_routingMode => 'Режим на маршрутизиране';

  @override
  String get login_autoUseSavedPath => 'Автоматично (използвай запазения път)';

  @override
  String get login_forceFloodMode => 'Принуди режим Flood';

  @override
  String get login_managePaths => 'Управление на пътищата';

  @override
  String get login_login => 'Вход';

  @override
  String login_attempt(int current, int max) {
    return 'Опитвате $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Входът не беше успешен: $error';
  }

  @override
  String get login_failedMessage =>
      'Входът не беше успешен. Или паролата е грешна, или повторителят е недостъпен.';

  @override
  String get common_reload => 'Презареди';

  @override
  String get common_clear => 'Изчисти';

  @override
  String get common_reset => 'Нулирай';

  @override
  String get common_clearSearch => 'Изчисти търсенето';

  @override
  String get path_currentPathLabel => 'Текущ път';

  @override
  String get path_noRepeatersFound =>
      'Няма намерени репетитори или сървъри на стаи.';

  @override
  String get repeater_management => 'Управление на повторители';

  @override
  String get room_management => 'Управление на сървъра за стая';

  @override
  String get repeater_guest => 'Информация за ретранслаторите';

  @override
  String get room_guest => 'Информация за сървъра на стаята';

  @override
  String get repeater_managementTools => 'Инструменти за управление';

  @override
  String get repeater_guestTools => 'Инструменти за гости';

  @override
  String get repeater_roleAdmin => 'Администратор';

  @override
  String get repeater_roleGuest => 'Гост';

  @override
  String get repeater_status => 'Статус';

  @override
  String get repeater_statusSubtitle =>
      'Прегледайте статуса, статистиката и съседните устройства.';

  @override
  String get repeater_telemetry => 'Телеметрия';

  @override
  String get repeater_telemetrySubtitle =>
      'Прегледайте телеметрията на сензорите и системните статистики';

  @override
  String get repeater_cli => 'Команден ред (CLI)';

  @override
  String get repeater_cliSubtitle => 'Изпрати команди към ретранслатора';

  @override
  String get repeater_neighbors => 'Съседи';

  @override
  String get repeater_neighborsSubtitle =>
      'Преглед на съседни възли с нулев скок.';

  @override
  String get repeater_settings => 'Настройки';

  @override
  String get repeater_settingsSubtitle =>
      'Конфигурирайте параметрите на повторителя';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Синхронизиране на часовника след влизане';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'По подразбиране следва „Повторители и стаи“ в настройките. Вкл. и Изкл. важат само за този повторител.';

  @override
  String get repeater_clockSyncDefault => 'По подразбиране';

  @override
  String get repeater_clockSyncOn => 'Вкл.';

  @override
  String get repeater_clockSyncOff => 'Изкл.';

  @override
  String get repeater_statusTitle => 'Статус на повтарянето';

  @override
  String get repeater_routingMode => 'Режим на маршрутизиране';

  @override
  String get repeater_refresh => 'Презареди';

  @override
  String get repeater_statusRequestTimeout =>
      'Заявката за статус премина прекалено дълго.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Грешка при зареждане на статуса: $error';
  }

  @override
  String get repeater_systemInformation => 'Информация за системата';

  @override
  String get repeater_battery => 'Батерия';

  @override
  String get repeater_clockAtLogin => 'Часовник (при влизане)';

  @override
  String get repeater_uptime => 'Наличност';

  @override
  String get repeater_queueLength => 'Дължина на опашката';

  @override
  String get repeater_debugFlags => 'Контролни точки за отстраняване на грешки';

  @override
  String get repeater_radioStatistics => 'Статистика на радиостанциите';

  @override
  String get repeater_lastRssi => 'Последна RSSI';

  @override
  String get repeater_lastSnr => 'Последна SNR';

  @override
  String get repeater_noiseFloor => 'Ниво на шум';

  @override
  String get repeater_txAirtime => 'TX време в ефир';

  @override
  String get repeater_rxAirtime => 'RX време в ефир';

  @override
  String get repeater_chanUtil => 'Използване на канала';

  @override
  String get repeater_packetStatistics => 'Статистика на пакетите';

  @override
  String get repeater_sent => 'Изпратено';

  @override
  String get repeater_received => 'Получено';

  @override
  String get repeater_duplicates => 'Дубликати';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days дни $hoursч $minutesм $secondsс';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '$hoursч $minutesм $secondsс';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Общо: $total, Flood: $flood, Директно: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Общо: $total, Flood: $flood, Директно: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Директен: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Общо: $total';
  }

  @override
  String get repeater_settingsTitle => 'Настройки на повтарящия се елемент';

  @override
  String get repeater_basicSettings => 'Основни настройки';

  @override
  String get repeater_repeaterName => 'Име на повтарящ се елемент';

  @override
  String get repeater_repeaterNameHelper =>
      'Показване на името на този повторител';

  @override
  String get repeater_adminPassword => 'Парола на администратора';

  @override
  String get repeater_adminPasswordHelper => 'Пълен достъпен парола';

  @override
  String get repeater_guestPassword => 'Парола на гост';

  @override
  String get repeater_guestPasswordHelper => 'Достъп с ограничен достъп';

  @override
  String get repeater_radioSettings => 'Настройки на радиостанцията';

  @override
  String get repeater_frequencyMhz => 'Честота (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX мощност';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Ширина на честотния спектър';

  @override
  String get repeater_spreadingFactor => 'Фактор на разпространение';

  @override
  String get repeater_codingRate => 'Скорост на кодиране';

  @override
  String get repeater_locationSettings => 'Настройки на местоположението';

  @override
  String get repeater_latitude => 'Широчина';

  @override
  String get repeater_latitudeHelper => 'Десетични градуси (напр. 37.7749)';

  @override
  String get repeater_longitude => 'Дължина';

  @override
  String get repeater_longitudeHelper =>
      'Градуси с десетични знаци (напр. -122.4194)';

  @override
  String get repeater_features => 'Характеристики';

  @override
  String get repeater_packetForwarding => 'Пренасочване на пакети';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Активирайте повторителя, за да препраща пакети.';

  @override
  String get repeater_guestAccess => 'Достъп за гости';

  @override
  String get repeater_guestAccessSubtitle => 'Разрешете само четене за гости';

  @override
  String get repeater_privacyMode => 'Режим на поверителност';

  @override
  String get repeater_privacyModeSubtitle =>
      'Скриване на име/местоположение в обявите';

  @override
  String get repeater_advertisementSettings => 'Настройки на обявите';

  @override
  String get repeater_localAdvertInterval => 'Интервал на локалната обява';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes минути';
  }

  @override
  String get repeater_floodAdvertInterval => 'Интервал на Flood обявата';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours часа';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Криптиран интервал на обявата';

  @override
  String get repeater_dangerZone => 'Опасна зона';

  @override
  String get repeater_rebootRepeater => 'Рестартирай повторителя';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Рестартира повторителя.';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Сигурни ли сте, че искате да рестартирате този повторител?';

  @override
  String get repeater_regenerateIdentityKey =>
      'Генерирай нов идентификационен ключ';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Генерирай нова двойка публичен/частен ключ';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Това ще генерира нова идентичност за повторителя. Продължете?';

  @override
  String get repeater_eraseFileSystem => 'Изтрий файловата система';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Форматирай файловата система на повторителя';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'ВНИМАНИЕ: Това ще изтрие всички данни от повторителя. Това не може да бъде отменено!';

  @override
  String get repeater_eraseSerialOnly =>
      'Изтриването е достъпно само през серийния терминал.';

  @override
  String repeater_commandSent(String command) {
    return 'Командата е изпратена: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Грешка при изпращане на командата: $error';
  }

  @override
  String get repeater_confirm => 'Потвърди';

  @override
  String get repeater_settingsSaved => 'Настройките са запазени успешно.';

  @override
  String get repeater_rxGain => 'RX усилване';

  @override
  String get repeater_rxGainHelper =>
      'По-висока чувствителност, по-голям ток (само за SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Множество потвърждения';

  @override
  String get repeater_multiAcksSubtitle =>
      'Потвърждавай съобщенията по множество канали за по-добро доставяне.';

  @override
  String get repeater_networkHealth => 'Състояние на мрежата';

  @override
  String get repeater_loopDetect => 'Откриване на цикли';

  @override
  String get repeater_loopDetectHelper =>
      'Изпратете пакети, които изглеждат като цикли в маршрутизацията.';

  @override
  String get repeater_loopDetectOff => 'Изключено';

  @override
  String get repeater_loopDetectMinimal => 'Минимален';

  @override
  String get repeater_loopDetectModerate => 'Умерен';

  @override
  String get repeater_loopDetectStrict => 'Строг';

  @override
  String get repeater_dutyCycle => 'Работен цикъл';

  @override
  String get repeater_dutyCycleHelper =>
      'Максимален процент на използване на времето в ефир';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Информация за оператора';

  @override
  String get repeater_ownerInfoHelper =>
      'Публични метаданни за този повторител';

  @override
  String get repeater_floodMax => 'Максимален брой скокове при Flood';

  @override
  String get repeater_floodMaxHelper =>
      'Максималният брой скокове, които един пакет може да премине (0-64)';

  @override
  String get repeater_advancedSettings => 'Разширени настройки';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Експериментални настройки за опитни оператори';

  @override
  String get repeater_pathHashMode => 'Размер на хеша на ID';

  @override
  String get repeater_pathHashModeHelper =>
      'Байтовете, използвани за кодиране на идентификатора на този повторител в таговете за откриване на потоци/цикли, са: 0=1 байт (256 идентификатора, до 64 скока), 1=2 байта (65 000 идентификатора, до 32 скока), 2=3 байта (16 милиона идентификатора, до 21 скока). Версиите 1.13 и по-старите фърмуери използват многобайтови пътища - само след като мрежата е актуализирана до версия 1.14 или по-нова.';

  @override
  String get repeater_keySettings => 'Изменяне на идентичности ключа';

  @override
  String get repeater_keySettingsSubtitle =>
      'Замени ключовият пар от публични/частни';

  @override
  String get repeater_prvKey => 'Частни ключ';

  @override
  String get repeater_prvKeyHelper =>
      'Нова приватна ключ на повторчето, 128-символовна шестнадатерична строка.';

  @override
  String get repeater_generatePrvKey => 'Генериране на случайна ключи';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Прервана поискна на ключова парта';

  @override
  String get repeater_pubKey => 'Публична ключ';

  @override
  String get repeater_pubKeyHelper =>
      'Та е публичната ключ, която се свързува с генериранта приватна ключ. Трябва да не настройте тоа напрямо.';

  @override
  String get repeater_pubKeyPrefix => 'Желата префикс';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Наискате публична ключ, който почева с този шестнадатницил. Ожидавани проби: $tries.';
  }

  @override
  String get repeater_txDelay => 'Забавяне на Flood TX';

  @override
  String get repeater_txDelayHelper =>
      'Разстоянието между пакетите при Flood трафик като множител на времето за пренос на пакета (0-2, по подразбиране 0.5). По-висока стойност означава по-малко сблъсъци, но по-бавно предаване.';

  @override
  String get repeater_directTxDelay => 'Забавяне на директното предаване';

  @override
  String get repeater_directTxDelayHelper =>
      'Интервал за директен (не-масов) трафик, като множител на времето за пренос на пакета (0-2, по подразбиране 0.3).';

  @override
  String get repeater_intThresh => 'Праг на смущенията';

  @override
  String get repeater_intThreshHelper =>
      'Прагът е зададен на нивото на шума на радиото, така че да отхвърля смущения, които са над този праг. 0 – изключва; активирайте само, ако забележите грешки в шумна честотна лента.';

  @override
  String get repeater_agcResetInterval => 'Интервал за нулиране на AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Колко често да се рестартира автоматичната настройка на усилването, за да се възстанови от състояние, в което усилването е блокирано. Времето за рестартиране е няколко секунди, като се определя като кратна на 4. 0 деактивира периодичното рестартиране.';

  @override
  String get repeater_actionsTitle => 'Действия';

  @override
  String get repeater_sendAdvert => 'Изпрати Flood обява';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Разпространи Flood обява в мрежата.';

  @override
  String get repeater_sendAdvertZeroHop => 'Изпрати Zero Hop обява';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Разпространи обява само с един скок (без повторители).';

  @override
  String get repeater_clockSync => 'Синхронизирай часовника сега';

  @override
  String get repeater_clockSyncSubtitle =>
      'Настройте времето на телефона си да съвпада с времето на повторителя.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action успешно';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action не успя: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Настройките са запазени - рестартирайте повторителя, за да ги приложите.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Някои настройки не успяха: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Грешка при запазване на настройките: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Обнови настройките на радиото';

  @override
  String get repeater_refreshPrivacyMode => 'Обнови режима на поверителност';

  @override
  String get repeater_refreshAll => 'Обнови всички';

  @override
  String get repeater_settingsNotLoaded =>
      'Настройките още не са заредени от този повторител.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Някои настройки не можаха да бъдат заредени. Използвайте бутоните за опресняване, за да опитате отново.';

  @override
  String repeater_refreshed(String label) {
    return '$label е обновено';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Грешка при обновяване на $label';
  }

  @override
  String get repeater_cliTitle => 'CLI на повторителя';

  @override
  String get repeater_debugNextCommand => 'Отстрани следващата команда';

  @override
  String get repeater_commandHelp => 'Помощ';

  @override
  String get repeater_clearHistory => 'Изчисти историята';

  @override
  String get repeater_noCommandsSent => 'Няма изпратени команди засега.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Въведете команда по-долу или използвайте бързи команди';

  @override
  String get repeater_enterCommandHint => 'Въведете команда...';

  @override
  String get repeater_previousCommand => 'Предишна команда';

  @override
  String get repeater_nextCommand => 'Следваща команда';

  @override
  String get repeater_enterCommandFirst => 'Въведете първо команда.';

  @override
  String get repeater_cliCommandFrameTitle => 'Рамка на CLI команда';

  @override
  String repeater_cliCommandError(String error) {
    return 'Грешка: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Вземи име';

  @override
  String get repeater_cliQuickGetRadio => 'Вземи радио';

  @override
  String get repeater_cliQuickGetTx => 'Вземи TX';

  @override
  String get repeater_cliQuickNeighbors => 'Съседи';

  @override
  String get repeater_cliQuickVersion => 'Версия';

  @override
  String get repeater_cliQuickAdvertise => 'Обяви';

  @override
  String get repeater_cliQuickClock => 'Часовник';

  @override
  String get repeater_cliQuickClockSync => 'Синхронизация на часовника';

  @override
  String get repeater_cliQuickDiscovery => 'Открий Съседи';

  @override
  String get repeater_cliHelpAdvert => 'Изпраща пакет за обява';

  @override
  String get repeater_cliHelpReboot =>
      'Рестартира устройството. (Забележка, може да получите \'Timeout\', което е нормално)';

  @override
  String get repeater_cliHelpClock =>
      'Показва текущото време според часовника на всяко устройство.';

  @override
  String get repeater_cliHelpPassword =>
      'Задава се нова администраторска парола за устройството.';

  @override
  String get repeater_cliHelpVersion =>
      'Показва версията на устройството и датата на компилация на фърмуера.';

  @override
  String get repeater_cliHelpClearStats =>
      'Рестартира различни статистики броячи до нула.';

  @override
  String get repeater_cliHelpSetAf => 'Задава времето на фактора.';

  @override
  String get repeater_cliHelpSetTx =>
      'Задава се мощността на предаване на LoRa в dBm (отчитане спрямо референтно ниво).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Активира или деактивира ролята на репитера за този възел.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Сървър на стаята) Ако е \"включено\", тогава влизането с празен парола ще бъде разрешено, но не може да публикува в стаята (само четене).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Задава максималния брой скокове на входящ Flood пакет (ако >= max, пакетът не се предава).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Задава праг на интерференцията (в dB). По подразбиране е 14. Задайте на 0, за да деактивирате откриването на интерференция на каналите.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Задава интервала за рестартиране на Автоматичния контролер за усилване. Задайте на 0, за да го деактивирате.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Активира или деактивира функцията \'двойни ACKs\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Задава интервала на таймера в минути за изпращане на локален (нулев скок) пакет за обява. Задайте на 0, за да го деактивирате.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Задава интервала на таймера в часове за изпращане на Flood пакет за обява. Задайте на 0, за да го деактивирате.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Задава/обновява паролата на гост. (за повторители, гостите могат да изпращат заявката \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Задава име на обявата.';

  @override
  String get repeater_cliHelpSetLat =>
      'Задава географска ширина на картата за обявата (в десетични градуси).';

  @override
  String get repeater_cliHelpSetLon =>
      'Задава географска дължина на картата за обявата. (десетични градуси)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Задава напълно нови радио параметри и ги запазва в предпочитанията. Изисква команда \"рестарт\", за да бъдат приложени.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Зададени (експериментални) основи (трябва да е > 1 за ефект) за прилагане на леко забавяне на получените пакети, базирано на силата на сигнала/резултата. Задайте на 0, за да го деактивирате.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Задава фактор, умножен по времето на въздух за Flood пакет и с рандомизирана система за слотове, за да забави предаването му (за да намали вероятността от сблъсъци).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Същото като txdelay, но за прилагане на случайна забавяне при препращането на пакети в директен режим.';

  @override
  String get repeater_cliHelpSetBridgeEnabled =>
      'Активиране/Деактивиране на мост.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Задайте забавяне преди преизпращане на пакети.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Изберете дали мостът ще предава препратени пакети или получени пакети.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Задайте скоростта на предаване за RS232 мостовете.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Задайте тайна за мостовете на EspNow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Задава персонализиран коефициент за коригиране на отчетеното напрежение на батерията (поддържа се само на избрани дъски).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Задава временни радио параметри за посочения брой минути, връщайки се към оригиналните радио параметри след това. (не се запазва в предпочитанията).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Променя ACL. Премахва съответстващия запис (по префикс на pubkey), ако \"permissions\" е нула. Добавя нов запис, ако pubkey-hex е с пълна дължина и не е в ACL. Актуализира запис, съответстващ на префикса на pubkey. Битовете за разрешения варират според ролята на firmware, но долните 2 бита са: 0 (Гост), 1 (Само четене), 2 (Четене и писане), 3 (Администратор).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Получава типа на моста: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Започва записване на пакети във файловата система.';

  @override
  String get repeater_cliHelpLogStop =>
      'Спира записването на пакети във файловата система.';

  @override
  String get repeater_cliHelpLogErase =>
      'Изтрива логовете от пакета от файловата система.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Показва списък с други възли на повторител, чути чрез обяви с нулев скок. Всяка линия е id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Премахва първия съвпадащ запис (по префикси на pubkey (hex)) от списъка с съседи.';

  @override
  String get repeater_cliHelpRegion =>
      '(сериен режим) Изброява всички дефинирани региони и текущите разрешения за Flood.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'Забележка: това е специално многокомандно извикване. Всяка следваща команда е име на регион (отстъпен с интервали, за да се покаже йерархията, с минимум един интервал). Завършва се чрез изпращане на празен ред/команда.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Търси регион с даден префикс на име (или \"\" за глобалния обхват). Отговаря с \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Добавя или актуализира дефиниция на регион с дадено име.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Премахва дефиниция на регион с дадено име. (трябва да съвпада точно и да няма подрегиони)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Задава разрешение \'Flood\' за посочената област. (\'\' за глобалния/стария обхват)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Премахва разрешението \"F\" за посочената област. (ЗАБЕЛЕЖКА: в момента не се препоръчва да се използва на глобално/старо ниво!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Отговаря с текущия \'home\' регион. (Забележка: не е приложена никъде, запазена за бъдещи нужди).';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Задава \'домашно\' региона.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Запазва списъка/картата с региони в съхранение.';

  @override
  String get repeater_cliHelpGps =>
      'Показва статуса на GPS. Когато GPS е изключен, отговаря само с \"off\", ако е включен отговаря с \"on\", статус, fix, брой на сателити.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Включва/Изключва GPS захранването.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Синхронизира времето на възела с GPS часовника.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Задава координатите на нодата по GPS и запазва предпочитанията.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Предоставя конфигурацията на обявата за местоположението на възела:\n- none: не включвайте местоположението в обявите\n- share: споделяйте gps местоположението (от SensorManager)\n- prefs: обявявайте местоположението, съхранено в предпочитанията';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Задава конфигурация на обявите за местоположение.';

  @override
  String get repeater_commandsListTitle => 'Списък с команди';

  @override
  String get repeater_commandsListNote =>
      'ЗАБЕЛЕЖКА: за различните команди \"set ...\", също така съществува команда \"get ...\".';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Невалидна честота (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => 'от -9 до 30 dBm';

  @override
  String get repeater_recvErrors => 'Грешки при приемане';

  @override
  String get room_postsStored => 'Публикации';

  @override
  String get room_postsPushed => 'Изпратени публикации';

  @override
  String get repeater_cliRegionLoadActive =>
      'Режим на зареждане на региони: изпращайте по едно име на регион на ред, с отстъп от интервали под съответния родител (добавете F след името, за да разрешите flood). Редовете не получават отговор. Изпратете празен ред, за да завършите, след което изпратете „region save“, за да запазите резултата.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Ред за регион или празно за завършване';

  @override
  String get repeater_cliRegionLoadEnd => '(край на зареждането на региони)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Задава верига от региони с една команда: всяко име се добавя под предишното; „name,parent“ добавя името и продължава под указания родител. Връща списъка с региони.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Задава максималния брой скокове за препращане на flood пакети без определена регионална област (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Задава максималния брой скокове за препращане на flood обяви (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Показва максималния брой скокове за flood пакети без определена област.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Показва максималния брой скокове за flood обяви.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Превключва RX усилването (LNA) на LoRa предния модул. Платки без такъв отговарят с „Error: unsupported“.';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Превключва TX усилването (PA) на LoRa предния модул. Платки без такъв отговарят с „Error: unsupported“.';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Показва дали RX усилването на LoRa предния модул е включено.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Показва дали TX усилването на LoRa предния модул е включено.';

  @override
  String get repeater_bridgeNote =>
      'Налично само за прошивка с мост (RS232 или ESP-NOW).';

  @override
  String get repeater_general => 'Общо';

  @override
  String get repeater_settingsCategory => 'Настройки';

  @override
  String get repeater_bridge => 'Мост';

  @override
  String get repeater_logging => 'Логване';

  @override
  String get repeater_neighborsRepeaterOnly => 'Съседи (Само за повтаряне)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Управление на региони (Само за повтарящ се канал)';

  @override
  String get repeater_regionNote =>
      'Регионните команди са въведени, за да управляват дефинициите и разрешенията на регионите.';

  @override
  String get repeater_gpsManagement => 'Управление на GPS';

  @override
  String get repeater_gpsNote =>
      'GPS командата е въведена, за да управлява теми, свързани с местоположението.';

  @override
  String get repeater_getCategory => 'Получете стойности';

  @override
  String get repeater_powerMgmt => 'Управление на енергията';

  @override
  String get repeater_sensors => 'Датчици';

  @override
  String get repeater_cliHelpPowerOff =>
      'Изключва устройството. (не се очаква отговор)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Възстановява часовника до известна историческа дата и рестартира устройството.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Изпраща обява, която достига само до съседни устройства (само до съседни мрежи).';

  @override
  String get repeater_cliHelpStartOta =>
      'Стартира актуализация на фърмуера чрез въздушното, на всички поддържани платки.';

  @override
  String get repeater_cliHelpTime =>
      'Задава времето на устройството към зададените секунди от началото на Unix ерата. Времето не може да се върне назад.';

  @override
  String get repeater_cliHelpBoard =>
      'Показва производителя на платката / идентификатора на хардуера.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Изпраща заявка за откриване на съседни възли. (Само за устройства тип репитер)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Показва дали режимът за пестене на енергия е активиран или деактивиран.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Активира или деактивира режима за пестене на енергия (ако е поддържан).';

  @override
  String get repeater_cliHelpErase =>
      '(Само за серийни устройства) Форматира файловата система на устройството. Изтрива всички настройки и контакти.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Задава максимално допустимия процент на използване на времето за предаване (от 1 до 100 процента). Вътрешно коригира фактора за времето на предаване.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Само за серийни номера) Заменя личната част от ключа за идентификация на устройството. Необходимо е да се рестартира устройството, за да се приложи. Генерира нов публичен ключ.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Само за SX126x) Превключва усиления на приемния сигнал (RX gain) за подобрена чувствителност при по-високо потребление на ток.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Задава низовете с информация за контакт на собственика, които са включени в обявите. Използвайте \'|\' за нови редове.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Задава режима за хеширане на пътищата. 0 = за стари системи, 1 = за стандартни системи, 2 = за строги системи. Влияе върху начина, по който се съпоставят маршрутите.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Задава чувствителността за откриване на цикли в маршрутизацията: изключена, минимална, умерена или строга.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Само за серийно управление) Бързо задава само честотата. Необходимо е рестартиране. Препоръчително е да се използват настройките за \"радио\", за да се зададат всички параметри.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Само за моста ESPNow) Определя WiFi канала (от 1 до 14), използван от моста.';

  @override
  String get repeater_cliHelpGetName => 'Показва зададеното име на възела.';

  @override
  String get repeater_cliHelpGetRole =>
      'Показва ролята на фърмуера (например повторител, сървър на стая и т.н.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Показва публичния ключ на устройството.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Само за серийния номер) Показва личната ключа на устройството. Трябва да се третира като тайна.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Показва дали функцията за пренасочване на пакети (ролята на повторителя) е активирана или деактивирана.';

  @override
  String get repeater_cliHelpGetTx => 'Показва текущата мощност на TX в dBm.';

  @override
  String get repeater_cliHelpGetFreq => 'Показва зададената честота в MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Показва пълните радио параметри: честота, ширина на честотния обхват, фактор на разпространение, скорост на кодиране.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Само за SX126x) Показва състоянието на усиления сигнал на RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Показва текущия коефициент на въздействие върху въздуха.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Показва текущия допустим цикъл на работа като процент.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Показва прага на интерференцията на канала в децибели (dB).';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Показва интервала за рестартиране на AGC в секунди.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Показва дали режимът \"двоен ACK\" е активиран (1) или деактивиран (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Показва дали е разрешено само четене за гостите.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Показва интервала на обявата в минути.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Показва интервала на Flood обявата в часове.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Показва зададения парол за гост.';

  @override
  String get repeater_cliHelpGetLat => 'Показва зададената географска ширина.';

  @override
  String get repeater_cliHelpGetLon => 'Показва зададената дължина.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Показва основната стойност на забавянето на сигнала.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Показва коефициента за забавяне при режим Flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Показва коефициента за забавяне при директен режим.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Показва максималния брой скокове при Flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Показва информацията за контакт на собственика.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Показва режима на хеширане на пътя (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Показва чувствителността към откриване на цикли.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Само за серийни устройства) Изброява настройките за контрол на достъпа в повторителя.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Показва дали мостът е активиран.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Показва забавянето на моста в милисекунди.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Показва дали мостът изпраща или получава пакети RX или TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Само за мост RS232) Показва скоростта на предаване на данните на моста.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Само за моста ESPNow) Показва канала на WiFi на моста.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Само за моста ESPNow) Показва споделения секрет на моста.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Само за NRF52) Показва версията на зареждащия софтуер.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Показва множителя на аналоговия-цифров преобразувател (мащабиране на напрежението от батерията).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Описва дали борда на директорите има поддръжка за управление на захранването.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Показва текущия източник на захранване: външен или батерия.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Показва най-скорошните причини за рестартиране и изключване.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Показва напрежението на батерията при стартиране, измерено в миливолта (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Чете персонализирана настройка на сензор чрез клавиш.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Създава персонализирана настройка за сензор.';

  @override
  String get repeater_cliHelpSensorList =>
      'Показва всички настройки на потребителските сензори, разделени на страници, започвайки от опционален индекс.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Показва текущия обхват на региона по подразбиране.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Задава обхвата на региона по подразбиране. Използвайте \"<null>\", за да го изчистите.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Списва регионите, които разрешават Flood трафик.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Списва региони, които забраняват Flood трафик.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Само за серия) Показва статистически данни на ниво пакет.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Само за конкретен сериал) Показва радиостатистика.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Само за серийния номер) Показва основните статистически данни за фърмуера.';

  @override
  String get telemetry_receivedData => 'Получени телеметрични данни';

  @override
  String get telemetry_requestTimeout => 'Заявката за телеметрия е прекъсната.';

  @override
  String get telemetry_noData => 'Няма налични данни за телеметрията.';

  @override
  String get telemetryProfile_title => 'Етикети за телеметрия';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Етикети: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Фърмуер: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'Фърмуерът още не е прочетен. Чете се след вход като администратор.';

  @override
  String get telemetryProfile_automatic => 'Автоматично';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Отговаря на този фърмуер: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch => 'Няма профил за този фърмуер';

  @override
  String get telemetryProfile_none => 'Без';

  @override
  String get telemetryProfile_noneSubtitle => 'Обикновени етикети на каналите';

  @override
  String get telemetryProfile_empty =>
      'Още няма профили с етикети: Отворете файл или поставете JSON';

  @override
  String get telemetryProfile_importFile => 'Отвори файл';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Неуспешно импортиране: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Запази файл';

  @override
  String telemetryProfile_saved(String file) {
    return 'Запазен $file';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Неуспешно запазване: $error';
  }

  @override
  String get telemetryProfile_import => 'Постави JSON';

  @override
  String get telemetryProfile_importHint =>
      'Поставете профил с етикети за телеметрия (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return 'Импортиран $name';
  }

  @override
  String get telemetryProfile_export => 'Копирай JSON';

  @override
  String telemetryProfile_exported(String name) {
    return '$name е копиран като JSON';
  }

  @override
  String get telemetryProfile_importedTag => 'Импортиран';

  @override
  String get telemetryProfile_remove => 'Премахни импортирания профил';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (сензорът изпрати $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Канал $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Батерия';

  @override
  String get telemetry_voltageLabel => 'Напрежение';

  @override
  String get telemetry_mcuTemperatureLabel => 'Температура на MCU';

  @override
  String get telemetry_temperatureLabel => 'Температура';

  @override
  String get telemetry_currentLabel => 'Текущо';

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
  String get telemetry_digitalInputLabel => 'Цифров вход';

  @override
  String get telemetry_digitalOutputLabel => 'Цифров изход';

  @override
  String get telemetry_analogInputLabel => 'Аналогов вход';

  @override
  String get telemetry_analogOutputLabel => 'Аналогов изход';

  @override
  String get telemetry_genericLabel => 'Общ сензор';

  @override
  String get telemetry_luminosityLabel => 'Осветеност';

  @override
  String get telemetry_presenceLabel => 'Присъствие';

  @override
  String get telemetry_humidityLabel => 'Влажност';

  @override
  String get telemetry_accelerometerLabel => 'Акселерометър';

  @override
  String get telemetry_pressureLabel => 'Налягане';

  @override
  String get telemetry_altitudeLabel => 'Надморска височина';

  @override
  String get telemetry_frequencyLabel => 'Честота';

  @override
  String get telemetry_percentageLabel => 'Процент';

  @override
  String get telemetry_concentrationLabel => 'Концентрация';

  @override
  String get telemetry_powerLabel => 'Мощност';

  @override
  String get telemetry_distanceLabel => 'Разстояние';

  @override
  String get telemetry_energyLabel => 'Енергия';

  @override
  String get telemetry_directionLabel => 'Посока';

  @override
  String get telemetry_timeLabel => 'Време';

  @override
  String get telemetry_gyrometerLabel => 'Жироскоп';

  @override
  String get telemetry_colourLabel => 'Цвят';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Превключвател';

  @override
  String get telemetry_polylineLabel => 'Полилиния';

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
  String get telemetry_error => 'Неуспешно получаване на данни';

  @override
  String get neighbors_receivedData => 'Получени данни за съседи';

  @override
  String get neighbors_requestTimedOut => 'Съседите поискат изтичане на време.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Грешка при зареждане на съседи: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Повторители Съседи';

  @override
  String get neighbors_noData => 'Няма налични данни за съседи.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Неизвестна $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Слушано преди $time.';
  }

  @override
  String get neighbors_tabList => 'Списък';

  @override
  String get neighbors_tabMap => 'Карта';

  @override
  String get neighbors_discoverTooltip => 'Изпрати заявка за откриване';

  @override
  String get neighbors_discoverySent =>
      'Заявката за откриване е изпратена до повторителя.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Откриването не успя: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Изтрий всички съседи';

  @override
  String get neighbors_eraseConfirm =>
      'Това премахва всички съседи от повторителя. Те ще се появят отново, когато се чуят техните обяви.';

  @override
  String get neighbors_erased => 'Всички съседи са изтрити.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Изтриването на съседите не успя: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return 'Получени $fetched от $total';
  }

  @override
  String get neighbors_retryRemaining => 'Опитай отново за останалите';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Няма съседи с местоположение за показване на картата.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return 'Скрити са $count съседи без местоположение.';
  }

  @override
  String get channelPath_title => 'Пътеки пъзел';

  @override
  String get channelPath_viewMap => 'Преглед на картата';

  @override
  String get channelPath_otherObservedPaths => 'Други Наблюдавани Пътища';

  @override
  String get channelPath_repeaterHops => 'Повтарящи се скокове';

  @override
  String get channelPath_noHopDetails =>
      'Детайлите за пакета не са предоставени.';

  @override
  String get channelPath_tooLongForRoute =>
      'Това съобщение беше твърде дълго, за да може радиото да предаде пътя му.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Зареждане на местоположенията на повторителите от онлайн картата...';

  @override
  String get channelPath_messageDetails => 'Подробности на съобщението';

  @override
  String get channelPath_senderLabel => 'Изпращач';

  @override
  String get channelPath_timeLabel => 'Време';

  @override
  String get channelPath_repeatsLabel => 'Повтаря';

  @override
  String channelPath_pathLabel(int index) {
    return 'Път $index';
  }

  @override
  String get channelPath_observedLabel => 'Наблюдавано';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Наблюдаван път $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Няма данни за местоположение.';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Неизвестно';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Директно';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 от $total скокове';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed от $total скокове';
  }

  @override
  String get channelPath_mapTitle => 'Карта на пътя';

  @override
  String get channelPath_noRepeaterLocations =>
      'Няма налични местоположения на повторителите за този път.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Път $index (Основен)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Пътеки';

  @override
  String get channelPath_observedPathHeader => 'Наблюдаван път';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Няма налични детайли за този пакет.';

  @override
  String get channelPath_unknownRepeater => 'Неизвестен повторител';

  @override
  String get community_title => 'Общност';

  @override
  String get community_create => 'Създай общност';

  @override
  String get community_createDesc =>
      'Създайте нова общност и я споделете чрез QR код.';

  @override
  String get community_join => 'Присъедини се';

  @override
  String get community_joinTitle => 'Присъедини се към общността';

  @override
  String community_joinConfirmation(String name) {
    return 'Искате ли да се присъедините към общността \"$name\"?';
  }

  @override
  String get community_scanQr => 'Сканирайте QR кода на общността';

  @override
  String get community_scanInstructions =>
      'Насочете камерата към QR код на общността';

  @override
  String get community_showQr => 'Покажи QR код';

  @override
  String get community_publicChannel => 'Обществено общност';

  @override
  String get community_hashtagChannel => 'Хаштаг на общността';

  @override
  String get community_name => 'Име на общността';

  @override
  String get community_enterName => 'Въведете име на общността';

  @override
  String community_created(String name) {
    return 'Общността \"$name\" е създадена';
  }

  @override
  String community_joined(String name) {
    return 'Присъединено общност \"$name\"';
  }

  @override
  String get community_qrTitle => 'Споделяне в общността';

  @override
  String community_qrInstructions(String name) {
    return 'Сканирайте този QR код, за да се присъедините към $name.';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Хаштаг каналите на общността са достъпни само за членове на общността';

  @override
  String get community_invalidQrCode => 'Невалиден QR код на общността';

  @override
  String get community_alreadyMember => 'Вече съм член';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Вие вече сте член на \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Добави публичен общностен канал';

  @override
  String get community_addPublicChannelHint =>
      'Автоматично добавете публичния канал за тази общност.';

  @override
  String get community_noCommunities => 'Няма присъединени общности още.';

  @override
  String get community_scanOrCreate =>
      'Сканирайте QR код или създайте общност, за да започнете.';

  @override
  String get community_manageCommunities => 'Управление на общности';

  @override
  String get community_delete => 'Напусни общността';

  @override
  String community_deleteConfirm(String name) {
    return 'Напускате \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Това ще изтрие също $count канал(а) и техните съобщения.';
  }

  @override
  String community_deleted(String name) {
    return 'Остави общността \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Регенерейрай секрет';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Регенерация на секретния ключ за \"$name\"? Всички членове ще трябва да сканират новия QR код, за да продължат комуникацията.';
  }

  @override
  String get community_regenerate => 'Регенерация';

  @override
  String community_secretRegenerated(String name) {
    return 'Секретно презареждане за \"$name\"';
  }

  @override
  String get community_updateSecret => 'Актуализирай тайна';

  @override
  String community_secretUpdated(String name) {
    return 'Секретно обновено за \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Сканьорвайте новия QR код, за да актуализирате секрета за \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Добави общностен хаштаг';

  @override
  String get community_addHashtagChannelDesc =>
      'Добавете хаштаг канал за тази общност';

  @override
  String get community_selectCommunity => 'Изберете общност';

  @override
  String get community_regularHashtag => 'Обикновен хаштаг';

  @override
  String get community_regularHashtagDesc =>
      'Общ хаштаг (всеки може да се присъедини)';

  @override
  String get community_communityHashtag => 'Общностен хаштаг';

  @override
  String get community_communityHashtagDesc => 'Само за членове на общността';

  @override
  String community_forCommunity(String name) {
    return 'За $name';
  }

  @override
  String get listFilter_tooltip => 'Филтрирайте и сортирайте';

  @override
  String get listFilter_sortBy => 'Сортирай по';

  @override
  String get listFilter_latestMessages => 'Последни съобщения';

  @override
  String get listFilter_heardRecently => 'Слушано е наскоро';

  @override
  String get listFilter_az => 'А-Я';

  @override
  String get listFilter_filters => 'Филтри';

  @override
  String get listFilter_all => 'Всички';

  @override
  String get listFilter_favorites => 'Любими';

  @override
  String get listFilter_addToFavorites => 'Добави към любими';

  @override
  String get listFilter_removeFromFavorites => 'Премахване от списъка с любими';

  @override
  String get listFilter_users => 'Потребители';

  @override
  String get listFilter_repeaters => 'Повторители';

  @override
  String get listFilter_roomServers => 'Сървъри на стая';

  @override
  String get listFilter_unreadOnly => 'Само непрочетените';

  @override
  String get listFilter_newGroup => 'Нова група';

  @override
  String get pathTrace_you => 'Вие';

  @override
  String get pathTrace_failed => 'Пътят за проследяване не успя.';

  @override
  String get pathTrace_notAvailable => 'Пътека за проследяване не е достъпна.';

  @override
  String get pathTrace_refreshTooltip => 'Обнови проследяването на пътя.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Един или повече от скоковете няма определено местоположение!';

  @override
  String get pathTrace_clearTooltip => 'Изчисти пътя';

  @override
  String get losSelectStartEnd => 'Изберете начални и крайни възли за LOS.';

  @override
  String losRunFailed(String error) {
    return 'Проверката на пряката видимост е неуспешна: $error';
  }

  @override
  String get losClearAllPoints => 'Изчистете всички точки';

  @override
  String get losRunToViewElevationProfile =>
      'Стартирайте LOS, за да видите профила на надморската височина';

  @override
  String get losMenuTitle => 'LOS меню';

  @override
  String get losMenuSubtitle =>
      'Докоснете възли или натиснете продължително карта за персонализирани точки';

  @override
  String get losShowDisplayNodes => 'Показване на възли на дисплея';

  @override
  String get losCustomPoints => 'Персонализирани точки';

  @override
  String losCustomPointLabel(int index) {
    return 'Персонализирано $index';
  }

  @override
  String get losPointA => 'Точка А';

  @override
  String get losPointB => 'Точка Б';

  @override
  String losAntennaA(String value, String unit) {
    return 'Антена A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Антена B: $value $unit';
  }

  @override
  String get losRun => 'Стартирайте LOS';

  @override
  String get losNoElevationData => 'Няма данни за надморска височина';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, чист LOS, минимално разстояние $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, блокиран от $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: проверка...';

  @override
  String get losStatusNoData => 'LOS: няма данни';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total ясно, $blocked блокирано, $unknown неизвестно';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Няма налични данни за надморска височина за една или повече проби.';

  @override
  String get losErrorInvalidInput =>
      'Невалидни данни за точки/надморска височина за изчисляване на LOS.';

  @override
  String get losRenameCustomPoint => 'Преименувайте персонализирана точка';

  @override
  String get losPointName => 'Име на точката';

  @override
  String get losShowPanelTooltip => 'Показване на LOS панел';

  @override
  String get losHidePanelTooltip => 'Скриване на LOS панела';

  @override
  String get losElevationAttribution =>
      'Данни за надморска височина: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Радиохоризонт';

  @override
  String get losLegendLosBeam => 'Линия на видимост';

  @override
  String get losLegendTerrain => 'Терен';

  @override
  String get losBlockedSpotsTitle => 'Ограничени места';

  @override
  String get losBlockedSpotsHint =>
      'Кликнете върху блокираната точка, за да я отбележите на картата.';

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
  String get losSelectedObstructionTitle => 'Избрано препятствие';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Блокирано от $obstruction $heightUnit, $distanceFromA от A и $distanceFromB от B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Честота';

  @override
  String get losFrequencyInfoTooltip => 'Преглед на детайли за изчислението';

  @override
  String get losFrequencyDialogTitle => 'Изчисляване на радиохоризонта';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Започвайки от k=$baselineK при $baselineFreq MHz, изчислението коригира k-фактора за текущата $frequencyMHz MHz лента, която определя границата на извития радиохоризонт.';
  }

  @override
  String get contacts_pathTrace => 'Пътен проследяване';

  @override
  String get contacts_ping => 'Пинг';

  @override
  String get contacts_repeaterPathTrace => 'Трасировка до повторител';

  @override
  String get contacts_repeaterPing => 'Пингване на повторителя';

  @override
  String get contacts_roomPathTrace => 'Трасиране на път до съ';

  @override
  String get contacts_roomPing => 'Ping на сървъра на стаята';

  @override
  String get contacts_chatTraceRoute => 'Трасиране на път';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Проследи маршрут към $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Клипборда е празна.';

  @override
  String get contacts_clipboardReadFailed =>
      'Клипбордът не може да бъде прочетен. Разрешете достъпа до клипборда в браузъра и опитайте отново.';

  @override
  String get contacts_invalidAdvertFormat => 'Невалидни данни за контакт';

  @override
  String get contacts_contactImported => 'Контактът е импортиран.';

  @override
  String get contacts_contactImportFailed =>
      'Контактът не е успешно импортиран.';

  @override
  String get discoveredContacts_export => 'Експортирай откритите контакти';

  @override
  String get discoveredContacts_import => 'Импортирай откритите контакти';

  @override
  String discoveredContacts_exported(String path) {
    return 'Откритите контакти са експортирани в $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Неуспешно експортиране на откритите контакти: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Импортирани са $count открити контакта.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Във файла за импортиране не са намерени контакти.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Импортирани: $imported, пропуснати вече известни: $skipped, нечетими записи: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Файлът не е експорт на открити контакти.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Файлът за импортиране е твърде голям (максимум $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Неуспешно импортиране на откритите контакти: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero Hop обява';

  @override
  String get contacts_floodAdvert => 'Flood обява';

  @override
  String get contacts_copyAdvertToClipboard => 'Копирай обявата в клипборда';

  @override
  String get contacts_addContactFromClipboard => 'Добави контакт от клипборда';

  @override
  String get contacts_scanQrCode => 'Сканиране на QR код';

  @override
  String get contacts_scanQrInstructions =>
      'Насочете камерата към QR код на контакт в MeshCore';

  @override
  String get contacts_qrFromGallery => 'Сканиране на QR код от галерията';

  @override
  String get contacts_noQrCodeFound =>
      'QR код не е намерен в избраното изображение.';

  @override
  String get contacts_qrGalleryFailed => 'Неуспешно отваряне на галерията.';

  @override
  String get contacts_ShareContact => 'Копирай контакт в клипборда';

  @override
  String get contacts_ShareContactZeroHop => 'Сподели контакт чрез обява';

  @override
  String get contacts_zeroHopContactAdvertSent => 'Изпратен контакт по обява.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Неуспешно изпращане на контакт.';

  @override
  String get contacts_contactAdvertCopied => 'Обявата е копирана в клипборда.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Копирането на обявата в клипборда не успя.';

  @override
  String get notification_activityTitle => 'Активност на MeshCore';

  @override
  String get notification_lowBatteryTitle => 'Ниска батерия';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Батерията на $deviceName е на $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'съобщения',
      one: 'съобщение',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'съобщения в канали',
      one: 'съобщение в канал',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'нови възли',
      one: 'нов възел',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Открит нов $contactType';
  }

  @override
  String get notification_receivedNewMessage => 'Получено ново съобщение';

  @override
  String get notification_sharedLocation => 'Сподели местоположение';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Сподели местоположение: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Реагира с $emoji';
  }

  @override
  String get notification_sentGif => 'Изпрати GIF';

  @override
  String get notification_sentImage => 'Изпрати изображение';

  @override
  String get notification_actionReply => 'Отговори';

  @override
  String get notification_actionMarkRead => 'Отбележи като прочетено';

  @override
  String get notification_actionMuteChannel => 'Заглуши канала';

  @override
  String get notification_replyHint => 'Съобщение';

  @override
  String get notification_you => 'Вие';

  @override
  String get notification_replyFailedTitle => 'Отговорът не е изпратен';

  @override
  String get notification_replyNotConnected =>
      'Няма връзка с радиото. Свържете се отново в MeshCore Open и изпратете отговора си повторно.';

  @override
  String get notification_replyTooLong =>
      'Отговорът ви е твърде дълъг, за да бъде изпратен от известие. Изпратете го от MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Този разговор вече не е налични в свързаното радио.';

  @override
  String get notification_replySendFailed =>
      'Възможно отговорът ви да не е изпратен. Проверете в MeshCore Open и опитайте отново.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open не работи. Отворете го и изпратете отговора си повторно.';

  @override
  String get export_messagesTitle => 'Съобщения';

  @override
  String get export_messagesDescription =>
      'Съобщения с отметка, запазени като файл Markdown.';

  @override
  String get export_locationsTitle => 'Местоположения на контакти';

  @override
  String get export_locationsDescription =>
      'Контакти с известно местоположение, запазени като файл GPX за приложения с карти.';

  @override
  String get settings_exportBookmarks => 'Отметки';

  @override
  String get settings_exportBookmarksSuccess => 'Отметките са експортирани.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Няма отметки за експортиране.';

  @override
  String get settings_gpxExportRepeaters => 'Повторители и стаи';

  @override
  String get settings_gpxExportContacts => 'Потребители / Компаньони';

  @override
  String get settings_gpxExportAll => 'Всички контакти';

  @override
  String get settings_gpxExportSuccess => 'GPX файлът е експортиран успешно.';

  @override
  String get settings_gpxExportNoContacts => 'Няма контакти за експортиране.';

  @override
  String get settings_gpxExportError => 'Възникна грешка при изнасяне.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Местоположения на повторител и сървър на стаята';

  @override
  String get settings_gpxExportChat => 'Местоположения на спътници';

  @override
  String get settings_gpxExportAllContacts =>
      'Местоположения на всички контакти';

  @override
  String get settings_gpxExportShareText =>
      'Картинни данни изнесени от meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open износ на данни за карта в формат GPX';

  @override
  String get snrIndicator_lastSeen => 'Последно видян';

  @override
  String get snrIndicator_unknownRepeater => 'Неизвестен повторител';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Този повторител още не е във вашите контакти. Името, местоположението и опциите му се появяват, когато радиото ви получи неговия advert.';

  @override
  String get contactsSettings_title => 'Настройки на контактите';

  @override
  String get contactsSettings_autoAddTitle =>
      'Автоматично добавяне на контакти';

  @override
  String get contactsSettings_autoAddDescription =>
      'Чутите за първи път възли от тези типове се добавят към контактите на радиото. Останалите можете да добавите по-късно от „Открити контакти“.';

  @override
  String get contactsSettings_otherTitle => 'Ограничения на списъка с контакти';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Потребители';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Повторители';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Сървъри на стая';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Сензори';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Презаписване на най-стария';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Когато списъкът с контакти на радиото е пълен, най-старият контакт извън любимите се заменя.';

  @override
  String get contactsSettings_hopLimit => 'Ограничение на скоковете';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (само директно)',
      zero: 'Без ограничение',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'Радиото добавя автоматично само контакти с по-малко скокове от тази стойност. В „Открити контакти“ пак се запазват всички.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Ограничаване на откритите контакти';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Приложението ограничава списъка „Открити контакти“ до $limit записа. При достигане на лимита по-старите контакти се премахват. Изключете, за да премахнете ограничението.';
  }

  @override
  String get discoveredContacts_Title => 'Открити контакти';

  @override
  String get discoveredContacts_noMatching => 'Няма съвпадащи контакти';

  @override
  String get discoveredContacts_searchHint => 'Търсене на открити контакти';

  @override
  String get discoveredContacts_contactAdded => 'Контакт добавен';

  @override
  String get discoveredContacts_addContact => 'Добави контакт';

  @override
  String get discoveredContacts_copyContact => 'Копирай контакт в клипборда';

  @override
  String get discoveredContacts_deleteContact => 'Изтрий контакт';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Изтриване на Всички Открити Контакти';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Сигурни ли сте, че искате да изтриете всички открити контакти?';

  @override
  String get discoveredContacts_scan => 'Сканиране за близки възли';

  @override
  String get discoveredContacts_scanTitle => 'Близки възли';

  @override
  String get discoveredContacts_scanExplanation =>
      'Моли възлите в обхват на директна радиовръзка да се обявят. Отговарят повторители и сензори. Сървърите за стаи и компаньоните обикновено не отговарят.';

  @override
  String get discoveredContacts_scanning => 'Сканиране…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Намерени $count възела',
      one: 'Намерен 1 възел',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Нито един възел не отговори. Повторителите ограничават честотата на отговорите, опитайте след минута.';

  @override
  String get discoveredContacts_scanAgain => 'Сканирай отново';

  @override
  String get discoveredContacts_scanFailed =>
      'Заявката за сканиране не можа да се изпрати.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Сигнал $snr dB · чуха ни с $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Вече в контактите';

  @override
  String get discoveredContacts_scanNameLater =>
      'Името се появява след следващата обява';

  @override
  String get chat_sendCooldown =>
      'Моля, изчакайте малко, преди да изпратите отново.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Преминете към най-старата непочетена статия';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Когато отворите чат с непрочетени съобщения, плъзнете надолу, за да видите първото непрочетено съобщение, вместо най-новото.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Автоматично зареждане на настройките на повторителя';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Заявява всяка настройка при отваряне на настройките на повторител. Всяка е отделна заявка през LoRa, така че е бавно и заема ефирно време. Когато е изключено, натиснете „Обнови всички“ или обновете отделни секции.';

  @override
  String get appSettings_languageHu => 'Унгарски';

  @override
  String get appSettings_languageJa => 'Японски';

  @override
  String get appSettings_languageKo => 'Корейски';

  @override
  String get radioStats_tooltip => 'Статистика за радио и мрежа';

  @override
  String get radioStats_screenTitle =>
      'Статистически данни за радиопредаванията';

  @override
  String get radioStats_sectionSignal => 'Сигнал';

  @override
  String get radioStats_sectionAirtime => 'Време на излъчване';

  @override
  String get radioStats_firmwareTooOld =>
      'Статистиката на радиостанцията изисква съвместимо софтуерно решение версия 1.11 или по-нова.';

  @override
  String get radioStats_waiting => 'Изчакване на данни…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Ниво на шума: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Извличане на данни за радиото…';

  @override
  String get radioStats_settingsTile => 'Статистически данни за радиостанции';

  @override
  String get translation_title => 'Превод';

  @override
  String get imageMessages_enableTitle =>
      'Включване на съобщения с изображения';

  @override
  String get imageMessages_enableSubtitle =>
      'Изпращайте изображения по мрежата. Изисква еднократно изтегляне на модела за изображения.';

  @override
  String get imageMessages_modelSectionTitle => 'Модел за изображения';

  @override
  String get imageMessages_downloadModel => 'Изтегли';

  @override
  String get imageMessages_cancelDownload => 'Отказ';

  @override
  String get imageMessages_removeModel => 'Изтрий модела';

  @override
  String get imageMessages_modelReady => 'Готов';

  @override
  String get imageMessages_modelNotPublished =>
      'Още не е публикуван – тази версия не може да го изтегли.';

  @override
  String get imageMessages_downloadFailed =>
      'Моделът за изображения не можа да се изтегли.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Автоматична обработка на изображения';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Възстановява всяко изображение веднага щом пристигне. Всеки път използва около 2 GB памет за секунда; оставете изключено, за да възстановявате с докосване.';

  @override
  String get translation_enableTitle => 'Активирайте превода';

  @override
  String get translation_enableSubtitle =>
      'Превеждайте входящите съобщения и позволявайте предварително превеждане преди изпращане.';

  @override
  String get translation_composerTitle => 'Преведете преди да изпратите';

  @override
  String get translation_composerSubtitle =>
      'Контролира началния статус на иконата за превод, създадена от композитора.';

  @override
  String get translation_autoIncomingTitle => 'Автоматичен превод на съобщения';

  @override
  String get translation_autoIncomingSubtitle =>
      'Превежда автоматично съобщенията за известия, както и за чатове или канали.';

  @override
  String get translation_translateMessage => 'Преведи съобщението';

  @override
  String get translation_targetLanguage => 'Целеви език';

  @override
  String get translation_useAppLanguage => 'Използвайте езика на приложението';

  @override
  String get translation_downloadedModelLabel => 'Изтегнат модел';

  @override
  String get translation_presetModelLabel =>
      'Предварително конфигуриран модел от Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL на ръководството';

  @override
  String get translation_downloadModel => 'Изтеглете модела';

  @override
  String get translation_downloading => 'Изтегляне...';

  @override
  String get translation_working => 'Работа...';

  @override
  String get translation_stop => 'Спрете';

  @override
  String get translation_mergingChunks =>
      'Съединяване на изтеглените части в един файл...';

  @override
  String get translation_downloadedModels => 'Изтеглени модели';

  @override
  String get translation_deleteModel => 'Изтриване на модела';

  @override
  String get translation_modelDownloaded => 'Моделът за превод е изтеглен.';

  @override
  String get translation_downloadStopped => 'Изтеглянето беше прекъснато.';

  @override
  String translation_downloadFailed(String error) {
    return 'Не успях да изтегля: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Въведете първо URL адрес на модела.';

  @override
  String get scanner_linuxPairingShowPin => 'Покажи PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Скриване на PIN кода';

  @override
  String get scanner_linuxPairingPinTitle => 'PIN за съвпадение чрез Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Въведете PIN кода за $deviceName (оставете празно, ако няма такъв).';
  }

  @override
  String get translation_messageTranslation => 'Превод на съобщението';

  @override
  String get translation_translateBeforeSending =>
      'Преведете преди да изпратите';

  @override
  String get translation_composerEnabledHint =>
      'Съобщенията ще бъдат преведени, преди да бъдат изпратени.';

  @override
  String get translation_composerDisabledHint =>
      'Изпращайте съобщения на оригиналния въведен език.';

  @override
  String translation_translateTo(String language) {
    return 'Превеждане на $language';
  }

  @override
  String get translation_translationOptions => 'Опции за превод';

  @override
  String get translation_systemLanguage => 'Език на системата';

  @override
  String get background_serviceTitle => 'MeshCore работи';

  @override
  String get background_serviceText => 'Поддържа връзката с радиото';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Изтрит $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Неуспешно изтриване: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Неуспешно обновяване на канала: $error';
  }

  @override
  String get contact_typeChat => 'Чат';

  @override
  String get contact_typeRepeater => 'Повторител';

  @override
  String get contact_typeRoom => 'Стая';

  @override
  String get contact_typeSensor => 'Сензор';

  @override
  String get contact_typeUnknown => 'Неизвестен';

  @override
  String get map_zoomIn => 'Увеличи';

  @override
  String get map_zoomOut => 'Намали мащаба';

  @override
  String get map_centerMap => 'Центрирай картата';

  @override
  String channels_communityShortId(String id) {
    return 'Идентификационен номер: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS потвърдено';

  @override
  String get pathTrace_legendInferred => 'Извлечена позиция';

  @override
  String get pathMap_viewSingle => 'Самостоятелен';

  @override
  String get pathMap_viewCombined => 'Комбиниран';

  @override
  String get pathMap_play => 'Пусни';

  @override
  String get pathMap_pause => 'Пауза';

  @override
  String get pathMap_replay => 'Повторение';

  @override
  String get pathMap_stepBack => 'Предишна стъпка';

  @override
  String get pathMap_stepForward => 'Следваща стъпка';

  @override
  String get pathMap_animationOn => 'Показвай анимацията на пакета';

  @override
  String get pathMap_animationOff => 'Скрий анимацията на пакета';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Стъпка $current от $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Наблюдавани пътища: $count';
  }

  @override
  String get pathMap_primary => 'Основен';

  @override
  String pathMap_alternate(int index) {
    return 'Алтернативен $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скока',
      one: '1 скок',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Споделена секция';

  @override
  String get pathMap_legendEstimated => 'Очаквана стойност на сегмента';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Използвани от $count пътища';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count скока нямат определено местоположение — показаният път е непълен',
      one: '1 скок няма определено местоположение — показаният път е непълен',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Покажи всички пътища';

  @override
  String get pathMap_hidePath => 'Скрий пътя';

  @override
  String get pathMap_showPath => 'Покажи пътя';

  @override
  String get pathMap_collapsePanel => 'Сгъни панела';

  @override
  String get pathMap_expandPanel => 'Разгъни панела';

  @override
  String get pathMap_expandHopList => 'Разгъни списъка със скокове';

  @override
  String get pathMap_showMap => 'Покажи картата';

  @override
  String get pathMap_noLocation => 'Без посочено местоположение';

  @override
  String get pathMap_followPacket => 'Проследи пакета';

  @override
  String get pathMap_unfollowPacket => 'Спри проследяването на пакета';

  @override
  String get imageSend_title => 'Изпращане на изображение';

  @override
  String get imageSend_cropNote =>
      'Преоразмерено до 512 × 512 · пропорциите не се запазват';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Компресирано до около $bytes байта. Моделът на получателя възстановява изображението, затова детайлите ще се различават.';
  }

  @override
  String get imageSend_viewOriginal => 'Оригинал';

  @override
  String get imageSend_viewReconstruction => 'Какво виждат получателите';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Това устройство не може да покаже реконструкцията.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'повторен $count пъти',
      one: 'повторен веднъж',
      zero: 'не е чут повторител',
    );
    return 'Пакет $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'повторен $count пъти',
      one: 'повторен веднъж',
      zero: 'не е чут повторител',
    );
    return 'Пакет за възстановяване: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Подготовка на прегледа…';

  @override
  String get imageSend_tryAnother => 'Опитай друга версия';

  @override
  String get imageSend_versionsHint =>
      'Всяка версия се възстановява малко по-различно. Изберете тази, която най-много прилича на вашата снимка.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Версия $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пакета',
      one: '1 пакет',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Моделът за изображения още не е изтеглен. Изтеглете го в настройките, за да изпращате изображения.';

  @override
  String get imageSend_originalSize => 'Оригинал';

  @override
  String get imageSend_onAirSize => 'В ефир';

  @override
  String get imageSend_quality => 'Качество';

  @override
  String get imageSend_qualityStandard => 'Стандартно';

  @override
  String get imageSend_qualityHigh => 'Високо';

  @override
  String get imageSend_packetsLabel => 'Пакети';

  @override
  String get imageSend_airtimeLabel => 'Време в ефир';

  @override
  String get imageSend_sizeLabel => 'Данни';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
      one: 'пакет',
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
  String get imageSend_radioUnknownTitle => 'Неизвестни настройки на радиото';

  @override
  String get imageSend_radioUnknownBody =>
      'Свържете се с устройство, за да се изчисли времето в ефир.';

  @override
  String get imageSend_longSendTitle => 'Дълго предаване';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Това ще заеме канала за около $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood маршрутизация: всеки повторител в обхват препредава всеки пакет, затова каналът остава зает по-дълго от посоченото тук време.';

  @override
  String get imageSend_parityTitle => 'Добавяне на пакет за възстановяване';

  @override
  String get imageSend_paritySubtitle =>
      'Един допълнителен пакет. Груповите съобщения не се потвърждават, затова така получателят може да възстанови изображението, ако се загуби един пакет.';

  @override
  String get imageSend_send => 'Изпрати';

  @override
  String get imageSend_cancel => 'Отказ';

  @override
  String get imageSend_encodeFailed =>
      'Това изображение не може да бъде кодирано.';

  @override
  String get imageSend_codecDownloading =>
      'Моделът за изображения още се изтегля.';

  @override
  String get imageSend_codecUnavailable =>
      'Изпращането на изображения не е налично на това устройство.';

  @override
  String get imageSend_codecDisabled =>
      'Съобщенията с изображения са изключени в настройките.';

  @override
  String get imageSend_deviceUnsupported =>
      'Това радио не може да изпраща пакети с изображения. Свържете устройство с companion фърмуер 13 или по-нов.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Изображенията се предават като групови данни, затова могат да се изпращат само в канал, а не в лично съобщение.';

  @override
  String get imageSend_tooLarge =>
      'Това изображение се кодира в повече пакети, отколкото форматът на мрежата позволява.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
      one: 'пакет',
    );
    return 'Изображението е изпратено като $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Изображението не можа да бъде изпратено: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Изпращане на изображение – пакет $sent от $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Възел $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received от $total пакета';
  }

  @override
  String get receivedImage_queued => 'Изчаква декодиране';

  @override
  String get receivedImage_tapToDecode => 'Натиснете за декодиране';

  @override
  String get receivedImage_decoding => 'Възстановяване… около 1 сек';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Непълно изображение – пристигнаха $received от $total пакета';
  }

  @override
  String get receivedImage_corrupt =>
      'Изображението не можа да бъде възстановено';

  @override
  String get receivedImage_decoderMissing =>
      'Получено изображение – декодирането на изображения е изключено';

  @override
  String get receivedImage_evicted => 'Изображението вече не се пази';

  @override
  String get receivedImage_retry => 'Опитай отново';

  @override
  String get receivedImage_decodeAgain => 'Декодирай отново';

  @override
  String get receivedImage_openSettings => 'Настройка';

  @override
  String get receivedImage_tapToProcess => 'Натискнете за обработка';

  @override
  String get receivedImage_save => 'Запази изображението';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Възстановено от ИИ от $bytes байта; фините детайли се генерират, а не се предават.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Реконструирано от ИИ';

  @override
  String get receivedImage_packetInfo => 'Информация за пакета';

  @override
  String get receivedImage_parityRecovered =>
      'Един пакет е възстановен от възстановителния пакет.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Възстановено за $ms мс';
  }

  @override
  String get receivedImage_saveFailed =>
      'Изображението не можа да бъде запазено';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'пакета',
      one: 'пакет',
    );
    return '$bytes байта · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds секунди';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes мин $seconds сек';
  }

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Над 158 байта: изпраща се най-много $count пъти';
  }

  @override
  String get reviewMode_dialogTitle => 'Вход в режим за преглед?';

  @override
  String get reviewMode_dialogBody =>
      'Режимът за преглед се свързва със симулирано радио с примерни контакти, канали и съобщения. Не е нужно реално радио.';

  @override
  String get reviewMode_confirm => 'Вход';

  @override
  String get reviewMode_cancel => 'Отказ';

  @override
  String get reviewMode_banner => 'Режим за преглед — симулирани данни';

  @override
  String get reviewMode_sendTest => 'Тестово съобщение';

  @override
  String get reviewMode_testSent => 'Скоро ще пристигне тестово съобщение.';

  @override
  String get reviewMode_exit => 'Изход';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Режимът за преглед не можа да се стартира: $error';
  }

  @override
  String get channels_waitForSync =>
      'Каналите все още се зареждат от радиото. Опитайте отново, когато синхронизацията приключи.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'Името е твърде дълго (макс. $maxBytes байта).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: въведете стойност';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Максимален брой скокове при Flood за Advert';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Максимален брой скокове, които може да премине разпространен Advert (0-64, по подразбиране 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Максимален брой скокове при Flood без обхват';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Максимален брой скокове за Flood без регионален обхват (0-64, по подразбиране 64). Ниска стойност, например 3, запазва трафика без обхват локален.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Като максимума при Flood';

  @override
  String get repeater_rxDelay => 'Забавяне на приемането';

  @override
  String get repeater_rxDelayHelper =>
      'Задържа Flood пакети, чути със слаб сигнал, преди препращане, така че пътищата със силен сигнал да са първи и да се изпращат по-малко дубликати (0-20, 0 го изключва).';

  @override
  String get repeater_cad => 'Откриване на активност в канала';

  @override
  String get repeater_cadHelper =>
      'Слуша за активност преди предаване и изчаква, докато каналът е зает. Работи заедно с прага на смущенията.';

  @override
  String get repeater_adcMultiplier =>
      'Калибриране на напрежението на батерията';

  @override
  String get repeater_adcMultiplierHelper =>
      'Множител за отчитането на напрежението на батерията (0-10). 0 използва стойността по подразбиране на платката.';

  @override
  String get repeater_boardSupportNote =>
      'Не всяка платка поддържа това. Неподдържаните платки отхвърлят промяната.';

  @override
  String get repeater_extraSf => 'Допълнителни фактори на разпространение (SF)';

  @override
  String get repeater_extraSfHelper =>
      'До 3 допълнителни фактора на разпространение (SF), които да се слушат едновременно, разделени със запетаи (например 9,10). Оставете празно, за да изключите.';

  @override
  String get repeater_lr2021Only =>
      'Само за репийтъри с радио LR2021. Другите репийтъри нямат тази настройка и я отхвърлят.';

  @override
  String get losMapDetailTooltip => 'Детайл на картата';

  @override
  String get losUnitsTooltip => 'Единици';

  @override
  String get losDistance => 'Разстояние';

  @override
  String get losClearance => 'Просвет';

  @override
  String get losBlockedBy => 'Блокирано от';

  @override
  String get losObstruction => 'Препятствие';

  @override
  String losDistanceFromA(String distance) {
    return '$distance от A';
  }

  @override
  String get losWorstBadge => 'НАЙ-ЛОШО';

  @override
  String losBlockedAmount(String amount) {
    return 'Блокирано $amount';
  }

  @override
  String get losFromA => 'От A';

  @override
  String get losFromB => 'От B';

  @override
  String get losElevation => 'Височина';

  @override
  String get losCenterOnMap => 'Центрирай на картата';

  @override
  String get losStatusClear => 'Ясно';

  @override
  String get losStatusMarginal => 'Гранично';

  @override
  String get losStatusBlocked => 'Блокирано';

  @override
  String get losStatusCheckingShort => 'Проверка';

  @override
  String get losStatusNoResult => 'Няма резултат';

  @override
  String get losSelectedPill => 'Избрано';

  @override
  String get gif_tapToLoad => 'Докоснете, за да заредите GIF';

  @override
  String get gif_loadFailedRetry =>
      'GIF не може да се зареди\nДокоснете за повторен опит';

  @override
  String get qr_cameraPermissionDenied =>
      'Достъпът до камерата е отказан.\nМоля, разрешете достъп до камерата в настройките.';

  @override
  String get qr_cameraUnsupported =>
      'Камерата не се поддържа на това устройство.';

  @override
  String get qr_cameraUnavailableTitle => 'Камерата не е налична';

  @override
  String get qr_cameraUnavailableDesktop =>
      'Приложението не може да използва камерата в Windows и Linux. Вместо това сканирайте QR код от изображение.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Камерата не можа да се стартира.\n$details';
  }

  @override
  String get qr_flash => 'Светкавица';

  @override
  String get qr_switchCamera => 'Превключване на камерата';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Моделът за изображения не можа да се изтегли: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Скриване: скрит, докато не напуснете картата.';

  @override
  String get map_markerRemoveHint =>
      'Премахване: остава скрит, докато не го възстановите от менюто за филтър.';

  @override
  String get map_markerRemoved => 'Маркерът е премахнат';

  @override
  String get map_restoreRemovedMarkers =>
      'Възстановяване на премахнатите маркери';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count премахнати';
  }

  @override
  String map_markersRestored(int count) {
    return 'Възстановени маркери: $count';
  }

  @override
  String get map_setLocationConfirmTitle => 'Задаване като ваша локация?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Вашият възел ще обявява тази позиция:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Задай локация';

  @override
  String get map_locationSetSuccess => 'Локацията на възела е обновена';

  @override
  String get map_locationSetFailed =>
      'Устройството не потвърди новата локация. Опитайте отново.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count маркера тук';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count споделени маркера. Докоснете, за да ги видите.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Вие и $count маркера';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Споделен маркер: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Обнови местоположението';

  @override
  String get map_locationUpdated => 'Местоположението е обновено';

  @override
  String map_locationNotShared(String name) {
    return '$name отговори без местоположение';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Няма отговор от $name';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return 'Мащаб $zoom';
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
    return 'Изтеглянето е отменено. Кеширани плочки: $count.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Районът е твърде голям';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Този район изисква $count плочки, повече от лимита от $max. Изберете по-малък район или по-малък максимален мащаб.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Това изтрива всяко съобщение в този разговор от това устройство. Действието не може да бъде отменено.';

  @override
  String get channels_clearChatConfirm =>
      'Това изтрива всяко съобщение в този канал от това устройство, включително получените изображения. Действието не може да бъде отменено.';

  @override
  String get channels_timeNow => 'сега';

  @override
  String channels_timeMinutes(int minutes) {
    return '$minutesм';
  }

  @override
  String channels_timeHours(int hours) {
    return '$hoursч';
  }

  @override
  String channels_timeDays(int days) {
    return '$daysд';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Неизвестен';

  @override
  String get pathMap_noSelfGpsFix => 'Локалният възел няма GPS фиксиране';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Пътната трасировка не можа да бъде изпратена: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Данните за надморска височина изискват интернет връзка';

  @override
  String get losResultStale =>
      'Остарял резултат: височината на антената е променена';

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
  String get telemetry_loading => 'Зареждане на телеметрия…';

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
      'Няма връзка с радио. Свържете се и опитайте отново.';

  @override
  String get settings_requiresConnection =>
      'Свържете се с радио, за да използвате това';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Невалидна TX мощност (от $min до $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved =>
      'Настройките на контакта са запазени';

  @override
  String get settings_locationClearHelper =>
      'Оставете и двете полета празни, за да премахнете локацията си.';

  @override
  String get settings_locationCleared => 'Локацията е премахната';

  @override
  String get settings_regionFetchDiscovering =>
      'Търсене на близки ретранслатори…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Запитване към ретранслатор $current от $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Все още няма известни ретранслатори. Добавете ретранслатор като контакт или изчакайте някой да обяви присъствие, после опитайте отново.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Нито един близък ретранслатор не отговори. Приближете се до ретранслатор и опитайте отново.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Маршрутизиране';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Нулиране на настройките за маршрутизация до стойностите по подразбиране';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Възстановяване на настройките за маршрутизация в този раздел до стойностите по подразбиране';

  @override
  String get appSettings_routingResetToDefault =>
      'Настройките за маршрутизация са нулирани до стойностите по подразбиране';

  @override
  String get appSettings_imageMessagesSection => 'Съобщения с изображения';

  @override
  String get appSettings_showApiKey => 'Показване на API ключа';

  @override
  String get appSettings_hideApiKey => 'Скриване на API ключа';

  @override
  String get translation_defaultModelName => 'Модел';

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
  String get repeater_radioDisconnected => 'Радиото е изключено';

  @override
  String get repeater_radioDisconnectedHint =>
      'Свържете се отново с радиото, за да изпращате команди, да опреснявате или да запазвате промени.';

  @override
  String get repeater_cliSend => 'Изпрати команда';

  @override
  String get repeater_cliCopyTranscript => 'Копирай транскрипта';

  @override
  String get repeater_cliShareTranscript => 'Сподели транскрипта';

  @override
  String get repeater_cliTranscriptCopied => 'Транскриптът е копиран';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Да се изчисти ли историята на командите? Действието не може да бъде отменено.';

  @override
  String get repeater_cliSearchCommands => 'Търсене на команди';

  @override
  String get repeater_cliNoMatchingCommands => 'Няма съвпадащи команди';

  @override
  String get debugLog_clearConfirm =>
      'Да се изчистят ли всички записи в дневника? Действието не може да бъде отменено.';

  @override
  String get repeater_unsavedChangesTitle => 'Незапазени промени';

  @override
  String get repeater_unsavedChangesMessage =>
      'Имате промени, които не са запазени в ретранслатора.';

  @override
  String get repeater_discardChanges => 'Отхвърли';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: командата е изпратена. Ретранслаторът не отговаря на тази команда.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value не е валидна стойност';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'Частният ключ трябва да е точно $length шестнадесетични знака';
  }

  @override
  String get contacts_advertFailed => 'Рекламата не можа да бъде изпратена';

  @override
  String get contacts_manageGroups => 'Управление на групи';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Префикс на ключ $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Свързан с';

  @override
  String get usbChooseSerialPort => 'Изберете сериен порт';

  @override
  String neighbors_durationSeconds(String seconds) {
    return '$secondsс';
  }

  @override
  String neighbors_durationMinutes(int minutes, String seconds) {
    return '$minutesм $secondsс';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hoursч $minutesм';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '$daysд $hoursч';
  }

  @override
  String get networkMap_settingsSection => 'Мрежова карта';

  @override
  String get networkMap_uploadTitle =>
      'Споделяне на това, което чува моето радио';

  @override
  String get networkMap_uploadExplanation =>
      'Когато това е включено и радиото е свързано, приложението изпраща към мрежовата карта на MeshCore Open кратко обобщение на пакетите, които радиото ви чува, за да може всеки да вижда кои повторители съществуват и как са свързани. Изпращат се типът, маршрутът, броят хопове, силата на сигнала и размерът на всеки пакет, както и имената на повторителите и приблизителното им местоположение от техните собствени обяви. Никога не се изпращат текст на съобщения, кой с кого говори, имена на канали, вашите контакти или точното ви местоположение: координатите се закръглят до около 2 км, а приложението получава нов случаен ID всеки ден.';

  @override
  String get networkMap_whatWeCollect => 'Какво събираме';

  @override
  String get networkMap_promptTitle => 'Ще помогнете ли за мрежовата карта?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open може да споделя това, което радиото ви чува, с публичната мрежова карта на map.meshcoreopen.org, за да може всеки да вижда кои повторители съществуват и как са свързани.\n\nНикога не се изпращат текст на съобщения, кой с кого говори, имена на канали, вашите контакти или точното ви местоположение. Координатите се закръглят до около 2 км.';

  @override
  String get networkMap_promptSettingsHint =>
      'Можете да промените това по всяко време в Настройки → Настройки на приложението → Мрежова карта.';

  @override
  String get networkMap_promptAccept => 'Споделям';

  @override
  String get networkMap_promptDecline => 'Не, благодаря';

  @override
  String get networkMap_statusOff => 'Изключено. Нищо не се изпраща.';

  @override
  String get networkMap_statusWaiting =>
      'Включено. Изчакване на връзка с радио.';

  @override
  String get networkMap_statusNothingSent =>
      'Включено. Още нищо не е изпратено.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Последно изпращане: $time. Пакети днес: $count.';
  }

  @override
  String get networkMap_sourceLocal => 'Локална';

  @override
  String get networkMap_sourceOnline => 'Онлайн';

  @override
  String get networkMap_sourceBoth => 'И двете';

  @override
  String get networkMap_sourceLocalHint => 'Възли, чути от радиото ви';

  @override
  String get networkMap_sourceOnlineHint =>
      'Повторители от онлайн картата на мрежата';

  @override
  String get networkMap_sourceBothHint =>
      'Възлите на радиото ви плюс онлайн картата на мрежата';

  @override
  String get networkMap_zoomInHint =>
      'Увеличете, за да видите онлайн мрежовата карта';

  @override
  String get networkMap_loadFailed =>
      'Онлайн мрежовата карта не можа да се зареди';

  @override
  String get networkMap_inYourContacts => 'В контактите ви';

  @override
  String get networkMap_status => 'Статус';

  @override
  String get networkMap_statusActive => 'Активен през последния час';

  @override
  String get networkMap_statusRecent => 'Чут през последното денонощие';

  @override
  String get networkMap_statusStale => 'Отдавна не е чут';

  @override
  String get networkMap_confirmed => 'Потвърден';

  @override
  String get networkMap_singleSource => 'Един източник, още непотвърден';

  @override
  String get networkMap_reports => 'Доклади';

  @override
  String get networkMap_locationEstimated =>
      'Приблизително местоположение, изчислено по тези, които са го чули';

  @override
  String get networkMap_locationAdvertised =>
      'Приблизително местоположение, от собствената му обява';

  @override
  String get networkMap_heardByRadio => 'Чут от вашето радио';

  @override
  String get networkMap_inYourArea => 'Във вашия район';

  @override
  String get networkMap_farAway =>
      'Далече. Управлението няма да стигне до него.';

  @override
  String get networkMap_addToContacts => 'Добави към контактите';

  @override
  String get networkMap_manage => 'Управление';

  @override
  String get networkMap_addedToContacts => 'Добавено към контактите';

  @override
  String get networkMap_addFailed => 'Неуспешно добавяне към контактите';

  @override
  String get networkMap_unnamed => 'Неназован повторител';

  @override
  String get holidayGreeting_halloween =>
      'Честит Хелоуин|Весел Хелоуин|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Честит Ден на благодарността|Честит Thanksgiving|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Весела Коледа|Честито Рождество|Честита Коледа|Весели празници|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Честита Нова година|Щастлива Нова година|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Зареди по-стари съобщения';

  @override
  String get messageFilter_title => 'Филтър за съобщения';

  @override
  String get messageFilter_settingsSubtitle =>
      'Скрива спам и повтарящи се съобщения';

  @override
  String get messageFilter_enabled => 'Филтрирай съобщенията';

  @override
  String get messageFilter_filteringSection => 'Филтриране';

  @override
  String get messageFilter_enabledSubtitle =>
      'Важи за всички канали, освен ако не е изключено в менюто на канала';

  @override
  String get messageFilter_info =>
      'Скрива спама и повтарящите се съобщения в каналите. Работи само в приложението и не засяга твоето радио компаньон.';

  @override
  String get messageFilter_displayTitle => 'Филтрирани съобщения';

  @override
  String get messageFilter_displayHide => 'Скрий напълно';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Скрива филтрираните съобщения, вместо да показва знак на мястото им';

  @override
  String get messageFilter_rulesSection => 'Твоите правила';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Правила ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Правила';

  @override
  String get messageFilter_rulesHint =>
      'Скрива съобщения по дума, фраза или име на подател';

  @override
  String get messageFilter_rulesEmptyTitle => 'Още няма правила';

  @override
  String get messageFilter_rulesEmpty =>
      'Добави дума, фраза или име на подател, за да скриваш съобщенията, които съвпадат';

  @override
  String get messageFilter_addRule => 'Добави правило';

  @override
  String get messageFilter_editRule => 'Редактирай правило';

  @override
  String get messageFilter_rulePattern => 'Дума, фраза или име';

  @override
  String get messageFilter_rulePatternHint => 'напр. meshos';

  @override
  String get messageFilter_ruleWhere => 'Търси в';

  @override
  String get messageFilter_ruleFieldText => 'Текст на съобщението';

  @override
  String get messageFilter_ruleFieldSender => 'Име на подателя';

  @override
  String get messageFilter_ruleFieldBoth => 'И двете';

  @override
  String get messageFilter_ruleMatch => 'Съвпадение';

  @override
  String get messageFilter_ruleMatchContains => 'Съдържа';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Цяла дума';

  @override
  String get messageFilter_ruleMatchExact => 'Точно';

  @override
  String get messageFilter_ruleDeleted => 'Правилото е изтрито';

  @override
  String get messageFilter_ruleSaved => 'Правилото е запазено';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count правила са изтрити',
      one: '1 правило е изтрито',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Изтриване на правила?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Да се изтрият ли $count правила от филтъра за съобщения?',
      one: 'Да се изтрие ли 1 правило от филтъра за съобщения?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count правила са включени',
      one: '1 правило е включено',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count правила са изключени',
      one: '1 правило е изключено',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Търсене на правила';

  @override
  String get messageFilter_rulesNoResults => 'Няма съответстващи правила';

  @override
  String get messageFilter_selectRules => 'Избор на правила';

  @override
  String get messageFilter_turnOn => 'Включи';

  @override
  String get messageFilter_turnOff => 'Изключи';

  @override
  String get messageFilter_automaticSection => 'Автоматично';

  @override
  String get messageFilter_duplicates => 'Повтарящи се съобщения';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Изпратено отново от един човек или от 3 или повече души';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Изпращания, броени за повторение: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'Един човек, всяко изпращане до 10 минути след предишното';

  @override
  String get messageFilter_repeatedCharacters => 'Повтарящи се символи';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Дълги поредици от един и същ знак, като „aaaaaaaaaaaaaaaaaaaa“';

  @override
  String get messageFilter_futureTimestamps => 'Час на съобщение в бъдещето';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Изпратени с час над 5 минути напред. Скрива и хора с грешен часовник на радиото.';

  @override
  String get messageFilter_learning => 'Учи се от сигналите за спам';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Отбелязани като спам: $spam, като „Не е спам“: $notSpam';
  }

  @override
  String get messageFilter_resetLearning => 'Нулирай наученото';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Забравя всичко, научено от съобщенията, отбелязани като спам, и от последните съобщения';

  @override
  String get messageFilter_resetLearningNothing => 'Още нищо не е научено';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Да се забрави ли всичко, което филтърът е научил? Правилата ти се запазват.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Филтрирани съобщения ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Списък с до 200 скорошни филтрирани съобщения от всички канали';

  @override
  String get messageFilter_filteredMessagesEmpty => 'Няма филтрирани съобщения';

  @override
  String get messageFilter_ghostSingle =>
      'Скрито съобщение · Докосни, за да го видиш';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скрити съобщения · Докосни, за да ги видиш',
      one: '$count скрито съобщение · Докосни, за да го видиш',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Показва се скрито съобщение · Докосни, за да го скриеш';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показват се $count скрити съобщения · Докосни, за да ги скриеш',
      one: 'Показва се 1 скрито съобщение · Докосни, за да го скриеш',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Филтрирано: съвпада с „$pattern“';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Филтрирано: подател „$pattern“';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Филтрирано: повтарящи се символи';

  @override
  String get messageFilter_reasonDuplicate =>
      'Филтрирано: повтарящо се съобщение';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Филтрирано: същото съобщение от няколко подателя';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Филтрирано: изпратено с час в бъдещето';

  @override
  String get messageFilter_reasonLearned =>
      'Филтрирано: прилича на съобщения, които си отбелязал като спам';

  @override
  String get messageFilter_reasonManual =>
      'Филтрирано: ти го отбеляза като спам';

  @override
  String get messageFilter_notSpam => 'Не е спам';

  @override
  String get messageFilter_hideAgain => 'Скрий';

  @override
  String get messageFilter_markSpam => 'Отбележи като спам';

  @override
  String get messageFilter_markedSpam => 'Отбелязано като спам';

  @override
  String get messageFilter_markedNotSpam => 'Отбелязано като не е спам';

  @override
  String get messageFilter_filterSender => 'Филтрирай този подател';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Да се скрият ли всички съобщения от „$name“?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Филтрирай съобщения като това…';

  @override
  String get messageFilter_channelToggle =>
      'Филтрирай съобщенията в този канал';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Скрито от твоя филтър за съобщения';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Офлайн · $name';
  }

  @override
  String get appBar_offline => 'Офлайн';

  @override
  String get appBar_reconnecting => 'Повторно свързване…';

  @override
  String get connectSheet_title => 'Свържи радио';

  @override
  String connectSheet_reconnect(String name) {
    return 'Свържи отново с $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Избери радио';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB или TCP';

  @override
  String get connectSheet_stopReconnecting => 'Спри повторното свързване';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Няма връзка с $name. Уверете се, че е включено и наблизо.';
  }

  @override
  String get chat_composerOffline =>
      'Свържете се с радио, за да изпращате съобщения';

  @override
  String get modelDownload_notDownloaded => 'Не е изтеглен';

  @override
  String get modelDownload_downloading => 'Изтегляне';

  @override
  String get modelDownload_active => 'Активен';

  @override
  String get modelDownload_failed => 'Неуспешно изтегляне';

  @override
  String get modelDownload_incomplete => 'Непълен';

  @override
  String get modelDownload_verifying => 'Проверка на изтеглянето';

  @override
  String get modelDownload_useModel => 'Използвай този модел';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Моделът не можа да бъде премахнат: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Компресия';

  @override
  String chatCompression_label(String mode) {
    return 'Компресия: $mode';
  }

  @override
  String get chatCompression_off => 'Изкл.';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Кир→Лат';

  @override
  String get chatCompression_sheetSubtitle =>
      'Важи за съобщенията, които изпращате в този чат. Запазва се на този телефон.';

  @override
  String get chatCompression_offDescription =>
      'Без компресия. Текстът се изпраща точно както е въведен. Всяко приложение може да го прочете. Не спестява байтове.';

  @override
  String get chatCompression_smazDescription =>
      'Компресия без загуби за кратък текст. Приложението на получателя трябва да поддържа SMAZ, иначе другите приложения показват нечетим текст от вида „s:…“. Използва се само когато съобщението става по-малко, така че не всички съобщения се компресират.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Компресия със загуби. Замества някои кирилски букви с подобни латински (А→A, З→3), за да спести байтове. Чете се във всяко приложение без декодиране, но точните знаци се променят, включително в изпратените от вас съобщения тук. Може да засегне копирането, търсенето и техническия текст. Резултатът зависи от избрания профил.';

  @override
  String get chatCompression_profile => 'Профил кир→лат';

  @override
  String get chatCompression_noStorageId =>
      'Компресията не може да се промени, докато този канал не се синхронизира с радиото.';

  @override
  String get chatCompression_saveFailed =>
      'Настройката за компресия не можа да се запази. Показана е запазената настройка.';

  @override
  String get messageMeta_smazCompressed => 'Компресирано със SMAZ';

  @override
  String get addContact_title => 'Добавяне на контакт';

  @override
  String get addContact_infoBanner =>
      'Ако знаете публичния ключ на човека, с когото искате да се свържете, можете да го добавите ръчно, без да чакате той да се обяви (advert).';

  @override
  String get addContact_contactType => 'Тип контакт';

  @override
  String get addContact_name => 'Име';

  @override
  String get addContact_nameRequired => 'Моля, въведете име';

  @override
  String get addContact_publicKeyHex => 'Публичен ключ (hex)';

  @override
  String get addContact_publicKeyRequired => 'Моля, въведете публичен ключ';

  @override
  String get addContact_publicKeyInvalid =>
      'Публичният ключ трябва да е 64 hex символа (32 байта)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Публичният ключ е попълнен. Изберете тип контакт, въведете име и натиснете „Запази“.';

  @override
  String get addContact_fromDiscovered => 'Добавяне от открити контакти';

  @override
  String get addContact_saveFailed => 'Контактът не можа да бъде добавен.';

  @override
  String get coordinateMap_title => 'Местоположение';

  @override
  String get coordinate_copyLocation => 'Копирай местоположението';

  @override
  String get coordinate_openInMaps => 'Отвори в карти';

  @override
  String get coordinate_copied => 'Местоположението е копирано';

  @override
  String get chess_menuGames => 'Игри на шах';

  @override
  String chess_menuGamesCount(int count) {
    return 'Игри на шах ($count)';
  }

  @override
  String get chess_sheetTitle => 'Шах';

  @override
  String get chess_sectionNewGame => 'Нова игра';

  @override
  String get chess_sectionYourGames => 'Вашите игри';

  @override
  String get chess_sectionInvites => 'Отворени покани';

  @override
  String get chess_sectionLive => 'Текущи игри';

  @override
  String get chess_sectionFinished => 'Приключили';

  @override
  String get chess_newChallenge => 'Предизвикай някого';

  @override
  String get chess_newChallengeSubtitle =>
      'Изберете някого, чут наскоро в този канал';

  @override
  String get chess_newOpenInvite => 'Публикувай отворена покана';

  @override
  String get chess_newOpenInviteSubtitle => 'Всеки в този канал може да приеме';

  @override
  String get chess_emptyTitle => 'Все още няма игри';

  @override
  String get chess_emptySubtitle =>
      'Предизвикайте някого или публикувайте отворена покана. Всеки в канала може да наблюдава.';

  @override
  String chess_vs(String white, String black) {
    return '$white срещу $black';
  }

  @override
  String get chess_unknownPlayer => 'Неизвестен';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter предизвиква $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Вашата отворена покана';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Предизвикахте $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Игра с $name';
  }

  @override
  String get chess_rowStarting => 'Изчакване играта да започне';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Ход $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name търси игра';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name ви предизвиква';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Време за ход: $deadline';
  }

  @override
  String get chess_accept => 'Приеми';

  @override
  String get chess_decline => 'Откажи';

  @override
  String get chess_remove => 'Премахни';

  @override
  String get chess_cancelInvite => 'Отмени поканата';

  @override
  String get chess_cancelInviteTitle => 'Да се отмени ли тази покана?';

  @override
  String get chess_sendFailed =>
      'Неуспешно изпращане. Проверете връзката с радиото.';

  @override
  String chess_challengeSent(String name) {
    return 'Предизвикателството е изпратено до $name';
  }

  @override
  String get chess_inviteSent => 'Отворената покана е публикувана';

  @override
  String get chess_pickOpponent => 'Скоро никой не е писал в този канал.';

  @override
  String get chess_noRecentSenders => 'Кого да предизвикате';

  @override
  String get chess_deadlineLabel => 'Време за ход';

  @override
  String get chess_deadlineNone => 'Без ограничение';

  @override
  String get chess_deadline15m => '15 минути';

  @override
  String get chess_deadline1h => '1 час';

  @override
  String get chess_deadline6h => '6 часа';

  @override
  String get chess_deadline1d => '1 ден';

  @override
  String get chess_deadline3d => '3 дни';

  @override
  String get chess_colourLabel => 'Вашият цвят';

  @override
  String get chess_colourRandom => 'Случаен';

  @override
  String get chess_colourWhite => 'Бели';

  @override
  String get chess_colourBlack => 'Черни';

  @override
  String get chess_sendChallenge => 'Изпрати предизвикателство';

  @override
  String get chess_postInvite => 'Публикувай поканата';

  @override
  String get chess_gameGone => 'Тази игра вече не е налична.';

  @override
  String chess_playerYou(String name) {
    return '$name (вие)';
  }

  @override
  String get chess_toMoveChip => 'На ход';

  @override
  String get chess_statusYourMove => 'Вашият ход';

  @override
  String chess_statusWaiting(String name) {
    return 'Изчакване на $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name е на ход';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Остава $time за този ход';
  }

  @override
  String get chess_statusOverdue => 'Времето за този ход изтече';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name предлага реми';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Дъската ще се появи със следващия ход.';

  @override
  String get chess_statusUnverified =>
      'Играчите още не са потвърдени. Поискайте обновяване, за да ги проверите.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Играчите не са потвърдени: този телефон не е чул поканата.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Ходът ви може да не е изпратен. Докоснете „Поискай обновяване“, за да го изпратите отново.';

  @override
  String get chess_actionResign => 'Предай се';

  @override
  String get chess_actionOfferDraw => 'Предложи реми';

  @override
  String get chess_actionAcceptDraw => 'Приеми реми';

  @override
  String get chess_actionClaimTimeout => 'Поискай победа по време';

  @override
  String get chess_actionNudge => 'Поискай обновяване';

  @override
  String get chess_actionNudgeTooltip =>
      'Помолете играчите да изпратят отново последния ход';

  @override
  String get chess_resignConfirmTitle => 'Да се предадете ли в тази игра?';

  @override
  String get chess_resignConfirmBody => 'Противникът ви печели.';

  @override
  String get chess_movesTitle => 'Ходове';

  @override
  String get chess_noMovesYet => 'Още няма ходове';

  @override
  String get chess_movesMissed => '(пропуснат)';

  @override
  String get chess_promoteTitle => 'Промоция в';

  @override
  String get chess_pieceQueen => 'Дама';

  @override
  String get chess_pieceRook => 'Топ';

  @override
  String get chess_pieceBishop => 'Офицер';

  @override
  String get chess_pieceKnight => 'Кон';

  @override
  String get chess_pieceKing => 'Цар';

  @override
  String get chess_piecePawn => 'Пешка';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, бели';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, черни';
  }

  @override
  String get chess_resultDraw => 'Реми';

  @override
  String chess_resultWon(String name) {
    return '$name печели';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Мат';

  @override
  String get chess_endResignation => 'Предаване';

  @override
  String get chess_endTimeout => 'По време';

  @override
  String get chess_endDrawAgreed => 'Реми по споразумение';

  @override
  String get chess_endStalemate => 'Пат';

  @override
  String get chess_endInsufficient => 'Недостатъчно материал за мат';

  @override
  String get chess_endFiftyMoves => 'Правило за 50 хода';

  @override
  String get chess_endRepetition => 'Повторение';

  @override
  String get chess_endCancelled => 'Поканата е отменена';

  @override
  String get chess_endDeclined => 'Предизвикателството е отхвърлено';

  @override
  String get chess_endExpired => 'Поканата е изтекла';

  @override
  String get chess_endTaken => 'Някой друг прие първи';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days д $hours ч';
  }

  @override
  String get chess_notificationSender => 'Шах';

  @override
  String chess_notifyChallenge(String name) {
    return '$name ви предизвиква на игра';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name прие играта ви';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name прие играта ви. Играете с белите, ваш ред е.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name отхвърли предизвикателството ви';
  }

  @override
  String get chess_notifyTaken => 'Някой друг прие тази игра първи';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Играта ви започна. Играете с белите, ваш ред е.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name изигра $move. Ваш ред е.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Играта ви с $name приключи';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name се предаде. Вие печелите.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name предлага реми';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name прие реми';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name поиска победа по време';
  }

  @override
  String get messageUrlImageLoadFailed => 'Изображението не може да се зареди';

  @override
  String get repeater_accessRegionsTitle => 'Достъп и региони';

  @override
  String get repeater_aclAdd => 'Добави придружаващо устройство';

  @override
  String get repeater_aclAddAction => 'Добави придружаващо устройство';

  @override
  String get repeater_aclEmpty => 'Няма придружаващи устройства в ACL';

  @override
  String get repeater_aclInvalidPubkey =>
      'Въведете пълния публичен ключ (64 hex символа)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'ACL не можа да се зареди: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Натиснете «Обнови», за да заредите ACL от повторителя';

  @override
  String get repeater_aclManualAdd => 'Добави';

  @override
  String get repeater_aclManualEntry => 'Публичен ключ';

  @override
  String get repeater_aclManualEntryHelper =>
      'Пълен публичен ключ в hex (64 символа)';

  @override
  String get repeater_aclNoCompanionsFound =>
      'Не са намерени придружаващи устройства';

  @override
  String get repeater_aclRefresh => 'Обнови ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Премахни $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Да се премахне ли $name от ACL?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Премахване от ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Премахни от ACL';

  @override
  String get repeater_aclRole => 'Роля';

  @override
  String get repeater_aclRoleAdmin => 'Администратор';

  @override
  String get repeater_aclRoleGuest => 'Гост';

  @override
  String get repeater_aclRoleReadOnly => 'Само за четене';

  @override
  String get repeater_aclRoleReadWrite => 'Четене и запис';

  @override
  String get repeater_aclScreenTitle => 'Списък за контрол на достъпа';

  @override
  String get repeater_aclSearch => 'Търсене на придружаващи устройства';

  @override
  String get repeater_aclTileSubtitle =>
      'Придружаващи устройства, на които е разрешено да влизат в този повторител';

  @override
  String get repeater_aclTitle => 'Контрол на достъпа';

  @override
  String get repeater_aclUnknownNode => 'Непознат възел';

  @override
  String get repeater_cliCommandCopied => 'Командата е копирана';

  @override
  String get repeater_cliResendCommand => 'Изпрати командата отново';

  @override
  String get repeater_regionsAdd => 'Добави регион';

  @override
  String get repeater_regionsAddAction => 'Добави регион';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Подрегион на $parent';
  }

  @override
  String get repeater_regionsDefault => 'Регион по подразбиране';

  @override
  String get repeater_regionsDefaultHelper =>
      'Обхватът, използван за собствения трафик на този повторител';

  @override
  String get repeater_regionsDefaultNone => 'Няма';

  @override
  String get repeater_regionsEmpty => 'Няма зададени региони';

  @override
  String get repeater_regionsFloodAllowed => 'Flood е разрешен';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Разреши Flood';

  @override
  String get repeater_regionsFloodDenied => 'Flood е забранен';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Забрани Flood';

  @override
  String get repeater_regionsHasChildren =>
      'има подрегиони. Първо премахнете тях';

  @override
  String get repeater_regionsHome => 'Домашен регион';

  @override
  String get repeater_regionsHomeHelper =>
      'Къде се намира този повторител в дървото на регионите';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Регионите не можаха да се заредят: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Натиснете «Обнови», за да заредите регионите от повторителя';

  @override
  String get repeater_regionsParent => 'Родителски регион';

  @override
  String get repeater_regionsParentHelper =>
      'По избор. Поставя новия регион под съществуващ';

  @override
  String get repeater_regionsRefresh => 'Обнови регионите';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Премахни $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Да се премахне ли $name от повторителя?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Премахване на регион';

  @override
  String get repeater_regionsRemoveTooltip => 'Премахни региона';

  @override
  String get repeater_regionsScreenTitle => 'Региони на повторителя';

  @override
  String get repeater_regionsTileSubtitle =>
      'Flood региони и домашен регион на този повторител';

  @override
  String get repeater_regionsTitle => 'Региони';

  @override
  String get repeater_regionsWildcard => 'Без регион (*)';

  @override
  String get repeater_startOta => 'Стартирай OTA';

  @override
  String get repeater_startOtaConfirm =>
      'Това ще вкара повторителя в OTA режим. Да продължи ли?';

  @override
  String get repeater_startOtaSubtitle =>
      'Това ще вкара повторителя в OTA режим';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Последно свързване: $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => 'Последно свързване: току-що';

  @override
  String get deviceInfo_storage => 'Памет';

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
  String get deviceInfo_device => 'Устройство';

  @override
  String get deviceInfo_model => 'Модел';

  @override
  String get deviceInfo_buildDate => 'Дата на компилация';

  @override
  String get deviceInfo_runningSince => 'Работи от';

  @override
  String get deviceInfo_radioClock => 'Часовник на радиото';

  @override
  String deviceInfo_clockBehind(String duration) {
    return 'Изостава с $duration';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return 'Избързва с $duration';
  }

  @override
  String get deviceInfo_clockInSync => 'Синхронизиран';

  @override
  String get deviceInfo_connection => 'Връзка';

  @override
  String get deviceInfo_link => 'Интерфейс';

  @override
  String get deviceInfo_connectedSince => 'Свързано от';

  @override
  String get deviceInfo_lastConnected => 'Последно свързване';

  @override
  String get deviceInfo_signal => 'Сигнал';

  @override
  String get deviceInfo_signalUpdated => 'Обновява се на всеки 10с';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'PIN за Bluetooth';

  @override
  String get deviceInfo_pinFixed => 'Фиксиран';

  @override
  String get deviceInfo_pinNotFixed => 'Не е фиксиран';

  @override
  String get deviceInfo_pinNotFixedHint => 'Случаен или 123456';

  @override
  String get deviceInfo_reportPinNotFixed =>
      'Не е фиксиран (случаен или по подразбиране)';

  @override
  String get deviceInfo_locationSet => 'Зададено';

  @override
  String get deviceInfo_locationNotSet => 'Не е зададено';

  @override
  String get deviceInfo_showPin => 'Покажи PIN';

  @override
  String get deviceInfo_hidePin => 'Скрий PIN';

  @override
  String get deviceInfo_frequency => 'Честота';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'TX мощност';

  @override
  String get deviceInfo_hashSize => 'Размер на хеша';

  @override
  String get deviceInfo_repeat => 'Повторение';

  @override
  String get deviceInfo_on => 'Вкл.';

  @override
  String get deviceInfo_off => 'Изкл.';

  @override
  String get deviceInfo_airtimeDescription => 'Общо от стартирането на радиото';

  @override
  String get deviceInfo_privacy => 'Поверителност';

  @override
  String get deviceInfo_transmit => 'Предаване';

  @override
  String get deviceInfo_receive => 'Приемане';

  @override
  String get deviceInfo_telemetryDescription =>
      'От радиото ви, обновява се при отваряне или опресняване на страницата';

  @override
  String get deviceInfo_asText => 'Като текст';

  @override
  String get deviceInfo_viewAsText => 'Покажи като текст';

  @override
  String get deviceInfo_copied => 'Информацията за устройството е копирана';

  @override
  String get deviceInfo_saved => 'Информацията за устройството е запазена';

  @override
  String get deviceInfo_reportGenerated => 'Създадено';

  @override
  String get deviceInfo_protocolVersion => 'Версия на протокола';

  @override
  String get deviceInfo_customVars => 'Потребителски променливи';

  @override
  String get deviceInfo_maxTxPower => 'Макс. TX мощност';

  @override
  String get deviceInfo_noiseFloor => 'Ниво на шума';

  @override
  String get deviceInfo_lastRssi => 'Последен RSSI';

  @override
  String get deviceInfo_lastSnr => 'Последно SNR';

  @override
  String deviceInfo_db(String db) {
    return '$db dB';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '$daysд $hoursч';
  }

  @override
  String deviceInfo_durationHours(int hours, int minutes) {
    return '$hoursч $minutesм';
  }

  @override
  String deviceInfo_durationMinutes(int minutes, int seconds) {
    return '$minutesм $secondsс';
  }

  @override
  String deviceInfo_durationSeconds(int seconds) {
    return '$secondsс';
  }

  @override
  String deviceInfo_forDays(int days, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дни',
      one: '$days ден',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '$hours час',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дни',
      one: '$days ден',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '$hours час',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forMinutes(int minutes) {
    return '$minutes мин.';
  }

  @override
  String deviceInfo_forSeconds(int seconds) {
    return '$seconds сек.';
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
  String get deviceInfo_app => 'Приложение';

  @override
  String get shareContact_title => 'Сподели контакт';

  @override
  String get shareContact_scanHint => 'Сканирайте, за да добавите този контакт';

  @override
  String get shareContact_copyKey => 'Копирай ключа';

  @override
  String get shareContact_shareFailed => 'Контактът не можа да бъде споделен';

  @override
  String get shareContact_info =>
      'За да си пишете директно с някого, той трябва да ви има в контактите си, а вие трябва да го имате във вашите.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Присъединяване към #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'Това добавя публичен хаштаг канал. Всеки може да се присъедини.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'Това добавя хаштаг канал на общността $community. Само членовете на тази общност могат да се присъединят.';
  }

  @override
  String get chat_joinHashtagAction => 'Присъедини се';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Неуспешно присъединяване към #$tag';
  }

  @override
  String get mention_suggestions => 'Предложения за споменаване';

  @override
  String get mention_recent => 'Скорошни';

  @override
  String get repeater_deviceInfoSubtitle => 'Фърмуер и информация за оператора';

  @override
  String get repeaterInfo_operatorInfo => 'Информация за оператора';

  @override
  String get repeaterInfo_firmwareCopied => 'Версията на фърмуера е копирана';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Базиран на MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Компилация $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied =>
      'Информацията за оператора е копирана';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Няма отговор от повторителя';

  @override
  String get repeaterInfo_needsFirmware =>
      'Фърмуерът на този повторител не споделя нито версията си, нито информацията за оператора. Изисква се v1.12 или по-нова.';

  @override
  String get repeaterInfo_adminDetails => 'Администраторски данни';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Всяка стойност се заявява само при докосване';

  @override
  String get repeaterInfo_tapToLoad => 'Докоснете, за да заредите';

  @override
  String get repeaterInfo_lastReset => 'Последно рестартиране';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Изключване: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Не е налично в този фърмуер';

  @override
  String get repeaterInfo_notOnBoard => 'Не е налично на тази платка';

  @override
  String get repeaterInfo_power => 'Захранване';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Соларно: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Външно: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Зареждане: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: няма отговор';
  }

  @override
  String get common_yes => 'Да';

  @override
  String get common_no => 'Не';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Не е зададена';

  @override
  String get mcoimg_drawAction => 'Нарисувай изображение (MCOimg)';

  @override
  String get mcoimg_received => 'Получено изображение';

  @override
  String get mcoimg_cannotSend => 'MCOimg не се побира в един пакет';

  @override
  String get mcoimg_saved => 'Изображението е запазено';

  @override
  String get mcoimg_startTitle => 'Изпрати рисунка';

  @override
  String get mcoimg_drawNew => 'Нарисувай нов MCOimg';

  @override
  String get mcoimg_drawShapes => 'Рисувай с фигури и текст';

  @override
  String get mcoimg_importPicture => 'Внеси картинка';

  @override
  String get mcoimg_couldNotReadImage =>
      'Това изображение не можа да се прочете';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes Б)';
  }

  @override
  String get mcoimg_importTitle => 'Внасяне на изображение';

  @override
  String get mcoimg_size => 'Размер';

  @override
  String get mcoimg_palette => 'Палитра';

  @override
  String get mcoimg_paletteMonochrome => 'Монохромна';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => 'Дитъринг';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return 'За да се побере в един пакет: $profile, $width × $height';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget байта · 1 пакет';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget байта · 1 пакет · НЕ СЕ ПОБИРА';
  }

  @override
  String get mcoimg_useInEditor => 'Отвори в редактора';

  @override
  String get mcoimg_transportChannelData => 'Данни на канала';

  @override
  String get mcoimg_transportChannelText => 'Текст на канала';

  @override
  String get mcoimg_transportDirectMessage => 'Лично съобщение';

  @override
  String get mcoimg_sendTitle => 'Изпрати MCOimg';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget байта';
  }

  @override
  String get mcoimg_airtime => 'Време в ефир';

  @override
  String get mcoimg_airtimeUnknown => 'неизвестно';

  @override
  String get mcoimg_conversionWarning =>
      'Това кодиране преобразува рисунката: цветовете или възможността за редактиране може да се променят.';

  @override
  String get mcoimg_doesNotFit => 'Не се побира';

  @override
  String get mcoimg_saveAsPng => 'Запази като PNG';

  @override
  String get mcoimg_copyPayload => 'Копирай данните';

  @override
  String get mcoimg_payloadCopied => 'Данните на изображението са копирани';

  @override
  String get mcoimg_unsupportedFormat => 'Неподдържан формат на изображение';

  @override
  String get mcoimg_decodeFailed => 'Това изображение не може да се покаже';

  @override
  String get mcoimg_editorTitle => 'Рисуване на MCOimg';

  @override
  String get mcoimg_textTitle => 'Текст';

  @override
  String get mcoimg_textHint => 'Текст за рисуване';

  @override
  String get mcoimg_canvasSize => 'Размер на платното';

  @override
  String get mcoimg_previewAndSend => 'Преглед и изпращане';

  @override
  String get mcoimg_toolPencil => 'Молив';

  @override
  String get mcoimg_toolEraser => 'Гума';

  @override
  String get mcoimg_toolFill => 'Запълване';

  @override
  String get mcoimg_toolPickColor => 'Избор на цвят';

  @override
  String get mcoimg_toolDot => 'Точка';

  @override
  String get mcoimg_toolLine => 'Линия';

  @override
  String get mcoimg_toolRectangle => 'Правоъгълник';

  @override
  String get mcoimg_toolEllipse => 'Елипса';

  @override
  String get mcoimg_redo => 'Повтори';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes байта над лимита';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Приблизително време в ефир (1 пакет, това радио)';

  @override
  String get mcoimg_encoding => 'Кодиране…';

  @override
  String get mcoimg_compressingFurther =>
      'Търси се по-малко кодиране. Можете да изпратите вече.';

  @override
  String get mcoimg_senderNameUnknown =>
      'Изпращането е възможно, щом името на радиото стане известно.';

  @override
  String get mcoimg_radioDisconnected =>
      'Свържете радио, за да изпратите това изображение.';

  @override
  String get mcoimg_previewFailed =>
      'Това кодиране не се декодира обратно правилно, затова не може да бъде изпратено.';

  @override
  String get mcoimg_encodeFailed =>
      'Тази рисунка не може да бъде кодирана. Опитайте с по-малко цветове или по-малко текст.';

  @override
  String get mcoimg_flattenToV3 =>
      'Сплескай до v3 (не се редактира, текстът става пиксели)';

  @override
  String get mcoimg_flattenWarning =>
      'Линиите, фигурите и текстът стават пиксели. Получателите не могат да ги редактират.';

  @override
  String get mcoimg_keepEditing => 'Продължи редактирането';

  @override
  String get mcoimg_sendFailed =>
      'Изображението не е изпратено. Рисунката ви е запазена.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'Радиото не потвърди изображението, така че може да не е изпратено. Рисунката ви е запазена.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'Изображението вече не се побира в един пакет. Рисунката ви е запазена.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'Връзката се промени. Проверете прегледа и изпратете отново.';

  @override
  String get mcoimg_imagePreview => 'Изображение';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Оригинален текст';

  @override
  String get mcoimg_sendFailedRow => 'Не е изпратено';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Не е потвърдено';

  @override
  String get mcoimg_toolSelect => 'Избор и преместване';

  @override
  String get mcoimg_toolPan => 'Премести изгледа';

  @override
  String get mcoimg_toolPath => 'Начупена линия';

  @override
  String get mcoimg_toolWave => 'Крива';

  @override
  String get mcoimg_strokeColor => 'Цвят на линията';

  @override
  String get mcoimg_fillColor => 'Цвят на запълването';

  @override
  String get mcoimg_noFill => 'Без запълване';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Дебелина на линията $width';
  }

  @override
  String get mcoimg_thinner => 'По-тънка линия';

  @override
  String get mcoimg_thicker => 'По-дебела линия';

  @override
  String get mcoimg_closedShape => 'Затворена фигура';

  @override
  String get mcoimg_finishPath => 'Завърши линията';

  @override
  String get mcoimg_layers => 'Слоеве';

  @override
  String get mcoimg_pixelLayer => 'Пикселен слой';

  @override
  String mcoimg_layerText(String text) {
    return 'Текст: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Група';

  @override
  String get mcoimg_bringForward => 'Премести напред';

  @override
  String get mcoimg_sendBackward => 'Премести назад';

  @override
  String get mcoimg_showLayer => 'Покажи слоя';

  @override
  String get mcoimg_hideLayer => 'Скрий слоя';

  @override
  String get mcoimg_hiddenNotSent =>
      'Скритите слоеве остават тук, но не се изпращат.';

  @override
  String get mcoimg_applyStyle => 'Използвай текущите цветове и дебелина';

  @override
  String get mcoimg_editText => 'Редактирай текста';

  @override
  String get mcoimg_deeperCurve => 'По-голяма извивка';

  @override
  String get mcoimg_shallowerCurve => 'По-малка извивка';

  @override
  String get mcoimg_flipCurve => 'Обърни извивката';

  @override
  String get mcoimg_zoomIn => 'Увеличи';

  @override
  String get mcoimg_zoomOut => 'Намали';

  @override
  String get mcoimg_fitToView => 'Покажи цялото';

  @override
  String get mcoimg_pixelGrid => 'Пикселна мрежа';

  @override
  String get mcoimg_customSize => 'Собствен размер';

  @override
  String get mcoimg_width => 'Ширина';

  @override
  String get mcoimg_height => 'Височина';

  @override
  String get mcoimg_sizeRange => 'от 1 до 256';

  @override
  String get mcoimg_apply => 'Приложи';

  @override
  String get mcoimg_pixelPresets => 'Рисунка с пиксели';

  @override
  String get mcoimg_vectorPresets => 'Фигури и текст';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Нюанси на сивото, $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Широк избор, $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Текуща палитра';

  @override
  String get mcoimg_paletteRemapNote =>
      'Вече нарисуваните цветове се заменят с най-близкия цвят от новата палитра.';

  @override
  String get mcoimg_customColor => 'Собствен цвят';

  @override
  String get mcoimg_customColorRequested => 'Избран';

  @override
  String get mcoimg_customColorNearest => 'Най-близък в палитрата';

  @override
  String get mcoimg_red => 'Червен';

  @override
  String get mcoimg_green => 'Зелен';

  @override
  String get mcoimg_blue => 'Син';

  @override
  String get mcoimg_useColor => 'Използвай цвета';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Цвят $hex';
  }

  @override
  String get mcoimg_transparent => 'Прозрачен';

  @override
  String get mcoimg_clearTitle => 'Да се изчисти ли платното?';

  @override
  String get mcoimg_clearMessage => 'Всичко нарисувано ще бъде премахнато.';

  @override
  String get mcoimg_discardTitle => 'Да се отхвърли ли тази рисунка?';

  @override
  String get mcoimg_discardMessage =>
      'Промените в тази рисунка ще бъдат загубени.';

  @override
  String get mcoimg_discard => 'Отхвърли';

  @override
  String get mcoimg_tooManyColors =>
      'Тази рисунка вече използва 64 цвята. Изберете цвят, който вече се използва.';

  @override
  String get mcoimg_noTransparentColor =>
      'Всички цветове на тази палитра са в картинката, така че не е останал цвят за означаване на прозрачност.';

  @override
  String get mcoimg_transparencyDropped =>
      'В тази палитра няма свободен цвят за прозрачност, затова прозрачните части вече са бели.';

  @override
  String get mcoimg_textUnsupported =>
      'Този текст съдържа символи, които не могат да бъдат изпратени.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Размер на текста $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'Рамката стига до десния ръб';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Ширина на рамката $width';
  }

  @override
  String get mcoimg_alignLeft => 'Вляво';

  @override
  String get mcoimg_alignCenter => 'В средата';

  @override
  String get mcoimg_alignRight => 'Вдясно';

  @override
  String get mcoimg_sizePending => 'Измерване на размера…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget байта · побира се';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget байта · $over над лимита';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Платно за рисуване, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Още';

  @override
  String get mcoimg_textSheetTitle => 'Текст';

  @override
  String get mcoimg_importTooLarge =>
      'Тази картинка е твърде голяма за внасяне';

  @override
  String get mcoimg_importCrop => 'Изрязване';

  @override
  String get mcoimg_cropAspectOriginal => 'Оригинал';

  @override
  String get mcoimg_cropAspectSquare => 'Квадрат';

  @override
  String get mcoimg_cropAspectFree => 'Свободно';

  @override
  String get mcoimg_cropReset => 'Нулирай изрязването';

  @override
  String get mcoimg_cropAreaLabel =>
      'Област за изрязване. Плъзнете я, за да я преместите, или плъзнете ъгъл, за да промените размера.';

  @override
  String get mcoimg_importPreview => 'Преглед';

  @override
  String get mcoimg_importOriginal => 'Оригинал';

  @override
  String get mcoimg_importResult => 'Както ще бъде изпратено';

  @override
  String get mcoimg_importQuality => 'Размер и цветове';

  @override
  String get mcoimg_scaling => 'Мащабиране';

  @override
  String get mcoimg_scalingPixelArt => 'Пиксел арт';

  @override
  String get mcoimg_scalingPhoto => 'Снимка';

  @override
  String get mcoimg_scalingHelp =>
      'Пиксел артът запазва острите ръбове и точните цветове. Снимката смесва съседните пиксели за по-плавни преходи.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count цвята';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count нюанса на сивото';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count цвята, разширен набор';
  }

  @override
  String get mcoimg_paletteExact =>
      'Тази палитра съдържа всички цветове на картинката.';

  @override
  String get mcoimg_transparency => 'Прозрачност';

  @override
  String get mcoimg_transparencyHelp =>
      'Пикселите на MCOimg са или напълно прозрачни, или плътни. Частично прозрачните пиксели стават прозрачни или се смесват с цвят на фона.';

  @override
  String get mcoimg_transparencyKeep => 'Запази прозрачността';

  @override
  String get mcoimg_transparencyFill => 'Запълни фона';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Прозрачно под $percent% непрозрачност';
  }

  @override
  String get mcoimg_backgroundColor => 'Цвят на фона';

  @override
  String get mcoimg_colorWhite => 'Бял';

  @override
  String get mcoimg_colorLightGray => 'Светлосив';

  @override
  String get mcoimg_colorDarkGray => 'Тъмносив';

  @override
  String get mcoimg_colorBlack => 'Черен';

  @override
  String get mcoimg_colorRed => 'Червен';

  @override
  String get mcoimg_colorGreen => 'Зелен';

  @override
  String get mcoimg_colorBlue => 'Син';

  @override
  String get mcoimg_colorYellow => 'Жълт';

  @override
  String get mcoimg_bytesLabel => 'Байтове';

  @override
  String get mcoimg_format => 'Формат';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Обновяване на прегледа…';

  @override
  String get mcoimg_tryHarder => 'Опитай по-усилено';

  @override
  String get mcoimg_tryHarderHelp =>
      'Търси по-дълго по-малко кодиране. Това може да отнеме време.';

  @override
  String get mcoimg_tryingHarder => 'Опитваме по-усилено…';

  @override
  String get mcoimg_tooBigTitle => 'Твърде голямо за изпращане';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Надвишава лимита на един пакет с $over байта. Все още можете да го отворите в редактора и да го опростите или да изберете по-малък размер или палитра.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Изпрати като снимка';

  @override
  String get mcoimg_optimizeToFit => 'Оптимизирай да се побере';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'Рисунката не се побира в един пакет. Изберете версия, която се побира. Нищо не се променя, докато не изберете.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Сега';

  @override
  String get mcoimg_fitExactPalette => 'Същите цветове, по-малка палитра';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'По-малко цветове: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'По-малко: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Няма по-малка версия, която да се побира. Опростете рисунката или използвайте по-малко цветове.';

  @override
  String get mcoimg_fitSearching => 'Търсене на версии, които се побират…';

  @override
  String get mcoimg_useThisVersion => 'Използвай тази версия';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes байта';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name започна партия шах с $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name изигра $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name се предаде';
  }

  @override
  String get chess_noticeWatch => 'Гледай';

  @override
  String get appSettings_gameNotices => 'Известия за игри в каналите';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Показва партиите шах в чата на канала. За един канал можете да ги скриете от менюто му. Скриването не спира играта.';

  @override
  String get channels_gameNotices => 'Известия за игри';

  @override
  String get channels_gameNoticesShown => 'Показани в този канал';

  @override
  String get channels_gameNoticesHidden => 'Скрити в този канал';

  @override
  String get channels_gameNoticesDefault => 'По настройката на приложението';

  @override
  String get chess_moveConfirmTitle => 'Да изиграете ли този ход?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Сигурни ли сте, че искате да изиграете $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Изиграй хода';

  @override
  String get companionCli_title => 'CLI на радиото';

  @override
  String get companionCli_noReply => 'Не е получен отговор.';

  @override
  String get companionCli_requiresFirmware =>
      'Изисква фърмуер v1.18+ (ver code 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Изпълнявайте команди на това радио';

  @override
  String get settings_contactsAndPrivacy => 'Контакти и поверителност';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Размер на текста в чата: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'Можете и да щипнете с два пръста в чата';

  @override
  String get appSettings_chatTextSizeSample =>
      'Така ще изглеждат вашите съобщения.';

  @override
  String get appSettings_chatTextSizeReset => 'Върни размера по подразбиране';

  @override
  String get chat_messagePrivately => 'Лично съобщение';

  @override
  String chat_senderNotHeard(String name) {
    return 'Още няма обява от $name, затова не можете да пишете лично.';
  }

  @override
  String get chat_addSenderTitle => 'Добавяне в контактите?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name не е в контактите ви. Да го добавите ли, за да изпратите лично съобщение?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Кой $name?';
  }

  @override
  String get chat_pickSenderSubtitle =>
      'Повече от един възел използва това име';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Контактите са пълни ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Изберете контакт, който да замените с $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'Контактите са пълни и всички са любими. Първо премахнете един.';

  @override
  String get chat_leastRecentlyActive => 'най-отдавна неактивен';

  @override
  String get chat_replaceContactTitle => 'Замяна на контакт?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Да се премахне ли $oldName от контактите на радиото и да се добави $newName? Историята на чата с $oldName се запазва.';
  }

  @override
  String get chat_replaceContactConfirm => 'Замени';

  @override
  String get shareChannel_title => 'Споделяне на канала';

  @override
  String get shareChannel_scanHint =>
      'Сканирайте кода, за да се присъедините към канала';

  @override
  String get shareChannel_warning =>
      'Всеки с този код може да чете и пише в канала. Споделяйте го само с хора, на които имате доверие.';

  @override
  String get shareChannel_copyLink => 'Копирай връзката';

  @override
  String get shareChannel_linkCopied => 'Връзката към канала е копирана';

  @override
  String get shareChannel_shareFailed => 'Каналът не можа да бъде споделен';

  @override
  String channelSender_options(String name) {
    return 'Опции за $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Няма намерени радиа';

  @override
  String get scanner_checkRadioOn => 'Радиото включено ли е и наблизо ли е?';

  @override
  String get scanner_checkNotInUse =>
      'Свързано ли е вече с друг телефон или приложение? Първо го прекъснете там.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Включен ли е Bluetooth и разрешено ли е на приложението да го ползва?';

  @override
  String get scanner_scanFailedTitle => 'Сканирането не успя';

  @override
  String get scanner_scanFailedMessage =>
      'Изключете и включете Bluetooth, после натиснете Сканирай.';

  @override
  String get scanner_locationOffMessage =>
      'Тази версия на Android изисква Местоположение, за да открива Bluetooth устройства. Включете Местоположение и натиснете Сканирай.';

  @override
  String get scanner_notAllowedTitle =>
      'Приложението няма разрешение за Bluetooth';

  @override
  String get scanner_notAllowedMessage =>
      'Отворете настройките на устройството, разрешете Bluetooth за това приложение и натиснете Сканирай отново.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Отворете настройките на Android, после Приложения, това приложение и Разрешения. Разрешете Устройства в близост (при Android 11 или по-стар разрешете Местоположение) и натиснете Сканирай отново.';

  @override
  String get login_passwordRejected =>
      'Паролата не беше приета. Проверете я и опитайте отново.';

  @override
  String get login_noAnswer =>
      'Няма отговор. Може да е изключен или извън обхват, или паролата да е грешна: при грешна парола често няма отговор. Проверете паролата или сменете маршрута тук и опитайте отново.';

  @override
  String get login_notSent =>
      'Входът не можа да бъде изпратен. Проверете дали радиото още е свързано и опитайте отново.';

  @override
  String get login_usingSavedPassword => 'Вход със запазената парола…';

  @override
  String get snrIndicator_about =>
      'Тази икона показва колко добре радиото ви чува близките повторители. Повече чертички означават по-силен сигнал.';

  @override
  String get snrIndicator_noneHeard =>
      'Радиото ви още не е чуло директно повторител. Когато чуе, сигналът се показва тук и можете да го натиснете, за да видите списъка.';

  @override
  String get contacts_showOnMap => 'Покажи на картата';

  @override
  String get contacts_myCode => 'Моят код';

  @override
  String get nav_chats => 'Чатове';

  @override
  String get chats_search => 'Търсене в чатове и съобщения';

  @override
  String get chats_filterPeople => 'Хора';

  @override
  String get chats_noUnread => 'Няма непрочетени';

  @override
  String get chats_noPeople => 'Още няма съобщения с хора';

  @override
  String get chats_noPeopleHint =>
      'Изберете контакт, на когото да пишете. Разговорите ви ще се появят тук.';

  @override
  String get chats_empty => 'Още няма чатове';

  @override
  String get chats_emptyHint =>
      'Натиснете +, за да пишете на някого или да добавите канал. Разговорите ви се появяват тук.';

  @override
  String get chats_new => 'Нов чат или канал';

  @override
  String get chats_messageContact => 'Пиши на контакт';

  @override
  String get chats_noContactsHint =>
      'Първо добавете контакт, после можете да му пишете.';

  @override
  String get chats_manageChannels => 'Управление на каналите';

  @override
  String get chats_pin => 'Закачи най-горе';

  @override
  String get chats_unpin => 'Откачи';

  @override
  String get chats_pinned => 'Закачени';

  @override
  String get chats_markAllReadConfirm =>
      'Да се отбележат ли всички чатове и канали като прочетени? Това не може да се отмени.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Съобщения';

  @override
  String get chats_nothingFound => 'Нищо не е намерено';

  @override
  String chats_showAll(int count) {
    return 'Покажи всички ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'Показани са най-новите съобщения: $count. Напишете още, за да стесните търсенето.';
  }

  @override
  String get radioStats_dotHint =>
      'Точката в горната лента мига, докато радиото изпраща или приема.';

  @override
  String get pathTrace_notAvailableHint =>
      'Възел по маршрута може да е извън обхват или изключен.';

  @override
  String get settingsSearch_hint => 'Търсене в настройките';

  @override
  String get settingsSearch_noResults => 'Няма намерени настройки';

  @override
  String get settingsSearch_wordsNodeName =>
      'моето име, потребителско име, прякор, преименуване, псевдоним';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, честота, обхват, предварителни настройки, честотна лента';

  @override
  String get settingsSearch_wordsTxPower =>
      'мощност на предаване, сила на сигнала, обхват, предавател';

  @override
  String get settingsSearch_wordsLocation =>
      'позиция, GPS, координати, къде съм, локация';

  @override
  String get settingsSearch_wordsShareLocation =>
      'споделяне на локация, скриване на локация, позиция, проследяване, къде съм';

  @override
  String get settingsSearch_wordsTelemetry =>
      'сензори, температура, батерия, измервания, данни от сензори';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'добавяне на хора, нови приятели, запазване на контакти, автоматично приемане, нови хора';

  @override
  String get settingsSearch_wordsTheme =>
      'тъмен режим, нощен режим, светъл режим, външен вид, изглед';

  @override
  String get settingsSearch_wordsColorTheme =>
      'цветове, цвят, стил, фон, оцветяване';

  @override
  String get settingsSearch_wordsTextSize =>
      'шрифт, по-голям текст, едри букви, увеличаване, мащаб';

  @override
  String get settingsSearch_wordsLanguage =>
      'смяна на езика, английски, български, превключване на език';

  @override
  String get settingsSearch_wordsNotifications =>
      'известия, нотификации, звуци, звук, без звук, заглушаване';

  @override
  String get settingsSearch_wordsImages =>
      'снимки, снимка, картинки, фотоапарат, камера';

  @override
  String get settingsSearch_wordsBattery =>
      'процент на батерията, грешно ниво на батерията, заряд, зареждане, акумулатор';

  @override
  String get settingsSearch_wordsUnits =>
      'километри, мили, разстояние, метри, футове';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'изтегляне на карта, сваляне на карта, запазване на карта, без интернет';

  @override
  String get settingsSearch_wordsMapType =>
      'сателит, сателитна карта, стил на картата, вид карта, топографска, релеф';

  @override
  String get settingsSearch_wordsFilter =>
      'спам, блокиране, скриване на съобщения, нежелани, боклук, забранени думи';

  @override
  String get settingsSearch_wordsTranslation =>
      'преведи, преводач, чужд език, превеждане на чат';

  @override
  String get settingsSearch_wordsBackup =>
      'архив, запазване на данните, прехвърляне, нов телефон, импорт, експорт';

  @override
  String get settingsSearch_wordsReboot =>
      'ресет, рестарт, замръзнало, не реагира, забило';

  @override
  String get settingsSearch_wordsDelete =>
      'премахване, изчистване, нулиране, триене';

  @override
  String get settingsSearch_wordsClock =>
      'часовник, грешен час, дата, сверяване, час';

  @override
  String get settingsSearch_wordsLogs =>
      'доклад за проблем, отстраняване на проблеми, диагностика, грешки, бъг';

  @override
  String get settingsSearch_wordsAbout =>
      'версия на приложението, лицензи, помощ, информация';

  @override
  String get radioStats_noRepeaters => 'Няма през последните 30 минути';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString пакета',
      one: '1 пакет',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Чути повторители';

  @override
  String get repeatersHeard_info =>
      'Повторители, чути от радиото ви през последните 30 минути (обяви, Flood пакети и отговори на сканиране)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Повторители ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Сортиране: $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString от $totalString';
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
      other: '$countString от $totalString пакета',
      one: '$countString от 1 пакет',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first или $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first или още $count',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Кой от тях?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Тези контакти имат общ ID $id, затова приложението не знае кой от тях е чуло радиото ви';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Идентифициране на повторители';

  @override
  String get repeatersHeard_identifyDescription =>
      'Моли повторителите в обхват да се идентифицират, за да се покажат и тихите и да се разпознаят общите ID';

  @override
  String get repeatersHeard_identifySend => 'Изпрати заявка';

  @override
  String get repeatersHeard_identifySent =>
      'Заявката е изпратена. Отговорите може да пристигнат след няколко секунди.';

  @override
  String get repeatersHeard_sortPackets => 'Пакети';

  @override
  String get repeatersHeard_sortLastHeard => 'Последно чут';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Чути пакети';

  @override
  String packetsHeard_description(int count) {
    return 'Най-новите първо. Приложението пази последните $count';
  }

  @override
  String get packetsHeard_empty =>
      'Тук се показват пакетите, които радиото ви чува';

  @override
  String get packetsHeard_noMatches => 'Няма пакети, отговарящи на филтъра';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нови',
      one: '1 нов',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Покажи $count нови пакета',
      one: 'Покажи 1 нов пакет',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Пакети';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Пакети ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Пакети ($shown от $total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return 'за $minutes мин';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return 'за $duration';
  }

  @override
  String get packetsHeard_duplicates => 'Дубликати';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent% от $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Покажи само пакети, чути повече от веднъж';

  @override
  String get packetsHeard_averageHops => 'Ср. скокове';

  @override
  String packetsHeard_maxHops(int count) {
    return 'макс. $count';
  }

  @override
  String get packetsHeard_perMinute => 'На минута';

  @override
  String get packetsHeard_average => 'ср.';

  @override
  String get packetsHeard_types => 'Типове';

  @override
  String get packetsHeard_tapToFilter => 'Докоснете за филтър';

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
  String get packetsHeard_clearFilter => 'Изчисти филтъра';

  @override
  String get packetsHeard_typeAdvert => 'Обява';

  @override
  String get packetsHeard_typeChannelMessage => 'Съобщение в канал';

  @override
  String get packetsHeard_typeChannelData => 'Данни в канал';

  @override
  String get packetsHeard_typeDirectMessage => 'Лично съобщение';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Път';

  @override
  String get packetsHeard_typeTrace => 'Трасиране';

  @override
  String get packetsHeard_typeRequest => 'Заявка';

  @override
  String get packetsHeard_typeResponse => 'Отговор';

  @override
  String get packetsHeard_typeAnonRequest => 'Анонимна заявка';

  @override
  String get packetsHeard_typeControl => 'Управление';

  @override
  String get packetsHeard_typeMultipart => 'Многочастен';

  @override
  String get packetsHeard_typeRaw => 'Сурови данни';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Тип $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Нечетим';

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
    return '$msмс';
  }

  @override
  String packetsHeard_seconds(String seconds) {
    return '$secondsс';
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
    return 'Чут $number от $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Дубликат $number';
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
  String get packetsHeard_via => 'през';

  @override
  String packetsHeard_moreHops(int count) {
    return 'още $count';
  }

  @override
  String get packetsHeard_markYours => 'Ваш';

  @override
  String get packetsHeard_markYourScan => 'Ваше сканиране';

  @override
  String get packetsHeard_markNew => 'Нов';

  @override
  String get packetsHeard_markBadSignature => 'Грешен подпис';

  @override
  String get packetsHeard_otherChannel => 'Друг канал';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Канал $hash';
  }

  @override
  String get packetsHeard_encrypted => 'шифрован';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Изображение от $sender · част $part от $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Изображение от $sender · част за възстановяване';
  }

  @override
  String get packetsHeard_picture => 'Изображение';

  @override
  String packetsHeard_dataType(String type) {
    return 'Тип данни $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Потвърждава ваше съобщение';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'части',
      one: 'част',
    );
    return 'Още $count $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'скока',
      one: 'скок',
    );
    return '$done от $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'завършено';

  @override
  String get packetsHeard_discoverRequest => 'Заявка за откриване';

  @override
  String get packetsHeard_discoverAnswer => 'Отговор за откриване';

  @override
  String packetsHeard_tag(String tag) {
    return 'таг $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'чу ви с $snr';
  }

  @override
  String get packetsHeard_time => 'Време';

  @override
  String get packetsHeard_path => 'Път';

  @override
  String get packetsHeard_pathZeroHop => 'Чут директно от подателя';

  @override
  String get packetsHeard_route => 'Маршрут';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'скока',
      one: 'скок',
    );
    return 'Още $count $_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'регион $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Неизвестен регион';

  @override
  String get packetsHeard_regionNowhere => 'Не се препраща';

  @override
  String get packetsHeard_allRegions => 'всички региони';

  @override
  String get packetsHeard_signal => 'Сигнал';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Първо чут';

  @override
  String get packetsHeard_sentAt => 'Изпратено в';

  @override
  String get packetsHeard_compression => 'Компресия';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Хеш';

  @override
  String get packetsHeard_key => 'Ключ';

  @override
  String get packetsHeard_name => 'Име';

  @override
  String get packetsHeard_location => 'Местоположение';

  @override
  String get packetsHeard_locationNotShared => 'Не е споделено';

  @override
  String get packetsHeard_signedAt => 'Подписано в';

  @override
  String get packetsHeard_snrPerHop => 'SNR по скокове';

  @override
  String get packetsHeard_bytes => 'Байтове';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'байта',
      one: 'байт',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return 'около $ms мс в ефир';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'около $seconds с в ефир';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Заглавка',
      'transportCodes': 'Транспортни кодове',
      'pathLength': 'Дължина на пътя',
      'path': 'Път',
      'snrs': 'SNR',
      'destination': 'Получател',
      'source': 'Подател',
      'senderKey': 'Ключ на подателя',
      'mac': 'MAC',
      'encrypted': 'Шифровано',
      'channelHash': 'Хеш на канала',
      'publicKey': 'Публичен ключ',
      'timestamp': 'Времеви печат',
      'signature': 'Подпис',
      'flags': 'Флагове',
      'location': 'Местоположение',
      'features': 'Функции',
      'name': 'Име',
      'ackCode': 'ACK код',
      'multipart': 'Части',
      'tag': 'Таг',
      'authCode': 'Код за удостоверяване',
      'traceFlags': 'Флагове',
      'traceRoute': 'Маршрут',
      'controlType': 'Подтип',
      'typeFilter': 'Филтър по тип',
      'since': 'От',
      'snr': 'SNR',
      'key': 'Ключ',
      'other': 'Данни',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Транспортен Flood',
      'flood': 'Flood',
      'direct': 'Директен',
      'other': 'Транспортен директен',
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
      other: 'байта',
      one: 'байт',
    );
    return '$count x $width $_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    return '$width-байтови ID';
  }

  @override
  String get packetsHeard_decrypted => 'дешифрирано';

  @override
  String get packetsHeard_signatureValid => 'Съвпада с ключа';

  @override
  String get packetsHeard_sinceAny => 'По всяко време';

  @override
  String get packetsHeard_copyAll => 'Копирай всичко';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Копирай $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return 'Копирано: $name';
  }

  @override
  String get packetsHeard_bytesCopied => 'Байтовете на пакета са копирани';

  @override
  String get packetsHeard_openContact => 'Отвори контакта';

  @override
  String get packetsHeard_viewPath => 'Покажи пътя';

  @override
  String get radioStats_sectionRepeaters => 'Видени повторители';

  @override
  String get radioStats_settingsSummary =>
      'Сигнал, пакети, повторители и ефирно време';

  @override
  String get radioStats_noReply =>
      'Още няма отговор от радиото. Статистиката изисква companion фърмуер v1.11 или по-нов';

  @override
  String radioStats_signalDescription(String span) {
    return 'Ниво на шума и пакетите, чути от радиото ви, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Ниво на шума и RSSI на пакетите, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Ниво на шума от $min до $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'RSSI на пакетите от $min до $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Ниво на шума';

  @override
  String get radioStats_legendPackets => 'RSSI на пакетите';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '$minutesмин';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '$secondsс';
  }

  @override
  String get radioStats_axisNow => 'сега';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'пакети в минута';

  @override
  String get radioStats_axisSecondsPerMinute => 'секунди в ефир в минута';

  @override
  String get radioStats_sectionPackets => 'Последни пакети';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Пакети, чути от радиото ви, $span';
  }

  @override
  String get radioStats_lastPacket => 'Последен пакет';

  @override
  String radioStats_secondsAgo(int seconds) {
    return 'преди $secondsс';
  }

  @override
  String get radioStats_heard => 'Чути';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes мин';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Чути пакети всяка минута, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Най-много за минута: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Няма през последните $minutes мин';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Повторители, чути от радиото ви, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString още';
  }

  @override
  String get radioStats_timeOnAir => 'Време в ефир';

  @override
  String radioStats_averageOver(int minutes) {
    return 'средно за $minutes мин';
  }

  @override
  String get radioStats_averageSinceStart => 'средно, от старта';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Време, в което радиото ви предава и приема, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Ефирно време от старта';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Общо от старта на радиото ви преди $duration';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return 'последните $minutes мин';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return 'последните $seconds с';
  }

  @override
  String get radioStats_accuracyNote =>
      'Данните са най-подробни, докато този прозорец е отворен (четене на всяка 1с вместо на 30с във фонов режим)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Секунди в ефир всяка минута, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Предаване $tx с, приемане $rx с';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'ниво на шума ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets пакета',
      one: '1 пакет',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Заявки';

  @override
  String telemetry_intervalValue(int seconds) {
    return '$secondsс';
  }

  @override
  String get telemetry_shorterInterval => 'По-кратък интервал';

  @override
  String get telemetry_longerInterval => 'По-дълъг интервал';

  @override
  String get telemetry_fewerRequests => 'По-малко заявки';

  @override
  String get telemetry_moreRequests => 'Повече заявки';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Въведете число от $min до $max';
  }

  @override
  String get telemetry_start => 'Старт';

  @override
  String get telemetry_stop => 'Спрете';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Заявка $current от $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Следваща след $secondsс';
  }

  @override
  String get telemetry_autoWaiting => 'Изчакване…';

  @override
  String get telemetry_autoNoReply => 'Няма отговор на последната заявка';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count заявки',
      one: '1 заявка',
    );
    return 'На всеки $secondsс, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Обновено $time';
  }

  @override
  String get telemetry_history => 'История';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отговора от $time',
      one: '1 отговор от $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo => 'Графиките започват от втория отговор';

  @override
  String get telemetry_moreRepliesHint =>
      'Графиките започват от втория отговор. Стартирайте автоматичното обновяване или обновете, за да съберете още.';

  @override
  String get telemetry_noReplyTitle => 'Няма отговор';

  @override
  String get telemetry_rememberReplies => 'Запомняне на отговорите';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Последните $count отговора, с GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Все още няма нищо запазено';

  @override
  String telemetry_savedSince(int count, String date) {
    return 'Запазени: $count, от $date';
  }

  @override
  String get telemetry_clearSaved => 'Изчисти запазените отговори';

  @override
  String get telemetry_clearSavedTitle =>
      'Да се изчистят ли запазените отговори?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Това изтрива $count запазени отговора от този възел.',
      one: 'Това изтрива 1 запазен отговор от този възел.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle =>
      'Да се спре ли запомнянето на отговорите?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изключването изтрива $count запазени отговора от този възел.',
      one: 'Изключването изтрива 1 запазен отговор от този възел.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Изключи';

  @override
  String get telemetry_rangeVisit => 'Тази сесия';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дни',
      one: '$count ден',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Всички';

  @override
  String get telemetry_table => 'Таблица';

  @override
  String get telemetry_charts => 'Графики';

  @override
  String get telemetry_joinDots => 'Свързване на точките';

  @override
  String telemetry_min(String value) {
    return 'Мин. $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Ср. $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Макс. $value';
  }

  @override
  String get telemetry_visitsNote => 'Пунктирана линия отбелязва нова сесия.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count позиции',
      one: '1 позиция',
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
    return '$label: $count отговора, от $min до $max, последно $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'История на телеметрията';
}
