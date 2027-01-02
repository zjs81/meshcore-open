// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Contatos';

  @override
  String get nav_channels => 'Canais';

  @override
  String get nav_map => 'Mapa';

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_ok => 'Tudo bem';

  @override
  String get common_connect => 'Conectar';

  @override
  String get common_unknownDevice => 'Dispositivo Desconhecido';

  @override
  String get common_save => 'Salvar';

  @override
  String get common_delete => 'Excluir';

  @override
  String get common_deleteAll => 'Excluir Tudo';

  @override
  String get common_close => 'Fechar';

  @override
  String get common_done => 'Concluído';

  @override
  String get common_edit => 'Editar';

  @override
  String get common_add => 'Adicionar';

  @override
  String get common_settings => 'Configurações';

  @override
  String get common_disconnect => 'Desconectar';

  @override
  String get common_connected => 'Conectado';

  @override
  String get common_disconnected => 'Desconectado';

  @override
  String get common_create => 'Criar';

  @override
  String get common_continue => 'Continuar';

  @override
  String get common_share => 'Compartilhar';

  @override
  String get common_copy => 'Copiar';

  @override
  String get common_retry => 'Tentar novamente';

  @override
  String get common_hide => 'Esconder';

  @override
  String get common_remove => 'Remover';

  @override
  String get common_undo => 'Desfazer';

  @override
  String get messageStatus_sent => 'Enviado';

  @override
  String get messageStatus_delivered => 'Entregue';

  @override
  String get messageStatus_pending => 'Enviar';

  @override
  String get messageStatus_failed => 'Falhou ao enviar';

  @override
  String get messageStatus_repeated => 'Ouvi repetidamente';

  @override
  String get messageStatus_failedChannel =>
      'O seu rádio não conseguiu enviar esta mensagem.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Ainda não foi ouvido por repetidores suficientes. Reenviado $resends de $maxResends vezes.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Enviado, mas ouvido de volta por apenas $hops de $required repetidores. Pode ter chegado mais longe do que o seu rádio consegue ouvir.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Enviado. Os canais não confirmam a entrega, portanto isto significa apenas que o seu rádio o enviou.';

  @override
  String get messageStatus_sentDirect =>
      'Enviado. À espera da confirmação do contato.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: 'uma vez',
    );
    return 'Ouvido $_temp0. Os repetidores próximos repassaram-no.';
  }

  @override
  String get urlImage_enable => 'Ativar imagens de URL';

  @override
  String get urlImage_possible =>
      'Possível imagem de URL; ative-a em Configurações.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Desativado nas configurações do app';

  @override
  String get common_reboot => 'Reiniciar';

  @override
  String get common_loading => 'Carregando...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Atualização automática';

  @override
  String get common_interval => 'Intervalo';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'Endereço IP';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Porta';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'É necessário fornecer um endereço IP.';

  @override
  String get tcpErrorPortInvalid =>
      'O valor do porto deve estar entre 1 e 65535.';

  @override
  String get tcpErrorUnsupported =>
      'O protocolo TCP não é suportado nesta plataforma.';

  @override
  String get tcpErrorTimedOut => 'A conexão TCP expirou.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Falha na conexão TCP: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Selecione um dispositivo serial detectado e conecte-o diretamente ao seu nó MeshCore.';

  @override
  String get usbScreenStatus => 'Selecione um dispositivo USB';

  @override
  String get usbScreenNote =>
      'A comunicação serial via USB está ativa em dispositivos Android e plataformas de desktop compatíveis.';

  @override
  String get usbScreenEmptyState =>
      'Nenhum dispositivo USB encontrado. Conecte um e atualize.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Nenhum dispositivo USB encontrado. Conecte um e ele aparecerá aqui.';

  @override
  String get usbErrorPermissionDenied =>
      'A permissão para acesso via USB foi negada.';

  @override
  String get usbErrorDeviceMissing =>
      'O dispositivo USB selecionado não está mais disponível.';

  @override
  String get usbErrorInvalidPort => 'Selecione um dispositivo USB válido.';

  @override
  String get usbErrorBusy =>
      'Já existe uma solicitação de conexão USB em andamento.';

  @override
  String get usbErrorNotConnected => 'Não há nenhum dispositivo USB conectado.';

  @override
  String get usbErrorOpenFailed =>
      'Não foi possível abrir o dispositivo USB selecionado.';

  @override
  String get usbErrorConnectFailed =>
      'Não foi possível conectar ao dispositivo USB selecionado.';

  @override
  String get usbErrorUnsupported =>
      'A comunicação serial via USB não é suportada nesta plataforma.';

  @override
  String get usbErrorAlreadyActive => 'A conexão USB já está ativa.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Nenhum dispositivo USB foi selecionado.';

  @override
  String get usbErrorPortClosed => 'A conexão USB não está ativa.';

  @override
  String get usbErrorConnectTimedOut =>
      'A conexão expirou. Verifique se o dispositivo possui o firmware USB Companion.';

  @override
  String get usbFallbackDeviceName => 'Dispositivo de Serial para a Web';

  @override
  String get usbStatus_searching => 'Procurando por dispositivos USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Falha na conexão USB: $error';
  }

  @override
  String get scanner_scanning => 'Procurando por dispositivos...';

  @override
  String get scanner_connecting => 'Conectando...';

  @override
  String get scanner_disconnecting => 'Desconectando...';

  @override
  String get scanner_notConnected => 'Não está conectado';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Conectado a $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Procurando dispositivos MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Toque em \"Escanear\" para encontrar dispositivos MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Falha na conexão: $error';
  }

  @override
  String get scanner_stop => 'Pare';

  @override
  String get scanner_scan => 'Escanear';

  @override
  String get scanner_bluetoothOff => 'Bluetooth está desativado';

  @override
  String get scanner_bluetoothOffMessage =>
      'Por favor, ative o Bluetooth para escanear por dispositivos.';

  @override
  String get scanner_browserCannotConnect =>
      'Este navegador não consegue se conectar a um rádio';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Abra esta página via HTTPS no Chrome ou no Edge em um computador, ou no Chrome no Android. Ou use o aplicativo MeshCore Open.';

  @override
  String get scanner_enableBluetooth => 'Ative o Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Precisa de um novo nó?';

  @override
  String get scanner_getNodeBody =>
      'Do tamanho de uma carteira, roda MeshCore, GPS dual-band, à prova d\'água, bateria para 5 dias.';

  @override
  String get scanner_getNodeAction => 'Compre aqui';

  @override
  String get scanner_getNodeDisclosure =>
      'Link de afiliado: cada compra apoia o MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'O Bluetooth não está disponível neste navegador nem neste dispositivo. Conecte-se via USB.';

  @override
  String get scanner_webNoAnswer =>
      'Sem resposta do rádio. Verifique se ele está ligado, dentro do alcance e não conectado a outro dispositivo. Se ele já foi emparelhado com este dispositivo, remova-o das configurações de Bluetooth do sistema e tente novamente.';

  @override
  String get scanner_webPairingFailed =>
      'O emparelhamento não foi concluído. Tente novamente e insira o PIN do rádio quando o sistema pedir.';

  @override
  String get scanner_webPickAgain =>
      'O navegador não encontra mais o rádio. Toque em \"Escanear\" e selecione-o novamente.';

  @override
  String get device_quickSwitch => 'Mudar rapidamente';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Configurações';

  @override
  String get settings_deviceInfo => 'Informações do Dispositivo';

  @override
  String get settings_appSettings => 'Configurações do App';

  @override
  String get settings_appSettingsSubtitle =>
      'Notificações, mensagens e preferências de mapa';

  @override
  String get settings_exportData => 'Exportar dados';

  @override
  String get settings_exportSubtitle => 'Favoritos e localizações de contatos';

  @override
  String get backupRestore_title => 'Backup e restauração';

  @override
  String get backupRestore_backupSubtitle =>
      'Salvar dados do app e configurações do rádio em um arquivo';

  @override
  String get backupRestore_restoreTitle => 'Restaurar backup';

  @override
  String get backupRestore_restoreSubtitle =>
      'Carregar dados do app e configurações do rádio de um arquivo';

  @override
  String get backupRestore_backupWarning =>
      'Os backups podem incluir a chave privada do rádio, chaves dos canais, histórico de mensagens, senhas salvas e chaves API. Guarde o arquivo em um local seguro.';

  @override
  String get backupRestore_passwordOptional =>
      'Opcional: uma senha criptografa o arquivo. Sem senha, o arquivo é salvo sem criptografia.';

  @override
  String get backupRestore_importUnavailable =>
      'Verifique a senha ou escolha um arquivo de backup compatível.';

  @override
  String get backupRestore_unsupportedFile =>
      'O arquivo não é um backup compatível.';

  @override
  String get backupRestore_restoreInfo =>
      'Os itens restaurados substituem o que está no app e no rádio. A maioria dos itens precisam de um rádio conectado.';

  @override
  String get backupRestore_fileHeader => 'Arquivo de backup';

  @override
  String get backupRestore_chooseFile => 'Escolher arquivo';

  @override
  String get backupRestore_chooseFileHint => 'Toque para abrir um backup';

  @override
  String get backupRestore_deviceName => 'Nome do dispositivo';

  @override
  String get backupRestore_privateKey => 'Chave privada (sensível)';

  @override
  String get backupRestore_publicKey => 'Chave pública';

  @override
  String get backupRestore_radioSettings => 'Configurações de rádio';

  @override
  String get backupRestore_regions => 'Regiões';

  @override
  String get backupRestore_location => 'Localização';

  @override
  String get backupRestore_contactSettings => 'Configurações de contatos';

  @override
  String get backupRestore_privacySettings => 'Configurações de privacidade';

  @override
  String get backupRestore_contactsData => 'Contatos';

  @override
  String get backupRestore_perContactSettings =>
      'Opções individuais de contatos';

  @override
  String get backupRestore_contactGroups => 'Grupos de contatos';

  @override
  String get backupRestore_contactHistory => 'Histórico de contatos';

  @override
  String get backupRestore_channelsData => 'Canais';

  @override
  String get backupRestore_channelFilters =>
      'Configurações do filtro de mensagens';

  @override
  String get backupRestore_channelSettings => 'Configurações de canais';

  @override
  String get backupRestore_communities => 'Comunidades';

  @override
  String get backupRestore_channelHistory => 'Histórico de canais';

  @override
  String get backupRestore_appSettings => 'Configurações do app';

  @override
  String get backupRestore_ipfsKey => 'Chave de API do IPFS (sensível)';

  @override
  String get backupRestore_stadiaMapKey =>
      'Chave de API do Stadia Maps (sensível)';

  @override
  String get backupRestore_contacts => 'Contatos';

  @override
  String get backupRestore_discoveredContacts => 'Contatos descobertos';

  @override
  String get backupRestore_bookmarks => 'Marcadores';

  @override
  String get backupRestore_messages => 'Mensagens';

  @override
  String get backupRestore_itemsHeader => 'Itens';

  @override
  String get backupRestore_selectAll => 'Selecionar todos';

  @override
  String get backupRestore_channels => 'Canais';

  @override
  String get backupRestore_backup => 'Criar backup';

  @override
  String get backupRestore_restore => 'Restaurar selecionados';

  @override
  String get backupRestore_backupComplete => 'Arquivo de backup criado.';

  @override
  String get backupRestore_restoreComplete =>
      'Restauração concluída. Reconecte se você restaurou a identidade do rádio.';

  @override
  String get backupRestore_missingModelsTitle => 'Modelos não baixados';

  @override
  String get backupRestore_missingModelsMessage =>
      'As configurações restauradas selecionam modelos que não estão disponíveis neste dispositivo. Baixar agora?';

  @override
  String get backupRestore_downloadModels => 'Baixar modelos';

  @override
  String get backupRestore_downloading => 'Baixando…';

  @override
  String get backupRestore_cancelDownload => 'Cancelar download';

  @override
  String backupRestore_failed(String error) {
    return 'Falha na operação de backup: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'O arquivo de backup é maior que o limite de 100 MB.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      'Substituir a identidade do rádio?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Isso substitui a chave privada do rádio conectado e altera sua identidade. Continue apenas se for essa a intenção.';

  @override
  String get backupRestore_confirmRestoreTitle =>
      'Restaurar os itens selecionados?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'Os itens selecionados substituem os atuais no app e no rádio. Esta ação não pode ser desfeita.';

  @override
  String get settings_nodeSettings => 'Configurações do Nó';

  @override
  String get settings_nodeName => 'Nome do Nó';

  @override
  String get settings_nodeNameNotSet => 'Não definido';

  @override
  String get settings_nodeNameHint => 'Insira o nome do nó';

  @override
  String get nodeName_info =>
      'Cada byte do seu nome é um a menos para mensagens de canal. Caracteres especiais e emojis podem ocupar mais de um byte.';

  @override
  String get nodeName_messageLength => 'Tamanho da mensagem';

  @override
  String get nodeName_channelMessages => 'Mensagens de canal';

  @override
  String get nodeName_channelMessagesSubtitle => 'Reduzido pelo seu nome';

  @override
  String get nodeName_directMessages => 'Mensagens diretas';

  @override
  String get nodeName_directMessagesSubtitle => 'Não afetado pelo seu nome';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes disponíveis',
      one: '1 byte disponível',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes acima do limite',
      one: '1 byte acima do limite',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Nome atualizado';

  @override
  String get settings_radioSettings => 'Configurações de Rádio';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frequência, potência, fator de espalhamento';

  @override
  String get settings_unsavedChangesMessage =>
      'Você tem alterações que não foram salvas no rádio.';

  @override
  String get settings_radioSettingsUpdated =>
      'Configurações de rádio atualizadas';

  @override
  String get settings_radioSettingsNotApplied =>
      'O rádio não aplicou estas configurações';

  @override
  String get settings_pathHashModeNotApplied =>
      'As configurações do rádio foram aplicadas, mas o rádio não confirmou o novo tamanho do hash de caminho';

  @override
  String get settings_regionSettings => 'Regiões';

  @override
  String get settings_regionSettingsSubtitle => 'Limitar floods a uma área';

  @override
  String get settings_regionEmptyExplanation =>
      'As regiões limitam as mensagens Flood aos repetidores de uma área. Obtenha-as dos repetidores próximos ou adicione uma pelo nome.';

  @override
  String get settings_regionFetchFromRepeaters =>
      'Obter a partir de repetidores';

  @override
  String get settings_regionDefault => 'Região padrão';

  @override
  String get settings_regionDefaultSubtitle =>
      'Usada pelos canais sem região própria';

  @override
  String get settings_regionDefaultNone => 'Nenhuma';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Padrão do rádio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Sem região (sem escopo)';

  @override
  String get settings_regionRadioDefault => 'Região padrão do rádio';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Salva no rádio. Floods enviados sem região a utilizam, a partir deste app e de qualquer outro app conectado ao rádio.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Região padrão do rádio atualizada';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Não foi possível atualizar a região padrão do rádio';

  @override
  String get settings_regionManagement_screenTitle => 'Gestão de Região';

  @override
  String get settings_regionNameHint => 'Nome da região';

  @override
  String get settings_regionAddRegion => 'Adicionar região';

  @override
  String get settings_regionFetchRegions =>
      'Regiões de obtenção a partir de repetidores';

  @override
  String get settings_regionFetchRegionsFail => 'Nenhuma região foi encontrada';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Esta região já foi adicionada';

  @override
  String get settings_regionName => 'Nome da Região';

  @override
  String get settings_regionDeleted => 'Região excluída';

  @override
  String get settings_deleteRegion => 'Excluir Região';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Remover \"$region\" da lista de regiões?';
  }

  @override
  String get settings_location => 'Localização';

  @override
  String get settings_locationSubtitle => 'Coordenadas GPS';

  @override
  String get location_coordinates => 'Coordenadas';

  @override
  String get location_coordinatesDescription =>
      'A posição do seu nó. Ela é exibida no mapa, usada quando você compartilha sua localização e enviada nos anúncios quando a opção Localização do Anúncio está ativada (Configurações de Privacidade).';

  @override
  String get location_pickOnMap => 'Escolher no mapa';

  @override
  String get locationPicker_hint =>
      'Arraste o mapa ou toque para posicionar o pin.';

  @override
  String get locationPicker_useLocation => 'Usar esta localização';

  @override
  String get settings_locationUpdated => 'Localização atualizada';

  @override
  String get settings_locationBothRequired =>
      'Insira a latitude e a longitude.';

  @override
  String get settings_locationInvalid => 'Latitude ou longitude inválidos.';

  @override
  String get settings_locationGPSEnable => 'Ativar GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Mantém a localização atualizada pelo GPS do rádio.';

  @override
  String get settings_locationIntervalSec =>
      'Intervalo de atualização (segundos)';

  @override
  String get settings_locationIntervalHelper => '60 a 86399 segundos';

  @override
  String get settings_locationIntervalInvalid =>
      'O intervalo deve ser de pelo menos 60 segundos e inferior a 86400 segundos.';

  @override
  String get settings_latitude => 'Latitude';

  @override
  String get settings_longitude => 'Longitude';

  @override
  String get settings_contactSettings => 'Configurações de Contato';

  @override
  String get settings_contactSettingsSubtitle =>
      'Configurações para como os contatos são adicionados';

  @override
  String get settings_privacyMode => 'Modo de Privacidade';

  @override
  String get settings_privacyModeSubtitle =>
      'Esconder nome/localização em anúncios';

  @override
  String get settings_privacyModeToggle =>
      'Ative o modo de privacidade para ocultar seu nome e localização em anúncios.';

  @override
  String get settings_privacyModeEnabled => 'Modo de privacidade ativado';

  @override
  String get settings_privacyModeDisabled => 'Modo de privacidade desativado';

  @override
  String get settings_privacy => 'Configurações de Privacidade';

  @override
  String get settings_privacySubtitle => 'Controle o que é compartilhado';

  @override
  String get settings_privacySettingsDescription =>
      'Escolha quais informações o seu dispositivo compartilha com os outros.';

  @override
  String get settings_denyAll => 'Negar todos';

  @override
  String get settings_allowByContact => 'Permitir por bandeiras de contato';

  @override
  String get settings_allowAll => 'Permitir todos';

  @override
  String get settings_telemetryBaseMode => 'Modo Base de Telemetria';

  @override
  String get settings_telemetryLocationMode =>
      'Modo de Localização de Telemetria';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Modo de Ambiente de Telemetria';

  @override
  String get settings_telemetryPerContactHint =>
      'Para permitir um contato específico, abra o chat dele e escolha Configurações de Contato no menu.';

  @override
  String get settings_advertLocation => 'Localização do Anúncio';

  @override
  String get settings_advertLocationSubtitle =>
      'Incluir localização no anúncio';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Anúncio zero-hop automático na atualização do GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Quando a localização GPS mudar, enviar um anúncio zero-hop (requer localização no anúncio).';

  @override
  String get settings_multiAck => 'ACKs múltiplos';

  @override
  String get settings_multiAckSubtitle =>
      'Enviar 2 confirmações (ACKs) em vez de 1 quando a confirmação volta por um caminho direto. Mais confiável, mas usa mais tempo de transmissão.';

  @override
  String get settings_telemetryModeUpdated => 'Modo de telemetria atualizado';

  @override
  String get settings_actions => 'Ações';

  @override
  String get settings_deleteAllPaths => 'Excluir todos os caminhos';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Limpar o histórico de caminhos do app para todos os contatos';

  @override
  String get settings_allPathsDeleted => 'Caminhos excluídos';

  @override
  String get settings_deleteAllTelemetry =>
      'Excluir todo o histórico de telemetria';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Excluir as respostas de telemetria salvas de todos os nós';

  @override
  String get settings_allTelemetryDeleted => 'Histórico de telemetria excluído';

  @override
  String get settings_deleteAllContacts => 'Excluir todos os contatos';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Remover todos os contatos armazenados no rádio';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Todos os contatos serão removidos do rádio, o histórico do chat e a telemetria serão excluídos e isso não pode ser desfeito.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'Removendo $done de $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contatos removidos',
      one: '1 contato removido',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Contatos atualizados';

  @override
  String get settings_rebootSent =>
      'Reinício enviado. O rádio vai desconectar.';

  @override
  String get settings_sendAdvertisement => 'Enviar Anúncio';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Presença de transmissão agora';

  @override
  String get settings_advertisementSent => 'Anúncio enviado';

  @override
  String get settings_syncTime => 'Tempo de Sincronização';

  @override
  String get settings_syncTimeSubtitle =>
      'Definir o relógio do dispositivo para o horário do telefone';

  @override
  String get settings_timeSent => 'Hora enviada ao rádio';

  @override
  String get settings_radioNoReply => 'Sem resposta do rádio';

  @override
  String get settings_refreshContacts => 'Atualizar Contatos';

  @override
  String get settings_refreshContactsSubtitle =>
      'Recarregar a lista de contatos do dispositivo';

  @override
  String get settings_rebootDevice => 'Reiniciar Dispositivo';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Reiniciar o dispositivo MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Tem certeza de que deseja reiniciar o dispositivo? Você será desconectado.';

  @override
  String get settings_debug => 'Depurar';

  @override
  String get settings_companionDebugLog => 'Registro de depuração auxiliar';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Comandos, respostas e dados brutos para protocolos BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Log de Depuração do Aplicativo';

  @override
  String get settings_appDebugLogSubtitle =>
      'Mensagens de depuração do aplicativo';

  @override
  String get settings_about => 'Sobre';

  @override
  String get settings_aboutTheApp => 'Sobre o app';

  @override
  String settings_aboutLegalese(String year) {
    return 'Projeto MeshCore de Código Aberto $year';
  }

  @override
  String get settings_aboutDescription =>
      'Um cliente Flutter de código aberto para dispositivos de rede mesh LoRa Core da MeshCore.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Dados de elevação LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Projeto';

  @override
  String get about_sourceCode => 'Código-fonte';

  @override
  String get about_license => 'Licença';

  @override
  String get about_openSourceLicenses => 'Licenças de código aberto';

  @override
  String get about_credits => 'Créditos';

  @override
  String get about_contributors => 'Colaboradores';

  @override
  String get settings_infoName => 'Nome';

  @override
  String get settings_infoStatus => 'Estado';

  @override
  String get settings_infoBattery => 'Bateria';

  @override
  String get settings_infoPublicKey => 'Chave Pública';

  @override
  String get settings_publicKeyCopied => 'Chave pública copiada';

  @override
  String get settings_infoFirmware => 'Firmware';

  @override
  String get settings_presets => 'Configurações pré-definidas';

  @override
  String get settings_radioParameters => 'Parâmetros';

  @override
  String get settings_presetCustom => 'Personalizado';

  @override
  String get settings_frequency => 'Frequência (MHz)';

  @override
  String get settings_frequencyHelper => '150,0 - 2500,0 MHz';

  @override
  String get settings_frequencyInvalid => 'Frequência inválida (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Largura de banda';

  @override
  String get settings_spreadingFactor => 'Fator de Dispersão';

  @override
  String get settings_codingRate => 'Taxa de Codificação';

  @override
  String get settings_txPower => 'TX Potência (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min a $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Potência de TX inválida (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Modo de repetição fora da rede';

  @override
  String get settings_clientRepeatDescription =>
      'Permite que este dispositivo repita pacotes. Pensado para locais sem cobertura de repetidores.\n\nEste modo usa um conjunto restrito de frequências. Ao ATIVAR, você provavelmente vai perder a conexão com o resto da malha. Todos os nós com que você se comunica devem usar a mesma frequência, largura de banda e fator de dispersão (SF). Só a taxa de codificação (CR) pode ser diferente.';

  @override
  String get settings_clientRepeatSwitch => 'Modo de repetição';

  @override
  String get settings_clientRepeatNote =>
      'Nota: Ao DESATIVAR, a frequência anterior é restaurada. Se depois você não conseguir se conectar à malha, verifique as configurações pré-definidas/parâmetros.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frequência definida em $freq MHz para a repetição sem rede';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'A repetição fora da rede requer frequências de 433, 869 ou 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Erro: $message';
  }

  @override
  String get appSettings_title => 'Configurações do App';

  @override
  String get appSettings_appearance => 'Aparência';

  @override
  String get appSettings_theme => 'Tema';

  @override
  String get appSettings_themeSystem => 'Padrão do sistema';

  @override
  String get appSettings_themeLight => 'Claro';

  @override
  String get appSettings_themeDark => 'Escuro';

  @override
  String get appSettings_colorTheme => 'Tema de cores';

  @override
  String get appSettings_holidayAnimations => 'Animações de mensagens festivas';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Morcegos, um peru, o Papai Noel ou fogos de artifício quando alguém envia uma saudação festiva';

  @override
  String get themes_title => 'Temas';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Cores padrão, segue a configuração Claro / Escuro';

  @override
  String get themes_builtIn => 'Incluídos';

  @override
  String get themes_holidays => 'Feriados';

  @override
  String get themes_holidayAutoSwitch => 'Mudar automaticamente';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Usa o tema de cada feriado de 17 dias antes até o próprio dia';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'O tema de $holiday foi ativado automaticamente. Seu próprio tema volta depois do feriado.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Ativado automaticamente';

  @override
  String get themes_myThemes => 'Meus temas';

  @override
  String get themes_myThemesEmpty =>
      'Crie seu próprio tema escolhendo um fundo e uma cor de destaque.';

  @override
  String get themes_create => 'Criar tema';

  @override
  String get themes_import => 'Importar tema';

  @override
  String get themes_importHint => 'Cole um código de tema';

  @override
  String get themes_importInvalid => 'Esse não é um código de tema válido';

  @override
  String themes_imported(String name) {
    return 'Tema \"$name\" adicionado';
  }

  @override
  String get themes_customize => 'Personalizar uma cópia';

  @override
  String get themes_copyCode => 'Copiar código do tema';

  @override
  String get themes_codeCopied => 'Código do tema copiado';

  @override
  String themes_deleteConfirm(String name) {
    return 'Excluir o tema \"$name\"?';
  }

  @override
  String themes_copyName(String name) {
    return 'Cópia de $name';
  }

  @override
  String get themes_newTitle => 'Novo tema';

  @override
  String get themes_editTitle => 'Editar tema';

  @override
  String get themes_name => 'Nome';

  @override
  String get themes_nameRequired => 'Dê um nome ao seu tema';

  @override
  String get themes_background => 'Fundo';

  @override
  String get themes_backgroundHelp => 'Um fundo escuro cria um tema escuro';

  @override
  String get themes_accent => 'Destaque';

  @override
  String get themes_accentHelp => 'Botões, realces e seus balões de conversa';

  @override
  String get themes_hexColor => 'Cor hexadecimal';

  @override
  String get themes_preview => 'Pré-visualização';

  @override
  String get themes_previewIncoming => 'Alguém na malha esta noite?';

  @override
  String get themes_previewOutgoing => 'Alto e claro!';

  @override
  String get themes_previewSwitch => 'Notificações';

  @override
  String get themes_lowContrast => 'O destaque quase não aparece neste fundo';

  @override
  String get themes_saveAndUse => 'Salvar e usar';

  @override
  String get themes_icons => 'Ícones';

  @override
  String get themes_iconsHelp =>
      'Toque em um ícone para trocá-lo por outro ícone ou por uma imagem sua';

  @override
  String get themes_iconChanged => 'Alterado';

  @override
  String get themes_iconSend => 'Botão de enviar';

  @override
  String get themes_iconRepeater => 'Repetidores';

  @override
  String get themes_iconRoom => 'Salas';

  @override
  String get themes_iconSensor => 'Sensores';

  @override
  String get themes_mapMarkers => 'Marcadores do mapa';

  @override
  String get themes_mapMarkersHelp =>
      'Troque os marcadores dos nós e o seu no mapa';

  @override
  String get themes_iconUsePicture => 'Usar uma imagem';

  @override
  String get themes_iconReset => 'Usar o ícone padrão';

  @override
  String get themes_iconPictureFailed => 'Não foi possível usar essa imagem';

  @override
  String get themes_exportFile => 'Exportar para arquivo';

  @override
  String get themes_exportAll => 'Exportar meus temas';

  @override
  String get themes_importFile => 'Importar de arquivo';

  @override
  String get themes_pasteCode => 'Colar código do tema';

  @override
  String get themes_exportFailed => 'Não foi possível exportar os temas';

  @override
  String themes_importFileResult(int count) {
    return '$count temas importados';
  }

  @override
  String get themes_importFileNone => 'Nenhum tema encontrado nesse arquivo';

  @override
  String get chatBackground_title => 'Fundo da conversa';

  @override
  String get chatBackground_thisChatOnly => 'Somente para esta conversa';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Seu tema \"$name\" define o fundo em todas as conversas. Desative isso no tema para usar este.';
  }

  @override
  String get chatBackground_none => 'Nenhum';

  @override
  String get chatBackground_picture => 'Imagem';

  @override
  String get chatBackground_choosePicture => 'Escolher uma imagem';

  @override
  String get chatBackground_pictureFailed =>
      'Não foi possível usar essa imagem';

  @override
  String get chatBackground_fade => 'Esmaecer';

  @override
  String get themes_chatBackground => 'Fundo da conversa';

  @override
  String get themes_chatBackgroundHelp =>
      'Mostrado nas conversas que não têm fundo próprio';

  @override
  String get themes_chatBackgroundEverywhere => 'Usar em todas as conversas';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Também substitui os fundos definidos em conversas individuais';

  @override
  String get appSettings_language => 'Idioma';

  @override
  String get appSettings_languageSystem => 'Padrão do sistema';

  @override
  String get appSettings_languageEn => 'Inglês';

  @override
  String get appSettings_languageFr => 'Francês';

  @override
  String get appSettings_languageEs => 'Espanhol';

  @override
  String get appSettings_languageDe => 'Alemão';

  @override
  String get appSettings_languagePl => 'Polonês';

  @override
  String get appSettings_languageSl => 'Esloveno';

  @override
  String get appSettings_languagePt => 'Português (Brasil)';

  @override
  String get appSettings_languagePtPt => 'Português (Portugal)';

  @override
  String get appSettings_languageIt => 'Italiano';

  @override
  String get appSettings_languageZh => 'Chinês';

  @override
  String get appSettings_languageSv => 'Sueco';

  @override
  String get appSettings_languageNl => 'Holandês';

  @override
  String get appSettings_languageSk => 'Eslovaco';

  @override
  String get appSettings_languageBg => 'Búlgaro';

  @override
  String get appSettings_languageRu => 'Russo';

  @override
  String get appSettings_languageUk => 'Ucraniano';

  @override
  String get appSettings_languageCs => 'Tcheco';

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
      'Tamanho do ID de cada nó registrado no caminho dos pacotes Flood que este rádio envia:\n\n- 1 byte: 256 IDs únicos, até 64 saltos. \"ab\".\n- 2 bytes: 65.000 IDs únicos, até 32 saltos. \"ab12\".\n- 3 bytes: 16 milhões de IDs únicos, até 21 saltos. \"ab12cd\".\n\nIDs maiores reduzem colisões, mas repetidores com firmware anterior à v1.14 descartam pacotes com IDs de 2 e 3 bytes.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Requer o firmware $version ou mais recente';
  }

  @override
  String get appSettings_channelMinHops =>
      'Reenviar as mensagens de canal até atravessarem repetidores suficientes';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Se a sua mensagem não for ouvida de volta por repetidores suficientes, envie-a de novo. Usa mais tempo de transmissão.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Saltos necessários: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: '1 vez',
    );
    return 'Reenviar até $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Contar também repetidores próximos diferentes';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repetidores próximos diferentes',
      one: '1 repetidor próximo',
    );
    return 'Considerar a mensagem como enviada quando $_temp0 a repetirem, mesmo que você não a ouça avançar mais.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Ativar rastreamento de mensagens';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Mostrar metadados detalhados de roteamento e tempo para as mensagens';

  @override
  String get appSettings_regionOnHopsLine =>
      'Região ao lado da contagem de saltos';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Mostra a região de uma mensagem de canal na mesma linha da contagem de saltos, em vez de abaixo dela.';

  @override
  String get appSettings_showCompressionIndicator => 'Indicador de compressão';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Mostra um ícone nas mensagens comprimidas com SMAZ.';

  @override
  String get appSettings_notifications => 'Notificações';

  @override
  String get appSettings_enableNotifications => 'Ativar Notificações';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Receber notificações para mensagens e anúncios';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Permissão de notificação negada';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Bloqueadas neste navegador. Permita notificações para este site nas configurações do navegador';

  @override
  String get notificationHint_title => 'Receba notificações de novas mensagens';

  @override
  String get notificationHint_body =>
      'Seu navegador vai pedir permissão para mostrar notificações';

  @override
  String get notificationHint_turnOn => 'Ativar';

  @override
  String get appSettings_notificationsEnabled => 'Notificações ativadas';

  @override
  String get appSettings_notificationsDisabled => 'Notificações desativadas';

  @override
  String get appSettings_messageNotifications => 'Notificações de Mensagem';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Mostrar notificação ao receber novas mensagens';

  @override
  String get appSettings_batteryOptimization => 'Atividade em segundo plano';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Defina o MeshCore Open como \"Não otimizar\" nas configurações de bateria para que as mensagens continuem a chegar em segundo plano';

  @override
  String get appSettings_channelMessageNotifications =>
      'Notificações de Mensagens do Canal';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Mostrar notificação ao receber mensagens do canal';

  @override
  String get appSettings_advertisementNotifications =>
      'Notificações de Anúncios';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Mostrar notificação quando novos nós forem descobertos';

  @override
  String get appLock_title => 'Bloqueio do aplicativo';

  @override
  String get appLock_enable => 'Bloquear o MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'Pedir impressão digital, rosto ou código do dispositivo ao abrir';

  @override
  String get appLock_delay => 'Bloquear após';

  @override
  String get appLock_immediately => 'Imediatamente';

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
  String get appLock_reason => 'Desbloquear o MeshCore Open';

  @override
  String get appLock_tooManyAttempts =>
      'Muitas tentativas. Tente novamente mais tarde.';

  @override
  String get appLock_noScreenLock =>
      'Configure primeiro um bloqueio de tela neste dispositivo.';

  @override
  String get appLock_systemAndroid =>
      'Seu dispositivo pode bloquear aplicativos sozinho. Abrir os ajustes';

  @override
  String get appLock_systemIos =>
      'Toque e segure o ícone do aplicativo na Tela de Início e escolha exigir Face ID, Touch ID ou seu código. Isso também oculta as prévias das notificações.';

  @override
  String get appSettings_messaging => 'Mensagens';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Limpar Caminho em Tentativas Máximas';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Redefinir o caminho salvo do contato quando todas as tentativas de envio falharem';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Os caminhos serão limpos quando todas as tentativas de envio falharem';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Os caminhos não serão limpos automaticamente.';

  @override
  String get appSettings_autoRouteRotation => 'Rotação de Rota Automática';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Em cada tentativa direta, experimentar outra rota conhecida. As tentativas seguintes são Flood. Desligado mantém o caminho atual do contato.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Rotação de roteamento automático habilitada';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Rotação de roteamento automático desativada';

  @override
  String get appSettings_maxMessageRetries =>
      'Número máximo de tentativas de envio de mensagens';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Número de tentativas de reenvio antes de classificar uma mensagem como falha.';

  @override
  String appSettings_directRetries(int count) {
    return 'Tentativas diretas: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Quantas vezes tentar uma rota conhecida. Continua disponível com a rotação automática de rotas desligada.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Tentativas Flood: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Quantas vezes usar Flood. Flood usa mais tempo de ar. Com a rotação ligada, vêm depois das tentativas diretas.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Tentativas de login: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Quantas vezes tentar entrar em um repetidor ou servidor de sala antes de desistir.';

  @override
  String get appSettings_repeatersAndRooms => 'Repetidores e salas';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Sincronizar o relógio do repetidor ao entrar';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Depois de entrar em um repetidor, clock sync é enviado. Cada repetidor ainda pode escolher Padrão, Ligado ou Desligado.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Focar o campo de senha';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'Ao abrir o login de um repetidor ou sala, o cursor vai para a senha se ela estiver vazia. Desligado deixa o diálogo visível até você tocar no campo.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Redefinir configurações de repetidores e salas';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Restaura as configurações desta seção. As escolhas salvas em cada repetidor permanecem.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Configurações de repetidores e salas redefinidas';

  @override
  String get appSettings_ipfsImageLinks => 'Configuração do provedor IPFS';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Envio de imagens (ou arquivos) por URL através de um provedor IPFS e do gateway padrão para receber';

  @override
  String get appSettings_loadLinkImages => 'Carregar imagens de links';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Mostra as imagens dos links nas mensagens. Ao carregar uma imagem, o seu endereço IP é compartilhado com o site que a hospeda.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Mostrar imagens de links em todos os chats por padrão';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Carrega as imagens de links em cada chat, a menos que você as tenha desativado lá. Isso compartilha o seu endereço IP com os servidores de imagens em todos os chats.';

  @override
  String get appSettings_publicIpfsGateway => 'Gateway público';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Desativado';

  @override
  String get appSettings_ipfsGatewayCustom => 'Personalizado (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Provedor de envio';

  @override
  String get appSettings_uploadIpfsGateway => 'Gateway de envio';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Gateway para compartilhar a imagem ou o arquivo como link URL. Deixe vazio para usar o formato ipfs:, que outros clientes podem não conseguir abrir.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Endpoint de envio';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'O endpoint da API usado para enviar arquivos';

  @override
  String get appSettings_uploadIpfsApiKey => 'Chave API de envio';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'O gateway público baixa as imagens no formato ipfs:. O gateway de envio é usado para gerar os links das imagens ou arquivos enviados por URL.';

  @override
  String get appSettings_battery => 'Bateria';

  @override
  String get appSettings_batteryChemistry => 'Química da Bateria';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Definir por dispositivo ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Conecte-se a um dispositivo para escolher';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (curva de descarga)';

  @override
  String get appSettings_batteryFullReference => 'Referência de carga completa';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Não definido, as leituras são usadas como recebidas';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV equivale a 100%';
  }

  @override
  String get appSettings_batteryFullReferenceSet => 'Usar leitura atual';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Limpar referência de carga completa';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Limpar a referência? Uma nova só pode ser definida logo após uma carga completa.';

  @override
  String get appSettings_mapDisplay => 'Exibição do Mapa';

  @override
  String get appSettings_showRepeaters => 'Mostrar Repetidores';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Exibir nós de repetidor no mapa';

  @override
  String get appSettings_showChatNodes => 'Mostrar Nós de Chat';

  @override
  String get appSettings_showChatNodesSubtitle => 'Exibir nós de chat no mapa';

  @override
  String get appSettings_showOtherNodes => 'Mostrar Outros Nós';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Exibir outros tipos de nó no mapa';

  @override
  String get appSettings_showOnlineLinks => 'Mostrar conexões do mapa online';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Exibe linhas de conexão entre nós do mapa online';

  @override
  String get appSettings_useOnlineMapForPaths =>
      'Usar o mapa online para os caminhos';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Usar a localização dos repetidores do mapa online ao reconstruir os caminhos das mensagens';

  @override
  String get appSettings_timeFilter => 'Filtro de Tempo';

  @override
  String get appSettings_timeFilterShowAll => 'Mostrar todos os nós';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Mostrar nós das últimas $hours horas';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtro de Tempo do Mapa';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Mostrar nós descobertos dentro de:';

  @override
  String get appSettings_allTime => 'Todos os tempos';

  @override
  String get appSettings_lastHour => 'Última hora';

  @override
  String get appSettings_last6Hours => 'Últimos 6 horas';

  @override
  String get appSettings_last24Hours => 'Últimas 24 horas';

  @override
  String get appSettings_lastWeek => 'Da última semana';

  @override
  String get appSettings_rasterTileSource => 'Fonte de blocos raster';

  @override
  String get appSettings_stadiaEndpoint => 'Endpoint da Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Chave da API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Obrigatório para usar o Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configurado: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Insira sua chave da API Stadia Maps. O aplicativo a usa para solicitações de blocos raster.';

  @override
  String get appSettings_offlineMapCache => 'Cache de Mapa Offline';

  @override
  String get appSettings_unitsTitle => 'Unidades';

  @override
  String get appSettings_unitsMetric => 'Métrico (m/km)';

  @override
  String get appSettings_unitsImperial => 'Imperial (ft/mi)';

  @override
  String get appSettings_noAreaSelected => 'Nenhuma área selecionada';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Área selecionada (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Depurar';

  @override
  String get appSettings_appDebugLogging =>
      'Rastreamento de Depuração do Aplicativo';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Registrar mensagens de depuração do aplicativo Log para solucionar problemas';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Log de depuração do aplicativo habilitado';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'O registro de depuração do aplicativo está desativado.';

  @override
  String get contacts_title => 'Contatos';

  @override
  String get contacts_noContacts => 'Ainda não existem contatos.';

  @override
  String get contacts_contactsWillAppear =>
      'Os contatos serão exibidos quando os dispositivos anunciarem.';

  @override
  String get contacts_unread => 'Não lido';

  @override
  String get contacts_searchContactsNoNumber => 'Pesquisar Contatos...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Pesquisar $number$str contatos...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Pesquisar $number$str Favoritos...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Pesquisar $number$str Usuários...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Pesquisar $number$str Repetidores...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Pesquisar $number$str servidores de sala...';
  }

  @override
  String get contacts_noUnreadContacts => 'Sem contatos não lidos.';

  @override
  String get contacts_noContactsFound =>
      'Não foram encontrados contatos ou grupos.';

  @override
  String get contacts_storageFull =>
      'O armazenamento de contatos no nó está cheio. Não é possível adicionar novos nós até que contatos sejam removidos.';

  @override
  String get contacts_deleteContact => 'Excluir Contato';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Remover $contactName dos contatos?';
  }

  @override
  String get contacts_removeFromContacts => 'Remover dos contatos';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName passará para os contatos descobertos. O histórico do chat e a telemetria serão excluídos.';
  }

  @override
  String get contacts_keepChatHistory => 'Manter o histórico do chat';

  @override
  String get contacts_remove => 'Remover';

  @override
  String get contacts_removeAutoAddNote =>
      'O seu rádio adiciona automaticamente este tipo de contato, por isso ele voltará na próxima vez que enviar um anúncio. Desative a adição automática nas configurações de Contatos para mantê-lo removido.';

  @override
  String get contacts_removeFailed =>
      'O rádio não confirmou a remoção. O contato não foi removido.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Descobertos nas proximidades ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Os nós que o seu rádio ouve mas que ainda não adicionou estão listados em Contatos descobertos';

  @override
  String get contacts_manageRepeater => 'Gerenciar Repetidor';

  @override
  String get contacts_manageRoom => 'Gerenciar Servidor de Sala';

  @override
  String get contacts_roomLogin => 'Login no Quarto';

  @override
  String get contacts_openChat => 'Abrir Chat';

  @override
  String get contacts_editGroup => 'Editar Grupo';

  @override
  String get contacts_deleteGroup => 'Excluir Grupo';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Remover $groupName?';
  }

  @override
  String get contacts_newGroup => 'Novo Grupo';

  @override
  String get contacts_moreOptions => 'Mais opções';

  @override
  String get contacts_searchOpen => 'Pesquisar contatos';

  @override
  String get contacts_searchClose => 'Pesquisa avançada';

  @override
  String get contacts_groupName => 'Nome do grupo';

  @override
  String get contacts_groupNameRequired => 'O nome do grupo é obrigatório.';

  @override
  String get contacts_groupNameReserved => 'Este nome de grupo está reservado';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'O grupo \"$name\" já existe';
  }

  @override
  String get contacts_filterContacts => 'Filtrar contatos...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Não existem contatos que correspondam ao seu filtro';

  @override
  String get contacts_noMembers => 'Nenhum membro';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Membros atuais ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Adicionar contatos';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Remover $name do grupo';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Adicionar $name ao grupo';
  }

  @override
  String get contacts_lastSeenNow => 'Recente';

  @override
  String get contacts_lastSeenNever => 'ainda não ouvido';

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
  String get contacts_lastSeenDayAgo => '~ 1 dia';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days dias';
  }

  @override
  String get contact_info => 'Informações de Contato';

  @override
  String get contact_settings => 'Configurações de Contato';

  @override
  String get contact_telemetry => 'Telemetria';

  @override
  String get contact_lastSeen => 'Visto pela última vez';

  @override
  String get contact_clearChat => 'Limpar Chat';

  @override
  String get contact_teleBase => 'Base de Telemetria';

  @override
  String get contact_teleBaseSubtitle =>
      'Permitir compartilhamento do nível da bateria e telemetria básica';

  @override
  String get contact_teleLoc => 'Localização de Telemetria';

  @override
  String get contact_teleLocSubtitle =>
      'Permitir compartilhamento de dados de localização';

  @override
  String get contact_teleEnv => 'Ambiente de Telemetria';

  @override
  String get contact_teleEnvSubtitle =>
      'Permitir compartilhamento de dados do sensor de ambiente';

  @override
  String get channels_title => 'Canais';

  @override
  String get channels_noChannelsConfigured => 'Nenhuma canalização configurada';

  @override
  String get channels_addPublicChannel => 'Adicionar Canal Público';

  @override
  String get channels_searchChannels => 'Pesquisar canais...';

  @override
  String get channels_noChannelsFound => 'Nenhum canal encontrado';

  @override
  String channels_channelIndex(int index) {
    return 'Canal $index';
  }

  @override
  String get channels_public => 'Público';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Privado';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Entrar numa existente';

  @override
  String get channels_addSectionCreate => 'Criar nova';

  @override
  String get channels_dragToReorder => 'Arraste para reordenar';

  @override
  String get channels_editChannel => 'Editar canal';

  @override
  String get channels_notificationSettings => 'Configurações de notificação';

  @override
  String get channels_notifyAll => 'Todas as mensagens';

  @override
  String get channels_notifyMentionsOnly => 'Apenas menções';

  @override
  String get channels_notifyNone => 'Silenciado';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notificações: $mode';
  }

  @override
  String get channels_muteChannel => 'Silenciar canal';

  @override
  String get channels_unmuteChannel => 'Ativar canal';

  @override
  String get channels_markRead => 'Marcar como lido';

  @override
  String get channels_markedRead => 'Canal marcado como lido';

  @override
  String get channels_markAllRead => 'Marcar todos como lidos';

  @override
  String get channels_markAllReadConfirm =>
      'Marcar todos os canais como lidos? Não pode ser desfeito.';

  @override
  String get channels_deleteChannel => 'Excluir canal';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Excluir \"$name\"? Não pode ser desfeito.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Falha ao excluir o canal \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Canal \"$name\" excluído';
  }

  @override
  String get channels_addChannel => 'Adicionar Canal';

  @override
  String get channels_channelIndexLabel => 'Índice do Canal';

  @override
  String get channels_channelName => 'Nome do Canal';

  @override
  String get channels_usePublicChannel => 'Usar Canal Público';

  @override
  String get channels_standardPublicPsk => 'PSK público padrão';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Gerar PSK aleatório';

  @override
  String get channels_enterChannelName => 'Por favor, insira um nome de canal';

  @override
  String get channels_pskMustBe32Hex =>
      'O PSK deve ter 32 caracteres hexadecimais.';

  @override
  String channels_channelAdded(String name) {
    return 'Canal \"$name\" adicionado';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Editar Canal $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Configuração do Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Lista de substituições';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Editar a configuração JSON de substituição de caracteres';

  @override
  String get channels_cyr2latSettingsDialogHint => 'Mapa de substituições JSON';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON incorreto: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Canal \"$name\" atualizado';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Adicionar perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nome do perfil';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'O nome do perfil não pode estar vazio';

  @override
  String get settings_cyr2latProfileAdded => 'Perfil adicionado com sucesso';

  @override
  String get settings_cyr2latProfileUpdated => 'Perfil atualizado com sucesso';

  @override
  String get settings_cyr2latProfileEdit => 'Editar perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Eliminar perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Perfil eliminado com sucesso';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Tem a certeza de que deseja eliminar o perfil \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Canal público adicionado';

  @override
  String get channels_noFreeSlots => 'Todos os slots de canal estão em uso';

  @override
  String get channels_sortBy => 'Ordenar por';

  @override
  String get channels_sortManual => 'Manual';

  @override
  String get channels_sortAZ => 'De A a Z';

  @override
  String get channels_sortLatestMessages => 'Últimas mensagens';

  @override
  String get channels_sortUnread => 'Não lido';

  @override
  String get channels_createPrivateChannel => 'Criar um Canal Privado';

  @override
  String get channels_createPrivateChannelDesc =>
      'Protegido com uma chave secreta.';

  @override
  String get channels_joinPrivateChannel => 'Junte-se a um Canal Privado';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Inserir uma chave secreta manualmente.';

  @override
  String get channels_joinPublicChannel => 'Junte-se ao Canal Público';

  @override
  String get channels_joinPublicChannelDesc =>
      'Qualquer pessoa pode entrar neste canal.';

  @override
  String get channels_joinHashtagChannel => 'Junte-se a um Canal com Hashtag';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Qualquer pessoa pode participar de canais com hashtag.';

  @override
  String get channels_scanQrCode => 'Escanear um Código QR';

  @override
  String get channels_scanQrCodeComingSoon => 'Em breve';

  @override
  String get channels_scanQrCodeDesc =>
      'Entre num canal ou comunidade com o respetivo código QR.';

  @override
  String get channels_scanQrInstructions =>
      'Aponte a câmera para um código QR de canal ou comunidade';

  @override
  String get channels_invalidQrCode =>
      'Não é um código QR de canal ou comunidade do MeshCore';

  @override
  String get channels_qrAddFailed =>
      'Falha ao adicionar o canal ou entrar na comunidade';

  @override
  String get channels_joinChannelTitle => 'Entrar no canal';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Adicionar \"$name\" ao seu rádio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" já está no seu rádio';
  }

  @override
  String get channels_enterHashtag => 'Insira hashtag';

  @override
  String get channels_hashtagHint => 'ex. #equipe';

  @override
  String channels_regionSetTo(String region) {
    return 'Região: $region';
  }

  @override
  String get channels_regionNotSet => 'Região: nenhuma';

  @override
  String get channels_regionSelect_Title => 'Escolha uma região';

  @override
  String get channels_clearRegion => 'Região desimpedida';

  @override
  String get channels_regionDefaultSuffix => '(padrão)';

  @override
  String get channels_regionRadioDefaultSuffix => '(padrão do rádio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Este rádio envia floods sem região na sua região padrão: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'As mensagens Flood deste canal só serão encaminhadas por repetidores da região selecionada.';

  @override
  String get channels_regionEmpty => 'Ainda não há regiões.';

  @override
  String get channels_manageRegions => 'Gerenciar regiões';

  @override
  String get chat_noMessages => 'Ainda não existem mensagens.';

  @override
  String get chatSearch_tooltip => 'Pesquisar mensagens';

  @override
  String get chatSearch_hint => 'Pesquisar mensagens';

  @override
  String get chatSearch_close => 'Fechar pesquisa';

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
  String get chatSearch_noResults => 'Nenhuma mensagem correspondente';

  @override
  String get chatSearch_noResultsHint =>
      'Tente outra palavra ou verifique a ortografia';

  @override
  String get chatSearch_jumpFailed =>
      'Não foi possível encontrar essa mensagem na conversa';

  @override
  String get chat_sendMessage => 'Enviar mensagem';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Enviar uma mensagem para $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Enviar uma mensagem para começar';

  @override
  String get chat_originalMessageNotFound => 'Mensagem original não encontrada';

  @override
  String chat_replyingTo(String name) {
    return 'Responder a $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Responder a $name';
  }

  @override
  String get chat_location => 'Localização';

  @override
  String get chat_typeMessage => 'Digite uma mensagem...';

  @override
  String get chat_futureTimestampWarning =>
      'O horário desta mensagem está no futuro, então o relógio do remetente pode estar errado. Ela é exibida na ordem em que chegou.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Mensagem muito longa (máximo $maxBytes bytes).';
  }

  @override
  String get chat_messageCopied => 'Mensagem copiada';

  @override
  String get chat_messageDeleted => 'Mensagem excluída';

  @override
  String get chat_bookmark => 'Marcar';

  @override
  String get chat_removeBookmark => 'Remover marcador';

  @override
  String get chat_showBookmarks => 'Mostrar marcadores';

  @override
  String get bookmarks_title => 'Marcadores';

  @override
  String get bookmarks_empty => 'Nenhuma mensagem marcada';

  @override
  String get bookmarks_channel => 'Canal';

  @override
  String get bookmarks_contact => 'Contato';

  @override
  String get bookmarks_remove => 'Remover marcador';

  @override
  String get bookmarks_removeConfirmTitle => 'Remover marcador';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Remover esta mensagem dos seus marcadores?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Remover marcadores';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Remover $count mensagens dos seus marcadores?';
  }

  @override
  String get chat_selectMessages => 'Selecionar mensagens';

  @override
  String chat_selectedCount(int count) {
    return '$count selecionadas';
  }

  @override
  String get chat_selectAll => 'Selecionar tudo';

  @override
  String get chat_clearSelection => 'Limpar seleção';

  @override
  String get chat_deleteSelectedTitle => 'Excluir mensagens?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count mensagens deste dispositivo?',
      one: 'Excluir 1 mensagem deste dispositivo?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens excluídas',
      one: '1 mensagem excluída',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens marcadas como spam',
      one: '1 mensagem marcada como spam',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens marcadas como não spam',
      one: '1 mensagem marcada como não spam',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Tentando novamente';

  @override
  String chat_retryCount(int current, int max) {
    return 'Tentar $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Selecionar ação de envio';

  @override
  String get chat_sendGif => 'Enviar GIF';

  @override
  String get chat_shareMyLocation => 'Compartilhar minha localização';

  @override
  String get chat_noRadioLocation => 'O seu rádio não tem localização definida';

  @override
  String get chat_removeGif => 'Remover GIF';

  @override
  String get chat_cancelReply => 'Cancelar resposta';

  @override
  String get chat_sendImageLora => 'Enviar imagem em baixa resolução via rádio';

  @override
  String get chat_sendImageIpfs => 'Enviar imagem ou arquivo via IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Falha no envio para o IPFS: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Configure primeiro um provedor de envio IPFS nas Configurações do app.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'O arquivo selecionado está vazio.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'O endpoint de envio IPFS deve ser um endereço completo http:// ou https://. Verifique-o nas Configurações do app.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'O Pinata precisa de uma chave API ou JWT. Adicione-a nas Configurações do app.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'O Filebase precisa de um token de API. Adicione-o nas Configurações do app.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'O endpoint de envio do Kubo deve terminar em /api/v0/add. Verifique-o nas Configurações do app.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Não há espaço suficiente para o link da imagem. Encurte a sua mensagem e tente novamente.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Link da imagem adicionado, mas a mensagem agora está muito longa. Encurte-a antes de enviar.';

  @override
  String get chat_imagePickFailed => 'Não foi possível abrir essa imagem';

  @override
  String get chat_receivedGif => 'Recebi um GIF';

  @override
  String get chat_reply => 'Responder';

  @override
  String get chat_resend => 'Reenviar';

  @override
  String get chat_resendSelectedTitle => 'Reenviar mensagens?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Reenviar as $count mensagens enviadas selecionadas para este contato?',
      one: 'Reenviar a mensagem enviada selecionada para este contato?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Adicionar Reação';

  @override
  String get chat_me => 'Eu';

  @override
  String get reaction_report => 'Reações com Emoji';

  @override
  String get emojiCategorySmileys => 'Emojis';

  @override
  String get emojiCategoryGestures => 'Gestos';

  @override
  String get emojiCategoryHearts => 'Corações';

  @override
  String get emojiCategoryObjects => 'Objetos';

  @override
  String get gifPicker_title => 'Escolher um GIF';

  @override
  String get gifPicker_searchHint => 'Pesquisar GIFs...';

  @override
  String get gifPicker_poweredBy => 'Desenvolvido por GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Nenhum GIF encontrado';

  @override
  String get gifPicker_failedLoad => 'Não foi possível carregar os GIFs';

  @override
  String get gifPicker_failedSearch => 'Falha na pesquisa de GIFs';

  @override
  String get gifPicker_noInternet => 'Sem conexão com a internet';

  @override
  String get debugLog_appTitle => 'Log de Depuração do Aplicativo';

  @override
  String get debugLog_bleTitle => 'Log de Depuração BLE';

  @override
  String get debugLog_copyLog => 'Copiar log';

  @override
  String get debugLog_clearLog => 'Limpar log';

  @override
  String get debugLog_copied => 'Log de depuração copiado';

  @override
  String get debugLog_bleCopied => 'Log BLE copiado';

  @override
  String get debugLog_noEntries => 'Ainda não existem logs de depuração.';

  @override
  String get debugLog_enableInSettings =>
      'Ativar o log de depuração do aplicativo nas configurações';

  @override
  String get debugLog_frames => 'Estruturas';

  @override
  String get debugLog_rawLogRx => 'Log Raw-RX';

  @override
  String get debugLog_noBleActivity => 'Ainda não há atividade BLE.';

  @override
  String debugFrame_length(int count) {
    return 'Comprimento do Quadro: $count bytes';
  }

  @override
  String debugFrame_command(String value) {
    return 'Comando: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Mensagem de Texto:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Destino PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Carimbo: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Bandeiras: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Tipo de Texto: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Interface de Linha de Comando';

  @override
  String get debugFrame_textTypePlain => 'Simples';

  @override
  String debugFrame_text(String text) {
    return '- Texto: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Espaço Hexadecimal:';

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
  String get chat_removePath => 'Remover caminho';

  @override
  String get chat_noPathHistoryYet =>
      'Ainda não há histórico de caminhos.\nEnvie uma mensagem para descobrir caminhos.';

  @override
  String get chat_pathCleared =>
      'Caminho limpo. A próxima mensagem redescobrirá a rota.';

  @override
  String get chat_fullPath => 'Caminho Completo';

  @override
  String get routing_title => 'Rotas';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Manual';

  @override
  String get routing_modeDirect => 'Direto';

  @override
  String get routing_modeAutoHint =>
      'Seleciona automaticamente o caminho mais conhecido, e, se nenhum caminho conhecido for encontrado, utiliza a estratégia de \"Flood\".';

  @override
  String get routing_modeFloodHint =>
      'Transmissão através de todos os repetidores. É a opção mais confiável, mas utiliza mais tempo de transmissão.';

  @override
  String get routing_modeManualHint =>
      'Sempre segue exatamente o caminho que você define.';

  @override
  String get routing_modeDirectHint =>
      'Envia sempre diretamente a este contato, sem saltos de repetidor. Use quando ele estiver ao alcance do rádio.';

  @override
  String get routing_currentRoute => 'Rota atual';

  @override
  String get routing_directNoHops => 'Direto – sem saltos de repetidor';

  @override
  String get routing_noPathYet =>
      'Ainda não há caminho. A próxima mensagem usa Flood até uma rota ser descoberta.';

  @override
  String get routing_floodBroadcast =>
      'Transmissão através de todos os repetidores';

  @override
  String get routing_editPath => 'Editar caminho';

  @override
  String get routing_forgetPath => 'Esqueça o caminho';

  @override
  String get routing_knownPaths => 'Rotas conhecidas';

  @override
  String get routing_knownPathsHint =>
      'Toque em um caminho para alternar para ele.';

  @override
  String get routing_inUse => 'Em uso';

  @override
  String get routing_qualityStrong => 'Primeiro salto forte';

  @override
  String get routing_qualityGood => 'Primeiro salto bom';

  @override
  String get routing_qualityFair => 'Primeiro salto razoável';

  @override
  String get routing_qualityWorked => 'Foi entregue';

  @override
  String get routing_qualityFlood => 'Ouvido via Flood';

  @override
  String get routing_qualityUntested => 'Não testado';

  @override
  String routing_lastWorked(String when) {
    return 'funcionou $when';
  }

  @override
  String get routing_neverWorked => 'nunca confirmado';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes entregues, $failures falharam';
  }

  @override
  String get routing_floodDelivery => 'Entrega Flood';

  @override
  String get pathEditor_title => 'Criar Caminho';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count de 64 saltos';
  }

  @override
  String get pathEditor_noHops =>
      'Ainda não há saltos adicionados. Clique nos repetidores abaixo para adicioná-los na ordem desejada, ou salve sem adicionar saltos para enviar diretamente.';

  @override
  String get pathEditor_addHops => 'Adicione os saltos na seguinte ordem.';

  @override
  String get pathEditor_searchRepeaters => 'Encontrar repetidores';

  @override
  String get pathEditor_advancedHex => 'Avançado: caminho hexadecimal bruto';

  @override
  String get pathEditor_hexLabel => 'Prefixos hexadecimais';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count caracteres hexadecimais por salto, separados por vírgulas.';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Inválido: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Máximo de 64 saltos';

  @override
  String get pathEditor_usePath => 'Utilize este caminho.';

  @override
  String get pathEditor_removeHop => 'Remova o salto';

  @override
  String get pathEditor_unknownHop => 'Repetidor desconhecido';

  @override
  String get chat_pathSavedLocally =>
      'Salvo localmente. Conectar para sincronizar.';

  @override
  String get chat_pathDeviceConfirmed => 'Dispositivo confirmado.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Dispositivo ainda não confirmado.';

  @override
  String get chat_type => 'Digite';

  @override
  String get chat_path => 'Caminho';

  @override
  String get chat_viewPathOnMap => 'Ver o caminho no mapa';

  @override
  String get chat_publicKey => 'Chave Pública';

  @override
  String get chat_floodForced => 'Flood (forçado)';

  @override
  String get chat_directForced => 'Direto (forçado)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'saltos',
      one: 'salto',
    );
    return '$count $_temp0 (forçado)';
  }

  @override
  String get chat_floodAuto => 'Flood (automático)';

  @override
  String get chat_direct => 'Salvar';

  @override
  String get chat_poiShared => 'Ponto de Interesse Compartilhado';

  @override
  String get contactShare_headerOutgoing => 'Você compartilhou um contato';

  @override
  String get contactShare_headerIncoming => 'Compartilhou um contato';

  @override
  String get contactShare_add => 'Adicionar contato';

  @override
  String get contactShare_adding => 'Adicionando contato...';

  @override
  String get contactShare_saved => 'Salvo';

  @override
  String get contactShare_addAgain => 'Adicionar novamente';

  @override
  String get contactShare_isYou => 'Este é você';

  @override
  String get contactShare_shareAction => 'Compartilhar contato';

  @override
  String get contactShare_pickerTitle => 'Compartilhar um contato';

  @override
  String get contactShare_myContact => 'Meu contato';

  @override
  String get contactShare_searchHint => 'Pesquisar contatos';

  @override
  String get contactShare_noContacts => 'Nenhum contato encontrado';

  @override
  String contactShare_preview(String name) {
    return 'Contato compartilhado: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Compartilhou um contato: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Não lido: $count';
  }

  @override
  String get chat_markAsUnread => 'Marcar como não lido';

  @override
  String get chat_newMessages => 'Novas mensagens';

  @override
  String get chat_today => 'Hoje';

  @override
  String get chat_yesterday => 'Ontem';

  @override
  String get chat_openLink => 'Abrir link?';

  @override
  String get chat_openLinkConfirmation =>
      'Deseja abrir este link no seu navegador?';

  @override
  String get chat_open => 'Abrir';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Não foi possível abrir o link: $url';
  }

  @override
  String get chat_invalidLink => 'Formato de link inválido';

  @override
  String get map_title => 'Mapa de Nós';

  @override
  String get map_searchHint => 'Pesquisar por nome ou ID do nó';

  @override
  String get map_activity => 'Atividade';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Recente';

  @override
  String get map_stale => 'Vencido';

  @override
  String get map_visible => 'Visível';

  @override
  String get map_hidden => 'Escondido';

  @override
  String get map_centerOnNode => 'Centralizar no nó';

  @override
  String get map_centerOnMe => 'Centralizar na minha localização';

  @override
  String get map_details => 'Detalhes';

  @override
  String map_contactRemoved(String name) {
    return '$name removido dos contatos';
  }

  @override
  String get map_noGps => 'Sem GPS';

  @override
  String get map_noResults => 'Nenhum nó encontrado';

  @override
  String get map_lineOfSight => 'Linha de visão';

  @override
  String get map_losScreenTitle => 'Linha de visão';

  @override
  String get map_noNodesWithLocation =>
      'Não existem nós com dados de localização.';

  @override
  String get map_noNodesLocationHint =>
      'Nenhum nó com uma localização recente. Amplie o filtro de tempo ou defina a sua localização nas Configurações.';

  @override
  String get map_nodesNeedGps =>
      'Os nós precisam partilhar as suas coordenadas GPS\npara aparecerem no mapa';

  @override
  String map_nodesCount(int count) {
    return 'Nós: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pinos: $count';
  }

  @override
  String get map_chat => 'Chat';

  @override
  String get map_repeater => 'Repetidor';

  @override
  String get map_room => 'Quarto';

  @override
  String get map_sensor => 'Sensor';

  @override
  String get map_pinDm => 'Gatilho (DM)';

  @override
  String get map_pinPrivate => 'Bloquear (Privado)';

  @override
  String get map_pinPublic => 'Pin (Público)';

  @override
  String get map_lastSeen => 'Última Visão';

  @override
  String get map_from => 'De';

  @override
  String get map_source => 'Fonte';

  @override
  String get map_flags => 'Bandeiras';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Caminho';

  @override
  String get map_location => 'Localização';

  @override
  String get map_estLocation => 'Localização est.';

  @override
  String get map_publicKey => 'Chave pública';

  @override
  String get map_publicKeyPrefixHint => 'e.g. ab12';

  @override
  String get map_shareMarkerHere => 'Compartilhar marcador aqui';

  @override
  String get map_setAsMyLocation => 'Defina minha localização';

  @override
  String get map_pinLabel => 'Rótulo de marcador';

  @override
  String get map_label => 'Rótulo';

  @override
  String get map_labelUpdateHint =>
      'Usar o mesmo rótulo de antes atualizará o marcador para os destinatários do MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Ponto de interesse';

  @override
  String get map_sendToContact => 'Enviar para o contato';

  @override
  String get map_sendToChannel => 'Enviar para o canal';

  @override
  String get map_noChannelsAvailable => 'Não existem canais disponíveis.';

  @override
  String get map_publicLocationShare => 'Compartilhar local público';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Você está prestes a compartilhar uma localização em $channelLabel. Este canal é público e qualquer pessoa com a PSK pode visualizá-lo.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Conecte-se a um dispositivo para compartilhar marcadores';

  @override
  String get map_filterNodes => 'Filtrar Nós';

  @override
  String get map_nodeTypes => 'Tipos de Nó';

  @override
  String get map_chatNodes => 'Nós de Chat';

  @override
  String get map_repeaters => 'Repetidores';

  @override
  String get map_otherNodes => 'Outros Nós';

  @override
  String get map_showOnlineLinks => 'Mostrar conexões do mapa online';

  @override
  String get map_showOverlaps => 'Sobreposições da Chave Repeater';

  @override
  String get map_keyPrefix => 'Prefixo Chave';

  @override
  String get map_filterByKeyPrefix => 'Filtrar por prefixo-chave';

  @override
  String get map_publicKeyPrefix => 'Prefixo de chave pública';

  @override
  String get map_markers => 'Marcadores';

  @override
  String get map_showSharedMarkers => 'Mostrar marcadores compartilhados';

  @override
  String get map_showGuessedLocations =>
      'Mostrar as localizações dos nós estimados';

  @override
  String get map_clusterNodes => 'Agrupar os nós próximos';

  @override
  String get map_groupChip => 'Agrupar';

  @override
  String get map_clusterNodesSubtitle =>
      'Ao afastar o zoom, mostrar os nós próximos como um único círculo numerado';

  @override
  String get map_showDiscoveryContacts => 'Mostrar Contatos de Descoberta';

  @override
  String get map_guessedLocation => 'Localização estimada';

  @override
  String get map_lastSeenTime => 'Último Tempo de Visualização';

  @override
  String get map_sharedPin => 'Pin compartilhado';

  @override
  String get map_sharedAt => 'Compartilhado';

  @override
  String get map_joinRoom => 'Junte-se à Sala';

  @override
  String get map_manageRepeater => 'Gerenciar Repetidor';

  @override
  String get map_manageServer => 'Gerenciar o servidor';

  @override
  String get map_tapToAdd => 'Toque nos nós para adicioná-los ao caminho.';

  @override
  String get map_runTrace => 'Executar Traçado de Caminho';

  @override
  String get map_runTraceWithReturnPath => 'Retornar ao mesmo caminho.';

  @override
  String get map_removeLast => 'Remover Último';

  @override
  String get map_pathTraceCancelled => 'Rastreamento de caminho cancelado.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Toque em mais nós para adicionar saltos, escolha como o rastreamento retorna e toque em Executar rastreamento de caminho.';

  @override
  String get map_pathTraceModeRoundTrip => 'Ida e volta';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'O rastreamento sai por estes saltos e volta pelo mesmo caminho.';

  @override
  String get map_pathTraceModeAsEntered => 'Como inserido';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'O rastreamento segue exatamente estes saltos. Adicione você mesmo os saltos de volta até si.';

  @override
  String get map_pathTraceViewLast => 'Ver último resultado';

  @override
  String get manualTrace_menuItem => 'Rastreamento de caminho por hashes';

  @override
  String get manualTrace_inputLabel => 'Hashes de repetidores';

  @override
  String manualTrace_helper(String example) {
    return 'Exemplo: $example. Separe com vírgulas ou espaços.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Saltos ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Nó desconhecido';

  @override
  String get manualTrace_enterHashes => 'Insira os hashes';

  @override
  String get manualTrace_run => 'Executar rastreamento de caminho';

  @override
  String get manualTrace_notConnected =>
      'Conecte-se a um rádio para executar um rastreamento';

  @override
  String get manualTrace_errorInvalidHex =>
      'Somente caracteres hexadecimais (0-9, A-F) são permitidos';

  @override
  String get manualTrace_errorOddLength =>
      'Cada hash precisa de um número par de caracteres hexadecimais, de acordo com o tamanho do salto';

  @override
  String get manualTrace_errorMixedWidths =>
      'Todos os hashes devem ter o mesmo comprimento';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Os hashes devem ter 1, 2 ou 3 bytes (2, 4 ou 6 caracteres hexadecimais)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'O caminho é muito longo (máximo de $max bytes)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Saltos demais para rastrear em uma única solicitação. Remova alguns saltos ou escolha “Como inserido”.';

  @override
  String get mapCache_title => 'Cache de Mapa Offline';

  @override
  String get mapCache_selectAreaFirst =>
      'Selecione uma área para armazenar em cache primeiro';

  @override
  String get mapCache_noTilesToDownload =>
      'Não há tiles para baixar para esta área.';

  @override
  String get mapCache_downloadTilesTitle => 'Baixar tiles';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Baixar $count tiles para uso offline?';
  }

  @override
  String get mapCache_downloadAction => 'Baixar';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Armazenados $count azulejos';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Tiles em cache ($downloaded) ($failed falhou)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Limpar cache offline';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Remover todas as telhas de mapa em cache?';

  @override
  String get mapCache_offlineCacheCleared => 'Cache offline limpa';

  @override
  String get mapCache_noAreaSelected => 'Nenhuma área selecionada';

  @override
  String get mapCache_cacheArea => 'Área de Cache';

  @override
  String get mapCache_useCurrentView => 'Usar a Visualização Atual';

  @override
  String get mapCache_zoomRange => 'Intervalo de Zoom';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Estimados azulejos: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Baixado $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Baixar Tiles';

  @override
  String get mapCache_clearCacheButton => 'Limpar Cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Downloads falhas: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Tiles em cache';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Resumo dos tiles em cache';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Os downloads offline em massa estão desativados para $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Os downloads offline em massa estão desativados para $source nesta configuração do app.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Origem: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Tiles em cache da origem: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Em cache na área/zoom selecionados: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Tamanho aprox. do cache: $size';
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
  String get time_justNow => 'Agora';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minutos atrás';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h atrás';
  }

  @override
  String time_daysAgo(int days) {
    return '$days dias atrás';
  }

  @override
  String get time_hour => 'hora';

  @override
  String get time_hours => 'horas';

  @override
  String get time_day => 'dia';

  @override
  String get time_days => 'dias';

  @override
  String get time_week => 'semana';

  @override
  String get time_weeks => 'semanas';

  @override
  String get time_month => 'mês';

  @override
  String get time_months => 'meses';

  @override
  String get time_minutes => 'minutos';

  @override
  String get time_allTime => 'Todos os tempos';

  @override
  String get dialog_disconnect => 'Desconectar';

  @override
  String get dialog_disconnectConfirm =>
      'Tem certeza de que deseja desconectar deste dispositivo?';

  @override
  String get login_repeaterLogin => 'Login ao Repetidor';

  @override
  String get login_roomLogin => 'Login de Sala';

  @override
  String get login_password => 'Senha';

  @override
  String get login_enterPassword => 'Insira a senha';

  @override
  String get login_showPassword => 'Mostrar senha';

  @override
  String get login_hidePassword => 'Esconder a senha';

  @override
  String get login_savePassword => 'Salvar senha';

  @override
  String get login_savePasswordSubtitle =>
      'A senha será salva neste dispositivo';

  @override
  String get login_repeaterDescription =>
      'Insira a senha do repetidor para acessar as configurações e o status.';

  @override
  String get login_roomDescription =>
      'Insira a senha da sala para acessar as configurações e o status.';

  @override
  String get login_advanced => 'Avançado';

  @override
  String get login_routing => 'Rotas';

  @override
  String get login_routingMode => 'Modo de roteamento';

  @override
  String get login_autoUseSavedPath => 'Auto (usar caminho salvo)';

  @override
  String get login_forceFloodMode => 'Modo Flood Forçado';

  @override
  String get login_managePaths => 'Gerenciar Caminhos';

  @override
  String get login_login => 'Entrar';

  @override
  String login_attempt(int current, int max) {
    return 'Tentar $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Login falhou: $error';
  }

  @override
  String get login_failedMessage =>
      'Falha no login. A senha está incorreta ou o repetidor está inacessível.';

  @override
  String get common_reload => 'Recarregar';

  @override
  String get common_clear => 'Limpar';

  @override
  String get common_reset => 'Redefinir';

  @override
  String get common_clearSearch => 'Limpar pesquisa';

  @override
  String get path_currentPathLabel => 'Caminho atual';

  @override
  String get path_noRepeatersFound =>
      'Não foram encontrados repetidores ou servidores de sala.';

  @override
  String get repeater_management => 'Gerenciamento de Repetidor';

  @override
  String get room_management => 'Gerenciamento de Servidor de Sala';

  @override
  String get repeater_guest => 'Informações sobre repetidores';

  @override
  String get room_guest => 'Informações do Servidor';

  @override
  String get repeater_managementTools => 'Ferramentas de Gerenciamento';

  @override
  String get repeater_guestTools => 'Ferramentas para hóspedes';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'CONVIDADO';

  @override
  String get repeater_status => 'Estado';

  @override
  String get repeater_statusSubtitle =>
      'Visualizar status do repetidor, estatísticas e vizinhos.';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Visualizar telemetria de sensores e estatísticas do sistema';

  @override
  String get repeater_cli => 'Interface de Linha de Comando';

  @override
  String get repeater_cliSubtitle => 'Enviar comandos ao repetidor';

  @override
  String get repeater_neighbors => 'Vizinhos';

  @override
  String get repeater_neighborsSubtitle => 'Ver vizinhos Zero Hop.';

  @override
  String get repeater_settings => 'Configurações';

  @override
  String get repeater_settingsSubtitle => 'Configurar parâmetros do repetidor';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Sincronização do relógio após o login';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Padrão segue Repetidores e salas nas configurações. Ligado e Desligado valem só para este repetidor.';

  @override
  String get repeater_clockSyncDefault => 'Padrão';

  @override
  String get repeater_clockSyncOn => 'Ligado';

  @override
  String get repeater_clockSyncOff => 'Desligado';

  @override
  String get repeater_statusTitle => 'Status do Repetidor';

  @override
  String get repeater_routingMode => 'Modo de roteamento';

  @override
  String get repeater_refresh => 'Atualizar';

  @override
  String get repeater_statusRequestTimeout => 'Solicitação de status expirou.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Erro ao carregar o status: $error';
  }

  @override
  String get repeater_systemInformation => 'Informações do Sistema';

  @override
  String get repeater_battery => 'Bateria';

  @override
  String get repeater_clockAtLogin => 'Relógio (no login)';

  @override
  String get repeater_uptime => 'Disponibilidade';

  @override
  String get repeater_queueLength => 'Comprimento da Fila';

  @override
  String get repeater_debugFlags => 'Marcar Flags de Depuração';

  @override
  String get repeater_radioStatistics => 'Estatísticas de Rádio';

  @override
  String get repeater_lastRssi => 'Último RSSI';

  @override
  String get repeater_lastSnr => 'Último SNR';

  @override
  String get repeater_noiseFloor => 'Nível de Ruído';

  @override
  String get repeater_txAirtime => 'Airtime TX';

  @override
  String get repeater_rxAirtime => 'Airtime RX';

  @override
  String get repeater_chanUtil => 'Utilização do canal';

  @override
  String get repeater_packetStatistics => 'Estatísticas de Pacote';

  @override
  String get repeater_sent => 'Enviado';

  @override
  String get repeater_received => 'Recebido';

  @override
  String get repeater_duplicates => 'Duplicatas';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days dias ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Direto: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Direto: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Direto: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Total: $total';
  }

  @override
  String get repeater_settingsTitle => 'Configurações do Repetidor';

  @override
  String get repeater_basicSettings => 'Configurações Básicas';

  @override
  String get repeater_repeaterName => 'Nome do Repetidor';

  @override
  String get repeater_repeaterNameHelper => 'Exibir nome para este repetidor';

  @override
  String get repeater_adminPassword => 'Senha de Administrador';

  @override
  String get repeater_adminPasswordHelper => 'Acesso completo de senha';

  @override
  String get repeater_guestPassword => 'Senha de convidado';

  @override
  String get repeater_guestPasswordHelper =>
      'Acesso com senha de leitura somente';

  @override
  String get repeater_radioSettings => 'Configurações de Rádio';

  @override
  String get repeater_frequencyMhz => 'Frequência (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'Energia da TX';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Largura de banda';

  @override
  String get repeater_spreadingFactor => 'Fator de Dispersão';

  @override
  String get repeater_codingRate => 'Taxa de Codificação';

  @override
  String get repeater_locationSettings => 'Configurações de Localização';

  @override
  String get repeater_latitude => 'Latitude';

  @override
  String get repeater_latitudeHelper => 'Graus decimais (por exemplo, 37,7749)';

  @override
  String get repeater_longitude => 'Longitude';

  @override
  String get repeater_longitudeHelper =>
      'Graus decimais (por exemplo, -122,4194)';

  @override
  String get repeater_features => 'Recursos';

  @override
  String get repeater_packetForwarding => 'Encaminhamento de Pacotes';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Habilitar o repetidor para encaminhar pacotes';

  @override
  String get repeater_guestAccess => 'Acesso de Convidado';

  @override
  String get repeater_guestAccessSubtitle =>
      'Permitir acesso de convidado somente leitura';

  @override
  String get repeater_privacyMode => 'Modo de Privacidade';

  @override
  String get repeater_privacyModeSubtitle =>
      'Esconder nome/localização em anúncios';

  @override
  String get repeater_advertisementSettings => 'Configurações de Anúncios';

  @override
  String get repeater_localAdvertInterval => 'Intervalo de Anúncio Local';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get repeater_floodAdvertInterval => 'Intervalo de Anúncio de Flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours horas';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Intervalo de Anúncio Criptografado';

  @override
  String get repeater_dangerZone => 'Zona de Perigo';

  @override
  String get repeater_rebootRepeater => 'Reiniciar Repetidor';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Reiniciar o dispositivo repetidor';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Tem certeza de que deseja reiniciar este repetidor?';

  @override
  String get repeater_regenerateIdentityKey => 'Gerar Chave de Identidade';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Gerar nova chave pública/privada';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Isso gerará uma nova identidade para o repetidor. Continuar?';

  @override
  String get repeater_eraseFileSystem => 'Excluir Sistema de Arquivos';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formatar o sistema de arquivos do repetidor';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'AVISO: Isso apagará todos os dados no repetidor. Isso não pode ser desfeito!';

  @override
  String get repeater_eraseSerialOnly =>
      'Apagar está disponível apenas via console serial.';

  @override
  String repeater_commandSent(String command) {
    return 'Comando enviado: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Erro ao enviar comando: $error';
  }

  @override
  String get repeater_confirm => 'Confirmar';

  @override
  String get repeater_settingsSaved => 'Configurações salvas com sucesso';

  @override
  String get repeater_rxGain => 'Aumento do ganho do RX';

  @override
  String get repeater_rxGainHelper =>
      'Maior sensibilidade, maior consumo de corrente (apenas para SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Múltiplas respostas de confirmação';

  @override
  String get repeater_multiAcksSubtitle =>
      'Reconheça mensagens através de múltiplos caminhos para uma melhor entrega.';

  @override
  String get repeater_networkHealth => 'Saúde da rede';

  @override
  String get repeater_loopDetect => 'Detecção de loops';

  @override
  String get repeater_loopDetectHelper =>
      'Descarta pacotes Flood que pareçam loops de roteamento';

  @override
  String get repeater_loopDetectOff => 'Desligado';

  @override
  String get repeater_loopDetectMinimal => 'Mínimo';

  @override
  String get repeater_loopDetectModerate => 'Moderado';

  @override
  String get repeater_loopDetectStrict => 'Rígido';

  @override
  String get repeater_dutyCycle => 'Ciclo de operação';

  @override
  String get repeater_dutyCycleHelper =>
      'Porcentagem máxima de tempo de transmissão';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informações sobre o operador';

  @override
  String get repeater_ownerInfoHelper =>
      'Metadados públicos para este repetidor';

  @override
  String get repeater_floodMax => 'Máximo de saltos Flood';

  @override
  String get repeater_floodMaxHelper =>
      'Número máximo de saltos que um pacote Flood pode percorrer (0-64)';

  @override
  String get repeater_advancedSettings => 'Avançado';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Controles de ajuste para operadores experientes';

  @override
  String get repeater_pathHashMode => 'Tamanho do hash de ID';

  @override
  String get repeater_pathHashModeHelper =>
      'Bytes usados para codificar o ID deste repetidor nas tags de caminho flood/detecção de loop. 0=1 byte (256 IDs, até 64 saltos), 1=2 bytes (65.000 IDs, até 32 saltos), 2=3 bytes (16 milhões de IDs, até 21 saltos). O firmware anterior à v1.14 sempre usava caminhos de 1 byte; v1.14 e versões mais recentes podem ser configuradas para caminhos de 2 ou 3 bytes.';

  @override
  String get repeater_keySettings => 'Alterar Chaves de Identidade';

  @override
  String get repeater_keySettingsSubtitle =>
      'Altere a chave pública/chave privada';

  @override
  String get repeater_prvKey => 'Chave privada';

  @override
  String get repeater_prvKeyHelper =>
      'Uma nova chave privada para o repetidor, uma string hexadecimal de 128 caracteres.';

  @override
  String get repeater_generatePrvKey => 'Gere um par de chaves aleatório';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Interrompa a busca por par de chaves';

  @override
  String get repeater_pubKey => 'Chave pública';

  @override
  String get repeater_pubKeyHelper =>
      'Esta é a chave pública que acompanha a chave privada gerada. Você não pode definir isso diretamente.';

  @override
  String get repeater_pubKeyPrefix => 'Prefixo desejado';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Encontre uma chave pública que comece com esses dígitos hexadecimais. Número esperado de tentativas: $tries.';
  }

  @override
  String get repeater_txDelay => 'Atraso de TX Flood';

  @override
  String get repeater_txDelayHelper =>
      'Ajuste de espaçamento para tráfego Flood, como um multiplicador do tempo de transmissão (0-2, padrão 0,5). Quanto maior, menos colisões, mas uma entrega mais lenta.';

  @override
  String get repeater_directTxDelay => 'Atraso direto no sinal TX';

  @override
  String get repeater_directTxDelayHelper =>
      'Intervalo de retransmissão para tráfego direto (não Flood), como um multiplicador do tempo de transmissão do pacote (0-2, padrão 0,3).';

  @override
  String get repeater_intThresh => 'Limite de interferência';

  @override
  String get repeater_intThreshHelper =>
      'O limite é definido para o nível de ruído do rádio, de modo que ele rejeite interferências acima desse nível. 0 desativa – aumente apenas se você observar erros de RX em uma faixa de frequência com ruído.';

  @override
  String get repeater_agcResetInterval => 'Intervalo de reinicialização do AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Com que frequência redefinir o controle automático de ganho do rádio para recuperar de um estado em que o ganho está travado. Segundos, reduzidos a um múltiplo de 4. 0 desativa as redefinições periódicas.';

  @override
  String get repeater_actionsTitle => 'Ações';

  @override
  String get repeater_sendAdvert => 'Envie anúncio Flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Transmita um anúncio Flood pela rede.';

  @override
  String get repeater_sendAdvertZeroHop => 'Enviar anúncio Zero Hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Transmita um anúncio de um único salto (sem repetição).';

  @override
  String get repeater_clockSync => 'Sincronize o relógio agora';

  @override
  String get repeater_clockSyncSubtitle =>
      'Envie a hora do seu telefone para o repetidor.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action concluído com sucesso';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action falhou: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Configurações salvas — reinicie o repetidor para aplicar as alterações.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Algumas configurações falharam: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Erro ao salvar as configurações: $error';
  }

  @override
  String get repeater_refreshRadioSettings =>
      'Atualizar Configurações de Rádio';

  @override
  String get repeater_refreshPrivacyMode => 'Atualizar Modo Privacidade';

  @override
  String get repeater_refreshAll => 'Atualizar tudo';

  @override
  String get repeater_settingsNotLoaded =>
      'As configurações ainda não foram carregadas deste repetidor.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Algumas configurações não puderam ser carregadas. Use os botões de atualização para tentar novamente.';

  @override
  String repeater_refreshed(String label) {
    return '$label atualizado';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Erro ao atualizar $label';
  }

  @override
  String get repeater_cliTitle => 'Repetidor CLI';

  @override
  String get repeater_debugNextCommand => 'Depurar Próximo Comando';

  @override
  String get repeater_commandHelp => 'Ajuda';

  @override
  String get repeater_clearHistory => 'Limpar Histórico';

  @override
  String get repeater_noCommandsSent => 'Ainda não foram enviadas comandos.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Digite um comando abaixo ou use comandos rápidos';

  @override
  String get repeater_enterCommandHint => 'Insira o comando...';

  @override
  String get repeater_previousCommand => 'Comando anterior';

  @override
  String get repeater_nextCommand => 'Próxima ação';

  @override
  String get repeater_enterCommandFirst => 'Insira um comando primeiro';

  @override
  String get repeater_cliCommandFrameTitle => 'Frame de Comando CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Erro: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Obter Nome';

  @override
  String get repeater_cliQuickGetRadio => 'Obter Rádio';

  @override
  String get repeater_cliQuickGetTx => 'Obter TX';

  @override
  String get repeater_cliQuickNeighbors => 'Vizinhos';

  @override
  String get repeater_cliQuickVersion => 'Versão';

  @override
  String get repeater_cliQuickAdvertise => 'Anunciar';

  @override
  String get repeater_cliQuickClock => 'Relógio';

  @override
  String get repeater_cliQuickClockSync => 'Sincronização do Relógio';

  @override
  String get repeater_cliQuickDiscovery => 'Descobrir Vizinhos';

  @override
  String get repeater_cliHelpAdvert => 'Envia um pacote de anúncios';

  @override
  String get repeater_cliHelpReboot =>
      'Reinicia o dispositivo. (note, você pode obter \'Timeout\' que é normal)';

  @override
  String get repeater_cliHelpClock =>
      'Exibe a hora atual de cada dispositivo, de acordo com o relógio do dispositivo.';

  @override
  String get repeater_cliHelpPassword =>
      'Define uma nova senha de administrador para o dispositivo.';

  @override
  String get repeater_cliHelpVersion =>
      'Mostra a versão do dispositivo e a data de construção do firmware.';

  @override
  String get repeater_cliHelpClearStats =>
      'Reseta vários contadores de estatísticas para zero.';

  @override
  String get repeater_cliHelpSetAf => 'Define o fator de tempo de ar.';

  @override
  String get repeater_cliHelpSetTx =>
      'Define a potência de transmissão LoRa em dBm (redefinir para aplicar).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Habilita ou desabilita o papel do repetidor para este nó.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Servidor de sala) Se \'ligado\', então o login com senha em branco será permitido, mas não poderá Postar na sala. (apenas ler).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Define o número máximo de saltos de pacotes Flood de entrada (se for >= máximo, o pacote não é encaminhado)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Define o Limite de Interferência (em dB). O valor padrão é 14. Defina como 0 para desativar a detecção de interferência de canal.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Define o intervalo para resetar o Controlador de Ganho Automático. Defina como 0 para desativar.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Habilita ou desabilita a funcionalidade de \"double ACKs\".';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Define o intervalo do timer em minutos para enviar um pacote de anúncio local (sem salto). Defina como 0 para desativar.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Define o intervalo do timer em horas para enviar um pacote de anúncio Flood. Defina como 0 para desativar.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Define/atualiza a senha do convidado. (para repetidores, os logins de convidados podem enviar a solicitação \"Obter Estatísticas\")';

  @override
  String get repeater_cliHelpSetName => 'Define o nome do anúncio.';

  @override
  String get repeater_cliHelpSetLat =>
      'Define a latitude do mapa de anúncios. (graus decimais)';

  @override
  String get repeater_cliHelpSetLon =>
      'Define a longitude do mapa de anúncios. (graus decimais)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Define completamente novos parâmetros de rádio e salva nas preferências. Requer um comando \"reboot\" para aplicar.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Configurações (experimental) base (deve ser > 1 para efeito) para aplicar um pequeno atraso aos pacotes recebidos, com base na força do sinal/pontuação. Defina como 0 para desativar.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Define um fator multiplicado com o tempo-em-ar para um pacote de modo Flood e com um sistema de slot aleatório, para atrasar seu encaminhamento. (para diminuir a probabilidade de colisões)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Igual a txdelay, mas para aplicar um atraso aleatório à encaminhamento de pacotes em modo direto.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Ativar/Desativar ponte.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Definir atraso antes de retransmitir pacotes.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Escolha se a ponte retransmitirá pacotes recebidos ou pacotes transmitidos.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Definir a taxa de baud para as pontes rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Definir segredo de ponte para pontes espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Define um fator personalizado para ajustar a voltagem de bateria relatada (apenas suportado em placas selecionadas).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Define parâmetros de rádio temporários para o número especificado de minutos, revertendo para os parâmetros de rádio originais posteriormente. (não salva nas preferências).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifica o ACL. Remove a entrada correspondente (pelo prefixo de pubkey) se \"permissions\" for zero. Adiciona uma nova entrada se o pubkey-hex for de comprimento total e não estiver atualmente no ACL. Atualiza a entrada por correspondência de prefixo de pubkey. Os bits de permissão variam conforme o papel do firmware, mas os 2 bits inferiores são: 0 (Guest), 1 (Read only), 2 (Read write), 3 (Admin)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Obtém tipo de ponte nenhum, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Inicia o registro de pacotes no sistema de arquivos.';

  @override
  String get repeater_cliHelpLogStop =>
      'Para interromper o registro de pacotes no sistema de arquivos.';

  @override
  String get repeater_cliHelpLogErase =>
      'Apaga os logs do pacote do sistema de arquivos.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Mostra uma lista de outros nós de repetição ouvidos através de anúncios zero-hop. Cada linha é id-prefixo-hexadecimal:timestamp:snr-vezes-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Remove a primeira entrada correspondente (por prefixo de chave pública (hexadecimal)) da lista de vizinhos.';

  @override
  String get repeater_cliHelpRegion =>
      '(apenas serial) Lista todas as regiões definidas e as permissões Flood atuais.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'NOTA: isto é uma invocação multi-comando especial. Cada comando subsequente é um nome de região (indentado com espaços para indicar a hierarquia pai, com um espaço mínimo). Terminado enviando uma linha em branco/comando.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Procura região com o prefixo de nome dado (ou \"\\\" para o âmbito global). Responde com \"-> nome-região (nome-pai) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Adiciona ou atualiza uma definição de região com o nome fornecido.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Remove uma definição de região com o nome fornecido. (deve corresponder exatamente e não ter regiões filhas)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Define a permissão de \'F\'lood para a região especificada. (\'\' para o escopo global/legado)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Remove a permissão de \"F\"lood para a região especificada. (NOTA: neste momento NÃO é aconselhável usar isso no escopo global/legado!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Responde com a região \'home\' atual. (Observação aplicada em nenhum lugar ainda, reservado para o futuro)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Define a região \'casa\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Persiste a lista/mapa de regiões para o armazenamento.';

  @override
  String get repeater_cliHelpGps =>
      'Mostra o status do GPS. Quando o GPS estiver desligado, responde apenas com \"off\", se estiver ligado, responde com \"on\", status, fix, contagem de satélites.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Alterna o estado de energia do GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Sincroniza o tempo do nó com o relógio GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Define a posição do nó para coordenadas GPS e salvar preferências.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Define a configuração de anúncio da localização do nó:\n- nenhum: não incluir a localização nos anúncios\n- compartilhar: compartilhar a localização GPS (do SensorManager)\n- preferências: anunciar a localização armazenada nas preferências';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Define a configuração do anúncio de localização.';

  @override
  String get repeater_commandsListTitle => 'Lista de Comandos';

  @override
  String get repeater_commandsListNote =>
      'NOTA: para os diversos comandos \"set...\", também existe um comando \"get...\".';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Frequência inválida (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 a 30 dBm';

  @override
  String get repeater_recvErrors => 'Erros de Recepção';

  @override
  String get room_postsStored => 'Publicações';

  @override
  String get room_postsPushed => 'Publicações Enviadas';

  @override
  String get repeater_cliRegionLoadActive =>
      'Modo de carregamento de regiões: envie um nome de região por linha, indentado com espaços sob sua região pai (adicione F após o nome para permitir Flood). As linhas não recebem resposta. Envie uma linha vazia para terminar e depois \"region save\" para salvar o resultado.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Linha de região, ou vazia para terminar';

  @override
  String get repeater_cliRegionLoadEnd => '(fim do carregamento de regiões)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Define uma cadeia de regiões em um único comando: cada nome é adicionado sob o anterior; \"name,parent\" adiciona o nome e continua sob o pai indicado. Responde com a lista de regiões.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Define o número máximo de saltos para encaminhar pacotes Flood sem escopo regional (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Define o número máximo de saltos para encaminhar anúncios Flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Mostra o número máximo de saltos para pacotes Flood sem escopo regional.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Mostra o número máximo de saltos para os anúncios Flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Ativa ou desativa o ganho RX (LNA) do módulo frontal de LoRa. Placas sem esse módulo respondem \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Ativa ou desativa o ganho TX (PA) do módulo frontal de LoRa. Placas sem esse módulo respondem \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Mostra se o ganho RX do módulo frontal de LoRa está ativado.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Mostra se o ganho TX do módulo frontal de LoRa está ativado.';

  @override
  String get repeater_bridgeNote =>
      'Disponível apenas em firmware compilado com uma ponte (RS232 ou ESP-NOW).';

  @override
  String get repeater_general => 'Geral';

  @override
  String get repeater_settingsCategory => 'Configurações';

  @override
  String get repeater_bridge => 'Ponte';

  @override
  String get repeater_logging => 'Registrar';

  @override
  String get repeater_neighborsRepeaterOnly => 'Vizinhos (apenas repetidor)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Gerenciamento de Região (Apenas Repetidor)';

  @override
  String get repeater_regionNote =>
      'Os comandos de região foram introduzidos para gerenciar definições e permissões de região.';

  @override
  String get repeater_gpsManagement => 'Gerenciamento GPS';

  @override
  String get repeater_gpsNote =>
      'O comando GPS foi introduzido para gerenciar tópicos relacionados à localização.';

  @override
  String get repeater_getCategory => 'Obter valores';

  @override
  String get repeater_powerMgmt => 'Gerenciamento de energia';

  @override
  String get repeater_sensors => 'Sensores';

  @override
  String get repeater_cliHelpPowerOff =>
      'Desliga o dispositivo. (não se espera resposta)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Redefine o relógio para uma data conhecida e reinicia o dispositivo.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Envia um anúncio Zero Hop (apenas para vizinhos imediatos).';

  @override
  String get repeater_cliHelpStartOta =>
      'Inicia uma atualização de firmware via rádio em placas compatíveis.';

  @override
  String get repeater_cliHelpTime =>
      'Define o relógio do dispositivo para os segundos da época Unix especificados. O relógio não pode retroceder.';

  @override
  String get repeater_cliHelpBoard =>
      'Indica o fabricante da placa / identificador de hardware.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Envia uma solicitação de descoberta de nós para os vizinhos próximos. (Apenas para repetidores)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Indica se o modo de economia de energia está ativado ou desativado.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Habilita ou desabilita o modo de economia de energia (quando disponível).';

  @override
  String get repeater_cliHelpErase =>
      '(Apenas para dispositivos) Formata o sistema de arquivos do dispositivo. Apaga todas as configurações e contatos.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Define o ciclo de transmissão máximo permitido como uma porcentagem (1-100). Ajusta internamente o fator de tempo de transmissão.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Apenas para uso em série) Substitui a chave privada de identificação do dispositivo. É necessário reiniciar o dispositivo para aplicar a alteração. Gera uma nova chave pública.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Apenas para SX126x) Alterna o ganho amplificado do receptor (RX) para melhorar a sensibilidade em condições de corrente mais elevada.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Define a string com as informações de contato do proprietário, que será incluída nos anúncios. Utilize \'|\' para indicar novas linhas.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Define o modo de hash de caminho. 0 = modo legado, 1 = modo padrão, 2 = modo rigoroso. Afeta a forma como os caminhos de roteamento são correspondidos.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Define o nível de sensibilidade para a detecção de loops de roteamento: desligado, mínimo, moderado ou estrito.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Apenas para rádio) Define rapidamente a frequência. É necessário reiniciar o dispositivo. Recomenda-se usar a opção \"configurar rádio\" para definir todos os parâmetros do rádio.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Apenas para a ponte ESPNow) Define o canal Wi-Fi (1-14) utilizado pela ponte.';

  @override
  String get repeater_cliHelpGetName => 'Mostra o nome do nó configurado.';

  @override
  String get repeater_cliHelpGetRole =>
      'Mostra o papel do firmware (Repetidor, Servidor de Sala, etc.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Exibe a chave pública do dispositivo.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Apenas para uso em série) Exibe a chave privada do dispositivo. Trate-a como uma informação confidencial.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Indica se a função de encaminhamento de pacotes (função de repetidor) está ativada ou desativada.';

  @override
  String get repeater_cliHelpGetTx => 'Mostra a potência atual em dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Mostra a frequência de rádio configurada em MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Exibe todos os parâmetros de rádio: frequência, largura de banda, fator de espalhamento, taxa de codificação.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Apenas para SX126x) Mostra o estado do ganho amplificado do RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Mostra o fator de tempo de transmissão atual.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Mostra o ciclo de trabalho atual permitido em porcentagem.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Mostra o limite de interferência do canal em dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Mostra o intervalo de reinicialização do AGC em segundos.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Indica se o modo de confirmação dupla está ativado (1) ou desativado (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Indica se o acesso somente de leitura para os convidados está habilitado.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Indica o intervalo de anúncio local em minutos.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Mostra o intervalo do anúncio Flood, em horas.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Mostra a senha de convidado configurada.';

  @override
  String get repeater_cliHelpGetLat => 'Mostra a latitude configurada.';

  @override
  String get repeater_cliHelpGetLon => 'Mostra a longitude configurada.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Mostra o valor base do atraso de resposta.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Mostra o fator de atraso em modo Flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Mostra o fator de atraso direto.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Mostra o número máximo de saltos Flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Exibe a string de informações de contato do proprietário.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Mostra o modo de hash de caminho (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Demonstra a sensibilidade na detecção de loops.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Apenas para séries) Lista as entradas de controle de acesso em um repetidor.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Indica se a ponte está habilitada.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Mostra o atraso da ponte em milissegundos.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Indica se a ponte está enviando ou recebendo pacotes RX ou TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Apenas para ponte RS232) Exibe a taxa de baud da ponte.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Apenas para a ponte ESPNow) Exibe o canal WiFi da ponte.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Apenas para a ponte ESPNow) Exibe o segredo compartilhado pela ponte.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Apenas para NRF52) Exibe a versão do bootloader.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Mostra o multiplicador do ADC (escalonamento da tensão da bateria).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Indica se o sistema possui suporte para gerenciamento de energia.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Indica a fonte de energia atual: externa ou bateria.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Mostra as razões mais recentes para a reinicialização e desligamento.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Mostra a tensão da bateria no momento da inicialização, em milivolts (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Lê uma configuração de sensor personalizada através de uma chave.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Cria uma configuração personalizada para um sensor.';

  @override
  String get repeater_cliHelpSensorList =>
      'Lista todas as configurações de sensores personalizadas, organizadas em páginas a partir de um índice de início opcional.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Mostra o escopo de região padrão atual.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Define o escopo regional padrão. Use \"<null>\" para limpar.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Lista as regiões que permitem o tráfego Flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Lista as regiões que negam o tráfego Flood.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Apenas para séries) Apresenta estatísticas em nível de pacotes.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Apenas para transmissões em série) Exibe estatísticas de rádio.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Apenas para dispositivos em série) Exibe estatísticas básicas do firmware.';

  @override
  String get telemetry_receivedData => 'Dados de Telemetria Recebidos';

  @override
  String get telemetry_requestTimeout =>
      'Solicitação de telemetria expirou o tempo.';

  @override
  String get telemetry_noData => 'Não estão disponíveis dados de telemetria.';

  @override
  String get telemetryProfile_title => 'Rótulos de telemetria';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'Rótulos: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'Firmware: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'Firmware ainda não lido. Ele é lido após um login de administrador.';

  @override
  String get telemetryProfile_automatic => 'Automático';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Compatível com este firmware: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Nenhum perfil é compatível com este firmware';

  @override
  String get telemetryProfile_none => 'Nenhum';

  @override
  String get telemetryProfile_noneSubtitle => 'Rótulos simples dos canais';

  @override
  String get telemetryProfile_empty =>
      'Ainda não há perfis de rótulos: Abrir arquivo ou Colar JSON';

  @override
  String get telemetryProfile_importFile => 'Abrir arquivo';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Não foi possível importar: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Salvar arquivo';

  @override
  String telemetryProfile_saved(String file) {
    return '$file salvo';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Não foi possível salvar: $error';
  }

  @override
  String get telemetryProfile_import => 'Colar JSON';

  @override
  String get telemetryProfile_importHint =>
      'Cole um perfil de rótulos de telemetria (JSON)';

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
  String get telemetryProfile_remove => 'Remover perfil importado';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (sensor enviou $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Canal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Bateria';

  @override
  String get telemetry_voltageLabel => 'Tensão';

  @override
  String get telemetry_mcuTemperatureLabel => 'Temperatura do MCU';

  @override
  String get telemetry_temperatureLabel => 'Temperatura';

  @override
  String get telemetry_currentLabel => 'Atual';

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
  String get telemetry_digitalOutputLabel => 'Saída digital';

  @override
  String get telemetry_analogInputLabel => 'Entrada analógica';

  @override
  String get telemetry_analogOutputLabel => 'Saída analógica';

  @override
  String get telemetry_genericLabel => 'Sensor genérico';

  @override
  String get telemetry_luminosityLabel => 'Luminosidade';

  @override
  String get telemetry_presenceLabel => 'Presença';

  @override
  String get telemetry_humidityLabel => 'Humidade';

  @override
  String get telemetry_accelerometerLabel => 'Acelerómetro';

  @override
  String get telemetry_pressureLabel => 'Pressão';

  @override
  String get telemetry_altitudeLabel => 'Altitude';

  @override
  String get telemetry_frequencyLabel => 'Frequência';

  @override
  String get telemetry_percentageLabel => 'Percentagem';

  @override
  String get telemetry_concentrationLabel => 'Concentração';

  @override
  String get telemetry_powerLabel => 'Potência';

  @override
  String get telemetry_distanceLabel => 'Distância';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Direção';

  @override
  String get telemetry_timeLabel => 'Hora';

  @override
  String get telemetry_gyrometerLabel => 'Girómetro';

  @override
  String get telemetry_colourLabel => 'Cor';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Interruptor';

  @override
  String get telemetry_polylineLabel => 'Polilinha';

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
  String get telemetry_error => 'Não foi possível obter os dados';

  @override
  String get neighbors_receivedData => 'Dados dos Vizinhos Recebidos';

  @override
  String get neighbors_requestTimedOut =>
      'Vizinhos solicitam tempo limite esgotado.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Erro ao carregar vizinhos: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Repetidores Vizinhos';

  @override
  String get neighbors_noData => 'Não estão disponíveis dados de vizinhos.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return '$pubkey Desconhecido';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Ouvido: $time atrás';
  }

  @override
  String get neighbors_tabList => 'Lista';

  @override
  String get neighbors_tabMap => 'Mapa';

  @override
  String get neighbors_discoverTooltip => 'Enviar solicitação de descoberta';

  @override
  String get neighbors_discoverySent =>
      'Solicitação de descoberta enviada ao repetidor.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Falha na descoberta: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Apagar todos os vizinhos';

  @override
  String get neighbors_eraseConfirm =>
      'Isso remove todos os vizinhos do repetidor. Eles reaparecerão à medida que os anúncios forem recebidos.';

  @override
  String get neighbors_erased => 'Todos os vizinhos foram apagados.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Falha ao apagar os vizinhos: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$fetched de $total obtidos';
  }

  @override
  String get neighbors_retryRemaining => 'Tentar os restantes novamente';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Nenhum vizinho tem localização para mostrar no mapa.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '$count vizinhos sem localização ocultos.';
  }

  @override
  String get channelPath_title => 'Rótulo de Caminho de Pacote';

  @override
  String get channelPath_viewMap => 'Ver mapa';

  @override
  String get channelPath_otherObservedPaths => 'Outros Caminhos Observados';

  @override
  String get channelPath_repeaterHops => 'Saltos do Repetidor';

  @override
  String get channelPath_noHopDetails =>
      'Os detalhes do pacote não estão disponíveis.';

  @override
  String get channelPath_tooLongForRoute =>
      'Esta mensagem era muito longa para o rádio informar o caminho dela.';

  @override
  String get channelPath_loadingOnlineMap =>
      'Carregando a localização dos repetidores do mapa online...';

  @override
  String get channelPath_messageDetails => 'Detalhes da Mensagem';

  @override
  String get channelPath_senderLabel => 'Remetente';

  @override
  String get channelPath_timeLabel => 'Tempo';

  @override
  String get channelPath_repeatsLabel => 'Repete';

  @override
  String channelPath_pathLabel(int index) {
    return 'Caminho $index';
  }

  @override
  String get channelPath_observedLabel => 'Observado';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Caminho observado $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Não há dados de localização.';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Desconhecido';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Salvar';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 de $total saltos';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed de $total saltos';
  }

  @override
  String get channelPath_mapTitle => 'Mapa de Caminhos';

  @override
  String get channelPath_noRepeaterLocations =>
      'Não estão disponíveis localizações de repetidores para este caminho.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Caminho $index (Primário)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Caminho';

  @override
  String get channelPath_observedPathHeader => 'Rastreamento Observado';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Não estão disponíveis detalhes de salto para este pacote.';

  @override
  String get channelPath_unknownRepeater => 'Repetidor Desconhecido';

  @override
  String get community_title => 'Comunidade';

  @override
  String get community_create => 'Criar Comunidade';

  @override
  String get community_createDesc =>
      'Crie uma nova comunidade e compartilhe via código QR.';

  @override
  String get community_join => 'Junte-se';

  @override
  String get community_joinTitle => 'Junte-se à Comunidade';

  @override
  String community_joinConfirmation(String name) {
    return 'Você gostaria de se juntar à comunidade \"$name\"?';
  }

  @override
  String get community_scanQr => 'Escanear QR Code da comunidade';

  @override
  String get community_scanInstructions =>
      'Aponte a câmera para um código QR da comunidade';

  @override
  String get community_showQr => 'Mostrar Código QR';

  @override
  String get community_publicChannel => 'Comunidade Pública';

  @override
  String get community_hashtagChannel => 'Hashtag da Comunidade';

  @override
  String get community_name => 'Nome da Comunidade';

  @override
  String get community_enterName => 'Insira o nome da comunidade';

  @override
  String community_created(String name) {
    return 'Comunidade \"$name\" criada';
  }

  @override
  String community_joined(String name) {
    return 'Juntou-se à comunidade \"$name\"';
  }

  @override
  String get community_qrTitle => 'Partilhar Comunidade';

  @override
  String community_qrInstructions(String name) {
    return 'Escanear este código QR para juntar-se a $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Os canais de hashtag da comunidade só podem ser acessados por membros da comunidade';

  @override
  String get community_invalidQrCode => 'Código QR da comunidade inválido';

  @override
  String get community_alreadyMember => 'Já é Membro';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Você já é membro de \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Adicionar Canal Público da Comunidade';

  @override
  String get community_addPublicChannelHint =>
      'Adicionar automaticamente o canal público para esta comunidade';

  @override
  String get community_noCommunities =>
      'Ainda não foram adicionadas comunidades.';

  @override
  String get community_scanOrCreate =>
      'Escaneie um código QR ou crie uma comunidade para começar.';

  @override
  String get community_manageCommunities => 'Gerenciar Comunidades';

  @override
  String get community_delete => 'Deixar Comunidade';

  @override
  String community_deleteConfirm(String name) {
    return 'Sair de \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Isso também excluirá $count canal/canais e suas mensagens.';
  }

  @override
  String community_deleted(String name) {
    return 'Saiu da comunidade \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Regenerar Senha Segura';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Regenerar a chave secreta para \"$name\"? Todos os membros precisarão escanear o novo código QR para continuar a comunicação.';
  }

  @override
  String get community_regenerate => 'Regenerar';

  @override
  String community_secretRegenerated(String name) {
    return 'Senha secreta regenerada para \"$name\"';
  }

  @override
  String get community_updateSecret => 'Atualizar Segredo';

  @override
  String community_secretUpdated(String name) {
    return 'Segredo atualizado para \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Escaneie o novo código QR para atualizar o segredo de \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Adicionar Hashtag da Comunidade';

  @override
  String get community_addHashtagChannelDesc =>
      'Adicionar um canal de hashtag para esta comunidade';

  @override
  String get community_selectCommunity => 'Selecione Comunidade';

  @override
  String get community_regularHashtag => 'Hashtag Regular';

  @override
  String get community_regularHashtagDesc =>
      'Hashtag público (qualquer pessoa pode participar)';

  @override
  String get community_communityHashtag => 'Hashtag da Comunidade';

  @override
  String get community_communityHashtagDesc =>
      'Apenas para membros da comunidade';

  @override
  String community_forCommunity(String name) {
    return 'Para $name';
  }

  @override
  String get listFilter_tooltip => 'Filtrar e ordenar';

  @override
  String get listFilter_sortBy => 'Ordenar por';

  @override
  String get listFilter_latestMessages => 'Últimas mensagens';

  @override
  String get listFilter_heardRecently => 'Ouvido recentemente';

  @override
  String get listFilter_az => 'De A a Z';

  @override
  String get listFilter_filters => 'Filtros';

  @override
  String get listFilter_all => 'Tudo';

  @override
  String get listFilter_favorites => 'Favoritos';

  @override
  String get listFilter_addToFavorites => 'Adicionar aos favoritos';

  @override
  String get listFilter_removeFromFavorites => 'Remover da lista de favoritos';

  @override
  String get listFilter_users => 'Usuários';

  @override
  String get listFilter_repeaters => 'Repetidores';

  @override
  String get listFilter_roomServers => 'Servidores de sala';

  @override
  String get listFilter_unreadOnly => 'Apenas não lido';

  @override
  String get listFilter_newGroup => 'Novo grupo';

  @override
  String get pathTrace_you => 'Você';

  @override
  String get pathTrace_failed => 'Falha no rastreamento de caminho.';

  @override
  String get pathTrace_notAvailable => 'Traçado de caminho não disponível.';

  @override
  String get pathTrace_refreshTooltip => 'Atualizar Path Trace.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Um ou mais dos saltos estão sem localização!';

  @override
  String get pathTrace_clearTooltip => 'Limpar caminho';

  @override
  String get losSelectStartEnd => 'Selecione nós iniciais e finais para LOS.';

  @override
  String losRunFailed(String error) {
    return 'Falha na verificação da linha de visão: $error';
  }

  @override
  String get losClearAllPoints => 'Limpe todos os pontos';

  @override
  String get losRunToViewElevationProfile =>
      'Execute o LOS para visualizar o perfil de elevação';

  @override
  String get losMenuTitle => 'Menu LOS';

  @override
  String get losMenuSubtitle =>
      'Toque nos nós ou mantenha pressionado o mapa para obter pontos personalizados';

  @override
  String get losShowDisplayNodes => 'Mostrar nós de exibição';

  @override
  String get losCustomPoints => 'Pontos personalizados';

  @override
  String losCustomPointLabel(int index) {
    return '$index personalizado';
  }

  @override
  String get losPointA => 'Ponto A';

  @override
  String get losPointB => 'Ponto B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antena A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antena B: $value $unit';
  }

  @override
  String get losRun => 'Executar LOS';

  @override
  String get losNoElevationData => 'Sem dados de elevação';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, limpar LOS, liberação mínima $clearance $heightUnit';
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
  String get losStatusChecking => 'LOS: verificando...';

  @override
  String get losStatusNoData => 'LOS: sem dados';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total limpo, $blocked bloqueado, $unknown desconhecido';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Dados de elevação indisponíveis para uma ou mais amostras.';

  @override
  String get losErrorInvalidInput =>
      'Dados de pontos/elevação inválidos para cálculo de LOS.';

  @override
  String get losRenameCustomPoint => 'Renomear ponto personalizado';

  @override
  String get losPointName => 'Nome do ponto';

  @override
  String get losShowPanelTooltip => 'Mostrar painel LOS';

  @override
  String get losHidePanelTooltip => 'Ocultar painel LOS';

  @override
  String get losElevationAttribution =>
      'Dados de elevação: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Horizonte de rádio';

  @override
  String get losLegendLosBeam => 'Linha de visada';

  @override
  String get losLegendTerrain => 'Terreno';

  @override
  String get losBlockedSpotsTitle => 'Locais ocupados';

  @override
  String get losBlockedSpotsHint =>
      'Toque em um ponto bloqueado para destacá-lo no mapa.';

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
  String get losSelectedObstructionTitle => 'Obstrução selecionada';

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
  String get losFrequencyLabel => 'Frequência';

  @override
  String get losFrequencyInfoTooltip => 'Ver detalhes do cálculo';

  @override
  String get losFrequencyDialogTitle => 'Cálculo do horizonte de rádio';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Começando em k=$baselineK em $baselineFreq MHz, o cálculo ajusta o fator k para a banda atual de $frequencyMHz MHz, que define o limite do horizonte de rádio curvo.';
  }

  @override
  String get contacts_pathTrace => 'Traçado de Caminho';

  @override
  String get contacts_ping => 'Pingar';

  @override
  String get contacts_repeaterPathTrace => 'Traçar caminho para repetidor';

  @override
  String get contacts_repeaterPing => 'Pingar repetidor';

  @override
  String get contacts_roomPathTrace => 'Traçar caminho para o servidor da sala';

  @override
  String get contacts_roomPing => 'Pingar servidor da sala';

  @override
  String get contacts_chatTraceRoute => 'Rastrear rota do caminho';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Rastrear rota para $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Área de Transferência Está Vazia.';

  @override
  String get contacts_clipboardReadFailed =>
      'Não foi possível ler a Área de Transferência. Permita o acesso à Área de Transferência no navegador e tente novamente.';

  @override
  String get contacts_invalidAdvertFormat => 'Dados de Contato Inválidos';

  @override
  String get contacts_contactImported => 'Contato foi importado.';

  @override
  String get contacts_contactImportFailed => 'Contato falhou ao ser importado.';

  @override
  String get discoveredContacts_export => 'Exportar contatos descobertos';

  @override
  String get discoveredContacts_import => 'Importar contatos descobertos';

  @override
  String discoveredContacts_exported(String path) {
    return 'Contatos descobertos exportados para $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Falha ao exportar contatos descobertos: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count contatos descobertos importados.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Nenhum contato encontrado no arquivo de importação.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return '$imported contatos descobertos importados. $skipped já conhecidos e $invalid entradas ilegíveis foram ignorados.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'O arquivo não é uma exportação de contatos descobertos.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'O arquivo de importação é grande demais (máximo $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Falha ao importar contatos descobertos: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Anúncio Zero Hop';

  @override
  String get contacts_floodAdvert => 'Anúncio de Flood';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Copiar Anúncio para Área de Transferência';

  @override
  String get contacts_addContactFromClipboard =>
      'Adicionar Contato da Área de Transferência';

  @override
  String get contacts_scanQrCode => 'Escanear um Código QR';

  @override
  String get contacts_scanQrInstructions =>
      'Aponte a câmera para um código QR de contato do MeshCore';

  @override
  String get contacts_qrFromGallery => 'Escanear QR da galeria';

  @override
  String get contacts_noQrCodeFound =>
      'Nenhum código QR encontrado na imagem selecionada.';

  @override
  String get contacts_qrGalleryFailed => 'Não foi possível abrir a galeria.';

  @override
  String get contacts_ShareContact =>
      'Copiar contato para Área de Transferência';

  @override
  String get contacts_ShareContactZeroHop => 'Compartilhar contato por anúncio';

  @override
  String get contacts_zeroHopContactAdvertSent => 'Enviou contato por anúncio.';

  @override
  String get contacts_zeroHopContactAdvertFailed => 'Falha ao enviar contato.';

  @override
  String get contacts_contactAdvertCopied =>
      'Anúncio copiado para a Área de Transferência.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Cópia do anúncio para a Área de Transferência falhou.';

  @override
  String get notification_activityTitle => 'Atividade MeshCore';

  @override
  String get notification_lowBatteryTitle => 'Bateria fraca';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'A bateria de $deviceName está em $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mensagens',
      one: 'mensagem',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mensagens de canal',
      one: 'mensagem de canal',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'novos nós',
      one: 'novo nó',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Novo $contactType descoberto';
  }

  @override
  String get notification_receivedNewMessage => 'Nova mensagem recebida';

  @override
  String get notification_sharedLocation => 'Partilhou uma localização';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Partilhou uma localização: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reagiu $emoji';
  }

  @override
  String get notification_sentGif => 'Enviou um GIF';

  @override
  String get notification_sentImage => 'Enviou uma imagem';

  @override
  String get notification_actionReply => 'Responder';

  @override
  String get notification_actionMarkRead => 'Marcar como lido';

  @override
  String get notification_actionMuteChannel => 'Silenciar canal';

  @override
  String get notification_replyHint => 'Mensagem';

  @override
  String get notification_you => 'Você';

  @override
  String get notification_replyFailedTitle => 'Resposta não enviada';

  @override
  String get notification_replyNotConnected =>
      'Não conectado a um rádio. Reconecte no MeshCore Open e envie a sua resposta novamente.';

  @override
  String get notification_replyTooLong =>
      'A sua resposta é demasiado longa para ser enviada a partir de uma notificação. Envie-a pelo MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Esta conversa já não está no rádio conectado.';

  @override
  String get notification_replySendFailed =>
      'A sua resposta pode não ter sido enviada. Verifique no MeshCore Open e tente novamente.';

  @override
  String get notification_replyAppNotRunning =>
      'O MeshCore Open não está em execução. Abra-o e envie a sua resposta novamente.';

  @override
  String get export_messagesTitle => 'Mensagens';

  @override
  String get export_messagesDescription =>
      'Mensagens nos favoritos, salvas como arquivo Markdown.';

  @override
  String get export_locationsTitle => 'Localizações de contatos';

  @override
  String get export_locationsDescription =>
      'Contatos com localização conhecida, salvos como arquivo GPX para apps de mapas.';

  @override
  String get settings_exportBookmarks => 'Favoritos';

  @override
  String get settings_exportBookmarksSuccess => 'Favoritos exportados.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Nenhum favorito para exportar.';

  @override
  String get settings_gpxExportRepeaters => 'Repetidores e salas';

  @override
  String get settings_gpxExportContacts => 'Usuários / Companheiros';

  @override
  String get settings_gpxExportAll => 'Todos os contatos';

  @override
  String get settings_gpxExportSuccess => 'Arquivo GPX exportado com sucesso.';

  @override
  String get settings_gpxExportNoContacts => 'Nenhum contato para exportar.';

  @override
  String get settings_gpxExportError => 'Ocorreu um erro ao exportar.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Localizações do servidor de repetidor e sala';

  @override
  String get settings_gpxExportChat => 'Localizações de companheiros';

  @override
  String get settings_gpxExportAllContacts => 'Todos os locais de contatos';

  @override
  String get settings_gpxExportShareText =>
      'Dados do mapa exportados do meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open exportação de dados de mapa GPX';

  @override
  String get snrIndicator_lastSeen => 'Visto pela última vez';

  @override
  String get snrIndicator_unknownRepeater => 'Repetidor desconhecido';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Este repetidor ainda não está nos seus contatos. O nome, a localização e as opções aparecem quando o seu rádio receber o respetivo anúncio.';

  @override
  String get contactsSettings_title => 'Configurações de contatos';

  @override
  String get contactsSettings_autoAddTitle =>
      'Adicionar contatos automaticamente';

  @override
  String get contactsSettings_autoAddDescription =>
      'Adiciona aos contatos do rádio os nós destes tipos ouvidos pela primeira vez. Os demais podem ser adicionados depois em Contatos Descobertos.';

  @override
  String get contactsSettings_otherTitle => 'Limites das listas de contatos';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Usuários';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Repetidores';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Servidores de sala';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Sensores';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Sobrescrever o mais antigo';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Quando a lista de contatos do rádio estiver cheia, substitui o contato mais antigo que não seja favorito.';

  @override
  String get contactsSettings_hopLimit => 'Limite de saltos';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (somente direto)',
      zero: 'Sem limite',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'O rádio só adiciona automaticamente contatos com menos saltos que este valor. Todos continuam sendo salvos em Contatos Descobertos.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Limitar contatos descobertos';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'O app limita a lista \"Contatos Descobertos\" a $limit entradas. Ao atingir o limite, os contatos mais antigos são removidos. Desative para remover o limite.';
  }

  @override
  String get discoveredContacts_Title => 'Contatos Descobertos';

  @override
  String get discoveredContacts_noMatching => 'Nenhum contato correspondente';

  @override
  String get discoveredContacts_searchHint => 'Pesquisar contatos descobertos';

  @override
  String get discoveredContacts_contactAdded => 'Contato adicionado';

  @override
  String get discoveredContacts_addContact => 'Adicionar Contato';

  @override
  String get discoveredContacts_copyContact =>
      'Copiar Contato para a área de transferência';

  @override
  String get discoveredContacts_deleteContact => 'Excluir Contato';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Excluir Todos os Contatos Descobertos';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Tem certeza de que deseja excluir todos os contatos descobertos?';

  @override
  String get discoveredContacts_scan => 'Buscar nós próximos';

  @override
  String get discoveredContacts_scanTitle => 'Nós próximos';

  @override
  String get discoveredContacts_scanExplanation =>
      'Pede aos nós ao alcance direto do rádio que se identifiquem. Repetidores e sensores respondem. Servidores de sala e companheiros geralmente não.';

  @override
  String get discoveredContacts_scanning => 'Buscando…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nós encontrados',
      one: '1 nó encontrado',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Nenhum nó respondeu. Os repetidores limitam a frequência das respostas, então tente novamente em um minuto.';

  @override
  String get discoveredContacts_scanAgain => 'Buscar novamente';

  @override
  String get discoveredContacts_scanFailed =>
      'Não foi possível enviar a solicitação de busca.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Sinal $snr dB · eles nos ouviram a $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Já está nos contatos';

  @override
  String get discoveredContacts_scanNameLater =>
      'O nome aparece após o próximo anúncio';

  @override
  String get chat_sendCooldown =>
      'Por favor, aguarde um momento antes de reenviar.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Vá para a mensagem mais antiga não lida';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Ao abrir uma conversa com mensagens não lidas, role para a primeira mensagem não lida, em vez da mais recente.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Buscar automaticamente as configurações do repetidor';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Solicita todas as configurações ao abrir as configurações de um repetidor. Cada uma é uma solicitação separada via LoRa, então é lento e consome tempo de transmissão. Quando desativado, toque em Atualizar tudo ou atualize seções individuais.';

  @override
  String get appSettings_languageHu => 'Húngaro';

  @override
  String get appSettings_languageJa => 'Japonês';

  @override
  String get appSettings_languageKo => 'Coreano';

  @override
  String get radioStats_tooltip => 'Estatísticas de rádio e malha';

  @override
  String get radioStats_screenTitle => 'Estatísticas de rádio';

  @override
  String get radioStats_sectionSignal => 'Sinal';

  @override
  String get radioStats_sectionAirtime => 'Tempo de transmissão';

  @override
  String get radioStats_firmwareTooOld =>
      'As estatísticas de rádio exigem o firmware v1.11 ou uma versão mais recente.';

  @override
  String get radioStats_waiting => 'Aguardando dados…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Nível de ruído: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Obtendo estatísticas de rádio…';

  @override
  String get radioStats_settingsTile => 'Estatísticas de rádio';

  @override
  String get translation_title => 'Tradução';

  @override
  String get imageMessages_enableTitle => 'Ativar mensagens de imagem';

  @override
  String get imageMessages_enableSubtitle =>
      'Envie imagens pela malha. Requer baixar uma única vez um modelo de imagem.';

  @override
  String get imageMessages_modelSectionTitle => 'Modelo de imagem';

  @override
  String get imageMessages_downloadModel => 'Baixar';

  @override
  String get imageMessages_cancelDownload => 'Cancelar';

  @override
  String get imageMessages_removeModel => 'Remover modelo';

  @override
  String get imageMessages_modelReady => 'Pronto';

  @override
  String get imageMessages_modelNotPublished =>
      'Ainda não publicado — esta versão não pode baixá-lo.';

  @override
  String get imageMessages_downloadFailed =>
      'O modelo de imagem não pôde ser baixado.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Processar imagens automaticamente';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstrói cada imagem assim que ela chega. Usa cerca de 2 GB de memória por um segundo a cada vez; deixe desativado para reconstruir com um toque.';

  @override
  String get translation_enableTitle => 'Ativar a tradução';

  @override
  String get translation_enableSubtitle =>
      'Traduzir mensagens recebidas e permitir a tradução antes do envio.';

  @override
  String get translation_composerTitle => 'Traduza antes de enviar';

  @override
  String get translation_composerSubtitle =>
      'Controla o estado padrão do ícone de tradução do compositor.';

  @override
  String get translation_autoIncomingTitle =>
      'Traduzir mensagens automaticamente';

  @override
  String get translation_autoIncomingSubtitle =>
      'Traduz automaticamente mensagens para notificações e para chats ou canais.';

  @override
  String get translation_translateMessage => 'Traduzir mensagem';

  @override
  String get translation_targetLanguage => 'Língua-alvo';

  @override
  String get translation_useAppLanguage => 'Utilize o idioma da aplicação';

  @override
  String get translation_downloadedModelLabel => 'Modelo baixado';

  @override
  String get translation_presetModelLabel =>
      'Modelo pré-definido da Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL do modelo manual';

  @override
  String get translation_downloadModel => 'Baixar modelo';

  @override
  String get translation_downloading => 'Baixando...';

  @override
  String get translation_working => 'Trabalhando...';

  @override
  String get translation_stop => 'Pare';

  @override
  String get translation_mergingChunks =>
      'Combinando os fragmentos baixados em um único arquivo...';

  @override
  String get translation_downloadedModels => 'Modelos baixados';

  @override
  String get translation_deleteModel => 'Excluir modelo';

  @override
  String get translation_modelDownloaded => 'Modelo de tradução baixado.';

  @override
  String get translation_downloadStopped => 'Download interrompido.';

  @override
  String translation_downloadFailed(String error) {
    return 'Falha na descarga: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Insira primeiro a URL do modelo.';

  @override
  String get scanner_linuxPairingShowPin => 'Mostrar PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Ocultar PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'PIN de emparelhamento Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Insira o PIN para $deviceName (deixe em branco se não houver).';
  }

  @override
  String get translation_messageTranslation => 'Tradução da mensagem';

  @override
  String get translation_translateBeforeSending => 'Traduzir antes de enviar';

  @override
  String get translation_composerEnabledHint =>
      'As mensagens serão traduzidas antes de serem enviadas.';

  @override
  String get translation_composerDisabledHint =>
      'Envie mensagens no idioma original, conforme digitado.';

  @override
  String translation_translateTo(String language) {
    return 'Traduzir para $language';
  }

  @override
  String get translation_translationOptions => 'Opções de tradução';

  @override
  String get translation_systemLanguage => 'Idioma do sistema';

  @override
  String get background_serviceTitle => 'MeshCore em execução';

  @override
  String get background_serviceText => 'Mantendo o rádio conectado';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name excluído';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Falha ao excluir: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Falha ao atualizar o canal: $error';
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
  String get contact_typeUnknown => 'Desconhecido';

  @override
  String get map_zoomIn => 'Ampliar';

  @override
  String get map_zoomOut => 'Ampliar';

  @override
  String get map_centerMap => 'Mapa do centro';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS confirmado';

  @override
  String get pathTrace_legendInferred => 'Posição inferida';

  @override
  String get pathMap_viewSingle => 'Único';

  @override
  String get pathMap_viewCombined => 'Combinado';

  @override
  String get pathMap_play => 'Reproduzir';

  @override
  String get pathMap_pause => 'Pausa';

  @override
  String get pathMap_replay => 'Repetir';

  @override
  String get pathMap_stepBack => 'Salto anterior';

  @override
  String get pathMap_stepForward => 'Próximo salto';

  @override
  String get pathMap_animationOn => 'Exibir animação do pacote';

  @override
  String get pathMap_animationOff => 'Ocultar a animação do pacote';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Salto $current de $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Caminhos observados: $count';
  }

  @override
  String get pathMap_primary => 'Primário';

  @override
  String pathMap_alternate(int index) {
    return 'Alt. $index';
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
  String get pathMap_legendShared => 'Segmento compartilhado';

  @override
  String get pathMap_legendEstimated => 'Segmento estimado';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Utilizado em $count caminhos';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltos não têm localização — o caminho mostrado é parcial',
      one: '1 salto não tem localização — o caminho mostrado é parcial',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Mostrar tudo';

  @override
  String get pathMap_hidePath => 'Esconder caminho';

  @override
  String get pathMap_showPath => 'Mostrar o caminho';

  @override
  String get pathMap_collapsePanel => 'Recolher painel';

  @override
  String get pathMap_expandPanel => 'Expandir painel';

  @override
  String get pathMap_expandHopList => 'Expandir lista de saltos';

  @override
  String get pathMap_showMap => 'Mostrar mapa';

  @override
  String get pathMap_noLocation => 'Sem localização';

  @override
  String get pathMap_followPacket => 'Fixar vista no pacote';

  @override
  String get pathMap_unfollowPacket => 'Liberar vista do pacote';

  @override
  String get imageSend_title => 'Enviar imagem';

  @override
  String get imageSend_cropNote =>
      'Redimensionado para 512 × 512 · a proporção de aspecto não foi preservada';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Comprimido para cerca de $bytes bytes. O modelo de quem recebe reconstrói a imagem, por isso os detalhes serão diferentes.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'O que os destinatários veem';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Este dispositivo não pode pré-visualizar a reconstrução.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repetido $count vezes',
      one: 'repetido uma vez',
      zero: 'nenhum repetidor ouvido',
    );
    return 'Pacote $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repetido $count vezes',
      one: 'repetido uma vez',
      zero: 'nenhum repetidor ouvido',
    );
    return 'Pacote de recuperação: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Preparando a prévia…';

  @override
  String get imageSend_tryAnother => 'Tentar outra versão';

  @override
  String get imageSend_versionsHint =>
      'Cada versão é reconstruída de forma um pouco diferente. Escolha a que mais se parece com a sua foto.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Versão $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pacotes',
      one: '1 pacote',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'O modelo de imagem ainda não foi baixado. Baixe-o nas Configurações para enviar imagens.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'Transmitido';

  @override
  String get imageSend_quality => 'Qualidade';

  @override
  String get imageSend_qualityStandard => 'Padrão';

  @override
  String get imageSend_qualityHigh => 'Alta';

  @override
  String get imageSend_packetsLabel => 'Pacotes';

  @override
  String get imageSend_airtimeLabel => 'Tempo de transmissão';

  @override
  String get imageSend_sizeLabel => 'Carga útil';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pacotes',
      one: 'pacote',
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
      'Configurações de rádio desconhecidas';

  @override
  String get imageSend_radioUnknownBody =>
      'Conecte-se a um dispositivo para que o tempo de transmissão possa ser calculado.';

  @override
  String get imageSend_longSendTitle => 'Transmissão longa';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Isso ocupará o canal por cerca de $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Roteamento Flood: cada repetidor ao alcance retransmite cada pacote, fazendo com que o canal permaneça ocupado por mais tempo do que isso.';

  @override
  String get imageSend_parityTitle => 'Adicionar pacote de recuperação';

  @override
  String get imageSend_paritySubtitle =>
      'Um pacote extra. As mensagens em grupo não são confirmadas, então isso permite que o destinatário reconstrua a imagem caso um único pacote seja perdido.';

  @override
  String get imageSend_send => 'Enviar';

  @override
  String get imageSend_cancel => 'Cancelar';

  @override
  String get imageSend_encodeFailed => 'Esta imagem não pode ser codificada.';

  @override
  String get imageSend_codecDownloading =>
      'O modelo de imagem ainda está sendo baixado.';

  @override
  String get imageSend_codecUnavailable =>
      'O envio de imagem não está disponível neste dispositivo.';

  @override
  String get imageSend_codecDisabled =>
      'As mensagens de imagem estão desativadas nas configurações.';

  @override
  String get imageSend_deviceUnsupported =>
      'Este rádio não pode enviar pacotes de imagem. Conecte um dispositivo com firmware companion versão 13 ou superior.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'As imagens são enviadas como dados de grupo, portanto só podem ser enviadas para um canal — não em mensagem direta.';

  @override
  String get imageSend_tooLarge =>
      'Essa imagem foi codificada em mais pacotes do que o formato de malha permite.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pacotes',
      one: 'pacote',
    );
    return 'Imagem enviada em $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'A imagem não pôde ser enviada: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Envio da imagem — pacote $sent de $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nó $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received de $total pacotes';
  }

  @override
  String get receivedImage_queued => 'Aguardando para decodificar';

  @override
  String get receivedImage_tapToDecode => 'Toque para decodificar';

  @override
  String get receivedImage_decoding => 'Reconstruindo… cerca de 1 segundo';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Imagem incompleta — $received de $total pacotes chegaram';
  }

  @override
  String get receivedImage_corrupt => 'A imagem não pôde ser reconstruída';

  @override
  String get receivedImage_decoderMissing =>
      'Imagem recebida — a decodificação de imagens está desativada';

  @override
  String get receivedImage_evicted => 'A imagem não está mais armazenada';

  @override
  String get receivedImage_retry => 'Tentar novamente';

  @override
  String get receivedImage_decodeAgain => 'Decodificar novamente';

  @override
  String get receivedImage_openSettings => 'Configurar';

  @override
  String get receivedImage_tapToProcess => 'Toque para processar';

  @override
  String get receivedImage_save => 'Salvar imagem';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Reconstruída por IA a partir de $bytes bytes; os detalhes finos são gerados, não transmitidos.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Reconstruída por IA';

  @override
  String get receivedImage_packetInfo => 'Informações do pacote';

  @override
  String get receivedImage_parityRecovered =>
      'Um pacote foi reconstruído a partir do pacote de recuperação.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Reconstruída em $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Não foi possível salvar a imagem';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'pacotes',
      one: 'pacote',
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
    return 'Mais de 158 bytes: enviado no máximo $count vezes';
  }

  @override
  String get reviewMode_dialogTitle => 'Entrar no modo de revisão?';

  @override
  String get reviewMode_dialogBody =>
      'O modo de revisão conecta-se a um rádio simulado com contatos, canais e mensagens de exemplo. Não é necessário um rádio real.';

  @override
  String get reviewMode_confirm => 'Entrar';

  @override
  String get reviewMode_cancel => 'Cancelar';

  @override
  String get reviewMode_banner => 'Modo de revisão — dados simulados';

  @override
  String get reviewMode_sendTest => 'Enviar mensagem de teste';

  @override
  String get reviewMode_testSent => 'Uma mensagem de teste chegará em breve.';

  @override
  String get reviewMode_exit => 'Sair';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Não foi possível iniciar o modo de revisão: $error';
  }

  @override
  String get channels_waitForSync =>
      'Os canais ainda estão sendo carregados do rádio. Tente novamente quando a sincronização terminar.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'O nome é muito longo (máx. $maxBytes bytes).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: insira um valor';
  }

  @override
  String get repeater_floodMaxAdvert => 'Máximo de saltos Flood de anúncios';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Número máximo de saltos que um anúncio Flood pode percorrer (0-64, padrão 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Máximo de saltos Flood sem escopo';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Número máximo de saltos para pacotes Flood sem escopo de região (0-64, padrão 64). Um valor baixo, como 3, mantém o tráfego sem escopo local.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Igual ao máximo Flood';

  @override
  String get repeater_rxDelay => 'Atraso de recepção';

  @override
  String get repeater_rxDelayHelper =>
      'Retém pacotes Flood ouvidos com sinal fraco antes de encaminhá-los, para que os caminhos com sinal forte tenham prioridade e menos duplicatas sejam enviadas (0-20, 0 desativa).';

  @override
  String get repeater_cad => 'Detecção de atividade do canal';

  @override
  String get repeater_cadHelper =>
      'Escuta a atividade antes de transmitir e aguarda enquanto o canal estiver ocupado. Funciona em conjunto com o limite de interferência.';

  @override
  String get repeater_adcMultiplier => 'Calibração da tensão da bateria';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplicador da leitura da tensão da bateria (0-10). 0 usa o padrão da placa.';

  @override
  String get repeater_boardSupportNote =>
      'Nem toda placa oferece suporte a isso. Placas sem suporte rejeitam a alteração.';

  @override
  String get repeater_extraSf => 'Fatores de dispersão extras';

  @override
  String get repeater_extraSfHelper =>
      'Até 3 fatores de dispersão adicionais para escutar ao mesmo tempo, separados por vírgulas (por exemplo, 9,10). Deixe vazio para desativar.';

  @override
  String get repeater_lr2021Only =>
      'Somente para repetidores com rádio LR2021. Os demais repetidores não têm esta configuração e a rejeitam.';

  @override
  String get losMapDetailTooltip => 'Detalhe do mapa';

  @override
  String get losUnitsTooltip => 'Unidades';

  @override
  String get losDistance => 'Distância';

  @override
  String get losClearance => 'Folga';

  @override
  String get losBlockedBy => 'Bloqueado por';

  @override
  String get losObstruction => 'Obstrução';

  @override
  String losDistanceFromA(String distance) {
    return '$distance de A';
  }

  @override
  String get losWorstBadge => 'PIOR';

  @override
  String losBlockedAmount(String amount) {
    return 'Bloqueado $amount';
  }

  @override
  String get losFromA => 'De A';

  @override
  String get losFromB => 'De B';

  @override
  String get losElevation => 'Elevação';

  @override
  String get losCenterOnMap => 'Centralizar no mapa';

  @override
  String get losStatusClear => 'Livre';

  @override
  String get losStatusMarginal => 'Marginal';

  @override
  String get losStatusBlocked => 'Bloqueado';

  @override
  String get losStatusCheckingShort => 'Verificando';

  @override
  String get losStatusNoResult => 'Sem resultado';

  @override
  String get losSelectedPill => 'Selecionado';

  @override
  String get gif_tapToLoad => 'Toque para carregar o GIF';

  @override
  String get gif_loadFailedRetry =>
      'Não foi possível carregar o GIF\nToque para tentar novamente';

  @override
  String get qr_cameraPermissionDenied =>
      'Permissão da câmera negada.\nAtive o acesso à câmera nas configurações.';

  @override
  String get qr_cameraUnsupported =>
      'Câmera não compatível com este dispositivo.';

  @override
  String get qr_cameraUnavailableTitle => 'Câmera indisponível';

  @override
  String get qr_cameraUnavailableDesktop =>
      'O app não pode usar a câmera no Windows e no Linux. Escaneie um código QR de uma imagem.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Falha ao iniciar a câmera.\n$details';
  }

  @override
  String get qr_flash => 'Flash';

  @override
  String get qr_switchCamera => 'Alternar câmera';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Não foi possível baixar o modelo de imagem: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Ocultar: fica oculto até você sair do mapa.';

  @override
  String get map_markerRemoveHint =>
      'Remover: continua oculto até você restaurá-lo no menu de filtros.';

  @override
  String get map_markerRemoved => 'Marcador removido';

  @override
  String get map_restoreRemovedMarkers => 'Restaurar marcadores removidos';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count removidos';
  }

  @override
  String map_markersRestored(int count) {
    return '$count marcadores restaurados';
  }

  @override
  String get map_setLocationConfirmTitle => 'Definir como sua localização?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Seu nó vai anunciar esta posição:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Definir localização';

  @override
  String get map_locationSetSuccess => 'Localização do nó atualizada';

  @override
  String get map_locationSetFailed =>
      'O dispositivo não confirmou a nova localização. Tente novamente.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count marcadores aqui';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count marcadores compartilhados. Toque para listá-los.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Você e $count marcadores';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Marcador compartilhado: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Atualizar localização';

  @override
  String get map_locationUpdated => 'Localização atualizada';

  @override
  String map_locationNotShared(String name) {
    return '$name respondeu sem localização';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Sem resposta de $name';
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
    return 'Download cancelado. $count blocos em cache.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Área muito grande';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Esta área precisa de $count blocos, mais do que o limite de $max. Escolha uma área menor ou reduza o zoom máximo.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Isto apaga todas as mensagens desta conversa deste dispositivo. Não é possível desfazer.';

  @override
  String get channels_clearChatConfirm =>
      'Isto apaga todas as mensagens deste canal deste dispositivo, incluindo as imagens recebidas. Não é possível desfazer.';

  @override
  String get channels_timeNow => 'agora';

  @override
  String channels_timeMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String channels_timeHours(int hours) {
    return '${hours}h';
  }

  @override
  String channels_timeDays(int days) {
    return '${days}d';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Desconhecido';

  @override
  String get pathMap_noSelfGpsFix => 'O nó local não tem sinal de GPS';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Não foi possível enviar o rastreamento de caminho: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Os dados de elevação precisam de conexão com a internet';

  @override
  String get losResultStale => 'Desatualizado: a altura da antena mudou';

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
  String get telemetry_loading => 'Carregando telemetria…';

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
      'Sem conexão com um rádio. Conecte e tente novamente.';

  @override
  String get settings_requiresConnection =>
      'Conecte-se a um rádio para usar isto';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Potência de TX inválida ($min a $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Configurações do contato salvas';

  @override
  String get settings_locationClearHelper =>
      'Deixe ambos os campos vazios para remover sua localização.';

  @override
  String get settings_locationCleared => 'Localização removida';

  @override
  String get settings_regionFetchDiscovering =>
      'Procurando repetidores próximos…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Consultando o repetidor $current de $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Ainda não há repetidores conhecidos. Adicione um repetidor como contato ou aguarde um anunciar, e tente novamente.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Nenhum repetidor próximo respondeu. Aproxime-se de um repetidor e tente novamente.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Roteamento';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Redefinir configurações de roteamento para o padrão';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Restaurar as configurações de roteamento desta seção para os padrões';

  @override
  String get appSettings_routingResetToDefault =>
      'Configurações de roteamento redefinidas para o padrão';

  @override
  String get appSettings_imageMessagesSection => 'Mensagens de imagem';

  @override
  String get appSettings_showApiKey => 'Mostrar chave de API';

  @override
  String get appSettings_hideApiKey => 'Ocultar chave de API';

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
  String get repeater_radioDisconnected => 'Rádio desconectado';

  @override
  String get repeater_radioDisconnectedHint =>
      'Reconecte-se ao seu rádio para enviar comandos, atualizar ou salvar alterações.';

  @override
  String get repeater_cliSend => 'Enviar comando';

  @override
  String get repeater_cliCopyTranscript => 'Copiar transcrição';

  @override
  String get repeater_cliShareTranscript => 'Compartilhar transcrição';

  @override
  String get repeater_cliTranscriptCopied => 'Transcrição copiada';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Limpar o histórico de comandos? Não é possível desfazer.';

  @override
  String get repeater_cliSearchCommands => 'Pesquisar comandos';

  @override
  String get repeater_cliNoMatchingCommands => 'Nenhum comando correspondente';

  @override
  String get debugLog_clearConfirm =>
      'Limpar todas as entradas do registro? Não é possível desfazer.';

  @override
  String get repeater_unsavedChangesTitle => 'Alterações não salvas';

  @override
  String get repeater_unsavedChangesMessage =>
      'Você tem alterações que não foram salvas no repetidor.';

  @override
  String get repeater_discardChanges => 'Descartar';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: comando enviado. O repetidor não responde a este comando.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value não é válido';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'A chave privada deve ter exatamente $length caracteres hexadecimais';
  }

  @override
  String get contacts_advertFailed => 'Não foi possível enviar o anúncio';

  @override
  String get contacts_manageGroups => 'Gerenciar grupos';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Prefixo da chave $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Conectado a';

  @override
  String get usbChooseSerialPort => 'Escolher porta serial';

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
    return '${hours}h ${minutes}m';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '${days}d ${hours}h';
  }

  @override
  String get networkMap_settingsSection => 'Mapa da rede';

  @override
  String get networkMap_uploadTitle => 'Compartilhar o que meu rádio ouve';

  @override
  String get networkMap_uploadExplanation =>
      'Quando isto está ativado e o seu rádio está conectado, o app envia um breve resumo dos pacotes que o seu rádio ouve para o mapa da rede do MeshCore Open, para que todos possam ver quais repetidores existem e como se conectam. Ele envia o tipo, a rota, os saltos, a intensidade do sinal e o tamanho de cada pacote, além dos nomes e localizações aproximadas dos repetidores, obtidos dos próprios anúncios. Nunca envia o texto das mensagens, quem fala com quem, nomes de canais, seus contatos nem a sua posição exata: as localizações são arredondadas para cerca de 2 km, e o seu app recebe um novo ID aleatório todos os dias.';

  @override
  String get networkMap_whatWeCollect => 'O que coletamos';

  @override
  String get networkMap_promptTitle => 'Ajudar a construir o mapa da rede?';

  @override
  String get networkMap_promptBody =>
      'O MeshCore Open pode compartilhar o que o seu rádio ouve com o mapa público da rede em map.meshcoreopen.org, para que todos possam ver quais repetidores existem e como se conectam.\n\nNunca envia o texto das mensagens, quem fala com quem, nomes de canais, seus contatos nem a sua posição exata. As localizações são arredondadas para cerca de 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Você pode mudar isso a qualquer momento em Configurações → Configurações do App → Mapa da rede.';

  @override
  String get networkMap_promptAccept => 'Compartilhar';

  @override
  String get networkMap_promptDecline => 'Não, obrigado';

  @override
  String get networkMap_statusOff => 'Desativado. Nada é enviado.';

  @override
  String get networkMap_statusWaiting =>
      'Ativado. Aguardando conexão com o rádio.';

  @override
  String get networkMap_statusNothingSent => 'Ativado. Nada enviado ainda.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Último envio $time. $count pacotes hoje.';
  }

  @override
  String get networkMap_sourceLocal => 'Local';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Ambos';

  @override
  String get networkMap_sourceLocalHint => 'Nós que o seu rádio ouviu';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repetidores do mapa de rede online';

  @override
  String get networkMap_sourceBothHint =>
      'Os nós do seu rádio mais o mapa de rede online';

  @override
  String get networkMap_zoomInHint =>
      'Aproxime o zoom para ver o mapa da rede online';

  @override
  String get networkMap_loadFailed =>
      'Não foi possível carregar o mapa da rede online';

  @override
  String get networkMap_inYourContacts => 'Nos seus contatos';

  @override
  String get networkMap_status => 'Estado';

  @override
  String get networkMap_statusActive => 'Ativo na última hora';

  @override
  String get networkMap_statusRecent => 'Ouvido no último dia';

  @override
  String get networkMap_statusStale => 'Não ouvido recentemente';

  @override
  String get networkMap_confirmed => 'Confirmado';

  @override
  String get networkMap_singleSource => 'Fonte única, ainda não confirmado';

  @override
  String get networkMap_reports => 'Relatórios';

  @override
  String get networkMap_locationEstimated =>
      'Localização aproximada, estimada a partir de quem o ouviu';

  @override
  String get networkMap_locationAdvertised =>
      'Localização aproximada, do próprio anúncio';

  @override
  String get networkMap_heardByRadio => 'Ouvido pelo seu rádio';

  @override
  String get networkMap_inYourArea => 'Na sua área';

  @override
  String get networkMap_farAway => 'Muito longe. A gestão não chegará até ele.';

  @override
  String get networkMap_addToContacts => 'Adicionar aos contatos';

  @override
  String get networkMap_manage => 'Gerenciar';

  @override
  String get networkMap_addedToContacts => 'Adicionado aos contatos';

  @override
  String get networkMap_addFailed => 'Não foi possível adicionar aos contatos';

  @override
  String get networkMap_unnamed => 'Repetidor sem nome';

  @override
  String get holidayGreeting_halloween =>
      'Feliz Halloween|Feliz Dia das Bruxas|Feliz Dia de Halloween|Doce ou travessura';

  @override
  String get holidayGreeting_thanksgiving =>
      'Feliz Dia de Ação de Graças|Feliz Thanksgiving|Feliz Ação de Graças|Feliz Dia de Graças';

  @override
  String get holidayGreeting_christmas =>
      'Feliz Natal|Boas Festas|Boas Festas de Natal|Feliz Natal e Boas Festas|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Feliz Ano Novo|Próspero Ano Novo|Feliz Ano|Feliz Réveillon|Boas Festas e Feliz Ano Novo|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Carregar mensagens mais antigas';

  @override
  String get messageFilter_title => 'Filtro de mensagens';

  @override
  String get messageFilter_settingsSubtitle =>
      'Oculta mensagens de spam e repetidas';

  @override
  String get messageFilter_enabled => 'Filtrar mensagens';

  @override
  String get messageFilter_filteringSection => 'Filtragem';

  @override
  String get messageFilter_enabledSubtitle =>
      'Aplica-se a todos os canais, a menos que seja desativado no menu do canal';

  @override
  String get messageFilter_info =>
      'Oculta spam e mensagens repetidas nos canais. Funciona só no app e não afeta seu rádio companheiro.';

  @override
  String get messageFilter_displayTitle => 'Mensagens filtradas';

  @override
  String get messageFilter_displayHide => 'Ocultar completamente';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Ocultar mensagens filtradas em vez de mostrar um aviso';

  @override
  String get messageFilter_rulesSection => 'Suas regras';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Regras ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Regras';

  @override
  String get messageFilter_rulesHint =>
      'Ocultar mensagens por palavra, frase ou nome do remetente';

  @override
  String get messageFilter_rulesEmptyTitle => 'Ainda não há regras';

  @override
  String get messageFilter_rulesEmpty =>
      'Adicione uma palavra, frase ou nome de remetente para ocultar as mensagens que correspondam';

  @override
  String get messageFilter_addRule => 'Adicionar regra';

  @override
  String get messageFilter_editRule => 'Editar regra';

  @override
  String get messageFilter_rulePattern => 'Palavra, frase ou nome';

  @override
  String get messageFilter_rulePatternHint => 'ex.: meshos';

  @override
  String get messageFilter_ruleWhere => 'Procurar em';

  @override
  String get messageFilter_ruleFieldText => 'Texto da mensagem';

  @override
  String get messageFilter_ruleFieldSender => 'Nome do remetente';

  @override
  String get messageFilter_ruleFieldBoth => 'Ambos';

  @override
  String get messageFilter_ruleMatch => 'Correspondência';

  @override
  String get messageFilter_ruleMatchContains => 'Contém';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Palavra inteira';

  @override
  String get messageFilter_ruleMatchExact => 'Exata';

  @override
  String get messageFilter_ruleDeleted => 'Regra excluída';

  @override
  String get messageFilter_ruleSaved => 'Regra salva';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regras excluídas',
      one: '1 regra excluída',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Excluir regras?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count regras do filtro de mensagens?',
      one: 'Excluir 1 regra do filtro de mensagens?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regras ativadas',
      one: '1 regra ativada',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regras desativadas',
      one: '1 regra desativada',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Pesquisar regras';

  @override
  String get messageFilter_rulesNoResults => 'Nenhuma regra correspondente';

  @override
  String get messageFilter_selectRules => 'Selecionar regras';

  @override
  String get messageFilter_turnOn => 'Ativar';

  @override
  String get messageFilter_turnOff => 'Desativar';

  @override
  String get messageFilter_automaticSection => 'Automático';

  @override
  String get messageFilter_duplicates => 'Mensagens repetidas';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Enviada de novo por uma pessoa ou por 3 ou mais pessoas';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Envios que contam como repetição: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'Uma pessoa, cada envio até 10 minutos após o anterior';

  @override
  String get messageFilter_repeatedCharacters => 'Caracteres repetidos';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Sequências longas de um mesmo caractere, como \"aaaaaaaaaaaaaaaaaaaa\"';

  @override
  String get messageFilter_futureTimestamps => 'Mensagens do futuro';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Enviadas com horário mais de 5 minutos adiantado. Também oculta pessoas cujo rádio está com o relógio errado.';

  @override
  String get messageFilter_learning => 'Aprender com as denúncias de spam';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Marcadas como spam: $spam, como não spam: $notSpam';
  }

  @override
  String get messageFilter_resetLearning => 'Redefinir aprendizado';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Esquecer tudo o que foi aprendido com mensagens marcadas como spam e mensagens recentes';

  @override
  String get messageFilter_resetLearningNothing => 'Nada aprendido ainda';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Esquecer tudo o que o filtro aprendeu? Suas regras são mantidas.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Mensagens filtradas ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Lista de até 200 mensagens filtradas recentes de todos os canais';

  @override
  String get messageFilter_filteredMessagesEmpty => 'Nenhuma mensagem filtrada';

  @override
  String get messageFilter_ghostSingle => 'Mensagem oculta · Toque para ver';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens ocultas · Toque para ver',
      one: '$count mensagem oculta · Toque para ver',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Mostrando mensagem oculta · Toque para ocultar';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrando $count mensagens ocultas · Toque para ocultar',
      one: 'Mostrando 1 mensagem oculta · Toque para ocultar',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Filtrada: corresponde a \"$pattern\"';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Filtrada: remetente \"$pattern\"';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Filtrada: caracteres repetidos';

  @override
  String get messageFilter_reasonDuplicate => 'Filtrada: mensagem repetida';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Filtrada: a mesma mensagem de vários remetentes';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Filtrada: enviada com horário no futuro';

  @override
  String get messageFilter_reasonLearned =>
      'Filtrada: parece mensagens que você marcou como spam';

  @override
  String get messageFilter_reasonManual => 'Filtrada: você a marcou como spam';

  @override
  String get messageFilter_notSpam => 'Não é spam';

  @override
  String get messageFilter_hideAgain => 'Ocultar';

  @override
  String get messageFilter_markSpam => 'Marcar como spam';

  @override
  String get messageFilter_markedSpam => 'Marcada como spam';

  @override
  String get messageFilter_markedNotSpam => 'Marcada como não spam';

  @override
  String get messageFilter_filterSender => 'Filtrar este remetente';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Ocultar todas as mensagens de \"$name\"?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Filtrar mensagens como esta…';

  @override
  String get messageFilter_channelToggle => 'Filtrar mensagens neste canal';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Oculta pelo seu filtro de mensagens';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Reconectando…';

  @override
  String get connectSheet_title => 'Conectar um rádio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Reconectar a $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Escolher um rádio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB ou TCP';

  @override
  String get connectSheet_stopReconnecting => 'Parar de reconectar';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Não foi possível alcançar $name. Verifique se está ligado e por perto.';
  }

  @override
  String get chat_composerOffline =>
      'Conecte-se a um rádio para enviar mensagens';

  @override
  String get modelDownload_notDownloaded => 'Não baixado';

  @override
  String get modelDownload_downloading => 'Baixando';

  @override
  String get modelDownload_active => 'Ativo';

  @override
  String get modelDownload_failed => 'Não foi possível baixar';

  @override
  String get modelDownload_incomplete => 'Incompleto';

  @override
  String get modelDownload_verifying => 'Verificando o download';

  @override
  String get modelDownload_useModel => 'Usar este modelo';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Não foi possível remover o modelo: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Compressão';

  @override
  String chatCompression_label(String mode) {
    return 'Compressão: $mode';
  }

  @override
  String get chatCompression_off => 'Desligada';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'Vale para as mensagens que você envia nesta conversa. Salvo neste celular.';

  @override
  String get chatCompression_offDescription =>
      'Sem compressão. Envia seu texto exatamente como digitado. Todos os apps conseguem lê-lo. Não economiza bytes.';

  @override
  String get chatCompression_smazDescription =>
      'Compressão sem perdas para textos curtos. O app do destinatário precisa ser compatível com SMAZ; outros apps mostram um texto ilegível \"s:…\". Só é usada quando reduz o tamanho da mensagem, então nem toda mensagem é comprimida.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Com perdas. Troca algumas letras cirílicas por letras latinas parecidas (А→A, З→3) para economizar bytes. Legível em qualquer app sem decodificação, mas os caracteres exatos mudam, inclusive nas suas próprias mensagens enviadas aqui. Copiar, buscar e textos técnicos podem ser afetados. Os resultados dependem do perfil escolhido.';

  @override
  String get chatCompression_profile => 'Perfil Cyr2Lat';

  @override
  String get chatCompression_noStorageId =>
      'Não é possível alterar a compressão até que este canal seja sincronizado com o rádio.';

  @override
  String get chatCompression_saveFailed =>
      'Não foi possível salvar a configuração de compressão. Mostrando a configuração salva.';

  @override
  String get messageMeta_smazCompressed => 'Comprimida com SMAZ';

  @override
  String get addContact_title => 'Adicionar contato';

  @override
  String get addContact_infoBanner =>
      'Se você souber a chave pública de alguém que deseja contatar, pode adicioná-lo manualmente sem esperar que ele envie um anúncio.';

  @override
  String get addContact_contactType => 'Tipo de contato';

  @override
  String get addContact_name => 'Nome';

  @override
  String get addContact_nameRequired => 'Digite um nome';

  @override
  String get addContact_publicKeyHex => 'Chave pública (hex)';

  @override
  String get addContact_publicKeyRequired => 'Digite uma chave pública';

  @override
  String get addContact_publicKeyInvalid =>
      'A chave pública deve ter 64 caracteres hexadecimais (32 bytes)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Chave pública preenchida. Escolha um tipo de contato, digite um nome e toque em salvar.';

  @override
  String get addContact_fromDiscovered => 'Adicionar dos contatos descobertos';

  @override
  String get addContact_saveFailed => 'Falha ao adicionar o contato.';

  @override
  String get coordinateMap_title => 'Localização';

  @override
  String get coordinate_copyLocation => 'Copiar localização';

  @override
  String get coordinate_openInMaps => 'Abrir nos mapas';

  @override
  String get coordinate_copied => 'Localização copiada';

  @override
  String get chess_menuGames => 'Jogos de xadrez';

  @override
  String chess_menuGamesCount(int count) {
    return 'Jogos de xadrez ($count)';
  }

  @override
  String get chess_sheetTitle => 'Xadrez';

  @override
  String get chess_sectionNewGame => 'Novo jogo';

  @override
  String get chess_sectionYourGames => 'Seus jogos';

  @override
  String get chess_sectionInvites => 'Convites abertos';

  @override
  String get chess_sectionLive => 'Jogos em andamento';

  @override
  String get chess_sectionFinished => 'Encerrados';

  @override
  String get chess_newChallenge => 'Desafiar alguém';

  @override
  String get chess_newChallengeSubtitle =>
      'Escolha alguém ouvido recentemente neste canal';

  @override
  String get chess_newOpenInvite => 'Publicar um convite aberto';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Qualquer pessoa neste canal pode aceitar';

  @override
  String get chess_emptyTitle => 'Nenhum jogo ainda';

  @override
  String get chess_emptySubtitle =>
      'Desafie alguém ou publique um convite aberto. Qualquer pessoa no canal pode assistir.';

  @override
  String chess_vs(String white, String black) {
    return '$white vs $black';
  }

  @override
  String get chess_unknownPlayer => 'Desconhecido';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter desafiou $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Seu convite aberto';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Você desafiou $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Jogo com $name';
  }

  @override
  String get chess_rowStarting => 'Aguardando o início do jogo';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Lance $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name está procurando um jogo';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name desafiou você';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Tempo por lance: $deadline';
  }

  @override
  String get chess_accept => 'Aceitar';

  @override
  String get chess_decline => 'Recusar';

  @override
  String get chess_remove => 'Remover';

  @override
  String get chess_cancelInvite => 'Cancelar convite';

  @override
  String get chess_cancelInviteTitle => 'Cancelar este convite?';

  @override
  String get chess_sendFailed =>
      'Não foi possível enviar. Verifique a conexão com o rádio.';

  @override
  String chess_challengeSent(String name) {
    return 'Desafio enviado para $name';
  }

  @override
  String get chess_inviteSent => 'Convite aberto publicado';

  @override
  String get chess_pickOpponent => 'Quem desafiar';

  @override
  String get chess_noRecentSenders =>
      'Ninguém publicou neste canal recentemente.';

  @override
  String get chess_deadlineLabel => 'Tempo por lance';

  @override
  String get chess_deadlineNone => 'Sem limite';

  @override
  String get chess_deadline15m => '15 minutos';

  @override
  String get chess_deadline1h => '1 hora';

  @override
  String get chess_deadline6h => '6 horas';

  @override
  String get chess_deadline1d => '1 dia';

  @override
  String get chess_deadline3d => '3 dias';

  @override
  String get chess_colourLabel => 'Sua cor';

  @override
  String get chess_colourRandom => 'Aleatória';

  @override
  String get chess_colourWhite => 'Brancas';

  @override
  String get chess_colourBlack => 'Pretas';

  @override
  String get chess_sendChallenge => 'Enviar desafio';

  @override
  String get chess_postInvite => 'Publicar convite';

  @override
  String get chess_gameGone => 'Este jogo não está mais disponível.';

  @override
  String chess_playerYou(String name) {
    return '$name (você)';
  }

  @override
  String get chess_toMoveChip => 'Na vez';

  @override
  String get chess_statusYourMove => 'Sua vez';

  @override
  String chess_statusWaiting(String name) {
    return 'Aguardando $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Vez de $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '$time restantes para este lance';
  }

  @override
  String get chess_statusOverdue => 'O tempo para este lance acabou';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name oferece empate';
  }

  @override
  String get chess_statusUnknownPosition =>
      'O tabuleiro aparecerá com o próximo lance.';

  @override
  String get chess_statusUnverified =>
      'Jogadores ainda não confirmados. Peça uma atualização para verificá-los.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Jogadores não confirmados: este telefone não ouviu o convite.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Sua jogada pode não ter sido enviada. Toque em “Pedir atualização” para enviá-la novamente.';

  @override
  String get chess_actionResign => 'Desistir';

  @override
  String get chess_actionOfferDraw => 'Oferecer empate';

  @override
  String get chess_actionAcceptDraw => 'Aceitar empate';

  @override
  String get chess_actionClaimTimeout => 'Reivindicar vitória por tempo';

  @override
  String get chess_actionNudge => 'Pedir atualização';

  @override
  String get chess_actionNudgeTooltip =>
      'Pedir aos jogadores que reenviem o último lance';

  @override
  String get chess_resignConfirmTitle => 'Desistir deste jogo?';

  @override
  String get chess_resignConfirmBody => 'Seu oponente vence.';

  @override
  String get chess_movesTitle => 'Lances';

  @override
  String get chess_noMovesYet => 'Nenhum lance ainda';

  @override
  String get chess_movesMissed => '(perdido)';

  @override
  String get chess_promoteTitle => 'Promover a';

  @override
  String get chess_pieceQueen => 'Dama';

  @override
  String get chess_pieceRook => 'Torre';

  @override
  String get chess_pieceBishop => 'Bispo';

  @override
  String get chess_pieceKnight => 'Cavalo';

  @override
  String get chess_pieceKing => 'Rei';

  @override
  String get chess_piecePawn => 'Peão';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, brancas';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, pretas';
  }

  @override
  String get chess_resultDraw => 'Empate';

  @override
  String chess_resultWon(String name) {
    return '$name venceu';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Xeque-mate';

  @override
  String get chess_endResignation => 'Desistência';

  @override
  String get chess_endTimeout => 'Por tempo';

  @override
  String get chess_endDrawAgreed => 'Empate por acordo';

  @override
  String get chess_endStalemate => 'Afogamento';

  @override
  String get chess_endInsufficient => 'Material insuficiente para o mate';

  @override
  String get chess_endFiftyMoves => 'Regra dos 50 lances';

  @override
  String get chess_endRepetition => 'Repetição';

  @override
  String get chess_endCancelled => 'Convite cancelado';

  @override
  String get chess_endDeclined => 'Desafio recusado';

  @override
  String get chess_endExpired => 'Convite expirado';

  @override
  String get chess_endTaken => 'Outra pessoa aceitou primeiro';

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
  String get chess_notificationSender => 'Xadrez';

  @override
  String chess_notifyChallenge(String name) {
    return '$name desafiou você para um jogo';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name aceitou seu jogo';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name aceitou seu jogo. Você joga com as brancas, é a sua vez.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name recusou seu desafio';
  }

  @override
  String get chess_notifyTaken => 'Outra pessoa aceitou esse jogo primeiro';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Seu jogo começou. Você joga com as brancas, é a sua vez.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name jogou $move. Sua vez.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Seu jogo com $name terminou';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name desistiu. Você venceu.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name oferece empate';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name aceitou o empate';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name reivindicou vitória por tempo';
  }

  @override
  String get messageUrlImageLoadFailed => 'Não foi possível carregar a imagem';

  @override
  String get repeater_accessRegionsTitle => 'Acesso e regiões';

  @override
  String get repeater_aclAdd => 'Adicionar companion';

  @override
  String get repeater_aclAddAction => 'Adicionar companion';

  @override
  String get repeater_aclEmpty => 'Nenhum companion na ACL';

  @override
  String get repeater_aclInvalidPubkey =>
      'Digite a chave pública completa (64 caracteres hexadecimais)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'Não foi possível carregar a ACL: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Toque em atualizar para carregar a ACL do repetidor';

  @override
  String get repeater_aclManualAdd => 'Adicionar';

  @override
  String get repeater_aclManualEntry => 'Chave pública';

  @override
  String get repeater_aclManualEntryHelper =>
      'Chave pública completa em hexadecimal (64 caracteres)';

  @override
  String get repeater_aclNoCompanionsFound => 'Nenhum companion encontrado';

  @override
  String get repeater_aclRefresh => 'Atualizar ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Remover $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Remover $name da ACL?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Remover da ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Remover da ACL';

  @override
  String get repeater_aclRole => 'Função';

  @override
  String get repeater_aclRoleAdmin => 'Administrador';

  @override
  String get repeater_aclRoleGuest => 'Convidado';

  @override
  String get repeater_aclRoleReadOnly => 'Somente leitura';

  @override
  String get repeater_aclRoleReadWrite => 'Leitura e escrita';

  @override
  String get repeater_aclScreenTitle => 'Lista de controle de acesso';

  @override
  String get repeater_aclSearch => 'Buscar companions';

  @override
  String get repeater_aclTileSubtitle =>
      'Companions autorizados a entrar neste repetidor';

  @override
  String get repeater_aclTitle => 'Controle de acesso';

  @override
  String get repeater_aclUnknownNode => 'Nó desconhecido';

  @override
  String get repeater_cliCommandCopied => 'Comando copiado';

  @override
  String get repeater_cliResendCommand => 'Reenviar comando';

  @override
  String get repeater_regionsAdd => 'Adicionar região';

  @override
  String get repeater_regionsAddAction => 'Adicionar região';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Sub-região de $parent';
  }

  @override
  String get repeater_regionsDefault => 'Região padrão';

  @override
  String get repeater_regionsDefaultHelper =>
      'Escopo usado para o tráfego próprio deste repetidor';

  @override
  String get repeater_regionsDefaultNone => 'Nenhuma';

  @override
  String get repeater_regionsEmpty => 'Nenhuma região definida';

  @override
  String get repeater_regionsFloodAllowed => 'Flood permitido';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Permitir flood';

  @override
  String get repeater_regionsFloodDenied => 'Flood negado';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Negar flood';

  @override
  String get repeater_regionsHasChildren =>
      'ela tem sub-regiões. Remova-as primeiro';

  @override
  String get repeater_regionsHome => 'Região de origem';

  @override
  String get repeater_regionsHomeHelper =>
      'Onde este repetidor fica na árvore de regiões';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Não foi possível carregar as regiões: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Toque em atualizar para carregar as regiões do repetidor';

  @override
  String get repeater_regionsParent => 'Região principal';

  @override
  String get repeater_regionsParentHelper =>
      'Opcional. Coloca a nova região dentro de uma existente';

  @override
  String get repeater_regionsRefresh => 'Atualizar regiões';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Remover $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Remover $name do repetidor?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Remover região';

  @override
  String get repeater_regionsRemoveTooltip => 'Remover região';

  @override
  String get repeater_regionsScreenTitle => 'Regiões do repetidor';

  @override
  String get repeater_regionsTileSubtitle =>
      'Regiões flood e região de origem deste repetidor';

  @override
  String get repeater_regionsTitle => 'Regiões';

  @override
  String get repeater_regionsWildcard => 'Sem escopo (*)';

  @override
  String get repeater_startOta => 'Iniciar OTA';

  @override
  String get repeater_startOtaConfirm =>
      'Isto colocará o repetidor no modo OTA. Continuar?';

  @override
  String get repeater_startOtaSubtitle =>
      'Isto colocará o repetidor no modo OTA';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Última conexão $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => 'Última conexão agora mesmo';

  @override
  String get deviceInfo_storage => 'Armazenamento';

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
  String get deviceInfo_buildDate => 'Data de compilação';

  @override
  String get deviceInfo_runningSince => 'Ligado desde';

  @override
  String get deviceInfo_radioClock => 'Relógio do rádio';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration atrasado';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration adiantado';
  }

  @override
  String get deviceInfo_clockInSync => 'Sincronizado';

  @override
  String get deviceInfo_connection => 'Conexão';

  @override
  String get deviceInfo_link => 'Tipo';

  @override
  String get deviceInfo_connectedSince => 'Conectado desde';

  @override
  String get deviceInfo_lastConnected => 'Última conexão';

  @override
  String get deviceInfo_signal => 'Sinal';

  @override
  String get deviceInfo_signalUpdated => 'Atualizado a cada 10s';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'PIN Bluetooth';

  @override
  String get deviceInfo_pinFixed => 'Fixo';

  @override
  String get deviceInfo_pinNotFixed => 'Não fixo';

  @override
  String get deviceInfo_pinNotFixedHint => 'Aleatório ou 123456';

  @override
  String get deviceInfo_reportPinNotFixed => 'Não fixo (aleatório ou padrão)';

  @override
  String get deviceInfo_locationSet => 'Definida';

  @override
  String get deviceInfo_locationNotSet => 'Não definida';

  @override
  String get deviceInfo_showPin => 'Mostrar PIN';

  @override
  String get deviceInfo_hidePin => 'Ocultar PIN';

  @override
  String get deviceInfo_frequency => 'Frequência';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'Potência TX';

  @override
  String get deviceInfo_hashSize => 'Tamanho do hash';

  @override
  String get deviceInfo_repeat => 'Repetição';

  @override
  String get deviceInfo_on => 'Ligado';

  @override
  String get deviceInfo_off => 'Desligado';

  @override
  String get deviceInfo_airtimeDescription =>
      'Total desde que o rádio foi ligado';

  @override
  String get deviceInfo_privacy => 'Privacidade';

  @override
  String get deviceInfo_transmit => 'Transmissão';

  @override
  String get deviceInfo_receive => 'Recepção';

  @override
  String get deviceInfo_telemetryDescription =>
      'Do seu rádio, atualizada ao abrir ou atualizar a página';

  @override
  String get deviceInfo_asText => 'Como texto';

  @override
  String get deviceInfo_viewAsText => 'Ver como texto';

  @override
  String get deviceInfo_copied => 'Informações do dispositivo copiadas';

  @override
  String get deviceInfo_saved => 'Informações do dispositivo salvas';

  @override
  String get deviceInfo_reportGenerated => 'Gerado';

  @override
  String get deviceInfo_protocolVersion => 'Versão do protocolo';

  @override
  String get deviceInfo_customVars => 'Variáveis personalizadas';

  @override
  String get deviceInfo_maxTxPower => 'Potência TX máx.';

  @override
  String get deviceInfo_noiseFloor => 'Nível de ruído';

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
    return '${days}d ${hours}h';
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
      other: '$days dias',
      one: '1 dia',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      one: '1 hora',
      zero: '0 horas',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      one: '1 hora',
      zero: '0 horas',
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
  String get shareContact_title => 'Compartilhar contato';

  @override
  String get shareContact_scanHint => 'Escaneie para adicionar este contato';

  @override
  String get shareContact_copyKey => 'Copiar chave';

  @override
  String get shareContact_shareFailed =>
      'Não foi possível compartilhar o contato';

  @override
  String get shareContact_info =>
      'Para conversar diretamente com alguém, vocês precisam ter um ao outro nos contatos.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Entrar em #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'Isto adiciona um canal de hashtag público. Qualquer pessoa pode entrar.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'Isto adiciona um canal de hashtag da comunidade $community. Só os membros dessa comunidade podem entrar.';
  }

  @override
  String get chat_joinHashtagAction => 'Entrar';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Não foi possível entrar em #$tag';
  }

  @override
  String get mention_suggestions => 'Sugestões de menção';

  @override
  String get mention_recent => 'Recente';

  @override
  String get repeater_deviceInfoSubtitle =>
      'Firmware e informações sobre o operador';

  @override
  String get repeaterInfo_operatorInfo => 'Informações sobre o operador';

  @override
  String get repeaterInfo_firmwareCopied => 'Versão do firmware copiada';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Baseado no MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Compilação $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied =>
      'Informações sobre o operador copiadas';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Sem resposta do repetidor';

  @override
  String get repeaterInfo_needsFirmware =>
      'O firmware deste repetidor não compartilha a versão nem as informações sobre o operador. É necessária a v1.12 ou mais recente.';

  @override
  String get repeaterInfo_adminDetails => 'Detalhes de administrador';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Solicitados só quando você toca em um';

  @override
  String get repeaterInfo_tapToLoad => 'Toque para solicitar';

  @override
  String get repeaterInfo_lastReset => 'Último reinício';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Desligamento: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Indisponível neste firmware';

  @override
  String get repeaterInfo_notOnBoard => 'Indisponível nesta placa';

  @override
  String get repeaterInfo_power => 'Alimentação';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Painel solar: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Externo: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'Carregando: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: sem resposta';
  }

  @override
  String get common_yes => 'Sim';

  @override
  String get common_no => 'Não';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Não definidas';

  @override
  String get mcoimg_drawAction => 'Desenhar imagem (MCOimg)';

  @override
  String get mcoimg_received => 'Imagem recebida';

  @override
  String get mcoimg_cannotSend => 'A imagem MCOimg não cabe em um único pacote';

  @override
  String get mcoimg_saved => 'Imagem salva';

  @override
  String get mcoimg_startTitle => 'Enviar um desenho';

  @override
  String get mcoimg_drawNew => 'Desenhar um novo MCOimg';

  @override
  String get mcoimg_drawShapes => 'Desenhar com formas e texto';

  @override
  String get mcoimg_importPicture => 'Importar uma foto';

  @override
  String get mcoimg_couldNotReadImage => 'Não foi possível ler essa imagem';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes B)';
  }

  @override
  String get mcoimg_importTitle => 'Importar imagem';

  @override
  String get mcoimg_size => 'Tamanho';

  @override
  String get mcoimg_palette => 'Paleta';

  @override
  String get mcoimg_paletteMonochrome => 'Monocromática';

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
    return 'Usando $profile, $width × $height, para caber em um pacote';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bytes · 1 pacote';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bytes · 1 pacote · NÃO CABE';
  }

  @override
  String get mcoimg_useInEditor => 'Usar no editor';

  @override
  String get mcoimg_transportChannelData => 'Dados do canal';

  @override
  String get mcoimg_transportChannelText => 'Texto do canal';

  @override
  String get mcoimg_transportDirectMessage => 'Mensagem direta';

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
  String get mcoimg_airtime => 'Tempo de transmissão';

  @override
  String get mcoimg_airtimeUnknown => 'desconhecido';

  @override
  String get mcoimg_conversionWarning =>
      'Esta codificação converte o desenho; as cores ou a possibilidade de edição podem mudar.';

  @override
  String get mcoimg_doesNotFit => 'Não cabe';

  @override
  String get mcoimg_saveAsPng => 'Salvar como PNG';

  @override
  String get mcoimg_copyPayload => 'Copiar carga útil';

  @override
  String get mcoimg_payloadCopied => 'Carga útil da imagem copiada';

  @override
  String get mcoimg_unsupportedFormat => 'Formato de imagem não suportado';

  @override
  String get mcoimg_decodeFailed => 'Não foi possível mostrar esta imagem';

  @override
  String get mcoimg_editorTitle => 'Desenhar MCOimg';

  @override
  String get mcoimg_textTitle => 'Texto';

  @override
  String get mcoimg_textHint => 'Texto a desenhar';

  @override
  String get mcoimg_canvasSize => 'Tamanho da tela';

  @override
  String get mcoimg_previewAndSend => 'Visualizar e enviar';

  @override
  String get mcoimg_toolPencil => 'Lápis';

  @override
  String get mcoimg_toolEraser => 'Borracha';

  @override
  String get mcoimg_toolFill => 'Preenchimento';

  @override
  String get mcoimg_toolPickColor => 'Escolher cor';

  @override
  String get mcoimg_toolDot => 'Ponto';

  @override
  String get mcoimg_toolLine => 'Linha';

  @override
  String get mcoimg_toolRectangle => 'Retângulo';

  @override
  String get mcoimg_toolEllipse => 'Elipse';

  @override
  String get mcoimg_redo => 'Refazer';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes bytes a mais';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Tempo de transmissão estimado (1 pacote, este rádio)';

  @override
  String get mcoimg_encoding => 'Codificando…';

  @override
  String get mcoimg_compressingFurther =>
      'Procurando uma codificação menor. Você já pode enviar.';

  @override
  String get mcoimg_senderNameUnknown =>
      'O envio ficará disponível quando o nome do rádio for conhecido.';

  @override
  String get mcoimg_radioDisconnected =>
      'Conecte um rádio para enviar esta imagem.';

  @override
  String get mcoimg_previewFailed =>
      'Esta codificação não foi decodificada corretamente, por isso não pode ser enviada.';

  @override
  String get mcoimg_encodeFailed =>
      'Este desenho não pode ser codificado. Tente usar menos cores ou menos texto.';

  @override
  String get mcoimg_flattenToV3 =>
      'Achatar para v3 (não editável, o texto vira pixels)';

  @override
  String get mcoimg_flattenWarning =>
      'Linhas, formas e textos viram pixels. Os destinatários não poderão editá-los.';

  @override
  String get mcoimg_keepEditing => 'Continuar editando';

  @override
  String get mcoimg_sendFailed =>
      'A imagem não foi enviada. Seu desenho foi mantido.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'O rádio não confirmou a imagem, então ela pode não ter sido enviada. Seu desenho foi mantido.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'A imagem não cabe mais em um pacote. Seu desenho foi mantido.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'A conexão mudou. Confira a visualização e envie novamente.';

  @override
  String get mcoimg_imagePreview => 'Imagem';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Texto original';

  @override
  String get mcoimg_sendFailedRow => 'Não enviada';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Não confirmada';

  @override
  String get mcoimg_toolSelect => 'Selecionar e mover';

  @override
  String get mcoimg_toolPan => 'Mover visualização';

  @override
  String get mcoimg_toolPath => 'Trajeto';

  @override
  String get mcoimg_toolWave => 'Curva';

  @override
  String get mcoimg_strokeColor => 'Cor da linha';

  @override
  String get mcoimg_fillColor => 'Cor de preenchimento';

  @override
  String get mcoimg_noFill => 'Sem preenchimento';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Espessura da linha $width';
  }

  @override
  String get mcoimg_thinner => 'Linha mais fina';

  @override
  String get mcoimg_thicker => 'Linha mais grossa';

  @override
  String get mcoimg_closedShape => 'Forma fechada';

  @override
  String get mcoimg_finishPath => 'Concluir trajeto';

  @override
  String get mcoimg_layers => 'Camadas';

  @override
  String get mcoimg_pixelLayer => 'Camada de pixels';

  @override
  String mcoimg_layerText(String text) {
    return 'Texto: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Grupo';

  @override
  String get mcoimg_bringForward => 'Trazer para frente';

  @override
  String get mcoimg_sendBackward => 'Enviar para trás';

  @override
  String get mcoimg_showLayer => 'Mostrar camada';

  @override
  String get mcoimg_hideLayer => 'Ocultar camada';

  @override
  String get mcoimg_hiddenNotSent =>
      'As camadas ocultas ficam aqui, mas não são enviadas.';

  @override
  String get mcoimg_applyStyle => 'Usar cores e espessura atuais';

  @override
  String get mcoimg_editText => 'Editar texto';

  @override
  String get mcoimg_deeperCurve => 'Curva mais acentuada';

  @override
  String get mcoimg_shallowerCurve => 'Curva mais suave';

  @override
  String get mcoimg_flipCurve => 'Inverter curva';

  @override
  String get mcoimg_zoomIn => 'Aumentar zoom';

  @override
  String get mcoimg_zoomOut => 'Diminuir zoom';

  @override
  String get mcoimg_fitToView => 'Ajustar à visualização';

  @override
  String get mcoimg_pixelGrid => 'Grade de pixels';

  @override
  String get mcoimg_customSize => 'Tamanho personalizado';

  @override
  String get mcoimg_width => 'Largura';

  @override
  String get mcoimg_height => 'Altura';

  @override
  String get mcoimg_sizeRange => '1 a 256';

  @override
  String get mcoimg_apply => 'Aplicar';

  @override
  String get mcoimg_pixelPresets => 'Desenho em pixels';

  @override
  String get mcoimg_vectorPresets => 'Formas e texto';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Tons de cinza $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Ampla variedade $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Paleta atual';

  @override
  String get mcoimg_paletteRemapNote =>
      'As cores já desenhadas mudam para a cor mais próxima da nova paleta.';

  @override
  String get mcoimg_customColor => 'Cor personalizada';

  @override
  String get mcoimg_customColorRequested => 'Solicitada';

  @override
  String get mcoimg_customColorNearest => 'Mais próxima na paleta';

  @override
  String get mcoimg_red => 'Vermelho';

  @override
  String get mcoimg_green => 'Verde';

  @override
  String get mcoimg_blue => 'Azul';

  @override
  String get mcoimg_useColor => 'Usar cor';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Cor $hex';
  }

  @override
  String get mcoimg_transparent => 'Transparente';

  @override
  String get mcoimg_clearTitle => 'Limpar a tela?';

  @override
  String get mcoimg_clearMessage => 'Tudo o que você desenhou será removido.';

  @override
  String get mcoimg_discardTitle => 'Descartar este desenho?';

  @override
  String get mcoimg_discardMessage =>
      'As suas alterações neste desenho serão perdidas.';

  @override
  String get mcoimg_discard => 'Descartar';

  @override
  String get mcoimg_tooManyColors =>
      'Este desenho já usa 64 cores. Escolha uma cor que ele já use.';

  @override
  String get mcoimg_noTransparentColor =>
      'Todas as cores desta paleta estão na imagem, então não sobra nenhuma para marcar a transparência.';

  @override
  String get mcoimg_transparencyDropped =>
      'Esta paleta não tem uma cor sobrando para a transparência, então as partes transparentes agora são brancas.';

  @override
  String get mcoimg_textUnsupported =>
      'Este texto tem caracteres que não podem ser enviados.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Tamanho do texto $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'A caixa chega à borda direita';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Largura da caixa $width';
  }

  @override
  String get mcoimg_alignLeft => 'Esquerda';

  @override
  String get mcoimg_alignCenter => 'Centro';

  @override
  String get mcoimg_alignRight => 'Direita';

  @override
  String get mcoimg_sizePending => 'Medindo o tamanho…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget bytes · cabe';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget bytes · $over a mais';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Tela de desenho, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Mais opções';

  @override
  String get mcoimg_textSheetTitle => 'Texto';

  @override
  String get mcoimg_importTooLarge => 'Essa foto é grande demais para importar';

  @override
  String get mcoimg_importCrop => 'Cortar';

  @override
  String get mcoimg_cropAspectOriginal => 'Original';

  @override
  String get mcoimg_cropAspectSquare => 'Quadrado';

  @override
  String get mcoimg_cropAspectFree => 'Livre';

  @override
  String get mcoimg_cropReset => 'Redefinir corte';

  @override
  String get mcoimg_cropAreaLabel =>
      'Área de corte. Arraste para movê-la, ou arraste um canto para redimensioná-la.';

  @override
  String get mcoimg_importPreview => 'Visualização';

  @override
  String get mcoimg_importOriginal => 'Original';

  @override
  String get mcoimg_importResult => 'Como enviada';

  @override
  String get mcoimg_importQuality => 'Tamanho e cores';

  @override
  String get mcoimg_scaling => 'Escala';

  @override
  String get mcoimg_scalingPixelArt => 'Pixel art';

  @override
  String get mcoimg_scalingPhoto => 'Foto';

  @override
  String get mcoimg_scalingHelp =>
      'Pixel art mantém bordas nítidas e cores exatas. Foto mistura os pixels vizinhos para um sombreado mais suave.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count cores';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count tons de cinza';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count cores, conjunto estendido';
  }

  @override
  String get mcoimg_paletteExact => 'Esta paleta tem todas as cores da imagem.';

  @override
  String get mcoimg_transparency => 'Transparência';

  @override
  String get mcoimg_transparencyHelp =>
      'Os pixels MCOimg são totalmente transparentes ou sólidos. Pixels parcialmente transparentes ficam transparentes ou são misturados a uma cor de fundo.';

  @override
  String get mcoimg_transparencyKeep => 'Manter transparente';

  @override
  String get mcoimg_transparencyFill => 'Preencher o fundo';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Transparente abaixo de $percent% de opacidade';
  }

  @override
  String get mcoimg_backgroundColor => 'Cor de fundo';

  @override
  String get mcoimg_colorWhite => 'Branco';

  @override
  String get mcoimg_colorLightGray => 'Cinza claro';

  @override
  String get mcoimg_colorDarkGray => 'Cinza escuro';

  @override
  String get mcoimg_colorBlack => 'Preto';

  @override
  String get mcoimg_colorRed => 'Vermelho';

  @override
  String get mcoimg_colorGreen => 'Verde';

  @override
  String get mcoimg_colorBlue => 'Azul';

  @override
  String get mcoimg_colorYellow => 'Amarelo';

  @override
  String get mcoimg_bytesLabel => 'Bytes';

  @override
  String get mcoimg_format => 'Formato';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'Atualizando a visualização…';

  @override
  String get mcoimg_tryHarder => 'Procurar mais';

  @override
  String get mcoimg_tryHarderHelp =>
      'Procura por mais tempo uma codificação menor. Isso pode demorar um pouco.';

  @override
  String get mcoimg_tryingHarder => 'Procurando mais…';

  @override
  String get mcoimg_tooBigTitle => 'Grande demais para enviar assim';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Ela passa em $over bytes do limite de um pacote. Você ainda pode abri-la no editor para simplificá-la, ou escolher um tamanho ou uma paleta menor.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Enviar como foto';

  @override
  String get mcoimg_optimizeToFit => 'Otimizar para caber';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'O desenho não cabe em um pacote. Escolha uma versão que caiba. Nada muda até você escolher uma.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Atual';

  @override
  String get mcoimg_fitExactPalette => 'Mesmas cores, paleta menor';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Menos cores: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Menor: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Nenhuma versão menor cabe. Simplifique o desenho ou use menos cores.';

  @override
  String get mcoimg_fitSearching => 'Procurando versões que caibam…';

  @override
  String get mcoimg_useThisVersion => 'Usar esta versão';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes bytes';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name começou uma partida de xadrez com $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name jogou $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name abandonou';
  }

  @override
  String get chess_noticeWatch => 'Assistir';

  @override
  String get appSettings_gameNotices => 'Avisos de jogos nos canais';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Mostra as partidas de xadrez no bate-papo do canal. Você pode ocultá-las em um canal pelo menu dele. Ocultar não interrompe o jogo.';

  @override
  String get channels_gameNotices => 'Avisos de jogos';

  @override
  String get channels_gameNoticesShown => 'Visíveis neste canal';

  @override
  String get channels_gameNoticesHidden => 'Ocultos neste canal';

  @override
  String get channels_gameNoticesDefault => 'Conforme o ajuste do aplicativo';

  @override
  String get chess_moveConfirmTitle => 'Jogar este lance?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Tem certeza de que quer jogar $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Jogar';

  @override
  String get companionCli_title => 'CLI do Companion';

  @override
  String get companionCli_noReply => 'Nenhuma resposta recebida.';

  @override
  String get companionCli_requiresFirmware =>
      'Requer firmware v1.18+ (código de versão 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Executar comandos neste rádio companion';

  @override
  String get settings_contactsAndPrivacy => 'Contatos e privacidade';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Tamanho do texto do chat: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'Você também pode fazer pinça com dois dedos em um chat';

  @override
  String get appSettings_chatTextSizeSample =>
      'Suas mensagens vão ficar assim.';

  @override
  String get appSettings_chatTextSizeReset => 'Voltar ao tamanho padrão';

  @override
  String get chat_messagePrivately => 'Mensagem privada';

  @override
  String chat_senderNotHeard(String name) {
    return 'Nenhum anúncio de $name foi recebido ainda, por isso não dá para enviar mensagem privada.';
  }

  @override
  String get chat_addSenderTitle => 'Adicionar aos contatos?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name não está nos seus contatos. Adicionar para enviar uma mensagem privada?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Qual $name?';
  }

  @override
  String get chat_pickSenderSubtitle => 'Mais de um nó usa este nome';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Contatos cheios ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Escolha um contato para substituir por $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'Os contatos estão cheios e todos são favoritos. Remova um primeiro.';

  @override
  String get chat_leastRecentlyActive => 'inativo há mais tempo';

  @override
  String get chat_replaceContactTitle => 'Substituir contato?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Remover $oldName dos contatos do rádio e adicionar $newName? O histórico do chat com $oldName é mantido.';
  }

  @override
  String get chat_replaceContactConfirm => 'Substituir';

  @override
  String get shareChannel_title => 'Compartilhar canal';

  @override
  String get shareChannel_scanHint =>
      'Escaneie este código para entrar no canal';

  @override
  String get shareChannel_warning =>
      'Qualquer pessoa com este código pode ler e escrever neste canal. Compartilhe só com pessoas de confiança.';

  @override
  String get shareChannel_copyLink => 'Copiar link';

  @override
  String get shareChannel_linkCopied => 'Link do canal copiado';

  @override
  String get shareChannel_shareFailed =>
      'Não foi possível compartilhar o canal';

  @override
  String channelSender_options(String name) {
    return 'Opções para $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Nenhum rádio encontrado';

  @override
  String get scanner_checkRadioOn => 'O rádio está ligado e por perto?';

  @override
  String get scanner_checkNotInUse =>
      'Ele já está conectado a outro celular ou app? Desconecte-o lá primeiro.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'O Bluetooth está ligado e este app tem permissão para usá-lo?';

  @override
  String get scanner_scanFailedTitle => 'A busca não funcionou';

  @override
  String get scanner_scanFailedMessage =>
      'Desligue e ligue o Bluetooth e depois toque em Escanear.';

  @override
  String get scanner_locationOffMessage =>
      'Esta versão do Android precisa da Localização para encontrar dispositivos Bluetooth. Ative a Localização e toque em Escanear.';

  @override
  String get scanner_notAllowedTitle =>
      'Este app não tem permissão para usar o Bluetooth';

  @override
  String get scanner_notAllowedMessage =>
      'Abra as configurações do aparelho, permita o Bluetooth para este app e toque em Escanear de novo.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Abra as configurações do Android, depois Apps, depois este app e Permissões. Permita Dispositivos por perto (no Android 11 ou anterior, permita Localização) e toque em Escanear de novo.';

  @override
  String get login_passwordRejected =>
      'Essa senha não foi aceita. Confira e tente de novo.';

  @override
  String get login_noAnswer =>
      'Sem resposta. Ele pode estar desligado ou fora de alcance, ou a senha pode estar errada: uma senha errada muitas vezes não recebe resposta. Confira a senha ou mude a rota aqui e tente de novo.';

  @override
  String get login_notSent =>
      'Não foi possível enviar o login. Confira se o rádio continua conectado e tente de novo.';

  @override
  String get login_usingSavedPassword => 'Entrando com sua senha salva…';

  @override
  String get snrIndicator_about =>
      'Este ícone mostra quão bem o seu rádio escuta os repetidores próximos. Mais barras significam um sinal mais forte.';

  @override
  String get snrIndicator_noneHeard =>
      'Seu rádio ainda não escutou nenhum repetidor diretamente. Quando escutar, o sinal aparece aqui e você pode tocar nele para ver a lista.';

  @override
  String get contacts_showOnMap => 'Mostrar no mapa';

  @override
  String get contacts_myCode => 'Meu código';

  @override
  String get nav_chats => 'Chats';

  @override
  String get chats_search => 'Pesquisar chats e mensagens';

  @override
  String get chats_filterPeople => 'Pessoas';

  @override
  String get chats_noUnread => 'Nada não lido';

  @override
  String get chats_noPeople => 'Ainda não há mensagens com pessoas';

  @override
  String get chats_noPeopleHint =>
      'Escolha um contato para escrever. Suas conversas aparecem aqui.';

  @override
  String get chats_empty => 'Ainda não há chats';

  @override
  String get chats_emptyHint =>
      'Toque em + para escrever a alguém ou adicionar um canal. Suas conversas aparecem aqui.';

  @override
  String get chats_new => 'Novo chat ou canal';

  @override
  String get chats_messageContact => 'Escrever a um contato';

  @override
  String get chats_noContactsHint =>
      'Primeiro adicione um contato, depois você pode escrever para ele.';

  @override
  String get chats_manageChannels => 'Gerenciar canais';

  @override
  String get chats_pin => 'Fixar no topo';

  @override
  String get chats_unpin => 'Desafixar';

  @override
  String get chats_pinned => 'Fixados';

  @override
  String get chats_markAllReadConfirm =>
      'Marcar todos os chats e canais como lidos? Não dá para desfazer.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Mensagens';

  @override
  String get chats_nothingFound => 'Nada encontrado';

  @override
  String chats_showAll(int count) {
    return 'Mostrar tudo ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'Mostrando as $count mensagens mais recentes. Digite mais para refinar a busca.';
  }

  @override
  String get radioStats_dotHint =>
      'O ponto na barra superior pisca enquanto o rádio transmite ou recebe.';

  @override
  String get pathTrace_notAvailableHint =>
      'Um nó da rota pode estar fora de alcance ou desligado.';

  @override
  String get settingsSearch_hint => 'Pesquisar configurações';

  @override
  String get settingsSearch_noResults => 'Nenhuma configuração encontrada';

  @override
  String get settingsSearch_wordsNodeName =>
      'meu nome, nome de usuário, apelido, renomear, mudar nome';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, frequência, alcance, predefinição, preset';

  @override
  String get settingsSearch_wordsTxPower =>
      'força do sinal, transmissão, alcance, sinal fraco, antena';

  @override
  String get settingsSearch_wordsLocation =>
      'posição, GPS, coordenadas, onde estou, local';

  @override
  String get settingsSearch_wordsShareLocation =>
      'compartilhar localização, ocultar localização, posição, rastreamento, privacidade';

  @override
  String get settingsSearch_wordsTelemetry =>
      'sensores, temperatura, bateria, medições, umidade';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'adicionar pessoas, novos contatos, salvar sozinho, amigos, automático';

  @override
  String get settingsSearch_wordsTheme =>
      'modo escuro, modo noturno, modo claro, aparência, fundo preto';

  @override
  String get settingsSearch_wordsColorTheme =>
      'cores, cor, estilo, fundo, aparência';

  @override
  String get settingsSearch_wordsTextSize =>
      'fonte, texto maior, letras grandes, zoom, aumentar letra';

  @override
  String get settingsSearch_wordsLanguage =>
      'mudar idioma, português, inglês, língua, trocar idioma';

  @override
  String get settingsSearch_wordsNotifications =>
      'alertas, sons, silenciar, mudo, avisos';

  @override
  String get settingsSearch_wordsImages =>
      'imagens, fotos, câmera, foto, figuras';

  @override
  String get settingsSearch_wordsBattery =>
      'porcentagem da bateria, nível de bateria errado, carga, pilha';

  @override
  String get settingsSearch_wordsUnits =>
      'quilômetros, milhas, distância, metros, pés';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'baixar mapa, salvar mapa, sem internet, mapa sem conexão, download';

  @override
  String get settingsSearch_wordsMapType =>
      'satélite, estilo do mapa, tipo de mapa, topográfico, relevo';

  @override
  String get settingsSearch_wordsFilter =>
      'spam, bloquear, ocultar mensagens, lixo, silenciar palavras';

  @override
  String get settingsSearch_wordsTranslation =>
      'traduzir mensagens, língua estrangeira, idioma estrangeiro, tradutor';

  @override
  String get settingsSearch_wordsBackup =>
      'salvar meus dados, transferir, celular novo, importar, exportar';

  @override
  String get settingsSearch_wordsReboot =>
      'reinicialização, resetar, travado, não responde, religar';

  @override
  String get settingsSearch_wordsDelete =>
      'remover, apagar, limpar, deletar, resetar';

  @override
  String get settingsSearch_wordsClock =>
      'relógio, hora errada, data, horário, acertar hora';

  @override
  String get settingsSearch_wordsLogs =>
      'relatar problema, solução de problemas, diagnóstico, erros, registros';

  @override
  String get settingsSearch_wordsAbout =>
      'versão, licenças, ajuda, informações';

  @override
  String get radioStats_noRepeaters => 'Nenhum nos últimos 30 minutos';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pacotes',
      one: '1 pacote',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Repetidores ouvidos';

  @override
  String get repeatersHeard_info =>
      'Repetidores que seu rádio ouviu nos últimos 30 minutos (anúncios, pacotes Flood e respostas a buscas)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Repetidores ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Ordenar: $order';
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
      other: '$countString de $totalString pacotes',
      one: '$countString de 1 pacote',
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
      other: '$first ou mais $count',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Qual deles?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Estes contatos compartilham o ID $id, então o app não consegue saber qual deles seu rádio ouviu';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Identificar repetidores';

  @override
  String get repeatersHeard_identifyDescription =>
      'Pede aos repetidores ao alcance que se identifiquem, para listar os silenciosos e nomear os IDs compartilhados';

  @override
  String get repeatersHeard_identifySend => 'Enviar solicitação';

  @override
  String get repeatersHeard_identifySent =>
      'Solicitação enviada. As respostas podem levar alguns segundos para chegar.';

  @override
  String get repeatersHeard_sortPackets => 'Pacotes';

  @override
  String get repeatersHeard_sortLastHeard => 'Mais recente';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Pacotes ouvidos';

  @override
  String packetsHeard_description(int count) {
    return 'Mais recentes primeiro. O app guarda os últimos $count';
  }

  @override
  String get packetsHeard_empty =>
      'Os pacotes que seu rádio ouvir aparecem aqui';

  @override
  String get packetsHeard_noMatches => 'Nenhum pacote corresponde ao filtro';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novos',
      one: '1 novo',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar $count pacotes novos',
      one: 'Mostrar 1 pacote novo',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Pacotes';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Pacotes ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Pacotes ($shown de $total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return 'em $minutes min';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return 'em $duration';
  }

  @override
  String get packetsHeard_duplicates => 'Duplicatas';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$percent% de $totalString';
  }

  @override
  String get packetsHeard_duplicatesHint =>
      'Mostrar só pacotes ouvidos mais de uma vez';

  @override
  String get packetsHeard_averageHops => 'Média saltos';

  @override
  String packetsHeard_maxHops(int count) {
    return 'máx. $count';
  }

  @override
  String get packetsHeard_perMinute => 'Por minuto';

  @override
  String get packetsHeard_average => 'média';

  @override
  String get packetsHeard_types => 'Tipos';

  @override
  String get packetsHeard_tapToFilter => 'Toque para filtrar';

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
  String get packetsHeard_clearFilter => 'Limpar filtro';

  @override
  String get packetsHeard_typeAdvert => 'Anúncio';

  @override
  String get packetsHeard_typeChannelMessage => 'Mensagem de canal';

  @override
  String get packetsHeard_typeChannelData => 'Dados de canal';

  @override
  String get packetsHeard_typeDirectMessage => 'Mensagem direta';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Caminho';

  @override
  String get packetsHeard_typeTrace => 'Rastreio';

  @override
  String get packetsHeard_typeRequest => 'Solicitação';

  @override
  String get packetsHeard_typeResponse => 'Resposta';

  @override
  String get packetsHeard_typeAnonRequest => 'Solicitação anônima';

  @override
  String get packetsHeard_typeControl => 'Controle';

  @override
  String get packetsHeard_typeMultipart => 'Multiparte';

  @override
  String get packetsHeard_typeRaw => 'Bruto';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Tipo $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Ilegível';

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
    return 'Ouvido $number de $total';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return 'Duplicata $number';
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
    return 'mais $count';
  }

  @override
  String get packetsHeard_markYours => 'Seu';

  @override
  String get packetsHeard_markYourScan => 'Sua busca';

  @override
  String get packetsHeard_markNew => 'Novo';

  @override
  String get packetsHeard_markBadSignature => 'Assinatura inválida';

  @override
  String get packetsHeard_otherChannel => 'Outro canal';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Canal $hash';
  }

  @override
  String get packetsHeard_encrypted => 'criptografado';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Imagem de $sender · parte $part de $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Imagem de $sender · parte de reparo';
  }

  @override
  String get packetsHeard_picture => 'Imagem';

  @override
  String packetsHeard_dataType(String type) {
    return 'Tipo de dados $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Confirma sua mensagem';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'partes',
      one: 'parte',
    );
    return 'mais $count $_temp0';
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
  String get packetsHeard_traceDone => 'concluído';

  @override
  String get packetsHeard_discoverRequest => 'Solicitação de descoberta';

  @override
  String get packetsHeard_discoverAnswer => 'Resposta de descoberta';

  @override
  String packetsHeard_tag(String tag) {
    return 'tag $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'ouviu você com $snr';
  }

  @override
  String get packetsHeard_time => 'Hora';

  @override
  String get packetsHeard_path => 'Caminho';

  @override
  String get packetsHeard_pathZeroHop => 'Ouvido direto do remetente';

  @override
  String get packetsHeard_route => 'Rota';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam $count saltos',
      one: 'falta 1 salto',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'região $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Região desconhecida';

  @override
  String get packetsHeard_regionNowhere => 'Não repassado';

  @override
  String get packetsHeard_allRegions => 'todas as regiões';

  @override
  String get packetsHeard_signal => 'Sinal';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Primeira recepção';

  @override
  String get packetsHeard_sentAt => 'Hora de envio';

  @override
  String get packetsHeard_compression => 'Compressão';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Chave';

  @override
  String get packetsHeard_name => 'Nome';

  @override
  String get packetsHeard_location => 'Localização';

  @override
  String get packetsHeard_locationNotShared => 'Não compartilhada';

  @override
  String get packetsHeard_signedAt => 'Assinado em';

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
    return 'cerca de $ms ms no ar';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'cerca de $seconds s no ar';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Cabeçalho',
      'transportCodes': 'Códigos de transporte',
      'pathLength': 'Comprimento do caminho',
      'path': 'Caminho',
      'snrs': 'SNRs',
      'destination': 'Destino',
      'source': 'Origem',
      'senderKey': 'Chave do remetente',
      'mac': 'MAC',
      'encrypted': 'Criptografado',
      'channelHash': 'Hash do canal',
      'publicKey': 'Chave pública',
      'timestamp': 'Data/hora',
      'signature': 'Assinatura',
      'flags': 'Flags',
      'location': 'Localização',
      'features': 'Recursos',
      'name': 'Nome',
      'ackCode': 'Código ACK',
      'multipart': 'Partes',
      'tag': 'Tag',
      'authCode': 'Código de autenticação',
      'traceFlags': 'Flags',
      'traceRoute': 'Rota',
      'controlType': 'Subtipo',
      'typeFilter': 'Filtro de tipo',
      'since': 'Desde',
      'snr': 'SNR',
      'key': 'Chave',
      'other': 'Dados',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Flood de transporte',
      'flood': 'Flood',
      'direct': 'Direto',
      'other': 'Direto de transporte',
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
      other: 'IDs de $width bytes',
      one: 'IDs de 1 byte',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_decrypted => 'descriptografado';

  @override
  String get packetsHeard_signatureValid => 'Corresponde à chave';

  @override
  String get packetsHeard_sinceAny => 'Qualquer momento';

  @override
  String get packetsHeard_copyAll => 'Copiar tudo';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Copiar $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return 'Copiado: $name';
  }

  @override
  String get packetsHeard_bytesCopied => 'Bytes do pacote copiados';

  @override
  String get packetsHeard_openContact => 'Abrir contato';

  @override
  String get packetsHeard_viewPath => 'Ver caminho';

  @override
  String get radioStats_sectionRepeaters => 'Repetidores vistos';

  @override
  String get radioStats_settingsSummary =>
      'Sinal, pacotes, repetidores e tempo de transmissão';

  @override
  String get radioStats_noReply =>
      'O rádio ainda não respondeu. As estatísticas de rádio exigem o firmware companion v1.11 ou mais recente';

  @override
  String radioStats_signalDescription(String span) {
    return 'Nível de ruído e pacotes que seu rádio ouviu, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Nível de ruído e RSSI dos pacotes, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Nível de ruído de $min a $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'RSSI dos pacotes de $min a $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Nível de ruído';

  @override
  String get radioStats_legendPackets => 'RSSI dos pacotes';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get radioStats_axisNow => 'agora';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'pacotes por minuto';

  @override
  String get radioStats_axisSecondsPerMinute => 'segundos no ar por minuto';

  @override
  String get radioStats_sectionPackets => 'Pacotes recentes';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Pacotes que seu rádio ouviu, $span';
  }

  @override
  String get radioStats_lastPacket => 'Último pacote';

  @override
  String radioStats_secondsAgo(int seconds) {
    return 'há ${seconds}s';
  }

  @override
  String get radioStats_heard => 'Ouvidos';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes min';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Pacotes ouvidos por minuto, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Máximo em um minuto: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Nenhum nos últimos $minutes min';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Repetidores que seu rádio ouviu, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString mais';
  }

  @override
  String get radioStats_timeOnAir => 'Tempo no ar';

  @override
  String radioStats_averageOver(int minutes) {
    return 'média em $minutes min';
  }

  @override
  String get radioStats_averageSinceStart => 'média, desde o início';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Tempo que seu rádio passou enviando e recebendo, $span';
  }

  @override
  String get radioStats_sectionSinceStart =>
      'Tempo de transmissão desde o início';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Totais desde que seu rádio iniciou, há $duration';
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
      'Os dados são mais detalhados com esta janela aberta (lidos a cada 1s em vez de 30s em segundo plano)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Segundos no ar por minuto, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Transmissão $tx s, recepção $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'nível de ruído ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets pacotes',
      one: '1 pacote',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Solicitações';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}s';
  }

  @override
  String get telemetry_shorterInterval => 'Intervalo menor';

  @override
  String get telemetry_longerInterval => 'Intervalo maior';

  @override
  String get telemetry_fewerRequests => 'Menos solicitações';

  @override
  String get telemetry_moreRequests => 'Mais solicitações';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Insira um número de $min a $max';
  }

  @override
  String get telemetry_start => 'Iniciar';

  @override
  String get telemetry_stop => 'Parar';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Solicitação $current de $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Próxima em ${seconds}s';
  }

  @override
  String get telemetry_autoWaiting => 'Aguardando…';

  @override
  String get telemetry_autoNoReply => 'Sem resposta à última solicitação';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitações',
      one: '1 solicitação',
    );
    return 'A cada ${seconds}s, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Atualizado $time';
  }

  @override
  String get telemetry_history => 'Histórico';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respostas desde $time',
      one: '1 resposta desde $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'Os gráficos começam na segunda resposta';

  @override
  String get telemetry_moreRepliesHint =>
      'Os gráficos começam na segunda resposta. Inicie a atualização automática, ou atualize, para coletar mais.';

  @override
  String get telemetry_noReplyTitle => 'Sem resposta';

  @override
  String get telemetry_rememberReplies => 'Lembrar respostas';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Últimas $count respostas, com GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Nada salvo ainda';

  @override
  String telemetry_savedSince(int count, String date) {
    return 'Salvas: $count, desde $date';
  }

  @override
  String get telemetry_clearSaved => 'Limpar respostas salvas';

  @override
  String get telemetry_clearSavedTitle => 'Limpar respostas salvas?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Isto exclui $count respostas salvas deste nó.',
      one: 'Isto exclui 1 resposta salva deste nó.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle => 'Parar de lembrar respostas?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Desativar isto exclui $count respostas salvas deste nó.',
      one: 'Desativar isto exclui 1 resposta salva deste nó.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Desativar';

  @override
  String get telemetry_rangeVisit => 'Esta visita';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Todas';

  @override
  String get telemetry_table => 'Tabela';

  @override
  String get telemetry_charts => 'Gráficos';

  @override
  String get telemetry_joinDots => 'Ligar os pontos';

  @override
  String telemetry_min(String value) {
    return 'Mín. $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Méd. $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Máx. $value';
  }

  @override
  String get telemetry_visitsNote =>
      'Uma linha tracejada marca uma nova visita.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posições',
      one: '1 posição',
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
    return '$label: $count respostas, de $min a $max, mais recente $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Histórico de telemetria';
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class AppLocalizationsPtPt extends AppLocalizationsPt {
  AppLocalizationsPtPt() : super('pt_PT');

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => 'Contactos';

  @override
  String get nav_channels => 'Canais';

  @override
  String get nav_map => 'Mapa';

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_ok => 'OK';

  @override
  String get common_connect => 'Ligar';

  @override
  String get common_unknownDevice => 'Dispositivo desconhecido';

  @override
  String get common_save => 'Guardar';

  @override
  String get common_delete => 'Eliminar';

  @override
  String get common_deleteAll => 'Eliminar tudo';

  @override
  String get common_close => 'Fechar';

  @override
  String get common_done => 'Concluído';

  @override
  String get common_edit => 'Editar';

  @override
  String get common_add => 'Adicionar';

  @override
  String get common_settings => 'Definições';

  @override
  String get common_disconnect => 'Desligar';

  @override
  String get common_connected => 'Ligado';

  @override
  String get common_disconnected => 'Desligado';

  @override
  String get common_create => 'Criar';

  @override
  String get common_continue => 'Continuar';

  @override
  String get common_share => 'Partilhar';

  @override
  String get common_copy => 'Copiar';

  @override
  String get common_retry => 'Repetir';

  @override
  String get common_hide => 'Esconder';

  @override
  String get common_remove => 'Remover';

  @override
  String get common_undo => 'Anular';

  @override
  String get messageStatus_sent => 'Enviada';

  @override
  String get messageStatus_delivered =>
      'Entregue. O contacto confirmou a receção.';

  @override
  String get messageStatus_pending => 'A enviar';

  @override
  String get messageStatus_failed => 'Falha no envio';

  @override
  String get messageStatus_repeated => 'Repetição ouvida';

  @override
  String get messageStatus_failedChannel =>
      'O seu rádio não conseguiu enviar esta mensagem.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Ainda não foi ouvida através de repetidores suficientes. Reenviada $resends de $maxResends vezes.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Enviada, mas só ouvida de volta através de $hops de $required repetidores. Pode ter chegado mais longe do que o seu rádio consegue ouvir.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Enviada. Os canais não confirmam a entrega, por isso isto só significa que o seu rádio a enviou.';

  @override
  String get messageStatus_sentDirect =>
      'Enviada. A aguardar confirmação do contacto.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: 'uma vez',
    );
    return 'Repetição ouvida $_temp0. Os repetidores próximos retransmitiram-na.';
  }

  @override
  String get urlImage_enable => 'Ativar imagens de URL';

  @override
  String get urlImage_possible =>
      'Possível imagem de URL; ative-a nas Definições.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Desativado nas definições da app';

  @override
  String get common_reboot => 'Reiniciar';

  @override
  String get common_loading => 'A carregar...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Atualização automática';

  @override
  String get common_interval => 'Intervalo';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'Endereço';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Porta';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'O endereço é obrigatório.';

  @override
  String get tcpErrorPortInvalid => 'A porta tem de estar entre 1 e 65535.';

  @override
  String get tcpErrorUnsupported =>
      'O transporte TCP não é suportado nesta plataforma.';

  @override
  String get tcpErrorTimedOut => 'A ligação TCP excedeu o tempo limite.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Falha na ligação TCP: $error';
  }

  @override
  String get usbScreenSubtitle =>
      'Escolha um dispositivo série detetado e ligue-se diretamente ao seu nó MeshCore.';

  @override
  String get usbScreenStatus => 'Selecione um dispositivo USB';

  @override
  String get usbScreenNote =>
      'O USB série está ativo em dispositivos Android compatíveis e em plataformas de computador.';

  @override
  String get usbScreenEmptyState =>
      'Nenhum dispositivo USB encontrado. Ligue um e atualize.';

  @override
  String get usbScreenEmptyStateAuto =>
      'Nenhum dispositivo USB encontrado. Ligue um e aparece aqui.';

  @override
  String get usbErrorPermissionDenied => 'A permissão USB foi recusada.';

  @override
  String get usbErrorDeviceMissing =>
      'O dispositivo USB selecionado já não está disponível.';

  @override
  String get usbErrorInvalidPort => 'Selecione um dispositivo USB válido.';

  @override
  String get usbErrorBusy => 'Já existe outro pedido de ligação USB em curso.';

  @override
  String get usbErrorNotConnected => 'Nenhum dispositivo USB está ligado.';

  @override
  String get usbErrorOpenFailed =>
      'Falha ao abrir o dispositivo USB selecionado.';

  @override
  String get usbErrorConnectFailed =>
      'Falha ao ligar ao dispositivo USB selecionado.';

  @override
  String get usbErrorUnsupported =>
      'O USB série não é suportado nesta plataforma.';

  @override
  String get usbErrorAlreadyActive => 'Já existe uma ligação USB ativa.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Nenhum dispositivo USB foi selecionado.';

  @override
  String get usbErrorPortClosed => 'A ligação USB não está aberta.';

  @override
  String get usbErrorConnectTimedOut =>
      'A ligação excedeu o tempo limite. Confirme que o dispositivo tem firmware USB Companion.';

  @override
  String get usbFallbackDeviceName => 'Dispositivo Web Serial';

  @override
  String get usbStatus_searching => 'A procurar dispositivos USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Falha na ligação USB: $error';
  }

  @override
  String get scanner_scanning => 'A procurar dispositivos...';

  @override
  String get scanner_connecting => 'A ligar...';

  @override
  String get scanner_disconnecting => 'A desligar...';

  @override
  String get scanner_notConnected => 'Não ligado';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Ligado a $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'A procurar dispositivos MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Toque em Procurar para encontrar dispositivos MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Falha na ligação: $error';
  }

  @override
  String get scanner_stop => 'Parar';

  @override
  String get scanner_scan => 'Procurar';

  @override
  String get scanner_bluetoothOff => 'O Bluetooth está desligado';

  @override
  String get scanner_bluetoothOffMessage =>
      'Ative o Bluetooth para procurar dispositivos';

  @override
  String get scanner_browserCannotConnect =>
      'Este browser não consegue ligar-se a um rádio';

  @override
  String get scanner_browserCannotConnectMessage =>
      'Abra esta página por HTTPS no Chrome ou no Edge num computador, ou no Chrome no Android. Ou utilize a app MeshCore Open.';

  @override
  String get scanner_enableBluetooth => 'Ativar Bluetooth';

  @override
  String get scanner_getNodeTitle => 'Precisa de um novo nó?';

  @override
  String get scanner_getNodeBody =>
      'Tamanho de carteira, corre MeshCore, GPS dual-band, à prova de água, bateria para 5 dias.';

  @override
  String get scanner_getNodeAction => 'Obtenha um aqui';

  @override
  String get scanner_getNodeDisclosure =>
      'Ligação de afiliado: cada compra apoia o MeshCore Open.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'O Bluetooth não está disponível neste browser nem neste dispositivo. Ligue por USB.';

  @override
  String get scanner_webNoAnswer =>
      'Sem resposta do rádio. Verifique se está ligado, ao alcance e sem ligação a outro dispositivo. Se já foi emparelhado com este dispositivo, remova-o das definições de Bluetooth do sistema e tente novamente.';

  @override
  String get scanner_webPairingFailed =>
      'O emparelhamento não terminou. Tente novamente e introduza o PIN do rádio quando o sistema o pedir.';

  @override
  String get scanner_webPickAgain =>
      'O browser já não encontra o rádio. Toque em Procurar e selecione-o novamente.';

  @override
  String get device_quickSwitch => 'Troca rápida';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Definições';

  @override
  String get settings_deviceInfo => 'Info do dispositivo';

  @override
  String get settings_appSettings => 'Definições da app';

  @override
  String get settings_appSettingsSubtitle =>
      'Notificações, mensagens e preferências do mapa';

  @override
  String get settings_exportData => 'Exportar dados';

  @override
  String get settings_exportSubtitle =>
      'Marcadores e localizações de contactos';

  @override
  String get backupRestore_title => 'Cópia e restauro';

  @override
  String get backupRestore_backupSubtitle =>
      'Guardar dados da app e definições do rádio num ficheiro';

  @override
  String get backupRestore_restoreTitle => 'Restaurar cópia';

  @override
  String get backupRestore_restoreSubtitle =>
      'Carregar dados da app e definições do rádio de um ficheiro';

  @override
  String get backupRestore_backupWarning =>
      'As cópias podem incluir a chave privada do rádio, chaves dos canais, histórico de mensagens, palavras-passe guardadas e chaves API. Guarde o ficheiro num local seguro.';

  @override
  String get backupRestore_passwordOptional =>
      'Opcional: uma palavra-passe encripta o ficheiro. Sem palavra-passe, o ficheiro é guardado sem encriptação.';

  @override
  String get backupRestore_importUnavailable =>
      'Verifique a palavra-passe ou escolha um ficheiro de cópia compatível.';

  @override
  String get backupRestore_unsupportedFile =>
      'O ficheiro não é um backup compatível.';

  @override
  String get backupRestore_restoreInfo =>
      'Os itens restaurados substituem o que está na app e no rádio. A maioria dos itens precisam de um rádio ligado.';

  @override
  String get backupRestore_fileHeader => 'Ficheiro de backup';

  @override
  String get backupRestore_chooseFile => 'Escolher ficheiro';

  @override
  String get backupRestore_chooseFileHint => 'Toque para abrir um backup';

  @override
  String get backupRestore_deviceName => 'Nome do dispositivo';

  @override
  String get backupRestore_privateKey => 'Chave privada (sensível)';

  @override
  String get backupRestore_publicKey => 'Chave pública';

  @override
  String get backupRestore_radioSettings => 'Definições de rádio';

  @override
  String get backupRestore_regions => 'Regiões';

  @override
  String get backupRestore_location => 'Localização';

  @override
  String get backupRestore_contactSettings => 'Definições de contactos';

  @override
  String get backupRestore_privacySettings => 'Definições de privacidade';

  @override
  String get backupRestore_contactsData => 'Contactos';

  @override
  String get backupRestore_perContactSettings =>
      'Opções individuais de contactos';

  @override
  String get backupRestore_contactGroups => 'Grupos de contactos';

  @override
  String get backupRestore_contactHistory => 'Histórico de contactos';

  @override
  String get backupRestore_channelsData => 'Canais';

  @override
  String get backupRestore_channelFilters =>
      'Definições do filtro de mensagens';

  @override
  String get backupRestore_channelSettings => 'Definições de canais';

  @override
  String get backupRestore_communities => 'Comunidades';

  @override
  String get backupRestore_channelHistory => 'Histórico de canais';

  @override
  String get backupRestore_appSettings => 'Definições da app';

  @override
  String get backupRestore_ipfsKey => 'Chave API IPFS (sensível)';

  @override
  String get backupRestore_stadiaMapKey => 'Chave API Stadia Maps (sensível)';

  @override
  String get backupRestore_contacts => 'Contactos';

  @override
  String get backupRestore_discoveredContacts => 'Contactos descobertos';

  @override
  String get backupRestore_bookmarks => 'Marcadores';

  @override
  String get backupRestore_messages => 'Mensagens';

  @override
  String get backupRestore_itemsHeader => 'Itens';

  @override
  String get backupRestore_selectAll => 'Selecionar todos';

  @override
  String get backupRestore_channels => 'Canais';

  @override
  String get backupRestore_backup => 'Criar cópia';

  @override
  String get backupRestore_restore => 'Restaurar selecionados';

  @override
  String get backupRestore_backupComplete => 'Ficheiro de cópia criado.';

  @override
  String get backupRestore_restoreComplete =>
      'Restauro concluído. Volte a ligar se restaurou a identidade do rádio.';

  @override
  String get backupRestore_missingModelsTitle => 'Modelos não transferidos';

  @override
  String get backupRestore_missingModelsMessage =>
      'As definições restauradas selecionam modelos que não estão disponíveis neste dispositivo. Transferi-los agora?';

  @override
  String get backupRestore_downloadModels => 'Transferir modelos';

  @override
  String get backupRestore_downloading => 'A transferir…';

  @override
  String get backupRestore_cancelDownload => 'Cancelar transferência';

  @override
  String backupRestore_failed(String error) {
    return 'Falha na operação de cópia: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'O ficheiro de cópia excede o limite de 100 MB.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      'Substituir a identidade do rádio?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Isto substitui a chave privada do rádio ligado e altera a sua identidade. Continue apenas se for essa a intenção.';

  @override
  String get backupRestore_confirmRestoreTitle =>
      'Restaurar os itens selecionados?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      'Os itens selecionados substituem os atuais na app e no rádio. Esta ação não pode ser anulada.';

  @override
  String get settings_nodeSettings => 'Definições do nó';

  @override
  String get settings_nodeName => 'Nome do nó';

  @override
  String get settings_nodeNameNotSet => 'Não definido';

  @override
  String get settings_nodeNameHint => 'Introduza o nome do nó';

  @override
  String get nodeName_info =>
      'Cada byte do seu nome é menos um para as mensagens de canal. Os carateres especiais e os emojis podem ocupar mais do que um byte.';

  @override
  String get nodeName_messageLength => 'Tamanho da mensagem';

  @override
  String get nodeName_channelMessages => 'Mensagens de canal';

  @override
  String get nodeName_channelMessagesSubtitle => 'Reduzido pelo seu nome';

  @override
  String get nodeName_directMessages => 'Mensagens diretas';

  @override
  String get nodeName_directMessagesSubtitle => 'Não afetado pelo seu nome';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes disponíveis',
      one: '1 byte disponível',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes acima do limite',
      one: '1 byte acima do limite',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => 'Nome atualizado';

  @override
  String get settings_radioSettings => 'Definições de rádio';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frequência, potência, spreading factor';

  @override
  String get settings_unsavedChangesMessage =>
      'Tem alterações que não foram guardadas no rádio.';

  @override
  String get settings_radioSettingsUpdated => 'Definições de rádio atualizadas';

  @override
  String get settings_radioSettingsNotApplied =>
      'O rádio não aplicou estas definições';

  @override
  String get settings_pathHashModeNotApplied =>
      'As definições de rádio foram aplicadas, mas o rádio não confirmou o novo tamanho do hash do caminho';

  @override
  String get settings_regionSettings => 'Regiões';

  @override
  String get settings_regionSettingsSubtitle =>
      'Limitar os floods de canais a uma área';

  @override
  String get settings_regionEmptyExplanation =>
      'As regiões limitam as mensagens flood a repetidores de uma área. Obtenha-as de repetidores próximos ou adicione uma pelo nome.';

  @override
  String get settings_regionFetchFromRepeaters => 'Obter de repetidores';

  @override
  String get settings_regionDefault => 'Região predefinida';

  @override
  String get settings_regionDefaultSubtitle =>
      'Usada por canais sem região própria';

  @override
  String get settings_regionDefaultNone => 'Nenhuma';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Predefinição do rádio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Sem região (unscoped)';

  @override
  String get settings_regionRadioDefault => 'Região predefinida do rádio';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Guardada no rádio. Os floods enviados sem região usam-na, a partir desta app e de qualquer outra app ligada ao rádio.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Região predefinida do rádio atualizada';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Não foi possível atualizar a região predefinida do rádio';

  @override
  String get settings_regionManagement_screenTitle => 'Gestão de regiões';

  @override
  String get settings_regionNameHint => 'Introduza o nome da região';

  @override
  String get settings_regionAddRegion => 'Adicionar região';

  @override
  String get settings_regionFetchRegions => 'Obter regiões de repetidores';

  @override
  String get settings_regionFetchRegionsFail => 'Nenhuma região encontrada';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Esta região já foi adicionada';

  @override
  String get settings_regionName => 'Nome da região';

  @override
  String get settings_regionDeleted => 'Região eliminada';

  @override
  String get settings_deleteRegion => 'Eliminar região';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Remover \"$region\" da lista de regiões?';
  }

  @override
  String get settings_location => 'Localização';

  @override
  String get settings_locationSubtitle => 'Coordenadas GPS';

  @override
  String get location_coordinates => 'Coordenadas';

  @override
  String get location_coordinatesDescription =>
      'A posição do seu nó. É mostrada no mapa, usada quando partilha a sua localização e enviada nos anúncios quando a opção Localização no anúncio está ativa (Definições de privacidade).';

  @override
  String get location_pickOnMap => 'Escolher no mapa';

  @override
  String get locationPicker_hint =>
      'Arraste o mapa ou toque para colocar o marcador.';

  @override
  String get locationPicker_useLocation => 'Usar esta localização';

  @override
  String get settings_locationUpdated =>
      'Localização e definições de GPS atualizadas';

  @override
  String get settings_locationBothRequired =>
      'Introduza a latitude e a longitude.';

  @override
  String get settings_locationInvalid => 'Latitude ou longitude inválida.';

  @override
  String get settings_locationGPSEnable => 'Ativar GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Mantém a localização atualizada a partir do GPS do rádio.';

  @override
  String get settings_locationIntervalSec =>
      'Intervalo de atualização (segundos)';

  @override
  String get settings_locationIntervalHelper => '60 a 86399 segundos';

  @override
  String get settings_locationIntervalInvalid =>
      'O intervalo tem de ser de pelo menos 60 segundos e inferior a 86400 segundos.';

  @override
  String get settings_latitude => 'Latitude';

  @override
  String get settings_longitude => 'Longitude';

  @override
  String get settings_contactSettings => 'Definições de contactos';

  @override
  String get settings_contactSettingsSubtitle =>
      'Definições de como os contactos são adicionados';

  @override
  String get settings_privacyMode => 'Modo de privacidade';

  @override
  String get settings_privacyModeSubtitle =>
      'Esconder nome/localização nos anúncios';

  @override
  String get settings_privacyModeToggle =>
      'Alterne o modo de privacidade para esconder o seu nome e localização nos anúncios.';

  @override
  String get settings_privacyModeEnabled => 'Modo de privacidade ativado';

  @override
  String get settings_privacyModeDisabled => 'Modo de privacidade desativado';

  @override
  String get settings_privacy => 'Definições de privacidade';

  @override
  String get settings_privacySubtitle =>
      'Controle que informações são partilhadas';

  @override
  String get settings_privacySettingsDescription =>
      'Escolha que informações o seu dispositivo partilha com outros.';

  @override
  String get settings_denyAll => 'Recusar todos';

  @override
  String get settings_allowByContact => 'Só contactos permitidos';

  @override
  String get settings_allowAll => 'Permitir todos';

  @override
  String get settings_telemetryBaseMode => 'Quem pode pedir bateria e estado';

  @override
  String get settings_telemetryLocationMode =>
      'Quem pode pedir a minha localização';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Quem pode pedir dados de sensores';

  @override
  String get settings_telemetryPerContactHint =>
      'Para permitir um contacto específico, abra a conversa e escolha Definições do contacto no menu.';

  @override
  String get settings_advertLocation => 'Localização no anúncio';

  @override
  String get settings_advertLocationSubtitle =>
      'Incluir localização no anúncio.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Anúncio Zero Hop automático ao atualizar GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Definição da app: quando a sua posição GPS muda, anuncia automaticamente a nova localização apenas a nós próximos (requer Localização no anúncio).';

  @override
  String get settings_multiAck => 'ACKs múltiplos';

  @override
  String get settings_multiAckSubtitle =>
      'Envia 2 confirmações (ACKs) em vez de 1 quando a confirmação volta por um caminho direto. Mais fiável, mas usa mais airtime.';

  @override
  String get settings_telemetryModeUpdated => 'Modo de telemetria atualizado';

  @override
  String get settings_actions => 'Ações';

  @override
  String get settings_deleteAllPaths => 'Eliminar todos os caminhos';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Limpar o histórico de caminhos da app para todos os contactos';

  @override
  String get settings_allPathsDeleted => 'Caminhos eliminados';

  @override
  String get settings_deleteAllTelemetry =>
      'Eliminar todo o histórico de telemetria';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'Eliminar as respostas de telemetria guardadas de todos os nós';

  @override
  String get settings_allTelemetryDeleted =>
      'Histórico de telemetria eliminado';

  @override
  String get settings_deleteAllContacts => 'Eliminar todos os contactos';

  @override
  String get settings_deleteAllContactsSubtitle =>
      'Remover todos os contactos guardados no rádio';

  @override
  String get settings_deleteAllContactsConfirm =>
      'Todos os contactos serão removidos do rádio, o histórico de conversa e a telemetria serão eliminados e isto não pode ser anulado.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return 'A remover $done de $total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos removidos',
      one: '1 contacto removido',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => 'Contactos atualizados';

  @override
  String get settings_rebootSent =>
      'Reinício enviado. O rádio vai desligar-se.';

  @override
  String get settings_sendAdvertisement => 'Enviar anúncio';

  @override
  String get settings_sendAdvertisementSubtitle => 'Difundir presença agora';

  @override
  String get settings_advertisementSent => 'Anúncio enviado';

  @override
  String get settings_syncTime => 'Sincronizar hora';

  @override
  String get settings_syncTimeSubtitle =>
      'Acertar o relógio do dispositivo pela hora do telemóvel';

  @override
  String get settings_timeSent => 'Hora enviada para o rádio';

  @override
  String get settings_radioNoReply => 'Sem resposta do rádio';

  @override
  String get settings_refreshContacts => 'Atualizar contactos';

  @override
  String get settings_refreshContactsSubtitle =>
      'Recarregar a lista de contactos do dispositivo';

  @override
  String get settings_rebootDevice => 'Reiniciar dispositivo';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Reiniciar o dispositivo MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Tem a certeza de que quer reiniciar o dispositivo? Será desligado.';

  @override
  String get settings_debug => 'Depuração';

  @override
  String get settings_companionDebugLog => 'Registo de depuração do Companion';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Comandos BLE/TCP/USB, respostas e dados brutos';

  @override
  String get settings_appDebugLog => 'Registo de depuração da app';

  @override
  String get settings_appDebugLogSubtitle =>
      'Mensagens de depuração da aplicação';

  @override
  String get settings_about => 'Acerca de';

  @override
  String get settings_aboutTheApp => 'Acerca da app';

  @override
  String settings_aboutLegalese(String year) {
    return '$year MeshCore Open Source Project';
  }

  @override
  String get settings_aboutDescription =>
      'Um cliente Flutter de código aberto para dispositivos de rede mesh LoRa MeshCore.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Dados de elevação LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'Projeto';

  @override
  String get about_sourceCode => 'Código-fonte';

  @override
  String get about_license => 'Licença';

  @override
  String get about_openSourceLicenses => 'Licenças de código aberto';

  @override
  String get about_credits => 'Créditos';

  @override
  String get about_contributors => 'Contribuidores';

  @override
  String get settings_infoName => 'Nome';

  @override
  String get settings_infoStatus => 'Estado';

  @override
  String get settings_infoBattery => 'Bateria';

  @override
  String get settings_infoPublicKey => 'Chave pública';

  @override
  String get settings_publicKeyCopied => 'Chave pública copiada';

  @override
  String get settings_infoFirmware => 'Firmware';

  @override
  String get settings_presets => 'Predefinições';

  @override
  String get settings_radioParameters => 'Parâmetros';

  @override
  String get settings_presetCustom => 'Personalizado';

  @override
  String get settings_frequency => 'Frequência (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0 MHz';

  @override
  String get settings_frequencyInvalid => 'Frequência inválida (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Largura de banda';

  @override
  String get settings_spreadingFactor => 'Spreading Factor';

  @override
  String get settings_codingRate => 'Coding Rate';

  @override
  String get settings_txPower => 'Potência TX (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min a $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Potência TX inválida';

  @override
  String get settings_clientRepeat => 'Modo de repetição off-grid';

  @override
  String get settings_clientRepeatDescription =>
      'Permite que este dispositivo repita pacotes. Destina-se a locais sem cobertura de repetidores.\n\nEste modo usa um conjunto restrito de frequências. Ao ATIVÁ-LO, é provável que perca a ligação ao resto da mesh. Todos os nós com que comunica têm de usar a mesma frequência, largura de banda e spreading factor (SF). Só o coding rate (CR) pode ser diferente.';

  @override
  String get settings_clientRepeatSwitch => 'Modo de repetição';

  @override
  String get settings_clientRepeatNote =>
      'Nota: Ao DESATIVÁ-LO, é reposta a frequência anterior. Se depois não conseguir ligar-se à mesh, verifique as predefinições/parâmetros.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frequência definida para $freq MHz para repetição off-grid';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'A repetição off-grid requer a frequência 433, 869.495 ou 918 MHz';

  @override
  String settings_error(String message) {
    return 'Erro: $message';
  }

  @override
  String get appSettings_title => 'Definições da app';

  @override
  String get appSettings_appearance => 'Aparência';

  @override
  String get appSettings_theme => 'Tema';

  @override
  String get appSettings_themeSystem => 'Predefinição do sistema';

  @override
  String get appSettings_themeLight => 'Claro';

  @override
  String get appSettings_themeDark => 'Escuro';

  @override
  String get appSettings_colorTheme => 'Tema de cores';

  @override
  String get appSettings_holidayAnimations => 'Animações de mensagens festivas';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Morcegos, um peru, o Pai Natal ou fogo de artifício quando alguém envia uma saudação festiva';

  @override
  String get themes_title => 'Temas';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Cores padrão, segue a definição Claro / Escuro';

  @override
  String get themes_builtIn => 'Incluídos';

  @override
  String get themes_holidays => 'Festividades';

  @override
  String get themes_holidayAutoSwitch => 'Mudar automaticamente';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Usa o tema de cada festividade desde 17 dias antes até ao próprio dia';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'O tema $holiday está ativo automaticamente. O seu tema volta depois da festividade.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Automático';

  @override
  String get themes_myThemes => 'Os meus temas';

  @override
  String get themes_myThemesEmpty =>
      'Crie o seu tema escolhendo um fundo e uma cor de destaque.';

  @override
  String get themes_create => 'Criar tema';

  @override
  String get themes_import => 'Importar tema';

  @override
  String get themes_importHint => 'Cole um código de tema';

  @override
  String get themes_importInvalid => 'Esse não é um código de tema válido';

  @override
  String themes_imported(String name) {
    return 'Tema \"$name\" adicionado';
  }

  @override
  String get themes_customize => 'Personalizar uma cópia';

  @override
  String get themes_copyCode => 'Copiar código do tema';

  @override
  String get themes_codeCopied => 'Código do tema copiado';

  @override
  String themes_deleteConfirm(String name) {
    return 'Eliminar o tema \"$name\"?';
  }

  @override
  String themes_copyName(String name) {
    return 'Cópia de $name';
  }

  @override
  String get themes_newTitle => 'Novo tema';

  @override
  String get themes_editTitle => 'Editar tema';

  @override
  String get themes_name => 'Nome';

  @override
  String get themes_nameRequired => 'Dê um nome ao seu tema';

  @override
  String get themes_background => 'Fundo';

  @override
  String get themes_backgroundHelp => 'Um fundo escuro cria um tema escuro';

  @override
  String get themes_accent => 'Destaque';

  @override
  String get themes_accentHelp =>
      'Botões, realces e os seus balões de conversa';

  @override
  String get themes_hexColor => 'Cor hexadecimal';

  @override
  String get themes_preview => 'Pré-visualização';

  @override
  String get themes_previewIncoming => 'Alguém na mesh esta noite?';

  @override
  String get themes_previewOutgoing => 'Alto e claro!';

  @override
  String get themes_previewSwitch => 'Notificações';

  @override
  String get themes_lowContrast => 'O destaque vê-se mal neste fundo';

  @override
  String get themes_saveAndUse => 'Guardar e usar';

  @override
  String get themes_icons => 'Ícones';

  @override
  String get themes_iconsHelp =>
      'Toque num ícone para o trocar por outro ícone ou pela sua própria imagem';

  @override
  String get themes_iconChanged => 'Alterado';

  @override
  String get themes_iconSend => 'Botão de enviar';

  @override
  String get themes_iconRepeater => 'Repetidores';

  @override
  String get themes_iconRoom => 'Salas';

  @override
  String get themes_iconSensor => 'Sensores';

  @override
  String get themes_mapMarkers => 'Marcadores do mapa';

  @override
  String get themes_mapMarkersHelp =>
      'Troque os marcadores dos nós e o seu próprio no mapa';

  @override
  String get themes_iconUsePicture => 'Usar uma imagem';

  @override
  String get themes_iconReset => 'Usar o ícone predefinido';

  @override
  String get themes_iconPictureFailed => 'Não foi possível usar essa imagem';

  @override
  String get themes_exportFile => 'Exportar para ficheiro';

  @override
  String get themes_exportAll => 'Exportar os meus temas';

  @override
  String get themes_importFile => 'Importar de ficheiro';

  @override
  String get themes_pasteCode => 'Colar código do tema';

  @override
  String get themes_exportFailed => 'Não foi possível exportar os temas';

  @override
  String themes_importFileResult(int count) {
    return '$count temas importados';
  }

  @override
  String get themes_importFileNone => 'Nenhum tema encontrado nesse ficheiro';

  @override
  String get chatBackground_title => 'Fundo da conversa';

  @override
  String get chatBackground_thisChatOnly => 'Só para esta conversa';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'O seu tema \"$name\" define o fundo em todas as conversas. Desative isso no tema para usar este.';
  }

  @override
  String get chatBackground_none => 'Nenhum';

  @override
  String get chatBackground_picture => 'Imagem';

  @override
  String get chatBackground_choosePicture => 'Escolher uma imagem';

  @override
  String get chatBackground_pictureFailed =>
      'Não foi possível usar essa imagem';

  @override
  String get chatBackground_fade => 'Esbatimento';

  @override
  String get themes_chatBackground => 'Fundo da conversa';

  @override
  String get themes_chatBackgroundHelp =>
      'Mostrado nas conversas sem fundo próprio';

  @override
  String get themes_chatBackgroundEverywhere => 'Usar em todas as conversas';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Também substitui os fundos definidos em conversas individuais';

  @override
  String get appSettings_language => 'Língua';

  @override
  String get appSettings_languageSystem => 'Predefinição do sistema';

  @override
  String get appSettings_languageEn => 'English';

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
  String get repeater_pathHashModeOption0 => '1 byte';

  @override
  String get repeater_pathHashModeOption1 => '2 bytes';

  @override
  String get repeater_pathHashModeOption2 => '3 bytes';

  @override
  String get repeater_pathHashModeOption3 => '4 bytes';

  @override
  String get settings_pathHashModeHelper =>
      'Tamanho do ID de cada nó registado no caminho dos pacotes flood que este rádio envia:\n\n- 1 byte: 256 IDs únicos, até 64 hops. \"ab\".\n- 2 bytes: 65K IDs únicos, até 32 hops. \"ab12\".\n- 3 bytes: 16M IDs únicos, até 21 hops. \"ab12cd\".\n\nIDs maiores reduzem colisões, mas os repetidores com firmware anterior à v1.14 descartam pacotes com IDs de 2 e 3 bytes.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Requer firmware $version ou posterior';
  }

  @override
  String get appSettings_channelMinHops =>
      'Reenviar mensagens de canal até viajarem o suficiente';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Se a sua mensagem não for ouvida de volta através de repetidores suficientes, é enviada novamente. Usa mais airtime.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Hops necessários: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: '1 vez',
    );
    return 'Reenviar até $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Contar também repetidores próximos diferentes';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repetidores próximos diferentes',
      one: '1 repetidor próximo',
    );
    return 'Considera a mensagem enviada quando $_temp0 a repetem, mesmo que não a ouça viajar mais longe.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Mostrar caminho completo de repetidores nas mensagens';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Mostra também contagens de repetições e tempos de viagem. Prima longamente uma mensagem e escolha Caminho para ver todos os detalhes.';

  @override
  String get appSettings_regionOnHopsLine => 'Região junto aos hops';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Mostra a região de uma mensagem de canal na mesma linha que o número de hops, em vez de por baixo.';

  @override
  String get appSettings_showCompressionIndicator => 'Indicador de compressão';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Mostra um ícone nas mensagens comprimidas com SMAZ.';

  @override
  String get appSettings_notifications => 'Notificações';

  @override
  String get appSettings_enableNotifications => 'Ativar notificações';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Receber notificações de mensagens e anúncios';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Permissão de notificações recusada';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'Bloqueadas neste browser. Permita as notificações deste site nas definições do browser';

  @override
  String get notificationHint_title => 'Receba notificações de novas mensagens';

  @override
  String get notificationHint_body =>
      'O browser vai pedir permissão para mostrar notificações';

  @override
  String get notificationHint_turnOn => 'Ativar';

  @override
  String get appSettings_notificationsEnabled => 'Notificações ativadas';

  @override
  String get appSettings_notificationsDisabled => 'Notificações desativadas';

  @override
  String get appSettings_messageNotifications => 'Notificações de mensagens';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Mostrar notificação ao receber novas mensagens';

  @override
  String get appSettings_batteryOptimization => 'Atividade em segundo plano';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Defina o MeshCore Open como \"Não otimizar\" nas definições de bateria para as mensagens continuarem a chegar em segundo plano';

  @override
  String get appSettings_channelMessageNotifications =>
      'Notificações de mensagens de canal';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Mostrar notificação ao receber mensagens de canal';

  @override
  String get appSettings_advertisementNotifications =>
      'Notificações de anúncios';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Mostrar notificação quando são descobertos novos nós';

  @override
  String get appLock_title => 'Bloqueio da aplicação';

  @override
  String get appLock_enable => 'Bloquear o MeshCore Open';

  @override
  String get appLock_enableSubtitle =>
      'Pedir impressão digital, rosto ou código do dispositivo ao abrir';

  @override
  String get appLock_delay => 'Bloquear após';

  @override
  String get appLock_immediately => 'Imediatamente';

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
  String get appLock_reason => 'Desbloquear o MeshCore Open';

  @override
  String get appLock_tooManyAttempts =>
      'Demasiadas tentativas. Tente novamente mais tarde.';

  @override
  String get appLock_noScreenLock =>
      'Configure primeiro um bloqueio de ecrã neste dispositivo.';

  @override
  String get appLock_systemAndroid =>
      'O teu dispositivo consegue bloquear aplicações. Abrir as definições';

  @override
  String get appLock_systemIos =>
      'Toca sem soltar no ícone da aplicação no ecrã principal e escolhe exigir Face ID, Touch ID ou o teu código. Isto também oculta as pré-visualizações das notificações.';

  @override
  String get appSettings_messaging => 'Mensagens';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Limpar caminho no máx. de tentativas';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Repor o caminho guardado do contacto quando todas as tentativas de envio falharem';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Os caminhos serão limpos quando todas as tentativas de envio falharem';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Os caminhos não serão limpos automaticamente';

  @override
  String get appSettings_autoRouteRotation => 'Rotação automática de rotas';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Em cada tentativa direta, experimentar outro caminho conhecido. As tentativas seguintes são Flood. Desligado mantém o caminho atual do contacto.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Rotação automática de rotas ativada';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Rotação automática de rotas desativada';

  @override
  String get appSettings_maxMessageRetries => 'Máx. de tentativas por mensagem';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Número de tentativas antes de marcar uma mensagem como falhada';

  @override
  String appSettings_directRetries(int count) {
    return 'Tentativas diretas: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Quantas vezes tentar um caminho conhecido. Continua disponível com a rotação automática de rotas desligada.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Tentativas Flood: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Quantas vezes usar Flood. O Flood usa mais airtime. Com a rotação ligada, vêm a seguir às tentativas diretas.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Tentativas de login: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Quantas vezes tenta iniciar sessão num repetidor ou sala antes de desistir.';

  @override
  String get appSettings_repeatersAndRooms => 'Repetidores e salas';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Sincronizar o relógio do repetidor ao iniciar sessão';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Depois de entrar num repetidor, o relógio é sincronizado. Cada repetidor pode continuar a escolher Predefinição, Ligado ou Desligado.';

  @override
  String get appSettings_loginPasswordAutofocus =>
      'Focar o campo da palavra-passe';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'Ao entrar num repetidor ou sala, o campo da palavra-passe fica logo selecionado, se estiver vazio. Desligado deixa o diálogo visível até tocar no campo.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Repor definições de repetidores e salas';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Repõe as definições desta secção. As escolhas guardadas em cada repetidor mantêm-se.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Definições de repetidores e salas repostas';

  @override
  String get appSettings_ipfsImageLinks => 'Configuração do fornecedor IPFS';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Carregar imagens (ou ficheiros) por URL através de um fornecedor IPFS e recebê-los através do gateway predefinido';

  @override
  String get appSettings_loadLinkImages => 'Carregar imagens de ligações';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Mostra imagens de ligações nas mensagens. Carregar uma imagem partilha o seu endereço IP com o site que a aloja.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Mostrar imagens de ligações em todas as conversas por predefinição';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Carrega imagens de ligações em todas as conversas, exceto onde as desativou. Isto partilha o seu endereço IP com os anfitriões das imagens em todas as conversas.';

  @override
  String get appSettings_publicIpfsGateway => 'Gateway público';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Desativado';

  @override
  String get appSettings_ipfsGatewayCustom => 'Personalizado (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Fornecedor de carregamento';

  @override
  String get appSettings_uploadIpfsGateway => 'Gateway de carregamento';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Gateway para partilhar imagem ou ficheiro como ligação URL. Deixe vazio para usar o formato ipfs:, que outros clientes podem não abrir.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Endpoint de carregamento';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'O endpoint da API usado para carregar ficheiros';

  @override
  String get appSettings_uploadIpfsApiKey => 'Chave API de carregamento';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'O gateway público transfere imagens no formato ipfs:. O gateway de carregamento é usado para gerar ligações de partilha de imagens ou ficheiros por URL carregados.';

  @override
  String get appSettings_battery => 'Bateria';

  @override
  String get appSettings_batteryChemistry => 'Química da bateria';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Definido por dispositivo ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Ligue a um dispositivo para escolher';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3.0-4.2V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3.0-4.35V)';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo (curva de descarga)';

  @override
  String get appSettings_batteryFullReference => 'Referência de carga completa';

  @override
  String get appSettings_batteryFullReferenceUnset =>
      'Não definida, as leituras são usadas tal como são recebidas';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV equivale a 100%';
  }

  @override
  String get appSettings_batteryFullReferenceSet => 'Usar a leitura atual';

  @override
  String get appSettings_batteryFullReferenceClearTitle =>
      'Limpar a referência de carga completa';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      'Limpar a referência? Só é possível definir uma nova logo após uma carga completa.';

  @override
  String get appSettings_mapDisplay => 'Apresentação do mapa';

  @override
  String get appSettings_showRepeaters => 'Mostrar repetidores';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Mostrar nós repetidores no mapa';

  @override
  String get appSettings_showChatNodes => 'Mostrar nós de chat';

  @override
  String get appSettings_showChatNodesSubtitle => 'Mostrar nós de chat no mapa';

  @override
  String get appSettings_showOtherNodes => 'Mostrar outros nós';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Mostrar outros tipos de nós no mapa';

  @override
  String get appSettings_showOnlineLinks => 'Mostrar ligações do mapa online';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Mostrar linhas de ligação entre nós do mapa online';

  @override
  String get appSettings_useOnlineMapForPaths =>
      'Usar o mapa online para os caminhos';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'Usar a localização dos repetidores do mapa online ao reconstruir os caminhos das mensagens';

  @override
  String get appSettings_timeFilter => 'Filtro de tempo';

  @override
  String get appSettings_timeFilterShowAll => 'Mostrar todos os nós';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Mostrar nós das últimas $hours horas';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtro de tempo do mapa';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Mostrar nós descobertos nas últimas:';

  @override
  String get appSettings_allTime => 'Todos';

  @override
  String get appSettings_lastHour => 'Última hora';

  @override
  String get appSettings_last6Hours => 'Últimas 6 horas';

  @override
  String get appSettings_last24Hours => 'Últimas 24 horas';

  @override
  String get appSettings_lastWeek => 'Última semana';

  @override
  String get appSettings_rasterTileSource => 'Origem dos tiles raster';

  @override
  String get appSettings_stadiaEndpoint => 'Endpoint Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Chave API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Necessária para usar o Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configurada: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Introduza a sua chave API do Stadia Maps. Esta app usa-a para pedidos de tiles raster.';

  @override
  String get appSettings_offlineMapCache => 'Cache do mapa offline';

  @override
  String get appSettings_unitsTitle => 'Unidades';

  @override
  String get appSettings_unitsMetric => 'Métrico (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperial (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Nenhuma área selecionada';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Área selecionada (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Depuração';

  @override
  String get appSettings_appDebugLogging => 'Registo de depuração da app';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Registar mensagens de depuração da app para resolução de problemas';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Registo de depuração da app ativado';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Registo de depuração da app desativado';

  @override
  String get contacts_title => 'Contactos';

  @override
  String get contacts_noContacts => 'Ainda sem contactos';

  @override
  String get contacts_contactsWillAppear =>
      'Os contactos aparecem quando os dispositivos enviarem anúncios';

  @override
  String get contacts_unread => 'Não lidas';

  @override
  String get contacts_searchContactsNoNumber => 'Pesquisar contactos...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Pesquisar $number$str contactos...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Pesquisar $number$str favoritos...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Pesquisar $number$str utilizadores...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Pesquisar $number$str repetidores...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Pesquisar $number$str salas...';
  }

  @override
  String get contacts_noUnreadContacts => 'Nenhum contacto por ler';

  @override
  String get contacts_noContactsFound => 'Nenhum contacto ou grupo encontrado';

  @override
  String get contacts_storageFull =>
      'O armazenamento de contactos do nó está cheio. Não é possível adicionar novos nós até remover contactos.';

  @override
  String get contacts_deleteContact => 'Eliminar contacto';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Remover $contactName dos contactos?';
  }

  @override
  String get contacts_removeFromContacts => 'Remover dos contactos';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName passará para os contactos descobertos. O histórico de conversa e a telemetria serão eliminados.';
  }

  @override
  String get contacts_keepChatHistory => 'Manter histórico de conversa';

  @override
  String get contacts_remove => 'Remover';

  @override
  String get contacts_removeAutoAddNote =>
      'O seu rádio adiciona automaticamente este tipo de contacto, por isso voltará na próxima vez que enviar um anúncio. Desative a adição automática nas definições de Contactos para o manter removido.';

  @override
  String get contacts_removeFailed =>
      'O rádio não confirmou a remoção. O contacto não foi removido.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Descobertos nas proximidades ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Os nós que o seu rádio ouve mas ainda não adicionou aparecem em Contactos descobertos';

  @override
  String get contacts_manageRepeater => 'Gerir repetidor';

  @override
  String get contacts_manageRoom => 'Gerir sala';

  @override
  String get contacts_roomLogin => 'Entrar na sala';

  @override
  String get contacts_openChat => 'Abrir conversa';

  @override
  String get contacts_editGroup => 'Editar grupo';

  @override
  String get contacts_deleteGroup => 'Eliminar grupo';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Remover \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Novo grupo';

  @override
  String get contacts_moreOptions => 'Mais opções';

  @override
  String get contacts_searchOpen => 'Pesquisar contactos';

  @override
  String get contacts_searchClose => 'Fechar pesquisa';

  @override
  String get contacts_groupName => 'Nome do grupo';

  @override
  String get contacts_groupNameRequired => 'O nome do grupo é obrigatório';

  @override
  String get contacts_groupNameReserved => 'Este nome de grupo está reservado';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'O grupo \"$name\" já existe';
  }

  @override
  String get contacts_filterContacts => 'Filtrar contactos...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Nenhum contacto corresponde ao filtro';

  @override
  String get contacts_noMembers => 'Sem membros';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Membros atuais ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Adicionar contactos';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Remover $name do grupo';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Adicionar $name ao grupo';
  }

  @override
  String get contacts_lastSeenNow => 'recentemente';

  @override
  String get contacts_lastSeenNever => 'ainda não ouvido';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 hora';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours horas';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 dia';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days dias';
  }

  @override
  String get contact_info => 'Info do contacto';

  @override
  String get contact_settings => 'Definições do contacto';

  @override
  String get contact_telemetry => 'Telemetria';

  @override
  String get contact_lastSeen => 'Visto pela última vez';

  @override
  String get contact_clearChat => 'Limpar conversa';

  @override
  String get contact_teleBase => 'Telemetria base';

  @override
  String get contact_teleBaseSubtitle =>
      'Permitir partilhar o nível da bateria e telemetria básica';

  @override
  String get contact_teleLoc => 'Telemetria de localização';

  @override
  String get contact_teleLocSubtitle =>
      'Permitir partilhar dados de localização';

  @override
  String get contact_teleEnv => 'Telemetria ambiental';

  @override
  String get contact_teleEnvSubtitle =>
      'Permitir partilhar dados de sensores ambientais';

  @override
  String get channels_title => 'Canais';

  @override
  String get channels_noChannelsConfigured => 'Nenhum canal configurado';

  @override
  String get channels_addPublicChannel => 'Adicionar canal público';

  @override
  String get channels_searchChannels => 'Pesquisar canais...';

  @override
  String get channels_noChannelsFound => 'Nenhum canal encontrado';

  @override
  String channels_channelIndex(int index) {
    return 'Canal $index';
  }

  @override
  String get channels_public => 'Público';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Privado';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Aderir a existente';

  @override
  String get channels_addSectionCreate => 'Criar novo';

  @override
  String get channels_dragToReorder => 'Arraste para reordenar';

  @override
  String get channels_editChannel => 'Editar canal';

  @override
  String get channels_notificationSettings => 'Definições de notificações';

  @override
  String get channels_notifyAll => 'Todas as mensagens';

  @override
  String get channels_notifyMentionsOnly => 'Só menções';

  @override
  String get channels_notifyNone => 'Silenciado';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notificações: $mode';
  }

  @override
  String get channels_muteChannel => 'Silenciar canal';

  @override
  String get channels_unmuteChannel => 'Reativar som do canal';

  @override
  String get channels_markRead => 'Marcar como lido';

  @override
  String get channels_markedRead => 'Canal marcado como lido';

  @override
  String get channels_markAllRead => 'Marcar todos como lidos';

  @override
  String get channels_markAllReadConfirm =>
      'Marcar todos os canais como lidos? Esta ação não pode ser anulada.';

  @override
  String get channels_deleteChannel => 'Eliminar canal';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Eliminar \"$name\"? Esta ação não pode ser anulada.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Falha ao eliminar o canal \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Canal \"$name\" eliminado';
  }

  @override
  String get channels_addChannel => 'Adicionar canal';

  @override
  String get channels_channelIndexLabel => 'Índice do canal';

  @override
  String get channels_channelName => 'Nome do canal';

  @override
  String get channels_usePublicChannel => 'Usar canal público';

  @override
  String get channels_standardPublicPsk => 'PSK pública padrão';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Gerar PSK aleatória';

  @override
  String get channels_enterChannelName => 'Introduza um nome para o canal';

  @override
  String get channels_pskMustBe32Hex =>
      'A PSK tem de ter 32 carateres hexadecimais';

  @override
  String channels_channelAdded(String name) {
    return 'Canal \"$name\" adicionado';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Editar canal $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Configuração Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Lista de substituições';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Editar a configuração JSON da substituição de carateres';

  @override
  String get channels_cyr2latSettingsDialogHint => 'Mapa de substituição JSON';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON inválido: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Canal \"$name\" atualizado';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Adicionar perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nome do perfil';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'O nome do perfil não pode estar vazio';

  @override
  String get settings_cyr2latProfileAdded => 'Perfil adicionado com sucesso';

  @override
  String get settings_cyr2latProfileUpdated => 'Perfil atualizado com sucesso';

  @override
  String get settings_cyr2latProfileEdit => 'Editar perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Eliminar perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Perfil eliminado com sucesso';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Tem a certeza de que quer eliminar o perfil \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Canal público adicionado';

  @override
  String get channels_noFreeSlots => 'Todas as posições de canal estão em uso';

  @override
  String get channels_sortBy => 'Ordenar por';

  @override
  String get channels_sortManual => 'Manual';

  @override
  String get channels_sortAZ => 'A-Z';

  @override
  String get channels_sortLatestMessages => 'Mensagens recentes';

  @override
  String get channels_sortUnread => 'Não lidas';

  @override
  String get channels_createPrivateChannel => 'Criar um canal privado';

  @override
  String get channels_createPrivateChannelDesc =>
      'Protegido por uma chave secreta.';

  @override
  String get channels_joinPrivateChannel => 'Aderir a um canal privado';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Introduzir uma chave secreta manualmente.';

  @override
  String get channels_joinPublicChannel => 'Aderir ao canal público';

  @override
  String get channels_joinPublicChannelDesc =>
      'Qualquer pessoa pode aderir a este canal.';

  @override
  String get channels_joinHashtagChannel => 'Aderir a um canal hashtag';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Qualquer pessoa pode aderir a canais hashtag.';

  @override
  String get channels_scanQrCode => 'Ler código QR';

  @override
  String get channels_scanQrCodeComingSoon => 'Em breve';

  @override
  String get channels_scanQrCodeDesc =>
      'Aderir a um canal ou comunidade através do código QR.';

  @override
  String get channels_scanQrInstructions =>
      'Aponte a câmara para um código QR de canal ou comunidade';

  @override
  String get channels_invalidQrCode =>
      'Não é um código QR de canal ou comunidade MeshCore';

  @override
  String get channels_qrAddFailed =>
      'Falha ao adicionar o canal ou entrar na comunidade';

  @override
  String get channels_joinChannelTitle => 'Aderir ao canal';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Adicionar \"$name\" ao seu rádio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" já está no seu rádio';
  }

  @override
  String get channels_enterHashtag => 'Introduza a hashtag';

  @override
  String get channels_hashtagHint => 'ex.: #equipa';

  @override
  String channels_regionSetTo(String region) {
    return 'Região: $region';
  }

  @override
  String get channels_regionNotSet => 'Região: nenhuma';

  @override
  String get channels_regionSelect_Title => 'Selecionar uma região';

  @override
  String get channels_clearRegion => 'Limpar região';

  @override
  String get channels_regionDefaultSuffix => '(predefinida)';

  @override
  String get channels_regionRadioDefaultSuffix => '(predefinida do rádio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Este rádio envia floods sem região na sua região predefinida: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'As mensagens flood neste canal só serão reencaminhadas por repetidores da região selecionada.';

  @override
  String get channels_regionEmpty => 'Ainda sem regiões.';

  @override
  String get channels_manageRegions => 'Gerir regiões';

  @override
  String get chat_noMessages => 'Ainda sem mensagens';

  @override
  String get chatSearch_tooltip => 'Pesquisar mensagens';

  @override
  String get chatSearch_hint => 'Pesquisar mensagens';

  @override
  String get chatSearch_close => 'Fechar pesquisa';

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
  String get chatSearch_noResults => 'Nenhuma mensagem encontrada';

  @override
  String get chatSearch_noResultsHint =>
      'Tente outra palavra ou verifique a ortografia';

  @override
  String get chatSearch_jumpFailed =>
      'Não foi possível encontrar essa mensagem na conversa';

  @override
  String get chat_sendMessage => 'Enviar mensagem';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Enviar uma mensagem a $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Envie uma mensagem para começar';

  @override
  String get chat_originalMessageNotFound => 'Mensagem original não encontrada';

  @override
  String chat_replyingTo(String name) {
    return 'A responder a $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Responder a $name';
  }

  @override
  String get chat_location => 'Localização';

  @override
  String get chat_typeMessage => 'Escreva uma mensagem...';

  @override
  String get chat_futureTimestampWarning =>
      'A hora desta mensagem está no futuro, pelo que o relógio do remetente pode estar errado. É mostrada pela ordem de chegada.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Mensagem demasiado longa (máx. $maxBytes bytes).';
  }

  @override
  String get chat_messageCopied => 'Mensagem copiada';

  @override
  String get chat_messageDeleted => 'Mensagem eliminada';

  @override
  String get chat_bookmark => 'Marcar';

  @override
  String get chat_removeBookmark => 'Remover marcador';

  @override
  String get chat_showBookmarks => 'Mostrar marcadores';

  @override
  String get bookmarks_title => 'Marcadores';

  @override
  String get bookmarks_empty => 'Nenhuma mensagem marcada';

  @override
  String get bookmarks_channel => 'Canal';

  @override
  String get bookmarks_contact => 'Contacto';

  @override
  String get bookmarks_remove => 'Remover marcador';

  @override
  String get bookmarks_removeConfirmTitle => 'Remover marcador';

  @override
  String get bookmarks_removeConfirmMessage =>
      'Remover esta mensagem dos seus marcadores?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'Remover marcadores';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return 'Remover $count mensagens dos seus marcadores?';
  }

  @override
  String get chat_selectMessages => 'Selecionar mensagens';

  @override
  String chat_selectedCount(int count) {
    return '$count selecionadas';
  }

  @override
  String get chat_selectAll => 'Selecionar tudo';

  @override
  String get chat_clearSelection => 'Limpar seleção';

  @override
  String get chat_deleteSelectedTitle => 'Eliminar mensagens?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminar $count mensagens deste dispositivo?',
      one: 'Eliminar 1 mensagem deste dispositivo?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens eliminadas',
      one: '1 mensagem eliminada',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens marcadas como spam',
      one: '1 mensagem marcada como spam',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens marcadas como não spam',
      one: '1 mensagem marcada como não spam',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'A tentar reenviar a mensagem';

  @override
  String chat_retryCount(int current, int max) {
    return 'Tentativa $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Selecionar ação de envio';

  @override
  String get chat_sendGif => 'Enviar GIF';

  @override
  String get chat_shareMyLocation => 'Partilhar a minha localização';

  @override
  String get chat_noRadioLocation => 'O seu rádio não tem localização definida';

  @override
  String get chat_removeGif => 'Remover GIF';

  @override
  String get chat_cancelReply => 'Cancelar resposta';

  @override
  String get chat_sendImageLora => 'Enviar imagem de baixa resolução por rádio';

  @override
  String get chat_sendImageIpfs => 'Enviar imagem ou ficheiro via IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Falha no envio para IPFS: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Configure primeiro um fornecedor de carregamento IPFS nas Definições da app.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'O ficheiro selecionado está vazio.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'O endpoint de carregamento IPFS tem de ser um endereço http:// ou https:// completo. Verifique-o nas Definições da app.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'O Pinata precisa de uma chave API ou JWT. Adicione-a nas Definições da app.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'O Filebase precisa de um token API. Adicione-o nas Definições da app.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'O endpoint de carregamento Kubo tem de terminar em /api/v0/add. Verifique-o nas Definições da app.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Sem espaço para a ligação da imagem. Encurte a mensagem e tente novamente.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Ligação da imagem adicionada, mas a mensagem ficou demasiado longa. Encurte-a antes de enviar.';

  @override
  String get chat_imagePickFailed => 'Não foi possível abrir essa imagem';

  @override
  String get chat_receivedGif => 'Recebeu um GIF';

  @override
  String get chat_reply => 'Responder';

  @override
  String get chat_resend => 'Reenviar';

  @override
  String get chat_resendSelectedTitle => 'Reenviar mensagens?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Reenviar as $count mensagens enviadas selecionadas a este contacto?',
      one: 'Reenviar a mensagem enviada selecionada a este contacto?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'Adicionar reação';

  @override
  String get chat_me => 'Eu';

  @override
  String get reaction_report => 'Reações com emojis';

  @override
  String get emojiCategorySmileys => 'Emojis';

  @override
  String get emojiCategoryGestures => 'Gestos';

  @override
  String get emojiCategoryHearts => 'Corações';

  @override
  String get emojiCategoryObjects => 'Objetos';

  @override
  String get gifPicker_title => 'Escolher um GIF';

  @override
  String get gifPicker_searchHint => 'Pesquisar GIFs...';

  @override
  String get gifPicker_poweredBy => 'Com tecnologia GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Nenhum GIF encontrado';

  @override
  String get gifPicker_failedLoad => 'Falha ao carregar GIFs';

  @override
  String get gifPicker_failedSearch => 'Falha ao pesquisar GIFs';

  @override
  String get gifPicker_noInternet => 'Sem ligação à internet';

  @override
  String get debugLog_appTitle => 'Registo de depuração da app';

  @override
  String get debugLog_bleTitle => 'Registo de depuração BLE';

  @override
  String get debugLog_copyLog => 'Copiar registo';

  @override
  String get debugLog_clearLog => 'Limpar registo';

  @override
  String get debugLog_copied => 'Registo de depuração copiado';

  @override
  String get debugLog_bleCopied => 'Registo BLE copiado';

  @override
  String get debugLog_noEntries => 'Ainda sem registos de depuração';

  @override
  String get debugLog_enableInSettings =>
      'Ative o registo de depuração da app nas definições';

  @override
  String get debugLog_frames => 'Frames';

  @override
  String get debugLog_rawLogRx => 'Registo bruto RX';

  @override
  String get debugLog_noBleActivity => 'Ainda sem atividade BLE';

  @override
  String debugFrame_length(int count) {
    return 'Tamanho da frame: $count bytes';
  }

  @override
  String debugFrame_command(String value) {
    return 'Comando: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Frame de mensagem de texto:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- PubKey de destino: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Data/hora: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flags: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Tipo de texto: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Simples';

  @override
  String debugFrame_text(String text) {
    return '- Texto: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Dump hexadecimal:';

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
  String get chat_removePath => 'Remover caminho';

  @override
  String get chat_noPathHistoryYet =>
      'Ainda sem histórico de caminhos.\nEnvie uma mensagem para descobrir caminhos.';

  @override
  String get chat_pathCleared =>
      'Caminho limpo. A próxima mensagem voltará a descobrir a rota.';

  @override
  String get chat_fullPath => 'Caminho completo';

  @override
  String get routing_title => 'Encaminhamento';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Manual';

  @override
  String get routing_modeDirect => 'Direto';

  @override
  String get routing_modeAutoHint =>
      'Escolhe automaticamente o melhor caminho conhecido, usando flood quando não há nenhum.';

  @override
  String get routing_modeFloodHint =>
      'Difunde por todos os repetidores. Mais fiável, mas usa mais airtime.';

  @override
  String get routing_modeManualHint =>
      'Envia sempre pelo caminho exato que definir.';

  @override
  String get routing_modeDirectHint =>
      'Envia sempre diretamente para este contacto, sem hops de repetidores. Use-o quando o contacto estiver ao alcance do rádio.';

  @override
  String get routing_currentRoute => 'Rota atual';

  @override
  String get routing_directNoHops => 'Direto — sem hops de repetidores';

  @override
  String get routing_noPathYet =>
      'Ainda sem caminho. A próxima mensagem usa flood até ser descoberta uma rota.';

  @override
  String get routing_floodBroadcast => 'Difusão por todos os repetidores';

  @override
  String get routing_editPath => 'Editar caminho';

  @override
  String get routing_forgetPath => 'Esquecer caminho';

  @override
  String get routing_knownPaths => 'Caminhos conhecidos';

  @override
  String get routing_knownPathsHint => 'Toque num caminho para mudar para ele.';

  @override
  String get routing_inUse => 'Em uso';

  @override
  String get routing_qualityStrong => 'Primeiro hop forte';

  @override
  String get routing_qualityGood => 'Primeiro hop bom';

  @override
  String get routing_qualityFair => 'Primeiro hop razoável';

  @override
  String get routing_qualityWorked => 'Já entregou';

  @override
  String get routing_qualityFlood => 'Ouvido via flood';

  @override
  String get routing_qualityUntested => 'Não testado';

  @override
  String routing_lastWorked(String when) {
    return 'funcionou $when';
  }

  @override
  String get routing_neverWorked => 'nunca confirmado';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes entregues, $failures falhadas';
  }

  @override
  String get routing_floodDelivery => 'Entrega por flood';

  @override
  String get pathEditor_title => 'Criar caminho';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count de 64 hops';
  }

  @override
  String get pathEditor_noHops =>
      'Ainda sem hops. Toque nos repetidores abaixo para os adicionar por ordem, ou guarde sem hops para enviar diretamente.';

  @override
  String get pathEditor_addHops => 'Adicionar hops por ordem';

  @override
  String get pathEditor_searchRepeaters => 'Pesquisar nome ou hash';

  @override
  String get pathEditor_advancedHex => 'Avançado: caminho hex em bruto';

  @override
  String get pathEditor_hexLabel => 'Prefixos hex';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count carateres hex por hop, separados por vírgulas';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Inválido: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Máximo de 64 hops';

  @override
  String get pathEditor_usePath => 'Usar este caminho';

  @override
  String get pathEditor_removeHop => 'Remover hop';

  @override
  String get pathEditor_unknownHop => 'Repetidor desconhecido';

  @override
  String get chat_pathSavedLocally =>
      'Guardado localmente. Ligue para sincronizar.';

  @override
  String get chat_pathDeviceConfirmed => 'Dispositivo confirmou.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Dispositivo ainda não confirmou.';

  @override
  String get chat_type => 'Tipo';

  @override
  String get chat_path => 'Caminho';

  @override
  String get chat_viewPathOnMap => 'Ver caminho no mapa';

  @override
  String get chat_publicKey => 'Chave pública';

  @override
  String get chat_floodForced => 'Flood (forçado)';

  @override
  String get chat_directForced => 'Direto (forçado)';

  @override
  String chat_hopsForced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hops',
      one: 'hop',
    );
    return '$count $_temp0 (forçado)';
  }

  @override
  String get chat_floodAuto => 'Flood (auto)';

  @override
  String get chat_direct => 'Direto';

  @override
  String get chat_poiShared => 'POI partilhado';

  @override
  String get contactShare_headerOutgoing => 'Partilhou um contacto';

  @override
  String get contactShare_headerIncoming => 'Partilhou um contacto';

  @override
  String get contactShare_add => 'Adicionar contacto';

  @override
  String get contactShare_adding => 'A adicionar contacto...';

  @override
  String get contactShare_saved => 'Guardado';

  @override
  String get contactShare_addAgain => 'Adicionar novamente';

  @override
  String get contactShare_isYou => 'Este é o seu contacto';

  @override
  String get contactShare_shareAction => 'Partilhar contacto';

  @override
  String get contactShare_pickerTitle => 'Partilhar um contacto';

  @override
  String get contactShare_myContact => 'O meu contacto';

  @override
  String get contactShare_searchHint => 'Pesquisar contactos';

  @override
  String get contactShare_noContacts => 'Nenhum contacto encontrado';

  @override
  String contactShare_preview(String name) {
    return 'Contacto partilhado: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Partilhou um contacto: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Não lidas: $count';
  }

  @override
  String get chat_markAsUnread => 'Marcar como não lida';

  @override
  String get chat_newMessages => 'Novas mensagens';

  @override
  String get chat_today => 'Hoje';

  @override
  String get chat_yesterday => 'Ontem';

  @override
  String get chat_openLink => 'Abrir ligação?';

  @override
  String get chat_openLinkConfirmation =>
      'Quer abrir esta ligação no navegador?';

  @override
  String get chat_open => 'Abrir';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Não foi possível abrir a ligação: $url';
  }

  @override
  String get chat_invalidLink => 'Formato de ligação inválido';

  @override
  String get map_title => 'Mapa de nós';

  @override
  String get map_searchHint => 'Pesquisar nome ou ID do nó';

  @override
  String get map_activity => 'Atividade';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Recente';

  @override
  String get map_stale => 'Inativo';

  @override
  String get map_visible => 'Visível';

  @override
  String get map_hidden => 'Escondido';

  @override
  String get map_centerOnNode => 'Centrar no nó';

  @override
  String get map_centerOnMe => 'Centrar na minha localização';

  @override
  String get map_details => 'Detalhes';

  @override
  String map_contactRemoved(String name) {
    return '$name removido dos contactos';
  }

  @override
  String get map_noGps => 'Sem GPS';

  @override
  String get map_noResults => 'Nenhum nó encontrado';

  @override
  String get map_lineOfSight => 'Linha de visão';

  @override
  String get map_losScreenTitle => 'Linha de visão';

  @override
  String get map_noNodesWithLocation => 'Nenhum nó com dados de localização';

  @override
  String get map_noNodesLocationHint =>
      'Nenhum nó com localização recente. Alargue o filtro de tempo ou defina a sua localização nas Definições.';

  @override
  String get map_nodesNeedGps =>
      'Os nós têm de partilhar as suas coordenadas GPS\npara aparecerem no mapa';

  @override
  String map_nodesCount(int count) {
    return 'Nós: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Marcadores: $count';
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
  String get map_pinPrivate => 'Marcador (privado)';

  @override
  String get map_pinPublic => 'Marcador (público)';

  @override
  String get map_lastSeen => 'Visto pela última vez';

  @override
  String get map_from => 'De';

  @override
  String get map_source => 'Origem';

  @override
  String get map_flags => 'Flags';

  @override
  String get map_type => 'Tipo';

  @override
  String get map_path => 'Caminho';

  @override
  String get map_location => 'Localização';

  @override
  String get map_estLocation => 'Localização est.';

  @override
  String get map_publicKey => 'Chave pública';

  @override
  String get map_publicKeyPrefixHint => 'ex.: ab12';

  @override
  String get map_shareMarkerHere => 'Partilhar marcador aqui';

  @override
  String get map_setAsMyLocation => 'Definir como a minha localização';

  @override
  String get map_pinLabel => 'Etiqueta do marcador';

  @override
  String get map_label => 'Etiqueta';

  @override
  String get map_labelUpdateHint =>
      'Usar a mesma etiqueta de antes atualizará o marcador para os destinatários do MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Ponto de interesse';

  @override
  String get map_sendToContact => 'Enviar para contacto';

  @override
  String get map_sendToChannel => 'Enviar para canal';

  @override
  String get map_noChannelsAvailable => 'Nenhum canal disponível';

  @override
  String get map_publicLocationShare => 'Partilha de localização pública';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Está prestes a partilhar uma localização em $channelLabel. Este canal é público e qualquer pessoa com a PSK pode vê-la.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Ligue a um dispositivo para partilhar marcadores';

  @override
  String get map_filterNodes => 'Filtrar nós';

  @override
  String get map_nodeTypes => 'Tipos de nó';

  @override
  String get map_chatNodes => 'Nós de chat';

  @override
  String get map_repeaters => 'Repetidores';

  @override
  String get map_otherNodes => 'Outros nós';

  @override
  String get map_showOnlineLinks => 'Mostrar ligações do mapa online';

  @override
  String get map_showOverlaps => 'Sobreposições de chaves de repetidores';

  @override
  String get map_keyPrefix => 'Prefixo da chave';

  @override
  String get map_filterByKeyPrefix => 'Filtrar por prefixo da chave';

  @override
  String get map_publicKeyPrefix => 'Prefixo da chave pública';

  @override
  String get map_markers => 'Marcadores';

  @override
  String get map_showSharedMarkers => 'Mostrar marcadores partilhados';

  @override
  String get map_showGuessedLocations =>
      'Mostrar localizações estimadas de nós';

  @override
  String get map_clusterNodes => 'Agrupar nós próximos';

  @override
  String get map_groupChip => 'Grupo';

  @override
  String get map_clusterNodesSubtitle =>
      'Ao afastar o zoom, mostra nós próximos como um círculo numerado';

  @override
  String get map_showDiscoveryContacts => 'Mostrar contactos descobertos';

  @override
  String get map_guessedLocation => 'Localização estimada';

  @override
  String get map_lastSeenTime => 'Visto pela última vez';

  @override
  String get map_sharedPin => 'Marcador partilhado';

  @override
  String get map_sharedAt => 'Partilhado';

  @override
  String get map_joinRoom => 'Entrar na sala';

  @override
  String get map_manageRepeater => 'Gerir repetidor';

  @override
  String get map_manageServer => 'Gerir servidor';

  @override
  String get map_tapToAdd => 'Toque nos nós para os adicionar ao caminho.';

  @override
  String get map_runTrace => 'Executar trace do caminho';

  @override
  String get map_runTraceWithReturnPath => 'Regressar pelo mesmo caminho.';

  @override
  String get map_removeLast => 'Remover último';

  @override
  String get map_pathTraceCancelled => 'Trace do caminho cancelado.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Toque em mais nós para adicionar hops, escolha como o trace regressa e toque em Executar trace do caminho.';

  @override
  String get map_pathTraceModeRoundTrip => 'Ida e volta';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'O trace segue por estes hops e regressa pelo mesmo caminho.';

  @override
  String get map_pathTraceModeAsEntered => 'Como introduzido';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'O trace segue exatamente estes hops. Adicione os hops de regresso manualmente.';

  @override
  String get map_pathTraceViewLast => 'Ver último resultado';

  @override
  String get manualTrace_menuItem => 'Trace do caminho por hashes';

  @override
  String get manualTrace_inputLabel => 'Hashes dos repetidores';

  @override
  String manualTrace_helper(String example) {
    return 'Exemplo: $example. Separe com vírgulas ou espaços.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Hops ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Nó desconhecido';

  @override
  String get manualTrace_enterHashes => 'Introduza hashes';

  @override
  String get manualTrace_run => 'Executar trace do caminho';

  @override
  String get manualTrace_notConnected =>
      'Ligue a um rádio para executar um trace';

  @override
  String get manualTrace_errorInvalidHex =>
      'Só são permitidos carateres hex (0-9, A-F)';

  @override
  String get manualTrace_errorOddLength =>
      'Cada hash precisa de um número par de carateres hex, correspondente ao tamanho do hop';

  @override
  String get manualTrace_errorMixedWidths =>
      'Todos os hashes têm de ter o mesmo comprimento';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Os hashes têm de ter 1, 2 ou 3 bytes (2, 4 ou 6 carateres hex)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'O caminho é demasiado longo (máximo $max bytes)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Demasiados hops para um trace num só pedido. Remova alguns hops ou escolha Como introduzido.';

  @override
  String get mapCache_title => 'Cache de mapa offline';

  @override
  String get mapCache_selectAreaFirst =>
      'Selecione primeiro uma área para guardar em cache';

  @override
  String get mapCache_noTilesToDownload =>
      'Sem tiles para transferir nesta área';

  @override
  String get mapCache_downloadTilesTitle => 'Transferir tiles';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Transferir $count tiles para uso offline?';
  }

  @override
  String get mapCache_downloadAction => 'Transferir';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count tiles em cache';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded tiles em cache ($failed falharam)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Limpar cache offline';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Remover todos os tiles de mapa em cache?';

  @override
  String get mapCache_offlineCacheCleared => 'Cache offline limpa';

  @override
  String get mapCache_noAreaSelected => 'Nenhuma área selecionada';

  @override
  String get mapCache_cacheArea => 'Área da cache';

  @override
  String get mapCache_useCurrentView => 'Usar vista atual';

  @override
  String get mapCache_zoomRange => 'Intervalo de zoom';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Tiles estimados: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Transferidos $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Transferir tiles';

  @override
  String get mapCache_clearCacheButton => 'Limpar cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Transferências falhadas: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Tiles em cache';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Resumo de tiles em cache';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'As transferências offline em massa estão desativadas para $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'As transferências offline em massa estão desativadas para $source nesta configuração da app.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Origem: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Tiles em cache para a origem: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Em cache na área/zoom selecionados: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Tamanho aprox. da cache: $size';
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
  String get time_justNow => 'Agora mesmo';

  @override
  String time_minutesAgo(int minutes) {
    return 'há $minutes min';
  }

  @override
  String time_hoursAgo(int hours) {
    return 'há $hours h';
  }

  @override
  String time_daysAgo(int days) {
    return 'há $days d';
  }

  @override
  String get time_hour => 'hora';

  @override
  String get time_hours => 'horas';

  @override
  String get time_day => 'dia';

  @override
  String get time_days => 'dias';

  @override
  String get time_week => 'semana';

  @override
  String get time_weeks => 'semanas';

  @override
  String get time_month => 'mês';

  @override
  String get time_months => 'meses';

  @override
  String get time_minutes => 'minutos';

  @override
  String get time_allTime => 'Todos';

  @override
  String get dialog_disconnect => 'Desligar';

  @override
  String get dialog_disconnectConfirm =>
      'Tem a certeza de que quer desligar deste dispositivo?';

  @override
  String get login_repeaterLogin => 'Entrar no repetidor';

  @override
  String get login_roomLogin => 'Entrar na sala';

  @override
  String get login_password => 'Palavra-passe';

  @override
  String get login_enterPassword => 'Introduza a palavra-passe';

  @override
  String get login_showPassword => 'Mostrar palavra-passe';

  @override
  String get login_hidePassword => 'Esconder palavra-passe';

  @override
  String get login_savePassword => 'Guardar palavra-passe';

  @override
  String get login_savePasswordSubtitle =>
      'A palavra-passe será guardada neste dispositivo';

  @override
  String get login_repeaterDescription =>
      'A palavra-passe de admin desbloqueia as definições e o CLI. Uma palavra-passe de convidado (ou vazia) mostra apenas o estado.';

  @override
  String get login_roomDescription =>
      'Introduza a palavra-passe da sala para acesso de convidado ou admin.';

  @override
  String get login_advanced => 'Avançado';

  @override
  String get login_routing => 'Encaminhamento';

  @override
  String get login_routingMode => 'Modo de encaminhamento';

  @override
  String get login_autoUseSavedPath => 'Auto (usar caminho guardado)';

  @override
  String get login_forceFloodMode => 'Forçar modo Flood';

  @override
  String get login_managePaths => 'Gerir caminhos';

  @override
  String get login_login => 'Entrar';

  @override
  String login_attempt(int current, int max) {
    return 'Tentativa $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Falha no login: $error';
  }

  @override
  String get login_failedMessage =>
      'Falha no login. A palavra-passe está incorreta ou o repetidor está inacessível.';

  @override
  String get common_reload => 'Recarregar';

  @override
  String get common_clear => 'Limpar';

  @override
  String get common_reset => 'Repor';

  @override
  String get common_clearSearch => 'Limpar pesquisa';

  @override
  String get path_currentPathLabel => 'Caminho atual';

  @override
  String get path_noRepeatersFound => 'Nenhum repetidor ou sala encontrado.';

  @override
  String get repeater_management => 'Gestão do repetidor';

  @override
  String get room_management => 'Gestão da sala';

  @override
  String get repeater_guest => 'Informações do repetidor';

  @override
  String get room_guest => 'Informações da sala';

  @override
  String get repeater_managementTools => 'Ferramentas de gestão';

  @override
  String get repeater_guestTools => 'Ferramentas de convidado';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'CONVIDADO';

  @override
  String get repeater_status => 'Estado';

  @override
  String get repeater_statusSubtitle =>
      'Ver estado, estatísticas e vizinhos do repetidor';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Ver telemetria de sensores e estatísticas do sistema';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Enviar comandos ao repetidor';

  @override
  String get repeater_neighbors => 'Vizinhos';

  @override
  String get repeater_neighborsSubtitle => 'Ver vizinhos zero hop.';

  @override
  String get repeater_settings => 'Definições';

  @override
  String get repeater_settingsSubtitle => 'Configurar parâmetros do repetidor';

  @override
  String get repeater_clockSyncAfterLogin => 'Sincronizar relógio após login';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Predefinição segue Repetidores e salas nas definições da app. Ligado e Desligado aplicam-se só a este repetidor.';

  @override
  String get repeater_clockSyncDefault => 'Predefinição';

  @override
  String get repeater_clockSyncOn => 'Ligado';

  @override
  String get repeater_clockSyncOff => 'Desligado';

  @override
  String get repeater_statusTitle => 'Estado do repetidor';

  @override
  String get repeater_routingMode => 'Modo de encaminhamento';

  @override
  String get repeater_refresh => 'Atualizar';

  @override
  String get repeater_statusRequestTimeout => 'O pedido de estado expirou.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Erro ao carregar o estado: $error';
  }

  @override
  String get repeater_systemInformation => 'Informações do sistema';

  @override
  String get repeater_battery => 'Bateria';

  @override
  String get repeater_clockAtLogin => 'Relógio (no login)';

  @override
  String get repeater_uptime => 'Tempo ativo';

  @override
  String get repeater_queueLength => 'Tamanho da fila';

  @override
  String get repeater_debugFlags => 'Flags de depuração';

  @override
  String get repeater_radioStatistics => 'Estatísticas de rádio';

  @override
  String get repeater_lastRssi => 'Último RSSI';

  @override
  String get repeater_lastSnr => 'Último SNR';

  @override
  String get repeater_noiseFloor => 'Ruído de fundo';

  @override
  String get repeater_txAirtime => 'Airtime TX';

  @override
  String get repeater_rxAirtime => 'Airtime RX';

  @override
  String get repeater_chanUtil => 'Utilização do canal';

  @override
  String get repeater_packetStatistics => 'Estatísticas de pacotes';

  @override
  String get repeater_sent => 'Enviados';

  @override
  String get repeater_received => 'Recebidos';

  @override
  String get repeater_duplicates => 'Duplicados';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days dias ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Direto: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Direto: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Direto: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Total: $total';
  }

  @override
  String get repeater_settingsTitle => 'Definições do repetidor';

  @override
  String get repeater_basicSettings => 'Definições básicas';

  @override
  String get repeater_repeaterName => 'Nome do repetidor';

  @override
  String get repeater_repeaterNameHelper =>
      'Nome de apresentação deste repetidor';

  @override
  String get repeater_adminPassword => 'Palavra-passe de admin';

  @override
  String get repeater_adminPasswordHelper => 'Palavra-passe de acesso total';

  @override
  String get repeater_guestPassword => 'Palavra-passe de convidado';

  @override
  String get repeater_guestPasswordHelper =>
      'Palavra-passe de acesso só de leitura';

  @override
  String get repeater_radioSettings => 'Definições de rádio';

  @override
  String get repeater_frequencyMhz => 'Frequência (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'Potência TX';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Largura de banda';

  @override
  String get repeater_spreadingFactor => 'Spreading Factor';

  @override
  String get repeater_codingRate => 'Coding Rate';

  @override
  String get repeater_locationSettings => 'Definições de localização';

  @override
  String get repeater_latitude => 'Latitude';

  @override
  String get repeater_latitudeHelper => 'Graus decimais (ex.: 37.7749)';

  @override
  String get repeater_longitude => 'Longitude';

  @override
  String get repeater_longitudeHelper => 'Graus decimais (ex.: -122.4194)';

  @override
  String get repeater_features => 'Funcionalidades';

  @override
  String get repeater_packetForwarding => 'Reencaminhamento de pacotes';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Permitir que o repetidor reencaminhe pacotes';

  @override
  String get repeater_guestAccess => 'Acesso de convidado';

  @override
  String get repeater_guestAccessSubtitle =>
      'Permitir acesso de convidado só de leitura';

  @override
  String get repeater_privacyMode => 'Modo de privacidade';

  @override
  String get repeater_privacyModeSubtitle =>
      'Esconder nome/localização nos anúncios';

  @override
  String get repeater_advertisementSettings => 'Definições de anúncios';

  @override
  String get repeater_localAdvertInterval => 'Intervalo de anúncio local';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get repeater_floodAdvertInterval => 'Intervalo de anúncio Flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours horas';
  }

  @override
  String get repeater_encryptedAdvertInterval => 'Intervalo de anúncio cifrado';

  @override
  String get repeater_dangerZone => 'Zona de perigo';

  @override
  String get repeater_rebootRepeater => 'Reiniciar repetidor';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Reiniciar o dispositivo repetidor';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Tem a certeza de que quer reiniciar este repetidor?';

  @override
  String get repeater_regenerateIdentityKey => 'Regenerar chave de identidade';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Gerar um novo par de chaves pública/privada';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Isto vai gerar uma nova identidade para o repetidor. Continuar?';

  @override
  String get repeater_eraseFileSystem => 'Apagar sistema de ficheiros';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formatar o sistema de ficheiros do repetidor';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'AVISO: Isto apaga todos os dados do repetidor. Não pode ser anulado!';

  @override
  String get repeater_eraseSerialOnly =>
      'Só é possível apagar através da consola série.';

  @override
  String repeater_commandSent(String command) {
    return 'Comando enviado: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Erro ao enviar comando: $error';
  }

  @override
  String get repeater_confirm => 'Confirmar';

  @override
  String get repeater_settingsSaved => 'Definições guardadas com sucesso';

  @override
  String get repeater_rxGain => 'Ganho RX reforçado';

  @override
  String get repeater_rxGainHelper =>
      'Maior sensibilidade, maior consumo de corrente (só SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'ACKs múltiplos';

  @override
  String get repeater_multiAcksSubtitle =>
      'Confirmar mensagens por vários caminhos para melhor entrega';

  @override
  String get repeater_networkHealth => 'Estado da rede';

  @override
  String get repeater_loopDetect => 'Deteção de ciclos';

  @override
  String get repeater_loopDetectHelper =>
      'Descartar pacotes Flood que pareçam ciclos de encaminhamento';

  @override
  String get repeater_loopDetectOff => 'Desativada';

  @override
  String get repeater_loopDetectMinimal => 'Mínima';

  @override
  String get repeater_loopDetectModerate => 'Moderada';

  @override
  String get repeater_loopDetectStrict => 'Estrita';

  @override
  String get repeater_dutyCycle => 'Duty cycle';

  @override
  String get repeater_dutyCycleHelper => 'Percentagem máxima de airtime';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Info do operador';

  @override
  String get repeater_ownerInfoHelper => 'Metadados públicos deste repetidor';

  @override
  String get repeater_floodMax => 'Máx. hops Flood';

  @override
  String get repeater_floodMaxHelper =>
      'Máximo de hops que um pacote Flood pode percorrer (0-64)';

  @override
  String get repeater_advancedSettings => 'Avançado';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Ajustes para operadores experientes';

  @override
  String get repeater_pathHashMode => 'Tamanho do hash do ID';

  @override
  String get repeater_pathHashModeHelper =>
      'Tamanho do ID deste repetidor nos caminhos dos anúncios que envia: 1 byte (256 IDs, até 64 hops), 2 bytes (65K IDs, até 32 hops), 3 bytes (16M IDs, até 21 hops). Não afeta o reencaminhamento; os repetidores v1.14+ reencaminham todos os tamanhos, mas o firmware mais antigo descarta pacotes com IDs de 2 ou 3 bytes.';

  @override
  String get repeater_keySettings => 'Alterar chaves de identidade';

  @override
  String get repeater_keySettingsSubtitle =>
      'Alterar o par de chaves pública/privada';

  @override
  String get repeater_prvKey => 'Chave privada';

  @override
  String get repeater_prvKeyHelper =>
      'Uma nova chave privada para o repetidor, uma cadeia hexadecimal de 128 carateres.';

  @override
  String get repeater_generatePrvKey => 'Gerar um par de chaves aleatório';

  @override
  String get repeater_stopGeneratingPrvKey => 'Interromper a procura de chaves';

  @override
  String get repeater_pubKey => 'Chave pública';

  @override
  String get repeater_pubKeyHelper =>
      'Esta é a chave pública correspondente à chave privada gerada. Não pode ser definida diretamente.';

  @override
  String get repeater_pubKeyPrefix => 'Prefixo pretendido';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Procura uma chave pública que comece com estes dígitos hexadecimais. Tentativas esperadas: $tries.';
  }

  @override
  String get repeater_txDelay => 'Atraso TX Flood';

  @override
  String get repeater_txDelayHelper =>
      'Espaçamento de retransmissão do tráfego Flood, como multiplicador do airtime do pacote (0-2, predefinição 0.5). Mais alto = menos colisões mas entrega mais lenta.';

  @override
  String get repeater_directTxDelay => 'Atraso TX direto';

  @override
  String get repeater_directTxDelayHelper =>
      'Espaçamento de retransmissão do tráfego direto (não Flood), como multiplicador do airtime do pacote (0-2, predefinição 0.3).';

  @override
  String get repeater_intThresh => 'Limiar de interferência';

  @override
  String get repeater_intThreshHelper =>
      'Limiar passado à calibração do ruído de fundo do rádio para rejeitar interferência acima deste nível. 0 desativa — aumente só se vir erros RX numa banda ruidosa.';

  @override
  String get repeater_agcResetInterval => 'Intervalo de reset do AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Frequência com que o controlo automático de ganho do rádio é reposto para recuperar de um estado de ganho bloqueado. Segundos, arredondado para baixo para múltiplo de 4. 0 desativa os resets periódicos.';

  @override
  String get repeater_actionsTitle => 'Ações';

  @override
  String get repeater_sendAdvert => 'Enviar anúncio Flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Difundir um anúncio Flood pela rede';

  @override
  String get repeater_sendAdvertZeroHop => 'Enviar anúncio Zero Hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Difundir um anúncio de um hop (sem retransmissão)';

  @override
  String get repeater_clockSync => 'Sincronizar relógio agora';

  @override
  String get repeater_clockSyncSubtitle =>
      'Enviar a hora do telemóvel para o repetidor';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action concluído com sucesso';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action falhou: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Definições guardadas — reinicie o repetidor para aplicar';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Algumas definições falharam: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Erro ao guardar definições: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Atualizar definições de rádio';

  @override
  String get repeater_refreshPrivacyMode => 'Atualizar modo de privacidade';

  @override
  String get repeater_refreshAll => 'Atualizar tudo';

  @override
  String get repeater_settingsNotLoaded =>
      'As definições ainda não foram carregadas deste repetidor.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Não foi possível carregar algumas definições. Use os botões de atualizar para tentar novamente.';

  @override
  String repeater_refreshed(String label) {
    return 'Atualizado: $label';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Erro ao atualizar $label';
  }

  @override
  String get repeater_cliTitle => 'CLI do repetidor';

  @override
  String get repeater_debugNextCommand => 'Depurar próximo comando';

  @override
  String get repeater_commandHelp => 'Ajuda de comandos';

  @override
  String get repeater_clearHistory => 'Limpar histórico';

  @override
  String get repeater_noCommandsSent => 'Ainda não foram enviados comandos';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Escreva um comando abaixo ou use os comandos rápidos';

  @override
  String get repeater_enterCommandHint => 'Introduza o comando...';

  @override
  String get repeater_previousCommand => 'Comando anterior';

  @override
  String get repeater_nextCommand => 'Comando seguinte';

  @override
  String get repeater_enterCommandFirst => 'Introduza primeiro um comando';

  @override
  String get repeater_cliCommandFrameTitle => 'Trama de comando CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Erro: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Obter nome';

  @override
  String get repeater_cliQuickGetRadio => 'Obter rádio';

  @override
  String get repeater_cliQuickGetTx => 'Obter TX';

  @override
  String get repeater_cliQuickNeighbors => 'Vizinhos';

  @override
  String get repeater_cliQuickVersion => 'Versão';

  @override
  String get repeater_cliQuickAdvertise => 'Anunciar';

  @override
  String get repeater_cliQuickClock => 'Relógio';

  @override
  String get repeater_cliQuickClockSync => 'Sincr. relógio';

  @override
  String get repeater_cliQuickDiscovery => 'Descobrir vizinhos';

  @override
  String get repeater_cliHelpAdvert => 'Envia um pacote de anúncio';

  @override
  String get repeater_cliHelpReboot =>
      'Reinicia o dispositivo. (nota: provavelmente receberá \'Timeout\', o que é normal)';

  @override
  String get repeater_cliHelpClock =>
      'Mostra a hora atual segundo o relógio do dispositivo.';

  @override
  String get repeater_cliHelpPassword =>
      'Define uma nova palavra-passe de administrador para o dispositivo.';

  @override
  String get repeater_cliHelpVersion =>
      'Mostra a versão do dispositivo e a data de compilação do firmware.';

  @override
  String get repeater_cliHelpClearStats =>
      'Repõe a zero vários contadores de estatísticas.';

  @override
  String get repeater_cliHelpSetAf => 'Define o air-time-factor.';

  @override
  String get repeater_cliHelpSetTx =>
      'Define a potência de transmissão LoRa em dBm. (reiniciar para aplicar)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Ativa ou desativa a função de repetidor neste nó.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Sala) Se \'on\', permite login sem palavra-passe. Leitura apenas, sem permissão para publicar.';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Define o número máximo de hops de um pacote Flood recebido (se >= máx., o pacote não é reencaminhado)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Define o limiar de interferência (em dB). A predefinição é 14. Defina 0 para desativar a deteção de interferência no canal.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Define o intervalo para repor o controlador automático de ganho. Defina 0 para desativar.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Ativa ou desativa a funcionalidade de \'ACKs duplos\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Define o intervalo do temporizador, em minutos, para enviar um anúncio local (zero-hop). Defina 0 para desativar.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Define o intervalo do temporizador, em horas, para enviar um anúncio Flood. Defina 0 para desativar.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Define/atualiza a palavra-passe de convidado. (nos repetidores, os convidados podem enviar o pedido \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Define o nome do anúncio.';

  @override
  String get repeater_cliHelpSetLat =>
      'Define a latitude do anúncio no mapa. (graus decimais)';

  @override
  String get repeater_cliHelpSetLon =>
      'Define a longitude do anúncio no mapa. (graus decimais)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Define novos parâmetros de rádio completos e guarda-os nas preferências. Requer o comando \"reboot\" para aplicar.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Define a base (experimental; tem de ser > 1 para ter efeito) para aplicar um ligeiro atraso aos pacotes recebidos, com base na intensidade/pontuação do sinal. Defina 0 para desativar.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Define um fator multiplicado pelo time-on-air de um pacote em modo Flood e por um sistema de slots aleatórios, para atrasar o seu reencaminhamento. (para diminuir a probabilidade de colisões)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Igual a txdelay, mas aplica um atraso aleatório ao reencaminhamento de pacotes em modo direto.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Ativar/desativar ponte.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Define o atraso antes de retransmitir pacotes.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Escolhe se a ponte retransmite pacotes recebidos ou transmitidos.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Define o baudrate da ligação série para pontes rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Define o segredo da ponte para pontes espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Define um fator personalizado para ajustar a tensão de bateria reportada (só suportado em algumas placas).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Define parâmetros de rádio temporários durante o número de minutos indicado, voltando depois aos parâmetros originais. (NÃO guarda nas preferências).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifica a ACL. Remove a entrada correspondente (por prefixo de pubkey) se \"permissions\" for zero. Adiciona uma nova entrada se pubkey-hex tiver o comprimento total e não estiver na ACL. Atualiza a entrada por correspondência do prefixo de pubkey. Os bits de permissão variam consoante a função do firmware, mas os 2 bits mais baixos são: 0 (Convidado), 1 (Só leitura), 2 (Leitura e escrita), 3 (Admin)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Obtém o tipo de ponte: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Inicia o registo de pacotes no sistema de ficheiros.';

  @override
  String get repeater_cliHelpLogStop =>
      'Termina o registo de pacotes no sistema de ficheiros.';

  @override
  String get repeater_cliHelpLogErase =>
      'Apaga os registos de pacotes do sistema de ficheiros.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Mostra uma lista de outros nós repetidores ouvidos através de anúncios zero-hop. Cada linha é id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Remove a primeira entrada correspondente (por prefixo de pubkey (hex)) da lista de vizinhos.';

  @override
  String get repeater_cliHelpRegion =>
      '(só série) Lista todas as regiões definidas e as permissões Flood atuais.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'NOTA: esta é uma invocação especial de vários comandos. Cada comando seguinte é um nome de região (indentado com espaços para indicar a hierarquia do pai, com pelo menos um espaço). Termina ao enviar uma linha/comando em branco.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Procura a região com o prefixo de nome indicado (ou \"*\" para o scope global). Responde com \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Adiciona ou atualiza a definição de uma região com o nome indicado.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Remove a definição de uma região com o nome indicado. (tem de corresponder exatamente e não ter regiões filhas)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Define a permissão \'F\'lood para a região indicada. (\'*\' para o scope global/legado)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Remove a permissão \'F\'lood da região indicada. (NOTA: nesta fase NÃO é aconselhável usar isto no scope global/legado!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Responde com a região \'home\' atual. (Ainda não aplicada em lado nenhum, reservada para o futuro)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Define a região \'home\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Guarda a lista/mapa de regiões no armazenamento.';

  @override
  String get repeater_cliHelpGps =>
      'Indica o estado do gps. Com o gps desligado, responde apenas off; se ligado, responde com on, estado, fix, número de satélites';

  @override
  String get repeater_cliHelpGpsOnOff => 'Alterna o estado de energia do gps.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Sincroniza a hora do nó com o relógio do gps.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Define a posição do nó para as coordenadas do gps e guarda as preferências.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Indica a configuração de anúncio de localização do nó:\n- none: não incluir a localização nos anúncios\n- share: partilhar a localização gps (do SensorManager)\n- prefs: anunciar a localização guardada nas preferências';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Define a configuração de anúncio de localização.';

  @override
  String get repeater_commandsListTitle => 'Lista de comandos';

  @override
  String get repeater_commandsListNote =>
      'NOTA: para os vários comandos \"set ...\", existe também um comando \"get ...\".';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Frequência inválida (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 a 30 dBm';

  @override
  String get repeater_recvErrors => 'Erros de receção';

  @override
  String get room_postsStored => 'Publicações';

  @override
  String get room_postsPushed => 'Publicações enviadas';

  @override
  String get repeater_cliRegionLoadActive =>
      'Modo de carregamento de regiões: envie um nome de região por linha, indentado com espaços sob o respetivo pai (acrescente F após o nome para permitir Flood). As linhas não têm resposta. Envie uma linha vazia para terminar e depois \"region save\" para manter o resultado.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Linha de região, ou vazia para terminar';

  @override
  String get repeater_cliRegionLoadEnd => '(fim do carregamento de regiões)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Define uma cadeia de regiões num só comando: cada nome é adicionado sob o anterior; \"name,parent\" adiciona o nome e depois continua sob o pai indicado. Responde com a lista de regiões.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Define o número máximo de hops para reencaminhar pacotes Flood sem scope de região (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Define o número máximo de hops para reencaminhar anúncios Flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Mostra o número máximo de hops para pacotes Flood unscoped.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Mostra o número máximo de hops para anúncios Flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Alterna o ganho RX (LNA) do módulo front-end LoRa. As placas sem um respondem \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Alterna o ganho TX (PA) do módulo front-end LoRa. As placas sem um respondem \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Mostra se o ganho RX do módulo front-end LoRa está ativo.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Mostra se o ganho TX do módulo front-end LoRa está ativo.';

  @override
  String get repeater_bridgeNote =>
      'Só disponível em firmware compilado com ponte (RS232 ou ESP-NOW).';

  @override
  String get repeater_general => 'Geral';

  @override
  String get repeater_settingsCategory => 'Definições';

  @override
  String get repeater_bridge => 'Ponte';

  @override
  String get repeater_logging => 'Registo';

  @override
  String get repeater_neighborsRepeaterOnly => 'Vizinhos (só repetidor)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Gestão de regiões (só repetidor)';

  @override
  String get repeater_regionNote =>
      'Foram introduzidos comandos de região para gerir definições e permissões de regiões.';

  @override
  String get repeater_gpsManagement => 'Gestão de GPS';

  @override
  String get repeater_gpsNote =>
      'O comando gps foi introduzido para gerir tudo o que está relacionado com localização.';

  @override
  String get repeater_getCategory => 'Obter valores';

  @override
  String get repeater_powerMgmt => 'Gestão de energia';

  @override
  String get repeater_sensors => 'Sensores';

  @override
  String get repeater_cliHelpPowerOff =>
      'Desliga o dispositivo. (não se espera resposta)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Repõe o relógio para uma época conhecida e reinicia o dispositivo.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Envia um anúncio zero-hop (só vizinhos imediatos).';

  @override
  String get repeater_cliHelpStartOta =>
      'Inicia uma atualização de firmware over-the-air em placas compatíveis.';

  @override
  String get repeater_cliHelpTime =>
      'Define o relógio do dispositivo para o Unix epoch em segundos indicado. O relógio não pode andar para trás.';

  @override
  String get repeater_cliHelpBoard =>
      'Mostra o fabricante da placa / identificador de hardware.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Envia um pedido de descoberta de nós aos vizinhos próximos. (só repetidor)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Mostra se o modo de poupança de energia está ligado ou desligado.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Ativa ou desativa o modo de poupança de energia (onde suportado).';

  @override
  String get repeater_cliHelpErase =>
      '(Só série) Formata o sistema de ficheiros do dispositivo. Apaga todas as definições e contactos.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Define o duty cycle de transmissão máximo permitido, em percentagem (1-100). Ajusta internamente o fator de airtime.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Substitui a chave privada de identidade do dispositivo. É necessário reiniciar para aplicar. Gera uma nova chave pública.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(só SX126x) Alterna o ganho RX reforçado para maior sensibilidade com maior consumo de corrente.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Define o texto de contacto do proprietário incluído nos anúncios. Use \'|\' para novas linhas.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Define o tamanho do ID do nó usado nos anúncios deste repetidor: 0 = 1 byte (até 64 hops), 1 = 2 bytes (até 32 hops), 2 = 3 bytes (até 21 hops). 3 está reservado. Não afeta os tamanhos que são reencaminhados. Requer firmware v1.14+.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Define a sensibilidade da deteção de ciclos de encaminhamento: off, minimal, moderate ou strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Só série) Define rapidamente apenas a frequência. É necessário reiniciar. Prefira \"set radio\" para os parâmetros de rádio completos.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(só ponte ESPNow) Define o canal WiFi (1-14) usado pela ponte.';

  @override
  String get repeater_cliHelpGetName => 'Mostra o nome do nó configurado.';

  @override
  String get repeater_cliHelpGetRole =>
      'Mostra a função do firmware (Repetidor, Sala, etc.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Mostra a chave pública do dispositivo.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Só série) Mostra a chave privada do dispositivo. Trate-a como segredo.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Mostra se o reencaminhamento de pacotes (função de repetidor) está ligado ou desligado.';

  @override
  String get repeater_cliHelpGetTx => 'Mostra a potência TX atual em dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Mostra a frequência de rádio configurada em MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Mostra os parâmetros de rádio completos: frequência, largura de banda, spreading factor, coding rate.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(só SX126x) Mostra o estado do ganho RX reforçado.';

  @override
  String get repeater_cliHelpGetAf => 'Mostra o fator de airtime atual.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Mostra o duty cycle permitido atual em percentagem.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Mostra o limiar de interferência do canal em dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Mostra o intervalo de reset do AGC em segundos.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Mostra se o modo de ACK duplo está ligado (1) ou desligado (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Mostra se o acesso de convidado só de leitura é permitido.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Mostra o intervalo do anúncio local em minutos.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Mostra o intervalo do anúncio Flood em horas.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Mostra a palavra-passe de convidado configurada.';

  @override
  String get repeater_cliHelpGetLat => 'Mostra a latitude configurada.';

  @override
  String get repeater_cliHelpGetLon => 'Mostra a longitude configurada.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Mostra o valor base de rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Mostra o fator de txdelay do modo Flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Mostra o fator de txdelay do modo direto.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Mostra o número máximo de hops Flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Mostra o texto de contacto do proprietário.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Mostra o modo de tamanho do ID do nó usado nos anúncios (0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Mostra a sensibilidade da deteção de ciclos.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Só série) Lista as entradas de controlo de acesso de um repetidor.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Mostra se a ponte está ativada.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Mostra o atraso da ponte em ms.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Mostra se a ponte regista pacotes RX ou TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(só ponte RS232) Mostra o baud rate da ponte.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(só ponte ESPNow) Mostra o canal WiFi da ponte.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(só ponte ESPNow) Mostra o segredo partilhado da ponte.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(só NRF52) Mostra a versão do bootloader.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Mostra o multiplicador do ADC (escala da tensão da bateria).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Indica se a placa tem suporte de gestão de energia.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Mostra a fonte de energia atual: externa ou bateria.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Mostra os motivos do reset e do encerramento mais recentes.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Mostra a tensão da bateria no arranque em mV.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Lê uma definição de sensor personalizada pela chave.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Escreve uma definição de sensor personalizada.';

  @override
  String get repeater_cliHelpSensorList =>
      'Lista todas as definições de sensor personalizadas, paginadas a partir de um índice inicial opcional.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Mostra o scope de região predefinido atual.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Define o scope de região predefinido. Use \"<null>\" para limpar.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Lista as regiões que permitem tráfego Flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Lista as regiões que negam tráfego Flood.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Só série) Mostra estatísticas ao nível dos pacotes.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Só série) Mostra estatísticas do rádio.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Só série) Mostra estatísticas do núcleo do firmware.';

  @override
  String get telemetry_receivedData => 'Dados de telemetria recebidos';

  @override
  String get telemetry_requestTimeout => 'O pedido de telemetria expirou.';

  @override
  String get telemetry_noData => 'Sem dados de telemetria disponíveis.';

  @override
  String get telemetryProfile_title => 'Etiquetas de telemetria';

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
      'Firmware ainda não lido. É lido depois de iniciar sessão como administrador.';

  @override
  String get telemetryProfile_automatic => 'Automático';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'Corresponde a este firmware: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch =>
      'Nenhum perfil corresponde a este firmware';

  @override
  String get telemetryProfile_none => 'Nenhum';

  @override
  String get telemetryProfile_noneSubtitle => 'Etiquetas simples dos canais';

  @override
  String get telemetryProfile_empty =>
      'Ainda não há perfis de etiquetas: Abrir ficheiro ou Colar JSON';

  @override
  String get telemetryProfile_importFile => 'Abrir ficheiro';

  @override
  String telemetryProfile_importFailed(String error) {
    return 'Não foi possível importar: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'Guardar ficheiro';

  @override
  String telemetryProfile_saved(String file) {
    return '$file guardado';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return 'Não foi possível guardar: $error';
  }

  @override
  String get telemetryProfile_import => 'Colar JSON';

  @override
  String get telemetryProfile_importHint =>
      'Cole um perfil de etiquetas de telemetria (JSON)';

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
  String get telemetryProfile_remove => 'Remover perfil importado';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (o sensor enviou $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'Canal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Bateria';

  @override
  String get telemetry_voltageLabel => 'Tensão';

  @override
  String get telemetry_mcuTemperatureLabel => 'Temperatura da MCU';

  @override
  String get telemetry_temperatureLabel => 'Temperatura';

  @override
  String get telemetry_currentLabel => 'Corrente';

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
  String get telemetry_digitalOutputLabel => 'Saída digital';

  @override
  String get telemetry_analogInputLabel => 'Entrada analógica';

  @override
  String get telemetry_analogOutputLabel => 'Saída analógica';

  @override
  String get telemetry_genericLabel => 'Sensor genérico';

  @override
  String get telemetry_luminosityLabel => 'Luminosidade';

  @override
  String get telemetry_presenceLabel => 'Presença';

  @override
  String get telemetry_humidityLabel => 'Humidade';

  @override
  String get telemetry_accelerometerLabel => 'Acelerómetro';

  @override
  String get telemetry_pressureLabel => 'Pressão';

  @override
  String get telemetry_altitudeLabel => 'Altitude';

  @override
  String get telemetry_frequencyLabel => 'Frequência';

  @override
  String get telemetry_percentageLabel => 'Percentagem';

  @override
  String get telemetry_concentrationLabel => 'Concentração';

  @override
  String get telemetry_powerLabel => 'Potência';

  @override
  String get telemetry_distanceLabel => 'Distância';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Direção';

  @override
  String get telemetry_timeLabel => 'Hora';

  @override
  String get telemetry_gyrometerLabel => 'Giroscópio';

  @override
  String get telemetry_colourLabel => 'Cor';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Interruptor';

  @override
  String get telemetry_polylineLabel => 'Polilinha';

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
  String get telemetry_error => 'Não foi possível obter os dados';

  @override
  String get neighbors_receivedData => 'Dados de vizinhos recebidos';

  @override
  String get neighbors_requestTimedOut => 'O pedido de vizinhos expirou.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Erro ao carregar vizinhos: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Vizinhos do repetidor';

  @override
  String get neighbors_noData => 'Sem dados de vizinhos disponíveis.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Desconhecido $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Ouvido: há $time';
  }

  @override
  String get neighbors_tabList => 'Lista';

  @override
  String get neighbors_tabMap => 'Mapa';

  @override
  String get neighbors_discoverTooltip => 'Enviar pedido de descoberta';

  @override
  String get neighbors_discoverySent =>
      'Pedido de descoberta enviado ao repetidor.';

  @override
  String neighbors_discoveryFailed(String error) {
    return 'Falha na descoberta: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'Apagar todos os vizinhos';

  @override
  String get neighbors_eraseConfirm =>
      'Isto remove todos os vizinhos do repetidor. Voltarão a aparecer à medida que os anúncios forem recebidos.';

  @override
  String get neighbors_erased => 'Todos os vizinhos foram apagados.';

  @override
  String neighbors_eraseFailed(String error) {
    return 'Falha ao apagar os vizinhos: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$fetched de $total obtidos';
  }

  @override
  String get neighbors_retryRemaining => 'Repetir os restantes';

  @override
  String get neighbors_mapNoNeighborLocations =>
      'Nenhum vizinho tem localização para mostrar no mapa.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '$count vizinhos sem localização ocultos.';
  }

  @override
  String get channelPath_title => 'Caminho do pacote';

  @override
  String get channelPath_viewMap => 'Ver mapa';

  @override
  String get channelPath_otherObservedPaths => 'Outros caminhos observados';

  @override
  String get channelPath_repeaterHops => 'Hops de repetidores';

  @override
  String get channelPath_noHopDetails =>
      'Os detalhes dos hops não são fornecidos para este pacote.';

  @override
  String get channelPath_tooLongForRoute =>
      'Esta mensagem era demasiado longa para o rádio comunicar o respetivo caminho.';

  @override
  String get channelPath_loadingOnlineMap =>
      'A carregar a localização dos repetidores do mapa online...';

  @override
  String get channelPath_messageDetails => 'Detalhes da mensagem';

  @override
  String get channelPath_senderLabel => 'Remetente';

  @override
  String get channelPath_timeLabel => 'Hora';

  @override
  String get channelPath_repeatsLabel => 'Repetições';

  @override
  String channelPath_pathLabel(int index) {
    return 'Caminho $index';
  }

  @override
  String get channelPath_observedLabel => 'Observado';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Caminho observado $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Sem dados de localização';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Desconhecido';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Direto';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 de $total hops';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed de $total hops';
  }

  @override
  String get channelPath_mapTitle => 'Mapa do caminho';

  @override
  String get channelPath_noRepeaterLocations =>
      'Sem localizações de repetidores disponíveis para este caminho.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Caminho $index (principal)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Caminho';

  @override
  String get channelPath_observedPathHeader => 'Caminho observado';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Sem detalhes de hops disponíveis para este pacote.';

  @override
  String get channelPath_unknownRepeater => 'Repetidor desconhecido';

  @override
  String get community_title => 'Comunidade';

  @override
  String get community_create => 'Criar comunidade';

  @override
  String get community_createDesc =>
      'Crie uma nova comunidade e partilhe-a por código QR.';

  @override
  String get community_join => 'Entrar';

  @override
  String get community_joinTitle => 'Entrar na comunidade';

  @override
  String community_joinConfirmation(String name) {
    return 'Quer entrar na comunidade \"$name\"?';
  }

  @override
  String get community_scanQr => 'Ler QR da comunidade';

  @override
  String get community_scanInstructions =>
      'Aponte a câmara a um código QR de comunidade';

  @override
  String get community_showQr => 'Mostrar código QR';

  @override
  String get community_publicChannel => 'Público da comunidade';

  @override
  String get community_hashtagChannel => 'Hashtag da comunidade';

  @override
  String get community_name => 'Nome da comunidade';

  @override
  String get community_enterName => 'Introduza o nome da comunidade';

  @override
  String community_created(String name) {
    return 'Comunidade \"$name\" criada';
  }

  @override
  String community_joined(String name) {
    return 'Entrou na comunidade \"$name\"';
  }

  @override
  String get community_qrTitle => 'Partilhar comunidade';

  @override
  String community_qrInstructions(String name) {
    return 'Leia este código QR para entrar em \"$name\"';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Os canais de hashtag da comunidade só estão acessíveis aos membros da comunidade';

  @override
  String get community_invalidQrCode => 'Código QR de comunidade inválido';

  @override
  String get community_alreadyMember => 'Já é membro';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Já é membro de \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Adicionar canal público da comunidade';

  @override
  String get community_addPublicChannelHint =>
      'Adicionar automaticamente o canal público desta comunidade';

  @override
  String get community_noCommunities =>
      'Ainda não entrou em nenhuma comunidade';

  @override
  String get community_scanOrCreate =>
      'Leia um código QR ou crie uma comunidade para começar';

  @override
  String get community_manageCommunities => 'Gerir comunidades';

  @override
  String get community_delete => 'Sair da comunidade';

  @override
  String community_deleteConfirm(String name) {
    return 'Sair de \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Isto também elimina $count canal/canais e as respetivas mensagens.';
  }

  @override
  String community_deleted(String name) {
    return 'Saiu da comunidade \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Regenerar segredo';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Regenerar a chave secreta de \"$name\"? Todos os membros terão de ler o novo código QR para continuar a comunicar.';
  }

  @override
  String get community_regenerate => 'Regenerar';

  @override
  String community_secretRegenerated(String name) {
    return 'Segredo regenerado para \"$name\"';
  }

  @override
  String get community_updateSecret => 'Atualizar segredo';

  @override
  String community_secretUpdated(String name) {
    return 'Segredo atualizado para \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Leia o novo código QR para atualizar o segredo de \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Adicionar hashtag da comunidade';

  @override
  String get community_addHashtagChannelDesc =>
      'Adicionar um canal de hashtag para esta comunidade';

  @override
  String get community_selectCommunity => 'Selecionar comunidade';

  @override
  String get community_regularHashtag => 'Hashtag normal';

  @override
  String get community_regularHashtagDesc =>
      'Hashtag pública (qualquer pessoa pode entrar)';

  @override
  String get community_communityHashtag => 'Hashtag da comunidade';

  @override
  String get community_communityHashtagDesc =>
      'Privada para membros da comunidade';

  @override
  String community_forCommunity(String name) {
    return 'Para $name';
  }

  @override
  String get listFilter_tooltip => 'Filtrar e ordenar';

  @override
  String get listFilter_sortBy => 'Ordenar por';

  @override
  String get listFilter_latestMessages => 'Últimas mensagens';

  @override
  String get listFilter_heardRecently => 'Ouvidos recentemente';

  @override
  String get listFilter_az => 'A-Z';

  @override
  String get listFilter_filters => 'Filtros';

  @override
  String get listFilter_all => 'Todos';

  @override
  String get listFilter_favorites => 'Favoritos';

  @override
  String get listFilter_addToFavorites => 'Adicionar aos favoritos';

  @override
  String get listFilter_removeFromFavorites => 'Remover dos favoritos';

  @override
  String get listFilter_users => 'Utilizadores';

  @override
  String get listFilter_repeaters => 'Repetidores';

  @override
  String get listFilter_roomServers => 'Salas';

  @override
  String get listFilter_unreadOnly => 'Só não lidas';

  @override
  String get listFilter_newGroup => 'Novo grupo';

  @override
  String get pathTrace_you => 'Eu';

  @override
  String get pathTrace_failed => 'O trace do caminho falhou.';

  @override
  String get pathTrace_notAvailable => 'Trace do caminho indisponível.';

  @override
  String get pathTrace_refreshTooltip => 'Atualizar trace do caminho.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Falta a localização num ou mais hops!';

  @override
  String get pathTrace_clearTooltip => 'Limpar caminho.';

  @override
  String get losSelectStartEnd =>
      'Selecione os nós inicial e final para o LOS.';

  @override
  String losRunFailed(String error) {
    return 'A verificação de linha de vista falhou: $error';
  }

  @override
  String get losClearAllPoints => 'Limpar todos os pontos';

  @override
  String get losRunToViewElevationProfile =>
      'Execute o LOS para ver o perfil de elevação';

  @override
  String get losMenuTitle => 'Menu LOS';

  @override
  String get losMenuSubtitle =>
      'Toque nos nós ou prima longamente o mapa para pontos personalizados';

  @override
  String get losShowDisplayNodes => 'Mostrar nós no mapa';

  @override
  String get losCustomPoints => 'Pontos personalizados';

  @override
  String losCustomPointLabel(int index) {
    return 'Personalizado $index';
  }

  @override
  String get losPointA => 'Ponto A';

  @override
  String get losPointB => 'Ponto B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antena A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antena B: $value $unit';
  }

  @override
  String get losRun => 'Executar LOS';

  @override
  String get losNoElevationData => 'Sem dados de elevação';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, LOS livre, folga mín. $clearance $heightUnit';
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
  String get losStatusChecking => 'LOS: a verificar...';

  @override
  String get losStatusNoData => 'LOS: sem dados';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total livres, $blocked bloqueados, $unknown desconhecidos';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Dados de elevação indisponíveis para uma ou mais amostras.';

  @override
  String get losErrorInvalidInput =>
      'Pontos/dados de elevação inválidos para o cálculo do LOS.';

  @override
  String get losRenameCustomPoint => 'Mudar o nome do ponto personalizado';

  @override
  String get losPointName => 'Nome do ponto';

  @override
  String get losShowPanelTooltip => 'Mostrar painel LOS';

  @override
  String get losHidePanelTooltip => 'Esconder painel LOS';

  @override
  String get losElevationAttribution =>
      'Dados de elevação: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Horizonte rádio';

  @override
  String get losLegendLosBeam => 'Feixe LOS';

  @override
  String get losLegendTerrain => 'Terreno';

  @override
  String get losBlockedSpotsTitle => 'Pontos bloqueados';

  @override
  String get losBlockedSpotsHint =>
      'Toque num ponto bloqueado para o destacar no mapa.';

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
  String get losSelectedObstructionTitle => 'Obstrução selecionada';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Bloqueado por $obstruction $heightUnit, a $distanceFromA de A e a $distanceFromB de B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frequência';

  @override
  String get losFrequencyInfoTooltip => 'Ver detalhes do cálculo';

  @override
  String get losFrequencyDialogTitle => 'Cálculo do horizonte rádio';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'A partir de k=$baselineK a $baselineFreq MHz, o cálculo ajusta o fator k para a banda atual de $frequencyMHz MHz, que define o limite do horizonte rádio curvo.';
  }

  @override
  String get contacts_pathTrace => 'Trace do caminho';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Trace do caminho até ao repetidor';

  @override
  String get contacts_repeaterPing => 'Ping ao repetidor';

  @override
  String get contacts_roomPathTrace => 'Trace do caminho até à sala';

  @override
  String get contacts_roomPing => 'Ping à sala';

  @override
  String get contacts_chatTraceRoute => 'Rota do trace do caminho';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Trace da rota para $name';
  }

  @override
  String get contacts_clipboardEmpty => 'A área de transferência está vazia.';

  @override
  String get contacts_clipboardReadFailed =>
      'Não foi possível ler a área de transferência. Permita o acesso à área de transferência no browser e tente novamente.';

  @override
  String get contacts_invalidAdvertFormat => 'Dados de contacto inválidos';

  @override
  String get contacts_contactImported => 'O contacto foi importado.';

  @override
  String get contacts_contactImportFailed => 'Falha ao importar o contacto.';

  @override
  String get discoveredContacts_export => 'Exportar contactos descobertos';

  @override
  String get discoveredContacts_import => 'Importar contactos descobertos';

  @override
  String discoveredContacts_exported(String path) {
    return 'Contactos descobertos exportados para $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Falha ao exportar contactos descobertos: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Importados $count contactos descobertos.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Nenhum contacto encontrado no ficheiro de importação.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Importados $imported contactos descobertos. Ignorados $skipped já conhecidos e $invalid entradas ilegíveis.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'O ficheiro não é uma exportação de contactos descobertos.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'O ficheiro de importação é demasiado grande (máximo $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Falha ao importar contactos descobertos: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Anúncio Zero Hop';

  @override
  String get contacts_floodAdvert => 'Anúncio Flood';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Copiar anúncio para a área de transferência';

  @override
  String get contacts_addContactFromClipboard =>
      'Adicionar contacto da área de transferência';

  @override
  String get contacts_scanQrCode => 'Ler código QR';

  @override
  String get contacts_scanQrInstructions =>
      'Aponte a câmara a um código QR de contacto MeshCore';

  @override
  String get contacts_qrFromGallery => 'Ler QR da galeria';

  @override
  String get contacts_noQrCodeFound =>
      'Nenhum código QR encontrado na imagem selecionada.';

  @override
  String get contacts_qrGalleryFailed => 'Não foi possível abrir a galeria.';

  @override
  String get contacts_ShareContact =>
      'Copiar contacto para a área de transferência';

  @override
  String get contacts_ShareContactZeroHop => 'Partilhar contacto por anúncio';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Contacto enviado por anúncio.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Falha ao enviar o contacto.';

  @override
  String get contacts_contactAdvertCopied =>
      'Anúncio copiado para a área de transferência.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Falha ao copiar o anúncio para a área de transferência.';

  @override
  String get notification_activityTitle => 'Atividade MeshCore';

  @override
  String get notification_lowBatteryTitle => 'Bateria fraca';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'A bateria de $deviceName está em $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mensagens',
      one: 'mensagem',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mensagens de canal',
      one: 'mensagem de canal',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'novos nós',
      one: 'novo nó',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Novo $contactType descoberto';
  }

  @override
  String get notification_receivedNewMessage => 'Nova mensagem recebida';

  @override
  String get notification_sharedLocation => 'Partilhou uma localização';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Partilhou uma localização: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reagiu com $emoji';
  }

  @override
  String get notification_sentGif => 'Enviou um GIF';

  @override
  String get notification_sentImage => 'Enviou uma imagem';

  @override
  String get notification_actionReply => 'Responder';

  @override
  String get notification_actionMarkRead => 'Marcar como lida';

  @override
  String get notification_actionMuteChannel => 'Silenciar canal';

  @override
  String get notification_replyHint => 'Mensagem';

  @override
  String get notification_you => 'Eu';

  @override
  String get notification_replyFailedTitle => 'Resposta não enviada';

  @override
  String get notification_replyNotConnected =>
      'Sem ligação a um rádio. Volte a ligar no MeshCore Open e envie novamente a resposta.';

  @override
  String get notification_replyTooLong =>
      'A resposta é demasiado longa para ser enviada a partir de uma notificação. Envie-a a partir do MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Esta conversa já não está no rádio ligado.';

  @override
  String get notification_replySendFailed =>
      'A resposta pode não ter sido enviada. Verifique no MeshCore Open e tente novamente.';

  @override
  String get notification_replyAppNotRunning =>
      'O MeshCore Open não está em execução. Abra-o e envie novamente a resposta.';

  @override
  String get export_messagesTitle => 'Mensagens';

  @override
  String get export_messagesDescription =>
      'Mensagens marcadas, guardadas como ficheiro Markdown.';

  @override
  String get export_locationsTitle => 'Localizações de contactos';

  @override
  String get export_locationsDescription =>
      'Contactos com localização conhecida, guardados como ficheiro GPX para aplicações de mapas.';

  @override
  String get settings_exportBookmarks => 'Marcadores';

  @override
  String get settings_exportBookmarksSuccess => 'Marcadores exportados.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Não há marcadores para exportar.';

  @override
  String get settings_gpxExportRepeaters => 'Repetidores e salas';

  @override
  String get settings_gpxExportContacts => 'Utilizadores / Companions';

  @override
  String get settings_gpxExportAll => 'Todos os contactos';

  @override
  String get settings_gpxExportSuccess => 'Ficheiro GPX exportado com sucesso.';

  @override
  String get settings_gpxExportNoContacts => 'Sem contactos para exportar.';

  @override
  String get settings_gpxExportError => 'Ocorreu um erro ao exportar.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Localizações de repetidores e salas';

  @override
  String get settings_gpxExportChat => 'Localizações de companions';

  @override
  String get settings_gpxExportAllContacts =>
      'Localizações de todos os contactos';

  @override
  String get settings_gpxExportShareText =>
      'Dados do mapa exportados do meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'Exportação de dados do mapa GPX do meshcore-open';

  @override
  String get snrIndicator_lastSeen => 'Visto pela última vez';

  @override
  String get snrIndicator_unknownRepeater => 'Repetidor desconhecido';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Este repetidor ainda não está nos seus contactos. O nome, a localização e as opções aparecem quando o seu rádio receber o respetivo anúncio.';

  @override
  String get contactsSettings_title => 'Definições de contactos';

  @override
  String get contactsSettings_autoAddTitle =>
      'Adicionar contactos automaticamente';

  @override
  String get contactsSettings_autoAddDescription =>
      'Adiciona aos contactos do rádio os nós destes tipos ouvidos pela primeira vez. Os restantes podem ser adicionados mais tarde em Contactos descobertos.';

  @override
  String get contactsSettings_otherTitle => 'Limites das listas de contactos';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Utilizadores';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Repetidores';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'Salas';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Sensores';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Substituir o mais antigo';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Quando a lista de contactos do rádio estiver cheia, substitui o contacto mais antigo que não seja favorito.';

  @override
  String get contactsSettings_hopLimit => 'Limite de hops';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (apenas direto)',
      zero: 'Sem limite',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'O rádio só adiciona automaticamente contactos com menos hops do que este valor. Todos continuam a ser guardados em Contactos descobertos.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Limitar contactos descobertos';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'A app limita a lista \"Contactos descobertos\" a $limit entradas. Ao atingir o limite, os contactos mais antigos são removidos. Desative para remover o limite.';
  }

  @override
  String get discoveredContacts_Title => 'Contactos descobertos';

  @override
  String get discoveredContacts_noMatching => 'Sem contactos correspondentes';

  @override
  String get discoveredContacts_searchHint => 'Pesquisar contactos descobertos';

  @override
  String get discoveredContacts_contactAdded => 'Contacto adicionado';

  @override
  String get discoveredContacts_addContact => 'Adicionar contacto';

  @override
  String get discoveredContacts_copyContact =>
      'Copiar contacto para a área de transferência';

  @override
  String get discoveredContacts_deleteContact => 'Eliminar contacto descoberto';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Eliminar todos os contactos descobertos';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Tem a certeza de que quer eliminar todos os contactos descobertos?';

  @override
  String get discoveredContacts_scan => 'Procurar nós próximos';

  @override
  String get discoveredContacts_scanTitle => 'Nós próximos';

  @override
  String get discoveredContacts_scanExplanation =>
      'Pede aos nós ao alcance direto do rádio que se identifiquem. Repetidores e sensores respondem. Salas e companions normalmente não.';

  @override
  String get discoveredContacts_scanning => 'A procurar…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nós encontrados',
      one: '1 nó encontrado',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Nenhum nó respondeu. Os repetidores limitam a frequência das respostas, por isso tente novamente dentro de um minuto.';

  @override
  String get discoveredContacts_scanAgain => 'Procurar novamente';

  @override
  String get discoveredContacts_scanFailed =>
      'Não foi possível enviar o pedido de procura.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Sinal $snr dB · ouviram-nos a $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Já está nos contactos';

  @override
  String get discoveredContacts_scanNameLater =>
      'O nome aparece após o próximo anúncio';

  @override
  String get chat_sendCooldown =>
      'Aguarde um momento antes de enviar novamente.';

  @override
  String get appSettings_jumpToOldestUnread => 'Ir para a mais antiga não lida';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Ao abrir uma conversa com mensagens não lidas, desloca para a primeira não lida em vez da mais recente.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Obter definições do repetidor automaticamente';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Pede todas as definições ao abrir as definições de um repetidor. Cada uma é um pedido separado por LoRa, por isso é lento e consome airtime. Quando desativado, toque em Atualizar tudo ou atualize secções individuais.';

  @override
  String get appSettings_languageHu => 'Húngaro';

  @override
  String get appSettings_languageJa => 'Japonês';

  @override
  String get appSettings_languageKo => 'Coreano';

  @override
  String get radioStats_tooltip => 'Estatísticas do rádio e da mesh';

  @override
  String get radioStats_screenTitle => 'Estatísticas do rádio';

  @override
  String get radioStats_sectionSignal => 'Sinal';

  @override
  String get radioStats_sectionAirtime => 'Airtime';

  @override
  String get radioStats_firmwareTooOld =>
      'As estatísticas do rádio requerem firmware companion v1.11 ou superior.';

  @override
  String get radioStats_waiting => 'A aguardar dados…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Ruído de fundo: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'A obter estatísticas do rádio…';

  @override
  String get radioStats_settingsTile => 'Estatísticas do rádio';

  @override
  String get translation_title => 'Tradução';

  @override
  String get imageMessages_enableTitle => 'Ativar mensagens de imagem';

  @override
  String get imageMessages_enableSubtitle =>
      'Envie imagens pela mesh. Requer a transferência única de um modelo de imagem.';

  @override
  String get imageMessages_modelSectionTitle => 'Modelo de imagem';

  @override
  String get imageMessages_downloadModel => 'Transferir';

  @override
  String get imageMessages_cancelDownload => 'Cancelar';

  @override
  String get imageMessages_removeModel => 'Remover modelo';

  @override
  String get imageMessages_modelReady => 'Pronto';

  @override
  String get imageMessages_modelNotPublished =>
      'Ainda não publicado — esta versão não o consegue transferir.';

  @override
  String get imageMessages_downloadFailed =>
      'Não foi possível transferir o modelo de imagem.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Processar imagens automaticamente';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstrói cada imagem assim que chega. Usa cerca de 2 GB de memória durante um segundo de cada vez; deixe desativado para reconstruir com um toque.';

  @override
  String get translation_enableTitle => 'Ativar tradução';

  @override
  String get translation_enableSubtitle =>
      'Traduz as mensagens recebidas e permite a tradução antes de enviar.';

  @override
  String get translation_composerTitle => 'Traduzir antes de enviar';

  @override
  String get translation_composerSubtitle =>
      'Controla o estado predefinido do ícone de tradução no campo de mensagem.';

  @override
  String get translation_autoIncomingTitle =>
      'Traduzir mensagens recebidas automaticamente';

  @override
  String get translation_autoIncomingSubtitle =>
      'Traduz automaticamente as mensagens nas notificações e nas conversas ou canais.';

  @override
  String get translation_translateMessage => 'Traduzir mensagem';

  @override
  String get translation_targetLanguage => 'Língua de destino';

  @override
  String get translation_useAppLanguage => 'Usar a língua da app';

  @override
  String get translation_downloadedModelLabel => 'Modelo transferido';

  @override
  String get translation_presetModelLabel => 'Modelo Hugging Face predefinido';

  @override
  String get translation_manualUrlLabel => 'URL manual do modelo';

  @override
  String get translation_downloadModel => 'Transferir modelo';

  @override
  String get translation_downloading => 'A transferir...';

  @override
  String get translation_working => 'A processar...';

  @override
  String get translation_stop => 'Parar';

  @override
  String get translation_mergingChunks =>
      'A juntar as partes transferidas no ficheiro final...';

  @override
  String get translation_downloadedModels => 'Modelos transferidos';

  @override
  String get translation_deleteModel => 'Eliminar modelo';

  @override
  String get translation_modelDownloaded => 'Modelo de tradução transferido.';

  @override
  String get translation_downloadStopped => 'Transferência parada.';

  @override
  String translation_downloadFailed(String error) {
    return 'Falha na transferência: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Introduza primeiro o URL de um modelo.';

  @override
  String get scanner_linuxPairingShowPin => 'Mostrar PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Esconder PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'PIN de emparelhamento Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Introduza o PIN de $deviceName (deixe em branco se não tiver).';
  }

  @override
  String get translation_messageTranslation => 'Tradução de mensagens';

  @override
  String get translation_translateBeforeSending => 'Traduzir antes de enviar';

  @override
  String get translation_composerEnabledHint =>
      'As mensagens serão traduzidas antes de serem enviadas.';

  @override
  String get translation_composerDisabledHint =>
      'As mensagens são enviadas na língua em que foram escritas.';

  @override
  String translation_translateTo(String language) {
    return 'Traduzir para $language';
  }

  @override
  String get translation_translationOptions => 'Opções de tradução';

  @override
  String get translation_systemLanguage => 'Língua do sistema';

  @override
  String get background_serviceTitle => 'MeshCore em execução';

  @override
  String get background_serviceText => 'A manter a ligação ao rádio';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name eliminado';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Falha ao eliminar: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Falha ao atualizar o canal: $error';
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
  String get contact_typeUnknown => 'Desconhecido';

  @override
  String get map_zoomIn => 'Aumentar zoom';

  @override
  String get map_zoomOut => 'Diminuir zoom';

  @override
  String get map_centerMap => 'Centrar mapa';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS confirmado';

  @override
  String get pathTrace_legendInferred => 'Posição inferida';

  @override
  String get pathMap_viewSingle => 'Individual';

  @override
  String get pathMap_viewCombined => 'Combinado';

  @override
  String get pathMap_play => 'Reproduzir';

  @override
  String get pathMap_pause => 'Pausar';

  @override
  String get pathMap_replay => 'Repetir';

  @override
  String get pathMap_stepBack => 'Hop anterior';

  @override
  String get pathMap_stepForward => 'Hop seguinte';

  @override
  String get pathMap_animationOn => 'Mostrar animação do pacote';

  @override
  String get pathMap_animationOff => 'Esconder animação do pacote';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Hop $current de $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Caminhos observados: $count';
  }

  @override
  String get pathMap_primary => 'Principal';

  @override
  String pathMap_alternate(int index) {
    return 'Alt. $index';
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
  String get pathMap_legendShared => 'Segmento partilhado';

  @override
  String get pathMap_legendEstimated => 'Segmento estimado';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Usado por $count caminhos';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops sem localização — o caminho mostrado é parcial',
      one: '1 hop sem localização — o caminho mostrado é parcial',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Mostrar todos';

  @override
  String get pathMap_hidePath => 'Esconder caminho';

  @override
  String get pathMap_showPath => 'Mostrar caminho';

  @override
  String get pathMap_collapsePanel => 'Recolher painel';

  @override
  String get pathMap_expandPanel => 'Expandir painel';

  @override
  String get pathMap_expandHopList => 'Expandir lista de hops';

  @override
  String get pathMap_showMap => 'Mostrar mapa';

  @override
  String get pathMap_noLocation => 'Sem localização';

  @override
  String get pathMap_followPacket => 'Fixar vista no pacote';

  @override
  String get pathMap_unfollowPacket => 'Libertar vista do pacote';

  @override
  String get imageSend_title => 'Enviar imagem';

  @override
  String get imageSend_cropNote =>
      'Redimensionada para 512 × 512 · proporção não mantida';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Comprimida para cerca de $bytes bytes. O modelo do recetor reconstrói-a, por isso os detalhes serão diferentes.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'O que os destinatários veem';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Este dispositivo não consegue pré-visualizar a reconstrução.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repetido $count vezes',
      one: 'repetido uma vez',
      zero: 'nenhum repetidor ouviu',
    );
    return 'Pacote $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repetido $count vezes',
      one: 'repetido uma vez',
      zero: 'nenhum repetidor ouviu',
    );
    return 'Pacote de recuperação: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'A preparar a pré-visualização…';

  @override
  String get imageSend_tryAnother => 'Tentar outra versão';

  @override
  String get imageSend_versionsHint =>
      'Cada versão é reconstruída de forma ligeiramente diferente. Escolha a que mais se parece com a sua fotografia.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Versão $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pacotes',
      one: '1 pacote',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'O modelo de imagem ainda não foi transferido. Transfira-o nas Definições para enviar imagens.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'No ar';

  @override
  String get imageSend_quality => 'Qualidade';

  @override
  String get imageSend_qualityStandard => 'Normal';

  @override
  String get imageSend_qualityHigh => 'Alta';

  @override
  String get imageSend_packetsLabel => 'Pacotes';

  @override
  String get imageSend_airtimeLabel => 'Tempo no ar';

  @override
  String get imageSend_sizeLabel => 'Carga útil';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pacotes',
      one: 'pacote',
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
  String get imageSend_radioUnknownTitle => 'Definições do rádio desconhecidas';

  @override
  String get imageSend_radioUnknownBody =>
      'Ligue a um dispositivo para calcular o tempo no ar.';

  @override
  String get imageSend_longSendTitle => 'Transmissão longa';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Isto vai ocupar o canal durante cerca de $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Encaminhamento Flood: todos os repetidores ao alcance retransmitem cada pacote, por isso o canal fica ocupado mais tempo do que isto.';

  @override
  String get imageSend_parityTitle => 'Adicionar pacote de recuperação';

  @override
  String get imageSend_paritySubtitle =>
      'Um pacote extra. As mensagens de grupo não têm confirmação, por isso isto permite ao recetor reconstruir a imagem se se perder um único pacote.';

  @override
  String get imageSend_send => 'Enviar';

  @override
  String get imageSend_cancel => 'Cancelar';

  @override
  String get imageSend_encodeFailed =>
      'Não foi possível codificar esta imagem.';

  @override
  String get imageSend_codecDownloading =>
      'O modelo de imagem ainda está a ser transferido.';

  @override
  String get imageSend_codecUnavailable =>
      'O envio de imagens não está disponível neste dispositivo.';

  @override
  String get imageSend_codecDisabled =>
      'As mensagens de imagem estão desativadas nas definições.';

  @override
  String get imageSend_deviceUnsupported =>
      'Este rádio não consegue enviar pacotes de imagem. Ligue um dispositivo com firmware companion 13 ou superior.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'As imagens viajam como dados de grupo, por isso só podem ser enviadas para um canal — não numa mensagem direta.';

  @override
  String get imageSend_tooLarge =>
      'Essa imagem foi codificada em mais pacotes do que o formato da mesh permite.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pacotes',
      one: 'pacote',
    );
    return 'Imagem enviada em $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Não foi possível enviar a imagem: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'A enviar imagem — pacote $sent de $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nó $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received de $total pacotes';
  }

  @override
  String get receivedImage_queued => 'A aguardar descodificação';

  @override
  String get receivedImage_tapToDecode => 'Toque para descodificar';

  @override
  String get receivedImage_decoding => 'A reconstruir… cerca de 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Imagem incompleta — chegaram $received de $total pacotes';
  }

  @override
  String get receivedImage_corrupt => 'Não foi possível reconstruir a imagem';

  @override
  String get receivedImage_decoderMissing =>
      'Imagem recebida — a descodificação de imagens está desativada';

  @override
  String get receivedImage_evicted => 'A imagem já não está guardada';

  @override
  String get receivedImage_retry => 'Tentar novamente';

  @override
  String get receivedImage_decodeAgain => 'Descodificar novamente';

  @override
  String get receivedImage_openSettings => 'Configurar';

  @override
  String get receivedImage_tapToProcess => 'Toque para processar';

  @override
  String get receivedImage_save => 'Guardar imagem';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Reconstruída por IA a partir de $bytes bytes; os detalhes finos são gerados, não transmitidos.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Reconstruída por IA';

  @override
  String get receivedImage_packetInfo => 'Info do pacote';

  @override
  String get receivedImage_parityRecovered =>
      'Um pacote foi reconstruído a partir do pacote de recuperação.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Reconstruída em $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Não foi possível guardar a imagem';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'pacotes',
      one: 'pacote',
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
    return 'Mais de 158 bytes: enviada no máximo $count vezes';
  }

  @override
  String get reviewMode_dialogTitle => 'Entrar no modo de revisão?';

  @override
  String get reviewMode_dialogBody =>
      'O modo de revisão liga a um rádio simulado com contactos, canais e mensagens de exemplo. Não é necessário um rádio real.';

  @override
  String get reviewMode_confirm => 'Entrar';

  @override
  String get reviewMode_cancel => 'Cancelar';

  @override
  String get reviewMode_banner => 'Modo de revisão — dados simulados';

  @override
  String get reviewMode_sendTest => 'Enviar mensagem de teste';

  @override
  String get reviewMode_testSent => 'Uma mensagem de teste chegará em breve.';

  @override
  String get reviewMode_exit => 'Sair';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Não foi possível iniciar o modo de revisão: $error';
  }

  @override
  String get channels_waitForSync =>
      'Os canais ainda estão a ser carregados do rádio. Tente novamente quando a sincronização terminar.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'O nome é demasiado longo (máx. $maxBytes bytes).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: introduza um valor';
  }

  @override
  String get repeater_floodMaxAdvert => 'Máx. hops de flood de anúncios';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Máximo de hops que um anúncio em flood pode percorrer (0-64, predefinição 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Máx. hops de flood unscoped';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Máximo de hops para floods sem scope de região (0-64, predefinição 64). Um valor baixo, como 3, mantém local o tráfego unscoped.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Igual ao máx. de flood';

  @override
  String get repeater_rxDelay => 'Atraso de receção';

  @override
  String get repeater_rxDelayHelper =>
      'Retém pacotes flood ouvidos com sinal fraco antes de os reencaminhar, para que os caminhos de sinal forte passem primeiro e se enviem menos duplicados (0-20, 0 desativa).';

  @override
  String get repeater_cad => 'Deteção de atividade no canal';

  @override
  String get repeater_cadHelper =>
      'Escuta atividade antes de transmitir e aguarda enquanto o canal estiver ocupado. Funciona em conjunto com o limiar de interferência.';

  @override
  String get repeater_adcMultiplier => 'Calibração da tensão da bateria';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplicador da leitura da tensão da bateria (0-10). 0 usa o valor predefinido da placa.';

  @override
  String get repeater_boardSupportNote =>
      'Nem todas as placas suportam isto. As placas sem suporte rejeitam a alteração.';

  @override
  String get repeater_extraSf => 'Spreading factors extra';

  @override
  String get repeater_extraSfHelper =>
      'Até 3 spreading factors adicionais para escutar em simultâneo, separados por vírgulas (por exemplo 9,10). Deixe vazio para desativar.';

  @override
  String get repeater_lr2021Only =>
      'Apenas para repetidores com rádio LR2021. Os outros repetidores não têm esta definição e rejeitam-na.';

  @override
  String get losMapDetailTooltip => 'Detalhe do mapa';

  @override
  String get losUnitsTooltip => 'Unidades';

  @override
  String get losDistance => 'Distância';

  @override
  String get losClearance => 'Folga';

  @override
  String get losBlockedBy => 'Bloqueado por';

  @override
  String get losObstruction => 'Obstrução';

  @override
  String losDistanceFromA(String distance) {
    return '$distance de A';
  }

  @override
  String get losWorstBadge => 'PIOR';

  @override
  String losBlockedAmount(String amount) {
    return 'Bloqueado $amount';
  }

  @override
  String get losFromA => 'De A';

  @override
  String get losFromB => 'De B';

  @override
  String get losElevation => 'Elevação';

  @override
  String get losCenterOnMap => 'Centrar no mapa';

  @override
  String get losStatusClear => 'Livre';

  @override
  String get losStatusMarginal => 'Marginal';

  @override
  String get losStatusBlocked => 'Bloqueado';

  @override
  String get losStatusCheckingShort => 'A verificar';

  @override
  String get losStatusNoResult => 'Sem resultado';

  @override
  String get losSelectedPill => 'Selecionado';

  @override
  String get gif_tapToLoad => 'Toque para carregar o GIF';

  @override
  String get gif_loadFailedRetry =>
      'Não foi possível carregar o GIF\nToque para tentar novamente';

  @override
  String get qr_cameraPermissionDenied =>
      'Permissão da câmara negada.\nAtive o acesso à câmara nas definições.';

  @override
  String get qr_cameraUnsupported => 'Câmara não suportada neste dispositivo.';

  @override
  String get qr_cameraUnavailableTitle => 'Câmara indisponível';

  @override
  String get qr_cameraUnavailableDesktop =>
      'A app não pode usar a câmara no Windows e no Linux. Em alternativa, leia um código QR a partir de uma imagem.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'Falha ao iniciar a câmara.\n$details';
  }

  @override
  String get qr_flash => 'Flash';

  @override
  String get qr_switchCamera => 'Mudar de câmara';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Não foi possível transferir o modelo de imagem: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => 'Esconder: escondido até sair do mapa.';

  @override
  String get map_markerRemoveHint =>
      'Remover: fica escondido até o restaurar no menu de filtros.';

  @override
  String get map_markerRemoved => 'Marcador removido';

  @override
  String get map_restoreRemovedMarkers => 'Restaurar marcadores removidos';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count removidos';
  }

  @override
  String map_markersRestored(int count) {
    return '$count marcadores restaurados';
  }

  @override
  String get map_setLocationConfirmTitle => 'Definir como a sua localização?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'O seu nó vai anunciar esta posição:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Definir localização';

  @override
  String get map_locationSetSuccess => 'Localização do nó atualizada';

  @override
  String get map_locationSetFailed =>
      'O dispositivo não confirmou a nova localização. Tente novamente.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count marcadores aqui';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count marcadores partilhados. Toque para os listar.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Eu e $count marcadores';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Marcador partilhado: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Atualizar localização';

  @override
  String get map_locationUpdated => 'Localização atualizada';

  @override
  String map_locationNotShared(String name) {
    return '$name respondeu sem localização';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Sem resposta de $name';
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
    return 'Transferência cancelada. $count tiles em cache.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Área demasiado grande';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Esta área precisa de $count tiles, mais do que o limite de $max. Escolha uma área mais pequena ou reduza o zoom máximo.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Isto apaga todas as mensagens desta conversa deste dispositivo. Não pode ser anulado.';

  @override
  String get channels_clearChatConfirm =>
      'Isto apaga todas as mensagens deste canal deste dispositivo, incluindo as imagens recebidas. Não pode ser anulado.';

  @override
  String get channels_timeNow => 'agora';

  @override
  String channels_timeMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String channels_timeHours(int hours) {
    return '${hours}h';
  }

  @override
  String channels_timeDays(int days) {
    return '${days}d';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Desconhecido';

  @override
  String get pathMap_noSelfGpsFix => 'O nó local não tem sinal GPS';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Não foi possível enviar o trace do caminho: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Os dados de elevação precisam de ligação à internet';

  @override
  String get losResultStale => 'Desatualizado: a altura da antena mudou';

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
  String get telemetry_loading => 'A carregar telemetria…';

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
      'Sem ligação a um rádio. Ligue e tente novamente.';

  @override
  String get settings_requiresConnection => 'Ligue a um rádio para usar isto';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Potência TX inválida ($min a $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved =>
      'Definições do contacto guardadas';

  @override
  String get settings_locationClearHelper =>
      'Deixe ambos os campos vazios para remover a sua localização.';

  @override
  String get settings_locationCleared => 'Localização removida';

  @override
  String get settings_regionFetchDiscovering =>
      'A procurar repetidores próximos…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'A consultar o repetidor $current de $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Ainda não há repetidores conhecidos. Adicione um repetidor como contacto ou aguarde que um envie um anúncio e tente novamente.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Nenhum repetidor próximo respondeu. Aproxime-se de um repetidor e tente novamente.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Encaminhamento';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Repor definições de encaminhamento';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Repor as definições de encaminhamento desta secção para os valores predefinidos';

  @override
  String get appSettings_routingResetToDefault =>
      'Definições de encaminhamento repostas';

  @override
  String get appSettings_imageMessagesSection => 'Mensagens de imagem';

  @override
  String get appSettings_showApiKey => 'Mostrar chave API';

  @override
  String get appSettings_hideApiKey => 'Esconder chave API';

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
  String get repeater_radioDisconnected => 'Rádio desligado';

  @override
  String get repeater_radioDisconnectedHint =>
      'Volte a ligar ao rádio para enviar comandos, atualizar ou guardar alterações.';

  @override
  String get repeater_cliSend => 'Enviar comando';

  @override
  String get repeater_cliCopyTranscript => 'Copiar registo';

  @override
  String get repeater_cliShareTranscript => 'Partilhar registo';

  @override
  String get repeater_cliTranscriptCopied => 'Registo copiado';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Limpar o histórico de comandos? Não pode ser anulado.';

  @override
  String get repeater_cliSearchCommands => 'Pesquisar comandos';

  @override
  String get repeater_cliNoMatchingCommands => 'Sem comandos correspondentes';

  @override
  String get debugLog_clearConfirm =>
      'Limpar todas as entradas do registo? Não pode ser anulado.';

  @override
  String get repeater_unsavedChangesTitle => 'Alterações por guardar';

  @override
  String get repeater_unsavedChangesMessage =>
      'Tem alterações que não foram guardadas no repetidor.';

  @override
  String get repeater_discardChanges => 'Descartar';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: comando enviado. O repetidor não responde a este comando.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value não é válido';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'A chave privada deve ter exatamente $length carateres hexadecimais';
  }

  @override
  String get contacts_advertFailed => 'Não foi possível enviar o anúncio';

  @override
  String get contacts_manageGroups => 'Gerir grupos';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Prefixo da chave $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => 'Ligado a';

  @override
  String get usbChooseSerialPort => 'Escolher porta série';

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
    return '${hours}h ${minutes}m';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '${days}d ${hours}h';
  }

  @override
  String get networkMap_settingsSection => 'Mapa da rede';

  @override
  String get networkMap_uploadTitle => 'Partilhar o que o meu rádio ouve';

  @override
  String get networkMap_uploadExplanation =>
      'Quando ativado e com o rádio ligado, a app envia um breve resumo dos pacotes que o seu rádio ouve para o mapa da rede MeshCore Open, para que todos possam ver que repetidores existem e como se ligam entre si. Envia o tipo, a rota, os hops, a intensidade do sinal e o tamanho de cada pacote, bem como os nomes e localizações aproximadas dos repetidores a partir dos seus próprios anúncios. Nunca envia o texto das mensagens, quem fala com quem, nomes de canais, os seus contactos ou a sua posição exata: as localizações são arredondadas para cerca de 2 km e a sua app recebe um novo ID aleatório todos os dias.';

  @override
  String get networkMap_whatWeCollect => 'O que recolhemos';

  @override
  String get networkMap_promptTitle => 'Ajudar a construir o mapa da rede?';

  @override
  String get networkMap_promptBody =>
      'O MeshCore Open pode partilhar o que o seu rádio ouve com o mapa público da rede em map.meshcoreopen.org, para que todos possam ver que repetidores existem e como se ligam entre si.\n\nNunca envia o texto das mensagens, quem fala com quem, nomes de canais, os seus contactos ou a sua posição exata. As localizações são arredondadas para cerca de 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Pode alterar isto a qualquer momento em Definições → Definições da app → Mapa da rede.';

  @override
  String get networkMap_promptAccept => 'Partilhar';

  @override
  String get networkMap_promptDecline => 'Não, obrigado';

  @override
  String get networkMap_statusOff => 'Desativado. Nada é enviado.';

  @override
  String get networkMap_statusWaiting =>
      'Ativado. A aguardar ligação a um rádio.';

  @override
  String get networkMap_statusNothingSent => 'Ativado. Ainda nada enviado.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Último envio $time. $count pacotes hoje.';
  }

  @override
  String get networkMap_sourceLocal => 'Local';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Ambos';

  @override
  String get networkMap_sourceLocalHint => 'Nós que o seu rádio ouviu';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repetidores do mapa da rede online';

  @override
  String get networkMap_sourceBothHint =>
      'Os nós do seu rádio mais o mapa da rede online';

  @override
  String get networkMap_zoomInHint =>
      'Aumente o zoom para ver o mapa da rede online';

  @override
  String get networkMap_loadFailed =>
      'Não foi possível carregar o mapa da rede online';

  @override
  String get networkMap_inYourContacts => 'Nos seus contactos';

  @override
  String get networkMap_status => 'Estado';

  @override
  String get networkMap_statusActive => 'Ativo na última hora';

  @override
  String get networkMap_statusRecent => 'Ouvido no último dia';

  @override
  String get networkMap_statusStale => 'Não ouvido recentemente';

  @override
  String get networkMap_confirmed => 'Confirmado';

  @override
  String get networkMap_singleSource => 'Fonte única, ainda não confirmado';

  @override
  String get networkMap_reports => 'Relatórios';

  @override
  String get networkMap_locationEstimated =>
      'Localização aproximada, estimada a partir de quem o ouviu';

  @override
  String get networkMap_locationAdvertised =>
      'Localização aproximada, do seu próprio anúncio';

  @override
  String get networkMap_heardByRadio => 'Ouvido pelo seu rádio';

  @override
  String get networkMap_inYourArea => 'Na sua zona';

  @override
  String get networkMap_farAway => 'Longe. A gestão não o alcançará.';

  @override
  String get networkMap_addToContacts => 'Adicionar aos contactos';

  @override
  String get networkMap_manage => 'Gerir';

  @override
  String get networkMap_addedToContacts => 'Adicionado aos contactos';

  @override
  String get networkMap_addFailed => 'Não foi possível adicionar aos contactos';

  @override
  String get networkMap_unnamed => 'Repetidor sem nome';

  @override
  String get holidayGreeting_halloween =>
      'Feliz Halloween|Happy Halloween|Bom Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Feliz Dia de Ação de Graças|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Feliz Natal|Boas Festas|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Feliz Ano Novo|Bom Ano Novo|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Carregar mensagens mais antigas';

  @override
  String get messageFilter_title => 'Filtro de mensagens';

  @override
  String get messageFilter_settingsSubtitle =>
      'Esconder spam e mensagens repetidas';

  @override
  String get messageFilter_enabled => 'Filtrar mensagens';

  @override
  String get messageFilter_filteringSection => 'Filtragem';

  @override
  String get messageFilter_enabledSubtitle =>
      'Aplica-se a todos os canais, exceto se o desativar no menu do canal';

  @override
  String get messageFilter_info =>
      'Esconde spam e mensagens repetidas nos canais. Funciona apenas na app e não afeta o seu rádio companion.';

  @override
  String get messageFilter_displayTitle => 'Mensagens filtradas';

  @override
  String get messageFilter_displayHide => 'Esconder totalmente';

  @override
  String get messageFilter_displayHideSubtitle =>
      'Esconde as mensagens filtradas em vez de mostrar um aviso';

  @override
  String get messageFilter_rulesSection => 'As suas regras';

  @override
  String messageFilter_rulesCount(int count) {
    return 'Regras ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'Regras';

  @override
  String get messageFilter_rulesHint =>
      'Esconde mensagens por palavra, frase ou nome do remetente';

  @override
  String get messageFilter_rulesEmptyTitle => 'Ainda sem regras';

  @override
  String get messageFilter_rulesEmpty =>
      'Adicione uma palavra, frase ou nome de remetente para esconder as mensagens correspondentes';

  @override
  String get messageFilter_addRule => 'Adicionar regra';

  @override
  String get messageFilter_editRule => 'Editar regra';

  @override
  String get messageFilter_rulePattern => 'Palavra, frase ou nome';

  @override
  String get messageFilter_rulePatternHint => 'ex.: meshos';

  @override
  String get messageFilter_ruleWhere => 'Procurar em';

  @override
  String get messageFilter_ruleFieldText => 'Texto da mensagem';

  @override
  String get messageFilter_ruleFieldSender => 'Nome do remetente';

  @override
  String get messageFilter_ruleFieldBoth => 'Ambos';

  @override
  String get messageFilter_ruleMatch => 'Correspondência';

  @override
  String get messageFilter_ruleMatchContains => 'Contém';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Palavra inteira';

  @override
  String get messageFilter_ruleMatchExact => 'Exata';

  @override
  String get messageFilter_ruleDeleted => 'Regra eliminada';

  @override
  String get messageFilter_ruleSaved => 'Regra guardada';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regras eliminadas',
      one: '1 regra eliminada',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'Eliminar regras?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminar $count regras do filtro de mensagens?',
      one: 'Eliminar 1 regra do filtro de mensagens?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regras ativadas',
      one: '1 regra ativada',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regras desativadas',
      one: '1 regra desativada',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'Pesquisar regras';

  @override
  String get messageFilter_rulesNoResults => 'Nenhuma regra encontrada';

  @override
  String get messageFilter_selectRules => 'Selecionar regras';

  @override
  String get messageFilter_turnOn => 'Ativar';

  @override
  String get messageFilter_turnOff => 'Desativar';

  @override
  String get messageFilter_automaticSection => 'Automático';

  @override
  String get messageFilter_duplicates => 'Mensagens repetidas';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Enviada de novo pela mesma pessoa, ou por 3 ou mais pessoas';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return 'Envios para contar como repetição: $count';
  }

  @override
  String get messageFilter_repeatSendsHint =>
      'A mesma pessoa, com até 10 minutos entre cada envio';

  @override
  String get messageFilter_repeatedCharacters => 'Carateres repetidos';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Sequências longas do mesmo caráter, como \"aaaaaaaaaaaaaaaaaaaa\"';

  @override
  String get messageFilter_futureTimestamps => 'Mensagens do futuro';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      'Enviadas com uma hora mais de 5 minutos adiantada. Também esconde pessoas cujo rádio tem o relógio errado.';

  @override
  String get messageFilter_learning => 'Aprender com as denúncias de spam';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Marcadas como spam: $spam, como não spam: $notSpam';
  }

  @override
  String get messageFilter_resetLearning => 'Repor aprendizagem';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'Esquece tudo o que foi aprendido com as mensagens marcadas como spam e as mensagens recentes';

  @override
  String get messageFilter_resetLearningNothing => 'Sem aprendizagem até agora';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Esquecer tudo o que o filtro aprendeu? As suas regras são mantidas.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Mensagens filtradas ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      'Lista de até 200 mensagens recentemente filtradas em todos os canais';

  @override
  String get messageFilter_filteredMessagesEmpty => 'Nenhuma mensagem filtrada';

  @override
  String get messageFilter_ghostSingle => 'Mensagem escondida · Toque para ver';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens escondidas · Toque para ver',
      one: '$count mensagem escondida · Toque para ver',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'A mostrar mensagem escondida · Toque para esconder';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A mostrar $count mensagens escondidas · Toque para esconder',
      one: 'A mostrar 1 mensagem escondida · Toque para esconder',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Filtrada: corresponde a \"$pattern\"';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Filtrada: remetente \"$pattern\"';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Filtrada: carateres repetidos';

  @override
  String get messageFilter_reasonDuplicate => 'Filtrada: mensagem repetida';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Filtrada: mesma mensagem de vários remetentes';

  @override
  String get messageFilter_reasonFutureTimestamp =>
      'Filtrada: enviada com uma hora no futuro';

  @override
  String get messageFilter_reasonLearned =>
      'Filtrada: parece-se com mensagens que marcou como spam';

  @override
  String get messageFilter_reasonManual => 'Filtrada: marcou-a como spam';

  @override
  String get messageFilter_notSpam => 'Não é spam';

  @override
  String get messageFilter_hideAgain => 'Esconder';

  @override
  String get messageFilter_markSpam => 'Marcar como spam';

  @override
  String get messageFilter_markedSpam => 'Marcada como spam';

  @override
  String get messageFilter_markedNotSpam => 'Marcada como não spam';

  @override
  String get messageFilter_filterSender => 'Filtrar este remetente';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Esconder todas as mensagens de \"$name\"?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Filtrar mensagens como esta…';

  @override
  String get messageFilter_channelToggle => 'Filtrar mensagens neste canal';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Escondida pelo seu filtro de mensagens';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'A religar…';

  @override
  String get connectSheet_title => 'Ligar um rádio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Religar a $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Escolher um rádio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB ou TCP';

  @override
  String get connectSheet_stopReconnecting => 'Parar de religar';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Não foi possível contactar $name. Verifique se está ligado e por perto.';
  }

  @override
  String get chat_composerOffline =>
      'Ligue-se a um rádio para enviar mensagens';

  @override
  String get modelDownload_notDownloaded => 'Não transferido';

  @override
  String get modelDownload_downloading => 'A transferir';

  @override
  String get modelDownload_active => 'Ativo';

  @override
  String get modelDownload_failed => 'Não foi possível transferir';

  @override
  String get modelDownload_incomplete => 'Incompleto';

  @override
  String get modelDownload_verifying => 'A verificar a transferência';

  @override
  String get modelDownload_useModel => 'Utilizar este modelo';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Não foi possível remover o modelo: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Compressão';

  @override
  String chatCompression_label(String mode) {
    return 'Compressão: $mode';
  }

  @override
  String get chatCompression_off => 'Desativada';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'Aplica-se às mensagens que envia nesta conversa. Guardado neste telemóvel.';

  @override
  String get chatCompression_offDescription =>
      'Sem compressão. Envia o texto exatamente como o escreveu. Todas as apps o conseguem ler. Não poupa bytes.';

  @override
  String get chatCompression_smazDescription =>
      'Compressão sem perdas para texto curto. A app do destinatário tem de suportar SMAZ; as outras apps mostram um texto ilegível \"s:…\". Só é usada quando reduz o tamanho da mensagem, por isso nem todas as mensagens são comprimidas.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Com perdas. Troca algumas letras cirílicas por letras latinas semelhantes (А→A, З→3) para poupar bytes. Legível em qualquer app sem descodificação, mas os carateres exatos mudam, incluindo nas suas próprias mensagens enviadas aqui. Copiar, pesquisar e texto técnico podem ser afetados. Os resultados dependem do perfil escolhido.';

  @override
  String get chatCompression_profile => 'Perfil Cyr2Lat';

  @override
  String get chatCompression_noStorageId =>
      'Não é possível alterar a compressão até este canal ser sincronizado a partir do rádio.';

  @override
  String get chatCompression_saveFailed =>
      'Não foi possível guardar a definição de compressão. A mostrar a definição guardada.';

  @override
  String get messageMeta_smazCompressed => 'Comprimida com SMAZ';

  @override
  String get addContact_title => 'Adicionar contacto';

  @override
  String get addContact_infoBanner =>
      'Se souber a chave pública de alguém que pretende contactar, pode adicioná-lo manualmente sem esperar que envie um anúncio.';

  @override
  String get addContact_contactType => 'Tipo de contacto';

  @override
  String get addContact_name => 'Nome';

  @override
  String get addContact_nameRequired => 'Introduza um nome';

  @override
  String get addContact_publicKeyHex => 'Chave pública (hex)';

  @override
  String get addContact_publicKeyRequired => 'Introduza uma chave pública';

  @override
  String get addContact_publicKeyInvalid =>
      'A chave pública deve ter 64 carateres hexadecimais (32 bytes)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Chave pública preenchida. Escolha um tipo de contacto, introduza um nome e toque em guardar.';

  @override
  String get addContact_fromDiscovered => 'Adicionar dos contactos descobertos';

  @override
  String get addContact_saveFailed => 'Falha ao adicionar o contacto.';

  @override
  String get coordinateMap_title => 'Localização';

  @override
  String get coordinate_copyLocation => 'Copiar localização';

  @override
  String get coordinate_openInMaps => 'Abrir nos mapas';

  @override
  String get coordinate_copied => 'Localização copiada';

  @override
  String get chess_menuGames => 'Jogos de xadrez';

  @override
  String chess_menuGamesCount(int count) {
    return 'Jogos de xadrez ($count)';
  }

  @override
  String get chess_sheetTitle => 'Xadrez';

  @override
  String get chess_sectionNewGame => 'Novo jogo';

  @override
  String get chess_sectionYourGames => 'Os seus jogos';

  @override
  String get chess_sectionInvites => 'Convites abertos';

  @override
  String get chess_sectionLive => 'Jogos a decorrer';

  @override
  String get chess_sectionFinished => 'Terminados';

  @override
  String get chess_newChallenge => 'Desafiar alguém';

  @override
  String get chess_newChallengeSubtitle =>
      'Escolha alguém ouvido recentemente neste canal';

  @override
  String get chess_newOpenInvite => 'Publicar um convite aberto';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Qualquer pessoa neste canal pode aceitar';

  @override
  String get chess_emptyTitle => 'Ainda sem jogos';

  @override
  String get chess_emptySubtitle =>
      'Desafie alguém ou publique um convite aberto. Qualquer pessoa no canal pode assistir.';

  @override
  String chess_vs(String white, String black) {
    return '$white vs $black';
  }

  @override
  String get chess_unknownPlayer => 'Desconhecido';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter desafiou $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'O seu convite aberto';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Desafiou $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Jogo com $name';
  }

  @override
  String get chess_rowStarting => 'A aguardar o início do jogo';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Lance $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name procura um jogo';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name desafiou-o';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Tempo por lance: $deadline';
  }

  @override
  String get chess_accept => 'Aceitar';

  @override
  String get chess_decline => 'Recusar';

  @override
  String get chess_remove => 'Remover';

  @override
  String get chess_cancelInvite => 'Cancelar convite';

  @override
  String get chess_cancelInviteTitle => 'Cancelar este convite?';

  @override
  String get chess_sendFailed =>
      'Não foi possível enviar. Verifique a ligação ao rádio.';

  @override
  String chess_challengeSent(String name) {
    return 'Desafio enviado a $name';
  }

  @override
  String get chess_inviteSent => 'Convite aberto publicado';

  @override
  String get chess_pickOpponent => 'Quem desafiar';

  @override
  String get chess_noRecentSenders =>
      'Ninguém publicou neste canal recentemente.';

  @override
  String get chess_deadlineLabel => 'Tempo por lance';

  @override
  String get chess_deadlineNone => 'Sem limite';

  @override
  String get chess_deadline15m => '15 minutos';

  @override
  String get chess_deadline1h => '1 hora';

  @override
  String get chess_deadline6h => '6 horas';

  @override
  String get chess_deadline1d => '1 dia';

  @override
  String get chess_deadline3d => '3 dias';

  @override
  String get chess_colourLabel => 'A sua cor';

  @override
  String get chess_colourRandom => 'Aleatória';

  @override
  String get chess_colourWhite => 'Brancas';

  @override
  String get chess_colourBlack => 'Pretas';

  @override
  String get chess_sendChallenge => 'Enviar desafio';

  @override
  String get chess_postInvite => 'Publicar convite';

  @override
  String get chess_gameGone => 'Este jogo já não está disponível.';

  @override
  String chess_playerYou(String name) {
    return '$name (eu)';
  }

  @override
  String get chess_toMoveChip => 'Vez de jogar';

  @override
  String get chess_statusYourMove => 'É a sua vez';

  @override
  String chess_statusWaiting(String name) {
    return 'A aguardar $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Vez de $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Restam $time para este lance';
  }

  @override
  String get chess_statusOverdue => 'O tempo para este lance esgotou-se';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name oferece empate';
  }

  @override
  String get chess_statusUnknownPosition =>
      'O tabuleiro aparece com o próximo lance.';

  @override
  String get chess_statusUnverified =>
      'Jogadores ainda não confirmados. Peça uma atualização para os verificar.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Jogadores não confirmados: este telemóvel não ouviu o convite.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'A sua jogada pode não ter sido enviada. Toque em “Pedir atualização” para a enviar de novo.';

  @override
  String get chess_actionResign => 'Desistir';

  @override
  String get chess_actionOfferDraw => 'Oferecer empate';

  @override
  String get chess_actionAcceptDraw => 'Aceitar empate';

  @override
  String get chess_actionClaimTimeout => 'Reclamar vitória por tempo';

  @override
  String get chess_actionNudge => 'Pedir atualização';

  @override
  String get chess_actionNudgeTooltip =>
      'Pedir aos jogadores que reenviem o último lance';

  @override
  String get chess_resignConfirmTitle => 'Desistir deste jogo?';

  @override
  String get chess_resignConfirmBody => 'O seu adversário vence.';

  @override
  String get chess_movesTitle => 'Lances';

  @override
  String get chess_noMovesYet => 'Ainda sem lances';

  @override
  String get chess_movesMissed => '(perdido)';

  @override
  String get chess_promoteTitle => 'Promover a';

  @override
  String get chess_pieceQueen => 'Dama';

  @override
  String get chess_pieceRook => 'Torre';

  @override
  String get chess_pieceBishop => 'Bispo';

  @override
  String get chess_pieceKnight => 'Cavalo';

  @override
  String get chess_pieceKing => 'Rei';

  @override
  String get chess_piecePawn => 'Peão';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, brancas';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, pretas';
  }

  @override
  String get chess_resultDraw => 'Empate';

  @override
  String chess_resultWon(String name) {
    return '$name venceu';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Xeque-mate';

  @override
  String get chess_endResignation => 'Desistência';

  @override
  String get chess_endTimeout => 'Por tempo';

  @override
  String get chess_endDrawAgreed => 'Empate por acordo';

  @override
  String get chess_endStalemate => 'Rei afogado';

  @override
  String get chess_endInsufficient => 'Material insuficiente para dar mate';

  @override
  String get chess_endFiftyMoves => 'Regra dos 50 lances';

  @override
  String get chess_endRepetition => 'Repetição';

  @override
  String get chess_endCancelled => 'Convite cancelado';

  @override
  String get chess_endDeclined => 'Desafio recusado';

  @override
  String get chess_endExpired => 'Convite expirado';

  @override
  String get chess_endTaken => 'Outra pessoa aceitou primeiro';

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
  String get chess_notificationSender => 'Xadrez';

  @override
  String chess_notifyChallenge(String name) {
    return '$name desafiou-o para um jogo';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name aceitou o seu jogo';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name aceitou o seu jogo. Joga com as brancas, é a sua vez.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name recusou o seu desafio';
  }

  @override
  String get chess_notifyTaken => 'Outra pessoa aceitou esse jogo primeiro';

  @override
  String get chess_notifyGameStartedYourMove =>
      'O seu jogo começou. Joga com as brancas, é a sua vez.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name jogou $move. É a sua vez.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'O seu jogo com $name terminou';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name desistiu. A vitória é sua.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name oferece empate';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name aceitou o empate';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name reclamou vitória por tempo';
  }

  @override
  String get messageUrlImageLoadFailed => 'Não foi possível carregar a imagem';

  @override
  String get repeater_accessRegionsTitle => 'Acesso e regiões';

  @override
  String get repeater_aclAdd => 'Adicionar companion';

  @override
  String get repeater_aclAddAction => 'Adicionar companion';

  @override
  String get repeater_aclEmpty => 'Nenhum companion na ACL';

  @override
  String get repeater_aclInvalidPubkey =>
      'Introduza a chave pública completa (64 caracteres hexadecimais)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'Não foi possível carregar a ACL: $error';
  }

  @override
  String get repeater_aclLoadHint =>
      'Toque em atualizar para carregar a ACL do repetidor';

  @override
  String get repeater_aclManualAdd => 'Adicionar';

  @override
  String get repeater_aclManualEntry => 'Chave pública';

  @override
  String get repeater_aclManualEntryHelper =>
      'Chave pública completa em hexadecimal (64 caracteres)';

  @override
  String get repeater_aclNoCompanionsFound => 'Nenhum companion encontrado';

  @override
  String get repeater_aclRefresh => 'Atualizar ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return 'Remover $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return 'Remover $name da ACL?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'Remover da ACL';

  @override
  String get repeater_aclRemoveTooltip => 'Remover da ACL';

  @override
  String get repeater_aclRole => 'Função';

  @override
  String get repeater_aclRoleAdmin => 'Administrador';

  @override
  String get repeater_aclRoleGuest => 'Convidado';

  @override
  String get repeater_aclRoleReadOnly => 'Só de leitura';

  @override
  String get repeater_aclRoleReadWrite => 'Leitura e escrita';

  @override
  String get repeater_aclScreenTitle => 'Lista de controlo de acesso';

  @override
  String get repeater_aclSearch => 'Pesquisar companions';

  @override
  String get repeater_aclTileSubtitle =>
      'Companions autorizados a iniciar sessão neste repetidor';

  @override
  String get repeater_aclTitle => 'Controlo de acesso';

  @override
  String get repeater_aclUnknownNode => 'Nó desconhecido';

  @override
  String get repeater_cliCommandCopied => 'Comando copiado';

  @override
  String get repeater_cliResendCommand => 'Reenviar comando';

  @override
  String get repeater_regionsAdd => 'Adicionar região';

  @override
  String get repeater_regionsAddAction => 'Adicionar região';

  @override
  String repeater_regionsChildOf(String parent) {
    return 'Sub-região de $parent';
  }

  @override
  String get repeater_regionsDefault => 'Região predefinida';

  @override
  String get repeater_regionsDefaultHelper =>
      'Âmbito usado para o tráfego próprio deste repetidor';

  @override
  String get repeater_regionsDefaultNone => 'Nenhuma';

  @override
  String get repeater_regionsEmpty => 'Nenhuma região definida';

  @override
  String get repeater_regionsFloodAllowed => 'Flood permitido';

  @override
  String get repeater_regionsFloodAllowTooltip => 'Permitir flood';

  @override
  String get repeater_regionsFloodDenied => 'Flood negado';

  @override
  String get repeater_regionsFloodDenyTooltip => 'Negar flood';

  @override
  String get repeater_regionsHasChildren =>
      'tem sub-regiões. Remova-as primeiro';

  @override
  String get repeater_regionsHome => 'Região de origem';

  @override
  String get repeater_regionsHomeHelper =>
      'Onde este repetidor se encontra na árvore de regiões';

  @override
  String repeater_regionsLoadFailed(String error) {
    return 'Não foi possível carregar as regiões: $error';
  }

  @override
  String get repeater_regionsLoadHint =>
      'Toque em atualizar para carregar as regiões do repetidor';

  @override
  String get repeater_regionsParent => 'Região principal';

  @override
  String get repeater_regionsParentHelper =>
      'Opcional. Coloca a nova região dentro de uma já existente';

  @override
  String get repeater_regionsRefresh => 'Atualizar regiões';

  @override
  String repeater_regionsRemoveAction(String name) {
    return 'Remover $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return 'Remover $name do repetidor?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => 'Remover região';

  @override
  String get repeater_regionsRemoveTooltip => 'Remover região';

  @override
  String get repeater_regionsScreenTitle => 'Regiões do repetidor';

  @override
  String get repeater_regionsTileSubtitle =>
      'Regiões flood e região de origem deste repetidor';

  @override
  String get repeater_regionsTitle => 'Regiões';

  @override
  String get repeater_regionsWildcard => 'Sem âmbito (*)';

  @override
  String get repeater_startOta => 'Iniciar OTA';

  @override
  String get repeater_startOtaConfirm =>
      'Isto coloca o repetidor em modo OTA. Continuar?';

  @override
  String get repeater_startOtaSubtitle => 'Isto coloca o repetidor em modo OTA';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return 'Última ligação $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => 'Última ligação agora mesmo';

  @override
  String get deviceInfo_storage => 'Armazenamento';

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
  String get deviceInfo_buildDate => 'Data de compilação';

  @override
  String get deviceInfo_runningSince => 'Ativo desde';

  @override
  String get deviceInfo_radioClock => 'Relógio do rádio';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration atrasado';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration adiantado';
  }

  @override
  String get deviceInfo_clockInSync => 'Sincronizado';

  @override
  String get deviceInfo_connection => 'Ligação';

  @override
  String get deviceInfo_link => 'Tipo';

  @override
  String get deviceInfo_connectedSince => 'Ligado desde';

  @override
  String get deviceInfo_lastConnected => 'Última ligação';

  @override
  String get deviceInfo_signal => 'Sinal';

  @override
  String get deviceInfo_signalUpdated => 'Atualizado a cada 10s';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'PIN Bluetooth';

  @override
  String get deviceInfo_pinFixed => 'Fixo';

  @override
  String get deviceInfo_pinNotFixed => 'Não fixo';

  @override
  String get deviceInfo_pinNotFixedHint => 'Aleatório ou 123456';

  @override
  String get deviceInfo_reportPinNotFixed =>
      'Não fixo (aleatório ou predefinido)';

  @override
  String get deviceInfo_locationSet => 'Definida';

  @override
  String get deviceInfo_locationNotSet => 'Não definida';

  @override
  String get deviceInfo_showPin => 'Mostrar PIN';

  @override
  String get deviceInfo_hidePin => 'Ocultar PIN';

  @override
  String get deviceInfo_frequency => 'Frequência';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'Potência TX';

  @override
  String get deviceInfo_hashSize => 'Tamanho do hash';

  @override
  String get deviceInfo_repeat => 'Repetição';

  @override
  String get deviceInfo_on => 'Ativado';

  @override
  String get deviceInfo_off => 'Desativado';

  @override
  String get deviceInfo_airtimeDescription => 'Total desde o arranque do rádio';

  @override
  String get deviceInfo_privacy => 'Privacidade';

  @override
  String get deviceInfo_transmit => 'Transmissão';

  @override
  String get deviceInfo_receive => 'Receção';

  @override
  String get deviceInfo_telemetryDescription =>
      'Do seu rádio, atualizada ao abrir ou atualizar a página';

  @override
  String get deviceInfo_asText => 'Como texto';

  @override
  String get deviceInfo_viewAsText => 'Ver como texto';

  @override
  String get deviceInfo_copied => 'Info do dispositivo copiada';

  @override
  String get deviceInfo_saved => 'Info do dispositivo guardada';

  @override
  String get deviceInfo_reportGenerated => 'Gerado';

  @override
  String get deviceInfo_protocolVersion => 'Versão do protocolo';

  @override
  String get deviceInfo_customVars => 'Variáveis personalizadas';

  @override
  String get deviceInfo_maxTxPower => 'Potência TX máx.';

  @override
  String get deviceInfo_noiseFloor => 'Ruído de fundo';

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
    return '${days}d ${hours}h';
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
      other: '$days dias',
      one: '1 dia',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      one: '1 hora',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      one: '1 hora',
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
  String get shareContact_title => 'Partilhar contacto';

  @override
  String get shareContact_scanHint => 'Leia para adicionar este contacto';

  @override
  String get shareContact_copyKey => 'Copiar chave';

  @override
  String get shareContact_shareFailed =>
      'Não foi possível partilhar o contacto';

  @override
  String get shareContact_info =>
      'Para conversar diretamente com alguém, ambos têm de ter o contacto um do outro.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return 'Aderir a #$tag?';
  }

  @override
  String get chat_joinHashtagPublicBody =>
      'Isto adiciona um canal de hashtag público. Qualquer pessoa pode aderir.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return 'Isto adiciona um canal de hashtag da comunidade $community. Só os membros dessa comunidade podem aderir.';
  }

  @override
  String get chat_joinHashtagAction => 'Aderir';

  @override
  String chat_joinHashtagFailed(String tag) {
    return 'Não foi possível aderir a #$tag';
  }

  @override
  String get mention_suggestions => 'Sugestões de menção';

  @override
  String get mention_recent => 'Recente';

  @override
  String get repeater_deviceInfoSubtitle => 'Firmware e info do operador';

  @override
  String get repeaterInfo_operatorInfo => 'Info do operador';

  @override
  String get repeaterInfo_firmwareCopied => 'Versão do firmware copiada';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'Baseado no MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'Compilação $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied => 'Info do operador copiada';

  @override
  String get repeaterInfo_ownerInfoFailed => 'Sem resposta do repetidor';

  @override
  String get repeaterInfo_needsFirmware =>
      'O firmware deste repetidor não partilha a versão nem a info do operador. Precisa da v1.12 ou posterior.';

  @override
  String get repeaterInfo_adminDetails => 'Detalhes de admin';

  @override
  String get repeaterInfo_adminDetailsDescription =>
      'Só são pedidos quando toca num deles';

  @override
  String get repeaterInfo_tapToLoad => 'Toque para pedir';

  @override
  String get repeaterInfo_lastReset => 'Último reset';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'Encerramento: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'Indisponível neste firmware';

  @override
  String get repeaterInfo_notOnBoard => 'Indisponível nesta placa';

  @override
  String get repeaterInfo_power => 'Alimentação';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'Painel solar: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return 'Externo: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return 'A carregar: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: sem resposta';
  }

  @override
  String get common_yes => 'Sim';

  @override
  String get common_no => 'Não';

  @override
  String get repeaterInfo_operatorInfoNotSet => 'Não definida';

  @override
  String get mcoimg_drawAction => 'Desenhar imagem (MCOimg)';

  @override
  String get mcoimg_received => 'Imagem recebida';

  @override
  String get mcoimg_cannotSend => 'A imagem MCOimg não cabe num único pacote';

  @override
  String get mcoimg_saved => 'Imagem guardada';

  @override
  String get mcoimg_startTitle => 'Enviar um desenho';

  @override
  String get mcoimg_drawNew => 'Desenhar um novo MCOimg';

  @override
  String get mcoimg_drawShapes => 'Desenhar com formas e texto';

  @override
  String get mcoimg_importPicture => 'Importar uma fotografia';

  @override
  String get mcoimg_couldNotReadImage => 'Não foi possível ler essa imagem';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version ($bytes B)';
  }

  @override
  String get mcoimg_importTitle => 'Importar imagem';

  @override
  String get mcoimg_size => 'Tamanho';

  @override
  String get mcoimg_palette => 'Paleta';

  @override
  String get mcoimg_paletteMonochrome => 'Monocromática';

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
    return 'A usar $profile, $width × $height, para caber num pacote';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bytes · 1 pacote';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget bytes · 1 pacote · NÃO CABE';
  }

  @override
  String get mcoimg_useInEditor => 'Usar no editor';

  @override
  String get mcoimg_transportChannelData => 'Dados do canal';

  @override
  String get mcoimg_transportChannelText => 'Texto do canal';

  @override
  String get mcoimg_transportDirectMessage => 'Mensagem direta';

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
  String get mcoimg_airtime => 'Tempo no ar';

  @override
  String get mcoimg_airtimeUnknown => 'desconhecido';

  @override
  String get mcoimg_conversionWarning =>
      'Esta codificação converte o desenho; as cores ou a possibilidade de edição podem mudar.';

  @override
  String get mcoimg_doesNotFit => 'Não cabe';

  @override
  String get mcoimg_saveAsPng => 'Guardar como PNG';

  @override
  String get mcoimg_copyPayload => 'Copiar carga útil';

  @override
  String get mcoimg_payloadCopied => 'Carga útil da imagem copiada';

  @override
  String get mcoimg_unsupportedFormat => 'Formato de imagem não suportado';

  @override
  String get mcoimg_decodeFailed => 'Não foi possível mostrar esta imagem';

  @override
  String get mcoimg_editorTitle => 'Desenhar MCOimg';

  @override
  String get mcoimg_textTitle => 'Texto';

  @override
  String get mcoimg_textHint => 'Texto a desenhar';

  @override
  String get mcoimg_canvasSize => 'Tamanho da tela';

  @override
  String get mcoimg_previewAndSend => 'Pré-visualizar e enviar';

  @override
  String get mcoimg_toolPencil => 'Lápis';

  @override
  String get mcoimg_toolEraser => 'Borracha';

  @override
  String get mcoimg_toolFill => 'Preenchimento';

  @override
  String get mcoimg_toolPickColor => 'Escolher cor';

  @override
  String get mcoimg_toolDot => 'Ponto';

  @override
  String get mcoimg_toolLine => 'Linha';

  @override
  String get mcoimg_toolRectangle => 'Retângulo';

  @override
  String get mcoimg_toolEllipse => 'Elipse';

  @override
  String get mcoimg_redo => 'Refazer';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes bytes a mais';
  }

  @override
  String get mcoimg_airtimeOnePacket =>
      'Tempo no ar estimado (1 pacote, este rádio)';

  @override
  String get mcoimg_encoding => 'A codificar…';

  @override
  String get mcoimg_compressingFurther =>
      'A procurar uma codificação mais pequena. Já pode enviar.';

  @override
  String get mcoimg_senderNameUnknown =>
      'O envio fica disponível quando o nome do rádio for conhecido.';

  @override
  String get mcoimg_radioDisconnected =>
      'Ligue um rádio para enviar esta imagem.';

  @override
  String get mcoimg_previewFailed =>
      'Esta codificação não foi descodificada corretamente, por isso não pode ser enviada.';

  @override
  String get mcoimg_encodeFailed =>
      'Este desenho não pode ser codificado. Tente usar menos cores ou menos texto.';

  @override
  String get mcoimg_flattenToV3 =>
      'Achatar para v3 (não editável, o texto passa a pixels)';

  @override
  String get mcoimg_flattenWarning =>
      'Linhas, formas e textos passam a pixels. Os destinatários não os poderão editar.';

  @override
  String get mcoimg_keepEditing => 'Continuar a editar';

  @override
  String get mcoimg_sendFailed =>
      'A imagem não foi enviada. O seu desenho foi mantido.';

  @override
  String get mcoimg_sendUnconfirmed =>
      'O rádio não confirmou a imagem, por isso pode não ter sido enviada. O seu desenho foi mantido.';

  @override
  String get mcoimg_sendNoLongerFits =>
      'A imagem já não cabe num pacote. O seu desenho foi mantido.';

  @override
  String get mcoimg_sendConnectionChanged =>
      'A ligação mudou. Verifique a pré-visualização e envie novamente.';

  @override
  String get mcoimg_imagePreview => 'Imagem';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => 'Texto original';

  @override
  String get mcoimg_sendFailedRow => 'Não enviada';

  @override
  String get mcoimg_sendUnconfirmedRow => 'Não confirmada';

  @override
  String get mcoimg_toolSelect => 'Selecionar e mover';

  @override
  String get mcoimg_toolPan => 'Mover vista';

  @override
  String get mcoimg_toolPath => 'Trajeto';

  @override
  String get mcoimg_toolWave => 'Curva';

  @override
  String get mcoimg_strokeColor => 'Cor da linha';

  @override
  String get mcoimg_fillColor => 'Cor de preenchimento';

  @override
  String get mcoimg_noFill => 'Sem preenchimento';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return 'Espessura da linha $width';
  }

  @override
  String get mcoimg_thinner => 'Linha mais fina';

  @override
  String get mcoimg_thicker => 'Linha mais grossa';

  @override
  String get mcoimg_closedShape => 'Forma fechada';

  @override
  String get mcoimg_finishPath => 'Concluir trajeto';

  @override
  String get mcoimg_layers => 'Camadas';

  @override
  String get mcoimg_pixelLayer => 'Camada de pixels';

  @override
  String mcoimg_layerText(String text) {
    return 'Texto: $text';
  }

  @override
  String get mcoimg_layerGroup => 'Grupo';

  @override
  String get mcoimg_bringForward => 'Trazer para a frente';

  @override
  String get mcoimg_sendBackward => 'Enviar para trás';

  @override
  String get mcoimg_showLayer => 'Mostrar camada';

  @override
  String get mcoimg_hideLayer => 'Ocultar camada';

  @override
  String get mcoimg_hiddenNotSent =>
      'As camadas ocultas ficam aqui, mas não são enviadas.';

  @override
  String get mcoimg_applyStyle => 'Usar cores e espessura atuais';

  @override
  String get mcoimg_editText => 'Editar texto';

  @override
  String get mcoimg_deeperCurve => 'Curva mais acentuada';

  @override
  String get mcoimg_shallowerCurve => 'Curva mais suave';

  @override
  String get mcoimg_flipCurve => 'Inverter curva';

  @override
  String get mcoimg_zoomIn => 'Aumentar zoom';

  @override
  String get mcoimg_zoomOut => 'Diminuir zoom';

  @override
  String get mcoimg_fitToView => 'Ajustar à vista';

  @override
  String get mcoimg_pixelGrid => 'Grelha de pixels';

  @override
  String get mcoimg_customSize => 'Tamanho personalizado';

  @override
  String get mcoimg_width => 'Largura';

  @override
  String get mcoimg_height => 'Altura';

  @override
  String get mcoimg_sizeRange => '1 a 256';

  @override
  String get mcoimg_apply => 'Aplicar';

  @override
  String get mcoimg_pixelPresets => 'Desenho em pixels';

  @override
  String get mcoimg_vectorPresets => 'Formas e texto';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'Tons de cinzento $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return 'Ampla variedade $colors';
  }

  @override
  String get mcoimg_paletteCurrent => 'Paleta atual';

  @override
  String get mcoimg_paletteRemapNote =>
      'As cores já desenhadas passam para a cor mais próxima da nova paleta.';

  @override
  String get mcoimg_customColor => 'Cor personalizada';

  @override
  String get mcoimg_customColorRequested => 'Pedida';

  @override
  String get mcoimg_customColorNearest => 'Mais próxima na paleta';

  @override
  String get mcoimg_red => 'Vermelho';

  @override
  String get mcoimg_green => 'Verde';

  @override
  String get mcoimg_blue => 'Azul';

  @override
  String get mcoimg_useColor => 'Usar cor';

  @override
  String mcoimg_colorSwatch(String hex) {
    return 'Cor $hex';
  }

  @override
  String get mcoimg_transparent => 'Transparente';

  @override
  String get mcoimg_clearTitle => 'Limpar a tela?';

  @override
  String get mcoimg_clearMessage => 'Tudo o que desenhou será removido.';

  @override
  String get mcoimg_discardTitle => 'Descartar este desenho?';

  @override
  String get mcoimg_discardMessage =>
      'As suas alterações a este desenho serão perdidas.';

  @override
  String get mcoimg_discard => 'Descartar';

  @override
  String get mcoimg_tooManyColors =>
      'Este desenho já usa 64 cores. Escolha uma cor que ele já use.';

  @override
  String get mcoimg_noTransparentColor =>
      'Todas as cores desta paleta estão na imagem, por isso não sobra nenhuma para marcar a transparência.';

  @override
  String get mcoimg_transparencyDropped =>
      'Esta paleta não tem uma cor livre para a transparência, por isso as partes transparentes passam a brancas.';

  @override
  String get mcoimg_textUnsupported =>
      'Este texto tem carateres que não podem ser enviados.';

  @override
  String mcoimg_fontSize(int size) {
    return 'Tamanho do texto $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'A caixa chega ao limite direito';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'Largura da caixa $width';
  }

  @override
  String get mcoimg_alignLeft => 'Esquerda';

  @override
  String get mcoimg_alignCenter => 'Centro';

  @override
  String get mcoimg_alignRight => 'Direita';

  @override
  String get mcoimg_sizePending => 'A medir o tamanho…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget bytes · cabe';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget bytes · $over a mais';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return 'Tela de desenho, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'Mais opções';

  @override
  String get mcoimg_textSheetTitle => 'Texto';

  @override
  String get mcoimg_importTooLarge =>
      'Essa fotografia é demasiado grande para importar';

  @override
  String get mcoimg_importCrop => 'Recortar';

  @override
  String get mcoimg_cropAspectOriginal => 'Original';

  @override
  String get mcoimg_cropAspectSquare => 'Quadrado';

  @override
  String get mcoimg_cropAspectFree => 'Livre';

  @override
  String get mcoimg_cropReset => 'Repor recorte';

  @override
  String get mcoimg_cropAreaLabel =>
      'Área de recorte. Arraste para a mover, ou arraste um canto para a redimensionar.';

  @override
  String get mcoimg_importPreview => 'Pré-visualização';

  @override
  String get mcoimg_importOriginal => 'Original';

  @override
  String get mcoimg_importResult => 'Como enviada';

  @override
  String get mcoimg_importQuality => 'Tamanho e cores';

  @override
  String get mcoimg_scaling => 'Escala';

  @override
  String get mcoimg_scalingPixelArt => 'Pixel art';

  @override
  String get mcoimg_scalingPhoto => 'Fotografia';

  @override
  String get mcoimg_scalingHelp =>
      'Pixel art mantém bordos nítidos e cores exatas. Fotografia mistura os pixels vizinhos para um sombreado mais suave.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count cores';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count tons de cinzento';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count cores, conjunto alargado';
  }

  @override
  String get mcoimg_paletteExact => 'Esta paleta tem todas as cores da imagem.';

  @override
  String get mcoimg_transparency => 'Transparência';

  @override
  String get mcoimg_transparencyHelp =>
      'Os pixels MCOimg são totalmente transparentes ou sólidos. Os pixels parcialmente transparentes passam a transparentes ou são misturados com uma cor de fundo.';

  @override
  String get mcoimg_transparencyKeep => 'Manter transparente';

  @override
  String get mcoimg_transparencyFill => 'Preencher o fundo';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return 'Transparente abaixo de $percent% de opacidade';
  }

  @override
  String get mcoimg_backgroundColor => 'Cor de fundo';

  @override
  String get mcoimg_colorWhite => 'Branco';

  @override
  String get mcoimg_colorLightGray => 'Cinzento claro';

  @override
  String get mcoimg_colorDarkGray => 'Cinzento escuro';

  @override
  String get mcoimg_colorBlack => 'Preto';

  @override
  String get mcoimg_colorRed => 'Vermelho';

  @override
  String get mcoimg_colorGreen => 'Verde';

  @override
  String get mcoimg_colorBlue => 'Azul';

  @override
  String get mcoimg_colorYellow => 'Amarelo';

  @override
  String get mcoimg_bytesLabel => 'Bytes';

  @override
  String get mcoimg_format => 'Formato';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'A atualizar a pré-visualização…';

  @override
  String get mcoimg_tryHarder => 'Procurar mais';

  @override
  String get mcoimg_tryHarderHelp =>
      'Procura durante mais tempo uma codificação mais pequena. Pode demorar um pouco.';

  @override
  String get mcoimg_tryingHarder => 'A procurar mais…';

  @override
  String get mcoimg_tooBigTitle => 'Demasiado grande para enviar assim';

  @override
  String mcoimg_tooBigBody(int over) {
    return 'Excede em $over bytes o limite de um pacote. Ainda a pode abrir no editor para a simplificar, ou escolher um tamanho ou uma paleta mais pequenos.';
  }

  @override
  String get mcoimg_sendAsPhoto => 'Enviar como fotografia';

  @override
  String get mcoimg_optimizeToFit => 'Otimizar para caber';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'O desenho não cabe num pacote. Escolha uma versão que caiba. Nada muda até escolher uma.';

  @override
  String get mcoimg_optimizeToFitCurrent => 'Atual';

  @override
  String get mcoimg_fitExactPalette => 'Mesmas cores, paleta mais pequena';

  @override
  String mcoimg_fitPalette(String palette) {
    return 'Menos cores: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return 'Mais pequena: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone =>
      'Nenhuma versão mais pequena cabe. Simplifique o desenho ou use menos cores.';

  @override
  String get mcoimg_fitSearching => 'A procurar versões que caibam…';

  @override
  String get mcoimg_useThisVersion => 'Usar esta versão';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes bytes';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name começou uma partida de xadrez com $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name jogou $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name desistiu';
  }

  @override
  String get chess_noticeWatch => 'Ver';

  @override
  String get appSettings_gameNotices => 'Avisos de jogos nos canais';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Mostra as partidas de xadrez na conversa do canal. Pode ocultá-las num canal no menu desse canal. Ocultar não interrompe o jogo.';

  @override
  String get channels_gameNotices => 'Avisos de jogos';

  @override
  String get channels_gameNoticesShown => 'Visíveis neste canal';

  @override
  String get channels_gameNoticesHidden => 'Ocultos neste canal';

  @override
  String get channels_gameNoticesDefault => 'Conforme a definição da aplicação';

  @override
  String get chess_moveConfirmTitle => 'Jogar este lance?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Tem a certeza de que quer jogar $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Jogar';

  @override
  String get companionCli_title => 'CLI do Companion';

  @override
  String get companionCli_noReply => 'Não foi recebida resposta.';

  @override
  String get companionCli_requiresFirmware =>
      'Requer firmware v1.18+ (código de versão 14+)';

  @override
  String get settings_companionCliSubtitle =>
      'Executar comandos neste rádio companion';

  @override
  String get settings_contactsAndPrivacy => 'Contactos e privacidade';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'Tamanho do texto das conversas: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle =>
      'Também pode juntar ou afastar dois dedos numa conversa';

  @override
  String get appSettings_chatTextSizeSample =>
      'É assim que as suas mensagens vão aparecer.';

  @override
  String get appSettings_chatTextSizeReset => 'Repor tamanho predefinido';

  @override
  String get chat_messagePrivately => 'Mensagem privada';

  @override
  String chat_senderNotHeard(String name) {
    return 'Ainda não foi recebido nenhum anúncio de $name, por isso não é possível enviar-lhe uma mensagem privada.';
  }

  @override
  String get chat_addSenderTitle => 'Adicionar aos contactos?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name não está nos seus contactos. Adicionar para enviar uma mensagem privada?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'Qual $name?';
  }

  @override
  String get chat_pickSenderSubtitle => 'Há mais de um nó com este nome';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return 'Contactos cheios ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return 'Escolha um contacto para substituir por $name';
  }

  @override
  String get chat_contactsFullNoRoom =>
      'Os contactos estão cheios e todos são favoritos. Remova um primeiro.';

  @override
  String get chat_leastRecentlyActive => 'inativo há mais tempo';

  @override
  String get chat_replaceContactTitle => 'Substituir contacto?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return 'Remover $oldName dos contactos do rádio e adicionar $newName? O histórico da conversa com $oldName é mantido.';
  }

  @override
  String get chat_replaceContactConfirm => 'Substituir';

  @override
  String get shareChannel_title => 'Partilhar canal';

  @override
  String get shareChannel_scanHint => 'Leia este código para entrar no canal';

  @override
  String get shareChannel_warning =>
      'Qualquer pessoa com este código pode ler e escrever neste canal. Partilhe-o apenas com pessoas de confiança.';

  @override
  String get shareChannel_copyLink => 'Copiar ligação';

  @override
  String get shareChannel_linkCopied => 'Ligação do canal copiada';

  @override
  String get shareChannel_shareFailed => 'Não foi possível partilhar o canal';

  @override
  String channelSender_options(String name) {
    return 'Opções de $name';
  }

  @override
  String get scanner_noRadiosTitle => 'Nenhum rádio encontrado';

  @override
  String get scanner_checkRadioOn => 'O rádio está ligado e perto de si?';

  @override
  String get scanner_checkNotInUse =>
      'Já está ligado a outro telemóvel ou app? Desligue-o lá primeiro.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'O Bluetooth está ligado e esta app tem permissão para o usar?';

  @override
  String get scanner_scanFailedTitle => 'A procura não funcionou';

  @override
  String get scanner_scanFailedMessage =>
      'Desligue e volte a ligar o Bluetooth e depois toque em Procurar.';

  @override
  String get scanner_locationOffMessage =>
      'Esta versão do Android precisa da Localização para encontrar dispositivos Bluetooth. Ative a Localização e depois toque em Procurar.';

  @override
  String get scanner_notAllowedTitle =>
      'Esta app não tem permissão para usar o Bluetooth';

  @override
  String get scanner_notAllowedMessage =>
      'Abra as definições do dispositivo, permita o Bluetooth para esta app e toque novamente em Procurar.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Abra as definições do Android, depois Aplicações, depois esta app e Permissões. Permita Dispositivos próximos (no Android 11 ou anterior, permita Localização) e toque novamente em Procurar.';

  @override
  String get login_passwordRejected =>
      'Essa palavra-passe não foi aceite. Verifique-a e tente novamente.';

  @override
  String get login_noAnswer =>
      'Sem resposta. Pode estar desligado ou fora de alcance, ou a palavra-passe pode estar errada: uma palavra-passe errada muitas vezes não tem resposta. Verifique a palavra-passe ou altere aqui o encaminhamento e tente novamente.';

  @override
  String get login_notSent =>
      'Não foi possível enviar o início de sessão. Verifique se o rádio continua ligado e tente novamente.';

  @override
  String get login_usingSavedPassword =>
      'A iniciar sessão com a palavra-passe guardada…';

  @override
  String get snrIndicator_about =>
      'Este ícone mostra quão bem o seu rádio ouve os repetidores próximos. Mais barras significam um sinal mais forte.';

  @override
  String get snrIndicator_noneHeard =>
      'O seu rádio ainda não ouviu nenhum repetidor diretamente. Quando ouvir, o sinal aparece aqui e pode tocar nele para ver a lista.';

  @override
  String get contacts_showOnMap => 'Mostrar no mapa';

  @override
  String get contacts_myCode => 'O meu código';

  @override
  String get nav_chats => 'Conversas';

  @override
  String get chats_search => 'Procurar conversas e mensagens';

  @override
  String get chats_filterPeople => 'Pessoas';

  @override
  String get chats_noUnread => 'Nada por ler';

  @override
  String get chats_noPeople => 'Ainda não há mensagens com pessoas';

  @override
  String get chats_noPeopleHint =>
      'Escolha um contacto a quem escrever. As suas conversas aparecem aqui.';

  @override
  String get chats_empty => 'Ainda não há conversas';

  @override
  String get chats_emptyHint =>
      'Toque em + para escrever a alguém ou adicionar um canal. As suas conversas aparecem aqui.';

  @override
  String get chats_new => 'Nova conversa ou canal';

  @override
  String get chats_messageContact => 'Escrever a um contacto';

  @override
  String get chats_noContactsHint =>
      'Primeiro adicione um contacto e depois pode escrever-lhe.';

  @override
  String get chats_manageChannels => 'Gerir canais';

  @override
  String get chats_pin => 'Afixar no topo';

  @override
  String get chats_unpin => 'Desafixar';

  @override
  String get chats_pinned => 'Afixadas';

  @override
  String get chats_markAllReadConfirm =>
      'Marcar todas as conversas e canais como lidos? Não é possível anular.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'Mensagens';

  @override
  String get chats_nothingFound => 'Nada encontrado';

  @override
  String chats_showAll(int count) {
    return 'Mostrar tudo ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return 'A mostrar as $count mensagens mais recentes. Escreva mais para restringir a procura.';
  }

  @override
  String get radioStats_dotHint =>
      'O ponto na barra superior pisca enquanto o rádio transmite ou recebe.';

  @override
  String get pathTrace_notAvailableHint =>
      'Um nó do trajeto pode estar fora de alcance ou desligado.';

  @override
  String get settingsSearch_hint => 'Pesquisar definições';

  @override
  String get settingsSearch_noResults => 'Nenhuma definição encontrada';

  @override
  String get settingsSearch_wordsNodeName =>
      'o meu nome, nome de utilizador, alcunha, mudar nome, renomear';

  @override
  String get settingsSearch_wordsRadio =>
      'LoRa, frequência, alcance, predefinição, preset';

  @override
  String get settingsSearch_wordsTxPower =>
      'força do sinal, transmissão, alcance, sinal fraco, antena';

  @override
  String get settingsSearch_wordsLocation =>
      'posição, GPS, coordenadas, onde estou, local';

  @override
  String get settingsSearch_wordsShareLocation =>
      'partilhar localização, ocultar localização, posição, rastreio, privacidade';

  @override
  String get settingsSearch_wordsTelemetry =>
      'sensores, temperatura, bateria, medições, humidade';

  @override
  String get settingsSearch_wordsAutoAdd =>
      'adicionar pessoas, novos contactos, guardar sozinho, amigos, automático';

  @override
  String get settingsSearch_wordsTheme =>
      'modo escuro, modo noturno, modo claro, aspeto, fundo preto';

  @override
  String get settingsSearch_wordsColorTheme =>
      'cores, cor, estilo, fundo, aspeto';

  @override
  String get settingsSearch_wordsTextSize =>
      'tipo de letra, texto maior, letras grandes, zoom, aumentar letra';

  @override
  String get settingsSearch_wordsLanguage =>
      'mudar idioma, português, inglês, idioma, trocar língua';

  @override
  String get settingsSearch_wordsNotifications =>
      'alertas, sons, silenciar, sem som, avisos';

  @override
  String get settingsSearch_wordsImages =>
      'imagens, fotografias, fotos, câmara, foto';

  @override
  String get settingsSearch_wordsBattery =>
      'percentagem da bateria, nível de bateria errado, carga, pilha';

  @override
  String get settingsSearch_wordsUnits =>
      'quilómetros, milhas, distância, metros, pés';

  @override
  String get settingsSearch_wordsOfflineMap =>
      'descarregar mapa, guardar mapa, sem internet, mapa sem ligação, transferir';

  @override
  String get settingsSearch_wordsMapType =>
      'satélite, estilo do mapa, tipo de mapa, topográfico, relevo';

  @override
  String get settingsSearch_wordsFilter =>
      'spam, bloquear, esconder mensagens, lixo, silenciar palavras';

  @override
  String get settingsSearch_wordsTranslation =>
      'traduzir mensagens, língua estrangeira, idioma estrangeiro, tradutor';

  @override
  String get settingsSearch_wordsBackup =>
      'guardar os meus dados, transferir, telemóvel novo, importar, exportar';

  @override
  String get settingsSearch_wordsReboot =>
      'reinício, repor, bloqueado, não responde, voltar a ligar';

  @override
  String get settingsSearch_wordsDelete =>
      'remover, apagar, limpar, repor, eliminação';

  @override
  String get settingsSearch_wordsClock =>
      'relógio, hora errada, data, acertar hora, horário';

  @override
  String get settingsSearch_wordsLogs =>
      'comunicar problema, resolução de problemas, diagnóstico, erros, registos';

  @override
  String get settingsSearch_wordsAbout =>
      'versão, licenças, ajuda, informações';

  @override
  String get radioStats_noRepeaters => 'Nenhum nos últimos 30 minutos';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pacotes',
      one: '1 pacote',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => 'Repetidores ouvidos';

  @override
  String get repeatersHeard_info =>
      'Repetidores que o seu rádio ouviu nos últimos 30 minutos (anúncios, pacotes flood e respostas a procuras)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Repetidores ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return 'Ordenar: $order';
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
      other: '$countString de $totalString pacotes',
      one: '$countString de 1 pacote',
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
      other: '$first ou mais $count',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'Qual deles?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'Estes contactos partilham o ID $id, por isso a app não sabe qual deles o seu rádio ouviu';
  }

  @override
  String get repeatersHeard_identifyTitle => 'Identificar repetidores';

  @override
  String get repeatersHeard_identifyDescription =>
      'Pede aos repetidores ao alcance que se identifiquem, para listar os silenciosos e dar nome aos IDs partilhados';

  @override
  String get repeatersHeard_identifySend => 'Enviar pedido';

  @override
  String get repeatersHeard_identifySent =>
      'Pedido enviado. As respostas podem demorar alguns segundos a chegar.';

  @override
  String get repeatersHeard_sortPackets => 'Pacotes';

  @override
  String get repeatersHeard_sortLastHeard => 'Mais recente';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => 'Pacotes ouvidos';

  @override
  String packetsHeard_description(int count) {
    return 'Mais recentes primeiro. A app guarda os últimos $count';
  }

  @override
  String get packetsHeard_empty =>
      'Os pacotes que o seu rádio ouvir aparecem aqui';

  @override
  String get packetsHeard_noMatches => 'Nenhum pacote corresponde ao filtro';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novos',
      one: '1 novo',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar $count pacotes novos',
      one: 'Mostrar 1 pacote novo',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'Pacotes';

  @override
  String packetsHeard_listTitle(int count) {
    return 'Pacotes ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'Pacotes ($shown de $total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return 'em $minutes min';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return 'em $duration';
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
      'Mostrar só pacotes ouvidos mais de uma vez';

  @override
  String get packetsHeard_averageHops => 'Média hops';

  @override
  String packetsHeard_maxHops(int count) {
    return 'máx. $count';
  }

  @override
  String get packetsHeard_perMinute => 'Por minuto';

  @override
  String get packetsHeard_average => 'média';

  @override
  String get packetsHeard_types => 'Tipos';

  @override
  String get packetsHeard_tapToFilter => 'Toque para filtrar';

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
  String get packetsHeard_clearFilter => 'Limpar filtro';

  @override
  String get packetsHeard_typeAdvert => 'Anúncio';

  @override
  String get packetsHeard_typeChannelMessage => 'Mensagem de canal';

  @override
  String get packetsHeard_typeChannelData => 'Dados de canal';

  @override
  String get packetsHeard_typeDirectMessage => 'Mensagem direta';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => 'Caminho';

  @override
  String get packetsHeard_typeTrace => 'Trace';

  @override
  String get packetsHeard_typeRequest => 'Pedido';

  @override
  String get packetsHeard_typeResponse => 'Resposta';

  @override
  String get packetsHeard_typeAnonRequest => 'Pedido anónimo';

  @override
  String get packetsHeard_typeControl => 'Controlo';

  @override
  String get packetsHeard_typeMultipart => 'Multiparte';

  @override
  String get packetsHeard_typeRaw => 'Raw';

  @override
  String packetsHeard_typeOther(int number) {
    return 'Tipo $number';
  }

  @override
  String get packetsHeard_typeUnreadable => 'Ilegível';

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
    return 'Ouvido $number de $total';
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
  String get packetsHeard_via => 'via';

  @override
  String packetsHeard_moreHops(int count) {
    return 'mais $count';
  }

  @override
  String get packetsHeard_markYours => 'Seu';

  @override
  String get packetsHeard_markYourScan => 'A sua procura';

  @override
  String get packetsHeard_markNew => 'Novo';

  @override
  String get packetsHeard_markBadSignature => 'Assinatura inválida';

  @override
  String get packetsHeard_otherChannel => 'Outro canal';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'Canal $hash';
  }

  @override
  String get packetsHeard_encrypted => 'cifrado';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return 'Imagem de $sender · parte $part de $total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return 'Imagem de $sender · parte de reparação';
  }

  @override
  String get packetsHeard_picture => 'Imagem';

  @override
  String packetsHeard_dataType(String type) {
    return 'Tipo de dados $type';
  }

  @override
  String get packetsHeard_confirmsYours => 'Confirma a sua mensagem';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'partes',
      one: 'parte',
    );
    return 'mais $count $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'hops',
      one: 'hop',
    );
    return '$done de $total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => 'concluído';

  @override
  String get packetsHeard_discoverRequest => 'Pedido de descoberta';

  @override
  String get packetsHeard_discoverAnswer => 'Resposta de descoberta';

  @override
  String packetsHeard_tag(String tag) {
    return 'tag $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return 'ouviu-nos a $snr';
  }

  @override
  String get packetsHeard_time => 'Hora';

  @override
  String get packetsHeard_path => 'Caminho';

  @override
  String get packetsHeard_pathZeroHop => 'Ouvido diretamente do remetente';

  @override
  String get packetsHeard_route => 'Rota';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam $count hops',
      one: 'falta 1 hop',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return 'região $name';
  }

  @override
  String get packetsHeard_regionUnknown => 'Região desconhecida';

  @override
  String get packetsHeard_regionNowhere => 'Não reencaminhado';

  @override
  String get packetsHeard_allRegions => 'todas as regiões';

  @override
  String get packetsHeard_signal => 'Sinal';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => 'Primeira receção';

  @override
  String get packetsHeard_sentAt => 'Hora de envio';

  @override
  String get packetsHeard_compression => 'Compressão';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'Hash';

  @override
  String get packetsHeard_key => 'Chave';

  @override
  String get packetsHeard_name => 'Nome';

  @override
  String get packetsHeard_location => 'Localização';

  @override
  String get packetsHeard_locationNotShared => 'Não partilhada';

  @override
  String get packetsHeard_signedAt => 'Assinado em';

  @override
  String get packetsHeard_snrPerHop => 'SNR por hop';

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
    return 'cerca de $ms ms no ar';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return 'cerca de $seconds s no ar';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'Cabeçalho',
      'transportCodes': 'Códigos de transporte',
      'pathLength': 'Comprimento do caminho',
      'path': 'Caminho',
      'snrs': 'SNRs',
      'destination': 'Destino',
      'source': 'Origem',
      'senderKey': 'Chave do remetente',
      'mac': 'MAC',
      'encrypted': 'Cifrado',
      'channelHash': 'Hash do canal',
      'publicKey': 'Chave pública',
      'timestamp': 'Data/hora',
      'signature': 'Assinatura',
      'flags': 'Flags',
      'location': 'Localização',
      'features': 'Funcionalidades',
      'name': 'Nome',
      'ackCode': 'Código ACK',
      'multipart': 'Partes',
      'tag': 'Tag',
      'authCode': 'Código de autenticação',
      'traceFlags': 'Flags',
      'traceRoute': 'Rota',
      'controlType': 'Subtipo',
      'typeFilter': 'Filtro de tipo',
      'since': 'Desde',
      'snr': 'SNR',
      'key': 'Chave',
      'other': 'Dados',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'Flood de transporte',
      'flood': 'Flood',
      'direct': 'Direto',
      'other': 'Direto de transporte',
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
      other: 'IDs de $width bytes',
      one: 'IDs de 1 byte',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_decrypted => 'decifrado';

  @override
  String get packetsHeard_signatureValid => 'Corresponde à chave';

  @override
  String get packetsHeard_sinceAny => 'Qualquer altura';

  @override
  String get packetsHeard_copyAll => 'Copiar tudo';

  @override
  String packetsHeard_copyValue(String name) {
    return 'Copiar $name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return 'Copiado: $name';
  }

  @override
  String get packetsHeard_bytesCopied => 'Bytes do pacote copiados';

  @override
  String get packetsHeard_openContact => 'Abrir contacto';

  @override
  String get packetsHeard_viewPath => 'Ver caminho';

  @override
  String get radioStats_sectionRepeaters => 'Repetidores vistos';

  @override
  String get radioStats_settingsSummary =>
      'Sinal, pacotes, repetidores e airtime';

  @override
  String get radioStats_noReply =>
      'O rádio ainda não respondeu. As estatísticas do rádio requerem firmware companion v1.11 ou superior';

  @override
  String radioStats_signalDescription(String span) {
    return 'Ruído de fundo e pacotes que o seu rádio ouviu, $span';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'Ruído de fundo e RSSI dos pacotes, $span';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'Ruído de fundo de $min a $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'RSSI dos pacotes de $min a $max dBm';
  }

  @override
  String get radioStats_legendNoise => 'Ruído de fundo';

  @override
  String get radioStats_legendPackets => 'RSSI dos pacotes';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '${minutes}min';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get radioStats_axisNow => 'agora';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => 'pacotes por minuto';

  @override
  String get radioStats_axisSecondsPerMinute => 'segundos no ar por minuto';

  @override
  String get radioStats_sectionPackets => 'Pacotes recentes';

  @override
  String radioStats_packetsDescription(String span) {
    return 'Pacotes que o seu rádio ouviu, $span';
  }

  @override
  String get radioStats_lastPacket => 'Último pacote';

  @override
  String radioStats_secondsAgo(int seconds) {
    return 'há ${seconds}s';
  }

  @override
  String get radioStats_heard => 'Ouvidos';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes min';
  }

  @override
  String radioStats_packetsChart(String span) {
    return 'Pacotes ouvidos por minuto, $span';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return 'Máximo num minuto: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return 'Nenhum nos últimos $minutes min';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'Repetidores que o seu rádio ouviu, $span';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString mais';
  }

  @override
  String get radioStats_timeOnAir => 'Tempo no ar';

  @override
  String radioStats_averageOver(int minutes) {
    return 'média em $minutes min';
  }

  @override
  String get radioStats_averageSinceStart => 'média, desde o arranque';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'Tempo que o seu rádio passou a enviar e a receber, $span';
  }

  @override
  String get radioStats_sectionSinceStart => 'Airtime desde o arranque';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return 'Totais desde que o seu rádio arrancou, há $duration';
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
      'Os dados são mais detalhados com esta janela aberta (lidos a cada 1s em vez de 30s em segundo plano)';

  @override
  String radioStats_airtimeChart(String span) {
    return 'Segundos no ar por minuto, $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return 'Transmissão $tx s, receção $rx s';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'ruído de fundo ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets pacotes',
      one: '1 pacote',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'Pedidos';

  @override
  String telemetry_intervalValue(int seconds) {
    return '${seconds}s';
  }

  @override
  String get telemetry_shorterInterval => 'Intervalo mais curto';

  @override
  String get telemetry_longerInterval => 'Intervalo mais longo';

  @override
  String get telemetry_fewerRequests => 'Menos pedidos';

  @override
  String get telemetry_moreRequests => 'Mais pedidos';

  @override
  String telemetry_valueRange(int min, int max) {
    return 'Introduza um número de $min a $max';
  }

  @override
  String get telemetry_start => 'Iniciar';

  @override
  String get telemetry_stop => 'Parar';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'Pedido $current de $total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return 'Próximo em ${seconds}s';
  }

  @override
  String get telemetry_autoWaiting => 'A aguardar…';

  @override
  String get telemetry_autoNoReply => 'Sem resposta ao último pedido';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pedidos',
      one: '1 pedido',
    );
    return 'A cada ${seconds}s, $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return 'Atualizado $time';
  }

  @override
  String get telemetry_history => 'Histórico';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respostas desde $time',
      one: '1 resposta desde $time',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo =>
      'Os gráficos começam na segunda resposta';

  @override
  String get telemetry_moreRepliesHint =>
      'Os gráficos começam na segunda resposta. Inicie a atualização automática, ou atualize, para recolher mais.';

  @override
  String get telemetry_noReplyTitle => 'Sem resposta';

  @override
  String get telemetry_rememberReplies => 'Lembrar respostas';

  @override
  String telemetry_rememberDescription(int count) {
    return 'Últimas $count respostas, com GPS';
  }

  @override
  String get telemetry_nothingSaved => 'Ainda nada guardado';

  @override
  String telemetry_savedSince(int count, String date) {
    return 'Guardadas: $count, desde $date';
  }

  @override
  String get telemetry_clearSaved => 'Limpar respostas guardadas';

  @override
  String get telemetry_clearSavedTitle => 'Limpar respostas guardadas?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Isto elimina $count respostas guardadas deste nó.',
      one: 'Isto elimina 1 resposta guardada deste nó.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle => 'Deixar de lembrar respostas?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Desativar elimina $count respostas guardadas deste nó.',
      one: 'Desativar elimina 1 resposta guardada deste nó.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'Desativar';

  @override
  String get telemetry_rangeVisit => 'Esta visita';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'Todas';

  @override
  String get telemetry_table => 'Tabela';

  @override
  String get telemetry_charts => 'Gráficos';

  @override
  String get telemetry_joinDots => 'Unir os pontos';

  @override
  String telemetry_min(String value) {
    return 'Mín. $value';
  }

  @override
  String telemetry_avg(String value) {
    return 'Méd. $value';
  }

  @override
  String telemetry_max(String value) {
    return 'Máx. $value';
  }

  @override
  String get telemetry_visitsNote =>
      'Uma linha tracejada marca uma nova visita.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posições',
      one: '1 posição',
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
    return '$label: $count respostas, de $min a $max, mais recente $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'Histórico de telemetria';
}
