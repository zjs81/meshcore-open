// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Contactos';

  @override
  String get nav_channels => 'Canales';

  @override
  String get nav_map => 'Mapa';

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_ok => 'Aceptar';

  @override
  String get common_connect => 'Conectar';

  @override
  String get common_unknownDevice => 'Dispositivo Desconocido';

  @override
  String get common_save => 'Guardar';

  @override
  String get common_delete => 'Eliminar';

  @override
  String get common_deleteAll => 'Eliminar todo';

  @override
  String get common_close => 'Cerrar';

  @override
  String get common_done => 'Hecho';

  @override
  String get common_edit => 'Editar';

  @override
  String get common_add => 'Añadir';

  @override
  String get common_settings => 'Configuración';

  @override
  String get common_disconnect => 'Desconectar';

  @override
  String get common_connected => 'Conectado';

  @override
  String get common_disconnected => 'Desconectado';

  @override
  String get common_create => 'Crear';

  @override
  String get common_continue => 'Continuar';

  @override
  String get common_share => 'Compartir';

  @override
  String get common_copy => 'Copiar';

  @override
  String get common_retry => 'Reintentar';

  @override
  String get common_hide => 'Ocultar';

  @override
  String get common_remove => 'Eliminar';

  @override
  String get common_undo => 'Deshacer';

  @override
  String get messageStatus_sent => 'Enviado';

  @override
  String get messageStatus_delivered => 'Entregado';

  @override
  String get messageStatus_pending => 'Enviando';

  @override
  String get messageStatus_failed => 'No se pudo enviar';

  @override
  String get messageStatus_repeated => 'Escuchado repetidamente';

  @override
  String get messageStatus_failedChannel =>
      'Tu radio no pudo enviar este mensaje.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Aún no se ha escuchado a través de suficientes repetidores. Reenviado $resends de $maxResends veces.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Enviado, pero solo se ha recibido de vuelta a través de $hops de $required repetidores. Puede que haya llegado más lejos de lo que tu radio puede oír.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Enviado. Los canales no confirman la entrega, así que esto solo significa que tu radio lo ha enviado.';

  @override
  String get messageStatus_sentDirect =>
      'Enviado. Esperando la confirmación del contacto.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: 'una vez',
    );
    return 'Escuchado $_temp0. Los repetidores cercanos lo han reenviado.';
  }

  @override
  String get urlImage_enable => 'Habilitar imágenes de URL';

  @override
  String get urlImage_possible =>
      'Posible imagen de URL; actívala en Configuración.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Desactivado en la configuración de la app';

  @override
  String get common_reboot => 'Reiniciar';

  @override
  String get common_loading => 'Cargando...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Actualización automática';

  @override
  String get common_interval => 'Intervalo';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'Dirección IP';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Puerto';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'Se requiere la dirección IP.';

  @override
  String get tcpErrorPortInvalid => 'El puerto debe estar entre 1 y 65535.';

  @override
  String get tcpErrorUnsupported =>
      'El protocolo de transporte TCP no está soportado en esta plataforma.';

  @override
  String get tcpErrorTimedOut => 'La conexión TCP ha caducado.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Error en la conexión TCP: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Seleccione el dispositivo de serie detectado y conéctelo directamente a su nodo MeshCore.';

  @override
  String get usbScreenStatus => 'Seleccione un dispositivo USB';

  @override
  String get usbScreenNote =>
      'La comunicación serial a través de USB está activa en dispositivos Android compatibles y en plataformas de escritorio.';

  @override
  String get usbScreenEmptyState =>
      'No se encontraron dispositivos USB. Conecte uno y vuelva a intentar.';

  @override
  String get usbScreenEmptyStateAuto =>
      'No se encontraron dispositivos USB. Conecte uno y aparecerá aquí.';

  @override
  String get usbErrorPermissionDenied =>
      'Se denegó el permiso de acceso a través de USB.';

  @override
  String get usbErrorDeviceMissing =>
      'El dispositivo USB seleccionado ya no está disponible.';

  @override
  String get usbErrorInvalidPort => 'Seleccione un dispositivo USB válido.';

  @override
  String get usbErrorBusy =>
      'Ya se ha iniciado una solicitud de conexión USB adicional.';

  @override
  String get usbErrorNotConnected => 'No hay ningún dispositivo USB conectado.';

  @override
  String get usbErrorOpenFailed =>
      'No se pudo abrir el dispositivo USB seleccionado.';

  @override
  String get usbErrorConnectFailed =>
      'No se pudo conectar con el dispositivo USB seleccionado.';

  @override
  String get usbErrorUnsupported =>
      'La comunicación serial a través de USB no está soportada en esta plataforma.';

  @override
  String get usbErrorAlreadyActive => 'La conexión USB ya está activa.';

  @override
  String get usbErrorNoDeviceSelected =>
      'No se ha seleccionado ningún dispositivo USB.';

  @override
  String get usbErrorPortClosed => 'La conexión USB no está activa.';

  @override
  String get usbErrorConnectTimedOut =>
      'La conexión ha caducado. Asegúrese de que el dispositivo tenga el firmware USB Companion.';

  @override
  String get usbFallbackDeviceName => 'Dispositivo de serie web';

  @override
  String get usbStatus_searching => 'Buscando dispositivos USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Error al conectar mediante USB: $error';
  }

  @override
  String get scanner_scanning => 'Escaneando dispositivos...';

  @override
  String get scanner_connecting => 'Conectando...';

  @override
  String get scanner_disconnecting => 'Desconectando...';

  @override
  String get scanner_notConnected => 'No conectado';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Conectado a $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Buscando dispositivos MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Pulsa Escanear para encontrar dispositivos MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Error de conexión: $error';
  }

  @override
  String get scanner_stop => 'Detener';

  @override
  String get scanner_scan => 'Escanear';

  @override
  String get scanner_bluetoothOff => 'Bluetooth está desactivado.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Por favor, active el Bluetooth para escanear dispositivos.';

  @override
  String get scanner_browserCannotConnect =>
      'Este navegador no puede conectarse a una radio';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Abre esta página por HTTPS en Chrome o Edge en un ordenador, o en Chrome en Android. O usa la aplicación MeshCore Open.';

  @override
  String get scanner_enableBluetooth => 'Habilitar Bluetooth';

  @override
  String get scanner_getNodeTitle => '¿Necesitas un nodo nuevo?';

  @override
  String get scanner_getNodeBody =>
      'Tamaño cartera, funciona con MeshCore, GPS de doble banda, resistente al agua y 5 días de batería.';

  @override
  String get scanner_getNodeAction => 'Consíguelo aquí';

  @override
  String get scanner_getNodeDisclosure =>
      'Enlace de afiliado: cada compra apoya a MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth no está disponible en este navegador ni en este dispositivo. Conéctate por USB.';

  @override
  String get scanner_webNoAnswer =>
      'Sin respuesta de la radio. Comprueba que esté encendida, dentro del alcance y que no esté conectada a otro dispositivo. Si ya se emparejó con este dispositivo, elimínala de la configuración de Bluetooth del sistema y vuelve a intentarlo.';

  @override
  String get scanner_webPairingFailed =>
      'El emparejamiento no se completó. Vuelve a intentarlo e introduce el PIN de la radio cuando el sistema lo pida.';

  @override
  String get scanner_webPickAgain =>
      'El navegador ya no encuentra la radio. Pulsa Escanear y vuelve a seleccionarla.';

  @override
  String get device_quickSwitch => 'Cambiar rápidamente';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Configuración';

  @override
  String get settings_deviceInfo => 'Información del dispositivo';

  @override
  String get settings_appSettings => 'Configuración de la App';

  @override
  String get settings_appSettingsSubtitle =>
      'Notificaciones, mensajes y preferencias de mapa';

  @override
  String get settings_exportData => 'Exportar datos';

  @override
  String get settings_exportSubtitle => 'Marcadores y ubicaciones de contactos';

  @override
  String get backupRestore_title => 'Copia de seguridad y restauración';

  @override
  String get backupRestore_backupSubtitle =>
      'Guardar datos de la app y ajustes de radio en un archivo';

  @override
  String get backupRestore_restoreTitle => 'Restaurar copia de seguridad';

  @override
  String get backupRestore_restoreSubtitle =>
      'Cargar datos de la app y ajustes de radio desde un archivo';

  @override
  String get backupRestore_backupWarning =>
      'Las copias de seguridad pueden incluir la clave privada de tu radio, claves de canal, historial de mensajes, contraseñas guardadas y claves de API. Guarda el archivo en un lugar seguro.';

  @override
  String get backupRestore_passwordOptional =>
      'Opcional: una contraseña cifra el archivo. Sin ella, el archivo se guarda sin cifrar.';

  @override
  String get backupRestore_importUnavailable =>
      'Comprueba la contraseña o elige un archivo de copia de seguridad compatible.';

  @override
  String get backupRestore_unsupportedFile =>
      'El archivo no es una copia de seguridad compatible.';

  @override
  String get backupRestore_restoreInfo =>
      'Los elementos restaurados reemplazan lo que hay en la app y en tu radio. La mayoría de los elementos necesitan una radio conectada.';

  @override
  String get backupRestore_fileHeader => 'Archivo de copia de seguridad';

  @override
  String get backupRestore_chooseFile => 'Elegir archivo';

  @override
  String get backupRestore_chooseFileHint =>
      'Toca para abrir un archivo de copia de seguridad';

  @override
  String get backupRestore_deviceName => 'Nombre del dispositivo';

  @override
  String get backupRestore_privateKey => 'Clave privada (sensible)';

  @override
  String get backupRestore_publicKey => 'Clave pública';

  @override
  String get backupRestore_radioSettings => 'Ajustes de radio';

  @override
  String get backupRestore_regions => 'Regiones';

  @override
  String get backupRestore_location => 'Ubicación';

  @override
  String get backupRestore_contactSettings => 'Ajustes de contactos';

  @override
  String get backupRestore_privacySettings => 'Ajustes de privacidad';

  @override
  String get backupRestore_contactsData => 'Contactos';

  @override
  String get backupRestore_perContactSettings => 'Ajustes por contacto';

  @override
  String get backupRestore_contactGroups => 'Grupos de contactos';

  @override
  String get backupRestore_contactHistory => 'Historial de contactos';

  @override
  String get backupRestore_channelsData => 'Canales';

  @override
  String get backupRestore_channelFilters => 'Ajustes del filtro de mensajes';

  @override
  String get backupRestore_channelSettings => 'Ajustes de canales';

  @override
  String get backupRestore_communities => 'Comunidades';

  @override
  String get backupRestore_channelHistory => 'Historial de canales';

  @override
  String get backupRestore_appSettings => 'Ajustes de la app';

  @override
  String get backupRestore_ipfsKey => 'Clave de API de IPFS (sensible)';

  @override
  String get backupRestore_stadiaMapKey =>
      'Clave de API de Stadia Maps (sensible)';

  @override
  String get backupRestore_contacts => 'Contactos';

  @override
  String get backupRestore_discoveredContacts => 'Contactos descubiertos';

  @override
  String get backupRestore_bookmarks => 'Marcadores';

  @override
  String get backupRestore_messages => 'Mensajes';

  @override
  String get backupRestore_itemsHeader => 'Elementos';

  @override
  String get backupRestore_selectAll => 'Seleccionar todo';

  @override
  String get backupRestore_channels => 'Canales';

  @override
  String get backupRestore_backup => 'Crear copia de seguridad';

  @override
  String get backupRestore_restore => 'Restaurar seleccionados';

  @override
  String get backupRestore_backupComplete =>
      'Archivo de copia de seguridad creado.';

  @override
  String get backupRestore_restoreComplete =>
      'Restauración completada. Reconecta si restauraste la identidad de la radio.';

  @override
  String get backupRestore_missingModelsTitle => 'Modelos no descargados';

  @override
  String get backupRestore_missingModelsMessage =>
      'Los ajustes restaurados seleccionan modelos que no están disponibles en este dispositivo. ¿Descargarlos ahora?';

  @override
  String get backupRestore_downloadModels => 'Descargar modelos';

  @override
  String get backupRestore_downloading => 'Descargando…';

  @override
  String get backupRestore_cancelDownload => 'Cancelar descarga';

  @override
  String backupRestore_failed(String error) {
    return 'Falló la operación de copia de seguridad: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'El archivo de copia de seguridad supera el límite de 100 MB.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      '¿Reemplazar la identidad de la radio?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Esto reemplaza la clave privada de la radio conectada y cambia su identidad. Continúa solo si es lo que quieres.';

  @override
  String get backupRestore_confirmRestoreTitle =>
      '¿Restaurar los elementos seleccionados?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'Los elementos seleccionados reemplazan los actuales en la app y en tu radio. Esto no se puede deshacer.';

  @override
  String get settings_nodeSettings => 'Configuración del Nodo';

  @override
  String get settings_nodeName => 'Nombre del nodo';

  @override
  String get settings_nodeNameNotSet => 'No está configurado';

  @override
  String get settings_nodeNameHint => 'Introducir nombre de nodo';

  @override
  String get nodeName_info =>
      'Cada byte de tu nombre es uno menos para los mensajes de canal. Los caracteres especiales y los emojis pueden ocupar más de un byte.';

  @override
  String get nodeName_messageLength => 'Longitud del mensaje';

  @override
  String get nodeName_channelMessages => 'Mensajes de canal';

  @override
  String get nodeName_channelMessagesSubtitle => 'Reducidos por tu nombre';

  @override
  String get nodeName_directMessages => 'Mensajes directos';

  @override
  String get nodeName_directMessagesSubtitle => 'No afectados por tu nombre';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes disponibles',
      one: '$count byte disponible',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes por encima del límite',
      one: '$count byte por encima del límite',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Nombre actualizado';

  @override
  String get settings_radioSettings => 'Configuración de Radio';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frecuencia, potencia, factor de dispersión';

  @override
  String get settings_unsavedChangesMessage =>
      'Tienes cambios que no se han guardado en la radio.';

  @override
  String get settings_radioSettingsUpdated => 'Ajustes de radio actualizados';

  @override
  String get settings_radioSettingsNotApplied =>
      'La radio no aplicó esta configuración';

  @override
  String get settings_pathHashModeNotApplied =>
      'Se aplicaron los ajustes de la radio, pero la radio no confirmó el nuevo tamaño del hash de ruta';

  @override
  String get settings_regionSettings => 'Regiones';

  @override
  String get settings_regionSettingsSubtitle => 'Limitar los Flood a una zona';

  @override
  String get settings_regionEmptyExplanation =>
      'Las regiones limitan los mensajes Flood a los repetidores de una zona. Obténlas de los repetidores cercanos o añade una por su nombre.';

  @override
  String get settings_regionFetchFromRepeaters => 'Obtener de repetidores';

  @override
  String get settings_regionDefault => 'Región predeterminada';

  @override
  String get settings_regionDefaultSubtitle =>
      'Se usa en los canales sin región propia';

  @override
  String get settings_regionDefaultNone => 'Ninguna';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Predeterminada de la radio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Sin región (sin ámbito)';

  @override
  String get settings_regionRadioDefault => 'Región predeterminada de la radio';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Guardada en la radio. Los Flood enviados sin región la usan, desde esta app y desde cualquier otra app conectada a la radio.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Región predeterminada de la radio actualizada';

  @override
  String get settings_regionRadioDefaultFailed =>
      'No se pudo actualizar la región predeterminada de la radio';

  @override
  String get settings_regionManagement_screenTitle => 'Gestión de Regiones';

  @override
  String get settings_regionNameHint => 'Nombre de la región';

  @override
  String get settings_regionAddRegion => 'Añadir región';

  @override
  String get settings_regionFetchRegions => 'Obtener regiones de repetidores';

  @override
  String get settings_regionFetchRegionsFail => 'No se encontraron regiones';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Esta región ya ha sido agregada';

  @override
  String get settings_regionName => 'Nombre de la Región';

  @override
  String get settings_regionDeleted => 'Región eliminada';

  @override
  String get settings_deleteRegion => 'Eliminar Región';

  @override
  String settings_deleteRegionConfirm(String region) {
    return '¿Eliminar \"$region\" de la lista de regiones?';
  }

  @override
  String get settings_location => 'Ubicación';

  @override
  String get settings_locationSubtitle => 'Coordenadas GPS';

  @override
  String get location_coordinates => 'Coordenadas';

  @override
  String get location_coordinatesDescription =>
      'La posición de tu nodo. Se muestra en el mapa, se usa al compartir tu ubicación y se envía en los anuncios cuando la opción Ubicación de anuncio está activada (Configuración de privacidad).';

  @override
  String get location_pickOnMap => 'Elegir en el mapa';

  @override
  String get locationPicker_hint =>
      'Arrastra el mapa o toca para colocar el pin.';

  @override
  String get locationPicker_useLocation => 'Usar esta ubicación';

  @override
  String get settings_locationUpdated => 'Ubicación actualizada';

  @override
  String get settings_locationBothRequired =>
      'Introduzca tanto la latitud como la longitud.';

  @override
  String get settings_locationInvalid => 'Latitud o longitud inválidos.';

  @override
  String get settings_locationGPSEnable => 'Habilitar GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Mantiene la ubicación actualizada con el GPS de la radio.';

  @override
  String get settings_locationIntervalSec =>
      'Intervalo de actualización (segundos)';

  @override
  String get settings_locationIntervalHelper => '60 a 86399 segundos';

  @override
  String get settings_locationIntervalInvalid =>
      'El intervalo debe ser de al menos 60 segundos y menor que 86400 segundos.';

  @override
  String get settings_latitude => 'Latitud';

  @override
  String get settings_longitude => 'Longitud';

  @override
  String get settings_contactSettings => 'Configuración de contacto';

  @override
  String get settings_contactSettingsSubtitle =>
      'Configuración de cómo se agregan los contactos';

  @override
  String get settings_privacyMode => 'Modo de privacidad';

  @override
  String get settings_privacyModeSubtitle =>
      'Ocultar nombre/ubicación en anuncios';

  @override
  String get settings_privacyModeToggle =>
      'Activar el modo de privacidad para ocultar tu nombre y ubicación en los anuncios.';

  @override
  String get settings_privacyModeEnabled => 'Modo de privacidad activado';

  @override
  String get settings_privacyModeDisabled => 'Modo de privacidad desactivado';

  @override
  String get settings_privacy => 'Configuración de privacidad';

  @override
  String get settings_privacySubtitle =>
      'Controlar qué información se comparte';

  @override
  String get settings_privacySettingsDescription =>
      'Elige qué información comparte tu dispositivo con otros.';

  @override
  String get settings_denyAll => 'Denegar todo';

  @override
  String get settings_allowByContact => 'Permitir por banderas de contacto';

  @override
  String get settings_allowAll => 'Permitir todo';

  @override
  String get settings_telemetryBaseMode => 'Modo base de telemetría';

  @override
  String get settings_telemetryLocationMode =>
      'Modo de ubicación de telemetría';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Modo de entorno de telemetría';

  @override
  String get settings_telemetryPerContactHint =>
      'Para permitir un contacto específico, abre su chat y elige Configuración de contacto en el menú.';

  @override
  String get settings_advertLocation => 'Ubicación de anuncio';

  @override
  String get settings_advertLocationSubtitle => 'Incluir ubicación en anuncio';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Anuncio de cero saltos automático al actualizar GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Cuando cambie la ubicación GPS, enviar un anuncio de cero saltos (requiere ubicación en anuncio).';

  @override
  String get settings_multiAck => 'Múltiples respuestas de confirmación';

  @override
  String get settings_multiAckSubtitle =>
      'Enviar 2 confirmaciones (ACK) en lugar de 1 cuando la confirmación vuelve por una ruta directa. Más fiable, pero usa más tiempo de aire.';

  @override
  String get settings_telemetryModeUpdated => 'Modo de telemetría actualizado';

  @override
  String get settings_actions => 'Acciones';

  @override
  String get settings_deleteAllPaths => 'Eliminar todas las rutas';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Borrar el historial de rutas de la app para todos los contactos';

  @override
  String get settings_allPathsDeleted => 'Rutas eliminadas';

  @override
  String get settings_deleteAllTelemetry =>
      'Eliminar todo el historial de telemetría';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Eliminar las respuestas de telemetría guardadas de todos los nodos';

  @override
  String get settings_allTelemetryDeleted =>
      'Historial de telemetría eliminado';

  @override
  String get settings_deleteAllContacts => 'Eliminar todos los contactos';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Quitar todos los contactos guardados en la radio';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Se quitarán todos los contactos de la radio, se eliminarán el historial del chat y la telemetría y esto no se puede deshacer.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Quitando $done de $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos eliminados',
      one: '1 contacto eliminado',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Contactos actualizados';

  @override
  String get settings_rebootSent =>
      'Reinicio enviado. La radio se desconectará.';

  @override
  String get settings_sendAdvertisement => 'Enviar anuncio';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Difundir la presencia ahora';

  @override
  String get settings_advertisementSent => 'Anuncio enviado';

  @override
  String get settings_syncTime => 'Sincronizar hora';

  @override
  String get settings_syncTimeSubtitle =>
      'Establecer la hora del dispositivo con la del teléfono';

  @override
  String get settings_timeSent => 'Hora enviada a la radio';

  @override
  String get settings_radioNoReply => 'Sin respuesta de la radio';

  @override
  String get settings_refreshContacts => 'Actualizar contactos';

  @override
  String get settings_refreshContactsSubtitle =>
      'Recargar lista de contactos del dispositivo';

  @override
  String get settings_rebootDevice => 'Reiniciar dispositivo';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Reiniciar el dispositivo MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      '¿Está seguro de que desea reiniciar el dispositivo? Se desconectará.';

  @override
  String get settings_debug => 'Depurar';

  @override
  String get settings_companionDebugLog => 'Registro de depuración asociado';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Comandos, respuestas y datos brutos para protocolos BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Registro de Depuración de la App';

  @override
  String get settings_appDebugLogSubtitle =>
      'Mensajes de depuración de la aplicación';

  @override
  String get settings_about => 'Acerca de';

  @override
  String get settings_aboutTheApp => 'Acerca de la app';

  @override
  String settings_aboutLegalese(String year) {
    return 'Proyecto MeshCore Open Source $year';
  }

  @override
  String get settings_aboutDescription =>
      'Un cliente Flutter de código abierto para dispositivos MeshCore de malla LoRa.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Datos de elevación LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Proyecto';

  @override
  String get about_sourceCode => 'Código fuente';

  @override
  String get about_license => 'Licencia';

  @override
  String get about_openSourceLicenses => 'Licencias de código abierto';

  @override
  String get about_credits => 'Créditos';

  @override
  String get about_contributors => 'Colaboradores';

  @override
  String get settings_infoName => 'Nombre';

  @override
  String get settings_infoStatus => 'Estado';

  @override
  String get settings_infoBattery => 'Batería';

  @override
  String get settings_infoPublicKey => 'Clave pública';

  @override
  String get settings_publicKeyCopied => 'Clave pública copiada';

  @override
  String get settings_infoFirmware => 'Firmware';

  @override
  String get settings_presets => 'Preajustes';

  @override
  String get settings_radioParameters => 'Parámetros';

  @override
  String get settings_presetCustom => 'Personalizado';

  @override
  String get settings_frequency => 'Frecuencia (MHz)';

  @override
  String get settings_frequencyHelper => '150,0 - 2500,0 MHz';

  @override
  String get settings_frequencyInvalid => 'Frecuencia inválida (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Ancho de banda';

  @override
  String get settings_spreadingFactor => 'Factor de propagación';

  @override
  String get settings_codingRate => 'Tasa de codificación';

  @override
  String get settings_txPower => 'Potencia TX (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min a $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Potencia de TX inválida (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Modo de repetición fuera de red';

  @override
  String get settings_clientRepeatDescription =>
      'Permite que este dispositivo repita paquetes. Pensado para zonas sin cobertura de repetidores.\n\nEste modo usa un conjunto limitado de frecuencias. Al ACTIVARLO, lo más probable es que pierdas la conexión con el resto de la malla. Todos los nodos con los que hables deben usar la misma frecuencia, ancho de banda y factor de propagación (SF). Solo la tasa de codificación (CR) puede ser distinta.';

  @override
  String get settings_clientRepeatSwitch => 'Modo de repetición';

  @override
  String get settings_clientRepeatNote =>
      'Nota: Al DESACTIVARLO, se restablece la frecuencia anterior. Si después no puedes conectarte a la malla, revisa los preajustes/parámetros.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frecuencia fijada en $freq MHz para la repetición sin conexión';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'Para la comunicación fuera de la red, se requiere una frecuencia de 433, 869 o 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Error: $message';
  }

  @override
  String get appSettings_title => 'Configuración de la App';

  @override
  String get appSettings_appearance => 'Apariencia';

  @override
  String get appSettings_theme => 'Tema';

  @override
  String get appSettings_themeSystem => 'Del sistema';

  @override
  String get appSettings_themeLight => 'Claro';

  @override
  String get appSettings_themeDark => 'Oscuro';

  @override
  String get appSettings_colorTheme => 'Tema de color';

  @override
  String get appSettings_holidayAnimations =>
      'Animaciones de mensajes festivos';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Murciélagos, un pavo, Papá Noel o fuegos artificiales cuando alguien envía un saludo festivo';

  @override
  String get themes_title => 'Temas';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Colores estándar, sigue el ajuste Claro / Oscuro';

  @override
  String get themes_builtIn => 'Incluidos';

  @override
  String get themes_holidays => 'Fiestas';

  @override
  String get themes_holidayAutoSwitch => 'Cambiar automáticamente';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Usa el tema de cada fiesta desde 17 días antes hasta el día mismo';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'El tema de $holiday se activó automáticamente. Tu propio tema vuelve después de la fiesta.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Activado automáticamente';

  @override
  String get themes_myThemes => 'Mis temas';

  @override
  String get themes_myThemesEmpty =>
      'Crea tu propio tema eligiendo un fondo y un color de acento.';

  @override
  String get themes_create => 'Crear tema';

  @override
  String get themes_import => 'Importar tema';

  @override
  String get themes_importHint => 'Pega un código de tema';

  @override
  String get themes_importInvalid => 'Ese no es un código de tema válido';

  @override
  String themes_imported(String name) {
    return 'Se agregó el tema \"$name\"';
  }

  @override
  String get themes_customize => 'Personalizar una copia';

  @override
  String get themes_copyCode => 'Copiar código del tema';

  @override
  String get themes_codeCopied => 'Código del tema copiado';

  @override
  String themes_deleteConfirm(String name) {
    return '¿Eliminar el tema \"$name\"?';
  }

  @override
  String themes_copyName(String name) {
    return 'Copia de $name';
  }

  @override
  String get themes_newTitle => 'Tema nuevo';

  @override
  String get themes_editTitle => 'Editar tema';

  @override
  String get themes_name => 'Nombre';

  @override
  String get themes_nameRequired => 'Ponle un nombre a tu tema';

  @override
  String get themes_background => 'Fondo';

  @override
  String get themes_backgroundHelp => 'Un fondo oscuro crea un tema oscuro';

  @override
  String get themes_accent => 'Acento';

  @override
  String get themes_accentHelp => 'Botones, resaltados y tus burbujas de chat';

  @override
  String get themes_hexColor => 'Color hexadecimal';

  @override
  String get themes_preview => 'Vista previa';

  @override
  String get themes_previewIncoming => '¿Alguien en la malla esta noche?';

  @override
  String get themes_previewOutgoing => '¡Fuerte y claro!';

  @override
  String get themes_previewSwitch => 'Notificaciones';

  @override
  String get themes_lowContrast => 'El acento casi no se ve sobre este fondo';

  @override
  String get themes_saveAndUse => 'Guardar y usar';

  @override
  String get themes_icons => 'Iconos';

  @override
  String get themes_iconsHelp =>
      'Toca un icono para cambiarlo por otro icono o por tu propia imagen';

  @override
  String get themes_iconChanged => 'Cambiado';

  @override
  String get themes_iconSend => 'Botón de enviar';

  @override
  String get themes_iconRepeater => 'Repetidores';

  @override
  String get themes_iconRoom => 'Salas';

  @override
  String get themes_iconSensor => 'Sensores';

  @override
  String get themes_mapMarkers => 'Marcadores del mapa';

  @override
  String get themes_mapMarkersHelp =>
      'Cambia los marcadores de los nodos y el tuyo en el mapa';

  @override
  String get themes_iconUsePicture => 'Usar una imagen';

  @override
  String get themes_iconReset => 'Usar el icono predeterminado';

  @override
  String get themes_iconPictureFailed => 'No se pudo usar esa imagen';

  @override
  String get themes_exportFile => 'Exportar a archivo';

  @override
  String get themes_exportAll => 'Exportar mis temas';

  @override
  String get themes_importFile => 'Importar desde archivo';

  @override
  String get themes_pasteCode => 'Pegar código del tema';

  @override
  String get themes_exportFailed => 'No se pudieron exportar los temas';

  @override
  String themes_importFileResult(int count) {
    return 'Se importaron $count temas';
  }

  @override
  String get themes_importFileNone => 'No se encontraron temas en ese archivo';

  @override
  String get chatBackground_title => 'Fondo del chat';

  @override
  String get chatBackground_thisChatOnly => 'Solo para este chat';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Tu tema \"$name\" define el fondo en todos los chats. Desactívalo en el tema para usar este.';
  }

  @override
  String get chatBackground_none => 'Ninguno';

  @override
  String get chatBackground_picture => 'Imagen';

  @override
  String get chatBackground_choosePicture => 'Elegir una imagen';

  @override
  String get chatBackground_pictureFailed => 'No se pudo usar esa imagen';

  @override
  String get chatBackground_fade => 'Difuminado';

  @override
  String get themes_chatBackground => 'Fondo del chat';

  @override
  String get themes_chatBackgroundHelp =>
      'Se muestra en los chats que no tienen fondo propio';

  @override
  String get themes_chatBackgroundEverywhere => 'Usar en todos los chats';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'También reemplaza los fondos de chats individuales';

  @override
  String get appSettings_language => 'Idioma';

  @override
  String get appSettings_languageSystem => 'Predeterminado del sistema';

  @override
  String get appSettings_languageEn => 'Inglés';

  @override
  String get appSettings_languageFr => 'Francés';

  @override
  String get appSettings_languageEs => 'Español';

  @override
  String get appSettings_languageDe => 'Alemán';

  @override
  String get appSettings_languagePl => 'Polaco';

  @override
  String get appSettings_languageSl => 'Esloveno';

  @override
  String get appSettings_languagePt => 'Portugués (Brasil)';

  @override
  String get appSettings_languagePtPt => 'Portugués (Portugal)';

  @override
  String get appSettings_languageIt => 'Italiano';

  @override
  String get appSettings_languageZh => 'Chino';

  @override
  String get appSettings_languageSv => 'Sueco';

  @override
  String get appSettings_languageNl => 'Neerlandés';

  @override
  String get appSettings_languageSk => 'Eslovaco';

  @override
  String get appSettings_languageBg => 'Búlgaro';

  @override
  String get appSettings_languageRu => 'Ruso';

  @override
  String get appSettings_languageUk => 'Ucraniano';

  @override
  String get appSettings_languageCs => 'Checo';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 byte';

  @override
  String get repeater_pathHashModeOption1 => '1 - 2 bytes';

  @override
  String get repeater_pathHashModeOption2 => '2 - 3 bytes';

  @override
  String get repeater_pathHashModeOption3 => '3 - 4 bytes';

  @override
  String get settings_pathHashModeHelper =>
      'Tamaño del ID de cada nodo registrado en la ruta de los paquetes Flood que envía esta radio:\n\n- 1 byte: 256 IDs únicos, hasta 64 saltos. \"ab\".\n- 2 bytes: 65.000 IDs únicos, hasta 32 saltos. \"ab12\".\n- 3 bytes: 16 millones de IDs únicos, hasta 21 saltos. \"ab12cd\".\n\nLos IDs más grandes reducen las colisiones, pero los repetidores con firmware anterior a la v1.14 descartan los paquetes con IDs de 2 y 3 bytes.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Requiere el firmware $version o posterior';
  }

  @override
  String get appSettings_channelMinHops =>
      'Reenviar los mensajes de canal hasta que pasen por suficientes repetidores';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Si tu mensaje no se escucha de vuelta a través de suficientes repetidores, envíalo otra vez. Usa más tiempo de emisión.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Saltos requeridos: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return 'Reenviar hasta $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Contar también repetidores cercanos distintos';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repetidores cercanos distintos',
      one: '1 repetidor cercano',
    );
    return 'Considerar el mensaje como enviado cuando $_temp0 lo repitan, aunque no oigas que avance más.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Habilitar seguimiento de mensajes';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Mostrar metadatos detallados de enrutamiento y tiempo para los mensajes';

  @override
  String get appSettings_regionOnHopsLine => 'Región junto al número de saltos';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Mostrar la región de un mensaje de canal en la misma línea que su número de saltos en lugar de debajo.';

  @override
  String get appSettings_showCompressionIndicator => 'Indicador de compresión';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Mostrar un icono en los mensajes comprimidos con SMAZ.';

  @override
  String get appSettings_notifications => 'Notificaciones';

  @override
  String get appSettings_enableNotifications => 'Habilitar notificaciones';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Recibir notificaciones para mensajes y anuncios';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Permiso de notificación denegado';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Bloqueadas en este navegador. Permite las notificaciones de este sitio en la configuración del navegador';

  @override
  String get notificationHint_title =>
      'Recibe notificaciones de mensajes nuevos';

  @override
  String get notificationHint_body =>
      'Tu navegador te pedirá permiso para mostrar notificaciones';

  @override
  String get notificationHint_turnOn => 'Activar';

  @override
  String get appSettings_notificationsEnabled => 'Notificaciones activadas';

  @override
  String get appSettings_notificationsDisabled => 'Notificaciones desactivadas';

  @override
  String get appSettings_messageNotifications => 'Notificaciones de mensajes';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Mostrar notificación al recibir nuevos mensajes';

  @override
  String get appSettings_batteryOptimization => 'Actividad en segundo plano';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Establece MeshCore Open en \"No optimizar\" en los ajustes de batería para que los mensajes sigan llegando en segundo plano';

  @override
  String get appSettings_channelMessageNotifications =>
      'Notificaciones de mensajes del canal';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Mostrar notificación al recibir mensajes del canal';

  @override
  String get appSettings_advertisementNotifications =>
      'Notificaciones de anuncios';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Mostrar notificación cuando se descubren nuevos nodos';

  @override
  String get appLock_title => 'Bloqueo de la aplicación';

  @override
  String get appLock_enable => 'Bloquear MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'Pedir huella, rostro o código del dispositivo al abrir la aplicación';

  @override
  String get appLock_delay => 'Bloquear después de';

  @override
  String get appLock_immediately => 'Inmediatamente';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '$count minuto',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horas',
      one: '$count hora',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Desbloquear';

  @override
  String get appLock_reason => 'Desbloquear MeshCore Open';

  @override
  String get appLock_tooManyAttempts =>
      'Demasiados intentos. Inténtelo más tarde.';

  @override
  String get appLock_noScreenLock =>
      'Configure primero un bloqueo de pantalla en este dispositivo.';

  @override
  String get appLock_systemAndroid =>
      'Tu dispositivo puede bloquear aplicaciones por sí mismo. Abrir sus ajustes';

  @override
  String get appLock_systemIos =>
      'Mantén pulsado el icono de la aplicación en la pantalla de inicio y elige que se pida Face ID, Touch ID o tu código. Así también se ocultan las previsualizaciones de las notificaciones.';

  @override
  String get appSettings_messaging => 'Mensajería';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Borrar ruta al máximo de reintentos';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Restablecer la ruta guardada del contacto cuando fallen todos los intentos de envío';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Las rutas se borrarán cuando fallen todos los intentos de envío';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Las rutas no se eliminarán automáticamente.';

  @override
  String get appSettings_autoRouteRotation => 'Rotación automática de rutas';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'En cada intento directo, probar otra ruta conocida. Los intentos siguientes son Flood. Desactivado mantiene la ruta actual del contacto.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Rotación de ruta automática habilitada';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Rotación de ruta automática desactivada';

  @override
  String get appSettings_maxMessageRetries =>
      'Número máximo de reintentos de envío de mensajes';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Número de intentos de reintento antes de marcar un mensaje como fallido.';

  @override
  String appSettings_directRetries(int count) {
    return 'Intentos directos: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Cuántas veces probar una ruta conocida. Sigue disponible aunque la rotación automática esté desactivada.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Intentos Flood: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Cuántas veces usar Flood. Flood usa más tiempo de aire. Con la rotación activada, van después de los intentos directos.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Intentos de inicio de sesión: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Cuántas veces intentar iniciar sesión en un repetidor o servidor de sala antes de rendirse.';

  @override
  String get appSettings_repeatersAndRooms => 'Repetidores y salas';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Sincronizar el reloj del repetidor al iniciar sesión';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Tras un inicio de sesión correcto en un repetidor se envía clock sync. Cada repetidor puede seguir eligiendo Predeterminado, Activado o Desactivado.';

  @override
  String get appSettings_loginPasswordAutofocus =>
      'Enfocar el campo de contraseña';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'Al abrir el inicio de sesión de un repetidor o una sala, el cursor va al campo de contraseña si está vacío. Desactivado deja el diálogo visible hasta que toques el campo.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Restablecer ajustes de repetidores y salas';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Restaura los ajustes de esta sección. Las elecciones guardadas en cada repetidor se quedan.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Ajustes de repetidores y salas restablecidos';

  @override
  String get appSettings_ipfsImageLinks => 'Configuración del proveedor IPFS';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Subida de imágenes (o archivos) por URL mediante un proveedor IPFS y la pasarela predeterminada para recibir';

  @override
  String get appSettings_loadLinkImages => 'Cargar imágenes de enlaces';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Muestra las imágenes de los enlaces en los mensajes. Al cargar una imagen, tu dirección IP se comparte con el sitio que la aloja.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Mostrar imágenes de enlaces en todos los chats por defecto';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Carga las imágenes de enlaces en cada chat salvo que las hayas desactivado allí. Esto comparte tu dirección IP con los servidores de imágenes en todos los chats.';

  @override
  String get appSettings_publicIpfsGateway => 'Pasarela pública';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Desactivada';

  @override
  String get appSettings_ipfsGatewayCustom => 'Personalizada (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Proveedor de subida';

  @override
  String get appSettings_uploadIpfsGateway => 'Pasarela de subida';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Pasarela para compartir la imagen o el archivo como enlace URL. Déjala vacía para usar el formato ipfs:, que otros clientes pueden no abrir.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Endpoint de subida';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'El endpoint de la API que se usa para subir archivos';

  @override
  String get appSettings_uploadIpfsApiKey => 'Clave API de subida';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'La pasarela pública descarga las imágenes en formato ipfs:. La pasarela de subida se usa para generar los enlaces de las imágenes o archivos subidos por URL.';

  @override
  String get appSettings_battery => 'Batería';

  @override
  String get appSettings_batteryChemistry => 'Química de la batería';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Configurar por dispositivo ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Conéctate a un dispositivo para elegirlo';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2 V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2 V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3.0-4.35V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (curva de descarga)';

  @override
  String get appSettings_batteryFullReference => 'Referencia de carga completa';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Sin definir, las lecturas se usan tal como llegan';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV equivalen al 100 %';
  }

  @override
  String get appSettings_batteryFullReferenceSet => 'Usar la lectura actual';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Borrar la referencia de carga completa';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      '¿Borrar la referencia? Solo se puede tomar una nueva justo después de una carga completa.';

  @override
  String get appSettings_mapDisplay => 'Visualización del mapa';

  @override
  String get appSettings_showRepeaters => 'Mostrar repetidores';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Mostrar nodos de repetidor en el mapa';

  @override
  String get appSettings_showChatNodes => 'Mostrar nodos de chat';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Mostrar nodos de chat en el mapa';

  @override
  String get appSettings_showOtherNodes => 'Mostrar otros nodos';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Mostrar otros tipos de nodo en el mapa';

  @override
  String get appSettings_showOnlineLinks =>
      'Mostrar conexiones del mapa en línea';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Muestra líneas de conexión entre nodos del mapa en línea';

  @override
  String get appSettings_useOnlineMapForPaths =>
      'Usar el mapa en línea para las rutas';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Usar la ubicación de los repetidores del mapa en línea al reconstruir las rutas de los mensajes';

  @override
  String get appSettings_timeFilter => 'Filtro de tiempo';

  @override
  String get appSettings_timeFilterShowAll => 'Mostrar todos los nodos';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Mostrar nodos de las últimas $hours horas';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtro de tiempo del mapa';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Mostrar nodos descubiertos dentro de:';

  @override
  String get appSettings_allTime => 'Todo el tiempo';

  @override
  String get appSettings_lastHour => 'Última hora';

  @override
  String get appSettings_last6Hours => 'Últimas 6 horas';

  @override
  String get appSettings_last24Hours => 'Últimas 24 horas';

  @override
  String get appSettings_lastWeek => 'La semana pasada';

  @override
  String get appSettings_rasterTileSource => 'Fuente de teselas ráster';

  @override
  String get appSettings_stadiaEndpoint => 'Punto de acceso de Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Clave API de Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Obligatorio para usar Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configurado: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Introduce tu clave API de Stadia Maps. La aplicación la usa para solicitar teselas ráster.';

  @override
  String get appSettings_offlineMapCache => 'Caché de mapa sin conexión';

  @override
  String get appSettings_unitsTitle => 'Unidades';

  @override
  String get appSettings_unitsMetric => 'Métrico (m/km)';

  @override
  String get appSettings_unitsImperial => 'Imperial (pies/millas)';

  @override
  String get appSettings_noAreaSelected => 'No se ha seleccionado ningún área';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Área seleccionada (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Depurar';

  @override
  String get appSettings_appDebugLogging => 'Registro de Depuración de la App';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Registrar mensajes de depuración de la app para solucionar problemas';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Registro de depuración de la aplicación habilitado';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'El registro de depuración de la aplicación está desactivado';

  @override
  String get contacts_title => 'Contactos';

  @override
  String get contacts_noContacts => 'Aún no hay contactos.';

  @override
  String get contacts_contactsWillAppear =>
      'Los contactos aparecerán cuando los dispositivos anuncien.';

  @override
  String get contacts_unread => 'No leído';

  @override
  String get contacts_searchContactsNoNumber => 'Buscar contactos...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Buscar $number$str contactos...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Buscar $number$str favoritos...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Buscar $number$str usuarios...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Buscar $number$str repetidores...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Buscar $number$str servidores de sala...';
  }

  @override
  String get contacts_noUnreadContacts => 'No hay contactos sin leer';

  @override
  String get contacts_noContactsFound =>
      'No se encontraron contactos ni grupos.';

  @override
  String get contacts_storageFull =>
      'El almacenamiento de contactos del nodo está lleno. No se pueden añadir nodos nuevos hasta que se eliminen contactos.';

  @override
  String get contacts_deleteContact => 'Eliminar contacto';

  @override
  String contacts_removeConfirm(String contactName) {
    return '¿Eliminar $contactName de los contactos?';
  }

  @override
  String get contacts_removeFromContacts => 'Quitar de contactos';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName pasará a Contactos descubiertos. Se eliminarán el historial del chat y la telemetría.';
  }

  @override
  String get contacts_keepChatHistory => 'Conservar el historial del chat';

  @override
  String get contacts_remove => 'Eliminar';

  @override
  String get contacts_removeAutoAddNote =>
      'Tu radio añade automáticamente este tipo de contacto, así que volverá la próxima vez que envíe un anuncio. Desactiva la adición automática en los ajustes de Contactos para mantenerlo eliminado.';

  @override
  String get contacts_removeFailed =>
      'La radio no confirmó la eliminación. El contacto no se eliminó.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Descubiertos cercanos ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Los nodos que tu radio oye pero que aún no has añadido aparecen en Contactos descubiertos';

  @override
  String get contacts_manageRepeater => 'Gestionar repetidor';

  @override
  String get contacts_manageRoom => 'Gestionar servidor de sala';

  @override
  String get contacts_roomLogin => 'Inicio de sesión en sala';

  @override
  String get contacts_openChat => 'Abrir chat';

  @override
  String get contacts_editGroup => 'Editar grupo';

  @override
  String get contacts_deleteGroup => 'Eliminar grupo';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Eliminar $groupName?';
  }

  @override
  String get contacts_newGroup => 'Nuevo Grupo';

  @override
  String get contacts_moreOptions => 'Más opciones';

  @override
  String get contacts_searchOpen => 'Buscar contactos';

  @override
  String get contacts_searchClose => 'Cerrar búsqueda';

  @override
  String get contacts_groupName => 'Nombre del grupo';

  @override
  String get contacts_groupNameRequired => 'El nombre del grupo es obligatorio';

  @override
  String get contacts_groupNameReserved =>
      'Este nombre de grupo está reservado';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'El grupo \"$name\" ya existe';
  }

  @override
  String get contacts_filterContacts => 'Filtrar contactos...';

  @override
  String get contacts_noContactsMatchFilter =>
      'No hay contactos que coincidan con tu filtro';

  @override
  String get contacts_noMembers => 'No miembros';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Miembros actuales ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Añadir contactos';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Quitar a $name del grupo';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Añadir a $name al grupo';
  }

  @override
  String get contacts_lastSeenNow => 'Reciente';

  @override
  String get contacts_lastSeenNever => 'aún no se ha oído';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 hora';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours horas';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 día';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days días';
  }

  @override
  String get contact_info => 'Información de contacto';

  @override
  String get contact_settings => 'Configuración de contacto';

  @override
  String get contact_telemetry => 'Telemetría';

  @override
  String get contact_lastSeen => 'Visto por última vez';

  @override
  String get contact_clearChat => 'Borrar chat';

  @override
  String get contact_teleBase => 'Base de Telemetría';

  @override
  String get contact_teleBaseSubtitle =>
      'Permitir el intercambio de nivel de batería y telemetría básica';

  @override
  String get contact_teleLoc => 'Ubicación de telemetría';

  @override
  String get contact_teleLocSubtitle =>
      'Permitir el intercambio de datos de ubicación';

  @override
  String get contact_teleEnv => 'Entorno de Telemetría';

  @override
  String get contact_teleEnvSubtitle =>
      'Permitir el intercambio de datos de sensores de entorno';

  @override
  String get channels_title => 'Canales';

  @override
  String get channels_noChannelsConfigured => 'No se han configurado canales';

  @override
  String get channels_addPublicChannel => 'Añadir Canal Público';

  @override
  String get channels_searchChannels => 'Buscar canales...';

  @override
  String get channels_noChannelsFound => 'No se encontraron canales';

  @override
  String channels_channelIndex(int index) {
    return 'Canal $index';
  }

  @override
  String get channels_public => 'Público';

  @override
  String channels_via(String path) {
    return 'vía $path';
  }

  @override
  String get channels_private => 'Privado';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Unirse a una existente';

  @override
  String get channels_addSectionCreate => 'Crear una nueva';

  @override
  String get channels_dragToReorder => 'Arrastra para reordenar';

  @override
  String get channels_editChannel => 'Editar canal';

  @override
  String get channels_notificationSettings => 'Configuración de notificaciones';

  @override
  String get channels_notifyAll => 'Todos los mensajes';

  @override
  String get channels_notifyMentionsOnly => 'Solo menciones';

  @override
  String get channels_notifyNone => 'Silenciado';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notificaciones: $mode';
  }

  @override
  String get channels_muteChannel => 'Silenciar canal';

  @override
  String get channels_unmuteChannel => 'Activar canal';

  @override
  String get channels_markRead => 'Marcar como leído';

  @override
  String get channels_markedRead => 'Canal marcado como leído';

  @override
  String get channels_markAllRead => 'Marcar todos como leídos';

  @override
  String get channels_markAllReadConfirm =>
      '¿Marcar todos los canales como leídos? Esto no se puede deshacer.';

  @override
  String get channels_deleteChannel => 'Eliminar canal';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Eliminar \"$name\"? Esto no se puede deshacer.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'No se pudo eliminar el canal \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Canal \"$name\" eliminado';
  }

  @override
  String get channels_addChannel => 'Añadir Canal';

  @override
  String get channels_channelIndexLabel => 'Índice de Canal';

  @override
  String get channels_channelName => 'Nombre del canal';

  @override
  String get channels_usePublicChannel => 'Usar Canal Público';

  @override
  String get channels_standardPublicPsk => 'PSK estándar público';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Generar PSK aleatorio';

  @override
  String get channels_enterChannelName =>
      'Por favor, introduce un nombre de canal';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK debe ser de 32 caracteres hexadecimales.';

  @override
  String channels_channelAdded(String name) {
    return 'Canal \"$name\" añadido';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Editar Canal $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Configuración de Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Lista de sustituciones';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Editar la configuración JSON de sustitución de caracteres';

  @override
  String get channels_cyr2latSettingsDialogHint => 'Mapa JSON de sustituciones';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON incorrecto: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Canal \"$name\" actualizado';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Añadir perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nombre del perfil';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'El nombre del perfil no puede estar vacío';

  @override
  String get settings_cyr2latProfileAdded => 'Perfil añadido correctamente';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Perfil actualizado correctamente';

  @override
  String get settings_cyr2latProfileEdit => 'Editar perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Eliminar perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Perfil eliminado correctamente';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return '¿Está seguro de que desea eliminar el perfil \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Canal público añadido';

  @override
  String get channels_noFreeSlots => 'Todos los espacios de canal están en uso';

  @override
  String get channels_sortBy => 'Ordenar por';

  @override
  String get channels_sortManual => 'Manual';

  @override
  String get channels_sortAZ => 'De la A a la Z';

  @override
  String get channels_sortLatestMessages => 'Últimos mensajes';

  @override
  String get channels_sortUnread => 'Sin leer';

  @override
  String get channels_createPrivateChannel => 'Crear un Canal Privado';

  @override
  String get channels_createPrivateChannelDesc =>
      'Cifrado con una clave secreta.';

  @override
  String get channels_joinPrivateChannel => 'Únete a un Canal Privado';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Introducir manualmente una clave secreta.';

  @override
  String get channels_joinPublicChannel => 'Únete al Canal Público';

  @override
  String get channels_joinPublicChannelDesc =>
      'Cualquiera puede unirse a este canal.';

  @override
  String get channels_joinHashtagChannel => 'Únete a un Canal con Hashtag';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Cualquiera puede unirse a los canales de hashtag.';

  @override
  String get channels_scanQrCode => 'Escanear un Código QR';

  @override
  String get channels_scanQrCodeComingSoon => 'Próximamente';

  @override
  String get channels_scanQrCodeDesc =>
      'Únete a un canal o comunidad con su código QR.';

  @override
  String get channels_scanQrInstructions =>
      'Apunta la cámara a un código QR de canal o comunidad';

  @override
  String get channels_invalidQrCode =>
      'No es un código QR de canal o comunidad de MeshCore';

  @override
  String get channels_qrAddFailed =>
      'No se pudo añadir el canal ni unirse a la comunidad';

  @override
  String get channels_joinChannelTitle => 'Unirse al canal';

  @override
  String channels_joinChannelConfirm(String name) {
    return '¿Añadir \"$name\" a tu radio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" ya está en tu radio';
  }

  @override
  String get channels_enterHashtag => 'Introducir hashtag';

  @override
  String get channels_hashtagHint => 'ej. #equipo';

  @override
  String channels_regionSetTo(String region) {
    return 'Región: $region';
  }

  @override
  String get channels_regionNotSet => 'Región: ninguna';

  @override
  String get channels_regionSelect_Title => 'Seleccione una región';

  @override
  String get channels_clearRegion => 'Zona despejada';

  @override
  String get channels_regionDefaultSuffix => '(predeterminada)';

  @override
  String get channels_regionRadioDefaultSuffix =>
      '(predeterminada de la radio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Esta radio envía los Flood sin región en su región predeterminada: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Los mensajes Flood de este canal solo los reenviarán los repetidores de la región seleccionada.';

  @override
  String get channels_regionEmpty => 'Aún no hay regiones.';

  @override
  String get channels_manageRegions => 'Gestionar regiones';

  @override
  String get chat_noMessages => 'Aún no hay mensajes';

  @override
  String get chatSearch_tooltip => 'Buscar mensajes';

  @override
  String get chatSearch_hint => 'Buscar mensajes';

  @override
  String get chatSearch_close => 'Cerrar búsqueda';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'No hay mensajes coincidentes';

  @override
  String get chatSearch_noResultsHint =>
      'Prueba con otra palabra o revisa la ortografía';

  @override
  String get chatSearch_jumpFailed => 'No se encontró ese mensaje en el chat';

  @override
  String get chat_sendMessage => 'Enviar mensaje';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Enviar un mensaje a $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Enviar un mensaje para comenzar';

  @override
  String get chat_originalMessageNotFound => 'Mensaje original no encontrado';

  @override
  String chat_replyingTo(String name) {
    return 'Responder a $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Responder a $name';
  }

  @override
  String get chat_location => 'Ubicación';

  @override
  String get chat_typeMessage => 'Escribe un mensaje...';

  @override
  String get chat_futureTimestampWarning =>
      'La hora de este mensaje está en el futuro, por lo que el reloj del remitente puede estar mal. Se muestra en el orden en que llegó.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Mensaje demasiado largo (máximo $maxBytes bytes).';
  }

  @override
  String get chat_messageCopied => 'Mensaje copiado';

  @override
  String get chat_messageDeleted => 'Mensaje borrado';

  @override
  String get chat_bookmark => 'Guardar marcador';

  @override
  String get chat_removeBookmark => 'Quitar marcador';

  @override
  String get chat_showBookmarks => 'Mostrar marcadores';

  @override
  String get bookmarks_title => 'Marcadores';

  @override
  String get bookmarks_empty => 'No hay mensajes con marcador';

  @override
  String get bookmarks_channel => 'Canal';

  @override
  String get bookmarks_contact => 'Contacto';

  @override
  String get bookmarks_remove => 'Quitar marcador';

  @override
  String get bookmarks_removeConfirmTitle => 'Quitar marcador';

  @override
  String get bookmarks_removeConfirmMessage =>
      '¿Quitar este mensaje de sus marcadores?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Quitar marcadores';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return '¿Quitar $count mensajes de sus marcadores?';
  }

  @override
  String get chat_selectMessages => 'Seleccionar mensajes';

  @override
  String chat_selectedCount(int count) {
    return '$count seleccionados';
  }

  @override
  String get chat_selectAll => 'Seleccionar todo';

  @override
  String get chat_clearSelection => 'Borrar selección';

  @override
  String get chat_deleteSelectedTitle => '¿Borrar mensajes?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Borrar $count mensajes de este dispositivo?',
      one: '¿Borrar 1 mensaje de este dispositivo?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes borrados',
      one: '1 mensaje borrado',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes marcados como spam',
      one: '1 mensaje marcado como spam',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes marcados como no spam',
      one: '1 mensaje marcado como no spam',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Reintentando…';

  @override
  String chat_retryCount(int current, int max) {
    return 'Reintentar $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Seleccionar acción de envío';

  @override
  String get chat_sendGif => 'Enviar GIF';

  @override
  String get chat_shareMyLocation => 'Compartir mi ubicación';

  @override
  String get chat_noRadioLocation => 'Tu radio no tiene una ubicación definida';

  @override
  String get chat_removeGif => 'Quitar GIF';

  @override
  String get chat_cancelReply => 'Cancelar respuesta';

  @override
  String get chat_sendImageLora => 'Enviar imagen de baja resolución por radio';

  @override
  String get chat_sendImageIpfs => 'Enviar imagen o archivo por IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Error al subir a IPFS: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Configura primero un proveedor de subida IPFS en Configuración de la app.';

  @override
  String get chat_ipfsSelectedFileEmpty =>
      'El archivo seleccionado está vacío.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'El endpoint de subida IPFS debe ser una dirección completa http:// o https://. Compruébalo en Configuración de la app.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata necesita una clave API o un JWT. Añádelo en Configuración de la app.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase necesita un token de API. Añádelo en Configuración de la app.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'El endpoint de subida de Kubo debe terminar en /api/v0/add. Compruébalo en Configuración de la app.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'No hay espacio suficiente para el enlace de la imagen. Acorta tu mensaje e inténtalo de nuevo.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Enlace de imagen añadido, pero el mensaje ahora es demasiado largo. Acórtalo antes de enviarlo.';

  @override
  String get chat_imagePickFailed => 'No se pudo abrir esa imagen';

  @override
  String get chat_receivedGif => 'Recibido un GIF';

  @override
  String get chat_reply => 'Responder';

  @override
  String get chat_resend => 'Reenviar';

  @override
  String get chat_resendSelectedTitle => '¿Reenviar mensajes?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '¿Reenviar los $count mensajes salientes seleccionados a este contacto?',
      one: '¿Reenviar el mensaje saliente seleccionado a este contacto?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Añadir Reacción';

  @override
  String get chat_me => 'Yo';

  @override
  String get reaction_report => 'Reacciones con Emoji';

  @override
  String get emojiCategorySmileys => 'Emoticones';

  @override
  String get emojiCategoryGestures => 'Gestos';

  @override
  String get emojiCategoryHearts => 'Corazones';

  @override
  String get emojiCategoryObjects => 'Objetos';

  @override
  String get gifPicker_title => 'Elegir un GIF';

  @override
  String get gifPicker_searchHint => 'Buscar GIFs...';

  @override
  String get gifPicker_poweredBy => 'Con tecnología de GIPHY';

  @override
  String get gifPicker_noGifsFound => 'No se encontraron GIFs';

  @override
  String get gifPicker_failedLoad => 'No se pudo cargar los GIFs';

  @override
  String get gifPicker_failedSearch => 'No se encontraron GIFs';

  @override
  String get gifPicker_noInternet => 'No hay conexión a internet';

  @override
  String get debugLog_appTitle => 'Registro de Depuración de la App';

  @override
  String get debugLog_bleTitle => 'Registro de Depuración BLE';

  @override
  String get debugLog_copyLog => 'Copiar registro';

  @override
  String get debugLog_clearLog => 'Borrar registro';

  @override
  String get debugLog_copied => 'Registro de depuración copiado';

  @override
  String get debugLog_bleCopied => 'Registro BLE copiado';

  @override
  String get debugLog_noEntries => 'Aún no hay registros de depuración.';

  @override
  String get debugLog_enableInSettings =>
      'Habilitar el registro de depuración de la aplicación en la configuración';

  @override
  String get debugLog_frames => 'Marcos';

  @override
  String get debugLog_rawLogRx => 'Registro bruto RX';

  @override
  String get debugLog_noBleActivity => 'Aún no hay actividad BLE';

  @override
  String debugFrame_length(int count) {
    return 'Longitud del Marco: $count bytes';
  }

  @override
  String debugFrame_command(String value) {
    return 'Comando: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Mensaje de Texto:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Destino PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Marca de tiempo: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Banderas: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Tipo de texto: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Plano';

  @override
  String debugFrame_text(String text) {
    return '- Texto: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Volcado hexadecimal:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'saltos',
      one: 'salto',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Eliminar ruta';

  @override
  String get chat_noPathHistoryYet =>
      'Aún no hay historial de rutas.\nEnvía un mensaje para descubrir rutas.';

  @override
  String get chat_pathCleared =>
      'Ruta borrada. El siguiente mensaje redescubrirá la ruta.';

  @override
  String get chat_fullPath => 'Ruta completa';

  @override
  String get routing_title => 'Enrutamiento';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Manual';

  @override
  String get routing_modeDirect => 'Directo';

  @override
  String get routing_modeAutoHint =>
      'Selecciona automáticamente la mejor ruta conocida y, si no hay ninguna, usa el modo Flood.';

  @override
  String get routing_modeFloodHint =>
      'Transmite por todos los repetidores. Es la opción más fiable, pero usa más tiempo de aire.';

  @override
  String get routing_modeManualHint =>
      'Siempre sigue exactamente la ruta que has definido.';

  @override
  String get routing_modeDirectHint =>
      'Envía siempre directamente a este contacto, sin saltos de repetidor. Úselo cuando esté al alcance de la radio.';

  @override
  String get routing_currentRoute => 'Ruta actual';

  @override
  String get routing_directNoHops => 'Directo — sin saltos de repetidor';

  @override
  String get routing_noPathYet =>
      'Aún no hay una ruta. El siguiente mensaje usará Flood hasta que se descubra una ruta.';

  @override
  String get routing_floodBroadcast => 'Transmisión por todos los repetidores';

  @override
  String get routing_editPath => 'Editar ruta';

  @override
  String get routing_forgetPath => 'Olvidar ruta';

  @override
  String get routing_knownPaths => 'Rutas conocidas';

  @override
  String get routing_knownPathsHint => 'Toca una ruta para cambiar a ella.';

  @override
  String get routing_inUse => 'En uso';

  @override
  String get routing_qualityStrong => 'Primer salto fuerte';

  @override
  String get routing_qualityGood => 'Primer salto bueno';

  @override
  String get routing_qualityFair => 'Primer salto aceptable';

  @override
  String get routing_qualityWorked => 'Ha entregado';

  @override
  String get routing_qualityFlood => 'Escuchado vía Flood';

  @override
  String get routing_qualityUntested => 'Sin probar';

  @override
  String routing_lastWorked(String when) {
    return 'funcionó $when';
  }

  @override
  String get routing_neverWorked => 'nunca confirmado';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes entregados, $failures fallidos';
  }

  @override
  String get routing_floodDelivery => 'Entrega Flood';

  @override
  String get pathEditor_title => 'Crear ruta';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count de 64 saltos';
  }

  @override
  String get pathEditor_noHops =>
      'Aún no se han añadido saltos. Toca los repetidores de abajo para añadirlos en orden, o guarda la ruta sin saltos para enviarla directamente.';

  @override
  String get pathEditor_addHops => 'Añadir los saltos en orden';

  @override
  String get pathEditor_searchRepeaters => 'Buscar repetidores';

  @override
  String get pathEditor_advancedHex =>
      'Avanzado: ruta hexadecimal sin procesar';

  @override
  String get pathEditor_hexLabel => 'Prefijos hexadecimales';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count caracteres hexadecimales por salto, separados por comas.';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Inválido: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Máximo 64 saltos';

  @override
  String get pathEditor_usePath => 'Usar esta ruta';

  @override
  String get pathEditor_removeHop => 'Eliminar salto';

  @override
  String get pathEditor_unknownHop => 'Repetidor desconocido';

  @override
  String get chat_pathSavedLocally =>
      'Guardado localmente. Conéctate para sincronizar.';

  @override
  String get chat_pathDeviceConfirmed => 'Dispositivo confirmado.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Dispositivo aún no confirmado.';

  @override
  String get chat_type => 'Tipo';

  @override
  String get chat_path => 'Ruta';

  @override
  String get chat_viewPathOnMap => 'Ver la ruta en el mapa';

  @override
  String get chat_publicKey => 'Clave pública';

  @override
  String get chat_floodForced => 'Flood (forzado)';

  @override
  String get chat_directForced => 'Directo (forzado)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'saltos (forzados)',
      one: 'salto (forzado)',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_floodAuto => 'Flood (automático)';

  @override
  String get chat_direct => 'Directo';

  @override
  String get chat_poiShared => 'Punto de interés compartido';

  @override
  String get contactShare_headerOutgoing => 'Compartiste un contacto';

  @override
  String get contactShare_headerIncoming => 'Compartió un contacto';

  @override
  String get contactShare_add => 'Añadir contacto';

  @override
  String get contactShare_adding => 'Añadiendo contacto...';

  @override
  String get contactShare_saved => 'Guardado';

  @override
  String get contactShare_addAgain => 'Añadir de nuevo';

  @override
  String get contactShare_isYou => 'Eres tú';

  @override
  String get contactShare_shareAction => 'Compartir contacto';

  @override
  String get contactShare_pickerTitle => 'Compartir un contacto';

  @override
  String get contactShare_myContact => 'Mi contacto';

  @override
  String get contactShare_searchHint => 'Buscar contactos';

  @override
  String get contactShare_noContacts => 'No se encontraron contactos';

  @override
  String contactShare_preview(String name) {
    return 'Contacto compartido: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Compartió un contacto: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Sin leer: $count';
  }

  @override
  String get chat_markAsUnread => 'Marcar como no leído';

  @override
  String get chat_newMessages => 'Nuevos mensajes';

  @override
  String get chat_today => 'Hoy';

  @override
  String get chat_yesterday => 'Ayer';

  @override
  String get chat_openLink => '¿Abrir enlace?';

  @override
  String get chat_openLinkConfirmation =>
      '¿Quieres abrir este enlace en tu navegador?';

  @override
  String get chat_open => 'Abrir';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'No se pudo abrir el enlace: $url';
  }

  @override
  String get chat_invalidLink => 'Formato de enlace no válido';

  @override
  String get map_title => 'Mapa de nodos';

  @override
  String get map_searchHint => 'Buscar por nombre o ID del nodo';

  @override
  String get map_activity => 'Actividad';

  @override
  String get map_online => 'En línea';

  @override
  String get map_recent => 'Reciente';

  @override
  String get map_stale => 'Antiguo; pasado de fecha';

  @override
  String get map_visible => 'Visible';

  @override
  String get map_hidden => 'Oculto';

  @override
  String get map_centerOnNode => 'Enfocar en el nodo';

  @override
  String get map_centerOnMe => 'Centrar en mi ubicación';

  @override
  String get map_details => 'Detalles';

  @override
  String map_contactRemoved(String name) {
    return '$name quitado de contactos';
  }

  @override
  String get map_noGps => 'Sin GPS';

  @override
  String get map_noResults => 'No se encontraron nodos coincidentes.';

  @override
  String get map_lineOfSight => 'Línea de visión';

  @override
  String get map_losScreenTitle => 'Línea de visión';

  @override
  String get map_noNodesWithLocation => 'No hay nodos con datos de ubicación';

  @override
  String get map_noNodesLocationHint =>
      'No hay nodos con una ubicación reciente. Amplía el filtro de tiempo o define tu ubicación en Configuración.';

  @override
  String get map_nodesNeedGps =>
      'Los nodos necesitan compartir sus coordenadas GPS\npara aparecer en el mapa';

  @override
  String map_nodesCount(int count) {
    return 'Nodos: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pines: $count';
  }

  @override
  String get map_chat => 'Chat';

  @override
  String get map_repeater => 'Repetidor';

  @override
  String get map_room => 'Sala';

  @override
  String get map_sensor => 'Sensor';

  @override
  String get map_pinDm => 'Marcador (DM)';

  @override
  String get map_pinPrivate => 'Pin (privado)';

  @override
  String get map_pinPublic => 'Pin (público)';

  @override
  String get map_lastSeen => 'Última vez visto';

  @override
  String get map_from => 'De';

  @override
  String get map_source => 'Fuente';

  @override
  String get map_flags => 'Banderas';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Ruta';

  @override
  String get map_location => 'Ubicación';

  @override
  String get map_estLocation => 'Ubicación est.';

  @override
  String get map_publicKey => 'Clave pública';

  @override
  String get map_publicKeyPrefixHint => 'e.g. ab12';

  @override
  String get map_shareMarkerHere => 'Compartir marcador aquí';

  @override
  String get map_setAsMyLocation => 'Establecer mi ubicación';

  @override
  String get map_pinLabel => 'Etiqueta del pin';

  @override
  String get map_label => 'Etiqueta';

  @override
  String get map_labelUpdateHint =>
      'Si usas la misma etiqueta que antes, el marcador se actualizará para los destinatarios de MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Punto de interés';

  @override
  String get map_sendToContact => 'Enviar a contacto';

  @override
  String get map_sendToChannel => 'Enviar a canal';

  @override
  String get map_noChannelsAvailable => 'No hay canales disponibles';

  @override
  String get map_publicLocationShare => 'Compartir ubicación pública';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Estás a punto de compartir una ubicación en $channelLabel. Este canal es público y cualquiera con la PSK puede verla.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Conéctate a un dispositivo para compartir marcadores';

  @override
  String get map_filterNodes => 'Filtrar nodos';

  @override
  String get map_nodeTypes => 'Tipos de nodo';

  @override
  String get map_chatNodes => 'Nodos de chat';

  @override
  String get map_repeaters => 'Repetidores';

  @override
  String get map_otherNodes => 'Otros nodos';

  @override
  String get map_showOnlineLinks => 'Mostrar conexiones del mapa en línea';

  @override
  String get map_showOverlaps => 'Superposiciones de tecla repetidora';

  @override
  String get map_keyPrefix => 'Prefijo de clave';

  @override
  String get map_filterByKeyPrefix => 'Filtrar por prefijo clave';

  @override
  String get map_publicKeyPrefix => 'Prefijo de clave pública';

  @override
  String get map_markers => 'Marcadores';

  @override
  String get map_showSharedMarkers => 'Mostrar marcadores compartidos';

  @override
  String get map_showGuessedLocations =>
      'Mostrar las ubicaciones estimadas de los nodos.';

  @override
  String get map_clusterNodes => 'Agrupar los nodos cercanos';

  @override
  String get map_groupChip => 'Agrupar';

  @override
  String get map_clusterNodesSubtitle =>
      'Al alejar el zoom, mostrar los nodos cercanos en un único círculo numerado';

  @override
  String get map_showDiscoveryContacts => 'Mostrar contactos de descubrimiento';

  @override
  String get map_guessedLocation => 'Ubicación estimada';

  @override
  String get map_lastSeenTime => 'Hora de última vez visto';

  @override
  String get map_sharedPin => 'Pin compartido';

  @override
  String get map_sharedAt => 'Compartido';

  @override
  String get map_joinRoom => 'Unirse a la sala';

  @override
  String get map_manageRepeater => 'Gestionar repetidor';

  @override
  String get map_manageServer => 'Gestionar el servidor';

  @override
  String get map_tapToAdd => 'Toque los nodos para añadirlos a la ruta.';

  @override
  String get map_runTrace => 'Ejecutar traza de ruta';

  @override
  String get map_runTraceWithReturnPath => 'Volver por la misma ruta.';

  @override
  String get map_removeLast => 'Eliminar último';

  @override
  String get map_pathTraceCancelled => 'Traza de ruta cancelada.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Toca más nodos para añadir saltos, elige cómo vuelve la traza y toca Ejecutar traza de ruta.';

  @override
  String get map_pathTraceModeRoundTrip => 'Ida y vuelta';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'La traza sale por estos saltos y vuelve por el mismo camino.';

  @override
  String get map_pathTraceModeAsEntered => 'Tal como se introdujo';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'La traza sigue estos saltos exactamente. Añade tú mismo los saltos de vuelta hacia ti.';

  @override
  String get map_pathTraceViewLast => 'Ver último resultado';

  @override
  String get manualTrace_menuItem => 'Traza de ruta por hashes';

  @override
  String get manualTrace_inputLabel => 'Hashes de repetidores';

  @override
  String manualTrace_helper(String example) {
    return 'Ejemplo: $example. Separa con comas o espacios.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Saltos ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Nodo desconocido';

  @override
  String get manualTrace_enterHashes => 'Introduce los hashes';

  @override
  String get manualTrace_run => 'Ejecutar traza de ruta';

  @override
  String get manualTrace_notConnected =>
      'Conéctate a una radio para ejecutar una traza';

  @override
  String get manualTrace_errorInvalidHex =>
      'Solo se permiten caracteres hexadecimales (0-9, A-F)';

  @override
  String get manualTrace_errorOddLength =>
      'Cada hash necesita un número par de caracteres hexadecimales, acorde al tamaño del salto';

  @override
  String get manualTrace_errorMixedWidths =>
      'Todos los hashes deben tener la misma longitud';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Los hashes deben ser de 1, 2 o 3 bytes (2, 4 o 6 caracteres hexadecimales)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'La ruta es demasiado larga (máximo $max bytes)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Demasiados saltos para trazar en una sola solicitud. Quita algunos saltos o elige «Tal como se introdujo».';

  @override
  String get mapCache_title => 'Caché de mapa sin conexión';

  @override
  String get mapCache_selectAreaFirst =>
      'Selecciona primero un área para almacenar en caché';

  @override
  String get mapCache_noTilesToDownload =>
      'No hay teselas para descargar para esta área.';

  @override
  String get mapCache_downloadTilesTitle => 'Descargar teselas';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return '¿Descargar $count teselas para uso sin conexión?';
  }

  @override
  String get mapCache_downloadAction => 'Descargar';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Teselas almacenadas: $count';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Teselas almacenadas: $downloaded ($failed fallidas)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Borrar caché sin conexión';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      '¿Eliminar todas las teselas del mapa almacenadas en caché?';

  @override
  String get mapCache_offlineCacheCleared => 'Caché sin conexión borrada';

  @override
  String get mapCache_noAreaSelected => 'No se ha seleccionado ningún área';

  @override
  String get mapCache_cacheArea => 'Área de caché';

  @override
  String get mapCache_useCurrentView => 'Usar vista actual';

  @override
  String get mapCache_zoomRange => 'Rango de zoom';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Teselas estimadas: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Descargados $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Descargar teselas';

  @override
  String get mapCache_clearCacheButton => 'Borrar caché';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Descargas fallidas: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Teselas almacenadas';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Resumen de teselas almacenadas';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Las descargas masivas sin conexión están desactivadas para $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Las descargas masivas sin conexión están desactivadas para $source en esta configuración de la app.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Fuente: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Teselas almacenadas de la fuente: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Almacenadas en el área/zoom seleccionados: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Tamaño aprox. de la caché: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, S $south, E $east, O $west';
  }

  @override
  String get time_justNow => 'Justo ahora';

  @override
  String time_minutesAgo(int minutes) {
    return 'hace $minutes min.';
  }

  @override
  String time_hoursAgo(int hours) {
    return 'hace $hours h';
  }

  @override
  String time_daysAgo(int days) {
    return 'hace $days días';
  }

  @override
  String get time_hour => 'hora';

  @override
  String get time_hours => 'horas';

  @override
  String get time_day => 'día';

  @override
  String get time_days => 'días';

  @override
  String get time_week => 'semana';

  @override
  String get time_weeks => 'semanas';

  @override
  String get time_month => 'mes';

  @override
  String get time_months => 'meses';

  @override
  String get time_minutes => 'minutos';

  @override
  String get time_allTime => 'Todo el tiempo';

  @override
  String get dialog_disconnect => 'Desconectar';

  @override
  String get dialog_disconnectConfirm =>
      '¿Está seguro de que desea desconectarse de este dispositivo?';

  @override
  String get login_repeaterLogin => 'Inicio de sesión del repetidor';

  @override
  String get login_roomLogin => 'Inicio de sesión en la sala';

  @override
  String get login_password => 'Contraseña';

  @override
  String get login_enterPassword => 'Introduce la contraseña';

  @override
  String get login_showPassword => 'Mostrar contraseña';

  @override
  String get login_hidePassword => 'Ocultar contraseña';

  @override
  String get login_savePassword => 'Guardar contraseña';

  @override
  String get login_savePasswordSubtitle =>
      'La contraseña se guardará en este dispositivo';

  @override
  String get login_repeaterDescription =>
      'Introduce la contraseña del repetidor para acceder como invitado o administrador.';

  @override
  String get login_roomDescription =>
      'Introduce la contraseña de la sala para acceder como invitado o administrador.';

  @override
  String get login_advanced => 'Avanzado';

  @override
  String get login_routing => 'Enrutamiento';

  @override
  String get login_routingMode => 'Modo de enrutamiento';

  @override
  String get login_autoUseSavedPath => 'Auto (usar la ruta guardada)';

  @override
  String get login_forceFloodMode => 'Forzar modo Flood';

  @override
  String get login_managePaths => 'Gestionar rutas';

  @override
  String get login_login => 'Iniciar sesión';

  @override
  String login_attempt(int current, int max) {
    return 'Intento $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Error de inicio de sesión: $error';
  }

  @override
  String get login_failedMessage =>
      'El inicio de sesión ha fallado. La contraseña es incorrecta o el repetidor no está disponible.';

  @override
  String get common_reload => 'Recargar';

  @override
  String get common_clear => 'Borrar';

  @override
  String get common_reset => 'Restablecer';

  @override
  String get common_clearSearch => 'Borrar búsqueda';

  @override
  String get path_currentPathLabel => 'Ruta actual';

  @override
  String get path_noRepeatersFound =>
      'No se encontraron repetidores ni servidores de sala.';

  @override
  String get repeater_management => 'Gestión de repetidores';

  @override
  String get room_management => 'Administración del servidor de sala';

  @override
  String get repeater_guest => 'Información sobre repetidores';

  @override
  String get room_guest => 'Información del servidor';

  @override
  String get repeater_managementTools => 'Herramientas de gestión';

  @override
  String get repeater_guestTools => 'Herramientas para invitados';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'INVITADO';

  @override
  String get repeater_status => 'Estado';

  @override
  String get repeater_statusSubtitle =>
      'Ver el estado, las estadísticas y los vecinos del repetidor';

  @override
  String get repeater_telemetry => 'Telemetría';

  @override
  String get repeater_telemetrySubtitle =>
      'Ver la telemetría de los sensores y las estadísticas del sistema';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Enviar comandos al repetidor';

  @override
  String get repeater_neighbors => 'Vecinos';

  @override
  String get repeater_neighborsSubtitle => 'Ver vecinos Zero Hop.';

  @override
  String get repeater_settings => 'Configuración';

  @override
  String get repeater_settingsSubtitle => 'Configurar parámetros del repetidor';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Sincronización del reloj después de iniciar sesión';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Predeterminado sigue Repetidores y salas en Ajustes. Activado y Desactivado valen solo para este repetidor.';

  @override
  String get repeater_clockSyncDefault => 'Predeterminado';

  @override
  String get repeater_clockSyncOn => 'Activado';

  @override
  String get repeater_clockSyncOff => 'Desactivado';

  @override
  String get repeater_statusTitle => 'Estado del Repetidor';

  @override
  String get repeater_routingMode => 'Modo de enrutamiento';

  @override
  String get repeater_refresh => 'Actualizar';

  @override
  String get repeater_statusRequestTimeout =>
      'Se agotó el tiempo de espera de la solicitud de estado.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Error al cargar el estado: $error';
  }

  @override
  String get repeater_systemInformation => 'Información del sistema';

  @override
  String get repeater_battery => 'Batería';

  @override
  String get repeater_clockAtLogin => 'Reloj (al inicio de sesión)';

  @override
  String get repeater_uptime => 'Tiempo de actividad';

  @override
  String get repeater_queueLength => 'Longitud de la cola';

  @override
  String get repeater_debugFlags => 'Banderas de depuración';

  @override
  String get repeater_radioStatistics => 'Estadísticas de radio';

  @override
  String get repeater_lastRssi => 'Último RSSI';

  @override
  String get repeater_lastSnr => 'Último SNR';

  @override
  String get repeater_noiseFloor => 'Nivel de ruido';

  @override
  String get repeater_txAirtime => 'Tiempo de aire TX';

  @override
  String get repeater_rxAirtime => 'Tiempo de aire RX';

  @override
  String get repeater_chanUtil => 'Utilización del canal';

  @override
  String get repeater_packetStatistics => 'Estadísticas de paquetes';

  @override
  String get repeater_sent => 'Enviados';

  @override
  String get repeater_received => 'Recibidos';

  @override
  String get repeater_duplicates => 'Duplicados';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days días ${hours}h $minutes min $seconds s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h $minutes min $seconds s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Directo: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Directo: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Directo: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Total: $total';
  }

  @override
  String get repeater_settingsTitle => 'Ajustes del repetidor';

  @override
  String get repeater_basicSettings => 'Ajustes básicos';

  @override
  String get repeater_repeaterName => 'Nombre del repetidor';

  @override
  String get repeater_repeaterNameHelper =>
      'Nombre visible para este repetidor';

  @override
  String get repeater_adminPassword => 'Contraseña de administrador';

  @override
  String get repeater_adminPasswordHelper => 'Contraseña de acceso completo';

  @override
  String get repeater_guestPassword => 'Contraseña de invitado';

  @override
  String get repeater_guestPasswordHelper =>
      'Contraseña de acceso de solo lectura';

  @override
  String get repeater_radioSettings => 'Ajustes de radio';

  @override
  String get repeater_frequencyMhz => 'Frecuencia (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'Potencia TX';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Ancho de banda';

  @override
  String get repeater_spreadingFactor => 'Factor de propagación';

  @override
  String get repeater_codingRate => 'Tasa de codificación';

  @override
  String get repeater_locationSettings => 'Ajustes de ubicación';

  @override
  String get repeater_latitude => 'Latitud';

  @override
  String get repeater_latitudeHelper =>
      'Grados decimales (por ejemplo, 37.7749)';

  @override
  String get repeater_longitude => 'Longitud';

  @override
  String get repeater_longitudeHelper =>
      'Grados decimales (por ejemplo, -122.4194)';

  @override
  String get repeater_features => 'Funciones';

  @override
  String get repeater_packetForwarding => 'Reenvío de paquetes';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Permitir que el repetidor reenvíe paquetes';

  @override
  String get repeater_guestAccess => 'Acceso de invitado';

  @override
  String get repeater_guestAccessSubtitle =>
      'Permitir acceso de invitado de solo lectura';

  @override
  String get repeater_privacyMode => 'Modo de privacidad';

  @override
  String get repeater_privacyModeSubtitle =>
      'Ocultar nombre/ubicación en anuncios';

  @override
  String get repeater_advertisementSettings => 'Ajustes de anuncios';

  @override
  String get repeater_localAdvertInterval => 'Intervalo de anuncio local';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get repeater_floodAdvertInterval => 'Intervalo de anuncio Flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours horas';
  }

  @override
  String get repeater_encryptedAdvertInterval => 'Intervalo de anuncio cifrado';

  @override
  String get repeater_dangerZone => 'Zona de peligro';

  @override
  String get repeater_rebootRepeater => 'Reiniciar repetidor';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Reiniciar el dispositivo repetidor';

  @override
  String get repeater_rebootRepeaterConfirm =>
      '¿Está seguro de que desea reiniciar este repetidor?';

  @override
  String get repeater_regenerateIdentityKey => 'Regenerar clave de identidad';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Generar una nueva pareja de claves pública/privada';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Esto generará una nueva identidad para el repetidor. ¿Continuar?';

  @override
  String get repeater_eraseFileSystem => 'Borrar sistema de archivos';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formatear el sistema de archivos del repetidor';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'ADVERTENCIA: Esto borrará todos los datos del repetidor. ¡Esto no se puede deshacer!';

  @override
  String get repeater_eraseSerialOnly =>
      'Borrar solo está disponible a través de la consola serie.';

  @override
  String repeater_commandSent(String command) {
    return 'Comando enviado: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Error al enviar el comando: $error';
  }

  @override
  String get repeater_confirm => 'Confirmar';

  @override
  String get repeater_settingsSaved => 'Ajustes guardados correctamente';

  @override
  String get repeater_rxGain => 'Ganancia RX';

  @override
  String get repeater_rxGainHelper =>
      'Mayor sensibilidad, mayor consumo de corriente (solo para SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'ACK múltiples';

  @override
  String get repeater_multiAcksSubtitle =>
      'Reconocer mensajes a través de múltiples rutas para una mejor entrega.';

  @override
  String get repeater_networkHealth => 'Salud de la red';

  @override
  String get repeater_loopDetect => 'Detección de bucles';

  @override
  String get repeater_loopDetectHelper =>
      'Descarta los paquetes Flood que parezcan bucles de enrutamiento';

  @override
  String get repeater_loopDetectOff => 'Desactivado';

  @override
  String get repeater_loopDetectMinimal => 'Mínimo';

  @override
  String get repeater_loopDetectModerate => 'Moderado';

  @override
  String get repeater_loopDetectStrict => 'Estricto';

  @override
  String get repeater_dutyCycle => 'Ciclo de trabajo';

  @override
  String get repeater_dutyCycleHelper => 'Porcentaje máximo de tiempo de aire';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Información del propietario';

  @override
  String get repeater_ownerInfoHelper =>
      'Metadatos públicos para este repetidor';

  @override
  String get repeater_floodMax => 'Máximo de saltos Flood';

  @override
  String get repeater_floodMaxHelper =>
      'Número máximo de saltos que puede recorrer un paquete Flood (0-64)';

  @override
  String get repeater_advancedSettings => 'Ajustes avanzados';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Controles de ajuste para operadores experimentados';

  @override
  String get repeater_pathHashMode => 'Tamaño del hash de ID';

  @override
  String get repeater_pathHashModeHelper =>
      'Bytes utilizados para codificar el ID de este repetidor en las etiquetas de ruta/detección de bucles. 0=1 byte (256 IDs, hasta 64 saltos), 1=2 bytes (65.000 IDs, hasta 32 saltos), 2=3 bytes (16 millones de IDs, hasta 21 saltos). Las versiones 1.13 y anteriores de firmware eliminan rutas de múltiples bytes; solo se detectan una vez que la red está activa en la versión 1.14 o posterior.';

  @override
  String get repeater_keySettings => 'Cambiar Claves de Identidad';

  @override
  String get repeater_keySettingsSubtitle =>
      'Cambiar la pareja de claves pública/privada';

  @override
  String get repeater_prvKey => 'Clave privada';

  @override
  String get repeater_prvKeyHelper =>
      'Una nueva clave privada para el repetidor, una cadena hexadecimal de 128 caracteres.';

  @override
  String get repeater_generatePrvKey => 'Genera un par de claves aleatorias';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Interrumpir la búsqueda de par de claves';

  @override
  String get repeater_pubKey => 'Clave pública';

  @override
  String get repeater_pubKeyHelper =>
      'Esta es la clave pública que corresponde a la clave privada generada. No se puede establecer directamente.';

  @override
  String get repeater_pubKeyPrefix => 'Prefijo deseado';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Encuentre una clave pública que comience con estos dígitos hexadecimales. Se esperan $tries intentos.';
  }

  @override
  String get repeater_txDelay => 'Retraso TX Flood';

  @override
  String get repeater_txDelayHelper =>
      'Ajuste de retransmisión para el tráfico Flood, como un multiplicador del tiempo de transmisión del paquete (0-2, valor predeterminado 0.5). Un valor más alto significa menos colisiones, pero una entrega más lenta.';

  @override
  String get repeater_directTxDelay => 'Retraso TX directo';

  @override
  String get repeater_directTxDelayHelper =>
      'Espaciado de retransmisión para el tráfico directo (no Flood), como un multiplicador del tiempo de transmisión del paquete (0-2, valor predeterminado 0.3).';

  @override
  String get repeater_intThresh => 'Límite de interferencia';

  @override
  String get repeater_intThreshHelper =>
      'Se establece un umbral para la calibración del nivel de ruido de la radio, de modo que rechaza las interferencias que superen este nivel. 0 deshabilita: solo aumente este valor si observa errores en una banda de frecuencia con mucho ruido.';

  @override
  String get repeater_agcResetInterval => 'Intervalo de reinicio de AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      '¿Con qué frecuencia se debe restablecer el control automático de ganancia del radio para recuperarse de un estado de ganancia bloqueada? Se puede restablecer cada pocos segundos o cada 4 segundos. Desactiva la función de restablecimiento periódico.';

  @override
  String get repeater_actionsTitle => 'Acciones';

  @override
  String get repeater_sendAdvert => 'Enviar anuncio Flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Transmitir un anuncio Flood a través de la red.';

  @override
  String get repeater_sendAdvertZeroHop => 'Enviar anuncio Zero Hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Transmite un anuncio de un solo salto (sin retransmisiones).';

  @override
  String get repeater_clockSync => 'Sincronizar reloj ahora';

  @override
  String get repeater_clockSyncSubtitle =>
      'Envía la hora de tu teléfono al repetidor.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action completado correctamente';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return 'Error en $action: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Configuración guardada — reinicie el repetidor para aplicar los cambios.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Algunas configuraciones no se pudieron aplicar: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Error al guardar la configuración: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Actualizar Ajustes de Radio';

  @override
  String get repeater_refreshPrivacyMode => 'Actualizar Modo Privacidad';

  @override
  String get repeater_refreshAll => 'Actualizar todo';

  @override
  String get repeater_settingsNotLoaded =>
      'Los ajustes aún no se han cargado desde este repetidor.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Algunos ajustes no se han podido cargar. Usa los botones de actualización para reintentarlo.';

  @override
  String repeater_refreshed(String label) {
    return '$label actualizado';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Error al refrescar $label';
  }

  @override
  String get repeater_cliTitle => 'Repetidor CLI';

  @override
  String get repeater_debugNextCommand => 'Siguiente Comando de Depuración';

  @override
  String get repeater_commandHelp => 'Ayuda';

  @override
  String get repeater_clearHistory => 'Borrar historial';

  @override
  String get repeater_noCommandsSent => 'Aún no se han enviado comandos.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Escriba un comando a continuación o use comandos rápidos';

  @override
  String get repeater_enterCommandHint => 'Escribir comando...';

  @override
  String get repeater_previousCommand => 'Comando anterior';

  @override
  String get repeater_nextCommand => 'Siguiente comando';

  @override
  String get repeater_enterCommandFirst => 'Escriba un comando primero';

  @override
  String get repeater_cliCommandFrameTitle => 'Marco de Comando CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Error: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Obtener Nombre';

  @override
  String get repeater_cliQuickGetRadio => 'Obtener Radio';

  @override
  String get repeater_cliQuickGetTx => 'Obtener TX';

  @override
  String get repeater_cliQuickNeighbors => 'Vecinos';

  @override
  String get repeater_cliQuickVersion => 'Versión';

  @override
  String get repeater_cliQuickAdvertise => 'Anunciar';

  @override
  String get repeater_cliQuickClock => 'Reloj';

  @override
  String get repeater_cliQuickClockSync => 'Sincronización del reloj';

  @override
  String get repeater_cliQuickDiscovery => 'Descubrir Vecinos';

  @override
  String get repeater_cliHelpAdvert => 'Envía un paquete de anuncio';

  @override
  String get repeater_cliHelpReboot =>
      'Reinicia el dispositivo. (ten en cuenta, es normal que aparezca \'Timeout\')';

  @override
  String get repeater_cliHelpClock =>
      'Muestra la hora actual según el reloj del dispositivo.';

  @override
  String get repeater_cliHelpPassword =>
      'Establece una nueva contraseña de administrador para el dispositivo.';

  @override
  String get repeater_cliHelpVersion =>
      'Muestra la versión del dispositivo y la fecha de compilación del firmware.';

  @override
  String get repeater_cliHelpClearStats =>
      'Reinicia varios contadores de estadísticas a cero.';

  @override
  String get repeater_cliHelpSetAf => 'Establece el factor de tiempo de aire.';

  @override
  String get repeater_cliHelpSetTx =>
      'Establece la potencia de transmisión LoRa en dBm (reboot para aplicar).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Habilita o deshabilita el rol del repetidor para este nodo.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Servidor de la sala) Si está \"activado\", entonces el inicio de sesión con una contraseña en blanco estará permitido, pero no se podrá publicar en la sala. (solo lectura).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Establece el número máximo de saltos de paquetes Flood entrantes (si es >= máximo, el paquete no se enruta).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Establece el Umbral de Interferencia (en dB). El valor predeterminado es 14. Establecerlo en 0 desactiva la detección de interferencias del canal.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Establece el intervalo para restablecer el Control Automático de Ganancia. Establecer en 0 para desactivarlo.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Habilita o deshabilita la función de \'ACKs dobles\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Establece el intervalo del temporizador en minutos para enviar un paquete de anuncio local (sin salto). Establecer en 0 para desactivarlo.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Establece el intervalo del temporizador en horas para enviar un paquete de anuncio Flood. Establecer en 0 para desactivarlo.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Establece/actualiza la contraseña del invitado. (para repetidores, los inicios de sesión de invitado pueden enviar la solicitud \"Obtener Estadísticas\")';

  @override
  String get repeater_cliHelpSetName => 'Establece el nombre del anuncio.';

  @override
  String get repeater_cliHelpSetLat =>
      'Establece la latitud del mapa del anuncio. (grados decimales)';

  @override
  String get repeater_cliHelpSetLon =>
      'Establece la longitud del mapa del anuncio. (grados decimales)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Establece parámetros de radio completamente nuevos y los guarda en las preferencias. Requiere un comando \"reboot\" para aplicarlos.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Configura (experimental) la base para aplicar un ligero retraso a los paquetes recibidos, según la fuerza de la señal/puntuación. Establece en 0 para desactivar.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Establece un factor multiplicado con el tiempo de aire para un paquete de modo Flood y con un sistema de ranura aleatorio, para retrasar su reenvío (para disminuir la probabilidad de colisiones).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Igual que txdelay, pero para aplicar un retraso aleatorio a la transferencia de paquetes en modo directo.';

  @override
  String get repeater_cliHelpSetBridgeEnabled =>
      'Habilitar/Deshabilitar puente.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Establecer retraso antes de retransmitir paquetes.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Elige si el puente retransmitirá paquetes recibidos o paquetes transmitidos.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Establecer la velocidad de baudios del enlace serial para los puentes rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Establecer secreto de puente para puentes espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Establece un factor personalizado para ajustar el voltaje de la batería reportado (solo soportado en selectas placas).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Establece parámetros de radio temporales para el número dado de minutos, volviendo a los parámetros de radio originales posteriormente. (no guarda en preferencias).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifica el ACL. Elimina la entrada coincidente (por prefijo de pubkey) si \"permissions\" es cero. Añade una nueva entrada si el pubkey-hex tiene longitud completa y no está actualmente en el ACL. Actualiza la entrada mediante el prefijo de pubkey coincidente. Los bits de permiso varían según el rol del firmware, pero los dos bits inferiores son: 0 (Invitado), 1 (Solo lectura), 2 (Lectura/escritura), 3 (Administrador).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Obtiene tipo de puente ninguno, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Inicia el registro de paquetes en el sistema de archivos.';

  @override
  String get repeater_cliHelpLogStop =>
      'Detener el registro de paquetes al sistema de archivos.';

  @override
  String get repeater_cliHelpLogErase =>
      'Elimina los registros del paquete del sistema de archivos.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Muestra una lista de otros nodos repetidores escuchados a través de anuncios de un solo salto. Cada línea es id-prefijo-hex:marca de tiempo:times-snr-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Elimina la primera entrada coincidente (por prefijo de pubkey (hex)) de la lista de vecinos.';

  @override
  String get repeater_cliHelpRegion =>
      '(solo serial) Lista todas las regiones definidas y los permisos Flood actuales.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'NOTA: este es un invocación multi-comando especial. Cada comando subsiguiente es un nombre de región (indentado con espacios para indicar la jerarquía padre, con un espacio mínimo). Terminado enviando una línea en blanco/comando.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Busca la región con el prefijo de nombre dado (o \"\" para el ámbito global). Responde con \"-> nombre-región (nombre-padre) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Agrega o actualiza una definición de región con el nombre dado.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Elimina una definición de región con el nombre dado. (debe coincidir exactamente y no tener regiones hijas)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Establece el permiso de \'F\'lood para la región dada. (\'\' para el ámbito global/legado)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Elimina el permiso de \'F\'lood para la región especificada. (NOTA: en esta etapa NO se recomienda utilizarlo en el ámbito global/legado!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Responde con la región \'home\' actual. (Aún no se ha aplicado en ninguna parte, reservado para el futuro).';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Establece la región \'hogar\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Persiste la lista/mapa de regiones al almacenamiento.';

  @override
  String get repeater_cliHelpGps =>
      'Muestra el estado del GPS. Cuando el GPS está apagado, responde solo con \"apagado\", si está encendido, responde con \"encendido\", estado, fijación, número de satélites.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Activa o desactiva el modo GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Sincroniza la hora del nodo con el reloj GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Establece la posición del nodo a las coordenadas GPS y guarda las preferencias.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Da la configuración de anuncio de ubicación del nodo:\n- ninguno: no incluir la ubicación en los anuncios\n- compartir: compartir la ubicación GPS (del SensorManager)\n- preferencias: anunciar la ubicación almacenada en preferencias';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Configura la configuración de anuncio de la ubicación.';

  @override
  String get repeater_commandsListTitle => 'Lista de comandos';

  @override
  String get repeater_commandsListNote =>
      'NOTA: para los diversos comandos \"set...\", también existe un comando \"get...\".';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Frecuencia inválida (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 a 30 dBm';

  @override
  String get repeater_recvErrors => 'Errores de Recepción';

  @override
  String get room_postsStored => 'Publicaciones';

  @override
  String get room_postsPushed => 'Publicaciones Enviadas';

  @override
  String get repeater_cliRegionLoadActive =>
      'Modo de carga de regiones: envíe un nombre de región por línea, sangrado con espacios bajo su región padre (añada F después del nombre para permitir Flood). Las líneas no reciben respuesta. Envíe una línea vacía para terminar y luego \"region save\" para guardar el resultado.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Línea de región, o vacía para terminar';

  @override
  String get repeater_cliRegionLoadEnd => '(fin de la carga de regiones)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Define una cadena de regiones en un solo comando: cada nombre se añade bajo el anterior; \"name,parent\" añade el nombre y continúa bajo el padre indicado. Responde con la lista de regiones.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Establece el número máximo de saltos para reenviar paquetes Flood que no tienen ámbito regional (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Establece el número máximo de saltos para reenviar anuncios Flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Muestra el número máximo de saltos para los paquetes Flood sin ámbito.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Muestra el número máximo de saltos para los anuncios Flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Activa o desactiva la ganancia RX (LNA) del módulo frontal de LoRa. Las placas que no lo tengan responden \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Activa o desactiva la ganancia TX (PA) del módulo frontal de LoRa. Las placas que no lo tengan responden \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Muestra si la ganancia RX del módulo frontal de LoRa está activada.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Muestra si la ganancia TX del módulo frontal de LoRa está activada.';

  @override
  String get repeater_bridgeNote =>
      'Solo disponible en firmware compilado con un puente (RS232 o ESP-NOW).';

  @override
  String get repeater_general => 'General';

  @override
  String get repeater_settingsCategory => 'Configuración';

  @override
  String get repeater_bridge => 'Puente';

  @override
  String get repeater_logging => 'Registrando';

  @override
  String get repeater_neighborsRepeaterOnly => 'Vecinos (solo repetidor)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Gestión de Regiones (solo Repetidor)';

  @override
  String get repeater_regionNote =>
      'Se han introducido los comandos de región para gestionar las definiciones y permisos de la región.';

  @override
  String get repeater_gpsManagement => 'Gestión de GPS';

  @override
  String get repeater_gpsNote =>
      'Se ha introducido un comando GPS para gestionar temas relacionados con la ubicación.';

  @override
  String get repeater_getCategory => 'Obtener valores';

  @override
  String get repeater_powerMgmt => 'Gestión de la energía';

  @override
  String get repeater_sensors => 'Sensores';

  @override
  String get repeater_cliHelpPowerOff =>
      'Apaga el dispositivo. (no se espera respuesta)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Restablece el reloj a una fecha conocida y reinicia el dispositivo.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Envía un anuncio Zero Hop (solo para los vecinos inmediatos).';

  @override
  String get repeater_cliHelpStartOta =>
      'Inicia una actualización de firmware por aire en las placas compatibles.';

  @override
  String get repeater_cliHelpTime =>
      'Establece la hora del dispositivo en los segundos correspondientes a la época Unix. La hora no puede retroceder.';

  @override
  String get repeater_cliHelpBoard =>
      'Muestra el fabricante de la placa base / identificador de hardware.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Envía una solicitud de descubrimiento de nodos a los vecinos cercanos. (Solo para repetidores)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Indica si el modo de ahorro de energía está activado o desactivado.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Activa o desactiva el modo de ahorro de energía (si está disponible).';

  @override
  String get repeater_cliHelpErase =>
      '(Solo para dispositivos) Formatea el sistema de archivos del dispositivo. Elimina todas las configuraciones y contactos.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Establece el ciclo de transmisión máximo permitido como un porcentaje (1-100). Ajusta internamente el factor de tiempo de aire.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Solo para series) Reemplaza la clave privada de identificación del dispositivo. Se requiere reiniciar para aplicar. Genera una nueva clave pública.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Solo para SX126x) Activa/desactiva el amplificador de la RX para mejorar la sensibilidad a corrientes más altas.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Define la cadena de información de contacto del propietario que se incluye en los anuncios. Utilice \'|\' para indicar nuevas líneas.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Establece el modo de hash de la ruta. 0 = antiguo, 1 = estándar, 2 = estricto. Afecta la forma en que se comparan las rutas.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Establece la sensibilidad para la detección de bucles de enrutamiento: apagado, mínimo, moderado o estricto.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Solo para la configuración de frecuencia) Establece rápidamente la frecuencia deseada. Se requiere reiniciar. Se recomienda utilizar la opción \"configurar radio\" para obtener todos los parámetros de la radio.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Solo para el puente ESPNow) Establece el canal de WiFi (1-14) que utiliza el puente.';

  @override
  String get repeater_cliHelpGetName =>
      'Muestra el nombre del nodo configurado.';

  @override
  String get repeater_cliHelpGetRole =>
      'Muestra el rol del firmware (Repetidor, Servidor de habitación, etc.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Muestra la clave pública del dispositivo.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Solo para uso en serie) Muestra la clave privada del dispositivo. Trátala como una información confidencial.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Indica si el enrutamiento de paquetes (función de repetidor) está activado o desactivado.';

  @override
  String get repeater_cliHelpGetTx => 'Muestra la potencia actual en dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Muestra la frecuencia de radio configurada en MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Muestra todos los parámetros de radio: frecuencia, ancho de banda, factor de dispersión, tasa de codificación.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Solo para SX126x) Muestra el estado de ganancia amplificada del receptor.';

  @override
  String get repeater_cliHelpGetAf => 'Muestra el factor de tiempo actual.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Muestra el ciclo de trabajo actual permitido como un porcentaje.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Muestra el umbral de interferencia del canal en dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Muestra el intervalo de reinicio del AGC en segundos.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Indica si el modo de confirmación doble está activado (1) o desactivado (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Indica si se permite el acceso de solo lectura para los usuarios invitados.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Muestra el intervalo de anuncio local en minutos.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Muestra el intervalo de anuncio Flood, en horas.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Muestra la contraseña de invitado configurada.';

  @override
  String get repeater_cliHelpGetLat => 'Muestra la latitud configurada.';

  @override
  String get repeater_cliHelpGetLon => 'Muestra la longitud configurada.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Muestra el valor base de rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Muestra el factor de retardo en modo Flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Muestra el factor de retardo en modo directo.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Muestra el número máximo de saltos Flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Muestra la cadena de información de contacto del propietario.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Muestra el modo de hash de ruta (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Muestra la sensibilidad en la detección de bucles.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Solo para series) Enumera las entradas de control de acceso en un repetidor.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Indica si el puente está habilitado.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Muestra el retardo del puente en milisegundos.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Indica si el puente está enviando o recibiendo paquetes RX o TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Solo puente RS232) Muestra la velocidad de transmisión del puente.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Solo para el puente ESPNow) Muestra el canal WiFi del puente.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Solo para el puente ESPNow) Muestra el secreto compartido por el puente.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Solo NRF52) Muestra la versión del cargador.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Muestra el multiplicador del ADC (escalado de voltaje de la batería).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Indica si el sistema cuenta con funciones de gestión de energía.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Indica la fuente de energía actual: externa o batería.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Muestra las razones más recientes de reinicio y apagado.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Muestra el voltaje de la batería al encender el sistema en milivoltios (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Lee una configuración de sensor personalizada mediante una tecla.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Crea una configuración personalizada para un sensor.';

  @override
  String get repeater_cliHelpSensorList =>
      'Muestra todas las configuraciones de sensores personalizadas, paginadas a partir de un índice de inicio opcional.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Muestra el ámbito predeterminado actual.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Establece el ámbito regional predeterminado. Utilice \"<null>\" para restablecer a la configuración predeterminada.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Enumera las regiones que permiten el tráfico Flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Enumera las regiones que prohíben el tráfico Flood.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Solo para series) Muestra estadísticas a nivel de paquetes.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Solo para transmisiones en serie) Muestra estadísticas de radio.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Solo para series) Muestra estadísticas clave del firmware.';

  @override
  String get telemetry_receivedData => 'Datos de Telemetría Recibidos';

  @override
  String get telemetry_requestTimeout => 'Solicitud de telemetría ha expirado.';

  @override
  String get telemetry_noData => 'No hay datos de telemetría disponibles.';

  @override
  String get telemetryProfile_title => 'Etiquetas de telemetría';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Etiquetas: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Firmware: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'Firmware aún no leído. Se lee tras iniciar sesión como administrador.';

  @override
  String get telemetryProfile_automatic => 'Automático';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Coincide con este firmware: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Ningún perfil coincide con este firmware';

  @override
  String get telemetryProfile_none => 'Ninguno';

  @override
  String get telemetryProfile_noneSubtitle => 'Etiquetas de canal normales';

  @override
  String get telemetryProfile_empty =>
      'Aún no hay perfiles de etiquetas: Abre un archivo o pega JSON';

  @override
  String get telemetryProfile_importFile => 'Abrir archivo';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'No se pudo importar: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Guardar archivo';

  @override
  String telemetryProfile_saved(String file) {
    return '$file guardado';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'No se pudo guardar: $error';
  }

  @override
  String get telemetryProfile_import => 'Pegar JSON';

  @override
  String get telemetryProfile_importHint =>
      'Pega un perfil de etiquetas de telemetría (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return '$name importado';
  }

  @override
  String get telemetryProfile_export => 'Copiar JSON';

  @override
  String telemetryProfile_exported(String name) {
    return '$name copiado como JSON';
  }

  @override
  String get telemetryProfile_importedTag => 'Importado';

  @override
  String get telemetryProfile_remove => 'Eliminar perfil importado';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (el sensor envió $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Canal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batería';

  @override
  String get telemetry_voltageLabel => 'Voltaje';

  @override
  String get telemetry_mcuTemperatureLabel => 'Temperatura del MCU';

  @override
  String get telemetry_temperatureLabel => 'Temperatura';

  @override
  String get telemetry_currentLabel => 'Corriente';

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
  String get telemetry_digitalInputLabel => 'Entrada digital';

  @override
  String get telemetry_digitalOutputLabel => 'Salida digital';

  @override
  String get telemetry_analogInputLabel => 'Entrada analógica';

  @override
  String get telemetry_analogOutputLabel => 'Salida analógica';

  @override
  String get telemetry_genericLabel => 'Sensor genérico';

  @override
  String get telemetry_luminosityLabel => 'Luminosidad';

  @override
  String get telemetry_presenceLabel => 'Presencia';

  @override
  String get telemetry_humidityLabel => 'Humedad';

  @override
  String get telemetry_accelerometerLabel => 'Acelerómetro';

  @override
  String get telemetry_pressureLabel => 'Presión';

  @override
  String get telemetry_altitudeLabel => 'Altitud';

  @override
  String get telemetry_frequencyLabel => 'Frecuencia';

  @override
  String get telemetry_percentageLabel => 'Porcentaje';

  @override
  String get telemetry_concentrationLabel => 'Concentración';

  @override
  String get telemetry_powerLabel => 'Potencia';

  @override
  String get telemetry_distanceLabel => 'Distancia';

  @override
  String get telemetry_energyLabel => 'Energía';

  @override
  String get telemetry_directionLabel => 'Dirección';

  @override
  String get telemetry_timeLabel => 'Hora';

  @override
  String get telemetry_gyrometerLabel => 'Giroscopio';

  @override
  String get telemetry_colourLabel => 'Color';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Interruptor';

  @override
  String get telemetry_polylineLabel => 'Polilínea';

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
  String get telemetry_error => 'No se pudieron obtener los datos';

  @override
  String get neighbors_receivedData => 'Recibidas Datos de Vecinos';

  @override
  String get neighbors_requestTimedOut =>
      'Los vecinos solicitan que se desconecte.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Error al cargar vecinos: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Repetidores Vecinos';

  @override
  String get neighbors_noData => 'No hay datos de vecinos disponibles.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Clave pública desconocida $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Escuchado hace $time';
  }

  @override
  String get neighbors_tabList => 'Lista';

  @override
  String get neighbors_tabMap => 'Mapa';

  @override
  String get neighbors_discoverTooltip => 'Enviar solicitud de descubrimiento';

  @override
  String get neighbors_discoverySent =>
      'Solicitud de descubrimiento enviada al repetidor.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Error en el descubrimiento: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Borrar todos los vecinos';

  @override
  String get neighbors_eraseConfirm =>
      'Esto elimina todos los vecinos del repetidor. Volverán a aparecer cuando se reciban anuncios.';

  @override
  String get neighbors_erased => 'Se borraron todos los vecinos.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'No se pudieron borrar los vecinos: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$fetched de $total obtenidos';
  }

  @override
  String get neighbors_retryRemaining => 'Reintentar los restantes';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Ningún vecino tiene ubicación para mostrar en el mapa.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '$count vecinos sin ubicación ocultos.';
  }

  @override
  String get channelPath_title => 'Ruta del paquete';

  @override
  String get channelPath_viewMap => 'Ver mapa';

  @override
  String get channelPath_otherObservedPaths => 'Otras rutas observadas';

  @override
  String get channelPath_repeaterHops => 'Saltos del repetidor';

  @override
  String get channelPath_noHopDetails =>
      'Los detalles del paquete no están disponibles.';

  @override
  String get channelPath_tooLongForRoute =>
      'Este mensaje era demasiado largo para que la radio informara de su ruta.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Cargando la ubicación de los repetidores desde el mapa en línea...';

  @override
  String get channelPath_messageDetails => 'Detalles del mensaje';

  @override
  String get channelPath_senderLabel => 'Remitente';

  @override
  String get channelPath_timeLabel => 'Hora';

  @override
  String get channelPath_repeatsLabel => 'Repetir';

  @override
  String channelPath_pathLabel(int index) {
    return 'Ruta $index';
  }

  @override
  String get channelPath_observedLabel => 'Observado';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Ruta observada $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'No datos de ubicación';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month a las $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Desconocido';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Guardar';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 de $total saltos';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed de $total saltos';
  }

  @override
  String get channelPath_mapTitle => 'Mapa de Rutas';

  @override
  String get channelPath_noRepeaterLocations =>
      'No hay ubicaciones disponibles para el repetidor en esta ruta.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Ruta $index (Principal)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Ruta';

  @override
  String get channelPath_observedPathHeader => 'Ruta Observada';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'No hay detalles de salto disponibles para este paquete.';

  @override
  String get channelPath_unknownRepeater => 'Repetidor Desconocido';

  @override
  String get community_title => 'Comunidad';

  @override
  String get community_create => 'Crear Comunidad';

  @override
  String get community_createDesc =>
      'Crear una nueva comunidad y compartir a través de código QR.';

  @override
  String get community_join => 'Únete';

  @override
  String get community_joinTitle => 'Únete a la comunidad';

  @override
  String community_joinConfirmation(String name) {
    return '¿Quieres unirte a la comunidad \"$name\"?';
  }

  @override
  String get community_scanQr => 'Escanear Código QR de la Comunidad';

  @override
  String get community_scanInstructions =>
      'Apunte la cámara a un código QR de la comunidad';

  @override
  String get community_showQr => 'Mostrar Código QR';

  @override
  String get community_publicChannel => 'Comunidad Pública';

  @override
  String get community_hashtagChannel => 'Hashtag de la Comunidad';

  @override
  String get community_name => 'Nombre de la comunidad';

  @override
  String get community_enterName => 'Introducir nombre de comunidad';

  @override
  String community_created(String name) {
    return 'Comunidad \"$name\" creada';
  }

  @override
  String community_joined(String name) {
    return 'Se unió a la comunidad \"$name\"';
  }

  @override
  String get community_qrTitle => 'Compartir Comunidad';

  @override
  String community_qrInstructions(String name) {
    return 'Escanear este código QR para unirte a $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Los canales de hashtag de la comunidad solo son accesibles para los miembros de la comunidad';

  @override
  String get community_invalidQrCode => 'Código QR de comunidad no válido';

  @override
  String get community_alreadyMember => 'Ya eres Miembro';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Ya eres miembro de \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Añadir Canal Público de la Comunidad';

  @override
  String get community_addPublicChannelHint =>
      'Añade automáticamente el canal público para esta comunidad.';

  @override
  String get community_noCommunities => 'Aún no se han unido comunidades.';

  @override
  String get community_scanOrCreate =>
      'Escanear un código QR o crear una comunidad para comenzar';

  @override
  String get community_manageCommunities => 'Gestionar Comunidades';

  @override
  String get community_delete => 'Salir de la Comunidad';

  @override
  String community_deleteConfirm(String name) {
    return '¿Salir de \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Esto también eliminará $count canal(es) y sus mensajes.';
  }

  @override
  String community_deleted(String name) {
    return 'Has salido de la comunidad \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Regenerar Contraseña Secreta';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Regenerar la clave secreta para \"$name\"? Todos los miembros deberán escanear el nuevo código QR para seguir comunicándose.';
  }

  @override
  String get community_regenerate => 'Regenerar';

  @override
  String community_secretRegenerated(String name) {
    return 'Código secreto regenerado para \"$name\"';
  }

  @override
  String get community_updateSecret => 'Actualizar Contraseña';

  @override
  String community_secretUpdated(String name) {
    return 'Confidencialidad actualizada para \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Escanear el nuevo código QR para actualizar el secreto de \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Añadir Hashtag de la Comunidad';

  @override
  String get community_addHashtagChannelDesc =>
      'Añadir un canal con hashtag para esta comunidad';

  @override
  String get community_selectCommunity => 'Seleccionar Comunidad';

  @override
  String get community_regularHashtag => 'Etiqueta de Hashtag Regular';

  @override
  String get community_regularHashtagDesc =>
      'Hashtag público (cualquiera puede unirse)';

  @override
  String get community_communityHashtag => 'Hashtag de la Comunidad';

  @override
  String get community_communityHashtagDesc =>
      'Exclusivo para miembros de la comunidad';

  @override
  String community_forCommunity(String name) {
    return 'Para $name';
  }

  @override
  String get listFilter_tooltip => 'Filtrar y ordenar';

  @override
  String get listFilter_sortBy => 'Ordenar por';

  @override
  String get listFilter_latestMessages => 'Últimos mensajes';

  @override
  String get listFilter_heardRecently => 'Escuchado recientemente';

  @override
  String get listFilter_az => 'De la A a la Z';

  @override
  String get listFilter_filters => 'Filtros';

  @override
  String get listFilter_all => 'Todas';

  @override
  String get listFilter_favorites => 'Favoritos';

  @override
  String get listFilter_addToFavorites => 'Añadir a favoritos';

  @override
  String get listFilter_removeFromFavorites => 'Eliminar de las favoritas';

  @override
  String get listFilter_users => 'Usuarios';

  @override
  String get listFilter_repeaters => 'Repetidores';

  @override
  String get listFilter_roomServers => 'Servidores de la sala';

  @override
  String get listFilter_unreadOnly => 'Solo sin leer';

  @override
  String get listFilter_newGroup => 'Nuevo grupo';

  @override
  String get pathTrace_you => 'Tú';

  @override
  String get pathTrace_failed => 'El trazado de ruta falló.';

  @override
  String get pathTrace_notAvailable => 'El trazado de ruta no está disponible.';

  @override
  String get pathTrace_refreshTooltip => 'Actualizar trazado de ruta';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Uno o más de los saltos carecen de una ubicación';

  @override
  String get pathTrace_clearTooltip => 'Borrar ruta';

  @override
  String get losSelectStartEnd =>
      'Seleccione los nodos de inicio y fin para LOS.';

  @override
  String losRunFailed(String error) {
    return 'Error en la comprobación de la línea de visión: $error';
  }

  @override
  String get losClearAllPoints => 'Borrar todos los puntos';

  @override
  String get losRunToViewElevationProfile =>
      'Ejecute LOS para ver el perfil de elevación';

  @override
  String get losMenuTitle => 'Menú LOS';

  @override
  String get losMenuSubtitle =>
      'Toque nodos o mantenga presionado el mapa para puntos personalizados';

  @override
  String get losShowDisplayNodes => 'Mostrar nodos de visualización';

  @override
  String get losCustomPoints => 'Puntos personalizados';

  @override
  String losCustomPointLabel(int index) {
    return 'Personalizado $index';
  }

  @override
  String get losPointA => 'Punto A';

  @override
  String get losPointB => 'Punto B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antena A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antena B: $value $unit';
  }

  @override
  String get losRun => 'Ejecutar LOS';

  @override
  String get losNoElevationData => 'Sin datos de elevación';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, despejar LOS, autorización mínima $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, bloqueado por $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: comprobando...';

  @override
  String get losStatusNoData => 'LOS: sin datos';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total claro, $blocked bloqueado, $unknown desconocido';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Datos de elevación no disponibles para una o más muestras.';

  @override
  String get losErrorInvalidInput =>
      'Datos de puntos/elevación no válidos para el cálculo de LOS.';

  @override
  String get losRenameCustomPoint =>
      'Cambiar el nombre del punto personalizado';

  @override
  String get losPointName => 'Nombre del punto';

  @override
  String get losShowPanelTooltip => 'Mostrar panel LOS';

  @override
  String get losHidePanelTooltip => 'Ocultar panel LOS';

  @override
  String get losElevationAttribution =>
      'Datos de elevación: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Horizonte radioeléctrico';

  @override
  String get losLegendLosBeam => 'Línea de visión';

  @override
  String get losLegendTerrain => 'Terreno';

  @override
  String get losBlockedSpotsTitle => 'Espacios ocupados';

  @override
  String get losBlockedSpotsHint =>
      'Seleccione un punto bloqueado para resaltarlo en el mapa.';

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
  String get losSelectedObstructionTitle => 'Obstrucción seleccionada';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Bloqueado por $obstruction a una altura de $heightUnit, a $distanceFromA metros de A y a $distanceFromB metros de B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frecuencia';

  @override
  String get losFrequencyInfoTooltip => 'Ver detalles del cálculo';

  @override
  String get losFrequencyDialogTitle => 'Cálculo del horizonte radioeléctrico';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'A partir de k=$baselineK en $baselineFreq MHz, el cálculo ajusta el factor k para la banda actual de $frequencyMHz MHz, que define el límite curvo del horizonte de radio.';
  }

  @override
  String get contacts_pathTrace => 'Traza de ruta';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Traza de ruta al repetidor';

  @override
  String get contacts_repeaterPing => 'Hacer ping al repetidor';

  @override
  String get contacts_roomPathTrace => 'Traza de ruta al servidor de sala';

  @override
  String get contacts_roomPing => 'Hacer ping al servidor de sala';

  @override
  String get contacts_chatTraceRoute => 'Ruta de trazado';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Traza de ruta a $name';
  }

  @override
  String get contacts_clipboardEmpty => 'El portapapeles está vacío.';

  @override
  String get contacts_clipboardReadFailed =>
      'No se pudo leer el portapapeles. Permite el acceso al portapapeles en el navegador y vuelve a intentarlo.';

  @override
  String get contacts_invalidAdvertFormat => 'Formato de anuncio no válido';

  @override
  String get contacts_contactImported => 'El contacto ha sido importado.';

  @override
  String get contacts_contactImportFailed =>
      'Contacto no se importó correctamente.';

  @override
  String get discoveredContacts_export => 'Exportar contactos descubiertos';

  @override
  String get discoveredContacts_import => 'Importar contactos descubiertos';

  @override
  String discoveredContacts_exported(String path) {
    return 'Contactos descubiertos exportados a $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Error al exportar contactos descubiertos: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count contactos descubiertos importados.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'No se encontraron contactos en el archivo de importación.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Se importaron $imported contactos descubiertos. Se omitieron $skipped ya conocidos y $invalid entradas ilegibles.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'El archivo no es una exportación de contactos descubiertos.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'El archivo de importación es demasiado grande (máximo $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Error al importar contactos descubiertos: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Anuncio Zero Hop';

  @override
  String get contacts_floodAdvert => 'Anuncio Flood';

  @override
  String get contacts_copyAdvertToClipboard => 'Copiar anuncio al portapapeles';

  @override
  String get contacts_addContactFromClipboard =>
      'Agregar contacto desde el portapapeles';

  @override
  String get contacts_scanQrCode => 'Escanear un Código QR';

  @override
  String get contacts_scanQrInstructions =>
      'Apunta la cámara a un código QR de contacto de MeshCore';

  @override
  String get contacts_qrFromGallery => 'Escanear QR desde la galería';

  @override
  String get contacts_noQrCodeFound =>
      'No se encontró ningún código QR en la imagen seleccionada.';

  @override
  String get contacts_qrGalleryFailed => 'No se pudo abrir la galería.';

  @override
  String get contacts_ShareContact => 'Copiar contacto al portapapeles';

  @override
  String get contacts_ShareContactZeroHop =>
      'Compartir contacto por anuncio de un solo salto';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Contacto enviado por anuncio.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'No se pudo enviar el contacto.';

  @override
  String get contacts_contactAdvertCopied => 'Anuncio copiado al portapapeles.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'No se pudo copiar el anuncio al portapapeles.';

  @override
  String get notification_activityTitle => 'Actividad de MeshCore';

  @override
  String get notification_lowBatteryTitle => 'Batería baja';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'La batería de $deviceName está al $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mensajes',
      one: 'mensaje',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mensajes de canal',
      one: 'mensaje de canal',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nuevos nodos',
      one: 'nuevo nodo',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nuevo $contactType descubierto';
  }

  @override
  String get notification_receivedNewMessage => 'Nuevo mensaje recibido';

  @override
  String get notification_sharedLocation => 'Compartió una ubicación';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Compartió una ubicación: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reaccionó $emoji';
  }

  @override
  String get notification_sentGif => 'Envió un GIF';

  @override
  String get notification_sentImage => 'Envió una imagen';

  @override
  String get notification_actionReply => 'Responder';

  @override
  String get notification_actionMarkRead => 'Marcar como leído';

  @override
  String get notification_actionMuteChannel => 'Silenciar el canal';

  @override
  String get notification_replyHint => 'Mensaje';

  @override
  String get notification_you => 'Tú';

  @override
  String get notification_replyFailedTitle => 'Respuesta no enviada';

  @override
  String get notification_replyNotConnected =>
      'Sin conexión con una radio. Vuelve a conectarte en MeshCore Open y envía tu respuesta de nuevo.';

  @override
  String get notification_replyTooLong =>
      'Tu respuesta es demasiado larga para enviarla desde una notificación. Envíala desde MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Esta conversación ya no está en la radio conectada.';

  @override
  String get notification_replySendFailed =>
      'Puede que tu respuesta no se haya enviado. Compruébalo en MeshCore Open e inténtalo de nuevo.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open no está en ejecución. Ábrelo y envía tu respuesta de nuevo.';

  @override
  String get export_messagesTitle => 'Mensajes';

  @override
  String get export_messagesDescription =>
      'Mensajes marcados, guardados como archivo Markdown.';

  @override
  String get export_locationsTitle => 'Ubicaciones de contactos';

  @override
  String get export_locationsDescription =>
      'Contactos con ubicación conocida, guardados como archivo GPX para apps de mapas.';

  @override
  String get settings_exportBookmarks => 'Marcadores';

  @override
  String get settings_exportBookmarksSuccess => 'Marcadores exportados.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'No hay marcadores para exportar.';

  @override
  String get settings_gpxExportRepeaters => 'Repetidores y salas';

  @override
  String get settings_gpxExportContacts => 'Usuarios / Compañeros';

  @override
  String get settings_gpxExportAll => 'Todos los contactos';

  @override
  String get settings_gpxExportSuccess => 'Archivo GPX exportado con éxito.';

  @override
  String get settings_gpxExportNoContacts => 'No hay contactos para exportar.';

  @override
  String get settings_gpxExportError => 'Hubo un error al exportar.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Ubicaciones de repetidores y servidores de sala';

  @override
  String get settings_gpxExportChat => 'Ubicaciones de compañeros';

  @override
  String get settings_gpxExportAllContacts =>
      'Todas las ubicaciones de contactos';

  @override
  String get settings_gpxExportShareText =>
      'Datos del mapa exportados desde meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'Exportación GPX de datos de mapa de meshcore-open';

  @override
  String get snrIndicator_lastSeen => 'Visto por última vez';

  @override
  String get snrIndicator_unknownRepeater => 'Repetidor desconocido';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Este repetidor aún no está en tus contactos. Su nombre, ubicación y opciones aparecerán cuando tu radio reciba su anuncio.';

  @override
  String get contactsSettings_title => 'Configuración de contactos';

  @override
  String get contactsSettings_autoAddTitle =>
      'Añadir contactos automáticamente';

  @override
  String get contactsSettings_autoAddDescription =>
      'Añade a los contactos de la radio los nodos recién escuchados de estos tipos. Los demás se pueden añadir más tarde desde Contactos descubiertos.';

  @override
  String get contactsSettings_otherTitle =>
      'Límites de las listas de contactos';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Usuarios';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Repetidores';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Servidores de sala';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Sensores';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Sobrescribir el más antiguo';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Cuando la lista de contactos de la radio esté llena, reemplaza el contacto no favorito más antiguo.';

  @override
  String get contactsSettings_hopLimit => 'Límite de saltos';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (solo directo)',
      zero: 'Sin límite',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'La radio solo añade automáticamente contactos con menos saltos que este valor. En Contactos descubiertos se siguen guardando todos.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Limitar contactos descubiertos';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'La app limita la lista \"Contactos descubiertos\" a $limit entradas. Al alcanzar el límite, se eliminan los contactos más antiguos. Desactivar para quitar el límite.';
  }

  @override
  String get discoveredContacts_Title => 'Contactos descubiertos';

  @override
  String get discoveredContacts_noMatching =>
      'No se encontraron contactos coincidentes';

  @override
  String get discoveredContacts_searchHint => 'Buscar contactos descubiertos';

  @override
  String get discoveredContacts_contactAdded => 'Contacto agregado';

  @override
  String get discoveredContacts_addContact => 'Agregar contacto';

  @override
  String get discoveredContacts_copyContact =>
      'Copiar contacto al portapapeles';

  @override
  String get discoveredContacts_deleteContact => 'Eliminar contacto';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Eliminar Todos los Contactos Descubiertos';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      '¿Está seguro de que desea eliminar todos los contactos descubiertos!';

  @override
  String get discoveredContacts_scan => 'Buscar nodos cercanos';

  @override
  String get discoveredContacts_scanTitle => 'Nodos cercanos';

  @override
  String get discoveredContacts_scanExplanation =>
      'Pide a los nodos dentro del alcance directo de radio que se identifiquen. Los repetidores y sensores responden. Los servidores de sala y los compañeros normalmente no.';

  @override
  String get discoveredContacts_scanning => 'Buscando…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodos encontrados',
      one: '1 nodo encontrado',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Ningún nodo respondió. Los repetidores limitan la frecuencia de sus respuestas, así que inténtalo de nuevo en un minuto.';

  @override
  String get discoveredContacts_scanAgain => 'Buscar de nuevo';

  @override
  String get discoveredContacts_scanFailed =>
      'No se pudo enviar la solicitud de búsqueda.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Señal $snr dB · nos oyeron a $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Ya está en contactos';

  @override
  String get discoveredContacts_scanNameLater =>
      'El nombre aparece tras su próximo anuncio';

  @override
  String get chat_sendCooldown =>
      'Por favor, espere un momento antes de reenviar.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Salta a los mensajes más antiguos sin leer';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Cuando abras una conversación con mensajes sin leer, desplázate hacia el primer mensaje sin leer en lugar del más reciente.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Obtener automáticamente los ajustes del repetidor';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Solicita todos los ajustes al abrir los ajustes de un repetidor. Cada uno es una solicitud independiente por LoRa, así que es lento y consume tiempo de aire. Si está desactivado, toca Actualizar todo o actualiza secciones individuales.';

  @override
  String get appSettings_languageHu => 'Húngaro';

  @override
  String get appSettings_languageJa => 'Japonés';

  @override
  String get appSettings_languageKo => 'Coreano';

  @override
  String get radioStats_tooltip => 'Estadísticas de radio y malla';

  @override
  String get radioStats_screenTitle => 'Estadísticas de radio';

  @override
  String get radioStats_sectionSignal => 'Señal';

  @override
  String get radioStats_sectionAirtime => 'Tiempo de emisión';

  @override
  String get radioStats_firmwareTooOld =>
      'Las estadísticas de radio requieren un firmware compatible v1.11 o posterior.';

  @override
  String get radioStats_waiting => 'Esperando datos…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Nivel de ruido: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Obteniendo estadísticas de la radio…';

  @override
  String get radioStats_settingsTile => 'Estadísticas de radio';

  @override
  String get translation_title => 'Traducción';

  @override
  String get imageMessages_enableTitle => 'Activar mensajes de imagen';

  @override
  String get imageMessages_enableSubtitle =>
      'Envía imágenes a través de la malla. Requiere descargar una sola vez un modelo de imagen.';

  @override
  String get imageMessages_modelSectionTitle => 'Modelo de imagen';

  @override
  String get imageMessages_downloadModel => 'Descargar';

  @override
  String get imageMessages_cancelDownload => 'Cancelar';

  @override
  String get imageMessages_removeModel => 'Eliminar modelo';

  @override
  String get imageMessages_modelReady => 'Listo';

  @override
  String get imageMessages_modelNotPublished =>
      'Aún no publicado — esta versión no puede descargarlo.';

  @override
  String get imageMessages_downloadFailed =>
      'El modelo de imagen no pudo ser descargado.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Procesar imágenes automáticamente';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstruye cada imagen en cuanto llega. Usa unos 2 GB de memoria durante un segundo cada vez; déjalo desactivado para reconstruirlas con un toque.';

  @override
  String get translation_enableTitle => 'Habilitar la traducción';

  @override
  String get translation_enableSubtitle =>
      'Traducir los mensajes entrantes y permitir la traducción previa al envío.';

  @override
  String get translation_composerTitle => 'Traducir antes de enviar';

  @override
  String get translation_composerSubtitle =>
      'Controla el estado predeterminado del icono de traducción del compositor.';

  @override
  String get translation_autoIncomingTitle =>
      'Traducir mensajes automáticamente';

  @override
  String get translation_autoIncomingSubtitle =>
      'Traduce mensajes para notificaciones y para chats o canales automáticamente.';

  @override
  String get translation_translateMessage => 'Traducir mensaje';

  @override
  String get translation_targetLanguage => 'Idioma de destino';

  @override
  String get translation_useAppLanguage =>
      'Utilizar el idioma de la aplicación';

  @override
  String get translation_downloadedModelLabel => 'Modelo descargado';

  @override
  String get translation_presetModelLabel =>
      'Modelo predefinido de Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL del modelo manual';

  @override
  String get translation_downloadModel => 'Descargar el modelo';

  @override
  String get translation_downloading => 'Descargando...';

  @override
  String get translation_working => 'Trabajando...';

  @override
  String get translation_stop => '¡Detente!';

  @override
  String get translation_mergingChunks =>
      'Combinando los fragmentos descargados en el archivo final...';

  @override
  String get translation_downloadedModels => 'Modelos descargados';

  @override
  String get translation_deleteModel => 'Eliminar modelo';

  @override
  String get translation_modelDownloaded => 'Modelo de traducción descargado.';

  @override
  String get translation_downloadStopped => 'La descarga se ha detenido.';

  @override
  String translation_downloadFailed(String error) {
    return 'No se pudo descargar: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Primero, introduzca la URL del modelo.';

  @override
  String get scanner_linuxPairingShowPin => 'Mostrar código PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Ocultar PIN';

  @override
  String get scanner_linuxPairingPinTitle =>
      'PIN para emparejar dispositivos Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Introduzca el código PIN para $deviceName (deje en blanco si no hay ninguno).';
  }

  @override
  String get translation_messageTranslation => 'Traducción del mensaje';

  @override
  String get translation_translateBeforeSending => 'Traducir antes de enviar';

  @override
  String get translation_composerEnabledHint =>
      'Los mensajes serán traducidos antes de ser enviados.';

  @override
  String get translation_composerDisabledHint =>
      'Envía mensajes utilizando el lenguaje escrito original.';

  @override
  String translation_translateTo(String language) {
    return 'Traducir a $language';
  }

  @override
  String get translation_translationOptions => 'Opciones de traducción';

  @override
  String get translation_systemLanguage => 'Idioma del sistema';

  @override
  String get background_serviceTitle => 'MeshCore en ejecución';

  @override
  String get background_serviceText => 'Manteniendo la radio conectada';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Eliminado $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'No se pudo eliminar: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'No se pudo actualizar el canal: $error';
  }

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Repetidor';

  @override
  String get contact_typeRoom => 'Sala';

  @override
  String get contact_typeSensor => 'Sensor';

  @override
  String get contact_typeUnknown => 'Desconocido';

  @override
  String get map_zoomIn => 'Acercar';

  @override
  String get map_zoomOut => 'Alejar';

  @override
  String get map_centerMap => 'Centrar mapa';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'Confirmado mediante GPS';

  @override
  String get pathTrace_legendInferred => 'Posición estimada';

  @override
  String get pathMap_viewSingle => 'Individual';

  @override
  String get pathMap_viewCombined => 'Combinado';

  @override
  String get pathMap_play => 'Reproducir';

  @override
  String get pathMap_pause => 'Pausa';

  @override
  String get pathMap_replay => 'Repetir';

  @override
  String get pathMap_stepBack => 'Salto anterior';

  @override
  String get pathMap_stepForward => 'Siguiente salto';

  @override
  String get pathMap_animationOn => 'Mostrar animación del paquete';

  @override
  String get pathMap_animationOff => 'Ocultar la animación del paquete';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Saltar $current de $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Rutas observadas: $count';
  }

  @override
  String get pathMap_primary => 'Principal';

  @override
  String pathMap_alternate(int index) {
    return 'Alternativo $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltos',
      one: '1 salto',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Segmento compartido';

  @override
  String get pathMap_legendEstimated => 'Segmento estimado';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Utilizado en $count rutas.';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltos no tienen ubicación — la ruta mostrada es parcial',
      one: '1 salto no tiene ubicación — la ruta mostrada es parcial',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Mostrar todas';

  @override
  String get pathMap_hidePath => 'Ocultar ruta';

  @override
  String get pathMap_showPath => 'Mostrar ruta';

  @override
  String get pathMap_collapsePanel => 'Cerrar panel';

  @override
  String get pathMap_expandPanel => 'Ampliar panel';

  @override
  String get pathMap_expandHopList => 'Ampliar lista de saltos';

  @override
  String get pathMap_showMap => 'Mostrar mapa';

  @override
  String get pathMap_noLocation => 'Sin ubicación';

  @override
  String get pathMap_followPacket => 'Seguir paquete';

  @override
  String get pathMap_unfollowPacket => 'Dejar de seguir el paquete';

  @override
  String get imageSend_title => 'Enviar imagen';

  @override
  String get imageSend_cropNote =>
      'Redimensionado a 512 × 512 · la relación de aspecto no se conservó';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Comprimido a unos $bytes bytes. El modelo del receptor lo reconstruye, así que los detalles serán distintos.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'Lo que ven los destinatarios';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Este dispositivo no puede previsualizar la reconstrucción.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repetido $count veces',
      one: 'repetido una vez',
      zero: 'no se oyó ningún repetidor',
    );
    return 'Paquete $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repetido $count veces',
      one: 'repetido una vez',
      zero: 'no se oyó ningún repetidor',
    );
    return 'Paquete de recuperación: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Preparando vista previa…';

  @override
  String get imageSend_tryAnother => 'Probar otra versión';

  @override
  String get imageSend_versionsHint =>
      'Cada versión se reconstruye de forma ligeramente distinta. Elige la que más se parezca a tu foto.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Versión $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paquetes',
      one: '1 paquete',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'El modelo de imagen aún no se ha descargado. Descárgalo en Configuración para enviar imágenes.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'Transmitido';

  @override
  String get imageSend_quality => 'Calidad';

  @override
  String get imageSend_qualityStandard => 'Estándar';

  @override
  String get imageSend_qualityHigh => 'Alta';

  @override
  String get imageSend_packetsLabel => 'Paquetes';

  @override
  String get imageSend_airtimeLabel => 'Tiempo de emisión';

  @override
  String get imageSend_sizeLabel => 'Carga útil';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paquetes',
      one: 'paquete',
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
  String get imageSend_radioUnknownTitle =>
      'Configuración de radio desconocida';

  @override
  String get imageSend_radioUnknownBody =>
      'Conéctate a un dispositivo para poder calcular el tiempo de emisión.';

  @override
  String get imageSend_longSendTitle => 'Transmisión larga';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Esto ocupará el canal durante unos $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Enrutamiento Flood: cada repetidor dentro del rango retransmite cada paquete, por lo que el canal permanece ocupado durante más tiempo que esto.';

  @override
  String get imageSend_parityTitle => 'Añadir paquete de recuperación';

  @override
  String get imageSend_paritySubtitle =>
      'Un paquete adicional. Los mensajes de grupo no se confirman, así que esto permite al receptor reconstruir la imagen si se pierde un solo paquete.';

  @override
  String get imageSend_send => 'Enviar';

  @override
  String get imageSend_cancel => 'Cancelar';

  @override
  String get imageSend_encodeFailed => 'Esta imagen no pudo ser codificada.';

  @override
  String get imageSend_codecDownloading =>
      'El modelo de imagen todavía se está descargando.';

  @override
  String get imageSend_codecUnavailable =>
      'El envío de imágenes no está disponible en este dispositivo.';

  @override
  String get imageSend_codecDisabled =>
      'Los mensajes de imagen están desactivados en la configuración.';

  @override
  String get imageSend_deviceUnsupported =>
      'Esta radio no puede enviar paquetes de imagen. Conecta un dispositivo con el firmware Companion versión 13 o superior.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Las imágenes se transmiten como datos grupales, por lo que solo se pueden enviar a un canal, no mediante mensajes directos.';

  @override
  String get imageSend_tooLarge =>
      'Esa imagen se codificó en más paquetes de los que permite el formato de malla.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paquetes',
      one: 'paquete',
    );
    return 'Imagen enviada en $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'La imagen no pudo ser enviada: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Envío de imagen — paquete $sent de $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nodo $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received de $total paquetes';
  }

  @override
  String get receivedImage_queued => 'Esperando para decodificar';

  @override
  String get receivedImage_tapToDecode => 'Toca para decodificar';

  @override
  String get receivedImage_decoding =>
      'Reconstruyendo… aproximadamente 1 segundo';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Imagen incompleta — llegaron $received de $total paquetes';
  }

  @override
  String get receivedImage_corrupt => 'La imagen no pudo ser reconstruida';

  @override
  String get receivedImage_decoderMissing =>
      'Imagen recibida — la decodificación de imágenes está desactivada';

  @override
  String get receivedImage_evicted => 'Imagen ya no almacenada';

  @override
  String get receivedImage_retry => 'Inténtalo de nuevo';

  @override
  String get receivedImage_decodeAgain => 'Decodificar de nuevo';

  @override
  String get receivedImage_openSettings => 'Configurar';

  @override
  String get receivedImage_tapToProcess => 'Toca para procesar';

  @override
  String get receivedImage_save => 'Guardar imagen';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Reconstruida por IA a partir de $bytes bytes; los detalles finos se generan, no se transmiten.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Reconstruida con IA';

  @override
  String get receivedImage_packetInfo => 'Información del paquete';

  @override
  String get receivedImage_parityRecovered =>
      'Un paquete se reconstruyó a partir del paquete de recuperación.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Reconstruida en $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'No se pudo guardar la imagen';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'paquetes',
      one: 'paquete',
    );
    return '$bytes bytes · $packets $_temp0';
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
    return 'Más de 158 bytes: se envía como máximo $count veces';
  }

  @override
  String get reviewMode_dialogTitle => '¿Entrar en el modo de revisión?';

  @override
  String get reviewMode_dialogBody =>
      'El modo de revisión se conecta a una radio simulada con contactos, canales y mensajes de ejemplo. No se necesita una radio real.';

  @override
  String get reviewMode_confirm => 'Entrar';

  @override
  String get reviewMode_cancel => 'Cancelar';

  @override
  String get reviewMode_banner => 'Modo de revisión — datos simulados';

  @override
  String get reviewMode_sendTest => 'Enviar mensaje de prueba';

  @override
  String get reviewMode_testSent => 'En breve llegará un mensaje de prueba.';

  @override
  String get reviewMode_exit => 'Salir';

  @override
  String reviewMode_connectFailed(String error) {
    return 'No se pudo iniciar el modo de revisión: $error';
  }

  @override
  String get channels_waitForSync =>
      'Los canales aún se están cargando desde la radio. Inténtalo de nuevo cuando termine la sincronización.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'El nombre es demasiado largo (máx. $maxBytes bytes).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: introduce un valor';
  }

  @override
  String get repeater_floodMaxAdvert => 'Máximo de saltos de anuncio Flood';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Máximo de saltos que puede recorrer un anuncio Flood (0-64, por defecto 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Máximo de saltos Flood sin región';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Máximo de saltos para Flood sin ámbito de región (0-64, por defecto 64). Un valor bajo como 3 mantiene local el tráfico sin región.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Igual que el máximo Flood';

  @override
  String get repeater_rxDelay => 'Retardo de recepción';

  @override
  String get repeater_rxDelayHelper =>
      'Retiene los paquetes Flood oídos con señal débil antes de reenviarlos, para que las rutas con señal fuerte vayan primero y se envíen menos duplicados (0-20, 0 lo desactiva).';

  @override
  String get repeater_cad => 'Detección de actividad del canal';

  @override
  String get repeater_cadHelper =>
      'Escucha si hay actividad antes de transmitir y espera mientras el canal está ocupado. Funciona junto con el límite de interferencia.';

  @override
  String get repeater_adcMultiplier => 'Calibración del voltaje de la batería';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplicador de la lectura del voltaje de la batería (0-10). 0 usa el valor por defecto de la placa.';

  @override
  String get repeater_boardSupportNote =>
      'No todas las placas lo admiten. Las placas no compatibles rechazan el cambio.';

  @override
  String get repeater_extraSf => 'Factores de propagación (SF) adicionales';

  @override
  String get repeater_extraSfHelper =>
      'Hasta 3 factores de propagación (SF) más para escuchar a la vez, separados por comas (por ejemplo 9,10). Déjalo vacío para desactivarlo.';

  @override
  String get repeater_lr2021Only =>
      'Solo para repetidores con radio LR2021. Los demás repetidores no tienen este ajuste y lo rechazan.';

  @override
  String get losMapDetailTooltip => 'Detalle del mapa';

  @override
  String get losUnitsTooltip => 'Unidades';

  @override
  String get losDistance => 'Distancia';

  @override
  String get losClearance => 'Margen libre';

  @override
  String get losBlockedBy => 'Bloqueado por';

  @override
  String get losObstruction => 'Obstáculo';

  @override
  String losDistanceFromA(String distance) {
    return '$distance desde A';
  }

  @override
  String get losWorstBadge => 'PEOR';

  @override
  String losBlockedAmount(String amount) {
    return 'Bloqueado $amount';
  }

  @override
  String get losFromA => 'Desde A';

  @override
  String get losFromB => 'Desde B';

  @override
  String get losElevation => 'Elevación';

  @override
  String get losCenterOnMap => 'Centrar en el mapa';

  @override
  String get losStatusClear => 'Despejado';

  @override
  String get losStatusMarginal => 'Marginal';

  @override
  String get losStatusBlocked => 'Bloqueado';

  @override
  String get losStatusCheckingShort => 'Comprobando';

  @override
  String get losStatusNoResult => 'Sin resultado';

  @override
  String get losSelectedPill => 'Seleccionado';

  @override
  String get gif_tapToLoad => 'Toca para cargar el GIF';

  @override
  String get gif_loadFailedRetry =>
      'No se puede cargar el GIF\nToca para reintentar';

  @override
  String get qr_cameraPermissionDenied =>
      'Permiso de cámara denegado.\nActiva el acceso a la cámara en los ajustes.';

  @override
  String get qr_cameraUnsupported =>
      'Cámara no compatible con este dispositivo.';

  @override
  String get qr_cameraUnavailableTitle => 'Cámara no disponible';

  @override
  String get qr_cameraUnavailableDesktop =>
      'La app no puede usar la cámara en Windows y Linux. Escanea un código QR desde una imagen.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'No se pudo iniciar la cámara.\n$details';
  }

  @override
  String get qr_flash => 'Flash';

  @override
  String get qr_switchCamera => 'Cambiar de cámara';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'No se pudo descargar el modelo de imagen: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Ocultar: permanece oculto hasta que salgas del mapa.';

  @override
  String get map_markerRemoveHint =>
      'Eliminar: permanece oculto hasta que lo restaures desde el menú de filtros.';

  @override
  String get map_markerRemoved => 'Marcador eliminado';

  @override
  String get map_restoreRemovedMarkers => 'Restaurar marcadores eliminados';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count eliminados';
  }

  @override
  String map_markersRestored(int count) {
    return '$count marcadores restaurados';
  }

  @override
  String get map_setLocationConfirmTitle => '¿Establecer como tu ubicación?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Tu nodo anunciará esta posición:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Establecer ubicación';

  @override
  String get map_locationSetSuccess => 'Ubicación del nodo actualizada';

  @override
  String get map_locationSetFailed =>
      'El dispositivo no confirmó la nueva ubicación. Inténtalo de nuevo.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count marcadores aquí';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count marcadores compartidos. Toca para verlos.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Tú y $count marcadores';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Marcador compartido: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Actualizar ubicación';

  @override
  String get map_locationUpdated => 'Ubicación actualizada';

  @override
  String map_locationNotShared(String name) {
    return '$name respondió sin ubicación';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Sin respuesta de $name';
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
    return 'Descarga cancelada. $count teselas en caché.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Área demasiado grande';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Esta área necesita $count teselas, más que el límite de $max. Elige un área más pequeña o reduce el zoom máximo.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Esto borra todos los mensajes de esta conversación de este dispositivo. No se puede deshacer.';

  @override
  String get channels_clearChatConfirm =>
      'Esto borra todos los mensajes de este canal de este dispositivo, incluidas las imágenes recibidas. No se puede deshacer.';

  @override
  String get channels_timeNow => 'ahora';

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
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Desconocido';

  @override
  String get pathMap_noSelfGpsFix => 'El nodo local no tiene fijación GPS';

  @override
  String pathTrace_sendFailed(String error) {
    return 'No se pudo enviar el trazado de ruta: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Los datos de elevación requieren conexión a internet';

  @override
  String get losResultStale => 'Desactualizado: la altura de la antena cambió';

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
  String get telemetry_loading => 'Cargando telemetría…';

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
      'No hay conexión con una radio. Conéctate e inténtalo de nuevo.';

  @override
  String get settings_requiresConnection =>
      'Conéctate a una radio para usar esto';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Potencia TX inválida ($min a $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Ajustes del contacto guardados';

  @override
  String get settings_locationClearHelper =>
      'Deja ambos campos vacíos para eliminar tu ubicación.';

  @override
  String get settings_locationCleared => 'Ubicación eliminada';

  @override
  String get settings_regionFetchDiscovering =>
      'Buscando repetidores cercanos…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Consultando al repetidor $current de $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Aún no se conoce ningún repetidor. Añade un repetidor como contacto o espera a que anuncie su presencia, e inténtalo de nuevo.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Ningún repetidor cercano respondió. Acércate a un repetidor e inténtalo de nuevo.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Enrutamiento';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Restablecer la configuración de enrutamiento';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Restaurar los ajustes de enrutamiento de esta sección a sus valores predeterminados';

  @override
  String get appSettings_routingResetToDefault =>
      'Configuración de enrutamiento restablecida';

  @override
  String get appSettings_imageMessagesSection => 'Mensajes de imagen';

  @override
  String get appSettings_showApiKey => 'Mostrar clave de API';

  @override
  String get appSettings_hideApiKey => 'Ocultar clave de API';

  @override
  String get translation_defaultModelName => 'Modelo';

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
  String get repeater_radioDisconnected => 'Radio desconectada';

  @override
  String get repeater_radioDisconnectedHint =>
      'Vuelve a conectarte a tu radio para enviar comandos, actualizar o guardar cambios.';

  @override
  String get repeater_cliSend => 'Enviar comando';

  @override
  String get repeater_cliCopyTranscript => 'Copiar transcripción';

  @override
  String get repeater_cliShareTranscript => 'Compartir transcripción';

  @override
  String get repeater_cliTranscriptCopied => 'Transcripción copiada';

  @override
  String get repeater_cliClearHistoryConfirm =>
      '¿Borrar el historial de comandos? No se puede deshacer.';

  @override
  String get repeater_cliSearchCommands => 'Buscar comandos';

  @override
  String get repeater_cliNoMatchingCommands => 'Ningún comando coincide';

  @override
  String get debugLog_clearConfirm =>
      '¿Borrar todas las entradas del registro? No se puede deshacer.';

  @override
  String get repeater_unsavedChangesTitle => 'Cambios sin guardar';

  @override
  String get repeater_unsavedChangesMessage =>
      'Tienes cambios que no se han guardado en el repetidor.';

  @override
  String get repeater_discardChanges => 'Descartar';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: comando enviado. El repetidor no responde a este comando.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value no es válido';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'La clave privada debe tener exactamente $length caracteres hexadecimales';
  }

  @override
  String get contacts_advertFailed => 'No se pudo enviar el anuncio';

  @override
  String get contacts_manageGroups => 'Gestionar grupos';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Prefijo de clave $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Conectado a';

  @override
  String get usbChooseSerialPort => 'Elegir puerto serie';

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
  String get networkMap_settingsSection => 'Mapa de la red';

  @override
  String get networkMap_uploadTitle => 'Compartir lo que escucha mi radio';

  @override
  String get networkMap_uploadExplanation =>
      'Cuando esto está activado y tu radio está conectada, la app envía un breve resumen de los paquetes que escucha tu radio al mapa de la red de MeshCore Open, para que todos puedan ver qué repetidores existen y cómo se conectan. Envía el tipo, la ruta, los saltos, la intensidad de señal y el tamaño de cada paquete, además de los nombres y ubicaciones aproximadas de los repetidores a partir de sus propios adverts. Nunca envía el texto de los mensajes, quién habla con quién, nombres de canales, tus contactos ni tu posición exacta: las ubicaciones se redondean a unos 2 km y tu app recibe un ID aleatorio nuevo cada día.';

  @override
  String get networkMap_whatWeCollect => 'Qué recopilamos';

  @override
  String get networkMap_promptTitle => '¿Ayudar a construir el mapa de la red?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open puede compartir lo que escucha tu radio con el mapa público de la red en map.meshcoreopen.org, para que todos puedan ver qué repetidores existen y cómo se conectan.\n\nNunca envía el texto de los mensajes, quién habla con quién, nombres de canales, tus contactos ni tu posición exacta. Las ubicaciones se redondean a unos 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Puedes cambiarlo cuando quieras en Configuración → Configuración de la App → Mapa de la red.';

  @override
  String get networkMap_promptAccept => 'Compartir';

  @override
  String get networkMap_promptDecline => 'No, gracias';

  @override
  String get networkMap_statusOff => 'Desactivado. No se envía nada.';

  @override
  String get networkMap_statusWaiting =>
      'Activado. Esperando conexión con la radio.';

  @override
  String get networkMap_statusNothingSent =>
      'Activado. Aún no se ha enviado nada.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Último envío $time. $count paquetes hoy.';
  }

  @override
  String get networkMap_sourceLocal => 'Local';

  @override
  String get networkMap_sourceOnline => 'En línea';

  @override
  String get networkMap_sourceBoth => 'Ambos';

  @override
  String get networkMap_sourceLocalHint => 'Nodos que tu radio ha escuchado';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repetidores del mapa de red en línea';

  @override
  String get networkMap_sourceBothHint =>
      'Los nodos de tu radio más el mapa de red en línea';

  @override
  String get networkMap_zoomInHint =>
      'Acerca el zoom para ver el mapa de la red en línea';

  @override
  String get networkMap_loadFailed =>
      'No se pudo cargar el mapa de la red en línea';

  @override
  String get networkMap_inYourContacts => 'En tus contactos';

  @override
  String get networkMap_status => 'Estado';

  @override
  String get networkMap_statusActive => 'Activo en la última hora';

  @override
  String get networkMap_statusRecent => 'Escuchado en el último día';

  @override
  String get networkMap_statusStale => 'No escuchado recientemente';

  @override
  String get networkMap_confirmed => 'Confirmado';

  @override
  String get networkMap_singleSource => 'Fuente única, aún sin confirmar';

  @override
  String get networkMap_reports => 'Reportes';

  @override
  String get networkMap_locationEstimated =>
      'Ubicación aproximada, estimada según quién lo escuchó';

  @override
  String get networkMap_locationAdvertised =>
      'Ubicación aproximada, de su propio advert';

  @override
  String get networkMap_heardByRadio => 'Escuchado por tu radio';

  @override
  String get networkMap_inYourArea => 'En tu zona';

  @override
  String get networkMap_farAway =>
      'Muy lejos. La administración no podrá alcanzarlo.';

  @override
  String get networkMap_addToContacts => 'Añadir a contactos';

  @override
  String get networkMap_manage => 'Administrar';

  @override
  String get networkMap_addedToContacts => 'Añadido a contactos';

  @override
  String get networkMap_addFailed => 'No se pudo añadir a contactos';

  @override
  String get networkMap_unnamed => 'Repetidor sin nombre';

  @override
  String get holidayGreeting_halloween =>
      'Feliz Halloween|Feliz Noche de Brujas|Feliz Noche de Halloween|Felices Halloween|Truco o trato';

  @override
  String get holidayGreeting_thanksgiving =>
      'Feliz Día de Acción de Gracias|Feliz Thanksgiving|Feliz Día de Gracias|Feliz Acción de Gracias';

  @override
  String get holidayGreeting_christmas =>
      'Feliz Navidad|Felices Fiestas|Feliz Nochebuena|Felices Navidades|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Feliz Año Nuevo|Próspero Año Nuevo|Feliz Año|Feliz Nochevieja|Próspero Año|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Cargar mensajes anteriores';

  @override
  String get messageFilter_title => 'Filtro de mensajes';

  @override
  String get messageFilter_settingsSubtitle =>
      'Oculta mensajes de spam y repetidos';

  @override
  String get messageFilter_enabled => 'Filtrar mensajes';

  @override
  String get messageFilter_filteringSection => 'Filtrado';

  @override
  String get messageFilter_enabledSubtitle =>
      'Se aplica a todos los canales salvo que se desactive en su menú';

  @override
  String get messageFilter_info =>
      'Oculta el spam y los mensajes repetidos en los canales. Funciona solo en la app y no afecta a tu radio Companion.';

  @override
  String get messageFilter_displayTitle => 'Mensajes filtrados';

  @override
  String get messageFilter_displayHide => 'Ocultar por completo';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Ocultar los mensajes filtrados en lugar de mostrar un aviso';

  @override
  String get messageFilter_rulesSection => 'Tus reglas';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Reglas ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Reglas';

  @override
  String get messageFilter_rulesHint =>
      'Ocultar mensajes por palabra, frase o nombre de remitente';

  @override
  String get messageFilter_rulesEmptyTitle => 'Aún no hay reglas';

  @override
  String get messageFilter_rulesEmpty =>
      'Añade una palabra, frase o nombre de remitente para ocultar los mensajes que coincidan';

  @override
  String get messageFilter_addRule => 'Añadir regla';

  @override
  String get messageFilter_editRule => 'Editar regla';

  @override
  String get messageFilter_rulePattern => 'Palabra, frase o nombre';

  @override
  String get messageFilter_rulePatternHint => 'p. ej. meshos';

  @override
  String get messageFilter_ruleWhere => 'Buscar en';

  @override
  String get messageFilter_ruleFieldText => 'Texto del mensaje';

  @override
  String get messageFilter_ruleFieldSender => 'Nombre del remitente';

  @override
  String get messageFilter_ruleFieldBoth => 'Ambos';

  @override
  String get messageFilter_ruleMatch => 'Coincidencia';

  @override
  String get messageFilter_ruleMatchContains => 'Contiene';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Palabra completa';

  @override
  String get messageFilter_ruleMatchExact => 'Exacta';

  @override
  String get messageFilter_ruleDeleted => 'Regla eliminada';

  @override
  String get messageFilter_ruleSaved => 'Regla guardada';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reglas eliminadas',
      one: '1 regla eliminada',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => '¿Eliminar reglas?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count reglas del filtro de mensajes?',
      one: '¿Eliminar 1 regla del filtro de mensajes?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reglas activadas',
      one: '1 regla activada',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reglas desactivadas',
      one: '1 regla desactivada',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Buscar reglas';

  @override
  String get messageFilter_rulesNoResults => 'No hay reglas coincidentes';

  @override
  String get messageFilter_selectRules => 'Seleccionar reglas';

  @override
  String get messageFilter_turnOn => 'Activar';

  @override
  String get messageFilter_turnOff => 'Desactivar';

  @override
  String get messageFilter_automaticSection => 'Automático';

  @override
  String get messageFilter_duplicates => 'Mensajes repetidos';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Enviado de nuevo por una persona o por 3 o más personas';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Envíos para contar como repetición: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'Una persona, cada envío a menos de 10 minutos del anterior';

  @override
  String get messageFilter_repeatedCharacters => 'Caracteres repetidos';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Secuencias largas de un mismo carácter, como \"aaaaaaaaaaaaaaaaaaaa\"';

  @override
  String get messageFilter_futureTimestamps => 'Horas de mensaje futuras';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Enviados con una hora adelantada más de 5 minutos. También oculta a quienes tienen mal el reloj de la radio.';

  @override
  String get messageFilter_learning => 'Aprender de las denuncias de spam';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Marcados como spam: $spam, como no spam: $notSpam';
  }

  @override
  String get messageFilter_resetLearning => 'Restablecer aprendizaje';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Olvidar todo lo aprendido de los mensajes marcados como spam y de los mensajes recientes';

  @override
  String get messageFilter_resetLearningNothing =>
      'Aún no se ha aprendido nada';

  @override
  String get messageFilter_resetLearningConfirm =>
      '¿Olvidar todo lo que ha aprendido el filtro? Tus reglas se conservan.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Mensajes filtrados ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Lista de hasta 200 mensajes filtrados recientes de todos los canales';

  @override
  String get messageFilter_filteredMessagesEmpty => 'No hay mensajes filtrados';

  @override
  String get messageFilter_ghostSingle => 'Mensaje oculto · Toca para ver';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes ocultos · Toca para ver',
      one: '$count mensaje oculto · Toca para ver',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Mostrando mensaje oculto · Toca para ocultar';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrando $count mensajes ocultos · Toca para ocultar',
      one: 'Mostrando 1 mensaje oculto · Toca para ocultar',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Filtrado: coincide con \"$pattern\"';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Filtrado: remitente \"$pattern\"';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Filtrado: caracteres repetidos';

  @override
  String get messageFilter_reasonDuplicate => 'Filtrado: mensaje repetido';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Filtrado: el mismo mensaje de varios remitentes';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Filtrado: enviado con una hora futura';

  @override
  String get messageFilter_reasonLearned =>
      'Filtrado: se parece a mensajes que marcaste como spam';

  @override
  String get messageFilter_reasonManual => 'Filtrado: lo marcaste como spam';

  @override
  String get messageFilter_notSpam => 'No es spam';

  @override
  String get messageFilter_hideAgain => 'Ocultar';

  @override
  String get messageFilter_markSpam => 'Marcar como spam';

  @override
  String get messageFilter_markedSpam => 'Marcado como spam';

  @override
  String get messageFilter_markedNotSpam => 'Marcado como no spam';

  @override
  String get messageFilter_filterSender => 'Filtrar este remitente';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return '¿Ocultar todos los mensajes de \"$name\"?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Filtrar mensajes como este…';

  @override
  String get messageFilter_channelToggle => 'Filtrar mensajes en este canal';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Oculto por tu filtro de mensajes';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Sin conexión · $name';
  }

  @override
  String get appBar_offline => 'Sin conexión';

  @override
  String get appBar_reconnecting => 'Reconectando…';

  @override
  String get connectSheet_title => 'Conectar una radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Reconectar con $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Elegir una radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB o TCP';

  @override
  String get connectSheet_stopReconnecting => 'Dejar de reconectar';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'No se pudo conectar con $name. Comprueba que esté encendida y cerca.';
  }

  @override
  String get chat_composerOffline =>
      'Conéctate a una radio para enviar mensajes';

  @override
  String get modelDownload_notDownloaded => 'No descargado';

  @override
  String get modelDownload_downloading => 'Descargando';

  @override
  String get modelDownload_active => 'Activo';

  @override
  String get modelDownload_failed => 'No se pudo descargar';

  @override
  String get modelDownload_incomplete => 'Incompleto';

  @override
  String get modelDownload_verifying => 'Comprobando la descarga';

  @override
  String get modelDownload_useModel => 'Usar este modelo';

  @override
  String modelDownload_removeFailed(String error) {
    return 'No se pudo quitar el modelo: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Compresión';

  @override
  String chatCompression_label(String mode) {
    return 'Compresión: $mode';
  }

  @override
  String get chatCompression_off => 'Desactivada';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'Se aplica a los mensajes que envíes en este chat. Se guarda en este teléfono.';

  @override
  String get chatCompression_offDescription =>
      'Sin compresión. Envía tu texto exactamente como lo escribes. Cualquier app puede leerlo. No ahorra bytes.';

  @override
  String get chatCompression_smazDescription =>
      'Compresión sin pérdida para textos cortos. La app del destinatario debe admitir SMAZ; otras apps muestran texto ilegible «s:…». Solo se usa cuando reduce el mensaje, así que no todos los mensajes se comprimen.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Con pérdida. Cambia algunas letras cirílicas por letras latinas parecidas (А→A, З→3) para ahorrar bytes. Se lee en cualquier app sin decodificar, pero los caracteres exactos cambian, incluidos tus propios mensajes enviados aquí. Copiar, buscar y los textos técnicos pueden verse afectados. Los resultados dependen del perfil elegido.';

  @override
  String get chatCompression_profile => 'Perfil Cyr2Lat';

  @override
  String get chatCompression_noStorageId =>
      'No se puede cambiar la compresión hasta que este canal se haya sincronizado desde la radio.';

  @override
  String get chatCompression_saveFailed =>
      'No se pudo guardar el ajuste de compresión. Se muestra el ajuste guardado.';

  @override
  String get messageMeta_smazCompressed => 'Comprimido con SMAZ';

  @override
  String get addContact_title => 'Añadir contacto';

  @override
  String get addContact_infoBanner =>
      'Si conoces la clave pública de alguien con quien quieres contactar, puedes añadirlo manualmente sin esperar a que envíe un anuncio.';

  @override
  String get addContact_contactType => 'Tipo de contacto';

  @override
  String get addContact_name => 'Nombre';

  @override
  String get addContact_nameRequired => 'Introduce un nombre';

  @override
  String get addContact_publicKeyHex => 'Clave pública (hex)';

  @override
  String get addContact_publicKeyRequired => 'Introduce una clave pública';

  @override
  String get addContact_publicKeyInvalid =>
      'La clave pública debe tener 64 caracteres hexadecimales (32 bytes)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Clave pública rellenada. Elige un tipo de contacto, introduce un nombre y pulsa guardar.';

  @override
  String get addContact_fromDiscovered => 'Añadir desde contactos descubiertos';

  @override
  String get addContact_saveFailed => 'No se pudo añadir el contacto.';

  @override
  String get coordinateMap_title => 'Ubicación';

  @override
  String get coordinate_copyLocation => 'Copiar ubicación';

  @override
  String get coordinate_openInMaps => 'Abrir en mapas';

  @override
  String get coordinate_copied => 'Ubicación copiada';

  @override
  String get chess_menuGames => 'Partidas de ajedrez';

  @override
  String chess_menuGamesCount(int count) {
    return 'Partidas de ajedrez ($count)';
  }

  @override
  String get chess_sheetTitle => 'Ajedrez';

  @override
  String get chess_sectionNewGame => 'Nueva partida';

  @override
  String get chess_sectionYourGames => 'Tus partidas';

  @override
  String get chess_sectionInvites => 'Invitaciones abiertas';

  @override
  String get chess_sectionLive => 'Partidas en vivo';

  @override
  String get chess_sectionFinished => 'Terminadas';

  @override
  String get chess_newChallenge => 'Retar a alguien';

  @override
  String get chess_newChallengeSubtitle =>
      'Elige a alguien oído recientemente en este canal';

  @override
  String get chess_newOpenInvite => 'Publicar una invitación abierta';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Cualquiera en este canal puede aceptar';

  @override
  String get chess_emptyTitle => 'Aún no hay partidas';

  @override
  String get chess_emptySubtitle =>
      'Reta a alguien o publica una invitación abierta. Cualquiera en el canal puede mirar.';

  @override
  String chess_vs(String white, String black) {
    return '$white contra $black';
  }

  @override
  String get chess_unknownPlayer => 'Desconocido';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter ha retado a $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Tu invitación abierta';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Has retado a $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Partida con $name';
  }

  @override
  String get chess_rowStarting => 'Esperando a que empiece la partida';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Jugada $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name busca partida';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name te ha retado';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Tiempo por jugada: $deadline';
  }

  @override
  String get chess_accept => 'Aceptar';

  @override
  String get chess_decline => 'Rechazar';

  @override
  String get chess_remove => 'Quitar';

  @override
  String get chess_cancelInvite => 'Cancelar invitación';

  @override
  String get chess_cancelInviteTitle => '¿Cancelar esta invitación?';

  @override
  String get chess_sendFailed =>
      'No se pudo enviar. Revisa la conexión con la radio.';

  @override
  String chess_challengeSent(String name) {
    return 'Reto enviado a $name';
  }

  @override
  String get chess_inviteSent => 'Invitación abierta publicada';

  @override
  String get chess_pickOpponent => 'A quién retar';

  @override
  String get chess_noRecentSenders =>
      'Nadie ha publicado en este canal recientemente.';

  @override
  String get chess_deadlineLabel => 'Tiempo por jugada';

  @override
  String get chess_deadlineNone => 'Sin límite';

  @override
  String get chess_deadline15m => '15 minutos';

  @override
  String get chess_deadline1h => '1 hora';

  @override
  String get chess_deadline6h => '6 horas';

  @override
  String get chess_deadline1d => '1 día';

  @override
  String get chess_deadline3d => '3 días';

  @override
  String get chess_colourLabel => 'Tu color';

  @override
  String get chess_colourRandom => 'Aleatorio';

  @override
  String get chess_colourWhite => 'Blancas';

  @override
  String get chess_colourBlack => 'Negras';

  @override
  String get chess_sendChallenge => 'Enviar reto';

  @override
  String get chess_postInvite => 'Publicar invitación';

  @override
  String get chess_gameGone => 'Esta partida ya no está disponible.';

  @override
  String chess_playerYou(String name) {
    return '$name (tú)';
  }

  @override
  String get chess_toMoveChip => 'Su turno';

  @override
  String get chess_statusYourMove => 'Te toca';

  @override
  String chess_statusWaiting(String name) {
    return 'Esperando a $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Mueve $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Quedan $time para esta jugada';
  }

  @override
  String get chess_statusOverdue => 'Se acabó el tiempo de esta jugada';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name ofrece tablas';
  }

  @override
  String get chess_statusUnknownPosition =>
      'El tablero aparecerá con la siguiente jugada.';

  @override
  String get chess_statusUnverified =>
      'Jugadores aún sin confirmar. Pide una actualización para comprobarlos.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Jugadores sin confirmar: este teléfono no oyó la invitación.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Es posible que tu jugada no se haya enviado. Toca «Pedir actualización» para enviarla de nuevo.';

  @override
  String get chess_actionResign => 'Abandonar';

  @override
  String get chess_actionOfferDraw => 'Ofrecer tablas';

  @override
  String get chess_actionAcceptDraw => 'Aceptar tablas';

  @override
  String get chess_actionClaimTimeout => 'Reclamar victoria por tiempo';

  @override
  String get chess_actionNudge => 'Pedir actualización';

  @override
  String get chess_actionNudgeTooltip =>
      'Pide a los jugadores que reenvíen la última jugada';

  @override
  String get chess_resignConfirmTitle => '¿Abandonar esta partida?';

  @override
  String get chess_resignConfirmBody => 'Tu oponente gana.';

  @override
  String get chess_movesTitle => 'Jugadas';

  @override
  String get chess_noMovesYet => 'Aún no hay jugadas';

  @override
  String get chess_movesMissed => '(perdida)';

  @override
  String get chess_promoteTitle => 'Coronar a';

  @override
  String get chess_pieceQueen => 'Dama';

  @override
  String get chess_pieceRook => 'Torre';

  @override
  String get chess_pieceBishop => 'Alfil';

  @override
  String get chess_pieceKnight => 'Caballo';

  @override
  String get chess_pieceKing => 'Rey';

  @override
  String get chess_piecePawn => 'Peón';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, blancas';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, negras';
  }

  @override
  String get chess_resultDraw => 'Tablas';

  @override
  String chess_resultWon(String name) {
    return 'Ganó $name';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Jaque mate';

  @override
  String get chess_endResignation => 'Abandono';

  @override
  String get chess_endTimeout => 'Por tiempo';

  @override
  String get chess_endDrawAgreed => 'Tablas por acuerdo';

  @override
  String get chess_endStalemate => 'Rey ahogado';

  @override
  String get chess_endInsufficient => 'Material insuficiente para dar mate';

  @override
  String get chess_endFiftyMoves => 'Regla de los 50 movimientos';

  @override
  String get chess_endRepetition => 'Repetición';

  @override
  String get chess_endCancelled => 'Invitación cancelada';

  @override
  String get chess_endDeclined => 'Reto rechazado';

  @override
  String get chess_endExpired => 'Invitación caducada';

  @override
  String get chess_endTaken => 'Otra persona aceptó antes';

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
  String get chess_notificationSender => 'Ajedrez';

  @override
  String chess_notifyChallenge(String name) {
    return '$name te ha retado a una partida';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name ha aceptado tu partida';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name ha aceptado tu partida. Juegas con blancas, te toca.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name ha rechazado tu reto';
  }

  @override
  String get chess_notifyTaken => 'Otra persona aceptó esa partida antes';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Tu partida ha empezado. Juegas con blancas, te toca.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name jugó $move. Te toca.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Tu partida con $name ha terminado';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name abandonó. Ganas tú.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name ofrece tablas';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name ha aceptado las tablas';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name reclamó la victoria por tiempo';
  }

  @override
  String get messageUrlImageLoadFailed => 'No se puede cargar la imagen';

  @override
  String get repeater_accessRegionsTitle => 'Acceso y regiones';

  @override
  String get repeater_aclAdd => 'Añadir acompañante';

  @override
  String get repeater_aclAddAction => 'Añadir acompañante';

  @override
  String get repeater_aclEmpty => 'No hay acompañantes en la ACL';

  @override
  String get repeater_aclInvalidPubkey =>
      'Introduzca la clave pública completa (64 caracteres hexadecimales)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'No se pudo cargar la ACL: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Toque actualizar para cargar la ACL desde el repetidor';

  @override
  String get repeater_aclManualAdd => 'Añadir';

  @override
  String get repeater_aclManualEntry => 'Clave pública';

  @override
  String get repeater_aclManualEntryHelper =>
      'Clave pública completa en hexadecimal (64 caracteres)';

  @override
  String get repeater_aclNoCompanionsFound => 'No se encontraron acompañantes';

  @override
  String get repeater_aclRefresh => 'Actualizar ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Eliminar $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return '¿Eliminar a $name de la ACL?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Eliminar de la ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Eliminar de la ACL';

  @override
  String get repeater_aclRole => 'Rol';

  @override
  String get repeater_aclRoleAdmin => 'Administrador';

  @override
  String get repeater_aclRoleGuest => 'Invitado';

  @override
  String get repeater_aclRoleReadOnly => 'Solo lectura';

  @override
  String get repeater_aclRoleReadWrite => 'Lectura y escritura';

  @override
  String get repeater_aclScreenTitle => 'Lista de control de acceso';

  @override
  String get repeater_aclSearch => 'Buscar acompañantes';

  @override
  String get repeater_aclTileSubtitle =>
      'Acompañantes autorizados a iniciar sesión en este repetidor';

  @override
  String get repeater_aclTitle => 'Control de acceso';

  @override
  String get repeater_aclUnknownNode => 'Nodo desconocido';

  @override
  String get repeater_cliCommandCopied => 'Comando copiado';

  @override
  String get repeater_cliResendCommand => 'Reenviar comando';

  @override
  String get repeater_regionsAdd => 'Añadir región';

  @override
  String get repeater_regionsAddAction => 'Añadir región';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Subregión de $parent';
  }

  @override
  String get repeater_regionsDefault => 'Región predeterminada';

  @override
  String get repeater_regionsDefaultHelper =>
      'Ámbito usado para el tráfico propio de este repetidor';

  @override
  String get repeater_regionsDefaultNone => 'Ninguna';

  @override
  String get repeater_regionsEmpty => 'No hay regiones definidas';

  @override
  String get repeater_regionsFloodAllowed => 'Flood permitido';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Permitir flood';

  @override
  String get repeater_regionsFloodDenied => 'Flood denegado';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Denegar flood';

  @override
  String get repeater_regionsHasChildren =>
      'tiene subregiones. Elimínalas primero';

  @override
  String get repeater_regionsHome => 'Región de origen';

  @override
  String get repeater_regionsHomeHelper =>
      'Dónde se sitúa este repetidor en el árbol de regiones';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'No se pudieron cargar las regiones: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Toque actualizar para cargar las regiones desde el repetidor';

  @override
  String get repeater_regionsParent => 'Región principal';

  @override
  String get repeater_regionsParentHelper =>
      'Opcional. Coloca la nueva región dentro de una existente';

  @override
  String get repeater_regionsRefresh => 'Actualizar regiones';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Eliminar $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return '¿Eliminar $name del repetidor?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Eliminar región';

  @override
  String get repeater_regionsRemoveTooltip => 'Eliminar región';

  @override
  String get repeater_regionsScreenTitle => 'Regiones del repetidor';

  @override
  String get repeater_regionsTileSubtitle =>
      'Regiones flood y región de origen de este repetidor';

  @override
  String get repeater_regionsTitle => 'Regiones';

  @override
  String get repeater_regionsWildcard => 'Sin ámbito (*)';

  @override
  String get repeater_startOta => 'Iniciar OTA';

  @override
  String get repeater_startOtaConfirm =>
      'Esto pondrá el repetidor en modo OTA. ¿Continuar?';

  @override
  String get repeater_startOtaSubtitle =>
      'Esto pondrá el repetidor en modo OTA';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Última conexión $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow =>
      'Última conexión hace un momento';

  @override
  String get deviceInfo_storage => 'Almacenamiento';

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
  String get deviceInfo_device => 'Dispositivo';

  @override
  String get deviceInfo_model => 'Modelo';

  @override
  String get deviceInfo_buildDate => 'Fecha de compilación';

  @override
  String get deviceInfo_runningSince => 'En marcha desde';

  @override
  String get deviceInfo_radioClock => 'Reloj de la radio';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration de retraso';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration de adelanto';
  }

  @override
  String get deviceInfo_clockInSync => 'Sincronizado';

  @override
  String get deviceInfo_connection => 'Conexión';

  @override
  String get deviceInfo_link => 'Interfaz';

  @override
  String get deviceInfo_connectedSince => 'Conectado desde';

  @override
  String get deviceInfo_lastConnected => 'Última conexión';

  @override
  String get deviceInfo_signal => 'Señal';

  @override
  String get deviceInfo_signalUpdated => 'Se actualiza cada 10s';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'PIN de Bluetooth';

  @override
  String get deviceInfo_pinFixed => 'Fijo';

  @override
  String get deviceInfo_pinNotFixed => 'No fijo';

  @override
  String get deviceInfo_pinNotFixedHint => 'Aleatorio o 123456';

  @override
  String get deviceInfo_reportPinNotFixed =>
      'No fijo (aleatorio o predeterminado)';

  @override
  String get deviceInfo_locationSet => 'Definida';

  @override
  String get deviceInfo_locationNotSet => 'No definida';

  @override
  String get deviceInfo_showPin => 'Mostrar PIN';

  @override
  String get deviceInfo_hidePin => 'Ocultar PIN';

  @override
  String get deviceInfo_frequency => 'Frecuencia';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'Potencia TX';

  @override
  String get deviceInfo_hashSize => 'Tamaño del hash';

  @override
  String get deviceInfo_repeat => 'Repetición';

  @override
  String get deviceInfo_on => 'Activado';

  @override
  String get deviceInfo_off => 'Desactivado';

  @override
  String get deviceInfo_airtimeDescription =>
      'Total desde que arrancó la radio';

  @override
  String get deviceInfo_privacy => 'Privacidad';

  @override
  String get deviceInfo_transmit => 'Transmisión';

  @override
  String get deviceInfo_receive => 'Recepción';

  @override
  String get deviceInfo_telemetryDescription =>
      'De tu radio, se actualiza al abrir o actualizar la página';

  @override
  String get deviceInfo_asText => 'Como texto';

  @override
  String get deviceInfo_viewAsText => 'Ver como texto';

  @override
  String get deviceInfo_copied => 'Información del dispositivo copiada';

  @override
  String get deviceInfo_saved => 'Información del dispositivo guardada';

  @override
  String get deviceInfo_reportGenerated => 'Generado';

  @override
  String get deviceInfo_protocolVersion => 'Versión del protocolo';

  @override
  String get deviceInfo_customVars => 'Variables personalizadas';

  @override
  String get deviceInfo_maxTxPower => 'Potencia TX máx.';

  @override
  String get deviceInfo_noiseFloor => 'Nivel de ruido';

  @override
  String get deviceInfo_lastRssi => 'Último RSSI';

  @override
  String get deviceInfo_lastSnr => 'Último SNR';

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
      other: '$days días',
      one: '$days día',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      one: '$hours hora',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      one: '$hours hora',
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
  String get deviceInfo_app => 'App';

  @override
  String get shareContact_title => 'Compartir contacto';

  @override
  String get shareContact_scanHint => 'Escanea para añadir este contacto';

  @override
  String get shareContact_copyKey => 'Copiar clave';

  @override
  String get shareContact_shareFailed => 'No se pudo compartir el contacto';

  @override
  String get shareContact_info =>
      'Para chatear directamente con alguien, esa persona debe tenerte en sus contactos y tú debes tenerla en los tuyos.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return '¿Unirse a #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'Esto añade un canal de hashtag público. Cualquiera puede unirse.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'Esto añade un canal de hashtag de la comunidad $community. Solo los miembros de esa comunidad pueden unirse.';
  }

  @override
  String get chat_joinHashtagAction => 'Unirse';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'No se pudo unir a #$tag';
  }

  @override
  String get mention_suggestions => 'Sugerencias de mención';

  @override
  String get mention_recent => 'Reciente';

  @override
  String get repeater_deviceInfoSubtitle =>
      'Firmware e información del propietario';

  @override
  String get repeaterInfo_operatorInfo => 'Información del propietario';

  @override
  String get repeaterInfo_firmwareCopied => 'Versión del firmware copiada';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Basado en MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Compilación $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied =>
      'Información del propietario copiada';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Sin respuesta del repetidor';

  @override
  String get repeaterInfo_needsFirmware =>
      'El firmware de este repetidor no comparte su versión ni la información del propietario. Requiere v1.12 o posterior.';

  @override
  String get repeaterInfo_adminDetails => 'Detalles de administrador';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Cada valor se solicita solo al tocarlo';

  @override
  String get repeaterInfo_tapToLoad => 'Toca para cargar';

  @override
  String get repeaterInfo_lastReset => 'Último reinicio';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Apagado: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'No disponible en este firmware';

  @override
  String get repeaterInfo_notOnBoard => 'No disponible en esta placa';

  @override
  String get repeaterInfo_power => 'Alimentación';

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
    return 'Externa: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Carga: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: sin respuesta';
  }

  @override
  String get common_yes => 'Sí';

  @override
  String get common_no => 'No';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'No definida';

  @override
  String get mcoimg_drawAction => 'Dibujar imagen (MCOimg)';

  @override
  String get mcoimg_received => 'Imagen recibida';

  @override
  String get mcoimg_cannotSend => 'La imagen MCOimg no cabe en un solo paquete';

  @override
  String get mcoimg_saved => 'Imagen guardada';

  @override
  String get mcoimg_startTitle => 'Enviar un dibujo';

  @override
  String get mcoimg_drawNew => 'Dibujar un nuevo MCOimg';

  @override
  String get mcoimg_drawShapes => 'Dibujar con formas y texto';

  @override
  String get mcoimg_importPicture => 'Importar una foto';

  @override
  String get mcoimg_couldNotReadImage => 'No se pudo leer esa imagen';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes B)';
  }

  @override
  String get mcoimg_importTitle => 'Importar imagen';

  @override
  String get mcoimg_size => 'Tamaño';

  @override
  String get mcoimg_palette => 'Paleta';

  @override
  String get mcoimg_paletteMonochrome => 'Monocromo';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => 'Tramado';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return 'Usando $profile, $width × $height, para que quepa en un paquete';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bytes · 1 paquete';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bytes · 1 paquete · NO CABE';
  }

  @override
  String get mcoimg_useInEditor => 'Usar en el editor';

  @override
  String get mcoimg_transportChannelData => 'Datos de canal';

  @override
  String get mcoimg_transportChannelText => 'Texto de canal';

  @override
  String get mcoimg_transportDirectMessage => 'Mensaje directo';

  @override
  String get mcoimg_sendTitle => 'Enviar MCOimg';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget bytes';
  }

  @override
  String get mcoimg_airtime => 'Tiempo de emisión';

  @override
  String get mcoimg_airtimeUnknown => 'desconocido';

  @override
  String get mcoimg_conversionWarning =>
      'Esta codificación convierte el dibujo; los colores o la posibilidad de editarlo pueden cambiar.';

  @override
  String get mcoimg_doesNotFit => 'No cabe';

  @override
  String get mcoimg_saveAsPng => 'Guardar como PNG';

  @override
  String get mcoimg_copyPayload => 'Copiar carga útil';

  @override
  String get mcoimg_payloadCopied => 'Carga útil de la imagen copiada';

  @override
  String get mcoimg_unsupportedFormat => 'Formato de imagen no compatible';

  @override
  String get mcoimg_decodeFailed => 'No se pudo mostrar esta imagen';

  @override
  String get mcoimg_editorTitle => 'Dibujar MCOimg';

  @override
  String get mcoimg_textTitle => 'Texto';

  @override
  String get mcoimg_textHint => 'Texto a dibujar';

  @override
  String get mcoimg_canvasSize => 'Tamaño del lienzo';

  @override
  String get mcoimg_previewAndSend => 'Vista previa y envío';

  @override
  String get mcoimg_toolPencil => 'Lápiz';

  @override
  String get mcoimg_toolEraser => 'Borrador';

  @override
  String get mcoimg_toolFill => 'Relleno';

  @override
  String get mcoimg_toolPickColor => 'Elegir color';

  @override
  String get mcoimg_toolDot => 'Punto';

  @override
  String get mcoimg_toolLine => 'Línea';

  @override
  String get mcoimg_toolRectangle => 'Rectángulo';

  @override
  String get mcoimg_toolEllipse => 'Elipse';

  @override
  String get mcoimg_redo => 'Rehacer';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes bytes de más';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Tiempo de emisión estimado (1 paquete, esta radio)';

  @override
  String get mcoimg_encoding => 'Codificando…';

  @override
  String get mcoimg_compressingFurther =>
      'Buscando una codificación más pequeña. Puedes enviar ahora.';

  @override
  String get mcoimg_senderNameUnknown =>
      'El envío estará disponible cuando se conozca el nombre de la radio.';

  @override
  String get mcoimg_radioDisconnected =>
      'Conecta una radio para enviar esta imagen.';

  @override
  String get mcoimg_previewFailed =>
      'Esta codificación no se decodificó correctamente, por lo que no se puede enviar.';

  @override
  String get mcoimg_encodeFailed =>
      'Este dibujo no se puede codificar. Prueba con menos colores o menos texto.';

  @override
  String get mcoimg_flattenToV3 =>
      'Aplanar a v3 (no editable, el texto se convierte en píxeles)';

  @override
  String get mcoimg_flattenWarning =>
      'Las líneas, formas y textos se convierten en píxeles. Los receptores no podrán editarlos.';

  @override
  String get mcoimg_keepEditing => 'Seguir editando';

  @override
  String get mcoimg_sendFailed =>
      'La imagen no se envió. Tu dibujo se conserva.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'La radio no confirmó la imagen, así que puede que no se haya enviado. Tu dibujo se conserva.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'La imagen ya no cabe en un paquete. Tu dibujo se conserva.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'La conexión cambió. Revisa la vista previa y envía de nuevo.';

  @override
  String get mcoimg_imagePreview => 'Imagen';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Texto original';

  @override
  String get mcoimg_sendFailedRow => 'No enviada';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Sin confirmar';

  @override
  String get mcoimg_toolSelect => 'Seleccionar y mover';

  @override
  String get mcoimg_toolPan => 'Mover vista';

  @override
  String get mcoimg_toolPath => 'Trazado';

  @override
  String get mcoimg_toolWave => 'Curva';

  @override
  String get mcoimg_strokeColor => 'Color de línea';

  @override
  String get mcoimg_fillColor => 'Color de relleno';

  @override
  String get mcoimg_noFill => 'Sin relleno';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Grosor de línea $width';
  }

  @override
  String get mcoimg_thinner => 'Línea más fina';

  @override
  String get mcoimg_thicker => 'Línea más gruesa';

  @override
  String get mcoimg_closedShape => 'Forma cerrada';

  @override
  String get mcoimg_finishPath => 'Terminar trazado';

  @override
  String get mcoimg_layers => 'Capas';

  @override
  String get mcoimg_pixelLayer => 'Capa de píxeles';

  @override
  String mcoimg_layerText(String text) {
    return 'Texto: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Grupo';

  @override
  String get mcoimg_bringForward => 'Traer adelante';

  @override
  String get mcoimg_sendBackward => 'Enviar atrás';

  @override
  String get mcoimg_showLayer => 'Mostrar capa';

  @override
  String get mcoimg_hideLayer => 'Ocultar capa';

  @override
  String get mcoimg_hiddenNotSent =>
      'Las capas ocultas se quedan aquí pero no se envían.';

  @override
  String get mcoimg_applyStyle => 'Usar colores y grosor actuales';

  @override
  String get mcoimg_editText => 'Editar texto';

  @override
  String get mcoimg_deeperCurve => 'Curva más marcada';

  @override
  String get mcoimg_shallowerCurve => 'Curva más suave';

  @override
  String get mcoimg_flipCurve => 'Invertir curva';

  @override
  String get mcoimg_zoomIn => 'Acercar';

  @override
  String get mcoimg_zoomOut => 'Alejar';

  @override
  String get mcoimg_fitToView => 'Ajustar a la vista';

  @override
  String get mcoimg_pixelGrid => 'Cuadrícula de píxeles';

  @override
  String get mcoimg_customSize => 'Tamaño personalizado';

  @override
  String get mcoimg_width => 'Ancho';

  @override
  String get mcoimg_height => 'Alto';

  @override
  String get mcoimg_sizeRange => '1 a 256';

  @override
  String get mcoimg_apply => 'Aplicar';

  @override
  String get mcoimg_pixelPresets => 'Dibujo en píxeles';

  @override
  String get mcoimg_vectorPresets => 'Formas y texto';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Escala de grises $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Gama amplia $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Paleta actual';

  @override
  String get mcoimg_paletteRemapNote =>
      'Los colores ya dibujados pasan al color más cercano de la nueva paleta.';

  @override
  String get mcoimg_customColor => 'Color personalizado';

  @override
  String get mcoimg_customColorRequested => 'Solicitado';

  @override
  String get mcoimg_customColorNearest => 'Más cercano en la paleta';

  @override
  String get mcoimg_red => 'Rojo';

  @override
  String get mcoimg_green => 'Verde';

  @override
  String get mcoimg_blue => 'Azul';

  @override
  String get mcoimg_useColor => 'Usar color';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Color $hex';
  }

  @override
  String get mcoimg_transparent => 'Transparente';

  @override
  String get mcoimg_clearTitle => '¿Borrar el lienzo?';

  @override
  String get mcoimg_clearMessage => 'Se eliminará todo lo que has dibujado.';

  @override
  String get mcoimg_discardTitle => '¿Descartar este dibujo?';

  @override
  String get mcoimg_discardMessage => 'Se perderán los cambios de este dibujo.';

  @override
  String get mcoimg_discard => 'Descartar';

  @override
  String get mcoimg_tooManyColors =>
      'Este dibujo ya usa 64 colores. Elige un color que ya use.';

  @override
  String get mcoimg_noTransparentColor =>
      'Todos los colores de esta paleta están en la imagen, así que no queda ninguno libre para marcar la transparencia.';

  @override
  String get mcoimg_transparencyDropped =>
      'Esta paleta no tiene un color libre para la transparencia, así que las partes transparentes ahora son blancas.';

  @override
  String get mcoimg_textUnsupported =>
      'Este texto tiene caracteres que no se pueden enviar.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Tamaño del texto $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'El cuadro llega al borde derecho';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Ancho del cuadro $width';
  }

  @override
  String get mcoimg_alignLeft => 'Izquierda';

  @override
  String get mcoimg_alignCenter => 'Centro';

  @override
  String get mcoimg_alignRight => 'Derecha';

  @override
  String get mcoimg_sizePending => 'Midiendo tamaño…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget bytes · cabe';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget bytes · $over de más';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Lienzo de dibujo, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Más opciones';

  @override
  String get mcoimg_textSheetTitle => 'Texto';

  @override
  String get mcoimg_importTooLarge =>
      'Esa foto es demasiado grande para importarla';

  @override
  String get mcoimg_importCrop => 'Recortar';

  @override
  String get mcoimg_cropAspectOriginal => 'Original';

  @override
  String get mcoimg_cropAspectSquare => 'Cuadrado';

  @override
  String get mcoimg_cropAspectFree => 'Libre';

  @override
  String get mcoimg_cropReset => 'Restablecer recorte';

  @override
  String get mcoimg_cropAreaLabel =>
      'Área de recorte. Arrástrala para moverla, o arrastra una esquina para cambiar su tamaño.';

  @override
  String get mcoimg_importPreview => 'Vista previa';

  @override
  String get mcoimg_importOriginal => 'Original';

  @override
  String get mcoimg_importResult => 'Como se envía';

  @override
  String get mcoimg_importQuality => 'Tamaño y colores';

  @override
  String get mcoimg_scaling => 'Escalado';

  @override
  String get mcoimg_scalingPixelArt => 'Pixel art';

  @override
  String get mcoimg_scalingPhoto => 'Foto';

  @override
  String get mcoimg_scalingHelp =>
      'Pixel art mantiene los bordes nítidos y los colores exactos. Foto mezcla los píxeles vecinos para un sombreado más suave.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count colores';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count tonos de gris';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count colores, conjunto ampliado';
  }

  @override
  String get mcoimg_paletteExact =>
      'Esta paleta tiene todos los colores de la imagen.';

  @override
  String get mcoimg_transparency => 'Transparencia';

  @override
  String get mcoimg_transparencyHelp =>
      'Los píxeles MCOimg son totalmente transparentes o sólidos. Los píxeles parcialmente transparentes pasan a ser transparentes o se mezclan con un color de fondo.';

  @override
  String get mcoimg_transparencyKeep => 'Mantener transparente';

  @override
  String get mcoimg_transparencyFill => 'Rellenar fondo';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Transparente por debajo del $percent % de opacidad';
  }

  @override
  String get mcoimg_backgroundColor => 'Color de fondo';

  @override
  String get mcoimg_colorWhite => 'Blanco';

  @override
  String get mcoimg_colorLightGray => 'Gris claro';

  @override
  String get mcoimg_colorDarkGray => 'Gris oscuro';

  @override
  String get mcoimg_colorBlack => 'Negro';

  @override
  String get mcoimg_colorRed => 'Rojo';

  @override
  String get mcoimg_colorGreen => 'Verde';

  @override
  String get mcoimg_colorBlue => 'Azul';

  @override
  String get mcoimg_colorYellow => 'Amarillo';

  @override
  String get mcoimg_bytesLabel => 'Bytes';

  @override
  String get mcoimg_format => 'Formato';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Actualizando vista previa…';

  @override
  String get mcoimg_tryHarder => 'Buscar más';

  @override
  String get mcoimg_tryHarderHelp =>
      'Busca durante más tiempo una codificación más pequeña. Puede tardar un poco.';

  @override
  String get mcoimg_tryingHarder => 'Buscando más…';

  @override
  String get mcoimg_tooBigTitle => 'Demasiado grande para enviarla tal cual';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Supera en $over bytes el límite de un paquete. Aún puedes abrirla en el editor para simplificarla, o elegir un tamaño o una paleta más pequeños.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Enviar como foto';

  @override
  String get mcoimg_optimizeToFit => 'Optimizar para que quepa';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'El dibujo no cabe en un paquete. Elige una versión que sí quepa. No cambia nada hasta que elijas una.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Actual';

  @override
  String get mcoimg_fitExactPalette => 'Mismos colores, paleta más pequeña';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Menos colores: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Más pequeño: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Ninguna versión más pequeña cabe. Simplifica el dibujo o usa menos colores.';

  @override
  String get mcoimg_fitSearching => 'Buscando versiones que quepan…';

  @override
  String get mcoimg_useThisVersion => 'Usar esta versión';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes bytes';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name empezó una partida de ajedrez con $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name jugó $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name abandonó';
  }

  @override
  String get chess_noticeWatch => 'Ver';

  @override
  String get appSettings_gameNotices => 'Avisos de partidas en los canales';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Muestra las partidas de ajedrez en el chat del canal. Puedes ocultarlas en un canal desde su menú. Ocultarlas no detiene la partida.';

  @override
  String get channels_gameNotices => 'Avisos de partidas';

  @override
  String get channels_gameNoticesShown => 'Visibles en este canal';

  @override
  String get channels_gameNoticesHidden => 'Ocultos en este canal';

  @override
  String get channels_gameNoticesDefault => 'Según el ajuste de la aplicación';

  @override
  String get chess_moveConfirmTitle => '¿Jugar esta jugada?';

  @override
  String chess_moveConfirmBody(String move) {
    return '¿Seguro que quieres jugar $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Jugar';

  @override
  String get companionCli_title => 'CLI del compañero';

  @override
  String get companionCli_noReply => 'No se recibió respuesta.';

  @override
  String get companionCli_requiresFirmware =>
      'Requiere firmware v1.18+ (ver code 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Ejecutar comandos en esta radio compañera';

  @override
  String get settings_contactsAndPrivacy => 'Contactos y privacidad';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Tamaño del texto del chat: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'También puedes pellizcar con dos dedos en un chat';

  @override
  String get appSettings_chatTextSizeSample => 'Así se verán tus mensajes.';

  @override
  String get appSettings_chatTextSizeReset => 'Volver al tamaño predeterminado';

  @override
  String get chat_messagePrivately => 'Escribir en privado';

  @override
  String chat_senderNotHeard(String name) {
    return 'Aún no se ha oído ningún anuncio de $name, así que no puedes escribirle en privado.';
  }

  @override
  String get chat_addSenderTitle => '¿Añadir a contactos?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name no está en tus contactos. ¿Añadirlo para enviar un mensaje privado?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return '¿Cuál $name?';
  }

  @override
  String get chat_pickSenderSubtitle => 'Más de un nodo usa este nombre';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Contactos llenos ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Elige un contacto para sustituirlo por $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'Los contactos están llenos y todos son favoritos. Elimina uno primero.';

  @override
  String get chat_leastRecentlyActive => 'menos activo recientemente';

  @override
  String get chat_replaceContactTitle => '¿Sustituir contacto?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return '¿Eliminar a $oldName de los contactos de la radio y añadir a $newName? El historial de chat con $oldName se conserva.';
  }

  @override
  String get chat_replaceContactConfirm => 'Sustituir';

  @override
  String get shareChannel_title => 'Compartir canal';

  @override
  String get shareChannel_scanHint =>
      'Escanea este código para unirte al canal';

  @override
  String get shareChannel_warning =>
      'Cualquiera con este código puede leer y escribir en este canal. Compártelo solo con personas de confianza.';

  @override
  String get shareChannel_copyLink => 'Copiar enlace';

  @override
  String get shareChannel_linkCopied => 'Enlace del canal copiado';

  @override
  String get shareChannel_shareFailed => 'No se pudo compartir el canal';

  @override
  String channelSender_options(String name) {
    return 'Opciones para $name';
  }

  @override
  String get scanner_noRadiosTitle => 'No se encontraron radios';

  @override
  String get scanner_checkRadioOn => '¿Está la radio encendida y cerca?';

  @override
  String get scanner_checkNotInUse =>
      '¿Ya está conectada a otro teléfono o aplicación? Desconéctala allí primero.';

  @override
  String get scanner_checkBluetoothAllowed =>
      '¿Está activado el Bluetooth y puede usarlo esta aplicación?';

  @override
  String get scanner_scanFailedTitle => 'La búsqueda no funcionó';

  @override
  String get scanner_scanFailedMessage =>
      'Apaga y vuelve a encender el Bluetooth y toca Escanear.';

  @override
  String get scanner_locationOffMessage =>
      'Esta versión de Android necesita la Ubicación para encontrar dispositivos Bluetooth. Activa la Ubicación y toca Escanear.';

  @override
  String get scanner_notAllowedTitle =>
      'Esta aplicación no puede usar Bluetooth';

  @override
  String get scanner_notAllowedMessage =>
      'Abre los ajustes del dispositivo, permite el Bluetooth a esta aplicación y vuelve a tocar Escanear.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Abre los ajustes de Android, luego Aplicaciones, esta aplicación y Permisos. Permite Dispositivos cercanos (en Android 11 o anterior, permite Ubicación) y vuelve a tocar Escanear.';

  @override
  String get login_passwordRejected =>
      'No se aceptó la contraseña. Revísala e inténtalo de nuevo.';

  @override
  String get login_noAnswer =>
      'Sin respuesta. Puede estar apagado o fuera de alcance, o la contraseña ser incorrecta: con una contraseña errónea a menudo no hay respuesta. Revisa la contraseña o cambia aquí el enrutamiento e inténtalo de nuevo.';

  @override
  String get login_notSent =>
      'No se pudo enviar el inicio de sesión. Comprueba que tu radio siga conectada e inténtalo de nuevo.';

  @override
  String get login_usingSavedPassword =>
      'Iniciando sesión con tu contraseña guardada…';

  @override
  String get snrIndicator_about =>
      'Este icono muestra lo bien que tu radio oye a los repetidores cercanos. Más barras significan una señal más fuerte.';

  @override
  String get snrIndicator_noneHeard =>
      'Tu radio aún no ha oído directamente a ningún repetidor. Cuando lo haga, la señal aparecerá aquí y podrás tocarla para ver la lista.';

  @override
  String get contacts_showOnMap => 'Ver en el mapa';

  @override
  String get contacts_myCode => 'Mi código';

  @override
  String get nav_chats => 'Chats';

  @override
  String get chats_search => 'Buscar chats y mensajes';

  @override
  String get chats_filterPeople => 'Personas';

  @override
  String get chats_noUnread => 'Nada sin leer';

  @override
  String get chats_noPeople => 'Aún no hay mensajes con personas';

  @override
  String get chats_noPeopleHint =>
      'Elige un contacto para escribirle. Tus conversaciones aparecerán aquí.';

  @override
  String get chats_empty => 'Aún no hay chats';

  @override
  String get chats_emptyHint =>
      'Toca + para escribir a alguien o añadir un canal. Tus conversaciones aparecen aquí.';

  @override
  String get chats_new => 'Nuevo chat o canal';

  @override
  String get chats_messageContact => 'Escribir a un contacto';

  @override
  String get chats_noContactsHint =>
      'Primero añade un contacto y luego podrás escribirle.';

  @override
  String get chats_manageChannels => 'Administrar canales';

  @override
  String get chats_pin => 'Fijar arriba';

  @override
  String get chats_unpin => 'Desfijar';

  @override
  String get chats_pinned => 'Fijados';

  @override
  String get chats_markAllReadConfirm =>
      '¿Marcar todos los chats y canales como leídos? Esto no se puede deshacer.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Mensajes';

  @override
  String get chats_nothingFound => 'No se encontró nada';

  @override
  String chats_showAll(int count) {
    return 'Ver todo ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'Se muestran los mensajes más recientes: $count. Escribe más para acotar la búsqueda.';
  }

  @override
  String get radioStats_dotHint =>
      'El punto de la barra superior parpadea mientras tu radio envía o recibe.';

  @override
  String get pathTrace_notAvailableHint =>
      'Puede que un nodo de la ruta esté fuera de alcance o apagado.';

  @override
  String get settingsSearch_hint => 'Buscar en ajustes';

  @override
  String get settingsSearch_noResults => 'No hay ajustes que coincidan';

  @override
  String get settingsSearch_wordsNodeName =>
      'mi nombre, nombre de usuario, apodo, renombrar, cambiar nombre';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, frecuencia, alcance, preajuste, banda';

  @override
  String get settingsSearch_wordsTxPower =>
      'potencia de transmisión, intensidad de señal, alcance, emisor';

  @override
  String get settingsSearch_wordsLocation =>
      'posición, GPS, coordenadas, dónde estoy, localización';

  @override
  String get settingsSearch_wordsShareLocation =>
      'compartir mi ubicación, ocultar mi ubicación, posición, rastreo, seguimiento';

  @override
  String get settingsSearch_wordsTelemetry =>
      'sensores, temperatura, batería, mediciones, lecturas';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'agregar gente, contactos nuevos, guardar personas, aceptar automáticamente';

  @override
  String get settingsSearch_wordsTheme =>
      'modo oscuro, modo noche, modo claro, apariencia, aspecto';

  @override
  String get settingsSearch_wordsColorTheme => 'colores, color, estilo, fondo';

  @override
  String get settingsSearch_wordsTextSize =>
      'tamaño de letra, texto más grande, letras grandes, agrandar, zoom';

  @override
  String get settingsSearch_wordsLanguage =>
      'cambiar idioma, español, inglés, lengua';

  @override
  String get settingsSearch_wordsNotifications =>
      'alertas, avisos, sonidos, sonido, silenciar, silencio';

  @override
  String get settingsSearch_wordsImages =>
      'imágenes, imagen, fotos, foto, cámara';

  @override
  String get settingsSearch_wordsBattery =>
      'porcentaje de batería, nivel de batería incorrecto, carga, cargar, pila';

  @override
  String get settingsSearch_wordsUnits =>
      'kilómetros, millas, distancia, metros, pies';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'descargar mapa, guardar mapa, sin internet, sin cobertura';

  @override
  String get settingsSearch_wordsMapType =>
      'satélite, estilo de mapa, tipo de mapa, topográfico, relieve';

  @override
  String get settingsSearch_wordsFilter =>
      'spam, bloquear, ocultar, basura, publicidad, palabras silenciadas';

  @override
  String get settingsSearch_wordsTranslation =>
      'traducir, traductor, idioma extranjero, traducir mensajes';

  @override
  String get settingsSearch_wordsBackup =>
      'guardar mis datos, transferir, teléfono nuevo, importar, exportar, respaldo';

  @override
  String get settingsSearch_wordsReboot =>
      'reinicio, resetear, colgado, congelado, no responde';

  @override
  String get settingsSearch_wordsDelete =>
      'borrar, quitar, limpiar, vaciar, restablecer';

  @override
  String get settingsSearch_wordsClock =>
      'reloj, hora incorrecta, fecha, poner en hora';

  @override
  String get settingsSearch_wordsLogs =>
      'reportar un problema, solucionar problemas, diagnóstico, errores, fallos';

  @override
  String get settingsSearch_wordsAbout =>
      'versión de la aplicación, licencias, ayuda, información';

  @override
  String get radioStats_noRepeaters => 'Ninguno en los últimos 30 minutos';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString paquetes',
      one: '1 paquete',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Repetidores oídos';

  @override
  String get repeatersHeard_info =>
      'Repetidores que oyó tu radio en los últimos 30 minutos (anuncios, paquetes Flood y respuestas a búsquedas)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Repetidores ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Orden: $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString de $totalString';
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
      other: '$countString de $totalString paquetes',
      one: '$countString de 1 paquete',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first o $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first o $count más',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => '¿Cuál?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Estos contactos comparten el ID $id, así que la app no sabe cuál oyó tu radio';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Identificar repetidores';

  @override
  String get repeatersHeard_identifyDescription =>
      'Pide a los repetidores al alcance que se identifiquen, para listar los silenciosos y nombrar los ID compartidos';

  @override
  String get repeatersHeard_identifySend => 'Enviar solicitud';

  @override
  String get repeatersHeard_identifySent =>
      'Solicitud enviada. Las respuestas pueden tardar unos segundos.';

  @override
  String get repeatersHeard_sortPackets => 'Paquetes';

  @override
  String get repeatersHeard_sortLastHeard => 'Última escucha';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Paquetes oídos';

  @override
  String packetsHeard_description(int count) {
    return 'Más recientes primero. La app guarda los últimos $count';
  }

  @override
  String get packetsHeard_empty =>
      'Aquí aparecen los paquetes que oye tu radio';

  @override
  String get packetsHeard_noMatches => 'Ningún paquete coincide con el filtro';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuevos',
      one: '1 nuevo',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar $count paquetes nuevos',
      one: 'Mostrar 1 paquete nuevo',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Paquetes';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Paquetes ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Paquetes ($shown de $total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return 'en $minutes min';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return 'en $duration';
  }

  @override
  String get packetsHeard_duplicates => 'Duplicados';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent% de $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Mostrar solo paquetes oídos más de una vez';

  @override
  String get packetsHeard_averageHops => 'Saltos medios';

  @override
  String packetsHeard_maxHops(int count) {
    return 'máx. $count';
  }

  @override
  String get packetsHeard_perMinute => 'Por minuto';

  @override
  String get packetsHeard_average => 'media';

  @override
  String get packetsHeard_types => 'Tipos';

  @override
  String get packetsHeard_tapToFilter => 'Toca para filtrar';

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
  String get packetsHeard_clearFilter => 'Quitar filtro';

  @override
  String get packetsHeard_typeAdvert => 'Anuncio';

  @override
  String get packetsHeard_typeChannelMessage => 'Mensaje de canal';

  @override
  String get packetsHeard_typeChannelData => 'Datos de canal';

  @override
  String get packetsHeard_typeDirectMessage => 'Mensaje directo';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Ruta';

  @override
  String get packetsHeard_typeTrace => 'Traza';

  @override
  String get packetsHeard_typeRequest => 'Solicitud';

  @override
  String get packetsHeard_typeResponse => 'Respuesta';

  @override
  String get packetsHeard_typeAnonRequest => 'Solicitud anónima';

  @override
  String get packetsHeard_typeControl => 'Control';

  @override
  String get packetsHeard_typeMultipart => 'Multiparte';

  @override
  String get packetsHeard_typeRaw => 'Sin formato';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Tipo $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Ilegible';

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
    return 'Oído $number de $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Duplicado $number';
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
  String get packetsHeard_via => 'vía';

  @override
  String packetsHeard_moreHops(int count) {
    return '$count más';
  }

  @override
  String get packetsHeard_markYours => 'Tuyo';

  @override
  String get packetsHeard_markYourScan => 'Tu búsqueda';

  @override
  String get packetsHeard_markNew => 'Nuevo';

  @override
  String get packetsHeard_markBadSignature => 'Firma no válida';

  @override
  String get packetsHeard_otherChannel => 'Otro canal';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Canal $hash';
  }

  @override
  String get packetsHeard_encrypted => 'cifrado';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Imagen de $sender · parte $part de $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Imagen de $sender · parte de reparación';
  }

  @override
  String get packetsHeard_picture => 'Imagen';

  @override
  String packetsHeard_dataType(String type) {
    return 'Tipo de datos $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Confirma tu mensaje';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'partes más',
      one: 'parte más',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'saltos',
      one: 'salto',
    );
    return '$done de $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'completada';

  @override
  String get packetsHeard_discoverRequest => 'Solicitud de descubrimiento';

  @override
  String get packetsHeard_discoverAnswer => 'Respuesta de descubrimiento';

  @override
  String packetsHeard_tag(String tag) {
    return 'etiqueta $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'te oyó a $snr';
  }

  @override
  String get packetsHeard_time => 'Hora';

  @override
  String get packetsHeard_path => 'Ruta';

  @override
  String get packetsHeard_pathZeroHop => 'Oído directamente del emisor';

  @override
  String get packetsHeard_route => 'Enrutamiento';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltan $count saltos',
      one: 'falta 1 salto',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'región $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Región desconocida';

  @override
  String get packetsHeard_regionNowhere => 'No se reenvía';

  @override
  String get packetsHeard_allRegions => 'todas las regiones';

  @override
  String get packetsHeard_signal => 'Señal';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Primera recepción';

  @override
  String get packetsHeard_sentAt => 'Hora de envío';

  @override
  String get packetsHeard_compression => 'Compresión';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Clave';

  @override
  String get packetsHeard_name => 'Nombre';

  @override
  String get packetsHeard_location => 'Ubicación';

  @override
  String get packetsHeard_locationNotShared => 'No compartida';

  @override
  String get packetsHeard_signedAt => 'Hora de firma';

  @override
  String get packetsHeard_snrPerHop => 'SNR por salto';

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
    return 'unos $ms ms en el aire';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'unos $seconds s en el aire';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Cabecera',
      'transportCodes': 'Códigos de transporte',
      'pathLength': 'Longitud de ruta',
      'path': 'Ruta',
      'snrs': 'SNR',
      'destination': 'Destino',
      'source': 'Origen',
      'senderKey': 'Clave del emisor',
      'mac': 'MAC',
      'encrypted': 'Cifrado',
      'channelHash': 'Hash del canal',
      'publicKey': 'Clave pública',
      'timestamp': 'Marca de tiempo',
      'signature': 'Firma',
      'flags': 'Indicadores',
      'location': 'Ubicación',
      'features': 'Funciones',
      'name': 'Nombre',
      'ackCode': 'Código ACK',
      'multipart': 'Partes',
      'tag': 'Etiqueta',
      'authCode': 'Código de autenticación',
      'traceFlags': 'Indicadores',
      'traceRoute': 'Ruta',
      'controlType': 'Subtipo',
      'typeFilter': 'Filtro de tipo',
      'since': 'Desde',
      'snr': 'SNR',
      'key': 'Clave',
      'other': 'Datos',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Flood de transporte',
      'flood': 'Flood',
      'direct': 'Directo',
      'other': 'Directo de transporte',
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
    String _temp0 = intl.Intl.pluralLogic(
      width,
      locale: localeName,
      other: 'bytes',
      one: 'byte',
    );
    return 'ID de $width $_temp0';
  }

  @override
  String get packetsHeard_decrypted => 'descifrado';

  @override
  String get packetsHeard_signatureValid => 'Coincide con la clave';

  @override
  String get packetsHeard_sinceAny => 'Cualquier momento';

  @override
  String get packetsHeard_copyAll => 'Copiar todo';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Copiar $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return 'Copiado: $name';
  }

  @override
  String get packetsHeard_bytesCopied => 'Bytes del paquete copiados';

  @override
  String get packetsHeard_openContact => 'Abrir contacto';

  @override
  String get packetsHeard_viewPath => 'Ver ruta';

  @override
  String get radioStats_sectionRepeaters => 'Repetidores vistos';

  @override
  String get radioStats_settingsSummary =>
      'Señal, paquetes, repetidores y tiempo de aire';

  @override
  String get radioStats_noReply =>
      'Aún no hay respuesta de la radio. Estadísticas de radio requiere firmware Companion v1.11 o posterior';

  @override
  String radioStats_signalDescription(String span) {
    return 'Nivel de ruido y paquetes que oyó tu radio, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Nivel de ruido y RSSI de paquetes, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Nivel de ruido de $min a $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'RSSI de paquetes de $min a $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Nivel de ruido';

  @override
  String get radioStats_legendPackets => 'RSSI de paquetes';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get radioStats_axisNow => 'ahora';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'paquetes por minuto';

  @override
  String get radioStats_axisSecondsPerMinute =>
      'segundos en el aire por minuto';

  @override
  String get radioStats_sectionPackets => 'Paquetes recientes';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Paquetes que oyó tu radio, $span';
  }

  @override
  String get radioStats_lastPacket => 'Último paquete';

  @override
  String radioStats_secondsAgo(int seconds) {
    return 'hace ${seconds}s';
  }

  @override
  String get radioStats_heard => 'Oídos';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes min';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Paquetes oídos por minuto, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Máximo en un minuto: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Ninguno en los últimos $minutes min';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Repetidores que oyó tu radio, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString más';
  }

  @override
  String get radioStats_timeOnAir => 'Tiempo en el aire';

  @override
  String radioStats_averageOver(int minutes) {
    return 'media de $minutes min';
  }

  @override
  String get radioStats_averageSinceStart => 'media desde el inicio';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Tiempo que tu radio pasó enviando y recibiendo, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Tiempo de aire desde el inicio';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Totales desde que tu radio se inició hace $duration';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return 'últimos $minutes min';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return 'últimos $seconds s';
  }

  @override
  String get radioStats_accuracyNote =>
      'Los datos son más detallados con esta ventana abierta (lectura cada 1s en vez de 30s en segundo plano)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Segundos en el aire por minuto, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Transmisión $tx s, recepción $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'nivel de ruido ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets paquetes',
      one: '1 paquete',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Solicitudes';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}s';
  }

  @override
  String get telemetry_shorterInterval => 'Intervalo más corto';

  @override
  String get telemetry_longerInterval => 'Intervalo más largo';

  @override
  String get telemetry_fewerRequests => 'Menos solicitudes';

  @override
  String get telemetry_moreRequests => 'Más solicitudes';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Introduce un número entre $min y $max';
  }

  @override
  String get telemetry_start => 'Iniciar';

  @override
  String get telemetry_stop => 'Detener';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Solicitud $current de $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Siguiente en ${seconds}s';
  }

  @override
  String get telemetry_autoWaiting => 'Esperando…';

  @override
  String get telemetry_autoNoReply => 'Sin respuesta a la última solicitud';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitudes',
      one: '1 solicitud',
    );
    return 'Cada ${seconds}s, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Actualizado $time';
  }

  @override
  String get telemetry_history => 'Historial';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respuestas desde $time',
      one: '1 respuesta desde $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'Los gráficos empiezan con la segunda respuesta';

  @override
  String get telemetry_moreRepliesHint =>
      'Los gráficos empiezan con la segunda respuesta. Inicia la actualización automática, o actualiza, para obtener más.';

  @override
  String get telemetry_noReplyTitle => 'Sin respuesta';

  @override
  String get telemetry_rememberReplies => 'Recordar respuestas';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Últimas $count respuestas, con GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Aún no hay nada guardado';

  @override
  String telemetry_savedSince(int count, String date) {
    return 'Guardadas: $count, desde $date';
  }

  @override
  String get telemetry_clearSaved => 'Borrar respuestas guardadas';

  @override
  String get telemetry_clearSavedTitle => '¿Borrar las respuestas guardadas?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Esto elimina $count respuestas guardadas de este nodo.',
      one: 'Esto elimina 1 respuesta guardada de este nodo.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle => '¿Dejar de recordar respuestas?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Al desactivarlo se eliminan $count respuestas guardadas de este nodo.',
      one: 'Al desactivarlo se elimina 1 respuesta guardada de este nodo.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Desactivar';

  @override
  String get telemetry_rangeVisit => 'Esta sesión';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '$count día',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Todas';

  @override
  String get telemetry_table => 'Tabla';

  @override
  String get telemetry_charts => 'Gráficos';

  @override
  String get telemetry_joinDots => 'Unir los puntos';

  @override
  String telemetry_min(String value) {
    return 'Mín. $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Media $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Máx. $value';
  }

  @override
  String get telemetry_visitsNote =>
      'Una línea discontinua marca una nueva sesión.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posiciones',
      one: '1 posición',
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
    return '$label: $count respuestas, de $min a $max, la última $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Historial de telemetría';
}
