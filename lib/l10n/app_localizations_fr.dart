// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Contacts';

  @override
  String get nav_channels => 'Canaux';

  @override
  String get nav_map => 'Carte';

  @override
  String get common_cancel => 'Annuler';

  @override
  String get common_ok => 'D\'accord';

  @override
  String get common_connect => 'Connecter';

  @override
  String get common_unknownDevice => 'Appareil inconnu';

  @override
  String get common_save => 'Enregistrer';

  @override
  String get common_delete => 'Supprimer';

  @override
  String get common_deleteAll => 'Tout supprimer';

  @override
  String get common_close => 'Fermer';

  @override
  String get common_done => 'Terminé';

  @override
  String get common_edit => 'Modifier';

  @override
  String get common_add => 'Ajouter';

  @override
  String get common_settings => 'Paramètres';

  @override
  String get common_disconnect => 'Déconnecter';

  @override
  String get common_connected => 'Connecté';

  @override
  String get common_disconnected => 'Déconnecté';

  @override
  String get common_create => 'Créer';

  @override
  String get common_continue => 'Continuer';

  @override
  String get common_share => 'Partager';

  @override
  String get common_copy => 'Copier';

  @override
  String get common_retry => 'Réessayer';

  @override
  String get common_hide => 'Masquer';

  @override
  String get common_remove => 'Supprimer';

  @override
  String get common_undo => 'Annuler';

  @override
  String get messageStatus_sent => 'Envoyé';

  @override
  String get messageStatus_delivered => 'Livré';

  @override
  String get messageStatus_pending => 'Envoi en cours';

  @override
  String get messageStatus_failed => 'Échec de l\'envoi';

  @override
  String get messageStatus_repeated => 'Reçu plusieurs fois';

  @override
  String get messageStatus_failedChannel =>
      'Votre radio n\'a pas pu envoyer ce message.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Pas encore entendu par assez de répéteurs. Renvoyé $resends fois sur $maxResends.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Envoyé, mais entendu en retour via seulement $hops répéteurs sur $required. Le message a pu aller plus loin que ce que votre radio peut entendre.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Envoyé. Les canaux ne confirment pas la livraison : cela signifie seulement que votre radio l\'a envoyé.';

  @override
  String get messageStatus_sentDirect =>
      'Envoyé. En attente de la confirmation du contact.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: 'une fois',
    );
    return 'Entendu $_temp0. Les répéteurs proches l\'ont relayé.';
  }

  @override
  String get urlImage_enable => 'Activer les images URL';

  @override
  String get urlImage_possible =>
      'Image URL possible ; activez-la dans les Paramètres.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Désactivé dans les paramètres de l\'app';

  @override
  String get common_reboot => 'Redémarrer';

  @override
  String get common_loading => 'Chargement...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Actualisation automatique';

  @override
  String get common_interval => 'Intervalle';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'Adresse IP';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'Une adresse IP est obligatoire.';

  @override
  String get tcpErrorPortInvalid =>
      'La taille du port doit être comprise entre 1 et 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Le protocole TCP n\'est pas pris en charge sur cette plateforme.';

  @override
  String get tcpErrorTimedOut => 'La connexion TCP a expiré.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Échec de la connexion TCP : $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Sélectionnez un périphérique série détecté et connectez-vous directement à votre nœud MeshCore.';

  @override
  String get usbScreenStatus => 'Sélectionnez un périphérique USB';

  @override
  String get usbScreenNote =>
      'La communication série USB est active sur les appareils Android et les plateformes de bureau compatibles.';

  @override
  String get usbScreenEmptyState =>
      'Aucun périphérique USB n\'a été trouvé. Veuillez en brancher un et rafraîchir la page.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Aucun périphérique USB n\'a été trouvé. Veuillez en brancher un et il apparaîtra ici.';

  @override
  String get usbErrorPermissionDenied => 'L\'accès via USB a été refusé.';

  @override
  String get usbErrorDeviceMissing =>
      'Le périphérique USB sélectionné n\'est plus disponible.';

  @override
  String get usbErrorInvalidPort => 'Sélectionnez un périphérique USB valide.';

  @override
  String get usbErrorBusy =>
      'Une autre demande de connexion USB est déjà en cours.';

  @override
  String get usbErrorNotConnected => 'Aucun appareil USB n\'est connecté.';

  @override
  String get usbErrorOpenFailed =>
      'Impossible d\'ouvrir l\'appareil USB sélectionné.';

  @override
  String get usbErrorConnectFailed =>
      'Impossible de se connecter à l\'appareil USB sélectionné.';

  @override
  String get usbErrorUnsupported =>
      'La communication série USB n\'est pas prise en charge sur cette plateforme.';

  @override
  String get usbErrorAlreadyActive => 'Une connexion USB est déjà établie.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Aucun appareil USB n\'a été sélectionné.';

  @override
  String get usbErrorPortClosed => 'La connexion USB n\'est pas établie.';

  @override
  String get usbErrorConnectTimedOut =>
      'La connexion a expiré. Assurez-vous que l\'appareil dispose du firmware USB Companion.';

  @override
  String get usbFallbackDeviceName =>
      'Dispositif de communication série sur le Web';

  @override
  String get usbStatus_searching => 'Recherche de périphériques USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Échec de la connexion USB : $error';
  }

  @override
  String get scanner_scanning => 'Recherche de périphériques...';

  @override
  String get scanner_connecting => 'Connexion en cours...';

  @override
  String get scanner_disconnecting => 'Déconnexion...';

  @override
  String get scanner_notConnected => 'Non connecté';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Connecté à $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Recherche des appareils MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Appuyez sur Scanner pour trouver les appareils MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Échec de la connexion : $error';
  }

  @override
  String get scanner_stop => 'Arrêter';

  @override
  String get scanner_scan => 'Scanner';

  @override
  String get scanner_bluetoothOff => 'Le Bluetooth est désactivé.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Veuillez activer le Bluetooth pour rechercher des appareils.';

  @override
  String get scanner_browserCannotConnect =>
      'Ce navigateur ne peut pas se connecter à une radio';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Ouvrez cette page en HTTPS dans Chrome ou Edge sur un ordinateur, ou dans Chrome sur Android. Ou utilisez l\'application MeshCore Open.';

  @override
  String get scanner_enableBluetooth => 'Activer le Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Besoin d\'un nouveau nœud ?';

  @override
  String get scanner_getNodeBody =>
      'Format portefeuille, fonctionne avec MeshCore, GPS bi-bande, étanche, 5 jours d\'autonomie.';

  @override
  String get scanner_getNodeAction => 'Obtenez-le ici';

  @override
  String get scanner_getNodeDisclosure =>
      'Lien d\'affiliation : chaque achat soutient MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Le Bluetooth n\'est pas disponible dans ce navigateur ni sur cet appareil. Connectez-vous plutôt en USB.';

  @override
  String get scanner_webNoAnswer =>
      'Pas de réponse de la radio. Vérifiez qu\'elle est allumée, à portée et qu\'elle n\'est pas connectée à un autre appareil. Si elle a déjà été associée à cet appareil, supprimez-la des paramètres Bluetooth du système et réessayez.';

  @override
  String get scanner_webPairingFailed =>
      'L\'association n\'a pas abouti. Réessayez et entrez le code PIN de la radio lorsque le système le demande.';

  @override
  String get scanner_webPickAgain =>
      'Le navigateur ne trouve plus la radio. Appuyez sur Scanner et sélectionnez-la à nouveau.';

  @override
  String get device_quickSwitch => 'Basculement rapide';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Paramètres';

  @override
  String get settings_deviceInfo => 'Informations du périphérique';

  @override
  String get settings_appSettings => 'Paramètres de l\'application';

  @override
  String get settings_appSettingsSubtitle =>
      'Notifications, messagerie et préférences de carte';

  @override
  String get settings_exportData => 'Exporter les données';

  @override
  String get settings_exportSubtitle => 'Favoris et emplacements des contacts';

  @override
  String get backupRestore_title => 'Sauvegarde et restauration';

  @override
  String get backupRestore_backupSubtitle =>
      'Enregistrer les données de l\'application et les réglages radio dans un fichier';

  @override
  String get backupRestore_restoreTitle => 'Restaurer une sauvegarde';

  @override
  String get backupRestore_restoreSubtitle =>
      'Charger les données de l\'application et les réglages radio depuis un fichier';

  @override
  String get backupRestore_backupWarning =>
      'Les sauvegardes peuvent contenir la clé privée de votre radio, les clés des canaux, l\'historique des messages, les mots de passe enregistrés et les clés API. Conservez le fichier en lieu sûr.';

  @override
  String get backupRestore_passwordOptional =>
      'Facultatif : un mot de passe chiffre le fichier. Sans mot de passe, le fichier est enregistré en clair.';

  @override
  String get backupRestore_importUnavailable =>
      'Vérifiez le mot de passe ou choisissez un fichier de sauvegarde pris en charge.';

  @override
  String get backupRestore_unsupportedFile =>
      'Le fichier n\'est pas une sauvegarde prise en charge.';

  @override
  String get backupRestore_restoreInfo =>
      'Les éléments restaurés remplacent ce qui se trouve dans l\'application et sur votre radio. La plupart des éléments nécessitent une radio connectée.';

  @override
  String get backupRestore_fileHeader => 'Fichier de sauvegarde';

  @override
  String get backupRestore_chooseFile => 'Choisir un fichier';

  @override
  String get backupRestore_chooseFileHint =>
      'Touchez pour ouvrir un fichier de sauvegarde';

  @override
  String get backupRestore_deviceName => 'Nom de l\'appareil';

  @override
  String get backupRestore_privateKey => 'Clé privée (sensible)';

  @override
  String get backupRestore_publicKey => 'Clé publique';

  @override
  String get backupRestore_radioSettings => 'Réglages radio';

  @override
  String get backupRestore_regions => 'Régions';

  @override
  String get backupRestore_location => 'Position';

  @override
  String get backupRestore_contactSettings => 'Réglages des contacts';

  @override
  String get backupRestore_privacySettings => 'Réglages de confidentialité';

  @override
  String get backupRestore_contactsData => 'Contacts';

  @override
  String get backupRestore_perContactSettings => 'Réglages par contact';

  @override
  String get backupRestore_contactGroups => 'Groupes de contacts';

  @override
  String get backupRestore_contactHistory => 'Historique des contacts';

  @override
  String get backupRestore_channelsData => 'Canaux';

  @override
  String get backupRestore_channelFilters => 'Réglages du filtre de messages';

  @override
  String get backupRestore_channelSettings => 'Réglages des canaux';

  @override
  String get backupRestore_communities => 'Communautés';

  @override
  String get backupRestore_channelHistory => 'Historique des canaux';

  @override
  String get backupRestore_appSettings => 'Réglages de l\'application';

  @override
  String get backupRestore_ipfsKey => 'Clé API IPFS (sensible)';

  @override
  String get backupRestore_stadiaMapKey => 'Clé API Stadia Maps (sensible)';

  @override
  String get backupRestore_contacts => 'Contacts';

  @override
  String get backupRestore_discoveredContacts => 'Contacts découverts';

  @override
  String get backupRestore_bookmarks => 'Favoris';

  @override
  String get backupRestore_messages => 'Messages';

  @override
  String get backupRestore_itemsHeader => 'Éléments';

  @override
  String get backupRestore_selectAll => 'Tout sélectionner';

  @override
  String get backupRestore_channels => 'Canaux';

  @override
  String get backupRestore_backup => 'Créer une sauvegarde';

  @override
  String get backupRestore_restore => 'Restaurer la sélection';

  @override
  String get backupRestore_backupComplete => 'Fichier de sauvegarde créé.';

  @override
  String get backupRestore_restoreComplete =>
      'Restauration terminée. Reconnectez-vous si vous avez restauré l\'identité de la radio.';

  @override
  String get backupRestore_missingModelsTitle => 'Modèles non téléchargés';

  @override
  String get backupRestore_missingModelsMessage =>
      'Les réglages restaurés sélectionnent des modèles indisponibles sur cet appareil. Les télécharger maintenant ?';

  @override
  String get backupRestore_downloadModels => 'Télécharger les modèles';

  @override
  String get backupRestore_downloading => 'Téléchargement…';

  @override
  String get backupRestore_cancelDownload => 'Annuler le téléchargement';

  @override
  String backupRestore_failed(String error) {
    return 'Échec de l\'opération de sauvegarde : $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'Le fichier de sauvegarde dépasse la limite de 100 Mo.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      'Remplacer l\'identité de la radio ?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Cela remplace la clé privée de la radio connectée et modifie son identité. Continuez uniquement si c\'est voulu.';

  @override
  String get backupRestore_confirmRestoreTitle =>
      'Restaurer les éléments sélectionnés ?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'Les éléments sélectionnés remplacent les éléments actuels dans l\'application et sur votre radio. Cette action est irréversible.';

  @override
  String get settings_nodeSettings => 'Paramètres du nœud';

  @override
  String get settings_nodeName => 'Nom du nœud';

  @override
  String get settings_nodeNameNotSet => 'Non défini';

  @override
  String get settings_nodeNameHint => 'Entrer le nom du nœud';

  @override
  String get nodeName_info =>
      'Chaque octet de votre nom est un octet de moins pour les messages de canal. Les caractères spéciaux et les émojis peuvent occuper plus d\'un octet.';

  @override
  String get nodeName_messageLength => 'Longueur des messages';

  @override
  String get nodeName_channelMessages => 'Messages de canal';

  @override
  String get nodeName_channelMessagesSubtitle => 'Réduits par votre nom';

  @override
  String get nodeName_directMessages => 'Messages directs';

  @override
  String get nodeName_directMessagesSubtitle => 'Non affectés par votre nom';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count octets disponibles',
      one: '$count octet disponible',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count octets de trop',
      one: '$count octet de trop',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Nom mis à jour';

  @override
  String get settings_radioSettings => 'Paramètres Radio';

  @override
  String get settings_radioSettingsSubtitle =>
      'Fréquence, puissance, facteur d\'espacement';

  @override
  String get settings_unsavedChangesMessage =>
      'Vous avez des modifications non enregistrées sur la radio.';

  @override
  String get settings_radioSettingsUpdated => 'Paramètres radio mis à jour';

  @override
  String get settings_radioSettingsNotApplied =>
      'La radio n\'a pas appliqué ces paramètres';

  @override
  String get settings_pathHashModeNotApplied =>
      'Les paramètres de la radio ont été appliqués, mais la radio n\'a pas confirmé la nouvelle taille de hachage du chemin';

  @override
  String get settings_regionSettings => 'Régions';

  @override
  String get settings_regionSettingsSubtitle => 'Limiter les flood à une zone';

  @override
  String get settings_regionEmptyExplanation =>
      'Les régions limitent les messages flood aux répéteurs d\'une zone. Récupérez-les à partir des répéteurs proches ou ajoutez-en une par son nom.';

  @override
  String get settings_regionFetchFromRepeaters =>
      'Récupérer depuis les répéteurs';

  @override
  String get settings_regionDefault => 'Région par défaut';

  @override
  String get settings_regionDefaultSubtitle =>
      'Utilisée par les canaux qui n\'ont pas leur propre région';

  @override
  String get settings_regionDefaultNone => 'Aucune';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Par défaut de la radio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Aucune région (sans portée)';

  @override
  String get settings_regionRadioDefault => 'Région par défaut de la radio';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Enregistrée sur la radio. Les floods envoyés sans région l\'utilisent, depuis cette application et toute autre application connectée à la radio.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Région par défaut de la radio mise à jour';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Impossible de mettre à jour la région par défaut de la radio';

  @override
  String get settings_regionManagement_screenTitle => 'Gestion de région';

  @override
  String get settings_regionNameHint => 'Entrer le nom de la région';

  @override
  String get settings_regionAddRegion => 'Ajouter une région';

  @override
  String get settings_regionFetchRegions =>
      'Récupérer les régions à partir des répéteurs';

  @override
  String get settings_regionFetchRegionsFail =>
      'Aucune région n\'a été trouvée';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Cette région a déjà été ajoutée';

  @override
  String get settings_regionName => 'Nom de la région';

  @override
  String get settings_regionDeleted => 'Région supprimée';

  @override
  String get settings_deleteRegion => 'Supprimer la région';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Supprimez $region de la liste des régions ?';
  }

  @override
  String get settings_location => 'Emplacement';

  @override
  String get settings_locationSubtitle => 'Coordonnées GPS';

  @override
  String get location_coordinates => 'Coordonnées';

  @override
  String get location_coordinatesDescription =>
      'La position de votre nœud. Elle est affichée sur la carte, utilisée quand vous partagez votre position et envoyée dans les annonces si l\'option Localisation de l\'annonce est activée (Paramètres de confidentialité).';

  @override
  String get location_pickOnMap => 'Choisir sur la carte';

  @override
  String get locationPicker_hint =>
      'Déplacez la carte ou appuyez pour placer l\'épingle.';

  @override
  String get locationPicker_useLocation => 'Utiliser cet emplacement';

  @override
  String get settings_locationUpdated => 'Emplacement mis à jour';

  @override
  String get settings_locationBothRequired =>
      'Entrez la latitude et la longitude.';

  @override
  String get settings_locationInvalid => 'Latitude ou longitude invalide.';

  @override
  String get settings_locationGPSEnable => 'Activer le GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Maintient la position à jour grâce au GPS de la radio.';

  @override
  String get settings_locationIntervalSec =>
      'Intervalle de mise à jour (secondes)';

  @override
  String get settings_locationIntervalHelper => '60 à 86399 secondes';

  @override
  String get settings_locationIntervalInvalid =>
      'L\'intervalle doit être compris entre 60 et 86400 secondes.';

  @override
  String get settings_latitude => 'Latitude';

  @override
  String get settings_longitude => 'Longitude';

  @override
  String get settings_contactSettings => 'Paramètres de contact';

  @override
  String get settings_contactSettingsSubtitle =>
      'Paramètres pour l\'ajout de contacts';

  @override
  String get settings_privacyMode => 'Mode de confidentialité';

  @override
  String get settings_privacyModeSubtitle =>
      'Masquer le nom et la localisation dans les annonces';

  @override
  String get settings_privacyModeToggle =>
      'Activez le mode confidentialité pour masquer votre nom et votre localisation dans les annonces.';

  @override
  String get settings_privacyModeEnabled => 'Mode de confidentialité activé';

  @override
  String get settings_privacyModeDisabled =>
      'Mode de confidentialité désactivé';

  @override
  String get settings_privacy => 'Paramètres de confidentialité';

  @override
  String get settings_privacySubtitle => 'Contrôlez les informations partagées';

  @override
  String get settings_privacySettingsDescription =>
      'Choisissez les informations que votre appareil partage avec les autres.';

  @override
  String get settings_denyAll => 'Refuser tout';

  @override
  String get settings_allowByContact => 'Autoriser par drapeaux de contact';

  @override
  String get settings_allowAll => 'Autoriser tout';

  @override
  String get settings_telemetryBaseMode => 'Mode de base Télémétrie';

  @override
  String get settings_telemetryLocationMode =>
      'Mode de localisation de la télémétrie';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Mode d\'environnement de la télémétrie';

  @override
  String get settings_telemetryPerContactHint =>
      'Pour autoriser un contact spécifique, ouvrez son chat et choisissez Paramètres de contact dans le menu.';

  @override
  String get settings_advertLocation => 'Localisation de l\'annonce';

  @override
  String get settings_advertLocationSubtitle =>
      'Inclure la localisation dans l\'annonce';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Annonce Zero Hop automatique lors de la mise à jour GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Lorsque la position GPS change, envoyer une annonce Zero Hop (nécessite la position dans l\'annonce).';

  @override
  String get settings_multiAck => 'Plusieurs accusés de réception';

  @override
  String get settings_multiAckSubtitle =>
      'Envoyer 2 accusés de réception (ACK) au lieu de 1 lorsque l\'accusé de réception est renvoyé par un chemin direct. Plus fiable, mais utilise plus de temps d\'antenne.';

  @override
  String get settings_telemetryModeUpdated =>
      'Le mode télémétrie a été mis à jour';

  @override
  String get settings_actions => 'Actions';

  @override
  String get settings_deleteAllPaths => 'Supprimer tous les chemins';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Effacer l\'historique des chemins de l\'app pour tous les contacts';

  @override
  String get settings_allPathsDeleted => 'Chemins supprimés';

  @override
  String get settings_deleteAllTelemetry =>
      'Supprimer tout l\'historique de télémétrie';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Supprimer les réponses de télémétrie enregistrées de tous les nœuds';

  @override
  String get settings_allTelemetryDeleted =>
      'Historique de télémétrie supprimé';

  @override
  String get settings_deleteAllContacts => 'Supprimer tous les contacts';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Retirer tous les contacts enregistrés sur la radio';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Tous les contacts seront retirés de la radio, l\'historique du chat et la télémétrie seront supprimés et cette action est irréversible.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Suppression de $done sur $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts supprimés',
      one: '1 contact supprimé',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Contacts actualisés';

  @override
  String get settings_rebootSent =>
      'Redémarrage envoyé. La radio va se déconnecter.';

  @override
  String get settings_sendAdvertisement => 'S\'annoncer';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Diffuser la présence maintenant';

  @override
  String get settings_advertisementSent => 'Annonce envoyée';

  @override
  String get settings_syncTime => 'Synchroniser l\'heure';

  @override
  String get settings_syncTimeSubtitle =>
      'Régler l\'heure de l\'appareil sur celle du téléphone';

  @override
  String get settings_timeSent => 'Heure envoyée à la radio';

  @override
  String get settings_radioNoReply => 'Pas de réponse de la radio';

  @override
  String get settings_refreshContacts => 'Actualiser les contacts';

  @override
  String get settings_refreshContactsSubtitle =>
      'Recharger la liste des contacts depuis l\'appareil';

  @override
  String get settings_rebootDevice => 'Redémarrer l\'appareil';

  @override
  String get settings_rebootDeviceSubtitle => 'Redémarrer l\'appareil MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Êtes-vous sûr de vouloir redémarrer l\'appareil ? Vous serez déconnecté.';

  @override
  String get settings_debug => 'Débogage';

  @override
  String get settings_companionDebugLog => 'Journal de débogage associé';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Commandes, réponses et données brutes pour les protocoles BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Journal de débogage de l\'application';

  @override
  String get settings_appDebugLogSubtitle =>
      'Messages de débogage de l\'application';

  @override
  String get settings_about => 'À propos';

  @override
  String get settings_aboutTheApp => 'À propos de l\'application';

  @override
  String settings_aboutLegalese(String year) {
    return 'Projet open source MeshCore $year';
  }

  @override
  String get settings_aboutDescription =>
      'Client Flutter open source pour les appareils de réseau maillé LoRa MeshCore.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Données d\'élévation LOS : Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Projet';

  @override
  String get about_sourceCode => 'Code source';

  @override
  String get about_license => 'Licence';

  @override
  String get about_openSourceLicenses => 'Licences open source';

  @override
  String get about_credits => 'Crédits';

  @override
  String get about_contributors => 'Contributeurs';

  @override
  String get settings_infoName => 'Nom';

  @override
  String get settings_infoStatus => 'État';

  @override
  String get settings_infoBattery => 'Batterie';

  @override
  String get settings_infoPublicKey => 'Clé publique';

  @override
  String get settings_publicKeyCopied => 'Clé publique copiée';

  @override
  String get settings_infoFirmware => 'Firmware';

  @override
  String get settings_presets => 'Préréglages';

  @override
  String get settings_radioParameters => 'Paramètres';

  @override
  String get settings_presetCustom => 'Personnalisé';

  @override
  String get settings_frequency => 'Fréquence (MHz)';

  @override
  String get settings_frequencyHelper => '150,0 - 2 500,0 MHz';

  @override
  String get settings_frequencyInvalid => 'Fréquence invalide (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bande passante';

  @override
  String get settings_spreadingFactor => 'Facteur d\'étalement (SF)';

  @override
  String get settings_codingRate => 'Taux de codage (CR)';

  @override
  String get settings_txPower => 'Puissance TX (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min à $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Puissance TX invalide (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Mode de répétition hors réseau';

  @override
  String get settings_clientRepeatDescription =>
      'Permet à cet appareil de répéter les paquets. Destiné aux zones sans couverture de répéteurs.\n\nCe mode utilise un ensemble restreint de fréquences. Une fois ACTIVÉ, il vous déconnecte probablement du reste du maillage. Tous les nœuds avec lesquels vous communiquez doivent utiliser la même fréquence, la même bande passante et le même facteur d\'étalement (SF). Seul le taux de codage (CR) peut différer.';

  @override
  String get settings_clientRepeatSwitch => 'Mode de répétition';

  @override
  String get settings_clientRepeatNote =>
      'Remarque : une fois le mode DÉSACTIVÉ, la fréquence précédente est rétablie. Vérifiez vos préréglages/paramètres si vous ne parvenez plus à vous connecter au maillage.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Fréquence réglée sur $freq MHz pour la répétition hors réseau';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'Pour les transmissions hors réseau, il est nécessaire d\'utiliser les fréquences de 433, 869 ou 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Erreur : $message';
  }

  @override
  String get appSettings_title => 'Paramètres de l\'application';

  @override
  String get appSettings_appearance => 'Apparence';

  @override
  String get appSettings_theme => 'Thème';

  @override
  String get appSettings_themeSystem => 'Défaut système';

  @override
  String get appSettings_themeLight => 'Clair';

  @override
  String get appSettings_themeDark => 'Sombre';

  @override
  String get appSettings_colorTheme => 'Thème de couleurs';

  @override
  String get appSettings_holidayAnimations => 'Animations des messages de fête';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Chauves-souris, dinde, Père Noël ou feux d\'artifice quand quelqu\'un envoie des vœux de fête';

  @override
  String get themes_title => 'Thèmes';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Couleurs standard, suit le réglage Clair / Sombre';

  @override
  String get themes_builtIn => 'Intégrés';

  @override
  String get themes_holidays => 'Fêtes';

  @override
  String get themes_holidayAutoSwitch => 'Changer automatiquement';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Utilise le thème de chaque fête de 17 jours avant jusqu\'au jour même';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Le thème $holiday est activé automatiquement. Votre propre thème reviendra après la fête.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Activé automatiquement';

  @override
  String get themes_myThemes => 'Mes thèmes';

  @override
  String get themes_myThemesEmpty =>
      'Créez votre propre thème en choisissant un fond et une couleur d\'accent.';

  @override
  String get themes_create => 'Créer un thème';

  @override
  String get themes_import => 'Importer un thème';

  @override
  String get themes_importHint => 'Collez un code de thème';

  @override
  String get themes_importInvalid => 'Ce code de thème n\'est pas valide';

  @override
  String themes_imported(String name) {
    return 'Thème « $name » ajouté';
  }

  @override
  String get themes_customize => 'Personnaliser une copie';

  @override
  String get themes_copyCode => 'Copier le code du thème';

  @override
  String get themes_codeCopied => 'Code du thème copié';

  @override
  String themes_deleteConfirm(String name) {
    return 'Supprimer le thème « $name » ?';
  }

  @override
  String themes_copyName(String name) {
    return 'Copie de $name';
  }

  @override
  String get themes_newTitle => 'Nouveau thème';

  @override
  String get themes_editTitle => 'Modifier le thème';

  @override
  String get themes_name => 'Nom';

  @override
  String get themes_nameRequired => 'Donnez un nom à votre thème';

  @override
  String get themes_background => 'Fond';

  @override
  String get themes_backgroundHelp => 'Un fond sombre donne un thème sombre';

  @override
  String get themes_accent => 'Accent';

  @override
  String get themes_accentHelp =>
      'Boutons, éléments en surbrillance et vos bulles de discussion';

  @override
  String get themes_hexColor => 'Couleur hexadécimale';

  @override
  String get themes_preview => 'Aperçu';

  @override
  String get themes_previewIncoming => 'Quelqu\'un sur le réseau ce soir ?';

  @override
  String get themes_previewOutgoing => 'Fort et clair !';

  @override
  String get themes_previewSwitch => 'Notifications';

  @override
  String get themes_lowContrast => 'L\'accent est difficile à voir sur ce fond';

  @override
  String get themes_saveAndUse => 'Enregistrer et utiliser';

  @override
  String get themes_icons => 'Icônes';

  @override
  String get themes_iconsHelp =>
      'Touchez une icône pour la remplacer par une autre icône ou par votre propre image';

  @override
  String get themes_iconChanged => 'Modifiée';

  @override
  String get themes_iconSend => 'Bouton d\'envoi';

  @override
  String get themes_iconRepeater => 'Répéteurs';

  @override
  String get themes_iconRoom => 'Salles';

  @override
  String get themes_iconSensor => 'Capteurs';

  @override
  String get themes_mapMarkers => 'Marqueurs de la carte';

  @override
  String get themes_mapMarkersHelp =>
      'Remplacez les marqueurs des nœuds et le vôtre sur la carte';

  @override
  String get themes_iconUsePicture => 'Utiliser une image';

  @override
  String get themes_iconReset => 'Utiliser l\'icône par défaut';

  @override
  String get themes_iconPictureFailed => 'Impossible d\'utiliser cette image';

  @override
  String get themes_exportFile => 'Exporter vers un fichier';

  @override
  String get themes_exportAll => 'Exporter mes thèmes';

  @override
  String get themes_importFile => 'Importer depuis un fichier';

  @override
  String get themes_pasteCode => 'Coller le code du thème';

  @override
  String get themes_exportFailed => 'Impossible d\'exporter les thèmes';

  @override
  String themes_importFileResult(int count) {
    return '$count thèmes importés';
  }

  @override
  String get themes_importFileNone => 'Aucun thème trouvé dans ce fichier';

  @override
  String get chatBackground_title => 'Fond de discussion';

  @override
  String get chatBackground_thisChatOnly => 'Seulement pour cette discussion';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Votre thème « $name » définit le fond dans toutes les discussions. Désactivez cette option dans le thème pour utiliser celui-ci.';
  }

  @override
  String get chatBackground_none => 'Aucun';

  @override
  String get chatBackground_picture => 'Image';

  @override
  String get chatBackground_choosePicture => 'Choisir une image';

  @override
  String get chatBackground_pictureFailed =>
      'Impossible d\'utiliser cette image';

  @override
  String get chatBackground_fade => 'Atténuation';

  @override
  String get themes_chatBackground => 'Fond de discussion';

  @override
  String get themes_chatBackgroundHelp =>
      'Affiché dans les discussions qui n\'ont pas leur propre fond';

  @override
  String get themes_chatBackgroundEverywhere =>
      'Utiliser dans toutes les discussions';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Remplace aussi les fonds définis pour chaque discussion';

  @override
  String get appSettings_language => 'Langue';

  @override
  String get appSettings_languageSystem => 'Par défaut du système';

  @override
  String get appSettings_languageEn => 'Anglais';

  @override
  String get appSettings_languageFr => 'Français';

  @override
  String get appSettings_languageEs => 'Espagnol';

  @override
  String get appSettings_languageDe => 'Allemand';

  @override
  String get appSettings_languagePl => 'Polonais';

  @override
  String get appSettings_languageSl => 'Slovène';

  @override
  String get appSettings_languagePt => 'Portugais (Brésil)';

  @override
  String get appSettings_languagePtPt => 'Portugais (Portugal)';

  @override
  String get appSettings_languageIt => 'Italien';

  @override
  String get appSettings_languageZh => 'Chinois';

  @override
  String get appSettings_languageSv => 'Suédois';

  @override
  String get appSettings_languageNl => 'Néerlandais';

  @override
  String get appSettings_languageSk => 'Slovaque';

  @override
  String get appSettings_languageBg => 'Bulgare';

  @override
  String get appSettings_languageRu => 'Russe';

  @override
  String get appSettings_languageUk => 'Ukrainien';

  @override
  String get appSettings_languageCs => 'Tchèque';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 octet';

  @override
  String get repeater_pathHashModeOption1 => '1 à 2 octets';

  @override
  String get repeater_pathHashModeOption2 => '2 à 3 octets';

  @override
  String get repeater_pathHashModeOption3 => '3 à 4 octets';

  @override
  String get settings_pathHashModeHelper =>
      'Taille de l\'ID de chaque nœud enregistré dans le chemin des paquets flood envoyés par cette radio :\n\n- 1 octet : 256 ID uniques, jusqu\'à 64 sauts. \"ab\".\n- 2 octets : 65 000 ID uniques, jusqu\'à 32 sauts. \"ab12\".\n- 3 octets : 16 millions d\'ID uniques, jusqu\'à 21 sauts. \"ab12cd\".\n\nDes ID plus grands réduisent les collisions, mais les répéteurs dont le firmware est antérieur à la v1.14 rejettent les paquets avec des ID de 2 et 3 octets.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Nécessite le firmware $version ou une version ultérieure';
  }

  @override
  String get appSettings_channelMinHops =>
      'Renvoyer les messages de canal jusqu\'à ce qu\'ils passent par assez de répéteurs';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Si votre message n\'est pas entendu au retour via assez de répéteurs, renvoyez-le. Utilise plus de temps d\'antenne.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Sauts requis : $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: '1 fois',
    );
    return 'Renvoyer jusqu\'à $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Compter aussi les différents répéteurs proches';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count répéteurs proches différents',
      one: '1 répéteur proche',
    );
    return 'Considérer le message comme envoyé quand $_temp0 le répètent, même si vous ne l\'entendez pas aller plus loin.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Activer le traçage des messages';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Afficher les métadonnées détaillées de routage et de synchronisation des messages';

  @override
  String get appSettings_regionOnHopsLine => 'Région à côté du nombre de sauts';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Afficher la région d\'un message de canal sur la même ligne que son nombre de sauts plutôt qu\'en dessous.';

  @override
  String get appSettings_showCompressionIndicator =>
      'Indicateur de compression';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Afficher une icône sur les messages compressés avec SMAZ.';

  @override
  String get appSettings_notifications => 'Notifications';

  @override
  String get appSettings_enableNotifications => 'Activer les notifications';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Recevoir des notifications pour les messages et les annonces';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Permission de notification refusée';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Bloquées dans ce navigateur. Autorisez les notifications pour ce site dans les paramètres du navigateur';

  @override
  String get notificationHint_title => 'Soyez averti des nouveaux messages';

  @override
  String get notificationHint_body =>
      'Votre navigateur vous demandera d\'autoriser les notifications';

  @override
  String get notificationHint_turnOn => 'Activer';

  @override
  String get appSettings_notificationsEnabled => 'Notifications activées';

  @override
  String get appSettings_notificationsDisabled => 'Notifications désactivées';

  @override
  String get appSettings_messageNotifications => 'Notifications de messages';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Afficher une notification lors de la réception de nouveaux messages';

  @override
  String get appSettings_batteryOptimization => 'Activité en arrière-plan';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Définissez MeshCore Open sur « Ne pas optimiser » dans les paramètres de batterie pour que les messages continuent d\'arriver en arrière-plan';

  @override
  String get appSettings_channelMessageNotifications =>
      'Notifications des messages de canal';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Afficher une notification lors de la réception des messages de canal';

  @override
  String get appSettings_advertisementNotifications =>
      'Notifications d\'annonces';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Afficher une notification lors de la découverte de nouveaux nœuds';

  @override
  String get appLock_title => 'Verrouillage de l’application';

  @override
  String get appLock_enable => 'Verrouiller MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'Demander l’empreinte, le visage ou le code de l’appareil à l’ouverture';

  @override
  String get appLock_delay => 'Verrouiller après';

  @override
  String get appLock_immediately => 'Immédiatement';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '$count minute',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heures',
      one: '$count heure',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'Déverrouiller';

  @override
  String get appLock_reason => 'Déverrouiller MeshCore Open';

  @override
  String get appLock_tooManyAttempts =>
      'Trop de tentatives. Réessayez plus tard.';

  @override
  String get appLock_noScreenLock =>
      'Configurez d’abord un verrouillage d’écran sur cet appareil.';

  @override
  String get appLock_systemAndroid =>
      'Votre appareil peut verrouiller les applications lui-même. Ouvrir ses réglages';

  @override
  String get appLock_systemIos =>
      'Touchez l’icône de l’application de façon prolongée sur l’écran d’accueil, puis choisissez d’exiger Face ID, Touch ID ou votre code. Cela masque aussi les aperçus des notifications.';

  @override
  String get appSettings_messaging => 'Messagerie';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Effacer le chemin après le nombre maximal de tentatives';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Réinitialiser le chemin enregistré du contact lorsque toutes les tentatives d\'envoi échouent';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Les chemins seront effacés si toutes les tentatives d\'envoi échouent';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Les chemins ne seront pas effacés automatiquement.';

  @override
  String get appSettings_autoRouteRotation => 'Rotation automatique du routage';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'À chaque tentative directe, essayer une autre route connue. Les tentatives suivantes sont en Flood. Désactivé : le chemin actuel du contact est conservé.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Rotation automatique du routage activée';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Rotation automatique du routage désactivée';

  @override
  String get appSettings_maxMessageRetries =>
      'Nombre maximal de tentatives d\'envoi';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Nombre de tentatives avant de marquer un message comme ayant échoué.';

  @override
  String appSettings_directRetries(int count) {
    return 'Tentatives directes : $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Nombre d\'essais sur une route connue. Disponible même si la rotation automatique des routes est désactivée.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Tentatives Flood : $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Nombre de Flood. Un Flood utilise plus de temps d\'antenne. Avec la rotation activée, ils suivent les tentatives directes.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Tentatives de connexion : $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Nombre d\'essais de connexion à un répéteur ou à un serveur de salon avant d\'abandonner.';

  @override
  String get appSettings_repeatersAndRooms => 'Répéteurs et salons';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Synchroniser l\'horloge du répéteur à la connexion';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Après une connexion réussie à un répéteur, clock sync est envoyé. Chaque répéteur peut encore choisir Défaut, Activé ou Désactivé.';

  @override
  String get appSettings_loginPasswordAutofocus =>
      'Placer le curseur dans le mot de passe';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'À l\'ouverture d\'une connexion répéteur ou salon, le curseur va dans le mot de passe s\'il est vide. Désactivé laisse la fenêtre visible jusqu\'à ce que vous touchiez le champ.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Réinitialiser les paramètres répéteurs et salons';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Restaure les paramètres de cette section. Les choix enregistrés sur chaque répéteur restent.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Paramètres répéteurs et salons réinitialisés';

  @override
  String get appSettings_ipfsImageLinks => 'Configuration du fournisseur IPFS';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Envoi des images (ou fichiers) par URL via un fournisseur IPFS et passerelle par défaut pour la réception';

  @override
  String get appSettings_loadLinkImages => 'Charger les images des liens';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Afficher les images des liens dans les messages. Charger une image partage votre adresse IP avec le site qui l\'héberge.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Afficher les images des liens dans tous les chats par défaut';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Charger les images des liens dans chaque chat, sauf si vous les avez désactivées dans ce chat. Cela partage votre adresse IP avec les hébergeurs d\'images dans tous les chats.';

  @override
  String get appSettings_publicIpfsGateway => 'Passerelle publique';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Désactivée';

  @override
  String get appSettings_ipfsGatewayCustom => 'Personnalisée (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Fournisseur d\'envoi';

  @override
  String get appSettings_uploadIpfsGateway => 'Passerelle d\'envoi';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Passerelle pour partager une image ou un fichier sous forme de lien URL. Laissez vide pour utiliser le format ipfs:, que d\'autres clients pourraient ne pas ouvrir.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Point de terminaison d\'envoi';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'Le point de terminaison API utilisé pour envoyer les fichiers';

  @override
  String get appSettings_uploadIpfsApiKey => 'Clé API d\'envoi';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'La passerelle publique télécharge les images au format ipfs:. La passerelle d\'envoi sert à générer les liens de partage des images ou fichiers envoyés par URL.';

  @override
  String get appSettings_battery => 'Batterie';

  @override
  String get appSettings_batteryChemistry => 'Chimie de la batterie';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Définir par appareil ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Connectez un appareil pour choisir';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_batteryLipoHv => 'Tension élevée LiPo (3,0-4,35 V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (courbe de décharge)';

  @override
  String get appSettings_batteryFullReference => 'Référence de charge complète';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Non définie, les mesures sont utilisées telles quelles';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV correspondent à 100 %';
  }

  @override
  String get appSettings_batteryFullReferenceSet =>
      'Utiliser la mesure actuelle';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Effacer la référence de charge complète';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Effacer la référence ? Une nouvelle ne peut être prise que juste après une charge complète.';

  @override
  String get appSettings_mapDisplay => 'Affichage de la carte';

  @override
  String get appSettings_showRepeaters => 'Afficher les répéteurs';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Afficher les nœuds répéteurs sur la carte';

  @override
  String get appSettings_showChatNodes => 'Afficher les nœuds de discussion';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Afficher les nœuds de chat sur la carte';

  @override
  String get appSettings_showOtherNodes => 'Afficher d\'autres nœuds';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Afficher d\'autres types de nœuds sur la carte';

  @override
  String get appSettings_showOnlineLinks =>
      'Afficher les connexions de la carte en ligne';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Affiche les lignes de connexion entre les nœuds de la carte en ligne';

  @override
  String get appSettings_useOnlineMapForPaths =>
      'Utiliser la carte en ligne pour les chemins';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Utiliser la position des répéteurs de la carte en ligne pour reconstituer les chemins des messages';

  @override
  String get appSettings_timeFilter => 'Filtre du temps';

  @override
  String get appSettings_timeFilterShowAll => 'Afficher tous les nœuds';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Afficher les nœuds des $hours dernières heures';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtre temporel de la carte';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Afficher les nœuds découverts au cours de :';

  @override
  String get appSettings_allTime => 'Tout le temps';

  @override
  String get appSettings_lastHour => 'Dernière heure';

  @override
  String get appSettings_last6Hours => 'Dernières 6 heures';

  @override
  String get appSettings_last24Hours => 'Dernières 24 heures';

  @override
  String get appSettings_lastWeek => 'La semaine dernière';

  @override
  String get appSettings_rasterTileSource => 'Source de tuiles raster';

  @override
  String get appSettings_stadiaEndpoint => 'Point de terminaison Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Clé API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Requis pour l’utilisation de Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configuré : $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Entrez votre clé API Stadia Maps. Cette application l’utilise pour les requêtes de tuiles raster.';

  @override
  String get appSettings_offlineMapCache => 'Cache de carte hors ligne';

  @override
  String get appSettings_unitsTitle => 'Unités';

  @override
  String get appSettings_unitsMetric => 'Métrique (m/km)';

  @override
  String get appSettings_unitsImperial => 'Impérial (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Aucune zone sélectionnée';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Zone sélectionnée (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Débogage';

  @override
  String get appSettings_appDebugLogging =>
      'Journalisation des débogages de l\'application';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Journaliser les messages de débogage de l\'application pour le dépannage.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Journalisation de débogage de l\'application activée';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Journalisation de débogage de l\'application désactivée';

  @override
  String get contacts_title => 'Contacts';

  @override
  String get contacts_noContacts => 'Aucun contact trouvé.';

  @override
  String get contacts_contactsWillAppear =>
      'Les contacts apparaîtront lorsque les appareils diffuseront leur annonce.';

  @override
  String get contacts_unread => 'Non lu';

  @override
  String get contacts_searchContactsNoNumber => 'Rechercher des contacts...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Rechercher $number$str contacts...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Rechercher $number$str Favoris...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Rechercher $number$str utilisateurs...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Rechercher $number$str Répéteurs...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Rechercher $number$str room server...';
  }

  @override
  String get contacts_noUnreadContacts => 'Aucun contact non lu';

  @override
  String get contacts_noContactsFound => 'Aucun contact ou groupe trouvé.';

  @override
  String get contacts_storageFull =>
      'Le stockage des contacts sur le nœud est plein. Impossible d\'ajouter de nouveaux nœuds tant que des contacts ne sont pas supprimés.';

  @override
  String get contacts_deleteContact => 'Supprimer le contact';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Supprimer $contactName des contacts ?';
  }

  @override
  String get contacts_removeFromContacts => 'Retirer des contacts';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName sera déplacé vers Contacts découverts. L\'historique du chat et la télémétrie seront supprimés.';
  }

  @override
  String get contacts_keepChatHistory => 'Conserver l\'historique du chat';

  @override
  String get contacts_remove => 'Supprimer';

  @override
  String get contacts_removeAutoAddNote =>
      'Votre radio ajoute automatiquement ce type de contact, il reviendra donc à sa prochaine annonce. Désactivez l\'ajout automatique dans les paramètres des contacts pour le garder supprimé.';

  @override
  String get contacts_removeFailed =>
      'La radio n\'a pas confirmé la suppression. Le contact n\'a pas été supprimé.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Découverts à proximité ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Les nœuds que votre radio entend sans les avoir encore ajoutés sont listés dans Contacts découverts';

  @override
  String get contacts_manageRepeater => 'Gérer le répéteur';

  @override
  String get contacts_manageRoom => 'Gérer le room server';

  @override
  String get contacts_roomLogin => 'Connexion au room server';

  @override
  String get contacts_openChat => 'Ouvrir le chat';

  @override
  String get contacts_editGroup => 'Modifier le groupe';

  @override
  String get contacts_deleteGroup => 'Supprimer le groupe';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Supprimer le groupe \"$groupName\" ?';
  }

  @override
  String get contacts_newGroup => 'Nouveau groupe';

  @override
  String get contacts_moreOptions => 'Plus d\'options';

  @override
  String get contacts_searchOpen => 'Rechercher des contacts';

  @override
  String get contacts_searchClose => 'Recherche avancée';

  @override
  String get contacts_groupName => 'Nom du groupe';

  @override
  String get contacts_groupNameRequired => 'Le nom du groupe est obligatoire.';

  @override
  String get contacts_groupNameReserved => 'Ce nom de groupe est réservé';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Le groupe \"$name\" existe déjà.';
  }

  @override
  String get contacts_filterContacts => 'Filtrer les contacts...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Aucun contact ne correspond à votre filtre.';

  @override
  String get contacts_noMembers => 'Aucun membre';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Membres actuels ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Ajouter des contacts';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Retirer $name du groupe';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Ajouter $name au groupe';
  }

  @override
  String get contacts_lastSeenNow => 'À l\'instant';

  @override
  String get contacts_lastSeenNever => 'pas encore entendu';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 heure';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours heures';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 jour';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days jours';
  }

  @override
  String get contact_info => 'Informations de contact';

  @override
  String get contact_settings => 'Paramètres de contact';

  @override
  String get contact_telemetry => 'Télémétrie';

  @override
  String get contact_lastSeen => 'Vu pour la dernière fois';

  @override
  String get contact_clearChat => 'Effacer la conversation';

  @override
  String get contact_teleBase => 'Base de télémétrie';

  @override
  String get contact_teleBaseSubtitle =>
      'Autoriser le partage du niveau de batterie et de la télémétrie de base';

  @override
  String get contact_teleLoc => 'Emplacement de télémétrie';

  @override
  String get contact_teleLocSubtitle =>
      'Autoriser le partage des données de localisation';

  @override
  String get contact_teleEnv => 'Environnement Télémétrie';

  @override
  String get contact_teleEnvSubtitle =>
      'Autoriser le partage des données des capteurs d\'environnement';

  @override
  String get channels_title => 'Canaux';

  @override
  String get channels_noChannelsConfigured => 'Aucun canal configuré';

  @override
  String get channels_addPublicChannel => 'Ajouter un canal public';

  @override
  String get channels_searchChannels => 'Rechercher des canaux...';

  @override
  String get channels_noChannelsFound => 'Aucun canal trouvé';

  @override
  String channels_channelIndex(int index) {
    return 'Canal $index';
  }

  @override
  String get channels_public => 'Public';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Privé';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Rejoindre un canal existant';

  @override
  String get channels_addSectionCreate => 'Créer un nouveau';

  @override
  String get channels_dragToReorder => 'Faites glisser pour réorganiser';

  @override
  String get channels_editChannel => 'Modifier le canal';

  @override
  String get channels_notificationSettings => 'Paramètres des notifications';

  @override
  String get channels_notifyAll => 'Tous les messages';

  @override
  String get channels_notifyMentionsOnly => 'Mentions uniquement';

  @override
  String get channels_notifyNone => 'Désactivé';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notifications : $mode';
  }

  @override
  String get channels_muteChannel => 'Désactiver les notifications du canal';

  @override
  String get channels_unmuteChannel => 'Réactiver les notifications du canal';

  @override
  String get channels_markRead => 'Marquer comme lu';

  @override
  String get channels_markedRead => 'Canal marqué comme lu';

  @override
  String get channels_markAllRead => 'Tout marquer comme lu';

  @override
  String get channels_markAllReadConfirm =>
      'Marquer tous les canaux comme lus ? Cette action est irréversible.';

  @override
  String get channels_deleteChannel => 'Supprimer le canal';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Supprimer \"$name\" ? Cette action est irréversible.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Échec de la suppression du canal \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Canal \"$name\" supprimé';
  }

  @override
  String get channels_addChannel => 'Ajouter un canal';

  @override
  String get channels_channelIndexLabel => 'Index du canal';

  @override
  String get channels_channelName => 'Nom du canal';

  @override
  String get channels_usePublicChannel => 'Utiliser le canal public';

  @override
  String get channels_standardPublicPsk => 'PSK public standard';

  @override
  String get channels_pskHex => 'PSK (Hexadécimal)';

  @override
  String get channels_generateRandomPsk => 'Générer une PSK aléatoire';

  @override
  String get channels_enterChannelName => 'Veuillez entrer un nom de canal';

  @override
  String get channels_pskMustBe32Hex =>
      'La PSK doit contenir 32 caractères hexadécimaux.';

  @override
  String channels_channelAdded(String name) {
    return 'Le canal \"$name\" a été ajouté';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Modifier le Canal $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Paramètres Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Liste des remplacements';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Modifier la configuration JSON des remplacements de caractères';

  @override
  String get channels_cyr2latSettingsDialogHint =>
      'Tableau de remplacement JSON';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON incorrect : $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Le canal \"$name\" a été mis à jour';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Ajouter un profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nom du profil';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Le nom du profil ne peut pas être vide';

  @override
  String get settings_cyr2latProfileAdded => 'Profil ajouté avec succès';

  @override
  String get settings_cyr2latProfileUpdated => 'Profil mis à jour avec succès';

  @override
  String get settings_cyr2latProfileEdit => 'Modifier le profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Supprimer le profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Profil supprimé avec succès';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Êtes-vous sûr de vouloir supprimer le profil \"$name\" ?';
  }

  @override
  String get channels_publicChannelAdded => 'Canal public ajouté';

  @override
  String get channels_noFreeSlots =>
      'Tous les emplacements de canaux sont utilisés';

  @override
  String get channels_sortBy => 'Trier par';

  @override
  String get channels_sortManual => 'Manuel';

  @override
  String get channels_sortAZ => 'A à Z';

  @override
  String get channels_sortLatestMessages => 'Derniers messages';

  @override
  String get channels_sortUnread => 'Non lus';

  @override
  String get channels_createPrivateChannel => 'Créer un Canal Privé';

  @override
  String get channels_createPrivateChannelDesc =>
      'Sécurisé avec une clé secrète.';

  @override
  String get channels_joinPrivateChannel => 'Rejoindre un Canal Privé';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Entrer manuellement une clé secrète.';

  @override
  String get channels_joinPublicChannel => 'Rejoindre le canal public';

  @override
  String get channels_joinPublicChannelDesc =>
      'Tout le monde peut rejoindre ce canal.';

  @override
  String get channels_joinHashtagChannel => 'Rejoindre un Canal Hashtag';

  @override
  String get channels_joinHashtagChannelDesc =>
      'N\'importe qui peut rejoindre les canaux #hashtag.';

  @override
  String get channels_scanQrCode => 'Scanner un QR code';

  @override
  String get channels_scanQrCodeComingSoon => 'Bientôt disponible';

  @override
  String get channels_scanQrCodeDesc =>
      'Rejoignez un canal ou une communauté avec son QR code.';

  @override
  String get channels_scanQrInstructions =>
      'Pointez la caméra vers un QR code de canal ou de communauté';

  @override
  String get channels_invalidQrCode =>
      'Ce n\'est pas un QR code de canal ou de communauté MeshCore';

  @override
  String get channels_qrAddFailed =>
      'Impossible d\'ajouter le canal ou de rejoindre la communauté';

  @override
  String get channels_joinChannelTitle => 'Rejoindre le canal';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Ajouter \"$name\" à votre radio ?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" est déjà sur votre radio';
  }

  @override
  String get channels_enterHashtag => 'Entrez le hashtag';

  @override
  String get channels_hashtagHint => 'ex. #equipe';

  @override
  String channels_regionSetTo(String region) {
    return 'Région : $region';
  }

  @override
  String get channels_regionNotSet => 'Région : aucune';

  @override
  String get channels_regionSelect_Title => 'Choisissez une région';

  @override
  String get channels_clearRegion => 'Zone dégagée';

  @override
  String get channels_regionDefaultSuffix => '(par défaut)';

  @override
  String get channels_regionRadioDefaultSuffix => '(défaut de la radio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Cette radio envoie les floods sans région dans sa région par défaut : $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Les messages flood de ce canal ne seront relayés que par les répéteurs de la région sélectionnée.';

  @override
  String get channels_regionEmpty => 'Aucune région pour le moment.';

  @override
  String get channels_manageRegions => 'Gérer les régions';

  @override
  String get chat_noMessages => 'Aucun message pour le moment';

  @override
  String get chatSearch_tooltip => 'Rechercher des messages';

  @override
  String get chatSearch_hint => 'Rechercher des messages';

  @override
  String get chatSearch_close => 'Fermer la recherche';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats',
      one: '1 résultat',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Aucun message correspondant';

  @override
  String get chatSearch_noResultsHint =>
      'Essayez un autre mot ou vérifiez l\'orthographe';

  @override
  String get chatSearch_jumpFailed =>
      'Impossible de trouver ce message dans la discussion';

  @override
  String get chat_sendMessage => 'Envoyer un message';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Envoyer un message à $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Envoyer un message pour commencer';

  @override
  String get chat_originalMessageNotFound => 'Message d\'origine non trouvé';

  @override
  String chat_replyingTo(String name) {
    return 'Répondre à $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Répondre à $name';
  }

  @override
  String get chat_location => 'Emplacement';

  @override
  String get chat_typeMessage => 'Saisir un message...';

  @override
  String get chat_futureTimestampWarning =>
      'L\'heure de ce message est dans le futur, l\'horloge de l\'expéditeur est peut-être incorrecte. Il est affiché dans l\'ordre d\'arrivée.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Message trop long (max $maxBytes octets).';
  }

  @override
  String get chat_messageCopied => 'Message copié';

  @override
  String get chat_messageDeleted => 'Message supprimé';

  @override
  String get chat_bookmark => 'Mettre en favori';

  @override
  String get chat_removeBookmark => 'Retirer des favoris';

  @override
  String get chat_showBookmarks => 'Afficher les favoris';

  @override
  String get bookmarks_title => 'Favoris';

  @override
  String get bookmarks_empty => 'Aucun message en favori';

  @override
  String get bookmarks_channel => 'Canal';

  @override
  String get bookmarks_contact => 'Contact';

  @override
  String get bookmarks_remove => 'Retirer des favoris';

  @override
  String get bookmarks_removeConfirmTitle => 'Retirer le favori';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Retirer ce message de vos favoris ?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Retirer les favoris';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Retirer $count messages de vos favoris ?';
  }

  @override
  String get chat_selectMessages => 'Sélectionner des messages';

  @override
  String chat_selectedCount(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String get chat_selectAll => 'Tout sélectionner';

  @override
  String get chat_clearSelection => 'Effacer la sélection';

  @override
  String get chat_deleteSelectedTitle => 'Supprimer les messages ?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count messages de cet appareil ?',
      one: 'Supprimer 1 message de cet appareil ?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages supprimés',
      one: '1 message supprimé',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages marqués comme spam',
      one: '1 message marqué comme spam',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages marqués comme pas un spam',
      one: '1 message marqué comme pas un spam',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Nouvelle tentative d\'envoi du message';

  @override
  String chat_retryCount(int current, int max) {
    return 'Essai $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Sélectionner une action d’envoi';

  @override
  String get chat_sendGif => 'Envoyer un GIF';

  @override
  String get chat_shareMyLocation => 'Partager ma position';

  @override
  String get chat_noRadioLocation => 'Votre radio n\'a pas de position définie';

  @override
  String get chat_removeGif => 'Supprimer le GIF';

  @override
  String get chat_cancelReply => 'Annuler la réponse';

  @override
  String get chat_sendImageLora =>
      'Envoyer une image basse résolution par radio';

  @override
  String get chat_sendImageIpfs => 'Envoyer une image ou un fichier via IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Échec de l\'envoi IPFS : $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Configurez d\'abord un fournisseur d\'envoi IPFS dans les paramètres de l\'app.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'Le fichier sélectionné est vide.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'Le point de terminaison d\'envoi IPFS doit être une adresse complète http:// ou https://. Vérifiez-le dans les paramètres de l\'app.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata nécessite une clé API ou un JWT. Ajoutez-le dans les paramètres de l\'app.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase nécessite un jeton API. Ajoutez-le dans les paramètres de l\'app.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Le point de terminaison d\'envoi Kubo doit se terminer par /api/v0/add. Vérifiez-le dans les paramètres de l\'app.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Pas assez de place pour le lien de l\'image. Raccourcissez votre message, puis réessayez.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Lien de l\'image ajouté, mais le message est maintenant trop long. Raccourcissez-le avant l\'envoi.';

  @override
  String get chat_imagePickFailed => 'Impossible d\'ouvrir cette image';

  @override
  String get chat_receivedGif => 'Reçu un GIF';

  @override
  String get chat_reply => 'Répondre';

  @override
  String get chat_resend => 'Renvoyer';

  @override
  String get chat_resendSelectedTitle => 'Renvoyer les messages ?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Renvoyer les $count messages sortants sélectionnés à ce contact ?',
      one: 'Renvoyer le message sortant sélectionné à ce contact ?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Ajouter une réaction';

  @override
  String get chat_me => 'Moi';

  @override
  String get reaction_report => 'Réactions emoji';

  @override
  String get emojiCategorySmileys => 'Émojis';

  @override
  String get emojiCategoryGestures => 'Gestes';

  @override
  String get emojiCategoryHearts => 'Cœurs';

  @override
  String get emojiCategoryObjects => 'Objets';

  @override
  String get gifPicker_title => 'Choisir un GIF';

  @override
  String get gifPicker_searchHint => 'Rechercher des GIF...';

  @override
  String get gifPicker_poweredBy => 'Propulsé par GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Aucun GIF trouvé';

  @override
  String get gifPicker_failedLoad => 'Impossible de charger les GIFs';

  @override
  String get gifPicker_failedSearch => 'Recherche de GIFs échouée';

  @override
  String get gifPicker_noInternet => 'Aucune connexion internet';

  @override
  String get debugLog_appTitle => 'Journal de débogage de l\'application';

  @override
  String get debugLog_bleTitle => 'Journal de débogage BLE';

  @override
  String get debugLog_copyLog => 'Copier le journal';

  @override
  String get debugLog_clearLog => 'Effacer le journal';

  @override
  String get debugLog_copied => 'Journal de débogage copié';

  @override
  String get debugLog_bleCopied => 'Journal BLE copié';

  @override
  String get debugLog_noEntries => 'Aucun journal de débogage pour le moment.';

  @override
  String get debugLog_enableInSettings =>
      'Activer le débogage de l\'application dans les paramètres';

  @override
  String get debugLog_frames => 'Cadres';

  @override
  String get debugLog_rawLogRx => 'Enregistrement brut - RX';

  @override
  String get debugLog_noBleActivity =>
      'Pas d\'activité BLE enregistrée pour le moment.';

  @override
  String debugFrame_length(int count) {
    return 'Longueur du cadre : $count octets';
  }

  @override
  String debugFrame_command(String value) {
    return 'Commande : 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Message :';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Clé publique de destination : $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Timestamp : $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Indicateurs : 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Type de texte : $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Texte brut';

  @override
  String debugFrame_text(String text) {
    return '- Texte : \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Dump hexadécimal :';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sauts',
      one: 'saut',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Supprimer le chemin';

  @override
  String get chat_noPathHistoryYet =>
      'Aucun historique de parcours disponible.\nEnvoyez un message pour découvrir les parcours.';

  @override
  String get chat_pathCleared =>
      'Chemin effacé. Le prochain message redécouvrira la route.';

  @override
  String get chat_fullPath => 'Chemin complet';

  @override
  String get routing_title => 'Routage';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Manuel';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeAutoHint =>
      'Sélectionne automatiquement le meilleur chemin connu, et utilise le flood si aucun chemin n\'est connu.';

  @override
  String get routing_modeFloodHint =>
      'Diffusion via tous les répéteurs. La méthode la plus fiable, mais qui utilise plus de temps d\'antenne.';

  @override
  String get routing_modeManualHint =>
      'Envoie toujours selon le chemin exact que vous avez défini.';

  @override
  String get routing_modeDirectHint =>
      'Envoie toujours directement à ce contact, sans relais. À utiliser quand il est à portée radio.';

  @override
  String get routing_currentRoute => 'Route actuelle';

  @override
  String get routing_directNoHops => 'Direct — sans relais';

  @override
  String get routing_noPathYet =>
      'Aucun chemin pour le moment. Le prochain message passera en flood jusqu\'à ce qu\'une route soit découverte.';

  @override
  String get routing_floodBroadcast => 'Diffusion via tous les répéteurs';

  @override
  String get routing_editPath => 'Modifier le chemin';

  @override
  String get routing_forgetPath => 'Oublier le chemin';

  @override
  String get routing_knownPaths => 'Chemins connus';

  @override
  String get routing_knownPathsHint => 'Touchez un chemin pour l\'utiliser.';

  @override
  String get routing_inUse => 'En cours d\'utilisation';

  @override
  String get routing_qualityStrong => 'Premier saut fort';

  @override
  String get routing_qualityGood => 'Premier saut correct';

  @override
  String get routing_qualityFair => 'Premier saut moyen';

  @override
  String get routing_qualityWorked => 'A déjà fonctionné';

  @override
  String get routing_qualityFlood => 'Entendu via flood';

  @override
  String get routing_qualityUntested => 'Non testé';

  @override
  String routing_lastWorked(String when) {
    return 'a fonctionné $when';
  }

  @override
  String get routing_neverWorked => 'jamais confirmé';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes livrés, $failures échoués';
  }

  @override
  String get routing_floodDelivery => 'Livraison flood';

  @override
  String get pathEditor_title => 'Créer un chemin';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count sur 64 sauts';
  }

  @override
  String get pathEditor_noHops =>
      'Aucun saut pour le moment. Touchez les répéteurs ci-dessous pour les ajouter dans l\'ordre, ou enregistrez sans saut pour envoyer directement.';

  @override
  String get pathEditor_addHops => 'Ajouter les sauts dans l\'ordre';

  @override
  String get pathEditor_searchRepeaters => 'Rechercher des répétiteurs';

  @override
  String get pathEditor_advancedHex => 'Avancé : chemin hexadécimal brut';

  @override
  String get pathEditor_hexLabel => 'Préfixes hexadécimaux';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count caractères hexadécimaux par saut, séparés par des virgules.';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Invalide : $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximum 64 sauts';

  @override
  String get pathEditor_usePath => 'Utiliser ce chemin';

  @override
  String get pathEditor_removeHop => 'Supprimer le saut';

  @override
  String get pathEditor_unknownHop => 'Répéteur non identifié';

  @override
  String get chat_pathSavedLocally =>
      'Sauvegardé localement. Connectez-vous pour synchroniser.';

  @override
  String get chat_pathDeviceConfirmed => 'Appareil confirmé.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'L\'appareil n\'a pas encore été confirmé.';

  @override
  String get chat_type => 'Type';

  @override
  String get chat_path => 'Chemin';

  @override
  String get chat_viewPathOnMap => 'Voir le chemin sur la carte';

  @override
  String get chat_publicKey => 'Clé publique';

  @override
  String get chat_floodForced => 'Flood (forcé)';

  @override
  String get chat_directForced => 'Direct (forcé)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sauts (forcés)',
      one: 'saut (forcé)',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_floodAuto => 'Flood (auto)';

  @override
  String get chat_direct => 'Direct';

  @override
  String get chat_poiShared => 'Point d\'intérêt partagé';

  @override
  String get contactShare_headerOutgoing => 'Vous avez partagé un contact';

  @override
  String get contactShare_headerIncoming => 'A partagé un contact';

  @override
  String get contactShare_add => 'Ajouter le contact';

  @override
  String get contactShare_adding => 'Ajout du contact...';

  @override
  String get contactShare_saved => 'Enregistré';

  @override
  String get contactShare_addAgain => 'Ajouter à nouveau';

  @override
  String get contactShare_isYou => 'C\'est vous';

  @override
  String get contactShare_shareAction => 'Partager le contact';

  @override
  String get contactShare_pickerTitle => 'Partager un contact';

  @override
  String get contactShare_myContact => 'Mon contact';

  @override
  String get contactShare_searchHint => 'Rechercher des contacts';

  @override
  String get contactShare_noContacts => 'Aucun contact trouvé';

  @override
  String contactShare_preview(String name) {
    return 'Contact partagé : $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'A partagé un contact : $name';
  }

  @override
  String chat_unread(int count) {
    return 'Non lu : $count';
  }

  @override
  String get chat_markAsUnread => 'Signaler comme non lu';

  @override
  String get chat_newMessages => 'Nouveaux messages';

  @override
  String get chat_today => 'Aujourd\'hui';

  @override
  String get chat_yesterday => 'Hier';

  @override
  String get chat_openLink => 'Ouvrir le lien ?';

  @override
  String get chat_openLinkConfirmation =>
      'Voulez-vous ouvrir ce lien dans votre navigateur ?';

  @override
  String get chat_open => 'Ouvrir';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Impossible d\'ouvrir le lien : $url';
  }

  @override
  String get chat_invalidLink => 'Format de lien invalide';

  @override
  String get map_title => 'Carte des nœuds';

  @override
  String get map_searchHint => 'Rechercher par nom ou ID de nœud';

  @override
  String get map_activity => 'Activité';

  @override
  String get map_online => 'En ligne';

  @override
  String get map_recent => 'Récents';

  @override
  String get map_stale => 'Rancide';

  @override
  String get map_visible => 'Visible';

  @override
  String get map_hidden => 'Masqué';

  @override
  String get map_centerOnNode => 'Centrer sur le nœud';

  @override
  String get map_centerOnMe => 'Centrer sur ma localisation';

  @override
  String get map_details => 'Détails';

  @override
  String map_contactRemoved(String name) {
    return '$name retiré des contacts';
  }

  @override
  String get map_noGps => 'Aucun GPS';

  @override
  String get map_noResults => 'Aucun nœud correspondant';

  @override
  String get map_lineOfSight => 'Ligne de vue';

  @override
  String get map_losScreenTitle => 'Ligne de vue';

  @override
  String get map_noNodesWithLocation =>
      'Aucun nœud avec des données de localisation';

  @override
  String get map_noNodesLocationHint =>
      'Aucun nœud avec une localisation récente. Élargissez le filtre temporel ou définissez votre localisation dans Paramètres.';

  @override
  String get map_nodesNeedGps =>
      'Les nœuds doivent partager leurs coordonnées GPS\npour apparaître sur la carte.';

  @override
  String map_nodesCount(int count) {
    return 'Nœuds : $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Épingles : $count';
  }

  @override
  String get map_chat => 'Conversation';

  @override
  String get map_repeater => 'Répéteur';

  @override
  String get map_room => 'Room server';

  @override
  String get map_sensor => 'Capteur';

  @override
  String get map_pinDm => 'Épingle (DM)';

  @override
  String get map_pinPrivate => 'Épingle (privé)';

  @override
  String get map_pinPublic => 'Épingle (public)';

  @override
  String get map_lastSeen => 'Vu pour la dernière fois';

  @override
  String get map_from => 'Depuis';

  @override
  String get map_source => 'Source';

  @override
  String get map_flags => 'Drapeaux';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Chemin';

  @override
  String get map_location => 'Localisation';

  @override
  String get map_estLocation => 'Localisation estimée';

  @override
  String get map_publicKey => 'Clé publique';

  @override
  String get map_publicKeyPrefixHint => 'p. ex. ab12';

  @override
  String get map_shareMarkerHere => 'Partager le marqueur ici';

  @override
  String get map_setAsMyLocation => 'Définir comme ma localisation';

  @override
  String get map_pinLabel => 'Libellé de l\'épingle';

  @override
  String get map_label => 'Étiquette';

  @override
  String get map_labelUpdateHint =>
      'Utiliser la même étiquette qu’avant mettra à jour le marqueur pour les destinataires utilisant MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Point d\'intérêt';

  @override
  String get map_sendToContact => 'Envoyer au contact';

  @override
  String get map_sendToChannel => 'Envoyer sur le canal';

  @override
  String get map_noChannelsAvailable => 'Aucun canal disponible';

  @override
  String get map_publicLocationShare => 'Partage public de localisation';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Vous êtes sur le point de partager une localisation dans $channelLabel. Ce canal est public et toute personne disposant de la PSK peut la voir.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Connectez-vous à un appareil pour partager des marqueurs';

  @override
  String get map_filterNodes => 'Filtrer les nœuds';

  @override
  String get map_nodeTypes => 'Types de nœuds';

  @override
  String get map_chatNodes => 'Nœuds de chat';

  @override
  String get map_repeaters => 'Répéteurs';

  @override
  String get map_otherNodes => 'Autres nœuds';

  @override
  String get map_showOnlineLinks =>
      'Afficher les connexions de la carte en ligne';

  @override
  String get map_showOverlaps => 'Chevauchements de clés de répéteur';

  @override
  String get map_keyPrefix => 'Préfixe de clé';

  @override
  String get map_filterByKeyPrefix => 'Filtrer par préfixe de clé';

  @override
  String get map_publicKeyPrefix => 'Préfixe de clé publique';

  @override
  String get map_markers => 'Marqueurs';

  @override
  String get map_showSharedMarkers => 'Afficher les marqueurs partagés';

  @override
  String get map_showGuessedLocations =>
      'Afficher les emplacements estimés des nœuds';

  @override
  String get map_clusterNodes => 'Grouper les nœuds à proximité';

  @override
  String get map_groupChip => 'Grouper';

  @override
  String get map_clusterNodesSubtitle =>
      'En zoom arrière, afficher les nœuds à proximité dans un seul cercle numéroté';

  @override
  String get map_showDiscoveryContacts => 'Afficher les contacts de découverte';

  @override
  String get map_guessedLocation => 'Localisation estimée';

  @override
  String get map_lastSeenTime => 'Vu pour la dernière fois';

  @override
  String get map_sharedPin => 'Épingle partagée';

  @override
  String get map_sharedAt => 'Partagé';

  @override
  String get map_joinRoom => 'Rejoindre le room server';

  @override
  String get map_manageRepeater => 'Gérer le répéteur';

  @override
  String get map_manageServer => 'Gérer le room server';

  @override
  String get map_tapToAdd =>
      'Appuyez sur les nœuds pour les ajouter au chemin.';

  @override
  String get map_runTrace => 'Exécuter la traçage de chemin';

  @override
  String get map_runTraceWithReturnPath => 'Revenir sur le même chemin.';

  @override
  String get map_removeLast => 'Supprimer le dernier';

  @override
  String get map_pathTraceCancelled => 'Traçage de chemin annulé';

  @override
  String get map_pathTraceAddMoreHint =>
      'Touchez d\'autres nœuds pour ajouter des sauts, choisissez le retour de la trace, puis touchez Lancer le traçage de chemin.';

  @override
  String get map_pathTraceModeRoundTrip => 'Aller-retour';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'La trace passe par ces sauts et revient par le même chemin.';

  @override
  String get map_pathTraceModeAsEntered => 'Tel que saisi';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'La trace suit exactement ces sauts. Ajoutez vous-même les sauts du retour.';

  @override
  String get map_pathTraceViewLast => 'Voir le dernier résultat';

  @override
  String get manualTrace_menuItem => 'Traçage de chemin par hachages';

  @override
  String get manualTrace_inputLabel => 'Hachages des répéteurs';

  @override
  String manualTrace_helper(String example) {
    return 'Exemple : $example. Séparez par des virgules ou des espaces.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Sauts ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Nœud inconnu';

  @override
  String get manualTrace_enterHashes => 'Saisissez les hachages';

  @override
  String get manualTrace_run => 'Lancer le traçage de chemin';

  @override
  String get manualTrace_notConnected =>
      'Connectez-vous à une radio pour lancer une trace';

  @override
  String get manualTrace_errorInvalidHex =>
      'Seuls les caractères hexadécimaux (0-9, A-F) sont autorisés';

  @override
  String get manualTrace_errorOddLength =>
      'Chaque hachage doit avoir un nombre pair de caractères hexadécimaux, correspondant à la taille du saut';

  @override
  String get manualTrace_errorMixedWidths =>
      'Tous les hachages doivent avoir la même longueur';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Les hachages doivent faire 1, 2 ou 3 octets (2, 4 ou 6 caractères hexadécimaux)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Le chemin est trop long (maximum $max octets)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Trop de sauts à tracer en une seule requête. Retirez des sauts ou choisissez « Tel que saisi ».';

  @override
  String get mapCache_title => 'Cache de carte hors ligne';

  @override
  String get mapCache_selectAreaFirst =>
      'Sélectionnez d\'abord une zone à mettre en cache';

  @override
  String get mapCache_noTilesToDownload =>
      'Aucune tuile à télécharger pour cette zone.';

  @override
  String get mapCache_downloadTilesTitle => 'Télécharger les tuiles';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Télécharger $count tuiles pour une utilisation hors ligne ?';
  }

  @override
  String get mapCache_downloadAction => 'Télécharger';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count tuiles mises en cache';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded tuiles mises en cache ($failed en échec)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Effacer le cache hors ligne';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Supprimer toutes les tuiles de carte mises en cache ?';

  @override
  String get mapCache_offlineCacheCleared =>
      'Le cache hors ligne a été effacé.';

  @override
  String get mapCache_noAreaSelected => 'Aucune zone sélectionnée';

  @override
  String get mapCache_cacheArea => 'Zone à mettre en cache';

  @override
  String get mapCache_useCurrentView => 'Utiliser la vue actuelle';

  @override
  String get mapCache_zoomRange => 'Plage de zoom';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Estimation des tuiles : $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return '$completed / $total téléchargées';
  }

  @override
  String get mapCache_downloadTilesButton => 'Télécharger les tuiles';

  @override
  String get mapCache_clearCacheButton => 'Vider le cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Téléchargements échoués : $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Tuiles en cache';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Résumé des tuiles en cache';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Les téléchargements hors ligne en masse sont désactivés pour $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Les téléchargements hors ligne en masse sont désactivés pour $source dans cette configuration de l\'application.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Source : $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Tuiles en cache pour la source : $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'En cache dans la zone/le zoom sélectionné : $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Taille approx. du cache : $size';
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
  String get time_justNow => 'Maintenant';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minutes auparavant';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h auparavant';
  }

  @override
  String time_daysAgo(int days) {
    return '$days jours avant';
  }

  @override
  String get time_hour => 'heure';

  @override
  String get time_hours => 'heures';

  @override
  String get time_day => 'jour';

  @override
  String get time_days => 'jours';

  @override
  String get time_week => 'semaine';

  @override
  String get time_weeks => 'semaines';

  @override
  String get time_month => 'mois';

  @override
  String get time_months => 'mois';

  @override
  String get time_minutes => 'minutes';

  @override
  String get time_allTime => 'Tout le temps';

  @override
  String get dialog_disconnect => 'Déconnecter';

  @override
  String get dialog_disconnectConfirm =>
      'Êtes-vous sûr de vouloir vous déconnecter de cet appareil ?';

  @override
  String get login_repeaterLogin => 'Connexion au répéteur';

  @override
  String get login_roomLogin => 'Connexion au room server';

  @override
  String get login_password => 'Mot de passe';

  @override
  String get login_enterPassword => 'Entrez votre mot de passe';

  @override
  String get login_showPassword => 'Afficher le mot de passe';

  @override
  String get login_hidePassword => 'Masquer le mot de passe';

  @override
  String get login_savePassword => 'Sauvegarder le mot de passe';

  @override
  String get login_savePasswordSubtitle =>
      'Le mot de passe sera enregistré sur cet appareil';

  @override
  String get login_repeaterDescription =>
      'Entrez le mot de passe du répéteur pour accéder aux paramètres et à l\'état.';

  @override
  String get login_roomDescription =>
      'Entrez le mot de passe de la pièce pour accéder aux paramètres et à l\'état.';

  @override
  String get login_advanced => 'Avancé';

  @override
  String get login_routing => 'Redirection';

  @override
  String get login_routingMode => 'Mode de routage';

  @override
  String get login_autoUseSavedPath => 'Auto (utiliser le chemin sauvegardé)';

  @override
  String get login_forceFloodMode => 'Mode flood forcé';

  @override
  String get login_managePaths => 'Gérer les chemins';

  @override
  String get login_login => 'Connexion';

  @override
  String login_attempt(int current, int max) {
    return 'Essayer $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Connexion échouée : $error';
  }

  @override
  String get login_failedMessage =>
      'Connexion échouée. Soit le mot de passe est incorrect, soit le relais est injoignable.';

  @override
  String get common_reload => 'Recharger';

  @override
  String get common_clear => 'Effacer';

  @override
  String get common_reset => 'Réinitialiser';

  @override
  String get common_clearSearch => 'Effacer la recherche';

  @override
  String get path_currentPathLabel => 'Chemin actuel';

  @override
  String get path_noRepeatersFound => 'Aucun répéteur ou room server trouvé.';

  @override
  String get repeater_management => 'Gestion des répéteurs';

  @override
  String get room_management => 'Gestion du room server';

  @override
  String get repeater_guest => 'Informations sur les répéteurs';

  @override
  String get room_guest => 'Informations sur le serveur';

  @override
  String get repeater_managementTools => 'Outils de Gestion';

  @override
  String get repeater_guestTools => 'Outils pour les invités';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'INVITÉ';

  @override
  String get repeater_status => 'État';

  @override
  String get repeater_statusSubtitle =>
      'Afficher l\'état, les statistiques et les voisins du répéteur';

  @override
  String get repeater_telemetry => 'Télémetrie';

  @override
  String get repeater_telemetrySubtitle =>
      'Afficher la télémétrie des capteurs et les statistiques du système';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Envoyer des commandes au répéteur';

  @override
  String get repeater_neighbors => 'Voisins';

  @override
  String get repeater_neighborsSubtitle => 'Afficher les voisins Zero Hop.';

  @override
  String get repeater_settings => 'Paramètres';

  @override
  String get repeater_settingsSubtitle =>
      'Configurer les paramètres du répéteur';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Synchronisation de l\'horloge après la connexion';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Défaut suit Répéteurs et salons dans les paramètres. Activé et Désactivé ne concernent que ce répéteur.';

  @override
  String get repeater_clockSyncDefault => 'Défaut';

  @override
  String get repeater_clockSyncOn => 'Activé';

  @override
  String get repeater_clockSyncOff => 'Désactivé';

  @override
  String get repeater_statusTitle => 'État du répéteur';

  @override
  String get repeater_routingMode => 'Mode de routage';

  @override
  String get repeater_refresh => 'Rafraîchir';

  @override
  String get repeater_statusRequestTimeout =>
      'Demande de statut délai dépassé.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Erreur lors du chargement du statut : $error';
  }

  @override
  String get repeater_systemInformation => 'Informations Système';

  @override
  String get repeater_battery => 'Batterie';

  @override
  String get repeater_clockAtLogin => 'Horloge (au démarrage)';

  @override
  String get repeater_uptime => 'Disponibilité';

  @override
  String get repeater_queueLength => 'Longueur de la file d\'attente';

  @override
  String get repeater_debugFlags => 'Marqueurs de débogage';

  @override
  String get repeater_radioStatistics => 'Statistiques Radio';

  @override
  String get repeater_lastRssi => 'Dernier RSSI';

  @override
  String get repeater_lastSnr => 'Dernier SNR';

  @override
  String get repeater_noiseFloor => 'Niveau de Bruit';

  @override
  String get repeater_txAirtime => 'Temps d\'antenne TX';

  @override
  String get repeater_rxAirtime => 'Temps d\'antenne RX';

  @override
  String get repeater_chanUtil => 'Utilisation du canal';

  @override
  String get repeater_packetStatistics => 'Statistiques des paquets';

  @override
  String get repeater_sent => 'Envoyé';

  @override
  String get repeater_received => 'Reçu';

  @override
  String get repeater_duplicates => 'Doublons';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days jours ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Total : $total, Flood : $flood, Direct : $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Total : $total, Flood : $flood, Direct : $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood : $flood, Direct : $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Total : $total';
  }

  @override
  String get repeater_settingsTitle => 'Paramètres du répéteur';

  @override
  String get repeater_basicSettings => 'Paramètres de base';

  @override
  String get repeater_repeaterName => 'Nom du répéteur';

  @override
  String get repeater_repeaterNameHelper => 'Afficher le nom de ce répéteur';

  @override
  String get repeater_adminPassword => 'Mot de passe Administrateur';

  @override
  String get repeater_adminPasswordHelper => 'Mot de passe d\'accès complet';

  @override
  String get repeater_guestPassword => 'Mot de passe invité';

  @override
  String get repeater_guestPasswordHelper =>
      'Accès en lecture seule avec mot de passe';

  @override
  String get repeater_radioSettings => 'Paramètres Radio';

  @override
  String get repeater_frequencyMhz => 'Fréquence (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX Puissance';

  @override
  String get repeater_txPowerHelper => '1 à 30 dBm';

  @override
  String get repeater_bandwidth => 'Bande passante';

  @override
  String get repeater_spreadingFactor => 'Facteur de répartition (SF)';

  @override
  String get repeater_codingRate => 'Taux de codage (CR)';

  @override
  String get repeater_locationSettings => 'Paramètres de localisation';

  @override
  String get repeater_latitude => 'Latitude';

  @override
  String get repeater_latitudeHelper =>
      'Degrés décimaux (par exemple, 37.7749)';

  @override
  String get repeater_longitude => 'Longitude';

  @override
  String get repeater_longitudeHelper =>
      'Degrés décimaux (par exemple, -122,4194)';

  @override
  String get repeater_features => 'Fonctionnalités';

  @override
  String get repeater_packetForwarding => 'Mode répéteur';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Activer le répéteur pour transmettre des paquets';

  @override
  String get repeater_guestAccess => 'Accès Invité';

  @override
  String get repeater_guestAccessSubtitle =>
      'Autoriser l\'accès invité en lecture seule';

  @override
  String get repeater_privacyMode => 'Mode de confidentialité';

  @override
  String get repeater_privacyModeSubtitle =>
      'Masquer le nom et la localisation dans les annonces';

  @override
  String get repeater_advertisementSettings => 'Paramètres d\'annonces';

  @override
  String get repeater_localAdvertInterval =>
      'Intervalle des annonces Locale (0 saut)';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get repeater_floodAdvertInterval => 'Intervalle des annonces flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours heures';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Intervalle d\'annonces cryptées';

  @override
  String get repeater_dangerZone => 'Zone dangereuse';

  @override
  String get repeater_rebootRepeater => 'Redémarrer Répéteur';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Réinitialiser l\'appareil répéteur';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Êtes-vous sûr de vouloir redémarrer ce répéteur ?';

  @override
  String get repeater_regenerateIdentityKey => 'Ré générer la clé d\'identité';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Générer une nouvelle paire de clés publique/privée';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Cela générera une nouvelle identité pour le répéteur. Continuer ?';

  @override
  String get repeater_eraseFileSystem => 'Supprimer le système de fichiers';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formater le système de fichiers du répéteur';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'AVERTISSEMENT : Cela effacera toutes les données du répéteur. Cela ne peut pas être annulé !';

  @override
  String get repeater_eraseSerialOnly =>
      'Erase n\'est disponible que via la console série.';

  @override
  String repeater_commandSent(String command) {
    return 'Commande envoyée : $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Erreur lors de l\'envoi de la commande : $error';
  }

  @override
  String get repeater_confirm => 'Confirmer';

  @override
  String get repeater_settingsSaved =>
      'Les paramètres ont été enregistrés avec succès.';

  @override
  String get repeater_rxGain => 'Augmentation du rendement de RX';

  @override
  String get repeater_rxGainHelper =>
      'Meilleure sensibilité, consommation de courant plus élevée (uniquement pour les modèles SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Plusieurs accusés de réception';

  @override
  String get repeater_multiAcksSubtitle =>
      'Valider les messages via plusieurs chemins pour une meilleure livraison.';

  @override
  String get repeater_networkHealth => 'Santé du réseau';

  @override
  String get repeater_loopDetect => 'Détection de boucles';

  @override
  String get repeater_loopDetectHelper =>
      'Ignore les paquets flood qui semblent former des boucles de routage';

  @override
  String get repeater_loopDetectOff => 'Désactivé';

  @override
  String get repeater_loopDetectMinimal => 'Minimal';

  @override
  String get repeater_loopDetectModerate => 'Modéré';

  @override
  String get repeater_loopDetectStrict => 'Strict';

  @override
  String get repeater_dutyCycle => 'Cycle de fonctionnement';

  @override
  String get repeater_dutyCycleHelper =>
      'Pourcentage maximal de temps d\'antenne';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informations sur le propriétaire';

  @override
  String get repeater_ownerInfoHelper =>
      'Métadonnées publiques pour cet appareil';

  @override
  String get repeater_floodMax => 'Nombre maximal de sauts en flood';

  @override
  String get repeater_floodMaxHelper =>
      'Nombre maximal de sauts qu\'un paquet flood peut parcourir (0-64)';

  @override
  String get repeater_advancedSettings => 'Avancé';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Réglages avancés pour les opérateurs expérimentés';

  @override
  String get repeater_pathHashMode => 'Taille du hachage d\'ID';

  @override
  String get repeater_pathHashModeHelper =>
      'Octets utilisés pour encoder l\'ID de ce routeur dans les balises de détection de flux/boucles. 0 = 1 octet (256 ID, jusqu\'à 64 sauts), 1 = 2 octets (65 000 ID, jusqu\'à 32 sauts), 2 = 3 octets (16 millions d\'ID, jusqu\'à 21 sauts). Les versions 1.13 et antérieures utilisent des chemins multi-octets ; à partir de la version 1.14, cela n\'est plus nécessaire.';

  @override
  String get repeater_keySettings => 'Modifier les clés d\'identité';

  @override
  String get repeater_keySettingsSubtitle =>
      'Modifier la paire de clés publique/privée';

  @override
  String get repeater_prvKey => 'Clé privée';

  @override
  String get repeater_prvKeyHelper =>
      'Une nouvelle clé privée pour le répéteur, une chaîne hexadécimale de 128 caractères.';

  @override
  String get repeater_generatePrvKey => 'Générez une paire de clés aléatoire';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Arrêter la recherche de la paire de clés';

  @override
  String get repeater_pubKey => 'Clé publique';

  @override
  String get repeater_pubKeyHelper =>
      'Voici la clé publique associée à la clé privée générée. Vous ne pouvez pas la définir directement.';

  @override
  String get repeater_pubKeyPrefix => 'Préfixe souhaité';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Trouvez une clé publique qui commence par ces chiffres hexadécimaux. Nombre de tentatives nécessaires : $tries.';
  }

  @override
  String get repeater_txDelay => 'Délai de transmission en flood';

  @override
  String get repeater_txDelayHelper =>
      'Intervalle de retransmission pour le trafic flood, en multipliant le temps d\'émission des paquets (0-2, valeur par défaut : 0,5). Une valeur plus élevée réduit les collisions, mais ralentit la transmission.';

  @override
  String get repeater_directTxDelay => 'Délai de transmission direct';

  @override
  String get repeater_directTxDelayHelper =>
      'Intervalle de retransmission pour le trafic direct (non flood), en multipliant le temps de transmission des paquets (0-2, valeur par défaut : 0,3).';

  @override
  String get repeater_intThresh => 'Seuil de perturbation';

  @override
  String get repeater_intThreshHelper =>
      'Seuil dépassé pour la calibration du niveau de bruit de la radio, afin de rejeter les interférences supérieures à ce niveau. 0 désactive – ne mettez cette valeur que si vous constatez des erreurs RX dans une bande de fréquences bruyante.';

  @override
  String get repeater_agcResetInterval =>
      'Intervalle de réinitialisation de l\'AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'À quelle fréquence réinitialiser le contrôle automatique du gain de la radio pour revenir à un état normal ? Chaque seconde, ou à chaque multiple de 4. Désactiver la réinitialisation périodique avec 0.';

  @override
  String get repeater_actionsTitle => 'Actions';

  @override
  String get repeater_sendAdvert => 'Envoyer une annonce flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Diffuser une annonce flood via le réseau.';

  @override
  String get repeater_sendAdvertZeroHop => 'Envoyer une annonce Zero Hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Diffuser une annonce d\'un seul saut (sans relais)';

  @override
  String get repeater_clockSync => 'Synchroniser l\'heure maintenant';

  @override
  String get repeater_clockSyncSubtitle =>
      'Envoyez l\'heure de votre téléphone au répéteur.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action a réussi';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action a échoué : $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Paramètres sauvegardés — redémarrer le répéteur pour appliquer les modifications.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Certaines configurations ont échoué : $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Erreur lors de la sauvegarde des paramètres : $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Rafraîchir les paramètres Radio';

  @override
  String get repeater_refreshPrivacyMode =>
      'Rafraîchir le Mode Confidentialité';

  @override
  String get repeater_refreshAll => 'Tout rafraîchir';

  @override
  String get repeater_settingsNotLoaded =>
      'Les paramètres n\'ont pas encore été chargés depuis ce répéteur.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Certains paramètres n\'ont pas pu être chargés. Utilisez les boutons de rafraîchissement pour réessayer.';

  @override
  String repeater_refreshed(String label) {
    return '$label rafraîchi';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Erreur lors du rafraîchissement de $label';
  }

  @override
  String get repeater_cliTitle => 'CLI du répéteur';

  @override
  String get repeater_debugNextCommand => 'Déboguer la prochaine commande';

  @override
  String get repeater_commandHelp => 'Aide';

  @override
  String get repeater_clearHistory => 'Effacer l\'historique';

  @override
  String get repeater_noCommandsSent =>
      'Aucune commande n\'a encore été envoyée.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Saisissez une commande ci-dessous ou utilisez les commandes rapides';

  @override
  String get repeater_enterCommandHint => 'Entrer la commande...';

  @override
  String get repeater_previousCommand => 'Commande précédente';

  @override
  String get repeater_nextCommand => 'Prochaine commande';

  @override
  String get repeater_enterCommandFirst => 'Entrez d\'abord une commande';

  @override
  String get repeater_cliCommandFrameTitle => 'Frame de commande CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Erreur : $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Obtenir le nom';

  @override
  String get repeater_cliQuickGetRadio => 'Obtenir la radio';

  @override
  String get repeater_cliQuickGetTx => 'Obtenir TX';

  @override
  String get repeater_cliQuickNeighbors => 'Voisins';

  @override
  String get repeater_cliQuickVersion => 'Version';

  @override
  String get repeater_cliQuickAdvertise => 'Diffuser';

  @override
  String get repeater_cliQuickClock => 'Horloge';

  @override
  String get repeater_cliQuickClockSync => 'Synchronisation de l\'horloge';

  @override
  String get repeater_cliQuickDiscovery => 'Découvrir les voisins';

  @override
  String get repeater_cliHelpAdvert => 'Envoie un paquet d\'annonce';

  @override
  String get repeater_cliHelpReboot =>
      'Redémarre l\'appareil. (Note, vous risquez d\'obtenir \'Timeout\' ce qui est normal)';

  @override
  String get repeater_cliHelpClock =>
      'Affiche l\'heure actuelle par l\'horloge de chaque appareil.';

  @override
  String get repeater_cliHelpPassword =>
      'Définit un nouveau mot de passe administrateur pour l\'appareil.';

  @override
  String get repeater_cliHelpVersion =>
      'Affiche la version du périphérique et la date de construction du micrologiciel.';

  @override
  String get repeater_cliHelpClearStats =>
      'Réinitialise divers compteurs de statistiques à zéro.';

  @override
  String get repeater_cliHelpSetAf => 'Définit le facteur de temps d\'air.';

  @override
  String get repeater_cliHelpSetTx =>
      'Définit la puissance de transmission LoRa en dBm (réinitialisation requise pour appliquer).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Active ou désactive le rôle du répéteur pour ce nœud.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Room server) Si \"activé\", alors un mot de passe vide permettra la connexion, mais ne permettra pas de publier dans la pièce. (lecture seule uniquement)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Définit le nombre maximal de sauts pour les paquets flood entrants (si >= max, le paquet n\'est pas acheminé).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Définit le seuil d\'interférence (en dB). La valeur par défaut est de 14. Définir sur 0 désactive la détection des interférences de canal.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Définit l\'intervalle pour réinitialiser le contrôleur de gain automatique. Mettez à 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Active ou désactive la fonctionnalité « double ACKs ».';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Définit l\'intervalle entre chaque émission d\'une annonce locale (Zero Hop). Définir sur 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Définit l\'intervalle du minuteur en heures pour envoyer un paquet d\'annonce flood. Définir sur 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Définit/met à jour le mot de passe de l\'invité. (pour les répéteurs, les connexions d\'invités peuvent envoyer la requête \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Définit le nom de l\'annonce.';

  @override
  String get repeater_cliHelpSetLat =>
      'Définit la latitude de la carte des annonces. (degrés décimaux)';

  @override
  String get repeater_cliHelpSetLon =>
      'Définit la longitude de la carte de l\'annonce. (degrés décimaux)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Définit complètement de nouveaux paramètres de radio et les enregistre dans les préférences. Nécessite une commande \"redémarrage\" pour les appliquer.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Paramètres (expérimental) de base pour appliquer un léger délai aux paquets reçus, en fonction de la force du signal/score. Définir sur 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Définit un facteur multiplié par le temps de fonctionnement en mode flood pour un paquet et avec un système de slot aléatoire, afin de retarder son envoi (pour diminuer la probabilité de collisions).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Identique à txdelay, mais pour appliquer un délai aléatoire au transfert des paquets en mode direct.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Activer/Désactiver le pont.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Définir le délai avant de renvoyer les paquets.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Choisissez si le pont retransmettra les paquets reçus ou les paquets transmis.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Définir la vitesse de communication série pour les ponts Rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Définir le secret du pont pour les ponts espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Définit un facteur personnalisé pour ajuster la tension de la batterie signalée (uniquement pris en charge sur certains cartes).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Définit des paramètres radio temporaires pour le nombre de minutes donné, puis revient aux paramètres radio d\'origine. (ne sauvegarde pas dans les préférences).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifie l’ACL. Supprime l’entrée correspondante (par préfixe de clé publique) si \"permissions\" est égal à zéro. Ajoute une nouvelle entrée si la clé publique hexadécimale a une longueur complète et n’est pas actuellement dans l’ACL. Met à jour l’entrée en fonction du préfixe de clé publique. Les bits de permission varient en fonction du rôle du firmware, mais les 2 bits inférieurs sont : 0 (Invité), 1 (Lecture seule), 2 (Lecture/écriture), 3 (Administrateur).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Obtenir le type de pont : aucun, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Démarre l\'enregistrement des paquets dans le système de fichiers.';

  @override
  String get repeater_cliHelpLogStop =>
      'Arrêter de journaliser les paquets vers le système de fichiers.';

  @override
  String get repeater_cliHelpLogErase =>
      'Supprime les journaux de paquets du système de fichiers.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Affiche une liste d\'autres nœuds répéteurs entendus via des annonces sans relais. Chaque ligne est id-préfixe-hexadécimal:timestamp:snr-fois-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Supprime la première entrée correspondante (par préfixe de clé publique (hexadécimal)) de la liste des voisins.';

  @override
  String get repeater_cliHelpRegion =>
      '(série uniquement) Liste toutes les régions définies et les autorisations flood actuelles.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'REMARQUE : il s\'agit d\'une invocation multi-commande spéciale. Chaque commande subséquente est un nom de région (indenté avec des espaces pour indiquer la hiérarchie parent, avec un minimum d\'un espace). Terminé par l\'envoi d\'une ligne vide/commande.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Recherche la région avec le préfixe de nom donné (ou \"\" pour l\'étendue globale). Répond avec \"-> nom-de-région (nom-parent) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Ajoute ou met à jour une définition de région avec le nom donné.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Supprime une définition de région avec le nom donné.';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Définit les autorisations de \'F\'lood pour la région donnée. (\'\' pour la portée globale/héritée)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Supprime l\'autorisation \'F\'lood\' pour la région donnée. (NOTE : à ce stade, il n\'est pas conseillé de l\'utiliser sur l\'étendue globale/héritée !! )';

  @override
  String get repeater_cliHelpRegionHome =>
      'Répond avec la région \'maison\' actuelle. (Note appliquée nulle part pour l\'instant, réservée à une utilisation future)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Définit la région \'maison\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Conserve la liste/la carte des régions dans le stockage.';

  @override
  String get repeater_cliHelpGps =>
      'Affiche l’état du GPS. Lorsque le GPS est éteint, il répond uniquement « éteint », si allumé, il répond avec « allumé », l’état, la correction, le nombre de satellites.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Activer/désactiver le GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synchronise l\'heure du nœud avec l\'horloge GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Définit la position du nœud aux coordonnées GPS et enregistre les préférences.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Donne la configuration de l\'annonce de la localisation du nœud :\n- none : ne pas inclure la localisation dans les annonces\n- share : partager la localisation GPS (du SensorManager)\n- prefs : annoncer la localisation stockée dans les préférences';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Définit la configuration de l\'annonce de localisation.';

  @override
  String get repeater_commandsListTitle => 'Liste des commandes';

  @override
  String get repeater_commandsListNote =>
      'NOTE : pour les diverses commandes « set »..., il existe également une commande « get »...';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Fréquence invalide (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 à 30 dBm';

  @override
  String get repeater_recvErrors => 'Erreurs de réception';

  @override
  String get room_postsStored => 'Publications';

  @override
  String get room_postsPushed => 'Publications envoyées';

  @override
  String get repeater_cliRegionLoadActive =>
      'Mode de chargement des régions : envoyez un nom de région par ligne, indenté avec des espaces sous sa région parente (ajoutez F après le nom pour autoriser le flood). Les lignes ne reçoivent pas de réponse. Envoyez une ligne vide pour terminer, puis \"region save\" pour conserver le résultat.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Ligne de région, ou vide pour terminer';

  @override
  String get repeater_cliRegionLoadEnd => '(fin du chargement des régions)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Définit une chaîne de régions en une seule commande : chaque nom est ajouté sous le précédent ; \"name,parent\" ajoute le nom, puis continue sous le parent indiqué. Répond avec la liste des régions.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Définit le nombre maximal de sauts pour la retransmission des paquets flood sans portée régionale (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Définit le nombre maximal de sauts pour la retransmission des annonces flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Affiche le nombre maximal de sauts pour les paquets flood sans portée régionale.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Affiche le nombre maximal de sauts pour les annonces flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Active ou désactive le gain RX (LNA) du module frontal LoRa. Les cartes qui n\'en ont pas répondent \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Active ou désactive le gain TX (PA) du module frontal LoRa. Les cartes qui n\'en ont pas répondent \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Indique si le gain RX du module frontal LoRa est activé.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Indique si le gain TX du module frontal LoRa est activé.';

  @override
  String get repeater_bridgeNote =>
      'Disponible uniquement sur un firmware compilé avec un pont (RS232 ou ESP-NOW).';

  @override
  String get repeater_general => 'Général';

  @override
  String get repeater_settingsCategory => 'Paramètres';

  @override
  String get repeater_bridge => 'Pont';

  @override
  String get repeater_logging => 'Journalisation';

  @override
  String get repeater_neighborsRepeaterOnly => 'Voisins (Uniquement répéteur)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Gestion des régions (uniquement pour le répéteur)';

  @override
  String get repeater_regionNote =>
      'Les commandes de région ont été introduites pour gérer les définitions et les autorisations des régions.';

  @override
  String get repeater_gpsManagement => 'Gestion GPS';

  @override
  String get repeater_gpsNote =>
      'La commande GPS a été introduite pour gérer les sujets liés à la localisation.';

  @override
  String get repeater_getCategory => 'Obtenir des valeurs';

  @override
  String get repeater_powerMgmt => 'Gestion de l\'énergie';

  @override
  String get repeater_sensors => 'Capteurs';

  @override
  String get repeater_cliHelpPowerOff =>
      'Éteint l\'appareil. (aucune réponse n\'est attendue)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Réinitialise l\'horloge à une époque connue et redémarre l\'appareil.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Envoie une annonce Zero Hop (uniquement aux voisins immédiats).';

  @override
  String get repeater_cliHelpStartOta =>
      'Démarre une mise à jour du firmware par voie radio sur les cartes prises en charge.';

  @override
  String get repeater_cliHelpTime =>
      'Définit l\'heure de l\'appareil sur les secondes de l\'époque Unix spécifiée. L\'heure ne peut pas reculer.';

  @override
  String get repeater_cliHelpBoard =>
      'Indique le fabricant du panneau / l\'identifiant du matériel.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Envoie une requête de découverte de nœuds aux voisins proches. (Uniquement pour les répéteurs)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Indique si le mode d\'économie d\'énergie est activé ou désactivé.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Active ou désactive le mode d\'économie d\'énergie (si pris en charge).';

  @override
  String get repeater_cliHelpErase =>
      '(Uniquement pour les appareils) Formate le système de fichiers de l\'appareil. Efface tous les paramètres et les contacts.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Définit le cycle de transmission maximal autorisé en pourcentage (de 1 à 100). Ajuste automatiquement le facteur de temps d\'émission.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Uniquement pour les séries) Remplace la clé privée d\'identification de l\'appareil. Un redémarrage est nécessaire pour appliquer. Génère une nouvelle clé publique.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Uniquement pour les SX126x) Active le gain RX amplifié pour une meilleure sensibilité à des courants plus élevés.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Définit la chaîne d\'informations de contact du propriétaire, qui figure dans les annonces. Utilisez \'|\' pour les sauts de ligne.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Définit le mode de hachage de chemin. 0 = mode ancien, 1 = mode standard, 2 = mode strict. Influence la façon dont les chemins de routage sont correspondus.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Définit la sensibilité de la détection des boucles de routage : désactivée, minimale, modérée ou stricte.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Uniquement pour les modèles série) Permet de régler rapidement la fréquence. Redémarrage nécessaire. Il est préférable d\'utiliser l\'option \"réglage radio\" pour configurer tous les paramètres radio.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Uniquement pour le pont ESPNow) Définit le canal WiFi (de 1 à 14) utilisé par le pont.';

  @override
  String get repeater_cliHelpGetName => 'Affiche le nom du nœud configuré.';

  @override
  String get repeater_cliHelpGetRole =>
      'Indique le rôle du firmware (répéteur, serveur de pièce, etc.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Affiche la clé publique du dispositif.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Uniquement pour les séries) Affiche la clé privée de l\'appareil. Traitez-la comme une information confidentielle.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Indique si le transfert de paquets (en tant que routeur) est activé ou désactivé.';

  @override
  String get repeater_cliHelpGetTx => 'Indique la puissance actuelle en dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Affiche la fréquence radio configurée en MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Affiche tous les paramètres radio : fréquence, largeur de bande, facteur de dispersion, taux de codage.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Uniquement pour les SX126x) Affiche l\'état du gain amplifié de la réception.';

  @override
  String get repeater_cliHelpGetAf =>
      'Indique le facteur de temps d\'antenne actuel.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Affiche le cycle de fonctionnement actuel autorisé en pourcentage.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Indique le seuil d\'interférence du canal en dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Indique l\'intervalle de réinitialisation de l\'AGC en secondes.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Indique si le mode \"double ACK\" est activé (1) ou désactivé (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Indique si l\'accès en lecture seule pour les invités est autorisé.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Indique l\'intervalle d\'annonce locale en minutes.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Indique l\'intervalle des annonces flood, en heures.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Affiche le mot de passe invité configuré.';

  @override
  String get repeater_cliHelpGetLat => 'Affiche la latitude configurée.';

  @override
  String get repeater_cliHelpGetLon => 'Affiche la longitude configurée.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Affiche la valeur de base de rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Indique le facteur de délai de transmission en mode flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Indique le facteur de délai direct.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Indique le nombre maximal de sauts en flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Affiche la chaîne d\'informations de contact du propriétaire.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Affiche le mode \"hash de chemin\" (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Illustre la sensibilité à la détection des boucles.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Uniquement pour les séries) Liste les entrées de contrôle d\'accès sur un répéteur.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Indique si le pont est activé.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Indique le délai du pont en millisecondes.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Indique si le pont transmet des paquets RX ou TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Uniquement pour le pont RS232) Affiche la vitesse de communication du pont.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Uniquement pour le pont ESPNow) Affiche le canal WiFi du pont.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Uniquement pour le pont ESPNow) Affiche la clé partagée du pont.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Uniquement pour le NRF52) Affiche la version du chargeur initial.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Affiche le multiplicateur de l\'ADC (mise à l\'échelle de la tension de la batterie).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Indique si le système dispose de fonctionnalités de gestion de l\'alimentation.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Indique la source d\'alimentation actuelle : externe ou batterie.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Indique les raisons les plus récentes de réinitialisation et d\'arrêt.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Affiche la tension de la batterie au démarrage, en millivolts (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Lit une valeur de configuration personnalisée pour un capteur en utilisant une touche.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Crée une configuration personnalisée pour un capteur.';

  @override
  String get repeater_cliHelpSensorList =>
      'Affiche toutes les configurations de capteurs personnalisées, avec une pagination à partir d\'un index de départ optionnel.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Affiche la portée régionale par défaut actuelle.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Définit la portée régionale par défaut. Utilisez \"<null>\" pour la réinitialiser.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Liste les régions qui autorisent le trafic flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Liste les régions qui interdisent le trafic flood.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Uniquement pour les séries) Affiche des statistiques au niveau des paquets.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Uniquement pour les séries) Affiche les statistiques de la radio.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Uniquement pour les séries) Affiche les statistiques du micrologicem intégré.';

  @override
  String get telemetry_receivedData => 'Données de télémétrie reçues';

  @override
  String get telemetry_requestTimeout => 'Demande de télémétrie expirée.';

  @override
  String get telemetry_noData => 'Aucune donnée de télémétrie disponible.';

  @override
  String get telemetryProfile_title => 'Libellés de télémétrie';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Libellés : $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Firmware : $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'Firmware pas encore lu. Il est lu après une connexion administrateur.';

  @override
  String get telemetryProfile_automatic => 'Automatique';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Correspond à ce firmware : $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Aucun profil ne correspond à ce firmware';

  @override
  String get telemetryProfile_none => 'Aucun';

  @override
  String get telemetryProfile_noneSubtitle => 'Libellés de canal simples';

  @override
  String get telemetryProfile_empty =>
      'Aucun profil de libellés : ouvrez un fichier ou collez un JSON';

  @override
  String get telemetryProfile_importFile => 'Ouvrir un fichier';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Importation impossible : $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Enregistrer';

  @override
  String telemetryProfile_saved(String file) {
    return '$file enregistré';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Enregistrement impossible : $error';
  }

  @override
  String get telemetryProfile_import => 'Coller JSON';

  @override
  String get telemetryProfile_importHint =>
      'Collez un profil de libellés de télémétrie (JSON)';

  @override
  String telemetryProfile_imported(String name) {
    return '$name importé';
  }

  @override
  String get telemetryProfile_export => 'Copier JSON';

  @override
  String telemetryProfile_exported(String name) {
    return '$name copié en JSON';
  }

  @override
  String get telemetryProfile_importedTag => 'Importé';

  @override
  String get telemetryProfile_remove => 'Supprimer le profil importé';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (le capteur a envoyé $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Canal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batterie';

  @override
  String get telemetry_voltageLabel => 'Tension';

  @override
  String get telemetry_mcuTemperatureLabel => 'Température du MCU';

  @override
  String get telemetry_temperatureLabel => 'Température';

  @override
  String get telemetry_currentLabel => 'Actuellement';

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
  String get telemetry_digitalInputLabel => 'Entrée numérique';

  @override
  String get telemetry_digitalOutputLabel => 'Sortie numérique';

  @override
  String get telemetry_analogInputLabel => 'Entrée analogique';

  @override
  String get telemetry_analogOutputLabel => 'Sortie analogique';

  @override
  String get telemetry_genericLabel => 'Capteur générique';

  @override
  String get telemetry_luminosityLabel => 'Luminosité';

  @override
  String get telemetry_presenceLabel => 'Présence';

  @override
  String get telemetry_humidityLabel => 'Humidité';

  @override
  String get telemetry_accelerometerLabel => 'Accéléromètre';

  @override
  String get telemetry_pressureLabel => 'Pression';

  @override
  String get telemetry_altitudeLabel => 'Altitude';

  @override
  String get telemetry_frequencyLabel => 'Fréquence';

  @override
  String get telemetry_percentageLabel => 'Pourcentage';

  @override
  String get telemetry_concentrationLabel => 'Concentration';

  @override
  String get telemetry_powerLabel => 'Puissance';

  @override
  String get telemetry_distanceLabel => 'Distance';

  @override
  String get telemetry_energyLabel => 'Énergie';

  @override
  String get telemetry_directionLabel => 'Direction';

  @override
  String get telemetry_timeLabel => 'Heure';

  @override
  String get telemetry_gyrometerLabel => 'Gyromètre';

  @override
  String get telemetry_colourLabel => 'Couleur';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Interrupteur';

  @override
  String get telemetry_polylineLabel => 'Polyligne';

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
  String get telemetry_error => 'Impossible de récupérer les données';

  @override
  String get neighbors_receivedData => 'Données des voisins reçues';

  @override
  String get neighbors_requestTimedOut => 'Les voisins demandent un délai.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Erreur lors du chargement des voisins : $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Répéteurs Voisins';

  @override
  String get neighbors_noData =>
      'Aucune donnée concernant les voisins disponible.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Clé publique inconnue $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Écouté : $time auparavant';
  }

  @override
  String get neighbors_tabList => 'Liste';

  @override
  String get neighbors_tabMap => 'Carte';

  @override
  String get neighbors_discoverTooltip => 'Envoyer une demande de découverte';

  @override
  String get neighbors_discoverySent =>
      'Demande de découverte envoyée au répéteur.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Échec de la découverte : $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Effacer tous les voisins';

  @override
  String get neighbors_eraseConfirm =>
      'Cela supprime tous les voisins du répéteur. Ils réapparaîtront lorsque des annonces seront reçues.';

  @override
  String get neighbors_erased => 'Tous les voisins ont été effacés.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Échec de l\'effacement des voisins : $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$fetched sur $total récupérés';
  }

  @override
  String get neighbors_retryRemaining => 'Réessayer les restants';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Aucun voisin n\'a de position à afficher sur la carte.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '$count voisins sans position masqués.';
  }

  @override
  String get channelPath_title => 'Chemin de paquet';

  @override
  String get channelPath_viewMap => 'Afficher la carte';

  @override
  String get channelPath_otherObservedPaths => 'Autres chemins observés';

  @override
  String get channelPath_repeaterHops => 'Sauts du répéteur';

  @override
  String get channelPath_noHopDetails =>
      'Les détails de l\'envoi ne sont pas fournis pour ce paquet.';

  @override
  String get channelPath_tooLongForRoute =>
      'Ce message était trop long pour que la radio puisse indiquer son chemin.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Chargement de la position des répéteurs depuis la carte en ligne...';

  @override
  String get channelPath_messageDetails => 'Détails du message';

  @override
  String get channelPath_senderLabel => 'Expéditeur';

  @override
  String get channelPath_timeLabel => 'Temps';

  @override
  String get channelPath_repeatsLabel => 'Répétitions';

  @override
  String channelPath_pathLabel(int index) {
    return 'Chemin $index';
  }

  @override
  String get channelPath_observedLabel => 'Observé';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Chemin observé $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Aucune donnée de localisation';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Inconnu';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Afficher';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 de $total sauts';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed sur $total sauts';
  }

  @override
  String get channelPath_mapTitle => 'Carte du chemin';

  @override
  String get channelPath_noRepeaterLocations =>
      'Aucune position de répéteur disponible pour ce chemin.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Chemin $index (Principal)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Chemin';

  @override
  String get channelPath_observedPathHeader => 'Chemin observé';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Aucun détail de saut disponible pour ce paquet.';

  @override
  String get channelPath_unknownRepeater => 'Répéteur Inconnu';

  @override
  String get community_title => 'Communauté';

  @override
  String get community_create => 'Créer une Communauté';

  @override
  String get community_createDesc =>
      'Créer une nouvelle communauté et la partager via QR code.';

  @override
  String get community_join => 'Rejoindre';

  @override
  String get community_joinTitle => 'Rejoindre la communauté';

  @override
  String community_joinConfirmation(String name) {
    return 'Souhaitez-vous rejoindre la communauté \"$name\" ?';
  }

  @override
  String get community_scanQr => 'Scanner un QR code de communauté';

  @override
  String get community_scanInstructions =>
      'Pointez l\'appareil photo vers un QR code de communauté.';

  @override
  String get community_showQr => 'Afficher le QR Code';

  @override
  String get community_publicChannel => 'Communauté Publique';

  @override
  String get community_hashtagChannel => 'Hashtag Communauté';

  @override
  String get community_name => 'Nom de la communauté';

  @override
  String get community_enterName => 'Entrez le nom de la communauté';

  @override
  String community_created(String name) {
    return 'Communauté \"$name\" créée';
  }

  @override
  String community_joined(String name) {
    return 'Rejoint la communauté \"$name\"';
  }

  @override
  String get community_qrTitle => 'Partager Communauté';

  @override
  String community_qrInstructions(String name) {
    return 'Scanner ce QR code pour rejoindre $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Les canaux hashtag de la communauté ne sont accessibles qu\'aux membres de la communauté';

  @override
  String get community_invalidQrCode => 'QR code de communauté non valide';

  @override
  String get community_alreadyMember => 'Déjà membre';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Vous êtes déjà membre de \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Ajouter un Canal Public de la Communauté';

  @override
  String get community_addPublicChannelHint =>
      'Ajouter automatiquement le canal public pour cette communauté';

  @override
  String get community_noCommunities =>
      'Aucun groupe n\'a été rejoint pour le moment.';

  @override
  String get community_scanOrCreate =>
      'Scanner un QR code ou créer une communauté pour commencer';

  @override
  String get community_manageCommunities => 'Gérer les Communautés';

  @override
  String get community_delete => 'Quitter la communauté';

  @override
  String community_deleteConfirm(String name) {
    return 'Quitter \"$name\" ?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Cela supprimera également $count canal/canaux et leurs messages.';
  }

  @override
  String community_deleted(String name) {
    return 'Communauté \"$name\" quittée';
  }

  @override
  String get community_regenerateSecret => 'Régénérer le secret';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Régénérer la clé secrète pour \"$name\" ? Tous les membres devront scanner le nouveau QR code pour continuer à communiquer.';
  }

  @override
  String get community_regenerate => 'Régénérer';

  @override
  String community_secretRegenerated(String name) {
    return 'Mot de passe secret régénéré pour \"$name\"';
  }

  @override
  String get community_updateSecret => 'Mettre à jour le secret';

  @override
  String community_secretUpdated(String name) {
    return 'Modification secrète mise à jour pour \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scanner le nouveau QR code pour mettre à jour le mot de passe pour \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Ajouter un Hashtag Communauté';

  @override
  String get community_addHashtagChannelDesc =>
      'Ajouter un canal hashtag pour cette communauté';

  @override
  String get community_selectCommunity => 'Sélectionner Communauté';

  @override
  String get community_regularHashtag => 'Hashtag régulier';

  @override
  String get community_regularHashtagDesc =>
      'Hashtag public (tout le monde peut rejoindre)';

  @override
  String get community_communityHashtag => 'Hashtag de la communauté';

  @override
  String get community_communityHashtagDesc =>
      'Exclusif aux membres de la communauté';

  @override
  String community_forCommunity(String name) {
    return 'Pour $name';
  }

  @override
  String get listFilter_tooltip => 'Filtrer et trier';

  @override
  String get listFilter_sortBy => 'Trier par';

  @override
  String get listFilter_latestMessages => 'Derniers messages';

  @override
  String get listFilter_heardRecently => 'Écoute récemment';

  @override
  String get listFilter_az => 'A à Z';

  @override
  String get listFilter_filters => 'Filtres';

  @override
  String get listFilter_all => 'Tout';

  @override
  String get listFilter_favorites => 'Favoris';

  @override
  String get listFilter_addToFavorites => 'Ajouter à mes favoris';

  @override
  String get listFilter_removeFromFavorites => 'Supprimer des favoris';

  @override
  String get listFilter_users => 'Utilisateurs';

  @override
  String get listFilter_repeaters => 'Répéteurs';

  @override
  String get listFilter_roomServers => 'Serveurs de salle';

  @override
  String get listFilter_unreadOnly => 'Messages non lus seulement';

  @override
  String get listFilter_newGroup => 'Nouveau groupe';

  @override
  String get pathTrace_you => 'Vous';

  @override
  String get pathTrace_failed => 'Échec du traçage du chemin.';

  @override
  String get pathTrace_notAvailable => 'Le traçage du chemin est indisponible.';

  @override
  String get pathTrace_refreshTooltip => 'Actualiser le traçage du chemin';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Un ou plusieurs des sauts manquent d\'une localisation !';

  @override
  String get pathTrace_clearTooltip => 'Effacer le chemin';

  @override
  String get losSelectStartEnd =>
      'Sélectionnez les nœuds de début et de fin pour LOS.';

  @override
  String losRunFailed(String error) {
    return 'Échec de la vérification de la ligne de vue : $error';
  }

  @override
  String get losClearAllPoints => 'Effacer tous les points';

  @override
  String get losRunToViewElevationProfile =>
      'Exécutez LOS pour afficher le profil d\'altitude';

  @override
  String get losMenuTitle => 'Menu LOS';

  @override
  String get losMenuSubtitle =>
      'Appuyez sur les nœuds ou appuyez longuement sur la carte pour des points personnalisés';

  @override
  String get losShowDisplayNodes => 'Afficher les nœuds d\'affichage';

  @override
  String get losCustomPoints => 'Points personnalisés';

  @override
  String losCustomPointLabel(int index) {
    return 'Personnalisé $index';
  }

  @override
  String get losPointA => 'Point A';

  @override
  String get losPointB => 'Point B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenne A : $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenne B : $value $unit';
  }

  @override
  String get losRun => 'Exécuter la LOS';

  @override
  String get losNoElevationData => 'Aucune donnée d\'altitude';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, LOS clair, clairance minimale $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, bloqué par $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS : vérification...';

  @override
  String get losStatusNoData => 'LOS : aucune donnée';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS : $clear/$total clair, $blocked bloqué, $unknown inconnu';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Données d\'altitude indisponibles pour un ou plusieurs échantillons.';

  @override
  String get losErrorInvalidInput =>
      'Données de points/d\'altitude non valides pour le calcul de la LOS.';

  @override
  String get losRenameCustomPoint => 'Renommer le point personnalisé';

  @override
  String get losPointName => 'Nom du point';

  @override
  String get losShowPanelTooltip => 'Afficher le panneau LOS';

  @override
  String get losHidePanelTooltip => 'Masquer le panneau LOS';

  @override
  String get losElevationAttribution =>
      'Données d’altitude : Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Horizon radio';

  @override
  String get losLegendLosBeam => 'Ligne de visée';

  @override
  String get losLegendTerrain => 'Terrain';

  @override
  String get losBlockedSpotsTitle => 'Places occupés';

  @override
  String get losBlockedSpotsHint =>
      'Sélectionnez un emplacement bloqué pour le mettre en évidence sur la carte.';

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
  String get losSelectedObstructionTitle => 'Obstruction sélectionnée';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Bloqué par $obstruction, à une hauteur de $heightUnit, à une distance de $distanceFromA par rapport à A et à une distance de $distanceFromB par rapport à B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Fréquence';

  @override
  String get losFrequencyInfoTooltip => 'Voir les détails du calcul';

  @override
  String get losFrequencyDialogTitle => 'Calcul de l’horizon radio';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'À partir de k=$baselineK à $baselineFreq MHz, le calcul ajuste le facteur k pour la bande actuelle de $frequencyMHz MHz, ce qui définit la limite incurvée de l\'horizon radio.';
  }

  @override
  String get contacts_pathTrace => 'Traçage de chemin';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Tracer le chemin vers le répéteur';

  @override
  String get contacts_repeaterPing => 'Pinguer le répéteur';

  @override
  String get contacts_roomPathTrace => 'Traçage du chemin vers le room server';

  @override
  String get contacts_roomPing => 'Pinguer le room server';

  @override
  String get contacts_chatTraceRoute => 'Tracer le chemin';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Tracer l\'itinéraire vers $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Le presse-papiers est vide.';

  @override
  String get contacts_clipboardReadFailed =>
      'Impossible de lire le presse-papiers. Autorisez l\'accès au presse-papiers dans le navigateur et réessayez.';

  @override
  String get contacts_invalidAdvertFormat => 'Données de contact non valides';

  @override
  String get contacts_contactImported => 'Le contact a été importé.';

  @override
  String get contacts_contactImportFailed =>
      'Échec de l\'importation du contact.';

  @override
  String get discoveredContacts_export => 'Exporter les contacts découverts';

  @override
  String get discoveredContacts_import => 'Importer les contacts découverts';

  @override
  String discoveredContacts_exported(String path) {
    return 'Contacts découverts exportés vers $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Impossible d\'exporter les contacts découverts: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count contacts découverts importés.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Aucun contact trouvé dans le fichier d\'importation.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return '$imported contacts découverts importés. $skipped déjà connus et $invalid entrées illisibles ignorés.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Le fichier n\'est pas un export de contacts découverts.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Le fichier d\'importation est trop volumineux (maximum $maxMb Mo).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Impossible d\'importer les contacts découverts: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Annonce Zero Hop';

  @override
  String get contacts_floodAdvert => 'Annonce flood';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Copier l\'annonce dans le presse-papiers';

  @override
  String get contacts_addContactFromClipboard =>
      'Ajouter un contact depuis le presse-papiers';

  @override
  String get contacts_scanQrCode => 'Scanner un QR code';

  @override
  String get contacts_scanQrInstructions =>
      'Pointez l\'appareil photo sur le QR code d\'un contact MeshCore';

  @override
  String get contacts_qrFromGallery => 'Scanner un QR depuis la galerie';

  @override
  String get contacts_noQrCodeFound =>
      'Aucun QR code trouvé dans l\'image sélectionnée.';

  @override
  String get contacts_qrGalleryFailed => 'Impossible d\'ouvrir la galerie.';

  @override
  String get contacts_ShareContact =>
      'Copier le contact dans le presse-papiers';

  @override
  String get contacts_ShareContactZeroHop => 'Partager un contact par annonce';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Envoyer un contact par annonce.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Échec de l\'envoi du contact.';

  @override
  String get contacts_contactAdvertCopied =>
      'Annonce copiée dans le presse-papiers.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'La copie de l\'annonce vers le presse-papiers a échoué.';

  @override
  String get notification_activityTitle => 'Activité MeshCore';

  @override
  String get notification_lowBatteryTitle => 'Batterie faible';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'La batterie de $deviceName est à $percent %';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messages',
      one: 'message',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messages de canal',
      one: 'message de canal',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nouveaux nœuds',
      one: 'nouveau nœud',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nouveau $contactType découvert';
  }

  @override
  String get notification_receivedNewMessage => 'Nouveau message reçu';

  @override
  String get notification_sharedLocation => 'A partagé une position';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'A partagé une position : $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'A réagi $emoji';
  }

  @override
  String get notification_sentGif => 'A envoyé un GIF';

  @override
  String get notification_sentImage => 'A envoyé une image';

  @override
  String get notification_actionReply => 'Répondre';

  @override
  String get notification_actionMarkRead => 'Marquer comme lu';

  @override
  String get notification_actionMuteChannel => 'Désactiver le son du canal';

  @override
  String get notification_replyHint => 'Message';

  @override
  String get notification_you => 'Vous';

  @override
  String get notification_replyFailedTitle => 'Réponse non envoyée';

  @override
  String get notification_replyNotConnected =>
      'Non connecté à une radio. Reconnectez-vous dans MeshCore Open et renvoyez votre réponse.';

  @override
  String get notification_replyTooLong =>
      'Votre réponse est trop longue pour être envoyée depuis une notification. Envoyez-la depuis MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Cette conversation n\'est plus disponible sur la radio connectée.';

  @override
  String get notification_replySendFailed =>
      'Votre réponse n\'a peut-être pas été envoyée. Vérifiez dans MeshCore Open et réessayez.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open n\'est pas actif. Ouvrez l\'application et renvoyez votre réponse.';

  @override
  String get export_messagesTitle => 'Messages';

  @override
  String get export_messagesDescription =>
      'Messages en favoris, enregistrés dans un fichier Markdown.';

  @override
  String get export_locationsTitle => 'Emplacements des contacts';

  @override
  String get export_locationsDescription =>
      'Contacts dont l\'emplacement est connu, enregistrés dans un fichier GPX pour les applications de cartographie.';

  @override
  String get settings_exportBookmarks => 'Favoris';

  @override
  String get settings_exportBookmarksSuccess => 'Favoris exportés.';

  @override
  String get settings_exportBookmarksNoBookmarks => 'Aucun favori à exporter.';

  @override
  String get settings_gpxExportRepeaters => 'Répéteurs et salons';

  @override
  String get settings_gpxExportContacts => 'Utilisateurs / Compagnons';

  @override
  String get settings_gpxExportAll => 'Tous les contacts';

  @override
  String get settings_gpxExportSuccess => 'Fichier GPX exporté avec succès.';

  @override
  String get settings_gpxExportNoContacts => 'Aucun contact à exporter.';

  @override
  String get settings_gpxExportError =>
      'Une erreur s\'est produite lors de l\'exportation.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Emplacements des répéteurs et room servers';

  @override
  String get settings_gpxExportChat => 'Emplacements des compagnons';

  @override
  String get settings_gpxExportAllContacts =>
      'Tous les emplacements des contacts';

  @override
  String get settings_gpxExportShareText =>
      'Données de carte exportées à partir de meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open exporter les données de carte GPX';

  @override
  String get snrIndicator_lastSeen => 'Vu pour la dernière fois';

  @override
  String get snrIndicator_unknownRepeater => 'Répéteur inconnu';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Ce répéteur n\'est pas encore dans vos contacts. Son nom, sa position et ses options apparaîtront quand votre radio recevra son annonce.';

  @override
  String get contactsSettings_title => 'Paramètres des contacts';

  @override
  String get contactsSettings_autoAddTitle => 'Ajout automatique de contacts';

  @override
  String get contactsSettings_autoAddDescription =>
      'Ajoute aux contacts de la radio les nœuds de ces types nouvellement entendus. Les autres peuvent être ajoutés plus tard depuis Contacts découverts.';

  @override
  String get contactsSettings_otherTitle => 'Limites des listes de contacts';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Utilisateurs';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Répéteurs';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Serveurs de salle';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Capteurs';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Écraser le plus ancien';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Lorsque la liste de contacts de la radio est pleine, remplace le plus ancien contact non favori.';

  @override
  String get contactsSettings_hopLimit => 'Limite de sauts';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (direct uniquement)',
      zero: 'Aucune limite',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'La radio n\'ajoute automatiquement que les contacts situés à moins de sauts que cette valeur. Ils sont quand même tous enregistrés dans Contacts découverts.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Limiter les contacts découverts';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'L\'application limite la liste « Contacts découverts » à $limit entrées. Une fois la limite atteinte, les contacts les plus anciens sont supprimés. Désactivez pour supprimer la limite.';
  }

  @override
  String get discoveredContacts_Title => 'Contacts découverts';

  @override
  String get discoveredContacts_noMatching => 'Aucun contact correspondant';

  @override
  String get discoveredContacts_searchHint =>
      'Rechercher des contacts découverts';

  @override
  String get discoveredContacts_contactAdded => 'Contact ajouté';

  @override
  String get discoveredContacts_addContact => 'Ajouter un contact';

  @override
  String get discoveredContacts_copyContact =>
      'Copier le contact dans le presse-papiers';

  @override
  String get discoveredContacts_deleteContact => 'Supprimer le contact';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Supprimer tous les contacts découverts';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Êtes-vous sûr de vouloir supprimer tous les contacts découverts ?';

  @override
  String get discoveredContacts_scan => 'Rechercher les nœuds proches';

  @override
  String get discoveredContacts_scanTitle => 'Nœuds proches';

  @override
  String get discoveredContacts_scanExplanation =>
      'Demande aux nœuds à portée radio directe de s\'identifier. Les répéteurs et les capteurs répondent. Les serveurs de salon et les compagnons généralement pas.';

  @override
  String get discoveredContacts_scanning => 'Recherche…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nœuds trouvés',
      one: '1 nœud trouvé',
      zero: 'Aucun nœud trouvé',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Aucun nœud n\'a répondu. Les répéteurs limitent la fréquence de leurs réponses, réessayez dans une minute.';

  @override
  String get discoveredContacts_scanAgain => 'Rechercher à nouveau';

  @override
  String get discoveredContacts_scanFailed =>
      'Impossible d\'envoyer la demande de recherche.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signal $snr dB · ils nous ont reçus à $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Déjà dans les contacts';

  @override
  String get discoveredContacts_scanNameLater =>
      'Le nom apparaîtra après sa prochaine annonce';

  @override
  String get chat_sendCooldown =>
      'Veuillez patienter un instant avant de réessayer.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Accéder au message le plus ancien non lu';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Lorsque vous ouvrez une conversation contenant des messages non lus, faites défiler la page jusqu\'au premier message non lu, plutôt que jusqu\'au dernier.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Récupérer automatiquement les paramètres du répéteur';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Demande chaque paramètre à l\'ouverture des paramètres d\'un répéteur. Chacun fait l\'objet d\'une requête distincte via LoRa, ce qui est lent et consomme du temps d\'antenne. Si désactivé, appuyez sur Tout rafraîchir ou rafraîchissez chaque section individuellement.';

  @override
  String get appSettings_languageHu => 'Hongrois';

  @override
  String get appSettings_languageJa => 'Japonais';

  @override
  String get appSettings_languageKo => 'Coréen';

  @override
  String get radioStats_tooltip =>
      'Statistiques des radios et des réseaux sans fil';

  @override
  String get radioStats_screenTitle => 'Statistiques de radio';

  @override
  String get radioStats_sectionSignal => 'Signal';

  @override
  String get radioStats_sectionAirtime => 'Temps d\'antenne';

  @override
  String get radioStats_firmwareTooOld =>
      'Les statistiques radio nécessitent un firmware compatible v1.11 ou une version ultérieure.';

  @override
  String get radioStats_waiting => 'En attente des données…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Niveau de bruit : $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting =>
      'Récupération des statistiques de la radio…';

  @override
  String get radioStats_settingsTile => 'Statistiques de radio';

  @override
  String get translation_title => 'Traduction';

  @override
  String get imageMessages_enableTitle => 'Activer les messages image';

  @override
  String get imageMessages_enableSubtitle =>
      'Envoyer des images via le réseau maillé. Nécessite de télécharger une seule fois un modèle d\'image.';

  @override
  String get imageMessages_modelSectionTitle => 'Modèle d\'image';

  @override
  String get imageMessages_downloadModel => 'Télécharger';

  @override
  String get imageMessages_cancelDownload => 'Annuler';

  @override
  String get imageMessages_removeModel => 'Supprimer le modèle';

  @override
  String get imageMessages_modelReady => 'Prêt';

  @override
  String get imageMessages_modelNotPublished =>
      'Pas encore publié — cette version ne peut pas le télécharger.';

  @override
  String get imageMessages_downloadFailed =>
      'Le modèle d\'image n\'a pas pu être téléchargé.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Traiter automatiquement les images';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstruire chaque image dès son arrivée. Utilise environ 2 Go de mémoire pendant une seconde à chaque fois ; laissez désactivé pour reconstruire en appuyant sur l\'image.';

  @override
  String get translation_enableTitle => 'Activer la traduction';

  @override
  String get translation_enableSubtitle =>
      'Traduire les messages entrants et permettre la traduction avant l\'envoi.';

  @override
  String get translation_composerTitle => 'Traduire avant d\'envoyer';

  @override
  String get translation_composerSubtitle =>
      'Contrôle l\'état par défaut de l\'icône de traduction du composant.';

  @override
  String get translation_autoIncomingTitle =>
      'Traduire automatiquement les messages';

  @override
  String get translation_autoIncomingSubtitle =>
      'Traduit automatiquement les messages pour les notifications et pour les discussions ou les canaux.';

  @override
  String get translation_translateMessage => 'Traduire le message';

  @override
  String get translation_targetLanguage => 'Langue cible';

  @override
  String get translation_useAppLanguage =>
      'Utiliser la langue de l\'application';

  @override
  String get translation_downloadedModelLabel => 'Modèle téléchargé';

  @override
  String get translation_presetModelLabel => 'Modèle Hugging Face préconfiguré';

  @override
  String get translation_manualUrlLabel => 'URL du modèle manuel';

  @override
  String get translation_downloadModel => 'Télécharger le modèle';

  @override
  String get translation_downloading => 'Téléchargement...';

  @override
  String get translation_working => 'Au travail...';

  @override
  String get translation_stop => 'Arrêtez';

  @override
  String get translation_mergingChunks =>
      'Fusion des fragments téléchargés dans le fichier final...';

  @override
  String get translation_downloadedModels => 'Modèles téléchargés';

  @override
  String get translation_deleteModel => 'Supprimer le modèle';

  @override
  String get translation_modelDownloaded => 'Modèle de traduction téléchargé.';

  @override
  String get translation_downloadStopped =>
      'Le téléchargement a été interrompu.';

  @override
  String translation_downloadFailed(String error) {
    return 'Échec du téléchargement : $error';
  }

  @override
  String get translation_enterUrlFirst => 'Entrez d\'abord l\'URL du modèle.';

  @override
  String get scanner_linuxPairingShowPin => 'Afficher le code PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Masquer le code PIN';

  @override
  String get scanner_linuxPairingPinTitle =>
      'Code PIN pour la connexion Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Entrez le code PIN pour $deviceName (laissez vide si nécessaire).';
  }

  @override
  String get translation_messageTranslation => 'Traduction du message';

  @override
  String get translation_translateBeforeSending => 'Traduire avant d\'envoyer';

  @override
  String get translation_composerEnabledHint =>
      'Les messages seront traduits avant d\'être envoyés.';

  @override
  String get translation_composerDisabledHint =>
      'Envoyez des messages dans la langue originale, telle que vous l\'avez tapée.';

  @override
  String translation_translateTo(String language) {
    return 'Traduire en $language';
  }

  @override
  String get translation_translationOptions => 'Options de traduction';

  @override
  String get translation_systemLanguage => 'Langue du système';

  @override
  String get background_serviceTitle => 'MeshCore en cours d\'exécution';

  @override
  String get background_serviceText => 'Connexion à la radio maintenue';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Supprimé $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Échec de la mise à jour du canal : $error';
  }

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Répéteur';

  @override
  String get contact_typeRoom => 'Room';

  @override
  String get contact_typeSensor => 'Capteur';

  @override
  String get contact_typeUnknown => 'Inconnu';

  @override
  String get map_zoomIn => 'Zoom avant';

  @override
  String get map_zoomOut => 'Zoom arrière';

  @override
  String get map_centerMap => 'Centrer la carte';

  @override
  String channels_communityShortId(String id) {
    return 'ID : $id…';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS confirmé';

  @override
  String get pathTrace_legendInferred => 'Position déduite';

  @override
  String get pathMap_viewSingle => 'Simple';

  @override
  String get pathMap_viewCombined => 'Combiné';

  @override
  String get pathMap_play => 'Lecture';

  @override
  String get pathMap_pause => 'Pause';

  @override
  String get pathMap_replay => 'Rejouer';

  @override
  String get pathMap_stepBack => 'Saut précédent';

  @override
  String get pathMap_stepForward => 'Saut suivant';

  @override
  String get pathMap_animationOn => 'Afficher l\'animation des paquets';

  @override
  String get pathMap_animationOff => 'Masquer l\'animation des paquets';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Saut $current sur $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Chemins observés : $count';
  }

  @override
  String get pathMap_primary => 'Principal';

  @override
  String pathMap_alternate(int index) {
    return 'Alternative $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauts',
      one: '1 saut',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Segment partagé';

  @override
  String get pathMap_legendEstimated => 'Segment estimé';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Utilisé par $count chemins';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count sauts n\'ont pas de localisation — le chemin indiqué est partiel',
      one: 'Un saut n\'a pas de localisation — le chemin indiqué est partiel',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Afficher tout';

  @override
  String get pathMap_hidePath => 'Masquer le chemin';

  @override
  String get pathMap_showPath => 'Afficher le chemin';

  @override
  String get pathMap_collapsePanel => 'Réduire le panneau';

  @override
  String get pathMap_expandPanel => 'Développer le panneau';

  @override
  String get pathMap_expandHopList => 'Agrandir la liste des relais';

  @override
  String get pathMap_showMap => 'Afficher la carte';

  @override
  String get pathMap_noLocation => 'Aucune localisation';

  @override
  String get pathMap_followPacket => 'Verrouiller la vue sur le paquet';

  @override
  String get pathMap_unfollowPacket => 'Déverrouiller la vue du paquet';

  @override
  String get imageSend_title => 'Envoyer l\'image';

  @override
  String get imageSend_cropNote =>
      'Redimensionné à 512 × 512 · le rapport d’aspect n’a pas été conservé';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Compressé à environ $bytes octets. Le modèle du récepteur le reconstruit, les détails seront donc différents.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'Ce que voient les destinataires';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Cet appareil ne peut pas prévisualiser la reconstitution.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'répété $count fois',
      one: 'répété une fois',
      zero: 'aucun répéteur entendu',
    );
    return 'Paquet $number : $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'répété $count fois',
      one: 'répété une fois',
      zero: 'aucun répéteur entendu',
    );
    return 'Paquet de récupération : $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Préparation de l\'aperçu…';

  @override
  String get imageSend_tryAnother => 'Essayer une autre version';

  @override
  String get imageSend_versionsHint =>
      'Chaque version est reconstruite un peu différemment. Choisissez celle qui ressemble le plus à votre photo.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Version $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paquets',
      one: '1 paquet',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Le modèle d\'image n\'est pas encore téléchargé. Téléchargez-le dans Paramètres pour envoyer des images.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'Transmis';

  @override
  String get imageSend_quality => 'Qualité';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Élevée';

  @override
  String get imageSend_packetsLabel => 'Paquets';

  @override
  String get imageSend_airtimeLabel => 'Temps d\'antenne';

  @override
  String get imageSend_sizeLabel => 'Charge utile';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paquets',
      one: 'paquet',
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
  String get imageSend_radioUnknownTitle => 'Réglages de la radio inconnus';

  @override
  String get imageSend_radioUnknownBody =>
      'Connectez-vous à un appareil pour pouvoir calculer le temps d\'antenne.';

  @override
  String get imageSend_longSendTitle => 'Longue transmission';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Cela occupera le canal pendant environ $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Routage flood : chaque répéteur dans la zone retransmet chaque paquet, de sorte que le canal reste occupé plus longtemps que cela.';

  @override
  String get imageSend_parityTitle => 'Ajouter un paquet de récupération';

  @override
  String get imageSend_paritySubtitle =>
      'Un paquet supplémentaire. Les messages de groupe ne sont pas confirmés ; ce paquet permet au destinataire de reconstruire l\'image si un seul paquet est perdu.';

  @override
  String get imageSend_send => 'Envoyer';

  @override
  String get imageSend_cancel => 'Annuler';

  @override
  String get imageSend_encodeFailed => 'Cette image ne peut pas être encodée.';

  @override
  String get imageSend_codecDownloading =>
      'Le modèle d\'image est encore en cours de téléchargement.';

  @override
  String get imageSend_codecUnavailable =>
      'L\'envoi d\'images n\'est pas disponible sur cet appareil.';

  @override
  String get imageSend_codecDisabled =>
      'Les messages d\'images sont désactivés dans les paramètres.';

  @override
  String get imageSend_deviceUnsupported =>
      'Cette radio ne peut pas envoyer de paquets d\'images. Connectez un appareil exécutant le firmware compagnon version 13 ou ultérieure.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Les images sont transmises comme données de groupe, elles ne peuvent donc être envoyées que sur un canal — et non par message direct.';

  @override
  String get imageSend_tooLarge =>
      'Cette image encodée demande plus de paquets que le format du réseau maillé n\'en permet.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paquets',
      one: 'paquet',
    );
    return 'Image envoyée en $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'L\'image n\'a pas pu être envoyée : $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Envoi de l\'image — paquet $sent sur $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nœud $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received sur $total paquets';
  }

  @override
  String get receivedImage_queued => 'En attente de décodage';

  @override
  String get receivedImage_tapToDecode => 'Appuyez pour décoder';

  @override
  String get receivedImage_decoding => 'Reconstruction… environ 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Image incomplète — $received sur $total paquets reçus';
  }

  @override
  String get receivedImage_corrupt => 'L\'image n\'a pas pu être reconstruite';

  @override
  String get receivedImage_decoderMissing =>
      'Image reçue — le décodage des images est désactivé';

  @override
  String get receivedImage_evicted => 'L\'image n\'est plus enregistrée';

  @override
  String get receivedImage_retry => 'Réessayer';

  @override
  String get receivedImage_decodeAgain => 'Décoder à nouveau';

  @override
  String get receivedImage_openSettings => 'Configurer';

  @override
  String get receivedImage_tapToProcess => 'Appuyez pour traiter';

  @override
  String get receivedImage_save => 'Enregistrer l\'image';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Reconstruite par IA à partir de $bytes octets ; les détails fins sont générés, pas transmis.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Reconstruite par IA';

  @override
  String get receivedImage_packetInfo => 'Informations sur le paquet';

  @override
  String get receivedImage_parityRecovered =>
      'Un paquet a été reconstitué à partir du paquet de récupération.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Reconstruite en $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Impossible d\'enregistrer l\'image';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'paquets',
      one: 'paquet',
    );
    return '$bytes octets · $packets $_temp0';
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
    return 'Plus de 158 octets : envoi au maximum $count fois';
  }

  @override
  String get reviewMode_dialogTitle => 'Activer le mode revue ?';

  @override
  String get reviewMode_dialogBody =>
      'Le mode revue se connecte à une radio simulée avec des contacts, canaux et messages d\'exemple. Aucune radio réelle n\'est nécessaire.';

  @override
  String get reviewMode_confirm => 'Activer';

  @override
  String get reviewMode_cancel => 'Annuler';

  @override
  String get reviewMode_banner => 'Mode revue — données simulées';

  @override
  String get reviewMode_sendTest => 'Envoyer un message test';

  @override
  String get reviewMode_testSent => 'Un message test arrivera sous peu.';

  @override
  String get reviewMode_exit => 'Quitter';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Impossible de démarrer le mode revue : $error';
  }

  @override
  String get channels_waitForSync =>
      'Les canaux sont encore en cours de chargement depuis la radio. Réessayez quand la synchronisation sera terminée.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'Le nom est trop long (max. $maxBytes octets).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field : saisissez une valeur';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Nombre maximal de sauts en flood pour les adverts';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Nombre maximal de sauts qu’un advert diffusé en flood peut parcourir (0-64, 8 par défaut)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Nombre maximal de sauts en flood sans région';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Nombre maximal de sauts pour les floods sans portée régionale (0-64, 64 par défaut). Une valeur faible comme 3 garde le trafic sans région local.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Comme le maximum en flood';

  @override
  String get repeater_rxDelay => 'Délai de réception';

  @override
  String get repeater_rxDelayHelper =>
      'Retient les paquets flood reçus avec un signal faible avant de les retransmettre, afin que les chemins à signal fort passent en premier et que moins de doublons soient envoyés (0-20, 0 désactive).';

  @override
  String get repeater_cad => 'Détection d’activité du canal';

  @override
  String get repeater_cadHelper =>
      'Écoute l’activité avant d’émettre et attend tant que le canal est occupé. Fonctionne avec le seuil de perturbation.';

  @override
  String get repeater_adcMultiplier => 'Calibrage de la tension de la batterie';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplicateur de la mesure de tension de la batterie (0-10). 0 utilise la valeur par défaut de la carte.';

  @override
  String get repeater_boardSupportNote =>
      'Toutes les cartes ne le prennent pas en charge. Les cartes non compatibles refusent la modification.';

  @override
  String get repeater_extraSf => 'Facteurs de répartition (SF) supplémentaires';

  @override
  String get repeater_extraSfHelper =>
      'Jusqu’à 3 facteurs de répartition (SF) supplémentaires à écouter en même temps, séparés par des virgules (par exemple 9,10). Laissez vide pour désactiver.';

  @override
  String get repeater_lr2021Only =>
      'Uniquement pour les répéteurs dotés d’une radio LR2021. Les autres répéteurs n’ont pas ce paramètre et le refusent.';

  @override
  String get losMapDetailTooltip => 'Détail de la carte';

  @override
  String get losUnitsTooltip => 'Unités';

  @override
  String get losDistance => 'Distance';

  @override
  String get losClearance => 'Dégagement';

  @override
  String get losBlockedBy => 'Bloqué par';

  @override
  String get losObstruction => 'Obstacle';

  @override
  String losDistanceFromA(String distance) {
    return '$distance depuis A';
  }

  @override
  String get losWorstBadge => 'PIRE';

  @override
  String losBlockedAmount(String amount) {
    return 'Bloqué $amount';
  }

  @override
  String get losFromA => 'Depuis A';

  @override
  String get losFromB => 'Depuis B';

  @override
  String get losElevation => 'Altitude';

  @override
  String get losCenterOnMap => 'Centrer sur la carte';

  @override
  String get losStatusClear => 'Dégagé';

  @override
  String get losStatusMarginal => 'Limite';

  @override
  String get losStatusBlocked => 'Bloqué';

  @override
  String get losStatusCheckingShort => 'Vérification';

  @override
  String get losStatusNoResult => 'Aucun résultat';

  @override
  String get losSelectedPill => 'Sélectionné';

  @override
  String get gif_tapToLoad => 'Touchez pour charger le GIF';

  @override
  String get gif_loadFailedRetry =>
      'Impossible de charger le GIF\nTouchez pour réessayer';

  @override
  String get qr_cameraPermissionDenied =>
      'Autorisation de la caméra refusée.\nVeuillez activer l\'accès à la caméra dans les réglages.';

  @override
  String get qr_cameraUnsupported =>
      'Caméra non prise en charge sur cet appareil.';

  @override
  String get qr_cameraUnavailableTitle => 'Caméra non disponible';

  @override
  String get qr_cameraUnavailableDesktop =>
      'L\'application ne peut pas utiliser la caméra sous Windows et Linux. Scannez plutôt un QR code depuis une image.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Échec du démarrage de la caméra.\n$details';
  }

  @override
  String get qr_flash => 'Flash';

  @override
  String get qr_switchCamera => 'Changer de caméra';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Le modèle d\'image n\'a pas pu être téléchargé : $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Masquer : masqué jusqu\'à ce que vous quittiez la carte.';

  @override
  String get map_markerRemoveHint =>
      'Supprimer : reste masqué jusqu\'à sa restauration depuis le menu des filtres.';

  @override
  String get map_markerRemoved => 'Marqueur supprimé';

  @override
  String get map_restoreRemovedMarkers => 'Restaurer les marqueurs supprimés';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count supprimé(s)';
  }

  @override
  String map_markersRestored(int count) {
    return '$count marqueurs restaurés';
  }

  @override
  String get map_setLocationConfirmTitle => 'Définir comme votre position ?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Votre nœud annoncera cette position :\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Définir la position';

  @override
  String get map_locationSetSuccess => 'Position du nœud mise à jour';

  @override
  String get map_locationSetFailed =>
      'L\'appareil n\'a pas confirmé la nouvelle position. Réessayez.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count marqueurs ici';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count marqueurs partagés. Touchez pour les lister.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Vous et $count marqueurs';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Marqueur partagé : $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Actualiser la position';

  @override
  String get map_locationUpdated => 'Position actualisée';

  @override
  String map_locationNotShared(String name) {
    return '$name a répondu sans position';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Aucune réponse de $name';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return 'Zoom $zoom';
  }

  @override
  String mapCache_sizeBytes(String size) {
    return '$size o';
  }

  @override
  String mapCache_sizeKilobytes(String size) {
    return '$size Ko';
  }

  @override
  String mapCache_sizeMegabytes(String size) {
    return '$size Mo';
  }

  @override
  String mapCache_sizeGigabytes(String size) {
    return '$size Go';
  }

  @override
  String mapCache_downloadCancelled(int count) {
    return 'Téléchargement annulé. $count tuiles mises en cache.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Zone trop grande';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Cette zone nécessite $count tuiles, soit plus que la limite de $max. Choisissez une zone plus petite ou réduisez le zoom maximal.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Cela efface tous les messages de cette conversation sur cet appareil. Action irréversible.';

  @override
  String get channels_clearChatConfirm =>
      'Cela efface tous les messages de ce canal sur cet appareil, y compris les images reçues. Action irréversible.';

  @override
  String get channels_timeNow => 'maint.';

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
    return '$days j';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Inconnu';

  @override
  String get pathMap_noSelfGpsFix => 'Le nœud local n\'a pas de position GPS';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Impossible d\'envoyer la trace du chemin : $error';
  }

  @override
  String get losErrorNoInternet =>
      'Les données d\'altitude nécessitent une connexion Internet';

  @override
  String get losResultStale => 'Obsolète : la hauteur de l\'antenne a changé';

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
  String get telemetry_loading => 'Chargement de la télémétrie…';

  @override
  String telemetry_axisValue(String x, String y, String z) {
    return 'X : $x, Y : $y, Z : $z';
  }

  @override
  String telemetry_colourValue(String red, String green, String blue) {
    return 'R : $red, V : $green, B : $blue';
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
      'Non connecté à une radio. Connectez-vous et réessayez.';

  @override
  String get settings_requiresConnection =>
      'Connectez-vous à une radio pour l\'utiliser';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Puissance TX invalide ($min à $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved =>
      'Paramètres du contact enregistrés';

  @override
  String get settings_locationClearHelper =>
      'Laissez les deux champs vides pour supprimer votre position.';

  @override
  String get settings_locationCleared => 'Position supprimée';

  @override
  String get settings_regionFetchDiscovering =>
      'Recherche de répéteurs à proximité…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Interrogation du répéteur $current sur $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Aucun répéteur connu pour le moment. Ajoutez un répéteur comme contact ou attendez qu\'un répéteur s\'annonce, puis réessayez.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Aucun répéteur à proximité n\'a répondu. Rapprochez-vous d\'un répéteur et réessayez.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Routage';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Réinitialiser les paramètres de routage';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Rétablir les paramètres de routage de cette section à leurs valeurs par défaut';

  @override
  String get appSettings_routingResetToDefault =>
      'Paramètres de routage réinitialisés';

  @override
  String get appSettings_imageMessagesSection => 'Messages image';

  @override
  String get appSettings_showApiKey => 'Afficher la clé API';

  @override
  String get appSettings_hideApiKey => 'Masquer la clé API';

  @override
  String get translation_defaultModelName => 'Modèle';

  @override
  String translation_downloadProgressBytes(String fileName, String current) {
    return '$fileName : $current Mo';
  }

  @override
  String translation_downloadProgressTotal(
    String fileName,
    String current,
    String total,
    String percent,
  ) {
    return '$fileName : $current / $total Mo ($percent %)';
  }

  @override
  String translation_downloadedModelDetails(String size, String source) {
    return '$size Mo • $source';
  }

  @override
  String get repeater_radioDisconnected => 'Radio déconnectée';

  @override
  String get repeater_radioDisconnectedHint =>
      'Reconnectez-vous à votre radio pour envoyer des commandes, actualiser ou enregistrer les modifications.';

  @override
  String get repeater_cliSend => 'Envoyer la commande';

  @override
  String get repeater_cliCopyTranscript => 'Copier la transcription';

  @override
  String get repeater_cliShareTranscript => 'Partager la transcription';

  @override
  String get repeater_cliTranscriptCopied => 'Transcription copiée';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Effacer l\'historique des commandes ? Action irréversible.';

  @override
  String get repeater_cliSearchCommands => 'Rechercher des commandes';

  @override
  String get repeater_cliNoMatchingCommands => 'Aucune commande correspondante';

  @override
  String get debugLog_clearConfirm =>
      'Effacer toutes les entrées du journal ? Action irréversible.';

  @override
  String get repeater_unsavedChangesTitle => 'Modifications non enregistrées';

  @override
  String get repeater_unsavedChangesMessage =>
      'Vous avez des modifications non enregistrées sur le répéteur.';

  @override
  String get repeater_discardChanges => 'Abandonner';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action : commande envoyée. Le répéteur ne répond pas à cette commande.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting : $value n\'est pas valide';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'La clé privée doit comporter exactement $length caractères hexadécimaux';
  }

  @override
  String get contacts_advertFailed => 'Impossible d\'envoyer l\'annonce';

  @override
  String get contacts_manageGroups => 'Gérer les groupes';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Préfixe de clé $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID : $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Connecté à';

  @override
  String get usbChooseSerialPort => 'Choisir le port série';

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
    return '$days j $hours h';
  }

  @override
  String get networkMap_settingsSection => 'Carte du réseau';

  @override
  String get networkMap_uploadTitle => 'Partager ce que ma radio entend';

  @override
  String get networkMap_uploadExplanation =>
      'Lorsque cette option est activée et que votre radio est connectée, l\'application envoie un court résumé des paquets entendus par votre radio à la carte du réseau MeshCore Open, afin que chacun puisse voir quels répéteurs existent et comment ils sont reliés. Elle envoie le type, la route, les sauts, la puissance du signal et la taille de chaque paquet, ainsi que les noms et les positions approximatives des répéteurs issus de leurs propres adverts. Elle n\'envoie jamais le texte des messages, qui parle à qui, les noms des canaux, vos contacts ni votre position exacte : les positions sont arrondies à environ 2 km, et votre application reçoit chaque jour un nouvel identifiant aléatoire.';

  @override
  String get networkMap_whatWeCollect => 'Ce que nous collectons';

  @override
  String get networkMap_promptTitle =>
      'Aider à construire la carte du réseau ?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open peut partager ce que votre radio entend avec la carte publique du réseau sur map.meshcoreopen.org, afin que chacun puisse voir quels répéteurs existent et comment ils sont reliés.\n\nElle n\'envoie jamais le texte des messages, qui parle à qui, les noms des canaux, vos contacts ni votre position exacte. Les positions sont arrondies à environ 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Vous pouvez modifier cela à tout moment dans Paramètres → Paramètres de l\'application → Carte du réseau.';

  @override
  String get networkMap_promptAccept => 'Partager';

  @override
  String get networkMap_promptDecline => 'Non merci';

  @override
  String get networkMap_statusOff => 'Désactivé. Rien n\'est envoyé.';

  @override
  String get networkMap_statusWaiting =>
      'Activé. En attente d\'une connexion radio.';

  @override
  String get networkMap_statusNothingSent =>
      'Activé. Rien n\'a encore été envoyé.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Dernier envoi $time. $count paquets aujourd\'hui.';
  }

  @override
  String get networkMap_sourceLocal => 'Local';

  @override
  String get networkMap_sourceOnline => 'En ligne';

  @override
  String get networkMap_sourceBoth => 'Les deux';

  @override
  String get networkMap_sourceLocalHint => 'Nœuds entendus par votre radio';

  @override
  String get networkMap_sourceOnlineHint =>
      'Répéteurs de la carte du réseau en ligne';

  @override
  String get networkMap_sourceBothHint =>
      'Les nœuds de votre radio plus la carte du réseau en ligne';

  @override
  String get networkMap_zoomInHint =>
      'Zoomez pour voir la carte du réseau en ligne';

  @override
  String get networkMap_loadFailed =>
      'Impossible de charger la carte du réseau en ligne';

  @override
  String get networkMap_inYourContacts => 'Dans vos contacts';

  @override
  String get networkMap_status => 'Statut';

  @override
  String get networkMap_statusActive => 'Actif durant la dernière heure';

  @override
  String get networkMap_statusRecent => 'Entendu durant le dernier jour';

  @override
  String get networkMap_statusStale => 'Pas entendu récemment';

  @override
  String get networkMap_confirmed => 'Confirmé';

  @override
  String get networkMap_singleSource => 'Source unique, pas encore confirmé';

  @override
  String get networkMap_reports => 'Rapports';

  @override
  String get networkMap_locationEstimated =>
      'Position approximative, estimée d\'après ceux qui l\'ont entendu';

  @override
  String get networkMap_locationAdvertised =>
      'Position approximative, issue de son propre advert';

  @override
  String get networkMap_heardByRadio => 'Entendu par votre radio';

  @override
  String get networkMap_inYourArea => 'Dans votre zone';

  @override
  String get networkMap_farAway =>
      'Trop loin. La gestion ne pourra pas l\'atteindre.';

  @override
  String get networkMap_addToContacts => 'Ajouter aux contacts';

  @override
  String get networkMap_manage => 'Gérer';

  @override
  String get networkMap_addedToContacts => 'Ajouté aux contacts';

  @override
  String get networkMap_addFailed => 'Impossible d\'ajouter aux contacts';

  @override
  String get networkMap_unnamed => 'Répéteur sans nom';

  @override
  String get holidayGreeting_halloween =>
      'Joyeux Halloween|Joyeuse Halloween|Bon Halloween|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Joyeux Thanksgiving|Joyeuse Action de grâce|Joyeux Jour de l\'Action de grâce|Bon Thanksgiving|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Joyeux Noël|Joyeuses fêtes|Bon Noël|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Bonne année|Bonne et heureuse année|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Charger les anciens messages';

  @override
  String get messageFilter_title => 'Filtre de messages';

  @override
  String get messageFilter_settingsSubtitle =>
      'Masquer les spams et les messages répétés';

  @override
  String get messageFilter_enabled => 'Filtrer les messages';

  @override
  String get messageFilter_filteringSection => 'Filtrage';

  @override
  String get messageFilter_enabledSubtitle =>
      'S\'applique à tous les canaux, sauf désactivation dans le menu du canal';

  @override
  String get messageFilter_info =>
      'Masque les spams et les messages répétés dans les canaux. Fonctionne uniquement dans l\'application et n\'affecte pas votre radio compagnon.';

  @override
  String get messageFilter_displayTitle => 'Messages filtrés';

  @override
  String get messageFilter_displayHide => 'Masquer complètement';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Masquer les messages filtrés au lieu d\'afficher un indicateur';

  @override
  String get messageFilter_rulesSection => 'Vos règles';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Règles ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Règles';

  @override
  String get messageFilter_rulesHint =>
      'Masquer des messages par mot, phrase ou nom d\'expéditeur';

  @override
  String get messageFilter_rulesEmptyTitle => 'Aucune règle pour l\'instant';

  @override
  String get messageFilter_rulesEmpty =>
      'Ajoutez un mot, une phrase ou un nom d\'expéditeur pour masquer les messages correspondants';

  @override
  String get messageFilter_addRule => 'Ajouter une règle';

  @override
  String get messageFilter_editRule => 'Modifier la règle';

  @override
  String get messageFilter_rulePattern => 'Mot, phrase ou nom';

  @override
  String get messageFilter_rulePatternHint => 'p. ex. meshos';

  @override
  String get messageFilter_ruleWhere => 'Chercher dans';

  @override
  String get messageFilter_ruleFieldText => 'Texte du message';

  @override
  String get messageFilter_ruleFieldSender => 'Nom de l\'expéditeur';

  @override
  String get messageFilter_ruleFieldBoth => 'Les deux';

  @override
  String get messageFilter_ruleMatch => 'Correspondance';

  @override
  String get messageFilter_ruleMatchContains => 'Contient';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Mot entier';

  @override
  String get messageFilter_ruleMatchExact => 'Exacte';

  @override
  String get messageFilter_ruleDeleted => 'Règle supprimée';

  @override
  String get messageFilter_ruleSaved => 'Règle enregistrée';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count règles supprimées',
      one: '1 règle supprimée',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Supprimer les règles ?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count règles du filtre de messages ?',
      one: 'Supprimer 1 règle du filtre de messages ?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count règles activées',
      one: '1 règle activée',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count règles désactivées',
      one: '1 règle désactivée',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Rechercher des règles';

  @override
  String get messageFilter_rulesNoResults => 'Aucune règle correspondante';

  @override
  String get messageFilter_selectRules => 'Sélectionner des règles';

  @override
  String get messageFilter_turnOn => 'Activer';

  @override
  String get messageFilter_turnOff => 'Désactiver';

  @override
  String get messageFilter_automaticSection => 'Automatique';

  @override
  String get messageFilter_duplicates => 'Messages répétés';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Renvoyé par une même personne, ou par 3 personnes ou plus';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Envois comptés comme répétition : $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'Une même personne, chaque envoi moins de 10 minutes après le précédent';

  @override
  String get messageFilter_repeatedCharacters => 'Caractères répétés';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Longues séquences d\'un même caractère, comme « aaaaaaaaaaaaaaaaaaaa »';

  @override
  String get messageFilter_futureTimestamps => 'Messages datés du futur';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Envoyés avec plus de 5 minutes d\'avance. Masque aussi les personnes dont l\'horloge radio est fausse.';

  @override
  String get messageFilter_learning => 'Apprendre des signalements de spam';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return '$spam marqué(s) comme spam, $notSpam comme pas un spam';
  }

  @override
  String get messageFilter_resetLearning => 'Réinitialiser l\'apprentissage';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Oublier tout ce qui a été appris des messages marqués comme spam et des messages récents';

  @override
  String get messageFilter_resetLearningNothing =>
      'Rien n\'a encore été appris';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Oublier tout ce que le filtre a appris ? Vos règles sont conservées.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Messages filtrés ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Liste des messages filtrés récents de tous les canaux (200 au maximum)';

  @override
  String get messageFilter_filteredMessagesEmpty => 'Aucun message filtré';

  @override
  String get messageFilter_ghostSingle => 'Message masqué · Appuyez pour voir';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages masqués · Appuyez pour voir',
      one: '$count message masqué · Appuyez pour voir',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Message masqué affiché · Appuyez pour masquer';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages masqués affichés · Appuyez pour masquer',
      one: '1 message masqué affiché · Appuyez pour masquer',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Filtré : correspond à « $pattern »';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Filtré : expéditeur « $pattern »';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Filtré : caractères répétés';

  @override
  String get messageFilter_reasonDuplicate => 'Filtré : message répété';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Filtré : même message de plusieurs expéditeurs';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Filtré : envoyé avec une heure future';

  @override
  String get messageFilter_reasonLearned =>
      'Filtré : ressemble aux messages que vous avez marqués comme spam';

  @override
  String get messageFilter_reasonManual =>
      'Filtré : vous avez marqué ce message comme spam';

  @override
  String get messageFilter_notSpam => 'Pas un spam';

  @override
  String get messageFilter_hideAgain => 'Masquer';

  @override
  String get messageFilter_markSpam => 'Marquer comme spam';

  @override
  String get messageFilter_markedSpam => 'Marqué comme spam';

  @override
  String get messageFilter_markedNotSpam => 'Marqué comme pas un spam';

  @override
  String get messageFilter_filterSender => 'Filtrer cet expéditeur';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Masquer tous les messages de « $name » ?';
  }

  @override
  String get messageFilter_filterLikeThis =>
      'Filtrer les messages comme celui-ci…';

  @override
  String get messageFilter_channelToggle => 'Filtrer les messages de ce canal';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Masqué par votre filtre de messages';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Hors ligne · $name';
  }

  @override
  String get appBar_offline => 'Hors ligne';

  @override
  String get appBar_reconnecting => 'Reconnexion…';

  @override
  String get connectSheet_title => 'Connecter une radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Se reconnecter à $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Choisir une radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB ou TCP';

  @override
  String get connectSheet_stopReconnecting => 'Arrêter la reconnexion';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Impossible de joindre $name. Vérifiez qu\'elle est allumée et à proximité.';
  }

  @override
  String get chat_composerOffline =>
      'Connectez-vous à une radio pour envoyer des messages';

  @override
  String get modelDownload_notDownloaded => 'Non téléchargé';

  @override
  String get modelDownload_downloading => 'Téléchargement';

  @override
  String get modelDownload_active => 'Actif';

  @override
  String get modelDownload_failed => 'Échec du téléchargement';

  @override
  String get modelDownload_incomplete => 'Incomplet';

  @override
  String get modelDownload_verifying => 'Vérification du téléchargement';

  @override
  String get modelDownload_useModel => 'Utiliser ce modèle';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Impossible de retirer le modèle : $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Compression';

  @override
  String chatCompression_label(String mode) {
    return 'Compression : $mode';
  }

  @override
  String get chatCompression_off => 'Désactivée';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'S\'applique aux messages que vous envoyez dans cette discussion. Enregistré sur ce téléphone.';

  @override
  String get chatCompression_offDescription =>
      'Aucune compression. Envoie votre texte tel quel. Toutes les applis peuvent le lire. N\'économise aucun octet.';

  @override
  String get chatCompression_smazDescription =>
      'Compression sans perte pour les textes courts. L\'appli du destinataire doit prendre en charge SMAZ ; les autres affichent un texte illisible « s:… ». Utilisée uniquement si elle réduit le message, donc tous les messages ne sont pas compressés.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Avec perte. Remplace certaines lettres cyrilliques par des lettres latines similaires (А→A, З→3) pour économiser des octets. Lisible dans toute appli sans décodage, mais les caractères exacts changent, y compris dans vos propres messages envoyés ici. La copie, la recherche et les textes techniques peuvent être affectés. Les résultats dépendent du profil choisi.';

  @override
  String get chatCompression_profile => 'Profil Cyr2Lat';

  @override
  String get chatCompression_noStorageId =>
      'Impossible de modifier la compression tant que ce canal n\'est pas synchronisé depuis la radio.';

  @override
  String get chatCompression_saveFailed =>
      'Impossible d\'enregistrer le réglage de compression. Le réglage enregistré est affiché.';

  @override
  String get messageMeta_smazCompressed => 'Compressé avec SMAZ';

  @override
  String get addContact_title => 'Ajouter un contact';

  @override
  String get addContact_infoBanner =>
      'Si vous connaissez la clé publique d\'une personne à contacter, vous pouvez l\'ajouter manuellement sans attendre son annonce.';

  @override
  String get addContact_contactType => 'Type de contact';

  @override
  String get addContact_name => 'Nom';

  @override
  String get addContact_nameRequired => 'Veuillez saisir un nom';

  @override
  String get addContact_publicKeyHex => 'Clé publique (hex)';

  @override
  String get addContact_publicKeyRequired => 'Veuillez saisir une clé publique';

  @override
  String get addContact_publicKeyInvalid =>
      'La clé publique doit comporter 64 caractères hexadécimaux (32 octets)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Clé publique renseignée. Choisissez un type de contact, saisissez un nom et appuyez sur Enregistrer.';

  @override
  String get addContact_fromDiscovered =>
      'Ajouter depuis les contacts découverts';

  @override
  String get addContact_saveFailed => 'Échec de l\'ajout du contact.';

  @override
  String get coordinateMap_title => 'Position';

  @override
  String get coordinate_copyLocation => 'Copier la position';

  @override
  String get coordinate_openInMaps => 'Ouvrir dans les cartes';

  @override
  String get coordinate_copied => 'Position copiée';

  @override
  String get chess_menuGames => 'Parties d\'échecs';

  @override
  String chess_menuGamesCount(int count) {
    return 'Parties d\'échecs ($count)';
  }

  @override
  String get chess_sheetTitle => 'Échecs';

  @override
  String get chess_sectionNewGame => 'Nouvelle partie';

  @override
  String get chess_sectionYourGames => 'Vos parties';

  @override
  String get chess_sectionInvites => 'Invitations ouvertes';

  @override
  String get chess_sectionLive => 'Parties en direct';

  @override
  String get chess_sectionFinished => 'Terminées';

  @override
  String get chess_newChallenge => 'Défier quelqu\'un';

  @override
  String get chess_newChallengeSubtitle =>
      'Choisissez une personne entendue récemment sur ce canal';

  @override
  String get chess_newOpenInvite => 'Publier une invitation ouverte';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Toute personne sur ce canal peut accepter';

  @override
  String get chess_emptyTitle => 'Aucune partie pour l\'instant';

  @override
  String get chess_emptySubtitle =>
      'Défiez quelqu\'un ou publiez une invitation ouverte. Tout le monde sur le canal peut regarder.';

  @override
  String chess_vs(String white, String black) {
    return '$white contre $black';
  }

  @override
  String get chess_unknownPlayer => 'Inconnu';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter a défié $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Votre invitation ouverte';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Vous avez défié $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Partie avec $name';
  }

  @override
  String get chess_rowStarting => 'En attente du début de la partie';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Coup $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name cherche un adversaire';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name vous a défié';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Temps par coup : $deadline';
  }

  @override
  String get chess_accept => 'Accepter';

  @override
  String get chess_decline => 'Refuser';

  @override
  String get chess_remove => 'Retirer';

  @override
  String get chess_cancelInvite => 'Annuler l\'invitation';

  @override
  String get chess_cancelInviteTitle => 'Annuler cette invitation ?';

  @override
  String get chess_sendFailed =>
      'Envoi impossible. Vérifiez la connexion à la radio.';

  @override
  String chess_challengeSent(String name) {
    return 'Défi envoyé à $name';
  }

  @override
  String get chess_inviteSent => 'Invitation ouverte publiée';

  @override
  String get chess_pickOpponent => 'Qui défier';

  @override
  String get chess_noRecentSenders =>
      'Personne n\'a publié sur ce canal récemment.';

  @override
  String get chess_deadlineLabel => 'Temps par coup';

  @override
  String get chess_deadlineNone => 'Sans limite';

  @override
  String get chess_deadline15m => '15 minutes';

  @override
  String get chess_deadline1h => '1 heure';

  @override
  String get chess_deadline6h => '6 heures';

  @override
  String get chess_deadline1d => '1 jour';

  @override
  String get chess_deadline3d => '3 jours';

  @override
  String get chess_colourLabel => 'Votre couleur';

  @override
  String get chess_colourRandom => 'Aléatoire';

  @override
  String get chess_colourWhite => 'Blancs';

  @override
  String get chess_colourBlack => 'Noirs';

  @override
  String get chess_sendChallenge => 'Envoyer le défi';

  @override
  String get chess_postInvite => 'Publier l\'invitation';

  @override
  String get chess_gameGone => 'Cette partie n\'est plus disponible.';

  @override
  String chess_playerYou(String name) {
    return '$name (vous)';
  }

  @override
  String get chess_toMoveChip => 'Au trait';

  @override
  String get chess_statusYourMove => 'À vous de jouer';

  @override
  String chess_statusWaiting(String name) {
    return 'En attente de $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name au trait';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '$time restant pour ce coup';
  }

  @override
  String get chess_statusOverdue => 'Le temps pour ce coup est écoulé';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name propose la nulle';
  }

  @override
  String get chess_statusUnknownPosition =>
      'L\'échiquier apparaîtra au prochain coup.';

  @override
  String get chess_statusUnverified =>
      'Joueurs pas encore confirmés. Demandez une mise à jour pour les vérifier.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Joueurs non confirmés : ce téléphone n\'a pas entendu l\'invitation.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Votre coup n\'est peut-être pas parti. Appuyez sur « Demander une mise à jour » pour le renvoyer.';

  @override
  String get chess_actionResign => 'Abandonner';

  @override
  String get chess_actionOfferDraw => 'Proposer la nulle';

  @override
  String get chess_actionAcceptDraw => 'Accepter la nulle';

  @override
  String get chess_actionClaimTimeout => 'Réclamer la victoire au temps';

  @override
  String get chess_actionNudge => 'Demander une mise à jour';

  @override
  String get chess_actionNudgeTooltip =>
      'Demander aux joueurs de renvoyer le dernier coup';

  @override
  String get chess_resignConfirmTitle => 'Abandonner cette partie ?';

  @override
  String get chess_resignConfirmBody => 'Votre adversaire gagne.';

  @override
  String get chess_movesTitle => 'Coups';

  @override
  String get chess_noMovesYet => 'Aucun coup pour l\'instant';

  @override
  String get chess_movesMissed => '(manqué)';

  @override
  String get chess_promoteTitle => 'Promouvoir en';

  @override
  String get chess_pieceQueen => 'Dame';

  @override
  String get chess_pieceRook => 'Tour';

  @override
  String get chess_pieceBishop => 'Fou';

  @override
  String get chess_pieceKnight => 'Cavalier';

  @override
  String get chess_pieceKing => 'Roi';

  @override
  String get chess_piecePawn => 'Pion';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square : $piece, blancs';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square : $piece, noirs';
  }

  @override
  String get chess_resultDraw => 'Nulle';

  @override
  String chess_resultWon(String name) {
    return '$name a gagné';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Échec et mat';

  @override
  String get chess_endResignation => 'Abandon';

  @override
  String get chess_endTimeout => 'Au temps';

  @override
  String get chess_endDrawAgreed => 'Nulle par accord';

  @override
  String get chess_endStalemate => 'Pat';

  @override
  String get chess_endInsufficient => 'Matériel insuffisant pour mater';

  @override
  String get chess_endFiftyMoves => 'Règle des 50 coups';

  @override
  String get chess_endRepetition => 'Répétition';

  @override
  String get chess_endCancelled => 'Invitation annulée';

  @override
  String get chess_endDeclined => 'Défi refusé';

  @override
  String get chess_endExpired => 'Invitation expirée';

  @override
  String get chess_endTaken => 'Quelqu\'un d\'autre a accepté avant';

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
    return '$days j $hours h';
  }

  @override
  String get chess_notificationSender => 'Échecs';

  @override
  String chess_notifyChallenge(String name) {
    return '$name vous a défié à une partie';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name a accepté votre partie';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name a accepté votre partie. Vous jouez les blancs, à vous de jouer.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name a refusé votre défi';
  }

  @override
  String get chess_notifyTaken =>
      'Quelqu\'un d\'autre a accepté cette partie avant';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Votre partie a commencé. Vous jouez les blancs, à vous de jouer.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name a joué $move. À vous de jouer.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Votre partie avec $name est terminée';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name a abandonné. Vous gagnez.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name propose la nulle';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name a accepté la nulle';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name a réclamé la victoire au temps';
  }

  @override
  String get messageUrlImageLoadFailed => 'Impossible de charger l\'image';

  @override
  String get repeater_accessRegionsTitle => 'Accès et régions';

  @override
  String get repeater_aclAdd => 'Ajouter un compagnon';

  @override
  String get repeater_aclAddAction => 'Ajouter un compagnon';

  @override
  String get repeater_aclEmpty => 'Aucun compagnon dans l\'ACL';

  @override
  String get repeater_aclInvalidPubkey =>
      'Saisissez la clé publique complète (64 caractères hexadécimaux)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'Impossible de charger l\'ACL : $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Appuyez sur actualiser pour charger l\'ACL depuis le répéteur';

  @override
  String get repeater_aclManualAdd => 'Ajouter';

  @override
  String get repeater_aclManualEntry => 'Clé publique';

  @override
  String get repeater_aclManualEntryHelper =>
      'Clé publique complète en hexadécimal (64 caractères)';

  @override
  String get repeater_aclNoCompanionsFound => 'Aucun compagnon trouvé';

  @override
  String get repeater_aclRefresh => 'Actualiser l\'ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Supprimer $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Supprimer $name de l\'ACL ?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Supprimer de l\'ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Supprimer de l\'ACL';

  @override
  String get repeater_aclRole => 'Rôle';

  @override
  String get repeater_aclRoleAdmin => 'Administrateur';

  @override
  String get repeater_aclRoleGuest => 'Invité';

  @override
  String get repeater_aclRoleReadOnly => 'Lecture seule';

  @override
  String get repeater_aclRoleReadWrite => 'Lecture-écriture';

  @override
  String get repeater_aclScreenTitle => 'Liste de contrôle d\'accès';

  @override
  String get repeater_aclSearch => 'Rechercher des compagnons';

  @override
  String get repeater_aclTileSubtitle =>
      'Compagnons autorisés à se connecter à ce répéteur';

  @override
  String get repeater_aclTitle => 'Contrôle d\'accès';

  @override
  String get repeater_aclUnknownNode => 'Nœud inconnu';

  @override
  String get repeater_cliCommandCopied => 'Commande copiée';

  @override
  String get repeater_cliResendCommand => 'Renvoyer la commande';

  @override
  String get repeater_regionsAdd => 'Ajouter une région';

  @override
  String get repeater_regionsAddAction => 'Ajouter une région';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Sous-région de $parent';
  }

  @override
  String get repeater_regionsDefault => 'Région par défaut';

  @override
  String get repeater_regionsDefaultHelper =>
      'Portée utilisée pour le trafic propre à ce répéteur';

  @override
  String get repeater_regionsDefaultNone => 'Aucune';

  @override
  String get repeater_regionsEmpty => 'Aucune région définie';

  @override
  String get repeater_regionsFloodAllowed => 'Flood autorisé';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Autoriser le flood';

  @override
  String get repeater_regionsFloodDenied => 'Flood refusé';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Refuser le flood';

  @override
  String get repeater_regionsHasChildren =>
      'elle a des sous-régions. Supprimez-les d\'abord';

  @override
  String get repeater_regionsHome => 'Région d\'origine';

  @override
  String get repeater_regionsHomeHelper =>
      'Emplacement de ce répéteur dans l\'arborescence des régions';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Impossible de charger les régions : $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Appuyez sur actualiser pour charger les régions depuis le répéteur';

  @override
  String get repeater_regionsParent => 'Région parente';

  @override
  String get repeater_regionsParentHelper =>
      'Facultatif. Place la nouvelle région sous une région existante';

  @override
  String get repeater_regionsRefresh => 'Actualiser les régions';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Supprimer $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Supprimer $name du répéteur ?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Supprimer la région';

  @override
  String get repeater_regionsRemoveTooltip => 'Supprimer la région';

  @override
  String get repeater_regionsScreenTitle => 'Régions du répéteur';

  @override
  String get repeater_regionsTileSubtitle =>
      'Régions flood et région d\'origine de ce répéteur';

  @override
  String get repeater_regionsTitle => 'Régions';

  @override
  String get repeater_regionsWildcard => 'Sans portée (*)';

  @override
  String get repeater_startOta => 'Démarrer OTA';

  @override
  String get repeater_startOtaConfirm =>
      'Cela placera le répéteur en mode OTA. Continuer ?';

  @override
  String get repeater_startOtaSubtitle =>
      'Cela placera le répéteur en mode OTA';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Dernière connexion : $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow =>
      'Dernière connexion à l\'instant';

  @override
  String get deviceInfo_storage => 'Stockage';

  @override
  String deviceInfo_storageOf(String total) {
    return '/ ${total}Ko';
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
  String get deviceInfo_device => 'Appareil';

  @override
  String get deviceInfo_model => 'Modèle';

  @override
  String get deviceInfo_buildDate => 'Date de compilation';

  @override
  String get deviceInfo_runningSince => 'En marche depuis';

  @override
  String get deviceInfo_radioClock => 'Horloge de la radio';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration de retard';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration d\'avance';
  }

  @override
  String get deviceInfo_clockInSync => 'Synchronisée';

  @override
  String get deviceInfo_connection => 'Connexion';

  @override
  String get deviceInfo_link => 'Interface';

  @override
  String get deviceInfo_connectedSince => 'Connecté depuis';

  @override
  String get deviceInfo_lastConnected => 'Dernière connexion';

  @override
  String get deviceInfo_signal => 'Signal';

  @override
  String get deviceInfo_signalUpdated => 'Mis à jour toutes les 10s';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'Code PIN Bluetooth';

  @override
  String get deviceInfo_pinFixed => 'Fixe';

  @override
  String get deviceInfo_pinNotFixed => 'Non fixe';

  @override
  String get deviceInfo_pinNotFixedHint => 'Aléatoire ou 123456';

  @override
  String get deviceInfo_reportPinNotFixed =>
      'Non fixe (aléatoire ou par défaut)';

  @override
  String get deviceInfo_locationSet => 'Défini';

  @override
  String get deviceInfo_locationNotSet => 'Non défini';

  @override
  String get deviceInfo_showPin => 'Afficher le code PIN';

  @override
  String get deviceInfo_hidePin => 'Masquer le code PIN';

  @override
  String get deviceInfo_frequency => 'Fréquence';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'Puissance TX';

  @override
  String get deviceInfo_hashSize => 'Taille du hachage';

  @override
  String get deviceInfo_repeat => 'Répétition';

  @override
  String get deviceInfo_on => 'Activé';

  @override
  String get deviceInfo_off => 'Désactivé';

  @override
  String get deviceInfo_airtimeDescription =>
      'Total depuis le démarrage de la radio';

  @override
  String get deviceInfo_privacy => 'Confidentialité';

  @override
  String get deviceInfo_transmit => 'Émission';

  @override
  String get deviceInfo_receive => 'Réception';

  @override
  String get deviceInfo_telemetryDescription =>
      'De votre radio, mise à jour à l\'ouverture ou à l\'actualisation de la page';

  @override
  String get deviceInfo_asText => 'En texte';

  @override
  String get deviceInfo_viewAsText => 'Afficher en texte';

  @override
  String get deviceInfo_copied => 'Informations du périphérique copiées';

  @override
  String get deviceInfo_saved => 'Informations du périphérique enregistrées';

  @override
  String get deviceInfo_reportGenerated => 'Généré';

  @override
  String get deviceInfo_protocolVersion => 'Version du protocole';

  @override
  String get deviceInfo_customVars => 'Variables personnalisées';

  @override
  String get deviceInfo_maxTxPower => 'Puissance TX max.';

  @override
  String get deviceInfo_noiseFloor => 'Niveau de bruit';

  @override
  String get deviceInfo_lastRssi => 'Dernier RSSI';

  @override
  String get deviceInfo_lastSnr => 'Dernier SNR';

  @override
  String deviceInfo_db(String db) {
    return '$db dB';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '$days j $hours h';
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
      other: '$days jours',
      one: '$days jour',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '$hours heure',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '$hours heure',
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
  String get deviceInfo_app => 'Application';

  @override
  String get shareContact_title => 'Partager le contact';

  @override
  String get shareContact_scanHint => 'Scannez pour ajouter ce contact';

  @override
  String get shareContact_copyKey => 'Copier la clé';

  @override
  String get shareContact_shareFailed => 'Impossible de partager le contact';

  @override
  String get shareContact_info =>
      'Pour discuter directement avec quelqu\'un, cette personne doit vous avoir dans ses contacts et vous devez l\'avoir dans les vôtres.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Rejoindre #$tag ?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'Cela ajoute un canal hashtag public. Tout le monde peut le rejoindre.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'Cela ajoute un canal hashtag de la communauté $community. Seuls les membres de cette communauté peuvent le rejoindre.';
  }

  @override
  String get chat_joinHashtagAction => 'Rejoindre';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Impossible de rejoindre #$tag';
  }

  @override
  String get mention_suggestions => 'Suggestions de mention';

  @override
  String get mention_recent => 'Récent';

  @override
  String get repeater_deviceInfoSubtitle =>
      'Firmware et informations sur le propriétaire';

  @override
  String get repeaterInfo_operatorInfo => 'Informations sur le propriétaire';

  @override
  String get repeaterInfo_firmwareCopied => 'Version du firmware copiée';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Basé sur MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Build $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied =>
      'Informations sur le propriétaire copiées';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Pas de réponse du répéteur';

  @override
  String get repeaterInfo_needsFirmware =>
      'Le firmware de ce répéteur ne partage ni sa version ni les informations sur le propriétaire. Il faut la v1.12 ou une version ultérieure.';

  @override
  String get repeaterInfo_adminDetails => 'Détails administrateur';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Chaque valeur n\'est demandée que si vous la touchez';

  @override
  String get repeaterInfo_tapToLoad => 'Touchez pour charger';

  @override
  String get repeaterInfo_lastReset => 'Dernier redémarrage';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Arrêt : $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Non disponible sur ce firmware';

  @override
  String get repeaterInfo_notOnBoard => 'Non disponible sur cette carte';

  @override
  String get repeaterInfo_power => 'Alimentation';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB : $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Solaire : $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Externe : $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Charge : $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item : pas de réponse';
  }

  @override
  String get common_yes => 'Oui';

  @override
  String get common_no => 'Non';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Non définies';

  @override
  String get mcoimg_drawAction => 'Dessiner une image (MCOimg)';

  @override
  String get mcoimg_received => 'Image reçue';

  @override
  String get mcoimg_cannotSend =>
      'L\'image MCOimg ne tient pas dans un seul paquet';

  @override
  String get mcoimg_saved => 'Image enregistrée';

  @override
  String get mcoimg_startTitle => 'Envoyer un dessin';

  @override
  String get mcoimg_drawNew => 'Dessiner un nouveau MCOimg';

  @override
  String get mcoimg_drawShapes => 'Dessiner avec des formes et du texte';

  @override
  String get mcoimg_importPicture => 'Importer une photo';

  @override
  String get mcoimg_couldNotReadImage => 'Impossible de lire cette image';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes o)';
  }

  @override
  String get mcoimg_importTitle => 'Importer une image';

  @override
  String get mcoimg_size => 'Taille';

  @override
  String get mcoimg_palette => 'Palette';

  @override
  String get mcoimg_paletteMonochrome => 'Monochrome';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => 'Tramage';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return 'Utilisation de $profile, $width × $height, pour tenir dans un paquet';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget octets · 1 paquet';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget octets · 1 paquet · NE TIENT PAS';
  }

  @override
  String get mcoimg_useInEditor => 'Utiliser dans l\'éditeur';

  @override
  String get mcoimg_transportChannelData => 'Données de canal';

  @override
  String get mcoimg_transportChannelText => 'Texte de canal';

  @override
  String get mcoimg_transportDirectMessage => 'Message direct';

  @override
  String get mcoimg_sendTitle => 'Envoyer MCOimg';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget octets';
  }

  @override
  String get mcoimg_airtime => 'Temps d\'antenne';

  @override
  String get mcoimg_airtimeUnknown => 'inconnue';

  @override
  String get mcoimg_conversionWarning =>
      'Cet encodage convertit le dessin ; les couleurs ou la possibilité de le modifier peuvent changer.';

  @override
  String get mcoimg_doesNotFit => 'Trop grand';

  @override
  String get mcoimg_saveAsPng => 'Enregistrer en PNG';

  @override
  String get mcoimg_copyPayload => 'Copier la charge utile';

  @override
  String get mcoimg_payloadCopied => 'Charge utile de l\'image copiée';

  @override
  String get mcoimg_unsupportedFormat => 'Format d\'image non pris en charge';

  @override
  String get mcoimg_decodeFailed => 'Impossible d\'afficher cette image';

  @override
  String get mcoimg_editorTitle => 'Dessiner un MCOimg';

  @override
  String get mcoimg_textTitle => 'Texte';

  @override
  String get mcoimg_textHint => 'Texte à dessiner';

  @override
  String get mcoimg_canvasSize => 'Taille du canevas';

  @override
  String get mcoimg_previewAndSend => 'Aperçu et envoi';

  @override
  String get mcoimg_toolPencil => 'Crayon';

  @override
  String get mcoimg_toolEraser => 'Gomme';

  @override
  String get mcoimg_toolFill => 'Remplissage';

  @override
  String get mcoimg_toolPickColor => 'Choisir une couleur';

  @override
  String get mcoimg_toolDot => 'Point';

  @override
  String get mcoimg_toolLine => 'Ligne';

  @override
  String get mcoimg_toolRectangle => 'Rectangle';

  @override
  String get mcoimg_toolEllipse => 'Ellipse';

  @override
  String get mcoimg_redo => 'Rétablir';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes octets en trop';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Temps d\'antenne estimé (1 paquet, cette radio)';

  @override
  String get mcoimg_encoding => 'Encodage…';

  @override
  String get mcoimg_compressingFurther =>
      'Recherche d\'un encodage plus petit. Vous pouvez envoyer maintenant.';

  @override
  String get mcoimg_senderNameUnknown =>
      'L\'envoi sera possible une fois le nom de la radio connu.';

  @override
  String get mcoimg_radioDisconnected =>
      'Connectez une radio pour envoyer cette image.';

  @override
  String get mcoimg_previewFailed =>
      'Cet encodage ne se décode pas correctement, il ne peut donc pas être envoyé.';

  @override
  String get mcoimg_encodeFailed =>
      'Ce dessin ne peut pas être encodé. Essayez avec moins de couleurs ou moins de texte.';

  @override
  String get mcoimg_flattenToV3 =>
      'Aplatir en v3 (non modifiable, le texte devient des pixels)';

  @override
  String get mcoimg_flattenWarning =>
      'Les lignes, formes et textes deviennent des pixels. Les destinataires ne pourront pas les modifier.';

  @override
  String get mcoimg_keepEditing => 'Continuer à modifier';

  @override
  String get mcoimg_sendFailed =>
      'L\'image n\'a pas été envoyée. Votre dessin est conservé.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'La radio n\'a pas confirmé l\'image, elle n\'a peut-être pas été envoyée. Votre dessin est conservé.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'L\'image ne tient plus dans un seul paquet. Votre dessin est conservé.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'La connexion a changé. Vérifiez l\'aperçu et envoyez de nouveau.';

  @override
  String get mcoimg_imagePreview => 'Image';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Texte d\'origine';

  @override
  String get mcoimg_sendFailedRow => 'Non envoyée';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Non confirmée';

  @override
  String get mcoimg_toolSelect => 'Sélectionner et déplacer';

  @override
  String get mcoimg_toolPan => 'Déplacer la vue';

  @override
  String get mcoimg_toolPath => 'Tracé';

  @override
  String get mcoimg_toolWave => 'Courbe';

  @override
  String get mcoimg_strokeColor => 'Couleur de ligne';

  @override
  String get mcoimg_fillColor => 'Couleur de remplissage';

  @override
  String get mcoimg_noFill => 'Sans remplissage';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Épaisseur de ligne $width';
  }

  @override
  String get mcoimg_thinner => 'Ligne plus fine';

  @override
  String get mcoimg_thicker => 'Ligne plus épaisse';

  @override
  String get mcoimg_closedShape => 'Forme fermée';

  @override
  String get mcoimg_finishPath => 'Terminer le tracé';

  @override
  String get mcoimg_layers => 'Calques';

  @override
  String get mcoimg_pixelLayer => 'Calque de pixels';

  @override
  String mcoimg_layerText(String text) {
    return 'Texte : $text';
  }

  @override
  String get mcoimg_layerGroup => 'Groupe';

  @override
  String get mcoimg_bringForward => 'Avancer';

  @override
  String get mcoimg_sendBackward => 'Reculer';

  @override
  String get mcoimg_showLayer => 'Afficher le calque';

  @override
  String get mcoimg_hideLayer => 'Masquer le calque';

  @override
  String get mcoimg_hiddenNotSent =>
      'Les calques masqués restent ici mais ne sont pas envoyés.';

  @override
  String get mcoimg_applyStyle =>
      'Utiliser les couleurs et l\'épaisseur actuelles';

  @override
  String get mcoimg_editText => 'Modifier le texte';

  @override
  String get mcoimg_deeperCurve => 'Courbe plus marquée';

  @override
  String get mcoimg_shallowerCurve => 'Courbe plus douce';

  @override
  String get mcoimg_flipCurve => 'Inverser la courbe';

  @override
  String get mcoimg_zoomIn => 'Zoom avant';

  @override
  String get mcoimg_zoomOut => 'Zoom arrière';

  @override
  String get mcoimg_fitToView => 'Ajuster à la vue';

  @override
  String get mcoimg_pixelGrid => 'Grille de pixels';

  @override
  String get mcoimg_customSize => 'Taille personnalisée';

  @override
  String get mcoimg_width => 'Largeur';

  @override
  String get mcoimg_height => 'Hauteur';

  @override
  String get mcoimg_sizeRange => '1 à 256';

  @override
  String get mcoimg_apply => 'Appliquer';

  @override
  String get mcoimg_pixelPresets => 'Dessin en pixels';

  @override
  String get mcoimg_vectorPresets => 'Formes et texte';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Niveaux de gris $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Large gamme $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Palette actuelle';

  @override
  String get mcoimg_paletteRemapNote =>
      'Les couleurs déjà dessinées prennent la couleur la plus proche de la nouvelle palette.';

  @override
  String get mcoimg_customColor => 'Couleur personnalisée';

  @override
  String get mcoimg_customColorRequested => 'Demandée';

  @override
  String get mcoimg_customColorNearest => 'Plus proche dans la palette';

  @override
  String get mcoimg_red => 'Rouge';

  @override
  String get mcoimg_green => 'Vert';

  @override
  String get mcoimg_blue => 'Bleu';

  @override
  String get mcoimg_useColor => 'Utiliser la couleur';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Couleur $hex';
  }

  @override
  String get mcoimg_transparent => 'Transparent';

  @override
  String get mcoimg_clearTitle => 'Effacer le canevas ?';

  @override
  String get mcoimg_clearMessage =>
      'Tout ce que vous avez dessiné sera supprimé.';

  @override
  String get mcoimg_discardTitle => 'Abandonner ce dessin ?';

  @override
  String get mcoimg_discardMessage =>
      'Vos modifications de ce dessin seront perdues.';

  @override
  String get mcoimg_discard => 'Abandonner';

  @override
  String get mcoimg_tooManyColors =>
      'Ce dessin utilise déjà 64 couleurs. Choisissez une couleur déjà utilisée.';

  @override
  String get mcoimg_noTransparentColor =>
      'Toutes les couleurs de cette palette sont dans l\'image, aucune n\'est libre pour marquer la transparence.';

  @override
  String get mcoimg_transparencyDropped =>
      'Cette palette n\'a pas de couleur libre pour la transparence, les parties transparentes sont donc maintenant blanches.';

  @override
  String get mcoimg_textUnsupported =>
      'Ce texte contient des caractères qui ne peuvent pas être envoyés.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Taille du texte $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'La zone atteint le bord droit';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Largeur de la zone $width';
  }

  @override
  String get mcoimg_alignLeft => 'Gauche';

  @override
  String get mcoimg_alignCenter => 'Centre';

  @override
  String get mcoimg_alignRight => 'Droite';

  @override
  String get mcoimg_sizePending => 'Mesure de la taille…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget octets · tient';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget octets · $over en trop';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Canevas de dessin, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Plus d\'options';

  @override
  String get mcoimg_textSheetTitle => 'Texte';

  @override
  String get mcoimg_importTooLarge =>
      'Cette photo est trop grande pour être importée';

  @override
  String get mcoimg_importCrop => 'Rogner';

  @override
  String get mcoimg_cropAspectOriginal => 'Original';

  @override
  String get mcoimg_cropAspectSquare => 'Carré';

  @override
  String get mcoimg_cropAspectFree => 'Libre';

  @override
  String get mcoimg_cropReset => 'Réinitialiser le rognage';

  @override
  String get mcoimg_cropAreaLabel =>
      'Zone de rognage. Faites-la glisser pour la déplacer, ou faites glisser un coin pour la redimensionner.';

  @override
  String get mcoimg_importPreview => 'Aperçu';

  @override
  String get mcoimg_importOriginal => 'Original';

  @override
  String get mcoimg_importResult => 'Tel qu\'envoyé';

  @override
  String get mcoimg_importQuality => 'Taille et couleurs';

  @override
  String get mcoimg_scaling => 'Mise à l\'échelle';

  @override
  String get mcoimg_scalingPixelArt => 'Pixel art';

  @override
  String get mcoimg_scalingPhoto => 'Photo';

  @override
  String get mcoimg_scalingHelp =>
      'Pixel art conserve les contours nets et les couleurs exactes. Photo mélange les pixels voisins pour des dégradés plus doux.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count couleurs';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count niveaux de gris';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count couleurs, jeu étendu';
  }

  @override
  String get mcoimg_paletteExact =>
      'Cette palette contient toutes les couleurs de l\'image.';

  @override
  String get mcoimg_transparency => 'Transparence';

  @override
  String get mcoimg_transparencyHelp =>
      'Les pixels MCOimg sont soit totalement transparents, soit opaques. Les pixels partiellement transparents deviennent transparents ou sont mélangés à une couleur d\'arrière-plan.';

  @override
  String get mcoimg_transparencyKeep => 'Garder la transparence';

  @override
  String get mcoimg_transparencyFill => 'Remplir l\'arrière-plan';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Transparent sous $percent % d\'opacité';
  }

  @override
  String get mcoimg_backgroundColor => 'Couleur d\'arrière-plan';

  @override
  String get mcoimg_colorWhite => 'Blanc';

  @override
  String get mcoimg_colorLightGray => 'Gris clair';

  @override
  String get mcoimg_colorDarkGray => 'Gris foncé';

  @override
  String get mcoimg_colorBlack => 'Noir';

  @override
  String get mcoimg_colorRed => 'Rouge';

  @override
  String get mcoimg_colorGreen => 'Vert';

  @override
  String get mcoimg_colorBlue => 'Bleu';

  @override
  String get mcoimg_colorYellow => 'Jaune';

  @override
  String get mcoimg_bytesLabel => 'Octets';

  @override
  String get mcoimg_format => 'Format';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Mise à jour de l\'aperçu…';

  @override
  String get mcoimg_tryHarder => 'Chercher plus';

  @override
  String get mcoimg_tryHarderHelp =>
      'Cherche plus longtemps un encodage plus petit. Cela peut prendre un moment.';

  @override
  String get mcoimg_tryingHarder => 'Recherche en cours…';

  @override
  String get mcoimg_tooBigTitle => 'Trop grand pour être envoyé tel quel';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Il dépasse de $over octets la limite d\'un paquet. Vous pouvez quand même l\'ouvrir dans l\'éditeur pour le simplifier, ou choisir une taille ou une palette plus petite.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Envoyer plutôt comme photo';

  @override
  String get mcoimg_optimizeToFit => 'Optimiser pour tenir';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'Le dessin ne tient pas dans un paquet. Choisissez une version qui y tient. Rien ne change tant que vous n\'en choisissez pas une.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Actuel';

  @override
  String get mcoimg_fitExactPalette => 'Mêmes couleurs, palette plus petite';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Moins de couleurs : $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Plus petit : $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Aucune version plus petite ne convient. Simplifiez le dessin ou utilisez moins de couleurs.';

  @override
  String get mcoimg_fitSearching => 'Recherche de versions qui conviennent…';

  @override
  String get mcoimg_useThisVersion => 'Utiliser cette version';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes octets';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name a commencé une partie d\'échecs avec $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name a joué $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name a abandonné';
  }

  @override
  String get chess_noticeWatch => 'Regarder';

  @override
  String get appSettings_gameNotices => 'Annonces de parties dans les canaux';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Affiche les parties d\'échecs dans le canal. Vous pouvez les masquer pour un canal dans son menu. Les masquer n\'arrête pas la partie.';

  @override
  String get channels_gameNotices => 'Annonces de parties';

  @override
  String get channels_gameNoticesShown => 'Affichées dans ce canal';

  @override
  String get channels_gameNoticesHidden => 'Masquées dans ce canal';

  @override
  String get channels_gameNoticesDefault => 'Réglage de l\'application';

  @override
  String get chess_moveConfirmTitle => 'Jouer ce coup ?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Voulez-vous vraiment jouer $move ?';
  }

  @override
  String get chess_moveConfirmPlay => 'Jouer le coup';

  @override
  String get companionCli_title => 'CLI compagnon';

  @override
  String get companionCli_noReply => 'Aucune réponse reçue.';

  @override
  String get companionCli_requiresFirmware =>
      'Nécessite le firmware v1.18+ (ver code 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Exécuter des commandes sur cette radio compagnon';

  @override
  String get settings_contactsAndPrivacy => 'Contacts et confidentialité';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Taille du texte des discussions : $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'Vous pouvez aussi pincer avec deux doigts dans une discussion';

  @override
  String get appSettings_chatTextSizeSample =>
      'Voici l\'apparence de vos messages.';

  @override
  String get appSettings_chatTextSizeReset => 'Rétablir la taille par défaut';

  @override
  String get chat_messagePrivately => 'Écrire en privé';

  @override
  String chat_senderNotHeard(String name) {
    return 'Aucune annonce reçue de $name : impossible de lui écrire en privé pour l\'instant.';
  }

  @override
  String get chat_addSenderTitle => 'Ajouter aux contacts ?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name n\'est pas dans vos contacts. L\'ajouter pour envoyer un message privé ?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Quel $name ?';
  }

  @override
  String get chat_pickSenderSubtitle => 'Plusieurs nœuds utilisent ce nom';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Contacts pleins ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Choisissez un contact à remplacer par $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'Les contacts sont pleins et tous sont favoris. Supprimez-en un d\'abord.';

  @override
  String get chat_leastRecentlyActive => 'le moins actif récemment';

  @override
  String get chat_replaceContactTitle => 'Remplacer le contact ?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Retirer $oldName des contacts de la radio et ajouter $newName ? L\'historique avec $oldName est conservé.';
  }

  @override
  String get chat_replaceContactConfirm => 'Remplacer';

  @override
  String get shareChannel_title => 'Partager le canal';

  @override
  String get shareChannel_scanHint => 'Scannez ce code pour rejoindre le canal';

  @override
  String get shareChannel_warning =>
      'Toute personne avec ce code peut lire et écrire dans ce canal. Partagez-le seulement avec des personnes de confiance.';

  @override
  String get shareChannel_copyLink => 'Copier le lien';

  @override
  String get shareChannel_linkCopied => 'Lien du canal copié';

  @override
  String get shareChannel_shareFailed => 'Impossible de partager le canal';

  @override
  String channelSender_options(String name) {
    return 'Options pour $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Aucune radio trouvée';

  @override
  String get scanner_checkRadioOn =>
      'La radio est-elle allumée et à proximité ?';

  @override
  String get scanner_checkNotInUse =>
      'Est-elle déjà connectée à un autre téléphone ou une autre application ? Déconnectez-la d\'abord là-bas.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Le Bluetooth est-il activé, et cette application a-t-elle le droit de l\'utiliser ?';

  @override
  String get scanner_scanFailedTitle => 'La recherche a échoué';

  @override
  String get scanner_scanFailedMessage =>
      'Désactivez puis réactivez le Bluetooth, puis touchez Scanner.';

  @override
  String get scanner_locationOffMessage =>
      'Cette version d\'Android a besoin de la localisation pour trouver les appareils Bluetooth. Activez la localisation, puis touchez Scanner.';

  @override
  String get scanner_notAllowedTitle =>
      'Cette application n\'a pas le droit d\'utiliser le Bluetooth';

  @override
  String get scanner_notAllowedMessage =>
      'Ouvrez les réglages de l\'appareil, autorisez le Bluetooth pour cette application, puis touchez à nouveau Scanner.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Ouvrez les paramètres Android, puis Applications, cette application et Autorisations. Autorisez Appareils à proximité (sur Android 11 ou antérieur, autorisez Position), puis touchez à nouveau Scanner.';

  @override
  String get login_passwordRejected =>
      'Ce mot de passe n\'a pas été accepté. Vérifiez-le et réessayez.';

  @override
  String get login_noAnswer =>
      'Pas de réponse. L\'appareil est peut-être éteint ou hors de portée, ou le mot de passe est faux : un mauvais mot de passe reste souvent sans réponse. Vérifiez-le, ou changez le routage ici, puis réessayez.';

  @override
  String get login_notSent =>
      'La connexion n\'a pas pu être envoyée. Vérifiez que votre radio est toujours connectée, puis réessayez.';

  @override
  String get login_usingSavedPassword =>
      'Connexion avec votre mot de passe enregistré…';

  @override
  String get snrIndicator_about =>
      'Cette icône montre si votre radio entend bien les répéteurs proches. Plus il y a de barres, plus le signal est fort.';

  @override
  String get snrIndicator_noneHeard =>
      'Votre radio n\'a encore entendu aucun répéteur directement. Quand ce sera le cas, le signal s\'affichera ici et vous pourrez le toucher pour voir la liste.';

  @override
  String get contacts_showOnMap => 'Voir sur la carte';

  @override
  String get contacts_myCode => 'Mon code';

  @override
  String get nav_chats => 'Discussions';

  @override
  String get chats_search => 'Chercher discussions et messages';

  @override
  String get chats_filterPeople => 'Personnes';

  @override
  String get chats_noUnread => 'Rien de non lu';

  @override
  String get chats_noPeople => 'Aucun message avec des personnes';

  @override
  String get chats_noPeopleHint =>
      'Choisissez un contact à qui écrire. Vos conversations apparaîtront ici.';

  @override
  String get chats_empty => 'Aucune discussion';

  @override
  String get chats_emptyHint =>
      'Touchez + pour écrire à quelqu\'un ou ajouter un canal. Vos conversations apparaissent ici.';

  @override
  String get chats_new => 'Nouvelle discussion ou canal';

  @override
  String get chats_messageContact => 'Écrire à un contact';

  @override
  String get chats_noContactsHint =>
      'Ajoutez d\'abord un contact, puis vous pourrez lui écrire.';

  @override
  String get chats_manageChannels => 'Gérer les canaux';

  @override
  String get chats_pin => 'Épingler en haut';

  @override
  String get chats_unpin => 'Désépingler';

  @override
  String get chats_pinned => 'Épinglés';

  @override
  String get chats_markAllReadConfirm =>
      'Marquer toutes les discussions et tous les canaux comme lus ? Cette action est irréversible.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name : $message';
  }

  @override
  String get chats_messages => 'Messages';

  @override
  String get chats_nothingFound => 'Aucun résultat';

  @override
  String chats_showAll(int count) {
    return 'Tout afficher ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'Messages les plus récents affichés : $count. Tapez davantage pour affiner la recherche.';
  }

  @override
  String get radioStats_dotHint =>
      'Le point dans la barre supérieure clignote quand votre radio émet ou reçoit.';

  @override
  String get pathTrace_notAvailableHint =>
      'Un nœud du trajet est peut-être hors de portée ou éteint.';

  @override
  String get settingsSearch_hint => 'Rechercher dans les réglages';

  @override
  String get settingsSearch_noResults => 'Aucun réglage correspondant';

  @override
  String get settingsSearch_wordsNodeName =>
      'mon nom, nom d\'utilisateur, pseudo, surnom, renommer';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, fréquence, portée, préréglage, bande';

  @override
  String get settingsSearch_wordsTxPower =>
      'puissance d\'émission, force du signal, portée, émetteur';

  @override
  String get settingsSearch_wordsLocation =>
      'localisation, GPS, coordonnées, où je suis, emplacement';

  @override
  String get settingsSearch_wordsShareLocation =>
      'partager ma position, cacher ma position, localisation, suivi, pistage';

  @override
  String get settingsSearch_wordsTelemetry =>
      'capteurs, température, batterie, mesures, relevés';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'ajouter des gens, nouveaux contacts, enregistrer les personnes, accepter automatiquement';

  @override
  String get settingsSearch_wordsTheme =>
      'mode sombre, mode nuit, mode clair, apparence, affichage';

  @override
  String get settingsSearch_wordsColorTheme =>
      'couleurs, couleur, style, arrière-plan, fond';

  @override
  String get settingsSearch_wordsTextSize =>
      'taille de police, texte plus grand, gros caractères, agrandir, zoom';

  @override
  String get settingsSearch_wordsLanguage =>
      'changer de langue, français, anglais';

  @override
  String get settingsSearch_wordsNotifications =>
      'alertes, sons, son, muet, silencieux, sonnerie';

  @override
  String get settingsSearch_wordsImages =>
      'images, image, photos, photo, appareil photo';

  @override
  String get settingsSearch_wordsBattery =>
      'pourcentage de batterie, niveau de batterie faux, charge, recharge, autonomie';

  @override
  String get settingsSearch_wordsUnits =>
      'kilomètres, miles, distance, mètres, pieds';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'télécharger la carte, enregistrer la carte, sans internet, pas de réseau';

  @override
  String get settingsSearch_wordsMapType =>
      'satellite, style de carte, type de carte, topographique, relief';

  @override
  String get settingsSearch_wordsFilter =>
      'spam, bloquer, masquer les messages, indésirables, publicité, mots interdits';

  @override
  String get settingsSearch_wordsTranslation =>
      'traduire, traducteur, langue étrangère, traduire les messages';

  @override
  String get settingsSearch_wordsBackup =>
      'enregistrer mes données, transférer, nouveau téléphone, importer, exporter';

  @override
  String get settingsSearch_wordsReboot =>
      'redémarrage, réinitialiser, bloqué, figé, ne répond pas';

  @override
  String get settingsSearch_wordsDelete =>
      'effacer, retirer, vider, nettoyer, réinitialiser';

  @override
  String get settingsSearch_wordsClock =>
      'horloge, mauvaise heure, date, régler l\'heure';

  @override
  String get settingsSearch_wordsLogs =>
      'signaler un problème, dépannage, diagnostic, erreurs, bogue';

  @override
  String get settingsSearch_wordsAbout =>
      'version de l\'application, licences, aide, informations';

  @override
  String get radioStats_noRepeaters => 'Aucun dans les 30 dernières minutes';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString paquets',
      one: '$countString paquet',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Répéteurs entendus';

  @override
  String get repeatersHeard_info =>
      'Répéteurs entendus par votre radio ces 30 dernières minutes (annonces, paquets flood et réponses aux recherches)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Répéteurs ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Tri : $order';
  }

  @override
  String repeatersHeard_countOfTotal(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString sur $totalString';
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
      other: '$countString sur $totalString paquets',
      one: '$countString sur 1 paquet',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first ou $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first ou $count autres',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Lequel ?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Ces contacts partagent l\'ID $id, l\'app ne peut donc pas savoir lequel votre radio a entendu';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Identifier les répéteurs';

  @override
  String get repeatersHeard_identifyDescription =>
      'Demande aux répéteurs à portée de s\'identifier, pour lister les silencieux et nommer les ID partagés';

  @override
  String get repeatersHeard_identifySend => 'Envoyer la requête';

  @override
  String get repeatersHeard_identifySent =>
      'Requête envoyée. Les réponses peuvent prendre quelques secondes.';

  @override
  String get repeatersHeard_sortPackets => 'Paquets';

  @override
  String get repeatersHeard_sortLastHeard => 'Dernière écoute';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Paquets reçus';

  @override
  String packetsHeard_description(int count) {
    return 'Les plus récents d\'abord. L\'app garde les $count derniers';
  }

  @override
  String get packetsHeard_empty =>
      'Les paquets reçus par votre radio apparaissent ici';

  @override
  String get packetsHeard_noMatches => 'Aucun paquet ne correspond au filtre';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux',
      one: '$count nouveau',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher $count nouveaux paquets',
      one: 'Afficher $count nouveau paquet',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Paquets';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Paquets ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Paquets ($shown sur $total)';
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
  String get packetsHeard_duplicates => 'Doublons';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent % de $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Afficher seulement les paquets reçus plusieurs fois';

  @override
  String get packetsHeard_averageHops => 'Sauts moy.';

  @override
  String packetsHeard_maxHops(int count) {
    return 'max $count';
  }

  @override
  String get packetsHeard_perMinute => 'Par minute';

  @override
  String get packetsHeard_average => 'moy.';

  @override
  String get packetsHeard_types => 'Types';

  @override
  String get packetsHeard_tapToFilter => 'Appuyez pour filtrer';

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
  String get packetsHeard_clearFilter => 'Effacer le filtre';

  @override
  String get packetsHeard_typeAdvert => 'Annonce';

  @override
  String get packetsHeard_typeChannelMessage => 'Message de canal';

  @override
  String get packetsHeard_typeChannelData => 'Données de canal';

  @override
  String get packetsHeard_typeDirectMessage => 'Message direct';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Chemin';

  @override
  String get packetsHeard_typeTrace => 'Traçage';

  @override
  String get packetsHeard_typeRequest => 'Requête';

  @override
  String get packetsHeard_typeResponse => 'Réponse';

  @override
  String get packetsHeard_typeAnonRequest => 'Requête anonyme';

  @override
  String get packetsHeard_typeControl => 'Contrôle';

  @override
  String get packetsHeard_typeMultipart => 'Multipartie';

  @override
  String get packetsHeard_typeRaw => 'Brut';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Type $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Illisible';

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
    return '${count}o';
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
    return 'Réception $number sur $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Doublon $number';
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
    return '$count de plus';
  }

  @override
  String get packetsHeard_markYours => 'Le vôtre';

  @override
  String get packetsHeard_markYourScan => 'Votre recherche';

  @override
  String get packetsHeard_markNew => 'Nouveau';

  @override
  String get packetsHeard_markBadSignature => 'Signature invalide';

  @override
  String get packetsHeard_otherChannel => 'Autre canal';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Canal $hash';
  }

  @override
  String get packetsHeard_encrypted => 'chiffré';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Image de $sender · partie $part sur $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Image de $sender · partie de réparation';
  }

  @override
  String get packetsHeard_picture => 'Image';

  @override
  String packetsHeard_dataType(String type) {
    return 'Type de données $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Confirme votre message';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'parties',
      one: 'partie',
    );
    return 'encore $count $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'sauts',
      one: 'saut',
    );
    return '$done sur $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'terminé';

  @override
  String get packetsHeard_discoverRequest => 'Requête de découverte';

  @override
  String get packetsHeard_discoverAnswer => 'Réponse de découverte';

  @override
  String packetsHeard_tag(String tag) {
    return 'tag $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'vous a entendu à $snr';
  }

  @override
  String get packetsHeard_time => 'Heure';

  @override
  String get packetsHeard_path => 'Chemin';

  @override
  String get packetsHeard_pathZeroHop => 'Reçu directement de l\'expéditeur';

  @override
  String get packetsHeard_route => 'Routage';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sauts restants',
      one: 'saut restant',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'région $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Région inconnue';

  @override
  String get packetsHeard_regionNowhere => 'Non retransmis';

  @override
  String get packetsHeard_allRegions => 'toutes les régions';

  @override
  String get packetsHeard_signal => 'Signal';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Première réception';

  @override
  String get packetsHeard_sentAt => 'Envoyé à';

  @override
  String get packetsHeard_compression => 'Compression';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Clé';

  @override
  String get packetsHeard_name => 'Nom';

  @override
  String get packetsHeard_location => 'Position';

  @override
  String get packetsHeard_locationNotShared => 'Non partagée';

  @override
  String get packetsHeard_signedAt => 'Signé à';

  @override
  String get packetsHeard_snrPerHop => 'SNR par saut';

  @override
  String get packetsHeard_bytes => 'Octets';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'octets',
      one: 'octet',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return 'environ $ms ms d\'antenne';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'environ $seconds s d\'antenne';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'En-tête',
      'transportCodes': 'Codes de transport',
      'pathLength': 'Longueur du chemin',
      'path': 'Chemin',
      'snrs': 'SNR',
      'destination': 'Destination',
      'source': 'Source',
      'senderKey': 'Clé de l\'expéditeur',
      'mac': 'MAC',
      'encrypted': 'Chiffré',
      'channelHash': 'Hash du canal',
      'publicKey': 'Clé publique',
      'timestamp': 'Horodatage',
      'signature': 'Signature',
      'flags': 'Drapeaux',
      'location': 'Position',
      'features': 'Fonctions',
      'name': 'Nom',
      'ackCode': 'Code ACK',
      'multipart': 'Parties',
      'tag': 'Tag',
      'authCode': 'Code d\'auth.',
      'traceFlags': 'Drapeaux',
      'traceRoute': 'Route',
      'controlType': 'Sous-type',
      'typeFilter': 'Filtre de type',
      'since': 'Depuis',
      'snr': 'SNR',
      'key': 'Clé',
      'other': 'Données',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Transport Flood',
      'flood': 'Flood',
      'direct': 'Direct',
      'other': 'Transport Direct',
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
      other: 'octets',
      one: 'octet',
    );
    return '$count x $width $_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    String _temp0 = intl.Intl.pluralLogic(
      width,
      locale: localeName,
      other: 'ID de $width octets',
      one: 'ID de $width octet',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_decrypted => 'déchiffré';

  @override
  String get packetsHeard_signatureValid => 'Correspond à la clé';

  @override
  String get packetsHeard_sinceAny => 'N\'importe quand';

  @override
  String get packetsHeard_copyAll => 'Tout copier';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Copier $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return 'Copié : $name';
  }

  @override
  String get packetsHeard_bytesCopied => 'Octets du paquet copiés';

  @override
  String get packetsHeard_openContact => 'Ouvrir le contact';

  @override
  String get packetsHeard_viewPath => 'Voir le chemin';

  @override
  String get radioStats_sectionRepeaters => 'Répéteurs vus';

  @override
  String get radioStats_settingsSummary =>
      'Signal, paquets, répéteurs et temps d\'antenne';

  @override
  String get radioStats_noReply =>
      'Pas encore de réponse de la radio. Les statistiques de radio nécessitent le firmware companion v1.11 ou plus récent';

  @override
  String radioStats_signalDescription(String span) {
    return 'Niveau de bruit et paquets reçus par votre radio, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Niveau de bruit et RSSI des paquets, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Niveau de bruit de $min à $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'RSSI des paquets de $min à $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Niveau de bruit';

  @override
  String get radioStats_legendPackets => 'RSSI des paquets';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get radioStats_axisNow => 'maint.';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'paquets par minute';

  @override
  String get radioStats_axisSecondsPerMinute =>
      'secondes d\'antenne par minute';

  @override
  String get radioStats_sectionPackets => 'Paquets récents';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Paquets reçus par votre radio, $span';
  }

  @override
  String get radioStats_lastPacket => 'Dernier paquet';

  @override
  String radioStats_secondsAgo(int seconds) {
    return 'il y a ${seconds}s';
  }

  @override
  String get radioStats_heard => 'Reçus';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes min';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Paquets reçus par minute, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Maximum en une minute : $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Aucun dans les $minutes dernières min';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Répéteurs entendus par votre radio, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString autres';
  }

  @override
  String get radioStats_timeOnAir => 'Temps d\'antenne';

  @override
  String radioStats_averageOver(int minutes) {
    return 'moyenne sur $minutes min';
  }

  @override
  String get radioStats_averageSinceStart => 'moyenne depuis le démarrage';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Temps passé par votre radio à émettre et recevoir, $span';
  }

  @override
  String get radioStats_sectionSinceStart =>
      'Temps d\'antenne depuis le démarrage';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Totaux depuis le démarrage de votre radio il y a $duration';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return '$minutes dernières min';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return '$seconds dernières s';
  }

  @override
  String get radioStats_accuracyNote =>
      'Les données sont plus détaillées quand cette fenêtre est ouverte (lecture chaque seconde au lieu de toutes les 30 s en arrière-plan)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Secondes d\'antenne par minute, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Émission $tx s, réception $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'niveau de bruit ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets paquets',
      one: '1 paquet',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Requêtes';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}s';
  }

  @override
  String get telemetry_shorterInterval => 'Intervalle plus court';

  @override
  String get telemetry_longerInterval => 'Intervalle plus long';

  @override
  String get telemetry_fewerRequests => 'Moins de requêtes';

  @override
  String get telemetry_moreRequests => 'Plus de requêtes';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Saisissez un nombre entre $min et $max';
  }

  @override
  String get telemetry_start => 'Démarrer';

  @override
  String get telemetry_stop => 'Arrêter';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Requête $current sur $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Suivante dans ${seconds}s';
  }

  @override
  String get telemetry_autoWaiting => 'En attente…';

  @override
  String get telemetry_autoNoReply => 'Pas de réponse à la dernière requête';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requêtes',
      one: '1 requête',
    );
    return 'Toutes les ${seconds}s, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Mis à jour $time';
  }

  @override
  String get telemetry_history => 'Historique';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réponses depuis $time',
      one: '1 réponse depuis $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'Les graphiques commencent à la deuxième réponse';

  @override
  String get telemetry_moreRepliesHint =>
      'Les graphiques commencent à la deuxième réponse. Démarrez l\'actualisation automatique, ou actualisez, pour en recueillir davantage.';

  @override
  String get telemetry_noReplyTitle => 'Pas de réponse';

  @override
  String get telemetry_rememberReplies => 'Mémoriser les réponses';

  @override
  String telemetry_rememberDescription(int count) {
    return '$count dernières réponses, avec GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Rien d\'enregistré pour l\'instant';

  @override
  String telemetry_savedSince(int count, String date) {
    return 'Enregistrées : $count, depuis $date';
  }

  @override
  String get telemetry_clearSaved => 'Effacer les réponses enregistrées';

  @override
  String get telemetry_clearSavedTitle => 'Effacer les réponses enregistrées ?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cela supprime $count réponses enregistrées de ce nœud.',
      one: 'Cela supprime 1 réponse enregistrée de ce nœud.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle =>
      'Ne plus mémoriser les réponses ?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Désactiver cette option supprime $count réponses enregistrées de ce nœud.',
      one: 'Désactiver cette option supprime 1 réponse enregistrée de ce nœud.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Désactiver';

  @override
  String get telemetry_rangeVisit => 'Cette session';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Toutes';

  @override
  String get telemetry_table => 'Tableau';

  @override
  String get telemetry_charts => 'Graphiques';

  @override
  String get telemetry_joinDots => 'Relier les points';

  @override
  String telemetry_min(String value) {
    return 'Min $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Moy. $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Max $value';
  }

  @override
  String get telemetry_visitsNote =>
      'Une ligne pointillée marque une nouvelle session.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positions',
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
    return '$label : $count réponses, de $min à $max, dernière valeur $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Historique de télémétrie';
}
