// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Контакти';

  @override
  String get nav_channels => 'Канали';

  @override
  String get nav_map => 'Карта';

  @override
  String get common_cancel => 'Скасувати';

  @override
  String get common_ok => 'ОК';

  @override
  String get common_connect => 'Підключити';

  @override
  String get common_unknownDevice => 'Невідомий пристрій';

  @override
  String get common_save => 'Зберегти';

  @override
  String get common_delete => 'Видалити';

  @override
  String get common_deleteAll => 'Видалити все';

  @override
  String get common_close => 'Закрити';

  @override
  String get common_done => 'Готово';

  @override
  String get common_edit => 'Редагувати';

  @override
  String get common_add => 'Додати';

  @override
  String get common_settings => 'Налаштування';

  @override
  String get common_disconnect => 'Відключити';

  @override
  String get common_connected => 'Підключено';

  @override
  String get common_disconnected => 'Відключено';

  @override
  String get common_create => 'Створити';

  @override
  String get common_continue => 'Продовжити';

  @override
  String get common_share => 'Поділитись';

  @override
  String get common_copy => 'Копіювати';

  @override
  String get common_retry => 'Повторити';

  @override
  String get common_hide => 'Приховати';

  @override
  String get common_remove => 'Прибрати';

  @override
  String get common_undo => 'Скасувати';

  @override
  String get messageStatus_sent => 'Надіслано';

  @override
  String get messageStatus_delivered => 'Доставлено';

  @override
  String get messageStatus_pending => 'Надсилання';

  @override
  String get messageStatus_failed => 'Не вдалося надіслати';

  @override
  String get messageStatus_repeated => 'Почув неодноразово';

  @override
  String get messageStatus_failedChannel =>
      'Ваше радіо не змогло надіслати це повідомлення.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Ще не почуто через достатню кількість ретрансляторів. Надіслано повторно $resends з $maxResends разів.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Надіслано, але у відповідь почуто лише через $hops з $required ретрансляторів. Можливо, воно дійшло далі, ніж може почути ваше радіо.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Надіслано. Канали не підтверджують доставку, тож це означає лише те, що повідомлення надіслано вашим радіо.';

  @override
  String get messageStatus_sentDirect =>
      'Надіслано. Очікування підтвердження від контакту.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      one: '1',
    );
    return 'Почуто повторів: $_temp0. Найближчі ретранслятори передали повідомлення далі.';
  }

  @override
  String get urlImage_enable => 'Показувати зображення за URL';

  @override
  String get urlImage_possible =>
      'Можливе зображення за URL; увімкніть це в Налаштуваннях.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Вимкнено в налаштуваннях застосунку';

  @override
  String get common_reboot => 'Перезавантажити';

  @override
  String get common_loading => 'Завантаження...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Автооновлення';

  @override
  String get common_interval => 'Інтервал';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'IP-адреса';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Порт';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'Необхідно вказати IP-адресу.';

  @override
  String get tcpErrorPortInvalid => 'Порт має бути в межах від 1 до 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Транспорт TCP не підтримується на цій платформі.';

  @override
  String get tcpErrorTimedOut =>
      'З\'єднання TCP завершилось через закінчення часу очікування.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Не вдалось встановити з\'єднання TCP: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Виберіть виявлений USB-пристрій і підключіть його безпосередньо до вашого вузла MeshCore.';

  @override
  String get usbScreenStatus => 'Виберіть пристрій USB';

  @override
  String get usbScreenNote =>
      'USB-серіальний інтерфейс активний на підтримуваних пристроях на базі Android та на десктопних платформах.';

  @override
  String get usbScreenEmptyState =>
      'Не знайдено жодних пристроїв USB. Підключіть один і перезавантажте.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Не знайдено жодних пристроїв USB. Підключіть один, і він з\'явиться тут.';

  @override
  String get usbErrorPermissionDenied =>
      'Було відмовлено у наданні дозволу на використання USB.';

  @override
  String get usbErrorDeviceMissing => 'Вибране USB-пристрій більше недоступне.';

  @override
  String get usbErrorInvalidPort => 'Виберіть дійсний USB-пристрій.';

  @override
  String get usbErrorBusy =>
      'Ще один запит на підключення через USB вже обробляється.';

  @override
  String get usbErrorNotConnected => 'Немає підключених пристроїв USB.';

  @override
  String get usbErrorOpenFailed => 'Не вдалось відкрити вибране USB-пристрій.';

  @override
  String get usbErrorConnectFailed =>
      'Не вдалось підключитись до вибраного USB-пристрою.';

  @override
  String get usbErrorUnsupported =>
      'Підтримка USB-серіального інтерфейсу не реалізована на цій платформі.';

  @override
  String get usbErrorAlreadyActive => 'USB-з\'єднання вже встановлено.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Не було вибрано жодного пристрою USB.';

  @override
  String get usbErrorPortClosed => 'З\'єднання USB не встановлено.';

  @override
  String get usbErrorConnectTimedOut =>
      'З\'єднання не вдалось встановити. Переконайтесь, що пристрій має встановлене програмне забезпечення USB Companion.';

  @override
  String get usbFallbackDeviceName =>
      'Пристрій для передачі даних по веб-серіалах';

  @override
  String get usbStatus_searching => 'Пошук пристроїв USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Не вдалось встановити з\'єднання через USB: $error';
  }

  @override
  String get scanner_scanning => 'Пошук пристроїв...';

  @override
  String get scanner_connecting => 'Підключення...';

  @override
  String get scanner_disconnecting => 'Відключення...';

  @override
  String get scanner_notConnected => 'Не підключено';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Підключено до $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Пошук пристроїв MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Натисніть «Сканувати», щоб знайти пристрої MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Помилка підключення: $error';
  }

  @override
  String get scanner_stop => 'Стоп';

  @override
  String get scanner_scan => 'Сканувати';

  @override
  String get scanner_bluetoothOff => 'Bluetooth вимкнено';

  @override
  String get scanner_bluetoothOffMessage =>
      'Будь ласка, увімкніть Bluetooth, щоб сканувати пристрої.';

  @override
  String get scanner_browserCannotConnect =>
      'Цей браузер не може підключитися до радіо';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Відкрийте цю сторінку через HTTPS у Chrome або Edge на комп’ютері чи в Chrome на Android. Або скористайтеся застосунком MeshCore Open.';

  @override
  String get scanner_enableBluetooth => 'Увімкніть Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Потрібна нова нода?';

  @override
  String get scanner_getNodeBody =>
      'Розміром з гаманець, працює на MeshCore, дводіапазонний GPS, водонепроникна, батареї вистачає на 5 днів.';

  @override
  String get scanner_getNodeAction => 'Придбати тут';

  @override
  String get scanner_getNodeDisclosure =>
      'Партнерське посилання: кожна покупка підтримує MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth недоступний у цьому браузері або на цьому пристрої. Підключіться через USB.';

  @override
  String get scanner_webNoAnswer =>
      'Немає відповіді від радіо. Переконайтеся, що воно увімкнене, у зоні досяжності та не підключене до іншого пристрою. Якщо раніше його було спарено з цим пристроєм, видаліть його в системних налаштуваннях Bluetooth і спробуйте ще раз.';

  @override
  String get scanner_webPairingFailed =>
      'Спарювання не завершилося. Спробуйте ще раз і введіть PIN-код радіо, коли система його запитає.';

  @override
  String get scanner_webPickAgain =>
      'Браузер більше не бачить радіо. Натисніть «Сканувати» й виберіть його знову.';

  @override
  String get device_quickSwitch => 'Швидке перемикання';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Налаштування';

  @override
  String get settings_deviceInfo => 'Інформація про пристрій';

  @override
  String get settings_appSettings => 'Налаштування застосунку';

  @override
  String get settings_appSettingsSubtitle =>
      'Сповіщення, повідомлення та налаштування карти';

  @override
  String get settings_exportData => 'Експорт даних';

  @override
  String get settings_exportSubtitle => 'Закладки та геопозиції контактів';

  @override
  String get backupRestore_title => 'Резервне копіювання';

  @override
  String get backupRestore_backupSubtitle =>
      'Зберегти дані застосунку й налаштування радіо у файл';

  @override
  String get backupRestore_restoreTitle => 'Відновити резервну копію';

  @override
  String get backupRestore_restoreSubtitle =>
      'Завантажити дані застосунку й налаштування радіо з файлу';

  @override
  String get backupRestore_backupWarning =>
      'Резервні копії можуть містити приватний ключ радіо, ключі каналів, історію повідомлень, збережені паролі та ключі API. Зберігайте файл у надійному місці.';

  @override
  String get backupRestore_passwordOptional =>
      'Необов\'язково: пароль шифрує файл. Без пароля файл зберігається незашифрованим.';

  @override
  String get backupRestore_importUnavailable =>
      'Перевірте пароль або виберіть підтримуваний файл резервної копії.';

  @override
  String get backupRestore_unsupportedFile =>
      'Файл не є підтримуваною резервною копією.';

  @override
  String get backupRestore_restoreInfo =>
      'Відновлені елементи замінюють дані в застосунку та на радіо. Для більшості елементів потрібне підключене радіо.';

  @override
  String get backupRestore_fileHeader => 'Файл резервної копії';

  @override
  String get backupRestore_chooseFile => 'Обрати файл';

  @override
  String get backupRestore_chooseFileHint =>
      'Натисніть, щоб відкрити файл резервної копії';

  @override
  String get backupRestore_deviceName => 'Назва пристрою';

  @override
  String get backupRestore_privateKey => 'Приватний ключ (секретний)';

  @override
  String get backupRestore_publicKey => 'Публічний ключ';

  @override
  String get backupRestore_radioSettings => 'Налаштування радіо';

  @override
  String get backupRestore_regions => 'Регіони';

  @override
  String get backupRestore_location => 'Місцезнаходження';

  @override
  String get backupRestore_contactSettings => 'Налаштування контактів';

  @override
  String get backupRestore_privacySettings => 'Налаштування приватності';

  @override
  String get backupRestore_contactsData => 'Контакти';

  @override
  String get backupRestore_perContactSettings =>
      'Налаштування для кожного контакту';

  @override
  String get backupRestore_contactGroups => 'Групи контактів';

  @override
  String get backupRestore_contactHistory => 'Історія контактів';

  @override
  String get backupRestore_channelsData => 'Канали';

  @override
  String get backupRestore_channelFilters => 'Налаштування фільтра повідомлень';

  @override
  String get backupRestore_channelSettings => 'Налаштування каналів';

  @override
  String get backupRestore_communities => 'Спільноти';

  @override
  String get backupRestore_channelHistory => 'Історія каналів';

  @override
  String get backupRestore_appSettings => 'Налаштування застосунку';

  @override
  String get backupRestore_ipfsKey => 'Ключ API IPFS (секретний)';

  @override
  String get backupRestore_stadiaMapKey => 'Ключ API Stadia Maps (секретний)';

  @override
  String get backupRestore_contacts => 'Контакти';

  @override
  String get backupRestore_discoveredContacts => 'Виявлені контакти';

  @override
  String get backupRestore_bookmarks => 'Закладки';

  @override
  String get backupRestore_messages => 'Повідомлення';

  @override
  String get backupRestore_itemsHeader => 'Елементи';

  @override
  String get backupRestore_selectAll => 'Вибрати все';

  @override
  String get backupRestore_channels => 'Канали';

  @override
  String get backupRestore_backup => 'Створити резервну копію';

  @override
  String get backupRestore_restore => 'Відновити вибране';

  @override
  String get backupRestore_backupComplete => 'Файл резервної копії створено.';

  @override
  String get backupRestore_restoreComplete =>
      'Відновлення завершено. Перепідключіться, якщо ви відновили ідентифікатор радіо.';

  @override
  String get backupRestore_missingModelsTitle => 'Моделі не завантажено';

  @override
  String get backupRestore_missingModelsMessage =>
      'Відновлені налаштування вибирають моделі, яких немає на цьому пристрої. Завантажити їх зараз?';

  @override
  String get backupRestore_downloadModels => 'Завантажити моделі';

  @override
  String get backupRestore_downloading => 'Завантаження…';

  @override
  String get backupRestore_cancelDownload => 'Скасувати завантаження';

  @override
  String backupRestore_failed(String error) {
    return 'Помилка резервного копіювання: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'Файл резервної копії перевищує ліміт 100 МБ.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      'Замінити ідентифікатор радіо?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Це замінює приватний ключ підключеного радіо та змінює його ідентифікатор. Продовжуйте, лише якщо це навмисно.';

  @override
  String get backupRestore_confirmRestoreTitle => 'Відновити вибрані елементи?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'Вибрані елементи замінять поточні в застосунку та на радіо. Цю дію неможливо скасувати.';

  @override
  String get settings_nodeSettings => 'Налаштування вузла';

  @override
  String get settings_nodeName => 'Ім\'я вузла';

  @override
  String get settings_nodeNameNotSet => 'Не встановлено';

  @override
  String get settings_nodeNameHint => 'Введіть ім\'я вузла';

  @override
  String get nodeName_info =>
      'Кожен байт імені на байт зменшує довжину повідомлень у каналах. Кирилиця, спецсимволи та емодзі займають понад один байт.';

  @override
  String get nodeName_messageLength => 'Довжина повідомлення';

  @override
  String get nodeName_channelMessages => 'Повідомлення в каналах';

  @override
  String get nodeName_channelMessagesSubtitle => 'Коротші на довжину імені';

  @override
  String get nodeName_directMessages => 'Особисті повідомлення';

  @override
  String get nodeName_directMessagesSubtitle => 'Не залежать від імені';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count байта доступно',
      many: '$count байтів доступно',
      few: '$count байти доступні',
      one: '$count байт доступний',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count байта понад ліміт',
      many: '$count байтів понад ліміт',
      few: '$count байти понад ліміт',
      one: '$count байт понад ліміт',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Ім\'я оновлено';

  @override
  String get settings_radioSettings => 'Налаштування радіо';

  @override
  String get settings_radioSettingsSubtitle =>
      'Частота, потужність, коефіцієнт розширення';

  @override
  String get settings_unsavedChangesMessage =>
      'У вас є зміни, не збережені на радіо.';

  @override
  String get settings_radioSettingsUpdated => 'Налаштування радіо оновлено';

  @override
  String get settings_radioSettingsNotApplied =>
      'Радіомодуль не застосував ці налаштування';

  @override
  String get settings_pathHashModeNotApplied =>
      'Налаштування радіо застосовано, але радіо не підтвердило новий розмір хешу шляху';

  @override
  String get settings_regionSettings => 'Ріси';

  @override
  String get settings_regionSettingsSubtitle => 'Управляти збережених регіонів';

  @override
  String get settings_regionEmptyExplanation =>
      'Регіони обмежують розсилку повідомлень лише ретрансляторами у визначеній області. Отримайте їх із найближчих ретрансляторів або додайте за назвою.';

  @override
  String get settings_regionFetchFromRepeaters => 'Отримати з ретрансляторів';

  @override
  String get settings_regionDefault => 'Регіон за замовчуванням';

  @override
  String get settings_regionDefaultSubtitle =>
      'Використовується каналами без власного регіону';

  @override
  String get settings_regionDefaultNone => 'Немає';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Типово для радіо ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Без регіону (без обмеження)';

  @override
  String get settings_regionRadioDefault => 'Типовий регіон радіо';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Зберігається на радіо. Його використовують Flood-розсилки без регіону — із цього та будь-якого іншого застосунку, підключеного до радіо.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Типовий регіон радіо оновлено';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Не вдалося оновити типовий регіон радіо';

  @override
  String get settings_regionManagement_screenTitle => 'Керування регіонами';

  @override
  String get settings_regionNameHint => 'Назва регіону';

  @override
  String get settings_regionAddRegion => 'Добачить регіон';

  @override
  String get settings_regionFetchRegions => 'Збираємо регіони з репітерів';

  @override
  String get settings_regionFetchRegionsFail => 'Ні відкриті регіони';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Цей регіон вже було доданий';

  @override
  String get settings_regionName => 'Ріонна назва';

  @override
  String get settings_regionDeleted => 'Ріон витертений';

  @override
  String get settings_deleteRegion => 'Видалення регіону';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Вирішіть \"$region\" з списку регіонів?';
  }

  @override
  String get settings_location => 'Геопозиція';

  @override
  String get settings_locationSubtitle => 'GPS-координати';

  @override
  String get location_coordinates => 'Координати';

  @override
  String get location_coordinatesDescription =>
      'Позиція вашого вузла. Показується на карті, використовується, коли ви ділитеся геопозицією, і надсилається в оголошеннях, якщо увімкнено «Геопозиція в оголошенні» (Налаштування приватності).';

  @override
  String get location_pickOnMap => 'Вибрати на карті';

  @override
  String get locationPicker_hint =>
      'Перетягніть карту або торкніться, щоб поставити мітку.';

  @override
  String get locationPicker_useLocation => 'Використати це місце';

  @override
  String get settings_locationUpdated => 'Геопозицію оновлено';

  @override
  String get settings_locationBothRequired => 'Введіть широту та довготу.';

  @override
  String get settings_locationInvalid => 'Некоректна широта або довгота.';

  @override
  String get settings_locationGPSEnable => 'Увімкнути GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Оновлює геопозицію за даними GPS радіо.';

  @override
  String get settings_locationIntervalSec => 'Інтервал оновлення (секунди)';

  @override
  String get settings_locationIntervalHelper => 'від 60 до 86399 секунд';

  @override
  String get settings_locationIntervalInvalid =>
      'Інтервал має бути не менше 60 секунд і менше 86400 секунд.';

  @override
  String get settings_latitude => 'Широта';

  @override
  String get settings_longitude => 'Довгота';

  @override
  String get settings_contactSettings => 'Налаштування контактів';

  @override
  String get settings_contactSettingsSubtitle =>
      'Налаштування для додавання контактів';

  @override
  String get settings_privacyMode => 'Режим приватності';

  @override
  String get settings_privacyModeSubtitle =>
      'Приховати ім\'я/геопозицію в оголошеннях';

  @override
  String get settings_privacyModeToggle =>
      'Увімкніть режим приватності, щоб приховати своє ім\'я та геопозицію в оголошеннях.';

  @override
  String get settings_privacyModeEnabled => 'Режим приватності увімкнено';

  @override
  String get settings_privacyModeDisabled => 'Режим приватності вимкнено';

  @override
  String get settings_privacy => 'Налаштування приватності';

  @override
  String get settings_privacySubtitle =>
      'Керуйте інформацією, яка буде спільно використовуватись';

  @override
  String get settings_privacySettingsDescription =>
      'Виберіть, яку інформацію ваш пристрій буде передавати іншим.';

  @override
  String get settings_denyAll => 'Відхилити все';

  @override
  String get settings_allowByContact => 'Дозволити за контактними прапорцями';

  @override
  String get settings_allowAll => 'Дозволити все';

  @override
  String get settings_telemetryBaseMode => 'Режим базової телеметрії';

  @override
  String get settings_telemetryLocationMode => 'Режим місця телеметрії';

  @override
  String get settings_telemetryEnvironmentMode => 'Режим середовища телеметрії';

  @override
  String get settings_telemetryPerContactHint =>
      'Щоб дозволити конкретний контакт, відкрийте його чат і виберіть «Налаштування контактів» в меню.';

  @override
  String get settings_advertLocation => 'Геопозиція в оголошенні';

  @override
  String get settings_advertLocationSubtitle =>
      'Включити геопозицію в оголошення';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Авто Zero Hop оголошення при оновленні GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Коли GPS-локація змінюється, надсилати Zero Hop оголошення (потрібна геопозиція в оголошенні).';

  @override
  String get settings_multiAck => 'Багато підтверджень';

  @override
  String get settings_multiAckSubtitle =>
      'Надсилати 2 підтвердження (ACK) замість 1, коли підтвердження повертається прямим маршрутом. Надійніше, але використовує більше часу в ефірі.';

  @override
  String get settings_telemetryModeUpdated => 'Режим телеметрії оновлено';

  @override
  String get settings_actions => 'Дії';

  @override
  String get settings_deleteAllPaths => 'Видалити всі шляхи';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Очистити історію шляхів у застосунку для всіх контактів';

  @override
  String get settings_allPathsDeleted => 'Шляхи видалено';

  @override
  String get settings_deleteAllTelemetry => 'Видалити всю історію телеметрії';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Видалити збережені відповіді телеметрії всіх вузлів';

  @override
  String get settings_allTelemetryDeleted => 'Історію телеметрії видалено';

  @override
  String get settings_deleteAllContacts => 'Видалити всі контакти';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Видалити всі контакти, збережені на радіо';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Усі контакти буде видалено з радіо, історію чату й телеметрію буде видалено, і це не можна скасувати.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Видалення $done з $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакту видалено',
      many: '$count контактів видалено',
      few: '$count контакти видалено',
      one: '$count контакт видалено',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Контакти оновлено';

  @override
  String get settings_rebootSent =>
      'Перезавантаження надіслано. Радіо від\'єднається.';

  @override
  String get settings_sendAdvertisement => 'Оголосити себе';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Транслювати присутність зараз';

  @override
  String get settings_advertisementSent => 'Оголошення надіслано';

  @override
  String get settings_syncTime => 'Синхронізація часу';

  @override
  String get settings_syncTimeSubtitle =>
      'Встановити час пристрою відповідно до часу телефону';

  @override
  String get settings_timeSent => 'Час надіслано на радіо';

  @override
  String get settings_radioNoReply => 'Немає відповіді від радіо';

  @override
  String get settings_refreshContacts => 'Оновити контакти';

  @override
  String get settings_refreshContactsSubtitle =>
      'Перезавантажити список контактів з пристрою';

  @override
  String get settings_rebootDevice => 'Перезавантажити пристрій';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Перезавантажити пристрій MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Ви впевнені, що хочете перезавантажити пристрій? Вас буде відключено.';

  @override
  String get settings_debug => 'Налагодження';

  @override
  String get settings_companionDebugLog =>
      'Журнал відлачування (для супутника)';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Команди, відповіді та необроблена інформація для протоколів BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Журнал налагодження застосунку';

  @override
  String get settings_appDebugLogSubtitle =>
      'Повідомлення налагодження застосунку';

  @override
  String get settings_about => 'Про застосунок';

  @override
  String get settings_aboutTheApp => 'Про застосунок';

  @override
  String settings_aboutLegalese(String year) {
    return 'Проєкт MeshCore Open Source $year';
  }

  @override
  String get settings_aboutDescription =>
      'Клієнт Flutter з відкритим вихідним кодом для пристроїв мережі MeshCore LoRa.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Дані про висоту LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Проєкт';

  @override
  String get about_sourceCode => 'Вихідний код';

  @override
  String get about_license => 'Ліцензія';

  @override
  String get about_openSourceLicenses => 'Ліцензії відкритого коду';

  @override
  String get about_credits => 'Подяки';

  @override
  String get about_contributors => 'Учасники';

  @override
  String get settings_infoName => 'Ім\'я';

  @override
  String get settings_infoStatus => 'Статус';

  @override
  String get settings_infoBattery => 'Батарея';

  @override
  String get settings_infoPublicKey => 'Відкритий ключ';

  @override
  String get settings_publicKeyCopied => 'Публічний ключ скопійовано';

  @override
  String get settings_infoFirmware => 'Прошивка';

  @override
  String get settings_presets => 'Попередні налаштування';

  @override
  String get settings_radioParameters => 'Параметри';

  @override
  String get settings_presetCustom => 'Власний';

  @override
  String get settings_frequency => 'Частота (МГц)';

  @override
  String get settings_frequencyHelper => '150,0 - 2500,0 МГц';

  @override
  String get settings_frequencyInvalid => 'Некоректна частота (150-2500 МГц)';

  @override
  String get settings_bandwidth => 'Смуга пропускання';

  @override
  String get settings_spreadingFactor => 'Коефіцієнт розширення';

  @override
  String get settings_codingRate => 'Швидкість кодування';

  @override
  String get settings_txPower => 'Потужність TX (дБм)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return 'від $min до $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Некоректна потужність TX (0-22 дБм)';

  @override
  String get settings_clientRepeat => 'Режим повтору поза мережею';

  @override
  String get settings_clientRepeatDescription =>
      'Дозволяє цьому пристрою ретранслювати пакети. Призначений для місць, де немає покриття ретрансляторів.\n\nЦей режим використовує обмежений набір частот. Після УВІМКНЕННЯ ви, ймовірно, втратите зв\'язок із загальною mesh-мережею. Усі вузли, з якими ви спілкуєтеся, мають використовувати ту саму частоту, смугу пропускання й коефіцієнт розширення (SF). Відрізнятися може лише швидкість кодування (CR).';

  @override
  String get settings_clientRepeatSwitch => 'Режим повтору';

  @override
  String get settings_clientRepeatNote =>
      'Примітка: Після ВИМКНЕННЯ буде відновлено попередню частоту. Якщо потім не вдається підключитися до mesh-мережі, перевірте попередні налаштування/параметри.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Частота $freq МГц для повтору без підключення до мережі';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'Повтор без підключення до мережі вимагає частоти 433, 869 або 918 МГц.';

  @override
  String settings_error(String message) {
    return 'Помилка: $message';
  }

  @override
  String get appSettings_title => 'Налаштування застосунку';

  @override
  String get appSettings_appearance => 'Вигляд';

  @override
  String get appSettings_theme => 'Тема';

  @override
  String get appSettings_themeSystem => 'Системна';

  @override
  String get appSettings_themeLight => 'Світла';

  @override
  String get appSettings_themeDark => 'Темна';

  @override
  String get appSettings_colorTheme => 'Кольорова тема';

  @override
  String get appSettings_holidayAnimations => 'Анімації святкових повідомлень';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Кажани, індик, Дід Мороз або феєрверк, коли хтось надсилає святкове привітання';

  @override
  String get themes_title => 'Теми';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Стандартні кольори, залежать від налаштування «Світла / Темна»';

  @override
  String get themes_builtIn => 'Вбудовані';

  @override
  String get themes_holidays => 'Свята';

  @override
  String get themes_holidayAutoSwitch => 'Перемикати автоматично';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Тема кожного свята вмикається за 17 днів до нього і діє до самого свята';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Тему «$holiday» увімкнено автоматично. Ваша тема повернеться після свята.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Увімкнено автоматично';

  @override
  String get themes_myThemes => 'Мої теми';

  @override
  String get themes_myThemesEmpty =>
      'Створіть власну тему: оберіть фон і акцентний колір.';

  @override
  String get themes_create => 'Створити тему';

  @override
  String get themes_import => 'Імпортувати тему';

  @override
  String get themes_importHint => 'Вставте код теми';

  @override
  String get themes_importInvalid => 'Це недійсний код теми';

  @override
  String themes_imported(String name) {
    return 'Тему «$name» додано';
  }

  @override
  String get themes_customize => 'Змінити копію';

  @override
  String get themes_copyCode => 'Скопіювати код теми';

  @override
  String get themes_codeCopied => 'Код теми скопійовано';

  @override
  String themes_deleteConfirm(String name) {
    return 'Видалити тему «$name»?';
  }

  @override
  String themes_copyName(String name) {
    return 'Копія «$name»';
  }

  @override
  String get themes_newTitle => 'Нова тема';

  @override
  String get themes_editTitle => 'Змінити тему';

  @override
  String get themes_name => 'Назва';

  @override
  String get themes_nameRequired => 'Дайте темі назву';

  @override
  String get themes_background => 'Фон';

  @override
  String get themes_backgroundHelp => 'Темний фон дає темну тему';

  @override
  String get themes_accent => 'Акцент';

  @override
  String get themes_accentHelp =>
      'Кнопки, виділення та ваші повідомлення в чаті';

  @override
  String get themes_hexColor => 'HEX-колір';

  @override
  String get themes_preview => 'Попередній перегляд';

  @override
  String get themes_previewIncoming => 'Хто-небудь сьогодні на зв\'язку?';

  @override
  String get themes_previewOutgoing => 'Чую вас чудово!';

  @override
  String get themes_previewSwitch => 'Сповіщення';

  @override
  String get themes_lowContrast => 'Акцентний колір погано видно на цьому тлі';

  @override
  String get themes_saveAndUse => 'Зберегти та застосувати';

  @override
  String get themes_icons => 'Значки';

  @override
  String get themes_iconsHelp =>
      'Натисніть на значок, щоб замінити його іншим значком або власною картинкою';

  @override
  String get themes_iconChanged => 'Змінено';

  @override
  String get themes_iconSend => 'Кнопка надсилання';

  @override
  String get themes_iconRepeater => 'Ретранслятори';

  @override
  String get themes_iconRoom => 'Кімнати';

  @override
  String get themes_iconSensor => 'Сенсори';

  @override
  String get themes_mapMarkers => 'Маркери на мапі';

  @override
  String get themes_mapMarkersHelp =>
      'Замініть маркери для вузлів і для себе на мапі';

  @override
  String get themes_iconUsePicture => 'Використати картинку';

  @override
  String get themes_iconReset => 'Використати значок за замовчуванням';

  @override
  String get themes_iconPictureFailed => 'Не вдалося використати цю картинку';

  @override
  String get themes_exportFile => 'Експорт у файл';

  @override
  String get themes_exportAll => 'Експортувати мої теми';

  @override
  String get themes_importFile => 'Імпорт із файлу';

  @override
  String get themes_pasteCode => 'Вставити код теми';

  @override
  String get themes_exportFailed => 'Не вдалося експортувати теми';

  @override
  String themes_importFileResult(int count) {
    return 'Імпортовано тем: $count';
  }

  @override
  String get themes_importFileNone => 'У цьому файлі немає тем';

  @override
  String get chatBackground_title => 'Тло чату';

  @override
  String get chatBackground_thisChatOnly => 'Лише для цього чату';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Ваша тема «$name» задає тло в усіх чатах. Вимкніть це в темі, щоб використати це тло.';
  }

  @override
  String get chatBackground_none => 'Немає';

  @override
  String get chatBackground_picture => 'Картинка';

  @override
  String get chatBackground_choosePicture => 'Обрати картинку';

  @override
  String get chatBackground_pictureFailed =>
      'Не вдалося використати цю картинку';

  @override
  String get chatBackground_fade => 'Затемнення';

  @override
  String get themes_chatBackground => 'Тло чату';

  @override
  String get themes_chatBackgroundHelp =>
      'Показується в чатах, які не мають власного тла';

  @override
  String get themes_chatBackgroundEverywhere => 'Використовувати в усіх чатах';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Також замінює тла, задані в окремих чатах';

  @override
  String get appSettings_language => 'Мова';

  @override
  String get appSettings_languageSystem => 'Як у системі';

  @override
  String get appSettings_languageEn => 'Англійська';

  @override
  String get appSettings_languageFr => 'Французька';

  @override
  String get appSettings_languageEs => 'Іспанська';

  @override
  String get appSettings_languageDe => 'Німецька';

  @override
  String get appSettings_languagePl => 'Польська';

  @override
  String get appSettings_languageSl => 'Словенська';

  @override
  String get appSettings_languagePt => 'Португальська (Бразилія)';

  @override
  String get appSettings_languagePtPt => 'Португальська (Португалія)';

  @override
  String get appSettings_languageIt => 'Італійська';

  @override
  String get appSettings_languageZh => 'Китайська';

  @override
  String get appSettings_languageSv => 'Шведська';

  @override
  String get appSettings_languageNl => 'Нідерландська';

  @override
  String get appSettings_languageSk => 'Словацька';

  @override
  String get appSettings_languageBg => 'Болгарська';

  @override
  String get appSettings_languageRu => 'Російська';

  @override
  String get appSettings_languageUk => 'Українська';

  @override
  String get appSettings_languageCs => 'Чеська';

  @override
  String get repeater_pathHashModeOption0 => '1 байт';

  @override
  String get repeater_pathHashModeOption1 => '2 байти';

  @override
  String get repeater_pathHashModeOption2 => '3 байти';

  @override
  String get repeater_pathHashModeOption3 => '4 байти';

  @override
  String get settings_pathHashModeHelper =>
      'Розмір ID кожного вузла в шляху Flood-пакетів, які надсилає це радіо:\n\n- 1 байт: 256 унікальних ID, до 64 переходів. \"ab\".\n- 2 байти: 65 тис. унікальних ID, до 32 переходів. \"ab12\".\n- 3 байти: 16 млн унікальних ID, до 21 переходу. \"ab12cd\".\n\nДовші ID зменшують кількість колізій, але ретранслятори з прошивкою, старішою за v1.14, відкидають пакети з 2- і 3-байтовими ID.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Потрібна прошивка $version або новіша';
  }

  @override
  String get appSettings_channelMinHops =>
      'Повторно надсилати повідомлення каналу, доки вони не пройдуть достатньо далеко';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Якщо ваше повідомлення не почуто у відповідь через достатню кількість ретрансляторів, надішліть його ще раз. Використовує більше часу в ефірі.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Необхідні переходи: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count разів',
      one: '1 разу',
    );
    return 'Повторювати до $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Також враховувати інші найближчі ретранслятори';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count різного найближчого ретранслятора',
      many: '$count різних найближчих ретрансляторів',
      few: '$count різні найближчі ретранслятори',
      one: '$count найближчий ретранслятор',
    );
    return 'Вважати повідомлення надісланим, коли його повторять $_temp0, навіть якщо ви не чуєте, як воно йде далі.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Показувати повний шлях ретрансляторів у повідомленнях';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Також показувати кількість повторів і час проходження. Утримуйте повідомлення й виберіть «Шлях», щоб побачити всі подробиці.';

  @override
  String get appSettings_regionOnHopsLine => 'Регіон поруч із кількістю хопів';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Показувати регіон повідомлення каналу в одному рядку з кількістю хопів, а не під ним.';

  @override
  String get appSettings_showCompressionIndicator => 'Індикатор стиснення';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Показувати значок на повідомленнях, стиснутих за допомогою SMAZ.';

  @override
  String get appSettings_notifications => 'Сповіщення';

  @override
  String get appSettings_enableNotifications => 'Увімкнути сповіщення';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Отримувати сповіщення про повідомлення та оголошення';

  @override
  String get appSettings_notificationPermissionDenied =>
      'У доступі до сповіщень відмовлено';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Заблоковано в цьому браузері. Дозвольте сповіщення для цього сайту в налаштуваннях браузера';

  @override
  String get notificationHint_title =>
      'Отримуйте сповіщення про нові повідомлення';

  @override
  String get notificationHint_body => 'Браузер попросить дозвіл на сповіщення';

  @override
  String get notificationHint_turnOn => 'Увімкнути';

  @override
  String get appSettings_notificationsEnabled => 'Сповіщення увімкнено';

  @override
  String get appSettings_notificationsDisabled => 'Сповіщення вимкнено';

  @override
  String get appSettings_messageNotifications => 'Сповіщення про повідомлення';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Показувати сповіщення при отриманні нових повідомлень';

  @override
  String get appSettings_batteryOptimization => 'Робота у фоні';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Встановіть для MeshCore Open значення «Не оптимізувати» в налаштуваннях батареї, щоб повідомлення надходили й у фоні';

  @override
  String get appSettings_channelMessageNotifications => 'Сповіщення каналів';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Показувати сповіщення при отриманні повідомлень каналу';

  @override
  String get appSettings_advertisementNotifications =>
      'Сповіщення про оголошення';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Показувати сповіщення при виявленні нових вузлів';

  @override
  String get appLock_title => 'Блокування застосунку';

  @override
  String get appLock_enable => 'Блокувати MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'Запитувати відбиток, обличчя або код пристрою під час відкриття';

  @override
  String get appLock_delay => 'Блокувати через';

  @override
  String get appLock_immediately => 'Одразу';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилини',
      many: '$count хвилин',
      few: '$count хвилини',
      one: '$count хвилину',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count години',
      many: '$count годин',
      few: '$count години',
      one: '$count годину',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Розблокувати';

  @override
  String get appLock_reason => 'Розблокувати MeshCore Open';

  @override
  String get appLock_tooManyAttempts => 'Забагато спроб. Спробуйте пізніше.';

  @override
  String get appLock_noScreenLock =>
      'Спочатку налаштуйте блокування екрана на цьому пристрої.';

  @override
  String get appLock_systemAndroid =>
      'Ваш пристрій може сам блокувати застосунки. Відкрити його налаштування';

  @override
  String get appLock_systemIos =>
      'Утримуйте іконку застосунку на головному екрані та виберіть вимогу Face ID, Touch ID або коду допуску. Це також приховує перегляд сповіщень.';

  @override
  String get appSettings_messaging => 'Обмін повідомленнями';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Очищати шлях після макс. спроб';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Скинути збережений шлях контакту, коли всі спроби надсилання не вдаються';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Шляхи буде очищено, коли всі спроби надсилання не вдадуться';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Шляхи не будуть очищатись автоматично.';

  @override
  String get appSettings_autoRouteRotation => 'Авторотація маршруту';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'На кожній прямій спробі пробувати інший відомий маршрут. Наступні спроби — Flood. Вимкнено залишає поточний шлях контакту.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Авторотація маршрутизації увімкнена';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Авторотація маршрутизації вимкнена';

  @override
  String get appSettings_maxMessageRetries =>
      'Максимальна кількість повторних спроб надсилання повідомлення';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Кількість спроб повторного відправлення повідомлення перед тим, як позначити його як невдале';

  @override
  String appSettings_directRetries(int count) {
    return 'Прямі спроби: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Скільки разів пробувати відомий маршрут. Доступно і коли авторотацію вимкнено.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Спроби Flood: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Скільки разів використовувати Flood. Flood займає більше ефірного часу. Якщо ротацію ввімкнено, вони йдуть після прямих спроб.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Спроби входу: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Скільки разів пробувати вхід до ретранслятора або room-сервера, перш ніж здатися.';

  @override
  String get appSettings_repeatersAndRooms => 'Ретранслятори та кімнати';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Синхронізувати годинник ретранслятора під час входу';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Після успішного входу на ретранслятор надсилається clock sync. Для кожного ретранслятора можна лишити Типово, Увімк. або Вимк.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Фокус на полі пароля';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'Коли відкривається вхід на ретранслятор або в кімнату, курсор стає в порожнє поле пароля. Вимкнено лишає вікно видимим, доки ви не торкнетеся поля.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Скинути налаштування ретрансляторів і кімнат';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Відновлює налаштування цього розділу. Вибір, збережений для окремих ретрансляторів, лишається.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Налаштування ретрансляторів і кімнат скинуто';

  @override
  String get appSettings_ipfsImageLinks => 'Налаштування IPFS-провайдера';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Завантаження зображень (або файлів) за URL через IPFS-провайдера та шлюз за замовчуванням для отримання';

  @override
  String get appSettings_loadLinkImages =>
      'Завантажувати зображення з посилань';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Показувати зображення з посилань у повідомленнях. Завантаження зображення передає вашу IP-адресу сайту, який його розміщує.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Показувати зображення з посилань в усіх чатах за замовчуванням';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Завантажувати зображення з посилань у кожному чаті, якщо ви не вимкнули це там. Це передає вашу IP-адресу хостам зображень у кожному чаті.';

  @override
  String get appSettings_publicIpfsGateway => 'Публічний шлюз';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Деактивовано';

  @override
  String get appSettings_ipfsGatewayCustom => 'Власний (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Провайдер завантаження';

  @override
  String get appSettings_uploadIpfsGateway => 'Шлюз завантаження';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Шлюз для поширення зображення або файлу як URL-посилання. Залиште порожнім, щоб використовувати формат ipfs:, який інші клієнти можуть не відкрити.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Адреса завантаження';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'API-адреса, що використовується для завантаження файлів';

  @override
  String get appSettings_uploadIpfsApiKey => 'API-ключ завантаження';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'Публічний шлюз завантажує зображення у форматі ipfs:. Шлюз завантаження використовується для створення посилань на завантажені зображення або файли за URL.';

  @override
  String get appSettings_battery => 'Батарея';

  @override
  String get appSettings_batteryChemistry => 'Хімія батареї';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Встановити для пристрою ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Підключіть пристрій, щоб вибрати';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0-4.2В)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6-3.65В)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3.0-4.2В)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3.0-4.35В)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (крива розряду)';

  @override
  String get appSettings_batteryFullReference =>
      'Опорне значення повного заряду';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Не задано, показники використовуються як є';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts мВ вважаються 100%';
  }

  @override
  String get appSettings_batteryFullReferenceSet =>
      'Використати поточне показання';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Скинути опорне значення повного заряду';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Скинути опорне значення? Нове можна задати лише одразу після повного заряджання.';

  @override
  String get appSettings_mapDisplay => 'Відображення карти';

  @override
  String get appSettings_showRepeaters => 'Показувати ретранслятори';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Відображати вузли-ретранслятори на карті';

  @override
  String get appSettings_showChatNodes => 'Показувати вузли чату';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Відображати вузли чату на карті';

  @override
  String get appSettings_showOtherNodes => 'Показувати інші вузли';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Відображати інші типи вузлів на карті';

  @override
  String get appSettings_showOnlineLinks => 'Показувати зв’язки з онлайн-карти';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Показує лінії між вузлами з онлайн-карти';

  @override
  String get appSettings_useOnlineMapForPaths =>
      'Використовувати онлайн-карту для шляхів';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Брати розташування ретрансляторів з онлайн-карти під час відновлення шляхів повідомлень';

  @override
  String get appSettings_timeFilter => 'Фільтр часу';

  @override
  String get appSettings_timeFilterShowAll => 'Показати всі вузли';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Показати вузли за останні $hours год';
  }

  @override
  String get appSettings_mapTimeFilter => 'Фільтр часу карти';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Показувати вузли, виявлені за:';

  @override
  String get appSettings_allTime => 'Весь час';

  @override
  String get appSettings_lastHour => 'Останню годину';

  @override
  String get appSettings_last6Hours => 'Останні 6 годин';

  @override
  String get appSettings_last24Hours => 'Останні 24 години';

  @override
  String get appSettings_lastWeek => 'Минулий тиждень';

  @override
  String get appSettings_rasterTileSource => 'Джерело растрових тайлів';

  @override
  String get appSettings_stadiaEndpoint => 'Кінцева точка Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Ключ API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Потрібно для використання Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Налаштовано: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Введіть свій ключ API Stadia Maps. Програма використовує його для запитів растрових тайлів.';

  @override
  String get appSettings_offlineMapCache => 'Офлайн-кеш карти';

  @override
  String get appSettings_unitsTitle => 'Одиниці';

  @override
  String get appSettings_unitsMetric => 'Метричні (м / км)';

  @override
  String get appSettings_unitsImperial => 'Імперські (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Область не вибрано';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Вибрана область (зум $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Налагодження';

  @override
  String get appSettings_appDebugLogging =>
      'Журналювання налагодження застосунку';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Записувати повідомлення налагодження застосунку в журнал для усунення несправностей.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Журналювання налагодження застосунку увімкнено';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Журналювання налагодження застосунку вимкнено.';

  @override
  String get contacts_title => 'Контакти';

  @override
  String get contacts_noContacts => 'Контактів не знайдено.';

  @override
  String get contacts_contactsWillAppear =>
      'Контакти з\'являться, коли пристрої надішлють оголошення.';

  @override
  String get contacts_unread => 'Непрочитане';

  @override
  String get contacts_searchContactsNoNumber => 'Пошук контактів...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Пошук $number$str контактів...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Пошук $number$str улюблених...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Пошук $number$str користувачів...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Пошук $number$str ретрансляторів...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Пошук $number$str серверів кімнат...';
  }

  @override
  String get contacts_noUnreadContacts => 'Немає непрочитаних контактів';

  @override
  String get contacts_noContactsFound => 'Контактів або груп не знайдено.';

  @override
  String get contacts_storageFull =>
      'Сховище контактів на вузлі заповнене. Нові вузли неможливо додати, доки контакти не буде видалено.';

  @override
  String get contacts_deleteContact => 'Видалити контакт';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Видалити $contactName з контактів?';
  }

  @override
  String get contacts_removeFromContacts => 'Прибрати з контактів';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName буде переміщено до «Виявлені контакти». Історія чату й телеметрія будуть видалені.';
  }

  @override
  String get contacts_keepChatHistory => 'Зберегти історію чату';

  @override
  String get contacts_remove => 'Прибрати';

  @override
  String get contacts_removeAutoAddNote =>
      'Ваше радіо автоматично додає цей тип контакту, тож він повернеться, коли наступного разу надішле advert. Вимкніть автододавання в налаштуваннях контактів, щоб він залишився видаленим.';

  @override
  String get contacts_removeFailed =>
      'Радіо не підтвердило видалення. Контакт не видалено.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Виявлені поблизу ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Вузли, які чує ваше радіо, але які ще не додані, наведені в розділі «Виявлені контакти»';

  @override
  String get contacts_manageRepeater => 'Керувати ретранслятором';

  @override
  String get contacts_manageRoom => 'Керувати сервером кімнати';

  @override
  String get contacts_roomLogin => 'Вхід у кімнату';

  @override
  String get contacts_openChat => 'Відкрити чат';

  @override
  String get contacts_editGroup => 'Редагувати групу';

  @override
  String get contacts_deleteGroup => 'Видалити групу';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Видалити $groupName?';
  }

  @override
  String get contacts_newGroup => 'Нова група';

  @override
  String get contacts_moreOptions => 'Більше можливостей';

  @override
  String get contacts_searchOpen => 'Пошук контактів';

  @override
  String get contacts_searchClose => 'Закрити пошук';

  @override
  String get contacts_groupName => 'Назва групи';

  @override
  String get contacts_groupNameRequired => 'Назва групи обов\'язкова.';

  @override
  String get contacts_groupNameReserved => 'Ця назва групи зарезервована';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Група «$name» вже існує.';
  }

  @override
  String get contacts_filterContacts => 'Фільтрувати контакти...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Жоден контакт не відповідає фільтру.';

  @override
  String get contacts_noMembers => 'Немає учасників';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Поточні учасники ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Додати контакти';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Видалити $name з групи';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Додати $name до групи';
  }

  @override
  String get contacts_lastSeenNow => 'нещодавно';

  @override
  String get contacts_lastSeenNever => 'ще не чули';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes хв.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 год.';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours год.';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 дн.';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days дн.';
  }

  @override
  String get contact_info => 'Контактна інформація';

  @override
  String get contact_settings => 'Налаштування контактів';

  @override
  String get contact_telemetry => 'Телеметрія';

  @override
  String get contact_lastSeen => 'Останній раз бачили';

  @override
  String get contact_clearChat => 'Очистити чат';

  @override
  String get contact_teleBase => 'Базова телеметрія';

  @override
  String get contact_teleBaseSubtitle =>
      'Дозволити спільний доступ до рівня заряду батареї та базової телеметрії';

  @override
  String get contact_teleLoc => 'Геопозиція телеметрії';

  @override
  String get contact_teleLocSubtitle =>
      'Дозволити спільне використання даних про місцеположення';

  @override
  String get contact_teleEnv => 'Середовище телеметрії';

  @override
  String get contact_teleEnvSubtitle =>
      'Дозволити спільний доступ до даних датчиків середовища';

  @override
  String get channels_title => 'Канали';

  @override
  String get channels_noChannelsConfigured => 'Канали не налаштовані';

  @override
  String get channels_addPublicChannel => 'Додати публічний канал';

  @override
  String get channels_searchChannels => 'Пошук каналів...';

  @override
  String get channels_noChannelsFound => 'Каналів не знайдено';

  @override
  String channels_channelIndex(int index) {
    return 'Канал $index';
  }

  @override
  String get channels_public => 'Публічний';

  @override
  String channels_via(String path) {
    return 'через $path';
  }

  @override
  String get channels_private => 'Приватний';

  @override
  String get channels_hashtag => 'Хештег';

  @override
  String get channels_addSectionJoin => 'Приєднатися';

  @override
  String get channels_addSectionCreate => 'Створити новий';

  @override
  String get channels_dragToReorder => 'Перетягніть, щоб змінити порядок';

  @override
  String get channels_editChannel => 'Редагувати канал';

  @override
  String get channels_notificationSettings => 'Налаштування сповіщень';

  @override
  String get channels_notifyAll => 'Усі повідомлення';

  @override
  String get channels_notifyMentionsOnly => 'Лише згадки';

  @override
  String get channels_notifyNone => 'Вимкнено';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Сповіщення: $mode';
  }

  @override
  String get channels_muteChannel => 'Вимкнути сповіщення каналу';

  @override
  String get channels_unmuteChannel => 'Увімкнути сповіщення каналу';

  @override
  String get channels_markRead => 'Позначити як прочитане';

  @override
  String get channels_markedRead => 'Канал позначено як прочитаний';

  @override
  String get channels_markAllRead => 'Позначити всі як прочитані';

  @override
  String get channels_markAllReadConfirm =>
      'Позначити всі канали як прочитані? Це не можна скасувати.';

  @override
  String get channels_deleteChannel => 'Видалити канал';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Видалити $name? Це не можна скасувати.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Не вдалось видалити канал \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Канал «$name» видалено';
  }

  @override
  String get channels_addChannel => 'Додати канал';

  @override
  String get channels_channelIndexLabel => 'Індекс каналу';

  @override
  String get channels_channelName => 'Назва каналу';

  @override
  String get channels_usePublicChannel => 'Використовувати публічний канал';

  @override
  String get channels_standardPublicPsk => 'Стандартний публічний PSK';

  @override
  String get channels_pskHex => 'PSK (шестнадцяткова система)';

  @override
  String get channels_generateRandomPsk => 'Згенерувати випадковий ключ PSK';

  @override
  String get channels_enterChannelName => 'Будь ласка, введіть назву каналу';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK має складатись з 32 шістнадцяткових символів.';

  @override
  String channels_channelAdded(String name) {
    return 'Канал «$name» додано';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Редагувати канал $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Налаштування Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Список замін';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Редагувати JSON-конфігурацію заміни символів';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON-карта замін';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Некоректний JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Канал «$name» оновлено';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Додати профіль Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Назва профілю';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Назва профілю не може бути порожньою';

  @override
  String get settings_cyr2latProfileAdded => 'Профіль успішно додано';

  @override
  String get settings_cyr2latProfileUpdated => 'Профіль успішно оновлено';

  @override
  String get settings_cyr2latProfileEdit => 'Редагувати профіль Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Видалити профіль Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Профіль успішно видалено';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Ви впевнені, що хочете видалити профіль \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Публічний канал додано';

  @override
  String get channels_noFreeSlots => 'Немає вільних слотів для каналів';

  @override
  String get channels_sortBy => 'Сортувати за';

  @override
  String get channels_sortManual => 'Вручну';

  @override
  String get channels_sortAZ => 'А-Я';

  @override
  String get channels_sortLatestMessages => 'Останні повідомлення';

  @override
  String get channels_sortUnread => 'Непрочитані';

  @override
  String get channels_createPrivateChannel => 'Створити приватний канал';

  @override
  String get channels_createPrivateChannelDesc => 'Захищено секретним ключем.';

  @override
  String get channels_joinPrivateChannel => 'Приєднатись до приватного каналу';

  @override
  String get channels_joinPrivateChannelDesc => 'Ввести секретний ключ вручну.';

  @override
  String get channels_joinPublicChannel => 'Приєднатись до публічного каналу';

  @override
  String get channels_joinPublicChannelDesc =>
      'Будь-хто може приєднатись до цього каналу.';

  @override
  String get channels_joinHashtagChannel => 'Приєднатись до хештег-каналу';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Будь-хто може приєднатись до хештег-каналів.';

  @override
  String get channels_scanQrCode => 'Сканувати QR-код';

  @override
  String get channels_scanQrCodeComingSoon => 'Скоро буде';

  @override
  String get channels_scanQrCodeDesc =>
      'Приєднайтеся до каналу або спільноти за QR-кодом.';

  @override
  String get channels_scanQrInstructions =>
      'Наведіть камеру на QR-код каналу або спільноти';

  @override
  String get channels_invalidQrCode =>
      'Це не QR-код каналу чи спільноти MeshCore';

  @override
  String get channels_qrAddFailed =>
      'Не вдалося додати канал або приєднатися до спільноти';

  @override
  String get channels_joinChannelTitle => 'Приєднатися до каналу';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Додати \"$name\" до вашого радіо?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" уже на вашому радіо';
  }

  @override
  String get channels_enterHashtag => 'Введіть хештег';

  @override
  String get channels_hashtagHint => 'напр. #команда';

  @override
  String channels_regionSetTo(String region) {
    return 'Регіон: $region';
  }

  @override
  String get channels_regionNotSet => 'Ріон: нема';

  @override
  String get channels_regionSelect_Title => 'Виберіть регіон';

  @override
  String get channels_clearRegion => 'Чистя зона';

  @override
  String get channels_regionDefaultSuffix => '(за замовчуванням)';

  @override
  String get channels_regionRadioDefaultSuffix => '(типово для радіо)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Це радіо надсилає Flood без регіону у свій типовий регіон: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Повідомлення, що розсилаються в цьому каналі, пересилатимуть лише ретранслятори у вибраному регіоні.';

  @override
  String get channels_regionEmpty => 'Регіонів ще немає.';

  @override
  String get channels_manageRegions => 'Керування регіонами';

  @override
  String get chat_noMessages => 'Поки немає повідомлень.';

  @override
  String get chatSearch_tooltip => 'Пошук повідомлень';

  @override
  String get chatSearch_hint => 'Пошук повідомлень';

  @override
  String get chatSearch_close => 'Закрити пошук';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результату',
      many: '$count результатів',
      few: '$count результати',
      one: '$count результат',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Відповідних повідомлень немає';

  @override
  String get chatSearch_noResultsHint =>
      'Спробуйте інше слово або перевірте написання';

  @override
  String get chatSearch_jumpFailed =>
      'Не вдалося знайти це повідомлення в чаті';

  @override
  String get chat_sendMessage => 'Надіслати повідомлення';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Надіслати повідомлення $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Надішліть повідомлення, щоб почати';

  @override
  String get chat_originalMessageNotFound =>
      'Оригінальне повідомлення не знайдено';

  @override
  String chat_replyingTo(String name) {
    return 'Відповідь $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Відповісти $name';
  }

  @override
  String get chat_location => 'Геопозиція';

  @override
  String get chat_typeMessage => 'Введіть повідомлення...';

  @override
  String get chat_futureTimestampWarning =>
      'Час цього повідомлення в майбутньому, тож годинник відправника може бути неточним. Повідомлення показано в порядку отримання.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Повідомлення занадто довге (макс. $maxBytes байт).';
  }

  @override
  String get chat_messageCopied => 'Повідомлення скопійовано';

  @override
  String get chat_messageDeleted => 'Повідомлення видалено';

  @override
  String get chat_bookmark => 'У закладки';

  @override
  String get chat_removeBookmark => 'Прибрати із закладок';

  @override
  String get chat_showBookmarks => 'Показати закладки';

  @override
  String get bookmarks_title => 'Закладки';

  @override
  String get bookmarks_empty => 'Немає повідомлень у закладках';

  @override
  String get bookmarks_channel => 'Канал';

  @override
  String get bookmarks_contact => 'Контакт';

  @override
  String get bookmarks_remove => 'Прибрати із закладок';

  @override
  String get bookmarks_removeConfirmTitle => 'Видалити закладку';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Видалити це повідомлення із закладок?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Видалити закладки';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Видалити із закладок повідомлення: $count?';
  }

  @override
  String get chat_selectMessages => 'Вибрати повідомлення';

  @override
  String chat_selectedCount(int count) {
    return 'Вибрано: $count';
  }

  @override
  String get chat_selectAll => 'Вибрати все';

  @override
  String get chat_clearSelection => 'Скасувати вибір';

  @override
  String get chat_deleteSelectedTitle => 'Видалити повідомлення?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count повідомлення з цього пристрою?',
      many: 'Видалити $count повідомлень з цього пристрою?',
      few: 'Видалити $count повідомлення з цього пристрою?',
      one: 'Видалити $count повідомлення з цього пристрою?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повідомлення видалено',
      many: '$count повідомлень видалено',
      few: '$count повідомлення видалено',
      one: '$count повідомлення видалено',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повідомлення позначено як спам',
      many: '$count повідомлень позначено як спам',
      few: '$count повідомлення позначено як спам',
      one: '$count повідомлення позначено як спам',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повідомлення позначено як не спам',
      many: '$count повідомлень позначено як не спам',
      few: '$count повідомлення позначено як не спам',
      one: '$count повідомлення позначено як не спам',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Спроба відновлення.';

  @override
  String chat_retryCount(int current, int max) {
    return 'Повторна спроба $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Виберіть дію надсилання';

  @override
  String get chat_sendGif => 'Надіслати GIF';

  @override
  String get chat_shareMyLocation => 'Поділитися моєю геопозицією';

  @override
  String get chat_noRadioLocation => 'У вашому радіо не задано геопозицію';

  @override
  String get chat_removeGif => 'Видалити GIF';

  @override
  String get chat_cancelReply => 'Скасувати відповідь';

  @override
  String get chat_sendImageLora =>
      'Надіслати зображення низької якості по радіо';

  @override
  String get chat_sendImageIpfs => 'Надіслати зображення або файл через IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Не вдалося завантажити в IPFS: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Спершу налаштуйте провайдера завантаження IPFS у налаштуваннях застосунку.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'Вибраний файл порожній.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'Адреса завантаження IPFS має бути повною адресою з http:// або https://. Перевірте її в налаштуваннях застосунку.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata потребує API-ключ або JWT. Додайте його в налаштуваннях застосунку.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase потребує API-токен. Додайте його в налаштуваннях застосунку.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Адреса завантаження Kubo має закінчуватися на /api/v0/add. Перевірте її в налаштуваннях застосунку.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Недостатньо місця для посилання на зображення. Скоротіть повідомлення й спробуйте ще раз.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Посилання на зображення додано, але повідомлення тепер задовге. Скоротіть його перед надсиланням.';

  @override
  String get chat_imagePickFailed => 'Не вдалося відкрити це зображення';

  @override
  String get chat_receivedGif => 'Підймовано GIF';

  @override
  String get chat_reply => 'Відповісти';

  @override
  String get chat_resend => 'Надіслати знову';

  @override
  String get chat_resendSelectedTitle => 'Надіслати повідомлення повторно?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Повторно надіслати $count вибраного вихідного повідомлення цьому контакту?',
      many:
          'Повторно надіслати $count вибраних вихідних повідомлень цьому контакту?',
      few:
          'Повторно надіслати $count вибрані вихідні повідомлення цьому контакту?',
      one:
          'Повторно надіслати $count вибране вихідне повідомлення цьому контакту?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Додати реакцію';

  @override
  String get chat_me => 'Я';

  @override
  String get reaction_report => 'Реакції';

  @override
  String get emojiCategorySmileys => 'Емодзі';

  @override
  String get emojiCategoryGestures => 'Жести';

  @override
  String get emojiCategoryHearts => 'Серця';

  @override
  String get emojiCategoryObjects => 'Об\'єкти';

  @override
  String get gifPicker_title => 'Вибрати GIF';

  @override
  String get gifPicker_searchHint => 'Пошук GIF...';

  @override
  String get gifPicker_poweredBy => 'На базі GIPHY';

  @override
  String get gifPicker_noGifsFound => 'GIF не знайдено';

  @override
  String get gifPicker_failedLoad => 'Не вдалось завантажити GIF-файли';

  @override
  String get gifPicker_failedSearch => 'Пошук GIF не вдався';

  @override
  String get gifPicker_noInternet => 'Немає інтернет-з\'єднання';

  @override
  String get debugLog_appTitle => 'Журнал налагодження застосунку';

  @override
  String get debugLog_bleTitle => 'Журнал налагодження BLE';

  @override
  String get debugLog_copyLog => 'Копіювати журнал';

  @override
  String get debugLog_clearLog => 'Очистити журнал';

  @override
  String get debugLog_copied => 'Журнал налагодження скопійовано';

  @override
  String get debugLog_bleCopied => 'Журнал BLE скопійовано';

  @override
  String get debugLog_noEntries =>
      'Поки що немає записів журналу налагодження.';

  @override
  String get debugLog_enableInSettings =>
      'Увімкніть налагодження застосунку в налаштуваннях';

  @override
  String get debugLog_frames => 'Кадри';

  @override
  String get debugLog_rawLogRx => 'Необроблений лог - RX';

  @override
  String get debugLog_noBleActivity => 'Поки що немає активності BLE.';

  @override
  String debugFrame_length(int count) {
    return 'Довжина кадру: $count байт';
  }

  @override
  String debugFrame_command(String value) {
    return 'Команда: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Повідомлення:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- PubKey призначення: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Мітка часу: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Прапорці: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Тип тексту: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Звичайний';

  @override
  String debugFrame_text(String text) {
    return '- Текст: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Дамп Hex:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'переходів',
      many: 'переходів',
      few: 'переходи',
      one: 'перехід',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Видалити шлях';

  @override
  String get chat_noPathHistoryYet =>
      'Історія шляхів недоступна.\nНадішліть повідомлення, щоб виявити шляхи.';

  @override
  String get chat_pathCleared =>
      'Шлях очищено. Наступне повідомлення оновить маршрут.';

  @override
  String get chat_fullPath => 'Повний шлях';

  @override
  String get routing_title => 'Маршрутизація';

  @override
  String get routing_modeAuto => 'Авто';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Вручну';

  @override
  String get routing_modeDirect => 'Напряму';

  @override
  String get routing_modeAutoHint =>
      'Автоматично обирає найкращий відомий шлях, а за відсутності відомого шляху використовує режим Flood.';

  @override
  String get routing_modeFloodHint =>
      'Передавання через усі ретранслятори. Найбільш надійний спосіб, але потребує більше часу.';

  @override
  String get routing_modeManualHint =>
      'Завжди доставляє точно за вказаним вами маршрутом.';

  @override
  String get routing_modeDirectHint =>
      'Завжди надсилає напряму цьому контакту, без проміжних ретрансляторів. Використовуйте, якщо він у зоні радіозв\'язку.';

  @override
  String get routing_currentRoute => 'Поточний маршрут';

  @override
  String get routing_directNoHops =>
      'Пряме з\'єднання – без проміжних ретрансляторів';

  @override
  String get routing_noPathYet =>
      'Поки що немає жодного шляху. Повідомлення продовжуються надходити, поки не буде знайдено маршрут.';

  @override
  String get routing_floodBroadcast => 'Поширення через усі ретранслятори';

  @override
  String get routing_editPath => 'Редагувати шлях';

  @override
  String get routing_forgetPath => 'Забудь про шлях';

  @override
  String get routing_knownPaths => 'Відомі маршрути';

  @override
  String get routing_knownPathsHint =>
      'Виберіть опцію, щоб переключитися на неї.';

  @override
  String get routing_inUse => 'У робочому стані';

  @override
  String get routing_qualityStrong => 'Сильний перший перехід';

  @override
  String get routing_qualityGood => 'Чудова перша спроба';

  @override
  String get routing_qualityFair => 'Перший, але вдалий, крок';

  @override
  String get routing_qualityWorked => 'Доставлено';

  @override
  String get routing_qualityFlood => 'Отримано через Flood';

  @override
  String get routing_qualityUntested => 'Не протестовано';

  @override
  String routing_lastWorked(String when) {
    return 'працював $when';
  }

  @override
  String get routing_neverWorked => 'ніколи не підтверджено';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes доставлено, $failures не доставлено';
  }

  @override
  String get routing_floodDelivery => 'Доставка через Flood';

  @override
  String get pathEditor_title => 'Створити маршрут';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count з 64 штук хмелю';
  }

  @override
  String get pathEditor_noHops =>
      'Ще не додано жодного переходу. Натисніть на відповідні кнопки нижче, щоб додати їх у потрібному порядку, або збережіть шлях без переходів, щоб надіслати напряму.';

  @override
  String get pathEditor_addHops => 'Додавайте переходи в потрібному порядку.';

  @override
  String get pathEditor_searchRepeaters => 'Пошук повторювачів';

  @override
  String get pathEditor_advancedHex =>
      'Просунутий рівень: пряма шлях у форматі шестнадцяткової системи.';

  @override
  String get pathEditor_hexLabel =>
      'Префікси для шестнадцяткової системи числення';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count шістнадцяткові символи на кожний крок, розділені комами';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Неправильно: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Максимум 64 хмелеві колоди';

  @override
  String get pathEditor_usePath => 'Використовуйте цей шлях';

  @override
  String get pathEditor_removeHop => 'Видалити перехід';

  @override
  String get pathEditor_unknownHop => 'Невідомий ретранслятор';

  @override
  String get chat_pathSavedLocally =>
      'Збережено локально. Підключіться для синхронізації.';

  @override
  String get chat_pathDeviceConfirmed => 'Пристрій підтверджено.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Пристрій ще не підтверджено.';

  @override
  String get chat_type => 'Ввід';

  @override
  String get chat_path => 'Шлях';

  @override
  String get chat_viewPathOnMap => 'Показати шлях на карті';

  @override
  String get chat_publicKey => 'Відкритий ключ';

  @override
  String get chat_floodForced => 'Flood (примусово)';

  @override
  String get chat_directForced => 'Напряму (примусово)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'переходів',
      many: 'переходів',
      few: 'переходи',
      one: 'перехід',
    );
    return '$count $_temp0 (примусово)';
  }

  @override
  String get chat_floodAuto => 'Flood (авто)';

  @override
  String get chat_direct => 'Напряму';

  @override
  String get chat_poiShared => 'Поділилися точкою інтересу';

  @override
  String get contactShare_headerOutgoing => 'Ви надіслали контакт';

  @override
  String get contactShare_headerIncoming => 'Надіслав(-ла) контакт';

  @override
  String get contactShare_add => 'Додати контакт';

  @override
  String get contactShare_adding => 'Додавання контакту...';

  @override
  String get contactShare_saved => 'Збережено';

  @override
  String get contactShare_addAgain => 'Додати знову';

  @override
  String get contactShare_isYou => 'Це ви';

  @override
  String get contactShare_shareAction => 'Надіслати контакт';

  @override
  String get contactShare_pickerTitle => 'Надіслати контакт';

  @override
  String get contactShare_myContact => 'Мій контакт';

  @override
  String get contactShare_searchHint => 'Пошук контактів';

  @override
  String get contactShare_noContacts => 'Контактів не знайдено';

  @override
  String contactShare_preview(String name) {
    return 'Контакт: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Надіслав(-ла) контакт: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Непрочитано: $count';
  }

  @override
  String get chat_markAsUnread => 'Позначити як непрочитане';

  @override
  String get chat_newMessages => 'Нові повідомлення';

  @override
  String get chat_today => 'Сьогодні';

  @override
  String get chat_yesterday => 'Вчора';

  @override
  String get chat_openLink => 'Відкрити посилання?';

  @override
  String get chat_openLinkConfirmation =>
      'Ви хочете відкрити це посилання у браузері?';

  @override
  String get chat_open => 'Відкрити';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Не вдалось відкрити посилання: $url';
  }

  @override
  String get chat_invalidLink => 'Невірний формат посилання';

  @override
  String get map_title => 'Карта вузлів';

  @override
  String get map_searchHint => 'Назва або ID вузла';

  @override
  String get map_activity => 'Активність';

  @override
  String get map_online => 'Онлайн';

  @override
  String get map_recent => 'Нещодавні';

  @override
  String get map_stale => 'Застаріло';

  @override
  String get map_visible => 'Видимий';

  @override
  String get map_hidden => 'Прихований';

  @override
  String get map_centerOnNode => 'Центрувати на вузлі';

  @override
  String get map_centerOnMe => 'Центрувати на моїй геопозиції';

  @override
  String get map_details => 'Деталі';

  @override
  String map_contactRemoved(String name) {
    return '$name прибрано з контактів';
  }

  @override
  String get map_noGps => 'Без GPS';

  @override
  String get map_noResults => 'Не знайдено відповідних вузлів';

  @override
  String get map_lineOfSight => 'Пряма видимість';

  @override
  String get map_losScreenTitle => 'Пряма видимість';

  @override
  String get map_noNodesWithLocation => 'Немає вузлів з даними про геопозицію';

  @override
  String get map_noNodesLocationHint =>
      'Немає вузлів із недавньою геопозицією. Розширте фільтр за часом або встановіть свою геопозицію в налаштуваннях.';

  @override
  String get map_nodesNeedGps =>
      'Вузли мають надавати свої GPS координати,\nщоб з\'явитись на карті.';

  @override
  String map_nodesCount(int count) {
    return 'Вузли: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Мітки: $count';
  }

  @override
  String get map_chat => 'Чат';

  @override
  String get map_repeater => 'Ретранслятор';

  @override
  String get map_room => 'Кімната';

  @override
  String get map_sensor => 'Сенсор';

  @override
  String get map_pinDm => 'Ключ (DM)';

  @override
  String get map_pinPrivate => 'Замок (Приватний)';

  @override
  String get map_pinPublic => 'Ключ (Публічний)';

  @override
  String get map_lastSeen => 'Останній раз бачили';

  @override
  String get map_from => 'Від';

  @override
  String get map_source => 'Джерело';

  @override
  String get map_flags => 'Прапорці';

  @override
  String get map_type => 'Тип';

  @override
  String get map_path => 'Шлях';

  @override
  String get map_location => 'Геопозиція';

  @override
  String get map_estLocation => 'Орієнтовна геопозиція';

  @override
  String get map_publicKey => 'Публічний ключ';

  @override
  String get map_publicKeyPrefixHint => 'напр. ab12';

  @override
  String get map_shareMarkerHere => 'Поділитись маркером тут';

  @override
  String get map_setAsMyLocation => 'Встановити мою геопозицію';

  @override
  String get map_pinLabel => 'Мітка піна';

  @override
  String get map_label => 'Мітка';

  @override
  String get map_labelUpdateHint =>
      'Якщо використати ту саму мітку, що й раніше, маркер оновиться в одержувачів MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Точка інтересу';

  @override
  String get map_sendToContact => 'Надіслати контакту';

  @override
  String get map_sendToChannel => 'Надіслати в канал';

  @override
  String get map_noChannelsAvailable => 'Немає доступних каналів';

  @override
  String get map_publicLocationShare => 'Поділитись в публічному місці';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Ви збираєтесь поділитись геопозицією у $channelLabel. Цей канал публічний, і кожен, хто має ключ PSK, може це побачити.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Підключіться до пристрою, щоб поділитись маркерами';

  @override
  String get map_filterNodes => 'Фільтрувати вузли';

  @override
  String get map_nodeTypes => 'Типи вузлів';

  @override
  String get map_chatNodes => 'Вузли чату';

  @override
  String get map_repeaters => 'Ретранслятори';

  @override
  String get map_otherNodes => 'Інші вузли';

  @override
  String get map_showOnlineLinks => 'Показувати зв’язки з онлайн-карти';

  @override
  String get map_showOverlaps => 'Перекриття ключів ретрансляторів';

  @override
  String get map_keyPrefix => 'Префікс ключа';

  @override
  String get map_filterByKeyPrefix => 'Фільтрувати за префіксом ключа';

  @override
  String get map_publicKeyPrefix => 'Префікс відкритого ключа';

  @override
  String get map_markers => 'Маркери';

  @override
  String get map_showSharedMarkers => 'Показувати спільні маркери';

  @override
  String get map_showGuessedLocations =>
      'Показати геопозиції передбачених вузлів';

  @override
  String get map_clusterNodes => 'Групувати близькі вузли';

  @override
  String get map_groupChip => 'Група';

  @override
  String get map_clusterNodesSubtitle =>
      'Під час віддалення показувати близькі вузли одним колом з номером';

  @override
  String get map_showDiscoveryContacts => 'Показати виявлені контакти';

  @override
  String get map_guessedLocation => 'Передбачена геопозиція';

  @override
  String get map_lastSeenTime => 'Час останньої активності';

  @override
  String get map_sharedPin => 'Спільний пін';

  @override
  String get map_sharedAt => 'Поділено';

  @override
  String get map_joinRoom => 'Приєднатись до кімнати';

  @override
  String get map_manageRepeater => 'Керувати ретранслятором';

  @override
  String get map_manageServer => 'Керувати сервером';

  @override
  String get map_tapToAdd => 'Натисніть на вузли, щоб додати їх до шляху';

  @override
  String get map_runTrace => 'Виконати трасування шляху';

  @override
  String get map_runTraceWithReturnPath => 'Повернутись назад тим же шляхом';

  @override
  String get map_removeLast => 'Видалити останній';

  @override
  String get map_pathTraceCancelled => 'Трасування шляху скасовано.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Торкніться інших вузлів, щоб додати хопи, виберіть, як повертається трасування, потім торкніться Запустити трасування шляху.';

  @override
  String get map_pathTraceModeRoundTrip => 'Туди й назад';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Трасування проходить через ці хопи й повертається тим самим шляхом.';

  @override
  String get map_pathTraceModeAsEntered => 'Як введено';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Трасування точно йде цими хопами. Додайте хопи назад до себе самостійно.';

  @override
  String get map_pathTraceViewLast => 'Переглянути останній результат';

  @override
  String get manualTrace_menuItem => 'Трасування шляху за хешами';

  @override
  String get manualTrace_inputLabel => 'Хеші репітерів';

  @override
  String manualTrace_helper(String example) {
    return 'Приклад: $example. Розділяйте комами або пробілами.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Хопи ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Невідомий вузол';

  @override
  String get manualTrace_enterHashes => 'Введіть хеші';

  @override
  String get manualTrace_run => 'Запустити трасування шляху';

  @override
  String get manualTrace_notConnected =>
      'Підключіться до радіо, щоб запустити трасування';

  @override
  String get manualTrace_errorInvalidHex =>
      'Дозволені лише шістнадцяткові символи (0-9, A-F)';

  @override
  String get manualTrace_errorOddLength =>
      'Кожен хеш має складатися з парної кількості шістнадцяткових символів, що відповідає розміру хопа';

  @override
  String get manualTrace_errorMixedWidths =>
      'Усі хеші мають бути однакової довжини';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Хеші мають бути завдовжки 1, 2 або 3 байти (2, 4 або 6 шістнадцяткових символів)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Шлях задовгий (максимум $max байт)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Забагато хопів для трасування в одному запиті. Видаліть кілька хопів або виберіть «Як введено».';

  @override
  String get mapCache_title => 'Офлайн-кеш карти';

  @override
  String get mapCache_selectAreaFirst =>
      'Спершу виберіть область для кешування';

  @override
  String get mapCache_noTilesToDownload =>
      'Немає плиток для завантаження в цій області.';

  @override
  String get mapCache_downloadTilesTitle => 'Завантажити плитки';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Завантажити $count плиток для використання офлайн?';
  }

  @override
  String get mapCache_downloadAction => 'Завантажити';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Закешовано $count плиток';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Плитки в кеші ($downloaded) ($failed помилок)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Очистити офлайн-кеш';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Видалити всі закешовані плитки карти?';

  @override
  String get mapCache_offlineCacheCleared => 'Офлайн-кеш очищено.';

  @override
  String get mapCache_noAreaSelected => 'Область не вибрано';

  @override
  String get mapCache_cacheArea => 'Область кешування';

  @override
  String get mapCache_useCurrentView => 'Використати поточний вигляд';

  @override
  String get mapCache_zoomRange => 'Діапазон масштабування';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Оцінка плиток: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Завантажено $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Завантажити плитки';

  @override
  String get mapCache_clearCacheButton => 'Очистити кеш';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Невдалі завантаження: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Закешовані плитки';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Підсумок закешованих плиток';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Масове завантаження для використання офлайн вимкнено для $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Масове завантаження для використання офлайн вимкнено для $source у цій конфігурації застосунку.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Джерело: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Закешовані плитки для джерела: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Закешовано у вибраній області/масштабі: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Приблизний розмір кешу: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'Пн $north, Пд $south, Сх $east, Зх $west';
  }

  @override
  String get time_justNow => 'Тільки що';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes хв. тому';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours год. тому';
  }

  @override
  String time_daysAgo(int days) {
    return '$days дн. тому';
  }

  @override
  String get time_hour => 'година';

  @override
  String get time_hours => 'годин';

  @override
  String get time_day => 'день';

  @override
  String get time_days => 'днів';

  @override
  String get time_week => 'тиждень';

  @override
  String get time_weeks => 'тижнів';

  @override
  String get time_month => 'місяць';

  @override
  String get time_months => 'місяців';

  @override
  String get time_minutes => 'хвилин';

  @override
  String get time_allTime => 'Весь час';

  @override
  String get dialog_disconnect => 'Відключити';

  @override
  String get dialog_disconnectConfirm =>
      'Ви впевнені, що хочете відключитись від цього пристрою?';

  @override
  String get login_repeaterLogin => 'Вхід у ретранслятор';

  @override
  String get login_roomLogin => 'Вхід у кімнату';

  @override
  String get login_password => 'Пароль';

  @override
  String get login_enterPassword => 'Введіть пароль';

  @override
  String get login_showPassword => 'Показати пароль';

  @override
  String get login_hidePassword => 'Приховати пароль';

  @override
  String get login_savePassword => 'Зберегти пароль';

  @override
  String get login_savePasswordSubtitle =>
      'Пароль буде збережено на цьому пристрої';

  @override
  String get login_repeaterDescription =>
      'Введіть пароль ретранслятора для доступу до налаштувань та статусу.';

  @override
  String get login_roomDescription =>
      'Введіть пароль кімнати для доступу до налаштувань та статусу.';

  @override
  String get login_advanced => 'Просунутий';

  @override
  String get login_routing => 'Маршрутизація';

  @override
  String get login_routingMode => 'Режим маршрутизації';

  @override
  String get login_autoUseSavedPath => 'Авто (збережений шлях)';

  @override
  String get login_forceFloodMode => 'Примусовий режим Flood';

  @override
  String get login_managePaths => 'Керувати шляхами';

  @override
  String get login_login => 'Вхід';

  @override
  String login_attempt(int current, int max) {
    return 'Спроба $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Вхід не вдався: $error';
  }

  @override
  String get login_failedMessage =>
      'Вхід не вдався. Або пароль неправильний, або ретранслятор недосяжний.';

  @override
  String get common_reload => 'Перезавантажити';

  @override
  String get common_clear => 'Очистити';

  @override
  String get common_reset => 'Скинути';

  @override
  String get common_clearSearch => 'Очистити пошук';

  @override
  String get path_currentPathLabel => 'Поточний шлях';

  @override
  String get path_noRepeatersFound =>
      'Ретрансляторів або серверів кімнат не знайдено.';

  @override
  String get repeater_management => 'Керування ретранслятором';

  @override
  String get room_management => 'Адміністрування сервера кімнати';

  @override
  String get repeater_guest => 'Інформація про ретранслятор';

  @override
  String get room_guest => 'Інформація про сервер кімнати';

  @override
  String get repeater_managementTools => 'Інструменти керування';

  @override
  String get repeater_guestTools => 'Гостьові інструменти';

  @override
  String get repeater_roleAdmin => 'Адміністратор';

  @override
  String get repeater_roleGuest => 'Гість';

  @override
  String get repeater_status => 'Статус';

  @override
  String get repeater_statusSubtitle =>
      'Показати статус, статистику та сусідів ретранслятора';

  @override
  String get repeater_telemetry => 'Телеметрія';

  @override
  String get repeater_telemetrySubtitle =>
      'Показати телеметрію сенсорів та статистику системи';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Надіслати команди ретранслятору';

  @override
  String get repeater_neighbors => 'Сусіди';

  @override
  String get repeater_neighborsSubtitle =>
      'Показати сусідів, доступних без ретрансляції.';

  @override
  String get repeater_settings => 'Налаштування';

  @override
  String get repeater_settingsSubtitle => 'Налаштувати параметри ретранслятора';

  @override
  String get repeater_clockSyncAfterLogin => 'Синхронізація годин після входу';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      '«Типово» йде за розділом «Ретранслятори та кімнати» в налаштуваннях. «Увімк.» і «Вимк.» лише для цього ретранслятора.';

  @override
  String get repeater_clockSyncDefault => 'Типово';

  @override
  String get repeater_clockSyncOn => 'Увімк.';

  @override
  String get repeater_clockSyncOff => 'Вимк.';

  @override
  String get repeater_statusTitle => 'Статус ретранслятора';

  @override
  String get repeater_routingMode => 'Режим маршрутизації';

  @override
  String get repeater_refresh => 'Оновити';

  @override
  String get repeater_statusRequestTimeout =>
      'Час очікування запиту статусу вичерпано.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Помилка завантаження статусу: $error';
  }

  @override
  String get repeater_systemInformation => 'Системна інформація';

  @override
  String get repeater_battery => 'Батарея';

  @override
  String get repeater_clockAtLogin => 'Годинник (при вході)';

  @override
  String get repeater_uptime => 'Час роботи';

  @override
  String get repeater_queueLength => 'Довжина черги';

  @override
  String get repeater_debugFlags => 'Прапорці налагодження';

  @override
  String get repeater_radioStatistics => 'Статистика радіо';

  @override
  String get repeater_lastRssi => 'Останній RSSI';

  @override
  String get repeater_lastSnr => 'Останній SNR';

  @override
  String get repeater_noiseFloor => 'Рівень шуму';

  @override
  String get repeater_txAirtime => 'Ефірний час TX';

  @override
  String get repeater_rxAirtime => 'Ефірний час RX';

  @override
  String get repeater_chanUtil => 'Використання каналу';

  @override
  String get repeater_packetStatistics => 'Статистика пакетів';

  @override
  String get repeater_sent => 'Надіслано';

  @override
  String get repeater_received => 'Отримано';

  @override
  String get repeater_duplicates => 'Дублікати';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days дн. $hours год $minutes хв $seconds с';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '$hours год $minutes хв $seconds с';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Всього: $total, Flood: $flood, Прямі: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Всього: $total, Flood: $flood, Прямі: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Прямі: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Всього: $total';
  }

  @override
  String get repeater_settingsTitle => 'Налаштування ретранслятора';

  @override
  String get repeater_basicSettings => 'Основні налаштування';

  @override
  String get repeater_repeaterName => 'Ім\'я ретранслятора';

  @override
  String get repeater_repeaterNameHelper =>
      'Відображуване ім\'я цього ретранслятора';

  @override
  String get repeater_adminPassword => 'Пароль адміністратора';

  @override
  String get repeater_adminPasswordHelper => 'Пароль повного доступу';

  @override
  String get repeater_guestPassword => 'Гостьовий пароль';

  @override
  String get repeater_guestPasswordHelper =>
      'Доступ лише для читання з паролем';

  @override
  String get repeater_radioSettings => 'Налаштування радіо';

  @override
  String get repeater_frequencyMhz => 'Частота (МГц)';

  @override
  String get repeater_frequencyHelper => '300-2500 МГц';

  @override
  String get repeater_txPower => 'Потужність TX';

  @override
  String get repeater_txPowerHelper => '1-30 дБм';

  @override
  String get repeater_bandwidth => 'Смуга пропускання';

  @override
  String get repeater_spreadingFactor => 'Коефіцієнт розширення';

  @override
  String get repeater_codingRate => 'Швидкість кодування';

  @override
  String get repeater_locationSettings => 'Налаштування геопозиції';

  @override
  String get repeater_latitude => 'Широта';

  @override
  String get repeater_latitudeHelper =>
      'Десяткові градуси (наприклад, 37.7749)';

  @override
  String get repeater_longitude => 'Довгота';

  @override
  String get repeater_longitudeHelper =>
      'Десяткові градуси (наприклад, -122.4194)';

  @override
  String get repeater_features => 'Функції';

  @override
  String get repeater_packetForwarding => 'Пересилання пакетів';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Дозволити ретранслятору пересилати пакети';

  @override
  String get repeater_guestAccess => 'Гостьовий доступ';

  @override
  String get repeater_guestAccessSubtitle =>
      'Дозволити гостьовий доступ лише для читання';

  @override
  String get repeater_privacyMode => 'Режим приватності';

  @override
  String get repeater_privacyModeSubtitle =>
      'Приховати ім\'я/геопозицію в оголошеннях';

  @override
  String get repeater_advertisementSettings => 'Налаштування оголошень';

  @override
  String get repeater_localAdvertInterval =>
      'Інтервал локальних оголошень (без ретрансляції)';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes хвилин';
  }

  @override
  String get repeater_floodAdvertInterval => 'Інтервал Flood-оголошень';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours годин';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Інтервал зашифрованих оголошень';

  @override
  String get repeater_dangerZone => 'Небезпечна зона';

  @override
  String get repeater_rebootRepeater => 'Перезавантажити ретранслятор';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Перезапустити пристрій ретранслятора';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Ви впевнені, що хочете перезавантажити цей ретранслятор?';

  @override
  String get repeater_regenerateIdentityKey =>
      'Перегенерувати ключ ідентифікації';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Згенерувати нову пару ключів (публічний/приватний)';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Це створить нову ідентифікацію для ретранслятора. Продовжити?';

  @override
  String get repeater_eraseFileSystem => 'Очистити файлову систему';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Відформатувати файлову систему ретранслятора';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'УВАГА: Це видалить всі дані з ретранслятора. Це не можна скасувати!';

  @override
  String get repeater_eraseSerialOnly =>
      'Очищення доступне лише через послідовну консоль.';

  @override
  String repeater_commandSent(String command) {
    return 'Команда надіслана: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Помилка надсилання команди: $error';
  }

  @override
  String get repeater_confirm => 'Підтвердити';

  @override
  String get repeater_settingsSaved => 'Налаштування успішно збережено.';

  @override
  String get repeater_rxGain => 'Підсилений прийом RX';

  @override
  String get repeater_rxGainHelper =>
      'Вища чутливість, більше споживання струму (тільки для SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Багато підтверджень';

  @override
  String get repeater_multiAcksSubtitle =>
      'Підтверджувати повідомлення кількома шляхами для кращої доставки';

  @override
  String get repeater_networkHealth => 'Стан мережі';

  @override
  String get repeater_loopDetect => 'Виявлення циклів';

  @override
  String get repeater_loopDetectHelper =>
      'Відкидати Flood-пакети, схожі на петлі маршрутизації';

  @override
  String get repeater_loopDetectOff => 'Вимкнено';

  @override
  String get repeater_loopDetectMinimal => 'Мінімальний';

  @override
  String get repeater_loopDetectModerate => 'Помірний';

  @override
  String get repeater_loopDetectStrict => 'Суворий';

  @override
  String get repeater_dutyCycle => 'Цикл роботи';

  @override
  String get repeater_dutyCycleHelper =>
      'Максимальний відсоток часу, який може бути виділено для трансляції.';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Інформація про оператора';

  @override
  String get repeater_ownerInfoHelper =>
      'Публічні метадані для цього ретранслятора';

  @override
  String get repeater_floodMax => 'Макс. кількість переходів Flood';

  @override
  String get repeater_floodMaxHelper =>
      'Максимальна кількість переходів, яку може пройти Flood-пакет (0-64)';

  @override
  String get repeater_advancedSettings => 'Додатково';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Тонке налаштування для досвідчених операторів';

  @override
  String get repeater_pathHashMode => 'Розмір хешу ID';

  @override
  String get repeater_pathHashModeHelper =>
      'Розмір ID цього ретранслятора в шляхах оголошень, які він надсилає: 1 байт (256 ID, до 64 переходів), 2 байти (65 тис. ID, до 32 переходів), 3 байти (16 млн ID, до 21 переходу). Не впливає на пересилання; ретранслятори v1.14+ пересилають усі розміри, але старіша прошивка відкидає пакети з 2- або 3-байтовими ID.';

  @override
  String get repeater_keySettings => 'Зміна ключів ідентифікації';

  @override
  String get repeater_keySettingsSubtitle =>
      'Замініть публічний/приватний ключ';

  @override
  String get repeater_prvKey => 'Приватний ключ';

  @override
  String get repeater_prvKeyHelper =>
      'Новий приватний ключ ретранслятора — 128-символьний шістнадцятковий рядок.';

  @override
  String get repeater_generatePrvKey => 'Згенерувати випадкову пару ключів';

  @override
  String get repeater_stopGeneratingPrvKey => 'Перервати пошук пари ключів';

  @override
  String get repeater_pubKey => 'Публічний ключ';

  @override
  String get repeater_pubKeyHelper =>
      'Це публічний ключ, що відповідає згенерованому приватному ключу. Встановити його напряму не можна.';

  @override
  String get repeater_pubKeyPrefix => 'Бажаний префікс';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Знайти публічний ключ, що починається з цих шістнадцяткових цифр. Очікувана кількість потрібних спроб: $tries.';
  }

  @override
  String get repeater_txDelay => 'Затримка TX для Flood';

  @override
  String get repeater_txDelayHelper =>
      'Затримка повторного надсилання для Flood-трафіку, як множник від часу передачі пакета (0-2, за замовчуванням 0,5). Чим вище значення, тим менше конфліктів, але повільніше передавання.';

  @override
  String get repeater_directTxDelay => 'Затримка прямої передачі TX';

  @override
  String get repeater_directTxDelayHelper =>
      'Інтервал між повторними передачами для прямого (не Flood) трафіку, як множник часу передачі пакета в ефірі (0-2, за замовчуванням 0,3).';

  @override
  String get repeater_intThresh => 'Порогове значення перешкод';

  @override
  String get repeater_intThreshHelper =>
      'Порогове значення встановлено для калібрування шумового рівня радіо, щоб відхиляти сигнали, що перевищують цей рівень. 0 – вимкнено; активуйте лише у разі виявлення помилок RX у шумному діапазоні.';

  @override
  String get repeater_agcResetInterval => 'Інтервал перезавантаження AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Як часто скидати автоматичне регулювання підсилення (AGC) радіо, щоб вийти із завислого стану підсилення. У секундах, округлюється вниз до кратного 4. 0 вимикає періодичне скидання.';

  @override
  String get repeater_actionsTitle => 'Дії';

  @override
  String get repeater_sendAdvert => 'Надіслати Flood-оголошення';

  @override
  String get repeater_sendAdvertSubtitle => 'Розповсюдити Flood-оголошення.';

  @override
  String get repeater_sendAdvertZeroHop => 'Надіслати Zero Hop оголошення';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Оголошення лише безпосереднім сусідам (без ретрансляторів)';

  @override
  String get repeater_clockSync => 'Синхронізувати годинник зараз';

  @override
  String get repeater_clockSyncSubtitle =>
      'Передайте час вашого телефону на ретранслятор.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action: успішно';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action: помилка: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Налаштування збережено — перезавантажте ретранслятор для застосування.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Деякі налаштування не вдалося застосувати: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Помилка збереження налаштувань: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Оновити налаштування радіо';

  @override
  String get repeater_refreshPrivacyMode => 'Оновити режим приватності';

  @override
  String get repeater_refreshAll => 'Оновити все';

  @override
  String get repeater_settingsNotLoaded =>
      'Налаштування ще не завантажено з цього ретранслятора.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Деякі налаштування не вдалося завантажити. Скористайтеся кнопками оновлення, щоб повторити спробу.';

  @override
  String repeater_refreshed(String label) {
    return '$label оновлено';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Помилка оновлення $label';
  }

  @override
  String get repeater_cliTitle => 'Ретранслятор CLI';

  @override
  String get repeater_debugNextCommand => 'Налагодити наступну команду';

  @override
  String get repeater_commandHelp => 'Довідка';

  @override
  String get repeater_clearHistory => 'Очистити історію';

  @override
  String get repeater_noCommandsSent => 'Команди ще не надсилалися.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Введіть команду нижче або використовуйте швидкі команди';

  @override
  String get repeater_enterCommandHint => 'Введіть команду...';

  @override
  String get repeater_previousCommand => 'Попередня команда';

  @override
  String get repeater_nextCommand => 'Наступна команда';

  @override
  String get repeater_enterCommandFirst => 'Спершу введіть команду';

  @override
  String get repeater_cliCommandFrameTitle => 'Фрейм команди CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Помилка: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Отримати ім\'я';

  @override
  String get repeater_cliQuickGetRadio => 'Отримати Радіо';

  @override
  String get repeater_cliQuickGetTx => 'Отримати TX';

  @override
  String get repeater_cliQuickNeighbors => 'Сусіди';

  @override
  String get repeater_cliQuickVersion => 'Версія';

  @override
  String get repeater_cliQuickAdvertise => 'Оголосити';

  @override
  String get repeater_cliQuickClock => 'Годинник';

  @override
  String get repeater_cliQuickClockSync => 'Синхронізація годинника';

  @override
  String get repeater_cliQuickDiscovery => 'Виявити сусідів';

  @override
  String get repeater_cliHelpAdvert => 'Надсилає пакет оголошення';

  @override
  String get repeater_cliHelpReboot =>
      'Перезавантажує пристрій. (Зверніть увагу, ви можете отримати «Тайм-аут», що є нормальним)';

  @override
  String get repeater_cliHelpClock =>
      'Відображає поточний час за годинником кожного пристрою.';

  @override
  String get repeater_cliHelpPassword =>
      'Встановлює новий пароль адміністратора для пристрою.';

  @override
  String get repeater_cliHelpVersion =>
      'Відображає версію пристрою та дату збірки прошивки.';

  @override
  String get repeater_cliHelpClearStats =>
      'Скидає різні лічильники статистики до нуля.';

  @override
  String get repeater_cliHelpSetAf => 'Встановлює коефіцієнт ефірного часу.';

  @override
  String get repeater_cliHelpSetTx =>
      'Встановлює потужність передачі LoRa в дБм (для застосування потрібне перезавантаження).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Вмикає або вимикає роль ретранслятора для цього вузла.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Сервер кімнати) Якщо «увімкнено», порожній пароль дозволить вхід, але не дозволить публікувати в кімнаті. (тільки читання)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Встановлює максимальну кількість переходів для вхідних пакетів Flood (якщо >= max, пакет не пересилається).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Встановлює поріг інтерференції (в дБ). Значення за замовчуванням — 14. Встановлення на 0 вимикає виявлення інтерференції каналу.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Встановлює інтервал скидання автоматичного контролера посилення (AGC). Встановіть 0 для вимкнення.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Вмикає або вимикає функціональність подвійних ACK.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Встановлює інтервал таймера для надсилання локального пакету оголошення (без ретрансляції). Встановіть 0 для вимкнення.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Встановлює інтервал таймера в годинах для надсилання Flood-оголошень. Встановіть 0 для вимкнення.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Встановлює/оновлює гостьовий пароль. (для ретрансляторів гостьові підключення можуть надсилати запит «Get Stats»)';

  @override
  String get repeater_cliHelpSetName => 'Встановлює ім\'я для оголошення.';

  @override
  String get repeater_cliHelpSetLat =>
      'Встановлює широту для карти оголошень. (десяткові градуси)';

  @override
  String get repeater_cliHelpSetLon =>
      'Встановлює довготу для карти оголошень. (десяткові градуси)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Повністю встановлює нові параметри радіо та зберігає їх у налаштуваннях. Потребує команди «перезавантаження» для застосування.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Базові (експериментальні) параметри для застосування невеликої затримки до отриманих пакетів залежно від сили сигналу/оцінки. Встановіть 0 для вимкнення.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Встановлює множник для часу в ефірі Flood-пакету та систему випадкових слотів, щоб затримати його відправку (для зменшення ймовірності колізій).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Те саме, що й txdelay, але для застосування випадкової затримки при пересиланні пакетів у прямому режимі.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Увімкнути/Вимкнути міст.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Встановити затримку перед пересиланням пакетів.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Виберіть, чи буде міст ретранслювати отримані пакети або передані пакети.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Встановити швидкість послідовного зв\'язку для мостів Rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Встановити секрет мосту для мостів espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Встановлює власний множник для коригування повідомлюваної напруги батареї (підтримується лише на деяких платах).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Встановлює тимчасові параметри радіо на задану кількість хвилин, потім повертається до початкових налаштувань. (не зберігає в налаштуваннях).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Змінює ACL (список контролю доступу). Видаляє відповідний запис (за префіксом публічного ключа), якщо «permissions» дорівнює нулю. Додає новий запис, якщо hex публічного ключа повний і його немає в ACL. Оновлює запис на основі префікса публічного ключа. Біти дозволів залежать від ролі прошивки, але нижні 2 біти: 0 (Гість), 1 (Тільки читання), 2 (Читання/Запис), 3 (Адміністратор).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Отримати тип мосту: немає, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Починає запис пакетів у файлову систему.';

  @override
  String get repeater_cliHelpLogStop =>
      'Зупиняє запис пакетів у файлову систему.';

  @override
  String get repeater_cliHelpLogErase =>
      'Видаляє журнали пакетів з файлової системи.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Показує список інших вузлів-ретрансляторів, почутих через оголошення без ретрансляції. Кожен рядок — id-hex-префікс:timestamp:snr-помножено-на-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Видаляє перший відповідний запис (за префіксом публічного ключа (hex)) зі списку сусідів.';

  @override
  String get repeater_cliHelpRegion =>
      '(тільки серійний) Перелічує всі визначені регіони та поточні дозволи Flood.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'ПРИМІТКА: це спеціальний виклик кількох команд. Кожна наступна команда — це назва регіону (з відступом пробілами для позначення ієрархії батьків, мінімум один пробіл). Завершується надсиланням порожнього рядка/команди.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Шукає регіон із заданим префіксом назви (або «*» для глобальної області). Відповідає: «-> ім\'я-регіону (ім\'я-батька) \'F\'»';

  @override
  String get repeater_cliHelpRegionPut =>
      'Додає або оновлює визначення регіону з заданою назвою.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Видаляє визначення регіону із заданою назвою. (має збігатися точно та не мати дочірніх регіонів)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Встановлює дозвіл «F»lood для заданого регіону. (\'*\' для глобальної/успадкованої області)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Видаляє дозвіл «F»lood для заданого регіону. (ПРИМІТКА: на даному етапі не рекомендується використовувати для глобальної/успадкованої області!! )';

  @override
  String get repeater_cliHelpRegionHome =>
      'Відповідає поточним «домашнім» регіоном. (Примітка: поки ніде не застосовується, зарезервовано для майбутнього використання)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Встановлює «домашній» регіон.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Зберігає список/карту регіонів у сховищі.';

  @override
  String get repeater_cliHelpGps =>
      'Показує статус GPS. Коли GPS вимкнено, відповідає лише «вимкнено», якщо увімкнено — відповідає «увімкнено», статус, фікс, кількість супутників.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Увімкнути/вимкнути GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Синхронізує час вузла з годинником GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Встановлює позицію вузла за координатами GPS і зберігає в налаштуваннях.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Надає конфігурацію оголошення геопозиції вузла:\n- none : не включати геопозицію в оголошення\n- share : ділитись геопозицією GPS (з SensorManager)\n- prefs : оголошувати геопозицію, збережену в налаштуваннях';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Встановлює конфігурацію оголошення геопозиції.';

  @override
  String get repeater_commandsListTitle => 'Список команд';

  @override
  String get repeater_commandsListNote =>
      'ПРИМІТКА: для різних команд «set»... також існує команда «get»...';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 МГц';

  @override
  String get repeater_frequencyInvalid => 'Некоректна частота (150-2500 МГц)';

  @override
  String get repeater_txPowerRangeHelper => 'від -9 до 30 dBm';

  @override
  String get repeater_recvErrors => 'Помилки прийому';

  @override
  String get room_postsStored => 'Публікації';

  @override
  String get room_postsPushed => 'Надіслано публікацій';

  @override
  String get repeater_cliRegionLoadActive =>
      'Режим завантаження регіонів: надсилайте по одному імені регіону в рядку, з відступом пробілами під батьківським регіоном (додайте F після імені, щоб дозволити поширення Flood). Рядки не отримують відповіді. Надішліть порожній рядок, щоб завершити, а потім \"region save\", щоб зберегти результат.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Рядок регіону або порожній рядок для завершення';

  @override
  String get repeater_cliRegionLoadEnd => '(кінець завантаження регіонів)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Визначає ланцюжок регіонів однією командою: кожне ім’я додається під попереднім; \"name,parent\" додає ім’я і продовжує під вказаним батьківським регіоном. У відповідь повертає список регіонів.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Встановлює максимальну кількість переходів для пересилання Flood-пакетів без визначеної області регіону (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Встановлює максимальну кількість переходів для пересилання Flood-оголошень (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Показує максимальну кількість переходів для Flood-пакетів без визначеної області.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Показує максимальну кількість переходів для Flood-оголошень.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Перемикає підсилення RX (LNA) вхідного модуля LoRa. Плати без нього відповідають \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Перемикає підсилення TX (PA) вхідного модуля LoRa. Плати без нього відповідають \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Показує, чи увімкнено підсилення RX вхідного модуля LoRa.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Показує, чи увімкнено підсилення TX вхідного модуля LoRa.';

  @override
  String get repeater_bridgeNote =>
      'Доступно лише для прошивки, зібраної з мостом (RS232 або ESP-NOW).';

  @override
  String get repeater_general => 'Загальні';

  @override
  String get repeater_settingsCategory => 'Налаштування';

  @override
  String get repeater_bridge => 'Міст';

  @override
  String get repeater_logging => 'Журналювання';

  @override
  String get repeater_neighborsRepeaterOnly => 'Сусіди (Тільки ретранслятор)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Керування регіонами (Тільки ретранслятор)';

  @override
  String get repeater_regionNote =>
      'Команди регіонів були введені для керування визначеннями та дозволами регіонів.';

  @override
  String get repeater_gpsManagement => 'Керування GPS';

  @override
  String get repeater_gpsNote =>
      'Команда GPS була введена для керування питаннями, пов\'язаними з локацією.';

  @override
  String get repeater_getCategory => 'Отримати значення';

  @override
  String get repeater_powerMgmt => 'Управління енергоспоживанням';

  @override
  String get repeater_sensors => 'Датчики';

  @override
  String get repeater_cliHelpPowerOff =>
      'Вимикає живлення пристрою. (відповідь не очікується)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Скидає годинник до відомої епохи та перезавантажує пристрій.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Надсилає Zero Hop оголошення (лише безпосереднім сусідам).';

  @override
  String get repeater_cliHelpStartOta =>
      'Запускає оновлення прошивки безпосередньо через повітря на сумісних платах.';

  @override
  String get repeater_cliHelpTime =>
      'Встановлює час пристрою відповідно до заданих секунд від початку епохи Unix. Час не може бути переведений назад.';

  @override
  String get repeater_cliHelpBoard =>
      'Показує виробника/ідентифікатор обладнання.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Відправляє запит на виявлення сусідніх вузлів. (Тільки для ретрансляторів)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Показує, чи увімкнено режим енергозбереження, чи ні.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Увімкне або вимкне режим енергозбереження (якщо підтримується).';

  @override
  String get repeater_cliHelpErase =>
      '(Тільки для серійного використання) Форматує файлову систему пристрою. Видаляє всі налаштування та контакти.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Встановлює максимальний допустимий цикл передавання як відсоток (від 1 до 100). Автоматично коригує коефіцієнт використання часу.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Замінює приватний ключ ідентифікації пристрою. Необхідне перезавантаження для застосування. Генерує новий публічний ключ.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Тільки для SX126x) Увімкнення посиленого рівня RX для покращення чутливості при високому споживанні струму.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Вказує рядок з контактною інформацією власника, який вказано в оголошеннях. Використовуйте \'|\' для переходу на новий рядок.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Встановлює розмір ID вузла в оголошеннях цього ретранслятора: 0 = 1 байт (до 64 переходів), 1 = 2 байти (до 32 переходів), 2 = 3 байти (до 21 переходу). 3 зарезервовано. Не впливає на те, які розміри пересилаються. Потрібна прошивка v1.14+.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Встановлює чутливість виявлення циклів маршрутизації: вимкнено, мінімальну, помірну або жорстку.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Тільки для серійного пристрою) Швидко встановлює лише частоту. Потрібно перезавантажити. Рекомендується використовувати функцію \"налаштування радіо\", щоб задати всі параметри радіо.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Тільки для мосту ESPNow) Встановлює канал Wi-Fi (від 1 до 14), який використовується мостом.';

  @override
  String get repeater_cliHelpGetName =>
      'Показує назву вузла, яка була налаштована.';

  @override
  String get repeater_cliHelpGetRole =>
      'Показує роль прошивки (ретранслятор, сервер кімнати тощо).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Відображає публічний ключ пристрою.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Тільки для серійного використання) Показує приватний ключ пристрою. Розглядайте його як секретну інформацію.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Показує, чи активне пересилання пакетів (роль ретранслятора).';

  @override
  String get repeater_cliHelpGetTx =>
      'Показує поточну потужність передавача в dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Показує налаштовану радіочастоту в мегагерцах (MHz).';

  @override
  String get repeater_cliHelpGetRadio =>
      'Показує повні параметри радіо: частоту, смугу пропускання, коефіцієнт розширення, швидкість кодування.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Тільки для SX126x) Показує стан посилення сигналу RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Показує поточний коефіцієнт часу трансляції.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Показує поточний допустимий цикл роботи як відсоток.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Показує поріг перешкод каналу в децибелах.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Показує інтервал перезавантаження AGC у секундах.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Показує, чи увімкнено режим подвійного підтвердження (1) або вимкнено (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Показує, чи дозволено лише читання для гостей.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Показує тривалість інтервалу локальних оголошень у хвилинах.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Показує інтервал Flood-оголошень у годинах.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Відображає налаштований пароль для гостей.';

  @override
  String get repeater_cliHelpGetLat => 'Відображає задану широту.';

  @override
  String get repeater_cliHelpGetLon => 'Відображає задану довготу.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Відображає базове значення rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Показує коефіцієнт затримки сигналу в режимі Flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Показує коефіцієнт затримки сигналу в режимі прямого зв\'язку.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Показує максимальну кількість переходів для Flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Відображає рядок з контактною інформацією власника.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Показує режим розміру ID вузла в оголошеннях (0 = 1 байт, 1 = 2 байти, 2 = 3 байти).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Демонструє чутливість до виявлення циклів.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Тільки для серійного використання) Перелічує записи контролю доступу на ретрансляторі.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Показує, чи увімкнено цей міст.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Показує затримку мосту в мілісекундах.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Показує, чи міст журналює пакети RX або TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Тільки для мосту RS232) Показує швидкість передачі даних на мосту.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Тільки для мосту ESPNow) Показує канал WiFi мосту.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Тільки для мосту ESPNow) Показує секрет, який використовується для зв\'язку.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Тільки для NRF52) Показує версію завантажувача.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Відображає коефіцієнт множення аналого-цифрового перетворювача (масштабування напруги від батареї).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Показує, чи має плата підтримку керування енергоспоживанням.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Показує поточне джерело живлення: зовнішнє або акумуляторне.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Показує останні причини перезавантаження та вимкнення.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Показує напругу акумулятора під час запуску системи в мілівольтах (мВ).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Читає налаштування датчика, вказане за допомогою ключа.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Записує налаштування користувацького датчика.';

  @override
  String get repeater_cliHelpSensorList =>
      'Перераховує всі налаштування користувацьких датчиків, розділені на сторінки, починаючи з опціонального індексу початку.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Показує поточну область дії регіону за замовчуванням.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Встановлює значення регіону за замовчуванням. Використовуйте \"<null>\", щоб очистити.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Перелік регіонів, де дозволено Flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Перелік регіонів, де заборонено Flood.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Тільки для серійного використання) Відображає статистику на рівні пакетів.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Тільки для серій) Відображає радіостатистику.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Тільки для серійного використання) Відображає основні статистичні дані про програмне забезпечення.';

  @override
  String get telemetry_receivedData => 'Дані телеметрії отримано';

  @override
  String get telemetry_requestTimeout => 'Час запиту телеметрії вичерпано.';

  @override
  String get telemetry_noData => 'Дані телеметрії недоступні.';

  @override
  String get telemetryProfile_title => 'Підписи телеметрії';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Підписи: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Прошивка: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'Прошивку ще не зчитано. Вона зчитується після входу адміністратора.';

  @override
  String get telemetryProfile_automatic => 'Автоматично';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Підходить до цієї прошивки: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Немає профілю для цієї прошивки';

  @override
  String get telemetryProfile_none => 'Немає';

  @override
  String get telemetryProfile_noneSubtitle => 'Звичайні підписи каналів';

  @override
  String get telemetryProfile_empty =>
      'Профілів підписів ще немає: Відкрити файл або Вставити JSON';

  @override
  String get telemetryProfile_importFile => 'Відкрити файл';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Не вдалося імпортувати: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Зберегти файл';

  @override
  String telemetryProfile_saved(String file) {
    return 'Збережено: $file';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Не вдалося зберегти: $error';
  }

  @override
  String get telemetryProfile_import => 'Вставити JSON';

  @override
  String get telemetryProfile_importHint =>
      'Вставте профіль підписів телеметрії (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return 'Імпортовано: $name';
  }

  @override
  String get telemetryProfile_export => 'Копіювати JSON';

  @override
  String telemetryProfile_exported(String name) {
    return '$name: скопійовано як JSON';
  }

  @override
  String get telemetryProfile_importedTag => 'Імпортований';

  @override
  String get telemetryProfile_remove => 'Видалити імпортований профіль';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (датчик передав $reported Вт)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Канал $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Батарея';

  @override
  String get telemetry_voltageLabel => 'Напруга';

  @override
  String get telemetry_mcuTemperatureLabel => 'Температура MCU';

  @override
  String get telemetry_temperatureLabel => 'Температура';

  @override
  String get telemetry_currentLabel => 'Поточний струм';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / $voltsВ';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '$voltsВ';
  }

  @override
  String telemetry_currentValue(String amps) {
    return '$ampsА';
  }

  @override
  String telemetry_temperatureValue(String celsius, String fahrenheit) {
    return '$celsius°C / $fahrenheit°F';
  }

  @override
  String get telemetry_digitalInputLabel => 'Цифровий вхід';

  @override
  String get telemetry_digitalOutputLabel => 'Цифровий вихід';

  @override
  String get telemetry_analogInputLabel => 'Аналоговий вхід';

  @override
  String get telemetry_analogOutputLabel => 'Аналоговий вихід';

  @override
  String get telemetry_genericLabel => 'Загальний датчик';

  @override
  String get telemetry_luminosityLabel => 'Освітленість';

  @override
  String get telemetry_presenceLabel => 'Присутність';

  @override
  String get telemetry_humidityLabel => 'Вологість';

  @override
  String get telemetry_accelerometerLabel => 'Акселерометр';

  @override
  String get telemetry_pressureLabel => 'Тиск';

  @override
  String get telemetry_altitudeLabel => 'Висота';

  @override
  String get telemetry_frequencyLabel => 'Частота';

  @override
  String get telemetry_percentageLabel => 'Відсоток';

  @override
  String get telemetry_concentrationLabel => 'Концентрація';

  @override
  String get telemetry_powerLabel => 'Потужність';

  @override
  String get telemetry_distanceLabel => 'Відстань';

  @override
  String get telemetry_energyLabel => 'Енергія';

  @override
  String get telemetry_directionLabel => 'Напрямок';

  @override
  String get telemetry_timeLabel => 'Час';

  @override
  String get telemetry_gyrometerLabel => 'Гірометр';

  @override
  String get telemetry_colourLabel => 'Колір';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Перемикач';

  @override
  String get telemetry_polylineLabel => 'Полілінія';

  @override
  String telemetry_altitudeValue(String meters) {
    return '$meters м';
  }

  @override
  String telemetry_frequencyValue(String hertz) {
    return '$hertz Гц';
  }

  @override
  String telemetry_pressureValue(String hpa) {
    return '$hpa гПа';
  }

  @override
  String telemetry_luminosityValue(String lux) {
    return '$lux лк';
  }

  @override
  String telemetry_powerValue(String watts) {
    return '$watts Вт';
  }

  @override
  String telemetry_distanceValue(String meters) {
    return '$meters м';
  }

  @override
  String telemetry_energyValue(String kilowattHours) {
    return '$kilowattHours кВт⋅год';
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
  String get telemetry_error => 'Не вдалося отримати дані';

  @override
  String get neighbors_receivedData => 'Дані сусідів отримано';

  @override
  String get neighbors_requestTimedOut => 'Час запиту сусідів вичерпано.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Помилка завантаження сусідів: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Ретранслятори-сусіди';

  @override
  String get neighbors_noData => 'Дані про сусідів недоступні.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Невідомий відкритий ключ $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Почуто: $time тому';
  }

  @override
  String get neighbors_tabList => 'Список';

  @override
  String get neighbors_tabMap => 'Карта';

  @override
  String get neighbors_discoverTooltip => 'Надіслати запит на виявлення';

  @override
  String get neighbors_discoverySent =>
      'Запит на виявлення надіслано ретранслятору.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Не вдалося виконати виявлення: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Стерти всіх сусідів';

  @override
  String get neighbors_eraseConfirm =>
      'Усіх сусідів буде видалено з ретранслятора. Вони з\'являться знову, коли буде почуто їхні оголошення.';

  @override
  String get neighbors_erased => 'Усіх сусідів стерто.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Не вдалося стерти сусідів: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return 'Отримано $fetched із $total';
  }

  @override
  String get neighbors_retryRemaining => 'Повторити для решти';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Жоден сусід не має геопозиції для показу на карті.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return 'Приховано сусідів без геопозиції: $count.';
  }

  @override
  String get channelPath_title => 'Шлях пакету';

  @override
  String get channelPath_viewMap => 'Показати карту';

  @override
  String get channelPath_otherObservedPaths => 'Інші спостережувані шляхи';

  @override
  String get channelPath_repeaterHops => 'Переходи через ретранслятори';

  @override
  String get channelPath_noHopDetails =>
      'Деталі відправки не надані для цього пакету.';

  @override
  String get channelPath_tooLongForRoute =>
      'Це повідомлення було задовгим, щоб радіо могло передати його шлях.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Завантаження розташування ретрансляторів з онлайн-карти...';

  @override
  String get channelPath_messageDetails => 'Деталі повідомлення';

  @override
  String get channelPath_senderLabel => 'Відправник';

  @override
  String get channelPath_timeLabel => 'Час';

  @override
  String get channelPath_repeatsLabel => 'Повторення';

  @override
  String channelPath_pathLabel(int index) {
    return 'Шлях $index';
  }

  @override
  String get channelPath_observedLabel => 'Спостережено';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Спостережуваний шлях $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Немає даних про геопозицію';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Невідомий';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Напряму';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 з $total переходів';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed з $total переходів';
  }

  @override
  String get channelPath_mapTitle => 'Карта шляху';

  @override
  String get channelPath_noRepeaterLocations =>
      'Позиції ретрансляторів недоступні для цього шляху.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Шлях $index (Основний)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Шлях';

  @override
  String get channelPath_observedPathHeader => 'Спостережуваний шлях';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Деталі переходів недоступні для цього пакету.';

  @override
  String get channelPath_unknownRepeater => 'Невідомий ретранслятор';

  @override
  String get community_title => 'Спільнота';

  @override
  String get community_create => 'Створити спільноту';

  @override
  String get community_createDesc =>
      'Створити нову спільноту та поділитись через QR-код.';

  @override
  String get community_join => 'Приєднатись';

  @override
  String get community_joinTitle => 'Приєднатись до спільноти';

  @override
  String community_joinConfirmation(String name) {
    return 'Ви бажаєте приєднатись до спільноти «$name»?';
  }

  @override
  String get community_scanQr => 'Сканувати QR спільноти';

  @override
  String get community_scanInstructions =>
      'Наведіть камеру на QR-код спільноти.';

  @override
  String get community_showQr => 'Показати QR-код';

  @override
  String get community_publicChannel => 'Публічна спільнота';

  @override
  String get community_hashtagChannel => 'Хештег спільноти';

  @override
  String get community_name => 'Назва спільноти';

  @override
  String get community_enterName => 'Введіть назву спільноти';

  @override
  String community_created(String name) {
    return 'Спільноту «$name» створено';
  }

  @override
  String community_joined(String name) {
    return 'Приєднався до спільноти «$name»';
  }

  @override
  String get community_qrTitle => 'Поділитись спільнотою';

  @override
  String community_qrInstructions(String name) {
    return 'Відскануйте цей QR-код, щоб приєднатись до $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Хештег-канали спільноти доступні лише членам спільноти';

  @override
  String get community_invalidQrCode => 'Недійсний QR-код спільноти';

  @override
  String get community_alreadyMember => 'Вже учасник';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Ви вже є учасником «$name».';
  }

  @override
  String get community_addPublicChannel => 'Додати публічний канал спільноти';

  @override
  String get community_addPublicChannelHint =>
      'Автоматично додати публічний канал для цієї спільноти';

  @override
  String get community_noCommunities => 'Поки не приєднано до жодної групи.';

  @override
  String get community_scanOrCreate =>
      'Відскануйте QR-код або створіть спільноту, щоб почати';

  @override
  String get community_manageCommunities => 'Керувати спільнотами';

  @override
  String get community_delete => 'Покинути спільноту';

  @override
  String community_deleteConfirm(String name) {
    return 'Покинути «$name»?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'каналів',
      many: 'каналів',
      few: 'канали',
      one: 'канал',
    );
    return 'Це також видалить $count $_temp0 та їх повідомлення.';
  }

  @override
  String community_deleted(String name) {
    return 'Спільноту «$name» покинуто';
  }

  @override
  String get community_regenerateSecret => 'Перегенерувати секретний ключ';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Перегенерувати секретний ключ для «$name»? Усі учасники матимуть відсканувати новий QR-код, щоб продовжити спілкування.';
  }

  @override
  String get community_regenerate => 'Перегенерувати';

  @override
  String community_secretRegenerated(String name) {
    return 'Секретний ключ для «$name» перегенеровано';
  }

  @override
  String get community_updateSecret => 'Оновити секретний ключ';

  @override
  String community_secretUpdated(String name) {
    return 'Секретний ключ для «$name» оновлено';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Відскануйте новий QR-код, щоб оновити секретний ключ для «$name»';
  }

  @override
  String get community_addHashtagChannel => 'Додати хештег спільноти';

  @override
  String get community_addHashtagChannelDesc =>
      'Додати хештег-канал для цієї спільноти';

  @override
  String get community_selectCommunity => 'Вибрати спільноту';

  @override
  String get community_regularHashtag => 'Звичайний хештег';

  @override
  String get community_regularHashtagDesc =>
      'Публічний хештег (будь-хто може приєднатись)';

  @override
  String get community_communityHashtag => 'Хештег спільноти';

  @override
  String get community_communityHashtagDesc =>
      'Ексклюзивно для членів спільноти';

  @override
  String community_forCommunity(String name) {
    return 'Для $name';
  }

  @override
  String get listFilter_tooltip => 'Фільтр та сортування';

  @override
  String get listFilter_sortBy => 'Сортувати за';

  @override
  String get listFilter_latestMessages => 'Останні повідомлення';

  @override
  String get listFilter_heardRecently => 'Нещодавно почуті';

  @override
  String get listFilter_az => 'А-Я';

  @override
  String get listFilter_filters => 'Фільтри';

  @override
  String get listFilter_all => 'Все';

  @override
  String get listFilter_favorites => 'Улюблені';

  @override
  String get listFilter_addToFavorites => 'Додати до улюблених';

  @override
  String get listFilter_removeFromFavorites => 'Видалити зі списку улюблених';

  @override
  String get listFilter_users => 'Користувачі';

  @override
  String get listFilter_repeaters => 'Ретранслятори';

  @override
  String get listFilter_roomServers => 'Сервери кімнат';

  @override
  String get listFilter_unreadOnly => 'Тільки непрочитані повідомлення';

  @override
  String get listFilter_newGroup => 'Нова група';

  @override
  String get pathTrace_you => 'Ви';

  @override
  String get pathTrace_failed => 'Відстеження шляху не вдалось.';

  @override
  String get pathTrace_notAvailable => 'Трасування шляху недоступне.';

  @override
  String get pathTrace_refreshTooltip => 'Оновити трасування шляху';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Один або декілька переходів не мають даних про геопозицію!';

  @override
  String get pathTrace_clearTooltip => 'Очистити шлях';

  @override
  String get losSelectStartEnd =>
      'Виберіть початковий і кінцевий вузли для LOS.';

  @override
  String losRunFailed(String error) {
    return 'Помилка перевірки прямої видимості: $error';
  }

  @override
  String get losClearAllPoints => 'Очистити всі пункти';

  @override
  String get losRunToViewElevationProfile =>
      'Запустіть LOS, щоб переглянути профіль висоти';

  @override
  String get losMenuTitle => 'Меню LOS';

  @override
  String get losMenuSubtitle =>
      'Торкніться вузлів або утримуйте карту, щоб отримати власні точки';

  @override
  String get losShowDisplayNodes => 'Показати вузли відображення';

  @override
  String get losCustomPoints => 'Користувальницькі точки';

  @override
  String losCustomPointLabel(int index) {
    return 'Власна точка $index';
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
  String get losRun => 'Запустіть LOS';

  @override
  String get losNoElevationData => 'Немає даних про висоту';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, чистий LOS, мінімальний зазор $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, заблоковано $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: перевірка...';

  @override
  String get losStatusNoData => 'LOS: немає даних';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total очищено, $blocked заблоковано, $unknown невідомо';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Дані про висоту недоступні для одного чи кількох зразків.';

  @override
  String get losErrorInvalidInput =>
      'Недійсні дані про точки/висоту для розрахунку LOS.';

  @override
  String get losRenameCustomPoint => 'Перейменувати власну точку';

  @override
  String get losPointName => 'Назва точки';

  @override
  String get losShowPanelTooltip => 'Показати панель LOS';

  @override
  String get losHidePanelTooltip => 'Приховати панель LOS';

  @override
  String get losElevationAttribution =>
      'Дані про висоту: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Радіогоризонт';

  @override
  String get losLegendLosBeam => 'Лінія прямої видимості';

  @override
  String get losLegendTerrain => 'Рельєф';

  @override
  String get losBlockedSpotsTitle => 'Заблоковані місця';

  @override
  String get losBlockedSpotsHint =>
      'Натисніть на заблоковане місце, щоб виділити його на карті.';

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
  String get losSelectedObstructionTitle => 'Вибраний об\'єкт перешкоди';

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
  String get losFrequencyLabel => 'Частота';

  @override
  String get losFrequencyInfoTooltip => 'Переглянути деталі розрахунку';

  @override
  String get losFrequencyDialogTitle => 'Розрахунок радіогоризонту';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Починаючи з k=$baselineK на $baselineFreq МГц, обчислення коригує k-фактор для поточного діапазону $frequencyMHz МГц, який визначає викривлену межу радіогоризонту.';
  }

  @override
  String get contacts_pathTrace => 'Трасування шляхів';

  @override
  String get contacts_ping => 'Пінгувати';

  @override
  String get contacts_repeaterPathTrace => 'Трасування шляху до ретранслятора';

  @override
  String get contacts_repeaterPing => 'Пінгувати ретранслятор';

  @override
  String get contacts_roomPathTrace => 'Трасування шляху до серверу кімнати';

  @override
  String get contacts_roomPing => 'Пінг сервера кімнати';

  @override
  String get contacts_chatTraceRoute => 'Трасування шляху';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Відстежити маршрут до $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Буфер обміну порожній';

  @override
  String get contacts_clipboardReadFailed =>
      'Не вдалося прочитати буфер обміну. Дозвольте доступ до буфера обміну в браузері й спробуйте ще раз.';

  @override
  String get contacts_invalidAdvertFormat => 'Недійсні контактні дані';

  @override
  String get contacts_contactImported => 'Контакт було імпортовано.';

  @override
  String get contacts_contactImportFailed => 'Контакт не вдалось імпортувати';

  @override
  String get discoveredContacts_export => 'Експортувати виявлені контакти';

  @override
  String get discoveredContacts_import => 'Імпортувати виявлені контакти';

  @override
  String discoveredContacts_exported(String path) {
    return 'Виявлені контакти експортовано до $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Не вдалося експортувати виявлені контакти: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Імпортовано $count виявлених контактів.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'У файлі імпорту не знайдено контактів.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Імпортовано: $imported, пропущено вже відомих: $skipped, нечитабельних записів: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Файл не є експортом виявлених контактів.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Файл імпорту завеликий (максимум $maxMb МБ).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Не вдалося імпортувати виявлені контакти: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero Hop оголошення';

  @override
  String get contacts_floodAdvert => 'Flood-оголошення';

  @override
  String get contacts_copyAdvertToClipboard => 'Копіювати оголошення';

  @override
  String get contacts_addContactFromClipboard => 'Додати контакт з буфера';

  @override
  String get contacts_scanQrCode => 'Сканувати QR-код';

  @override
  String get contacts_scanQrInstructions =>
      'Спрямуйте камеру на QR-код контакту MeshCore';

  @override
  String get contacts_qrFromGallery => 'Сканувати QR-код із галереї';

  @override
  String get contacts_noQrCodeFound =>
      'QR-код на вибраному зображенні не знайдено.';

  @override
  String get contacts_qrGalleryFailed => 'Не вдалося відкрити галерею.';

  @override
  String get contacts_ShareContact => 'Копіювати контакт у буфер обміну';

  @override
  String get contacts_ShareContactZeroHop =>
      'Поділитись контактом за оголошенням';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Відправлено контакт за оголошенням';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Не вдалось надіслати контакт.';

  @override
  String get contacts_contactAdvertCopied =>
      'Оголошення скопійовано до буфера обміну.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Копіювання оголошення в буфер обміну завершилось невдало';

  @override
  String get notification_activityTitle => 'Активність MeshCore';

  @override
  String get notification_lowBatteryTitle => 'Низький заряд батареї';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Заряд батареї $deviceName: $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'повідомлень',
      many: 'повідомлень',
      few: 'повідомлення',
      one: 'повідомлення',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'повідомлень каналу',
      many: 'повідомлень каналу',
      few: 'повідомлення каналу',
      one: 'повідомлення каналу',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'нових вузлів',
      many: 'нових вузлів',
      few: 'нові вузли',
      one: 'новий вузол',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Виявлено новий $contactType';
  }

  @override
  String get notification_receivedNewMessage => 'Отримано нове повідомлення';

  @override
  String get notification_sharedLocation => 'Поділився(-лась) розташуванням';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Поділився(-лась) розташуванням: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Відреагував(-ла) $emoji';
  }

  @override
  String get notification_sentGif => 'Надіслав(-ла) GIF';

  @override
  String get notification_sentImage => 'Надіслав(-ла) зображення';

  @override
  String get notification_actionReply => 'Відповісти';

  @override
  String get notification_actionMarkRead => 'Позначити як прочитане';

  @override
  String get notification_actionMuteChannel => 'Вимкнути сповіщення каналу';

  @override
  String get notification_replyHint => 'Повідомлення';

  @override
  String get notification_you => 'Ви';

  @override
  String get notification_replyFailedTitle => 'Відповідь не надіслано';

  @override
  String get notification_replyNotConnected =>
      'Немає з’єднання з радіо. Підключіться знову в MeshCore Open і надішліть відповідь ще раз.';

  @override
  String get notification_replyTooLong =>
      'Ваша відповідь задовга для надсилання з повідомлення. Надішліть її з MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Цей чат більше недоступний на підключеному радіо.';

  @override
  String get notification_replySendFailed =>
      'Можливо, вашу відповідь не було надіслано. Перевірте у MeshCore Open і спробуйте ще раз.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open не запущено. Відкрийте його та надішліть відповідь ще раз.';

  @override
  String get export_messagesTitle => 'Повідомлення';

  @override
  String get export_messagesDescription =>
      'Повідомлення в закладках, збережені як файл Markdown.';

  @override
  String get export_locationsTitle => 'Геопозиції контактів';

  @override
  String get export_locationsDescription =>
      'Контакти з відомою геопозицією, збережені як файл GPX для картографічних застосунків.';

  @override
  String get settings_exportBookmarks => 'Закладки';

  @override
  String get settings_exportBookmarksSuccess => 'Закладки експортовано.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Немає закладок для експорту.';

  @override
  String get settings_gpxExportRepeaters => 'Ретранслятори та кімнати';

  @override
  String get settings_gpxExportContacts => 'Користувачі / Компаньйони';

  @override
  String get settings_gpxExportAll => 'Усі контакти';

  @override
  String get settings_gpxExportSuccess => 'Успішно експортовано файл GPX.';

  @override
  String get settings_gpxExportNoContacts => 'Немає контактів для експорту.';

  @override
  String get settings_gpxExportError => 'Сталась помилка під час експорту.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Геопозиції ретрансляторів та серверів кімнат';

  @override
  String get settings_gpxExportChat => 'Геопозиції контактів';

  @override
  String get settings_gpxExportAllContacts => 'Усі місця контактів';

  @override
  String get settings_gpxExportShareText =>
      'Дані карти експортовані з meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'експорт даних карти meshcore-open у форматі GPX';

  @override
  String get snrIndicator_lastSeen => 'Останній раз бачили';

  @override
  String get snrIndicator_unknownRepeater => 'Невідомий ретранслятор';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Цього ретранслятора ще немає у ваших контактах. Його назва, розташування й параметри з\'являться, коли ваше радіо отримає його advert.';

  @override
  String get contactsSettings_title => 'Налаштування контактів';

  @override
  String get contactsSettings_autoAddTitle => 'Автоматичне додавання контактів';

  @override
  String get contactsSettings_autoAddDescription =>
      'Вперше почуті вузли цих типів додаються до контактів радіо. Інші можна додати пізніше на екрані «Виявлені контакти».';

  @override
  String get contactsSettings_otherTitle => 'Ліміти списку контактів';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Користувачі';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Ретранслятори';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Сервери кімнат';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Сенсори';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Перезаписувати найстаріші';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Коли список контактів радіо заповнений, замінюється найстаріший контакт, якого немає в улюблених.';

  @override
  String get contactsSettings_hopLimit => 'Ліміт переходів';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (лише напряму)',
      zero: 'Без ліміту',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'Радіо автоматично додає лише контакти, до яких менше переходів, ніж це значення. У списку «Виявлені контакти» й надалі зберігаються всі.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Обмежувати виявлені контакти';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Застосунок обмежує список «Виявлені контакти» до $limit записів. Коли ліміт досягнуто, старіші контакти видаляються. Вимкніть, щоб зняти обмеження.';
  }

  @override
  String get discoveredContacts_Title => 'Виявлені контакти';

  @override
  String get discoveredContacts_noMatching =>
      'Відповідних контактів не знайдено';

  @override
  String get discoveredContacts_searchHint => 'Знайти виявлені контакти';

  @override
  String get discoveredContacts_contactAdded => 'Контакт додано';

  @override
  String get discoveredContacts_addContact => 'Додати контакт';

  @override
  String get discoveredContacts_copyContact =>
      'Копіювати контакт у буфер обміну';

  @override
  String get discoveredContacts_deleteContact => 'Видалити контакт';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Видалити всі виявлені контакти';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Ви впевнені, що хочете видалити всі виявлені контакти?';

  @override
  String get discoveredContacts_scan => 'Сканувати найближчі вузли';

  @override
  String get discoveredContacts_scanTitle => 'Найближчі вузли';

  @override
  String get discoveredContacts_scanExplanation =>
      'Просить вузли в зоні прямого радіозв’язку відрекомендуватися. Відповідають ретранслятори та датчики. Сервери кімнат і компаньйони зазвичай не відповідають.';

  @override
  String get discoveredContacts_scanning => 'Сканування…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Знайдено $count вузла',
      many: 'Знайдено $count вузлів',
      few: 'Знайдено $count вузли',
      one: 'Знайдено $count вузол',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Жоден вузол не відповів. Ретранслятори обмежують частоту відповідей, спробуйте за хвилину.';

  @override
  String get discoveredContacts_scanAgain => 'Сканувати знову';

  @override
  String get discoveredContacts_scanFailed =>
      'Не вдалося надіслати запит сканування.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Сигнал $snr дБ · нас почули з $remoteSnr дБ';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Уже в контактах';

  @override
  String get discoveredContacts_scanNameLater =>
      'Ім’я з’явиться після наступного оголошення';

  @override
  String get chat_sendCooldown =>
      'Будь ласка, зачекайте трохи, перш ніж відправляти знову.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Перейти до найстарішого непрочитаного повідомлення';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'При відкритті чату з непрочитаними повідомленнями, прокрутіть до першого непрочитаного повідомлення, а не до останнього.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Автоматично отримувати налаштування ретранслятора';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Запитувати всі налаштування під час відкриття налаштувань ретранслятора. Кожне налаштування — окремий запит через LoRa, тому це повільно та використовує ефірний час. Коли вимкнено, натисніть «Оновити все» або оновіть окремі розділи.';

  @override
  String get appSettings_languageHu => 'Угорська';

  @override
  String get appSettings_languageJa => 'Японська';

  @override
  String get appSettings_languageKo => 'Корейська';

  @override
  String get radioStats_tooltip => 'Статистика радіо та мережі';

  @override
  String get radioStats_screenTitle => 'Статистика радіо';

  @override
  String get radioStats_sectionSignal => 'Сигнал';

  @override
  String get radioStats_sectionAirtime => 'Час в ефірі';

  @override
  String get radioStats_firmwareTooOld =>
      'Статистика радіо вимагає прошивки пристрою-компаньйона версії 1.11 або новішої.';

  @override
  String get radioStats_waiting => 'Очікування даних…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Рівень шуму: $noiseDbm дБм';
  }

  @override
  String get radioStats_stripWaiting => 'Отримано статистику радіо…';

  @override
  String get radioStats_settingsTile => 'Статистика радіо';

  @override
  String get translation_title => 'Переклад';

  @override
  String get imageMessages_enableTitle =>
      'Увімкнути повідомлення із зображеннями';

  @override
  String get imageMessages_enableSubtitle =>
      'Надсилайте зображення через мережу. Потрібно один раз завантажити модель зображень.';

  @override
  String get imageMessages_modelSectionTitle => 'Модель зображень';

  @override
  String get imageMessages_downloadModel => 'Завантажити';

  @override
  String get imageMessages_cancelDownload => 'Скасувати';

  @override
  String get imageMessages_removeModel => 'Видалити модель';

  @override
  String get imageMessages_modelReady => 'Готово';

  @override
  String get imageMessages_modelNotPublished =>
      'Ще не опубліковано — ця збірка не може її завантажити.';

  @override
  String get imageMessages_downloadFailed =>
      'Не вдалося завантажити модель зображень.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Обробляти зображення автоматично';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Відновлювати кожне зображення одразу після отримання. Щоразу на секунду використовує близько 2 ГБ пам\'яті; вимкніть, щоб відновлювати дотиком.';

  @override
  String get translation_enableTitle => 'Увімкнути переклад';

  @override
  String get translation_enableSubtitle =>
      'Перекладати отримані повідомлення та дозволяти попередній переклад перед відправкою.';

  @override
  String get translation_composerTitle => 'Перекладіть перед відправкою';

  @override
  String get translation_composerSubtitle =>
      'Контролює стан ікон перекладу, який використовується за замовчуванням.';

  @override
  String get translation_autoIncomingTitle =>
      'Автоматично перекладати повідомлення';

  @override
  String get translation_autoIncomingSubtitle =>
      'Автоматично перекладає повідомлення для сповіщень, а також для чатів і каналів.';

  @override
  String get translation_translateMessage => 'Перекласти повідомлення';

  @override
  String get translation_targetLanguage => 'Цільова мова';

  @override
  String get translation_useAppLanguage => 'Використовувати мову застосунку';

  @override
  String get translation_downloadedModelLabel => 'Завантажений шаблон';

  @override
  String get translation_presetModelLabel =>
      'Попередньо налаштована модель з Hugging Face';

  @override
  String get translation_manualUrlLabel =>
      'Посилання на веб-сторінку з інструкцією';

  @override
  String get translation_downloadModel => 'Завантажити модель';

  @override
  String get translation_downloading => 'Завантаження...';

  @override
  String get translation_working => 'Працюю...';

  @override
  String get translation_stop => 'Припинити';

  @override
  String get translation_mergingChunks =>
      'Об\'єднання завантажених фрагментів у кінцевий файл...';

  @override
  String get translation_downloadedModels => 'Завантажені моделі';

  @override
  String get translation_deleteModel => 'Видалити модель';

  @override
  String get translation_modelDownloaded => 'Модель перекладу завантажена.';

  @override
  String get translation_downloadStopped => 'Завантаження призупинено.';

  @override
  String translation_downloadFailed(String error) {
    return 'Не вдалось завантажити: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Спочатку введіть URL моделі.';

  @override
  String get scanner_linuxPairingShowPin => 'Показати PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Приховати PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'PIN‑код спарювання Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Введіть PIN для $deviceName (залиште порожнім, якщо його немає).';
  }

  @override
  String get translation_messageTranslation => 'Переклад повідомлення';

  @override
  String get translation_translateBeforeSending =>
      'Перекладіть перед відправкою';

  @override
  String get translation_composerEnabledHint =>
      'Повідомлення будуть перекладені перед відправленням.';

  @override
  String get translation_composerDisabledHint =>
      'Надсилайте повідомлення, використовуючи оригінальний текстовий формат.';

  @override
  String translation_translateTo(String language) {
    return 'Перекласти на $language';
  }

  @override
  String get translation_translationOptions => 'Варіанти перекладу';

  @override
  String get translation_systemLanguage => 'Мова системи';

  @override
  String get background_serviceTitle => 'MeshCore працює';

  @override
  String get background_serviceText => 'Підтримує з\'єднання з радіо';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Видалено $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Не вдалось видалити: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Не вдалось оновити канал: $error';
  }

  @override
  String get contact_typeChat => 'Чат';

  @override
  String get contact_typeRepeater => 'Ретранслятор';

  @override
  String get contact_typeRoom => 'Кімната';

  @override
  String get contact_typeSensor => 'Сенсор';

  @override
  String get contact_typeUnknown => 'Невідомо';

  @override
  String get map_zoomIn => 'Увійти в режим збільшення';

  @override
  String get map_zoomOut => 'Видалити зум';

  @override
  String get map_centerMap => 'Карта центру';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS підтверджено';

  @override
  String get pathTrace_legendInferred => 'Висновок щодо положення';

  @override
  String get pathMap_viewSingle => 'Один';

  @override
  String get pathMap_viewCombined => 'Об\'єднаний';

  @override
  String get pathMap_play => 'Відтворити';

  @override
  String get pathMap_pause => 'Призупинити';

  @override
  String get pathMap_replay => 'Повтор';

  @override
  String get pathMap_stepBack => 'Попередній перехід';

  @override
  String get pathMap_stepForward => 'Наступний перехід';

  @override
  String get pathMap_animationOn => 'Відобразити анімацію пакета';

  @override
  String get pathMap_animationOff => 'Приховати анімацію пакета';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Перехід $current з $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Зафіксовані маршрути: $count';
  }

  @override
  String get pathMap_primary => 'Основний';

  @override
  String pathMap_alternate(int index) {
    return 'Альт. $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count переходів',
      many: '$count переходів',
      few: '$count переходи',
      one: '1 перехід',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Об\'єднаний сегмент';

  @override
  String get pathMap_legendEstimated => 'Орієнтовний сегмент';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Використовується $count шляхами';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count переходів не мають геопозиції — показаний шлях є частковим',
      many: '$count переходів не мають геопозиції — показаний шлях є частковим',
      few: '$count переходи не мають геопозиції — показаний шлях є частковим',
      one: '1 перехід не має геопозиції — показаний шлях є частковим',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Показати все';

  @override
  String get pathMap_hidePath => 'Приховати шлях';

  @override
  String get pathMap_showPath => 'Показати шлях';

  @override
  String get pathMap_collapsePanel => 'Згорнути панель';

  @override
  String get pathMap_expandPanel => 'Розгорнути панель';

  @override
  String get pathMap_expandHopList => 'Розгорнути список ретрансляторів';

  @override
  String get pathMap_showMap => 'Показати карту';

  @override
  String get pathMap_noLocation => 'Без геопозиції';

  @override
  String get pathMap_followPacket => 'Прив\'язати вигляд до пакету';

  @override
  String get pathMap_unfollowPacket => 'Відв\'язати вигляд від пакету';

  @override
  String get imageSend_title => 'Надіслати зображення';

  @override
  String get imageSend_cropNote =>
      'Змінено розмір до 512 × 512 · пропорції не збережено';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Стиснуто приблизно до $bytes байтів. Модель на одержувачі відтворить зображення, тому деталі відрізнятимуться.';
  }

  @override
  String get imageSend_viewOriginal => 'Оригінал';

  @override
  String get imageSend_viewReconstruction => 'Що побачать одержувачі';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Цей пристрій не може показати відтворення.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'повторено $count разу',
      many: 'повторено $count разів',
      few: 'повторено $count рази',
      one: 'повторено $count раз',
      zero: 'не чути жодного ретранслятора',
    );
    return 'Пакет $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'повторено $count разу',
      many: 'повторено $count разів',
      few: 'повторено $count рази',
      one: 'повторено $count раз',
      zero: 'не чути жодного ретранслятора',
    );
    return 'Пакет відновлення: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Підготовка попереднього перегляду…';

  @override
  String get imageSend_tryAnother => 'Інший варіант';

  @override
  String get imageSend_versionsHint =>
      'Кожен варіант відновлюється трохи по-різному. Виберіть той, що найбільше схожий на ваше фото.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Варіант $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пакета',
      many: '$count пакетів',
      few: '$count пакети',
      one: '$count пакет',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Модель зображення ще не завантажена. Завантажте її в налаштуваннях, щоб надсилати зображення.';

  @override
  String get imageSend_originalSize => 'Оригінал';

  @override
  String get imageSend_onAirSize => 'В ефірі';

  @override
  String get imageSend_quality => 'Якість';

  @override
  String get imageSend_qualityStandard => 'Стандартна';

  @override
  String get imageSend_qualityHigh => 'Висока';

  @override
  String get imageSend_packetsLabel => 'Пакети';

  @override
  String get imageSend_airtimeLabel => 'Час в ефірі';

  @override
  String get imageSend_sizeLabel => 'Дані';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
      many: 'пакетів',
      few: 'пакети',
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
  String get imageSend_radioUnknownTitle => 'Налаштування радіо невідомі';

  @override
  String get imageSend_radioUnknownBody =>
      'Підключіться до пристрою, щоб можна було обчислити час в ефірі.';

  @override
  String get imageSend_longSendTitle => 'Тривала передача';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Це займе канал приблизно на $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood: кожен ретранслятор у діапазоні пересилає кожен пакет, тому канал залишається зайнятим довше, ніж зазначено тут.';

  @override
  String get imageSend_parityTitle => 'Додати пакет відновлення';

  @override
  String get imageSend_paritySubtitle =>
      'Один додатковий пакет. Групові повідомлення не підтверджуються, тому він дає одержувачу змогу відновити зображення, якщо один пакет загубиться.';

  @override
  String get imageSend_send => 'Надіслати';

  @override
  String get imageSend_cancel => 'Скасувати';

  @override
  String get imageSend_encodeFailed => 'Не вдалося закодувати це зображення.';

  @override
  String get imageSend_codecDownloading =>
      'Модель зображень ще завантажується.';

  @override
  String get imageSend_codecUnavailable =>
      'Надсилання зображень недоступне на цьому пристрої.';

  @override
  String get imageSend_codecDisabled =>
      'Повідомлення із зображеннями вимкнені в налаштуваннях.';

  @override
  String get imageSend_deviceUnsupported =>
      'Це радіо не може надсилати пакети зображень. Підключіть пристрій із прошивкою companion 13 або новішою.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Зображення передаються як групові дані, тому їх можна надсилати лише в канал, а не в особистому повідомленні.';

  @override
  String get imageSend_tooLarge =>
      'Це зображення кодується в більшу кількість пакетів, ніж дозволяє формат мережі.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
      many: 'пакетів',
      few: 'пакети',
      one: 'пакет',
    );
    return 'Зображення надіслано: $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Не вдалося надіслати зображення: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Надсилання зображення — пакет $sent з $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Вузол $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received з $total пакетів';
  }

  @override
  String get receivedImage_queued => 'Очікує декодування';

  @override
  String get receivedImage_tapToDecode => 'Торкніться, щоб декодувати';

  @override
  String get receivedImage_decoding => 'Відновлення… близько 1 с';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Зображення неповне — отримано $received з $total пакетів';
  }

  @override
  String get receivedImage_corrupt => 'Не вдалося відновити зображення';

  @override
  String get receivedImage_decoderMissing =>
      'Зображення отримано — декодування зображень вимкнено';

  @override
  String get receivedImage_evicted => 'Зображення більше не зберігається';

  @override
  String get receivedImage_retry => 'Спробувати ще раз';

  @override
  String get receivedImage_decodeAgain => 'Декодувати ще раз';

  @override
  String get receivedImage_openSettings => 'Налаштувати';

  @override
  String get receivedImage_tapToProcess => 'Торкніться, щоб обробити';

  @override
  String get receivedImage_save => 'Зберегти зображення';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Відтворено ШІ з $bytes байтів; дрібні деталі генеруються, а не передаються.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Відновлено ШІ';

  @override
  String get receivedImage_packetInfo => 'Інформація про пакет';

  @override
  String get receivedImage_parityRecovered =>
      'Один пакет відновлено з пакета відновлення.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Відтворено за $ms мс';
  }

  @override
  String get receivedImage_saveFailed => 'Не вдалося зберегти зображення';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'пакета',
      many: 'пакетів',
      few: 'пакети',
      one: 'пакет',
    );
    return '$bytes байтів · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds с';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes хв $seconds с';
  }

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Понад 158 байтів: надсилається не більше $count разів';
  }

  @override
  String get reviewMode_dialogTitle => 'Увійти в режим перевірки?';

  @override
  String get reviewMode_dialogBody =>
      'Режим перевірки підключається до імітованого радіо із прикладами контактів, каналів і повідомлень. Справжнє радіо не потрібне.';

  @override
  String get reviewMode_confirm => 'Увійти';

  @override
  String get reviewMode_cancel => 'Скасувати';

  @override
  String get reviewMode_banner => 'Режим перевірки — імітовані дані';

  @override
  String get reviewMode_sendTest => 'Тестове повідомлення';

  @override
  String get reviewMode_testSent => 'Незабаром надійде тестове повідомлення.';

  @override
  String get reviewMode_exit => 'Вийти';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Не вдалося запустити режим перевірки: $error';
  }

  @override
  String get channels_waitForSync =>
      'Канали ще завантажуються з радіо. Спробуйте після завершення синхронізації.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'Ім’я задовге (макс. $maxBytes байт).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: введіть значення';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Макс. кількість переходів для advert (Flood)';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Максимальна кількість переходів, які може пройти розісланий advert (0-64, за замовчуванням 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Макс. кількість переходів Flood без регіону';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Максимальна кількість переходів для Flood без області регіону (0-64, за замовчуванням 64). Низьке значення, наприклад 3, залишає трафік без регіону локальним.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Те саме, що Flood max';

  @override
  String get repeater_rxDelay => 'Затримка приймання';

  @override
  String get repeater_rxDelayHelper =>
      'Утримує Flood-пакети, почуті зі слабким сигналом, перед пересиланням, щоб шляхи з сильним сигналом ішли першими і надсилалося менше дублікатів (0-20, 0 вимикає).';

  @override
  String get repeater_cad => 'Виявлення активності каналу';

  @override
  String get repeater_cadHelper =>
      'Прослуховує активність перед передачею і чекає, поки канал зайнятий. Працює разом з пороговим значенням перешкод.';

  @override
  String get repeater_adcMultiplier => 'Калібрування напруги батареї';

  @override
  String get repeater_adcMultiplierHelper =>
      'Множник для вимірювання напруги батареї (0-10). 0 використовує значення плати за замовчуванням.';

  @override
  String get repeater_boardSupportNote =>
      'Не кожна плата це підтримує. Непідтримувані плати відхиляють зміну.';

  @override
  String get repeater_extraSf => 'Додаткові коефіцієнти розширення';

  @override
  String get repeater_extraSfHelper =>
      'До 3 додаткових коефіцієнтів розширення (SF) для одночасного прослуховування, через кому (наприклад 9,10). Залиште порожнім, щоб вимкнути.';

  @override
  String get repeater_lr2021Only =>
      'Лише для ретрансляторів з радіо LR2021. Інші ретранслятори не мають цього налаштування і відхиляють його.';

  @override
  String get losMapDetailTooltip => 'Деталізація карти';

  @override
  String get losUnitsTooltip => 'Одиниці';

  @override
  String get losDistance => 'Відстань';

  @override
  String get losClearance => 'Просвіт';

  @override
  String get losBlockedBy => 'Заблоковано';

  @override
  String get losObstruction => 'Перешкода';

  @override
  String losDistanceFromA(String distance) {
    return '$distance від A';
  }

  @override
  String get losWorstBadge => 'НАЙГІРША';

  @override
  String losBlockedAmount(String amount) {
    return 'Перекрито на $amount';
  }

  @override
  String get losFromA => 'Від A';

  @override
  String get losFromB => 'Від B';

  @override
  String get losElevation => 'Висота';

  @override
  String get losCenterOnMap => 'Центрувати на карті';

  @override
  String get losStatusClear => 'Чисто';

  @override
  String get losStatusMarginal => 'На межі';

  @override
  String get losStatusBlocked => 'Заблоковано';

  @override
  String get losStatusCheckingShort => 'Перевірка';

  @override
  String get losStatusNoResult => 'Немає результату';

  @override
  String get losSelectedPill => 'Вибрано';

  @override
  String get gif_tapToLoad => 'Торкніться, щоб завантажити GIF';

  @override
  String get gif_loadFailedRetry =>
      'Не вдається завантажити GIF\nТоркніться, щоб повторити';

  @override
  String get qr_cameraPermissionDenied =>
      'Доступ до камери заборонено.\nУвімкніть доступ до камери в налаштуваннях.';

  @override
  String get qr_cameraUnsupported =>
      'Камера не підтримується на цьому пристрої.';

  @override
  String get qr_cameraUnavailableTitle => 'Камера недоступна';

  @override
  String get qr_cameraUnavailableDesktop =>
      'Застосунок не може використовувати камеру у Windows і Linux. Натомість відскануйте QR-код із зображення.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Не вдалося запустити камеру.\n$details';
  }

  @override
  String get qr_flash => 'Спалах';

  @override
  String get qr_switchCamera => 'Перемкнути камеру';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Не вдалося завантажити модель зображень: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Приховати: маркер буде прихований, доки ви не покинете карту.';

  @override
  String get map_markerRemoveHint =>
      'Видалити: маркер залишатиметься прихованим, доки ви не відновите його в меню фільтра.';

  @override
  String get map_markerRemoved => 'Маркер видалено';

  @override
  String get map_restoreRemovedMarkers => 'Відновити видалені маркери';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return 'Видалено: $count';
  }

  @override
  String map_markersRestored(int count) {
    return 'Відновлено маркерів: $count';
  }

  @override
  String get map_setLocationConfirmTitle => 'Встановити як вашу геопозицію?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Ваш вузол оголошуватиме цю позицію:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Встановити позицію';

  @override
  String get map_locationSetSuccess => 'Позицію вузла оновлено';

  @override
  String get map_locationSetFailed =>
      'Пристрій не підтвердив нову позицію. Спробуйте ще раз.';

  @override
  String map_poiClusterTitle(int count) {
    return 'Маркерів тут: $count';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return 'Спільних маркерів: $count. Торкніться, щоб відкрити список.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Ви та маркерів: $count';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Спільний маркер: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Оновити геопозицію';

  @override
  String get map_locationUpdated => 'Геопозицію оновлено';

  @override
  String map_locationNotShared(String name) {
    return '$name відповів без геопозиції';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Немає відповіді від $name';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return 'Масштаб $zoom';
  }

  @override
  String mapCache_sizeBytes(String size) {
    return '$size Б';
  }

  @override
  String mapCache_sizeKilobytes(String size) {
    return '$size КБ';
  }

  @override
  String mapCache_sizeMegabytes(String size) {
    return '$size МБ';
  }

  @override
  String mapCache_sizeGigabytes(String size) {
    return '$size ГБ';
  }

  @override
  String mapCache_downloadCancelled(int count) {
    return 'Завантаження скасовано. Кешовано тайлів: $count.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Область завелика';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Для цієї області потрібно тайлів: $count, що перевищує ліміт $max. Виберіть меншу область або зменште максимальний масштаб.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Це видалить усі повідомлення цього чату з цього пристрою. Дію не можна скасувати.';

  @override
  String get channels_clearChatConfirm =>
      'Це видалить усі повідомлення цього каналу з цього пристрою, включно з отриманими зображеннями. Дію не можна скасувати.';

  @override
  String get channels_timeNow => 'зараз';

  @override
  String channels_timeMinutes(int minutes) {
    return '$minutesхв';
  }

  @override
  String channels_timeHours(int hours) {
    return '$hoursгод';
  }

  @override
  String channels_timeDays(int days) {
    return '$daysд';
  }

  @override
  String channels_indexChip(int index) {
    return 'КАН $index';
  }

  @override
  String get reaction_unknownSender => 'Невідомо';

  @override
  String get pathMap_noSelfGpsFix => 'Локальний вузол не має GPS-фіксації';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Не вдалося надіслати трасування шляху: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Для даних про висоти потрібне підключення до інтернету';

  @override
  String get losResultStale => 'Застаріло: висоту антени змінено';

  @override
  String losSnrValue(String snr) {
    return '$snr дБ';
  }

  @override
  String losFrequencyValue(String frequency) {
    return '$frequency МГц';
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
  String get units_km => 'км';

  @override
  String get units_mi => 'миль';

  @override
  String get units_m => 'м';

  @override
  String get units_ft => 'фт';

  @override
  String get telemetry_loading => 'Завантаження телеметрії…';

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
    return '$feet фт';
  }

  @override
  String telemetry_distanceValueFeet(String feet) {
    return '$feet фт';
  }

  @override
  String get settings_notConnectedError =>
      'Немає підключення до радіо. Підключіться й спробуйте ще раз.';

  @override
  String get settings_requiresConnection =>
      'Підключіться до радіо, щоб скористатися цим';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Недопустима потужність TX (від $min до $max дБм)';
  }

  @override
  String get settings_contactSettingsSaved => 'Налаштування контакту збережено';

  @override
  String get settings_locationClearHelper =>
      'Залиште обидва поля порожніми, щоб видалити вашу геопозицію.';

  @override
  String get settings_locationCleared => 'Геопозицію видалено';

  @override
  String get settings_regionFetchDiscovering => 'Пошук ближніх ретрансляторів…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Опитування ретранслятора $current з $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Ретранслятори поки невідомі. Додайте ретранслятор до контактів або дочекайтеся його оголошення, а потім спробуйте ще раз.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Ближні ретранслятори не відповіли. Підійдіть ближче до ретранслятора й спробуйте ще раз.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Маршрутизація';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Скинути налаштування маршрутизації до типових';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Відновити налаштування маршрутизації в цьому розділі до значень за замовчуванням';

  @override
  String get appSettings_routingResetToDefault =>
      'Налаштування маршрутизації скинуто до типових';

  @override
  String get appSettings_imageMessagesSection => 'Повідомлення із зображеннями';

  @override
  String get appSettings_showApiKey => 'Показати API-ключ';

  @override
  String get appSettings_hideApiKey => 'Приховати API-ключ';

  @override
  String get translation_defaultModelName => 'Модель';

  @override
  String translation_downloadProgressBytes(String fileName, String current) {
    return '$fileName: $current МБ';
  }

  @override
  String translation_downloadProgressTotal(
    String fileName,
    String current,
    String total,
    String percent,
  ) {
    return '$fileName: $current / $total МБ ($percent%)';
  }

  @override
  String translation_downloadedModelDetails(String size, String source) {
    return '$size МБ • $source';
  }

  @override
  String get repeater_radioDisconnected => 'Радіо відключено';

  @override
  String get repeater_radioDisconnectedHint =>
      'Підключіться до радіо повторно, щоб надсилати команди, оновлювати дані або зберігати зміни.';

  @override
  String get repeater_cliSend => 'Надіслати команду';

  @override
  String get repeater_cliCopyTranscript => 'Копіювати журнал';

  @override
  String get repeater_cliShareTranscript => 'Поділитися журналом';

  @override
  String get repeater_cliTranscriptCopied => 'Журнал скопійовано';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Очистити історію команд? Дію не можна скасувати.';

  @override
  String get repeater_cliSearchCommands => 'Пошук команд';

  @override
  String get repeater_cliNoMatchingCommands => 'Немає відповідних команд';

  @override
  String get debugLog_clearConfirm =>
      'Очистити всі записи журналу? Дію не можна скасувати.';

  @override
  String get repeater_unsavedChangesTitle => 'Незбережені зміни';

  @override
  String get repeater_unsavedChangesMessage =>
      'У вас є зміни, не збережені в ретрансляторі.';

  @override
  String get repeater_discardChanges => 'Відхилити';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: команду надіслано. Ретранслятор не відповідає на цю команду.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: значення $value недопустиме';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'Приватний ключ має містити рівно $length шістнадцяткових символів';
  }

  @override
  String get contacts_advertFailed => 'Не вдалося надіслати оголошення';

  @override
  String get contacts_manageGroups => 'Керування групами';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Префікс ключа $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Підключено до';

  @override
  String get usbChooseSerialPort => 'Виберіть послідовний порт';

  @override
  String neighbors_durationSeconds(String seconds) {
    return '$secondsс';
  }

  @override
  String neighbors_durationMinutes(int minutes, String seconds) {
    return '$minutesхв $secondsс';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hoursгод $minutesхв';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '$daysд $hoursг';
  }

  @override
  String get networkMap_settingsSection => 'Карта мережі';

  @override
  String get networkMap_uploadTitle => 'Ділитися тим, що чує мій радіомодуль';

  @override
  String get networkMap_uploadExplanation =>
      'Коли це ввімкнено і радіомодуль підключено, застосунок надсилає на карту мережі MeshCore Open короткий підсумок пакетів, які чує ваш радіомодуль, щоб усі могли бачити, які ретранслятори існують і як вони пов\'язані. Надсилаються тип, маршрут, кількість хопів, рівень сигналу та розмір кожного пакета, а також назви ретрансляторів і їхнє приблизне розташування з їхніх власних оголошень. Ніколи не надсилаються текст повідомлень, хто з ким спілкується, назви каналів, ваші контакти та ваше точне розташування: координати округлюються приблизно до 2 км, а застосунок щодня отримує новий випадковий ID.';

  @override
  String get networkMap_whatWeCollect => 'Що ми збираємо';

  @override
  String get networkMap_promptTitle => 'Допомогти побудувати карту мережі?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open може ділитися тим, що чує ваш радіомодуль, з публічною картою мережі на map.meshcoreopen.org, щоб усі могли бачити, які ретранслятори існують і як вони пов\'язані.\n\nНіколи не надсилаються текст повідомлень, хто з ким спілкується, назви каналів, ваші контакти та ваше точне розташування. Координати округлюються приблизно до 2 км.';

  @override
  String get networkMap_promptSettingsHint =>
      'Це можна змінити будь-коли: Налаштування → Налаштування застосунку → Карта мережі.';

  @override
  String get networkMap_promptAccept => 'Ділитися';

  @override
  String get networkMap_promptDecline => 'Ні, дякую';

  @override
  String get networkMap_statusOff => 'Вимкнено. Нічого не надсилається.';

  @override
  String get networkMap_statusWaiting =>
      'Ввімкнено. Очікування підключення радіомодуля.';

  @override
  String get networkMap_statusNothingSent =>
      'Ввімкнено. Поки що нічого не надіслано.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Останнє надсилання: $time. Пакетів сьогодні: $count.';
  }

  @override
  String get networkMap_sourceLocal => 'Локальна';

  @override
  String get networkMap_sourceOnline => 'Онлайн';

  @override
  String get networkMap_sourceBoth => 'Обидві';

  @override
  String get networkMap_sourceLocalHint => 'Вузли, які почуло ваше радіо';

  @override
  String get networkMap_sourceOnlineHint =>
      'Ретранслятори з онлайн-карти мережі';

  @override
  String get networkMap_sourceBothHint =>
      'Вузли вашого радіо плюс онлайн-карта мережі';

  @override
  String get networkMap_zoomInHint =>
      'Наблизьте, щоб побачити онлайн-карту мережі';

  @override
  String get networkMap_loadFailed =>
      'Не вдалося завантажити онлайн-карту мережі';

  @override
  String get networkMap_inYourContacts => 'У ваших контактах';

  @override
  String get networkMap_status => 'Статус';

  @override
  String get networkMap_statusActive => 'Активний за останню годину';

  @override
  String get networkMap_statusRecent => 'Чутно за останню добу';

  @override
  String get networkMap_statusStale => 'Давно не чутно';

  @override
  String get networkMap_confirmed => 'Підтверджено';

  @override
  String get networkMap_singleSource => 'Одне джерело, ще не підтверджено';

  @override
  String get networkMap_reports => 'Звіти';

  @override
  String get networkMap_locationEstimated =>
      'Приблизне розташування, оцінене за тими, хто його чув';

  @override
  String get networkMap_locationAdvertised =>
      'Приблизне розташування, з власного оголошення';

  @override
  String get networkMap_heardByRadio => 'Чує ваш радіомодуль';

  @override
  String get networkMap_inYourArea => 'У вашому районі';

  @override
  String get networkMap_farAway => 'Далеко. Керування недоступне.';

  @override
  String get networkMap_addToContacts => 'Додати до контактів';

  @override
  String get networkMap_manage => 'Керувати';

  @override
  String get networkMap_addedToContacts => 'Додано до контактів';

  @override
  String get networkMap_addFailed => 'Не вдалося додати до контактів';

  @override
  String get networkMap_unnamed => 'Ретранслятор без назви';

  @override
  String get holidayGreeting_halloween =>
      'З Гелловіном|З Хелловіном|З Геловіном|Щасливого Гелловіну|Щасливого Хелловіну|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'З Днем подяки|З Днём подяки|Щасливого Дня подяки|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'З Різдвом|З Різдвом Христовим|Веселого Різдва|Щасливого Різдва|Веселих свят|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'З Новим роком|З наступаючим Новим роком|Щасливого Нового року|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Завантажити старіші повідомлення';

  @override
  String get messageFilter_title => 'Фільтр повідомлень';

  @override
  String get messageFilter_settingsSubtitle =>
      'Приховує спам і повідомлення, що повторюються';

  @override
  String get messageFilter_enabled => 'Фільтрувати повідомлення';

  @override
  String get messageFilter_filteringSection => 'Фільтрація';

  @override
  String get messageFilter_enabledSubtitle =>
      'Діє в усіх каналах, якщо не вимкнено в меню каналу';

  @override
  String get messageFilter_info =>
      'Приховує спам і повідомлення, що повторюються, у каналах. Працює лише в застосунку й не впливає на ваш пристрій-компаньйон.';

  @override
  String get messageFilter_displayTitle => 'Відфільтровані повідомлення';

  @override
  String get messageFilter_displayHide => 'Приховати повністю';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Приховувати відфільтровані повідомлення замість показу замінника';

  @override
  String get messageFilter_rulesSection => 'Ваші правила';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Правила ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Правила';

  @override
  String get messageFilter_rulesHint =>
      'Приховувати повідомлення за словом, фразою або ім’ям відправника';

  @override
  String get messageFilter_rulesEmptyTitle => 'Правил ще немає';

  @override
  String get messageFilter_rulesEmpty =>
      'Додайте слово, фразу або ім’я відправника, щоб приховувати повідомлення, які їм відповідають';

  @override
  String get messageFilter_addRule => 'Додати правило';

  @override
  String get messageFilter_editRule => 'Змінити правило';

  @override
  String get messageFilter_rulePattern => 'Слово, фраза або ім’я';

  @override
  String get messageFilter_rulePatternHint => 'напр. meshos';

  @override
  String get messageFilter_ruleWhere => 'Де шукати';

  @override
  String get messageFilter_ruleFieldText => 'Текст повідомлення';

  @override
  String get messageFilter_ruleFieldSender => 'Ім’я відправника';

  @override
  String get messageFilter_ruleFieldBoth => 'Обидва';

  @override
  String get messageFilter_ruleMatch => 'Збіг';

  @override
  String get messageFilter_ruleMatchContains => 'Містить';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Ціле слово';

  @override
  String get messageFilter_ruleMatchExact => 'Точно';

  @override
  String get messageFilter_ruleDeleted => 'Правило видалено';

  @override
  String get messageFilter_ruleSaved => 'Правило збережено';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count правила видалено',
      many: '$count правил видалено',
      few: '$count правила видалено',
      one: '$count правило видалено',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Видалити правила?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count правила з фільтра повідомлень?',
      many: 'Видалити $count правил з фільтра повідомлень?',
      few: 'Видалити $count правила з фільтра повідомлень?',
      one: 'Видалити $count правило з фільтра повідомлень?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count правила увімкнено',
      many: '$count правил увімкнено',
      few: '$count правила увімкнено',
      one: '$count правило увімкнено',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count правила вимкнено',
      many: '$count правил вимкнено',
      few: '$count правила вимкнено',
      one: '$count правило вимкнено',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Пошук правил';

  @override
  String get messageFilter_rulesNoResults => 'Відповідних правил немає';

  @override
  String get messageFilter_selectRules => 'Вибрати правила';

  @override
  String get messageFilter_turnOn => 'Увімкнути';

  @override
  String get messageFilter_turnOff => 'Вимкнути';

  @override
  String get messageFilter_automaticSection => 'Автоматично';

  @override
  String get messageFilter_duplicates => 'Повідомлення, що повторюються';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Надіслане повторно однією людиною або 3 і більше людьми';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Скільки відправлень вважати повтором: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'Одна людина, кожне відправлення протягом 10 хвилин після попереднього';

  @override
  String get messageFilter_repeatedCharacters => 'Повторювані символи';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Довгі послідовності одного символа, наприклад «aaaaaaaaaaaaaaaaaaaa»';

  @override
  String get messageFilter_futureTimestamps => 'Повідомлення з майбутнього';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Надіслані з часом більш ніж на 5 хвилин уперед. Приховує також людей, у радіо яких неправильний годинник.';

  @override
  String get messageFilter_learning => 'Навчання на скаргах на спам';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Позначено як спам: $spam, як не спам: $notSpam';
  }

  @override
  String get messageFilter_resetLearning => 'Скинути навчання';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Забути все, чого фільтр навчився з повідомлень, позначених як спам, і недавніх повідомлень';

  @override
  String get messageFilter_resetLearningNothing =>
      'Фільтр ще нічого не навчився';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Забути все, чого навчився фільтр? Ваші правила буде збережено.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Відфільтровані повідомлення ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Список до 200 нещодавно відфільтрованих повідомлень з усіх каналів';

  @override
  String get messageFilter_filteredMessagesEmpty =>
      'Немає відфільтрованих повідомлень';

  @override
  String get messageFilter_ghostSingle =>
      'Приховане повідомлення · Торкніться, щоб переглянути';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count прихованого повідомлення · Торкніться, щоб переглянути',
      many: '$count прихованих повідомлень · Торкніться, щоб переглянути',
      few: '$count приховані повідомлення · Торкніться, щоб переглянути',
      one: '$count приховане повідомлення · Торкніться, щоб переглянути',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Показано приховане повідомлення · Торкніться, щоб приховати';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Показано $count прихованого повідомлення · Торкніться, щоб приховати',
      many:
          'Показано $count прихованих повідомлень · Торкніться, щоб приховати',
      few: 'Показано $count приховані повідомлення · Торкніться, щоб приховати',
      one: 'Показано $count приховане повідомлення · Торкніться, щоб приховати',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Відфільтровано: збігається з «$pattern»';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Відфільтровано: відправник «$pattern»';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Відфільтровано: повторювані символи';

  @override
  String get messageFilter_reasonDuplicate =>
      'Відфільтровано: повідомлення повторюється';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Відфільтровано: те саме повідомлення від кількох відправників';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Відфільтровано: час надсилання в майбутньому';

  @override
  String get messageFilter_reasonLearned =>
      'Відфільтровано: схоже на повідомлення, які ви позначили як спам';

  @override
  String get messageFilter_reasonManual =>
      'Відфільтровано: ви позначили це як спам';

  @override
  String get messageFilter_notSpam => 'Не спам';

  @override
  String get messageFilter_hideAgain => 'Приховати';

  @override
  String get messageFilter_markSpam => 'Позначити як спам';

  @override
  String get messageFilter_markedSpam => 'Позначено як спам';

  @override
  String get messageFilter_markedNotSpam => 'Позначено як не спам';

  @override
  String get messageFilter_filterSender => 'Фільтрувати цього відправника';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Приховати всі повідомлення від «$name»?';
  }

  @override
  String get messageFilter_filterLikeThis =>
      'Фільтрувати повідомлення, схожі на це…';

  @override
  String get messageFilter_channelToggle =>
      'Фільтрувати повідомлення в цьому каналі';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Приховано вашим фільтром повідомлень';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Офлайн · $name';
  }

  @override
  String get appBar_offline => 'Офлайн';

  @override
  String get appBar_reconnecting => 'Перепідключення…';

  @override
  String get connectSheet_title => 'Підключити радіо';

  @override
  String connectSheet_reconnect(String name) {
    return 'Перепідключитися до $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Вибрати радіо';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB або TCP';

  @override
  String get connectSheet_stopReconnecting => 'Зупинити перепідключення';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Не вдалося зв\'язатися з $name. Переконайтеся, що воно увімкнене й поруч.';
  }

  @override
  String get chat_composerOffline =>
      'Підключіться до радіо, щоб надсилати повідомлення';

  @override
  String get modelDownload_notDownloaded => 'Не завантажено';

  @override
  String get modelDownload_downloading => 'Завантаження';

  @override
  String get modelDownload_active => 'Активна';

  @override
  String get modelDownload_failed => 'Не вдалося завантажити';

  @override
  String get modelDownload_incomplete => 'Неповна';

  @override
  String get modelDownload_verifying => 'Перевірка завантаження';

  @override
  String get modelDownload_useModel => 'Використовувати цю модель';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Не вдалося видалити модель: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Стиснення';

  @override
  String chatCompression_label(String mode) {
    return 'Стиснення: $mode';
  }

  @override
  String get chatCompression_off => 'Вимк.';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Кир→Лат';

  @override
  String get chatCompression_sheetSubtitle =>
      'Діє для повідомлень, які ви надсилаєте в цьому чаті. Зберігається на цьому телефоні.';

  @override
  String get chatCompression_offDescription =>
      'Без стиснення. Текст надсилається точно так, як набрано. Його прочитає будь-який застосунок. Байти не економляться.';

  @override
  String get chatCompression_smazDescription =>
      'Стиснення без втрат для коротких текстів. Застосунок отримувача має підтримувати SMAZ, інакше інші застосунки покажуть нечитабельний текст на кшталт «s:…». Застосовується, лише коли повідомлення стає коротшим, тому стискаються не всі повідомлення.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Стиснення з втратами. Частина кириличних літер замінюється схожими латинськими (А→A, З→3), щоб заощадити байти. Читається в будь-якому застосунку без декодування, але точні символи змінюються, зокрема у ваших надісланих повідомленнях тут. Це може вплинути на копіювання, пошук і технічний текст. Результат залежить від вибраного профілю.';

  @override
  String get chatCompression_profile => 'Профіль кир→лат';

  @override
  String get chatCompression_noStorageId =>
      'Не можна змінити стиснення, доки цей канал не синхронізовано з радіо.';

  @override
  String get chatCompression_saveFailed =>
      'Не вдалося зберегти налаштування стиснення. Показано збережене налаштування.';

  @override
  String get messageMeta_smazCompressed => 'Стиснуто SMAZ';

  @override
  String get addContact_title => 'Додати контакт';

  @override
  String get addContact_infoBanner =>
      'Якщо ви знаєте відкритий ключ потрібного абонента, можна додати його вручну, не чекаючи на його оголошення (advert).';

  @override
  String get addContact_contactType => 'Тип контакту';

  @override
  String get addContact_name => 'Ім\'я';

  @override
  String get addContact_nameRequired => 'Введіть ім\'я';

  @override
  String get addContact_publicKeyHex => 'Відкритий ключ (hex)';

  @override
  String get addContact_publicKeyRequired => 'Введіть відкритий ключ';

  @override
  String get addContact_publicKeyInvalid =>
      'Відкритий ключ має містити 64 hex-символи (32 байти)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Відкритий ключ підставлено. Виберіть тип контакту, введіть ім\'я та натисніть «Зберегти».';

  @override
  String get addContact_fromDiscovered => 'Додати з виявлених контактів';

  @override
  String get addContact_saveFailed => 'Не вдалося додати контакт.';

  @override
  String get coordinateMap_title => 'Місцезнаходження';

  @override
  String get coordinate_copyLocation => 'Копіювати місцезнаходження';

  @override
  String get coordinate_openInMaps => 'Відкрити на карті';

  @override
  String get coordinate_copied => 'Місцезнаходження скопійовано';

  @override
  String get chess_menuGames => 'Шахові партії';

  @override
  String chess_menuGamesCount(int count) {
    return 'Шахові партії ($count)';
  }

  @override
  String get chess_sheetTitle => 'Шахи';

  @override
  String get chess_sectionNewGame => 'Нова партія';

  @override
  String get chess_sectionYourGames => 'Ваші партії';

  @override
  String get chess_sectionInvites => 'Відкриті запрошення';

  @override
  String get chess_sectionLive => 'Тривають зараз';

  @override
  String get chess_sectionFinished => 'Завершені';

  @override
  String get chess_newChallenge => 'Кинути виклик';

  @override
  String get chess_newChallengeSubtitle =>
      'Оберіть того, кого нещодавно чутно в цьому каналі';

  @override
  String get chess_newOpenInvite => 'Опублікувати відкрите запрошення';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Прийняти виклик може будь-хто в цьому каналі';

  @override
  String get chess_emptyTitle => 'Партій поки немає';

  @override
  String get chess_emptySubtitle =>
      'Киньте комусь виклик або опублікуйте відкрите запрошення. Спостерігати може будь-хто в каналі.';

  @override
  String chess_vs(String white, String black) {
    return '$white проти $black';
  }

  @override
  String get chess_unknownPlayer => 'Невідомий';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter кидає виклик: $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Ваше відкрите запрошення';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Ви кинули виклик: $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Партія з $name';
  }

  @override
  String get chess_rowStarting => 'Очікування початку партії';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Хід $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name шукає партнера для гри';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name кидає вам виклик';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Час на хід: $deadline';
  }

  @override
  String get chess_accept => 'Прийняти';

  @override
  String get chess_decline => 'Відхилити';

  @override
  String get chess_remove => 'Видалити';

  @override
  String get chess_cancelInvite => 'Скасувати запрошення';

  @override
  String get chess_cancelInviteTitle => 'Скасувати це запрошення?';

  @override
  String get chess_sendFailed =>
      'Не вдалося надіслати. Перевірте підключення до радіо.';

  @override
  String chess_challengeSent(String name) {
    return 'Виклик надіслано: $name';
  }

  @override
  String get chess_inviteSent => 'Відкрите запрошення опубліковано';

  @override
  String get chess_pickOpponent => 'Недавно в цьому каналі ніхто не писав.';

  @override
  String get chess_noRecentSenders => 'Кому кинути виклик';

  @override
  String get chess_deadlineLabel => 'Час на хід';

  @override
  String get chess_deadlineNone => 'Без обмеження';

  @override
  String get chess_deadline15m => '15 хвилин';

  @override
  String get chess_deadline1h => '1 година';

  @override
  String get chess_deadline6h => '6 годин';

  @override
  String get chess_deadline1d => '1 день';

  @override
  String get chess_deadline3d => '3 дні';

  @override
  String get chess_colourLabel => 'Ваш колір';

  @override
  String get chess_colourRandom => 'Випадково';

  @override
  String get chess_colourWhite => 'Білі';

  @override
  String get chess_colourBlack => 'Чорні';

  @override
  String get chess_sendChallenge => 'Надіслати виклик';

  @override
  String get chess_postInvite => 'Опублікувати';

  @override
  String get chess_gameGone => 'Ця партія більше недоступна.';

  @override
  String chess_playerYou(String name) {
    return '$name (ви)';
  }

  @override
  String get chess_toMoveChip => 'Хід';

  @override
  String get chess_statusYourMove => 'Ваш хід';

  @override
  String chess_statusWaiting(String name) {
    return 'Очікування: $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Хід: $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Залишилось на цей хід: $time';
  }

  @override
  String get chess_statusOverdue => 'Час на цей хід вичерпано';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name пропонує нічию';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Дошка з’явиться після наступного ходу.';

  @override
  String get chess_statusUnverified =>
      'Учасників ще не підтверджено. Запросіть оновлення, щоб перевірити їх.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Гравців не підтверджено: цей телефон не чув запрошення.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Ваш хід міг не піти. Натисніть «Запросити оновлення», щоб надіслати його знову.';

  @override
  String get chess_actionResign => 'Здатися';

  @override
  String get chess_actionOfferDraw => 'Запропонувати нічию';

  @override
  String get chess_actionAcceptDraw => 'Прийняти нічию';

  @override
  String get chess_actionClaimTimeout => 'Вимагати перемогу за часом';

  @override
  String get chess_actionNudge => 'Запросити оновлення';

  @override
  String get chess_actionNudgeTooltip =>
      'Попросити гравців повторно надіслати останній хід';

  @override
  String get chess_resignConfirmTitle => 'Здатися в цій партії?';

  @override
  String get chess_resignConfirmBody => 'Переможе ваш суперник.';

  @override
  String get chess_movesTitle => 'Ходи';

  @override
  String get chess_noMovesYet => 'Ходів поки немає';

  @override
  String get chess_movesMissed => '(пропущено)';

  @override
  String get chess_promoteTitle => 'Перетворення на';

  @override
  String get chess_pieceQueen => 'Ферзь';

  @override
  String get chess_pieceRook => 'Тура';

  @override
  String get chess_pieceBishop => 'Слон';

  @override
  String get chess_pieceKnight => 'Кінь';

  @override
  String get chess_pieceKing => 'Король';

  @override
  String get chess_piecePawn => 'Пішак';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, білі';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, чорні';
  }

  @override
  String get chess_resultDraw => 'Нічия';

  @override
  String chess_resultWon(String name) {
    return 'Перемога: $name';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Мат';

  @override
  String get chess_endResignation => 'Здача';

  @override
  String get chess_endTimeout => 'За часом';

  @override
  String get chess_endDrawAgreed => 'Нічия за згодою';

  @override
  String get chess_endStalemate => 'Пат';

  @override
  String get chess_endInsufficient => 'Недостатньо матеріалу для мату';

  @override
  String get chess_endFiftyMoves => 'Правило 50 ходів';

  @override
  String get chess_endRepetition => 'Повторення позиції';

  @override
  String get chess_endCancelled => 'Запрошення скасовано';

  @override
  String get chess_endDeclined => 'Виклик відхилено';

  @override
  String get chess_endExpired => 'Запрошення закінчилося';

  @override
  String get chess_endTaken => 'Інший гравець прийняв раніше';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours год $minutes хв';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days д $hours год';
  }

  @override
  String get chess_notificationSender => 'Шахи';

  @override
  String chess_notifyChallenge(String name) {
    return '$name кидає вам виклик';
  }

  @override
  String chess_notifyAccepted(String name) {
    return 'Вашу партію прийнято: $name';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return 'Вашу партію прийнято: $name. Ви граєте білими, ваш хід.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name відхиляє ваш виклик';
  }

  @override
  String get chess_notifyTaken => 'Інший гравець прийняв цю партію раніше';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Ваша партія почалася. Ви граєте білими, ваш хід.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name: $move. Ваш хід.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Ваша партія з $name завершена';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name здався. Ви перемогли.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name пропонує нічию';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name приймає нічию';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name вимагає перемогу за часом';
  }

  @override
  String get messageUrlImageLoadFailed => 'Не вдалося завантажити зображення';

  @override
  String get repeater_accessRegionsTitle => 'Доступ і регіони';

  @override
  String get repeater_aclAdd => 'Додати компаньйона';

  @override
  String get repeater_aclAddAction => 'Додати компаньйона';

  @override
  String get repeater_aclEmpty => 'У ACL немає компаньйонів';

  @override
  String get repeater_aclInvalidPubkey =>
      'Введіть публічний ключ повністю (64 hex-символи)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'Не вдалося завантажити ACL: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Натисніть «Оновити», щоб завантажити ACL із ретранслятора';

  @override
  String get repeater_aclManualAdd => 'Додати';

  @override
  String get repeater_aclManualEntry => 'Публічний ключ';

  @override
  String get repeater_aclManualEntryHelper =>
      'Повний публічний ключ у hex (64 символи)';

  @override
  String get repeater_aclNoCompanionsFound => 'Компаньйонів не знайдено';

  @override
  String get repeater_aclRefresh => 'Оновити ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Прибрати $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Прибрати $name з ACL?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Прибрати з ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Прибрати з ACL';

  @override
  String get repeater_aclRole => 'Роль';

  @override
  String get repeater_aclRoleAdmin => 'Адміністратор';

  @override
  String get repeater_aclRoleGuest => 'Гість';

  @override
  String get repeater_aclRoleReadOnly => 'Лише читання';

  @override
  String get repeater_aclRoleReadWrite => 'Читання й запис';

  @override
  String get repeater_aclScreenTitle => 'Список контролю доступу';

  @override
  String get repeater_aclSearch => 'Пошук компаньйонів';

  @override
  String get repeater_aclTileSubtitle =>
      'Компаньйони, яким дозволено вхід на цей ретранслятор';

  @override
  String get repeater_aclTitle => 'Контроль доступу';

  @override
  String get repeater_aclUnknownNode => 'Невідомий вузол';

  @override
  String get repeater_cliCommandCopied => 'Команду скопійовано';

  @override
  String get repeater_cliResendCommand => 'Надіслати команду повторно';

  @override
  String get repeater_regionsAdd => 'Додати регіон';

  @override
  String get repeater_regionsAddAction => 'Додати регіон';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Підрегіон: $parent';
  }

  @override
  String get repeater_regionsDefault => 'Регіон за замовчуванням';

  @override
  String get repeater_regionsDefaultHelper =>
      'Область, що використовується для власного трафіку цього ретранслятора';

  @override
  String get repeater_regionsDefaultNone => 'Немає';

  @override
  String get repeater_regionsEmpty => 'Регіони не задано';

  @override
  String get repeater_regionsFloodAllowed => 'Flood дозволено';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Дозволити Flood';

  @override
  String get repeater_regionsFloodDenied => 'Flood заборонено';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Заборонити Flood';

  @override
  String get repeater_regionsHasChildren =>
      'він має підрегіони. Спочатку видаліть їх';

  @override
  String get repeater_regionsHome => 'Домашній регіон';

  @override
  String get repeater_regionsHomeHelper =>
      'Місце цього ретранслятора в дереві регіонів';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Не вдалося завантажити регіони: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Натисніть «Оновити», щоб завантажити регіони з ретранслятора';

  @override
  String get repeater_regionsParent => 'Батьківський регіон';

  @override
  String get repeater_regionsParentHelper =>
      'Необов’язково. Розміщує новий регіон усередині наявного';

  @override
  String get repeater_regionsRefresh => 'Оновити регіони';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Прибрати $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Прибрати $name з ретранслятора?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Прибрати регіон';

  @override
  String get repeater_regionsRemoveTooltip => 'Прибрати регіон';

  @override
  String get repeater_regionsScreenTitle => 'Регіони ретранслятора';

  @override
  String get repeater_regionsTileSubtitle =>
      'Flood-регіони та домашній регіон цього ретранслятора';

  @override
  String get repeater_regionsTitle => 'Регіони';

  @override
  String get repeater_regionsWildcard => 'Без регіону (*)';

  @override
  String get repeater_startOta => 'Запустити OTA';

  @override
  String get repeater_startOtaConfirm =>
      'Це переведе ретранслятор у режим OTA. Продовжити?';

  @override
  String get repeater_startOtaSubtitle =>
      'Це переведе ретранслятор у режим OTA';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Востаннє підключено $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => 'Востаннє підключено щойно';

  @override
  String get deviceInfo_storage => 'Сховище';

  @override
  String deviceInfo_storageOf(String total) {
    return '/ $totalКБ';
  }

  @override
  String deviceInfo_ofMax(String max) {
    return '/ $max';
  }

  @override
  String deviceInfo_volts(String volts) {
    return '$voltsВ';
  }

  @override
  String get deviceInfo_device => 'Пристрій';

  @override
  String get deviceInfo_model => 'Модель';

  @override
  String get deviceInfo_buildDate => 'Дата збірки';

  @override
  String get deviceInfo_runningSince => 'Працює з';

  @override
  String get deviceInfo_radioClock => 'Годинник радіо';

  @override
  String deviceInfo_clockBehind(String duration) {
    return 'Відстає на $duration';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return 'Поспішає на $duration';
  }

  @override
  String get deviceInfo_clockInSync => 'Синхронізовано';

  @override
  String get deviceInfo_connection => 'Підключення';

  @override
  String get deviceInfo_link => 'Тип підключення';

  @override
  String get deviceInfo_connectedSince => 'Підключено з';

  @override
  String get deviceInfo_lastConnected => 'Востаннє підключено';

  @override
  String get deviceInfo_signal => 'Сигнал';

  @override
  String get deviceInfo_signalUpdated => 'Оновлюється кожні 10с';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm дБм';
  }

  @override
  String get deviceInfo_blePin => 'PIN Bluetooth';

  @override
  String get deviceInfo_pinFixed => 'Фіксований';

  @override
  String get deviceInfo_pinNotFixed => 'Не фіксований';

  @override
  String get deviceInfo_pinNotFixedHint => 'Випадковий або 123456';

  @override
  String get deviceInfo_reportPinNotFixed =>
      'Не фіксований (випадковий або за замовчуванням)';

  @override
  String get deviceInfo_locationSet => 'Задана';

  @override
  String get deviceInfo_locationNotSet => 'Не задана';

  @override
  String get deviceInfo_showPin => 'Показати PIN';

  @override
  String get deviceInfo_hidePin => 'Приховати PIN';

  @override
  String get deviceInfo_frequency => 'Частота';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz кГц';
  }

  @override
  String get deviceInfo_txPower => 'Потужність TX';

  @override
  String get deviceInfo_hashSize => 'Розмір хешу';

  @override
  String get deviceInfo_repeat => 'Повтор';

  @override
  String get deviceInfo_on => 'Увімк.';

  @override
  String get deviceInfo_off => 'Вимк.';

  @override
  String get deviceInfo_airtimeDescription => 'Загалом від запуску радіо';

  @override
  String get deviceInfo_privacy => 'Приватність';

  @override
  String get deviceInfo_transmit => 'Передача';

  @override
  String get deviceInfo_receive => 'Прийом';

  @override
  String get deviceInfo_telemetryDescription =>
      'З вашого радіо, оновлюється під час відкриття або оновлення сторінки';

  @override
  String get deviceInfo_asText => 'Як текст';

  @override
  String get deviceInfo_viewAsText => 'Переглянути як текст';

  @override
  String get deviceInfo_copied => 'Інформацію про пристрій скопійовано';

  @override
  String get deviceInfo_saved => 'Інформацію про пристрій збережено';

  @override
  String get deviceInfo_reportGenerated => 'Створено';

  @override
  String get deviceInfo_protocolVersion => 'Версія протоколу';

  @override
  String get deviceInfo_customVars => 'Власні змінні';

  @override
  String get deviceInfo_maxTxPower => 'Макс. потужність TX';

  @override
  String get deviceInfo_noiseFloor => 'Рівень шуму';

  @override
  String get deviceInfo_lastRssi => 'Останній RSSI';

  @override
  String get deviceInfo_lastSnr => 'Останній SNR';

  @override
  String deviceInfo_db(String db) {
    return '$db дБ';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '$daysдн $hoursгод';
  }

  @override
  String deviceInfo_durationHours(int hours, int minutes) {
    return '$hoursгод $minutesхв';
  }

  @override
  String deviceInfo_durationMinutes(int minutes, int seconds) {
    return '$minutesхв $secondsс';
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
      other: '$days дня',
      many: '$days днів',
      few: '$days дні',
      one: '$days день',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours години',
      many: '$hours годин',
      few: '$hours години',
      one: '$hours година',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days днів',
      few: '$days дні',
      one: '$days день',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours години',
      many: '$hours годин',
      few: '$hours години',
      one: '$hours година',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String deviceInfo_forSeconds(int seconds) {
    return '$seconds с';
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
  String get deviceInfo_app => 'Застосунок';

  @override
  String get shareContact_title => 'Поділитись контактом';

  @override
  String get shareContact_scanHint => 'Відскануйте, щоб додати цей контакт';

  @override
  String get shareContact_copyKey => 'Копіювати ключ';

  @override
  String get shareContact_shareFailed => 'Не вдалося поділитись контактом';

  @override
  String get shareContact_info =>
      'Щоб спілкуватися з кимось напряму, ви обоє маєте бути в контактах одне одного.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Приєднатися до #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'Буде додано публічний хештег-канал. Приєднатися може будь-хто.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'Буде додано хештег-канал спільноти $community. Приєднатися можуть лише її учасники.';
  }

  @override
  String get chat_joinHashtagAction => 'Приєднатися';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Не вдалося приєднатися до #$tag';
  }

  @override
  String get mention_suggestions => 'Пропозиції згадок';

  @override
  String get mention_recent => 'Нещодавні';

  @override
  String get repeater_deviceInfoSubtitle =>
      'Прошивка та інформація про оператора';

  @override
  String get repeaterInfo_operatorInfo => 'Інформація про оператора';

  @override
  String get repeaterInfo_firmwareCopied => 'Версію прошивки скопійовано';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'На основі MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Збірка $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied =>
      'Інформацію про оператора скопійовано';

  @override
  String get repeaterInfo_ownerInfoFailed =>
      'Немає відповіді від ретранслятора';

  @override
  String get repeaterInfo_needsFirmware =>
      'Прошивка цього ретранслятора не повідомляє версію та інформацію про оператора. Потрібна v1.12 або новіша.';

  @override
  String get repeaterInfo_adminDetails => 'Відомості для адміністратора';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Запитуються лише після торкання';

  @override
  String get repeaterInfo_tapToLoad => 'Торкніться, щоб завантажити';

  @override
  String get repeaterInfo_lastReset => 'Останній перезапуск';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Вимкнення: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Немає в цій прошивці';

  @override
  String get repeaterInfo_notOnBoard => 'Недоступно на цій платі';

  @override
  String get repeaterInfo_power => 'Живлення';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Сонячна панель: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Зовнішнє: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Заряджання: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: немає відповіді';
  }

  @override
  String get common_yes => 'Так';

  @override
  String get common_no => 'Ні';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Не задана';

  @override
  String get mcoimg_drawAction => 'Намалювати зображення (MCOimg)';

  @override
  String get mcoimg_received => 'Отримано зображення';

  @override
  String get mcoimg_cannotSend => 'MCOimg не вміщується в один пакет';

  @override
  String get mcoimg_saved => 'Зображення збережено';

  @override
  String get mcoimg_startTitle => 'Надіслати малюнок';

  @override
  String get mcoimg_drawNew => 'Намалювати новий MCOimg';

  @override
  String get mcoimg_drawShapes => 'Малювати фігурами й текстом';

  @override
  String get mcoimg_importPicture => 'Імпортувати картинку';

  @override
  String get mcoimg_couldNotReadImage => 'Не вдалося прочитати це зображення';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes Б)';
  }

  @override
  String get mcoimg_importTitle => 'Імпорт зображення';

  @override
  String get mcoimg_size => 'Розмір';

  @override
  String get mcoimg_palette => 'Палітра';

  @override
  String get mcoimg_paletteMonochrome => 'Монохромна';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => 'Дизеринг';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return 'Щоб вміститися в один пакет: $profile, $width × $height';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget байтів · 1 пакет';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget байтів · 1 пакет · НЕ ВМІЩУЄТЬСЯ';
  }

  @override
  String get mcoimg_useInEditor => 'Відкрити в редакторі';

  @override
  String get mcoimg_transportChannelData => 'Дані каналу';

  @override
  String get mcoimg_transportChannelText => 'Текст каналу';

  @override
  String get mcoimg_transportDirectMessage => 'Особисте повідомлення';

  @override
  String get mcoimg_sendTitle => 'Надіслати MCOimg';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget байтів';
  }

  @override
  String get mcoimg_airtime => 'Час в ефірі';

  @override
  String get mcoimg_airtimeUnknown => 'невідомо';

  @override
  String get mcoimg_conversionWarning =>
      'Це кодування перетворює малюнок: кольори або можливість редагування можуть змінитися.';

  @override
  String get mcoimg_doesNotFit => 'Не вміщується';

  @override
  String get mcoimg_saveAsPng => 'Зберегти як PNG';

  @override
  String get mcoimg_copyPayload => 'Копіювати дані';

  @override
  String get mcoimg_payloadCopied => 'Дані зображення скопійовано';

  @override
  String get mcoimg_unsupportedFormat => 'Непідтримуваний формат зображення';

  @override
  String get mcoimg_decodeFailed => 'Не вдалося показати це зображення';

  @override
  String get mcoimg_editorTitle => 'Малювання MCOimg';

  @override
  String get mcoimg_textTitle => 'Текст';

  @override
  String get mcoimg_textHint => 'Текст для малюнка';

  @override
  String get mcoimg_canvasSize => 'Розмір полотна';

  @override
  String get mcoimg_previewAndSend => 'Перегляд і надсилання';

  @override
  String get mcoimg_toolPencil => 'Олівець';

  @override
  String get mcoimg_toolEraser => 'Гумка';

  @override
  String get mcoimg_toolFill => 'Заливка';

  @override
  String get mcoimg_toolPickColor => 'Піпетка';

  @override
  String get mcoimg_toolDot => 'Точка';

  @override
  String get mcoimg_toolLine => 'Лінія';

  @override
  String get mcoimg_toolRectangle => 'Прямокутник';

  @override
  String get mcoimg_toolEllipse => 'Еліпс';

  @override
  String get mcoimg_redo => 'Повторити';

  @override
  String mcoimg_bytesOver(int bytes) {
    return 'Перевищення на $bytes байтів';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Орієнтовний час в ефірі (1 пакет, це радіо)';

  @override
  String get mcoimg_encoding => 'Кодування…';

  @override
  String get mcoimg_compressingFurther =>
      'Шукаємо компактніше кодування. Надіслати можна вже зараз.';

  @override
  String get mcoimg_senderNameUnknown =>
      'Надсилання стане доступним, коли буде відоме ім\'я радіо.';

  @override
  String get mcoimg_radioDisconnected =>
      'Підключіть радіо, щоб надіслати це зображення.';

  @override
  String get mcoimg_previewFailed =>
      'Це кодування не декодується назад правильно, тому його не можна надіслати.';

  @override
  String get mcoimg_encodeFailed =>
      'Цей малюнок не можна закодувати. Спробуйте менше кольорів або менше тексту.';

  @override
  String get mcoimg_flattenToV3 =>
      'Звести до v3 (без редагування, текст стане пікселями)';

  @override
  String get mcoimg_flattenWarning =>
      'Лінії, фігури й текст стануть пікселями. Одержувачі не зможуть їх редагувати.';

  @override
  String get mcoimg_keepEditing => 'Продовжити редагування';

  @override
  String get mcoimg_sendFailed =>
      'Зображення не надіслано. Ваш малюнок збережено.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'Радіо не підтвердило надсилання зображення, можливо, його не було надіслано. Ваш малюнок збережено.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'Зображення більше не вміщується в один пакет. Ваш малюнок збережено.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'З\'єднання змінилося. Перевірте перегляд і надішліть знову.';

  @override
  String get mcoimg_imagePreview => 'Зображення';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr дБ';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Початковий текст';

  @override
  String get mcoimg_sendFailedRow => 'Не надіслано';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Не підтверджено';

  @override
  String get mcoimg_toolSelect => 'Вибрати й перемістити';

  @override
  String get mcoimg_toolPan => 'Зсунути вигляд';

  @override
  String get mcoimg_toolPath => 'Ламана';

  @override
  String get mcoimg_toolWave => 'Крива';

  @override
  String get mcoimg_strokeColor => 'Колір лінії';

  @override
  String get mcoimg_fillColor => 'Колір заливки';

  @override
  String get mcoimg_noFill => 'Без заливки';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Товщина лінії $width';
  }

  @override
  String get mcoimg_thinner => 'Тонша лінія';

  @override
  String get mcoimg_thicker => 'Товща лінія';

  @override
  String get mcoimg_closedShape => 'Замкнена фігура';

  @override
  String get mcoimg_finishPath => 'Завершити лінію';

  @override
  String get mcoimg_layers => 'Шари';

  @override
  String get mcoimg_pixelLayer => 'Піксельний шар';

  @override
  String mcoimg_layerText(String text) {
    return 'Текст: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Група';

  @override
  String get mcoimg_bringForward => 'Перемістити вище';

  @override
  String get mcoimg_sendBackward => 'Перемістити нижче';

  @override
  String get mcoimg_showLayer => 'Показати шар';

  @override
  String get mcoimg_hideLayer => 'Приховати шар';

  @override
  String get mcoimg_hiddenNotSent =>
      'Приховані шари залишаються тут, але не надсилаються.';

  @override
  String get mcoimg_applyStyle => 'Застосувати поточні кольори й товщину';

  @override
  String get mcoimg_editText => 'Редагувати текст';

  @override
  String get mcoimg_deeperCurve => 'Більший вигин';

  @override
  String get mcoimg_shallowerCurve => 'Менший вигин';

  @override
  String get mcoimg_flipCurve => 'Перевернути вигин';

  @override
  String get mcoimg_zoomIn => 'Збільшити';

  @override
  String get mcoimg_zoomOut => 'Зменшити';

  @override
  String get mcoimg_fitToView => 'Показати повністю';

  @override
  String get mcoimg_pixelGrid => 'Піксельна сітка';

  @override
  String get mcoimg_customSize => 'Власний розмір';

  @override
  String get mcoimg_width => 'Ширина';

  @override
  String get mcoimg_height => 'Висота';

  @override
  String get mcoimg_sizeRange => 'від 1 до 256';

  @override
  String get mcoimg_apply => 'Застосувати';

  @override
  String get mcoimg_pixelPresets => 'Малюнок за пікселями';

  @override
  String get mcoimg_vectorPresets => 'Фігури й текст';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Відтінки сірого, $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Широкий вибір, $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Поточна палітра';

  @override
  String get mcoimg_paletteRemapNote =>
      'Уже намальовані кольори заміняться найближчими кольорами нової палітри.';

  @override
  String get mcoimg_customColor => 'Власний колір';

  @override
  String get mcoimg_customColorRequested => 'Вибраний';

  @override
  String get mcoimg_customColorNearest => 'Найближчий у палітрі';

  @override
  String get mcoimg_red => 'Червоний';

  @override
  String get mcoimg_green => 'Зелений';

  @override
  String get mcoimg_blue => 'Синій';

  @override
  String get mcoimg_useColor => 'Використати колір';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Колір $hex';
  }

  @override
  String get mcoimg_transparent => 'Прозорий';

  @override
  String get mcoimg_clearTitle => 'Очистити полотно?';

  @override
  String get mcoimg_clearMessage => 'Усе намальоване буде видалено.';

  @override
  String get mcoimg_discardTitle => 'Відхилити цей малюнок?';

  @override
  String get mcoimg_discardMessage => 'Зміни в цьому малюнку буде втрачено.';

  @override
  String get mcoimg_discard => 'Відхилити';

  @override
  String get mcoimg_tooManyColors =>
      'У цьому малюнку вже 64 кольори. Виберіть колір, який у ньому вже є.';

  @override
  String get mcoimg_noTransparentColor =>
      'Усі кольори цієї палітри є в картинці, тому не лишилося кольору для позначення прозорості.';

  @override
  String get mcoimg_transparencyDropped =>
      'У цій палітрі немає вільного кольору для прозорості, тому прозорі місця стали білими.';

  @override
  String get mcoimg_textUnsupported =>
      'У цьому тексті є символи, які не можна надіслати.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Розмір тексту $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'Рамка до правого краю';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Ширина рамки $width';
  }

  @override
  String get mcoimg_alignLeft => 'Ліворуч';

  @override
  String get mcoimg_alignCenter => 'По центру';

  @override
  String get mcoimg_alignRight => 'Праворуч';

  @override
  String get mcoimg_sizePending => 'Вимірювання розміру…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget байтів · вміщується';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget байтів · перевищення на $over';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Полотно для малювання, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Ще';

  @override
  String get mcoimg_textSheetTitle => 'Текст';

  @override
  String get mcoimg_importTooLarge => 'Ця картинка завелика для імпорту';

  @override
  String get mcoimg_importCrop => 'Обрізання';

  @override
  String get mcoimg_cropAspectOriginal => 'Оригінал';

  @override
  String get mcoimg_cropAspectSquare => 'Квадрат';

  @override
  String get mcoimg_cropAspectFree => 'Довільно';

  @override
  String get mcoimg_cropReset => 'Скинути обрізання';

  @override
  String get mcoimg_cropAreaLabel =>
      'Область обрізання. Перетягніть її, щоб перемістити, або потягніть за кут, щоб змінити розмір.';

  @override
  String get mcoimg_importPreview => 'Перегляд';

  @override
  String get mcoimg_importOriginal => 'Оригінал';

  @override
  String get mcoimg_importResult => 'Як буде надіслано';

  @override
  String get mcoimg_importQuality => 'Розмір і кольори';

  @override
  String get mcoimg_scaling => 'Масштабування';

  @override
  String get mcoimg_scalingPixelArt => 'Піксель-арт';

  @override
  String get mcoimg_scalingPhoto => 'Фото';

  @override
  String get mcoimg_scalingHelp =>
      'Піксель-арт зберігає чіткі краї та точні кольори. Фото змішує сусідні пікселі для плавніших переходів.';

  @override
  String mcoimg_paletteColors(int count) {
    return 'Кольорів: $count';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return 'Відтінків сірого: $count';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return 'Кольорів: $count, розширений набір';
  }

  @override
  String get mcoimg_paletteExact => 'У цій палітрі є всі кольори картинки.';

  @override
  String get mcoimg_transparency => 'Прозорість';

  @override
  String get mcoimg_transparencyHelp =>
      'Пікселі MCOimg або повністю прозорі, або суцільні. Частково прозорі пікселі стають прозорими або змішуються з кольором тла.';

  @override
  String get mcoimg_transparencyKeep => 'Залишити прозорість';

  @override
  String get mcoimg_transparencyFill => 'Залити тло';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Прозоро при непрозорості нижче $percent%';
  }

  @override
  String get mcoimg_backgroundColor => 'Колір тла';

  @override
  String get mcoimg_colorWhite => 'Білий';

  @override
  String get mcoimg_colorLightGray => 'Світло-сірий';

  @override
  String get mcoimg_colorDarkGray => 'Темно-сірий';

  @override
  String get mcoimg_colorBlack => 'Чорний';

  @override
  String get mcoimg_colorRed => 'Червоний';

  @override
  String get mcoimg_colorGreen => 'Зелений';

  @override
  String get mcoimg_colorBlue => 'Синій';

  @override
  String get mcoimg_colorYellow => 'Жовтий';

  @override
  String get mcoimg_bytesLabel => 'Байти';

  @override
  String get mcoimg_format => 'Формат';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Оновлення перегляду…';

  @override
  String get mcoimg_tryHarder => 'Постаратися дужче';

  @override
  String get mcoimg_tryHarderHelp =>
      'Довше шукає компактніше кодування. Це може тривати певний час.';

  @override
  String get mcoimg_tryingHarder => 'Стараємося дужче…';

  @override
  String get mcoimg_tooBigTitle => 'Завелике для надсилання';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Перевищення ліміту одного пакета на $over байтів. Ви можете відкрити його в редакторі й спростити або вибрати менший розмір чи палітру.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Надіслати як фото';

  @override
  String get mcoimg_optimizeToFit => 'Зменшити до потрібного розміру';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'Малюнок не вміщується в один пакет. Виберіть версію, яка вміститься. Доки ви не виберете, нічого не зміниться.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Зараз';

  @override
  String get mcoimg_fitExactPalette => 'Ті самі кольори, менша палітра';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Менше кольорів: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Менше: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Меншої версії, що вміститься, немає. Спростіть малюнок або використайте менше кольорів.';

  @override
  String get mcoimg_fitSearching => 'Пошук відповідних версій…';

  @override
  String get mcoimg_useThisVersion => 'Використати цю версію';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes байтів';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name почав партію в шахи з $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name зіграв $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name здався';
  }

  @override
  String get chess_noticeWatch => 'Дивитися';

  @override
  String get appSettings_gameNotices => 'Сповіщення про ігри в каналах';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Показує шахові партії в чаті каналу. Для одного каналу їх можна сховати в його меню. Приховування не зупиняє гру.';

  @override
  String get channels_gameNotices => 'Сповіщення про ігри';

  @override
  String get channels_gameNoticesShown => 'Показані в цьому каналі';

  @override
  String get channels_gameNoticesHidden => 'Сховані в цьому каналі';

  @override
  String get channels_gameNoticesDefault => 'Як у налаштуваннях застосунку';

  @override
  String get chess_moveConfirmTitle => 'Зіграти цей хід?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Ви впевнені, що хочете зіграти $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Зіграти хід';

  @override
  String get companionCli_title => 'CLI компаньйона';

  @override
  String get companionCli_noReply => 'Відповідь не отримано.';

  @override
  String get companionCli_requiresFirmware =>
      'Потрібна прошивка v1.18+ (код версії 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Виконувати команди на цьому радіо';

  @override
  String get settings_contactsAndPrivacy => 'Контакти та приватність';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Розмір тексту в чаті: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'Також можна змінювати розмір двома пальцями в чаті';

  @override
  String get appSettings_chatTextSizeSample =>
      'Так виглядатимуть ваші повідомлення.';

  @override
  String get appSettings_chatTextSizeReset => 'Повернути звичайний розмір';

  @override
  String get chat_messagePrivately => 'Написати особисто';

  @override
  String chat_senderNotHeard(String name) {
    return 'Оголошення від $name ще не отримано, тому написати особисто не можна.';
  }

  @override
  String get chat_addSenderTitle => 'Додати в контакти?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name немає у ваших контактах. Додати, щоб надіслати особисте повідомлення?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Який $name?';
  }

  @override
  String get chat_pickSenderSubtitle => 'Це ім’я мають кілька вузлів';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Контакти заповнені ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Виберіть контакт, який замінити на $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'Контакти заповнені, і всі вони улюблені. Спочатку видаліть один.';

  @override
  String get chat_leastRecentlyActive => 'найдовше неактивний';

  @override
  String get chat_replaceContactTitle => 'Замінити контакт?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Видалити $oldName з контактів радіо й додати $newName? Історія чату з $oldName залишиться.';
  }

  @override
  String get chat_replaceContactConfirm => 'Замінити';

  @override
  String get shareChannel_title => 'Поділитися каналом';

  @override
  String get shareChannel_scanHint =>
      'Відскануйте цей код, щоб приєднатися до каналу';

  @override
  String get shareChannel_warning =>
      'Кожен, хто має цей код, може читати й писати в цьому каналі. Діліться ним лише з тими, кому довіряєте.';

  @override
  String get shareChannel_copyLink => 'Копіювати посилання';

  @override
  String get shareChannel_linkCopied => 'Посилання на канал скопійовано';

  @override
  String get shareChannel_shareFailed => 'Не вдалося поділитися каналом';

  @override
  String channelSender_options(String name) {
    return 'Дії для $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Радіо не знайдено';

  @override
  String get scanner_checkRadioOn => 'Радіо ввімкнене й поруч?';

  @override
  String get scanner_checkNotInUse =>
      'Воно вже підключене до іншого телефона чи застосунку? Спочатку відключіть його там.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Bluetooth увімкнено, і застосунку дозволено його використовувати?';

  @override
  String get scanner_scanFailedTitle => 'Пошук не вдався';

  @override
  String get scanner_scanFailedMessage =>
      'Вимкніть і знову ввімкніть Bluetooth, потім натисніть «Сканувати».';

  @override
  String get scanner_locationOffMessage =>
      'Цій версії Android для пошуку пристроїв Bluetooth потрібне місцезнаходження. Увімкніть «Місцезнаходження», потім натисніть «Сканувати».';

  @override
  String get scanner_notAllowedTitle => 'Застосунку не дозволено Bluetooth';

  @override
  String get scanner_notAllowedMessage =>
      'Відкрийте налаштування пристрою, дозвольте цьому застосунку Bluetooth і знову натисніть «Сканувати».';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Відкрийте налаштування Android, потім «Додатки», цей застосунок і «Дозволи». Дозвольте «Пристрої поблизу» (на Android 11 і старіших — «Місцезнаходження») і знову натисніть «Сканувати».';

  @override
  String get login_passwordRejected =>
      'Пароль не прийнято. Перевірте його й спробуйте ще раз.';

  @override
  String get login_noAnswer =>
      'Немає відповіді. Можливо, пристрій вимкнений чи поза зоною зв’язку, або пароль неправильний: на неправильний пароль відповідь часто не надходить. Перевірте пароль або змініть тут маршрутизацію й спробуйте ще раз.';

  @override
  String get login_notSent =>
      'Не вдалося надіслати запит на вхід. Перевірте, чи радіо ще підключене, і спробуйте ще раз.';

  @override
  String get login_usingSavedPassword => 'Вхід зі збереженим паролем…';

  @override
  String get snrIndicator_about =>
      'Цей значок показує, наскільки добре ваше радіо чує ближні ретранслятори. Більше смужок означає сильніший сигнал.';

  @override
  String get snrIndicator_noneHeard =>
      'Ваше радіо ще не чуло жодного ретранслятора напряму. Коли почує, тут з’явиться сигнал, і після натискання відкриється список.';

  @override
  String get contacts_showOnMap => 'Показати на карті';

  @override
  String get contacts_myCode => 'Мій код';

  @override
  String get nav_chats => 'Чати';

  @override
  String get chats_search => 'Пошук у чатах і повідомленнях';

  @override
  String get chats_filterPeople => 'Люди';

  @override
  String get chats_noUnread => 'Немає непрочитаного';

  @override
  String get chats_noPeople => 'Повідомлень із людьми ще немає';

  @override
  String get chats_noPeopleHint =>
      'Виберіть контакт, щоб написати. Ваші розмови з’являться тут.';

  @override
  String get chats_empty => 'Чатів ще немає';

  @override
  String get chats_emptyHint =>
      'Натисніть +, щоб комусь написати чи додати канал. Ваші розмови з’являться тут.';

  @override
  String get chats_new => 'Новий чат або канал';

  @override
  String get chats_messageContact => 'Написати контакту';

  @override
  String get chats_noContactsHint =>
      'Спочатку додайте контакт, потім зможете йому написати.';

  @override
  String get chats_manageChannels => 'Керувати каналами';

  @override
  String get chats_pin => 'Закріпити вгорі';

  @override
  String get chats_unpin => 'Відкріпити';

  @override
  String get chats_pinned => 'Закріплені';

  @override
  String get chats_markAllReadConfirm =>
      'Позначити всі чати й канали прочитаними? Це не можна скасувати.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Повідомлення';

  @override
  String get chats_nothingFound => 'Нічого не знайдено';

  @override
  String chats_showAll(int count) {
    return 'Показати всі ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'Показано найновіші повідомлення: $count. Введіть більше, щоб звузити пошук.';
  }

  @override
  String get radioStats_dotHint =>
      'Крапка на верхній панелі блимає, поки рація передає або приймає.';

  @override
  String get pathTrace_notAvailableHint =>
      'Можливо, один із вузлів маршруту поза зоною дії або вимкнений.';

  @override
  String get settingsSearch_hint => 'Пошук у налаштуваннях';

  @override
  String get settingsSearch_noResults => 'Відповідних налаштувань немає';

  @override
  String get settingsSearch_wordsNodeName =>
      'моє ім\'я, нік, нікнейм, перейменувати, позивний';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, частота, дальність, пресет, діапазон';

  @override
  String get settingsSearch_wordsTxPower =>
      'сила сигналу, дальність, передавач, слабкий сигнал, підсилення';

  @override
  String get settingsSearch_wordsLocation =>
      'місцезнаходження, GPS, координати, де я, локація';

  @override
  String get settingsSearch_wordsShareLocation =>
      'поділитися місцезнаходженням, приховати локацію, відстеження, приватність, позиція';

  @override
  String get settingsSearch_wordsTelemetry =>
      'датчики, температура, батарея, заряд, вологість';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'додавати людей, нові контакти, автоматично, друзі, зберігати співрозмовників';

  @override
  String get settingsSearch_wordsTheme =>
      'темний режим, темна тема, нічний режим, світла тема, вигляд';

  @override
  String get settingsSearch_wordsColorTheme =>
      'кольори, колір, стиль, фон, вигляд';

  @override
  String get settingsSearch_wordsTextSize =>
      'шрифт, більший текст, великі літери, збільшити, масштаб';

  @override
  String get settingsSearch_wordsLanguage =>
      'змінити мову, українська, англійська, поміняти мову';

  @override
  String get settingsSearch_wordsNotifications =>
      'оповіщення, звуки, без звуку, вимкнути звук, сигнали';

  @override
  String get settingsSearch_wordsImages =>
      'картинки, фото, фотографії, камера, знімки';

  @override
  String get settingsSearch_wordsBattery =>
      'відсоток батареї, неправильний заряд, рівень заряду, акумулятор, зарядка';

  @override
  String get settingsSearch_wordsUnits =>
      'кілометри, милі, відстань, метри, фути';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'завантажити карту, зберегти карту, без інтернету, скачати карту';

  @override
  String get settingsSearch_wordsMapType =>
      'супутник, стиль карти, тип карти, топографічна, рельєф';

  @override
  String get settingsSearch_wordsFilter =>
      'спам, блокувати, приховати повідомлення, сміття, стоп-слова';

  @override
  String get settingsSearch_wordsTranslation =>
      'перекласти повідомлення, іноземна мова, перекладач, англійська';

  @override
  String get settingsSearch_wordsBackup =>
      'зберегти дані, перенесення, новий телефон, імпорт, експорт';

  @override
  String get settingsSearch_wordsReboot =>
      'перезапуск, скидання, зависло, не відповідає, ребут';

  @override
  String get settingsSearch_wordsDelete =>
      'прибрати, очистити, стерти, скинути, видалення';

  @override
  String get settingsSearch_wordsClock =>
      'годинник, неправильний час, дата, встановити час';

  @override
  String get settingsSearch_wordsLogs =>
      'повідомити про проблему, несправності, діагностика, помилки, логи';

  @override
  String get settingsSearch_wordsAbout =>
      'версія, ліцензії, довідка, допомога, інформація';

  @override
  String get radioStats_noRepeaters => 'Жодного за останні 30 хвилин';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString пакета',
      many: '$countString пакетів',
      few: '$countString пакети',
      one: '$countString пакет',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Почуті ретранслятори';

  @override
  String get repeatersHeard_info =>
      'Ретранслятори, які ваше радіо почуло за останні 30 хвилин (оголошення, Flood-пакети та відповіді на сканування)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ретранслятори ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Сортування: $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString з $totalString';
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
      other: '$countString з $totalString пакета',
      many: '$countString з $totalString пакетів',
      few: '$countString з $totalString пакетів',
      one: '$countString з $totalString пакета',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first або $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first або ще $count',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Який саме?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Ці контакти мають спільний ID $id, тому застосунок не може визначити, який із них почуло ваше радіо';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Ідентифікація ретрансляторів';

  @override
  String get repeatersHeard_identifyDescription =>
      'Просить ретранслятори в зоні дії назватися, щоб показати й тихі та розрізнити спільні ID';

  @override
  String get repeatersHeard_identifySend => 'Надіслати запит';

  @override
  String get repeatersHeard_identifySent =>
      'Запит надіслано. Відповіді можуть надходити кілька секунд.';

  @override
  String get repeatersHeard_sortPackets => 'Пакети';

  @override
  String get repeatersHeard_sortLastHeard => 'Востаннє почуто';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Почуті пакети';

  @override
  String packetsHeard_description(int count) {
    return 'Спочатку нові. Застосунок зберігає останні $count';
  }

  @override
  String get packetsHeard_empty => 'Тут з\'являться пакети, які чує ваше радіо';

  @override
  String get packetsHeard_noMatches => 'Немає пакетів, що відповідають фільтру';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нового',
      many: '$count нових',
      few: '$count нові',
      one: '$count новий',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показати $count нового пакета',
      many: 'Показати $count нових пакетів',
      few: 'Показати $count нові пакети',
      one: 'Показати $count новий пакет',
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
    return 'Пакети ($shown з $total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return 'за $minutes хв';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return 'за $duration';
  }

  @override
  String get packetsHeard_duplicates => 'Дублікати';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent% з $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Показати лише пакети, почуті більше одного разу';

  @override
  String get packetsHeard_averageHops => 'Сер. переходи';

  @override
  String packetsHeard_maxHops(int count) {
    return 'макс. $count';
  }

  @override
  String get packetsHeard_perMinute => 'За хвилину';

  @override
  String get packetsHeard_average => 'сер.';

  @override
  String get packetsHeard_types => 'Типи';

  @override
  String get packetsHeard_tapToFilter => 'Торкніться для фільтра';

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
  String get packetsHeard_clearFilter => 'Скинути фільтр';

  @override
  String get packetsHeard_typeAdvert => 'Оголошення';

  @override
  String get packetsHeard_typeChannelMessage => 'Повідомлення каналу';

  @override
  String get packetsHeard_typeChannelData => 'Дані каналу';

  @override
  String get packetsHeard_typeDirectMessage => 'Особисте повідомлення';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Шлях';

  @override
  String get packetsHeard_typeTrace => 'Трасування';

  @override
  String get packetsHeard_typeRequest => 'Запит';

  @override
  String get packetsHeard_typeResponse => 'Відповідь';

  @override
  String get packetsHeard_typeAnonRequest => 'Анонімний запит';

  @override
  String get packetsHeard_typeControl => 'Керування';

  @override
  String get packetsHeard_typeMultipart => 'Багаточастинний';

  @override
  String get packetsHeard_typeRaw => 'Сирі дані';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Тип $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Нечитабельний';

  @override
  String packetsHeard_db(String value) {
    return '$valueдБ';
  }

  @override
  String packetsHeard_dbm(int value) {
    return '$valueдБм';
  }

  @override
  String packetsHeard_byteCount(int count) {
    return '$countБ';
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
    return 'SNR $value дБ';
  }

  @override
  String packetsHeard_rssiLabel(int value) {
    return 'RSSI $value дБм';
  }

  @override
  String packetsHeard_copyMark(int number, int total) {
    return '$number/$total';
  }

  @override
  String packetsHeard_heardOf(int number, int total) {
    return 'Почуто $number з $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Дублікат $number';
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
  String get packetsHeard_via => 'через';

  @override
  String packetsHeard_moreHops(int count) {
    return 'ще $count';
  }

  @override
  String get packetsHeard_markYours => 'Ваш';

  @override
  String get packetsHeard_markYourScan => 'Ваше сканування';

  @override
  String get packetsHeard_markNew => 'Новий';

  @override
  String get packetsHeard_markBadSignature => 'Хибний підпис';

  @override
  String get packetsHeard_otherChannel => 'Інший канал';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Канал $hash';
  }

  @override
  String get packetsHeard_encrypted => 'зашифровано';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Зображення від $sender · частина $part з $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Зображення від $sender · частина відновлення';
  }

  @override
  String get packetsHeard_picture => 'Зображення';

  @override
  String packetsHeard_dataType(String type) {
    return 'Тип даних $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Підтверджує ваше повідомлення';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'частини',
      many: 'частин',
      few: 'частини',
      one: 'частина',
    );
    return 'Ще $count $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'переходу',
      many: 'переходів',
      few: 'переходів',
      one: 'переходу',
    );
    return '$done з $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'завершено';

  @override
  String get packetsHeard_discoverRequest => 'Запит виявлення';

  @override
  String get packetsHeard_discoverAnswer => 'Відповідь на виявлення';

  @override
  String packetsHeard_tag(String tag) {
    return 'тег $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'почув вас із $snr';
  }

  @override
  String get packetsHeard_time => 'Час';

  @override
  String get packetsHeard_path => 'Шлях';

  @override
  String get packetsHeard_pathZeroHop => 'Почуто напряму від відправника';

  @override
  String get packetsHeard_route => 'Маршрут';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'переходу',
      many: 'переходів',
      few: 'переходи',
      one: 'перехід',
    );
    return 'Ще $count $_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'регіон $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Невідомий регіон';

  @override
  String get packetsHeard_regionNowhere => 'Не пересилається';

  @override
  String get packetsHeard_allRegions => 'усі регіони';

  @override
  String get packetsHeard_signal => 'Сигнал';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR $snrдБ · RSSI $rssiдБм';
  }

  @override
  String get packetsHeard_firstHeard => 'Уперше почуто';

  @override
  String get packetsHeard_sentAt => 'Надіслано о';

  @override
  String get packetsHeard_compression => 'Стиснення';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Хеш';

  @override
  String get packetsHeard_key => 'Ключ';

  @override
  String get packetsHeard_name => 'Ім\'я';

  @override
  String get packetsHeard_location => 'Геопозиція';

  @override
  String get packetsHeard_locationNotShared => 'Не надано';

  @override
  String get packetsHeard_signedAt => 'Підписано о';

  @override
  String get packetsHeard_snrPerHop => 'SNR за переходами';

  @override
  String get packetsHeard_bytes => 'Байти';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'байта',
      many: 'байтів',
      few: 'байти',
      one: 'байт',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return 'близько $ms мс в ефірі';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'близько $seconds с в ефірі';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Заголовок',
      'transportCodes': 'Транспортні коди',
      'pathLength': 'Довжина шляху',
      'path': 'Шлях',
      'snrs': 'SNR',
      'destination': 'Одержувач',
      'source': 'Відправник',
      'senderKey': 'Ключ відправника',
      'mac': 'MAC',
      'encrypted': 'Зашифровано',
      'channelHash': 'Хеш каналу',
      'publicKey': 'Публічний ключ',
      'timestamp': 'Мітка часу',
      'signature': 'Підпис',
      'flags': 'Прапорці',
      'location': 'Геопозиція',
      'features': 'Функції',
      'name': 'Ім\'я',
      'ackCode': 'Код ACK',
      'multipart': 'Частини',
      'tag': 'Тег',
      'authCode': 'Код автентифікації',
      'traceFlags': 'Прапорці',
      'traceRoute': 'Маршрут',
      'controlType': 'Підтип',
      'typeFilter': 'Фільтр типів',
      'since': 'Від',
      'snr': 'SNR',
      'key': 'Ключ',
      'other': 'Дані',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Транспортний Flood',
      'flood': 'Flood',
      'direct': 'Прямий',
      'other': 'Транспортний прямий',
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
      many: 'байтів',
      few: 'байти',
      one: 'байт',
    );
    return '$count x $width $_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    return '$width-байтові ID';
  }

  @override
  String get packetsHeard_decrypted => 'розшифровано';

  @override
  String get packetsHeard_signatureValid => 'Відповідає ключу';

  @override
  String get packetsHeard_sinceAny => 'Будь-коли';

  @override
  String get packetsHeard_copyAll => 'Копіювати все';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Копіювати: $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return 'Скопійовано: $name';
  }

  @override
  String get packetsHeard_bytesCopied => 'Байти пакета скопійовано';

  @override
  String get packetsHeard_openContact => 'Відкрити контакт';

  @override
  String get packetsHeard_viewPath => 'Показати шлях';

  @override
  String get radioStats_sectionRepeaters => 'Помічені ретранслятори';

  @override
  String get radioStats_settingsSummary =>
      'Сигнал, пакети, ретранслятори та ефірний час';

  @override
  String get radioStats_noReply =>
      'Радіо ще не відповіло. Статистика радіо потребує прошивки компаньйона v1.11 або новішої';

  @override
  String radioStats_signalDescription(String span) {
    return 'Рівень шуму та пакети, які почуло ваше радіо, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Рівень шуму та RSSI пакетів, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Рівень шуму від $min до $max дБм';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'RSSI пакетів від $min до $max дБм';
  }

  @override
  String get radioStats_legendNoise => 'Рівень шуму';

  @override
  String get radioStats_legendPackets => 'RSSI пакетів';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '$minutesхв';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '$secondsс';
  }

  @override
  String get radioStats_axisNow => 'зараз';

  @override
  String get radioStats_axisDbm => 'дБм';

  @override
  String get radioStats_axisPacketsPerMinute => 'пакетів за хвилину';

  @override
  String get radioStats_axisSecondsPerMinute => 'секунд в ефірі за хвилину';

  @override
  String get radioStats_sectionPackets => 'Останні пакети';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Пакети, які почуло ваше радіо, $span';
  }

  @override
  String get radioStats_lastPacket => 'Останній пакет';

  @override
  String radioStats_secondsAgo(int seconds) {
    return '$secondsс тому';
  }

  @override
  String get radioStats_heard => 'Почуто';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes хв';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Почуті пакети щохвилини, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Найбільше за хвилину: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Жодного за останні $minutes хв';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Ретранслятори, які почуло ваше радіо, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString ще';
  }

  @override
  String get radioStats_timeOnAir => 'Ефірний час';

  @override
  String radioStats_averageOver(int minutes) {
    return 'у середньому за $minutes хв';
  }

  @override
  String get radioStats_averageSinceStart => 'у середньому, від запуску';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Час, який ваше радіо передавало й приймало, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Ефірний час від запуску';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Загалом від запуску радіо $duration тому';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return 'останні $minutes хв';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return 'останні $seconds с';
  }

  @override
  String get radioStats_accuracyNote =>
      'Дані найдетальніші, поки це вікно відкрите (читання кожну 1с замість 30с у фоні)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Секунди в ефірі щохвилини, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Передача $tx с, прийом $rx с';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'рівень шуму $dbmдБм';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets пакета',
      many: '$packets пакетів',
      few: '$packets пакети',
      one: '$packets пакет',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Запити';

  @override
  String telemetry_intervalValue(int seconds) {
    return '$secondsс';
  }

  @override
  String get telemetry_shorterInterval => 'Коротший інтервал';

  @override
  String get telemetry_longerInterval => 'Довший інтервал';

  @override
  String get telemetry_fewerRequests => 'Менше запитів';

  @override
  String get telemetry_moreRequests => 'Більше запитів';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Введіть число від $min до $max';
  }

  @override
  String get telemetry_start => 'Запустити';

  @override
  String get telemetry_stop => 'Зупинити';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Запит $current з $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Наступний через $secondsс';
  }

  @override
  String get telemetry_autoWaiting => 'Очікування…';

  @override
  String get telemetry_autoNoReply => 'Немає відповіді на останній запит';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запиту',
      many: '$count запитів',
      few: '$count запити',
      one: '$count запит',
    );
    return 'Кожні $secondsс, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Оновлено $time';
  }

  @override
  String get telemetry_history => 'Історія';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count відповіді з $time',
      many: '$count відповідей з $time',
      few: '$count відповіді з $time',
      one: '$count відповідь з $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'Графіки з\'являються після другої відповіді';

  @override
  String get telemetry_moreRepliesHint =>
      'Графіки з\'являються після другої відповіді. Запустіть автооновлення або оновіть, щоб зібрати більше.';

  @override
  String get telemetry_noReplyTitle => 'Немає відповіді';

  @override
  String get telemetry_rememberReplies => 'Зберігати відповіді';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Останні $count відповідей, з GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Ще нічого не збережено';

  @override
  String telemetry_savedSince(int count, String date) {
    return 'Збережено: $count, з $date';
  }

  @override
  String get telemetry_clearSaved => 'Очистити збережені відповіді';

  @override
  String get telemetry_clearSavedTitle => 'Очистити збережені відповіді?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Буде видалено $count збереженої відповіді цього вузла.',
      many: 'Буде видалено $count збережених відповідей цього вузла.',
      few: 'Буде видалено $count збережені відповіді цього вузла.',
      one: 'Буде видалено $count збережену відповідь цього вузла.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle => 'Припинити зберігати відповіді?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вимкнення видалить $count збереженої відповіді цього вузла.',
      many: 'Вимкнення видалить $count збережених відповідей цього вузла.',
      few: 'Вимкнення видалить $count збережені відповіді цього вузла.',
      one: 'Вимкнення видалить $count збережену відповідь цього вузла.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Вимкнути';

  @override
  String get telemetry_rangeVisit => 'Цей сеанс';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count днів',
      few: '$count дні',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Усі';

  @override
  String get telemetry_table => 'Таблиця';

  @override
  String get telemetry_charts => 'Графіки';

  @override
  String get telemetry_joinDots => 'З\'єднати точки';

  @override
  String telemetry_min(String value) {
    return 'Мін. $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Сер. $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Макс. $value';
  }

  @override
  String get telemetry_visitsNote => 'Пунктирна лінія позначає новий сеанс.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count позиції',
      many: '$count позицій',
      few: '$count позиції',
      one: '$count позиція',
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
    return '$label: відповідей: $count, від $min до $max, останнє значення $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Історія телеметрії';
}
