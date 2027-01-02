// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => '연락처';

  @override
  String get nav_channels => '채널';

  @override
  String get nav_map => '지도';

  @override
  String get common_cancel => '취소';

  @override
  String get common_ok => '확인';

  @override
  String get common_connect => '연결하기';

  @override
  String get common_unknownDevice => '알 수 없는 장치';

  @override
  String get common_save => '저장';

  @override
  String get common_delete => '삭제';

  @override
  String get common_deleteAll => '모두 삭제';

  @override
  String get common_close => '닫기';

  @override
  String get common_done => '완료';

  @override
  String get common_edit => '수정';

  @override
  String get common_add => '추가';

  @override
  String get common_settings => '설정';

  @override
  String get common_disconnect => '연결 해제';

  @override
  String get common_connected => '연결됨';

  @override
  String get common_disconnected => '연결 해제됨';

  @override
  String get common_create => '만들기';

  @override
  String get common_continue => '계속';

  @override
  String get common_share => '공유';

  @override
  String get common_copy => '복사';

  @override
  String get common_retry => '다시 시도';

  @override
  String get common_hide => '숨기기';

  @override
  String get common_remove => '제거';

  @override
  String get common_undo => '되돌리기';

  @override
  String get messageStatus_sent => '전송됨';

  @override
  String get messageStatus_delivered => '전달됨';

  @override
  String get messageStatus_pending => '전송 중';

  @override
  String get messageStatus_failed => '전송 실패';

  @override
  String get messageStatus_repeated => '반복 수신됨';

  @override
  String get messageStatus_failedChannel => '이 라디오로 메시지를 보낼 수 없습니다.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return '아직 충분한 리피터에서 들리지 않았습니다. $maxResends회 중 $resends회 재전송했습니다.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return '전송했지만, $required개 중 $hops개의 리피터에서만 되돌아왔습니다. 이 라디오가 수신할 수 있는 범위보다 더 멀리 갔을 수도 있습니다.';
  }

  @override
  String get messageStatus_sentChannel =>
      '전송됨. 채널은 전달을 확인하지 않으므로, 이 라디오가 보냈다는 의미만 있습니다.';

  @override
  String get messageStatus_sentDirect => '전송됨. 연락처의 확인을 기다리는 중입니다.';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
      one: '1회',
    );
    return '$_temp0 들림. 가까운 리피터가 전달했습니다.';
  }

  @override
  String get urlImage_enable => 'URL 이미지 활성화';

  @override
  String get urlImage_possible => 'URL 이미지일 수 있습니다. 설정에서 활성화하세요.';

  @override
  String get urlImage_disabledInAppSettings => '앱 설정에서 꺼져 있습니다';

  @override
  String get common_reboot => '재부팅';

  @override
  String get common_loading => '불러오는 중...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => '자동 새로고침';

  @override
  String get common_interval => '간격';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => '블루투스';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'IP 주소';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => '포트';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => 'IP 주소가 필요합니다.';

  @override
  String get tcpErrorPortInvalid => '포트 번호는 1에서 65535 사이여야 합니다.';

  @override
  String get tcpErrorUnsupported => '이 플랫폼에서는 TCP 트랜스포트를 지원하지 않습니다.';

  @override
  String get tcpErrorTimedOut => 'TCP 연결이 시간 초과되었습니다.';

  @override
  String tcpConnectionFailed(String error) {
    return 'TCP 연결 실패: $error';
  }

  @override
  String get usbScreenSubtitle => '감지된 시리얼 장치를 선택하고 MeshCore 노드에 직접 연결하십시오.';

  @override
  String get usbScreenStatus => 'USB 장치를 선택하세요.';

  @override
  String get usbScreenNote =>
      'USB 직렬 통신은 지원되는 Android 기기 및 데스크톱 플랫폼에서 사용할 수 있습니다.';

  @override
  String get usbScreenEmptyState => 'USB 장치가 없습니다. 하나 연결한 뒤 새로고침하세요.';

  @override
  String get usbScreenEmptyStateAuto => 'USB 장치가 없습니다. 하나 연결하면 여기에 표시됩니다.';

  @override
  String get usbErrorPermissionDenied => 'USB 접근 권한이 거부되었습니다.';

  @override
  String get usbErrorDeviceMissing => '선택한 USB 장치를 더 이상 사용할 수 없습니다.';

  @override
  String get usbErrorInvalidPort => '유효한 USB 장치를 선택하세요.';

  @override
  String get usbErrorBusy => '다른 USB 연결 요청이 이미 진행 중입니다.';

  @override
  String get usbErrorNotConnected => 'USB 장치가 연결되지 않았습니다.';

  @override
  String get usbErrorOpenFailed => '선택한 USB 장치를 열 수 없습니다.';

  @override
  String get usbErrorConnectFailed => '선택한 USB 장치에 연결하지 못했습니다.';

  @override
  String get usbErrorUnsupported => '이 플랫폼에서는 USB 직렬 통신을 지원하지 않습니다.';

  @override
  String get usbErrorAlreadyActive => 'USB 연결이 이미 활성 상태입니다.';

  @override
  String get usbErrorNoDeviceSelected => 'USB 장치가 선택되지 않았습니다.';

  @override
  String get usbErrorPortClosed => 'USB 연결이 열려 있지 않습니다.';

  @override
  String get usbErrorConnectTimedOut =>
      '연결 시간이 초과되었습니다. 장치에 USB Companion 펌웨어가 있는지 확인하세요.';

  @override
  String get usbFallbackDeviceName => '웹 시리얼 장치';

  @override
  String get usbStatus_searching => 'USB 장치 검색 중...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB 연결 실패: $error';
  }

  @override
  String get scanner_scanning => '장치 검색 중...';

  @override
  String get scanner_connecting => '연결 중...';

  @override
  String get scanner_disconnecting => '연결 해제 중...';

  @override
  String get scanner_notConnected => '연결되지 않음';

  @override
  String scanner_connectedTo(String deviceName) {
    return '$deviceName에 연결됨';
  }

  @override
  String get scanner_searchingDevices => 'MeshCore 장치를 검색 중...';

  @override
  String get scanner_tapToScan => 'MeshCore 장치를 찾기 위해 스캔 버튼을 누르세요.';

  @override
  String scanner_connectionFailed(String error) {
    return '연결 실패: $error';
  }

  @override
  String get scanner_stop => '멈춰';

  @override
  String get scanner_scan => '스캔';

  @override
  String get scanner_bluetoothOff => '블루투스가 꺼져 있습니다.';

  @override
  String get scanner_bluetoothOffMessage => '기기를 검색하려면 블루투스를 켜세요.';

  @override
  String get scanner_browserCannotConnect => '이 브라우저에서는 무전기에 연결할 수 없습니다';

  @override
  String get scanner_browserCannotConnectMessage =>
      '컴퓨터의 Chrome 또는 Edge, 혹은 Android의 Chrome에서 이 페이지를 HTTPS로 여세요. 또는 MeshCore Open 앱을 사용하세요.';

  @override
  String get scanner_enableBluetooth => '블루투스 켜기';

  @override
  String get scanner_getNodeTitle => '새 노드가 필요하신가요?';

  @override
  String get scanner_getNodeBody =>
      '지갑 크기에 MeshCore 구동, 듀얼 밴드 GPS, 방수, 5일 배터리.';

  @override
  String get scanner_getNodeAction => '여기서 구하기';

  @override
  String get scanner_getNodeDisclosure =>
      '제휴 링크: 구매할 때마다 MeshCore Open을 후원하게 됩니다.';

  @override
  String get scanner_bluetoothWebUnsupported =>
      '이 브라우저 또는 이 기기에서는 블루투스를 사용할 수 없습니다. 대신 USB로 연결하세요.';

  @override
  String get scanner_webNoAnswer =>
      '무전기에서 응답이 없습니다. 전원이 켜져 있고, 통신 범위 안에 있으며, 다른 기기에 연결되어 있지 않은지 확인하세요. 이전에 이 기기와 페어링한 적이 있다면 시스템 블루투스 설정에서 삭제한 후 다시 시도하세요.';

  @override
  String get scanner_webPairingFailed =>
      '페어링이 완료되지 않았습니다. 다시 시도하고, 시스템에서 요청하면 무전기의 PIN을 입력하세요.';

  @override
  String get scanner_webPickAgain =>
      '브라우저가 더 이상 무전기를 찾지 못합니다. 스캔 버튼을 누르고 무전기를 다시 선택하세요.';

  @override
  String get device_quickSwitch => '빠른 전환';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => '설정';

  @override
  String get settings_deviceInfo => '장치 정보';

  @override
  String get settings_appSettings => '앱 설정';

  @override
  String get settings_appSettingsSubtitle => '알림, 메시징, 지도 설정';

  @override
  String get settings_exportData => '데이터 내보내기';

  @override
  String get settings_exportSubtitle => '북마크 및 연락처 위치';

  @override
  String get backupRestore_title => '백업 및 복원';

  @override
  String get backupRestore_backupSubtitle => '앱 데이터와 무선 설정을 파일에 저장';

  @override
  String get backupRestore_restoreTitle => '백업 복원';

  @override
  String get backupRestore_restoreSubtitle => '파일에서 앱 데이터와 무선 설정 불러오기';

  @override
  String get backupRestore_backupWarning =>
      '백업에는 무전기의 개인 키, 채널 키, 메시지 기록, 저장된 비밀번호, API 키가 포함될 수 있습니다. 파일을 안전한 곳에 보관하세요.';

  @override
  String get backupRestore_passwordOptional =>
      '선택 사항: 비밀번호를 설정하면 파일이 암호화됩니다. 비밀번호가 없으면 파일이 암호화되지 않은 상태로 저장됩니다.';

  @override
  String get backupRestore_importUnavailable =>
      '비밀번호를 확인하거나 지원되는 백업 파일을 선택하세요.';

  @override
  String get backupRestore_unsupportedFile => '이 파일은 지원되는 백업이 아닙니다.';

  @override
  String get backupRestore_restoreInfo =>
      '복원한 항목이 앱과 무전기의 기존 내용을 대체합니다. 대부분의 항목은 무전기가 연결되어 있어야 합니다.';

  @override
  String get backupRestore_fileHeader => '백업 파일';

  @override
  String get backupRestore_chooseFile => '파일 열기';

  @override
  String get backupRestore_chooseFileHint => '백업 파일을 열려면 누르세요';

  @override
  String get backupRestore_deviceName => '장치 이름';

  @override
  String get backupRestore_privateKey => '개인 키(민감)';

  @override
  String get backupRestore_publicKey => '공개 키';

  @override
  String get backupRestore_radioSettings => '무선 설정';

  @override
  String get backupRestore_regions => '지역';

  @override
  String get backupRestore_location => '위치';

  @override
  String get backupRestore_contactSettings => '연락처 설정';

  @override
  String get backupRestore_privacySettings => '개인정보 설정';

  @override
  String get backupRestore_contactsData => '연락처';

  @override
  String get backupRestore_perContactSettings => '연락처별 설정';

  @override
  String get backupRestore_contactGroups => '연락처 그룹';

  @override
  String get backupRestore_contactHistory => '연락처 기록';

  @override
  String get backupRestore_channelsData => '채널';

  @override
  String get backupRestore_channelFilters => '메시지 필터 설정';

  @override
  String get backupRestore_channelSettings => '채널 설정';

  @override
  String get backupRestore_communities => '커뮤니티';

  @override
  String get backupRestore_channelHistory => '채널 기록';

  @override
  String get backupRestore_appSettings => '앱 설정';

  @override
  String get backupRestore_ipfsKey => 'IPFS API 키(민감)';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API 키(민감)';

  @override
  String get backupRestore_contacts => '연락처';

  @override
  String get backupRestore_discoveredContacts => '발견된 연락처';

  @override
  String get backupRestore_bookmarks => '북마크';

  @override
  String get backupRestore_messages => '메시지';

  @override
  String get backupRestore_itemsHeader => '항목';

  @override
  String get backupRestore_selectAll => '모두 선택';

  @override
  String get backupRestore_channels => '채널';

  @override
  String get backupRestore_backup => '백업 만들기';

  @override
  String get backupRestore_restore => '선택 항목 복원';

  @override
  String get backupRestore_backupComplete => '백업 파일을 만들었습니다.';

  @override
  String get backupRestore_restoreComplete =>
      '복원이 완료되었습니다. 무전기 ID를 복원했다면 다시 연결하세요.';

  @override
  String get backupRestore_missingModelsTitle => '모델이 다운로드되지 않음';

  @override
  String get backupRestore_missingModelsMessage =>
      '복원된 설정에서 선택한 모델이 이 기기에 없습니다. 지금 다운로드할까요?';

  @override
  String get backupRestore_downloadModels => '모델 다운로드';

  @override
  String get backupRestore_downloading => '다운로드 중…';

  @override
  String get backupRestore_cancelDownload => '다운로드 취소';

  @override
  String backupRestore_failed(String error) {
    return '백업 작업 실패: $error';
  }

  @override
  String get backupRestore_fileTooLarge => '백업 파일이 100 MB 제한보다 큽니다.';

  @override
  String get backupRestore_replaceIdentityTitle => '무전기 ID를 교체할까요?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      '이렇게 하면 연결된 무전기의 개인 키가 교체되고 ID가 바뀝니다. 의도한 경우에만 계속하세요.';

  @override
  String get backupRestore_confirmRestoreTitle => '선택한 항목을 복원할까요?';

  @override
  String get backupRestore_confirmRestoreMessage =>
      '선택한 항목이 앱과 무전기의 현재 항목을 대체합니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get settings_nodeSettings => '노드 설정';

  @override
  String get settings_nodeName => '노드 이름';

  @override
  String get settings_nodeNameNotSet => '설정되지 않음';

  @override
  String get settings_nodeNameHint => '노드 이름을 입력하세요';

  @override
  String get nodeName_info =>
      '이름에 쓰는 1바이트마다 채널 메시지에 쓸 수 있는 공간이 1바이트 줄어듭니다. 한글, 한자, 이모지는 한 글자에 여러 바이트를 사용합니다.';

  @override
  String get nodeName_messageLength => '메시지 길이';

  @override
  String get nodeName_channelMessages => '채널 메시지';

  @override
  String get nodeName_channelMessagesSubtitle => '이름 길이만큼 줄어듦';

  @override
  String get nodeName_directMessages => '직접 메시지';

  @override
  String get nodeName_directMessagesSubtitle => '이름의 영향을 받지 않음';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count바이트 사용 가능',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '제한을 $count바이트 초과합니다',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => '이름 변경';

  @override
  String get settings_radioSettings => '라디오 설정';

  @override
  String get settings_radioSettingsSubtitle => '주파수, 전력, 확산 계수';

  @override
  String get settings_unsavedChangesMessage => '라디오에 저장되지 않은 변경 사항이 있습니다.';

  @override
  String get settings_radioSettingsUpdated => '라디오 설정이 업데이트되었습니다.';

  @override
  String get settings_radioSettingsNotApplied => '라디오가 이 설정을 적용하지 않았습니다';

  @override
  String get settings_pathHashModeNotApplied =>
      '라디오 설정은 적용되었지만 라디오가 새 경로 해시 크기를 확인하지 않았습니다';

  @override
  String get settings_regionSettings => '지역';

  @override
  String get settings_regionSettingsSubtitle => '저장된 지역 관리';

  @override
  String get settings_regionEmptyExplanation =>
      '지역을 설정하면 플러딩 메시지는 그 지역 안의 리피터만 전달합니다. 가까운 리피터에서 가져오거나 이름으로 추가하세요.';

  @override
  String get settings_regionFetchFromRepeaters => '리피터에서 가져오기';

  @override
  String get settings_regionDefault => '기본 지역';

  @override
  String get settings_regionDefaultSubtitle => '지역이 설정되지 않은 채널에 사용됩니다';

  @override
  String get settings_regionDefaultNone => '없음';

  @override
  String settings_regionUseRadioDefault(String region) {
    return '무전기 기본값 ($region)';
  }

  @override
  String get settings_regionNoRegion => '지역 없음 (범위 미지정)';

  @override
  String get settings_regionRadioDefault => '무전기 기본 지역';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      '무전기에 저장됩니다. 지역 없이 보내는 플러딩은 이 앱과 무전기에 연결된 다른 앱 모두 이 지역을 사용합니다.';

  @override
  String get settings_regionRadioDefaultUpdated => '무전기 기본 지역을 업데이트했습니다';

  @override
  String get settings_regionRadioDefaultFailed => '무전기 기본 지역을 업데이트하지 못했습니다';

  @override
  String get settings_regionManagement_screenTitle => '지역 관리';

  @override
  String get settings_regionNameHint => '지역 이름 입력';

  @override
  String get settings_regionAddRegion => '지역 추가';

  @override
  String get settings_regionFetchRegions => '리피터에서 지역을 가져옵니다.';

  @override
  String get settings_regionFetchRegionsFail => '어떤 지역도 발견되지 않았습니다.';

  @override
  String get settings_regionFetchRegionsAlreadyExists => '이 지역은 이미 추가되었습니다.';

  @override
  String get settings_regionName => '지역 이름';

  @override
  String get settings_regionDeleted => '지역 삭제';

  @override
  String get settings_deleteRegion => '지역 삭제';

  @override
  String settings_deleteRegionConfirm(String region) {
    return '\"$region\"을(를) 지역 목록에서 삭제하시겠습니까?';
  }

  @override
  String get settings_location => '위치';

  @override
  String get settings_locationSubtitle => 'GPS 좌표';

  @override
  String get location_coordinates => '좌표';

  @override
  String get location_coordinatesDescription =>
      '노드의 위치입니다. 지도에 표시되고 위치를 공유할 때 사용됩니다. 개인 정보 설정의 \'어드버트 위치\'가 켜져 있으면 어드버트에도 포함됩니다.';

  @override
  String get location_pickOnMap => '지도에서 선택';

  @override
  String get locationPicker_hint => '지도를 드래그하거나 눌러서 핀을 놓으세요.';

  @override
  String get locationPicker_useLocation => '이 위치 사용';

  @override
  String get settings_locationUpdated => '위치 및 GPS 설정이 업데이트되었습니다.';

  @override
  String get settings_locationBothRequired => '위도와 경도를 모두 입력하세요.';

  @override
  String get settings_locationInvalid => '유효하지 않은 위도 또는 경도.';

  @override
  String get settings_locationGPSEnable => 'GPS 활성화';

  @override
  String get settings_locationGPSEnableSubtitle =>
      '라디오의 GPS로 위치 정보를 계속 업데이트합니다.';

  @override
  String get settings_locationIntervalSec => '업데이트 간격 (초)';

  @override
  String get settings_locationIntervalHelper => '60~86399초';

  @override
  String get settings_locationIntervalInvalid =>
      '간격은 최소 60초 이상, 86400초 미만이어야 합니다.';

  @override
  String get settings_latitude => '위도';

  @override
  String get settings_longitude => '경도';

  @override
  String get settings_contactSettings => '연락처 설정';

  @override
  String get settings_contactSettingsSubtitle => '연락처 추가 방식 설정';

  @override
  String get settings_privacyMode => '개인 정보 보호 모드';

  @override
  String get settings_privacyModeSubtitle => '어드버트에 이름/위치 정보 숨기기';

  @override
  String get settings_privacyModeToggle =>
      '어드버트에 자신의 이름과 위치를 숨기기 위해 개인 정보 보호 모드를 켜거나 끄십시오.';

  @override
  String get settings_privacyModeEnabled => '개인 정보 보호 모드 활성화';

  @override
  String get settings_privacyModeDisabled => '개인 정보 보호 모드 비활성화';

  @override
  String get settings_privacy => '개인 정보 설정';

  @override
  String get settings_privacySubtitle => '어떤 정보를 공유할지 통제하세요';

  @override
  String get settings_privacySettingsDescription =>
      '어떤 정보를 기기가 다른 사람들과 공유할지 선택하세요.';

  @override
  String get settings_denyAll => '모든 것을 부정';

  @override
  String get settings_allowByContact => '연락처 표시 기능 활성화';

  @override
  String get settings_allowAll => '모든 것을 허용';

  @override
  String get settings_telemetryBaseMode => '원격 모니터링 기본 설정';

  @override
  String get settings_telemetryLocationMode => '텔레메트리 위치 모드';

  @override
  String get settings_telemetryEnvironmentMode => '텔레메트리 환경 모드';

  @override
  String get settings_telemetryPerContactHint =>
      '특정 연락처에 허용하려면 해당 채팅을 열고 메뉴에서 연락처 설정을 선택하세요.';

  @override
  String get settings_advertLocation => '어드버트 위치';

  @override
  String get settings_advertLocationSubtitle => '어드버트에 위치 정보를 포함하세요.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'GPS 업데이트 시 제로 홉 어드버트 자동 전송';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'GPS 위치가 변경되면 제로 홉 어드버트를 전송합니다(어드버트에 위치 포함 필요).';

  @override
  String get settings_multiAck => '다중 ACK';

  @override
  String get settings_multiAckSubtitle =>
      '확인 응답(ACK)이 직접 경로로 돌아갈 때 1개 대신 2개 보냅니다. 더 안정적이지만 전송 시간을 더 많이 사용합니다.';

  @override
  String get settings_telemetryModeUpdated => '텔레메트리 모드 업데이트 완료';

  @override
  String get settings_actions => '행동';

  @override
  String get settings_deleteAllPaths => '모든 경로 삭제';

  @override
  String get settings_deleteAllPathsSubtitle => '모든 연락처에 대한 앱의 경로 기록을 지웁니다';

  @override
  String get settings_allPathsDeleted => '경로를 삭제했습니다';

  @override
  String get settings_deleteAllTelemetry => '모든 텔레메트리 기록 삭제';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      '모든 노드의 저장된 텔레메트리 응답을 삭제합니다';

  @override
  String get settings_allTelemetryDeleted => '텔레메트리 기록을 삭제했습니다';

  @override
  String get settings_deleteAllContacts => '모든 연락처 삭제';

  @override
  String get settings_deleteAllContactsSubtitle => '라디오에 저장된 모든 연락처를 제거합니다';

  @override
  String get settings_deleteAllContactsConfirm =>
      '모든 연락처가 라디오에서 제거되고 채팅 기록과 텔레메트리도 삭제되며 실행 취소할 수 없습니다.';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return '$total개 중 $done개 제거 중';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연락처 $count개를 제거했습니다',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => '연락처를 새로고침했습니다';

  @override
  String get settings_rebootSent => '재부팅을 보냈습니다. 라디오 연결이 끊어집니다.';

  @override
  String get settings_sendAdvertisement => '어드버트 전송';

  @override
  String get settings_sendAdvertisementSubtitle => '현재 존재를 방송합니다.';

  @override
  String get settings_advertisementSent => '어드버트가 전송되었습니다.';

  @override
  String get settings_syncTime => '시간 동기화';

  @override
  String get settings_syncTimeSubtitle => '장치 시계를 휴대폰 시간으로 설정';

  @override
  String get settings_timeSent => '시간을 라디오로 보냈습니다';

  @override
  String get settings_radioNoReply => '라디오에서 응답이 없습니다';

  @override
  String get settings_refreshContacts => '연락처 새로고침';

  @override
  String get settings_refreshContactsSubtitle => '장치에서 연락처 목록을 다시 불러오기';

  @override
  String get settings_rebootDevice => '장치 재부팅';

  @override
  String get settings_rebootDeviceSubtitle => 'MeshCore 장치를 재부팅합니다';

  @override
  String get settings_rebootDeviceConfirm => '정말 장치를 재부팅하시겠습니까? 연결이 끊어집니다.';

  @override
  String get settings_debug => '디버그';

  @override
  String get settings_companionDebugLog => '동반 디버깅 로그';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB 명령어, 응답 및 원시 데이터';

  @override
  String get settings_appDebugLog => '앱 디버그 로그';

  @override
  String get settings_appDebugLogSubtitle => '애플리케이션 디버그 메시지';

  @override
  String get settings_about => '정보';

  @override
  String get settings_aboutTheApp => '앱 정보';

  @override
  String settings_aboutLegalese(String year) {
    return '$year MeshCore 오픈 소스 프로젝트';
  }

  @override
  String get settings_aboutDescription =>
      'MeshCore LoRa 메시 네트워크 장치를 위한 오픈소스 Flutter 클라이언트.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS 고도 데이터: Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => '프로젝트';

  @override
  String get about_sourceCode => '소스 코드';

  @override
  String get about_license => '라이선스';

  @override
  String get about_openSourceLicenses => '오픈소스 라이선스';

  @override
  String get about_credits => '크레딧';

  @override
  String get about_contributors => '기여자';

  @override
  String get settings_infoName => '이름';

  @override
  String get settings_infoStatus => '상태';

  @override
  String get settings_infoBattery => '배터리';

  @override
  String get settings_infoPublicKey => '공개 키';

  @override
  String get settings_publicKeyCopied => '공개 키가 복사되었습니다';

  @override
  String get settings_infoFirmware => '펌웨어';

  @override
  String get settings_presets => '프리셋';

  @override
  String get settings_radioParameters => '파라미터';

  @override
  String get settings_presetCustom => '사용자 지정';

  @override
  String get settings_frequency => '주파수 (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0 MHz';

  @override
  String get settings_frequencyInvalid => '유효하지 않은 주파수 (150-2500 MHz)';

  @override
  String get settings_bandwidth => '대역폭';

  @override
  String get settings_spreadingFactor => '확산 계수';

  @override
  String get settings_codingRate => '코딩 속도';

  @override
  String get settings_txPower => '송신 전력 (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min~$max dBm';
  }

  @override
  String get settings_txPowerInvalid => '유효하지 않은 송신 전력 (0-22 dBm)';

  @override
  String get settings_clientRepeat => '오프그리드 반복 모드';

  @override
  String get settings_clientRepeatDescription =>
      '이 장치가 패킷을 중계할 수 있게 합니다. 리피터 커버리지가 없는 곳에서 사용하기 위한 기능입니다.\n\n이 모드는 제한된 주파수만 사용합니다. ON으로 설정하면 더 넓은 메시와의 연결이 끊어질 가능성이 높습니다. 통신하는 모든 노드는 주파수, 대역폭, 확산 계수(SF)가 같아야 합니다. 코딩 속도(CR)만 달라도 됩니다.';

  @override
  String get settings_clientRepeatSwitch => '반복 모드';

  @override
  String get settings_clientRepeatNote =>
      '참고: OFF로 설정하면 이전 주파수로 돌아갑니다. 이후 메시에 연결할 수 없으면 프리셋/파라미터를 확인하세요.';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return '오프그리드 반복용으로 주파수를 $freq MHz로 설정';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      '오프그리드 반복에는 433MHz, 869MHz 또는 918MHz 주파수가 필요합니다.';

  @override
  String settings_error(String message) {
    return '오류: $message';
  }

  @override
  String get appSettings_title => '앱 설정';

  @override
  String get appSettings_appearance => '모양';

  @override
  String get appSettings_theme => '테마';

  @override
  String get appSettings_themeSystem => '시스템 기본값';

  @override
  String get appSettings_themeLight => '밝음';

  @override
  String get appSettings_themeDark => '어두움';

  @override
  String get appSettings_colorTheme => '색상 테마';

  @override
  String get appSettings_holidayAnimations => '명절 메시지 애니메이션';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      '누군가 명절 인사를 보내면 박쥐, 칠면조, 산타, 불꽃놀이가 나타납니다';

  @override
  String get themes_title => '테마';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle => '기본 색상, 밝음/어두움 설정을 따릅니다';

  @override
  String get themes_builtIn => '기본 제공';

  @override
  String get themes_holidays => '명절';

  @override
  String get themes_holidayAutoSwitch => '자동으로 바꾸기';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      '명절 17일 전부터 당일까지 그 명절 테마를 사용합니다';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return '$holiday 테마가 자동으로 켜져 있습니다. 명절이 끝나면 내 테마로 돌아갑니다.';
  }

  @override
  String get themes_holidayAutoAppliedTag => '자동 적용 중';

  @override
  String get themes_myThemes => '내 테마';

  @override
  String get themes_myThemesEmpty => '배경과 강조 색을 골라 나만의 테마를 만들어 보세요.';

  @override
  String get themes_create => '테마 만들기';

  @override
  String get themes_import => '테마 가져오기';

  @override
  String get themes_importHint => '테마 코드를 붙여넣으세요';

  @override
  String get themes_importInvalid => '올바른 테마 코드가 아닙니다';

  @override
  String themes_imported(String name) {
    return '테마 \"$name\"을(를) 추가했습니다';
  }

  @override
  String get themes_customize => '복사본 꾸미기';

  @override
  String get themes_copyCode => '테마 코드 복사';

  @override
  String get themes_codeCopied => '테마 코드를 복사했습니다';

  @override
  String themes_deleteConfirm(String name) {
    return '테마 \"$name\"을(를) 삭제할까요?';
  }

  @override
  String themes_copyName(String name) {
    return '$name 복사본';
  }

  @override
  String get themes_newTitle => '새 테마';

  @override
  String get themes_editTitle => '테마 편집';

  @override
  String get themes_name => '이름';

  @override
  String get themes_nameRequired => '테마 이름을 입력하세요';

  @override
  String get themes_background => '배경';

  @override
  String get themes_backgroundHelp => '어두운 배경을 고르면 어두운 테마가 됩니다';

  @override
  String get themes_accent => '강조 색';

  @override
  String get themes_accentHelp => '버튼, 강조 표시, 내 말풍선에 쓰입니다';

  @override
  String get themes_hexColor => '16진수 색상';

  @override
  String get themes_preview => '미리보기';

  @override
  String get themes_previewIncoming => '오늘 밤 메시에 계신 분 있나요?';

  @override
  String get themes_previewOutgoing => '잘 들립니다!';

  @override
  String get themes_previewSwitch => '알림';

  @override
  String get themes_lowContrast => '이 배경에서는 강조 색이 잘 보이지 않습니다';

  @override
  String get themes_saveAndUse => '저장하고 사용';

  @override
  String get themes_icons => '아이콘';

  @override
  String get themes_iconsHelp => '아이콘을 눌러 다른 아이콘이나 내 사진으로 바꾸세요';

  @override
  String get themes_iconChanged => '변경됨';

  @override
  String get themes_iconSend => '보내기 버튼';

  @override
  String get themes_iconRepeater => '리피터';

  @override
  String get themes_iconRoom => '룸';

  @override
  String get themes_iconSensor => '센서';

  @override
  String get themes_mapMarkers => '지도 마커';

  @override
  String get themes_mapMarkersHelp => '지도에서 노드와 내 위치 마커를 바꿉니다';

  @override
  String get themes_iconUsePicture => '사진 사용';

  @override
  String get themes_iconReset => '기본 아이콘 사용';

  @override
  String get themes_iconPictureFailed => '그 사진을 사용할 수 없습니다';

  @override
  String get themes_exportFile => '파일로 내보내기';

  @override
  String get themes_exportAll => '내 테마 내보내기';

  @override
  String get themes_importFile => '파일에서 가져오기';

  @override
  String get themes_pasteCode => '테마 코드 붙여넣기';

  @override
  String get themes_exportFailed => '테마를 내보내지 못했습니다';

  @override
  String themes_importFileResult(int count) {
    return '테마 $count개를 가져왔습니다';
  }

  @override
  String get themes_importFileNone => '그 파일에서 테마를 찾지 못했습니다';

  @override
  String get chatBackground_title => '채팅 배경';

  @override
  String get chatBackground_thisChatOnly => '이 채팅에만 적용';

  @override
  String chatBackground_themeOverrides(String name) {
    return '내 테마 \"$name\"이(가) 모든 채팅의 배경을 정하고 있습니다. 이 배경을 쓰려면 테마에서 그 설정을 끄세요.';
  }

  @override
  String get chatBackground_none => '없음';

  @override
  String get chatBackground_picture => '사진';

  @override
  String get chatBackground_choosePicture => '사진 선택';

  @override
  String get chatBackground_pictureFailed => '그 사진을 사용할 수 없습니다';

  @override
  String get chatBackground_fade => '흐리게';

  @override
  String get themes_chatBackground => '채팅 배경';

  @override
  String get themes_chatBackgroundHelp => '따로 배경이 없는 채팅에 표시됩니다';

  @override
  String get themes_chatBackgroundEverywhere => '모든 채팅에 사용';

  @override
  String get themes_chatBackgroundEverywhereHelp => '개별 채팅에 정한 배경도 바뀝니다';

  @override
  String get appSettings_language => '언어';

  @override
  String get appSettings_languageSystem => '기본 설정';

  @override
  String get appSettings_languageEn => '영어';

  @override
  String get appSettings_languageFr => '프랑스어';

  @override
  String get appSettings_languageEs => '스페인어';

  @override
  String get appSettings_languageDe => '독일어';

  @override
  String get appSettings_languagePl => '폴란드어';

  @override
  String get appSettings_languageSl => '슬로베니아어';

  @override
  String get appSettings_languagePt => '포르투갈어(브라질)';

  @override
  String get appSettings_languagePtPt => '포르투갈어(포르투갈)';

  @override
  String get appSettings_languageIt => '이탈리아어';

  @override
  String get appSettings_languageZh => '중국어';

  @override
  String get appSettings_languageSv => '스웨덴어';

  @override
  String get appSettings_languageNl => '네덜란드어';

  @override
  String get appSettings_languageSk => '슬로바키아어';

  @override
  String get appSettings_languageBg => '불가리아어';

  @override
  String get appSettings_languageRu => '러시아어';

  @override
  String get appSettings_languageUk => '우크라이나어';

  @override
  String get appSettings_languageCs => '체코어';

  @override
  String get repeater_pathHashModeOption0 => '1 바이트';

  @override
  String get repeater_pathHashModeOption1 => '2 바이트';

  @override
  String get repeater_pathHashModeOption2 => '3 바이트';

  @override
  String get repeater_pathHashModeOption3 => '4 바이트';

  @override
  String get settings_pathHashModeHelper =>
      '이 라디오가 보내는 플러딩 패킷의 경로에 기록되는 각 노드 ID의 크기:\n\n- 1바이트: 고유 ID 256개, 최대 64홉. \"ab\".\n- 2바이트: 고유 ID 6.5만 개, 최대 32홉. \"ab12\".\n- 3바이트: 고유 ID 1,600만 개, 최대 21홉. \"ab12cd\".\n\nID가 클수록 충돌이 줄어들지만, v1.14보다 오래된 펌웨어를 쓰는 리피터는 2바이트 또는 3바이트 ID를 사용하는 패킷을 버립니다.';

  @override
  String settings_requiresFirmware(String version) {
    return '펌웨어 $version 이상이 필요합니다';
  }

  @override
  String get appSettings_channelMinHops => '충분히 멀리 전달될 때까지 채널 메시지 재전송';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      '메시지가 충분한 리피터에서 되돌아와 들리지 않으면 다시 전송합니다. 방송 시간이 더 필요합니다.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return '필요한 홉 수: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
      one: '1회',
    );
    return '$_temp0까지 재전송';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters => '근처의 다른 리피터도 포함';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '근처의 서로 다른 리피터 $count대',
      one: '근처 리피터 1대',
    );
    return '$_temp0가 다시 전송하면, 그 너머로 전달되는 것이 들리지 않아도 전송된 것으로 처리합니다.';
  }

  @override
  String get appSettings_enableMessageTracing => '메시지에 전체 리피터 경로 표시';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      '반복 횟수와 전달 시간도 표시합니다. 메시지를 길게 누르고 경로를 선택하면 전체 정보를 볼 수 있습니다.';

  @override
  String get appSettings_regionOnHopsLine => '홉 수 옆에 지역 표시';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      '채널 메시지의 지역을 홉 수 아래가 아닌 같은 줄에 표시합니다.';

  @override
  String get appSettings_showCompressionIndicator => '압축 표시';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'SMAZ로 압축된 메시지에 아이콘을 표시합니다.';

  @override
  String get appSettings_notifications => '알림';

  @override
  String get appSettings_enableNotifications => '알림 활성화';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      '메시지와 어드버트에 대한 알림을 받으세요.';

  @override
  String get appSettings_notificationPermissionDenied => '알림 권한 거부';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      '이 브라우저에서 차단됨. 브라우저 설정에서 이 사이트의 알림을 허용하세요';

  @override
  String get notificationHint_title => '새 메시지 알림 받기';

  @override
  String get notificationHint_body => '브라우저에서 알림 권한을 요청합니다';

  @override
  String get notificationHint_turnOn => '켜기';

  @override
  String get appSettings_notificationsEnabled => '알림 사용';

  @override
  String get appSettings_notificationsDisabled => '알림 사용 안 함';

  @override
  String get appSettings_messageNotifications => '메시지 알림';

  @override
  String get appSettings_messageNotificationsSubtitle => '새로운 메시지를 받을 때 알림 표시';

  @override
  String get appSettings_batteryOptimization => '백그라운드 작업';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      '배터리 설정에서 MeshCore Open을 \"최적화 안 함\"으로 지정하면 백그라운드에서도 메시지가 계속 수신됩니다';

  @override
  String get appSettings_channelMessageNotifications => '채널 메시지 알림';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      '채널 메시지를 수신할 때 알림 표시';

  @override
  String get appSettings_advertisementNotifications => '어드버트 알림';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      '새 노드가 발견되었을 때 알림 표시';

  @override
  String get appLock_title => '앱 잠금';

  @override
  String get appLock_enable => 'MeshCore Open 잠그기';

  @override
  String get appLock_enableSubtitle => '앱을 열 때 지문, 얼굴 또는 기기 비밀번호를 요청합니다';

  @override
  String get appLock_delay => '잠금까지의 시간';

  @override
  String get appLock_immediately => '즉시';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분',
      one: '1분',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간',
      one: '1시간',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => '잠금 해제';

  @override
  String get appLock_reason => 'MeshCore Open 잠금 해제';

  @override
  String get appLock_tooManyAttempts => '시도 횟수가 너무 많습니다. 나중에 다시 시도하세요.';

  @override
  String get appLock_noScreenLock => '먼저 이 기기에서 화면 잠금을 설정하세요.';

  @override
  String get appLock_systemAndroid => '기기에서 직접 앱을 잠글 수 있습니다. 해당 설정 열기';

  @override
  String get appLock_systemIos =>
      '홈 화면에서 앱 아이콘을 길게 누른 다음 Face ID, Touch ID 또는 암호를 요구하도록 선택하세요. 알림 미리보기도 숨겨집니다.';

  @override
  String get appSettings_messaging => '메시징';

  @override
  String get appSettings_clearPathOnMaxRetry => '최대 재시도 시 경로 지우기';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      '모든 전송 시도가 실패하면 연락처의 저장된 경로를 재설정합니다';

  @override
  String get appSettings_pathsWillBeCleared => '모든 전송 시도가 실패하면 경로를 지웁니다';

  @override
  String get appSettings_pathsWillNotBeCleared => '경로를 자동으로 지우지 않습니다.';

  @override
  String get appSettings_autoRouteRotation => '자동 경로 순환';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      '직접 시도마다 다른 알려진 경로를 사용합니다. 이후 시도는 Flood입니다. 끄면 연락처의 현재 경로를 유지합니다.';

  @override
  String get appSettings_autoRouteRotationEnabled => '자동 경로 순환 기능 활성화';

  @override
  String get appSettings_autoRouteRotationDisabled => '자동 경로 순환 기능 비활성화';

  @override
  String get appSettings_maxMessageRetries => '최대 메시지 재시도 횟수';

  @override
  String get appSettings_maxMessageRetriesSubtitle => '메시지를 실패로 처리하기 전 시도 횟수';

  @override
  String appSettings_directRetries(int count) {
    return '직접 시도: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      '알려진 경로를 시도하는 횟수입니다. 자동 경로 순환을 꺼도 설정할 수 있습니다.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Flood 시도: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Flood를 사용하는 횟수입니다. Flood는 전파 시간을 더 씁니다. 순환이 켜져 있으면 직접 시도 다음에 실행됩니다.';

  @override
  String appSettings_loginAttempts(int count) {
    return '로그인 시도: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      '중계기나 룸 서버 로그인을 포기하기 전까지의 시도 횟수입니다.';

  @override
  String get appSettings_repeatersAndRooms => '리피터와 방';

  @override
  String get appSettings_clockSyncAfterLogin => '로그인 시 리피터 시계 동기화';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      '리피터 로그인에 성공하면 clock sync를 보냅니다. 각 리피터는 기본, 켜기, 끄기를 고를 수 있습니다.';

  @override
  String get appSettings_loginPasswordAutofocus => '비밀번호 칸에 포커스';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      '리피터나 방 로그인을 열 때 비밀번호가 비어 있으면 그 칸에 커서를 둡니다. 끄면 칸을 누를 때까지 대화상자가 보입니다.';

  @override
  String get appSettings_resetRepeaterRoomSettings => '리피터와 방 설정을 기본값으로';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      '이 섹션의 설정을 되돌립니다. 각 리피터에 저장한 선택은 그대로입니다.';

  @override
  String get appSettings_repeaterRoomSettingsReset => '리피터와 방 설정을 되돌렸습니다';

  @override
  String get appSettings_ipfsImageLinks => 'IPFS 제공자 설정';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'URL 이미지(또는 파일) 업로드에는 IPFS 제공자를, 수신에는 기본 게이트웨이를 사용합니다';

  @override
  String get appSettings_loadLinkImages => '링크의 이미지 불러오기';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      '메시지 속 링크의 사진을 표시합니다. 이미지를 불러오면 호스팅하는 사이트에 내 IP 주소가 공유됩니다.';

  @override
  String get appSettings_showLinkImagesByDefault => '모든 채팅에서 링크 이미지를 기본으로 표시';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      '채팅별로 끄지 않은 한 모든 채팅에서 링크 이미지를 불러옵니다. 모든 채팅에서 이미지 호스트에 내 IP 주소가 공유됩니다.';

  @override
  String get appSettings_publicIpfsGateway => '공개 게이트웨이';

  @override
  String get appSettings_ipfsGatewayDeactivated => '사용 안 함';

  @override
  String get appSettings_ipfsGatewayCustom => '사용자 지정(Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => '업로드 제공자';

  @override
  String get appSettings_uploadIpfsGateway => '업로드 게이트웨이';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      '이미지나 파일을 URL 링크로 공유하기 위한 게이트웨이입니다. 비워 두면 ipfs: 형식을 사용하며, 다른 클라이언트에서는 열리지 않을 수 있습니다.';

  @override
  String get appSettings_uploadIpfsEndpoint => '업로드 엔드포인트';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle => '파일 업로드에 사용하는 API 엔드포인트';

  @override
  String get appSettings_uploadIpfsApiKey => '업로드 API 키';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      '공개 게이트웨이는 ipfs: 형식의 이미지를 다운로드합니다. 업로드 게이트웨이는 업로드한 URL 이미지나 파일의 공유 링크를 만드는 데 사용됩니다.';

  @override
  String get appSettings_battery => '배터리';

  @override
  String get appSettings_batteryChemistry => '배터리 종류';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return '$deviceName별';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      '배터리 종류를 선택하려면 먼저 장치를 연결하세요.';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => '리튬 폴리머 (3.0-4.2V)';

  @override
  String get appSettings_batteryLipoHv => '리포 HV (3.0-4.35V)';

  @override
  String get appSettings_batteryLipoCurve => '리튬 폴리머 (방전 곡선)';

  @override
  String get appSettings_batteryFullReference => '완충 기준값';

  @override
  String get appSettings_batteryFullReferenceUnset => '설정되지 않아 측정값을 그대로 사용합니다';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV를 100%로 간주합니다';
  }

  @override
  String get appSettings_batteryFullReferenceSet => '현재 측정값 사용';

  @override
  String get appSettings_batteryFullReferenceClearTitle => '완충 기준값 지우기';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      '기준값을 지우시겠습니까? 새 기준값은 완충 직후에만 설정할 수 있습니다.';

  @override
  String get appSettings_mapDisplay => '지도 표시';

  @override
  String get appSettings_showRepeaters => '리피터 표시';

  @override
  String get appSettings_showRepeatersSubtitle => '지도에 리피터 노드를 표시';

  @override
  String get appSettings_showChatNodes => '채팅 노드 표시';

  @override
  String get appSettings_showChatNodesSubtitle => '지도에 채팅 노드를 표시';

  @override
  String get appSettings_showOtherNodes => '다른 노드 표시';

  @override
  String get appSettings_showOtherNodesSubtitle => '지도에 다른 노드 유형을 표시';

  @override
  String get appSettings_showOnlineLinks => '온라인 지도 연결선 표시';

  @override
  String get appSettings_showOnlineLinksSubtitle => '온라인 지도에 있는 노드 간 연결선을 표시';

  @override
  String get appSettings_useOnlineMapForPaths => '경로에 온라인 지도 사용';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      '메시지 경로를 복원할 때 온라인 지도의 리피터 위치를 사용합니다';

  @override
  String get appSettings_timeFilter => '시간 필터';

  @override
  String get appSettings_timeFilterShowAll => '모든 노드 표시';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return '최근 $hours시간 동안의 노드 표시';
  }

  @override
  String get appSettings_mapTimeFilter => '지도 시간 필터';

  @override
  String get appSettings_showNodesDiscoveredWithin => '다음 기간 내에 발견된 노드 표시:';

  @override
  String get appSettings_allTime => '전체 기간';

  @override
  String get appSettings_lastHour => '지난 1시간';

  @override
  String get appSettings_last6Hours => '지난 6시간';

  @override
  String get appSettings_last24Hours => '지난 24시간';

  @override
  String get appSettings_lastWeek => '지난 주';

  @override
  String get appSettings_rasterTileSource => '래스터 타일 소스';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia 엔드포인트';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API 키';

  @override
  String get appSettings_stadiaApiKeyRequired => 'Stadia Maps를 사용하려면 필요합니다';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return '설정됨: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Stadia Maps API 키를 입력하세요. 이 앱은 래스터 타일 요청에 이 키를 사용합니다.';

  @override
  String get appSettings_offlineMapCache => '오프라인 지도 캐시';

  @override
  String get appSettings_unitsTitle => '단위';

  @override
  String get appSettings_unitsMetric => '미터법 (m / km)';

  @override
  String get appSettings_unitsImperial => '야드파운드법 (ft / mi)';

  @override
  String get appSettings_noAreaSelected => '선택된 영역 없음';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return '선택된 영역 (줌 레벨: $minZoom - $maxZoom)';
  }

  @override
  String get appSettings_debugCard => '디버그';

  @override
  String get appSettings_appDebugLogging => '앱 디버그 로깅';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      '문제 해결을 위한 앱 디버그 메시지를 기록합니다.';

  @override
  String get appSettings_appDebugLoggingEnabled => '앱 디버깅 로깅 활성화';

  @override
  String get appSettings_appDebugLoggingDisabled => '앱 디버깅 로깅 비활성화';

  @override
  String get contacts_title => '연락처';

  @override
  String get contacts_noContacts => '아직 연락처는 없습니다.';

  @override
  String get contacts_contactsWillAppear => '장치가 어드버트를 전송하면 연락처 정보가 표시됩니다.';

  @override
  String get contacts_unread => '읽지 않음';

  @override
  String get contacts_searchContactsNoNumber => '연락처 검색...';

  @override
  String contacts_searchContacts(int number, String str) {
    return '$number $str 연락처 검색...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return '$number $str 즐겨찾기 검색...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return '$number $str 사용자 검색...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return '$number $str 리피터 검색...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return '$number $str 방 서버 검색';
  }

  @override
  String get contacts_noUnreadContacts => '읽지 않은 연락처가 없습니다.';

  @override
  String get contacts_noContactsFound => '연락처 또는 그룹이 검색되지 않았습니다.';

  @override
  String get contacts_storageFull =>
      '노드의 연락처 저장 공간이 가득 찼습니다. 연락처를 삭제하기 전까지 새 노드를 추가할 수 없습니다.';

  @override
  String get contacts_deleteContact => '연락처 삭제';

  @override
  String contacts_removeConfirm(String contactName) {
    return '$contactName를 연락처 목록에서 제거하시겠습니까?';
  }

  @override
  String get contacts_removeFromContacts => '연락처에서 제거';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName은(는) 발견된 연락처로 이동합니다. 채팅 기록과 텔레메트리는 삭제됩니다.';
  }

  @override
  String get contacts_keepChatHistory => '채팅 기록 유지';

  @override
  String get contacts_remove => '제거';

  @override
  String get contacts_removeAutoAddNote =>
      '라디오가 이 연락처 유형을 자동으로 추가하므로 다음에 어드버트를 보내면 다시 추가됩니다. 삭제된 상태로 두려면 연락처 설정에서 자동 추가를 끄세요.';

  @override
  String get contacts_removeFailed => '라디오가 삭제를 확인하지 않았습니다. 연락처가 삭제되지 않았습니다.';

  @override
  String contacts_discoveredNearby(int count) {
    return '주변에서 발견됨($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      '이 라디오가 들리지만 아직 추가하지 않은 노드는 발견된 연락처에 표시됩니다';

  @override
  String get contacts_manageRepeater => '리피터 관리';

  @override
  String get contacts_manageRoom => '방 서버 관리';

  @override
  String get contacts_roomLogin => '방 서버 로그인';

  @override
  String get contacts_openChat => '채팅 열기';

  @override
  String get contacts_editGroup => '그룹 편집';

  @override
  String get contacts_deleteGroup => '그룹 삭제';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return '$groupName 삭제?';
  }

  @override
  String get contacts_newGroup => '새로운 그룹';

  @override
  String get contacts_moreOptions => '더 많은 옵션';

  @override
  String get contacts_searchOpen => '연락처 검색';

  @override
  String get contacts_searchClose => '검색 닫기';

  @override
  String get contacts_groupName => '그룹 이름';

  @override
  String get contacts_groupNameRequired => '그룹 이름이 필요합니다';

  @override
  String get contacts_groupNameReserved => '이 그룹 이름은 예약되어 있습니다.';

  @override
  String contacts_groupAlreadyExists(String name) {
    return '그룹 \"$name\"은 이미 존재합니다.';
  }

  @override
  String get contacts_filterContacts => '연락처 필터링...';

  @override
  String get contacts_noContactsMatchFilter => '입력하신 검색 조건과 일치하는 연락처가 없습니다.';

  @override
  String get contacts_noMembers => '회원 없음';

  @override
  String contacts_groupCurrentMembers(int count) {
    return '현재 멤버($count)';
  }

  @override
  String get contacts_groupAddContacts => '연락처 추가';

  @override
  String contacts_groupRemoveMember(String name) {
    return '그룹에서 $name 제거';
  }

  @override
  String contacts_groupAddMember(String name) {
    return '그룹에 $name 추가';
  }

  @override
  String get contacts_lastSeenNow => '최근';

  @override
  String get contacts_lastSeenNever => '아직 수신 없음';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes분';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1시간';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours시간';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1일';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days일';
  }

  @override
  String get contact_info => '연락처';

  @override
  String get contact_settings => '연락처 설정';

  @override
  String get contact_telemetry => '텔레메트리';

  @override
  String get contact_lastSeen => '마지막으로 목격';

  @override
  String get contact_clearChat => '명확한 대화';

  @override
  String get contact_teleBase => '텔레메트리 기반';

  @override
  String get contact_teleBaseSubtitle => '배터리 잔량 및 기본적인 통신 데이터를 공유할 수 있도록 허용';

  @override
  String get contact_teleLoc => '텔레메트리 위치';

  @override
  String get contact_teleLocSubtitle => '위치 정보 공유 허용';

  @override
  String get contact_teleEnv => '텔레메트리 환경';

  @override
  String get contact_teleEnvSubtitle => '환경 센서 데이터를 공유하도록 허용';

  @override
  String get channels_title => '채널';

  @override
  String get channels_noChannelsConfigured => '구성된 채널이 없습니다.';

  @override
  String get channels_addPublicChannel => '공개 채널 추가';

  @override
  String get channels_searchChannels => '검색 채널...';

  @override
  String get channels_noChannelsFound => '채널을 찾을 수 없습니다.';

  @override
  String channels_channelIndex(int index) {
    return '채널 $index';
  }

  @override
  String get channels_public => '대중의';

  @override
  String channels_via(String path) {
    return '$path 경유';
  }

  @override
  String get channels_private => '사립';

  @override
  String get channels_hashtag => '해시태그';

  @override
  String get channels_addSectionJoin => '기존 채널 참여';

  @override
  String get channels_addSectionCreate => '새로 만들기';

  @override
  String get channels_dragToReorder => '끌어서 순서 변경';

  @override
  String get channels_editChannel => '채널 편집';

  @override
  String get channels_notificationSettings => '알림 설정';

  @override
  String get channels_notifyAll => '모든 메시지';

  @override
  String get channels_notifyMentionsOnly => '언급만';

  @override
  String get channels_notifyNone => '음소거';

  @override
  String channels_notificationModeTooltip(String mode) {
    return '알림: $mode';
  }

  @override
  String get channels_muteChannel => '음소거 채널';

  @override
  String get channels_unmuteChannel => '채널 음소거 해제';

  @override
  String get channels_markRead => '읽음으로 표시';

  @override
  String get channels_markedRead => '채널을 읽음으로 표시했습니다';

  @override
  String get channels_markAllRead => '모두 읽음으로 표시';

  @override
  String get channels_markAllReadConfirm =>
      '모든 채널을 읽음으로 표시하시겠습니까? 이 작업은 취소할 수 없습니다.';

  @override
  String get channels_deleteChannel => '채널 삭제';

  @override
  String channels_deleteChannelConfirm(String name) {
    return '$name 삭제하시겠습니까? 이 작업은 취소할 수 없습니다.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return '채널 \"$name\" 삭제에 실패했습니다.';
  }

  @override
  String channels_channelDeleted(String name) {
    return '채널 \"$name\" 삭제';
  }

  @override
  String get channels_addChannel => '채널 추가';

  @override
  String get channels_channelIndexLabel => '채널 인덱스';

  @override
  String get channels_channelName => '채널 이름';

  @override
  String get channels_usePublicChannel => '공개 채널 사용';

  @override
  String get channels_standardPublicPsk => '표준 공공 PSK';

  @override
  String get channels_pskHex => 'PSK (헥스)';

  @override
  String get channels_generateRandomPsk => '임의의 PSK 생성';

  @override
  String get channels_enterChannelName => '채널 이름을 입력해 주세요.';

  @override
  String get channels_pskMustBe32Hex => 'PSK(개인식별키)는 32자리 16진수 문자여야 합니다.';

  @override
  String channels_channelAdded(String name) {
    return '채널 \"$name\" 추가';
  }

  @override
  String channels_editChannelTitle(int index) {
    return '채널 $index 편집';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat 설정';

  @override
  String get channels_cyr2latSettingsSubheading => '변환 목록';

  @override
  String get channels_cyr2latSettingsDscr => '문자 변환 JSON 구성 편집';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON 변환 맵';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return '잘못된 JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return '채널 \"$name\"이 업데이트되었습니다.';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat 프로필 추가';

  @override
  String get settings_cyr2latProfileName => '프로필 이름';

  @override
  String get settings_cyr2latProfileNameEmpty => '프로필 이름은 비워둘 수 없습니다';

  @override
  String get settings_cyr2latProfileAdded => '프로필이 성공적으로 추가되었습니다';

  @override
  String get settings_cyr2latProfileUpdated => '프로필이 성공적으로 업데이트되었습니다';

  @override
  String get settings_cyr2latProfileEdit => 'Cyr2Lat 프로필 편집';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat 프로필 삭제';

  @override
  String get settings_cyr2latProfileDeleted => '프로필이 성공적으로 삭제되었습니다';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return '\"$name\" 프로필을 삭제하시겠습니까?';
  }

  @override
  String get channels_publicChannelAdded => '공개 채널 추가';

  @override
  String get channels_noFreeSlots => '모든 채널 슬롯이 사용 중입니다';

  @override
  String get channels_sortBy => '정렬 기준 선택';

  @override
  String get channels_sortManual => '사용 설명서';

  @override
  String get channels_sortAZ => 'A부터 Z까지';

  @override
  String get channels_sortLatestMessages => '최신 메시지';

  @override
  String get channels_sortUnread => '읽지 않음';

  @override
  String get channels_createPrivateChannel => '개인 채널 만들기';

  @override
  String get channels_createPrivateChannelDesc => '비밀 키로 암호화되어 있습니다.';

  @override
  String get channels_joinPrivateChannel => '개인 채널에 참여하기';

  @override
  String get channels_joinPrivateChannelDesc => '비밀 키를 수동으로 입력합니다.';

  @override
  String get channels_joinPublicChannel => '공개 채널에 참여하세요';

  @override
  String get channels_joinPublicChannelDesc => '누구나 이 채널에 참여할 수 있습니다.';

  @override
  String get channels_joinHashtagChannel => '해시태그 채널에 참여하세요';

  @override
  String get channels_joinHashtagChannelDesc => '누구나 해시태그 채널에 참여할 수 있습니다.';

  @override
  String get channels_scanQrCode => 'QR 코드를 스캔';

  @override
  String get channels_scanQrCodeComingSoon => '곧 출시';

  @override
  String get channels_scanQrCodeDesc => 'QR 코드로 채널이나 커뮤니티에 참여합니다.';

  @override
  String get channels_scanQrInstructions => '채널 또는 커뮤니티 QR 코드에 카메라를 향하세요';

  @override
  String get channels_invalidQrCode => 'MeshCore 채널 또는 커뮤니티 QR 코드가 아닙니다';

  @override
  String get channels_qrAddFailed => '채널을 추가하거나 커뮤니티에 참여하지 못했습니다';

  @override
  String get channels_joinChannelTitle => '채널 참여';

  @override
  String channels_joinChannelConfirm(String name) {
    return '\"$name\" 채널을 라디오에 추가할까요?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\"은(는) 이미 라디오에 있습니다';
  }

  @override
  String get channels_enterHashtag => '해시태그 입력';

  @override
  String get channels_hashtagHint => '예: #팀';

  @override
  String channels_regionSetTo(String region) {
    return '지역: $region';
  }

  @override
  String get channels_regionNotSet => '지역: 없음';

  @override
  String get channels_regionSelect_Title => '지역을 선택하세요';

  @override
  String get channels_clearRegion => '명확한 지역';

  @override
  String get channels_regionDefaultSuffix => '(기본값)';

  @override
  String get channels_regionRadioDefaultSuffix => '(무전기 기본값)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return '이 무전기는 지역 없는 플러딩을 기본 지역으로 보냅니다: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      '이 채널의 플러딩 메시지는 선택한 지역 안의 리피터만 전달합니다.';

  @override
  String get channels_regionEmpty => '아직 지역이 없습니다.';

  @override
  String get channels_manageRegions => '지역 관리';

  @override
  String get chat_noMessages => '아직 메시지가 없습니다.';

  @override
  String get chatSearch_tooltip => '메시지 검색';

  @override
  String get chatSearch_hint => '메시지 검색';

  @override
  String get chatSearch_close => '검색 닫기';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '결과 $count개',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => '일치하는 메시지가 없습니다';

  @override
  String get chatSearch_noResultsHint => '다른 단어를 입력하거나 철자를 확인해 보세요';

  @override
  String get chatSearch_jumpFailed => '채팅에서 해당 메시지를 찾을 수 없습니다';

  @override
  String get chat_sendMessage => '메시지를 보내기';

  @override
  String chat_sendMessageTo(String contactName) {
    return '$contactName에게 메시지를 보내';
  }

  @override
  String get chat_sendMessageToStart => '시작하려면 메시지를 보내세요.';

  @override
  String get chat_originalMessageNotFound => '원래 메시지를 찾을 수 없음';

  @override
  String chat_replyingTo(String name) {
    return '$name에게 답변';
  }

  @override
  String chat_replyTo(String name) {
    return '$name님께 회신';
  }

  @override
  String get chat_location => '위치';

  @override
  String get chat_typeMessage => '메시지를 입력하세요...';

  @override
  String get chat_futureTimestampWarning =>
      '이 메시지의 시간이 미래입니다. 보낸 사람의 시계가 잘못되었을 수 있습니다. 도착한 순서대로 표시됩니다.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return '메시지가 너무 길어서 (최대 $maxBytes 바이트).';
  }

  @override
  String get chat_messageCopied => '메시지가 복사되었습니다';

  @override
  String get chat_messageDeleted => '메시지가 삭제되었습니다.';

  @override
  String get chat_bookmark => '북마크';

  @override
  String get chat_removeBookmark => '북마크 삭제';

  @override
  String get chat_showBookmarks => '북마크 보기';

  @override
  String get bookmarks_title => '북마크';

  @override
  String get bookmarks_empty => '북마크한 메시지가 없습니다';

  @override
  String get bookmarks_channel => '채널';

  @override
  String get bookmarks_contact => '연락처';

  @override
  String get bookmarks_remove => '북마크 삭제';

  @override
  String get bookmarks_removeConfirmTitle => '북마크 제거';

  @override
  String get bookmarks_removeConfirmMessage => '이 메시지를 북마크에서 제거할까요?';

  @override
  String get bookmarks_removeSelectedConfirmTitle => '북마크 제거';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return '메시지 $count개를 북마크에서 제거할까요?';
  }

  @override
  String get chat_selectMessages => '메시지 선택';

  @override
  String chat_selectedCount(int count) {
    return '$count개 선택됨';
  }

  @override
  String get chat_selectAll => '모두 선택';

  @override
  String get chat_clearSelection => '선택 해제';

  @override
  String get chat_deleteSelectedTitle => '메시지를 삭제하시겠습니까?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 기기에서 메시지 $count개를 삭제하시겠습니까?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $count개를 삭제했습니다',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $count개를 스팸으로 표시했습니다',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $count개를 스팸 아님으로 표시했습니다',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => '재시도 메시지';

  @override
  String chat_retryCount(int current, int max) {
    return '$current/$max 시도';
  }

  @override
  String get chat_selectSendAction => '전송 작업 선택';

  @override
  String get chat_sendGif => 'GIF 보내기';

  @override
  String get chat_shareMyLocation => '내 위치 공유';

  @override
  String get chat_noRadioLocation => '무전기에 위치가 설정되어 있지 않습니다';

  @override
  String get chat_removeGif => 'GIF 제거';

  @override
  String get chat_cancelReply => '답장 취소';

  @override
  String get chat_sendImageLora => '무선으로 저해상도 이미지 보내기';

  @override
  String get chat_sendImageIpfs => 'IPFS로 이미지 또는 파일 보내기';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'IPFS 업로드 실패: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured => '먼저 앱 설정에서 IPFS 업로드 제공자를 설정하세요.';

  @override
  String get chat_ipfsSelectedFileEmpty => '선택한 파일이 비어 있습니다.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'IPFS 업로드 엔드포인트는 http:// 또는 https://로 시작하는 전체 주소여야 합니다. 앱 설정에서 확인하세요.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata에는 API 키 또는 JWT가 필요합니다. 앱 설정에서 추가하세요.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase에는 API 토큰이 필요합니다. 앱 설정에서 추가하세요.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Kubo 업로드 엔드포인트는 /api/v0/add로 끝나야 합니다. 앱 설정에서 확인하세요.';

  @override
  String get chat_ipfsLinkNoRoom => '이미지 링크를 넣을 공간이 부족합니다. 메시지를 줄인 뒤 다시 시도하세요.';

  @override
  String get chat_ipfsLinkOverLimit =>
      '이미지 링크를 추가했지만 메시지가 너무 깁니다. 보내기 전에 줄이세요.';

  @override
  String get chat_imagePickFailed => '이미지를 열 수 없습니다';

  @override
  String get chat_receivedGif => 'GIF를 받았습니다';

  @override
  String get chat_reply => '답변';

  @override
  String get chat_resend => '다시 보내기';

  @override
  String get chat_resendSelectedTitle => '메시지를 다시 보낼까요?';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선택한 보낸 메시지 $count개를 이 연락처에 다시 보낼까요?',
      one: '선택한 보낸 메시지 1개를 이 연락처에 다시 보낼까요?',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => '댓글 추가';

  @override
  String get chat_me => '나';

  @override
  String get reaction_report => '이모지 반응';

  @override
  String get emojiCategorySmileys => '이모티콘';

  @override
  String get emojiCategoryGestures => '제스처';

  @override
  String get emojiCategoryHearts => '심장';

  @override
  String get emojiCategoryObjects => '대상';

  @override
  String get gifPicker_title => 'GIF 선택';

  @override
  String get gifPicker_searchHint => 'GIF 검색...';

  @override
  String get gifPicker_poweredBy => 'GIPHY에서 제공';

  @override
  String get gifPicker_noGifsFound => 'GIF 파일이 없습니다.';

  @override
  String get gifPicker_failedLoad => 'GIF 파일 로딩 실패';

  @override
  String get gifPicker_failedSearch => 'GIF 검색에 실패했습니다.';

  @override
  String get gifPicker_noInternet => '인터넷 연결 없음';

  @override
  String get debugLog_appTitle => '앱 디버깅 로그';

  @override
  String get debugLog_bleTitle => 'BLE 디버그 로그';

  @override
  String get debugLog_copyLog => '로그 기록';

  @override
  String get debugLog_clearLog => '명확한 로그';

  @override
  String get debugLog_copied => '디버깅 로그 복사';

  @override
  String get debugLog_bleCopied => 'BLE 로그 복사';

  @override
  String get debugLog_noEntries => '현재 디버깅 로그는 생성되지 않았습니다.';

  @override
  String get debugLog_enableInSettings => '설정에서 앱 디버깅 로깅을 활성화합니다.';

  @override
  String get debugLog_frames => '프레임';

  @override
  String get debugLog_rawLogRx => '원시 로그-RX';

  @override
  String get debugLog_noBleActivity => '현재 BLE 관련 활동은 없습니다.';

  @override
  String debugFrame_length(int count) {
    return '프레임 길이: $count 바이트';
  }

  @override
  String debugFrame_command(String value) {
    return '명령: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => '텍스트 메시지 프레임:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- 목적지 공개 키: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- 시간: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- 플래그: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- 텍스트 유형: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => '명령줄 인터페이스 (CLI)';

  @override
  String get debugFrame_textTypePlain => '일반 텍스트';

  @override
  String debugFrame_text(String text) {
    return '- 텍스트: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => '헥스 덤프:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '홉',
      one: '홉',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => '경로 제거';

  @override
  String get chat_noPathHistoryYet => '아직 경로 기록이 없습니다.\n경로를 찾기 위해 메시지를 보내세요.';

  @override
  String get chat_pathCleared => '경로가 확보되었습니다. 다음 메시지는 경로를 다시 찾을 것입니다.';

  @override
  String get chat_fullPath => '전체 경로';

  @override
  String get routing_title => '라우팅';

  @override
  String get routing_modeAuto => '자동';

  @override
  String get routing_modeFlood => '플러딩';

  @override
  String get routing_modeManual => '수동';

  @override
  String get routing_modeDirect => '직접';

  @override
  String get routing_modeAutoHint =>
      '가장 잘 알려진 경로를 자동으로 선택하고, 경로가 없으면 플러딩으로 전환합니다.';

  @override
  String get routing_modeFloodHint =>
      '모든 중계기를 통해 방송합니다. 가장 안정적이지만 송신 시간을 더 많이 사용합니다.';

  @override
  String get routing_modeManualHint => '항상 지정한 정확한 경로를 따릅니다.';

  @override
  String get routing_modeDirectHint =>
      '중계기를 거치지 않고 항상 이 연락처로 바로 보냅니다. 상대가 무선 범위 안에 있을 때 사용하세요.';

  @override
  String get routing_currentRoute => '현재 경로';

  @override
  String get routing_directNoHops => '직접 연결 - 중계 없음';

  @override
  String get routing_noPathYet => '아직 경로가 없습니다. 다음 메시지가 도착할 때까지 계속 탐색합니다.';

  @override
  String get routing_floodBroadcast => '모든 중계기를 통해 방송';

  @override
  String get routing_editPath => '경로 편집';

  @override
  String get routing_forgetPath => '경로 지우기';

  @override
  String get routing_knownPaths => '알려진 경로';

  @override
  String get routing_knownPathsHint => '전환할 경로를 선택하세요.';

  @override
  String get routing_inUse => '사용 중';

  @override
  String get routing_qualityStrong => '매우 좋음';

  @override
  String get routing_qualityGood => '좋음';

  @override
  String get routing_qualityFair => '보통';

  @override
  String get routing_qualityWorked => '작동함';

  @override
  String get routing_qualityFlood => '플러딩으로 수신됨';

  @override
  String get routing_qualityUntested => '미검증';

  @override
  String routing_lastWorked(String when) {
    return '$when에 작동';
  }

  @override
  String get routing_neverWorked => '아직 작동한 적 없음';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes건 성공, $failures건 실패';
  }

  @override
  String get routing_floodDelivery => '플러딩 전송';

  @override
  String get pathEditor_title => '경로 만들기';

  @override
  String pathEditor_hopCounter(int count) {
    return '64개 중 $count 홉';
  }

  @override
  String get pathEditor_noHops =>
      '아직 홉이 추가되지 않았습니다. 아래 탭을 사용해 순서대로 추가하거나, 홉 없이 바로 보내려면 \"홉 없음\"으로 저장하세요.';

  @override
  String get pathEditor_addHops => '홉을 순서대로 추가하세요.';

  @override
  String get pathEditor_searchRepeaters => '리피터 검색';

  @override
  String get pathEditor_advancedHex => '고급: 원시 HEX 경로';

  @override
  String get pathEditor_hexLabel => 'HEX 접두사';

  @override
  String pathEditor_hexHelper(int count) {
    return '각 홉마다 $count개의 16진수 문자, 쉼표로 구분';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return '유효하지 않음: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => '최대 64개의 홉';

  @override
  String get pathEditor_usePath => '이 경로 사용';

  @override
  String get pathEditor_removeHop => '홉 제거';

  @override
  String get pathEditor_unknownHop => '알 수 없는 중계기';

  @override
  String get chat_pathSavedLocally => '로컬에 저장되었습니다. 동기화할 장치에 연결하세요.';

  @override
  String get chat_pathDeviceConfirmed => '장치가 확인되었습니다.';

  @override
  String get chat_pathDeviceNotConfirmed => '기기가 아직 확인되지 않았습니다.';

  @override
  String get chat_type => '유형';

  @override
  String get chat_path => '경로';

  @override
  String get chat_viewPathOnMap => '지도에서 경로 보기';

  @override
  String get chat_publicKey => '공개 키';

  @override
  String get chat_floodForced => '플러딩 (강제)';

  @override
  String get chat_directForced => '직접 (강제)';

  @override
  String chat_hopsForced(int count) {
    return '$count홉 (강제)';
  }

  @override
  String get chat_floodAuto => '플러딩 (자동)';

  @override
  String get chat_direct => '직접';

  @override
  String get chat_poiShared => '공유된 POI';

  @override
  String get contactShare_headerOutgoing => '연락처를 공유했습니다';

  @override
  String get contactShare_headerIncoming => '연락처를 공유받음';

  @override
  String get contactShare_add => '연락처 추가';

  @override
  String get contactShare_adding => '연락처 추가 중...';

  @override
  String get contactShare_saved => '저장됨';

  @override
  String get contactShare_addAgain => '다시 추가';

  @override
  String get contactShare_isYou => '본인입니다';

  @override
  String get contactShare_shareAction => '연락처 공유';

  @override
  String get contactShare_pickerTitle => '연락처 공유';

  @override
  String get contactShare_myContact => '내 연락처';

  @override
  String get contactShare_searchHint => '연락처 검색';

  @override
  String get contactShare_noContacts => '연락처를 찾을 수 없습니다';

  @override
  String contactShare_preview(String name) {
    return '공유된 연락처: $name';
  }

  @override
  String contactShare_notification(String name) {
    return '연락처를 공유받음: $name';
  }

  @override
  String chat_unread(int count) {
    return '읽지 않음: $count';
  }

  @override
  String get chat_markAsUnread => '미리 읽지 않음으로 표시';

  @override
  String get chat_newMessages => '새로운 메시지';

  @override
  String get chat_today => '오늘';

  @override
  String get chat_yesterday => '어제';

  @override
  String get chat_openLink => '링크를 열기?';

  @override
  String get chat_openLinkConfirmation => '이 링크를 브라우저에서 열고 싶으신가요?';

  @override
  String get chat_open => '열기';

  @override
  String chat_couldNotOpenLink(String url) {
    return '링크를 열 수 없습니다: $url';
  }

  @override
  String get chat_invalidLink => '유효하지 않은 링크 형식';

  @override
  String get map_title => '노드 매핑';

  @override
  String get map_searchHint => '노드 이름 또는 ID 검색';

  @override
  String get map_activity => '활동';

  @override
  String get map_online => '온라인';

  @override
  String get map_recent => '최근';

  @override
  String get map_stale => '오래됨';

  @override
  String get map_visible => '보임';

  @override
  String get map_hidden => '숨김';

  @override
  String get map_centerOnNode => '노드 중심으로 보기';

  @override
  String get map_centerOnMe => '내 위치 중심으로 보기';

  @override
  String get map_details => '세부 정보';

  @override
  String map_contactRemoved(String name) {
    return '$name을(를) 연락처에서 제거했습니다';
  }

  @override
  String get map_noGps => 'GPS 없음';

  @override
  String get map_noResults => '일치하는 노드가 없습니다.';

  @override
  String get map_lineOfSight => '시야';

  @override
  String get map_losScreenTitle => '시야';

  @override
  String get map_noNodesWithLocation => '위치 정보가 있는 노드가 없습니다.';

  @override
  String get map_noNodesLocationHint =>
      '최근 위치 정보가 있는 노드가 없습니다. 시간 필터를 넓히거나 설정에서 내 위치를 설정하세요.';

  @override
  String get map_nodesNeedGps => '노드는 지도에 표시되려면 GPS 좌표를 공유해야 합니다.';

  @override
  String map_nodesCount(int count) {
    return '노드: $count';
  }

  @override
  String map_pinsCount(int count) {
    return '핀: $count';
  }

  @override
  String get map_chat => '채팅';

  @override
  String get map_repeater => '반복기';

  @override
  String get map_room => '방';

  @override
  String get map_sensor => '센서';

  @override
  String get map_pinDm => '핀 (DM)';

  @override
  String get map_pinPrivate => '개인 계정';

  @override
  String get map_pinPublic => '공개 (일반 공개)';

  @override
  String get map_lastSeen => '마지막으로 목격';

  @override
  String get map_from => '~부터';

  @override
  String get map_source => '출처';

  @override
  String get map_flags => '깃발';

  @override
  String get map_type => '유형';

  @override
  String get map_path => '경로';

  @override
  String get map_location => '위치';

  @override
  String get map_estLocation => '추정 위치';

  @override
  String get map_publicKey => '공개 키';

  @override
  String get map_publicKeyPrefixHint => '예: ab12';

  @override
  String get map_shareMarkerHere => '여기에서 마커 공유';

  @override
  String get map_setAsMyLocation => '내 위치로 설정';

  @override
  String get map_pinLabel => '핀 라벨';

  @override
  String get map_label => '레이블';

  @override
  String get map_labelUpdateHint =>
      '이전과 같은 레이블을 사용하면 MeshCore Open 수신자에게 표시된 마커가 업데이트됩니다.';

  @override
  String get map_pointOfInterest => '관심 지점';

  @override
  String get map_sendToContact => '연락처로 보내기';

  @override
  String get map_sendToChannel => '채널로 전송';

  @override
  String get map_noChannelsAvailable => '사용 가능한 채널이 없습니다.';

  @override
  String get map_publicLocationShare => '공개 장소 공유';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return '현재 $channelLabel 채널에서 위치 정보를 공유하려고 합니다. 이 채널은 공개되어 있으며, PSK를 가진 모든 사용자가 이 위치 정보를 볼 수 있습니다.';
  }

  @override
  String get map_connectToShareMarkers => '장치를 연결하여 마커를 공유';

  @override
  String get map_filterNodes => '필터 노드';

  @override
  String get map_nodeTypes => '노드 유형';

  @override
  String get map_chatNodes => '채팅 노드';

  @override
  String get map_repeaters => '다시 보내는 장치';

  @override
  String get map_otherNodes => '다른 노드';

  @override
  String get map_showOnlineLinks => '온라인 지도 연결선 표시';

  @override
  String get map_showOverlaps => '반복 키 중복';

  @override
  String get map_keyPrefix => '핵심 접두사';

  @override
  String get map_filterByKeyPrefix => '주요 접두사 기준으로 필터링';

  @override
  String get map_publicKeyPrefix => '공개 키 접두사';

  @override
  String get map_markers => '마커';

  @override
  String get map_showSharedMarkers => '공통 마커 표시';

  @override
  String get map_showGuessedLocations => '추정된 노드 위치 표시';

  @override
  String get map_clusterNodes => '주변 노드 묶기';

  @override
  String get map_groupChip => '그룹';

  @override
  String get map_clusterNodesSubtitle => '축소할 때 주변 노드를 번호가 있는 하나의 원으로 표시합니다';

  @override
  String get map_showDiscoveryContacts => '디스커버리 담당자 연락처 보기';

  @override
  String get map_guessedLocation => '추측된 위치';

  @override
  String get map_lastSeenTime => '마지막으로 확인된 시간';

  @override
  String get map_sharedPin => '공유 비밀번호';

  @override
  String get map_sharedAt => '공유됨';

  @override
  String get map_joinRoom => '방에 참여';

  @override
  String get map_manageRepeater => '리피터 관리';

  @override
  String get map_manageServer => '서버 관리';

  @override
  String get map_tapToAdd => '노드에 클릭하여 경로에 추가합니다.';

  @override
  String get map_runTrace => '경로 추적';

  @override
  String get map_runTraceWithReturnPath => '원래 경로로 돌아가세요.';

  @override
  String get map_removeLast => '마지막 항목 삭제';

  @override
  String get map_pathTraceCancelled => '경로 추적 기능이 취소되었습니다.';

  @override
  String get map_pathTraceAddMoreHint =>
      '노드를 더 탭해 홉을 추가하고, 추적이 돌아오는 방식을 선택한 뒤 경로 추적 실행을 탭하세요.';

  @override
  String get map_pathTraceModeRoundTrip => '왕복';

  @override
  String get map_pathTraceModeRoundTripHint =>
      '추적이 이 홉들을 거쳐 나갔다가 같은 경로로 돌아옵니다.';

  @override
  String get map_pathTraceModeAsEntered => '입력한 대로';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      '추적이 이 홉들을 그대로 따라갑니다. 나에게 돌아오는 홉은 직접 추가하세요.';

  @override
  String get map_pathTraceViewLast => '마지막 결과 보기';

  @override
  String get manualTrace_menuItem => '해시로 경로 추적';

  @override
  String get manualTrace_inputLabel => '리피터 해시';

  @override
  String manualTrace_helper(String example) {
    return '예: $example. 쉼표 또는 공백으로 구분하세요.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return '홉 ($count)';
  }

  @override
  String get manualTrace_unknownNode => '알 수 없는 노드';

  @override
  String get manualTrace_enterHashes => '해시 입력';

  @override
  String get manualTrace_run => '경로 추적 실행';

  @override
  String get manualTrace_notConnected => '추적을 실행하려면 무선 장치에 연결하세요';

  @override
  String get manualTrace_errorInvalidHex => '16진수 문자(0-9, A-F)만 사용할 수 있습니다';

  @override
  String get manualTrace_errorOddLength => '각 해시는 홉 크기에 맞게 16진수 문자 수가 짝수여야 합니다';

  @override
  String get manualTrace_errorMixedWidths => '모든 해시의 길이가 같아야 합니다';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      '해시는 1, 2 또는 3바이트(16진수 2, 4 또는 6자)여야 합니다';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return '경로가 너무 깁니다(최대 $max바이트)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      '한 번의 요청으로 추적하기에는 홉이 너무 많습니다. 홉을 줄이거나 “입력한 대로”를 선택하세요.';

  @override
  String get mapCache_title => '오프라인 지도 캐시';

  @override
  String get mapCache_selectAreaFirst => '캐시할 영역을 먼저 선택하세요';

  @override
  String get mapCache_noTilesToDownload => '이 지역에 다운로드할 타일이 없습니다.';

  @override
  String get mapCache_downloadTilesTitle => '타일 다운로드';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return '$count개의 타일을 오프라인 사용을 위해 다운로드하시겠습니까?';
  }

  @override
  String get mapCache_downloadAction => '다운로드';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count 개의 타일 캐시';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '캐시된 타일 $downloaded개 ($failed개 실패)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => '오프라인 캐시 삭제';

  @override
  String get mapCache_clearOfflineCachePrompt => '모든 캐시된 지도 템플릿을 삭제하시겠습니까?';

  @override
  String get mapCache_offlineCacheCleared => '오프라인 캐시 삭제';

  @override
  String get mapCache_noAreaSelected => '선택된 영역 없음';

  @override
  String get mapCache_cacheArea => '캐시 영역';

  @override
  String get mapCache_useCurrentView => '현재 보기 유지';

  @override
  String get mapCache_zoomRange => '줌 기능 범위';

  @override
  String mapCache_estimatedTiles(int count) {
    return '예상되는 타일 개수: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return '다운로드됨 $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => '타일 다운로드';

  @override
  String get mapCache_clearCacheButton => '캐시 삭제';

  @override
  String mapCache_failedDownloads(int count) {
    return '실패한 다운로드: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => '캐시된 타일';

  @override
  String get mapCache_cachedTileSummaryLabel => '캐시된 타일 요약';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return '$source에서는 오프라인 일괄 다운로드를 사용할 수 없습니다.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return '이 앱 설정에서는 $source의 오프라인 일괄 다운로드를 사용할 수 없습니다.';
  }

  @override
  String mapCache_summarySource(String source) {
    return '소스: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return '소스의 캐시된 타일: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return '선택한 영역/줌의 캐시: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return '캐시 크기(대략): $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return '북 $north, 남 $south, 동 $east, 서 $west';
  }

  @override
  String get time_justNow => '방금';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes분 전';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours시간 전';
  }

  @override
  String time_daysAgo(int days) {
    return '$days일 전';
  }

  @override
  String get time_hour => '시간';

  @override
  String get time_hours => '시간';

  @override
  String get time_day => '하루';

  @override
  String get time_days => '일';

  @override
  String get time_week => '주';

  @override
  String get time_weeks => '몇 주';

  @override
  String get time_month => '달';

  @override
  String get time_months => '개월';

  @override
  String get time_minutes => '분';

  @override
  String get time_allTime => '모든 시간';

  @override
  String get dialog_disconnect => '연결 해제';

  @override
  String get dialog_disconnectConfirm => '이 장치와의 연결을 해제하시겠습니까?';

  @override
  String get login_repeaterLogin => '다시 로그인';

  @override
  String get login_roomLogin => '방 서버 로그인';

  @override
  String get login_password => '비밀번호';

  @override
  String get login_enterPassword => '비밀번호를 입력하세요';

  @override
  String get login_showPassword => '비밀번호 표시';

  @override
  String get login_hidePassword => '비밀번호 숨기기';

  @override
  String get login_savePassword => '비밀번호 저장';

  @override
  String get login_savePasswordSubtitle => '비밀번호는 이 장치에 저장됩니다';

  @override
  String get login_repeaterDescription => '반복기 비밀번호를 입력하여 설정 및 상태를 확인하십시오.';

  @override
  String get login_roomDescription => '설정 및 상태에 액세스하려면 방 비밀번호를 입력하세요.';

  @override
  String get login_advanced => '고급';

  @override
  String get login_routing => '라우팅';

  @override
  String get login_routingMode => '라우팅 모드';

  @override
  String get login_autoUseSavedPath => '자동 (저장된 경로 사용)';

  @override
  String get login_forceFloodMode => '플러딩 모드 강제 활성화';

  @override
  String get login_managePaths => '경로 관리';

  @override
  String get login_login => '로그인';

  @override
  String login_attempt(int current, int max) {
    return '시도 $current/$max';
  }

  @override
  String login_failed(String error) {
    return '로그인 실패: $error';
  }

  @override
  String get login_failedMessage =>
      '로그인에 실패했습니다. 비밀번호가 잘못되었거나, 연결이 되지 않는 것 같습니다.';

  @override
  String get common_reload => '다시 불러오기';

  @override
  String get common_clear => '지우기';

  @override
  String get common_reset => '초기화';

  @override
  String get common_clearSearch => '검색어 지우기';

  @override
  String get path_currentPathLabel => '현재 경로';

  @override
  String get path_noRepeatersFound => '반복 장치 또는 서버는 찾을 수 없습니다.';

  @override
  String get repeater_management => '리피터 관리';

  @override
  String get room_management => '방 서버 관리';

  @override
  String get repeater_guest => '리피터 정보';

  @override
  String get room_guest => '서버 정보';

  @override
  String get repeater_managementTools => '관리 도구';

  @override
  String get repeater_guestTools => '게스트 도구';

  @override
  String get repeater_roleAdmin => '관리자';

  @override
  String get repeater_roleGuest => '게스트';

  @override
  String get repeater_status => '상태';

  @override
  String get repeater_statusSubtitle => '리피터의 상태, 통계, 이웃 목록 보기';

  @override
  String get repeater_telemetry => '텔레메트리';

  @override
  String get repeater_telemetrySubtitle => '센서 및 시스템 통계의 텔레메트리 보기';

  @override
  String get repeater_cli => '명령줄 인터페이스 (CLI)';

  @override
  String get repeater_cliSubtitle => '리피터에 명령을 전송';

  @override
  String get repeater_neighbors => '이웃';

  @override
  String get repeater_neighborsSubtitle => '0홉 이웃 노드를 확인합니다.';

  @override
  String get repeater_settings => '설정';

  @override
  String get repeater_settingsSubtitle => '리피터 파라미터 설정';

  @override
  String get repeater_clockSyncAfterLogin => '로그인 후 시계 동기화';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      '기본은 앱 설정의 리피터와 방을 따릅니다. 켜기와 끄기는 이 리피터에만 적용됩니다.';

  @override
  String get repeater_clockSyncDefault => '기본';

  @override
  String get repeater_clockSyncOn => '켜기';

  @override
  String get repeater_clockSyncOff => '끄기';

  @override
  String get repeater_statusTitle => '리피터 상태';

  @override
  String get repeater_routingMode => '라우팅 방식';

  @override
  String get repeater_refresh => '새로고침';

  @override
  String get repeater_statusRequestTimeout => '상태 확인 요청이 시간 초과되었습니다.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return '상태 로딩 오류: $error';
  }

  @override
  String get repeater_systemInformation => '시스템 정보';

  @override
  String get repeater_battery => '배터리';

  @override
  String get repeater_clockAtLogin => '시계 (로그인 시)';

  @override
  String get repeater_uptime => '가동 시간';

  @override
  String get repeater_queueLength => '대기 줄의 길이';

  @override
  String get repeater_debugFlags => '디버깅 플래그';

  @override
  String get repeater_radioStatistics => '라디오 통계';

  @override
  String get repeater_lastRssi => '마지막 RSSI 값';

  @override
  String get repeater_lastSnr => '마지막 SNR';

  @override
  String get repeater_noiseFloor => '잡음 수준';

  @override
  String get repeater_txAirtime => 'TX 에어타임';

  @override
  String get repeater_rxAirtime => 'RX 에어타임';

  @override
  String get repeater_chanUtil => '채널 활용도';

  @override
  String get repeater_packetStatistics => '패킷 통계';

  @override
  String get repeater_sent => '발송';

  @override
  String get repeater_received => '수신';

  @override
  String get repeater_duplicates => '중복';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days일 $hours시간 $minutes분 $seconds초';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '$hours시간 $minutes분 $seconds초';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return '총: $total, 플러딩: $flood, 직접: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return '총: $total, 플러딩: $flood, 직접: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return '플러딩: $flood, 직접: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return '총: $total';
  }

  @override
  String get repeater_settingsTitle => '리피터 설정';

  @override
  String get repeater_basicSettings => '기본 설정';

  @override
  String get repeater_repeaterName => '리피터 이름';

  @override
  String get repeater_repeaterNameHelper => '이 리피터의 표시 이름';

  @override
  String get repeater_adminPassword => '관리자 비밀번호';

  @override
  String get repeater_adminPasswordHelper => '전체 접근 권한 비밀번호';

  @override
  String get repeater_guestPassword => '게스트 비밀번호';

  @override
  String get repeater_guestPasswordHelper => '읽기 전용 접근 비밀번호';

  @override
  String get repeater_radioSettings => '라디오 설정';

  @override
  String get repeater_frequencyMhz => '주파수 (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX 파워';

  @override
  String get repeater_txPowerHelper => '1~30 dBm';

  @override
  String get repeater_bandwidth => '대역폭';

  @override
  String get repeater_spreadingFactor => '확산 계수';

  @override
  String get repeater_codingRate => '코딩 속도';

  @override
  String get repeater_locationSettings => '위치 설정';

  @override
  String get repeater_latitude => '위도';

  @override
  String get repeater_latitudeHelper => '십진법 위도 (예: 37.7749)';

  @override
  String get repeater_longitude => '경도';

  @override
  String get repeater_longitudeHelper => '십진법 경도 (예: -122.4194)';

  @override
  String get repeater_features => '특징';

  @override
  String get repeater_packetForwarding => '패킷 전송';

  @override
  String get repeater_packetForwardingSubtitle => '리피터가 패킷을 전달하도록 설정';

  @override
  String get repeater_guestAccess => '게스트 접근';

  @override
  String get repeater_guestAccessSubtitle => '게스트의 읽기 전용 접근 권한 허용';

  @override
  String get repeater_privacyMode => '개인 정보 보호 모드';

  @override
  String get repeater_privacyModeSubtitle => '어드버트에 이름/위치 정보 숨기기';

  @override
  String get repeater_advertisementSettings => '어드버트 설정';

  @override
  String get repeater_localAdvertInterval => '지역 어드버트 시간 간격';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes 분';
  }

  @override
  String get repeater_floodAdvertInterval => '플러딩 어드버트 간격';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours 시간';
  }

  @override
  String get repeater_encryptedAdvertInterval => '암호화된 어드버트 간격';

  @override
  String get repeater_dangerZone => '위험 구역';

  @override
  String get repeater_rebootRepeater => '리피터 재부팅';

  @override
  String get repeater_rebootRepeaterSubtitle => '리피터 장치를 재시작하세요.';

  @override
  String get repeater_rebootRepeaterConfirm => '이 리피터를 재부팅하시겠습니까?';

  @override
  String get repeater_regenerateIdentityKey => '아이디 키 재 생성';

  @override
  String get repeater_regenerateIdentityKeySubtitle => '새로운 공개/개인 키 쌍 생성';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      '이를 통해 리피터에 새로운 식별자를 할당합니다. 계속 진행하시겠습니까?';

  @override
  String get repeater_eraseFileSystem => '파일 시스템 삭제';

  @override
  String get repeater_eraseFileSystemSubtitle => '리피터 파일 시스템을 포맷합니다.';

  @override
  String get repeater_eraseFileSystemConfirm =>
      '경고: 이 작업은 리피터에 있는 모든 데이터를 삭제합니다. 이 작업을 되돌릴 수 없습니다!';

  @override
  String get repeater_eraseSerialOnly =>
      '\'Erase\' 기능은 시리얼 콘솔을 통해서만 사용할 수 있습니다.';

  @override
  String repeater_commandSent(String command) {
    return '명령 전송: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return '명령 전송 오류: $error';
  }

  @override
  String get repeater_confirm => '확인';

  @override
  String get repeater_settingsSaved => '설정이 성공적으로 저장되었습니다.';

  @override
  String get repeater_rxGain => 'RX 게인 부스트';

  @override
  String get repeater_rxGainHelper =>
      '더 높은 감도, 더 많은 전류 소모 (SX1262/SX1268에만 해당)';

  @override
  String get repeater_multiAcks => '다중 ACK';

  @override
  String get repeater_multiAcksSubtitle => '다양한 경로를 통해 메시지를 확인하여 전달 효율성을 높입니다.';

  @override
  String get repeater_networkHealth => '네트워크 상태';

  @override
  String get repeater_loopDetect => '루프 감지';

  @override
  String get repeater_loopDetectHelper => '라우팅 루프처럼 보이는 플러딩 패킷을 버립니다';

  @override
  String get repeater_loopDetectOff => '끔';

  @override
  String get repeater_loopDetectMinimal => '최소';

  @override
  String get repeater_loopDetectModerate => '적당한';

  @override
  String get repeater_loopDetectStrict => '엄격한';

  @override
  String get repeater_dutyCycle => '작동 주기';

  @override
  String get repeater_dutyCycleHelper => '허용되는 최대 방송 시간 비율';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => '운영자 정보';

  @override
  String get repeater_ownerInfoHelper => '이 리피터에 대한 공개 메타데이터';

  @override
  String get repeater_floodMax => '플러딩 최대 홉 수';

  @override
  String get repeater_floodMaxHelper => '플러딩 패킷이 이동할 수 있는 최대 홉 수 (0-64)';

  @override
  String get repeater_advancedSettings => '고급';

  @override
  String get repeater_advancedSettingsSubtitle => '숙련된 운영자를 위한 세부 조정';

  @override
  String get repeater_pathHashMode => 'ID 해시 크기';

  @override
  String get repeater_pathHashModeHelper =>
      '이 리피터가 보내는 어드버트의 경로에 들어가는 이 리피터의 ID 크기: 1바이트(ID 256개, 최대 64홉), 2바이트(ID 65K개, 최대 32홉), 3바이트(ID 16M개, 최대 21홉). 전달에는 영향을 주지 않습니다. v1.14 이상 리피터는 모든 크기를 전달하지만, 이전 펌웨어는 2바이트 또는 3바이트 ID 패킷을 버립니다.';

  @override
  String get repeater_keySettings => '신원 키 변경';

  @override
  String get repeater_keySettingsSubtitle => '공개/비공개 키 쌍을 변경하세요';

  @override
  String get repeater_prvKey => '개인 키';

  @override
  String get repeater_prvKeyHelper => '리피터의 새로운 개인 키로, 128자리의 16진수 문자열입니다.';

  @override
  String get repeater_generatePrvKey => '임의의 키 쌍을 생성하세요.';

  @override
  String get repeater_stopGeneratingPrvKey => '키페어 검색 중단';

  @override
  String get repeater_pubKey => '공개 키';

  @override
  String get repeater_pubKeyHelper =>
      '이것은 생성된 개인 키와 함께 사용되는 공개 키입니다. 직접 설정할 수 없습니다.';

  @override
  String get repeater_pubKeyPrefix => '원하는 접두사';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return '이러한 16진수로 시작하는 공개 키를 찾으세요. 필요한 시도 횟수: $tries.';
  }

  @override
  String get repeater_txDelay => '플러딩 TX 지연';

  @override
  String get repeater_txDelayHelper =>
      '플러딩 트래픽의 재전송 간격으로, 패킷 에어타임의 배수입니다 (0-2, 기본값 0.5). 값이 클수록 충돌이 줄어들지만 전달이 느려집니다.';

  @override
  String get repeater_directTxDelay => '직접 TX 지연';

  @override
  String get repeater_directTxDelayHelper =>
      '직접(플러딩이 아닌) 트래픽의 재전송 간격으로, 패킷 에어타임의 배수입니다 (0-2, 기본값 0.3).';

  @override
  String get repeater_intThresh => '간섭 허용치';

  @override
  String get repeater_intThreshHelper =>
      '라디오의 잡음 수준 보정에 전달되는 임계값으로, 이 수준을 넘는 간섭을 차단합니다. 0이면 비활성화됩니다. 잡음이 심한 대역에서 RX 오류가 보일 때만 높이세요.';

  @override
  String get repeater_agcResetInterval => 'AGC 재설정 간격';

  @override
  String get repeater_agcResetIntervalHelper =>
      '라디오의 자동 게인 제어(AGC)가 멈춘 상태에서 복구하도록 재설정하는 빈도입니다. 초 단위이며 4의 배수로 내림됩니다. 0이면 주기적 재설정을 끕니다.';

  @override
  String get repeater_actionsTitle => '작업';

  @override
  String get repeater_sendAdvert => '플러딩 관련 어드버트 전송';

  @override
  String get repeater_sendAdvertSubtitle => '네트워크를 통해 플러딩 어드버트를 방송';

  @override
  String get repeater_sendAdvertZeroHop => '제로 홉 어드버트 전송';

  @override
  String get repeater_sendAdvertZeroHopSubtitle => '1홉 어드버트를 전송합니다 (중계 없음).';

  @override
  String get repeater_clockSync => '현재 시계 동기화';

  @override
  String get repeater_clockSyncSubtitle => '스마트폰의 시간을 리피터로 설정';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action이 성공적으로 완료되었습니다.';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action 실패: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      '설정이 저장되었습니다. 다시 시작하여 설정을 적용하세요.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return '다음 설정에 실패했습니다: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return '설정 저장 오류: $error';
  }

  @override
  String get repeater_refreshRadioSettings => '라디오 설정 새로고침';

  @override
  String get repeater_refreshPrivacyMode => '개인 정보 보호 모드 새로고침';

  @override
  String get repeater_refreshAll => '모두 새로고침';

  @override
  String get repeater_settingsNotLoaded => '이 리피터에서 아직 설정을 불러오지 않았습니다.';

  @override
  String get repeater_settingsLoadIncomplete =>
      '일부 설정을 불러오지 못했습니다. 새로고침 버튼을 사용해 다시 시도하세요.';

  @override
  String repeater_refreshed(String label) {
    return '$label가 갱신됨';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return '$label를 새로 고침 중 오류 발생';
  }

  @override
  String get repeater_cliTitle => '리피터 CLI';

  @override
  String get repeater_debugNextCommand => '다음 명령 디버깅';

  @override
  String get repeater_commandHelp => '명령 도움';

  @override
  String get repeater_clearHistory => '기록 지우기';

  @override
  String get repeater_noCommandsSent => '아직 명령이 전송되지 않았습니다.';

  @override
  String get repeater_typeCommandOrUseQuick => '아래에 명령어를 입력하거나, 빠른 명령어를 사용하세요.';

  @override
  String get repeater_enterCommandHint => '명령어를 입력하세요...';

  @override
  String get repeater_previousCommand => '이전 명령어';

  @override
  String get repeater_nextCommand => '다음 명령어';

  @override
  String get repeater_enterCommandFirst => '먼저 명령어를 입력하세요';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI 명령어 프레임';

  @override
  String repeater_cliCommandError(String error) {
    return '오류: $error';
  }

  @override
  String get repeater_cliQuickGetName => '이름 가져오기';

  @override
  String get repeater_cliQuickGetRadio => '라디오 가져오기';

  @override
  String get repeater_cliQuickGetTx => 'TX 가져오기';

  @override
  String get repeater_cliQuickNeighbors => '이웃';

  @override
  String get repeater_cliQuickVersion => '버전';

  @override
  String get repeater_cliQuickAdvertise => '어드버트';

  @override
  String get repeater_cliQuickClock => '시계';

  @override
  String get repeater_cliQuickClockSync => '시계 동기화';

  @override
  String get repeater_cliQuickDiscovery => '이웃 발견하기';

  @override
  String get repeater_cliHelpAdvert => '어드버트 패킷을 발송';

  @override
  String get repeater_cliHelpReboot =>
      '장치를 재부팅합니다. (참고: \'시간 초과\' 오류가 발생할 수 있으며, 이는 정상적인 현상입니다)';

  @override
  String get repeater_cliHelpClock => '각 기기의 시계에 표시되는 현재 시간';

  @override
  String get repeater_cliHelpPassword => '장치에 새로운 관리자 비밀번호를 설정합니다.';

  @override
  String get repeater_cliHelpVersion => '장치 버전 및 펌웨어 빌드 날짜를 표시합니다.';

  @override
  String get repeater_cliHelpClearStats => '다양한 통계 지표를 0으로 초기화합니다.';

  @override
  String get repeater_cliHelpSetAf => '에어 타임 요소를 설정합니다.';

  @override
  String get repeater_cliHelpSetTx =>
      'LoRa 전송 전력을 dBm 단위로 설정합니다. (설정을 적용하려면 재부팅 필요)';

  @override
  String get repeater_cliHelpSetRepeat => '이 노드에 대한 리피터 역할을 활성화하거나 비활성화합니다.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(방 서버) \'켜짐\' 상태인 경우, 빈 비밀번호로 로그인할 수 있지만, 방에 게시할 수는 없습니다 (단, 읽기만 가능).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      '들어오는 플러딩 패킷의 최대 홉 수를 설정합니다 (최대 홉 수보다 크거나 같으면 패킷은 전달되지 않습니다).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      '간섭 임계값을 설정합니다 (dB 단위). 기본값은 14입니다. 0으로 설정하면 채널 간섭 감지 기능을 비활성화합니다.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      '자동 게인 제어기를 재설정하는 간격을 설정합니다. 0으로 설정하면 비활성화됩니다.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      '\'더블 ACK\' 기능을 활성화하거나 비활성화할 수 있습니다.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      '로컬 (제로 홉) 어드버트 패킷을 전송하는 간격 (분 단위)을 설정합니다. 0으로 설정하면 비활성화됩니다.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      '플러딩 어드버트 패킷을 전송하는 타이머 간격(시간 단위)을 설정합니다. 0으로 설정하면 비활성화됩니다.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      '게스트 비밀번호를 설정하거나 업데이트합니다. (리피터의 경우, 게스트 로그인으로 \"통계 가져오기\" 요청을 보낼 수 있음)';

  @override
  String get repeater_cliHelpSetName => '어드버트 이름을 설정합니다.';

  @override
  String get repeater_cliHelpSetLat => '어드버트 지도의 위도를 설정합니다. (십진법 단위)';

  @override
  String get repeater_cliHelpSetLon => '어드버트 지도의 경도를 설정합니다. (십진법 단위)';

  @override
  String get repeater_cliHelpSetRadio =>
      '완전히 새로운 라디오 파라미터를 설정하고, 선호 사항에 저장합니다. 적용하려면 \"재부팅\" 명령이 필요합니다.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      '(실험용) 수신 패킷에 신호 강도/점수에 따라 약간의 지연을 적용하기 위한 기준값을 설정합니다 (효과가 있으려면 1보다 커야 함). 0으로 설정하면 비활성화됩니다.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      '플러딩 모드 패킷의 에어타임에 곱하는 계수와 무작위 슬롯 시스템을 설정하여 전달을 지연시킵니다. (충돌 가능성을 줄이기 위해)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'txdelay와 동일하게, 하지만 직접 모드 패킷 전송 시 무작위 지연을 적용하는 경우';

  @override
  String get repeater_cliHelpSetBridgeEnabled => '브리지 활성화/비활성화';

  @override
  String get repeater_cliHelpSetBridgeDelay => '패킷 재전송 전에 지연 시간을 설정합니다.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      '브리지가 수신된 패킷을 다시 전송할지, 아니면 전송된 패킷을 다시 전송할지 선택하십시오.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'rs232 브리지에 대한 직렬 통신 속도(baud rate)를 설정합니다.';

  @override
  String get repeater_cliHelpSetBridgeSecret => 'ESPNow 브리지에 대한 비밀 설정';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      '특정 보드에서만 지원되는 방식으로, 보고되는 배터리 전압을 조정하기 위한 사용자 정의 요소를 설정할 수 있습니다.';

  @override
  String get repeater_cliHelpTempRadio =>
      '주어진 시간(분) 동안 임시 라디오 파라미터를 설정하고, 이후 원래 라디오 파라미터로 되돌립니다. (설정을 저장하지 않습니다).';

  @override
  String get repeater_cliHelpSetPerm =>
      'ACL을 수정합니다. \"permissions\" 값이 0인 경우, 일치하는 항목(pubkey 접두사)을 제거합니다. pubkey-hex 길이가 완전하고 현재 ACL에 없는 경우 새로운 항목을 추가합니다. pubkey 접두사를 기준으로 항목을 업데이트합니다. 권한 비트는 펌웨어 역할에 따라 다르지만, 하위 2비트는 다음과 같습니다: 0 (게스트), 1 (읽기 전용), 2 (읽기/쓰기), 3 (관리자)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      '브리지 유형(none, rs232, espnow)을 가져옵니다.';

  @override
  String get repeater_cliHelpLogStart => '패킷 로깅을 파일 시스템으로 시작합니다.';

  @override
  String get repeater_cliHelpLogStop => '패킷 로깅을 파일 시스템으로 저장하는 것을 중단합니다.';

  @override
  String get repeater_cliHelpLogErase => '파일 시스템에서 패킷 로그를 삭제합니다.';

  @override
  String get repeater_cliHelpNeighbors =>
      '제로 홉 어드버트를 통해 수신된 다른 리피터 노드 목록을 보여줍니다. 각 줄은 id-prefix-hex:timestamp:snr-times-4 형식입니다.';

  @override
  String get repeater_cliHelpNeighborRemove =>
      '이 함수는 지정된 pubkey 접두사(16진수)와 일치하는 첫 번째 항목을 이웃 목록에서 제거합니다.';

  @override
  String get repeater_cliHelpRegion =>
      '(시리얼 전용) 정의된 모든 지역과 현재 플러딩 허가 정보를 나열합니다.';

  @override
  String get repeater_cliHelpRegionLoad =>
      '참고: 이는 여러 명령을 한 번에 실행하는 특별한 방식입니다. 각 후속 명령은 지역 이름이며 (부모 계층 구조를 나타내기 위해 공백으로 들여쓰기하며, 최소 1개의 공백을 사용) 빈 줄/명령을 보내 종료합니다.';

  @override
  String get repeater_cliHelpRegionGet =>
      '주어진 이름 접두사(또는 전역 범위를 위한 \"*\")로 지역을 검색합니다. \"-> 지역 이름 (상위 지역 이름) \'F\'\" 형태로 응답합니다.';

  @override
  String get repeater_cliHelpRegionPut => '주어진 이름으로 지역 정의를 추가하거나 업데이트합니다.';

  @override
  String get repeater_cliHelpRegionRemove =>
      '지정된 이름으로 특정 영역 정의를 제거합니다. (정확히 일치해야 하며, 하위 영역은 존재하지 않아야 합니다)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      '지정된 지역에 대한 \'F\'(플러딩) 권한을 설정합니다. (\'*\'는 전역/기존 범위에 해당)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      '지정된 지역에서 \'F\'(플러딩) 권한을 제거합니다. (참고: 현재 단계에서는 전역/기존 범위에서 이 기능을 사용하지 않는 것이 좋습니다!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      '현재 \'홈\' 지역으로 응답합니다. (아직 적용되지 않았으며, 향후 사용을 위해 예약됨)';

  @override
  String get repeater_cliHelpRegionHomeSet => '\'홈\' 지역을 설정합니다.';

  @override
  String get repeater_cliHelpRegionSave => '지역 목록/지도를 저장에 유지합니다.';

  @override
  String get repeater_cliHelpGps =>
      'GPS 상태를 표시합니다. GPS가 꺼져 있으면 \"꺼짐\"이라고 표시하고, 켜져 있으면 \"켜짐\", 상태, 위치 정보, 위성 수 등을 표시합니다.';

  @override
  String get repeater_cliHelpGpsOnOff => 'GPS 전원 상태를 전환합니다.';

  @override
  String get repeater_cliHelpGpsSync => '노드 시간을 GPS 시계와 동기화합니다.';

  @override
  String get repeater_cliHelpGpsSetLoc => '노드의 위치를 GPS 좌표로 설정하고, 설정을 저장합니다.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      '노드의 위치 어드버트 설정:\n- none: 어드버트에 위치 정보를 포함하지 않음\n- share: GPS 위치 정보를 공유 (SensorManager에서 가져옴)\n- prefs: 설정에 저장된 위치를 어드버트에 포함';

  @override
  String get repeater_cliHelpGpsAdvertSet => '위치 기반 어드버트 설정 구성';

  @override
  String get repeater_commandsListTitle => '명령 목록';

  @override
  String get repeater_commandsListNote =>
      '참고: 다양한 \"set...\" 명령과 함께 \"get...\" 명령도 존재합니다.';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => '유효하지 않은 주파수 (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9~30 dBm';

  @override
  String get repeater_recvErrors => '수신 오류';

  @override
  String get room_postsStored => '게시물';

  @override
  String get room_postsPushed => '푸시된 게시물';

  @override
  String get repeater_cliRegionLoadActive =>
      '지역 로드 모드: 한 줄에 지역 이름 하나씩 보내고, 상위 지역 아래에 공백으로 들여씁니다 (플러딩을 허용하려면 이름 뒤에 F를 추가). 각 줄에는 응답이 없습니다. 빈 줄을 보내 완료한 뒤 \"region save\"를 보내면 결과가 저장됩니다.';

  @override
  String get repeater_cliRegionLoadHint => '지역 줄, 또는 완료하려면 비워 두기';

  @override
  String get repeater_cliRegionLoadEnd => '(지역 로드 종료)';

  @override
  String get repeater_cliHelpRegionDef =>
      '하나의 명령으로 지역 체인을 정의합니다. 각 이름은 이전 이름 아래에 추가됩니다. \"name,parent\"를 사용하면 해당 이름을 추가한 뒤 지정한 상위 지역 아래로 이어집니다. 지역 목록으로 응답합니다.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      '지역 범위가 없는 플러딩 패킷을 전달할 때의 최대 홉 수를 설정합니다(0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      '플러딩 어드버트를 전달할 때의 최대 홉 수를 설정합니다(0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      '지역 범위가 없는 플러딩 패킷의 최대 홉 수를 표시합니다.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert => '플러딩 어드버트의 최대 홉 수를 표시합니다.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'LoRa 프런트엔드 모듈의 RX 게인(LNA)을 전환합니다. 이 기능이 없는 보드는 \"Error: unsupported\"로 응답합니다.';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'LoRa 프런트엔드 모듈의 TX 게인(PA)을 전환합니다. 이 기능이 없는 보드는 \"Error: unsupported\"로 응답합니다.';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'LoRa 프런트엔드 모듈의 RX 게인이 켜져 있는지 표시합니다.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'LoRa 프런트엔드 모듈의 TX 게인이 켜져 있는지 표시합니다.';

  @override
  String get repeater_bridgeNote =>
      'RS232 또는 ESP-NOW 브리지 기능이 포함된 펌웨어에서만 사용할 수 있습니다.';

  @override
  String get repeater_general => '일반';

  @override
  String get repeater_settingsCategory => '설정';

  @override
  String get repeater_bridge => '브리지';

  @override
  String get repeater_logging => '로깅';

  @override
  String get repeater_neighborsRepeaterOnly => '이웃 (리피터 전용)';

  @override
  String get repeater_regionManagementRepeaterOnly => '지역 관리 (리피터 전용)';

  @override
  String get repeater_regionNote =>
      '지역별 관리 기능을 도입하여 지역 정의 및 권한 관리를 수행할 수 있습니다.';

  @override
  String get repeater_gpsManagement => 'GPS 관리';

  @override
  String get repeater_gpsNote => 'GPS 명령이 위치 관련 주제를 관리하기 위해 도입되었습니다.';

  @override
  String get repeater_getCategory => '값 가져오기';

  @override
  String get repeater_powerMgmt => '전력 관리';

  @override
  String get repeater_sensors => '센서';

  @override
  String get repeater_cliHelpPowerOff => '장치를 끄는 기능 (응답이 없을 것으로 예상)';

  @override
  String get repeater_cliHelpClkReboot => '시계를 알려진 시점으로 재설정하고 장치를 재부팅합니다.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      '제로 홉 어드버트를 전송합니다 (바로 인접한 이웃에게만).';

  @override
  String get repeater_cliHelpStartOta => '지원되는 보드에서 무선으로 펌웨어 업데이트를 시작합니다.';

  @override
  String get repeater_cliHelpTime =>
      '장치를 주어진 유닉스 에포크 초부터 시간으로 설정합니다. 시간은 이전으로 이동할 수 없습니다.';

  @override
  String get repeater_cliHelpBoard => '제조사/하드웨어 식별 정보를 표시합니다.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      '인접한 노드에 대한 탐색 요청을 보냅니다. (리피터만 해당)';

  @override
  String get repeater_cliHelpPowersaving => '절전 모드가 켜져 있는지 확인하는 표시';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      '절전 모드를 활성화하거나 비활성화할 수 있습니다 (지원되는 경우).';

  @override
  String get repeater_cliHelpErase =>
      '(시리얼 전용) 장치 파일 시스템을 포맷합니다. 모든 설정 및 연락처를 삭제합니다.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      '최대 허용 전송 주기(백분율)를 설정합니다(1~100%). 내부적으로 통신 시간을 조정합니다.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '장치 식별용 개인 키를 대체합니다. 적용하려면 재부팅이 필요합니다. 새로운 공개 키를 생성합니다.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(SX126x 전용) 더 높은 전류 소모를 감수하고 감도를 높이기 위해 RX 게인 부스트를 전환합니다.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      '어드버트에 포함된 소유자 연락처 정보를 지정합니다. 줄 바꿈을 위해 \'|\' 문자를 사용합니다.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      '이 리피터의 어드버트에 사용되는 노드 ID 크기를 설정합니다: 0 = 1바이트 (최대 64홉), 1 = 2바이트 (최대 32홉), 2 = 3바이트 (최대 21홉). 3은 예약되어 있습니다. 어떤 크기를 전달할지에는 영향을 주지 않습니다. 펌웨어 v1.14 이상이 필요합니다.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      '라우팅 루프 감지 감도 설정: 끄기, 최소, 중간, 또는 엄격';

  @override
  String get repeater_cliHelpSetFreq =>
      '(시리얼 전용) 주파수만 빠르게 설정합니다. 재부팅이 필요합니다. 전체 라디오 파라미터 설정에는 \"set radio\"를 사용하는 것이 좋습니다.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(ESPNow 브리지만 해당) 브리지에서 사용되는 WiFi 채널(1~14)을 설정합니다.';

  @override
  String get repeater_cliHelpGetName => '구성된 노드의 이름을 표시합니다.';

  @override
  String get repeater_cliHelpGetRole => '펌웨어 역할(리피터, 룸 서버 등)을 보여줍니다.';

  @override
  String get repeater_cliHelpGetPublicKey => '장치의 공개 키를 표시합니다.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(시리얼 전용) 장치의 개인 키를 표시합니다. 비밀 정보로 취급합니다.';

  @override
  String get repeater_cliHelpGetRepeat => '패킷 전달(리피터 기능)이 활성화되어 있는지 여부를 표시합니다.';

  @override
  String get repeater_cliHelpGetTx => '현재 TX 전력(dBm)을 표시합니다.';

  @override
  String get repeater_cliHelpGetFreq => '구성된 무선 주파수를 MHz 단위로 표시합니다.';

  @override
  String get repeater_cliHelpGetRadio =>
      '전체 라디오 파라미터 표시: 주파수, 대역폭, 확산 계수, 코딩 속도';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(SX126x 전용) RX의 증폭 이득 상태를 표시합니다.';

  @override
  String get repeater_cliHelpGetAf => '현재 에어타임 계수를 보여줍니다.';

  @override
  String get repeater_cliHelpGetDutyCycle => '현재 허용되는 작업 주기를 백분율로 표시합니다.';

  @override
  String get repeater_cliHelpGetIntThresh => '채널 간섭 임계값을 dB 단위로 표시합니다.';

  @override
  String get repeater_cliHelpGetAgcResetInterval => 'AGC 재설정 간격을 초 단위로 표시합니다.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      '더블 ACK 모드가 활성화되어 있는지 (1) 또는 비활성화되어 있는지 (0)를 표시합니다.';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      '게스트의 읽기 전용 액세스가 허용되는지 여부를 표시합니다.';

  @override
  String get repeater_cliHelpGetAdvertInterval => '지역 어드버트 시간 간격을 분 단위로 표시합니다.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      '플러딩 어드버트 시간 간격을 시간 단위로 표시합니다.';

  @override
  String get repeater_cliHelpGetGuestPassword => '구성된 게스트 비밀번호를 표시합니다.';

  @override
  String get repeater_cliHelpGetLat => '설정된 위도를 보여줍니다.';

  @override
  String get repeater_cliHelpGetLon => '설정된 경도를 보여줍니다.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Rxdelay 기본 값을 표시합니다.';

  @override
  String get repeater_cliHelpGetTxDelay => '플러딩 모드에서의 전송 지연 계수를 보여줍니다.';

  @override
  String get repeater_cliHelpGetDirectTxDelay => '직접 모드에서의 전송 지연 계수를 보여줍니다.';

  @override
  String get repeater_cliHelpGetFloodMax => '최대 플러딩 홉 수를 보여줍니다.';

  @override
  String get repeater_cliHelpGetOwnerInfo => '소유주 연락처 정보를 표시합니다.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      '어드버트에 사용되는 노드 ID 크기 모드를 표시합니다 (0 = 1바이트, 1 = 2바이트, 2 = 3바이트).';

  @override
  String get repeater_cliHelpGetLoopDetect => '루프 탐지 감도를 보여줍니다.';

  @override
  String get repeater_cliHelpGetAcl => '(시리얼 전용) 리피터에 설정된 접근 제어 항목 목록을 보여줍니다.';

  @override
  String get repeater_cliHelpGetBridgeEnabled => '브리지 기능이 활성화되어 있는지 여부를 표시합니다.';

  @override
  String get repeater_cliHelpGetBridgeDelay => '브리지 지연 시간(밀리초)을 표시합니다.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      '브리지 로그가 RX 또는 TX 패킷을 기록하는지 여부를 보여줍니다.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(RS232 브리지 전용) 브리지의 보 레이트를 표시합니다.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(ESPNow 브리지만 해당) 브리지의 Wi-Fi 채널을 표시합니다.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(ESPNow 브리지만 해당) 브리지에서 공유된 비밀을 표시합니다.';

  @override
  String get repeater_cliHelpGetBootloaderVer => '(NRF52만 해당) 부팅 로더 버전을 표시합니다.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      '배터리 전압을 스케일링하는 ADC 멀티플라이어를 보여줍니다.';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      '이 보드가 전력 관리 기능을 지원하는지 여부를 나타냅니다.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      '현재 전원 공급 장치 (외부 전원 또는 배터리)를 표시합니다.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason => '가장 최근 재설정 및 종료 이유를 보여줍니다.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv => '부팅 시 배터리 전압을 mV 단위로 표시합니다.';

  @override
  String get repeater_cliHelpSensorGet => '키를 사용하여 사용자 정의 센서 설정을 읽습니다.';

  @override
  String get repeater_cliHelpSensorSet => '사용자 정의 센서 설정을 작성합니다.';

  @override
  String get repeater_cliHelpSensorList =>
      '사용자 정의 센서 설정 목록을, 선택적으로 지정된 시작 인덱스부터 페이지 나누어 표시합니다.';

  @override
  String get repeater_cliHelpRegionDefault => '현재 기본 지역 범위를 보여줍니다.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      '기본 지역 범위를 설정합니다. \"<null>\"을 사용하여 초기화합니다.';

  @override
  String get repeater_cliHelpRegionListAllowed => '플러딩 트래픽이 허용되는 지역 목록';

  @override
  String get repeater_cliHelpRegionListDenied => '플러딩 트래픽이 금지되는 지역 목록';

  @override
  String get repeater_cliHelpStatsPackets => '(시리얼 전용) 패킷 수준의 통계 정보를 보여줍니다.';

  @override
  String get repeater_cliHelpStatsRadio => '(시리얼 전용) 라디오 통계 정보를 표시합니다.';

  @override
  String get repeater_cliHelpStatsCore => '(시리얼 전용) 핵심 펌웨어 통계 정보를 보여줍니다.';

  @override
  String get telemetry_receivedData => '수신된 통신 데이터';

  @override
  String get telemetry_requestTimeout => '원격 모니터링 요청이 시간 초과되었습니다.';

  @override
  String get telemetry_noData => '텔레메트리 데이터는 제공되지 않습니다.';

  @override
  String get telemetryProfile_title => '텔레메트리 라벨';

  @override
  String telemetryProfile_activeLabel(String name) {
    return '라벨: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return '펌웨어: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      '펌웨어를 아직 읽지 않았습니다. 관리자 로그인 후에 읽습니다.';

  @override
  String get telemetryProfile_automatic => '자동';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return '이 펌웨어에 맞음: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch => '이 펌웨어에 맞는 프로필이 없습니다';

  @override
  String get telemetryProfile_none => '없음';

  @override
  String get telemetryProfile_noneSubtitle => '기본 채널 라벨';

  @override
  String get telemetryProfile_empty => '라벨 프로필이 없습니다. 파일을 열거나 JSON을 붙여넣으세요';

  @override
  String get telemetryProfile_importFile => '파일 열기';

  @override
  String telemetryProfile_importFailed(String error) {
    return '가져올 수 없습니다: $error';
  }

  @override
  String get telemetryProfile_exportFile => '파일 저장';

  @override
  String telemetryProfile_saved(String file) {
    return '$file 저장됨';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return '저장할 수 없습니다: $error';
  }

  @override
  String get telemetryProfile_import => 'JSON 붙여넣기';

  @override
  String get telemetryProfile_importHint => '텔레메트리 라벨 프로필(JSON)을 붙여넣으세요';

  @override
  String telemetryProfile_imported(String name) {
    return '$name 가져옴';
  }

  @override
  String get telemetryProfile_export => 'JSON 복사';

  @override
  String telemetryProfile_exported(String name) {
    return '$name을(를) JSON으로 복사함';
  }

  @override
  String get telemetryProfile_importedTag => '가져옴';

  @override
  String get telemetryProfile_remove => '가져온 프로필 제거';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power (센서 전송값 $reported W)';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return '채널 $channel';
  }

  @override
  String get telemetry_batteryLabel => '배터리';

  @override
  String get telemetry_voltageLabel => '전압';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU의 온도';

  @override
  String get telemetry_temperatureLabel => '온도';

  @override
  String get telemetry_currentLabel => '현재';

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
  String get telemetry_digitalInputLabel => '디지털 입력';

  @override
  String get telemetry_digitalOutputLabel => '디지털 출력';

  @override
  String get telemetry_analogInputLabel => '아날로그 입력';

  @override
  String get telemetry_analogOutputLabel => '아날로그 출력';

  @override
  String get telemetry_genericLabel => '일반 센서';

  @override
  String get telemetry_luminosityLabel => '조도';

  @override
  String get telemetry_presenceLabel => '존재 감지';

  @override
  String get telemetry_humidityLabel => '습도';

  @override
  String get telemetry_accelerometerLabel => '가속도계';

  @override
  String get telemetry_pressureLabel => '압력';

  @override
  String get telemetry_altitudeLabel => '고도';

  @override
  String get telemetry_frequencyLabel => '주파수';

  @override
  String get telemetry_percentageLabel => '백분율';

  @override
  String get telemetry_concentrationLabel => '농도';

  @override
  String get telemetry_powerLabel => '전력';

  @override
  String get telemetry_distanceLabel => '거리';

  @override
  String get telemetry_energyLabel => '에너지';

  @override
  String get telemetry_directionLabel => '방향';

  @override
  String get telemetry_timeLabel => '시간';

  @override
  String get telemetry_gyrometerLabel => '자이로미터';

  @override
  String get telemetry_colourLabel => '색상';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => '스위치';

  @override
  String get telemetry_polylineLabel => '폴리라인';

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
  String get telemetry_error => '데이터를 가져올 수 없습니다';

  @override
  String get neighbors_receivedData => '이웃 정보 수집';

  @override
  String get neighbors_requestTimedOut => '이웃들이 시간 제한을 요청하고 있습니다.';

  @override
  String neighbors_errorLoading(String error) {
    return '이웃 정보 로딩 중 오류: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => '반복기, 이웃';

  @override
  String get neighbors_noData => '이웃 정보는 없습니다.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return '알 수 없는 $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return '수신: $time 전';
  }

  @override
  String get neighbors_tabList => '목록';

  @override
  String get neighbors_tabMap => '지도';

  @override
  String get neighbors_discoverTooltip => '탐색 요청 보내기';

  @override
  String get neighbors_discoverySent => '리피터에 탐색 요청을 보냈습니다.';

  @override
  String neighbors_discoveryFailed(String error) {
    return '탐색 실패: $error';
  }

  @override
  String get neighbors_eraseTooltip => '모든 이웃 지우기';

  @override
  String get neighbors_eraseConfirm =>
      '리피터에서 모든 이웃을 제거합니다. 광고(advert)를 수신하면 다시 나타납니다.';

  @override
  String get neighbors_erased => '모든 이웃을 지웠습니다.';

  @override
  String neighbors_eraseFailed(String error) {
    return '이웃 지우기 실패: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$total개 중 $fetched개 가져옴';
  }

  @override
  String get neighbors_retryRemaining => '나머지 다시 시도';

  @override
  String get neighbors_mapNoNeighborLocations => '지도에 표시할 위치가 있는 이웃이 없습니다.';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '위치 정보가 없는 이웃 $count개를 숨겼습니다.';
  }

  @override
  String get channelPath_title => '패킷 경로';

  @override
  String get channelPath_viewMap => '지도 보기';

  @override
  String get channelPath_otherObservedPaths => '관찰된 다른 경로';

  @override
  String get channelPath_repeaterHops => '반복 홉';

  @override
  String get channelPath_noHopDetails => '이 패키지에 대한 자세한 정보는 제공되지 않습니다.';

  @override
  String get channelPath_tooLongForRoute =>
      '이 메시지는 너무 길어서 무전기가 경로를 알려 줄 수 없었습니다.';

  @override
  String get channelPath_loadingOnlineMap => '온라인 지도에서 리피터 위치를 불러오는 중...';

  @override
  String get channelPath_messageDetails => '메시지 세부 정보';

  @override
  String get channelPath_senderLabel => '발신자';

  @override
  String get channelPath_timeLabel => '시간';

  @override
  String get channelPath_repeatsLabel => '반복';

  @override
  String channelPath_pathLabel(int index) {
    return '경로 $index';
  }

  @override
  String get channelPath_observedLabel => '관찰';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return '관찰된 경로 $index • $hops';
  }

  @override
  String get channelPath_noLocationData => '위치 정보 없음';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => '알 수 없음';

  @override
  String get channelPath_floodPath => '플러딩';

  @override
  String get channelPath_directPath => '직접';

  @override
  String channelPath_observedZeroOf(int total) {
    return '$total 중 0개';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed/$total 홉 관찰됨';
  }

  @override
  String get channelPath_mapTitle => '경로 지도';

  @override
  String get channelPath_noRepeaterLocations => '이 경로에 대한 중계기 설치 위치는 없습니다.';

  @override
  String channelPath_primaryPath(int index) {
    return '경로 $index (주 경로)';
  }

  @override
  String get channelPath_pathLabelTitle => '경로';

  @override
  String get channelPath_observedPathHeader => '관찰된 경로';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable => '이 패킷에 대한 이동 정보는 제공되지 않습니다.';

  @override
  String get channelPath_unknownRepeater => '알 수 없는 중계기';

  @override
  String get community_title => '지역 사회';

  @override
  String get community_create => '커뮤니티 만들기';

  @override
  String get community_createDesc => '새로운 커뮤니티를 만들고 QR 코드를 통해 공유하세요.';

  @override
  String get community_join => '참여하기';

  @override
  String get community_joinTitle => '커뮤니티에 참여하기';

  @override
  String community_joinConfirmation(String name) {
    return '$name님, 커뮤니티에 참여하고 싶으신가요?';
  }

  @override
  String get community_scanQr => '커뮤니티 QR 스캔';

  @override
  String get community_scanInstructions => '카메라를 커뮤니티 QR 코드 방향으로 향하게 하세요.';

  @override
  String get community_showQr => 'QR 코드 표시';

  @override
  String get community_publicChannel => '지역 사회 대상';

  @override
  String get community_hashtagChannel => '커뮤니티 해시태그';

  @override
  String get community_name => '지역 이름';

  @override
  String get community_enterName => '커뮤니티 이름을 입력하세요';

  @override
  String community_created(String name) {
    return '커뮤니티 \"$name\"이 생성되었습니다.';
  }

  @override
  String community_joined(String name) {
    return '\"$name\" 커뮤니티에 가입';
  }

  @override
  String get community_qrTitle => '커뮤니티 공유';

  @override
  String community_qrInstructions(String name) {
    return '이 QR 코드를 스캔하여 \"$name\"에 가입하세요.';
  }

  @override
  String get community_hashtagPrivacyHint =>
      '커뮤니티 해시태그 채널은 커뮤니티 구성원만 가입할 수 있습니다.';

  @override
  String get community_invalidQrCode => '유효하지 않은 커뮤니티 QR 코드';

  @override
  String get community_alreadyMember => '이미 회원인 경우';

  @override
  String community_alreadyMemberMessage(String name) {
    return '이미 $name의 회원입니다.';
  }

  @override
  String get community_addPublicChannel => '커뮤니티 공개 채널 추가';

  @override
  String get community_addPublicChannelHint => '이 커뮤니티에 공개 채널을 자동으로 추가합니다.';

  @override
  String get community_noCommunities => '아직 어느 커뮤니티도 가입하지 않았습니다.';

  @override
  String get community_scanOrCreate => 'QR 코드를 스캔하거나 커뮤니티를 만들어 시작하세요.';

  @override
  String get community_manageCommunities => '커뮤니티 관리';

  @override
  String get community_delete => '커뮤니티 떠나기';

  @override
  String community_deleteConfirm(String name) {
    return '$name을 묻어두나요?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return '또한, 이 기능은 $count개의 채널과 그에 해당하는 메시지를 삭제합니다.';
  }

  @override
  String community_deleted(String name) {
    return '지역 커뮤니티 \"$name\"';
  }

  @override
  String get community_regenerateSecret => '비밀 복원';

  @override
  String community_regenerateSecretConfirm(String name) {
    return '$name의 비밀 키를 재생성하시겠습니까? 모든 회원은 계속 통신을 위해 새로운 QR 코드를 스캔해야 합니다.';
  }

  @override
  String get community_regenerate => '재생';

  @override
  String community_secretRegenerated(String name) {
    return '$name을 위한 비밀 정보가 복원되었습니다.';
  }

  @override
  String get community_updateSecret => '비밀 업데이트';

  @override
  String community_secretUpdated(String name) {
    return '$name을 위한 비밀 정보 업데이트';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return '새로운 QR 코드를 스캔하여 $name의 비밀번호를 업데이트하세요.';
  }

  @override
  String get community_addHashtagChannel => '커뮤니티 해시태그 추가';

  @override
  String get community_addHashtagChannelDesc => '이 커뮤니티를 위한 해시태그 채널을 추가하세요.';

  @override
  String get community_selectCommunity => '커뮤니티 선택';

  @override
  String get community_regularHashtag => '일반 해시태그';

  @override
  String get community_regularHashtagDesc => '공개 해시태그 (누구나 참여 가능)';

  @override
  String get community_communityHashtag => '커뮤니티 해시태그';

  @override
  String get community_communityHashtagDesc => '지역 주민을 위한';

  @override
  String community_forCommunity(String name) {
    return '$name 님께';
  }

  @override
  String get listFilter_tooltip => '필터링 및 정렬';

  @override
  String get listFilter_sortBy => '정렬 기준 선택';

  @override
  String get listFilter_latestMessages => '최신 메시지';

  @override
  String get listFilter_heardRecently => '최근에 들었습니다';

  @override
  String get listFilter_az => 'A부터 Z까지';

  @override
  String get listFilter_filters => '필터';

  @override
  String get listFilter_all => '모든';

  @override
  String get listFilter_favorites => '관심 목록';

  @override
  String get listFilter_addToFavorites => '즐겨찾으로 추가';

  @override
  String get listFilter_removeFromFavorites => '즐겨찾에서 제거';

  @override
  String get listFilter_users => '사용자';

  @override
  String get listFilter_repeaters => '다시 보내는 장치';

  @override
  String get listFilter_roomServers => '방 내 서버';

  @override
  String get listFilter_unreadOnly => '읽지 않은 항목만';

  @override
  String get listFilter_newGroup => '새로운 그룹';

  @override
  String get pathTrace_you => '당신';

  @override
  String get pathTrace_failed => '경로 추적 실패.';

  @override
  String get pathTrace_notAvailable => '경로 추적 기능은 제공되지 않습니다.';

  @override
  String get pathTrace_refreshTooltip => '경로 추적 재시작';

  @override
  String get pathTrace_someHopsNoLocation => '홉 중 하나 또는 여러 개에 위치 정보가 누락되었습니다!';

  @override
  String get pathTrace_clearTooltip => '명확한 경로.';

  @override
  String get losSelectStartEnd => 'LOS(최소 거리 경로)의 시작 및 종료 노드를 선택합니다.';

  @override
  String losRunFailed(String error) {
    return '시야 확인 실패: $error';
  }

  @override
  String get losClearAllPoints => '모든 사항을 명확히 합니다.';

  @override
  String get losRunToViewElevationProfile =>
      'LOS(Line of Sight)를 사용하여 고도 프로필을 확인합니다.';

  @override
  String get losMenuTitle => 'LOS 메뉴';

  @override
  String get losMenuSubtitle => '사용자 지정 지점을 추가하려면, 노드를 탭하거나 맵을 길게 눌러 주세요.';

  @override
  String get losShowDisplayNodes => '노드 표시';

  @override
  String get losCustomPoints => '사용자 지정 포인트';

  @override
  String losCustomPointLabel(int index) {
    return '맞춤형 $index';
  }

  @override
  String get losPointA => 'A 지점';

  @override
  String get losPointB => '점 B';

  @override
  String losAntennaA(String value, String unit) {
    return '안테나 A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return '안테나 B: $value $unit';
  }

  @override
  String get losRun => 'LOS (Loss of Signal) 상태로 전환';

  @override
  String get losNoElevationData => '고도 정보 없음';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, LOS 확보, 최소 여유 $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, $obstruction $heightUnit에 의해 차단됨';
  }

  @override
  String get losStatusChecking => 'LOS: 확인 중...';

  @override
  String get losStatusNoData => 'LOS: 데이터 없음';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total 개, $blocked 개, $unknown 개';
  }

  @override
  String get losErrorElevationUnavailable => '샘플 중 하나 이상에 대한 고도 데이터가 없습니다.';

  @override
  String get losErrorInvalidInput => 'LOS 계산에 사용되는 부정확한 지점/고도 데이터.';

  @override
  String get losRenameCustomPoint => '사용자 지정된 지점의 이름을 변경';

  @override
  String get losPointName => '항목 이름';

  @override
  String get losShowPanelTooltip => 'LOS 패널 표시';

  @override
  String get losHidePanelTooltip => 'LOS 패널 숨기기';

  @override
  String get losElevationAttribution => '고도 데이터: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => '라디오 호라이즌';

  @override
  String get losLegendLosBeam => 'LOS 빔';

  @override
  String get losLegendTerrain => '지형';

  @override
  String get losBlockedSpotsTitle => '차단된 공간';

  @override
  String get losBlockedSpotsHint => '지도에서 특정 위치를 강조하려면 해당 위치를 클릭하세요.';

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
  String get losSelectedObstructionTitle => '선택된 장애물';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return '$obstruction $heightUnit에 의해 차단됨, A에서 $distanceFromA, B에서 $distanceFromB ($distanceUnit)';
  }

  @override
  String get losFrequencyLabel => '빈도';

  @override
  String get losFrequencyInfoTooltip => '계산 내역 보기';

  @override
  String get losFrequencyDialogTitle => '라디오 수신 가능 범위 계산';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return '$baselineK에서 시작하여 $baselineFreq MHz의 주파수에서 계산을 시작하면, 현재 $frequencyMHz MHz 대역에 대한 k-값을 조정하여, 이는 곡선형 라디오 지평선 상한선을 정의합니다.';
  }

  @override
  String get contacts_pathTrace => '경로 추적';

  @override
  String get contacts_ping => '핑';

  @override
  String get contacts_repeaterPathTrace => '리피터까지 경로 추적';

  @override
  String get contacts_repeaterPing => '리피터 핑';

  @override
  String get contacts_roomPathTrace => '방 서버로의 경로 추적';

  @override
  String get contacts_roomPing => '방 서버 핑';

  @override
  String get contacts_chatTraceRoute => '경로 추적 경로';

  @override
  String contacts_pathTraceTo(String name) {
    return '$name까지의 경로 추적';
  }

  @override
  String get contacts_clipboardEmpty => '클립보드가 비어 있습니다.';

  @override
  String get contacts_clipboardReadFailed =>
      '클립보드를 읽을 수 없습니다. 브라우저에서 클립보드 접근을 허용한 후 다시 시도하세요.';

  @override
  String get contacts_invalidAdvertFormat => '유효하지 않은 연락 정보';

  @override
  String get contacts_contactImported => '연락처를 가져왔습니다.';

  @override
  String get contacts_contactImportFailed => '연락처를 가져오지 못했습니다.';

  @override
  String get discoveredContacts_export => '발견된 연락처 내보내기';

  @override
  String get discoveredContacts_import => '발견된 연락처 가져오기';

  @override
  String discoveredContacts_exported(String path) {
    return '발견된 연락처를 $path(으)로 내보냈습니다.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return '발견된 연락처 내보내기에 실패했습니다: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '발견된 연락처 $count개를 가져왔습니다.';
  }

  @override
  String get discoveredContacts_importNoContacts => '가져오기 파일에서 연락처를 찾을 수 없습니다.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return '가져옴: $imported개, 건너뜀(이미 등록됨): $skipped개, 읽을 수 없는 항목: $invalid개.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      '이 파일은 발견된 연락처 내보내기 파일이 아닙니다.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return '가져오기 파일이 너무 큽니다(최대 ${maxMb}MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return '발견된 연락처 가져오기에 실패했습니다: $error';
  }

  @override
  String get contacts_zeroHopAdvert => '제로 홉 어드버트';

  @override
  String get contacts_floodAdvert => '플러딩 어드버트';

  @override
  String get contacts_copyAdvertToClipboard => '어드버트 텍스트를 클립보드에 복사';

  @override
  String get contacts_addContactFromClipboard => '클립보드에서 연락처 추가';

  @override
  String get contacts_scanQrCode => 'QR 코드 스캔';

  @override
  String get contacts_scanQrInstructions => '카메라를 MeshCore 연락처 QR 코드에 비추세요';

  @override
  String get contacts_qrFromGallery => '갤러리에서 QR 스캔';

  @override
  String get contacts_noQrCodeFound => '선택한 이미지에서 QR 코드를 찾을 수 없습니다.';

  @override
  String get contacts_qrGalleryFailed => '갤러리를 열 수 없습니다.';

  @override
  String get contacts_ShareContact => '연락처를 클립보드에 복사';

  @override
  String get contacts_ShareContactZeroHop => '어드버트를 통해 연락처 공유';

  @override
  String get contacts_zeroHopContactAdvertSent => '어드버트를 통해 연락처를 전송했습니다.';

  @override
  String get contacts_zeroHopContactAdvertFailed => '연락처 전송에 실패했습니다.';

  @override
  String get contacts_contactAdvertCopied => '어드버트 내용이 복사되었습니다.';

  @override
  String get contacts_contactAdvertCopyFailed => '어드버트를 클립보드에 복사하는 데 실패했습니다.';

  @override
  String get notification_activityTitle => '메쉬코어 활동';

  @override
  String get notification_lowBatteryTitle => '배터리 부족';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceName 배터리가 $percent%입니다';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지들',
      one: '메시지',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '채널 메시지',
      one: '채널 메시지',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 노드들',
      one: '새 노드',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return '새로운 $contactType 발견';
  }

  @override
  String get notification_receivedNewMessage => '새로운 메시지를 받았습니다';

  @override
  String get notification_sharedLocation => '위치를 공유했습니다';

  @override
  String notification_sharedLocationNamed(String label) {
    return '위치를 공유했습니다: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return '$emoji 반응을 남겼습니다';
  }

  @override
  String get notification_sentGif => 'GIF를 보냈습니다';

  @override
  String get notification_sentImage => '이미지를 보냈습니다';

  @override
  String get notification_actionReply => '답장';

  @override
  String get notification_actionMarkRead => '읽음으로 표시';

  @override
  String get notification_actionMuteChannel => '채널 음소거';

  @override
  String get notification_replyHint => '메시지';

  @override
  String get notification_you => '나';

  @override
  String get notification_replyFailedTitle => '답장 전송 안 됨';

  @override
  String get notification_replyNotConnected =>
      '라디오에 연결되어 있지 않습니다. MeshCore Open에서 다시 연결한 뒤 답장을 다시 보내세요.';

  @override
  String get notification_replyTooLong =>
      '답장이 너무 길어 알림으로 전송할 수 없습니다. 대신 MeshCore Open에서 보내세요.';

  @override
  String get notification_replyUnavailable => '이 대화는 연결된 라디오에 더 이상 없습니다.';

  @override
  String get notification_replySendFailed =>
      '답장이 전송되지 않았을 수 있습니다. MeshCore Open에서 확인한 뒤 다시 시도하세요.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open이 실행 중이 아닙니다. 앱을 연 뒤 답장을 다시 보내세요.';

  @override
  String get export_messagesTitle => '메시지';

  @override
  String get export_messagesDescription => '북마크한 메시지를 Markdown 파일로 저장합니다.';

  @override
  String get export_locationsTitle => '연락처 위치';

  @override
  String get export_locationsDescription => '위치가 알려진 연락처를 지도 앱용 GPX 파일로 저장합니다.';

  @override
  String get settings_exportBookmarks => '북마크';

  @override
  String get settings_exportBookmarksSuccess => '북마크를 내보냈습니다.';

  @override
  String get settings_exportBookmarksNoBookmarks => '내보낼 북마크가 없습니다.';

  @override
  String get settings_gpxExportRepeaters => '리피터 및 방';

  @override
  String get settings_gpxExportContacts => '사용자 / 컴패니언';

  @override
  String get settings_gpxExportAll => '모든 연락처';

  @override
  String get settings_gpxExportSuccess => 'GPX 파일이 성공적으로 내보내졌습니다.';

  @override
  String get settings_gpxExportNoContacts => '수출할 연락처가 없습니다.';

  @override
  String get settings_gpxExportError => '데이터 내보내기 과정에서 오류가 발생했습니다.';

  @override
  String get settings_gpxExportRepeatersRoom => '중계 장치 및 서버 위치';

  @override
  String get settings_gpxExportChat => '함께 방문할 장소';

  @override
  String get settings_gpxExportAllContacts => '모든 연락처 위치';

  @override
  String get settings_gpxExportShareText => 'meshcore-open에서 추출한 지도 데이터';

  @override
  String get settings_gpxExportShareSubject => 'meshcore-open GPX 지도 데이터 내보내기';

  @override
  String get snrIndicator_lastSeen => '마지막으로 목격';

  @override
  String get snrIndicator_unknownRepeater => '알 수 없는 리피터';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      '이 리피터는 아직 연락처에 없습니다. 라디오가 어드버트를 수신하면 이름, 위치, 옵션이 표시됩니다.';

  @override
  String get contactsSettings_title => '연락처 설정';

  @override
  String get contactsSettings_autoAddTitle => '연락처 자동 추가';

  @override
  String get contactsSettings_autoAddDescription =>
      '새로 수신된 이 유형의 노드를 라디오의 연락처에 추가합니다. 나머지는 나중에 \'연락처 찾기\'에서 추가할 수 있습니다.';

  @override
  String get contactsSettings_otherTitle => '연락처 목록 한도';

  @override
  String get contactsSettings_autoAddUsersTitle => '사용자';

  @override
  String get contactsSettings_autoAddRepeatersTitle => '리피터';

  @override
  String get contactsSettings_autoAddRoomServersTitle => '방 서버';

  @override
  String get contactsSettings_autoAddSensorsTitle => '센서';

  @override
  String get contactsSettings_overwriteOldestTitle => '가장 오래된 연락처 덮어쓰기';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      '라디오의 연락처 목록이 가득 차면 즐겨찾기가 아닌 가장 오래된 연락처를 교체합니다.';

  @override
  String get contactsSettings_hopLimit => '홉 수 제한';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1 (직접 연결만)',
      zero: '제한 없음',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      '라디오는 이 값보다 적은 홉의 연락처만 자동 추가합니다. \'연락처 찾기\'에는 모두 저장됩니다.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle => '발견된 연락처 제한';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return '앱은 \"연락처 찾기\" 목록을 $limit개 항목으로 제한합니다. 한도에 도달하면 오래된 연락처부터 삭제됩니다. 끄면 제한이 없습니다.';
  }

  @override
  String get discoveredContacts_Title => '연락처 찾기';

  @override
  String get discoveredContacts_noMatching => '일치하는 연락처가 없습니다.';

  @override
  String get discoveredContacts_searchHint => '발견된 연락처 검색';

  @override
  String get discoveredContacts_contactAdded => '연락처 추가';

  @override
  String get discoveredContacts_addContact => '연락처 추가';

  @override
  String get discoveredContacts_copyContact => '복사';

  @override
  String get discoveredContacts_deleteContact => '발견된 연락처 삭제';

  @override
  String get discoveredContacts_deleteContactAll => '발견된 모든 연락처 삭제';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      '정말로 모든 검색된 연락처를 삭제하시겠습니까?';

  @override
  String get discoveredContacts_scan => '근처 노드 스캔';

  @override
  String get discoveredContacts_scanTitle => '근처 노드';

  @override
  String get discoveredContacts_scanExplanation =>
      '직접 전파가 닿는 범위의 노드에게 응답을 요청합니다. 리피터와 센서가 응답합니다. 룸 서버와 컴패니언은 보통 응답하지 않습니다.';

  @override
  String get discoveredContacts_scanning => '스캔 중…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '노드 $count개 발견',
      one: '노드 1개 발견',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      '응답한 노드가 없습니다. 리피터는 응답 횟수를 제한하므로 1분 후에 다시 시도하세요.';

  @override
  String get discoveredContacts_scanAgain => '다시 스캔';

  @override
  String get discoveredContacts_scanFailed => '스캔 요청을 보내지 못했습니다.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return '신호 $snr dB · 상대방 수신 $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => '이미 연락처에 있음';

  @override
  String get discoveredContacts_scanNameLater => '다음 어드버트 후에 이름이 표시됩니다';

  @override
  String get chat_sendCooldown => '다시 보내기 전에 잠시 기다려 주시기 바랍니다.';

  @override
  String get appSettings_jumpToOldestUnread => '가장 오래된, 아직 읽지 않은 항목으로 이동';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      '읽지 않은 메시지가 있는 채팅을 열 때, 최신 메시지 대신 첫 번째 읽지 않은 메시지로 스크롤합니다.';

  @override
  String get appSettings_autoFetchRepeaterSettings => '리피터 설정 자동 가져오기';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      '리피터 설정을 열 때 모든 설정을 요청합니다. 각 설정은 LoRa를 통한 별도의 요청이므로 느리고 전송 시간(airtime)을 사용합니다. 꺼져 있으면 \'모두 새로고침\'을 누르거나 개별 섹션을 새로고침하세요.';

  @override
  String get appSettings_languageHu => '헝가리어';

  @override
  String get appSettings_languageJa => '일본어';

  @override
  String get appSettings_languageKo => '한국어';

  @override
  String get radioStats_tooltip => '라디오 및 메시 통계';

  @override
  String get radioStats_screenTitle => '라디오 통계';

  @override
  String get radioStats_sectionSignal => '신호';

  @override
  String get radioStats_sectionAirtime => '방송 시간';

  @override
  String get radioStats_firmwareTooOld =>
      '무선 통계 기능을 사용하려면 v1.11 또는 그 이상의 호환 펌웨어가 필요합니다.';

  @override
  String get radioStats_waiting => '데이터를 기다리는 중…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return '잡음 수준: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => '라디오 통계 가져오기…';

  @override
  String get radioStats_settingsTile => '라디오 통계';

  @override
  String get translation_title => '번역';

  @override
  String get imageMessages_enableTitle => '이미지 메시지 활성화';

  @override
  String get imageMessages_enableSubtitle =>
      '메시를 통해 이미지를 보냅니다. 이미지 모델을 한 번 다운로드해야 합니다.';

  @override
  String get imageMessages_modelSectionTitle => '이미지 모델';

  @override
  String get imageMessages_downloadModel => '다운로드';

  @override
  String get imageMessages_cancelDownload => '취소';

  @override
  String get imageMessages_removeModel => '모델 제거';

  @override
  String get imageMessages_modelReady => '준비 완료';

  @override
  String get imageMessages_modelNotPublished =>
      '아직 게시되지 않았습니다 — 이 빌드에서는 다운로드할 수 없습니다.';

  @override
  String get imageMessages_downloadFailed => '이미지 모델을 다운로드할 수 없었습니다.';

  @override
  String get imageMessages_autoProcessTitle => '이미지 자동 처리';

  @override
  String get imageMessages_autoProcessSubtitle =>
      '이미지가 도착하는 즉시 복원합니다. 매번 1초 동안 약 2GB의 메모리를 사용합니다. 끄면 탭해서 복원합니다.';

  @override
  String get translation_enableTitle => '번역 기능 활성화';

  @override
  String get translation_enableSubtitle => '입력 메시지를 번역하고, 미리 번역 기능을 제공합니다.';

  @override
  String get translation_composerTitle => '보내기 전에 번역';

  @override
  String get translation_composerSubtitle => '컴포저 번역 아이콘의 기본 상태를 제어합니다.';

  @override
  String get translation_autoIncomingTitle => '메시지 자동 번역';

  @override
  String get translation_autoIncomingSubtitle =>
      '알림과 채팅 또는 채널의 메시지를 자동으로 번역합니다.';

  @override
  String get translation_translateMessage => '메시지 번역';

  @override
  String get translation_targetLanguage => '목표 언어';

  @override
  String get translation_useAppLanguage => '앱 언어 사용';

  @override
  String get translation_downloadedModelLabel => '다운로드한 모델';

  @override
  String get translation_presetModelLabel => '사전에 설정된 Hugging Face 모델';

  @override
  String get translation_manualUrlLabel => '수동 모델 URL';

  @override
  String get translation_downloadModel => '모델 다운로드';

  @override
  String get translation_downloading => '다운로드 중...';

  @override
  String get translation_working => '업무 중...';

  @override
  String get translation_stop => '멈춰';

  @override
  String get translation_mergingChunks => '다운로드한 파일 조각들을 최종 파일로 병합 중...';

  @override
  String get translation_downloadedModels => '다운로드한 모델';

  @override
  String get translation_deleteModel => '모델 삭제';

  @override
  String get translation_modelDownloaded => '번역 모델이 다운로드되었습니다.';

  @override
  String get translation_downloadStopped => '다운로드 중단됨.';

  @override
  String translation_downloadFailed(String error) {
    return '다운로드 실패: $error';
  }

  @override
  String get translation_enterUrlFirst => '먼저 모델 URL을 입력하세요.';

  @override
  String get scanner_linuxPairingShowPin => 'PIN 보기';

  @override
  String get scanner_linuxPairingHidePin => 'PIN 숨기기';

  @override
  String get scanner_linuxPairingPinTitle => '블루투스 페어링 PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return '$deviceName의 PIN을 입력하세요 (해당하는 경우에만 입력).';
  }

  @override
  String get translation_messageTranslation => '메시지 번역';

  @override
  String get translation_translateBeforeSending => '보내기 전에 번역';

  @override
  String get translation_composerEnabledHint => '메시지는 전송하기 전에 번역될 것입니다.';

  @override
  String get translation_composerDisabledHint => '원래 작성된 언어로 메시지를 보내세요.';

  @override
  String translation_translateTo(String language) {
    return '$language 번역';
  }

  @override
  String get translation_translationOptions => '번역 옵션';

  @override
  String get translation_systemLanguage => '시스템 언어';

  @override
  String get background_serviceTitle => 'MeshCore 실행 중';

  @override
  String get background_serviceText => '라디오 연결 유지 중';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name 삭제됨';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return '삭제 실패: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return '채널 업데이트 실패: $error';
  }

  @override
  String get contact_typeChat => '채팅';

  @override
  String get contact_typeRepeater => '리피터';

  @override
  String get contact_typeRoom => '룸';

  @override
  String get contact_typeSensor => '센서';

  @override
  String get contact_typeUnknown => '알 수 없음';

  @override
  String get map_zoomIn => '확대';

  @override
  String get map_zoomOut => '축소';

  @override
  String get map_centerMap => '지도 중앙 맞추기';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS로 확인됨';

  @override
  String get pathTrace_legendInferred => '추정된 위치';

  @override
  String get pathMap_viewSingle => '단일';

  @override
  String get pathMap_viewCombined => '결합';

  @override
  String get pathMap_play => '재생';

  @override
  String get pathMap_pause => '일시 정지';

  @override
  String get pathMap_replay => '다시 재생';

  @override
  String get pathMap_stepBack => '이전 홉';

  @override
  String get pathMap_stepForward => '다음 홉';

  @override
  String get pathMap_animationOn => '패킷 애니메이션 표시';

  @override
  String get pathMap_animationOff => '패킷 애니메이션 숨기기';

  @override
  String pathMap_hopOf(int current, int total) {
    return '$current/$total 홉';
  }

  @override
  String pathMap_observedPaths(int count) {
    return '관찰된 경로: $count';
  }

  @override
  String get pathMap_primary => '주 경로';

  @override
  String pathMap_alternate(int index) {
    return '대체 $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 홉',
      one: '1 홉',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => '공유 구간';

  @override
  String get pathMap_legendEstimated => '추정 구간';

  @override
  String pathMap_sharedNodeCount(int count) {
    return '$count개의 경로에서 사용됨';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 홉은 위치가 없어 표시된 경로가 일부입니다',
      one: '1 홉은 위치가 없어 표시된 경로가 일부입니다',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => '모두 보기';

  @override
  String get pathMap_hidePath => '경로 숨기기';

  @override
  String get pathMap_showPath => '경로 표시';

  @override
  String get pathMap_collapsePanel => '패널 접기';

  @override
  String get pathMap_expandPanel => '패널 펼치기';

  @override
  String get pathMap_expandHopList => '중계 목록 펼치기';

  @override
  String get pathMap_showMap => '지도 보기';

  @override
  String get pathMap_noLocation => '위치 없음';

  @override
  String get pathMap_followPacket => '패킷 고정';

  @override
  String get pathMap_unfollowPacket => '패킷 고정 해제';

  @override
  String get imageSend_title => '이미지 보내기';

  @override
  String get imageSend_cropNote => '512 × 512로 크기 조정 · 가로세로 비율 유지 안 됨';

  @override
  String imageSend_lossyNote(int bytes) {
    return '약 $bytes바이트로 압축됩니다. 수신 측 모델이 복원하므로 세부 내용이 달라집니다.';
  }

  @override
  String get imageSend_viewOriginal => '원본';

  @override
  String get imageSend_viewReconstruction => '수신자가 보는 화면';

  @override
  String get imageSend_reconstructionUnavailable =>
      '이 장치에서는 복원 결과를 미리 볼 수 없습니다.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회 재전송',
      one: '1회 재전송',
      zero: '수신한 리피터 없음',
    );
    return '패킷 $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회 재전송',
      one: '1회 재전송',
      zero: '수신한 리피터 없음',
    );
    return '복구 패킷: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => '미리보기 준비 중…';

  @override
  String get imageSend_tryAnother => '다른 버전 시도';

  @override
  String get imageSend_versionsHint =>
      '각 버전은 조금씩 다르게 복원됩니다. 사진과 가장 비슷한 것을 선택하세요.';

  @override
  String imageSend_versionLabel(int number) {
    return '버전 $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '패킷 $count개',
      one: '패킷 1개',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      '이미지 모델이 아직 다운로드되지 않았습니다. 설정에서 다운로드하면 이미지를 보낼 수 있습니다.';

  @override
  String get imageSend_originalSize => '원본';

  @override
  String get imageSend_onAirSize => '전송 크기';

  @override
  String get imageSend_quality => '품질';

  @override
  String get imageSend_qualityStandard => '표준';

  @override
  String get imageSend_qualityHigh => '높음';

  @override
  String get imageSend_packetsLabel => '패킷';

  @override
  String get imageSend_airtimeLabel => '에어타임';

  @override
  String get imageSend_sizeLabel => '페이로드';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '패킷',
      one: '패킷',
    );
    return '$count $_temp0';
  }

  @override
  String imageSend_range(String min, String max) {
    return '$min~$max';
  }

  @override
  String get imageSend_unknownValue => '—';

  @override
  String get imageSend_radioUnknownTitle => '라디오 설정 정보 없음';

  @override
  String get imageSend_radioUnknownBody => '에어타임을 계산할 수 있도록 기기를 연결하세요.';

  @override
  String get imageSend_longSendTitle => '긴 전송';

  @override
  String imageSend_longSendBody(String duration) {
    return '약 $duration 동안 채널을 점유합니다.';
  }

  @override
  String get imageSend_floodNote =>
      '플러딩 라우팅: 범위 내의 모든 리피터가 각 패킷을 재전송하므로, 채널이 이보다 더 오래 점유 상태를 유지합니다.';

  @override
  String get imageSend_parityTitle => '복구 패킷 추가';

  @override
  String get imageSend_paritySubtitle =>
      '패킷을 하나 더 보냅니다. 그룹 메시지는 수신 확인이 없으므로, 패킷 하나가 손실되어도 받는 쪽에서 이미지를 복원할 수 있습니다.';

  @override
  String get imageSend_send => '보내기';

  @override
  String get imageSend_cancel => '취소';

  @override
  String get imageSend_encodeFailed => '이 이미지는 인코딩할 수 없습니다.';

  @override
  String get imageSend_codecDownloading => '이미지 모델이 아직 다운로드 중입니다.';

  @override
  String get imageSend_codecUnavailable => '이 기기에서는 이미지 전송이 불가능합니다.';

  @override
  String get imageSend_codecDisabled => '설정에서 이미지 메시지가 꺼져 있습니다.';

  @override
  String get imageSend_deviceUnsupported =>
      '이 라디오는 이미지 패킷을 전송할 수 없습니다. 컴패니언 펌웨어 13 이상을 실행하는 장치를 연결해 주세요.';

  @override
  String get imageSend_directMessagesUnsupported =>
      '이미지는 그룹 데이터로 전송되므로, 직접 메시지가 아닌 채널로만 보낼 수 있습니다.';

  @override
  String get imageSend_tooLarge => '그 이미지는 메시 형식이 허용하는 것보다 더 많은 패킷으로 인코딩되었습니다.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '패킷',
      one: '패킷',
    );
    return '이미지가 $count $_temp0로 전송되었습니다.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return '이미지를 보낼 수 없습니다: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return '이미지 보내는 중 — 패킷 $sent/$total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return '노드 $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$total개 패킷 중 $received개';
  }

  @override
  String get receivedImage_queued => '디코딩 대기 중';

  @override
  String get receivedImage_tapToDecode => '탭하여 디코딩';

  @override
  String get receivedImage_decoding => '복원 중… 약 1초';

  @override
  String receivedImage_incomplete(int received, int total) {
    return '이미지 불완전 — $total개 중 $received개 패킷 수신됨';
  }

  @override
  String get receivedImage_corrupt => '이미지를 복원할 수 없습니다';

  @override
  String get receivedImage_decoderMissing => '이미지 수신됨 — 이미지 디코딩이 꺼져 있습니다';

  @override
  String get receivedImage_evicted => '이미지가 더 이상 저장되어 있지 않습니다';

  @override
  String get receivedImage_retry => '다시 시도';

  @override
  String get receivedImage_decodeAgain => '다시 디코딩';

  @override
  String get receivedImage_openSettings => '설정하기';

  @override
  String get receivedImage_tapToProcess => '탭하여 처리';

  @override
  String get receivedImage_save => '이미지 저장';

  @override
  String receivedImage_shareCaption(int bytes) {
    return '$bytes바이트에서 AI로 복원함. 세부 디테일은 전송된 것이 아니라 생성된 것입니다.';
  }

  @override
  String get receivedImage_syntheticBadge => 'AI 복원';

  @override
  String get receivedImage_packetInfo => '패킷 정보';

  @override
  String get receivedImage_parityRecovered => '복구 패킷으로 패킷 1개를 복원했습니다.';

  @override
  String receivedImage_decodeTime(int ms) {
    return '$ms밀리초 만에 복원됨';
  }

  @override
  String get receivedImage_saveFailed => '이미지를 저장할 수 없습니다';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '패킷',
      one: '패킷',
    );
    return '$bytes 바이트 · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds 초';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String chat_longMessageRetryNote(int count) {
    return '158바이트 초과 시: 최대 $count회 전송됩니다';
  }

  @override
  String get reviewMode_dialogTitle => '검토 모드로 들어갈까요?';

  @override
  String get reviewMode_dialogBody =>
      '검토 모드는 샘플 연락처, 채널, 메시지가 있는 시뮬레이션 기기에 연결합니다. 실제 기기는 필요하지 않습니다.';

  @override
  String get reviewMode_confirm => '들어가기';

  @override
  String get reviewMode_cancel => '취소';

  @override
  String get reviewMode_banner => '검토 모드 — 시뮬레이션 데이터';

  @override
  String get reviewMode_sendTest => '테스트 메시지 보내기';

  @override
  String get reviewMode_testSent => '잠시 후 테스트 메시지가 도착합니다.';

  @override
  String get reviewMode_exit => '나가기';

  @override
  String reviewMode_connectFailed(String error) {
    return '검토 모드를 시작할 수 없습니다: $error';
  }

  @override
  String get channels_waitForSync =>
      '채널을 무전기에서 아직 불러오는 중입니다. 동기화가 끝난 후 다시 시도하세요.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return '이름이 너무 깁니다 (최대 $maxBytes바이트).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: 값을 입력하세요';
  }

  @override
  String get repeater_floodMaxAdvert => '광고 플러드 최대 홉 수';

  @override
  String get repeater_floodMaxAdvertHelper =>
      '플러드되는 광고(advert)가 거칠 수 있는 최대 홉 수 (0-64, 기본값 8)';

  @override
  String get repeater_floodMaxUnscoped => '범위 미지정 플러드 최대 홉 수';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      '지역 범위가 없는 플러드의 최대 홉 수 (0-64, 기본값 64). 3과 같은 낮은 값을 지정하면 범위 미지정 트래픽을 로컬에 머물게 합니다.';

  @override
  String get repeater_floodMaxUnscopedUnset => '플러드 최대와 동일';

  @override
  String get repeater_rxDelay => '수신 지연';

  @override
  String get repeater_rxDelayHelper =>
      '약한 신호로 수신한 플러드 패킷을 전달하기 전에 잠시 보류하여, 강한 신호 경로가 먼저 전달되고 중복 전송이 줄어듭니다 (0-20, 0이면 꺼짐).';

  @override
  String get repeater_cad => '채널 활동 감지';

  @override
  String get repeater_cadHelper =>
      '전송 전에 활동을 확인하고 채널이 사용 중이면 대기합니다. 간섭 허용치와 함께 동작합니다.';

  @override
  String get repeater_adcMultiplier => '배터리 전압 보정';

  @override
  String get repeater_adcMultiplierHelper =>
      '배터리 전압 측정값에 곱하는 배수 (0-10). 0이면 보드의 기본값을 사용합니다.';

  @override
  String get repeater_boardSupportNote =>
      '모든 보드가 이 기능을 지원하는 것은 아닙니다. 지원하지 않는 보드는 변경을 거부합니다.';

  @override
  String get repeater_extraSf => '추가 확산 계수';

  @override
  String get repeater_extraSfHelper =>
      '동시에 수신 대기할 확산 계수를 최대 3개까지 쉼표로 구분하여 추가합니다 (예: 9,10). 비워 두면 꺼집니다.';

  @override
  String get repeater_lr2021Only =>
      'LR2021 무전기를 탑재한 리피터 전용입니다. 다른 리피터에는 이 설정이 없으며 변경을 거부합니다.';

  @override
  String get losMapDetailTooltip => '지도 상세';

  @override
  String get losUnitsTooltip => '단위';

  @override
  String get losDistance => '거리';

  @override
  String get losClearance => '여유 공간';

  @override
  String get losBlockedBy => '가로막는 대상';

  @override
  String get losObstruction => '장애물';

  @override
  String losDistanceFromA(String distance) {
    return 'A에서 $distance';
  }

  @override
  String get losWorstBadge => '최악';

  @override
  String losBlockedAmount(String amount) {
    return '$amount 차단됨';
  }

  @override
  String get losFromA => 'A 기준';

  @override
  String get losFromB => 'B 기준';

  @override
  String get losElevation => '고도';

  @override
  String get losCenterOnMap => '지도 중앙으로';

  @override
  String get losStatusClear => '양호';

  @override
  String get losStatusMarginal => '경계';

  @override
  String get losStatusBlocked => '차단됨';

  @override
  String get losStatusCheckingShort => '확인 중';

  @override
  String get losStatusNoResult => '결과 없음';

  @override
  String get losSelectedPill => '선택됨';

  @override
  String get gif_tapToLoad => '탭하여 GIF 불러오기';

  @override
  String get gif_loadFailedRetry => 'GIF를 불러올 수 없습니다\n탭하여 다시 시도';

  @override
  String get qr_cameraPermissionDenied =>
      '카메라 권한이 거부되었습니다.\n설정에서 카메라 접근을 허용해 주세요.';

  @override
  String get qr_cameraUnsupported => '이 기기는 카메라를 지원하지 않습니다.';

  @override
  String get qr_cameraUnavailableTitle => '카메라를 사용할 수 없음';

  @override
  String get qr_cameraUnavailableDesktop =>
      'Windows와 Linux에서는 앱이 카메라를 사용할 수 없습니다. 대신 이미지에서 QR 코드를 스캔하세요.';

  @override
  String qr_cameraStartFailed(String details) {
    return '카메라를 시작하지 못했습니다.\n$details';
  }

  @override
  String get qr_flash => '플래시';

  @override
  String get qr_switchCamera => '카메라 전환';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return '이미지 모델을 다운로드하지 못했습니다: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => '숨기기: 지도를 벗어날 때까지 숨겨집니다.';

  @override
  String get map_markerRemoveHint => '삭제: 필터 메뉴에서 복원하기 전까지 숨겨진 상태로 유지됩니다.';

  @override
  String get map_markerRemoved => '마커를 삭제했습니다';

  @override
  String get map_restoreRemovedMarkers => '삭제한 마커 복원';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count개 삭제됨';
  }

  @override
  String map_markersRestored(int count) {
    return '마커 $count개를 복원했습니다';
  }

  @override
  String get map_setLocationConfirmTitle => '내 위치로 설정할까요?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return '노드가 다음 위치를 어드버트합니다:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => '위치 설정';

  @override
  String get map_locationSetSuccess => '노드 위치를 업데이트했습니다';

  @override
  String get map_locationSetFailed => '장치가 새 위치를 확인하지 않았습니다. 다시 시도하세요.';

  @override
  String map_poiClusterTitle(int count) {
    return '여기에 마커 $count개';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '공유 마커 $count개. 탭하여 목록을 확인하세요.';
  }

  @override
  String map_youWithMarkers(int count) {
    return '나와 마커 $count개';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return '공유 마커: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => '위치 업데이트';

  @override
  String get map_locationUpdated => '위치가 업데이트되었습니다';

  @override
  String map_locationNotShared(String name) {
    return '$name이(가) 위치 없이 응답했습니다';
  }

  @override
  String map_locationRequestFailed(String name) {
    return '$name의 응답이 없습니다';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return '줌 $zoom';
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
    return '다운로드가 취소되었습니다. 타일 $count개를 캐시했습니다.';
  }

  @override
  String get mapCache_tooManyTilesTitle => '영역이 너무 큽니다';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return '이 영역에는 타일 $count개가 필요하며 제한인 $max개를 초과합니다. 더 작은 영역을 선택하거나 최대 줌을 낮추세요.';
  }

  @override
  String get chat_clearChatConfirm => '이 대화의 모든 메시지를 이 기기에서 삭제합니다. 되돌릴 수 없습니다.';

  @override
  String get channels_clearChatConfirm =>
      '받은 이미지를 포함해 이 채널의 모든 메시지를 이 기기에서 삭제합니다. 되돌릴 수 없습니다.';

  @override
  String get channels_timeNow => '지금';

  @override
  String channels_timeMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String channels_timeHours(int hours) {
    return '$hours시간';
  }

  @override
  String channels_timeDays(int days) {
    return '$days일';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => '알 수 없음';

  @override
  String get pathMap_noSelfGpsFix => '로컬 노드에 GPS 위치가 없습니다';

  @override
  String pathTrace_sendFailed(String error) {
    return '경로 추적을 보낼 수 없습니다: $error';
  }

  @override
  String get losErrorNoInternet => '고도 데이터에는 인터넷 연결이 필요합니다';

  @override
  String get losResultStale => '오래된 결과: 안테나 높이가 변경되었습니다';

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
  String get telemetry_loading => '텔레메트리 불러오는 중…';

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
  String get settings_notConnectedError => '무전기에 연결되어 있지 않습니다. 연결한 후 다시 시도하세요.';

  @override
  String get settings_requiresConnection => '사용하려면 무전기에 연결하세요';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return '잘못된 TX 출력입니다($min~$max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => '연락처 설정을 저장했습니다';

  @override
  String get settings_locationClearHelper => '위치를 삭제하려면 두 입력란을 모두 비워 두세요.';

  @override
  String get settings_locationCleared => '위치를 삭제했습니다';

  @override
  String get settings_regionFetchDiscovering => '주변 리피터를 찾는 중…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return '리피터 $current/$total에 요청하는 중…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      '알려진 리피터가 아직 없습니다. 리피터를 연락처로 추가하거나 어드버트를 기다린 후 다시 시도하세요.';

  @override
  String get settings_regionFetchNoneResponded =>
      '응답한 주변 리피터가 없습니다. 리피터에 더 가까이 이동한 후 다시 시도하세요.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => '라우팅';

  @override
  String get appSettings_resetRoutingToDefault => '라우팅 설정을 기본값으로 재설정';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      '이 섹션의 라우팅 설정을 기본값으로 되돌립니다';

  @override
  String get appSettings_routingResetToDefault => '라우팅 설정이 기본값으로 재설정되었습니다';

  @override
  String get appSettings_imageMessagesSection => '이미지 메시지';

  @override
  String get appSettings_showApiKey => 'API 키 표시';

  @override
  String get appSettings_hideApiKey => 'API 키 숨기기';

  @override
  String get translation_defaultModelName => '모델';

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
  String get repeater_radioDisconnected => '무전기 연결 끊김';

  @override
  String get repeater_radioDisconnectedHint =>
      '명령을 보내거나 새로고침 또는 변경 사항을 저장하려면 무전기에 다시 연결하세요.';

  @override
  String get repeater_cliSend => '명령 보내기';

  @override
  String get repeater_cliCopyTranscript => '기록 복사';

  @override
  String get repeater_cliShareTranscript => '기록 공유';

  @override
  String get repeater_cliTranscriptCopied => '기록을 복사했습니다';

  @override
  String get repeater_cliClearHistoryConfirm => '명령 기록을 지울까요? 되돌릴 수 없습니다.';

  @override
  String get repeater_cliSearchCommands => '명령 검색';

  @override
  String get repeater_cliNoMatchingCommands => '일치하는 명령이 없습니다';

  @override
  String get debugLog_clearConfirm => '모든 로그 항목을 지울까요? 되돌릴 수 없습니다.';

  @override
  String get repeater_unsavedChangesTitle => '저장하지 않은 변경 사항';

  @override
  String get repeater_unsavedChangesMessage => '리피터에 저장되지 않은 변경 사항이 있습니다.';

  @override
  String get repeater_discardChanges => '버리기';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: 명령을 보냈습니다. 리피터는 이 명령에 응답하지 않습니다.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value은(는) 올바르지 않습니다';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return '개인 키는 정확히 16진수 $length자여야 합니다';
  }

  @override
  String get contacts_advertFailed => '어드버트를 보낼 수 없습니다';

  @override
  String get contacts_manageGroups => '그룹 관리';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return '키 접두사 $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => '연결 대상';

  @override
  String get usbChooseSerialPort => '시리얼 포트 선택';

  @override
  String neighbors_durationSeconds(String seconds) {
    return '$seconds초';
  }

  @override
  String neighbors_durationMinutes(int minutes, String seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '$days일 $hours시간';
  }

  @override
  String get networkMap_settingsSection => '네트워크 지도';

  @override
  String get networkMap_uploadTitle => '내 라디오가 수신한 정보 공유';

  @override
  String get networkMap_uploadExplanation =>
      '이 기능을 켜고 라디오가 연결되어 있으면, 앱이 라디오가 수신한 패킷의 요약 정보를 MeshCore Open 네트워크 지도로 보내 어떤 리피터가 있고 서로 어떻게 연결되는지 모두가 볼 수 있게 합니다. 각 패킷의 종류, 경로, 홉 수, 신호 세기, 크기와 함께 리피터 자체 어드버트에 담긴 이름과 대략적인 위치를 보냅니다. 메시지 내용, 누가 누구와 대화하는지, 채널 이름, 연락처, 정확한 위치는 절대 보내지 않습니다. 위치는 약 2km 단위로 반올림되며, 앱 ID는 매일 새로운 무작위 값으로 바뀝니다.';

  @override
  String get networkMap_whatWeCollect => '수집하는 정보';

  @override
  String get networkMap_promptTitle => '네트워크 지도 만들기에 참여하시겠어요?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open은 라디오가 수신한 정보를 map.meshcoreopen.org의 공개 네트워크 지도와 공유하여, 어떤 리피터가 있고 서로 어떻게 연결되는지 모두가 볼 수 있게 할 수 있습니다.\n\n메시지 내용, 누가 누구와 대화하는지, 채널 이름, 연락처, 정확한 위치는 절대 보내지 않습니다. 위치는 약 2km 단위로 반올림됩니다.';

  @override
  String get networkMap_promptSettingsHint =>
      '설정 → 앱 설정 → 네트워크 지도에서 언제든지 변경할 수 있습니다.';

  @override
  String get networkMap_promptAccept => '공유';

  @override
  String get networkMap_promptDecline => '괜찮아요';

  @override
  String get networkMap_statusOff => '꺼짐. 아무것도 전송되지 않습니다.';

  @override
  String get networkMap_statusWaiting => '켜짐. 라디오 연결을 기다리는 중입니다.';

  @override
  String get networkMap_statusNothingSent => '켜짐. 아직 전송한 내용이 없습니다.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return '마지막 전송 $time. 오늘 패킷 $count개.';
  }

  @override
  String get networkMap_sourceLocal => '로컬';

  @override
  String get networkMap_sourceOnline => '온라인';

  @override
  String get networkMap_sourceBoth => '모두';

  @override
  String get networkMap_sourceLocalHint => '내 라디오가 수신한 노드';

  @override
  String get networkMap_sourceOnlineHint => '온라인 네트워크 지도의 리피터';

  @override
  String get networkMap_sourceBothHint => '내 라디오의 노드와 온라인 네트워크 지도';

  @override
  String get networkMap_zoomInHint => '온라인 네트워크 지도를 보려면 확대하세요';

  @override
  String get networkMap_loadFailed => '온라인 네트워크 지도를 불러오지 못했습니다';

  @override
  String get networkMap_inYourContacts => '내 연락처에 있음';

  @override
  String get networkMap_status => '상태';

  @override
  String get networkMap_statusActive => '최근 1시간 이내 활동';

  @override
  String get networkMap_statusRecent => '최근 하루 이내 수신';

  @override
  String get networkMap_statusStale => '최근 수신 없음';

  @override
  String get networkMap_confirmed => '확인됨';

  @override
  String get networkMap_singleSource => '단일 출처, 아직 확인되지 않음';

  @override
  String get networkMap_reports => '보고';

  @override
  String get networkMap_locationEstimated => '대략적인 위치, 수신한 노드를 기준으로 추정';

  @override
  String get networkMap_locationAdvertised => '대략적인 위치, 자체 어드버트 기준';

  @override
  String get networkMap_heardByRadio => '내 라디오가 수신함';

  @override
  String get networkMap_inYourArea => '내 주변 지역';

  @override
  String get networkMap_farAway => '멀리 떨어져 있어 관리할 수 없습니다.';

  @override
  String get networkMap_addToContacts => '연락처에 추가';

  @override
  String get networkMap_manage => '관리';

  @override
  String get networkMap_addedToContacts => '연락처에 추가됨';

  @override
  String get networkMap_addFailed => '연락처에 추가하지 못했습니다';

  @override
  String get networkMap_unnamed => '이름 없는 리피터';

  @override
  String get holidayGreeting_halloween =>
      '해피 할로윈|즐거운 할로윈|행복한 할로윈|할로윈 축하해|할로윈 잘 보내세요|트릭 오어 트릿|해피 할로윈데이';

  @override
  String get holidayGreeting_thanksgiving =>
      '해피 땡스기빙|즐거운 추수감사절|행복한 추수감사절|추수감사절 잘 보내세요|추수감사절 축하해요|해피 땡스기빙데이';

  @override
  String get holidayGreeting_christmas =>
      '메리 크리스마스|즐거운 성탄절|즐거운 크리스마스|행복한 성탄절|성탄 축하드립니다|메리 크리스마스 되세요|해피 크리스마스|메리 크리스마스 이브';

  @override
  String get holidayGreeting_newYear =>
      '새해 복 많이 받으세요|새해 복 많이 받아|새해 복 많이 받으십시오|새해 복 많이 받아요|해피 뉴 이어|해피 뉴이어|즐거운 새해|행복한 새해';

  @override
  String get chat_loadOlderMessages => '이전 메시지 불러오기';

  @override
  String get messageFilter_title => '메시지 필터';

  @override
  String get messageFilter_settingsSubtitle => '스팸과 반복된 메시지를 숨김';

  @override
  String get messageFilter_enabled => '메시지 필터링';

  @override
  String get messageFilter_filteringSection => '필터링';

  @override
  String get messageFilter_enabledSubtitle => '채널 메뉴에서 끄지 않는 한 모든 채널에 적용됩니다';

  @override
  String get messageFilter_info =>
      '채널의 스팸과 반복된 메시지를 숨깁니다. 앱 안에서만 동작하며 컴패니언 라디오에는 영향을 주지 않습니다.';

  @override
  String get messageFilter_displayTitle => '필터링된 메시지';

  @override
  String get messageFilter_displayHide => '완전히 숨기기';

  @override
  String get messageFilter_displayHideSubtitle => '필터링된 메시지를 안내 표시 없이 숨깁니다';

  @override
  String get messageFilter_rulesSection => '내 규칙';

  @override
  String messageFilter_rulesCount(int count) {
    return '규칙 ($count)';
  }

  @override
  String get messageFilter_rulesTitle => '규칙';

  @override
  String get messageFilter_rulesHint => '단어, 문구 또는 발신자 이름으로 메시지를 숨깁니다';

  @override
  String get messageFilter_rulesEmptyTitle => '아직 규칙이 없습니다';

  @override
  String get messageFilter_rulesEmpty =>
      '단어, 문구 또는 발신자 이름을 추가하면 일치하는 메시지를 숨깁니다';

  @override
  String get messageFilter_addRule => '규칙 추가';

  @override
  String get messageFilter_editRule => '규칙 수정';

  @override
  String get messageFilter_rulePattern => '단어, 문구 또는 이름';

  @override
  String get messageFilter_rulePatternHint => '예: meshos';

  @override
  String get messageFilter_ruleWhere => '확인할 위치';

  @override
  String get messageFilter_ruleFieldText => '메시지 내용';

  @override
  String get messageFilter_ruleFieldSender => '발신자 이름';

  @override
  String get messageFilter_ruleFieldBoth => '둘 다';

  @override
  String get messageFilter_ruleMatch => '일치 방식';

  @override
  String get messageFilter_ruleMatchContains => '포함';

  @override
  String get messageFilter_ruleMatchWholeWord => '단어 전체';

  @override
  String get messageFilter_ruleMatchExact => '정확히 일치';

  @override
  String get messageFilter_ruleDeleted => '규칙을 삭제했습니다';

  @override
  String get messageFilter_ruleSaved => '규칙을 저장했습니다';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '규칙 $count개를 삭제했습니다',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => '규칙을 삭제하시겠습니까?';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 필터에서 규칙 $count개를 삭제하시겠습니까?',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '규칙 $count개를 켰습니다',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '규칙 $count개를 껐습니다',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => '규칙 검색';

  @override
  String get messageFilter_rulesNoResults => '일치하는 규칙이 없습니다';

  @override
  String get messageFilter_selectRules => '규칙 선택';

  @override
  String get messageFilter_turnOn => '켜기';

  @override
  String get messageFilter_turnOff => '끄기';

  @override
  String get messageFilter_automaticSection => '자동';

  @override
  String get messageFilter_duplicates => '반복된 메시지';

  @override
  String get messageFilter_duplicatesSubtitle =>
      '한 사람이 다시 보내거나 3명 이상이 보낸 같은 메시지';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return '반복으로 간주할 전송 횟수: $count';
  }

  @override
  String get messageFilter_repeatSendsHint => '한 사람, 각 전송이 이전 전송 후 10분 이내';

  @override
  String get messageFilter_repeatedCharacters => '반복된 문자';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      '같은 문자가 길게 반복되는 경우, 예: \"aaaaaaaaaaaaaaaaaaaa\"';

  @override
  String get messageFilter_futureTimestamps => '미래 시각 메시지';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      '5분 넘게 앞선 시각으로 보낸 메시지입니다. 라디오 시계가 틀린 사람도 숨겨집니다.';

  @override
  String get messageFilter_learning => '스팸 신고에서 학습';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return '스팸 $spam개, 스팸 아님 $notSpam개 표시됨';
  }

  @override
  String get messageFilter_resetLearning => '학습 초기화';

  @override
  String get messageFilter_resetLearningSubtitle =>
      '스팸으로 표시한 메시지와 최근 메시지에서 학습한 내용을 모두 지웁니다';

  @override
  String get messageFilter_resetLearningNothing => '아직 학습한 내용이 없습니다';

  @override
  String get messageFilter_resetLearningConfirm =>
      '필터가 학습한 내용을 모두 지우시겠습니까? 내 규칙은 그대로 유지됩니다.';

  @override
  String messageFilter_filteredMessages(int count) {
    return '필터링된 메시지 ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      '모든 채널에서 최근 필터링된 메시지 목록 (최대 200개)';

  @override
  String get messageFilter_filteredMessagesEmpty => '필터링된 메시지가 없습니다';

  @override
  String get messageFilter_ghostSingle => '숨겨진 메시지 · 눌러서 보기';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '숨겨진 메시지 $count개 · 눌러서 보기',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded => '숨겨진 메시지 표시 중 · 눌러서 숨기기';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '숨겨진 메시지 $count개 표시 중 · 눌러서 숨기기',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return '필터링됨: \"$pattern\"와(과) 일치';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return '필터링됨: 발신자 \"$pattern\"';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters => '필터링됨: 반복된 문자';

  @override
  String get messageFilter_reasonDuplicate => '필터링됨: 반복된 메시지';

  @override
  String get messageFilter_reasonCrossSenderDuplicate => '필터링됨: 여러 발신자의 같은 메시지';

  @override
  String get messageFilter_reasonFutureTimestamp => '필터링됨: 미래 시각으로 보냄';

  @override
  String get messageFilter_reasonLearned => '필터링됨: 스팸으로 표시한 메시지와 비슷함';

  @override
  String get messageFilter_reasonManual => '필터링됨: 스팸으로 표시함';

  @override
  String get messageFilter_notSpam => '스팸 아님';

  @override
  String get messageFilter_hideAgain => '숨기기';

  @override
  String get messageFilter_markSpam => '스팸으로 표시';

  @override
  String get messageFilter_markedSpam => '스팸으로 표시했습니다';

  @override
  String get messageFilter_markedNotSpam => '스팸 아님으로 표시했습니다';

  @override
  String get messageFilter_filterSender => '이 발신자 필터링';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return '\"$name\"의 모든 메시지를 숨길까요?';
  }

  @override
  String get messageFilter_filterLikeThis => '이와 비슷한 메시지 필터링…';

  @override
  String get messageFilter_channelToggle => '이 채널에서 메시지 필터링';

  @override
  String get messageFilter_ghostIconTooltip => '메시지 필터로 숨겨짐';

  @override
  String appBar_offlineSubtitle(String name) {
    return '오프라인 · $name';
  }

  @override
  String get appBar_offline => '오프라인';

  @override
  String get appBar_reconnecting => '다시 연결 중…';

  @override
  String get connectSheet_title => '무전기 연결';

  @override
  String connectSheet_reconnect(String name) {
    return '$name에 다시 연결';
  }

  @override
  String get connectSheet_chooseRadio => '무전기 선택';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB 또는 TCP';

  @override
  String get connectSheet_stopReconnecting => '재연결 중지';

  @override
  String connectSheet_reconnectFailed(String name) {
    return '$name에 연결할 수 없습니다. 전원이 켜져 있고 가까이 있는지 확인하세요.';
  }

  @override
  String get chat_composerOffline => '메시지를 보내려면 무전기에 연결하세요';

  @override
  String get modelDownload_notDownloaded => '다운로드되지 않음';

  @override
  String get modelDownload_downloading => '다운로드 중';

  @override
  String get modelDownload_active => '사용 중';

  @override
  String get modelDownload_failed => '다운로드하지 못했습니다';

  @override
  String get modelDownload_incomplete => '불완전';

  @override
  String get modelDownload_verifying => '다운로드를 확인하는 중';

  @override
  String get modelDownload_useModel => '이 모델 사용';

  @override
  String modelDownload_removeFailed(String error) {
    return '모델을 제거하지 못했습니다: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => '압축';

  @override
  String chatCompression_label(String mode) {
    return '압축: $mode';
  }

  @override
  String get chatCompression_off => '끔';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      '이 채팅에서 보내는 메시지에 적용됩니다. 이 휴대폰에 저장됩니다.';

  @override
  String get chatCompression_offDescription =>
      '압축하지 않습니다. 입력한 그대로 전송되며 모든 앱에서 읽을 수 있습니다. 바이트는 절약되지 않습니다.';

  @override
  String get chatCompression_smazDescription =>
      '짧은 텍스트용 무손실 압축입니다. 수신자의 앱이 SMAZ를 지원해야 하며, 지원하지 않는 앱에는 읽을 수 없는 \"s:…\" 텍스트가 표시됩니다. 메시지가 더 작아질 때만 사용되므로 모든 메시지가 압축되는 것은 아닙니다.';

  @override
  String get chatCompression_cyr2latDescription =>
      '무손실이 아닙니다. 일부 키릴 문자를 비슷하게 생긴 라틴 문자(А→A, З→3)로 바꿔 바이트를 절약합니다. 디코딩 없이 모든 앱에서 읽을 수 있지만, 여기서 보낸 내 메시지를 포함해 실제 문자가 바뀝니다. 복사, 검색, 기술적인 텍스트에 영향을 줄 수 있습니다. 결과는 선택한 프로필에 따라 달라집니다.';

  @override
  String get chatCompression_profile => 'Cyr2Lat 프로필';

  @override
  String get chatCompression_noStorageId =>
      '이 채널이 라디오에서 동기화될 때까지 압축 설정을 변경할 수 없습니다.';

  @override
  String get chatCompression_saveFailed => '압축 설정을 저장하지 못했습니다. 저장된 설정을 표시합니다.';

  @override
  String get messageMeta_smazCompressed => 'SMAZ 압축됨';

  @override
  String get addContact_title => '연락처 추가';

  @override
  String get addContact_infoBanner =>
      '연락하려는 상대의 공개 키를 알고 있다면 상대가 광고(advert)를 보낼 때까지 기다리지 않고 직접 추가할 수 있습니다.';

  @override
  String get addContact_contactType => '연락처 유형';

  @override
  String get addContact_name => '이름';

  @override
  String get addContact_nameRequired => '이름을 입력하세요';

  @override
  String get addContact_publicKeyHex => '공개 키(16진수)';

  @override
  String get addContact_publicKeyRequired => '공개 키를 입력하세요';

  @override
  String get addContact_publicKeyInvalid => '공개 키는 16진수 64자(32바이트)여야 합니다';

  @override
  String get addContact_clipboardKeyLoaded =>
      '공개 키를 입력했습니다. 연락처 유형을 선택하고 이름을 입력한 뒤 저장을 누르세요.';

  @override
  String get addContact_fromDiscovered => '발견된 연락처에서 추가';

  @override
  String get addContact_saveFailed => '연락처를 추가하지 못했습니다.';

  @override
  String get coordinateMap_title => '위치';

  @override
  String get coordinate_copyLocation => '위치 복사';

  @override
  String get coordinate_openInMaps => '지도에서 열기';

  @override
  String get coordinate_copied => '위치를 복사했습니다';

  @override
  String get chess_menuGames => '체스 게임';

  @override
  String chess_menuGamesCount(int count) {
    return '체스 게임 ($count)';
  }

  @override
  String get chess_sheetTitle => '체스';

  @override
  String get chess_sectionNewGame => '새 게임';

  @override
  String get chess_sectionYourGames => '내 게임';

  @override
  String get chess_sectionInvites => '열린 초대';

  @override
  String get chess_sectionLive => '진행 중인 게임';

  @override
  String get chess_sectionFinished => '종료된 게임';

  @override
  String get chess_newChallenge => '누군가에게 도전';

  @override
  String get chess_newChallengeSubtitle => '이 채널에서 최근 메시지를 보낸 사람 중에서 선택';

  @override
  String get chess_newOpenInvite => '공개 초대 올리기';

  @override
  String get chess_newOpenInviteSubtitle => '이 채널의 누구나 수락할 수 있습니다';

  @override
  String get chess_emptyTitle => '아직 게임이 없습니다';

  @override
  String get chess_emptySubtitle =>
      '누군가에게 도전하거나 공개 초대를 올려 보세요. 채널의 누구나 관전할 수 있습니다.';

  @override
  String chess_vs(String white, String black) {
    return '$white 대 $black';
  }

  @override
  String get chess_unknownPlayer => '알 수 없음';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter님이 $target님에게 도전했습니다';
  }

  @override
  String get chess_rowYourOpenInvite => '내 공개 초대';

  @override
  String chess_rowYourChallenge(String name) {
    return '$name님에게 도전했습니다';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return '$name님과의 게임';
  }

  @override
  String get chess_rowStarting => '게임 시작을 기다리는 중';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return '$number수 · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name님이 게임 상대를 찾고 있습니다';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name님이 도전했습니다';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return '수당 제한 시간: $deadline';
  }

  @override
  String get chess_accept => '수락';

  @override
  String get chess_decline => '거절';

  @override
  String get chess_remove => '제거';

  @override
  String get chess_cancelInvite => '초대 취소';

  @override
  String get chess_cancelInviteTitle => '이 초대를 취소하시겠습니까?';

  @override
  String get chess_sendFailed => '전송하지 못했습니다. 라디오 연결을 확인하세요.';

  @override
  String chess_challengeSent(String name) {
    return '$name님에게 도전을 보냈습니다';
  }

  @override
  String get chess_inviteSent => '공개 초대를 올렸습니다';

  @override
  String get chess_pickOpponent => '도전할 상대';

  @override
  String get chess_noRecentSenders => '이 채널에 최근 메시지를 보낸 사람이 없습니다.';

  @override
  String get chess_deadlineLabel => '수당 제한 시간';

  @override
  String get chess_deadlineNone => '제한 없음';

  @override
  String get chess_deadline15m => '15분';

  @override
  String get chess_deadline1h => '1시간';

  @override
  String get chess_deadline6h => '6시간';

  @override
  String get chess_deadline1d => '1일';

  @override
  String get chess_deadline3d => '3일';

  @override
  String get chess_colourLabel => '내 색';

  @override
  String get chess_colourRandom => '무작위';

  @override
  String get chess_colourWhite => '백';

  @override
  String get chess_colourBlack => '흑';

  @override
  String get chess_sendChallenge => '도전 보내기';

  @override
  String get chess_postInvite => '초대 올리기';

  @override
  String get chess_gameGone => '이 게임은 더 이상 사용할 수 없습니다.';

  @override
  String chess_playerYou(String name) {
    return '$name (나)';
  }

  @override
  String get chess_toMoveChip => '차례';

  @override
  String get chess_statusYourMove => '내 차례';

  @override
  String chess_statusWaiting(String name) {
    return '$name님을 기다리는 중';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name님의 차례';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '이 수의 남은 시간 $time';
  }

  @override
  String get chess_statusOverdue => '이 수의 제한 시간이 끝났습니다';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name님이 무승부를 제안했습니다';
  }

  @override
  String get chess_statusUnknownPosition => '다음 수가 오면 판이 표시됩니다.';

  @override
  String get chess_statusUnverified => '플레이어가 아직 확인되지 않았습니다. 업데이트를 요청해 확인하세요.';

  @override
  String get chess_statusPlayersUnchecked => '플레이어 미확인: 이 휴대폰이 초대를 수신하지 못했습니다.';

  @override
  String get chess_statusMoveUnconfirmed =>
      '내 수가 전송되지 않았을 수 있습니다. \"업데이트 요청\"을 눌러 다시 보내세요.';

  @override
  String get chess_actionResign => '기권';

  @override
  String get chess_actionOfferDraw => '무승부 제안';

  @override
  String get chess_actionAcceptDraw => '무승부 수락';

  @override
  String get chess_actionClaimTimeout => '시간 초과 승리 요청';

  @override
  String get chess_actionNudge => '업데이트 요청';

  @override
  String get chess_actionNudgeTooltip => '플레이어에게 최신 수를 다시 보내 달라고 요청합니다';

  @override
  String get chess_resignConfirmTitle => '이 게임을 기권하시겠습니까?';

  @override
  String get chess_resignConfirmBody => '상대가 승리합니다.';

  @override
  String get chess_movesTitle => '기보';

  @override
  String get chess_noMovesYet => '아직 수가 없습니다';

  @override
  String get chess_movesMissed => '(누락)';

  @override
  String get chess_promoteTitle => '승급할 기물';

  @override
  String get chess_pieceQueen => '퀸';

  @override
  String get chess_pieceRook => '룩';

  @override
  String get chess_pieceBishop => '비숍';

  @override
  String get chess_pieceKnight => '나이트';

  @override
  String get chess_pieceKing => '킹';

  @override
  String get chess_piecePawn => '폰';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: 백 $piece';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: 흑 $piece';
  }

  @override
  String get chess_resultDraw => '무승부';

  @override
  String chess_resultWon(String name) {
    return '$name님 승리';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => '체크메이트';

  @override
  String get chess_endResignation => '기권';

  @override
  String get chess_endTimeout => '시간 초과';

  @override
  String get chess_endDrawAgreed => '합의 무승부';

  @override
  String get chess_endStalemate => '스테일메이트';

  @override
  String get chess_endInsufficient => '체크메이트에 필요한 기물 부족';

  @override
  String get chess_endFiftyMoves => '50수 규칙';

  @override
  String get chess_endRepetition => '동일 국면 반복';

  @override
  String get chess_endCancelled => '초대가 취소되었습니다';

  @override
  String get chess_endDeclined => '도전이 거절되었습니다';

  @override
  String get chess_endExpired => '초대가 만료되었습니다';

  @override
  String get chess_endTaken => '다른 사람이 먼저 수락했습니다';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days일 $hours시간';
  }

  @override
  String get chess_notificationSender => '체스';

  @override
  String chess_notifyChallenge(String name) {
    return '$name님이 게임을 도전했습니다';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name님이 게임을 수락했습니다';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name님이 게임을 수락했습니다. 백이며 내 차례입니다.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name님이 도전을 거절했습니다';
  }

  @override
  String get chess_notifyTaken => '다른 사람이 그 게임을 먼저 수락했습니다';

  @override
  String get chess_notifyGameStartedYourMove => '게임이 시작되었습니다. 백이며 내 차례입니다.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name님이 $move을(를) 두었습니다. 내 차례입니다.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return '$name님과의 게임이 종료되었습니다';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name님이 기권했습니다. 승리했습니다.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name님이 무승부를 제안했습니다';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name님이 무승부를 수락했습니다';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name님이 시간 초과 승리를 요청했습니다';
  }

  @override
  String get messageUrlImageLoadFailed => '이미지를 불러올 수 없습니다';

  @override
  String get repeater_accessRegionsTitle => '액세스 및 지역';

  @override
  String get repeater_aclAdd => '컴패니언 추가';

  @override
  String get repeater_aclAddAction => '컴패니언 추가';

  @override
  String get repeater_aclEmpty => 'ACL에 컴패니언이 없습니다';

  @override
  String get repeater_aclInvalidPubkey => '공개 키를 전체 입력하세요(16진수 64자)';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'ACL을 불러오지 못했습니다: $error';
  }

  @override
  String get repeater_aclLoadHint => '새로고침을 눌러 리피터에서 ACL을 불러오세요';

  @override
  String get repeater_aclManualAdd => '추가';

  @override
  String get repeater_aclManualEntry => '공개 키';

  @override
  String get repeater_aclManualEntryHelper => '16진수 전체 공개 키(64자)';

  @override
  String get repeater_aclNoCompanionsFound => '컴패니언을 찾을 수 없습니다';

  @override
  String get repeater_aclRefresh => 'ACL 새로고침';

  @override
  String repeater_aclRemoveAction(String name) {
    return '$name 제거';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return '$name을(를) ACL에서 제거할까요?';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'ACL에서 제거';

  @override
  String get repeater_aclRemoveTooltip => 'ACL에서 제거';

  @override
  String get repeater_aclRole => '역할';

  @override
  String get repeater_aclRoleAdmin => '관리자';

  @override
  String get repeater_aclRoleGuest => '게스트';

  @override
  String get repeater_aclRoleReadOnly => '읽기 전용';

  @override
  String get repeater_aclRoleReadWrite => '읽기/쓰기';

  @override
  String get repeater_aclScreenTitle => '액세스 제어 목록';

  @override
  String get repeater_aclSearch => '컴패니언 검색';

  @override
  String get repeater_aclTileSubtitle => '이 리피터에 로그인할 수 있는 컴패니언';

  @override
  String get repeater_aclTitle => '액세스 제어';

  @override
  String get repeater_aclUnknownNode => '알 수 없는 노드';

  @override
  String get repeater_cliCommandCopied => '명령을 복사했습니다';

  @override
  String get repeater_cliResendCommand => '명령 다시 보내기';

  @override
  String get repeater_regionsAdd => '지역 추가';

  @override
  String get repeater_regionsAddAction => '지역 추가';

  @override
  String repeater_regionsChildOf(String parent) {
    return '$parent의 하위 지역';
  }

  @override
  String get repeater_regionsDefault => '기본 지역';

  @override
  String get repeater_regionsDefaultHelper => '이 리피터 자체 트래픽에 사용하는 범위';

  @override
  String get repeater_regionsDefaultNone => '없음';

  @override
  String get repeater_regionsEmpty => '정의된 지역이 없습니다';

  @override
  String get repeater_regionsFloodAllowed => '플러드 허용';

  @override
  String get repeater_regionsFloodAllowTooltip => '플러딩 허용';

  @override
  String get repeater_regionsFloodDenied => '플러드 거부';

  @override
  String get repeater_regionsFloodDenyTooltip => '플러딩 거부';

  @override
  String get repeater_regionsHasChildren => '하위 지역이 있습니다. 먼저 삭제하세요';

  @override
  String get repeater_regionsHome => '홈 지역';

  @override
  String get repeater_regionsHomeHelper => '지역 트리에서 이 리피터가 속한 위치';

  @override
  String repeater_regionsLoadFailed(String error) {
    return '지역을 불러오지 못했습니다: $error';
  }

  @override
  String get repeater_regionsLoadHint => '새로고침을 눌러 리피터에서 지역을 불러오세요';

  @override
  String get repeater_regionsParent => '상위 지역';

  @override
  String get repeater_regionsParentHelper => '선택 사항. 새 지역을 기존 지역 아래에 둡니다';

  @override
  String get repeater_regionsRefresh => '지역 새로고침';

  @override
  String repeater_regionsRemoveAction(String name) {
    return '$name 제거';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return '$name을(를) 리피터에서 제거할까요?';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => '지역 제거';

  @override
  String get repeater_regionsRemoveTooltip => '지역 제거';

  @override
  String get repeater_regionsScreenTitle => '리피터 지역';

  @override
  String get repeater_regionsTileSubtitle => '이 리피터의 플러드 지역과 홈 지역';

  @override
  String get repeater_regionsTitle => '지역';

  @override
  String get repeater_regionsWildcard => '범위 없음 (*)';

  @override
  String get repeater_startOta => 'OTA 시작';

  @override
  String get repeater_startOtaConfirm => '리피터가 OTA 모드로 전환됩니다. 계속하시겠습니까?';

  @override
  String get repeater_startOtaSubtitle => '리피터가 OTA 모드로 전환됩니다';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return '마지막 연결: $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => '마지막 연결: 방금';

  @override
  String get deviceInfo_storage => '저장 공간';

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
  String get deviceInfo_device => '장치';

  @override
  String get deviceInfo_model => '모델';

  @override
  String get deviceInfo_buildDate => '빌드 날짜';

  @override
  String get deviceInfo_runningSince => '가동 시작';

  @override
  String get deviceInfo_radioClock => '무전기 시계';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration 느림';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration 빠름';
  }

  @override
  String get deviceInfo_clockInSync => '동기화됨';

  @override
  String get deviceInfo_connection => '연결';

  @override
  String get deviceInfo_link => '연결 방식';

  @override
  String get deviceInfo_connectedSince => '연결 시작';

  @override
  String get deviceInfo_lastConnected => '마지막 연결';

  @override
  String get deviceInfo_signal => '신호';

  @override
  String get deviceInfo_signalUpdated => '10초마다 업데이트';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => '블루투스 PIN';

  @override
  String get deviceInfo_pinFixed => '고정';

  @override
  String get deviceInfo_pinNotFixed => '고정 안 됨';

  @override
  String get deviceInfo_pinNotFixedHint => '무작위 또는 123456';

  @override
  String get deviceInfo_reportPinNotFixed => '고정 안 됨(무작위 또는 기본값)';

  @override
  String get deviceInfo_locationSet => '설정됨';

  @override
  String get deviceInfo_locationNotSet => '설정 안 됨';

  @override
  String get deviceInfo_showPin => 'PIN 보기';

  @override
  String get deviceInfo_hidePin => 'PIN 숨기기';

  @override
  String get deviceInfo_frequency => '주파수';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => '송신 전력';

  @override
  String get deviceInfo_hashSize => '해시 크기';

  @override
  String get deviceInfo_repeat => '반복 모드';

  @override
  String get deviceInfo_on => '켬';

  @override
  String get deviceInfo_off => '끔';

  @override
  String get deviceInfo_airtimeDescription => '무전기 시작 이후 합계';

  @override
  String get deviceInfo_privacy => '개인 정보 보호';

  @override
  String get deviceInfo_transmit => '송신';

  @override
  String get deviceInfo_receive => '수신';

  @override
  String get deviceInfo_telemetryDescription =>
      '내 무전기에서 읽음, 페이지를 열거나 새로 고칠 때 업데이트';

  @override
  String get deviceInfo_asText => '텍스트 형식';

  @override
  String get deviceInfo_viewAsText => '텍스트로 보기';

  @override
  String get deviceInfo_copied => '장치 정보가 복사되었습니다';

  @override
  String get deviceInfo_saved => '장치 정보가 저장되었습니다';

  @override
  String get deviceInfo_reportGenerated => '생성 시각';

  @override
  String get deviceInfo_protocolVersion => '프로토콜 버전';

  @override
  String get deviceInfo_customVars => '사용자 지정 변수';

  @override
  String get deviceInfo_maxTxPower => '최대 송신 전력';

  @override
  String get deviceInfo_noiseFloor => '잡음 수준';

  @override
  String get deviceInfo_lastRssi => '마지막 RSSI';

  @override
  String get deviceInfo_lastSnr => '마지막 SNR';

  @override
  String deviceInfo_db(String db) {
    return '$db dB';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '$days일 $hours시간';
  }

  @override
  String deviceInfo_durationHours(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String deviceInfo_durationMinutes(int minutes, int seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String deviceInfo_durationSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String deviceInfo_forDays(int days, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days일',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days일',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String deviceInfo_forSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String deviceInfo_dayTime(String day, String time) {
    return '$day $time';
  }

  @override
  String deviceInfo_valueWithDetail(String value, String detail) {
    return '$value ($detail)';
  }

  @override
  String get deviceInfo_app => '앱';

  @override
  String get shareContact_title => '연락처 공유';

  @override
  String get shareContact_scanHint => '스캔하여 이 연락처 추가';

  @override
  String get shareContact_copyKey => '키 복사';

  @override
  String get shareContact_shareFailed => '연락처를 공유하지 못했습니다';

  @override
  String get shareContact_info =>
      '누군가와 직접 채팅하려면 상대방의 연락처에 내가 있고 내 연락처에도 상대방이 있어야 합니다.';

  @override
  String chat_joinHashtagTitle(String tag) {
    return '#$tag에 참여할까요?';
  }

  @override
  String get chat_joinHashtagPublicBody => '공개 해시태그 채널을 추가합니다. 누구나 참여할 수 있습니다.';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return '$community의 커뮤니티 해시태그 채널을 추가합니다. 그 커뮤니티 구성원만 참여할 수 있습니다.';
  }

  @override
  String get chat_joinHashtagAction => '참여';

  @override
  String chat_joinHashtagFailed(String tag) {
    return '#$tag에 참여하지 못했습니다';
  }

  @override
  String get mention_suggestions => '멘션 제안';

  @override
  String get mention_recent => '최근';

  @override
  String get repeater_deviceInfoSubtitle => '펌웨어 및 운영자 정보';

  @override
  String get repeaterInfo_operatorInfo => '운영자 정보';

  @override
  String get repeaterInfo_firmwareCopied => '펌웨어 버전이 복사되었습니다';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'MeshCore $version 기반';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return '빌드 $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied => '운영자 정보가 복사되었습니다';

  @override
  String get repeaterInfo_ownerInfoFailed => '리피터에서 응답이 없습니다';

  @override
  String get repeaterInfo_needsFirmware =>
      '이 리피터의 펌웨어는 버전이나 운영자 정보를 제공하지 않습니다. v1.12 이상이 필요합니다.';

  @override
  String get repeaterInfo_adminDetails => '관리자 세부 정보';

  @override
  String get repeaterInfo_adminDetailsDescription => '탭한 항목만 요청합니다';

  @override
  String get repeaterInfo_tapToLoad => '탭하여 불러오기';

  @override
  String get repeaterInfo_lastReset => '마지막 리셋';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return '종료: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => '이 펌웨어에서 지원 안 됨';

  @override
  String get repeaterInfo_notOnBoard => '이 보드에서 사용할 수 없음';

  @override
  String get repeaterInfo_power => '전원';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return '태양광: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return '외부 전원: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return '충전: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: 응답 없음';
  }

  @override
  String get common_yes => '예';

  @override
  String get common_no => '아니요';

  @override
  String get repeaterInfo_operatorInfoNotSet => '설정 안 됨';

  @override
  String get mcoimg_drawAction => '이미지 그리기 (MCOimg)';

  @override
  String get mcoimg_received => '이미지를 받았습니다';

  @override
  String get mcoimg_cannotSend => 'MCOimg가 패킷 1개에 들어가지 않습니다';

  @override
  String get mcoimg_saved => '이미지를 저장했습니다';

  @override
  String get mcoimg_startTitle => '그림 보내기';

  @override
  String get mcoimg_drawNew => '새 MCOimg 그리기';

  @override
  String get mcoimg_drawShapes => '도형과 글자로 그리기';

  @override
  String get mcoimg_importPicture => '사진 가져오기';

  @override
  String get mcoimg_couldNotReadImage => '그 이미지를 읽을 수 없습니다';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version (${bytes}B)';
  }

  @override
  String get mcoimg_importTitle => '이미지 가져오기';

  @override
  String get mcoimg_size => '크기';

  @override
  String get mcoimg_palette => '팔레트';

  @override
  String get mcoimg_paletteMonochrome => '흑백';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => '디더링';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return '패킷 1개에 맞추려고 $profile, $width × $height 사용';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget바이트 · 패킷 1개';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget바이트 · 패킷 1개 · 들어가지 않음';
  }

  @override
  String get mcoimg_useInEditor => '편집기에서 사용';

  @override
  String get mcoimg_transportChannelData => '채널 데이터';

  @override
  String get mcoimg_transportChannelText => '채널 텍스트';

  @override
  String get mcoimg_transportDirectMessage => '직접 메시지';

  @override
  String get mcoimg_sendTitle => 'MCOimg 보내기';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget바이트';
  }

  @override
  String get mcoimg_airtime => '에어타임';

  @override
  String get mcoimg_airtimeUnknown => '알 수 없음';

  @override
  String get mcoimg_conversionWarning =>
      '이 인코딩은 그림을 변환합니다. 색상이나 편집 가능 여부가 달라질 수 있습니다.';

  @override
  String get mcoimg_doesNotFit => '들어가지 않음';

  @override
  String get mcoimg_saveAsPng => 'PNG로 저장';

  @override
  String get mcoimg_copyPayload => '페이로드 복사';

  @override
  String get mcoimg_payloadCopied => '이미지 페이로드를 복사했습니다';

  @override
  String get mcoimg_unsupportedFormat => '지원하지 않는 이미지 형식';

  @override
  String get mcoimg_decodeFailed => '이 이미지를 표시할 수 없습니다';

  @override
  String get mcoimg_editorTitle => 'MCOimg 그리기';

  @override
  String get mcoimg_textTitle => '텍스트';

  @override
  String get mcoimg_textHint => '그릴 텍스트';

  @override
  String get mcoimg_canvasSize => '캔버스 크기';

  @override
  String get mcoimg_previewAndSend => '미리보기 및 보내기';

  @override
  String get mcoimg_toolPencil => '연필';

  @override
  String get mcoimg_toolEraser => '지우개';

  @override
  String get mcoimg_toolFill => '채우기';

  @override
  String get mcoimg_toolPickColor => '색상 선택';

  @override
  String get mcoimg_toolDot => '점';

  @override
  String get mcoimg_toolLine => '선';

  @override
  String get mcoimg_toolRectangle => '사각형';

  @override
  String get mcoimg_toolEllipse => '타원';

  @override
  String get mcoimg_redo => '다시 실행';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes바이트 초과';
  }

  @override
  String get mcoimg_airtimeOnePacket => '예상 에어타임(패킷 1개, 이 무전기)';

  @override
  String get mcoimg_encoding => '인코딩 중…';

  @override
  String get mcoimg_compressingFurther => '더 작은 인코딩을 찾는 중입니다. 지금 보낼 수도 있습니다.';

  @override
  String get mcoimg_senderNameUnknown => '무전기 이름을 알게 되면 보낼 수 있습니다.';

  @override
  String get mcoimg_radioDisconnected => '이 이미지를 보내려면 무전기를 연결하세요.';

  @override
  String get mcoimg_previewFailed => '이 인코딩은 올바르게 복원되지 않아 보낼 수 없습니다.';

  @override
  String get mcoimg_encodeFailed => '이 그림을 인코딩할 수 없습니다. 색상이나 글자를 줄여 보세요.';

  @override
  String get mcoimg_flattenToV3 => 'v3로 평면화(편집 불가, 글자가 픽셀이 됨)';

  @override
  String get mcoimg_flattenWarning => '선, 도형, 글자가 픽셀이 되며 받는 쪽에서 편집할 수 없습니다.';

  @override
  String get mcoimg_keepEditing => '계속 편집';

  @override
  String get mcoimg_sendFailed => '이미지가 전송되지 않았습니다. 그림은 그대로 남아 있습니다.';

  @override
  String get mcoimg_sendUnconfirmed =>
      '무전기가 확인하지 않아 전송되지 않았을 수 있습니다. 그림은 그대로 남아 있습니다.';

  @override
  String get mcoimg_sendNoLongerFits =>
      '이미지가 더 이상 패킷 1개에 들어가지 않습니다. 그림은 그대로 남아 있습니다.';

  @override
  String get mcoimg_sendConnectionChanged => '연결이 바뀌었습니다. 미리보기를 확인하고 다시 보내세요.';

  @override
  String get mcoimg_imagePreview => '이미지';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => '원본 텍스트';

  @override
  String get mcoimg_sendFailedRow => '전송 안 됨';

  @override
  String get mcoimg_sendUnconfirmedRow => '확인 안 됨';

  @override
  String get mcoimg_toolSelect => '선택 및 이동';

  @override
  String get mcoimg_toolPan => '보기 이동';

  @override
  String get mcoimg_toolPath => '경로';

  @override
  String get mcoimg_toolWave => '곡선';

  @override
  String get mcoimg_strokeColor => '선 색상';

  @override
  String get mcoimg_fillColor => '채우기 색상';

  @override
  String get mcoimg_noFill => '채우기 없음';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return '선 두께 $width';
  }

  @override
  String get mcoimg_thinner => '선을 가늘게';

  @override
  String get mcoimg_thicker => '선을 굵게';

  @override
  String get mcoimg_closedShape => '닫힌 도형';

  @override
  String get mcoimg_finishPath => '경로 완료';

  @override
  String get mcoimg_layers => '레이어';

  @override
  String get mcoimg_pixelLayer => '픽셀 레이어';

  @override
  String mcoimg_layerText(String text) {
    return '텍스트: $text';
  }

  @override
  String get mcoimg_layerGroup => '그룹';

  @override
  String get mcoimg_bringForward => '앞으로 가져오기';

  @override
  String get mcoimg_sendBackward => '뒤로 보내기';

  @override
  String get mcoimg_showLayer => '레이어 표시';

  @override
  String get mcoimg_hideLayer => '레이어 숨기기';

  @override
  String get mcoimg_hiddenNotSent => '숨긴 레이어는 여기에 남아 있지만 전송되지 않습니다.';

  @override
  String get mcoimg_applyStyle => '현재 색상과 두께 적용';

  @override
  String get mcoimg_editText => '텍스트 편집';

  @override
  String get mcoimg_deeperCurve => '곡선을 더 휘게';

  @override
  String get mcoimg_shallowerCurve => '곡선을 덜 휘게';

  @override
  String get mcoimg_flipCurve => '곡선 뒤집기';

  @override
  String get mcoimg_zoomIn => '확대';

  @override
  String get mcoimg_zoomOut => '축소';

  @override
  String get mcoimg_fitToView => '화면에 맞추기';

  @override
  String get mcoimg_pixelGrid => '픽셀 격자';

  @override
  String get mcoimg_customSize => '사용자 지정 크기';

  @override
  String get mcoimg_width => '너비';

  @override
  String get mcoimg_height => '높이';

  @override
  String get mcoimg_sizeRange => '1~256';

  @override
  String get mcoimg_apply => '적용';

  @override
  String get mcoimg_pixelPresets => '픽셀 그림';

  @override
  String get mcoimg_vectorPresets => '도형과 글자';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return '그레이스케일 $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return '넓은 범위 $colors';
  }

  @override
  String get mcoimg_paletteCurrent => '현재 팔레트';

  @override
  String get mcoimg_paletteRemapNote => '이미 그린 색상은 새 팔레트에서 가장 가까운 색으로 바뀝니다.';

  @override
  String get mcoimg_customColor => '사용자 지정 색상';

  @override
  String get mcoimg_customColorRequested => '지정한 색상';

  @override
  String get mcoimg_customColorNearest => '팔레트에서 가장 가까운 색';

  @override
  String get mcoimg_red => '빨강';

  @override
  String get mcoimg_green => '초록';

  @override
  String get mcoimg_blue => '파랑';

  @override
  String get mcoimg_useColor => '이 색상 사용';

  @override
  String mcoimg_colorSwatch(String hex) {
    return '색상 $hex';
  }

  @override
  String get mcoimg_transparent => '투명';

  @override
  String get mcoimg_clearTitle => '캔버스를 지울까요?';

  @override
  String get mcoimg_clearMessage => '그린 내용이 모두 삭제됩니다.';

  @override
  String get mcoimg_discardTitle => '이 그림을 버릴까요?';

  @override
  String get mcoimg_discardMessage => '이 그림에 대한 변경 내용이 사라집니다.';

  @override
  String get mcoimg_discard => '버리기';

  @override
  String get mcoimg_tooManyColors =>
      '이 그림은 이미 64가지 색상을 사용합니다. 이미 사용 중인 색상을 선택하세요.';

  @override
  String get mcoimg_noTransparentColor =>
      '이 팔레트의 모든 색상이 그림에 사용되어 투명으로 쓸 색상이 남아 있지 않습니다.';

  @override
  String get mcoimg_transparencyDropped =>
      '이 팔레트에는 투명용으로 남는 색상이 없어 투명했던 부분이 흰색으로 바뀌었습니다.';

  @override
  String get mcoimg_textUnsupported => '이 텍스트에는 보낼 수 없는 문자가 있습니다.';

  @override
  String mcoimg_fontSize(int size) {
    return '글자 크기 $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => '상자를 오른쪽 끝까지';

  @override
  String mcoimg_textBoxWidth(int width) {
    return '상자 너비 $width';
  }

  @override
  String get mcoimg_alignLeft => '왼쪽';

  @override
  String get mcoimg_alignCenter => '가운데';

  @override
  String get mcoimg_alignRight => '오른쪽';

  @override
  String get mcoimg_sizePending => '크기 측정 중…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget바이트 · 들어감';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget바이트 · $over 초과';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return '그리기 캔버스, $width × $height';
  }

  @override
  String get mcoimg_moreOptions => '더 보기';

  @override
  String get mcoimg_textSheetTitle => '텍스트';

  @override
  String get mcoimg_importTooLarge => '그 사진은 너무 커서 가져올 수 없습니다';

  @override
  String get mcoimg_importCrop => '자르기';

  @override
  String get mcoimg_cropAspectOriginal => '원본';

  @override
  String get mcoimg_cropAspectSquare => '정사각형';

  @override
  String get mcoimg_cropAspectFree => '자유';

  @override
  String get mcoimg_cropReset => '자르기 초기화';

  @override
  String get mcoimg_cropAreaLabel =>
      '자르기 영역. 드래그하여 이동하거나 모서리를 드래그하여 크기를 조절하세요.';

  @override
  String get mcoimg_importPreview => '미리보기';

  @override
  String get mcoimg_importOriginal => '원본';

  @override
  String get mcoimg_importResult => '전송 결과';

  @override
  String get mcoimg_importQuality => '크기와 색상';

  @override
  String get mcoimg_scaling => '크기 조정 방식';

  @override
  String get mcoimg_scalingPixelArt => '픽셀 아트';

  @override
  String get mcoimg_scalingPhoto => '사진';

  @override
  String get mcoimg_scalingHelp =>
      '픽셀 아트는 선명한 가장자리와 정확한 색상을 유지합니다. 사진은 이웃한 픽셀을 섞어 더 부드러운 음영을 만듭니다.';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count색';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '회색 $count단계';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count색(확장 세트)';
  }

  @override
  String get mcoimg_paletteExact => '이 팔레트에는 사진의 모든 색상이 들어 있습니다.';

  @override
  String get mcoimg_transparency => '투명도';

  @override
  String get mcoimg_transparencyHelp =>
      'MCOimg 픽셀은 완전히 투명하거나 불투명합니다. 반투명 픽셀은 투명해지거나 배경색과 섞입니다.';

  @override
  String get mcoimg_transparencyKeep => '투명 유지';

  @override
  String get mcoimg_transparencyFill => '배경 채우기';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return '불투명도 $percent% 미만은 투명';
  }

  @override
  String get mcoimg_backgroundColor => '배경색';

  @override
  String get mcoimg_colorWhite => '흰색';

  @override
  String get mcoimg_colorLightGray => '밝은 회색';

  @override
  String get mcoimg_colorDarkGray => '어두운 회색';

  @override
  String get mcoimg_colorBlack => '검정';

  @override
  String get mcoimg_colorRed => '빨강';

  @override
  String get mcoimg_colorGreen => '초록';

  @override
  String get mcoimg_colorBlue => '파랑';

  @override
  String get mcoimg_colorYellow => '노랑';

  @override
  String get mcoimg_bytesLabel => '바이트';

  @override
  String get mcoimg_format => '형식';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => '미리보기 업데이트 중…';

  @override
  String get mcoimg_tryHarder => '더 시도하기';

  @override
  String get mcoimg_tryHarderHelp => '더 작은 인코딩을 더 오래 찾습니다. 시간이 걸릴 수 있습니다.';

  @override
  String get mcoimg_tryingHarder => '더 시도하는 중…';

  @override
  String get mcoimg_tooBigTitle => '그대로는 너무 커서 보낼 수 없습니다';

  @override
  String mcoimg_tooBigBody(int over) {
    return '패킷 1개 한도를 $over바이트 초과했습니다. 편집기에서 열어 단순하게 만들거나 더 작은 크기나 팔레트를 선택하세요.';
  }

  @override
  String get mcoimg_sendAsPhoto => '대신 사진으로 보내기';

  @override
  String get mcoimg_optimizeToFit => '맞게 최적화';

  @override
  String get mcoimg_optimizeToFitHelp =>
      '이 그림은 패킷 1개에 들어가지 않습니다. 들어가는 버전을 선택하세요. 선택하기 전에는 아무것도 바뀌지 않습니다.';

  @override
  String get mcoimg_optimizeToFitCurrent => '현재';

  @override
  String get mcoimg_fitExactPalette => '같은 색상, 더 작은 팔레트';

  @override
  String mcoimg_fitPalette(String palette) {
    return '색상 줄이기: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return '더 작게: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height, $palette';
  }

  @override
  String get mcoimg_fitNone => '들어가는 더 작은 버전이 없습니다. 그림을 단순하게 하거나 색상을 줄이세요.';

  @override
  String get mcoimg_fitSearching => '들어가는 버전을 찾는 중…';

  @override
  String get mcoimg_useThisVersion => '이 버전 사용';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes바이트';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name님이 $opponent님과 체스 게임을 시작했습니다';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name님이 $move를 뒀습니다';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name님이 기권했습니다';
  }

  @override
  String get chess_noticeWatch => '관전';

  @override
  String get appSettings_gameNotices => '채널의 게임 알림';

  @override
  String get appSettings_gameNoticesSubtitle =>
      '채널 대화에 체스 게임을 표시합니다. 채널 메뉴에서 한 채널만 숨길 수 있습니다. 숨겨도 게임은 계속됩니다.';

  @override
  String get channels_gameNotices => '게임 알림';

  @override
  String get channels_gameNoticesShown => '이 채널에 표시';

  @override
  String get channels_gameNoticesHidden => '이 채널에서 숨김';

  @override
  String get channels_gameNoticesDefault => '앱 기본값 사용';

  @override
  String get chess_moveConfirmTitle => '이 수를 둘까요?';

  @override
  String chess_moveConfirmBody(String move) {
    return '$move를 두시겠습니까?';
  }

  @override
  String get chess_moveConfirmPlay => '두기';

  @override
  String get companionCli_title => '컴패니언 CLI';

  @override
  String get companionCli_noReply => '응답이 없습니다.';

  @override
  String get companionCli_requiresFirmware => '펌웨어 v1.18+ 필요 (ver code 14+)';

  @override
  String get settings_companionCliSubtitle => '이 컴패니언 라디오에서 명령 실행';

  @override
  String get settings_contactsAndPrivacy => '연락처 및 개인 정보';

  @override
  String appSettings_chatTextSize(int percent) {
    return '채팅 글자 크기: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle => '채팅에서 두 손가락으로 벌리거나 오므려도 됩니다';

  @override
  String get appSettings_chatTextSizeSample => '메시지가 이렇게 보입니다.';

  @override
  String get appSettings_chatTextSizeReset => '기본 크기로 되돌리기';

  @override
  String get chat_messagePrivately => '개인 메시지';

  @override
  String chat_senderNotHeard(String name) {
    return '아직 $name의 어드버트를 받지 못해 개인 메시지를 보낼 수 없습니다.';
  }

  @override
  String get chat_addSenderTitle => '연락처에 추가할까요?';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name은(는) 연락처에 없습니다. 추가해서 개인 메시지를 보낼까요?';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return '어느 $name인가요?';
  }

  @override
  String get chat_pickSenderSubtitle => '이 이름을 쓰는 노드가 여러 개입니다';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return '연락처 가득 참 ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return '$name(으)로 바꿀 연락처를 고르세요';
  }

  @override
  String get chat_contactsFullNoRoom => '연락처가 가득 찼고 모두 즐겨찾기입니다. 먼저 하나를 제거하세요.';

  @override
  String get chat_leastRecentlyActive => '가장 오래 활동 없음';

  @override
  String get chat_replaceContactTitle => '연락처를 바꿀까요?';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return '라디오의 연락처에서 $oldName을(를) 제거하고 $newName을(를) 추가할까요? $oldName과의 채팅 기록은 유지됩니다.';
  }

  @override
  String get chat_replaceContactConfirm => '바꾸기';

  @override
  String get shareChannel_title => '채널 공유';

  @override
  String get shareChannel_scanHint => '이 코드를 스캔해 채널에 참여하세요';

  @override
  String get shareChannel_warning =>
      '이 코드가 있으면 누구나 이 채널을 읽고 쓸 수 있습니다. 믿는 사람에게만 공유하세요.';

  @override
  String get shareChannel_copyLink => '링크 복사';

  @override
  String get shareChannel_linkCopied => '채널 링크를 복사했습니다';

  @override
  String get shareChannel_shareFailed => '채널을 공유할 수 없습니다';

  @override
  String channelSender_options(String name) {
    return '$name 옵션';
  }

  @override
  String get scanner_noRadiosTitle => '라디오를 찾지 못했습니다';

  @override
  String get scanner_checkRadioOn => '라디오가 켜져 있고 가까이에 있나요?';

  @override
  String get scanner_checkNotInUse =>
      '다른 휴대전화나 앱에 이미 연결되어 있나요? 먼저 거기서 연결을 해제하세요.';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Bluetooth가 켜져 있고 이 앱의 사용이 허용되어 있나요?';

  @override
  String get scanner_scanFailedTitle => '스캔하지 못했습니다';

  @override
  String get scanner_scanFailedMessage => 'Bluetooth를 껐다가 다시 켠 다음 스캔을 누르세요.';

  @override
  String get scanner_locationOffMessage =>
      '이 Android 버전에서는 Bluetooth 기기를 찾으려면 위치가 필요합니다. 위치를 켠 다음 스캔을 누르세요.';

  @override
  String get scanner_notAllowedTitle => '이 앱에 Bluetooth 사용 권한이 없습니다';

  @override
  String get scanner_notAllowedMessage =>
      '기기 설정을 열어 이 앱에 Bluetooth를 허용한 다음 스캔을 다시 누르세요.';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Android 설정에서 애플리케이션, 이 앱, 권한 순으로 여세요. 근처 기기를 허용하고(Android 11 이하는 위치 허용) 스캔을 다시 누르세요.';

  @override
  String get login_passwordRejected => '비밀번호가 맞지 않아 거부되었습니다. 확인하고 다시 시도하세요.';

  @override
  String get login_noAnswer =>
      '응답이 없습니다. 꺼져 있거나 범위를 벗어났거나 비밀번호가 틀렸을 수 있습니다. 비밀번호가 틀리면 응답이 없는 경우가 많습니다. 비밀번호를 확인하거나 여기서 라우팅을 바꾼 뒤 다시 시도하세요.';

  @override
  String get login_notSent => '로그인을 보내지 못했습니다. 라디오가 아직 연결되어 있는지 확인하고 다시 시도하세요.';

  @override
  String get login_usingSavedPassword => '저장한 비밀번호로 로그인하는 중…';

  @override
  String get snrIndicator_about =>
      '이 아이콘은 라디오가 근처 리피터를 얼마나 잘 수신하는지 보여줍니다. 막대가 많을수록 신호가 강합니다.';

  @override
  String get snrIndicator_noneHeard =>
      '라디오가 아직 리피터를 직접 수신하지 못했습니다. 수신하면 여기에 신호가 표시되고, 눌러서 목록을 볼 수 있습니다.';

  @override
  String get contacts_showOnMap => '지도에서 보기';

  @override
  String get contacts_myCode => '내 코드';

  @override
  String get nav_chats => '채팅';

  @override
  String get chats_search => '채팅과 메시지 검색';

  @override
  String get chats_filterPeople => '사람';

  @override
  String get chats_noUnread => '읽지 않은 항목 없음';

  @override
  String get chats_noPeople => '아직 사람과 주고받은 메시지가 없습니다';

  @override
  String get chats_noPeopleHint => '메시지를 보낼 연락처를 고르세요. 대화가 여기에 표시됩니다.';

  @override
  String get chats_empty => '아직 채팅이 없습니다';

  @override
  String get chats_emptyHint =>
      '+를 눌러 누군가에게 메시지를 보내거나 채널을 추가하세요. 대화가 여기에 표시됩니다.';

  @override
  String get chats_new => '새 채팅 또는 채널';

  @override
  String get chats_messageContact => '연락처에 메시지 보내기';

  @override
  String get chats_noContactsHint => '먼저 연락처를 추가하면 메시지를 보낼 수 있습니다.';

  @override
  String get chats_manageChannels => '채널 관리';

  @override
  String get chats_pin => '맨 위에 고정';

  @override
  String get chats_unpin => '고정 해제';

  @override
  String get chats_pinned => '고정됨';

  @override
  String get chats_markAllReadConfirm => '모든 채팅과 채널을 읽음으로 표시할까요? 되돌릴 수 없습니다.';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => '메시지';

  @override
  String get chats_nothingFound => '결과 없음';

  @override
  String chats_showAll(int count) {
    return '모두 보기 ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return '최신 메시지 $count개를 표시합니다. 더 입력해 검색을 좁히세요.';
  }

  @override
  String get radioStats_dotHint => '상단 바의 점은 무전기가 송신하거나 수신하는 동안 깜박입니다.';

  @override
  String get pathTrace_notAvailableHint => '경로의 노드가 통신 범위를 벗어났거나 꺼져 있을 수 있습니다.';

  @override
  String get settingsSearch_hint => '설정 검색';

  @override
  String get settingsSearch_noResults => '일치하는 설정이 없습니다';

  @override
  String get settingsSearch_wordsNodeName => '내 이름, 사용자 이름, 닉네임, 별명, 이름 바꾸기';

  @override
  String get settingsSearch_wordsRadio => 'LoRa, 주파수, 통신 거리, 프리셋, 전파';

  @override
  String get settingsSearch_wordsTxPower => '송신 출력, 신호 세기, 통신 거리, 전파 세기';

  @override
  String get settingsSearch_wordsLocation => '현재 위치, GPS, 좌표, 내가 어디, 장소';

  @override
  String get settingsSearch_wordsShareLocation =>
      '내 위치 공유, 위치 숨기기, 위치 추적, 내 위치';

  @override
  String get settingsSearch_wordsTelemetry => '센서, 온도, 기온, 배터리, 측정값';

  @override
  String get settingsSearch_wordsAutoAdd => '사람 추가, 새 연락처, 자동 저장, 친구 추가';

  @override
  String get settingsSearch_wordsTheme => '다크 모드, 야간 모드, 라이트 모드, 화면 모드, 외관';

  @override
  String get settingsSearch_wordsColorTheme => '색깔, 색상, 스타일, 배경, 꾸미기';

  @override
  String get settingsSearch_wordsTextSize => '글꼴 크기, 큰 글씨, 글씨 키우기, 확대, 줌';

  @override
  String get settingsSearch_wordsLanguage => '언어 변경, 한국어, 영어, 말';

  @override
  String get settingsSearch_wordsNotifications => '알람, 소리, 음소거, 무음, 진동';

  @override
  String get settingsSearch_wordsImages => '사진, 그림, 이미지, 카메라';

  @override
  String get settingsSearch_wordsBattery => '배터리 퍼센트, 배터리 잔량 오류, 충전, 잔량';

  @override
  String get settingsSearch_wordsUnits => '킬로미터, 마일, 거리, 미터, 피트';

  @override
  String get settingsSearch_wordsOfflineMap => '지도 다운로드, 지도 저장, 인터넷 없이, 데이터 없이';

  @override
  String get settingsSearch_wordsMapType => '위성, 위성 지도, 지도 스타일, 지도 종류, 지형도';

  @override
  String get settingsSearch_wordsFilter => '스팸, 차단, 메시지 숨기기, 광고, 금지어';

  @override
  String get settingsSearch_wordsTranslation => '번역하기, 번역기, 외국어, 메시지 번역';

  @override
  String get settingsSearch_wordsBackup => '데이터 저장, 옮기기, 새 휴대폰, 가져오기, 내보내기';

  @override
  String get settingsSearch_wordsReboot => '다시 시작, 리셋, 멈춤, 먹통, 응답 없음';

  @override
  String get settingsSearch_wordsDelete => '지우기, 제거, 비우기, 초기화';

  @override
  String get settingsSearch_wordsClock => '시계, 시간이 틀림, 날짜, 시간 맞추기';

  @override
  String get settingsSearch_wordsLogs => '문제 신고, 문제 해결, 진단, 오류, 버그';

  @override
  String get settingsSearch_wordsAbout => '앱 버전, 라이선스, 도움말, 정보';

  @override
  String get radioStats_noRepeaters => '최근 30분 동안 없음';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '패킷 $countString개',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => '수신한 리피터';

  @override
  String get repeatersHeard_info =>
      '최근 30분 동안 라디오가 수신한 리피터 (어드버트, 플러딩 패킷, 스캔 응답)';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '리피터 ($countString)';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return '정렬: $order';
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
      other: '패킷 $totalString개 중 $countString개',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first 또는 $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first 외 $count개',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => '어느 것인가요?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return '이 연락처들은 같은 ID($id)를 공유하므로 라디오가 어느 것을 수신했는지 앱에서 알 수 없습니다';
  }

  @override
  String get repeatersHeard_identifyTitle => '리피터 식별';

  @override
  String get repeatersHeard_identifyDescription =>
      '범위 안의 리피터에게 자신을 알리도록 요청합니다. 조용한 리피터도 목록에 표시되고 공유 ID의 이름을 확인할 수 있습니다';

  @override
  String get repeatersHeard_identifySend => '요청 보내기';

  @override
  String get repeatersHeard_identifySent =>
      '요청을 보냈습니다. 응답이 도착하기까지 몇 초 걸릴 수 있습니다.';

  @override
  String get repeatersHeard_sortPackets => '패킷';

  @override
  String get repeatersHeard_sortLastHeard => '마지막 수신';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => '수신한 패킷';

  @override
  String packetsHeard_description(int count) {
    return '최신순. 앱은 최근 $count개를 보관합니다';
  }

  @override
  String get packetsHeard_empty => '라디오가 수신한 패킷이 여기에 표시됩니다';

  @override
  String get packetsHeard_noMatches => '필터와 일치하는 패킷이 없습니다';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 $count개',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 패킷 $count개 표시',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => '패킷';

  @override
  String packetsHeard_listTitle(int count) {
    return '패킷 ($count)';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return '패킷 ($shown/$total)';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return '$minutes분 동안';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return '$duration 동안';
  }

  @override
  String get packetsHeard_duplicates => '중복';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$totalString개 중 $percent%';
  }

  @override
  String get packetsHeard_duplicatesHint => '두 번 이상 수신한 패킷만 표시';

  @override
  String get packetsHeard_averageHops => '평균 홉';

  @override
  String packetsHeard_maxHops(int count) {
    return '최대 $count';
  }

  @override
  String get packetsHeard_perMinute => '분당';

  @override
  String get packetsHeard_average => '평균';

  @override
  String get packetsHeard_types => '유형';

  @override
  String get packetsHeard_tapToFilter => '탭하여 필터';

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
  String get packetsHeard_clearFilter => '필터 지우기';

  @override
  String get packetsHeard_typeAdvert => '어드버트';

  @override
  String get packetsHeard_typeChannelMessage => '채널 메시지';

  @override
  String get packetsHeard_typeChannelData => '채널 데이터';

  @override
  String get packetsHeard_typeDirectMessage => '직접 메시지';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => '경로';

  @override
  String get packetsHeard_typeTrace => '추적';

  @override
  String get packetsHeard_typeRequest => '요청';

  @override
  String get packetsHeard_typeResponse => '응답';

  @override
  String get packetsHeard_typeAnonRequest => '익명 요청';

  @override
  String get packetsHeard_typeControl => '제어';

  @override
  String get packetsHeard_typeMultipart => '멀티파트';

  @override
  String get packetsHeard_typeRaw => '원시';

  @override
  String packetsHeard_typeOther(int number) {
    return '유형 $number';
  }

  @override
  String get packetsHeard_typeUnreadable => '읽을 수 없음';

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
    return '$seconds초';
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
    return '$total회 중 $number번째 수신';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return '중복 $number';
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
  String get packetsHeard_via => '경유';

  @override
  String packetsHeard_moreHops(int count) {
    return '$count개 더';
  }

  @override
  String get packetsHeard_markYours => '내 패킷';

  @override
  String get packetsHeard_markYourScan => '내 스캔';

  @override
  String get packetsHeard_markNew => '신규';

  @override
  String get packetsHeard_markBadSignature => '잘못된 서명';

  @override
  String get packetsHeard_otherChannel => '다른 채널';

  @override
  String packetsHeard_channelHash(String hash) {
    return '채널 $hash';
  }

  @override
  String get packetsHeard_encrypted => '암호화됨';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return '$sender의 이미지 · 부분 $part/$total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return '$sender의 이미지 · 복구 부분';
  }

  @override
  String get packetsHeard_picture => '이미지';

  @override
  String packetsHeard_dataType(String type) {
    return '데이터 유형 $type';
  }

  @override
  String get packetsHeard_confirmsYours => '내 메시지 확인';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '부분 $count개 더',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done/$total홉',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_traceDone => '완료';

  @override
  String get packetsHeard_discoverRequest => '탐색 요청';

  @override
  String get packetsHeard_discoverAnswer => '탐색 응답';

  @override
  String packetsHeard_tag(String tag) {
    return '태그 $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return '나를 수신: $snr';
  }

  @override
  String get packetsHeard_time => '시간';

  @override
  String get packetsHeard_path => '경로';

  @override
  String get packetsHeard_pathZeroHop => '발신자에게서 직접 수신';

  @override
  String get packetsHeard_route => '라우팅';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count홉 남음',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return '지역 $name';
  }

  @override
  String get packetsHeard_regionUnknown => '알 수 없는 지역';

  @override
  String get packetsHeard_regionNowhere => '전달 안 됨';

  @override
  String get packetsHeard_allRegions => '모든 지역';

  @override
  String get packetsHeard_signal => '신호';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => '첫 수신';

  @override
  String get packetsHeard_sentAt => '보낸 시간';

  @override
  String get packetsHeard_compression => '압축';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => '해시';

  @override
  String get packetsHeard_key => '키';

  @override
  String get packetsHeard_name => '이름';

  @override
  String get packetsHeard_location => '위치';

  @override
  String get packetsHeard_locationNotShared => '공유 안 함';

  @override
  String get packetsHeard_signedAt => '서명 시간';

  @override
  String get packetsHeard_snrPerHop => '홉별 SNR';

  @override
  String get packetsHeard_bytes => '바이트';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count바이트',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return '방송 시간 약 $ms ms';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return '방송 시간 약 $seconds초';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': '헤더',
      'transportCodes': '트랜스포트 코드',
      'pathLength': '경로 길이',
      'path': '경로',
      'snrs': 'SNR',
      'destination': '대상',
      'source': '발신',
      'senderKey': '발신자 키',
      'mac': 'MAC',
      'encrypted': '암호화됨',
      'channelHash': '채널 해시',
      'publicKey': '공개 키',
      'timestamp': '타임스탬프',
      'signature': '서명',
      'flags': '플래그',
      'location': '위치',
      'features': '기능',
      'name': '이름',
      'ackCode': 'ACK 코드',
      'multipart': '부분',
      'tag': '태그',
      'authCode': '인증 코드',
      'traceFlags': '플래그',
      'traceRoute': '경로',
      'controlType': '하위 유형',
      'typeFilter': '유형 필터',
      'since': '이후',
      'snr': 'SNR',
      'key': '키',
      'other': '데이터',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': '트랜스포트 플러딩',
      'flood': '플러딩',
      'direct': '직접',
      'other': '트랜스포트 직접',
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
      other: '$count x $width바이트',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    return '$width바이트 ID';
  }

  @override
  String get packetsHeard_decrypted => '복호화됨';

  @override
  String get packetsHeard_signatureValid => '키와 일치';

  @override
  String get packetsHeard_sinceAny => '전체 기간';

  @override
  String get packetsHeard_copyAll => '모두 복사';

  @override
  String packetsHeard_copyValue(String name) {
    return '$name 복사';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return '$name 복사됨';
  }

  @override
  String get packetsHeard_bytesCopied => '패킷 바이트를 복사했습니다';

  @override
  String get packetsHeard_openContact => '연락처 열기';

  @override
  String get packetsHeard_viewPath => '경로 보기';

  @override
  String get radioStats_sectionRepeaters => '감지된 리피터';

  @override
  String get radioStats_settingsSummary => '신호, 패킷, 리피터, 방송 시간';

  @override
  String get radioStats_noReply =>
      '아직 라디오 응답이 없습니다. 라디오 통계에는 컴패니언 펌웨어 v1.11 이상이 필요합니다';

  @override
  String radioStats_signalDescription(String span) {
    return '잡음 수준 및 라디오가 수신한 패킷 ($span)';
  }

  @override
  String radioStats_signalChart(String span) {
    return '잡음 수준 및 패킷 RSSI ($span)';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return '잡음 수준 $min~$max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return '패킷 RSSI $min~$max dBm';
  }

  @override
  String get radioStats_legendNoise => '잡음 수준';

  @override
  String get radioStats_legendPackets => '패킷 RSSI';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String get radioStats_axisNow => '현재';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => '분당 패킷 수';

  @override
  String get radioStats_axisSecondsPerMinute => '분당 방송 시간(초)';

  @override
  String get radioStats_sectionPackets => '최근 패킷';

  @override
  String radioStats_packetsDescription(String span) {
    return '라디오가 수신한 패킷 ($span)';
  }

  @override
  String get radioStats_lastPacket => '마지막 패킷';

  @override
  String radioStats_secondsAgo(int seconds) {
    return '$seconds초 전';
  }

  @override
  String get radioStats_heard => '수신';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes분';
  }

  @override
  String radioStats_packetsChart(String span) {
    return '분당 수신 패킷 수 ($span)';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return '1분 최대: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return '최근 $minutes분 동안 없음';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return '라디오가 수신한 리피터 ($span)';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString개';
  }

  @override
  String get radioStats_timeOnAir => '방송 시간';

  @override
  String radioStats_averageOver(int minutes) {
    return '$minutes분 평균';
  }

  @override
  String get radioStats_averageSinceStart => '시작 이후 평균';

  @override
  String radioStats_airtimeDescription(String span) {
    return '라디오가 송수신에 사용한 시간 ($span)';
  }

  @override
  String get radioStats_sectionSinceStart => '시작 이후 방송 시간';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return '$duration 전 라디오 시작 이후 합계';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return '최근 $minutes분';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return '최근 $seconds초';
  }

  @override
  String get radioStats_accuracyNote =>
      '이 화면이 열려 있을 때 데이터가 가장 자세합니다 (백그라운드의 30초 대신 1초마다 읽음)';

  @override
  String radioStats_airtimeChart(String span) {
    return '분당 방송 시간(초), $span';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return '송신 $tx초, 수신 $rx초';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return '잡음 수준 ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '패킷 $packets개',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => '요청';

  @override
  String telemetry_intervalValue(int seconds) {
    return '$seconds초';
  }

  @override
  String get telemetry_shorterInterval => '간격 줄이기';

  @override
  String get telemetry_longerInterval => '간격 늘리기';

  @override
  String get telemetry_fewerRequests => '요청 줄이기';

  @override
  String get telemetry_moreRequests => '요청 늘리기';

  @override
  String telemetry_valueRange(int min, int max) {
    return '$min~$max 사이의 숫자를 입력하세요';
  }

  @override
  String get telemetry_start => '시작';

  @override
  String get telemetry_stop => '중지';

  @override
  String telemetry_autoProgress(int current, int total) {
    return '요청 $current/$total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return '다음 요청까지 $seconds초';
  }

  @override
  String get telemetry_autoWaiting => '대기 중…';

  @override
  String get telemetry_autoNoReply => '마지막 요청에 응답이 없습니다';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
      one: '1회',
    );
    return '$seconds초마다 $_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return '업데이트: $time';
  }

  @override
  String get telemetry_history => '기록';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time 이후 응답 $count개',
      one: '$time 이후 응답 1개',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo => '그래프는 두 번째 응답부터 표시됩니다';

  @override
  String get telemetry_moreRepliesHint =>
      '그래프는 두 번째 응답부터 표시됩니다. 자동 새로고침을 시작하거나 새로고침하여 응답을 더 모으세요.';

  @override
  String get telemetry_noReplyTitle => '응답 없음';

  @override
  String get telemetry_rememberReplies => '응답 저장';

  @override
  String telemetry_rememberDescription(int count) {
    return '최근 응답 $count개, GPS 포함';
  }

  @override
  String get telemetry_nothingSaved => '아직 저장된 항목 없음';

  @override
  String telemetry_savedSince(int count, String date) {
    return '$count개 저장됨 ($date 이후)';
  }

  @override
  String get telemetry_clearSaved => '저장된 응답 지우기';

  @override
  String get telemetry_clearSavedTitle => '저장된 응답을 지울까요?';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 노드의 저장된 응답 $count개를 삭제합니다.',
      one: '이 노드의 저장된 응답 1개를 삭제합니다.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle => '응답 저장을 중지할까요?';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '끄면 이 노드의 저장된 응답 $count개가 삭제됩니다.',
      one: '끄면 이 노드의 저장된 응답 1개가 삭제됩니다.',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => '끄기';

  @override
  String get telemetry_rangeVisit => '이번 방문';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => '전체';

  @override
  String get telemetry_table => '표';

  @override
  String get telemetry_charts => '그래프';

  @override
  String get telemetry_joinDots => '점 연결';

  @override
  String telemetry_min(String value) {
    return '최소 $value';
  }

  @override
  String telemetry_avg(String value) {
    return '평균 $value';
  }

  @override
  String telemetry_max(String value) {
    return '최대 $value';
  }

  @override
  String get telemetry_visitsNote => '점선은 새 방문을 표시합니다.';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '위치 $count개',
      one: '위치 1개',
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
    return '$label: 응답 $count개, $min~$max, 최근 $latest';
  }

  @override
  String get backupRestore_telemetryHistory => '텔레메트리 기록';
}
