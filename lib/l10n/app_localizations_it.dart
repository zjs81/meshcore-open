// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Contatti';

  @override
  String get nav_channels => 'Canali';

  @override
  String get nav_map => 'Mappa';

  @override
  String get common_cancel => 'Annulla';

  @override
  String get common_ok => 'OK';

  @override
  String get common_connect => 'Connetti';

  @override
  String get common_unknownDevice => 'Dispositivo sconosciuto';

  @override
  String get common_save => 'Salva';

  @override
  String get common_delete => 'Elimina';

  @override
  String get common_deleteAll => 'Elimina tutto';

  @override
  String get common_close => 'Chiudi';

  @override
  String get common_done => 'Fatto';

  @override
  String get common_edit => 'Modifica';

  @override
  String get common_add => 'Aggiungi';

  @override
  String get common_settings => 'Impostazioni';

  @override
  String get common_disconnect => 'Disconnetti';

  @override
  String get common_connected => 'Connesso';

  @override
  String get common_disconnected => 'Disconnesso';

  @override
  String get common_create => 'Crea';

  @override
  String get common_continue => 'Continua';

  @override
  String get common_share => 'Condividi';

  @override
  String get common_copy => 'Copia';

  @override
  String get common_retry => 'Riprova';

  @override
  String get common_hide => 'Nascondi';

  @override
  String get common_remove => 'Elimina';

  @override
  String get common_undo => 'Annulla';

  @override
  String get messageStatus_sent => 'Inviato';

  @override
  String get messageStatus_delivered => 'Consegnato';

  @override
  String get messageStatus_pending => 'Invio';

  @override
  String get messageStatus_failed => 'Impossibile inviare';

  @override
  String get messageStatus_repeated => 'Ricevuto ripetutamente';

  @override
  String get messageStatus_failedChannel =>
      'La tua radio non ha potuto inviare questo messaggio.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Non è stato ancora ascoltato da abbastanza ripetitori. Reinvio $resends volte su $maxResends.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Inviato, ma ascoltato solo tramite $hops ripetitori su $required. Potrebbe essere arrivato più lontano di quanto la tua radio possa sentire.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Inviato. I canali non confermano la consegna, quindi questo significa solo che la tua radio lo ha inviato.';

  @override
  String get messageStatus_sentDirect =>
      'Inviato. In attesa della conferma del contatto.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte',
      one: 'una volta',
    );
    return 'Ascoltato $_temp0. I ripetitori vicini lo hanno inoltrato.';
  }

  @override
  String get urlImage_enable => 'Abilita immagini URL';

  @override
  String get urlImage_possible =>
      'Possibile immagine URL; abilitala nelle Impostazioni.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Disattivato nelle impostazioni dell\'app';

  @override
  String get common_reboot => 'Riavvia';

  @override
  String get common_loading => 'Caricamento...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Aggiornamento automatico';

  @override
  String get common_interval => 'Intervallo';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'Indirizzo IP';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Porta';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'È necessario fornire un indirizzo IP.';

  @override
  String get tcpErrorPortInvalid =>
      'La dimensione della porta deve essere compresa tra 1 e 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Il protocollo TCP non è supportato su questa piattaforma.';

  @override
  String get tcpErrorTimedOut => 'La connessione TCP è scaduta.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Impossibile stabilire la connessione TCP: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Seleziona il dispositivo seriale rilevato e connettilo direttamente al tuo nodo MeshCore.';

  @override
  String get usbScreenStatus => 'Seleziona un dispositivo USB';

  @override
  String get usbScreenNote =>
      'La comunicazione seriale USB è attiva sui dispositivi Android supportati e sulle piattaforme desktop.';

  @override
  String get usbScreenEmptyState =>
      'Nessun dispositivo USB rilevato. Collegare uno e aggiornare.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Nessun dispositivo USB rilevato. Collegare uno e apparirà qui.';

  @override
  String get usbErrorPermissionDenied =>
      'È stato negato l\'accesso tramite USB.';

  @override
  String get usbErrorDeviceMissing =>
      'Il dispositivo USB selezionato non è più disponibile.';

  @override
  String get usbErrorInvalidPort => 'Seleziona un dispositivo USB valido.';

  @override
  String get usbErrorBusy =>
      'Un\'altra richiesta di connessione tramite USB è già in corso.';

  @override
  String get usbErrorNotConnected => 'Non è collegato alcun dispositivo USB.';

  @override
  String get usbErrorOpenFailed =>
      'Impossibile aprire il dispositivo USB selezionato.';

  @override
  String get usbErrorConnectFailed =>
      'Impossibile connettersi al dispositivo USB selezionato.';

  @override
  String get usbErrorUnsupported =>
      'La comunicazione seriale tramite USB non è supportata su questa piattaforma.';

  @override
  String get usbErrorAlreadyActive => 'La connessione USB è già attiva.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Non è stato selezionato alcun dispositivo USB.';

  @override
  String get usbErrorPortClosed => 'La connessione USB non è attiva.';

  @override
  String get usbErrorConnectTimedOut =>
      'La connessione è scaduta. Assicurarsi che il dispositivo abbia il firmware USB Companion.';

  @override
  String get usbFallbackDeviceName =>
      'Dispositivo per comunicazione seriale su rete';

  @override
  String get usbStatus_searching => 'Ricerca di dispositivi USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Errore nella connessione USB: $error';
  }

  @override
  String get scanner_scanning => 'Scansione in corso per i dispositivi...';

  @override
  String get scanner_connecting => 'Connessione...';

  @override
  String get scanner_disconnecting => 'Disconnessione...';

  @override
  String get scanner_notConnected => 'Non connesso';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Connesso a $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Ricerca dispositivi MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Tocca Scansiona per trovare i dispositivi MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Connessione fallita: $error';
  }

  @override
  String get scanner_stop => 'Ferma';

  @override
  String get scanner_scan => 'Scansiona';

  @override
  String get scanner_bluetoothOff => 'Il Bluetooth è disattivato.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Si prega di attivare il Bluetooth per effettuare la scansione dei dispositivi.';

  @override
  String get scanner_browserCannotConnect =>
      'Questo browser non può connettersi a una radio';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Apri questa pagina tramite HTTPS in Chrome o Edge su un computer, oppure in Chrome su Android. In alternativa usa l\'app MeshCore Open.';

  @override
  String get scanner_enableBluetooth => 'Abilita il Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Ti serve un nuovo nodo?';

  @override
  String get scanner_getNodeBody =>
      'Grande come un portafoglio, funziona con MeshCore, GPS dual-band, impermeabile, 5 giorni di batteria.';

  @override
  String get scanner_getNodeAction => 'Prendilo qui';

  @override
  String get scanner_getNodeDisclosure =>
      'Link di affiliazione: ogni acquisto sostiene MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Il Bluetooth non è disponibile in questo browser o su questo dispositivo. Connettiti tramite USB.';

  @override
  String get scanner_webNoAnswer =>
      'Nessuna risposta dalla radio. Assicurati che sia accesa, nel raggio d\'azione e non connessa a un altro dispositivo. Se era già stata accoppiata con questo dispositivo, rimuovila dalle impostazioni Bluetooth del sistema e riprova.';

  @override
  String get scanner_webPairingFailed =>
      'L\'accoppiamento non è stato completato. Riprova e inserisci il PIN della radio quando il sistema lo richiede.';

  @override
  String get scanner_webPickAgain =>
      'Il browser non trova più la radio. Tocca Scansiona e selezionala di nuovo.';

  @override
  String get device_quickSwitch => 'Passa rapidamente';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Impostazioni';

  @override
  String get settings_deviceInfo => 'Informazioni dispositivo';

  @override
  String get settings_appSettings => 'Impostazioni App';

  @override
  String get settings_appSettingsSubtitle =>
      'Notifiche, messaggi e preferenze della mappa';

  @override
  String get settings_exportData => 'Esporta dati';

  @override
  String get settings_exportSubtitle => 'Segnalibri e posizioni dei contatti';

  @override
  String get backupRestore_title => 'Backup e ripristino';

  @override
  String get backupRestore_backupSubtitle =>
      'Salva i dati dell\'app e le impostazioni radio in un file';

  @override
  String get backupRestore_restoreTitle => 'Ripristina backup';

  @override
  String get backupRestore_restoreSubtitle =>
      'Carica i dati dell\'app e le impostazioni radio da un file';

  @override
  String get backupRestore_backupWarning =>
      'I backup possono includere la chiave privata della radio, le chiavi dei canali, la cronologia dei messaggi, le password salvate e le chiavi API. Conserva il file in un luogo sicuro.';

  @override
  String get backupRestore_passwordOptional =>
      'Facoltativa: una password cifra il file. Senza password, il file viene salvato in chiaro.';

  @override
  String get backupRestore_importUnavailable =>
      'Controlla la password o scegli un file di backup supportato.';

  @override
  String get backupRestore_unsupportedFile =>
      'Il file non è un backup supportato.';

  @override
  String get backupRestore_restoreInfo =>
      'Gli elementi ripristinati sostituiscono quelli presenti nell\'app e sulla radio. La maggior parte degli elementi richiede una radio connessa.';

  @override
  String get backupRestore_fileHeader => 'File di backup';

  @override
  String get backupRestore_chooseFile => 'Scegli file';

  @override
  String get backupRestore_chooseFileHint =>
      'Tocca per aprire un file di backup';

  @override
  String get backupRestore_deviceName => 'Nome del dispositivo';

  @override
  String get backupRestore_privateKey => 'Chiave privata (sensibile)';

  @override
  String get backupRestore_publicKey => 'Chiave pubblica';

  @override
  String get backupRestore_radioSettings => 'Impostazioni radio';

  @override
  String get backupRestore_regions => 'Regioni';

  @override
  String get backupRestore_location => 'Posizione';

  @override
  String get backupRestore_contactSettings => 'Impostazioni dei contatti';

  @override
  String get backupRestore_privacySettings => 'Impostazioni sulla privacy';

  @override
  String get backupRestore_contactsData => 'Contatti';

  @override
  String get backupRestore_perContactSettings => 'Impostazioni per contatto';

  @override
  String get backupRestore_contactGroups => 'Gruppi di contatti';

  @override
  String get backupRestore_contactHistory => 'Cronologia dei contatti';

  @override
  String get backupRestore_channelsData => 'Canali';

  @override
  String get backupRestore_channelFilters => 'Impostazioni del filtro messaggi';

  @override
  String get backupRestore_channelSettings => 'Impostazioni dei canali';

  @override
  String get backupRestore_communities => 'Community';

  @override
  String get backupRestore_channelHistory => 'Cronologia dei canali';

  @override
  String get backupRestore_appSettings => 'Impostazioni dell\'app';

  @override
  String get backupRestore_ipfsKey => 'Chiave API IPFS (sensibile)';

  @override
  String get backupRestore_stadiaMapKey => 'Chiave API Stadia Maps (sensibile)';

  @override
  String get backupRestore_contacts => 'Contatti';

  @override
  String get backupRestore_discoveredContacts => 'Contatti scoperti';

  @override
  String get backupRestore_bookmarks => 'Segnalibri';

  @override
  String get backupRestore_messages => 'Messaggi';

  @override
  String get backupRestore_itemsHeader => 'Elementi';

  @override
  String get backupRestore_selectAll => 'Seleziona tutto';

  @override
  String get backupRestore_channels => 'Canali';

  @override
  String get backupRestore_backup => 'Crea backup';

  @override
  String get backupRestore_restore => 'Ripristina selezionati';

  @override
  String get backupRestore_backupComplete => 'File di backup creato.';

  @override
  String get backupRestore_restoreComplete =>
      'Ripristino completato. Riconnettiti se hai ripristinato l\'identità della radio.';

  @override
  String get backupRestore_missingModelsTitle => 'Modelli non scaricati';

  @override
  String get backupRestore_missingModelsMessage =>
      'Le impostazioni ripristinate selezionano modelli non disponibili su questo dispositivo. Scaricarli ora?';

  @override
  String get backupRestore_downloadModels => 'Scarica modelli';

  @override
  String get backupRestore_downloading => 'Download in corso…';

  @override
  String get backupRestore_cancelDownload => 'Annulla download';

  @override
  String backupRestore_failed(String error) {
    return 'Operazione di backup non riuscita: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'Il file di backup supera il limite di 100 MB.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      'Sostituire l\'identità della radio?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Questo sostituisce la chiave privata della radio connessa e ne cambia l\'identità. Continua solo se è voluto.';

  @override
  String get backupRestore_confirmRestoreTitle =>
      'Ripristinare gli elementi selezionati?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'Gli elementi selezionati sostituiscono quelli attuali nell\'app e sulla radio. L\'operazione non può essere annullata.';

  @override
  String get settings_nodeSettings => 'Impostazioni Nodo';

  @override
  String get settings_nodeName => 'Nome Nodo';

  @override
  String get settings_nodeNameNotSet => 'Non impostato';

  @override
  String get settings_nodeNameHint => 'Inserisci nome nodo';

  @override
  String get nodeName_info =>
      'Ogni byte del tuo nome è uno in meno per i messaggi del canale. I caratteri speciali e le emoji possono occupare più di un byte.';

  @override
  String get nodeName_messageLength => 'Lunghezza dei messaggi';

  @override
  String get nodeName_channelMessages => 'Messaggi del canale';

  @override
  String get nodeName_channelMessagesSubtitle => 'Ridotti dal tuo nome';

  @override
  String get nodeName_directMessages => 'Messaggi diretti';

  @override
  String get nodeName_directMessagesSubtitle => 'Non influenzati dal tuo nome';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count byte disponibili',
      one: '$count byte disponibile',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count byte oltre il limite',
      one: '$count byte oltre il limite',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Nome aggiornato';

  @override
  String get settings_radioSettings => 'Impostazioni Radio';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frequenza, potenza, fattore di diffusione';

  @override
  String get settings_unsavedChangesMessage =>
      'Hai modifiche non salvate sulla radio.';

  @override
  String get settings_radioSettingsUpdated => 'Impostazioni radio aggiornate';

  @override
  String get settings_radioSettingsNotApplied =>
      'La radio non ha applicato queste impostazioni';

  @override
  String get settings_pathHashModeNotApplied =>
      'Le impostazioni della radio sono state applicate, ma la radio non ha confermato la nuova dimensione dell\'hash del percorso';

  @override
  String get settings_regionSettings => 'Regioni';

  @override
  String get settings_regionSettingsSubtitle => 'Limita i flood a un\'area';

  @override
  String get settings_regionEmptyExplanation =>
      'Le regioni limitano i messaggi flood ai ripetitori di un\'area. Recuperale dai ripetitori vicini o aggiungine una per nome.';

  @override
  String get settings_regionFetchFromRepeaters => 'Recupera dai ripetitori';

  @override
  String get settings_regionDefault => 'Regione predefinita';

  @override
  String get settings_regionDefaultSubtitle =>
      'Usata dai canali senza una regione propria';

  @override
  String get settings_regionDefaultNone => 'Nessuna';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Predefinita della radio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Nessuna regione (senza ambito)';

  @override
  String get settings_regionRadioDefault => 'Regione predefinita della radio';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Salvata sulla radio. I flood inviati senza regione la usano, da questa app e da qualsiasi altra app collegata alla radio.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Regione predefinita della radio aggiornata';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Impossibile aggiornare la regione predefinita della radio';

  @override
  String get settings_regionManagement_screenTitle => 'Gestione Regionale';

  @override
  String get settings_regionNameHint => 'Inserisci il nome della regione';

  @override
  String get settings_regionAddRegion => 'Aggiungi regione';

  @override
  String get settings_regionFetchRegions =>
      'Recupera le regioni dai ripetitori';

  @override
  String get settings_regionFetchRegionsFail =>
      'Non sono state trovate regioni';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Questa regione è già stata aggiunta';

  @override
  String get settings_regionName => 'Nome della Regione';

  @override
  String get settings_regionDeleted => 'Regione cancellata';

  @override
  String get settings_deleteRegion => 'Elimina Regione';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Rimuovere \"$region\" dalla lista delle regioni?';
  }

  @override
  String get settings_location => 'Posizione';

  @override
  String get settings_locationSubtitle => 'Coordinate GPS';

  @override
  String get location_coordinates => 'Coordinate';

  @override
  String get location_coordinatesDescription =>
      'La posizione del tuo nodo. Viene mostrata sulla mappa, usata quando condividi la tua posizione e inviata negli annunci quando l\'opzione Posizione dell\'annuncio è attiva (Impostazioni sulla privacy).';

  @override
  String get location_pickOnMap => 'Scegli sulla mappa';

  @override
  String get locationPicker_hint =>
      'Trascina la mappa o tocca per posizionare il pin.';

  @override
  String get locationPicker_useLocation => 'Usa questa posizione';

  @override
  String get settings_locationUpdated =>
      'Posizione e impostazioni GPS aggiornate';

  @override
  String get settings_locationBothRequired =>
      'Inserire sia la latitudine che la longitudine.';

  @override
  String get settings_locationInvalid => 'Latitudine o longitudine non valide.';

  @override
  String get settings_locationGPSEnable => 'Abilita GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Mantiene la posizione aggiornata tramite il GPS della radio.';

  @override
  String get settings_locationIntervalSec =>
      'Intervallo di aggiornamento (secondi)';

  @override
  String get settings_locationIntervalHelper => 'Da 60 a 86399 secondi';

  @override
  String get settings_locationIntervalInvalid =>
      'L\'intervallo deve essere di almeno 60 secondi e inferiore a 86400 secondi.';

  @override
  String get settings_latitude => 'Latitudine';

  @override
  String get settings_longitude => 'Longitudine';

  @override
  String get settings_contactSettings => 'Impostazioni di contatto';

  @override
  String get settings_contactSettingsSubtitle =>
      'Impostazioni per l\'aggiunta dei contatti';

  @override
  String get settings_privacyMode => 'Modalità Privacy';

  @override
  String get settings_privacyModeSubtitle =>
      'Nascondere nome/luogo negli annunci';

  @override
  String get settings_privacyModeToggle =>
      'Attiva la modalità privacy per nascondere il tuo nome e la tua posizione negli annunci.';

  @override
  String get settings_privacyModeEnabled => 'Modalità privacy abilitata';

  @override
  String get settings_privacyModeDisabled => 'Modalità privacy disabilitata';

  @override
  String get settings_privacy => 'Impostazioni sulla privacy';

  @override
  String get settings_privacySubtitle =>
      'Controlla le informazioni che vengono condivise';

  @override
  String get settings_privacySettingsDescription =>
      'Scegli le informazioni che il tuo dispositivo condivide con gli altri.';

  @override
  String get settings_denyAll => 'Negare tutto';

  @override
  String get settings_allowByContact => 'Consenti in base ai flag di contatto';

  @override
  String get settings_allowAll => 'Consenti tutto';

  @override
  String get settings_telemetryBaseMode => 'Modalità di base di telemetria';

  @override
  String get settings_telemetryLocationMode =>
      'Modalità di posizionamento telemetrico';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Modalità di ambiente di telemetria';

  @override
  String get settings_telemetryPerContactHint =>
      'Per consentire un contatto specifico, apri la sua chat e scegli Impostazioni di contatto dal menu.';

  @override
  String get settings_advertLocation => 'Posizione dell\'annuncio';

  @override
  String get settings_advertLocationSubtitle =>
      'Includi la posizione nell\'annuncio';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Annuncio zero-hop automatico all\'aggiornamento GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Quando la posizione GPS cambia, invia un annuncio zero-hop (richiede la posizione nell\'annuncio).';

  @override
  String get settings_multiAck => 'ACK multipli';

  @override
  String get settings_multiAckSubtitle =>
      'Invia 2 conferme (ACK) invece di 1 quando la conferma torna indietro tramite un percorso diretto. Più affidabile, ma usa più tempo di trasmissione.';

  @override
  String get settings_telemetryModeUpdated => 'Modalità telemetria aggiornata';

  @override
  String get settings_actions => 'Azioni';

  @override
  String get settings_deleteAllPaths => 'Elimina tutti i percorsi';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Cancella la cronologia dei percorsi dell\'app per tutti i contatti';

  @override
  String get settings_allPathsDeleted => 'Percorsi eliminati';

  @override
  String get settings_deleteAllTelemetry =>
      'Elimina tutta la cronologia telemetria';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Elimina le risposte di telemetria salvate di tutti i nodi';

  @override
  String get settings_allTelemetryDeleted => 'Cronologia telemetria eliminata';

  @override
  String get settings_deleteAllContacts => 'Elimina tutti i contatti';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Rimuovi tutti i contatti memorizzati sulla radio';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Ogni contatto sarà rimosso dalla radio, la cronologia della chat e la telemetria verranno eliminate e l\'operazione non può essere annullata.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Rimozione di $done di $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contatti rimossi',
      one: '1 contatto rimosso',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Contatti aggiornati';

  @override
  String get settings_rebootSent =>
      'Riavvio inviato. La radio si disconnetterà.';

  @override
  String get settings_sendAdvertisement => 'Invia annuncio';

  @override
  String get settings_sendAdvertisementSubtitle => 'Trasmetti ora la presenza';

  @override
  String get settings_advertisementSent => 'Annuncio inviato';

  @override
  String get settings_syncTime => 'Sincronizza ora';

  @override
  String get settings_syncTimeSubtitle =>
      'Imposta l\'orologio del dispositivo sull\'ora del telefono';

  @override
  String get settings_timeSent => 'Ora inviata alla radio';

  @override
  String get settings_radioNoReply => 'Nessuna risposta dalla radio';

  @override
  String get settings_refreshContacts => 'Aggiorna contatti';

  @override
  String get settings_refreshContactsSubtitle =>
      'Ricarica l\'elenco dei contatti dal dispositivo';

  @override
  String get settings_rebootDevice => 'Riavvia dispositivo';

  @override
  String get settings_rebootDeviceSubtitle => 'Riavvia il dispositivo MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Sei sicuro di voler riavviare il dispositivo? Sarai disconnesso.';

  @override
  String get settings_debug => 'Risoluzione dei problemi';

  @override
  String get settings_companionDebugLog => 'Registro di debug per il supporto';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Comandi, risposte e dati grezzi per protocolli BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Log di Debug dell\'App';

  @override
  String get settings_appDebugLogSubtitle =>
      'Messaggi di debug dell\'applicazione';

  @override
  String get settings_about => 'Informazioni';

  @override
  String get settings_aboutTheApp => 'Informazioni sull\'app';

  @override
  String settings_aboutLegalese(String year) {
    return '$year Progetto open source MeshCore';
  }

  @override
  String get settings_aboutDescription =>
      'Un client Flutter open source per i dispositivi MeshCore di rete mesh LoRa.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Dati di elevazione LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Progetto';

  @override
  String get about_sourceCode => 'Codice sorgente';

  @override
  String get about_license => 'Licenza';

  @override
  String get about_openSourceLicenses => 'Licenze open source';

  @override
  String get about_credits => 'Riconoscimenti';

  @override
  String get about_contributors => 'Collaboratori';

  @override
  String get settings_infoName => 'Nome';

  @override
  String get settings_infoStatus => 'Stato';

  @override
  String get settings_infoBattery => 'Batteria';

  @override
  String get settings_infoPublicKey => 'Chiave Pubblica';

  @override
  String get settings_publicKeyCopied => 'Chiave pubblica copiata';

  @override
  String get settings_infoFirmware => 'Firmware';

  @override
  String get settings_presets => 'Preset';

  @override
  String get settings_radioParameters => 'Parametri';

  @override
  String get settings_presetCustom => 'Personalizzato';

  @override
  String get settings_frequency => 'Frequenza (MHz)';

  @override
  String get settings_frequencyHelper => '150,0 - 2500,0 MHz';

  @override
  String get settings_frequencyInvalid => 'Frequenza non valida (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Larghezza di banda';

  @override
  String get settings_spreadingFactor => 'Fattore di diffusione';

  @override
  String get settings_codingRate => 'Tasso di Codifica';

  @override
  String get settings_txPower => 'Potenza TX (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min - $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Potenza TX non valida (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Modalità di ripetizione fuori rete';

  @override
  String get settings_clientRepeatDescription =>
      'Permette a questo dispositivo di ripetere i pacchetti. Pensato per le zone senza copertura di ripetitori.\n\nQuesta modalità usa un insieme limitato di frequenze. ATTIVANDOLA, probabilmente perderai la connessione con il resto della mesh. Tutti i nodi con cui comunichi devono usare la stessa frequenza, larghezza di banda e fattore di diffusione (SF). Solo il tasso di codifica (CR) può essere diverso.';

  @override
  String get settings_clientRepeatSwitch => 'Modalità di ripetizione';

  @override
  String get settings_clientRepeatNote =>
      'Nota: DISATTIVANDOLA, viene ripristinata la frequenza precedente. Se poi non riesci a connetterti alla mesh, controlla preset/parametri.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frequenza impostata su $freq MHz per la ripetizione fuori rete';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'Per la comunicazione fuori rete, è necessario utilizzare frequenze di 433, 869 o 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Errore: $message';
  }

  @override
  String get appSettings_title => 'Impostazioni App';

  @override
  String get appSettings_appearance => 'Aspetto';

  @override
  String get appSettings_theme => 'Tema';

  @override
  String get appSettings_themeSystem => 'Di sistema';

  @override
  String get appSettings_themeLight => 'Chiaro';

  @override
  String get appSettings_themeDark => 'Scuro';

  @override
  String get appSettings_colorTheme => 'Tema colori';

  @override
  String get appSettings_holidayAnimations =>
      'Animazioni dei messaggi di festa';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Pipistrelli, tacchino, Babbo Natale o fuochi d\'artificio quando qualcuno invia un augurio di festa';

  @override
  String get themes_title => 'Temi';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Colori standard, segue l\'impostazione Chiaro / Scuro';

  @override
  String get themes_builtIn => 'Integrati';

  @override
  String get themes_holidays => 'Festività';

  @override
  String get themes_holidayAutoSwitch => 'Cambia automaticamente';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Usa il tema di ogni festività da 17 giorni prima fino al giorno stesso';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Il tema $holiday è attivo automaticamente. Il tuo tema tornerà dopo la festività.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Attivo automaticamente';

  @override
  String get themes_myThemes => 'I miei temi';

  @override
  String get themes_myThemesEmpty =>
      'Crea il tuo tema scegliendo uno sfondo e un colore di risalto.';

  @override
  String get themes_create => 'Crea tema';

  @override
  String get themes_import => 'Importa tema';

  @override
  String get themes_importHint => 'Incolla un codice tema';

  @override
  String get themes_importInvalid => 'Questo non è un codice tema valido';

  @override
  String themes_imported(String name) {
    return 'Tema \"$name\" aggiunto';
  }

  @override
  String get themes_customize => 'Personalizza una copia';

  @override
  String get themes_copyCode => 'Copia codice tema';

  @override
  String get themes_codeCopied => 'Codice tema copiato';

  @override
  String themes_deleteConfirm(String name) {
    return 'Eliminare il tema \"$name\"?';
  }

  @override
  String themes_copyName(String name) {
    return 'Copia di $name';
  }

  @override
  String get themes_newTitle => 'Nuovo tema';

  @override
  String get themes_editTitle => 'Modifica tema';

  @override
  String get themes_name => 'Nome';

  @override
  String get themes_nameRequired => 'Dai un nome al tuo tema';

  @override
  String get themes_background => 'Sfondo';

  @override
  String get themes_backgroundHelp => 'Uno sfondo scuro crea un tema scuro';

  @override
  String get themes_accent => 'Colore di risalto';

  @override
  String get themes_accentHelp =>
      'Pulsanti, elementi evidenziati e i tuoi fumetti nella chat';

  @override
  String get themes_hexColor => 'Colore esadecimale';

  @override
  String get themes_preview => 'Anteprima';

  @override
  String get themes_previewIncoming => 'C\'è qualcuno sulla mesh stasera?';

  @override
  String get themes_previewOutgoing => 'Forte e chiaro!';

  @override
  String get themes_previewSwitch => 'Notifiche';

  @override
  String get themes_lowContrast =>
      'Il colore di risalto si vede male su questo sfondo';

  @override
  String get themes_saveAndUse => 'Salva e usa';

  @override
  String get themes_icons => 'Icone';

  @override
  String get themes_iconsHelp =>
      'Tocca un\'icona per sostituirla con un\'altra icona o con una tua immagine';

  @override
  String get themes_iconChanged => 'Modificata';

  @override
  String get themes_iconSend => 'Pulsante di invio';

  @override
  String get themes_iconRepeater => 'Ripetitori';

  @override
  String get themes_iconRoom => 'Stanze';

  @override
  String get themes_iconSensor => 'Sensori';

  @override
  String get themes_mapMarkers => 'Indicatori della mappa';

  @override
  String get themes_mapMarkersHelp =>
      'Sostituisci gli indicatori dei nodi e il tuo sulla mappa';

  @override
  String get themes_iconUsePicture => 'Usa un\'immagine';

  @override
  String get themes_iconReset => 'Usa l\'icona predefinita';

  @override
  String get themes_iconPictureFailed => 'Impossibile usare questa immagine';

  @override
  String get themes_exportFile => 'Esporta su file';

  @override
  String get themes_exportAll => 'Esporta i miei temi';

  @override
  String get themes_importFile => 'Importa da file';

  @override
  String get themes_pasteCode => 'Incolla codice tema';

  @override
  String get themes_exportFailed => 'Impossibile esportare i temi';

  @override
  String themes_importFileResult(int count) {
    return 'Importati $count temi';
  }

  @override
  String get themes_importFileNone => 'Nessun tema trovato in questo file';

  @override
  String get chatBackground_title => 'Sfondo della chat';

  @override
  String get chatBackground_thisChatOnly => 'Solo per questa chat';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Il tuo tema \"$name\" imposta lo sfondo in tutte le chat. Disattivalo nel tema per usare questo.';
  }

  @override
  String get chatBackground_none => 'Nessuno';

  @override
  String get chatBackground_picture => 'Immagine';

  @override
  String get chatBackground_choosePicture => 'Scegli un\'immagine';

  @override
  String get chatBackground_pictureFailed =>
      'Impossibile usare questa immagine';

  @override
  String get chatBackground_fade => 'Dissolvenza';

  @override
  String get themes_chatBackground => 'Sfondo della chat';

  @override
  String get themes_chatBackgroundHelp =>
      'Mostrato nelle chat che non hanno uno sfondo proprio';

  @override
  String get themes_chatBackgroundEverywhere => 'Usa in tutte le chat';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Sostituisce anche gli sfondi impostati sulle singole chat';

  @override
  String get appSettings_language => 'Lingua';

  @override
  String get appSettings_languageSystem => 'Predefinito del sistema';

  @override
  String get appSettings_languageEn => 'Inglese';

  @override
  String get appSettings_languageFr => 'Francese';

  @override
  String get appSettings_languageEs => 'Spagnolo';

  @override
  String get appSettings_languageDe => 'Tedesco';

  @override
  String get appSettings_languagePl => 'Polacco';

  @override
  String get appSettings_languageSl => 'Sloveno';

  @override
  String get appSettings_languagePt => 'Portoghese (Brasile)';

  @override
  String get appSettings_languagePtPt => 'Portoghese (Portogallo)';

  @override
  String get appSettings_languageIt => 'Italiano';

  @override
  String get appSettings_languageZh => 'Cinese';

  @override
  String get appSettings_languageSv => 'Svedese';

  @override
  String get appSettings_languageNl => 'Olandese';

  @override
  String get appSettings_languageSk => 'Slovacco';

  @override
  String get appSettings_languageBg => 'Bulgaro';

  @override
  String get appSettings_languageRu => 'Russo';

  @override
  String get appSettings_languageUk => 'Ucraino';

  @override
  String get appSettings_languageCs => 'Ceco';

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
      'Dimensione dell\'ID di ogni nodo registrato nel percorso dei pacchetti flood inviati da questa radio:\n\n- 1 byte: 256 ID univoci, fino a 64 salti. \"ab\".\n- 2 byte: 65.000 ID univoci, fino a 32 salti. \"ab12\".\n- 3 byte: 16 milioni di ID univoci, fino a 21 salti. \"ab12cd\".\n\nID più grandi riducono le collisioni, ma i ripetitori con firmware precedente alla v1.14 scartano i pacchetti con ID a 2 e 3 byte.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Richiede il firmware $version o successivo';
  }

  @override
  String get appSettings_channelMinHops =>
      'Rinvia i messaggi di canale finché non attraversano abbastanza ripetitori';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Se il tuo messaggio non viene ascoltato al ritorno attraverso abbastanza ripetitori, invialo di nuovo. Usa più tempo di trasmissione.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Salti richiesti: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte',
      one: '1 volta',
    );
    return 'Rinvia fino a $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Conta anche i diversi ripetitori vicini';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ripetitori vicini diversi',
      one: '1 ripetitore vicino',
    );
    return 'Considera il messaggio inviato quando $_temp0 lo ripetono, anche se non senti che prosegue oltre.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Abilita tracciamento messaggi';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Mostra metadati dettagliati su instradamento e tempi per i messaggi';

  @override
  String get appSettings_regionOnHopsLine =>
      'Regione accanto al numero di salti';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Mostra la regione di un messaggio di canale sulla stessa riga del numero di salti invece che sotto.';

  @override
  String get appSettings_showCompressionIndicator =>
      'Indicatore di compressione';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Mostra un\'icona sui messaggi compressi con SMAZ.';

  @override
  String get appSettings_notifications => 'Notifiche';

  @override
  String get appSettings_enableNotifications => 'Abilita Notifiche';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Ricevi notifiche per messaggi e annunci';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Permesso di notifica negato';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Bloccate in questo browser. Consenti le notifiche per questo sito nelle impostazioni del browser';

  @override
  String get notificationHint_title => 'Ricevi notifiche per i nuovi messaggi';

  @override
  String get notificationHint_body =>
      'Il browser ti chiederà di consentire le notifiche';

  @override
  String get notificationHint_turnOn => 'Attiva';

  @override
  String get appSettings_notificationsEnabled => 'Notifiche abilitate';

  @override
  String get appSettings_notificationsDisabled => 'Notifiche disattivate';

  @override
  String get appSettings_messageNotifications => 'Notifiche Messaggi';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Mostra notifica all\'arrivo di nuovi messaggi';

  @override
  String get appSettings_batteryOptimization => 'Attività in background';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Imposta MeshCore Open su \"Non ottimizzare\" nelle impostazioni della batteria per continuare a ricevere i messaggi in background';

  @override
  String get appSettings_channelMessageNotifications =>
      'Notifiche Messaggi Canale';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Mostra notifica all\'arrivo di messaggi nel canale';

  @override
  String get appSettings_advertisementNotifications =>
      'Notifiche degli Annunci';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Mostra notifica quando vengono scoperti nuovi nodi';

  @override
  String get appLock_title => 'Blocco dell’app';

  @override
  String get appLock_enable => 'Blocca MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'Chiedi impronta, volto o codice del dispositivo all’apertura';

  @override
  String get appLock_delay => 'Blocca dopo';

  @override
  String get appLock_immediately => 'Subito';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti',
      one: '$count minuto',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ore',
      one: '$count ora',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Sblocca';

  @override
  String get appLock_reason => 'Sblocca MeshCore Open';

  @override
  String get appLock_tooManyAttempts => 'Troppi tentativi. Riprova più tardi.';

  @override
  String get appLock_noScreenLock =>
      'Imposta prima un blocco schermo su questo dispositivo.';

  @override
  String get appLock_systemAndroid =>
      'Il tuo dispositivo può bloccare le app da solo. Apri le sue impostazioni';

  @override
  String get appLock_systemIos =>
      'Tieni premuta l’icona dell’app nella schermata Home, poi scegli di richiedere Face ID, Touch ID o il codice. In questo modo si nascondono anche le anteprime delle notifiche.';

  @override
  String get appSettings_messaging => 'Messaggi';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Cancella percorso al massimo dei tentativi';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Reimposta il percorso salvato del contatto quando tutti i tentativi di invio falliscono';

  @override
  String get appSettings_pathsWillBeCleared =>
      'I percorsi verranno cancellati quando tutti i tentativi di invio falliscono';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'I percorsi non verranno cancellati automaticamente.';

  @override
  String get appSettings_autoRouteRotation => 'Rotazione Percorso Automatico';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'A ogni tentativo diretto, prova un altro percorso noto. I tentativi successivi sono Flood. Disattivato mantiene il percorso attuale del contatto.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Rotazione percorso automatico abilitata';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Rotazione del percorso automatico disabilitata';

  @override
  String get appSettings_maxMessageRetries =>
      'Numero massimo di tentativi di invio del messaggio';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Numero di tentativi di riprova prima di considerare un messaggio come fallito.';

  @override
  String appSettings_directRetries(int count) {
    return 'Tentativi diretti: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Quante volte provare un percorso noto. Resta disponibile anche con la rotazione automatica disattivata.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Tentativi Flood: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Quante volte usare Flood. Flood usa più tempo in aria. Con la rotazione attiva, seguono i tentativi diretti.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Tentativi di accesso: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Quante volte provare l\'accesso a un ripetitore o a un server room prima di rinunciare.';

  @override
  String get appSettings_repeatersAndRooms => 'Ripetitori e stanze';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Sincronizza l\'orologio del ripetitore all\'accesso';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Dopo un accesso riuscito a un ripetitore viene inviato clock sync. Ogni ripetitore può ancora scegliere Predefinito, Attivo o Disattivo.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Attiva il campo password';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'All\'apertura dell\'accesso a un ripetitore o a una stanza, il cursore va nel campo password se è vuoto. Disattivo lascia visibile la finestra finché non tocchi il campo.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Reimposta le impostazioni di ripetitori e stanze';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Ripristina le impostazioni di questa sezione. Le scelte salvate sui singoli ripetitori restano.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Impostazioni di ripetitori e stanze reimpostate';

  @override
  String get appSettings_ipfsImageLinks => 'Configurazione del provider IPFS';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Caricamento di immagini (o file) tramite URL con un provider IPFS e gateway predefinito per la ricezione';

  @override
  String get appSettings_loadLinkImages => 'Carica immagini dai link';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Mostra le immagini dei link nei messaggi. Caricare un\'immagine condivide il tuo indirizzo IP con il sito che la ospita.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Mostra le immagini dei link in tutte le chat per impostazione predefinita';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Carica le immagini dei link in ogni chat, a meno che tu non le abbia disattivate in quella chat. Questo condivide il tuo indirizzo IP con gli host delle immagini in ogni chat.';

  @override
  String get appSettings_publicIpfsGateway => 'Gateway pubblico';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Disattivato';

  @override
  String get appSettings_ipfsGatewayCustom => 'Personalizzato (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Provider di caricamento';

  @override
  String get appSettings_uploadIpfsGateway => 'Gateway di caricamento';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Gateway per condividere immagini o file come link URL. Lascia vuoto per usare il formato ipfs:, che potrebbe non essere aperto da altri client.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Endpoint di caricamento';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'L\'endpoint API usato per caricare i file';

  @override
  String get appSettings_uploadIpfsApiKey => 'Chiave API di caricamento';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'Il gateway pubblico scarica le immagini in formato ipfs:. Il gateway di caricamento serve a generare i link di condivisione per immagini o file caricati tramite URL.';

  @override
  String get appSettings_battery => 'Batteria';

  @override
  String get appSettings_batteryChemistry => 'Chimica della batteria';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Impostazione per dispositivo ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Connetti a un dispositivo per scegliere';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (curva di scarica)';

  @override
  String get appSettings_batteryFullReference =>
      'Riferimento di carica completa';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Non impostato, le letture vengono usate così come sono';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV corrispondono al 100%';
  }

  @override
  String get appSettings_batteryFullReferenceSet => 'Usa la lettura attuale';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Cancella il riferimento di carica completa';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Cancellare il riferimento? Uno nuovo si può rilevare solo subito dopo una carica completa.';

  @override
  String get appSettings_mapDisplay => 'Visualizzazione Mappa';

  @override
  String get appSettings_showRepeaters => 'Mostra Ripetitori';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Mostra i nodi ripetitori sulla mappa';

  @override
  String get appSettings_showChatNodes => 'Mostra Nodi Chat';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Mostra i nodi di chat sulla mappa';

  @override
  String get appSettings_showOtherNodes => 'Mostra altri nodi';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Mostra altri tipi di nodo sulla mappa';

  @override
  String get appSettings_showOnlineLinks =>
      'Mostra connessioni della mappa online';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Mostra le linee di collegamento tra i nodi della mappa online';

  @override
  String get appSettings_useOnlineMapForPaths =>
      'Usa la mappa online per i percorsi';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Usa la posizione dei ripetitori dalla mappa online per ricostruire i percorsi dei messaggi';

  @override
  String get appSettings_timeFilter => 'Filtro Temporale';

  @override
  String get appSettings_timeFilterShowAll => 'Mostra tutti i nodi';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Mostra i nodi delle ultime $hours ore';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtro Tempo Mappa';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Mostra i nodi scoperti all\'interno di:';

  @override
  String get appSettings_allTime => 'Tutto il tempo';

  @override
  String get appSettings_lastHour => 'Ultima ora';

  @override
  String get appSettings_last6Hours => 'Ultimi 6 ore';

  @override
  String get appSettings_last24Hours => 'Ultime 24 ore';

  @override
  String get appSettings_lastWeek => 'La settimana scorsa';

  @override
  String get appSettings_rasterTileSource => 'Sorgente tile raster';

  @override
  String get appSettings_stadiaEndpoint => 'Endpoint Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Chiave API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Obbligatoria per usare Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configurata: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Inserisci la chiave API di Stadia Maps. Questa app la usa per le richieste di tile raster.';

  @override
  String get appSettings_offlineMapCache => 'Cache Mappa Offline';

  @override
  String get appSettings_unitsTitle => 'Unità';

  @override
  String get appSettings_unitsMetric => 'Metrico (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperiale (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Nessun\'area selezionata';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Area selezionata (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Risoluzione dei problemi';

  @override
  String get appSettings_appDebugLogging => 'Registrazione Debug App';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Registra i messaggi di debug dell\'app per la risoluzione dei problemi';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Registrazione di debug dell\'app abilitata';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Registrazione di debug dell\'app disabilitata';

  @override
  String get contacts_title => 'Contatti';

  @override
  String get contacts_noContacts => 'Nessun contatto ancora';

  @override
  String get contacts_contactsWillAppear =>
      'I contatti appariranno quando i dispositivi si annunciano.';

  @override
  String get contacts_unread => 'Non letti';

  @override
  String get contacts_searchContactsNoNumber => 'Cerca contatti...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Cerca $number$str contatti...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Cerca $number$str preferiti...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Cerca $number$str utenti...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Cerca $number$str ripetitori...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Cerca $number$str server stanza...';
  }

  @override
  String get contacts_noUnreadContacts => 'Nessun contatto non letto';

  @override
  String get contacts_noContactsFound => 'Nessun contatto o gruppo trovato.';

  @override
  String get contacts_storageFull =>
      'Lo spazio di archiviazione dei contatti sul nodo è pieno. Non si possono aggiungere nuovi nodi finché non vengono rimossi dei contatti.';

  @override
  String get contacts_deleteContact => 'Elimina Contatto';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Eliminare $contactName dai contatti?';
  }

  @override
  String get contacts_removeFromContacts => 'Rimuovi dai contatti';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName passerà in Contatti scoperti. La cronologia della chat e la telemetria verranno eliminate.';
  }

  @override
  String get contacts_keepChatHistory => 'Mantieni la cronologia della chat';

  @override
  String get contacts_remove => 'Rimuovi';

  @override
  String get contacts_removeAutoAddNote =>
      'La tua radio aggiunge automaticamente questo tipo di contatto, quindi tornerà alla prossima volta che invierà un annuncio. Disattiva l\'aggiunta automatica nelle impostazioni dei contatti per mantenerlo rimosso.';

  @override
  String get contacts_removeFailed =>
      'La radio non ha confermato la rimozione. Il contatto non è stato rimosso.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Scoperti nelle vicinanze ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'I nodi che la tua radio sente ma che non hai ancora aggiunto sono elencati in Contatti scoperti';

  @override
  String get contacts_manageRepeater => 'Gestisci ripetitore';

  @override
  String get contacts_manageRoom => 'Gestisci server stanza';

  @override
  String get contacts_roomLogin => 'Accesso server stanza';

  @override
  String get contacts_openChat => 'Apri chat';

  @override
  String get contacts_editGroup => 'Modifica gruppo';

  @override
  String get contacts_deleteGroup => 'Elimina gruppo';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Eliminare \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Nuovo gruppo';

  @override
  String get contacts_moreOptions => 'Ulteriori opzioni';

  @override
  String get contacts_searchOpen => 'Apri ricerca';

  @override
  String get contacts_searchClose => 'Chiudi ricerca';

  @override
  String get contacts_groupName => 'Nome gruppo';

  @override
  String get contacts_groupNameRequired => 'Il nome del gruppo è obbligatorio.';

  @override
  String get contacts_groupNameReserved => 'Questo nome del gruppo è riservato';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Il gruppo \"$name\" esiste già.';
  }

  @override
  String get contacts_filterContacts => 'Filtra i contatti...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Nessun contatto corrisponde al tuo filtro';

  @override
  String get contacts_noMembers => 'Nessun membro';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Membri attuali ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Aggiungi contatti';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Rimuovi $name dal gruppo';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Aggiungi $name al gruppo';
  }

  @override
  String get contacts_lastSeenNow => 'Poco fa';

  @override
  String get contacts_lastSeenNever => 'non ancora sentito';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 ora';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours ore';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 giorno';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days giorni';
  }

  @override
  String get contact_info => 'Informazioni di Contatto';

  @override
  String get contact_settings => 'Impostazioni di contatto';

  @override
  String get contact_telemetry => 'Telemetria';

  @override
  String get contact_lastSeen => 'Ultimo accesso';

  @override
  String get contact_clearChat => 'Cancella chat';

  @override
  String get contact_teleBase => 'Base di telemetria';

  @override
  String get contact_teleBaseSubtitle =>
      'Consenti la condivisione del livello della batteria e della telemetria di base';

  @override
  String get contact_teleLoc => 'Posizione telemetria';

  @override
  String get contact_teleLocSubtitle =>
      'Consenti la condivisione dei dati di posizione';

  @override
  String get contact_teleEnv => 'Ambiente di telemetria';

  @override
  String get contact_teleEnvSubtitle =>
      'Consenti la condivisione dei dati del sensore ambientale';

  @override
  String get channels_title => 'Canali';

  @override
  String get channels_noChannelsConfigured => 'Nessun canale configurato';

  @override
  String get channels_addPublicChannel => 'Aggiungi Canale Pubblico';

  @override
  String get channels_searchChannels => 'Cerca canali...';

  @override
  String get channels_noChannelsFound => 'Nessun canale trovato';

  @override
  String channels_channelIndex(int index) {
    return 'Canale $index';
  }

  @override
  String get channels_public => 'Pubblico';

  @override
  String channels_via(String path) {
    return 'tramite $path';
  }

  @override
  String get channels_private => 'Privato';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Unisciti a uno esistente';

  @override
  String get channels_addSectionCreate => 'Crea nuovo';

  @override
  String get channels_dragToReorder => 'Trascina per riordinare';

  @override
  String get channels_editChannel => 'Modifica canale';

  @override
  String get channels_notificationSettings => 'Impostazioni notifiche';

  @override
  String get channels_notifyAll => 'Tutti i messaggi';

  @override
  String get channels_notifyMentionsOnly => 'Solo menzioni';

  @override
  String get channels_notifyNone => 'Silenziato';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notifiche: $mode';
  }

  @override
  String get channels_muteChannel => 'Silenzia canale';

  @override
  String get channels_unmuteChannel => 'Attiva notifiche canale';

  @override
  String get channels_markRead => 'Segna come letto';

  @override
  String get channels_markedRead => 'Canale segnato come letto';

  @override
  String get channels_markAllRead => 'Segna tutti come letti';

  @override
  String get channels_markAllReadConfirm =>
      'Segnare tutti i canali come letti? Non può essere annullato.';

  @override
  String get channels_deleteChannel => 'Elimina canale';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Eliminare \"$name\"? Non può essere annullato.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Impossibile eliminare il canale \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Canale \"$name\" eliminato';
  }

  @override
  String get channels_addChannel => 'Aggiungi canale';

  @override
  String get channels_channelIndexLabel => 'Indice canale';

  @override
  String get channels_channelName => 'Nome canale';

  @override
  String get channels_usePublicChannel => 'Usa il canale pubblico';

  @override
  String get channels_standardPublicPsk => 'PSK pubblico standard';

  @override
  String get channels_pskHex => 'PSK (esadecimale)';

  @override
  String get channels_generateRandomPsk => 'Genera una PSK casuale';

  @override
  String get channels_enterChannelName => 'Inserisci un nome per il canale';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK deve essere composto da 32 caratteri esadecimali.';

  @override
  String channels_channelAdded(String name) {
    return 'Canale \"$name\" aggiunto';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Modifica Canale $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Impostazioni Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Elenco delle sostituzioni';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Modifica la configurazione JSON delle sostituzioni dei caratteri';

  @override
  String get channels_cyr2latSettingsDialogHint =>
      'Mappa JSON delle sostituzioni';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON non corretto: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Canale \"$name\" aggiornato';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Aggiungi profilo Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nome profilo';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Il nome del profilo non può essere vuoto';

  @override
  String get settings_cyr2latProfileAdded => 'Profilo aggiunto con successo';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Profilo aggiornato con successo';

  @override
  String get settings_cyr2latProfileEdit => 'Modifica profilo Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Elimina profilo Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Profilo eliminato con successo';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Sei sicuro di voler eliminare il profilo \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Canale pubblico aggiunto';

  @override
  String get channels_noFreeSlots => 'Tutti gli slot dei canali sono in uso';

  @override
  String get channels_sortBy => 'Ordina per';

  @override
  String get channels_sortManual => 'Manuale';

  @override
  String get channels_sortAZ => 'A-Z';

  @override
  String get channels_sortLatestMessages => 'Ultimi messaggi';

  @override
  String get channels_sortUnread => 'Non letto';

  @override
  String get channels_createPrivateChannel => 'Crea un Canale Privato';

  @override
  String get channels_createPrivateChannelDesc =>
      'Protetta con una chiave segreta.';

  @override
  String get channels_joinPrivateChannel => 'Unisciti a un Canale Privato';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Inserire manualmente una chiave segreta.';

  @override
  String get channels_joinPublicChannel => 'Unisciti al Canale Pubblico';

  @override
  String get channels_joinPublicChannelDesc =>
      'Chiunque può unirsi a questo canale.';

  @override
  String get channels_joinHashtagChannel => 'Unisciti a un Canale con Hashtag';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Chiunque può unirsi ai canali hashtag.';

  @override
  String get channels_scanQrCode => 'Scansiona un codice QR';

  @override
  String get channels_scanQrCodeComingSoon => 'Arriverà presto';

  @override
  String get channels_scanQrCodeDesc =>
      'Unisciti a un canale o a una community con il suo codice QR.';

  @override
  String get channels_scanQrInstructions =>
      'Inquadra il codice QR di un canale o di una community';

  @override
  String get channels_invalidQrCode =>
      'Non è un codice QR di canale o community MeshCore';

  @override
  String get channels_qrAddFailed =>
      'Impossibile aggiungere il canale o unirsi alla community';

  @override
  String get channels_joinChannelTitle => 'Unisciti al canale';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Aggiungere \"$name\" alla tua radio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" è già sulla tua radio';
  }

  @override
  String get channels_enterHashtag => 'Inserisci hashtag';

  @override
  String get channels_hashtagHint => 'es. #team';

  @override
  String channels_regionSetTo(String region) {
    return 'Regione: $region';
  }

  @override
  String get channels_regionNotSet => 'Regione: nessuna';

  @override
  String get channels_regionSelect_Title => 'Scegli una regione';

  @override
  String get channels_clearRegion => 'Zona chiara';

  @override
  String get channels_regionDefaultSuffix => '(predefinita)';

  @override
  String get channels_regionRadioDefaultSuffix => '(predefinita della radio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Questa radio invia i flood senza regione nella sua regione predefinita: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'I messaggi flood di questo canale verranno inoltrati solo dai ripetitori della regione selezionata.';

  @override
  String get channels_regionEmpty => 'Ancora nessuna regione.';

  @override
  String get channels_manageRegions => 'Gestisci le regioni';

  @override
  String get chat_noMessages => 'Nessun messaggio ancora';

  @override
  String get chatSearch_tooltip => 'Cerca messaggi';

  @override
  String get chatSearch_hint => 'Cerca messaggi';

  @override
  String get chatSearch_close => 'Chiudi ricerca';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risultati',
      one: '1 risultato',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Nessun messaggio corrispondente';

  @override
  String get chatSearch_noResultsHint =>
      'Prova con un\'altra parola o controlla l\'ortografia';

  @override
  String get chatSearch_jumpFailed =>
      'Impossibile trovare quel messaggio nella chat';

  @override
  String get chat_sendMessage => 'Invia messaggio';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Invia un messaggio a $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Invia un messaggio per iniziare';

  @override
  String get chat_originalMessageNotFound => 'Messaggio originale non trovato';

  @override
  String chat_replyingTo(String name) {
    return 'Rispondere a $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Rispondi a $name';
  }

  @override
  String get chat_location => 'Posizione';

  @override
  String get chat_typeMessage => 'Digita un messaggio...';

  @override
  String get chat_futureTimestampWarning =>
      'L\'ora di questo messaggio è nel futuro, quindi l\'orologio del mittente potrebbe essere sbagliato. Viene mostrato nell\'ordine di arrivo.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Messaggio troppo lungo (massimo $maxBytes byte).';
  }

  @override
  String get chat_messageCopied => 'Messaggio copiato';

  @override
  String get chat_messageDeleted => 'Messaggio eliminato';

  @override
  String get chat_bookmark => 'Aggiungi segnalibro';

  @override
  String get chat_removeBookmark => 'Rimuovi segnalibro';

  @override
  String get chat_showBookmarks => 'Mostra segnalibri';

  @override
  String get bookmarks_title => 'Segnalibri';

  @override
  String get bookmarks_empty => 'Nessun messaggio nei segnalibri';

  @override
  String get bookmarks_channel => 'Canale';

  @override
  String get bookmarks_contact => 'Contatto';

  @override
  String get bookmarks_remove => 'Rimuovi segnalibro';

  @override
  String get bookmarks_removeConfirmTitle => 'Rimuovi segnalibro';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Rimuovere questo messaggio dai segnalibri?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Rimuovi segnalibri';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Rimuovere $count messaggi dai segnalibri?';
  }

  @override
  String get chat_selectMessages => 'Seleziona messaggi';

  @override
  String chat_selectedCount(int count) {
    return '$count selezionati';
  }

  @override
  String get chat_selectAll => 'Seleziona tutto';

  @override
  String get chat_clearSelection => 'Annulla selezione';

  @override
  String get chat_deleteSelectedTitle => 'Eliminare i messaggi?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminare $count messaggi da questo dispositivo?',
      one: 'Eliminare 1 messaggio da questo dispositivo?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi eliminati',
      one: '1 messaggio eliminato',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi segnati come spam',
      one: '1 messaggio segnato come spam',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi segnati come non spam',
      one: '1 messaggio segnato come non spam',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Riprovo';

  @override
  String chat_retryCount(int current, int max) {
    return 'Riprova $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Seleziona azione di invio';

  @override
  String get chat_sendGif => 'Invia GIF';

  @override
  String get chat_shareMyLocation => 'Condividi la mia posizione';

  @override
  String get chat_noRadioLocation =>
      'La tua radio non ha una posizione impostata';

  @override
  String get chat_removeGif => 'Rimuovi GIF';

  @override
  String get chat_cancelReply => 'Annulla risposta';

  @override
  String get chat_sendImageLora =>
      'Invia immagine a bassa risoluzione via radio';

  @override
  String get chat_sendImageIpfs => 'Invia immagine o file tramite IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Caricamento IPFS non riuscito: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Configura prima un provider di caricamento IPFS nelle impostazioni dell\'app.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'Il file selezionato è vuoto.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'L\'endpoint di caricamento IPFS deve essere un indirizzo completo http:// o https://. Controllalo nelle impostazioni dell\'app.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata richiede una chiave API o un JWT. Aggiungila nelle impostazioni dell\'app.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase richiede un token API. Aggiungilo nelle impostazioni dell\'app.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'L\'endpoint di caricamento Kubo deve terminare con /api/v0/add. Controllalo nelle impostazioni dell\'app.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Spazio insufficiente per il link dell\'immagine. Accorcia il messaggio, poi riprova.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Link dell\'immagine aggiunto, ma ora il messaggio è troppo lungo. Accorcialo prima di inviare.';

  @override
  String get chat_imagePickFailed => 'Impossibile aprire quell\'immagine';

  @override
  String get chat_receivedGif => 'Ricevuto un GIF';

  @override
  String get chat_reply => 'Rispondi';

  @override
  String get chat_resend => 'Reinvia';

  @override
  String get chat_resendSelectedTitle => 'Reinviare i messaggi?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Reinviare a questo contatto i $count messaggi in uscita selezionati?',
      one: 'Reinviare a questo contatto il messaggio in uscita selezionato?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Aggiungi Reazione';

  @override
  String get chat_me => 'Io';

  @override
  String get reaction_report => 'Reazioni con Emoji';

  @override
  String get emojiCategorySmileys => 'Emoji';

  @override
  String get emojiCategoryGestures => 'Gesti';

  @override
  String get emojiCategoryHearts => 'Cuori';

  @override
  String get emojiCategoryObjects => 'Oggetti';

  @override
  String get gifPicker_title => 'Scegli un GIF';

  @override
  String get gifPicker_searchHint => 'Cerca GIF...';

  @override
  String get gifPicker_poweredBy => 'Potenziato da GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Nessun GIF trovato';

  @override
  String get gifPicker_failedLoad => 'Impossibile caricare i GIF';

  @override
  String get gifPicker_failedSearch => 'Impossibile trovare GIF';

  @override
  String get gifPicker_noInternet => 'Nessuna connessione internet';

  @override
  String get debugLog_appTitle => 'Log di Debug dell\'App';

  @override
  String get debugLog_bleTitle => 'Log di Debug BLE';

  @override
  String get debugLog_copyLog => 'Copia log';

  @override
  String get debugLog_clearLog => 'Cancella log';

  @override
  String get debugLog_copied => 'Log di debug copiato';

  @override
  String get debugLog_bleCopied => 'Log BLE copiato';

  @override
  String get debugLog_noEntries => 'Non ci sono ancora log di debug.';

  @override
  String get debugLog_enableInSettings =>
      'Abilita il logging di debug dell\'app nelle impostazioni';

  @override
  String get debugLog_frames => 'Frame';

  @override
  String get debugLog_rawLogRx => 'Log Raw-RX';

  @override
  String get debugLog_noBleActivity => 'Nessuna attività BLE rilevata ancora.';

  @override
  String debugFrame_length(int count) {
    return 'Lunghezza del Frame: $count byte';
  }

  @override
  String debugFrame_command(String value) {
    return 'Comando: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Messaggio di testo:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Chiave pubblica di destinazione: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Marca temporale: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flag: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return 'Tipo di testo: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Semplice';

  @override
  String debugFrame_text(String text) {
    return '- Testo: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Dumpa Esadecimale:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'salti',
      one: 'salto',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Rimuovi percorso';

  @override
  String get chat_noPathHistoryYet =>
      'Non c\'è ancora una cronologia del percorso.\nInvia un messaggio per scoprire i percorsi.';

  @override
  String get chat_pathCleared =>
      'Percorso cancellato. Il prossimo messaggio riscoprirà il percorso.';

  @override
  String get chat_fullPath => 'Percorso Completo';

  @override
  String get routing_title => 'Instradamento';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Manuale';

  @override
  String get routing_modeDirect => 'Diretto';

  @override
  String get routing_modeAutoHint =>
      'Seleziona automaticamente il percorso migliore noto, ricorrendo al flood quando non ne è noto nessuno.';

  @override
  String get routing_modeFloodHint =>
      'Trasmette tramite ogni ripetitore. È il più affidabile, ma usa più airtime.';

  @override
  String get routing_modeManualHint =>
      'Invia sempre lungo il percorso esatto che hai definito.';

  @override
  String get routing_modeDirectHint =>
      'Invia sempre direttamente a questo contatto, senza salti tramite ripetitori. Usalo quando è nel raggio radio.';

  @override
  String get routing_currentRoute => 'Percorso attuale';

  @override
  String get routing_directNoHops =>
      'Diretto — nessun salto tramite ripetitore';

  @override
  String get routing_noPathYet =>
      'Nessun percorso ancora. Il prossimo messaggio userà il flood finché non viene scoperto un percorso.';

  @override
  String get routing_floodBroadcast => 'Trasmissione tramite ogni ripetitore';

  @override
  String get routing_editPath => 'Modifica percorso';

  @override
  String get routing_forgetPath => 'Dimentica percorso';

  @override
  String get routing_knownPaths => 'Percorsi noti';

  @override
  String get routing_knownPathsHint =>
      'Tocca un percorso per passare a quello.';

  @override
  String get routing_inUse => 'In uso';

  @override
  String get routing_qualityStrong => 'Primo hop forte';

  @override
  String get routing_qualityGood => 'Primo hop buono';

  @override
  String get routing_qualityFair => 'Primo hop discreto';

  @override
  String get routing_qualityWorked => 'Ha consegnato';

  @override
  String get routing_qualityFlood => 'Ricevuto via flood';

  @override
  String get routing_qualityUntested => 'Non testato';

  @override
  String routing_lastWorked(String when) {
    return 'ha funzionato $when';
  }

  @override
  String get routing_neverWorked => 'mai confermato';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes consegnati, $failures falliti';
  }

  @override
  String get routing_floodDelivery => 'Consegna flood';

  @override
  String get pathEditor_title => 'Crea percorso';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count su 64 salti';
  }

  @override
  String get pathEditor_noHops =>
      'Nessun salto ancora. Tocca i ripetitori qui sotto per aggiungerli in ordine, oppure salva senza salti per inviare direttamente.';

  @override
  String get pathEditor_addHops => 'Aggiungi salti in ordine';

  @override
  String get pathEditor_searchRepeaters => 'Cerca ripetitori';

  @override
  String get pathEditor_advancedHex => 'Avanzato: percorso esadecimale grezzo';

  @override
  String get pathEditor_hexLabel => 'Prefissi esadecimali';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count caratteri esadecimali per ogni salto, separati da virgole.';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Non valido: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Massimo 64 salti';

  @override
  String get pathEditor_usePath => 'Utilizza questo percorso';

  @override
  String get pathEditor_removeHop => 'Rimuovi salto';

  @override
  String get pathEditor_unknownHop => 'Ripetitore sconosciuto';

  @override
  String get chat_pathSavedLocally =>
      'Salvato localmente. Connettiti per sincronizzare.';

  @override
  String get chat_pathDeviceConfirmed => 'Dispositivo confermato.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'Dispositivo non confermato ancora.';

  @override
  String get chat_type => 'Tipo';

  @override
  String get chat_path => 'Percorso';

  @override
  String get chat_viewPathOnMap => 'Mostra il percorso sulla mappa';

  @override
  String get chat_publicKey => 'Chiave pubblica';

  @override
  String get chat_floodForced => 'Flood (forzato)';

  @override
  String get chat_directForced => 'Diretto (forzato)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'salti (forzati)',
      one: 'salto (forzato)',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_floodAuto => 'Flood (automatico)';

  @override
  String get chat_direct => 'Diretto';

  @override
  String get chat_poiShared => 'POI condiviso';

  @override
  String get contactShare_headerOutgoing => 'Hai condiviso un contatto';

  @override
  String get contactShare_headerIncoming => 'Ha condiviso un contatto';

  @override
  String get contactShare_add => 'Aggiungi contatto';

  @override
  String get contactShare_adding => 'Aggiunta del contatto...';

  @override
  String get contactShare_saved => 'Salvato';

  @override
  String get contactShare_addAgain => 'Aggiungi di nuovo';

  @override
  String get contactShare_isYou => 'Sei tu';

  @override
  String get contactShare_shareAction => 'Condividi contatto';

  @override
  String get contactShare_pickerTitle => 'Condividi un contatto';

  @override
  String get contactShare_myContact => 'Il mio contatto';

  @override
  String get contactShare_searchHint => 'Cerca contatti';

  @override
  String get contactShare_noContacts => 'Nessun contatto trovato';

  @override
  String contactShare_preview(String name) {
    return 'Contatto condiviso: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Ha condiviso un contatto: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Non letti: $count';
  }

  @override
  String get chat_markAsUnread => 'Segna come non letto';

  @override
  String get chat_newMessages => 'Nuovi messaggi';

  @override
  String get chat_today => 'Oggi';

  @override
  String get chat_yesterday => 'Ieri';

  @override
  String get chat_openLink => 'Apri il link?';

  @override
  String get chat_openLinkConfirmation =>
      'Vuoi aprire questo link nel tuo browser?';

  @override
  String get chat_open => 'Apri';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Impossibile aprire il link: $url';
  }

  @override
  String get chat_invalidLink => 'Formato di link non valido';

  @override
  String get map_title => 'Mappa nodi';

  @override
  String get map_searchHint => 'Cerca il nome o l\'ID del nodo';

  @override
  String get map_activity => 'Attività';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Recente';

  @override
  String get map_stale => 'Obsoleto';

  @override
  String get map_visible => 'Visibile';

  @override
  String get map_hidden => 'Nascosto';

  @override
  String get map_centerOnNode => 'Centra sul nodo';

  @override
  String get map_centerOnMe => 'Centra sulla mia posizione';

  @override
  String get map_details => 'Dettagli';

  @override
  String map_contactRemoved(String name) {
    return '$name rimosso dai contatti';
  }

  @override
  String get map_noGps => 'Senza GPS';

  @override
  String get map_noResults => 'Nessun nodo corrispondente trovato.';

  @override
  String get map_lineOfSight => 'Linea di vista';

  @override
  String get map_losScreenTitle => 'Linea di vista';

  @override
  String get map_noNodesWithLocation => 'Nessun nodo con dati di posizione';

  @override
  String get map_noNodesLocationHint =>
      'Nessun nodo con una posizione recente. Amplia il filtro temporale o imposta la tua posizione nelle Impostazioni.';

  @override
  String get map_nodesNeedGps =>
      'I nodi devono condividere le loro coordinate GPS\nper apparire sulla mappa';

  @override
  String map_nodesCount(int count) {
    return 'Nodi: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pin: $count';
  }

  @override
  String get map_chat => 'Chat';

  @override
  String get map_repeater => 'Ripetitore';

  @override
  String get map_room => 'Stanza';

  @override
  String get map_sensor => 'Sensore';

  @override
  String get map_pinDm => 'Segnaposto (DM)';

  @override
  String get map_pinPrivate => 'Pin (Privato)';

  @override
  String get map_pinPublic => 'Pin (Pubblico)';

  @override
  String get map_lastSeen => 'Ultimo visto';

  @override
  String get map_from => 'Da';

  @override
  String get map_source => 'Fonte';

  @override
  String get map_flags => 'Bandiere';

  @override
  String get map_type => 'Tipo';

  @override
  String get map_path => 'Percorso';

  @override
  String get map_location => 'Posizione';

  @override
  String get map_estLocation => 'Posizione stimata';

  @override
  String get map_publicKey => 'Chiave pubblica';

  @override
  String get map_publicKeyPrefixHint => 'es. ab12';

  @override
  String get map_shareMarkerHere => 'Condividi segnaposto qui';

  @override
  String get map_setAsMyLocation => 'Imposta come la mia posizione';

  @override
  String get map_pinLabel => 'Etichetta pin';

  @override
  String get map_label => 'Etichetta';

  @override
  String get map_labelUpdateHint =>
      'Usando la stessa etichetta di prima, il segnaposto verrà aggiornato per i destinatari che usano MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Punto di interesse';

  @override
  String get map_sendToContact => 'Invia a contatto';

  @override
  String get map_sendToChannel => 'Invia al canale';

  @override
  String get map_noChannelsAvailable => 'Nessun canale disponibile';

  @override
  String get map_publicLocationShare => 'Condivisione pubblica della posizione';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Stai per condividere una posizione in $channelLabel. Questo canale è pubblico e chiunque abbia la PSK può vederlo.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Connettiti a un dispositivo per condividere i segnaposti';

  @override
  String get map_filterNodes => 'Filtra nodi';

  @override
  String get map_nodeTypes => 'Tipi di nodo';

  @override
  String get map_chatNodes => 'Nodi chat';

  @override
  String get map_repeaters => 'Ripetitori';

  @override
  String get map_otherNodes => 'Altri nodi';

  @override
  String get map_showOnlineLinks => 'Mostra connessioni della mappa online';

  @override
  String get map_showOverlaps => 'Sovrapposizioni chiave ripetitore';

  @override
  String get map_keyPrefix => 'Prefisso chiave';

  @override
  String get map_filterByKeyPrefix => 'Filtra per prefisso chiave';

  @override
  String get map_publicKeyPrefix => 'Prefisso chiave pubblica';

  @override
  String get map_markers => 'Segnaposti';

  @override
  String get map_showSharedMarkers => 'Mostra segnaposti condivisi';

  @override
  String get map_showGuessedLocations => 'Mostra le posizioni stimate dei nodi';

  @override
  String get map_clusterNodes => 'Raggruppa i nodi vicini';

  @override
  String get map_groupChip => 'Raggruppa';

  @override
  String get map_clusterNodesSubtitle =>
      'Quando si riduce lo zoom, mostra i nodi vicini come un unico cerchio numerato';

  @override
  String get map_showDiscoveryContacts => 'Mostra contatti di scoperta';

  @override
  String get map_guessedLocation => 'Posizione stimata';

  @override
  String get map_lastSeenTime => 'Ora dell\'ultimo visto';

  @override
  String get map_sharedPin => 'Pin condiviso';

  @override
  String get map_sharedAt => 'Condiviso';

  @override
  String get map_joinRoom => 'Unisciti alla stanza';

  @override
  String get map_manageRepeater => 'Gestisci ripetitore';

  @override
  String get map_manageServer => 'Gestisci server';

  @override
  String get map_tapToAdd => 'Tocca i nodi per aggiungerli al percorso.';

  @override
  String get map_runTrace => 'Esegui tracciamento percorso';

  @override
  String get map_runTraceWithReturnPath => 'Ritorna lungo lo stesso percorso.';

  @override
  String get map_removeLast => 'Rimuovi ultimo';

  @override
  String get map_pathTraceCancelled => 'Tracciamento del percorso annullato.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Tocca altri nodi per aggiungere salti, scegli come ritorna la traccia, poi tocca Avvia tracciamento del percorso.';

  @override
  String get map_pathTraceModeRoundTrip => 'Andata e ritorno';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'La traccia passa per questi salti e torna indietro nello stesso modo.';

  @override
  String get map_pathTraceModeAsEntered => 'Come inserito';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'La traccia segue esattamente questi salti. Aggiungi tu i salti del ritorno.';

  @override
  String get map_pathTraceViewLast => 'Vedi ultimo risultato';

  @override
  String get manualTrace_menuItem => 'Tracciamento del percorso per hash';

  @override
  String get manualTrace_inputLabel => 'Hash dei ripetitori';

  @override
  String manualTrace_helper(String example) {
    return 'Esempio: $example. Separa con virgole o spazi.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Salti ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Nodo sconosciuto';

  @override
  String get manualTrace_enterHashes => 'Inserisci gli hash';

  @override
  String get manualTrace_run => 'Avvia tracciamento del percorso';

  @override
  String get manualTrace_notConnected =>
      'Connettiti a una radio per eseguire una traccia';

  @override
  String get manualTrace_errorInvalidHex =>
      'Sono ammessi solo caratteri esadecimali (0-9, A-F)';

  @override
  String get manualTrace_errorOddLength =>
      'Ogni hash richiede un numero pari di caratteri esadecimali, corrispondente alla dimensione del salto';

  @override
  String get manualTrace_errorMixedWidths =>
      'Tutti gli hash devono avere la stessa lunghezza';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Gli hash devono essere di 1, 2 o 3 byte (2, 4 o 6 caratteri esadecimali)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Il percorso è troppo lungo (massimo $max byte)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Troppi salti da tracciare in una sola richiesta. Rimuovi alcuni salti o scegli «Come inserito».';

  @override
  String get mapCache_title => 'Cache mappa offline';

  @override
  String get mapCache_selectAreaFirst =>
      'Seleziona un\'area da memorizzare nella cache per prima.';

  @override
  String get mapCache_noTilesToDownload =>
      'Nessun tile da scaricare per questa area';

  @override
  String get mapCache_downloadTilesTitle => 'Scarica tessere';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Scarica $count tile per l\'uso offline?';
  }

  @override
  String get mapCache_downloadAction => 'Scarica';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Tessere memorizzate nella cache: $count';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Tessere memorizzate nella cache $downloaded ($failed fallite)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Cancella cache offline';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Eliminare tutte le tile di mappa memorizzate nella cache?';

  @override
  String get mapCache_offlineCacheCleared => 'Cache offline eliminata';

  @override
  String get mapCache_noAreaSelected => 'Nessun\'area selezionata';

  @override
  String get mapCache_cacheArea => 'Area cache';

  @override
  String get mapCache_useCurrentView => 'Utilizza la visualizzazione corrente';

  @override
  String get mapCache_zoomRange => 'Intervallo zoom';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Tessere stimate: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Scaricati $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Scarica tessere';

  @override
  String get mapCache_clearCacheButton => 'Svuota cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Download falliti: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Tessere nella cache';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Riepilogo tessere nella cache';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'I download offline in blocco sono disattivati per $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'I download offline in blocco sono disattivati per $source in questa configurazione dell\'app.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Sorgente: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Tessere nella cache per la sorgente: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Nella cache nell\'area/zoom selezionati: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Dimensione appross. della cache: $size';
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
  String get time_justNow => 'Proprio ora';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minuti fa';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h fa';
  }

  @override
  String time_daysAgo(int days) {
    return '$days giorni fa';
  }

  @override
  String get time_hour => 'ora';

  @override
  String get time_hours => 'ore';

  @override
  String get time_day => 'giorno';

  @override
  String get time_days => 'giorni';

  @override
  String get time_week => 'settimana';

  @override
  String get time_weeks => 'settimane';

  @override
  String get time_month => 'mese';

  @override
  String get time_months => 'mesi';

  @override
  String get time_minutes => 'minuti';

  @override
  String get time_allTime => 'Sempre';

  @override
  String get dialog_disconnect => 'Disconnetti';

  @override
  String get dialog_disconnectConfirm =>
      'Sei sicuro di voler disconnetterti da questo dispositivo?';

  @override
  String get login_repeaterLogin => 'Accesso ripetitore';

  @override
  String get login_roomLogin => 'Accesso server stanza';

  @override
  String get login_password => 'Password';

  @override
  String get login_enterPassword => 'Inserisci password';

  @override
  String get login_showPassword => 'Mostra password';

  @override
  String get login_hidePassword => 'Nascondi password';

  @override
  String get login_savePassword => 'Salva password';

  @override
  String get login_savePasswordSubtitle =>
      'La password verrà salvata su questo dispositivo';

  @override
  String get login_repeaterDescription =>
      'Inserisci la password del ripetitore per accedere alle impostazioni e allo stato.';

  @override
  String get login_roomDescription =>
      'Inserisci la password della stanza per accedere alle impostazioni e allo stato.';

  @override
  String get login_advanced => 'Avanzate';

  @override
  String get login_routing => 'Instradamento';

  @override
  String get login_routingMode => 'Modalità di routing';

  @override
  String get login_autoUseSavedPath => 'Utilizza il percorso salvato';

  @override
  String get login_forceFloodMode => 'Modalità flood forzata';

  @override
  String get login_managePaths => 'Gestisci percorsi';

  @override
  String get login_login => 'Accedi';

  @override
  String login_attempt(int current, int max) {
    return 'Prova $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Accesso fallito: $error';
  }

  @override
  String get login_failedMessage =>
      'Accesso fallito. La password non è corretta oppure il ripetitore non è raggiungibile.';

  @override
  String get common_reload => 'Ricarica';

  @override
  String get common_clear => 'Cancella';

  @override
  String get common_reset => 'Azzera';

  @override
  String get common_clearSearch => 'Cancella ricerca';

  @override
  String get path_currentPathLabel => 'Percorso corrente';

  @override
  String get path_noRepeatersFound =>
      'Non sono stati trovati ripetitori o server stanza.';

  @override
  String get repeater_management => 'Gestione ripetitori';

  @override
  String get room_management => 'Gestione del Server di Camera';

  @override
  String get repeater_guest => 'Informazioni sul ripetitore';

  @override
  String get room_guest => 'Informazioni sul server';

  @override
  String get repeater_managementTools => 'Strumenti di gestione';

  @override
  String get repeater_guestTools => 'Strumenti per gli ospiti';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'OSPITE';

  @override
  String get repeater_status => 'Stato';

  @override
  String get repeater_statusSubtitle =>
      'Visualizza lo stato, le statistiche e i vicini del ripetitore';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Visualizza i dati di telemetria dei sensori e le statistiche di sistema';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Invia comandi al ripetitore';

  @override
  String get repeater_neighbors => 'Vicini';

  @override
  String get repeater_neighborsSubtitle => 'Visualizza vicini Zero Hop.';

  @override
  String get repeater_settings => 'Impostazioni';

  @override
  String get repeater_settingsSubtitle =>
      'Configura i parametri del ripetitore';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Sincronizzazione dell\'orologio dopo il login';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Predefinito segue Ripetitori e stanze nelle impostazioni. Attivo e Disattivo valgono solo per questo ripetitore.';

  @override
  String get repeater_clockSyncDefault => 'Predefinito';

  @override
  String get repeater_clockSyncOn => 'Attivo';

  @override
  String get repeater_clockSyncOff => 'Disattivo';

  @override
  String get repeater_statusTitle => 'Stato del ripetitore';

  @override
  String get repeater_routingMode => 'Modalità di routing';

  @override
  String get repeater_refresh => 'Aggiorna';

  @override
  String get repeater_statusRequestTimeout => 'Richiesta stato scaduta.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Errore nel caricamento dello stato: $error';
  }

  @override
  String get repeater_systemInformation => 'Informazioni di sistema';

  @override
  String get repeater_battery => 'Batteria';

  @override
  String get repeater_clockAtLogin => 'Orologio (all\'accesso)';

  @override
  String get repeater_uptime => 'Tempo di attività';

  @override
  String get repeater_queueLength => 'Lunghezza coda';

  @override
  String get repeater_debugFlags => 'Flag di debug';

  @override
  String get repeater_radioStatistics => 'Statistiche radio';

  @override
  String get repeater_lastRssi => 'Ultimo RSSI';

  @override
  String get repeater_lastSnr => 'Ultimo SNR';

  @override
  String get repeater_noiseFloor => 'Rumore di fondo';

  @override
  String get repeater_txAirtime => 'Tempo d\'aria TX';

  @override
  String get repeater_rxAirtime => 'Tempo d\'aria RX';

  @override
  String get repeater_chanUtil => 'Utilizzo del canale';

  @override
  String get repeater_packetStatistics => 'Statistiche pacchetti';

  @override
  String get repeater_sent => 'Inviato';

  @override
  String get repeater_received => 'Ricevuto';

  @override
  String get repeater_duplicates => 'Duplicati';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days giorni ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Totale: $total, Flood: $flood, Diretto: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Totale: $total, Flood: $flood, Diretto: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Diretto: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Totale: $total';
  }

  @override
  String get repeater_settingsTitle => 'Impostazioni Ripetitore';

  @override
  String get repeater_basicSettings => 'Impostazioni di Base';

  @override
  String get repeater_repeaterName => 'Nome Ripetitore';

  @override
  String get repeater_repeaterNameHelper =>
      'Nome visualizzato per questo ripetitore';

  @override
  String get repeater_adminPassword => 'Password amministratore';

  @override
  String get repeater_adminPasswordHelper => 'Password per accesso completo';

  @override
  String get repeater_guestPassword => 'Password ospite';

  @override
  String get repeater_guestPasswordHelper =>
      'Password per accesso in sola lettura';

  @override
  String get repeater_radioSettings => 'Impostazioni Radio';

  @override
  String get repeater_frequencyMhz => 'Frequenza (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'Potenza TX';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Larghezza di banda';

  @override
  String get repeater_spreadingFactor => 'Fattore di diffusione';

  @override
  String get repeater_codingRate => 'Tasso di Codifica';

  @override
  String get repeater_locationSettings => 'Impostazioni posizione';

  @override
  String get repeater_latitude => 'Latitudine';

  @override
  String get repeater_latitudeHelper => 'Grado decimale (ad esempio, 37.7749)';

  @override
  String get repeater_longitude => 'Longitudine';

  @override
  String get repeater_longitudeHelper =>
      'Grado decimale (ad esempio, -122,4194)';

  @override
  String get repeater_features => 'Caratteristiche';

  @override
  String get repeater_packetForwarding => 'Inoltro pacchetti';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Abilita il ripetitore per inoltrare i pacchetti';

  @override
  String get repeater_guestAccess => 'Accesso ospite';

  @override
  String get repeater_guestAccessSubtitle =>
      'Consenti l\'accesso ospite in sola lettura';

  @override
  String get repeater_privacyMode => 'Modalità Privacy';

  @override
  String get repeater_privacyModeSubtitle =>
      'Nascondi nome/posizione negli annunci';

  @override
  String get repeater_advertisementSettings => 'Impostazioni annuncio';

  @override
  String get repeater_localAdvertInterval => 'Intervallo annuncio locale';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minuti';
  }

  @override
  String get repeater_floodAdvertInterval => 'Intervallo annuncio flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours ore';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Intervallo annuncio crittografato';

  @override
  String get repeater_dangerZone => 'Zona Pericolosa';

  @override
  String get repeater_rebootRepeater => 'Riavvia Ripetitore';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Riavvia il dispositivo ripetitore';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Sei sicuro di voler riavviare questo ripetitore?';

  @override
  String get repeater_regenerateIdentityKey => 'Rigenera Chiave Identità';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Genera una nuova coppia di chiavi pubblica/privata';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Questo genererà una nuova identità per il ripetitore. Procedere?';

  @override
  String get repeater_eraseFileSystem => 'Elimina File System';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formatta il file system del ripetitore';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'ATTENZIONE: Ciò cancellerà tutti i dati sul ripetitore. Non può essere annullato!';

  @override
  String get repeater_eraseSerialOnly =>
      'Elimina è disponibile solo tramite console seriale.';

  @override
  String repeater_commandSent(String command) {
    return 'Comando inviato: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Errore nell\'invio del comando: $error';
  }

  @override
  String get repeater_confirm => 'Conferma';

  @override
  String get repeater_settingsSaved => 'Impostazioni salvate con successo';

  @override
  String get repeater_rxGain => 'Aumento del guadagno RX';

  @override
  String get repeater_rxGainHelper =>
      'Maggiore sensibilità, maggiore assorbimento di corrente (solo per SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'ACK multipli';

  @override
  String get repeater_multiAcksSubtitle =>
      'Riconoscere i messaggi attraverso percorsi multipli per una migliore consegna.';

  @override
  String get repeater_networkHealth => 'Salute della rete';

  @override
  String get repeater_loopDetect => 'Rilevamento di cicli';

  @override
  String get repeater_loopDetectHelper =>
      'Scarta i pacchetti flood che sembrano loop di routing';

  @override
  String get repeater_loopDetectOff => 'Off';

  @override
  String get repeater_loopDetectMinimal => 'Essenziale';

  @override
  String get repeater_loopDetectModerate => 'Moderato';

  @override
  String get repeater_loopDetectStrict => 'Rigido';

  @override
  String get repeater_dutyCycle => 'Ciclo di lavoro';

  @override
  String get repeater_dutyCycleHelper => 'Percentuale massima di airtime';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informazioni sull\'operatore';

  @override
  String get repeater_ownerInfoHelper =>
      'Metadati pubblici per questo ripetitore';

  @override
  String get repeater_floodMax => 'Numero massimo di salti in flood';

  @override
  String get repeater_floodMaxHelper =>
      'Numero massimo di salti che un pacchetto flood può percorrere (0-64)';

  @override
  String get repeater_advancedSettings => 'Avanzato';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Manopole di regolazione per operatori esperti';

  @override
  String get repeater_pathHashMode => 'Dimensione dell\'hash ID';

  @override
  String get repeater_pathHashModeHelper =>
      'Byte utilizzati per codificare l\'ID di questo ripetitore nei tag di percorso flood/rilevamento loop. 0=1 byte (256 ID, fino a 64 salti), 1=2 byte (65.000 ID, fino a 32 salti), 2=3 byte (16 milioni di ID, fino a 21 salti). Il firmware precedente alla v1.14 usava sempre percorsi a 1 byte; v1.14 e versioni successive possono essere configurate per percorsi a 2 o 3 byte.';

  @override
  String get repeater_keySettings => 'Cambia le Chiavi di Identità';

  @override
  String get repeater_keySettingsSubtitle =>
      'Cambia la coppia di chiavi pubblica/privata';

  @override
  String get repeater_prvKey => 'Chiave privata';

  @override
  String get repeater_prvKeyHelper =>
      'Una nuova chiave privata per il ripetitore, una stringa esadecimale di 128 caratteri.';

  @override
  String get repeater_generatePrvKey => 'Genera una coppia di chiavi casuale';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Interrompi la ricerca della coppia di chiavi';

  @override
  String get repeater_pubKey => 'Chiave pubblica';

  @override
  String get repeater_pubKeyHelper =>
      'Questa è la chiave pubblica che accompagna la chiave privata generata. Non è possibile impostarla direttamente.';

  @override
  String get repeater_pubKeyPrefix => 'Prefisso desiderato';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Trova una chiave pubblica che inizia con queste cifre esadecimali. Tentativi necessari previsti: $tries.';
  }

  @override
  String get repeater_txDelay => 'Ritardo TX flood';

  @override
  String get repeater_txDelayHelper =>
      'Spaziatura delle ritrasmissioni per il traffico flood, come moltiplicatore del tempo di trasmissione (da 0 a 2, valore predefinito 0,5). Un valore più alto significa meno collisioni, ma una trasmissione più lenta.';

  @override
  String get repeater_directTxDelay => 'Ritardo diretto TX';

  @override
  String get repeater_directTxDelayHelper =>
      'Spaziatura delle ritrasmissioni per il traffico diretto (non flood), come moltiplicatore del tempo di trasmissione del pacchetto (da 0 a 2, valore predefinito 0,3).';

  @override
  String get repeater_intThresh => 'Soglia di interferenza';

  @override
  String get repeater_intThreshHelper =>
      'Il limite è stato impostato per la calibrazione del livello di rumore del ricevitore, in modo che esso rifiuti i segnali di interferenza superiori a questo livello. 0 disabilita – aumentalo solo se si verificano errori nel ricevitore in una banda di frequenza rumorosa.';

  @override
  String get repeater_agcResetInterval => 'Intervallo di ripristino di AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Con quale frequenza è necessario resettare il controllo automatico del guadagno per ripristinare il funzionamento dopo un\'interruzione. Impostare su secondi, ridotti a multipli di 4. Disattivare la reimpostazione periodica.';

  @override
  String get repeater_actionsTitle => 'Azioni';

  @override
  String get repeater_sendAdvert => 'Invia annuncio flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Trasmettere un annuncio flood attraverso la rete.';

  @override
  String get repeater_sendAdvertZeroHop => 'Invia annuncio Zero Hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Trasmettere un annuncio a un solo hop (senza ripetitori)';

  @override
  String get repeater_clockSync => 'Sincronizza l\'orologio ora';

  @override
  String get repeater_clockSyncSubtitle =>
      'Imposta l\'ora del tuo telefono sul ripetitore.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action ha avuto successo';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action non riuscito: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Impostazioni salvate — riavviare il ripetitore per applicare le modifiche';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Alcune impostazioni non sono state salvate: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Errore durante il salvataggio delle impostazioni: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Aggiorna le Impostazioni Radio';

  @override
  String get repeater_refreshPrivacyMode => 'Aggiorna Modalità Privacy';

  @override
  String get repeater_refreshAll => 'Aggiorna tutto';

  @override
  String get repeater_settingsNotLoaded =>
      'Le impostazioni non sono ancora state caricate da questo ripetitore.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Alcune impostazioni non sono state caricate. Usa i pulsanti di aggiornamento per riprovare.';

  @override
  String repeater_refreshed(String label) {
    return '$label aggiornato';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Errore durante il ricaricamento di $label';
  }

  @override
  String get repeater_cliTitle => 'CLI del ripetitore';

  @override
  String get repeater_debugNextCommand => 'Riavvia Comando Prossimo';

  @override
  String get repeater_commandHelp => 'Aiuto';

  @override
  String get repeater_clearHistory => 'Cancella Cronologia';

  @override
  String get repeater_noCommandsSent => 'Nessun comando inviato ancora';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Digita un comando qui sotto o usa comandi rapidi';

  @override
  String get repeater_enterCommandHint => 'Inserisci comando...';

  @override
  String get repeater_previousCommand => 'Comando precedente';

  @override
  String get repeater_nextCommand => 'Prossimo comando';

  @override
  String get repeater_enterCommandFirst => 'Inserisci un comando prima';

  @override
  String get repeater_cliCommandFrameTitle => 'Finestra Comando CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Errore: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Ottieni Nome';

  @override
  String get repeater_cliQuickGetRadio => 'Ottieni Radio';

  @override
  String get repeater_cliQuickGetTx => 'Ottieni TX';

  @override
  String get repeater_cliQuickNeighbors => 'Vicini';

  @override
  String get repeater_cliQuickVersion => 'Versione';

  @override
  String get repeater_cliQuickAdvertise => 'Annuncia';

  @override
  String get repeater_cliQuickClock => 'Orologio';

  @override
  String get repeater_cliQuickClockSync => 'Sincronizza orologio';

  @override
  String get repeater_cliQuickDiscovery => 'Scopri vicini';

  @override
  String get repeater_cliHelpAdvert => 'Invia un pacchetto di annuncio';

  @override
  String get repeater_cliHelpReboot =>
      'Riavvia il dispositivo. (nota, potresti ottenere \'Timeout\' che è normale)';

  @override
  String get repeater_cliHelpClock =>
      'Mostra l\'ora corrente per l\'orologio di ciascun dispositivo.';

  @override
  String get repeater_cliHelpPassword =>
      'Imposta una nuova password di amministratore per il dispositivo.';

  @override
  String get repeater_cliHelpVersion =>
      'Mostra la versione del dispositivo e la data di costruzione del firmware.';

  @override
  String get repeater_cliHelpClearStats =>
      'Resetta vari numerosi contatori di statistiche a zero.';

  @override
  String get repeater_cliHelpSetAf =>
      'Imposta il fattore di tempo di trasmissione.';

  @override
  String get repeater_cliHelpSetTx =>
      'Imposta la potenza di trasmissione LoRa in dBm (riavvia per applicare).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Abilita o disabilita il ruolo del ripetitore per questo nodo.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Server stanza) Se \'on\', allora l\'accesso con una password vuota sarà consentito, ma non sarà possibile pubblicare nella stanza. (solo lettura).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Imposta il numero massimo di salti per i pacchetti flood in entrata (se >= max, il pacchetto non viene inoltrato)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Imposta il Limite di Interferenza (in dB). Il valore predefinito è 14. Imposta su 0 per disabilitare il rilevamento delle interferenze del canale.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Imposta l\'intervallo per resettare il controllore Automatico del Guadagno. Imposta su 0 per disabilitare.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Abilita o disabilita la funzione \'double ACKs\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Imposta l\'intervallo del timer in minuti per inviare un pacchetto di annuncio locale (senza salto). Imposta su 0 per disabilitare.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Imposta l\'intervallo del timer in ore per inviare un pacchetto di annuncio flood. Imposta su 0 per disabilitare.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Imposta/aggiorna la password dell\'ospite. (per ripetitori, gli accessi degli ospiti possono inviare la richiesta \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Imposta il nome dell\'annuncio.';

  @override
  String get repeater_cliHelpSetLat =>
      'Imposta la latitudine della mappa dell\'annuncio. (gradi decimali)';

  @override
  String get repeater_cliHelpSetLon =>
      'Imposta la longitudine della mappa dell\'annuncio. (gradi decimali)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Imposta completamente nuovi parametri radio e li salva nelle preferenze. Richiede un comando \"reboot\" per l\'applicazione.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Impostazioni (experimental) base (deve essere > 1 per l\'effetto) per applicare un leggero ritardo ai pacchetti ricevuti, in base alla forza del segnale/punteggio. Imposta a 0 per disabilitare.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Imposta un fattore moltiplicativo sul tempo di trasmissione dei pacchetti in modalità flood e su un sistema a slot casuali, per ritardarne l\'inoltro (riducendo la probabilità di collisioni).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Uguale a txdelay, ma per applicare un ritardo casuale alla inoltrata di pacchetti in modalità diretta.';

  @override
  String get repeater_cliHelpSetBridgeEnabled =>
      'Abilita/disabilita il bridge.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Imposta il ritardo prima di ritrasmettere i pacchetti.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Scegli se il bridge ritrasmette i pacchetti ricevuti o trasmessi.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Imposta la velocità di trasmissione per i ponti rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Imposta il segreto per i ponti espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Imposta un fattore personalizzato per regolare la tensione della batteria riportata (supportato solo su schede selezionate).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Imposta parametri radio temporanei per il numero specificato di minuti, per poi tornare ai parametri radio originali. (non salva nelle preferenze).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifica l\'ACL. Rimuove l\'entrata corrispondente (per prefisso di pubkey) se \"permissions\" è zero. Aggiunge una nuova entrata se il pubkey-hex ha lunghezza completa e non è attualmente nell\'ACL. Aggiorna l\'entrata per corrispondenza del prefisso di pubkey. I bit di permesso variano per ogni ruolo di firmware, ma i primi 2 bit sono: 0 (Guest), 1 (solo lettura), 2 (lettura/scrittura), 3 (Admin)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Mostra il tipo di bridge: nessuno, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Avvia registrazione pacchetti nel file system.';

  @override
  String get repeater_cliHelpLogStop =>
      'Interrompi la registrazione dei pacchetti al file system.';

  @override
  String get repeater_cliHelpLogErase =>
      'Elimina i log del pacchetto dal file system.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Mostra un elenco di altri nodi repeater ricevuti tramite annunci zero-hop. Ogni riga è id-prefisso-esadecimale:timestamp:snr-volte-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Rimuove la prima corrispondenza in base al prefisso (esadecimale) della pubkey, dalla lista dei vicini.';

  @override
  String get repeater_cliHelpRegion =>
      '(solo seriale) Elenca tutte le regioni definite e le autorizzazioni flood correnti.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'NOTA: questo è un\'invocazione multi-comando speciale. Ogni comando successivo è un nome di regione (indentato con spazi per indicare la gerarchia parentale, con almeno uno spazio). Terminata inviando una riga vuota/comando.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Cerca la regione con il prefisso del nome dato (o \"\" per l\'ambito globale). Risponde con \"-> nome-regione (nome-genitore) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Aggiunge o aggiorna una definizione di regione con il nome specificato.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Rimuove una definizione di regione con il dato nome. (deve corrispondere esattamente e non avere regioni figlio)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Imposta il permesso \'F\'lood per la regione specificata. (\'*\' per lo scope globale/legacy)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Rimuove il permesso \'F\'lood per la regione specificata. (NOTA: al momento non è consigliato usarlo sullo scope globale/legacy!!).';

  @override
  String get repeater_cliHelpRegionHome =>
      'Risponde con la regione \'home\' corrente. (Nota non ancora applicata, riservata per il futuro)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Imposta la regione \'home\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Persiste l\'elenco/mappa delle regioni all\'archiviazione.';

  @override
  String get repeater_cliHelpGps =>
      'Mostra lo stato del GPS. Quando il GPS è spento, risponde solo \"spento\", se è acceso risponde con \"acceso\", \"stato\", \"fix\" e numero di satelliti.';

  @override
  String get repeater_cliHelpGpsOnOff =>
      'Attiva/disattiva l\'alimentazione del GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Sincronizza l\'orario del nodo con l\'orologio GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Imposta la posizione del nodo alle coordinate GPS e salva le preferenze.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Fornisce la configurazione dell\'annuncio per il nodo:\n- nessuno: non includere la posizione negli annunci\n- condividi: condividi la posizione GPS (dal SensorManager)\n- preferenze: annuncia la posizione memorizzata nelle preferenze';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Imposta la configurazione dell\'annuncio sulla posizione.';

  @override
  String get repeater_commandsListTitle => 'Elenco Comandi';

  @override
  String get repeater_commandsListNote =>
      'NOTA: per i vari comandi \"set...\", esiste anche un comando \"get...\".';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Frequenza non valida (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => 'Da -9 a 30 dBm';

  @override
  String get repeater_recvErrors => 'Errori di ricezione';

  @override
  String get room_postsStored => 'Post';

  @override
  String get room_postsPushed => 'Post Inviati';

  @override
  String get repeater_cliRegionLoadActive =>
      'Modalità di caricamento regioni: invia un nome di regione per riga, indentato con spazi sotto la sua regione padre (aggiungi F dopo il nome per consentire il flood). Le righe non ricevono risposta. Invia una riga vuota per terminare, poi \"region save\" per salvare il risultato.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Riga di regione, o vuota per terminare';

  @override
  String get repeater_cliRegionLoadEnd => '(fine caricamento regioni)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definisce una catena di regioni in un solo comando: ogni nome viene aggiunto sotto il precedente; \"name,parent\" aggiunge il nome e continua sotto il padre indicato. Risponde con l\'elenco delle regioni.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Imposta il numero massimo di salti per l\'inoltro dei pacchetti flood privi di ambito regionale (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Imposta il numero massimo di salti per l\'inoltro degli annunci flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Mostra il numero massimo di salti per i pacchetti flood senza ambito regionale.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Mostra il numero massimo di salti per gli annunci flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Attiva o disattiva il guadagno RX (LNA) del modulo frontend LoRa. Le schede prive di questo modulo rispondono \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Attiva o disattiva il guadagno TX (PA) del modulo frontend LoRa. Le schede prive di questo modulo rispondono \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Mostra se il guadagno RX del modulo frontend LoRa è attivo.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Mostra se il guadagno TX del modulo frontend LoRa è attivo.';

  @override
  String get repeater_bridgeNote =>
      'Disponibile solo su firmware compilato con un bridge (RS232 o ESP-NOW).';

  @override
  String get repeater_general => 'Generale';

  @override
  String get repeater_settingsCategory => 'Impostazioni';

  @override
  String get repeater_bridge => 'Ponte';

  @override
  String get repeater_logging => 'Registrazione';

  @override
  String get repeater_neighborsRepeaterOnly => 'Vicini (solo ripetitore)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Gestione Regione (solo Ripetitore)';

  @override
  String get repeater_regionNote =>
      'Sono state introdotte le comandi di regione per gestire le definizioni e le autorizzazioni delle regioni.';

  @override
  String get repeater_gpsManagement => 'Gestione GPS';

  @override
  String get repeater_gpsNote =>
      'è stata introdotta una funzione gps per gestire le tematiche relative alla posizione.';

  @override
  String get repeater_getCategory => 'Ottenere valori';

  @override
  String get repeater_powerMgmt => 'Gestione dell\'energia';

  @override
  String get repeater_sensors => 'Sensori';

  @override
  String get repeater_cliHelpPowerOff =>
      'Disattiva il dispositivo. (non ci si aspetta alcuna risposta)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Riporta l\'orologio a un\'epoca nota e riavvia il dispositivo.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Invia un annuncio che raggiunge solo i vicini immediati (senza passaggi intermedi).';

  @override
  String get repeater_cliHelpStartOta =>
      'Avvia un aggiornamento del firmware tramite la trasmissione radio su schede supportate.';

  @override
  String get repeater_cliHelpTime =>
      'Imposta l\'orario del dispositivo sui secondi dell\'epoca Unix specificati. L\'orario non può andare indietro.';

  @override
  String get repeater_cliHelpBoard =>
      'Indica il produttore della scheda e l\'identificatore hardware.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Invia una richiesta di scoperta di nodi ai vicini. (Solo per ripetitori)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Indica se la modalità di risparmio energetico è attiva o disattivata.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Abilita o disabilita la modalità di risparmio energetico (se supportata).';

  @override
  String get repeater_cliHelpErase =>
      '(Solo per sistemi di serializzazione) Formatta il file system del dispositivo. Elimina tutte le impostazioni e i contatti.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Imposta il ciclo di trasmissione massimo consentito in percentuale (da 1 a 100). Regola internamente il fattore di tempo di trasmissione.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Solo per serie) Sostituisce la chiave privata di identificazione del dispositivo. È necessario riavviare il dispositivo per applicare la modifica. Genera una nuova chiave pubblica.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Solo per SX126x) Permette di attivare un guadagno RX potenziato per una maggiore sensibilità a correnti più elevate.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Definisce la stringa contenente le informazioni di contatto del proprietario, presente negli annunci. Utilizzare \'|\' per i newline.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Imposta la modalità di hashing del percorso. 0 = modalità legacy, 1 = modalità standard, 2 = modalità rigorosa. Influisce su come vengono abbinati i percorsi di routing.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Imposta il livello di sensibilità per il rilevamento dei loop di routing: disattivato, minimo, moderato o rigoroso.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Solo per la funzione di regolazione della frequenza) Imposta rapidamente la frequenza desiderata. È necessario riavviare il dispositivo. Si consiglia di utilizzare la funzione \"imposta radio\" per impostare tutti i parametri radio.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Solo per il bridge ESPNow) Imposta il canale Wi-Fi (da 1 a 14) utilizzato dal bridge.';

  @override
  String get repeater_cliHelpGetName => 'Mostra il nome del nodo configurato.';

  @override
  String get repeater_cliHelpGetRole =>
      'Indica il ruolo del firmware (ripetitore, server per stanza, ecc.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Mostra la chiave pubblica del dispositivo.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Solo per serie) Visualizza la chiave privata del dispositivo. Trattala come una informazione riservata.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Indica se la funzione di inoltro dei pacchetti (funzione di ripetitore) è attiva o disattivata.';

  @override
  String get repeater_cliHelpGetTx => 'Mostra la potenza attuale in dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Mostra la frequenza radio configurata in MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Visualizza tutti i parametri radio: frequenza, larghezza di banda, fattore di spreading, tasso di codifica.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Solo per i moduli SX126x) Mostra lo stato del guadagno potenziato del RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Mostra il fattore di trasmissione attuale.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Mostra il ciclo di lavoro attuale consentito in percentuale.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Mostra il limite di interferenza del canale in dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Indica l\'intervallo di reset dell\'AGC in secondi.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Indica se la modalità \"ACK doppio\" è attiva (1) o disattivata (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Indica se è consentito l\'accesso in sola lettura per gli ospiti.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Indica l\'intervallo di annuncio locale in minuti.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Indica l\'intervallo dell\'annuncio flood, espresso in ore.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Visualizza la password del guest configurata.';

  @override
  String get repeater_cliHelpGetLat => 'Mostra la latitudine configurata.';

  @override
  String get repeater_cliHelpGetLon => 'Mostra la longitudine impostata.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Mostra il valore base di rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Mostra il fattore txdelay in modalità flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Mostra il fattore di ritardo in modalità diretta.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Mostra il numero massimo di salti del flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Visualizza la stringa contenente le informazioni di contatto del proprietario.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Mostra la modalità \"hash del percorso\" (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Indica la sensibilità alla rilevazione di loop.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Solo per serie) Elenca le voci di controllo degli accessi su un ripetitore.';

  @override
  String get repeater_cliHelpGetBridgeEnabled => 'Indica se il ponte è attivo.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Mostra il ritardo del ponte in millisecondi.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Indica se il bridge sta inviando pacchetti RX o TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Solo per l\'adattatore RS232) Visualizza la velocità di trasmissione del bridge.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Solo per il bridge ESPNow) Visualizza il canale WiFi del bridge.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Solo per il bridge ESPNow) Visualizza la chiave segreta condivisa.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Solo per NRF52) Visualizza la versione del bootloader.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Mostra il moltiplicatore ADC (adattamento della tensione della batteria).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Indica se il sistema dispone di funzionalità di gestione dell\'energia.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Indica la fonte di alimentazione attuale: esterna o batteria.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Mostra le ragioni più recenti per il ripristino e lo spegnimento.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Mostra la tensione della batteria al momento dell\'accensione, misurata in millivolt (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Legge un valore di configurazione personalizzato per un sensore tramite un tasto.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Definisce una configurazione personalizzata per un sensore.';

  @override
  String get repeater_cliHelpSensorList =>
      'Elenca tutte le impostazioni personalizzate dei sensori, organizzate in pagine a partire da un indice di inizio opzionale.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Mostra l\'ambito predefinito corrente.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Definisce l\'ambito regionale predefinito. Utilizzare \"<null>\" per cancellare.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Elenca le regioni che consentono il traffico flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Elenca le regioni che negano il traffico flood.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Solo per la visualizzazione dei dati seriali) Mostra statistiche a livello di pacchetto.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Solo per serie TV) Visualizza statistiche relative alla trasmissione radiofonica.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Solo per serie) Visualizza le statistiche del firmware di base.';

  @override
  String get telemetry_receivedData => 'Dati Telemetria Ricevuti';

  @override
  String get telemetry_requestTimeout => 'Richiesta di telemetria scaduta.';

  @override
  String get telemetry_noData => 'Nessun dato di telemetria disponibile.';

  @override
  String get telemetryProfile_title => 'Etichette telemetria';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Etichette: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Firmware: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'Firmware non ancora letto. Viene letto dopo un accesso come admin.';

  @override
  String get telemetryProfile_automatic => 'Automatico';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Adatto a questo firmware: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Nessun profilo adatto a questo firmware';

  @override
  String get telemetryProfile_none => 'Nessuno';

  @override
  String get telemetryProfile_noneSubtitle => 'Etichette dei canali semplici';

  @override
  String get telemetryProfile_empty =>
      'Nessun profilo di etichette: apri un file o incolla JSON';

  @override
  String get telemetryProfile_importFile => 'Apri file';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Importazione non riuscita: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Salva file';

  @override
  String telemetryProfile_saved(String file) {
    return '$file salvato';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Salvataggio non riuscito: $error';
  }

  @override
  String get telemetryProfile_import => 'Incolla JSON';

  @override
  String get telemetryProfile_importHint =>
      'Incolla un profilo di etichette telemetria (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return '$name importato';
  }

  @override
  String get telemetryProfile_export => 'Copia JSON';

  @override
  String telemetryProfile_exported(String name) {
    return '$name copiato come JSON';
  }

  @override
  String get telemetryProfile_importedTag => 'Importato';

  @override
  String get telemetryProfile_remove => 'Rimuovi profilo importato';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (il sensore ha inviato $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Canale $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batteria';

  @override
  String get telemetry_voltageLabel => 'Tensione';

  @override
  String get telemetry_mcuTemperatureLabel => 'Temperatura MCU';

  @override
  String get telemetry_temperatureLabel => 'Temperatura';

  @override
  String get telemetry_currentLabel => 'Attuale';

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
  String get telemetry_digitalInputLabel => 'Ingresso digitale';

  @override
  String get telemetry_digitalOutputLabel => 'Uscita digitale';

  @override
  String get telemetry_analogInputLabel => 'Ingresso analogico';

  @override
  String get telemetry_analogOutputLabel => 'Uscita analogica';

  @override
  String get telemetry_genericLabel => 'Sensore generico';

  @override
  String get telemetry_luminosityLabel => 'Luminosità';

  @override
  String get telemetry_presenceLabel => 'Presenza';

  @override
  String get telemetry_humidityLabel => 'Umidità';

  @override
  String get telemetry_accelerometerLabel => 'Accelerometro';

  @override
  String get telemetry_pressureLabel => 'Pressione';

  @override
  String get telemetry_altitudeLabel => 'Altitudine';

  @override
  String get telemetry_frequencyLabel => 'Frequenza';

  @override
  String get telemetry_percentageLabel => 'Percentuale';

  @override
  String get telemetry_concentrationLabel => 'Concentrazione';

  @override
  String get telemetry_powerLabel => 'Potenza';

  @override
  String get telemetry_distanceLabel => 'Distanza';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Direzione';

  @override
  String get telemetry_timeLabel => 'Ora';

  @override
  String get telemetry_gyrometerLabel => 'Giroscopio';

  @override
  String get telemetry_colourLabel => 'Colore';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Interruttore';

  @override
  String get telemetry_polylineLabel => 'Polilinea';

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
  String get telemetry_error => 'Impossibile recuperare i dati';

  @override
  String get neighbors_receivedData => 'Dati dei vicini ricevuti';

  @override
  String get neighbors_requestTimedOut => 'Richiesta dei vicini scaduta.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Errore nel caricamento dei vicini: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Vicini dei ripetitori';

  @override
  String get neighbors_noData => 'Nessun dato sui vicini disponibile.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Chiave pubblica sconosciuta $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Sentito: $time fa';
  }

  @override
  String get neighbors_tabList => 'Elenco';

  @override
  String get neighbors_tabMap => 'Mappa';

  @override
  String get neighbors_discoverTooltip => 'Invia richiesta di scoperta';

  @override
  String get neighbors_discoverySent =>
      'Richiesta di scoperta inviata al ripetitore.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Scoperta non riuscita: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Cancella tutti i vicini';

  @override
  String get neighbors_eraseConfirm =>
      'Questo rimuove ogni vicino dal ripetitore. Riappariranno quando verranno ricevuti gli annunci.';

  @override
  String get neighbors_erased => 'Tutti i vicini sono stati cancellati.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Impossibile cancellare i vicini: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$fetched di $total recuperati';
  }

  @override
  String get neighbors_retryRemaining => 'Riprova i rimanenti';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Nessun vicino ha una posizione da mostrare sulla mappa.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '$count vicini senza posizione nascosti.';
  }

  @override
  String get channelPath_title => 'Percorso Pacchetto';

  @override
  String get channelPath_viewMap => 'Visualizza mappa';

  @override
  String get channelPath_otherObservedPaths => 'Altri percorsi osservati';

  @override
  String get channelPath_repeaterHops => 'Salti del ripetitore';

  @override
  String get channelPath_noHopDetails =>
      'I dettagli relativi a questo pacchetto non sono forniti.';

  @override
  String get channelPath_tooLongForRoute =>
      'Questo messaggio era troppo lungo perché la radio potesse comunicarne il percorso.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Caricamento della posizione dei ripetitori dalla mappa online...';

  @override
  String get channelPath_messageDetails => 'Dettagli messaggio';

  @override
  String get channelPath_senderLabel => 'Mittente';

  @override
  String get channelPath_timeLabel => 'Ora';

  @override
  String get channelPath_repeatsLabel => 'Ripetizioni';

  @override
  String channelPath_pathLabel(int index) {
    return 'Percorso $index';
  }

  @override
  String get channelPath_observedLabel => 'Osservato';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Percorso osservato $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Nessun dato di posizione';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Sconosciuto';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Diretto';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 di $total salti';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed di $total salti';
  }

  @override
  String get channelPath_mapTitle => 'Mappa del percorso';

  @override
  String get channelPath_noRepeaterLocations =>
      'Non sono disponibili posizioni dei ripetitori per questo percorso.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Percorso $index (Primario)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Percorso';

  @override
  String get channelPath_observedPathHeader => 'Percorso Osservato';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Non sono disponibili i dettagli del salto per questo pacchetto.';

  @override
  String get channelPath_unknownRepeater => 'Ripetitore sconosciuto';

  @override
  String get community_title => 'Comunità';

  @override
  String get community_create => 'Crea Comunità';

  @override
  String get community_createDesc =>
      'Crea una nuova comunità e condividila tramite codice QR.';

  @override
  String get community_join => 'Unisciti';

  @override
  String get community_joinTitle => 'Unisciti alla Community';

  @override
  String community_joinConfirmation(String name) {
    return 'Vuoi unirti alla community \"$name\"?';
  }

  @override
  String get community_scanQr => 'Scansiona il QR Code della Community';

  @override
  String get community_scanInstructions =>
      'Punta la fotocamera su un codice QR della comunità';

  @override
  String get community_showQr => 'Mostra il codice QR';

  @override
  String get community_publicChannel => 'Comunità Pubblica';

  @override
  String get community_hashtagChannel => 'Hashtag della Comunità';

  @override
  String get community_name => 'Nome della Comunità';

  @override
  String get community_enterName => 'Inserisci il nome della comunità';

  @override
  String community_created(String name) {
    return 'Comunità \"$name\" creata';
  }

  @override
  String community_joined(String name) {
    return 'Unito alla comunità \"$name\"';
  }

  @override
  String get community_qrTitle => 'Condividi Comunità';

  @override
  String community_qrInstructions(String name) {
    return 'Scansiona questo codice QR per unirti a $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'I canali hashtag della community sono accessibili solo ai membri della community';

  @override
  String get community_invalidQrCode => 'Codice QR della community non valido';

  @override
  String get community_alreadyMember => 'Già membro';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Sei già un membro di \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Aggiungi Canale Pubblico della Comunità';

  @override
  String get community_addPublicChannelHint =>
      'Aggiungi automaticamente il canale pubblico per questa community';

  @override
  String get community_noCommunities => 'Nessun gruppo aggiunto finora';

  @override
  String get community_scanOrCreate =>
      'Scansiona un codice QR o crea una community per iniziare.';

  @override
  String get community_manageCommunities => 'Gestisci Comunità';

  @override
  String get community_delete => 'Lascia la Comunità';

  @override
  String community_deleteConfirm(String name) {
    return 'Uscire da \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Questo eliminerà anche $count canale/i e i loro messaggi.';
  }

  @override
  String community_deleted(String name) {
    return 'Hai lasciato la comunità \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Ri genera la chiave segreta';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Regenera la chiave segreta per \"$name\"? Tutti i membri dovranno scansionare il nuovo codice QR per continuare a comunicare.';
  }

  @override
  String get community_regenerate => 'Rigenera';

  @override
  String community_secretRegenerated(String name) {
    return 'Codice segreto rigenerato per \"$name\"';
  }

  @override
  String get community_updateSecret => 'Aggiorna Segreto';

  @override
  String community_secretUpdated(String name) {
    return 'Segreto aggiornato per \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scansiona il nuovo codice QR per aggiornare il segreto di \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Aggiungi Hashtag della Community';

  @override
  String get community_addHashtagChannelDesc =>
      'Aggiungi un canale con hashtag per questa community';

  @override
  String get community_selectCommunity => 'Seleziona Comunità';

  @override
  String get community_regularHashtag => 'Hashtag regolare';

  @override
  String get community_regularHashtagDesc =>
      'Hashtag pubblico (chiunque può unirsi)';

  @override
  String get community_communityHashtag => 'Hashtag della Comunità';

  @override
  String get community_communityHashtagDesc =>
      'Visibile solo ai membri della comunità';

  @override
  String community_forCommunity(String name) {
    return 'Per $name';
  }

  @override
  String get listFilter_tooltip => 'Filtra e ordina';

  @override
  String get listFilter_sortBy => 'Ordina per';

  @override
  String get listFilter_latestMessages => 'Ultimi messaggi';

  @override
  String get listFilter_heardRecently => 'Rilevato di recente';

  @override
  String get listFilter_az => 'A-Z';

  @override
  String get listFilter_filters => 'Filtri';

  @override
  String get listFilter_all => 'Tutti';

  @override
  String get listFilter_favorites => 'Preferiti';

  @override
  String get listFilter_addToFavorites => 'Aggiungi ai preferiti';

  @override
  String get listFilter_removeFromFavorites => 'Rimuovi dai preferiti';

  @override
  String get listFilter_users => 'Utenti';

  @override
  String get listFilter_repeaters => 'Ripetitori';

  @override
  String get listFilter_roomServers => 'Server stanza';

  @override
  String get listFilter_unreadOnly => 'Solo non letti';

  @override
  String get listFilter_newGroup => 'Nuovo gruppo';

  @override
  String get pathTrace_you => 'Tu';

  @override
  String get pathTrace_failed => 'Tracciamento del percorso fallito.';

  @override
  String get pathTrace_notAvailable =>
      'Tracciamento del percorso non disponibile.';

  @override
  String get pathTrace_refreshTooltip => 'Aggiorna tracciamento percorso.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Uno o più salti non hanno una posizione!';

  @override
  String get pathTrace_clearTooltip => 'Cancella percorso';

  @override
  String get losSelectStartEnd =>
      'Seleziona i nodi iniziali e finali per la LOS.';

  @override
  String losRunFailed(String error) {
    return 'Controllo della linea di vista fallito: $error';
  }

  @override
  String get losClearAllPoints => 'Cancella tutti i punti';

  @override
  String get losRunToViewElevationProfile =>
      'Eseguire LOS per visualizzare il profilo altimetrico';

  @override
  String get losMenuTitle => 'Menù LOS';

  @override
  String get losMenuSubtitle =>
      'Tocca i nodi o premi a lungo la mappa per punti personalizzati';

  @override
  String get losShowDisplayNodes => 'Mostra i nodi di visualizzazione';

  @override
  String get losCustomPoints => 'Punti personalizzati';

  @override
  String losCustomPointLabel(int index) {
    return 'Personalizzato $index';
  }

  @override
  String get losPointA => 'Punto A';

  @override
  String get losPointB => 'Punto B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenna A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenna B: $value $unit';
  }

  @override
  String get losRun => 'Esegui LOS';

  @override
  String get losNoElevationData => 'Nessun dato di elevazione';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, libera LOS, distanza minima $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, bloccato da $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: controllo...';

  @override
  String get losStatusNoData => 'LOS: nessun dato';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total libera, $blocked bloccato, $unknown sconosciuto';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Dati di elevazione non disponibili per uno o più campioni.';

  @override
  String get losErrorInvalidInput =>
      'Dati punti/elevazione non validi per il calcolo della LOS.';

  @override
  String get losRenameCustomPoint => 'Rinomina punto personalizzato';

  @override
  String get losPointName => 'Nome del punto';

  @override
  String get losShowPanelTooltip => 'Mostra il pannello LOS';

  @override
  String get losHidePanelTooltip => 'Nascondi il pannello LOS';

  @override
  String get losElevationAttribution =>
      'Dati di elevazione: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Orizzonte radio';

  @override
  String get losLegendLosBeam => 'Linea di vista';

  @override
  String get losLegendTerrain => 'Terreno';

  @override
  String get losBlockedSpotsTitle => 'Posti occupati';

  @override
  String get losBlockedSpotsHint =>
      'Tocca un punto bloccato sulla mappa per evidenziarlo.';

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
  String get losSelectedObstructionTitle => 'Ostacolo selezionato';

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
  String get losFrequencyLabel => 'Frequenza';

  @override
  String get losFrequencyInfoTooltip => 'Visualizza i dettagli del calcolo';

  @override
  String get losFrequencyDialogTitle => 'Calcolo dell’orizzonte radio';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Partendo da k=$baselineK a $baselineFreq MHz, il calcolo regola il fattore k per l\'attuale banda $frequencyMHz MHz, che definisce il limite curvo dell\'orizzonte radio.';
  }

  @override
  String get contacts_pathTrace => 'Traccia Percorso';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Traccia percorso al ripetitore';

  @override
  String get contacts_repeaterPing => 'Ripetitore ping';

  @override
  String get contacts_roomPathTrace =>
      'Traccia del percorso al server della stanza';

  @override
  String get contacts_roomPing => 'Ping al server della stanza';

  @override
  String get contacts_chatTraceRoute => 'Traccia percorso path';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Traccia percorso verso $name';
  }

  @override
  String get contacts_clipboardEmpty => 'La clipboard è vuota.';

  @override
  String get contacts_clipboardReadFailed =>
      'Impossibile leggere la clipboard. Consenti l\'accesso alla clipboard nel browser e riprova.';

  @override
  String get contacts_invalidAdvertFormat => 'Dati di contatto non validi';

  @override
  String get contacts_contactImported => 'Il contatto è stato importato.';

  @override
  String get contacts_contactImportFailed =>
      'Contatto non importato con successo.';

  @override
  String get discoveredContacts_export => 'Esporta contatti scoperti';

  @override
  String get discoveredContacts_import => 'Importa contatti scoperti';

  @override
  String discoveredContacts_exported(String path) {
    return 'Contatti scoperti esportati in $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Esportazione dei contatti scoperti non riuscita: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Importati $count contatti scoperti.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Nessun contatto trovato nel file di importazione.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Importati $imported contatti scoperti. Saltati $skipped già noti e $invalid voci illeggibili.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Il file non è un\'esportazione di contatti scoperti.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Il file di importazione è troppo grande (massimo $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Importazione dei contatti scoperti non riuscita: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Annuncio Zero Hop';

  @override
  String get contacts_floodAdvert => 'Annuncio Flood';

  @override
  String get contacts_copyAdvertToClipboard => 'Copia Annuncio negli Appunti';

  @override
  String get contacts_addContactFromClipboard =>
      'Aggiungere contatto dalla clipboard';

  @override
  String get contacts_scanQrCode => 'Scansiona codice QR';

  @override
  String get contacts_scanQrInstructions =>
      'Inquadra un codice QR di un contatto MeshCore';

  @override
  String get contacts_qrFromGallery => 'Scansiona QR dalla galleria';

  @override
  String get contacts_noQrCodeFound =>
      'Nessun codice QR trovato nell\'immagine selezionata.';

  @override
  String get contacts_qrGalleryFailed => 'Impossibile aprire la galleria.';

  @override
  String get contacts_ShareContact => 'Copia contatto negli Appunti';

  @override
  String get contacts_ShareContactZeroHop =>
      'Condividi contatto tramite annuncio';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Inviato contatto tramite annuncio.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Invio del contatto non riuscito.';

  @override
  String get contacts_contactAdvertCopied => 'Annuncio copiato negli Appunti.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Copia dell\'annuncio nella Clipboard non riuscita.';

  @override
  String get notification_activityTitle => 'Attività MeshCore';

  @override
  String get notification_lowBatteryTitle => 'Batteria scarica';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'La batteria di $deviceName è al $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messaggi',
      one: 'messaggio',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messaggi del canale',
      one: 'messaggio del canale',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nuovi nodi',
      one: 'nuovo nodo',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nuovo $contactType scoperto';
  }

  @override
  String get notification_receivedNewMessage => 'Nuovo messaggio ricevuto';

  @override
  String get notification_sharedLocation => 'Ha condiviso una posizione';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Ha condiviso una posizione: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Ha reagito $emoji';
  }

  @override
  String get notification_sentGif => 'Ha inviato una GIF';

  @override
  String get notification_sentImage => 'Ha inviato un\'immagine';

  @override
  String get notification_actionReply => 'Rispondi';

  @override
  String get notification_actionMarkRead => 'Segna come letto';

  @override
  String get notification_actionMuteChannel => 'Disattiva l\'audio del canale';

  @override
  String get notification_replyHint => 'Messaggio';

  @override
  String get notification_you => 'Tu';

  @override
  String get notification_replyFailedTitle => 'Risposta non inviata';

  @override
  String get notification_replyNotConnected =>
      'Non connesso a una radio. Riconnettiti in MeshCore Open e invia di nuovo la risposta.';

  @override
  String get notification_replyTooLong =>
      'La tua risposta è troppo lunga per essere inviata da una notifica. Inviala da MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Questa conversazione non è più sulla radio connessa.';

  @override
  String get notification_replySendFailed =>
      'La tua risposta potrebbe non essere stata inviata. Controlla in MeshCore Open e riprova.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open non è in esecuzione. Aprila e invia di nuovo la risposta.';

  @override
  String get export_messagesTitle => 'Messaggi';

  @override
  String get export_messagesDescription =>
      'Messaggi nei segnalibri, salvati come file Markdown.';

  @override
  String get export_locationsTitle => 'Posizioni dei contatti';

  @override
  String get export_locationsDescription =>
      'Contatti con posizione nota, salvati come file GPX per le app di mappe.';

  @override
  String get settings_exportBookmarks => 'Segnalibri';

  @override
  String get settings_exportBookmarksSuccess => 'Segnalibri esportati.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Nessun segnalibro da esportare.';

  @override
  String get settings_gpxExportRepeaters => 'Ripetitori e stanze';

  @override
  String get settings_gpxExportContacts => 'Utenti / Companion';

  @override
  String get settings_gpxExportAll => 'Tutti i contatti';

  @override
  String get settings_gpxExportSuccess =>
      'Esportazione del file GPX completata con successo.';

  @override
  String get settings_gpxExportNoContacts => 'Nessun contatto da esportare.';

  @override
  String get settings_gpxExportError =>
      'Si è verificato un errore durante l\'esportazione.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Posizioni del server ripetitore e della stanza';

  @override
  String get settings_gpxExportChat => 'Posizioni dei compagni';

  @override
  String get settings_gpxExportAllContacts => 'Tutte le posizioni dei contatti';

  @override
  String get settings_gpxExportShareText =>
      'Dati mappa esportati da meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open esportazione dati mappa GPX';

  @override
  String get snrIndicator_lastSeen => 'Ultimo accesso';

  @override
  String get snrIndicator_unknownRepeater => 'Ripetitore sconosciuto';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Questo ripetitore non è ancora nei tuoi contatti. Nome, posizione e opzioni compariranno quando la radio riceverà il suo annuncio.';

  @override
  String get contactsSettings_title => 'Impostazioni dei contatti';

  @override
  String get contactsSettings_autoAddTitle =>
      'Aggiunta automatica dei contatti';

  @override
  String get contactsSettings_autoAddDescription =>
      'Aggiunge ai contatti della radio i nuovi nodi ascoltati di questi tipi. Gli altri si possono aggiungere più tardi da Contatti scoperti.';

  @override
  String get contactsSettings_otherTitle => 'Limiti degli elenchi contatti';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Utenti';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Ripetitori';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Server stanza';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Sensori';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Sovrascrivi il più vecchio';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Quando l\'elenco dei contatti della radio è pieno, sostituisce il contatto più vecchio non tra i preferiti.';

  @override
  String get contactsSettings_hopLimit => 'Limite di salti';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (solo diretto)',
      zero: 'Nessun limite',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'La radio aggiunge automaticamente solo i contatti con meno salti di questo valore. In Contatti scoperti vengono comunque salvati tutti.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Limita i contatti scoperti';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'L\'app limita l\'elenco \"Contatti scoperti\" a $limit voci. Al raggiungimento del limite, i contatti più vecchi vengono rimossi. Disattiva per rimuovere il limite.';
  }

  @override
  String get discoveredContacts_Title => 'Contatti scoperti';

  @override
  String get discoveredContacts_noMatching => 'Nessun contatto corrispondente';

  @override
  String get discoveredContacts_searchHint => 'Cerca contatti scoperti';

  @override
  String get discoveredContacts_contactAdded => 'Contatto aggiunto';

  @override
  String get discoveredContacts_addContact => 'Aggiungi contatto';

  @override
  String get discoveredContacts_copyContact => 'Copia contatto negli appunti';

  @override
  String get discoveredContacts_deleteContact => 'Elimina Contatto';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Eliminare tutti i contatti scoperti';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Sei sicuro di voler eliminare tutti i contatti scoperti?';

  @override
  String get discoveredContacts_scan => 'Cerca nodi vicini';

  @override
  String get discoveredContacts_scanTitle => 'Nodi vicini';

  @override
  String get discoveredContacts_scanExplanation =>
      'Chiede ai nodi nel raggio radio diretto di identificarsi. Ripetitori e sensori rispondono. I room server e i companion di solito no.';

  @override
  String get discoveredContacts_scanning => 'Ricerca in corso…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodi trovati',
      one: '1 nodo trovato',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Nessun nodo ha risposto. I ripetitori limitano la frequenza delle risposte, riprova tra un minuto.';

  @override
  String get discoveredContacts_scanAgain => 'Cerca di nuovo';

  @override
  String get discoveredContacts_scanFailed =>
      'Impossibile inviare la richiesta di ricerca.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Segnale $snr dB · ci hanno sentito a $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Già nei contatti';

  @override
  String get discoveredContacts_scanNameLater =>
      'Il nome appare dopo il prossimo annuncio';

  @override
  String get chat_sendCooldown =>
      'Si prega di attendere un momento prima di inviare nuovamente.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Vai al messaggio più vecchio non letto';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Quando si apre una chat con messaggi non letti, scorrete verso l\'alto fino al primo messaggio non letto, invece che al più recente.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Recupera automaticamente le impostazioni del ripetitore';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Richiede ogni impostazione all\'apertura delle impostazioni di un ripetitore. Ognuna è una richiesta separata via LoRa, quindi è lento e usa tempo di trasmissione. Se disattivato, tocca Aggiorna tutto o aggiorna le singole sezioni.';

  @override
  String get appSettings_languageHu => 'Ungherese';

  @override
  String get appSettings_languageJa => 'Giapponese';

  @override
  String get appSettings_languageKo => 'Coreano';

  @override
  String get radioStats_tooltip => 'Statistiche per radio e reti';

  @override
  String get radioStats_screenTitle => 'Statistiche radio';

  @override
  String get radioStats_sectionSignal => 'Segnale';

  @override
  String get radioStats_sectionAirtime => 'Tempo di trasmissione';

  @override
  String get radioStats_firmwareTooOld =>
      'Le statistiche radio richiedono il firmware versione 1.11 o successiva.';

  @override
  String get radioStats_waiting => 'In attesa dei dati…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Livello di rumore: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Recupero delle statistiche radio…';

  @override
  String get radioStats_settingsTile => 'Statistiche radio';

  @override
  String get translation_title => 'Traduzione';

  @override
  String get imageMessages_enableTitle => 'Attiva i messaggi immagine';

  @override
  String get imageMessages_enableSubtitle =>
      'Invia immagini tramite la mesh. Richiede di scaricare una sola volta un modello di immagine.';

  @override
  String get imageMessages_modelSectionTitle => 'Modello di immagine';

  @override
  String get imageMessages_downloadModel => 'Scarica';

  @override
  String get imageMessages_cancelDownload => 'Annulla';

  @override
  String get imageMessages_removeModel => 'Rimuovi il modello';

  @override
  String get imageMessages_modelReady => 'Pronto';

  @override
  String get imageMessages_modelNotPublished =>
      'Non ancora pubblicato — questa versione non può scaricarlo.';

  @override
  String get imageMessages_downloadFailed =>
      'Impossibile scaricare il modello di immagine.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Elabora automaticamente le immagini';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Ricostruisci ogni immagine appena arriva. Usa circa 2 GB di memoria per un secondo ogni volta; lascia disattivato per ricostruirla invece con un tocco.';

  @override
  String get translation_enableTitle => 'Abilitare la traduzione';

  @override
  String get translation_enableSubtitle =>
      'Tradurre i messaggi in arrivo e consentire la traduzione preventiva prima dell\'invio.';

  @override
  String get translation_composerTitle => 'Tradurre prima di inviare';

  @override
  String get translation_composerSubtitle =>
      'Controlla lo stato predefinito dell\'icona di traduzione del compositore.';

  @override
  String get translation_autoIncomingTitle =>
      'Traduci automaticamente i messaggi';

  @override
  String get translation_autoIncomingSubtitle =>
      'Traduce automaticamente i messaggi per le notifiche e per le chat o i canali.';

  @override
  String get translation_translateMessage => 'Traduci messaggio';

  @override
  String get translation_targetLanguage => 'Lingua di destinazione';

  @override
  String get translation_useAppLanguage => 'Utilizza la lingua dell\'app';

  @override
  String get translation_downloadedModelLabel => 'Modello scaricato';

  @override
  String get translation_presetModelLabel =>
      'Modello predefinito di Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL del modello manuale';

  @override
  String get translation_downloadModel => 'Scarica il modello';

  @override
  String get translation_downloading => 'Inizio download...';

  @override
  String get translation_working => 'Lavoro...';

  @override
  String get translation_stop => 'Smetta';

  @override
  String get translation_mergingChunks =>
      'Unione dei frammenti scaricati in un unico file...';

  @override
  String get translation_downloadedModels => 'Modelli scaricati';

  @override
  String get translation_deleteModel => 'Elimina modello';

  @override
  String get translation_modelDownloaded => 'Modello di traduzione scaricato.';

  @override
  String get translation_downloadStopped => 'Il download è stato interrotto.';

  @override
  String translation_downloadFailed(String error) {
    return 'Download fallito: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Inserite innanzitutto l\'URL del modello.';

  @override
  String get scanner_linuxPairingShowPin => 'Mostra PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Nascondi il PIN';

  @override
  String get scanner_linuxPairingPinTitle =>
      'PIN per l\'accoppiamento Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Inserire il codice PIN per $deviceName (lasciare vuoto se non presente).';
  }

  @override
  String get translation_messageTranslation => 'Traduzione del messaggio';

  @override
  String get translation_translateBeforeSending => 'Tradurre prima di inviare';

  @override
  String get translation_composerEnabledHint =>
      'I messaggi verranno tradotti prima di essere inviati.';

  @override
  String get translation_composerDisabledHint =>
      'Invia messaggi utilizzando la lingua originale, scritta.';

  @override
  String translation_translateTo(String language) {
    return 'Tradurre in $language';
  }

  @override
  String get translation_translationOptions => 'Opzioni di traduzione';

  @override
  String get translation_systemLanguage => 'Lingua del sistema';

  @override
  String get background_serviceTitle => 'MeshCore in esecuzione';

  @override
  String get background_serviceText => 'La radio resta connessa';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name eliminato';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Eliminazione non riuscita: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Impossibile aggiornare il canale: $error';
  }

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Ripetitore';

  @override
  String get contact_typeRoom => 'Stanza';

  @override
  String get contact_typeSensor => 'Sensore';

  @override
  String get contact_typeUnknown => 'Sconosciuto';

  @override
  String get map_zoomIn => 'Ingrandisci';

  @override
  String get map_zoomOut => 'Riduci la visualizzazione';

  @override
  String get map_centerMap => 'Centra mappa';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'Il GPS conferma';

  @override
  String get pathTrace_legendInferred => 'Posizione dedotta';

  @override
  String get pathMap_viewSingle => 'Singola';

  @override
  String get pathMap_viewCombined => 'Combinata';

  @override
  String get pathMap_play => 'Riproduci';

  @override
  String get pathMap_pause => 'Pausa';

  @override
  String get pathMap_replay => 'Ripeti';

  @override
  String get pathMap_stepBack => 'Salto precedente';

  @override
  String get pathMap_stepForward => 'Salto successivo';

  @override
  String get pathMap_animationOn => 'Mostra l\'animazione del pacchetto';

  @override
  String get pathMap_animationOff => 'Nascondi l\'animazione del pacchetto';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Salto $current di $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Percorsi osservati: $count';
  }

  @override
  String get pathMap_primary => 'Primario';

  @override
  String pathMap_alternate(int index) {
    return 'Alternativo $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count salti',
      one: '1 salto',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Segmento condiviso';

  @override
  String get pathMap_legendEstimated => 'Segmento stimato';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Utilizzato da $count percorsi';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count salti non hanno una posizione specifica — il percorso mostrato è parziale',
      one:
          '1 salto non ha una posizione specifica — il percorso mostrato è parziale',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Mostra tutti';

  @override
  String get pathMap_hidePath => 'Nascondi percorso';

  @override
  String get pathMap_showPath => 'Mostra percorso';

  @override
  String get pathMap_collapsePanel => 'Comprimi pannello';

  @override
  String get pathMap_expandPanel => 'Espandi pannello';

  @override
  String get pathMap_expandHopList => 'Espandi elenco dei salti';

  @override
  String get pathMap_showMap => 'Mostra mappa';

  @override
  String get pathMap_noLocation => 'Nessuna posizione';

  @override
  String get pathMap_followPacket => 'Blocca la vista sul pacchetto';

  @override
  String get pathMap_unfollowPacket => 'Sblocca la vista dal pacchetto';

  @override
  String get imageSend_title => 'Invia immagine';

  @override
  String get imageSend_cropNote =>
      'Ridimensionato a 512 × 512 · rapporto d\'aspetto non conservato';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Compresso a circa $bytes byte. Il modello del destinatario lo ricostruisce, quindi i dettagli saranno diversi.';
  }

  @override
  String get imageSend_viewOriginal => 'Originale';

  @override
  String get imageSend_viewReconstruction => 'Cosa vedono i destinatari';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Questo dispositivo non può mostrare un\'anteprima della ricostruzione.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ripetuto $count volte',
      one: 'ripetuto una volta',
      zero: 'nessun ripetitore sentito',
    );
    return 'Pacchetto $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ripetuto $count volte',
      one: 'ripetuto una volta',
      zero: 'nessun ripetitore sentito',
    );
    return 'Pacchetto di recupero: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Preparazione anteprima…';

  @override
  String get imageSend_tryAnother => 'Prova un\'altra versione';

  @override
  String get imageSend_versionsHint =>
      'Ogni versione è ricostruita in modo leggermente diverso. Scegli quella che somiglia di più alla tua foto.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Versione $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pacchetti',
      one: '1 pacchetto',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Il modello di immagine non è ancora stato scaricato. Scaricalo nelle Impostazioni per inviare immagini.';

  @override
  String get imageSend_originalSize => 'Originale';

  @override
  String get imageSend_onAirSize => 'Trasmesso';

  @override
  String get imageSend_quality => 'Qualità';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Alta';

  @override
  String get imageSend_packetsLabel => 'Pacchetti';

  @override
  String get imageSend_airtimeLabel => 'Tempo di trasmissione';

  @override
  String get imageSend_sizeLabel => 'Carico utile';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pacchetti',
      one: 'pacchetto',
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
  String get imageSend_radioUnknownTitle => 'Impostazioni radio sconosciute';

  @override
  String get imageSend_radioUnknownBody =>
      'Collegati a un dispositivo per calcolare il tempo di trasmissione.';

  @override
  String get imageSend_longSendTitle => 'Trasmissione lunga';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Questo occuperà il canale per circa $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Instradamento flood: ogni ripetitore nel raggio ritrasmette ogni pacchetto, quindi il canale rimane occupato più a lungo di così.';

  @override
  String get imageSend_parityTitle => 'Aggiungi pacchetto di recupero';

  @override
  String get imageSend_paritySubtitle =>
      'Un pacchetto in più. I messaggi di gruppo non vengono confermati, quindi questo permette al destinatario di ricostruire l\'immagine se si perde un singolo pacchetto.';

  @override
  String get imageSend_send => 'Invia';

  @override
  String get imageSend_cancel => 'Annulla';

  @override
  String get imageSend_encodeFailed =>
      'Questa immagine non può essere codificata.';

  @override
  String get imageSend_codecDownloading =>
      'Il download del modello di immagine è ancora in corso.';

  @override
  String get imageSend_codecUnavailable =>
      'L\'invio di immagini non è disponibile su questo dispositivo.';

  @override
  String get imageSend_codecDisabled =>
      'I messaggi immagine sono disattivati nelle impostazioni.';

  @override
  String get imageSend_deviceUnsupported =>
      'Questa radio non può inviare pacchetti di immagini. Collega un dispositivo con firmware companion versione 13 o successiva.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Le immagini viaggiano come dati di gruppo, quindi possono essere inviate solo a un canale — non tramite messaggio diretto.';

  @override
  String get imageSend_tooLarge =>
      'Quella immagine è stata codificata in un numero di pacchetti superiore a quello consentito dal formato mesh.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pacchetti',
      one: 'pacchetto',
    );
    return 'Immagine inviata in $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'L\'immagine non può essere inviata: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Invio immagine — pacchetto $sent di $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nodo $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received di $total pacchetti';
  }

  @override
  String get receivedImage_queued => 'In attesa di decodifica';

  @override
  String get receivedImage_tapToDecode => 'Tocca per decodificare';

  @override
  String get receivedImage_decoding => 'Ricostruzione… circa 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Immagine incompleta — $received su $total pacchetti ricevuti';
  }

  @override
  String get receivedImage_corrupt => 'Impossibile ricostruire l\'immagine';

  @override
  String get receivedImage_decoderMissing =>
      'Immagine ricevuta — la decodifica delle immagini è disattivata';

  @override
  String get receivedImage_evicted => 'Immagine non più memorizzata';

  @override
  String get receivedImage_retry => 'Riprova';

  @override
  String get receivedImage_decodeAgain => 'Decodifica di nuovo';

  @override
  String get receivedImage_openSettings => 'Configura';

  @override
  String get receivedImage_tapToProcess => 'Tocca per elaborare';

  @override
  String get receivedImage_save => 'Salva immagine';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Ricostruita dall\'IA a partire da $bytes byte; i dettagli fini sono generati, non trasmessi.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Ricostruita dall\'IA';

  @override
  String get receivedImage_packetInfo => 'Informazioni sul pacchetto';

  @override
  String get receivedImage_parityRecovered =>
      'Un pacchetto è stato ricostruito dal pacchetto di recupero.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Ricostruita in $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Impossibile salvare l\'immagine';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'pacchetti',
      one: 'pacchetto',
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
    return 'Oltre 158 byte: inviato al massimo $count volte';
  }

  @override
  String get reviewMode_dialogTitle => 'Entrare nella modalità revisione?';

  @override
  String get reviewMode_dialogBody =>
      'La modalità revisione si connette a una radio simulata con contatti, canali e messaggi di esempio. Non serve una radio reale.';

  @override
  String get reviewMode_confirm => 'Entra';

  @override
  String get reviewMode_cancel => 'Annulla';

  @override
  String get reviewMode_banner => 'Modalità revisione — dati simulati';

  @override
  String get reviewMode_sendTest => 'Invia messaggio di prova';

  @override
  String get reviewMode_testSent => 'A breve arriverà un messaggio di prova.';

  @override
  String get reviewMode_exit => 'Esci';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Impossibile avviare la modalità revisione: $error';
  }

  @override
  String get channels_waitForSync =>
      'I canali sono ancora in caricamento dalla radio. Riprova quando la sincronizzazione è terminata.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'Il nome è troppo lungo (max $maxBytes byte).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: inserisci un valore';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Numero massimo di salti in flood per gli advert';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Numero massimo di salti che un advert diffuso in flood può percorrere (0-64, predefinito 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Numero massimo di salti in flood senza regione';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Numero massimo di salti per i flood senza ambito regionale (0-64, predefinito 64). Un valore basso come 3 mantiene locale il traffico senza regione.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Come il massimo in flood';

  @override
  String get repeater_rxDelay => 'Ritardo di ricezione';

  @override
  String get repeater_rxDelayHelper =>
      'Trattiene i pacchetti flood ricevuti con segnale debole prima di inoltrarli, così i percorsi con segnale forte passano per primi e vengono inviati meno duplicati (0-20, 0 lo disattiva).';

  @override
  String get repeater_cad => 'Rilevamento dell\'attività del canale';

  @override
  String get repeater_cadHelper =>
      'Ascolta l\'attività prima di trasmettere e attende finché il canale è occupato. Funziona insieme alla soglia di interferenza.';

  @override
  String get repeater_adcMultiplier =>
      'Calibrazione della tensione della batteria';

  @override
  String get repeater_adcMultiplierHelper =>
      'Moltiplicatore della lettura della tensione della batteria (0-10). 0 usa il valore predefinito della scheda.';

  @override
  String get repeater_boardSupportNote =>
      'Non tutte le schede lo supportano. Le schede non supportate rifiutano la modifica.';

  @override
  String get repeater_extraSf => 'Fattori di diffusione (SF) aggiuntivi';

  @override
  String get repeater_extraSfHelper =>
      'Fino a 3 fattori di diffusione (SF) in più su cui ascoltare contemporaneamente, separati da virgole (ad esempio 9,10). Lascia vuoto per disattivare.';

  @override
  String get repeater_lr2021Only =>
      'Solo per repeater con radio LR2021. Gli altri repeater non hanno questa impostazione e la rifiutano.';

  @override
  String get losMapDetailTooltip => 'Dettaglio mappa';

  @override
  String get losUnitsTooltip => 'Unità';

  @override
  String get losDistance => 'Distanza';

  @override
  String get losClearance => 'Margine libero';

  @override
  String get losBlockedBy => 'Bloccato da';

  @override
  String get losObstruction => 'Ostacolo';

  @override
  String losDistanceFromA(String distance) {
    return '$distance da A';
  }

  @override
  String get losWorstBadge => 'PEGGIORE';

  @override
  String losBlockedAmount(String amount) {
    return 'Bloccato $amount';
  }

  @override
  String get losFromA => 'Da A';

  @override
  String get losFromB => 'Da B';

  @override
  String get losElevation => 'Elevazione';

  @override
  String get losCenterOnMap => 'Centra sulla mappa';

  @override
  String get losStatusClear => 'Libero';

  @override
  String get losStatusMarginal => 'Al limite';

  @override
  String get losStatusBlocked => 'Bloccato';

  @override
  String get losStatusCheckingShort => 'Controllo';

  @override
  String get losStatusNoResult => 'Nessun risultato';

  @override
  String get losSelectedPill => 'Selezionato';

  @override
  String get gif_tapToLoad => 'Tocca per caricare la GIF';

  @override
  String get gif_loadFailedRetry =>
      'Impossibile caricare la GIF\nTocca per riprovare';

  @override
  String get qr_cameraPermissionDenied =>
      'Permesso della fotocamera negato.\nAbilita l\'accesso alla fotocamera nelle impostazioni.';

  @override
  String get qr_cameraUnsupported =>
      'Fotocamera non supportata su questo dispositivo.';

  @override
  String get qr_cameraUnavailableTitle => 'Fotocamera non disponibile';

  @override
  String get qr_cameraUnavailableDesktop =>
      'L\'app non può usare la fotocamera su Windows e Linux. Scansiona invece un codice QR da un\'immagine.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Avvio della fotocamera non riuscito.\n$details';
  }

  @override
  String get qr_flash => 'Flash';

  @override
  String get qr_switchCamera => 'Cambia fotocamera';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Impossibile scaricare il modello di immagine: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Nascondi: resta nascosto finché non lasci la mappa.';

  @override
  String get map_markerRemoveHint =>
      'Rimuovi: resta nascosto finché non lo ripristini dal menu dei filtri.';

  @override
  String get map_markerRemoved => 'Segnaposto rimosso';

  @override
  String get map_restoreRemovedMarkers => 'Ripristina segnaposti rimossi';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count rimossi';
  }

  @override
  String map_markersRestored(int count) {
    return '$count segnaposti ripristinati';
  }

  @override
  String get map_setLocationConfirmTitle => 'Impostare come tua posizione?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Il tuo nodo annuncerà questa posizione:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Imposta posizione';

  @override
  String get map_locationSetSuccess => 'Posizione del nodo aggiornata';

  @override
  String get map_locationSetFailed =>
      'Il dispositivo non ha confermato la nuova posizione. Riprova.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count segnaposti qui';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count segnaposti condivisi. Tocca per elencarli.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Tu e $count segnaposti';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Segnaposto condiviso: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Aggiorna posizione';

  @override
  String get map_locationUpdated => 'Posizione aggiornata';

  @override
  String map_locationNotShared(String name) {
    return '$name ha risposto senza posizione';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Nessuna risposta da $name';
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
    return 'Download annullato. $count tile salvate nella cache.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Area troppo grande';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Quest\'area richiede $count tile, più del limite di $max. Scegli un\'area più piccola o riduci lo zoom massimo.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Questo cancella tutti i messaggi di questa conversazione da questo dispositivo. Non può essere annullato.';

  @override
  String get channels_clearChatConfirm =>
      'Questo cancella tutti i messaggi di questo canale da questo dispositivo, comprese le immagini ricevute. Non può essere annullato.';

  @override
  String get channels_timeNow => 'ora';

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
    return '$days g';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Sconosciuto';

  @override
  String get pathMap_noSelfGpsFix => 'Il nodo locale non ha un fix GPS';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Impossibile inviare il tracciamento del percorso: $error';
  }

  @override
  String get losErrorNoInternet =>
      'I dati di altitudine richiedono una connessione a Internet';

  @override
  String get losResultStale =>
      'Non aggiornato: l\'altezza dell\'antenna è cambiata';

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
  String get telemetry_loading => 'Caricamento della telemetria…';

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
      'Non connesso a una radio. Connettiti e riprova.';

  @override
  String get settings_requiresConnection => 'Connettiti a una radio per usarlo';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Potenza TX non valida ($min - $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved =>
      'Impostazioni del contatto salvate';

  @override
  String get settings_locationClearHelper =>
      'Lascia vuoti entrambi i campi per rimuovere la tua posizione.';

  @override
  String get settings_locationCleared => 'Posizione rimossa';

  @override
  String get settings_regionFetchDiscovering => 'Ricerca di ripetitori vicini…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Interrogazione del ripetitore $current di $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Nessun ripetitore noto per ora. Aggiungi un ripetitore come contatto o attendi che ne annunci uno, poi riprova.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Nessun ripetitore vicino ha risposto. Avvicinati a un ripetitore e riprova.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Instradamento';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Reimposta le impostazioni di instradamento sui valori predefiniti';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Ripristina le impostazioni di instradamento di questa sezione ai valori predefiniti';

  @override
  String get appSettings_routingResetToDefault =>
      'Impostazioni di instradamento reimpostate sui valori predefiniti';

  @override
  String get appSettings_imageMessagesSection => 'Messaggi immagine';

  @override
  String get appSettings_showApiKey => 'Mostra chiave API';

  @override
  String get appSettings_hideApiKey => 'Nascondi chiave API';

  @override
  String get translation_defaultModelName => 'Modello';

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
  String get repeater_radioDisconnected => 'Radio disconnessa';

  @override
  String get repeater_radioDisconnectedHint =>
      'Riconnettiti alla radio per inviare comandi, aggiornare o salvare le modifiche.';

  @override
  String get repeater_cliSend => 'Invia comando';

  @override
  String get repeater_cliCopyTranscript => 'Copia trascrizione';

  @override
  String get repeater_cliShareTranscript => 'Condividi trascrizione';

  @override
  String get repeater_cliTranscriptCopied => 'Trascrizione copiata';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Cancellare la cronologia dei comandi? Non può essere annullato.';

  @override
  String get repeater_cliSearchCommands => 'Cerca comandi';

  @override
  String get repeater_cliNoMatchingCommands => 'Nessun comando corrispondente';

  @override
  String get debugLog_clearConfirm =>
      'Cancellare tutte le voci del registro? Non può essere annullato.';

  @override
  String get repeater_unsavedChangesTitle => 'Modifiche non salvate';

  @override
  String get repeater_unsavedChangesMessage =>
      'Hai modifiche non salvate sul ripetitore.';

  @override
  String get repeater_discardChanges => 'Scarta';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: comando inviato. Il ripetitore non risponde a questo comando.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value non è valido';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'La chiave privata deve essere di esattamente $length caratteri esadecimali';
  }

  @override
  String get contacts_advertFailed => 'Impossibile inviare l\'annuncio';

  @override
  String get contacts_manageGroups => 'Gestisci gruppi';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Prefisso chiave $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Connesso a';

  @override
  String get usbChooseSerialPort => 'Scegli porta seriale';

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
    return '$days g $hours h';
  }

  @override
  String get networkMap_settingsSection => 'Mappa della rete';

  @override
  String get networkMap_uploadTitle => 'Condividi ciò che sente la mia radio';

  @override
  String get networkMap_uploadExplanation =>
      'Quando è attivo e la tua radio è connessa, l\'app invia un breve riepilogo dei pacchetti sentiti dalla tua radio alla mappa della rete di MeshCore Open, così tutti possono vedere quali ripetitori esistono e come sono collegati. Invia tipo, percorso, hop, intensità del segnale e dimensione di ogni pacchetto, oltre a nomi e posizioni approssimative dei ripetitori ricavati dai loro advert. Non invia mai il testo dei messaggi, chi parla con chi, i nomi dei canali, i tuoi contatti né la tua posizione esatta: le posizioni sono arrotondate a circa 2 km e la tua app riceve ogni giorno un nuovo ID casuale.';

  @override
  String get networkMap_whatWeCollect => 'Cosa raccogliamo';

  @override
  String get networkMap_promptTitle =>
      'Vuoi aiutare a costruire la mappa della rete?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open può condividere ciò che sente la tua radio con la mappa pubblica della rete su map.meshcoreopen.org, così tutti possono vedere quali ripetitori esistono e come sono collegati.\n\nNon invia mai il testo dei messaggi, chi parla con chi, i nomi dei canali, i tuoi contatti né la tua posizione esatta. Le posizioni sono arrotondate a circa 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Puoi cambiarlo in qualsiasi momento in Impostazioni → Impostazioni App → Mappa della rete.';

  @override
  String get networkMap_promptAccept => 'Condividi';

  @override
  String get networkMap_promptDecline => 'No, grazie';

  @override
  String get networkMap_statusOff => 'Disattivato. Non viene inviato nulla.';

  @override
  String get networkMap_statusWaiting =>
      'Attivo. In attesa della connessione con la radio.';

  @override
  String get networkMap_statusNothingSent => 'Attivo. Ancora nulla inviato.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Ultimo invio $time. $count pacchetti oggi.';
  }

  @override
  String get networkMap_sourceLocal => 'Locale';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Entrambi';

  @override
  String get networkMap_sourceLocalHint => 'Nodi sentiti dalla tua radio';

  @override
  String get networkMap_sourceOnlineHint =>
      'Ripetitori dalla mappa di rete online';

  @override
  String get networkMap_sourceBothHint =>
      'I nodi della tua radio più la mappa di rete online';

  @override
  String get networkMap_zoomInHint =>
      'Ingrandisci per vedere la mappa della rete online';

  @override
  String get networkMap_loadFailed =>
      'Impossibile caricare la mappa della rete online';

  @override
  String get networkMap_inYourContacts => 'Nei tuoi contatti';

  @override
  String get networkMap_status => 'Stato';

  @override
  String get networkMap_statusActive => 'Attivo nell\'ultima ora';

  @override
  String get networkMap_statusRecent => 'Sentito nell\'ultimo giorno';

  @override
  String get networkMap_statusStale => 'Non sentito di recente';

  @override
  String get networkMap_confirmed => 'Confermato';

  @override
  String get networkMap_singleSource => 'Fonte singola, non ancora confermato';

  @override
  String get networkMap_reports => 'Segnalazioni';

  @override
  String get networkMap_locationEstimated =>
      'Posizione approssimativa, stimata in base a chi l\'ha sentito';

  @override
  String get networkMap_locationAdvertised =>
      'Posizione approssimativa, dal suo advert';

  @override
  String get networkMap_heardByRadio => 'Sentito dalla tua radio';

  @override
  String get networkMap_inYourArea => 'Nella tua zona';

  @override
  String get networkMap_farAway =>
      'Troppo lontano. La gestione non lo raggiungerà.';

  @override
  String get networkMap_addToContacts => 'Aggiungi ai contatti';

  @override
  String get networkMap_manage => 'Gestisci';

  @override
  String get networkMap_addedToContacts => 'Aggiunto ai contatti';

  @override
  String get networkMap_addFailed => 'Impossibile aggiungere ai contatti';

  @override
  String get networkMap_unnamed => 'Ripetitore senza nome';

  @override
  String get holidayGreeting_halloween =>
      'Buon Halloween|Felice Halloween|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Buon Ringraziamento|Buon Thanksgiving|Felice Ringraziamento|Felice Thanksgiving|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Buon Natale|Buone Feste|Felice Natale|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Felice Anno Nuovo|Buon Anno Nuovo|Buon Capodanno|Buon Anno|Felice Anno|Felice Capodanno|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Carica messaggi meno recenti';

  @override
  String get messageFilter_title => 'Filtro messaggi';

  @override
  String get messageFilter_settingsSubtitle =>
      'Nascondi spam e messaggi ripetuti';

  @override
  String get messageFilter_enabled => 'Filtra i messaggi';

  @override
  String get messageFilter_filteringSection => 'Filtraggio';

  @override
  String get messageFilter_enabledSubtitle =>
      'Si applica a tutti i canali, a meno che non sia disattivato nel menu del canale';

  @override
  String get messageFilter_info =>
      'Nasconde spam e messaggi ripetuti nei canali. Funziona solo nell\'app e non influisce sulla tua radio companion.';

  @override
  String get messageFilter_displayTitle => 'Messaggi filtrati';

  @override
  String get messageFilter_displayHide => 'Nascondi completamente';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Nascondi i messaggi filtrati invece di mostrare un segnaposto';

  @override
  String get messageFilter_rulesSection => 'Le tue regole';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Regole ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Regole';

  @override
  String get messageFilter_rulesHint =>
      'Nascondi i messaggi per parola, frase o nome del mittente';

  @override
  String get messageFilter_rulesEmptyTitle => 'Ancora nessuna regola';

  @override
  String get messageFilter_rulesEmpty =>
      'Aggiungi una parola, una frase o il nome di un mittente per nascondere i messaggi corrispondenti';

  @override
  String get messageFilter_addRule => 'Aggiungi regola';

  @override
  String get messageFilter_editRule => 'Modifica regola';

  @override
  String get messageFilter_rulePattern => 'Parola, frase o nome';

  @override
  String get messageFilter_rulePatternHint => 'es. meshos';

  @override
  String get messageFilter_ruleWhere => 'Cerca in';

  @override
  String get messageFilter_ruleFieldText => 'Testo del messaggio';

  @override
  String get messageFilter_ruleFieldSender => 'Nome del mittente';

  @override
  String get messageFilter_ruleFieldBoth => 'Entrambi';

  @override
  String get messageFilter_ruleMatch => 'Corrispondenza';

  @override
  String get messageFilter_ruleMatchContains => 'Contiene';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Parola intera';

  @override
  String get messageFilter_ruleMatchExact => 'Esatta';

  @override
  String get messageFilter_ruleDeleted => 'Regola eliminata';

  @override
  String get messageFilter_ruleSaved => 'Regola salvata';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regole eliminate',
      one: '1 regola eliminata',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Eliminare le regole?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminare $count regole dal filtro messaggi?',
      one: 'Eliminare 1 regola dal filtro messaggi?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regole attivate',
      one: '1 regola attivata',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regole disattivate',
      one: '1 regola disattivata',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Cerca regole';

  @override
  String get messageFilter_rulesNoResults => 'Nessuna regola corrispondente';

  @override
  String get messageFilter_selectRules => 'Seleziona regole';

  @override
  String get messageFilter_turnOn => 'Attiva';

  @override
  String get messageFilter_turnOff => 'Disattiva';

  @override
  String get messageFilter_automaticSection => 'Automatico';

  @override
  String get messageFilter_duplicates => 'Messaggi ripetuti';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Inviato di nuovo da una persona o da 3 o più persone';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Invii da considerare ripetizione: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'Una persona, ogni invio entro 10 minuti dal precedente';

  @override
  String get messageFilter_repeatedCharacters => 'Caratteri ripetuti';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Lunghe sequenze dello stesso carattere, come «aaaaaaaaaaaaaaaaaaaa»';

  @override
  String get messageFilter_futureTimestamps => 'Orari nel futuro';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Inviati con un orario avanti di oltre 5 minuti. Nasconde anche chi ha l\'orologio della radio sbagliato.';

  @override
  String get messageFilter_learning => 'Impara dalle segnalazioni di spam';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Segnati come spam: $spam, come non spam: $notSpam';
  }

  @override
  String get messageFilter_resetLearning => 'Azzera apprendimento';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Dimentica tutto ciò che è stato appreso dai messaggi segnati come spam e dai messaggi recenti';

  @override
  String get messageFilter_resetLearningNothing =>
      'Non è ancora stato appreso nulla';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Dimenticare tutto ciò che il filtro ha imparato? Le tue regole vengono mantenute.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Messaggi filtrati ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Elenco di massimo 200 messaggi filtrati di recente da tutti i canali';

  @override
  String get messageFilter_filteredMessagesEmpty => 'Nessun messaggio filtrato';

  @override
  String get messageFilter_ghostSingle =>
      'Messaggio nascosto · Tocca per vedere';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi nascosti · Tocca per vedere',
      one: '$count messaggio nascosto · Tocca per vedere',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Messaggio nascosto visibile · Tocca per nascondere';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi nascosti visibili · Tocca per nascondere',
      one: '1 messaggio nascosto visibile · Tocca per nascondere',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Filtrato: corrisponde a «$pattern»';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Filtrato: mittente «$pattern»';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Filtrato: caratteri ripetuti';

  @override
  String get messageFilter_reasonDuplicate => 'Filtrato: messaggio ripetuto';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Filtrato: stesso messaggio da più mittenti';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Filtrato: inviato con un orario nel futuro';

  @override
  String get messageFilter_reasonLearned =>
      'Filtrato: assomiglia ai messaggi che hai segnato come spam';

  @override
  String get messageFilter_reasonManual =>
      'Filtrato: hai segnato questo messaggio come spam';

  @override
  String get messageFilter_notSpam => 'Non spam';

  @override
  String get messageFilter_hideAgain => 'Nascondi';

  @override
  String get messageFilter_markSpam => 'Segna come spam';

  @override
  String get messageFilter_markedSpam => 'Segnato come spam';

  @override
  String get messageFilter_markedNotSpam => 'Segnato come non spam';

  @override
  String get messageFilter_filterSender => 'Filtra questo mittente';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Nascondere tutti i messaggi di «$name»?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Filtra messaggi come questo…';

  @override
  String get messageFilter_channelToggle =>
      'Filtra i messaggi in questo canale';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Nascosto dal tuo filtro messaggi';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Riconnessione…';

  @override
  String get connectSheet_title => 'Connetti una radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Riconnetti a $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Scegli una radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB o TCP';

  @override
  String get connectSheet_stopReconnecting => 'Interrompi la riconnessione';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Impossibile raggiungere $name. Assicurati che sia acceso e nelle vicinanze.';
  }

  @override
  String get chat_composerOffline =>
      'Connettiti a una radio per inviare messaggi';

  @override
  String get modelDownload_notDownloaded => 'Non scaricato';

  @override
  String get modelDownload_downloading => 'Download in corso';

  @override
  String get modelDownload_active => 'Attivo';

  @override
  String get modelDownload_failed => 'Download non riuscito';

  @override
  String get modelDownload_incomplete => 'Incompleto';

  @override
  String get modelDownload_verifying => 'Verifica del download';

  @override
  String get modelDownload_useModel => 'Usa questo modello';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Impossibile rimuovere il modello: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Compressione';

  @override
  String chatCompression_label(String mode) {
    return 'Compressione: $mode';
  }

  @override
  String get chatCompression_off => 'Disattivata';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'Si applica ai messaggi che invii in questa chat. Salvato su questo telefono.';

  @override
  String get chatCompression_offDescription =>
      'Nessuna compressione. Invia il testo esattamente come scritto. Ogni app può leggerlo. Non risparmia byte.';

  @override
  String get chatCompression_smazDescription =>
      'Compressione senza perdita per testi brevi. L\'app del destinatario deve supportare SMAZ; le altre app mostrano testo illeggibile «s:…». Usata solo quando riduce il messaggio, quindi non tutti i messaggi vengono compressi.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Con perdita. Sostituisce alcune lettere cirilliche con lettere latine simili (А→A, З→3) per risparmiare byte. Leggibile in qualsiasi app senza decodifica, ma i caratteri esatti cambiano, compresi i tuoi messaggi inviati qui. Copia, ricerca e testi tecnici potrebbero risentirne. I risultati dipendono dal profilo scelto.';

  @override
  String get chatCompression_profile => 'Profilo Cyr2Lat';

  @override
  String get chatCompression_noStorageId =>
      'Impossibile cambiare la compressione finché questo canale non è sincronizzato dalla radio.';

  @override
  String get chatCompression_saveFailed =>
      'Impossibile salvare l\'impostazione di compressione. Viene mostrata quella salvata.';

  @override
  String get messageMeta_smazCompressed => 'Compresso con SMAZ';

  @override
  String get addContact_title => 'Aggiungi contatto';

  @override
  String get addContact_infoBanner =>
      'Se conosci la chiave pubblica di qualcuno che vuoi contattare, puoi aggiungerlo manualmente senza aspettare il suo annuncio.';

  @override
  String get addContact_contactType => 'Tipo di contatto';

  @override
  String get addContact_name => 'Nome';

  @override
  String get addContact_nameRequired => 'Inserisci un nome';

  @override
  String get addContact_publicKeyHex => 'Chiave pubblica (hex)';

  @override
  String get addContact_publicKeyRequired => 'Inserisci una chiave pubblica';

  @override
  String get addContact_publicKeyInvalid =>
      'La chiave pubblica deve essere di 64 caratteri esadecimali (32 byte)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Chiave pubblica inserita. Scegli un tipo di contatto, inserisci un nome e tocca salva.';

  @override
  String get addContact_fromDiscovered => 'Aggiungi dai contatti scoperti';

  @override
  String get addContact_saveFailed => 'Impossibile aggiungere il contatto.';

  @override
  String get coordinateMap_title => 'Posizione';

  @override
  String get coordinate_copyLocation => 'Copia posizione';

  @override
  String get coordinate_openInMaps => 'Apri nella mappa';

  @override
  String get coordinate_copied => 'Posizione copiata';

  @override
  String get chess_menuGames => 'Partite a scacchi';

  @override
  String chess_menuGamesCount(int count) {
    return 'Partite a scacchi ($count)';
  }

  @override
  String get chess_sheetTitle => 'Scacchi';

  @override
  String get chess_sectionNewGame => 'Nuova partita';

  @override
  String get chess_sectionYourGames => 'Le tue partite';

  @override
  String get chess_sectionInvites => 'Inviti aperti';

  @override
  String get chess_sectionLive => 'Partite in corso';

  @override
  String get chess_sectionFinished => 'Terminate';

  @override
  String get chess_newChallenge => 'Sfida qualcuno';

  @override
  String get chess_newChallengeSubtitle =>
      'Scegli qualcuno sentito di recente su questo canale';

  @override
  String get chess_newOpenInvite => 'Pubblica un invito aperto';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Chiunque su questo canale può accettare';

  @override
  String get chess_emptyTitle => 'Nessuna partita per ora';

  @override
  String get chess_emptySubtitle =>
      'Sfida qualcuno o pubblica un invito aperto. Chiunque sul canale può guardare.';

  @override
  String chess_vs(String white, String black) {
    return '$white contro $black';
  }

  @override
  String get chess_unknownPlayer => 'Sconosciuto';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter ha sfidato $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Il tuo invito aperto';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Hai sfidato $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Partita con $name';
  }

  @override
  String get chess_rowStarting => 'In attesa dell\'inizio della partita';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Mossa $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name cerca una partita';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name ti ha sfidato';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Tempo per mossa: $deadline';
  }

  @override
  String get chess_accept => 'Accetta';

  @override
  String get chess_decline => 'Rifiuta';

  @override
  String get chess_remove => 'Rimuovi';

  @override
  String get chess_cancelInvite => 'Annulla invito';

  @override
  String get chess_cancelInviteTitle => 'Annullare questo invito?';

  @override
  String get chess_sendFailed =>
      'Invio non riuscito. Controlla la connessione alla radio.';

  @override
  String chess_challengeSent(String name) {
    return 'Sfida inviata a $name';
  }

  @override
  String get chess_inviteSent => 'Invito aperto pubblicato';

  @override
  String get chess_pickOpponent => 'Chi sfidare';

  @override
  String get chess_noRecentSenders =>
      'Nessuno ha scritto su questo canale di recente.';

  @override
  String get chess_deadlineLabel => 'Tempo per mossa';

  @override
  String get chess_deadlineNone => 'Nessun limite';

  @override
  String get chess_deadline15m => '15 minuti';

  @override
  String get chess_deadline1h => '1 ora';

  @override
  String get chess_deadline6h => '6 ore';

  @override
  String get chess_deadline1d => '1 giorno';

  @override
  String get chess_deadline3d => '3 giorni';

  @override
  String get chess_colourLabel => 'Il tuo colore';

  @override
  String get chess_colourRandom => 'Casuale';

  @override
  String get chess_colourWhite => 'Bianco';

  @override
  String get chess_colourBlack => 'Nero';

  @override
  String get chess_sendChallenge => 'Invia sfida';

  @override
  String get chess_postInvite => 'Pubblica invito';

  @override
  String get chess_gameGone => 'Questa partita non è più disponibile.';

  @override
  String chess_playerYou(String name) {
    return '$name (tu)';
  }

  @override
  String get chess_toMoveChip => 'Al tratto';

  @override
  String get chess_statusYourMove => 'Tocca a te';

  @override
  String chess_statusWaiting(String name) {
    return 'In attesa di $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Muove $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '$time rimasti per questa mossa';
  }

  @override
  String get chess_statusOverdue => 'Il tempo per questa mossa è scaduto';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name offre la patta';
  }

  @override
  String get chess_statusUnknownPosition =>
      'La scacchiera apparirà con la prossima mossa.';

  @override
  String get chess_statusUnverified =>
      'Giocatori non ancora confermati. Chiedi un aggiornamento per verificarli.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Giocatori non confermati: questo telefono non ha sentito l\'invito.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'La tua mossa potrebbe non essere partita. Tocca «Chiedi aggiornamento» per inviarla di nuovo.';

  @override
  String get chess_actionResign => 'Abbandona';

  @override
  String get chess_actionOfferDraw => 'Offri la patta';

  @override
  String get chess_actionAcceptDraw => 'Accetta la patta';

  @override
  String get chess_actionClaimTimeout => 'Rivendica la vittoria a tempo';

  @override
  String get chess_actionNudge => 'Chiedi aggiornamento';

  @override
  String get chess_actionNudgeTooltip =>
      'Chiedi ai giocatori di rinviare l\'ultima mossa';

  @override
  String get chess_resignConfirmTitle => 'Abbandonare questa partita?';

  @override
  String get chess_resignConfirmBody => 'Il tuo avversario vince.';

  @override
  String get chess_movesTitle => 'Mosse';

  @override
  String get chess_noMovesYet => 'Ancora nessuna mossa';

  @override
  String get chess_movesMissed => '(persa)';

  @override
  String get chess_promoteTitle => 'Promuovi a';

  @override
  String get chess_pieceQueen => 'Donna';

  @override
  String get chess_pieceRook => 'Torre';

  @override
  String get chess_pieceBishop => 'Alfiere';

  @override
  String get chess_pieceKnight => 'Cavallo';

  @override
  String get chess_pieceKing => 'Re';

  @override
  String get chess_piecePawn => 'Pedone';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, bianco';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, nero';
  }

  @override
  String get chess_resultDraw => 'Patta';

  @override
  String chess_resultWon(String name) {
    return '$name ha vinto';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Scacco matto';

  @override
  String get chess_endResignation => 'Abbandono';

  @override
  String get chess_endTimeout => 'A tempo';

  @override
  String get chess_endDrawAgreed => 'Patta concordata';

  @override
  String get chess_endStalemate => 'Stallo';

  @override
  String get chess_endInsufficient => 'Materiale insufficiente per dare matto';

  @override
  String get chess_endFiftyMoves => 'Regola delle 50 mosse';

  @override
  String get chess_endRepetition => 'Ripetizione';

  @override
  String get chess_endCancelled => 'Invito annullato';

  @override
  String get chess_endDeclined => 'Sfida rifiutata';

  @override
  String get chess_endExpired => 'Invito scaduto';

  @override
  String get chess_endTaken => 'Un altro ha accettato per primo';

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
    return '$days g $hours h';
  }

  @override
  String get chess_notificationSender => 'Scacchi';

  @override
  String chess_notifyChallenge(String name) {
    return '$name ti ha sfidato a una partita';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name ha accettato la tua partita';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name ha accettato la tua partita. Giochi con il bianco, tocca a te.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name ha rifiutato la tua sfida';
  }

  @override
  String get chess_notifyTaken =>
      'Un altro ha accettato quella partita per primo';

  @override
  String get chess_notifyGameStartedYourMove =>
      'La tua partita è iniziata. Giochi con il bianco, tocca a te.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name ha giocato $move. Tocca a te.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'La tua partita con $name è finita';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name ha abbandonato. Hai vinto.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name offre la patta';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name ha accettato la patta';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name ha rivendicato la vittoria a tempo';
  }

  @override
  String get messageUrlImageLoadFailed => 'Impossibile caricare l\'immagine';

  @override
  String get repeater_accessRegionsTitle => 'Accesso e regioni';

  @override
  String get repeater_aclAdd => 'Aggiungi companion';

  @override
  String get repeater_aclAddAction => 'Aggiungi companion';

  @override
  String get repeater_aclEmpty => 'Nessun companion nell\'ACL';

  @override
  String get repeater_aclInvalidPubkey =>
      'Inserisci la chiave pubblica completa (64 caratteri esadecimali)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'Impossibile caricare l\'ACL: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Tocca aggiorna per caricare l\'ACL dal ripetitore';

  @override
  String get repeater_aclManualAdd => 'Aggiungi';

  @override
  String get repeater_aclManualEntry => 'Chiave pubblica';

  @override
  String get repeater_aclManualEntryHelper =>
      'Chiave pubblica completa in esadecimale (64 caratteri)';

  @override
  String get repeater_aclNoCompanionsFound => 'Nessun companion trovato';

  @override
  String get repeater_aclRefresh => 'Aggiorna ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Rimuovi $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Rimuovere $name dall\'ACL?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Rimuovi dall\'ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Rimuovi dall\'ACL';

  @override
  String get repeater_aclRole => 'Ruolo';

  @override
  String get repeater_aclRoleAdmin => 'Amministratore';

  @override
  String get repeater_aclRoleGuest => 'Ospite';

  @override
  String get repeater_aclRoleReadOnly => 'Sola lettura';

  @override
  String get repeater_aclRoleReadWrite => 'Lettura e scrittura';

  @override
  String get repeater_aclScreenTitle => 'Elenco di controllo accessi';

  @override
  String get repeater_aclSearch => 'Cerca companion';

  @override
  String get repeater_aclTileSubtitle =>
      'Companion autorizzati ad accedere a questo ripetitore';

  @override
  String get repeater_aclTitle => 'Controllo accessi';

  @override
  String get repeater_aclUnknownNode => 'Nodo sconosciuto';

  @override
  String get repeater_cliCommandCopied => 'Comando copiato';

  @override
  String get repeater_cliResendCommand => 'Reinvia comando';

  @override
  String get repeater_regionsAdd => 'Aggiungi regione';

  @override
  String get repeater_regionsAddAction => 'Aggiungi regione';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Sottoregione di $parent';
  }

  @override
  String get repeater_regionsDefault => 'Regione predefinita';

  @override
  String get repeater_regionsDefaultHelper =>
      'Ambito usato per il traffico proprio di questo ripetitore';

  @override
  String get repeater_regionsDefaultNone => 'Nessuna';

  @override
  String get repeater_regionsEmpty => 'Nessuna regione definita';

  @override
  String get repeater_regionsFloodAllowed => 'Flood consentito';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Consenti flood';

  @override
  String get repeater_regionsFloodDenied => 'Flood negato';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Nega flood';

  @override
  String get repeater_regionsHasChildren =>
      'ha delle sottoregioni. Rimuovi prima quelle';

  @override
  String get repeater_regionsHome => 'Regione di origine';

  @override
  String get repeater_regionsHomeHelper =>
      'Dove si trova questo ripetitore nell\'albero delle regioni';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Impossibile caricare le regioni: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Tocca aggiorna per caricare le regioni dal ripetitore';

  @override
  String get repeater_regionsParent => 'Regione superiore';

  @override
  String get repeater_regionsParentHelper =>
      'Facoltativo. Mette la nuova regione sotto una esistente';

  @override
  String get repeater_regionsRefresh => 'Aggiorna regioni';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Rimuovi $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Rimuovere $name dal ripetitore?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Rimuovi regione';

  @override
  String get repeater_regionsRemoveTooltip => 'Rimuovi regione';

  @override
  String get repeater_regionsScreenTitle => 'Regioni del ripetitore';

  @override
  String get repeater_regionsTileSubtitle =>
      'Regioni flood e regione di origine di questo ripetitore';

  @override
  String get repeater_regionsTitle => 'Regioni';

  @override
  String get repeater_regionsWildcard => 'Senza ambito (*)';

  @override
  String get repeater_startOta => 'Avvia OTA';

  @override
  String get repeater_startOtaConfirm =>
      'Questo metterà il ripetitore in modalità OTA. Continuare?';

  @override
  String get repeater_startOtaSubtitle =>
      'Questo metterà il ripetitore in modalità OTA';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Ultima connessione $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => 'Ultima connessione poco fa';

  @override
  String get deviceInfo_storage => 'Memoria';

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
  String get deviceInfo_model => 'Modello';

  @override
  String get deviceInfo_buildDate => 'Data build';

  @override
  String get deviceInfo_runningSince => 'Attivo da';

  @override
  String get deviceInfo_radioClock => 'Orologio della radio';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration indietro';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration avanti';
  }

  @override
  String get deviceInfo_clockInSync => 'Sincronizzato';

  @override
  String get deviceInfo_connection => 'Connessione';

  @override
  String get deviceInfo_link => 'Tipo';

  @override
  String get deviceInfo_connectedSince => 'Connesso da';

  @override
  String get deviceInfo_lastConnected => 'Ultima connessione';

  @override
  String get deviceInfo_signal => 'Segnale';

  @override
  String get deviceInfo_signalUpdated => 'Aggiornato ogni 10s';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'PIN Bluetooth';

  @override
  String get deviceInfo_pinFixed => 'Fisso';

  @override
  String get deviceInfo_pinNotFixed => 'Non fisso';

  @override
  String get deviceInfo_pinNotFixedHint => 'Casuale o 123456';

  @override
  String get deviceInfo_reportPinNotFixed =>
      'Non fisso (casuale o predefinito)';

  @override
  String get deviceInfo_locationSet => 'Impostata';

  @override
  String get deviceInfo_locationNotSet => 'Non impostata';

  @override
  String get deviceInfo_showPin => 'Mostra PIN';

  @override
  String get deviceInfo_hidePin => 'Nascondi PIN';

  @override
  String get deviceInfo_frequency => 'Frequenza';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'Potenza TX';

  @override
  String get deviceInfo_hashSize => 'Dimensione hash';

  @override
  String get deviceInfo_repeat => 'Ripetizione';

  @override
  String get deviceInfo_on => 'Attivo';

  @override
  String get deviceInfo_off => 'Disattivo';

  @override
  String get deviceInfo_airtimeDescription => 'Totale dall\'avvio della radio';

  @override
  String get deviceInfo_privacy => 'Privacy';

  @override
  String get deviceInfo_transmit => 'Trasmissione';

  @override
  String get deviceInfo_receive => 'Ricezione';

  @override
  String get deviceInfo_telemetryDescription =>
      'Dalla tua radio, aggiornata all\'apertura o all\'aggiornamento della pagina';

  @override
  String get deviceInfo_asText => 'Come testo';

  @override
  String get deviceInfo_viewAsText => 'Visualizza come testo';

  @override
  String get deviceInfo_copied => 'Informazioni dispositivo copiate';

  @override
  String get deviceInfo_saved => 'Informazioni dispositivo salvate';

  @override
  String get deviceInfo_reportGenerated => 'Generato';

  @override
  String get deviceInfo_protocolVersion => 'Versione protocollo';

  @override
  String get deviceInfo_customVars => 'Variabili personalizzate';

  @override
  String get deviceInfo_maxTxPower => 'Potenza TX max';

  @override
  String get deviceInfo_noiseFloor => 'Rumore di fondo';

  @override
  String get deviceInfo_lastRssi => 'Ultimo RSSI';

  @override
  String get deviceInfo_lastSnr => 'Ultimo SNR';

  @override
  String deviceInfo_db(String db) {
    return '$db dB';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '${days}g ${hours}h';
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
      other: '$days giorni',
      one: '$days giorno',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '$hours ora',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '$days giorno',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '$hours ora',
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
  String get shareContact_title => 'Condividi contatto';

  @override
  String get shareContact_scanHint =>
      'Scansiona per aggiungere questo contatto';

  @override
  String get shareContact_copyKey => 'Copia chiave';

  @override
  String get shareContact_shareFailed => 'Impossibile condividere il contatto';

  @override
  String get shareContact_info =>
      'Per chattare direttamente con qualcuno, ognuno dei due deve avere l\'altro nei propri contatti.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Unirsi a #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'Aggiunge un canale hashtag pubblico. Chiunque può unirsi.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'Aggiunge un canale hashtag della comunità $community. Solo i membri di quella comunità possono unirsi.';
  }

  @override
  String get chat_joinHashtagAction => 'Unisciti';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Impossibile unirsi a #$tag';
  }

  @override
  String get mention_suggestions => 'Suggerimenti di menzione';

  @override
  String get mention_recent => 'Recente';

  @override
  String get repeater_deviceInfoSubtitle =>
      'Firmware e informazioni sull\'operatore';

  @override
  String get repeaterInfo_operatorInfo => 'Informazioni sull\'operatore';

  @override
  String get repeaterInfo_firmwareCopied => 'Versione firmware copiata';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Basato su MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Build $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied =>
      'Informazioni sull\'operatore copiate';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Nessuna risposta dal ripetitore';

  @override
  String get repeaterInfo_needsFirmware =>
      'Il firmware di questo ripetitore non fornisce né la versione né le informazioni sull\'operatore. Serve la v1.12 o successiva.';

  @override
  String get repeaterInfo_adminDetails => 'Dettagli amministratore';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Richiesti solo quando ne tocchi uno';

  @override
  String get repeaterInfo_tapToLoad => 'Tocca per richiedere';

  @override
  String get repeaterInfo_lastReset => 'Ultimo riavvio';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Spegnimento: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Non supportato da questo firmware';

  @override
  String get repeaterInfo_notOnBoard => 'Non disponibile su questa scheda';

  @override
  String get repeaterInfo_power => 'Alimentazione';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Pannello solare: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Esterno: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Ricarica: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: nessuna risposta';
  }

  @override
  String get common_yes => 'Sì';

  @override
  String get common_no => 'No';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Non impostate';

  @override
  String get mcoimg_drawAction => 'Disegna immagine (MCOimg)';

  @override
  String get mcoimg_received => 'Immagine ricevuta';

  @override
  String get mcoimg_cannotSend =>
      'L\'immagine MCOimg non sta in un solo pacchetto';

  @override
  String get mcoimg_saved => 'Immagine salvata';

  @override
  String get mcoimg_startTitle => 'Invia un disegno';

  @override
  String get mcoimg_drawNew => 'Disegna un nuovo MCOimg';

  @override
  String get mcoimg_drawShapes => 'Disegna con forme e testo';

  @override
  String get mcoimg_importPicture => 'Importa una foto';

  @override
  String get mcoimg_couldNotReadImage => 'Impossibile leggere quell\'immagine';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes B)';
  }

  @override
  String get mcoimg_importTitle => 'Importa immagine';

  @override
  String get mcoimg_size => 'Dimensione';

  @override
  String get mcoimg_palette => 'Tavolozza';

  @override
  String get mcoimg_paletteMonochrome => 'Monocromatica';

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
    return 'Uso di $profile, $width × $height, per stare in un pacchetto';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget byte · 1 pacchetto';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget byte · 1 pacchetto · NON CI STA';
  }

  @override
  String get mcoimg_useInEditor => 'Usa nell\'editor';

  @override
  String get mcoimg_transportChannelData => 'Dati del canale';

  @override
  String get mcoimg_transportChannelText => 'Testo del canale';

  @override
  String get mcoimg_transportDirectMessage => 'Messaggio diretto';

  @override
  String get mcoimg_sendTitle => 'Invia MCOimg';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget byte';
  }

  @override
  String get mcoimg_airtime => 'Tempo di trasmissione';

  @override
  String get mcoimg_airtimeUnknown => 'sconosciuto';

  @override
  String get mcoimg_conversionWarning =>
      'Questa codifica converte il disegno; colori o modificabilità potrebbero cambiare.';

  @override
  String get mcoimg_doesNotFit => 'Non ci sta';

  @override
  String get mcoimg_saveAsPng => 'Salva come PNG';

  @override
  String get mcoimg_copyPayload => 'Copia payload';

  @override
  String get mcoimg_payloadCopied => 'Payload dell\'immagine copiato';

  @override
  String get mcoimg_unsupportedFormat => 'Formato immagine non supportato';

  @override
  String get mcoimg_decodeFailed => 'Impossibile mostrare questa immagine';

  @override
  String get mcoimg_editorTitle => 'Disegna MCOimg';

  @override
  String get mcoimg_textTitle => 'Testo';

  @override
  String get mcoimg_textHint => 'Testo da disegnare';

  @override
  String get mcoimg_canvasSize => 'Dimensione della tela';

  @override
  String get mcoimg_previewAndSend => 'Anteprima e invio';

  @override
  String get mcoimg_toolPencil => 'Matita';

  @override
  String get mcoimg_toolEraser => 'Gomma';

  @override
  String get mcoimg_toolFill => 'Riempimento';

  @override
  String get mcoimg_toolPickColor => 'Scegli colore';

  @override
  String get mcoimg_toolDot => 'Punto';

  @override
  String get mcoimg_toolLine => 'Linea';

  @override
  String get mcoimg_toolRectangle => 'Rettangolo';

  @override
  String get mcoimg_toolEllipse => 'Ellisse';

  @override
  String get mcoimg_redo => 'Ripeti';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes byte in eccesso';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Tempo di trasmissione stimato (1 pacchetto, questa radio)';

  @override
  String get mcoimg_encoding => 'Codifica in corso…';

  @override
  String get mcoimg_compressingFurther =>
      'Ricerca di una codifica più piccola. Puoi inviare subito.';

  @override
  String get mcoimg_senderNameUnknown =>
      'L\'invio sarà disponibile quando il nome della radio sarà noto.';

  @override
  String get mcoimg_radioDisconnected =>
      'Collega una radio per inviare questa immagine.';

  @override
  String get mcoimg_previewFailed =>
      'Questa codifica non si è decodificata correttamente, quindi non può essere inviata.';

  @override
  String get mcoimg_encodeFailed =>
      'Questo disegno non può essere codificato. Prova con meno colori o meno testo.';

  @override
  String get mcoimg_flattenToV3 =>
      'Appiattisci in v3 (non modificabile, il testo diventa pixel)';

  @override
  String get mcoimg_flattenWarning =>
      'Linee, forme e testo diventano pixel. I destinatari non potranno modificarli.';

  @override
  String get mcoimg_keepEditing => 'Continua a modificare';

  @override
  String get mcoimg_sendFailed =>
      'L\'immagine non è stata inviata. Il tuo disegno è conservato.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'La radio non ha confermato l\'immagine, quindi potrebbe non essere stata inviata. Il tuo disegno è conservato.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'L\'immagine non sta più in un pacchetto. Il tuo disegno è conservato.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'La connessione è cambiata. Controlla l\'anteprima e invia di nuovo.';

  @override
  String get mcoimg_imagePreview => 'Immagine';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Testo originale';

  @override
  String get mcoimg_sendFailedRow => 'Non inviata';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Non confermata';

  @override
  String get mcoimg_toolSelect => 'Seleziona e sposta';

  @override
  String get mcoimg_toolPan => 'Sposta vista';

  @override
  String get mcoimg_toolPath => 'Tracciato';

  @override
  String get mcoimg_toolWave => 'Curva';

  @override
  String get mcoimg_strokeColor => 'Colore della linea';

  @override
  String get mcoimg_fillColor => 'Colore di riempimento';

  @override
  String get mcoimg_noFill => 'Nessun riempimento';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Spessore linea $width';
  }

  @override
  String get mcoimg_thinner => 'Linea più sottile';

  @override
  String get mcoimg_thicker => 'Linea più spessa';

  @override
  String get mcoimg_closedShape => 'Forma chiusa';

  @override
  String get mcoimg_finishPath => 'Termina tracciato';

  @override
  String get mcoimg_layers => 'Livelli';

  @override
  String get mcoimg_pixelLayer => 'Livello pixel';

  @override
  String mcoimg_layerText(String text) {
    return 'Testo: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Gruppo';

  @override
  String get mcoimg_bringForward => 'Porta avanti';

  @override
  String get mcoimg_sendBackward => 'Porta indietro';

  @override
  String get mcoimg_showLayer => 'Mostra livello';

  @override
  String get mcoimg_hideLayer => 'Nascondi livello';

  @override
  String get mcoimg_hiddenNotSent =>
      'I livelli nascosti restano qui ma non vengono inviati.';

  @override
  String get mcoimg_applyStyle => 'Usa colori e spessore attuali';

  @override
  String get mcoimg_editText => 'Modifica testo';

  @override
  String get mcoimg_deeperCurve => 'Curva più marcata';

  @override
  String get mcoimg_shallowerCurve => 'Curva più dolce';

  @override
  String get mcoimg_flipCurve => 'Inverti curva';

  @override
  String get mcoimg_zoomIn => 'Ingrandisci';

  @override
  String get mcoimg_zoomOut => 'Riduci';

  @override
  String get mcoimg_fitToView => 'Adatta alla vista';

  @override
  String get mcoimg_pixelGrid => 'Griglia di pixel';

  @override
  String get mcoimg_customSize => 'Dimensione personalizzata';

  @override
  String get mcoimg_width => 'Larghezza';

  @override
  String get mcoimg_height => 'Altezza';

  @override
  String get mcoimg_sizeRange => 'Da 1 a 256';

  @override
  String get mcoimg_apply => 'Applica';

  @override
  String get mcoimg_pixelPresets => 'Disegno a pixel';

  @override
  String get mcoimg_vectorPresets => 'Forme e testo';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Scala di grigi $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Gamma ampia $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Tavolozza attuale';

  @override
  String get mcoimg_paletteRemapNote =>
      'I colori già disegnati passano al colore più vicino della nuova tavolozza.';

  @override
  String get mcoimg_customColor => 'Colore personalizzato';

  @override
  String get mcoimg_customColorRequested => 'Richiesto';

  @override
  String get mcoimg_customColorNearest => 'Più vicino nella tavolozza';

  @override
  String get mcoimg_red => 'Rosso';

  @override
  String get mcoimg_green => 'Verde';

  @override
  String get mcoimg_blue => 'Blu';

  @override
  String get mcoimg_useColor => 'Usa colore';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Colore $hex';
  }

  @override
  String get mcoimg_transparent => 'Trasparente';

  @override
  String get mcoimg_clearTitle => 'Cancellare la tela?';

  @override
  String get mcoimg_clearMessage =>
      'Tutto ciò che hai disegnato verrà rimosso.';

  @override
  String get mcoimg_discardTitle => 'Scartare questo disegno?';

  @override
  String get mcoimg_discardMessage =>
      'Le modifiche a questo disegno andranno perse.';

  @override
  String get mcoimg_discard => 'Scarta';

  @override
  String get mcoimg_tooManyColors =>
      'Questo disegno usa già 64 colori. Scegli un colore che usa già.';

  @override
  String get mcoimg_noTransparentColor =>
      'Tutti i colori di questa tavolozza sono nell\'immagine, quindi non ne resta uno libero per la trasparenza.';

  @override
  String get mcoimg_transparencyDropped =>
      'Questa tavolozza non ha un colore libero per la trasparenza, quindi le parti trasparenti ora sono bianche.';

  @override
  String get mcoimg_textUnsupported =>
      'Questo testo contiene caratteri che non possono essere inviati.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Dimensione testo $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'Il riquadro arriva al bordo destro';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Larghezza riquadro $width';
  }

  @override
  String get mcoimg_alignLeft => 'Sinistra';

  @override
  String get mcoimg_alignCenter => 'Centro';

  @override
  String get mcoimg_alignRight => 'Destra';

  @override
  String get mcoimg_sizePending => 'Misurazione della dimensione…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget byte · ci sta';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget byte · $over in eccesso';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Tela di disegno, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Altre opzioni';

  @override
  String get mcoimg_textSheetTitle => 'Testo';

  @override
  String get mcoimg_importTooLarge =>
      'Quella foto è troppo grande per essere importata';

  @override
  String get mcoimg_importCrop => 'Ritaglia';

  @override
  String get mcoimg_cropAspectOriginal => 'Originale';

  @override
  String get mcoimg_cropAspectSquare => 'Quadrato';

  @override
  String get mcoimg_cropAspectFree => 'Libero';

  @override
  String get mcoimg_cropReset => 'Reimposta ritaglio';

  @override
  String get mcoimg_cropAreaLabel =>
      'Area di ritaglio. Trascinala per spostarla, o trascina un angolo per ridimensionarla.';

  @override
  String get mcoimg_importPreview => 'Anteprima';

  @override
  String get mcoimg_importOriginal => 'Originale';

  @override
  String get mcoimg_importResult => 'Come inviata';

  @override
  String get mcoimg_importQuality => 'Dimensione e colori';

  @override
  String get mcoimg_scaling => 'Ridimensionamento';

  @override
  String get mcoimg_scalingPixelArt => 'Pixel art';

  @override
  String get mcoimg_scalingPhoto => 'Foto';

  @override
  String get mcoimg_scalingHelp =>
      'Pixel art mantiene i bordi netti e i colori esatti. Foto fonde i pixel vicini per sfumature più morbide.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count colori';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count toni di grigio';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count colori, set esteso';
  }

  @override
  String get mcoimg_paletteExact =>
      'Questa tavolozza contiene tutti i colori dell\'immagine.';

  @override
  String get mcoimg_transparency => 'Trasparenza';

  @override
  String get mcoimg_transparencyHelp =>
      'I pixel MCOimg sono o completamente trasparenti o pieni. I pixel parzialmente trasparenti diventano trasparenti o vengono fusi con un colore di sfondo.';

  @override
  String get mcoimg_transparencyKeep => 'Mantieni trasparente';

  @override
  String get mcoimg_transparencyFill => 'Riempi lo sfondo';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Trasparente sotto il $percent% di opacità';
  }

  @override
  String get mcoimg_backgroundColor => 'Colore di sfondo';

  @override
  String get mcoimg_colorWhite => 'Bianco';

  @override
  String get mcoimg_colorLightGray => 'Grigio chiaro';

  @override
  String get mcoimg_colorDarkGray => 'Grigio scuro';

  @override
  String get mcoimg_colorBlack => 'Nero';

  @override
  String get mcoimg_colorRed => 'Rosso';

  @override
  String get mcoimg_colorGreen => 'Verde';

  @override
  String get mcoimg_colorBlue => 'Blu';

  @override
  String get mcoimg_colorYellow => 'Giallo';

  @override
  String get mcoimg_bytesLabel => 'Byte';

  @override
  String get mcoimg_format => 'Formato';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Aggiornamento anteprima…';

  @override
  String get mcoimg_tryHarder => 'Cerca ancora';

  @override
  String get mcoimg_tryHarderHelp =>
      'Cerca più a lungo una codifica più piccola. Può richiedere un po\' di tempo.';

  @override
  String get mcoimg_tryingHarder => 'Ricerca in corso…';

  @override
  String get mcoimg_tooBigTitle => 'Troppo grande per essere inviata così';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Supera di $over byte il limite di un pacchetto. Puoi comunque aprirla nell\'editor per semplificarla, o scegliere una dimensione o una tavolozza più piccola.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Invia invece come foto';

  @override
  String get mcoimg_optimizeToFit => 'Ottimizza per farla stare';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'Il disegno non sta in un pacchetto. Scegli una versione che ci stia. Non cambia nulla finché non ne scegli una.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Attuale';

  @override
  String get mcoimg_fitExactPalette => 'Stessi colori, tavolozza più piccola';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Meno colori: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Più piccola: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Nessuna versione più piccola ci sta. Semplifica il disegno o usa meno colori.';

  @override
  String get mcoimg_fitSearching => 'Ricerca di versioni che ci stanno…';

  @override
  String get mcoimg_useThisVersion => 'Usa questa versione';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes byte';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name ha iniziato una partita a scacchi con $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name ha giocato $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name ha abbandonato';
  }

  @override
  String get chess_noticeWatch => 'Guarda';

  @override
  String get appSettings_gameNotices => 'Avvisi delle partite nei canali';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Mostra le partite di scacchi nella chat del canale. Puoi nasconderle per un canale dal suo menu. Nasconderle non interrompe la partita.';

  @override
  String get channels_gameNotices => 'Avvisi delle partite';

  @override
  String get channels_gameNoticesShown => 'Visibili in questo canale';

  @override
  String get channels_gameNoticesHidden => 'Nascosti in questo canale';

  @override
  String get channels_gameNoticesDefault => 'Secondo l\'impostazione dell\'app';

  @override
  String get chess_moveConfirmTitle => 'Giocare questa mossa?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Vuoi davvero giocare $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Gioca la mossa';

  @override
  String get companionCli_title => 'CLI del companion';

  @override
  String get companionCli_noReply => 'Nessuna risposta ricevuta.';

  @override
  String get companionCli_requiresFirmware =>
      'Richiede firmware v1.18+ (ver code 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Esegui comandi su questa radio companion';

  @override
  String get settings_contactsAndPrivacy => 'Contatti e privacy';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Dimensione testo chat: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'Puoi anche pizzicare con due dita in una chat';

  @override
  String get appSettings_chatTextSizeSample =>
      'Così appariranno i tuoi messaggi.';

  @override
  String get appSettings_chatTextSizeReset =>
      'Ripristina dimensione predefinita';

  @override
  String get chat_messagePrivately => 'Scrivi in privato';

  @override
  String chat_senderNotHeard(String name) {
    return 'Nessun annuncio ricevuto da $name, quindi non puoi scrivergli in privato.';
  }

  @override
  String get chat_addSenderTitle => 'Aggiungere ai contatti?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name non è tra i tuoi contatti. Aggiungerlo per inviare un messaggio privato?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Quale $name?';
  }

  @override
  String get chat_pickSenderSubtitle => 'Più nodi usano questo nome';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Contatti pieni ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Scegli un contatto da sostituire con $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'I contatti sono pieni e sono tutti preferiti. Rimuovine prima uno.';

  @override
  String get chat_leastRecentlyActive => 'meno attivo di recente';

  @override
  String get chat_replaceContactTitle => 'Sostituire il contatto?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Rimuovere $oldName dai contatti della radio e aggiungere $newName? La cronologia della chat con $oldName viene conservata.';
  }

  @override
  String get chat_replaceContactConfirm => 'Sostituisci';

  @override
  String get shareChannel_title => 'Condividi canale';

  @override
  String get shareChannel_scanHint =>
      'Scansiona questo codice per unirti al canale';

  @override
  String get shareChannel_warning =>
      'Chiunque abbia questo codice può leggere e scrivere in questo canale. Condividilo solo con persone fidate.';

  @override
  String get shareChannel_copyLink => 'Copia link';

  @override
  String get shareChannel_linkCopied => 'Link del canale copiato';

  @override
  String get shareChannel_shareFailed => 'Impossibile condividere il canale';

  @override
  String channelSender_options(String name) {
    return 'Opzioni per $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Nessuna radio trovata';

  @override
  String get scanner_checkRadioOn => 'La radio è accesa e vicina?';

  @override
  String get scanner_checkNotInUse =>
      'È già collegata a un altro telefono o app? Prima scollegala lì.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Il Bluetooth è attivo e questa app può usarlo?';

  @override
  String get scanner_scanFailedTitle => 'La scansione non è riuscita';

  @override
  String get scanner_scanFailedMessage =>
      'Spegni e riaccendi il Bluetooth, poi tocca Scansiona.';

  @override
  String get scanner_locationOffMessage =>
      'Questa versione di Android richiede la Geolocalizzazione per trovare i dispositivi Bluetooth. Attiva la Geolocalizzazione, poi tocca Scansiona.';

  @override
  String get scanner_notAllowedTitle => 'Questa app non può usare il Bluetooth';

  @override
  String get scanner_notAllowedMessage =>
      'Apri le impostazioni del dispositivo, consenti il Bluetooth a questa app, poi tocca di nuovo Scansiona.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Apri le impostazioni di Android, poi App, questa app e Autorizzazioni. Consenti Dispositivi nelle vicinanze (su Android 11 o precedente, consenti Posizione), poi tocca di nuovo Scansiona.';

  @override
  String get login_passwordRejected =>
      'La password non è stata accettata. Controllala e riprova.';

  @override
  String get login_noAnswer =>
      'Nessuna risposta. Forse è spento o fuori portata, o la password è sbagliata: con una password errata spesso non arriva risposta. Controlla la password o cambia qui l\'instradamento, poi riprova.';

  @override
  String get login_notSent =>
      'Non è stato possibile inviare l\'accesso. Controlla che la radio sia ancora connessa, poi riprova.';

  @override
  String get login_usingSavedPassword => 'Accesso con la password salvata…';

  @override
  String get snrIndicator_about =>
      'Questa icona mostra quanto bene la tua radio sente i ripetitori vicini. Più tacche significano un segnale più forte.';

  @override
  String get snrIndicator_noneHeard =>
      'La tua radio non ha ancora sentito direttamente un ripetitore. Quando succede, il segnale appare qui e puoi toccarlo per vedere l\'elenco.';

  @override
  String get contacts_showOnMap => 'Mostra sulla mappa';

  @override
  String get contacts_myCode => 'Il mio codice';

  @override
  String get nav_chats => 'Chat';

  @override
  String get chats_search => 'Cerca chat e messaggi';

  @override
  String get chats_filterPeople => 'Persone';

  @override
  String get chats_noUnread => 'Niente da leggere';

  @override
  String get chats_noPeople => 'Ancora nessun messaggio con persone';

  @override
  String get chats_noPeopleHint =>
      'Scegli un contatto a cui scrivere. Le tue conversazioni appariranno qui.';

  @override
  String get chats_empty => 'Ancora nessuna chat';

  @override
  String get chats_emptyHint =>
      'Tocca + per scrivere a qualcuno o aggiungere un canale. Le tue conversazioni appaiono qui.';

  @override
  String get chats_new => 'Nuova chat o canale';

  @override
  String get chats_messageContact => 'Scrivi a un contatto';

  @override
  String get chats_noContactsHint =>
      'Aggiungi prima un contatto, poi potrai scrivergli.';

  @override
  String get chats_manageChannels => 'Gestisci canali';

  @override
  String get chats_pin => 'Fissa in alto';

  @override
  String get chats_unpin => 'Sblocca';

  @override
  String get chats_pinned => 'Fissati';

  @override
  String get chats_markAllReadConfirm =>
      'Segnare tutte le chat e i canali come letti? L\'operazione non si può annullare.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Messaggi';

  @override
  String get chats_nothingFound => 'Nessun risultato';

  @override
  String chats_showAll(int count) {
    return 'Mostra tutto ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'Mostrati i messaggi più recenti: $count. Scrivi altro per restringere la ricerca.';
  }

  @override
  String get radioStats_dotHint =>
      'Il punto nella barra in alto lampeggia mentre la radio trasmette o riceve.';

  @override
  String get pathTrace_notAvailableHint =>
      'Un nodo del percorso potrebbe essere fuori portata o spento.';

  @override
  String get settingsSearch_hint => 'Cerca nelle impostazioni';

  @override
  String get settingsSearch_noResults => 'Nessuna impostazione trovata';

  @override
  String get settingsSearch_wordsNodeName =>
      'il mio nome, nome utente, soprannome, nickname, rinomina';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, frequenza, portata, preimpostazione, banda';

  @override
  String get settingsSearch_wordsTxPower =>
      'potenza di trasmissione, intensità del segnale, portata, trasmettitore';

  @override
  String get settingsSearch_wordsLocation =>
      'luogo, GPS, coordinate, dove sono, localizzazione';

  @override
  String get settingsSearch_wordsShareLocation =>
      'condividi la mia posizione, nascondi la mia posizione, localizzazione, tracciamento';

  @override
  String get settingsSearch_wordsTelemetry =>
      'sensori, temperatura, batteria, misure, rilevazioni';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'aggiungere persone, nuovi contatti, salvare persone, accettare automaticamente';

  @override
  String get settingsSearch_wordsTheme =>
      'modalità scura, modalità notte, modalità chiara, aspetto, sfondo scuro';

  @override
  String get settingsSearch_wordsColorTheme => 'colori, colore, stile, sfondo';

  @override
  String get settingsSearch_wordsTextSize =>
      'dimensione carattere, testo più grande, lettere grandi, ingrandire, zoom';

  @override
  String get settingsSearch_wordsLanguage =>
      'cambia lingua, italiano, inglese, idioma';

  @override
  String get settingsSearch_wordsNotifications =>
      'avvisi, suoni, suono, silenzia, silenzioso, muto';

  @override
  String get settingsSearch_wordsImages =>
      'immagini, immagine, foto, fotografie, fotocamera';

  @override
  String get settingsSearch_wordsBattery =>
      'percentuale batteria, livello batteria sbagliato, carica, ricarica, autonomia';

  @override
  String get settingsSearch_wordsUnits =>
      'chilometri, miglia, distanza, metri, piedi';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'scarica mappa, salva mappa, senza internet, senza rete';

  @override
  String get settingsSearch_wordsMapType =>
      'satellite, stile mappa, tipo di mappa, topografica, rilievo';

  @override
  String get settingsSearch_wordsFilter =>
      'spam, blocca, nascondi messaggi, spazzatura, pubblicità, parole bloccate';

  @override
  String get settingsSearch_wordsTranslation =>
      'tradurre, traduttore, lingua straniera, traduci messaggi';

  @override
  String get settingsSearch_wordsBackup =>
      'salvare i dati, trasferire, nuovo telefono, importa, esporta, copia di sicurezza';

  @override
  String get settingsSearch_wordsReboot =>
      'riavvio, reset, bloccato, congelato, non risponde';

  @override
  String get settingsSearch_wordsDelete =>
      'rimuovi, cancella, svuota, pulisci, azzera';

  @override
  String get settingsSearch_wordsClock =>
      'orologio, ora sbagliata, data, regolare l\'ora, orario';

  @override
  String get settingsSearch_wordsLogs =>
      'segnala un problema, risoluzione problemi, diagnostica, errori, bug';

  @override
  String get settingsSearch_wordsAbout =>
      'versione dell\'app, licenze, aiuto, guida';

  @override
  String get radioStats_noRepeaters => 'Nessuno negli ultimi 30 minuti';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pacchetti',
      one: '1 pacchetto',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Ripetitori sentiti';

  @override
  String get repeatersHeard_info =>
      'Ripetitori sentiti dalla tua radio negli ultimi 30 minuti (annunci, pacchetti flood e risposte alle scansioni)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ripetitori ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Ordine: $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString su $totalString';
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
      other: '$countString su $totalString pacchetti',
      one: '$countString su 1 pacchetto',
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
      other: '$first o altri $count',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Quale?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Questi contatti condividono l\'ID $id, quindi l\'app non può sapere quale ha sentito la tua radio';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Identifica ripetitori';

  @override
  String get repeatersHeard_identifyDescription =>
      'Chiede ai ripetitori nel raggio di identificarsi, così vengono elencati anche quelli silenziosi e gli ID condivisi hanno un nome';

  @override
  String get repeatersHeard_identifySend => 'Invia richiesta';

  @override
  String get repeatersHeard_identifySent =>
      'Richiesta inviata. Le risposte possono richiedere alcuni secondi.';

  @override
  String get repeatersHeard_sortPackets => 'Pacchetti';

  @override
  String get repeatersHeard_sortLastHeard => 'Ultimo ascolto';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Pacchetti sentiti';

  @override
  String packetsHeard_description(int count) {
    return 'Prima i più recenti. L\'app conserva gli ultimi $count';
  }

  @override
  String get packetsHeard_empty =>
      'Qui compaiono i pacchetti sentiti dalla tua radio';

  @override
  String get packetsHeard_noMatches => 'Nessun pacchetto corrisponde al filtro';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuovi',
      one: '1 nuovo',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostra $count nuovi pacchetti',
      one: 'Mostra 1 nuovo pacchetto',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Pacchetti';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Pacchetti ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Pacchetti ($shown su $total)';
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
  String get packetsHeard_duplicates => 'Duplicati';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent% di $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Mostra solo i pacchetti sentiti più di una volta';

  @override
  String get packetsHeard_averageHops => 'Salti medi';

  @override
  String packetsHeard_maxHops(int count) {
    return 'max $count';
  }

  @override
  String get packetsHeard_perMinute => 'Al minuto';

  @override
  String get packetsHeard_average => 'media';

  @override
  String get packetsHeard_types => 'Tipi';

  @override
  String get packetsHeard_tapToFilter => 'Tocca per filtrare';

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
  String get packetsHeard_clearFilter => 'Rimuovi filtro';

  @override
  String get packetsHeard_typeAdvert => 'Annuncio';

  @override
  String get packetsHeard_typeChannelMessage => 'Messaggio di canale';

  @override
  String get packetsHeard_typeChannelData => 'Dati di canale';

  @override
  String get packetsHeard_typeDirectMessage => 'Messaggio diretto';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Percorso';

  @override
  String get packetsHeard_typeTrace => 'Traccia';

  @override
  String get packetsHeard_typeRequest => 'Richiesta';

  @override
  String get packetsHeard_typeResponse => 'Risposta';

  @override
  String get packetsHeard_typeAnonRequest => 'Richiesta anonima';

  @override
  String get packetsHeard_typeControl => 'Controllo';

  @override
  String get packetsHeard_typeMultipart => 'Multiparte';

  @override
  String get packetsHeard_typeRaw => 'Grezzo';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Tipo $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Illeggibile';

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
    return 'Sentito $number su $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Duplicato $number';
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
    return 'altri $count';
  }

  @override
  String get packetsHeard_markYours => 'Tuo';

  @override
  String get packetsHeard_markYourScan => 'Tua scansione';

  @override
  String get packetsHeard_markNew => 'Nuovo';

  @override
  String get packetsHeard_markBadSignature => 'Firma non valida';

  @override
  String get packetsHeard_otherChannel => 'Altro canale';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Canale $hash';
  }

  @override
  String get packetsHeard_encrypted => 'crittografato';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Immagine da $sender · parte $part di $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Immagine da $sender · parte di riparazione';
  }

  @override
  String get packetsHeard_picture => 'Immagine';

  @override
  String packetsHeard_dataType(String type) {
    return 'Tipo di dati $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Conferma il tuo messaggio';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'altre parti',
      one: 'altra parte',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'salti',
      one: 'salto',
    );
    return '$done di $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'completata';

  @override
  String get packetsHeard_discoverRequest => 'Richiesta di scoperta';

  @override
  String get packetsHeard_discoverAnswer => 'Risposta di scoperta';

  @override
  String packetsHeard_tag(String tag) {
    return 'tag $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'ti ha sentito a $snr';
  }

  @override
  String get packetsHeard_time => 'Ora';

  @override
  String get packetsHeard_path => 'Percorso';

  @override
  String get packetsHeard_pathZeroHop => 'Sentito direttamente dal mittente';

  @override
  String get packetsHeard_route => 'Instradamento';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mancano $count salti',
      one: 'manca 1 salto',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'regione $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Regione sconosciuta';

  @override
  String get packetsHeard_regionNowhere => 'Non inoltrato';

  @override
  String get packetsHeard_allRegions => 'tutte le regioni';

  @override
  String get packetsHeard_signal => 'Segnale';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Prima ricezione';

  @override
  String get packetsHeard_sentAt => 'Ora di invio';

  @override
  String get packetsHeard_compression => 'Compressione';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Chiave';

  @override
  String get packetsHeard_name => 'Nome';

  @override
  String get packetsHeard_location => 'Posizione';

  @override
  String get packetsHeard_locationNotShared => 'Non condivisa';

  @override
  String get packetsHeard_signedAt => 'Ora della firma';

  @override
  String get packetsHeard_snrPerHop => 'SNR per salto';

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
    return 'circa $ms ms in aria';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'circa $seconds s in aria';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Intestazione',
      'transportCodes': 'Codici di trasporto',
      'pathLength': 'Lunghezza percorso',
      'path': 'Percorso',
      'snrs': 'SNR',
      'destination': 'Destinazione',
      'source': 'Origine',
      'senderKey': 'Chiave mittente',
      'mac': 'MAC',
      'encrypted': 'Crittografato',
      'channelHash': 'Hash del canale',
      'publicKey': 'Chiave pubblica',
      'timestamp': 'Timestamp',
      'signature': 'Firma',
      'flags': 'Flag',
      'location': 'Posizione',
      'features': 'Funzioni',
      'name': 'Nome',
      'ackCode': 'Codice ACK',
      'multipart': 'Parti',
      'tag': 'Tag',
      'authCode': 'Codice di autenticazione',
      'traceFlags': 'Flag',
      'traceRoute': 'Percorso',
      'controlType': 'Sottotipo',
      'typeFilter': 'Filtro tipo',
      'since': 'Da',
      'snr': 'SNR',
      'key': 'Chiave',
      'other': 'Dati',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Flood di trasporto',
      'flood': 'Flood',
      'direct': 'Diretto',
      'other': 'Diretto di trasporto',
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
    return 'ID da $width byte';
  }

  @override
  String get packetsHeard_decrypted => 'decrittografato';

  @override
  String get packetsHeard_signatureValid => 'Corrisponde alla chiave';

  @override
  String get packetsHeard_sinceAny => 'Qualsiasi momento';

  @override
  String get packetsHeard_copyAll => 'Copia tutto';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Copia $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return 'Copiato: $name';
  }

  @override
  String get packetsHeard_bytesCopied => 'Byte del pacchetto copiati';

  @override
  String get packetsHeard_openContact => 'Apri contatto';

  @override
  String get packetsHeard_viewPath => 'Mostra percorso';

  @override
  String get radioStats_sectionRepeaters => 'Ripetitori visti';

  @override
  String get radioStats_settingsSummary =>
      'Segnale, pacchetti, ripetitori e airtime';

  @override
  String get radioStats_noReply =>
      'Ancora nessuna risposta dalla radio. Le statistiche radio richiedono il firmware companion v1.11 o successivo';

  @override
  String radioStats_signalDescription(String span) {
    return 'Rumore di fondo e pacchetti sentiti dalla tua radio, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Rumore di fondo e RSSI dei pacchetti, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Rumore di fondo da $min a $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'RSSI dei pacchetti da $min a $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Rumore di fondo';

  @override
  String get radioStats_legendPackets => 'RSSI pacchetti';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get radioStats_axisNow => 'ora';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'pacchetti al minuto';

  @override
  String get radioStats_axisSecondsPerMinute => 'secondi in aria al minuto';

  @override
  String get radioStats_sectionPackets => 'Pacchetti recenti';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Pacchetti sentiti dalla tua radio, $span';
  }

  @override
  String get radioStats_lastPacket => 'Ultimo pacchetto';

  @override
  String radioStats_secondsAgo(int seconds) {
    return '${seconds}s fa';
  }

  @override
  String get radioStats_heard => 'Sentiti';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes min';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Pacchetti sentiti al minuto, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Massimo in un minuto: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Nessuno negli ultimi $minutes min';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Ripetitori sentiti dalla tua radio, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString altri';
  }

  @override
  String get radioStats_timeOnAir => 'Tempo in aria';

  @override
  String radioStats_averageOver(int minutes) {
    return 'media su $minutes min';
  }

  @override
  String get radioStats_averageSinceStart => 'media dall\'avvio';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Tempo che la tua radio ha passato a trasmettere e ricevere, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Airtime dall\'avvio';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Totali da quando la radio si è avviata $duration fa';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return 'ultimi $minutes min';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return 'ultimi $seconds s';
  }

  @override
  String get radioStats_accuracyNote =>
      'I dati sono più dettagliati con questa finestra aperta (lettura ogni 1s invece di 30s in background)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Secondi in aria al minuto, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Trasmissione $tx s, ricezione $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'rumore di fondo ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets pacchetti',
      one: '1 pacchetto',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Richieste';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}s';
  }

  @override
  String get telemetry_shorterInterval => 'Intervallo più breve';

  @override
  String get telemetry_longerInterval => 'Intervallo più lungo';

  @override
  String get telemetry_fewerRequests => 'Meno richieste';

  @override
  String get telemetry_moreRequests => 'Più richieste';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Inserisci un numero da $min a $max';
  }

  @override
  String get telemetry_start => 'Avvia';

  @override
  String get telemetry_stop => 'Ferma';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Richiesta $current di $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Prossima tra ${seconds}s';
  }

  @override
  String get telemetry_autoWaiting => 'In attesa…';

  @override
  String get telemetry_autoNoReply => 'Nessuna risposta all\'ultima richiesta';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count richieste',
      one: '1 richiesta',
    );
    return 'Ogni ${seconds}s, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Aggiornato: $time';
  }

  @override
  String get telemetry_history => 'Cronologia';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risposte a partire da $time',
      one: '1 risposta a partire da $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'I grafici iniziano dalla seconda risposta';

  @override
  String get telemetry_moreRepliesHint =>
      'I grafici iniziano dalla seconda risposta. Avvia l\'aggiornamento automatico, o aggiorna, per raccoglierne altre.';

  @override
  String get telemetry_noReplyTitle => 'Nessuna risposta';

  @override
  String get telemetry_rememberReplies => 'Ricorda le risposte';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Ultime $count risposte, con GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Ancora nulla di salvato';

  @override
  String telemetry_savedSince(int count, String date) {
    return 'Salvate: $count, da $date';
  }

  @override
  String get telemetry_clearSaved => 'Cancella risposte salvate';

  @override
  String get telemetry_clearSavedTitle => 'Cancellare le risposte salvate?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verranno eliminate $count risposte salvate di questo nodo.',
      one: 'Verrà eliminata 1 risposta salvata di questo nodo.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle =>
      'Smettere di ricordare le risposte?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Disattivando questa opzione verranno eliminate $count risposte salvate di questo nodo.',
      one:
          'Disattivando questa opzione verrà eliminata 1 risposta salvata di questo nodo.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Disattiva';

  @override
  String get telemetry_rangeVisit => 'Questa visita';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '$count giorno',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Tutte';

  @override
  String get telemetry_table => 'Tabella';

  @override
  String get telemetry_charts => 'Grafici';

  @override
  String get telemetry_joinDots => 'Unisci i puntini';

  @override
  String telemetry_min(String value) {
    return 'Min $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Media $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Max $value';
  }

  @override
  String get telemetry_visitsNote =>
      'Una linea tratteggiata indica una nuova visita.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posizioni',
      one: '1 posizione',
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
    return '$label: $count risposte, da $min a $max, ultima $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Cronologia della telemetria';
}
