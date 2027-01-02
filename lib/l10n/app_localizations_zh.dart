// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => '联系人';

  @override
  String get nav_channels => '频道';

  @override
  String get nav_map => '地图';

  @override
  String get common_cancel => '取消';

  @override
  String get common_ok => '确定';

  @override
  String get common_connect => '连接';

  @override
  String get common_unknownDevice => '未知设备';

  @override
  String get common_save => '保存';

  @override
  String get common_delete => '删除';

  @override
  String get common_deleteAll => '删除全部';

  @override
  String get common_close => '关闭';

  @override
  String get common_done => '完成';

  @override
  String get common_edit => '编辑';

  @override
  String get common_add => '添加';

  @override
  String get common_settings => '设置';

  @override
  String get common_disconnect => '断开';

  @override
  String get common_connected => '已连接';

  @override
  String get common_disconnected => '已断开';

  @override
  String get common_create => '创建';

  @override
  String get common_continue => '继续';

  @override
  String get common_share => '分享';

  @override
  String get common_copy => '复制';

  @override
  String get common_retry => '重试';

  @override
  String get common_hide => '隐藏';

  @override
  String get common_remove => '移除';

  @override
  String get common_undo => '撤销';

  @override
  String get messageStatus_sent => '发送';

  @override
  String get messageStatus_delivered => '已送达';

  @override
  String get messageStatus_pending => '发送';

  @override
  String get messageStatus_failed => '发送失败';

  @override
  String get messageStatus_repeated => '多次听到';

  @override
  String get messageStatus_failedChannel => '此无线电无法发送这条消息。';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return '还没有从足够多的中继器听到。已重发 $resends 次，共 $maxResends 次。';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return '已发送，但只有 $hops 个中继器（共 $required 个）回传。它可能已经到达你的无线电收不到的范围之外。';
  }

  @override
  String get messageStatus_sentChannel => '已发送。频道不确认送达，因此这只表示你的无线电已发出。';

  @override
  String get messageStatus_sentDirect => '已发送。正在等待联系人确认。';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
      one: '1 次',
    );
    return '重复听到 $_temp0。附近的中继器转发了它。';
  }

  @override
  String get urlImage_enable => '启用URL图片';

  @override
  String get urlImage_possible => '可能是URL图片，请在设置中启用。';

  @override
  String get urlImage_disabledInAppSettings => '已在应用设置中关闭';

  @override
  String get common_reboot => '重启';

  @override
  String get common_loading => '正在加载...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => '自动刷新';

  @override
  String get common_interval => '间隔';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => '蓝牙';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => 'IP地址';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => '端口';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => '需要提供IP地址。';

  @override
  String get tcpErrorPortInvalid => '端口号必须在 1 到 65535 之间。';

  @override
  String get tcpErrorUnsupported => '此平台不支持 TCP 传输。';

  @override
  String get tcpErrorTimedOut => 'TCP 连接超时。';

  @override
  String tcpConnectionFailed(String error) {
    return 'TCP 连接失败：$error';
  }

  @override
  String get usbScreenSubtitle => '选择已检测到的串行设备，并直接连接到您的 MeshCore 节点。';

  @override
  String get usbScreenStatus => '选择一个 USB 设备';

  @override
  String get usbScreenNote => 'USB 串行接口在支持的 Android 设备和桌面平台上处于活动状态。';

  @override
  String get usbScreenEmptyState => '未找到任何 USB 设备。请插入一个，然后刷新。';

  @override
  String get usbScreenEmptyStateAuto => '未找到任何 USB 设备。请插入一个，它会显示在这里。';

  @override
  String get usbErrorPermissionDenied => '拒绝了USB权限。';

  @override
  String get usbErrorDeviceMissing => '所选的USB设备已不再可用。';

  @override
  String get usbErrorInvalidPort => '选择一个有效的USB设备。';

  @override
  String get usbErrorBusy => '还有一个 USB 连接请求正在进行中。';

  @override
  String get usbErrorNotConnected => '没有连接任何USB设备。';

  @override
  String get usbErrorOpenFailed => '未能打开所选的USB设备。';

  @override
  String get usbErrorConnectFailed => '未能连接到所选的USB设备。';

  @override
  String get usbErrorUnsupported => '此平台不支持USB串行通信。';

  @override
  String get usbErrorAlreadyActive => 'USB 连接已建立。';

  @override
  String get usbErrorNoDeviceSelected => '未选择任何 USB 设备。';

  @override
  String get usbErrorPortClosed => 'USB 连接未建立。';

  @override
  String get usbErrorConnectTimedOut => '连接超时。请确保设备已安装 USB 伴侣固件。';

  @override
  String get usbFallbackDeviceName => 'Web 串流设备';

  @override
  String get usbStatus_searching => '正在搜索 USB 设备...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB 连接失败：$error';
  }

  @override
  String get scanner_scanning => '正在搜索设备...';

  @override
  String get scanner_connecting => '正在连接...';

  @override
  String get scanner_disconnecting => '断开连接...';

  @override
  String get scanner_notConnected => '未连接';

  @override
  String scanner_connectedTo(String deviceName) {
    return '已连接到 $deviceName';
  }

  @override
  String get scanner_searchingDevices => '正在搜索 MeshCore 设备...';

  @override
  String get scanner_tapToScan => '点击“扫描”按钮以查找 MeshCore 设备。';

  @override
  String scanner_connectionFailed(String error) {
    return '连接失败：$error';
  }

  @override
  String get scanner_stop => '停止';

  @override
  String get scanner_scan => '扫描';

  @override
  String get scanner_bluetoothOff => '蓝牙已关闭';

  @override
  String get scanner_bluetoothOffMessage => '请开启蓝牙以搜索设备';

  @override
  String get scanner_browserCannotConnect => '此浏览器无法连接无线电';

  @override
  String get scanner_browserCannotConnectMessage =>
      '请在电脑上的 Chrome 或 Edge，或 Android 上的 Chrome 中通过 HTTPS 打开此页面。也可以使用 MeshCore Open 应用。';

  @override
  String get scanner_enableBluetooth => '启用蓝牙';

  @override
  String get scanner_getNodeTitle => '需要新节点吗？';

  @override
  String get scanner_getNodeBody => '钱包大小，运行 MeshCore，双频 GPS，防水，续航 5 天。';

  @override
  String get scanner_getNodeAction => '点此获取';

  @override
  String get scanner_getNodeDisclosure => '推广链接：每次购买都会支持 MeshCore Open。';

  @override
  String get scanner_bluetoothWebUnsupported => '此浏览器或此设备上无法使用蓝牙，请改用 USB 连接。';

  @override
  String get scanner_webNoAnswer =>
      '无线电无响应。请确保其已开机、在通信范围内，且未连接到其他设备。如果它之前曾与此设备配对，请在系统的蓝牙设置中将其移除，然后重试。';

  @override
  String get scanner_webPairingFailed => '配对未完成。请重试，并在系统要求时输入无线电的 PIN 码。';

  @override
  String get scanner_webPickAgain => '浏览器已找不到该无线电。请点击“扫描”并重新选择。';

  @override
  String get device_quickSwitch => '快速切换';

  @override
  String get device_meshcore => '网格核心';

  @override
  String get settings_title => '设置';

  @override
  String get settings_deviceInfo => '设备信息';

  @override
  String get settings_appSettings => '应用设置';

  @override
  String get settings_appSettingsSubtitle => '通知、消息和地图偏好';

  @override
  String get settings_exportData => '导出数据';

  @override
  String get settings_exportSubtitle => '书签和联系人位置';

  @override
  String get backupRestore_title => '备份与恢复';

  @override
  String get backupRestore_backupSubtitle => '将应用数据和无线电设置保存到文件';

  @override
  String get backupRestore_restoreTitle => '恢复备份';

  @override
  String get backupRestore_restoreSubtitle => '从文件加载应用数据和无线电设置';

  @override
  String get backupRestore_backupWarning =>
      '备份可能包含无线电的私钥、频道密钥、消息历史记录、已保存的密码和 API 密钥。请将文件存放在安全的位置。';

  @override
  String get backupRestore_passwordOptional => '可选：设置密码会加密文件。不设置密码时，文件以明文保存。';

  @override
  String get backupRestore_importUnavailable => '请检查密码，或选择受支持的备份文件。';

  @override
  String get backupRestore_unsupportedFile => '该文件不是受支持的备份。';

  @override
  String get backupRestore_restoreInfo => '恢复的项目会替换应用和无线电中的现有内容。大多数项目需要连接无线电。';

  @override
  String get backupRestore_fileHeader => '备份文件';

  @override
  String get backupRestore_chooseFile => '打开文件';

  @override
  String get backupRestore_chooseFileHint => '点按以打开备份文件';

  @override
  String get backupRestore_deviceName => '设备名称';

  @override
  String get backupRestore_privateKey => '私钥（敏感）';

  @override
  String get backupRestore_publicKey => '公钥';

  @override
  String get backupRestore_radioSettings => '无线电设置';

  @override
  String get backupRestore_regions => '区域';

  @override
  String get backupRestore_location => '位置';

  @override
  String get backupRestore_contactSettings => '联系人设置';

  @override
  String get backupRestore_privacySettings => '隐私设置';

  @override
  String get backupRestore_contactsData => '联系人';

  @override
  String get backupRestore_perContactSettings => '每个联系人的设置';

  @override
  String get backupRestore_contactGroups => '联系人分组';

  @override
  String get backupRestore_contactHistory => '联系人历史记录';

  @override
  String get backupRestore_channelsData => '频道';

  @override
  String get backupRestore_channelFilters => '消息过滤设置';

  @override
  String get backupRestore_channelSettings => '频道设置';

  @override
  String get backupRestore_communities => '社区';

  @override
  String get backupRestore_channelHistory => '频道历史记录';

  @override
  String get backupRestore_appSettings => '应用设置';

  @override
  String get backupRestore_ipfsKey => 'IPFS API 密钥（敏感）';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API 密钥（敏感）';

  @override
  String get backupRestore_contacts => '联系人';

  @override
  String get backupRestore_discoveredContacts => '已发现的联系人';

  @override
  String get backupRestore_bookmarks => '书签';

  @override
  String get backupRestore_messages => '消息';

  @override
  String get backupRestore_itemsHeader => '项目';

  @override
  String get backupRestore_selectAll => '全选';

  @override
  String get backupRestore_channels => '频道';

  @override
  String get backupRestore_backup => '创建备份';

  @override
  String get backupRestore_restore => '恢复所选项';

  @override
  String get backupRestore_backupComplete => '备份文件已创建。';

  @override
  String get backupRestore_restoreComplete => '恢复完成。如果恢复了无线电身份，请重新连接。';

  @override
  String get backupRestore_missingModelsTitle => '模型未下载';

  @override
  String get backupRestore_missingModelsMessage => '恢复的设置所选用的模型在此设备上不可用。现在下载吗？';

  @override
  String get backupRestore_downloadModels => '下载模型';

  @override
  String get backupRestore_downloading => '正在下载…';

  @override
  String get backupRestore_cancelDownload => '取消下载';

  @override
  String backupRestore_failed(String error) {
    return '备份操作失败：$error';
  }

  @override
  String get backupRestore_fileTooLarge => '备份文件超过 100 MB 的限制。';

  @override
  String get backupRestore_replaceIdentityTitle => '替换无线电身份？';

  @override
  String get backupRestore_replaceIdentityMessage =>
      '这会替换已连接无线电的私钥并更改其身份。仅在确有此意时继续。';

  @override
  String get backupRestore_confirmRestoreTitle => '恢复所选项目？';

  @override
  String get backupRestore_confirmRestoreMessage =>
      '所选项目会替换应用和无线电中的当前内容。此操作无法撤销。';

  @override
  String get settings_nodeSettings => '节点设置';

  @override
  String get settings_nodeName => '节点名称';

  @override
  String get settings_nodeNameNotSet => '未设置';

  @override
  String get settings_nodeNameHint => '请输入节点名称';

  @override
  String get nodeName_info => '名称每占用 1 字节，频道消息可用空间就少 1 字节。中文字符和表情符号每个占用多个字节。';

  @override
  String get nodeName_messageLength => '消息长度';

  @override
  String get nodeName_channelMessages => '频道消息';

  @override
  String get nodeName_channelMessagesSubtitle => '因名称而减少';

  @override
  String get nodeName_directMessages => '私信';

  @override
  String get nodeName_directMessagesSubtitle => '不受名称影响';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '可用 $count 字节',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '超出上限 $count 字节',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => '节点名称已更新';

  @override
  String get settings_radioSettings => '无线电设置';

  @override
  String get settings_radioSettingsSubtitle => '频率、功率、扩频因子';

  @override
  String get settings_unsavedChangesMessage => '你有尚未保存到无线电的更改。';

  @override
  String get settings_radioSettingsUpdated => '无线电设置已更新';

  @override
  String get settings_radioSettingsNotApplied => '收音机未应用这些设置';

  @override
  String get settings_pathHashModeNotApplied => '无线电设置已应用，但无线电未确认新的路径哈希大小';

  @override
  String get settings_regionSettings => '地区';

  @override
  String get settings_regionSettingsSubtitle => '管理已存储的区域';

  @override
  String get settings_regionEmptyExplanation =>
      '地区可将泛洪消息限制在该区域内的中继器。可从附近的中继器获取，或按名称添加。';

  @override
  String get settings_regionFetchFromRepeaters => '从中继器获取';

  @override
  String get settings_regionDefault => '默认地区';

  @override
  String get settings_regionDefaultSubtitle => '用于未设置自己地区的频道';

  @override
  String get settings_regionDefaultNone => '无';

  @override
  String settings_regionUseRadioDefault(String region) {
    return '电台默认（$region）';
  }

  @override
  String get settings_regionNoRegion => '无地区（不限范围）';

  @override
  String get settings_regionRadioDefault => '电台默认地区';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      '保存在电台上。不指定地区发送的泛洪会使用它，本应用和连接此电台的其他应用都一样。';

  @override
  String get settings_regionRadioDefaultUpdated => '电台默认地区已更新';

  @override
  String get settings_regionRadioDefaultFailed => '无法更新电台默认地区';

  @override
  String get settings_regionManagement_screenTitle => '区域管理';

  @override
  String get settings_regionNameHint => '区域名称';

  @override
  String get settings_regionAddRegion => '增加地区';

  @override
  String get settings_regionFetchRegions => '从中继器获取区域';

  @override
  String get settings_regionFetchRegionsFail => '未发现任何地区';

  @override
  String get settings_regionFetchRegionsAlreadyExists => '该地区已被添加';

  @override
  String get settings_regionName => '地区名称';

  @override
  String get settings_regionDeleted => '区域已删除';

  @override
  String get settings_deleteRegion => '删除区域';

  @override
  String settings_deleteRegionConfirm(String region) {
    return '从 $region 列表中删除？';
  }

  @override
  String get settings_location => '位置';

  @override
  String get settings_locationSubtitle => 'GPS 坐标';

  @override
  String get location_coordinates => '坐标';

  @override
  String get location_coordinatesDescription =>
      '你的节点位置。显示在地图上，并在分享位置时使用。在隐私设置中开启“广播位置”后，也会包含在广播中。';

  @override
  String get location_pickOnMap => '在地图上选择';

  @override
  String get locationPicker_hint => '拖动地图或点击以放置标记。';

  @override
  String get locationPicker_useLocation => '使用此位置';

  @override
  String get settings_locationUpdated => '位置和 GPS 设置已更新';

  @override
  String get settings_locationBothRequired => '请输入经度和纬度';

  @override
  String get settings_locationInvalid => '无效的经度和纬度';

  @override
  String get settings_locationGPSEnable => '启用 GPS';

  @override
  String get settings_locationGPSEnableSubtitle => '通过无线电的 GPS 持续更新位置。';

  @override
  String get settings_locationIntervalSec => '更新间隔（秒）';

  @override
  String get settings_locationIntervalHelper => '60 至 86399 秒';

  @override
  String get settings_locationIntervalInvalid => '间隔时间必须至少为 60 秒，但不超过 86400 秒。';

  @override
  String get settings_latitude => '纬度';

  @override
  String get settings_longitude => '经度';

  @override
  String get settings_contactSettings => '联系人设置';

  @override
  String get settings_contactSettingsSubtitle => '添加联系人的设置';

  @override
  String get settings_privacyMode => '隐私模式';

  @override
  String get settings_privacyModeSubtitle => '在广播中隐藏姓名/位置';

  @override
  String get settings_privacyModeToggle => '切换隐私模式以在广播中隐藏姓名和位置，保护个人信息。';

  @override
  String get settings_privacyModeEnabled => '隐私模式已启用';

  @override
  String get settings_privacyModeDisabled => '隐私模式已关闭';

  @override
  String get settings_privacy => '隐私设置';

  @override
  String get settings_privacySubtitle => '控制要共享的信息';

  @override
  String get settings_privacySettingsDescription => '选择您的设备与他人共享的信息。';

  @override
  String get settings_denyAll => '拒绝所有';

  @override
  String get settings_allowByContact => '按联系人标志允许';

  @override
  String get settings_allowAll => '允许全部';

  @override
  String get settings_telemetryBaseMode => '遥测基础模式';

  @override
  String get settings_telemetryLocationMode => '遥测位置模式';

  @override
  String get settings_telemetryEnvironmentMode => '遥测环境模式';

  @override
  String get settings_telemetryPerContactHint =>
      '要允许特定联系人，请打开其聊天并从菜单中选择“联系人设置”。';

  @override
  String get settings_advertLocation => '广播位置';

  @override
  String get settings_advertLocationSubtitle => '在广播中包含位置';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate => 'GPS 更新时自动发送零跳广播';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      '当 GPS 位置变化时，发送零跳广播（需要在广播中包含位置）。';

  @override
  String get settings_multiAck => '多重ACK';

  @override
  String get settings_multiAckSubtitle =>
      '当确认（ACK）经直连路径返回时，发送 2 次确认，而不是 1 次。更可靠，但会占用更多空中时间。';

  @override
  String get settings_telemetryModeUpdated => '遥测模式已更新';

  @override
  String get settings_actions => '操作';

  @override
  String get settings_deleteAllPaths => '删除所有路径';

  @override
  String get settings_deleteAllPathsSubtitle => '清除应用中所有联系人的路径历史';

  @override
  String get settings_allPathsDeleted => '路径已删除';

  @override
  String get settings_deleteAllTelemetry => '删除所有遥测历史';

  @override
  String get settings_deleteAllTelemetrySubtitle => '删除所有节点已保存的遥测回复';

  @override
  String get settings_allTelemetryDeleted => '遥测历史已删除';

  @override
  String get settings_deleteAllContacts => '删除所有联系人';

  @override
  String get settings_deleteAllContactsSubtitle => '移除无线电上保存的每个联系人';

  @override
  String get settings_deleteAllContactsConfirm =>
      '无线电上的所有联系人及其聊天记录和遥测数据都会被移除，且无法撤销。';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return '正在移除 $done/$total';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已移除 $count 个联系人',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => '联系人已刷新';

  @override
  String get settings_rebootSent => '已发送重启命令。无线电将断开连接。';

  @override
  String get settings_sendAdvertisement => '发送广播';

  @override
  String get settings_sendAdvertisementSubtitle => '立即发送广播';

  @override
  String get settings_advertisementSent => '已发送广播';

  @override
  String get settings_syncTime => '同步时间';

  @override
  String get settings_syncTimeSubtitle => '将设备时钟设置为与手机时间一致';

  @override
  String get settings_timeSent => '时间已发送到无线电';

  @override
  String get settings_radioNoReply => '无线电无响应';

  @override
  String get settings_refreshContacts => '刷新联系人';

  @override
  String get settings_refreshContactsSubtitle => '从设备重新加载联系人列表';

  @override
  String get settings_rebootDevice => '重启设备';

  @override
  String get settings_rebootDeviceSubtitle => '重启 MeshCore 设备';

  @override
  String get settings_rebootDeviceConfirm => '确定要重启设备吗？这将断开与设备的连接。';

  @override
  String get settings_debug => '调试';

  @override
  String get settings_companionDebugLog => '调试日志';

  @override
  String get settings_companionDebugLogSubtitle => 'BLE/TCP/USB 协议、响应和原始数据';

  @override
  String get settings_appDebugLog => '应用调试日志';

  @override
  String get settings_appDebugLogSubtitle => '应用调试消息';

  @override
  String get settings_about => '关于';

  @override
  String get settings_aboutTheApp => '关于应用';

  @override
  String settings_aboutLegalese(String year) {
    return '$year MeshCore 开源项目';
  }

  @override
  String get settings_aboutDescription =>
      '一个开源的 Flutter 客户端，用于 MeshCore LoRa 无线网络设备。';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS 高程数据:Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => '项目';

  @override
  String get about_sourceCode => '源代码';

  @override
  String get about_license => '许可证';

  @override
  String get about_openSourceLicenses => '开源许可证';

  @override
  String get about_credits => '致谢';

  @override
  String get about_contributors => '贡献者';

  @override
  String get settings_infoName => '名称';

  @override
  String get settings_infoStatus => '状态';

  @override
  String get settings_infoBattery => '电池';

  @override
  String get settings_infoPublicKey => '公钥';

  @override
  String get settings_publicKeyCopied => '公钥已复制';

  @override
  String get settings_infoFirmware => '固件';

  @override
  String get settings_presets => '预设';

  @override
  String get settings_radioParameters => '参数';

  @override
  String get settings_presetCustom => '自定义';

  @override
  String get settings_frequency => '频率 (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0 MHz';

  @override
  String get settings_frequencyInvalid => '无效频率范围（150-2500 MHz）';

  @override
  String get settings_bandwidth => '带宽';

  @override
  String get settings_spreadingFactor => '扩频因子';

  @override
  String get settings_codingRate => '编码速率';

  @override
  String get settings_txPower => 'TX 功率 (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min 至 $max dBm';
  }

  @override
  String get settings_txPowerInvalid => '无效的发射功率（0-22 dBm）';

  @override
  String get settings_clientRepeat => '离网中继模式';

  @override
  String get settings_clientRepeatDescription =>
      '允许此设备转发数据包。适用于没有中继器覆盖的地区。\n\n此模式只能使用少数几个特定频率。一旦开启，很可能会与更大范围的网状网络断开连接。所有相互通信的节点必须使用相同的频率、带宽和扩频因子（SF）。只有编码速率（CR）可以不同。';

  @override
  String get settings_clientRepeatSwitch => '中继模式';

  @override
  String get settings_clientRepeatNote =>
      '注意：关闭后将恢复为之前的频率。如果之后无法连接到网状网络，请检查预设/参数。';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return '为离网重复设置的频率：$freq MHz';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      '离网重复通信需要使用 433、869 或 918 兆赫兹的频率。';

  @override
  String settings_error(String message) {
    return '错误：$message';
  }

  @override
  String get appSettings_title => '应用设置';

  @override
  String get appSettings_appearance => '外观';

  @override
  String get appSettings_theme => '主题';

  @override
  String get appSettings_themeSystem => '跟随系统';

  @override
  String get appSettings_themeLight => '浅色';

  @override
  String get appSettings_themeDark => '深色';

  @override
  String get appSettings_colorTheme => '配色主题';

  @override
  String get appSettings_holidayAnimations => '节日消息动画';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      '有人发送节日祝福时，显示蝙蝠、火鸡、圣诞老人或烟花';

  @override
  String get themes_title => '主题';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle => '标准颜色，跟随浅色/深色设置';

  @override
  String get themes_builtIn => '内置';

  @override
  String get themes_holidays => '节日';

  @override
  String get themes_holidayAutoSwitch => '自动切换';

  @override
  String get themes_holidayAutoSwitchSubtitle => '每个节日的主题从节日前 17 天使用到节日当天';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return '已自动启用$holiday主题。节日过后会恢复你自己的主题。';
  }

  @override
  String get themes_holidayAutoAppliedTag => '已自动启用';

  @override
  String get themes_myThemes => '我的主题';

  @override
  String get themes_myThemesEmpty => '选择背景和强调色，制作你自己的主题。';

  @override
  String get themes_create => '创建主题';

  @override
  String get themes_import => '导入主题';

  @override
  String get themes_importHint => '粘贴主题代码';

  @override
  String get themes_importInvalid => '这不是有效的主题代码';

  @override
  String themes_imported(String name) {
    return '已添加主题“$name”';
  }

  @override
  String get themes_customize => '自定义副本';

  @override
  String get themes_copyCode => '复制主题代码';

  @override
  String get themes_codeCopied => '主题代码已复制';

  @override
  String themes_deleteConfirm(String name) {
    return '删除主题“$name”？';
  }

  @override
  String themes_copyName(String name) {
    return '$name 副本';
  }

  @override
  String get themes_newTitle => '新主题';

  @override
  String get themes_editTitle => '编辑主题';

  @override
  String get themes_name => '名称';

  @override
  String get themes_nameRequired => '请为主题起个名字';

  @override
  String get themes_background => '背景';

  @override
  String get themes_backgroundHelp => '深色背景会生成深色主题';

  @override
  String get themes_accent => '强调色';

  @override
  String get themes_accentHelp => '按钮、高亮和你的聊天气泡';

  @override
  String get themes_hexColor => '十六进制颜色';

  @override
  String get themes_preview => '预览';

  @override
  String get themes_previewIncoming => '今晚网络里有人吗？';

  @override
  String get themes_previewOutgoing => '收到，信号很清楚！';

  @override
  String get themes_previewSwitch => '通知';

  @override
  String get themes_lowContrast => '在此背景上很难看清强调色';

  @override
  String get themes_saveAndUse => '保存并使用';

  @override
  String get themes_icons => '图标';

  @override
  String get themes_iconsHelp => '点按图标，可换成其他图标或你自己的图片';

  @override
  String get themes_iconChanged => '已更改';

  @override
  String get themes_iconSend => '发送按钮';

  @override
  String get themes_iconRepeater => '中继器';

  @override
  String get themes_iconRoom => '房间';

  @override
  String get themes_iconSensor => '传感器';

  @override
  String get themes_mapMarkers => '地图标记';

  @override
  String get themes_mapMarkersHelp => '更换地图上节点和你自己的标记';

  @override
  String get themes_iconUsePicture => '使用图片';

  @override
  String get themes_iconReset => '使用默认图标';

  @override
  String get themes_iconPictureFailed => '无法使用该图片';

  @override
  String get themes_exportFile => '导出到文件';

  @override
  String get themes_exportAll => '导出我的主题';

  @override
  String get themes_importFile => '从文件导入';

  @override
  String get themes_pasteCode => '粘贴主题代码';

  @override
  String get themes_exportFailed => '无法导出主题';

  @override
  String themes_importFileResult(int count) {
    return '已导入 $count 个主题';
  }

  @override
  String get themes_importFileNone => '该文件中没有找到主题';

  @override
  String get chatBackground_title => '聊天背景';

  @override
  String get chatBackground_thisChatOnly => '仅用于此聊天';

  @override
  String chatBackground_themeOverrides(String name) {
    return '你的主题“$name”为所有聊天设置了背景。请在该主题中关闭此项，才能使用这里的背景。';
  }

  @override
  String get chatBackground_none => '无';

  @override
  String get chatBackground_picture => '图片';

  @override
  String get chatBackground_choosePicture => '选择图片';

  @override
  String get chatBackground_pictureFailed => '无法使用该图片';

  @override
  String get chatBackground_fade => '淡化';

  @override
  String get themes_chatBackground => '聊天背景';

  @override
  String get themes_chatBackgroundHelp => '显示在没有自己背景的聊天中';

  @override
  String get themes_chatBackgroundEverywhere => '用于所有聊天';

  @override
  String get themes_chatBackgroundEverywhereHelp => '同时会替换单个聊天中设置的背景';

  @override
  String get appSettings_language => '语言';

  @override
  String get appSettings_languageSystem => '跟随系统';

  @override
  String get appSettings_languageEn => '英语';

  @override
  String get appSettings_languageFr => '法语';

  @override
  String get appSettings_languageEs => '西班牙语';

  @override
  String get appSettings_languageDe => '德语';

  @override
  String get appSettings_languagePl => '波兰语';

  @override
  String get appSettings_languageSl => '斯洛文尼亚语';

  @override
  String get appSettings_languagePt => '葡萄牙语（巴西）';

  @override
  String get appSettings_languagePtPt => '葡萄牙语（葡萄牙）';

  @override
  String get appSettings_languageIt => '意大利语';

  @override
  String get appSettings_languageZh => '中文';

  @override
  String get appSettings_languageSv => '瑞典语';

  @override
  String get appSettings_languageNl => '荷兰语';

  @override
  String get appSettings_languageSk => '斯洛伐克语';

  @override
  String get appSettings_languageBg => '保加利亚语';

  @override
  String get appSettings_languageRu => '俄语';

  @override
  String get appSettings_languageUk => '乌克兰语';

  @override
  String get appSettings_languageCs => '捷克语';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 字节';

  @override
  String get repeater_pathHashModeOption1 => '1 - 2 字节';

  @override
  String get repeater_pathHashModeOption2 => '2 - 3 字节';

  @override
  String get repeater_pathHashModeOption3 => '3 - 4 字节';

  @override
  String get settings_pathHashModeHelper =>
      '此无线电发送的泛洪数据包路径中记录的每个节点 ID 的大小：\n\n- 1 字节：256 个唯一 ID，最多 64 跳。\"ab\"。\n- 2 字节：6.5 万个唯一 ID，最多 32 跳。\"ab12\"。\n- 3 字节：1600 万个唯一 ID，最多 21 跳。\"ab12cd\"。\n\nID 越长冲突越少，但固件早于 v1.14 的中继器会丢弃使用 2 字节和 3 字节 ID 的数据包。';

  @override
  String settings_requiresFirmware(String version) {
    return '需要固件 $version 或更高版本';
  }

  @override
  String get appSettings_channelMinHops => '重发频道消息，直到传得足够远';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      '如果消息没有从足够多的中继器回传，就重新发送。会占用更多空中时间。';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return '所需跳数：$count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
      one: '1 次',
    );
    return '最多重发 $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters => '同时统计附近不同的中继器';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '附近 $count 个不同的中继器',
      one: '附近 1 个中继器',
    );
    return '当$_temp0转发该消息时，即使听不到它继续传播，也视为已发送。';
  }

  @override
  String get appSettings_enableMessageTracing => '启用消息追踪';

  @override
  String get appSettings_enableMessageTracingSubtitle => '显示消息的详细路由和时间元数据';

  @override
  String get appSettings_regionOnHopsLine => '在跳数旁显示地区';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      '将频道消息的地区与跳数显示在同一行，而不是在其下方。';

  @override
  String get appSettings_showCompressionIndicator => '压缩标记';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      '在使用 SMAZ 压缩的消息上显示图标。';

  @override
  String get appSettings_notifications => '通知';

  @override
  String get appSettings_enableNotifications => '启用通知';

  @override
  String get appSettings_enableNotificationsSubtitle => '接收消息和广播的通知';

  @override
  String get appSettings_notificationPermissionDenied => '权限被拒绝';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      '已在此浏览器中屏蔽。请在浏览器设置中允许此网站发送通知';

  @override
  String get notificationHint_title => '接收新消息通知';

  @override
  String get notificationHint_body => '浏览器会请求通知权限';

  @override
  String get notificationHint_turnOn => '开启';

  @override
  String get appSettings_notificationsEnabled => '通知已启用';

  @override
  String get appSettings_notificationsDisabled => '通知已关闭';

  @override
  String get appSettings_messageNotifications => '消息通知';

  @override
  String get appSettings_messageNotificationsSubtitle => '收到新消息时显示通知';

  @override
  String get appSettings_batteryOptimization => '后台活动';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      '在电池设置中将 MeshCore Open 设为“不优化”，这样后台也能继续接收消息';

  @override
  String get appSettings_channelMessageNotifications => '频道消息通知';

  @override
  String get appSettings_channelMessageNotificationsSubtitle => '收到频道消息时显示通知';

  @override
  String get appSettings_advertisementNotifications => '广播通知';

  @override
  String get appSettings_advertisementNotificationsSubtitle => '发现新节点时显示通知';

  @override
  String get appLock_title => '应用锁';

  @override
  String get appLock_enable => '锁定 MeshCore Open';

  @override
  String get appLock_enableSubtitle => '打开应用时要求指纹、面容或设备密码';

  @override
  String get appLock_delay => '离开多久后锁定';

  @override
  String get appLock_immediately => '立即';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分钟',
      one: '$count 分钟',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小时',
      one: '$count 小时',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => '解锁';

  @override
  String get appLock_reason => '解锁 MeshCore Open';

  @override
  String get appLock_tooManyAttempts => '尝试次数过多，请稍后再试。';

  @override
  String get appLock_noScreenLock => '请先在此设备上设置屏幕锁定。';

  @override
  String get appLock_systemAndroid => '您的设备可以自行锁定应用。打开其设置';

  @override
  String get appLock_systemIos =>
      '在主屏幕上按住应用图标，然后选择需要面容 ID、触控 ID 或密码。这也会隐藏通知预览。';

  @override
  String get appSettings_messaging => '消息';

  @override
  String get appSettings_clearPathOnMaxRetry => '达到最大重试次数时清除路径';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      '所有发送尝试都失败后，重置联系人已保存的路径';

  @override
  String get appSettings_pathsWillBeCleared => '所有发送尝试失败后将清除路径';

  @override
  String get appSettings_pathsWillNotBeCleared => '路径不会自动清除';

  @override
  String get appSettings_autoRouteRotation => '自动路径轮换';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      '每次直接尝试换一条已知路由。之后的尝试使用 Flood。关闭后保持联系人的当前路径。';

  @override
  String get appSettings_autoRouteRotationEnabled => '自动路径轮换已启用';

  @override
  String get appSettings_autoRouteRotationDisabled => '自动路径轮换已禁用';

  @override
  String get appSettings_maxMessageRetries => '最大消息重试次数';

  @override
  String get appSettings_maxMessageRetriesSubtitle => '在将消息标记为失败之前，允许尝试的次数';

  @override
  String appSettings_directRetries(int count) {
    return '直接尝试：$count';
  }

  @override
  String get appSettings_directRetriesSubtitle => '尝试已知路由的次数。关闭自动路径轮换后仍然可以设置。';

  @override
  String appSettings_floodRetries(int count) {
    return 'Flood 尝试：$count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      '使用 Flood 的次数。Flood 占用更多空中时间。开启轮换时，这些尝试排在直接尝试之后。';

  @override
  String appSettings_loginAttempts(int count) {
    return '登录尝试：$count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle => '登录中继或房间服务器时，放弃前的尝试次数。';

  @override
  String get appSettings_repeatersAndRooms => '中继和房间';

  @override
  String get appSettings_clockSyncAfterLogin => '登录时同步中继时钟';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      '成功登录中继后会发送 clock sync。每个中继仍可选择默认、开或关。';

  @override
  String get appSettings_loginPasswordAutofocus => '聚焦密码框';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      '打开中继或房间登录时，如果密码为空，光标会进入密码框。关闭后，在你点按该框之前对话框保持可见。';

  @override
  String get appSettings_resetRepeaterRoomSettings => '将中继和房间设置重置为默认';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      '恢复这一节的设置。保存在各个中继上的选择保持不变。';

  @override
  String get appSettings_repeaterRoomSettingsReset => '中继和房间设置已重置';

  @override
  String get appSettings_ipfsImageLinks => 'IPFS 提供商配置';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      '通过 IPFS 提供商上传 URL 图片（或文件），并使用默认网关接收';

  @override
  String get appSettings_loadLinkImages => '加载链接中的图片';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      '在消息中显示链接里的图片。加载图片会向托管该图片的网站暴露你的 IP 地址。';

  @override
  String get appSettings_showLinkImagesByDefault => '默认在所有聊天中显示链接图片';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      '在每个聊天中加载链接图片，除非你在该聊天中已将其关闭。这会在每个聊天中向图片托管方暴露你的 IP 地址。';

  @override
  String get appSettings_publicIpfsGateway => '公共网关';

  @override
  String get appSettings_ipfsGatewayDeactivated => '已停用';

  @override
  String get appSettings_ipfsGatewayCustom => '自定义 (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => '上传提供商';

  @override
  String get appSettings_uploadIpfsGateway => '上传网关';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      '用于将图片或文件作为 URL 链接分享的网关。留空则使用 ipfs: 格式，其他客户端可能无法打开。';

  @override
  String get appSettings_uploadIpfsEndpoint => '上传端点';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle => '用于上传文件的 API 端点';

  @override
  String get appSettings_uploadIpfsApiKey => '上传 API 密钥';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      '公共网关用于下载 ipfs: 格式的图片。上传网关用于为已上传的 URL 图片或文件生成分享链接。';

  @override
  String get appSettings_battery => '电池';

  @override
  String get appSettings_batteryChemistry => '电池类型';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return '为每个设备设置 ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst => '请先连接设备';

  @override
  String get appSettings_batteryNmc => '18650 NMC 电池 (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => '磷酸铁锂 (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => '锂聚合物电池 (3.0-4.2V)';

  @override
  String get appSettings_batteryLipoHv => '锂多压电源（3.0-4.35伏）';

  @override
  String get appSettings_batteryLipoCurve => '锂聚合物电池（放电曲线）';

  @override
  String get appSettings_batteryFullReference => '满电参考值';

  @override
  String get appSettings_batteryFullReferenceUnset => '未设置，读数按原样使用';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV 视为 100%';
  }

  @override
  String get appSettings_batteryFullReferenceSet => '使用当前读数';

  @override
  String get appSettings_batteryFullReferenceClearTitle => '清除满电参考值';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      '清除参考值？只有在充满电后才能重新设置。';

  @override
  String get appSettings_mapDisplay => '地图显示';

  @override
  String get appSettings_showRepeaters => '显示转发节点';

  @override
  String get appSettings_showRepeatersSubtitle => '在地图上显示转发节点';

  @override
  String get appSettings_showChatNodes => '显示聊天节点';

  @override
  String get appSettings_showChatNodesSubtitle => '在地图上显示聊天节点';

  @override
  String get appSettings_showOtherNodes => '显示其他节点';

  @override
  String get appSettings_showOtherNodesSubtitle => '在地图上显示其他节点类型';

  @override
  String get appSettings_showOnlineLinks => '显示在线地图连接';

  @override
  String get appSettings_showOnlineLinksSubtitle => '显示在线地图中节点之间的连接线';

  @override
  String get appSettings_useOnlineMapForPaths => '路径使用在线地图';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle => '还原消息路径时使用在线地图中的中继器位置';

  @override
  String get appSettings_timeFilter => '时间过滤器';

  @override
  String get appSettings_timeFilterShowAll => '显示所有节点';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return '显示过去 $hours 小时内的节点';
  }

  @override
  String get appSettings_mapTimeFilter => '地图时间筛选';

  @override
  String get appSettings_showNodesDiscoveredWithin => '显示在此时间段内发现的节点：';

  @override
  String get appSettings_allTime => '所有时间';

  @override
  String get appSettings_lastHour => '过去一小时';

  @override
  String get appSettings_last6Hours => '过去6小时';

  @override
  String get appSettings_last24Hours => '过去24小时';

  @override
  String get appSettings_lastWeek => '上周';

  @override
  String get appSettings_rasterTileSource => '栅格瓦片源';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia 端点';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API 密钥';

  @override
  String get appSettings_stadiaApiKeyRequired => '使用 Stadia Maps 时必需';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return '已配置：$maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      '请输入你的 Stadia Maps API 密钥。该应用会使用它来请求栅格瓦片。';

  @override
  String get appSettings_offlineMapCache => '离线地图缓存';

  @override
  String get appSettings_unitsTitle => '单位';

  @override
  String get appSettings_unitsMetric => '公制（米/公里）';

  @override
  String get appSettings_unitsImperial => '英制 (ft / mi)';

  @override
  String get appSettings_noAreaSelected => '未选择任何区域';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return '已选择区域（缩放 $minZoom - $maxZoom）';
  }

  @override
  String get appSettings_debugCard => '调试';

  @override
  String get appSettings_appDebugLogging => '应用调试日志';

  @override
  String get appSettings_appDebugLoggingSubtitle => '记录应用调试消息以进行故障排除。';

  @override
  String get appSettings_appDebugLoggingEnabled => '调试日志已启用';

  @override
  String get appSettings_appDebugLoggingDisabled => '应用调试日志已禁用';

  @override
  String get contacts_title => '联系人';

  @override
  String get contacts_noContacts => '暂无联系人';

  @override
  String get contacts_contactsWillAppear => '当设备发送广播时，联系人将显示。';

  @override
  String get contacts_unread => '未读';

  @override
  String get contacts_searchContactsNoNumber => '搜索联系人...';

  @override
  String contacts_searchContacts(int number, String str) {
    return '搜索 $number$str 个联系人...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return '搜索 $number$str 收藏...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return '搜索 $number$str 位用户...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return '搜索 $number$str 重复器...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return '搜索 $number$str 房间服务器...';
  }

  @override
  String get contacts_noUnreadContacts => '没有未读内容';

  @override
  String get contacts_noContactsFound => '未找到任何联系人或群聊';

  @override
  String get contacts_storageFull => '节点上的联系人存储已满。在删除联系人之前无法添加新节点。';

  @override
  String get contacts_deleteContact => '删除联系人';

  @override
  String contacts_removeConfirm(String contactName) {
    return '从联系人中移除 $contactName？';
  }

  @override
  String get contacts_removeFromContacts => '从联系人中移除';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName 将移至已发现的联系人。聊天记录和遥测数据将被删除。';
  }

  @override
  String get contacts_keepChatHistory => '保留聊天记录';

  @override
  String get contacts_remove => '移除';

  @override
  String get contacts_removeAutoAddNote =>
      '你的无线电会自动添加此类联系人，因此它下次发送广播时会重新出现。如需保持移除，请在联系人设置中关闭自动添加。';

  @override
  String get contacts_removeFailed => '无线电未确认移除。该联系人未被移除。';

  @override
  String contacts_discoveredNearby(int count) {
    return '附近发现的（$count）';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      '你的无线电能听到但尚未添加的节点会列在“已发现的联系人”中';

  @override
  String get contacts_manageRepeater => '管理转发节点';

  @override
  String get contacts_manageRoom => '管理房间服务器';

  @override
  String get contacts_roomLogin => '服务器登录';

  @override
  String get contacts_openChat => '打开聊天';

  @override
  String get contacts_editGroup => '编辑群聊';

  @override
  String get contacts_deleteGroup => '删除群聊';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return '删除群聊 \"$groupName\"？';
  }

  @override
  String get contacts_newGroup => '新建群聊';

  @override
  String get contacts_moreOptions => '更多选择';

  @override
  String get contacts_searchOpen => '搜索联系人';

  @override
  String get contacts_searchClose => '高级搜索';

  @override
  String get contacts_groupName => '群聊名称';

  @override
  String get contacts_groupNameRequired => '请输入群聊名称';

  @override
  String get contacts_groupNameReserved => '该群组名称已被保留';

  @override
  String contacts_groupAlreadyExists(String name) {
    return '名为 \"$name\" 的群聊已存在';
  }

  @override
  String get contacts_filterContacts => '筛选联系人...';

  @override
  String get contacts_noContactsMatchFilter => '没有符合条件的联系人';

  @override
  String get contacts_noMembers => '暂无成员';

  @override
  String contacts_groupCurrentMembers(int count) {
    return '当前成员（$count）';
  }

  @override
  String get contacts_groupAddContacts => '添加联系人';

  @override
  String contacts_groupRemoveMember(String name) {
    return '将 $name 移出群聊';
  }

  @override
  String contacts_groupAddMember(String name) {
    return '将 $name 加入群聊';
  }

  @override
  String get contacts_lastSeenNow => '刚刚';

  @override
  String get contacts_lastSeenNever => '尚未收到';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '约 $minutes 分钟';
  }

  @override
  String get contacts_lastSeenHourAgo => '约 1 小时';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '约 $hours 小时';
  }

  @override
  String get contacts_lastSeenDayAgo => '约 1 天';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '约 $days 天';
  }

  @override
  String get contact_info => '联系信息';

  @override
  String get contact_settings => '联系人设置';

  @override
  String get contact_telemetry => '遥测数据';

  @override
  String get contact_lastSeen => '最近出现';

  @override
  String get contact_clearChat => '清除聊天记录';

  @override
  String get contact_teleBase => '遥测基站';

  @override
  String get contact_teleBaseSubtitle => '允许共享电池电量和基本遥测数据';

  @override
  String get contact_teleLoc => '遥测位置';

  @override
  String get contact_teleLocSubtitle => '允许共享位置数据';

  @override
  String get contact_teleEnv => '遥测环境';

  @override
  String get contact_teleEnvSubtitle => '允许共享环境传感器数据';

  @override
  String get channels_title => '频道';

  @override
  String get channels_noChannelsConfigured => '未配置任何频道';

  @override
  String get channels_addPublicChannel => '添加公共频道';

  @override
  String get channels_searchChannels => '搜索频道...';

  @override
  String get channels_noChannelsFound => '未找到任何频道';

  @override
  String channels_channelIndex(int index) {
    return '频道 $index';
  }

  @override
  String get channels_public => '公共';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => '私有';

  @override
  String get channels_hashtag => '标签';

  @override
  String get channels_addSectionJoin => '加入现有频道';

  @override
  String get channels_addSectionCreate => '创建新频道';

  @override
  String get channels_dragToReorder => '拖动以重新排序';

  @override
  String get channels_editChannel => '编辑频道';

  @override
  String get channels_notificationSettings => '通知设置';

  @override
  String get channels_notifyAll => '所有消息';

  @override
  String get channels_notifyMentionsOnly => '仅提及';

  @override
  String get channels_notifyNone => '静音';

  @override
  String channels_notificationModeTooltip(String mode) {
    return '通知：$mode';
  }

  @override
  String get channels_muteChannel => '静音频道';

  @override
  String get channels_unmuteChannel => '取消静音频道';

  @override
  String get channels_markRead => '标为已读';

  @override
  String get channels_markedRead => '已将频道标为已读';

  @override
  String get channels_markAllRead => '全部标为已读';

  @override
  String get channels_markAllReadConfirm => '将所有频道标为已读？此操作不可撤销。';

  @override
  String get channels_deleteChannel => '删除频道';

  @override
  String channels_deleteChannelConfirm(String name) {
    return '删除频道 \"$name\"？此操作不可撤销。';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return '无法删除频道 \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return '已删除频道 \"$name\"';
  }

  @override
  String get channels_addChannel => '添加频道';

  @override
  String get channels_channelIndexLabel => '频道索引';

  @override
  String get channels_channelName => '频道名称';

  @override
  String get channels_usePublicChannel => '使用公共频道';

  @override
  String get channels_standardPublicPsk => '标准公共 PSK';

  @override
  String get channels_pskHex => 'PSK (十六进制)';

  @override
  String get channels_generateRandomPsk => '生成随机 PSK';

  @override
  String get channels_enterChannelName => '请输入频道名称';

  @override
  String get channels_pskMustBe32Hex => 'PSK 必须为 32 个十六进制字符';

  @override
  String channels_channelAdded(String name) {
    return '已添加频道 \"$name\"';
  }

  @override
  String channels_editChannelTitle(int index) {
    return '编辑频道 $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat 設定';

  @override
  String get channels_cyr2latSettingsSubheading => '替換清單';

  @override
  String get channels_cyr2latSettingsDscr => '編輯 JSON 字元替換設定檔';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON 替換映射表';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON 格式錯誤：$error';
  }

  @override
  String channels_channelUpdated(String name) {
    return '频道 \"$name\" 已更新';
  }

  @override
  String get settings_cyr2latProfileAdd => '新增 Cyr2Lat 設定檔';

  @override
  String get settings_cyr2latProfileName => '設定檔名稱';

  @override
  String get settings_cyr2latProfileNameEmpty => '設定檔名稱不能為空';

  @override
  String get settings_cyr2latProfileAdded => '設定檔已成功新增';

  @override
  String get settings_cyr2latProfileUpdated => '設定檔已成功更新';

  @override
  String get settings_cyr2latProfileEdit => '編輯 Cyr2Lat 設定檔';

  @override
  String get settings_cyr2latProfileDelete => '刪除 Cyr2Lat 設定檔';

  @override
  String get settings_cyr2latProfileDeleted => '設定檔已成功刪除';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return '您確定要刪除設定檔 \"$name\" 嗎？';
  }

  @override
  String get channels_publicChannelAdded => '已添加公共频道';

  @override
  String get channels_noFreeSlots => '所有频道插槽都已被占用';

  @override
  String get channels_sortBy => '排序方式';

  @override
  String get channels_sortManual => '手动';

  @override
  String get channels_sortAZ => 'A到Z';

  @override
  String get channels_sortLatestMessages => '最新消息';

  @override
  String get channels_sortUnread => '未读';

  @override
  String get channels_createPrivateChannel => '创建私有频道';

  @override
  String get channels_createPrivateChannelDesc => '使用密钥保护。';

  @override
  String get channels_joinPrivateChannel => '加入私有频道';

  @override
  String get channels_joinPrivateChannelDesc => '手动输入密钥。';

  @override
  String get channels_joinPublicChannel => '加入公共频道';

  @override
  String get channels_joinPublicChannelDesc => '任何人都可以加入。';

  @override
  String get channels_joinHashtagChannel => '加入标签频道';

  @override
  String get channels_joinHashtagChannelDesc => '任何人都可以加入标签频道。';

  @override
  String get channels_scanQrCode => '扫描二维码';

  @override
  String get channels_scanQrCodeComingSoon => '即将推出';

  @override
  String get channels_scanQrCodeDesc => '通过二维码加入频道或社区。';

  @override
  String get channels_scanQrInstructions => '将相机对准频道或社区二维码';

  @override
  String get channels_invalidQrCode => '不是 MeshCore 频道或社区二维码';

  @override
  String get channels_qrAddFailed => '无法添加频道或加入社区';

  @override
  String get channels_joinChannelTitle => '加入频道';

  @override
  String channels_joinChannelConfirm(String name) {
    return '将 \"$name\" 添加到你的无线电？';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" 已在你的无线电上';
  }

  @override
  String get channels_enterHashtag => '输入标签';

  @override
  String get channels_hashtagHint => '例如：#团队';

  @override
  String channels_regionSetTo(String region) {
    return '地区：$region';
  }

  @override
  String get channels_regionNotSet => '地区：无';

  @override
  String get channels_regionSelect_Title => '选择一个地区';

  @override
  String get channels_clearRegion => '无碍区域';

  @override
  String get channels_regionDefaultSuffix => '（默认）';

  @override
  String get channels_regionRadioDefaultSuffix => '（电台默认）';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return '此电台会用默认地区发送未指定地区的泛洪：$region。';
  }

  @override
  String get channels_regionSelectExplanation => '此频道的泛洪消息只会由所选地区内的中继器转发。';

  @override
  String get channels_regionEmpty => '还没有地区。';

  @override
  String get channels_manageRegions => '管理地区';

  @override
  String get chat_noMessages => '暂无消息';

  @override
  String get chatSearch_tooltip => '搜索消息';

  @override
  String get chatSearch_hint => '搜索消息';

  @override
  String get chatSearch_close => '关闭搜索';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条结果',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => '没有匹配的消息';

  @override
  String get chatSearch_noResultsHint => '请尝试其他词语或检查拼写';

  @override
  String get chatSearch_jumpFailed => '在聊天中找不到该消息';

  @override
  String get chat_sendMessage => '发送消息';

  @override
  String chat_sendMessageTo(String contactName) {
    return '发送消息给 $contactName';
  }

  @override
  String get chat_sendMessageToStart => '发送消息开始对话';

  @override
  String get chat_originalMessageNotFound => '找不到原始消息';

  @override
  String chat_replyingTo(String name) {
    return '正在回复 $name';
  }

  @override
  String chat_replyTo(String name) {
    return '回复 $name';
  }

  @override
  String get chat_location => '位置';

  @override
  String get chat_typeMessage => '输入消息...';

  @override
  String get chat_futureTimestampWarning => '此消息的时间在未来，发送方的时钟可能有误。已按到达顺序显示。';

  @override
  String chat_messageTooLong(int maxBytes) {
    return '消息过长（最多 $maxBytes 字节）';
  }

  @override
  String get chat_messageCopied => '消息已复制';

  @override
  String get chat_messageDeleted => '消息已删除';

  @override
  String get chat_bookmark => '添加书签';

  @override
  String get chat_removeBookmark => '移除书签';

  @override
  String get chat_showBookmarks => '显示书签';

  @override
  String get bookmarks_title => '书签';

  @override
  String get bookmarks_empty => '没有已加书签的消息';

  @override
  String get bookmarks_channel => '频道';

  @override
  String get bookmarks_contact => '联系人';

  @override
  String get bookmarks_remove => '移除书签';

  @override
  String get bookmarks_removeConfirmTitle => '移除书签';

  @override
  String get bookmarks_removeConfirmMessage => '要从书签中移除此消息吗？';

  @override
  String get bookmarks_removeSelectedConfirmTitle => '移除书签';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return '要从书签中移除 $count 条消息吗？';
  }

  @override
  String get chat_selectMessages => '选择消息';

  @override
  String chat_selectedCount(int count) {
    return '已选择 $count 项';
  }

  @override
  String get chat_selectAll => '全选';

  @override
  String get chat_clearSelection => '取消选择';

  @override
  String get chat_deleteSelectedTitle => '删除消息？';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要从此设备删除 $count 条消息吗？',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已删除 $count 条消息',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 条消息标记为垃圾消息',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 条消息标记为非垃圾消息',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => '正在重试消息';

  @override
  String chat_retryCount(int current, int max) {
    return '重试 $current/$max';
  }

  @override
  String get chat_selectSendAction => '选择发送操作';

  @override
  String get chat_sendGif => '发送 GIF';

  @override
  String get chat_shareMyLocation => '分享我的位置';

  @override
  String get chat_noRadioLocation => '您的电台未设置位置';

  @override
  String get chat_removeGif => '移除 GIF';

  @override
  String get chat_cancelReply => '取消回复';

  @override
  String get chat_sendImageLora => '通过无线电发送低分辨率图片';

  @override
  String get chat_sendImageIpfs => '通过 IPFS 发送图片或文件';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'IPFS 上传失败：$error';
  }

  @override
  String get chat_ipfsUploadNotConfigured => '请先在应用设置中配置 IPFS 上传提供商。';

  @override
  String get chat_ipfsSelectedFileEmpty => '所选文件为空。';

  @override
  String get chat_ipfsEndpointInvalid =>
      'IPFS 上传端点必须是完整的 http:// 或 https:// 地址。请在应用设置中检查。';

  @override
  String get chat_ipfsPinataTokenMissing => 'Pinata 需要 API 密钥或 JWT。请在应用设置中添加。';

  @override
  String get chat_ipfsFilebaseTokenMissing => 'Filebase 需要 API 令牌。请在应用设置中添加。';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Kubo 上传端点必须以 /api/v0/add 结尾。请在应用设置中检查。';

  @override
  String get chat_ipfsLinkNoRoom => '没有足够空间放置图片链接。请缩短消息后重试。';

  @override
  String get chat_ipfsLinkOverLimit => '图片链接已添加，但消息现在太长。请缩短后再发送。';

  @override
  String get chat_imagePickFailed => '无法打开该图片';

  @override
  String get chat_receivedGif => '收到一个GIF';

  @override
  String get chat_reply => '回复';

  @override
  String get chat_resend => '重新发送';

  @override
  String get chat_resendSelectedTitle => '重新发送消息？';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要将选中的 $count 条已发送消息重新发送给此联系人吗？',
      one: '要将选中的 1 条已发送消息重新发送给此联系人吗？',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => '添加表情';

  @override
  String get chat_me => '我';

  @override
  String get reaction_report => '表情反应';

  @override
  String get emojiCategorySmileys => '表情';

  @override
  String get emojiCategoryGestures => '手势';

  @override
  String get emojiCategoryHearts => '爱心';

  @override
  String get emojiCategoryObjects => '物品';

  @override
  String get gifPicker_title => '选择 GIF';

  @override
  String get gifPicker_searchHint => '搜索 GIF...';

  @override
  String get gifPicker_poweredBy => '由 GIPHY 提供';

  @override
  String get gifPicker_noGifsFound => '未找到 GIF';

  @override
  String get gifPicker_failedLoad => '加载 GIF 失败';

  @override
  String get gifPicker_failedSearch => '搜索 GIF 失败';

  @override
  String get gifPicker_noInternet => '无网络连接';

  @override
  String get debugLog_appTitle => '应用调试日志';

  @override
  String get debugLog_bleTitle => 'BLE 调试日志';

  @override
  String get debugLog_copyLog => '复制日志';

  @override
  String get debugLog_clearLog => '清除日志';

  @override
  String get debugLog_copied => '调试日志已复制';

  @override
  String get debugLog_bleCopied => 'BLE 日志已复制';

  @override
  String get debugLog_noEntries => '暂无调试日志';

  @override
  String get debugLog_enableInSettings => '请在设置中启用应用调试日志。';

  @override
  String get debugLog_frames => '帧';

  @override
  String get debugLog_rawLogRx => '原始日志 RX';

  @override
  String get debugLog_noBleActivity => '暂无 BLE 活动';

  @override
  String debugFrame_length(int count) {
    return '帧长度：$count 字节';
  }

  @override
  String debugFrame_command(String value) {
    return '命令：0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => '文本消息：';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- 目标公钥：$pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- 时间戳：$timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- 标志：0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- 文本类型：$type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => '命令行';

  @override
  String get debugFrame_textTypePlain => '纯文本';

  @override
  String debugFrame_text(String text) {
    return '- 文本：“$text”';
  }

  @override
  String get debugFrame_hexDump => '十六进制数据：';

  @override
  String chat_hopsCount(int count) {
    return '$count 跳';
  }

  @override
  String get chat_removePath => '移除路径';

  @override
  String get chat_noPathHistoryYet => '暂无路径历史。\n发送消息以探索路径。';

  @override
  String get chat_pathCleared => '路径已清除。下一条消息将重新路由。';

  @override
  String get chat_fullPath => '完整路径';

  @override
  String get routing_title => '路由';

  @override
  String get routing_modeAuto => '自动';

  @override
  String get routing_modeFlood => '泛洪';

  @override
  String get routing_modeManual => '手动';

  @override
  String get routing_modeDirect => '直连';

  @override
  String get routing_modeAutoHint => '自动选择已知最佳路径，当没有已知路径时，则进行“泛洪”搜索。';

  @override
  String get routing_modeFloodHint => '通过所有中继站进行广播。 这种方式最可靠，但占用更多的时间。';

  @override
  String get routing_modeManualHint => '总是按照您设置的路径进行导航。';

  @override
  String get routing_modeDirectHint => '始终直接发送给该联系人，不经过中继跳。在对方处于无线电范围内时使用。';

  @override
  String get routing_currentRoute => '当前路线';

  @override
  String get routing_directNoHops => '直接连接— 无中继跳';

  @override
  String get routing_noPathYet => '目前还没有找到路径。直到找到路径，才会收到后续消息。';

  @override
  String get routing_floodBroadcast => '通过所有中继器进行广播';

  @override
  String get routing_editPath => '编辑路径';

  @override
  String get routing_forgetPath => '忘记原路';

  @override
  String get routing_knownPaths => '已知的路径';

  @override
  String get routing_knownPathsHint => '点击该路径以切换到它。';

  @override
  String get routing_inUse => '使用中';

  @override
  String get routing_qualityStrong => '强劲的初始阶段';

  @override
  String get routing_qualityGood => '不错的开端';

  @override
  String get routing_qualityFair => '第一次尝试，结果良好';

  @override
  String get routing_qualityWorked => '已完成';

  @override
  String get routing_qualityFlood => '通过泛洪收到';

  @override
  String get routing_qualityUntested => '未经测试';

  @override
  String routing_lastWorked(String when) {
    return '工作于 $when';
  }

  @override
  String get routing_neverWorked => '从未得到证实';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '已送达 $successes，失败 $failures';
  }

  @override
  String get routing_floodDelivery => '泛洪配送';

  @override
  String get pathEditor_title => '构建路径';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count / 64 跳';
  }

  @override
  String get pathEditor_noHops =>
      '目前还没有添加任何跳点。点击下面的“添加”按钮，按顺序添加，或者直接保存，不添加任何跳点。';

  @override
  String get pathEditor_addHops => '按照顺序添加跳点';

  @override
  String get pathEditor_searchRepeaters => '重复搜索';

  @override
  String get pathEditor_advancedHex => '高级：原始十六进制路径';

  @override
  String get pathEditor_hexLabel => '十六进制前缀';

  @override
  String pathEditor_hexHelper(int count) {
    return '每跳使用$count个十六进制字符，用逗号分隔。';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return '无效：$tokens';
  }

  @override
  String get pathEditor_tooManyHops => '最多 64 跳';

  @override
  String get pathEditor_usePath => '请使用此路径';

  @override
  String get pathEditor_removeHop => '去除跳点';

  @override
  String get pathEditor_unknownHop => '未知的重复器';

  @override
  String get chat_pathSavedLocally => '已本地保存，连接设备后可同步。';

  @override
  String get chat_pathDeviceConfirmed => '设备已确认。';

  @override
  String get chat_pathDeviceNotConfirmed => '设备尚未确认。';

  @override
  String get chat_type => '类型';

  @override
  String get chat_path => '路径';

  @override
  String get chat_viewPathOnMap => '在地图上查看路径';

  @override
  String get chat_publicKey => '公钥';

  @override
  String get chat_floodForced => '泛洪（强制）';

  @override
  String get chat_directForced => '直连（强制）';

  @override
  String chat_hopsForced(int count) {
    return '$count 跳（强制）';
  }

  @override
  String get chat_floodAuto => '自动泛洪';

  @override
  String get chat_direct => '直连';

  @override
  String get chat_poiShared => '共享位置';

  @override
  String get contactShare_headerOutgoing => '你分享了一个联系人';

  @override
  String get contactShare_headerIncoming => '分享了一个联系人';

  @override
  String get contactShare_add => '添加联系人';

  @override
  String get contactShare_adding => '正在添加联系人...';

  @override
  String get contactShare_saved => '已保存';

  @override
  String get contactShare_addAgain => '重新添加';

  @override
  String get contactShare_isYou => '这是你自己';

  @override
  String get contactShare_shareAction => '分享联系人';

  @override
  String get contactShare_pickerTitle => '分享联系人';

  @override
  String get contactShare_myContact => '我的联系人';

  @override
  String get contactShare_searchHint => '搜索联系人';

  @override
  String get contactShare_noContacts => '未找到联系人';

  @override
  String contactShare_preview(String name) {
    return '分享的联系人：$name';
  }

  @override
  String contactShare_notification(String name) {
    return '分享了一个联系人：$name';
  }

  @override
  String chat_unread(int count) {
    return '未读：$count';
  }

  @override
  String get chat_markAsUnread => '标记为未读';

  @override
  String get chat_newMessages => '新的消息';

  @override
  String get chat_today => '今天';

  @override
  String get chat_yesterday => '昨天';

  @override
  String get chat_openLink => '打开链接？';

  @override
  String get chat_openLinkConfirmation => '是否使用浏览器打开此链接？';

  @override
  String get chat_open => '打开';

  @override
  String chat_couldNotOpenLink(String url) {
    return '无法打开链接：$url';
  }

  @override
  String get chat_invalidLink => '无效的链接格式';

  @override
  String get map_title => '节点地图';

  @override
  String get map_searchHint => '搜索节点名称或ID';

  @override
  String get map_activity => '活动';

  @override
  String get map_online => '在线';

  @override
  String get map_recent => '最近';

  @override
  String get map_stale => '过时';

  @override
  String get map_visible => '可见';

  @override
  String get map_hidden => '已隐藏';

  @override
  String get map_centerOnNode => '以节点为中心';

  @override
  String get map_centerOnMe => '以我的位置为中心';

  @override
  String get map_details => '详细信息';

  @override
  String map_contactRemoved(String name) {
    return '已从联系人中移除 $name';
  }

  @override
  String get map_noGps => '无 GPS';

  @override
  String get map_noResults => '未找到匹配的节点';

  @override
  String get map_lineOfSight => '视线';

  @override
  String get map_losScreenTitle => '视线';

  @override
  String get map_noNodesWithLocation => '没有包含位置信息的节点';

  @override
  String get map_noNodesLocationHint => '没有最近位置的节点。请放宽时间筛选，或在设置中设置自己的位置。';

  @override
  String get map_nodesNeedGps => '节点需要共享 GPS 坐标才能在地图上显示';

  @override
  String map_nodesCount(int count) {
    return '节点：$count';
  }

  @override
  String map_pinsCount(int count) {
    return '标记：$count';
  }

  @override
  String get map_chat => '聊天';

  @override
  String get map_repeater => '转发节点';

  @override
  String get map_room => '房间';

  @override
  String get map_sensor => '传感器';

  @override
  String get map_pinDm => '标记（私信）';

  @override
  String get map_pinPrivate => '私有';

  @override
  String get map_pinPublic => '公共';

  @override
  String get map_lastSeen => '最后在线';

  @override
  String get map_from => '来自';

  @override
  String get map_source => '来源';

  @override
  String get map_flags => '标志';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => '路径';

  @override
  String get map_location => '位置';

  @override
  String get map_estLocation => '预估位置';

  @override
  String get map_publicKey => '公钥';

  @override
  String get map_publicKeyPrefixHint => 'e.g. ab12';

  @override
  String get map_shareMarkerHere => '在此分享标记';

  @override
  String get map_setAsMyLocation => '设置为我的位置';

  @override
  String get map_pinLabel => '标签';

  @override
  String get map_label => '标签';

  @override
  String get map_labelUpdateHint => '使用与之前相同的标签，将为 MeshCore Open 接收者更新该标记。';

  @override
  String get map_pointOfInterest => '兴趣点';

  @override
  String get map_sendToContact => '发送给联系人';

  @override
  String get map_sendToChannel => '发送到频道';

  @override
  String get map_noChannelsAvailable => '没有可用的频道';

  @override
  String get map_publicLocationShare => '公共位置共享';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return '您即将在 $channelLabel 上分享一个位置。此频道是公开的，任何拥有 PSK 的人都可以看到。';
  }

  @override
  String get map_connectToShareMarkers => '连接设备以共享标记';

  @override
  String get map_filterNodes => '过滤节点';

  @override
  String get map_nodeTypes => '节点类型';

  @override
  String get map_chatNodes => '聊天节点';

  @override
  String get map_repeaters => '转发节点';

  @override
  String get map_otherNodes => '其他节点';

  @override
  String get map_showOnlineLinks => '显示在线地图连接';

  @override
  String get map_showOverlaps => '重复键重叠';

  @override
  String get map_keyPrefix => '关键字前缀';

  @override
  String get map_filterByKeyPrefix => '按关键字前缀筛选';

  @override
  String get map_publicKeyPrefix => '关键字前缀';

  @override
  String get map_markers => '标记';

  @override
  String get map_showSharedMarkers => '显示共享标记';

  @override
  String get map_showGuessedLocations => '显示猜测的节点位置';

  @override
  String get map_clusterNodes => '将附近节点分组';

  @override
  String get map_groupChip => '分组';

  @override
  String get map_clusterNodesSubtitle => '缩小地图时，将附近节点显示为一个带编号的圆圈';

  @override
  String get map_showDiscoveryContacts => '显示发现联系人';

  @override
  String get map_guessedLocation => '猜测的位置';

  @override
  String get map_lastSeenTime => '最后在线时间';

  @override
  String get map_sharedPin => '共享标记';

  @override
  String get map_sharedAt => '已分享';

  @override
  String get map_joinRoom => '加入房间';

  @override
  String get map_manageRepeater => '管理转发节点';

  @override
  String get map_manageServer => '管理服务器';

  @override
  String get map_tapToAdd => '点击节点以添加到路径';

  @override
  String get map_runTrace => '运行路径追踪';

  @override
  String get map_runTraceWithReturnPath => '沿着相同的路径返回';

  @override
  String get map_removeLast => '移除最后一个';

  @override
  String get map_pathTraceCancelled => '路径追踪已取消';

  @override
  String get map_pathTraceAddMoreHint => '点击更多节点以添加跳数，选择追踪的返回方式，然后点击“运行路径追踪”。';

  @override
  String get map_pathTraceModeRoundTrip => '往返';

  @override
  String get map_pathTraceModeRoundTripHint => '追踪经由这些跳发出，并沿原路返回。';

  @override
  String get map_pathTraceModeAsEntered => '按输入顺序';

  @override
  String get map_pathTraceModeAsEnteredHint => '追踪严格按这些跳进行。请自行添加返回你的跳。';

  @override
  String get map_pathTraceViewLast => '查看上次结果';

  @override
  String get manualTrace_menuItem => '按哈希进行路径追踪';

  @override
  String get manualTrace_inputLabel => '中继器哈希';

  @override
  String manualTrace_helper(String example) {
    return '示例：$example。用逗号或空格分隔。';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return '跳数（$count）';
  }

  @override
  String get manualTrace_unknownNode => '未知节点';

  @override
  String get manualTrace_enterHashes => '输入哈希';

  @override
  String get manualTrace_run => '运行路径追踪';

  @override
  String get manualTrace_notConnected => '请连接电台以运行追踪';

  @override
  String get manualTrace_errorInvalidHex => '仅允许十六进制字符（0-9、A-F）';

  @override
  String get manualTrace_errorOddLength => '每个哈希的十六进制字符数必须为偶数，与跳大小一致';

  @override
  String get manualTrace_errorMixedWidths => '所有哈希长度必须相同';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      '哈希必须为 1、2 或 3 字节（2、4 或 6 个十六进制字符）';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return '路径过长（最多 $max 字节）';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      '跳数过多，无法在一次请求中追踪。请减少一些跳，或选择“按输入顺序”。';

  @override
  String get mapCache_title => '离线地图缓存';

  @override
  String get mapCache_selectAreaFirst => '请先选择要缓存的区域';

  @override
  String get mapCache_noTilesToDownload => '此区域没有可下载的瓦片';

  @override
  String get mapCache_downloadTilesTitle => '下载瓦片';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return '这需要下载 $count 个瓦片';
  }

  @override
  String get mapCache_downloadAction => '下载';

  @override
  String mapCache_cachedTiles(int count) {
    return '已缓存 $count 个瓦片';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '已缓存 $downloaded 个瓦片（$failed 个失败）';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => '清除离线缓存';

  @override
  String get mapCache_clearOfflineCachePrompt => '清除所有缓存的地图瓦片';

  @override
  String get mapCache_offlineCacheCleared => '离线缓存已清除';

  @override
  String get mapCache_noAreaSelected => '未选择区域';

  @override
  String get mapCache_cacheArea => '缓存区域';

  @override
  String get mapCache_useCurrentView => '使用当前视图';

  @override
  String get mapCache_zoomRange => '缩放范围';

  @override
  String mapCache_estimatedTiles(int count) {
    return '估计瓦片数：$count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return '已下载 $completed/$total';
  }

  @override
  String get mapCache_downloadTilesButton => '下载瓦片';

  @override
  String get mapCache_clearCacheButton => '清除缓存';

  @override
  String mapCache_failedDownloads(int count) {
    return '下载失败：$count';
  }

  @override
  String get mapCache_cachedTilesLabel => '已缓存瓦片';

  @override
  String get mapCache_cachedTileSummaryLabel => '已缓存瓦片摘要';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return '$source 已禁用离线批量下载。';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return '在此应用配置中，$source 已禁用离线批量下载。';
  }

  @override
  String mapCache_summarySource(String source) {
    return '来源：$source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return '该来源已缓存瓦片：$count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return '所选区域/缩放级别已缓存：$count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return '缓存大小（约）：$size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return '北 $north, 南 $south, 东 $east, 西 $west';
  }

  @override
  String get time_justNow => '刚才';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes分钟前';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours小时前';
  }

  @override
  String time_daysAgo(int days) {
    return '$days天前';
  }

  @override
  String get time_hour => '小时';

  @override
  String get time_hours => '小时';

  @override
  String get time_day => '天';

  @override
  String get time_days => '天';

  @override
  String get time_week => '周';

  @override
  String get time_weeks => '周';

  @override
  String get time_month => '月';

  @override
  String get time_months => '月';

  @override
  String get time_minutes => '分钟';

  @override
  String get time_allTime => '所有时间';

  @override
  String get dialog_disconnect => '断开';

  @override
  String get dialog_disconnectConfirm => '确定要断开与此设备的连接吗？';

  @override
  String get login_repeaterLogin => '转发节点登录';

  @override
  String get login_roomLogin => '房间服务器登录';

  @override
  String get login_password => '密码';

  @override
  String get login_enterPassword => '请输入密码';

  @override
  String get login_showPassword => '显示密码';

  @override
  String get login_hidePassword => '隐藏密码';

  @override
  String get login_savePassword => '保存密码';

  @override
  String get login_savePasswordSubtitle => '密码将保存在此设备上';

  @override
  String get login_repeaterDescription => '输入转发节点密码以访问设置和状态。';

  @override
  String get login_roomDescription => '输入房间服务器密码以访问设置和状态。';

  @override
  String get login_advanced => '高级';

  @override
  String get login_routing => '路由';

  @override
  String get login_routingMode => '路由模式';

  @override
  String get login_autoUseSavedPath => '自动（使用保存的路径）';

  @override
  String get login_forceFloodMode => '强制泛洪模式';

  @override
  String get login_managePaths => '管理路径';

  @override
  String get login_login => '登录';

  @override
  String login_attempt(int current, int max) {
    return '尝试 $current/$max';
  }

  @override
  String login_failed(String error) {
    return '登录失败：$error';
  }

  @override
  String get login_failedMessage => '登录失败。可能是密码错误或无法连接到服务器。';

  @override
  String get common_reload => '重新加载';

  @override
  String get common_clear => '清除';

  @override
  String get common_reset => '重置';

  @override
  String get common_clearSearch => '清除搜索';

  @override
  String get path_currentPathLabel => '当前路径';

  @override
  String get path_noRepeatersFound => '未找到任何转发节点或房间服务器。';

  @override
  String get repeater_management => '转发节点管理';

  @override
  String get room_management => '房间服务器管理';

  @override
  String get repeater_guest => '重复器信息';

  @override
  String get room_guest => '服务器信息';

  @override
  String get repeater_managementTools => '管理工具';

  @override
  String get repeater_guestTools => '访客工具';

  @override
  String get repeater_roleAdmin => '管理员';

  @override
  String get repeater_roleGuest => '访客';

  @override
  String get repeater_status => '状态';

  @override
  String get repeater_statusSubtitle => '查看转发节点状态、统计和邻居';

  @override
  String get repeater_telemetry => '遥测';

  @override
  String get repeater_telemetrySubtitle => '查看传感器和系统状态数据';

  @override
  String get repeater_cli => '命令行';

  @override
  String get repeater_cliSubtitle => '向转发节点发送命令';

  @override
  String get repeater_neighbors => '邻居';

  @override
  String get repeater_neighborsSubtitle => '查看邻居节点（零跳）';

  @override
  String get repeater_settings => '设置';

  @override
  String get repeater_settingsSubtitle => '配置转发节点参数';

  @override
  String get repeater_clockSyncAfterLogin => '登录后，自动同步时钟';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      '默认跟随应用设置里的“中继和房间”。开和关只作用于这个中继。';

  @override
  String get repeater_clockSyncDefault => '默认';

  @override
  String get repeater_clockSyncOn => '开';

  @override
  String get repeater_clockSyncOff => '关';

  @override
  String get repeater_statusTitle => '转发节点状态';

  @override
  String get repeater_routingMode => '路由模式';

  @override
  String get repeater_refresh => '刷新';

  @override
  String get repeater_statusRequestTimeout => '状态请求超时';

  @override
  String repeater_errorLoadingStatus(String error) {
    return '加载状态时出错：$error';
  }

  @override
  String get repeater_systemInformation => '系统信息';

  @override
  String get repeater_battery => '电池';

  @override
  String get repeater_clockAtLogin => '登录时的时钟';

  @override
  String get repeater_uptime => '运行时间';

  @override
  String get repeater_queueLength => '队列长度';

  @override
  String get repeater_debugFlags => '调试标志';

  @override
  String get repeater_radioStatistics => '无线电统计';

  @override
  String get repeater_lastRssi => '上次 RSSI';

  @override
  String get repeater_lastSnr => '上次 SNR';

  @override
  String get repeater_noiseFloor => '底噪';

  @override
  String get repeater_txAirtime => '发送空中时间';

  @override
  String get repeater_rxAirtime => '接收空中时间';

  @override
  String get repeater_chanUtil => '频道利用率';

  @override
  String get repeater_packetStatistics => '数据包统计';

  @override
  String get repeater_sent => '发送';

  @override
  String get repeater_received => '接收';

  @override
  String get repeater_duplicates => '重复';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days天 $hours小时 $minutes分 $seconds秒';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '$hours小时 $minutes分 $seconds秒';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return '总计：$total，泛洪：$flood，直连：$direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return '总计：$total，泛洪：$flood，直连：$direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return '泛洪：$flood，直连：$direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return '总计：$total';
  }

  @override
  String get repeater_settingsTitle => '转发节点设置';

  @override
  String get repeater_basicSettings => '基本设置';

  @override
  String get repeater_repeaterName => '转发节点名称';

  @override
  String get repeater_repeaterNameHelper => '此转发节点的显示名称';

  @override
  String get repeater_adminPassword => '管理员密码';

  @override
  String get repeater_adminPasswordHelper => '完整访问密码';

  @override
  String get repeater_guestPassword => '访客密码';

  @override
  String get repeater_guestPasswordHelper => '只读访问密码';

  @override
  String get repeater_radioSettings => '无线电设置';

  @override
  String get repeater_frequencyMhz => '频率 (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 兆赫';

  @override
  String get repeater_txPower => 'TX 功率';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => '带宽';

  @override
  String get repeater_spreadingFactor => '扩频因子';

  @override
  String get repeater_codingRate => '编码速率';

  @override
  String get repeater_locationSettings => '位置设置';

  @override
  String get repeater_latitude => '纬度';

  @override
  String get repeater_latitudeHelper => '十进制，例如 37.7749';

  @override
  String get repeater_longitude => '经度';

  @override
  String get repeater_longitudeHelper => '十进制，例如 -122.4194';

  @override
  String get repeater_features => '功能';

  @override
  String get repeater_packetForwarding => '数据包转发';

  @override
  String get repeater_packetForwardingSubtitle => '启用转发节点转发数据包';

  @override
  String get repeater_guestAccess => '访客访问';

  @override
  String get repeater_guestAccessSubtitle => '允许访客只读权限';

  @override
  String get repeater_privacyMode => '隐私模式';

  @override
  String get repeater_privacyModeSubtitle => '在广播中隐藏姓名/位置';

  @override
  String get repeater_advertisementSettings => '广播设置';

  @override
  String get repeater_localAdvertInterval => '本地广播间隔';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get repeater_floodAdvertInterval => '泛洪广播间隔';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours 小时';
  }

  @override
  String get repeater_encryptedAdvertInterval => '加密广播间隔';

  @override
  String get repeater_dangerZone => '危险设置';

  @override
  String get repeater_rebootRepeater => '重启转发节点';

  @override
  String get repeater_rebootRepeaterSubtitle => '重启转发节点设备';

  @override
  String get repeater_rebootRepeaterConfirm => '确定要重启此转发节点吗？';

  @override
  String get repeater_regenerateIdentityKey => '重新生成身份密钥';

  @override
  String get repeater_regenerateIdentityKeySubtitle => '生成新的公钥/私钥对';

  @override
  String get repeater_regenerateIdentityKeyConfirm => '这将为转发节点生成新身份，继续吗？';

  @override
  String get repeater_eraseFileSystem => '擦除文件系统';

  @override
  String get repeater_eraseFileSystemSubtitle => '格式化转发节点文件系统';

  @override
  String get repeater_eraseFileSystemConfirm => '警告：此操作将清除转发节点上的所有数据，且无法恢复！';

  @override
  String get repeater_eraseSerialOnly => '擦除功能仅可通过串行控制台使用。';

  @override
  String repeater_commandSent(String command) {
    return '命令已发送：$command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return '发送命令时出错：$error';
  }

  @override
  String get repeater_confirm => '确认';

  @override
  String get repeater_settingsSaved => '设置保存成功';

  @override
  String get repeater_rxGain => '增强的 RX 增益';

  @override
  String get repeater_rxGainHelper => '更高的灵敏度，更大的电流消耗（仅适用于 SX1262/SX1268）';

  @override
  String get repeater_multiAcks => '多重确认';

  @override
  String get repeater_multiAcksSubtitle => '通过多个路径确认消息，以提高传递效率。';

  @override
  String get repeater_networkHealth => '网络健康';

  @override
  String get repeater_loopDetect => '循环检测';

  @override
  String get repeater_loopDetectHelper => '创建看起来像路由环的“泛洪包”';

  @override
  String get repeater_loopDetectOff => '关闭';

  @override
  String get repeater_loopDetectMinimal => '最少';

  @override
  String get repeater_loopDetectModerate => '适度的';

  @override
  String get repeater_loopDetectStrict => '严格';

  @override
  String get repeater_dutyCycle => '工作周期';

  @override
  String get repeater_dutyCycleHelper => '最大可使用的空闲时间百分比';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => '运营商信息';

  @override
  String get repeater_ownerInfoHelper => '此复播器的公共元数据';

  @override
  String get repeater_floodMax => '最大跳数';

  @override
  String get repeater_floodMaxHelper => '一个泛洪包中，最大可以传输的跳数 (0-64)';

  @override
  String get repeater_advancedSettings => '高级';

  @override
  String get repeater_advancedSettingsSubtitle => '高级操作员使用的调节旋钮';

  @override
  String get repeater_pathHashMode => 'ID 哈希大小';

  @override
  String get repeater_pathHashModeHelper =>
      '用于在洪泛路径/环路检测标签中编码此中继器 ID 的字节数。0=1 字节（256 个 ID，最多 64 跳），1=2 字节（65K 个 ID，最多 32 跳），2=3 字节（16M 个 ID，最多 21 跳）。v1.14 之前的固件始终使用 1 字节路径；v1.14 及更新版本可配置为 2 或 3 字节路径。';

  @override
  String get repeater_keySettings => '更改身份密钥';

  @override
  String get repeater_keySettingsSubtitle => '更换公钥/私钥对';

  @override
  String get repeater_prvKey => '私钥';

  @override
  String get repeater_prvKeyHelper => '中继器的新私钥，为一个128位的十六进制字符串。';

  @override
  String get repeater_generatePrvKey => '生成一个随机的密钥对';

  @override
  String get repeater_stopGeneratingPrvKey => '中断密钥对搜索';

  @override
  String get repeater_pubKey => '公钥';

  @override
  String get repeater_pubKeyHelper => '这是与生成的私钥配对的公钥。您不能直接设置此内容。';

  @override
  String get repeater_pubKeyPrefix => '期望的前缀';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return '找到一组以这些十六进制数字开头的公钥。预计尝试次数：$tries';
  }

  @override
  String get repeater_txDelay => '泛洪 TX 延迟';

  @override
  String get repeater_txDelayHelper =>
      '对于泛洪流量，重新传输间隔应设置为包的传输时间（0-2，默认值为0.5）的倍数。 较高的值意味着更少的冲突，但传输速度会变慢。';

  @override
  String get repeater_directTxDelay => '直接的 TX 延迟';

  @override
  String get repeater_directTxDelayHelper =>
      '对于直接（非广播）流量，重新传输间隔应设置为包的传输时间（0-2，默认值为0.3）的倍数。';

  @override
  String get repeater_intThresh => '干扰阈值';

  @override
  String get repeater_intThreshHelper =>
      '将阈值传递给射频信号的噪声水平校准，使其能够拒绝高于该水平的干扰。 0 表示禁用——只有在您在嘈杂频段中看到 RX 错误时才启用。';

  @override
  String get repeater_agcResetInterval => 'AGC 恢复间隔';

  @override
  String get repeater_agcResetIntervalHelper =>
      '为了从失控的增益状态中恢复，应该多久重置收音机的自动增益控制？设置为“秒”，每次重置间隔为4秒。将此选项设置为“0”将禁用周期性重置。';

  @override
  String get repeater_actionsTitle => '行动';

  @override
  String get repeater_sendAdvert => '发送泛洪广播';

  @override
  String get repeater_sendAdvertSubtitle => '向整个网络发送泛洪广播';

  @override
  String get repeater_sendAdvertZeroHop => '发送零跳广播';

  @override
  String get repeater_sendAdvertZeroHopSubtitle => '发送单跳广播（不使用中继）';

  @override
  String get repeater_clockSync => '现在同步时钟';

  @override
  String get repeater_clockSyncSubtitle => '将手机的时间设置为与中继器同步';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action 成功';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action 失败：$error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded => '设置已保存 — 重启发射器以应用';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return '部分设置失败：$failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return '保存设置时出错：$error';
  }

  @override
  String get repeater_refreshRadioSettings => '刷新无线电设置';

  @override
  String get repeater_refreshPrivacyMode => '刷新隐私模式';

  @override
  String get repeater_refreshAll => '全部刷新';

  @override
  String get repeater_settingsNotLoaded => '尚未从此中继器加载设置。';

  @override
  String get repeater_settingsLoadIncomplete => '部分设置无法加载。请使用刷新按钮重试。';

  @override
  String repeater_refreshed(String label) {
    return '$label 已刷新';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return '刷新 $label 时出错';
  }

  @override
  String get repeater_cliTitle => '转发节点命令行';

  @override
  String get repeater_debugNextCommand => '调试下一条命令';

  @override
  String get repeater_commandHelp => '帮助';

  @override
  String get repeater_clearHistory => '清除历史';

  @override
  String get repeater_noCommandsSent => '尚未发送命令';

  @override
  String get repeater_typeCommandOrUseQuick => '输入命令或使用快捷命令';

  @override
  String get repeater_enterCommandHint => '输入命令...';

  @override
  String get repeater_previousCommand => '上一条命令';

  @override
  String get repeater_nextCommand => '下一条命令';

  @override
  String get repeater_enterCommandFirst => '请先输入命令';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI 命令帧';

  @override
  String repeater_cliCommandError(String error) {
    return '错误：$error';
  }

  @override
  String get repeater_cliQuickGetName => '获取名称';

  @override
  String get repeater_cliQuickGetRadio => '获取无线电设置';

  @override
  String get repeater_cliQuickGetTx => '获取 TX';

  @override
  String get repeater_cliQuickNeighbors => '邻居';

  @override
  String get repeater_cliQuickVersion => '版本';

  @override
  String get repeater_cliQuickAdvertise => '发送广播';

  @override
  String get repeater_cliQuickClock => '时钟';

  @override
  String get repeater_cliQuickClockSync => '同步时钟';

  @override
  String get repeater_cliQuickDiscovery => '发现邻居';

  @override
  String get repeater_cliHelpAdvert => '发送广播包';

  @override
  String get repeater_cliHelpReboot => '重启设备。（注意：可能会收到超时错误，属于正常现象）';

  @override
  String get repeater_cliHelpClock => '显示设备当前时间';

  @override
  String get repeater_cliHelpPassword => '设置新的管理员密码';

  @override
  String get repeater_cliHelpVersion => '显示设备版本和固件构建日期';

  @override
  String get repeater_cliHelpClearStats => '重置各种统计数据';

  @override
  String get repeater_cliHelpSetAf => '设置时间因子';

  @override
  String get repeater_cliHelpSetTx => '设置 LoRa 发射功率 (dBm)（重启生效）';

  @override
  String get repeater_cliHelpSetRepeat => '启用或禁用此节点的转发功能';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '（房间服务器）设为“开”则允许空密码登录，但只能读（不能发送）';

  @override
  String get repeater_cliHelpSetFloodMax => '设置最大传入数据包跳数（≥该值则不转发）';

  @override
  String get repeater_cliHelpSetIntThresh => '设置干扰阈值 (dB)，默认14，设为0禁用';

  @override
  String get repeater_cliHelpSetAgcResetInterval => '设置 AGC 重置间隔（秒），设为0禁用';

  @override
  String get repeater_cliHelpSetMultiAcks => '启用或禁用“多重确认”功能';

  @override
  String get repeater_cliHelpSetAdvertInterval => '设置本地广播间隔（分钟），设为0禁用';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval => '设置泛洪广播间隔（小时），设为0禁用';

  @override
  String get repeater_cliHelpSetGuestPassword => '设置/更新访客密码';

  @override
  String get repeater_cliHelpSetName => '设置广播名称';

  @override
  String get repeater_cliHelpSetLat => '设置广播纬度（十进制）';

  @override
  String get repeater_cliHelpSetLon => '设置广播经度（十进制）';

  @override
  String get repeater_cliHelpSetRadio => '完全重设无线电参数并保存，需重启生效';

  @override
  String get repeater_cliHelpSetRxDelay => '（实验性）设置接收延迟基数，设为0禁用';

  @override
  String get repeater_cliHelpSetTxDelay => '通过因子和随机时隙延迟泛洪数据包转发，降低冲突';

  @override
  String get repeater_cliHelpSetDirectTxDelay => '同 txdelay，用于直连模式数据包';

  @override
  String get repeater_cliHelpSetBridgeEnabled => '启用/禁用桥接';

  @override
  String get repeater_cliHelpSetBridgeDelay => '设置桥接转发延迟';

  @override
  String get repeater_cliHelpSetBridgeSource => '选择桥接器转发接收或发送的数据包';

  @override
  String get repeater_cliHelpSetBridgeBaud => '设置 RS232 桥接串口波特率';

  @override
  String get repeater_cliHelpSetBridgeSecret => '设置 ESPNOW 桥接密钥';

  @override
  String get repeater_cliHelpSetAdcMultiplier => '设置电池电压校正系数（特定板支持）';

  @override
  String get repeater_cliHelpTempRadio => '临时设置无线电参数指定分钟，之后恢复（不保存）';

  @override
  String get repeater_cliHelpSetPerm => '修改 ACL，权限位：0访客、1只读、2读写、3管理员';

  @override
  String get repeater_cliHelpGetBridgeType => '支持桥接模式：RS232、ESPNOW';

  @override
  String get repeater_cliHelpLogStart => '开始记录数据包到文件系统';

  @override
  String get repeater_cliHelpLogStop => '停止记录数据包';

  @override
  String get repeater_cliHelpLogErase => '删除所有记录的数据包';

  @override
  String get repeater_cliHelpNeighbors => '显示零跳广播收到的其他转发节点列表';

  @override
  String get repeater_cliHelpNeighborRemove => '从邻居列表删除第一个匹配项（通过公钥前缀）';

  @override
  String get repeater_cliHelpRegion => '（仅串口）列出所有定义区域及当前泛洪权限';

  @override
  String get repeater_cliHelpRegionLoad => '特殊多命令调用，以空行结束';

  @override
  String get repeater_cliHelpRegionGet => '搜索指定前缀的区域';

  @override
  String get repeater_cliHelpRegionPut => '添加或更新区域定义';

  @override
  String get repeater_cliHelpRegionRemove => '删除指定区域定义';

  @override
  String get repeater_cliHelpRegionAllowf => '为区域设置“泛洪”权限';

  @override
  String get repeater_cliHelpRegionDenyf => '移除区域的“泛洪”权限';

  @override
  String get repeater_cliHelpRegionHome => '返回当前“主区域”（预留）';

  @override
  String get repeater_cliHelpRegionHomeSet => '设置“主”区域';

  @override
  String get repeater_cliHelpRegionSave => '保存区域列表到存储';

  @override
  String get repeater_cliHelpGps => '显示 GPS 状态';

  @override
  String get repeater_cliHelpGpsOnOff => '切换 GPS 电源';

  @override
  String get repeater_cliHelpGpsSync => '将节点时间与 GPS 同步';

  @override
  String get repeater_cliHelpGpsSetLoc => '将节点坐标设为 GPS 坐标并保存';

  @override
  String get repeater_cliHelpGpsAdvert => '设置位置广播配置：none/share/prefs';

  @override
  String get repeater_cliHelpGpsAdvertSet => '设置广播位置配置';

  @override
  String get repeater_commandsListTitle => '命令列表';

  @override
  String get repeater_commandsListNote => '注意：多数 set 命令也有对应的 get 命令';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => '无效频率（150-2500 MHz）';

  @override
  String get repeater_txPowerRangeHelper => '-9 至 30 dBm';

  @override
  String get repeater_recvErrors => '接收错误';

  @override
  String get room_postsStored => '帖子';

  @override
  String get room_postsPushed => '已推送的帖子';

  @override
  String get repeater_cliRegionLoadActive =>
      '区域加载模式：每行发送一个区域名称，并用空格缩进表示其位于父级之下（在名称后添加 F 可允许泛洪）。每行不会有回复。发送空行以结束，然后发送“region save”以保存结果。';

  @override
  String get repeater_cliRegionLoadHint => '区域行，或留空以结束';

  @override
  String get repeater_cliRegionLoadEnd => '（区域加载结束）';

  @override
  String get repeater_cliHelpRegionDef =>
      '在一条命令中定义一条区域链：每个名称都添加在上一个名称之下；“name,parent”会添加该名称，然后在指定的父级下继续。回复区域列表。';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      '设置转发无区域范围的泛洪数据包时的最大跳数(0-64)。';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert => '设置转发泛洪广播包时的最大跳数(0-64)。';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped => '显示无区域范围的泛洪数据包的最大跳数。';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert => '显示泛洪广播包的最大跳数。';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      '切换 LoRa 前端模块的 RX 增益（LNA）。不支持此功能的板卡会回复“Error: unsupported”。';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      '切换 LoRa 前端模块的 TX 增益（PA）。不支持此功能的板卡会回复“Error: unsupported”。';

  @override
  String get repeater_cliHelpGetRadioFemRxGain => '显示 LoRa 前端模块的 RX 增益是否已开启。';

  @override
  String get repeater_cliHelpGetRadioFemTxGain => '显示 LoRa 前端模块的 TX 增益是否已开启。';

  @override
  String get repeater_bridgeNote => '仅支持带有桥接功能（RS232 或 ESP-NOW）的固件。';

  @override
  String get repeater_general => '通用';

  @override
  String get repeater_settingsCategory => '设置';

  @override
  String get repeater_bridge => '桥接';

  @override
  String get repeater_logging => '日志';

  @override
  String get repeater_neighborsRepeaterOnly => '邻居（仅转发节点）';

  @override
  String get repeater_regionManagementRepeaterOnly => '区域管理（仅转发节点）';

  @override
  String get repeater_regionNote => '区域命令用于管理区域定义和权限';

  @override
  String get repeater_gpsManagement => 'GPS 管理';

  @override
  String get repeater_gpsNote => 'GPS 命令用于位置相关任务';

  @override
  String get repeater_getCategory => '获取值';

  @override
  String get repeater_powerMgmt => '电源管理';

  @override
  String get repeater_sensors => '传感器';

  @override
  String get repeater_cliHelpPowerOff => '关闭设备。（不应有任何响应）';

  @override
  String get repeater_cliHelpClkReboot => '将时钟重置为已知的时间点，并重启设备。';

  @override
  String get repeater_cliHelpAdvertZeroHop => '发送无中继广播（仅限于邻居）。';

  @override
  String get repeater_cliHelpStartOta => '在支持的板上启动通过空中进行固件更新。';

  @override
  String get repeater_cliHelpTime => '将设备时钟设置为给定的 Unix 纪元秒。时钟不能倒退。';

  @override
  String get repeater_cliHelpBoard => '显示制造商/硬件标识。';

  @override
  String get repeater_cliHelpDiscoverNeighbors => '向附近的邻居发送节点发现请求。（仅限中继器）';

  @override
  String get repeater_cliHelpPowersaving => '显示节能模式是否已开启或已关闭。';

  @override
  String get repeater_cliHelpPowersavingOnOff => '启用或禁用节能模式（如果支持）。';

  @override
  String get repeater_cliHelpErase => '（仅适用于序列模式）格式化设备的文件系统。清除所有设置和联系人。';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      '设定允许的最大传输时段百分比（1-100）。内部调整空闲时间因子。';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '（仅适用于序列号）替换设备身份私钥。需要重启才能应用。生成一个新的公钥。';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '（仅适用于 SX126x 芯片） 启用增强型 RX 增益，以在较高电流下提高灵敏度。';

  @override
  String get repeater_cliHelpSetOwnerInfo => '设置广播中包含的联系人信息字符串。使用 \'|\' 作为换行符。';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      '设置路径哈希模式。 0 = 传统模式，1 = 标准模式，2 = 严格模式。 影响路由路径的匹配方式。';

  @override
  String get repeater_cliHelpSetLoopDetect => '设置路由环检测的灵敏度：关闭、低、中、或高。';

  @override
  String get repeater_cliHelpSetFreq =>
      '（仅限串行模式）快速设置频率。需要重启。 建议使用“设置收音机参数”功能，以便设置完整的收音机参数。';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '（仅适用于 ESPNow 桥）设置桥使用的 WiFi 频道（1-14）。';

  @override
  String get repeater_cliHelpGetName => '显示配置的节点名称。';

  @override
  String get repeater_cliHelpGetRole => '显示固件的功能（如：中继器、房间服务器等）。';

  @override
  String get repeater_cliHelpGetPublicKey => '显示设备的公钥。';

  @override
  String get repeater_cliHelpGetPrvKey => '（仅适用于序列号）显示设备的私钥。请将其视为机密信息。';

  @override
  String get repeater_cliHelpGetRepeat => '显示数据包转发（作为中继器）是否已启用或已禁用。';

  @override
  String get repeater_cliHelpGetTx => '显示当前的发射功率（以dBm为单位）。';

  @override
  String get repeater_cliHelpGetFreq => '显示配置的射频频率（以兆赫兹为单位）。';

  @override
  String get repeater_cliHelpGetRadio => '显示完整的无线电参数：频率、带宽、扩频因子、编码速率。';

  @override
  String get repeater_cliHelpGetRadioRxGain => '（仅适用于 SX126x 模块）显示 RX 放大器的状态。';

  @override
  String get repeater_cliHelpGetAf => '显示当前的空闲时间系数。';

  @override
  String get repeater_cliHelpGetDutyCycle => '显示当前允许的占空比（以百分比表示）。';

  @override
  String get repeater_cliHelpGetIntThresh => '显示信道干扰阈值（以dB为单位）。';

  @override
  String get repeater_cliHelpGetAgcResetInterval => '显示 AGC 重置的间隔时间（以秒为单位）。';

  @override
  String get repeater_cliHelpGetMultiAcks => '显示双重确认模式是否已启用（1）或已禁用（0）。';

  @override
  String get repeater_cliHelpGetAllowReadOnly => '显示是否允许访客仅限查看权限。';

  @override
  String get repeater_cliHelpGetAdvertInterval => '显示本地广播的时间间隔，单位为分钟。';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval => '显示泛洪广播的播放时间间隔，以小时为单位。';

  @override
  String get repeater_cliHelpGetGuestPassword => '显示已配置的访客密码。';

  @override
  String get repeater_cliHelpGetLat => '显示已配置的纬度。';

  @override
  String get repeater_cliHelpGetLon => '显示已配置的经度。';

  @override
  String get repeater_cliHelpGetRxDelay => '显示 rxdelay 的基本值。';

  @override
  String get repeater_cliHelpGetTxDelay => '显示泛洪模式下的传输延迟系数。';

  @override
  String get repeater_cliHelpGetDirectTxDelay => '显示直接模式下的时延系数。';

  @override
  String get repeater_cliHelpGetFloodMax => '显示最大泛洪跳数。';

  @override
  String get repeater_cliHelpGetOwnerInfo => '显示所有者的联系信息。';

  @override
  String get repeater_cliHelpGetPathHashMode => '显示哈希模式（0/1/2）。';

  @override
  String get repeater_cliHelpGetLoopDetect => '显示循环检测的灵敏度。';

  @override
  String get repeater_cliHelpGetAcl => '（仅适用于序列号）列出复用器上的访问控制条目。';

  @override
  String get repeater_cliHelpGetBridgeEnabled => '显示桥是否已启用。';

  @override
  String get repeater_cliHelpGetBridgeDelay => '显示桥梁延迟的时间，单位为毫秒。';

  @override
  String get repeater_cliHelpGetBridgeSource => '显示桥接设备是否接收或发送 RX 或 TX 类型的数据包。';

  @override
  String get repeater_cliHelpGetBridgeBaud => '（仅限 RS232 桥）显示桥的波特率。';

  @override
  String get repeater_cliHelpGetBridgeChannel => '（仅适用于 ESPNow 桥）显示桥的 WiFi 通道。';

  @override
  String get repeater_cliHelpGetBridgeSecret => '（仅适用于 ESPNow 桥）显示桥的共享密钥。';

  @override
  String get repeater_cliHelpGetBootloaderVer => '（仅适用于NRF52）显示引导程序版本。';

  @override
  String get repeater_cliHelpGetAdcMultiplier => '显示 ADC 乘数（电池电压缩放）。';

  @override
  String get repeater_cliHelpGetPwrMgtSupport => '报告董事会是否支持电源管理功能。';

  @override
  String get repeater_cliHelpGetPwrMgtSource => '显示当前的电源：外部电源或电池。';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason => '显示最近的重置和关闭原因。';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv => '显示启动时的电池电压，单位为毫伏 (mV)。';

  @override
  String get repeater_cliHelpSensorGet => '通过按键读取自定义传感器设置。';

  @override
  String get repeater_cliHelpSensorSet => '编写自定义传感器设置。';

  @override
  String get repeater_cliHelpSensorList => '列出所有自定义传感器设置，并按可选的起始索引进行分页显示。';

  @override
  String get repeater_cliHelpRegionDefault => '显示当前默认的区域范围。';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      '设置默认的区域范围。使用 \"<null>\" 可以清除。';

  @override
  String get repeater_cliHelpRegionListAllowed => '列出允许泛洪交通的区域。';

  @override
  String get repeater_cliHelpRegionListDenied => '列出禁止泛洪交通的区域。';

  @override
  String get repeater_cliHelpStatsPackets => '（仅显示序列信息）显示数据包级别的统计信息。';

  @override
  String get repeater_cliHelpStatsRadio => '（仅显示序列信息）显示收音机相关统计数据。';

  @override
  String get repeater_cliHelpStatsCore => '（仅显示序列号）显示核心固件统计信息。';

  @override
  String get telemetry_receivedData => '接收到的遥测数据';

  @override
  String get telemetry_requestTimeout => '遥测请求超时';

  @override
  String get telemetry_noData => '暂无遥测数据';

  @override
  String get telemetryProfile_title => '遥测标签';

  @override
  String telemetryProfile_activeLabel(String name) {
    return '标签：$name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return '固件：$version';
  }

  @override
  String get telemetryProfile_firmwareUnknown => '尚未读取固件版本。管理员登录后会读取。';

  @override
  String get telemetryProfile_automatic => '自动';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return '与此固件匹配：$name';
  }

  @override
  String get telemetryProfile_automaticNoMatch => '没有与此固件匹配的配置';

  @override
  String get telemetryProfile_none => '无';

  @override
  String get telemetryProfile_noneSubtitle => '普通通道标签';

  @override
  String get telemetryProfile_empty => '还没有标签配置：请打开文件或粘贴 JSON';

  @override
  String get telemetryProfile_importFile => '打开文件';

  @override
  String telemetryProfile_importFailed(String error) {
    return '无法导入：$error';
  }

  @override
  String get telemetryProfile_exportFile => '保存文件';

  @override
  String telemetryProfile_saved(String file) {
    return '已保存 $file';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return '无法保存：$error';
  }

  @override
  String get telemetryProfile_import => '粘贴 JSON';

  @override
  String get telemetryProfile_importHint => '粘贴遥测标签配置（JSON）';

  @override
  String telemetryProfile_imported(String name) {
    return '已导入 $name';
  }

  @override
  String get telemetryProfile_export => '复制 JSON';

  @override
  String telemetryProfile_exported(String name) {
    return '已将 $name 复制为 JSON';
  }

  @override
  String get telemetryProfile_importedTag => '已导入';

  @override
  String get telemetryProfile_remove => '删除导入的配置';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power（传感器发送 $reported W）';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return '频道 $channel';
  }

  @override
  String get telemetry_batteryLabel => '电池';

  @override
  String get telemetry_voltageLabel => '电压';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU 温度';

  @override
  String get telemetry_temperatureLabel => '温度';

  @override
  String get telemetry_currentLabel => '电流';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / ${volts}V';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '$volts伏';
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
  String get telemetry_digitalInputLabel => '数字输入';

  @override
  String get telemetry_digitalOutputLabel => '数字输出';

  @override
  String get telemetry_analogInputLabel => '模拟输入';

  @override
  String get telemetry_analogOutputLabel => '模拟输出';

  @override
  String get telemetry_genericLabel => '通用传感器';

  @override
  String get telemetry_luminosityLabel => '照度';

  @override
  String get telemetry_presenceLabel => '存在检测';

  @override
  String get telemetry_humidityLabel => '湿度';

  @override
  String get telemetry_accelerometerLabel => '加速度计';

  @override
  String get telemetry_pressureLabel => '气压';

  @override
  String get telemetry_altitudeLabel => '高度';

  @override
  String get telemetry_frequencyLabel => '频率';

  @override
  String get telemetry_percentageLabel => '百分比';

  @override
  String get telemetry_concentrationLabel => '浓度';

  @override
  String get telemetry_powerLabel => '功率';

  @override
  String get telemetry_distanceLabel => '距离';

  @override
  String get telemetry_energyLabel => '能量';

  @override
  String get telemetry_directionLabel => '方向';

  @override
  String get telemetry_timeLabel => '时间';

  @override
  String get telemetry_gyrometerLabel => '陀螺仪';

  @override
  String get telemetry_colourLabel => '颜色';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => '开关';

  @override
  String get telemetry_polylineLabel => '折线';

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
  String get telemetry_error => '无法获取数据';

  @override
  String get neighbors_receivedData => '已接收邻居信息';

  @override
  String get neighbors_requestTimedOut => '邻居请求超时';

  @override
  String neighbors_errorLoading(String error) {
    return '加载邻居时出错：$error';
  }

  @override
  String get neighbors_repeatersNeighbors => '转发节点的邻居';

  @override
  String get neighbors_noData => '暂无邻居信息';

  @override
  String neighbors_unknownContact(String pubkey) {
    return '未知 $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return '听到：$time前';
  }

  @override
  String get neighbors_tabList => '列表';

  @override
  String get neighbors_tabMap => '地图';

  @override
  String get neighbors_discoverTooltip => '发送发现请求';

  @override
  String get neighbors_discoverySent => '已向中继器发送发现请求。';

  @override
  String neighbors_discoveryFailed(String error) {
    return '发现失败：$error';
  }

  @override
  String get neighbors_eraseTooltip => '清除所有邻居';

  @override
  String get neighbors_eraseConfirm => '这将移除中继器上的所有邻居。收到广播后它们会重新出现。';

  @override
  String get neighbors_erased => '已清除所有邻居。';

  @override
  String neighbors_eraseFailed(String error) {
    return '清除邻居失败：$error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '已获取 $fetched/$total';
  }

  @override
  String get neighbors_retryRemaining => '重试剩余项';

  @override
  String get neighbors_mapNoNeighborLocations => '没有带位置的邻居可显示在地图上。';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '已隐藏 $count 个没有位置的邻居。';
  }

  @override
  String get channelPath_title => '数据包路径';

  @override
  String get channelPath_viewMap => '查看地图';

  @override
  String get channelPath_otherObservedPaths => '其他观察到的路径';

  @override
  String get channelPath_repeaterHops => '转发节点跳数';

  @override
  String get channelPath_noHopDetails => '此数据包未提供详细信息';

  @override
  String get channelPath_tooLongForRoute => '这条消息太长，无线电无法报告其路径。';

  @override
  String get channelPath_loadingOnlineMap => '正在从在线地图加载中继器位置...';

  @override
  String get channelPath_messageDetails => '消息详情';

  @override
  String get channelPath_senderLabel => '发送者';

  @override
  String get channelPath_timeLabel => '时间';

  @override
  String get channelPath_repeatsLabel => '重复';

  @override
  String channelPath_pathLabel(int index) {
    return '路径 $index';
  }

  @override
  String get channelPath_observedLabel => '观察到的';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return '观察到的路径 $index • $hops';
  }

  @override
  String get channelPath_noLocationData => '无位置信息';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => '未知';

  @override
  String get channelPath_floodPath => '泛洪';

  @override
  String get channelPath_directPath => '直连';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 / $total 跳';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed / $total 跳';
  }

  @override
  String get channelPath_mapTitle => '路径地图';

  @override
  String get channelPath_noRepeaterLocations => '此路径上没有可用的转发节点位置信息';

  @override
  String channelPath_primaryPath(int index) {
    return '路径 $index（主要）';
  }

  @override
  String get channelPath_pathLabelTitle => '路径';

  @override
  String get channelPath_observedPathHeader => '观察到的路径';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable => '此数据包暂无详细信息';

  @override
  String get channelPath_unknownRepeater => '未知转发节点';

  @override
  String get community_title => '社区';

  @override
  String get community_create => '创建社区';

  @override
  String get community_createDesc => '创建新社区并通过二维码分享。';

  @override
  String get community_join => '加入';

  @override
  String get community_joinTitle => '加入社区';

  @override
  String community_joinConfirmation(String name) {
    return '是否加入社区 \"$name\"？';
  }

  @override
  String get community_scanQr => '扫描社区二维码';

  @override
  String get community_scanInstructions => '将摄像头对准社区的二维码';

  @override
  String get community_showQr => '显示二维码';

  @override
  String get community_publicChannel => '社区公共频道';

  @override
  String get community_hashtagChannel => '社区标签频道';

  @override
  String get community_name => '社区名称';

  @override
  String get community_enterName => '请输入社区名称';

  @override
  String community_created(String name) {
    return '社区 \"$name\" 已创建';
  }

  @override
  String community_joined(String name) {
    return '已加入社区 \"$name\"';
  }

  @override
  String get community_qrTitle => '分享社区';

  @override
  String community_qrInstructions(String name) {
    return '扫描此二维码加入 \"$name\"';
  }

  @override
  String get community_hashtagPrivacyHint => '仅社区成员可加入社区标签频道。';

  @override
  String get community_invalidQrCode => '无效的社区二维码';

  @override
  String get community_alreadyMember => '已是成员';

  @override
  String community_alreadyMemberMessage(String name) {
    return '您已是 \"$name\" 的成员。';
  }

  @override
  String get community_addPublicChannel => '添加公共频道';

  @override
  String get community_addPublicChannelHint => '自动添加此社区的公共频道';

  @override
  String get community_noCommunities => '尚未加入任何社区。';

  @override
  String get community_scanOrCreate => '扫描二维码或创建社区以开始。';

  @override
  String get community_manageCommunities => '管理社区';

  @override
  String get community_delete => '退出社区';

  @override
  String community_deleteConfirm(String name) {
    return '是否退出 \"$name\"？';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return '这将同时删除 $count 个频道及其所有消息。';
  }

  @override
  String community_deleted(String name) {
    return '已退出社区 \"$name\"';
  }

  @override
  String get community_regenerateSecret => '重新生成密钥';

  @override
  String community_regenerateSecretConfirm(String name) {
    return '是否为 \"$name\" 重新生成密钥？所有成员需扫描新的二维码才能继续通信。';
  }

  @override
  String get community_regenerate => '重新生成';

  @override
  String community_secretRegenerated(String name) {
    return '已为 \"$name\" 重新生成密钥';
  }

  @override
  String get community_updateSecret => '更新密钥';

  @override
  String community_secretUpdated(String name) {
    return '“$name”的密钥已更新';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return '扫描新二维码以更新 \"$name\" 的密钥';
  }

  @override
  String get community_addHashtagChannel => '添加标签频道';

  @override
  String get community_addHashtagChannelDesc => '为此社区创建标签频道';

  @override
  String get community_selectCommunity => '选择社区';

  @override
  String get community_regularHashtag => '普通标签';

  @override
  String get community_regularHashtagDesc => '公共标签频道（任何人都可参与）';

  @override
  String get community_communityHashtag => '社区标签';

  @override
  String get community_communityHashtagDesc => '仅限社区成员';

  @override
  String community_forCommunity(String name) {
    return '为 $name';
  }

  @override
  String get listFilter_tooltip => '筛选与排序';

  @override
  String get listFilter_sortBy => '排序方式';

  @override
  String get listFilter_latestMessages => '最新消息';

  @override
  String get listFilter_heardRecently => '最近听到';

  @override
  String get listFilter_az => 'A到Z';

  @override
  String get listFilter_filters => '筛选';

  @override
  String get listFilter_all => '全部';

  @override
  String get listFilter_favorites => '收藏';

  @override
  String get listFilter_addToFavorites => '添加到收藏';

  @override
  String get listFilter_removeFromFavorites => '从收藏中移除';

  @override
  String get listFilter_users => '用户';

  @override
  String get listFilter_repeaters => '转发节点';

  @override
  String get listFilter_roomServers => '房间服务器';

  @override
  String get listFilter_unreadOnly => '仅显示未读';

  @override
  String get listFilter_newGroup => '新建群聊';

  @override
  String get pathTrace_you => '我自己';

  @override
  String get pathTrace_failed => '路径追踪失败。';

  @override
  String get pathTrace_notAvailable => '无法获取路径信息。';

  @override
  String get pathTrace_refreshTooltip => '刷新路径追踪';

  @override
  String get pathTrace_someHopsNoLocation => '某些跳缺少位置信息！';

  @override
  String get pathTrace_clearTooltip => '清除路径';

  @override
  String get losSelectStartEnd => '选择 LOS 的起始节点和结束节点。';

  @override
  String losRunFailed(String error) {
    return '视线检查失败：$error';
  }

  @override
  String get losClearAllPoints => '清除所有点';

  @override
  String get losRunToViewElevationProfile => '运行 LOS 查看高程剖面';

  @override
  String get losMenuTitle => '服务水平菜单';

  @override
  String get losMenuSubtitle => '点击节点或长按地图以获取自定义点';

  @override
  String get losShowDisplayNodes => '显示显示节点';

  @override
  String get losCustomPoints => '自定义积分';

  @override
  String losCustomPointLabel(int index) {
    return '自定义 $index';
  }

  @override
  String get losPointA => 'A点';

  @override
  String get losPointB => 'B点';

  @override
  String losAntennaA(String value, String unit) {
    return '天线 A： $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return '天线 B：$value $unit';
  }

  @override
  String get losRun => '运行视距';

  @override
  String get losNoElevationData => '无海拔数据';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit，清除 LOS，最小间隙 $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit，被 $obstruction $heightUnit 阻止';
  }

  @override
  String get losStatusChecking => '洛斯：正在检查...';

  @override
  String get losStatusNoData => 'LOS：无数据';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS：$clear/$total 清除，$blocked 阻塞，$unknown 未知';
  }

  @override
  String get losErrorElevationUnavailable => '一个或多个样本的海拔数据不可用。';

  @override
  String get losErrorInvalidInput => '用于 LOS 计算的点/高程数据无效。';

  @override
  String get losRenameCustomPoint => '重命名自定义点';

  @override
  String get losPointName => '点名称';

  @override
  String get losShowPanelTooltip => '显示 LOS 面板';

  @override
  String get losHidePanelTooltip => '隐藏 LOS 面板';

  @override
  String get losElevationAttribution => '高程数据：Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => '无线电地平线';

  @override
  String get losLegendLosBeam => '视距波束';

  @override
  String get losLegendTerrain => '地形';

  @override
  String get losBlockedSpotsTitle => '被占用区域';

  @override
  String get losBlockedSpotsHint => '点击地图上的某个被遮盖的区域，以突出显示该区域。';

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
  String get losSelectedObstructionTitle => '选择性阻碍';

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
  String get losFrequencyLabel => '频率';

  @override
  String get losFrequencyInfoTooltip => '查看计算详情';

  @override
  String get losFrequencyDialogTitle => '无线电地平线计算';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return '从 $baselineFreq MHz 处的 k=$baselineK 开始，计算调整当前 $frequencyMHz MHz 频段的 k 因子，该因子定义了弯曲的无线电范围上限。';
  }

  @override
  String get contacts_pathTrace => '路径追踪';

  @override
  String get contacts_ping => '乒';

  @override
  String get contacts_repeaterPathTrace => 'Trace 转发节点';

  @override
  String get contacts_repeaterPing => 'Ping 转发节点';

  @override
  String get contacts_roomPathTrace => 'Trace 房间服务器';

  @override
  String get contacts_roomPing => 'Ping 房间服务器';

  @override
  String get contacts_chatTraceRoute => '路由追踪';

  @override
  String contacts_pathTraceTo(String name) {
    return '追踪至 $name 的路径';
  }

  @override
  String get contacts_clipboardEmpty => '剪贴板为空';

  @override
  String get contacts_clipboardReadFailed => '无法读取剪贴板。请在浏览器中允许访问剪贴板，然后重试。';

  @override
  String get contacts_invalidAdvertFormat => '无效的联系人信息格式';

  @override
  String get contacts_contactImported => '联系人已导入';

  @override
  String get contacts_contactImportFailed => '导入联系人失败。';

  @override
  String get discoveredContacts_export => '导出已发现的联系人';

  @override
  String get discoveredContacts_import => '导入已发现的联系人';

  @override
  String discoveredContacts_exported(String path) {
    return '已将已发现的联系人导出到$path。';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return '导出已发现的联系人失败：$error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '已导入$count个已发现的联系人。';
  }

  @override
  String get discoveredContacts_importNoContacts => '在导入文件中未找到联系人。';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return '已导入：$imported，已跳过（已存在）：$skipped，无法读取的条目：$invalid。';
  }

  @override
  String get discoveredContacts_importInvalidFile => '该文件不是已发现联系人的导出文件。';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return '导入文件过大（最大 $maxMb MB）。';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return '导入已发现的联系人失败：$error';
  }

  @override
  String get contacts_zeroHopAdvert => '发送零跳广播';

  @override
  String get contacts_floodAdvert => '发送泛洪广播';

  @override
  String get contacts_copyAdvertToClipboard => '复制广播到剪贴板';

  @override
  String get contacts_addContactFromClipboard => '从剪贴板添加联系人';

  @override
  String get contacts_scanQrCode => '扫描二维码';

  @override
  String get contacts_scanQrInstructions => '将摄像头对准 MeshCore 联系人二维码';

  @override
  String get contacts_qrFromGallery => '从相册扫描二维码';

  @override
  String get contacts_noQrCodeFound => '所选图片中未找到二维码。';

  @override
  String get contacts_qrGalleryFailed => '无法打开相册。';

  @override
  String get contacts_ShareContact => '复制联系人信息到剪贴板';

  @override
  String get contacts_ShareContactZeroHop => '通过广播分享联系人';

  @override
  String get contacts_zeroHopContactAdvertSent => '零跳广播已发送';

  @override
  String get contacts_zeroHopContactAdvertFailed => '发送联系人广播失败。';

  @override
  String get contacts_contactAdvertCopied => '广播已复制到剪贴板。';

  @override
  String get contacts_contactAdvertCopyFailed => '复制广播到剪贴板失败。';

  @override
  String get notification_activityTitle => 'MeshCore 活动';

  @override
  String get notification_lowBatteryTitle => '电量低';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceName 电量为 $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    return '$count 条消息';
  }

  @override
  String notification_channelMessagesCount(int count) {
    return '$count 条频道消息';
  }

  @override
  String notification_newNodesCount(int count) {
    return '$count 个新节点';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return '发现新 $contactType';
  }

  @override
  String get notification_receivedNewMessage => '收到新消息';

  @override
  String get notification_sharedLocation => '分享了位置';

  @override
  String notification_sharedLocationNamed(String label) {
    return '分享了位置：$label';
  }

  @override
  String notification_reacted(String emoji) {
    return '回应了 $emoji';
  }

  @override
  String get notification_sentGif => '发送了 GIF';

  @override
  String get notification_sentImage => '发送了图片';

  @override
  String get notification_actionReply => '回复';

  @override
  String get notification_actionMarkRead => '标为已读';

  @override
  String get notification_actionMuteChannel => '静音频道';

  @override
  String get notification_replyHint => '消息';

  @override
  String get notification_you => '我';

  @override
  String get notification_replyFailedTitle => '回复未发送';

  @override
  String get notification_replyNotConnected =>
      '未连接到无线电。请在 MeshCore Open 中重新连接后再次发送回复。';

  @override
  String get notification_replyTooLong =>
      '回复太长，无法从通知中发送。请改为在 MeshCore Open 中发送。';

  @override
  String get notification_replyUnavailable => '此对话已不在所连接的无线电上。';

  @override
  String get notification_replySendFailed => '回复可能未发送。请在 MeshCore Open 中检查后重试。';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open 未在运行。请打开它并再次发送回复。';

  @override
  String get export_messagesTitle => '消息';

  @override
  String get export_messagesDescription => '已加书签的消息，保存为 Markdown 文件。';

  @override
  String get export_locationsTitle => '联系人位置';

  @override
  String get export_locationsDescription => '位置已知的联系人，保存为 GPX 文件，供地图应用使用。';

  @override
  String get settings_exportBookmarks => '书签';

  @override
  String get settings_exportBookmarksSuccess => '书签已导出。';

  @override
  String get settings_exportBookmarksNoBookmarks => '没有可导出的书签。';

  @override
  String get settings_gpxExportRepeaters => '转发节点和房间';

  @override
  String get settings_gpxExportContacts => '用户 / 伴侣设备';

  @override
  String get settings_gpxExportAll => '所有联系人';

  @override
  String get settings_gpxExportSuccess => 'GPX 文件导出成功';

  @override
  String get settings_gpxExportNoContacts => '没有可导出的联系人';

  @override
  String get settings_gpxExportError => '导出时出错';

  @override
  String get settings_gpxExportRepeatersRoom => '转发节点与房间服务器位置';

  @override
  String get settings_gpxExportChat => '伙伴位置';

  @override
  String get settings_gpxExportAllContacts => '所有联系人位置';

  @override
  String get settings_gpxExportShareText => '来自 MeshCore Open 的地图数据导出';

  @override
  String get settings_gpxExportShareSubject => 'MeshCore Open GPX 地图数据导出';

  @override
  String get snrIndicator_lastSeen => '最近访问';

  @override
  String get snrIndicator_unknownRepeater => '未知中继器';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      '此中继器还不在你的联系人中。待你的无线电收到它的广播后，将显示其名称、位置和选项。';

  @override
  String get contactsSettings_title => '联系人设置';

  @override
  String get contactsSettings_autoAddTitle => '自动添加联系人';

  @override
  String get contactsSettings_autoAddDescription =>
      '将新听到的这些类型的节点添加到无线电的联系人中。其他节点可稍后在“已发现的联系人”中添加。';

  @override
  String get contactsSettings_otherTitle => '联系人列表上限';

  @override
  String get contactsSettings_autoAddUsersTitle => '用户';

  @override
  String get contactsSettings_autoAddRepeatersTitle => '转发节点';

  @override
  String get contactsSettings_autoAddRoomServersTitle => '房间服务器';

  @override
  String get contactsSettings_autoAddSensorsTitle => '传感器';

  @override
  String get contactsSettings_overwriteOldestTitle => '覆盖最旧的联系人';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      '无线电的联系人列表已满时，替换最旧的非收藏联系人。';

  @override
  String get contactsSettings_hopLimit => '跳数限制';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1（仅直连）',
      zero: '不限',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      '无线电只会自动添加跳数少于此值的联系人。“已发现的联系人”中仍会保存全部。';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle => '限制已发现的联系人';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return '应用将“已发现的联系人”列表限制为 $limit 条。达到上限时会移除较旧的联系人。关闭后不限数量。';
  }

  @override
  String get discoveredContacts_Title => '已发现的联系人';

  @override
  String get discoveredContacts_noMatching => '没有匹配的联系人';

  @override
  String get discoveredContacts_searchHint => '搜索已发现的联系人';

  @override
  String get discoveredContacts_contactAdded => '联系人已添加';

  @override
  String get discoveredContacts_addContact => '添加联系人';

  @override
  String get discoveredContacts_copyContact => '复制联系人到剪贴板';

  @override
  String get discoveredContacts_deleteContact => '删除联系人';

  @override
  String get discoveredContacts_deleteContactAll => '删除所有发现的联系人';

  @override
  String get discoveredContacts_deleteContactAllContent => '您确定要删除所有发现的联系人吗？';

  @override
  String get discoveredContacts_scan => '扫描附近节点';

  @override
  String get discoveredContacts_scanTitle => '附近节点';

  @override
  String get discoveredContacts_scanExplanation =>
      '请求直接无线电范围内的节点自报身份。中继器和传感器会响应，房间服务器和伴侣设备通常不会。';

  @override
  String get discoveredContacts_scanning => '正在扫描…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '发现 $count 个节点',
      one: '发现 1 个节点',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults => '没有节点响应。中继器会限制回复频率，请一分钟后重试。';

  @override
  String get discoveredContacts_scanAgain => '重新扫描';

  @override
  String get discoveredContacts_scanFailed => '无法发送扫描请求。';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return '信号 $snr dB · 对方收到我们为 $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => '已在联系人中';

  @override
  String get discoveredContacts_scanNameLater => '下次广播后将显示名称';

  @override
  String get chat_sendCooldown => '请稍等片刻后再尝试发送。';

  @override
  String get appSettings_jumpToOldestUnread => '跳转到最旧、未读的文章';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      '在打开包含未读消息的聊天时，请滚动到第一个未读消息，而不是最新的消息。';

  @override
  String get appSettings_autoFetchRepeaterSettings => '自动获取转发节点设置';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      '打开转发节点设置时请求所有设置。每项设置都是一次通过 LoRa 发送的独立请求，因此速度较慢并会占用空中时间。关闭后，请点按“全部刷新”或刷新单独的部分。';

  @override
  String get appSettings_languageHu => '匈牙利语';

  @override
  String get appSettings_languageJa => '日语';

  @override
  String get appSettings_languageKo => '韩语';

  @override
  String get radioStats_tooltip => '无线电和网状结构统计数据';

  @override
  String get radioStats_screenTitle => '广播统计数据';

  @override
  String get radioStats_sectionSignal => '信号';

  @override
  String get radioStats_sectionAirtime => '空中时间';

  @override
  String get radioStats_firmwareTooOld => '使用无线电统计功能需要配合使用 v1.11 或更高版本的固件。';

  @override
  String get radioStats_waiting => '正在等待数据…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return '噪声水平：$noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => '正在获取收音机数据…';

  @override
  String get radioStats_settingsTile => '广播统计数据';

  @override
  String get translation_title => '翻译';

  @override
  String get imageMessages_enableTitle => '启用图片消息';

  @override
  String get imageMessages_enableSubtitle => '通过 Mesh 网络发送图片。需要下载一次图片模型。';

  @override
  String get imageMessages_modelSectionTitle => '图片模型';

  @override
  String get imageMessages_downloadModel => '下载';

  @override
  String get imageMessages_cancelDownload => '取消';

  @override
  String get imageMessages_removeModel => '移除模型';

  @override
  String get imageMessages_modelReady => '准备就绪';

  @override
  String get imageMessages_modelNotPublished => '尚未发布——此版本无法下载。';

  @override
  String get imageMessages_downloadFailed => '无法下载图片模型。';

  @override
  String get imageMessages_autoProcessTitle => '自动处理图片';

  @override
  String get imageMessages_autoProcessSubtitle =>
      '图片一到达就立即重建。每次约占用 2 GB 内存一秒钟；关闭则改为点击后重建。';

  @override
  String get translation_enableTitle => '启用翻译功能';

  @override
  String get translation_enableSubtitle => '翻译收到的消息，并允许在发送前进行翻译。';

  @override
  String get translation_composerTitle => '在发送之前进行翻译';

  @override
  String get translation_composerSubtitle => '控制作曲家翻译图标的默认状态。';

  @override
  String get translation_autoIncomingTitle => '自动翻译消息';

  @override
  String get translation_autoIncomingSubtitle => '自动为通知以及聊天或频道翻译消息。';

  @override
  String get translation_translateMessage => '翻译消息';

  @override
  String get translation_targetLanguage => '目标语言';

  @override
  String get translation_useAppLanguage => '使用应用程序语言';

  @override
  String get translation_downloadedModelLabel => '下载的模型';

  @override
  String get translation_presetModelLabel => '预设的 Hugging Face 模型';

  @override
  String get translation_manualUrlLabel => '手动模型网址';

  @override
  String get translation_downloadModel => '下载模型';

  @override
  String get translation_downloading => '正在下载...';

  @override
  String get translation_working => '工作中...';

  @override
  String get translation_stop => '停止';

  @override
  String get translation_mergingChunks => '将下载的片段合并成最终文件...';

  @override
  String get translation_downloadedModels => '下载的模型';

  @override
  String get translation_deleteModel => '删除模型';

  @override
  String get translation_modelDownloaded => '翻译模型已下载。';

  @override
  String get translation_downloadStopped => '下载已停止。';

  @override
  String translation_downloadFailed(String error) {
    return '下载失败：$error';
  }

  @override
  String get translation_enterUrlFirst => '首先，请输入模型的 URL。';

  @override
  String get scanner_linuxPairingShowPin => '显示PIN码';

  @override
  String get scanner_linuxPairingHidePin => '隐藏 PIN';

  @override
  String get scanner_linuxPairingPinTitle => '蓝牙配对 PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return '输入 $deviceName 的 PIN 码（如果为空，则留空）。';
  }

  @override
  String get translation_messageTranslation => '消息翻译';

  @override
  String get translation_translateBeforeSending => '在发送前进行翻译';

  @override
  String get translation_composerEnabledHint => '消息将在发送前进行翻译。';

  @override
  String get translation_composerDisabledHint => '使用原始的打字方式发送消息。';

  @override
  String translation_translateTo(String language) {
    return '翻译成 $language';
  }

  @override
  String get translation_translationOptions => '翻译选项';

  @override
  String get translation_systemLanguage => '系统语言';

  @override
  String get background_serviceTitle => 'MeshCore 运行中';

  @override
  String get background_serviceText => '保持无线电连接';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '已删除 $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return '删除失败：$error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return '更新频道失败：$error';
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
  String get contact_typeUnknown => '未知';

  @override
  String get map_zoomIn => '放大';

  @override
  String get map_zoomOut => '放大';

  @override
  String get map_centerMap => '中心地图';

  @override
  String channels_communityShortId(String id) {
    return 'ID：$id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => '通过GPS确认';

  @override
  String get pathTrace_legendInferred => '推测的位置';

  @override
  String get pathMap_viewSingle => '单条';

  @override
  String get pathMap_viewCombined => '综合';

  @override
  String get pathMap_play => '播放';

  @override
  String get pathMap_pause => '暂停';

  @override
  String get pathMap_replay => '重播';

  @override
  String get pathMap_stepBack => '上一跳';

  @override
  String get pathMap_stepForward => '下一跳';

  @override
  String get pathMap_animationOn => '显示数据包动画';

  @override
  String get pathMap_animationOff => '隐藏数据包动画';

  @override
  String pathMap_hopOf(int current, int total) {
    return '第 $current 跳，共 $total 跳';
  }

  @override
  String pathMap_observedPaths(int count) {
    return '观测到的路径：$count';
  }

  @override
  String get pathMap_primary => '主路径';

  @override
  String pathMap_alternate(int index) {
    return '备用 $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 跳',
      one: '1 跳',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => '共享路段';

  @override
  String get pathMap_legendEstimated => '估算路段';

  @override
  String pathMap_sharedNodeCount(int count) {
    return '已被 $count 条路径使用';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 跳无位置信息 — 显示的路径不完整',
      one: '1 跳无位置信息 — 显示的路径不完整',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => '显示全部';

  @override
  String get pathMap_hidePath => '隐藏路径';

  @override
  String get pathMap_showPath => '显示路径';

  @override
  String get pathMap_collapsePanel => '收起面板';

  @override
  String get pathMap_expandPanel => '展开面板';

  @override
  String get pathMap_expandHopList => '展开中继列表';

  @override
  String get pathMap_showMap => '显示地图';

  @override
  String get pathMap_noLocation => '无位置';

  @override
  String get pathMap_followPacket => '锁定视图跟随数据包';

  @override
  String get pathMap_unfollowPacket => '解锁视图跟随';

  @override
  String get imageSend_title => '发送图片';

  @override
  String get imageSend_cropNote => '缩放为 512 × 512 · 不保留宽高比';

  @override
  String imageSend_lossyNote(int bytes) {
    return '压缩到约 $bytes 字节。接收方的模型会重建它，因此细节会有所不同。';
  }

  @override
  String get imageSend_viewOriginal => '原图';

  @override
  String get imageSend_viewReconstruction => '接收方看到的';

  @override
  String get imageSend_reconstructionUnavailable => '此设备无法预览重建结果。';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已转发 $count 次',
      one: '已转发 1 次',
      zero: '未听到中继器',
    );
    return '数据包 $number：$_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已转发 $count 次',
      one: '已转发 1 次',
      zero: '未听到中继器',
    );
    return '恢复数据包：$_temp0';
  }

  @override
  String get imageSend_preparingPreview => '正在准备预览…';

  @override
  String get imageSend_tryAnother => '试试其他版本';

  @override
  String get imageSend_versionsHint => '每个版本的还原方式略有不同。请选择最接近原照片的一个。';

  @override
  String imageSend_versionLabel(int number) {
    return '版本 $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个数据包',
      one: '1 个数据包',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded => '图片模型尚未下载。在设置中下载后才能发送图片。';

  @override
  String get imageSend_originalSize => '原图';

  @override
  String get imageSend_onAirSize => '发送大小';

  @override
  String get imageSend_quality => '质量';

  @override
  String get imageSend_qualityStandard => '标准';

  @override
  String get imageSend_qualityHigh => '高';

  @override
  String get imageSend_packetsLabel => '数据包';

  @override
  String get imageSend_airtimeLabel => '空中时间';

  @override
  String get imageSend_sizeLabel => '有效载荷';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '个数据包',
      one: '个数据包',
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
  String get imageSend_radioUnknownTitle => '无线电设置未知';

  @override
  String get imageSend_radioUnknownBody => '连接设备后才能计算空中时间。';

  @override
  String get imageSend_longSendTitle => '发送时间较长';

  @override
  String imageSend_longSendBody(String duration) {
    return '这将占用频道约 $duration。';
  }

  @override
  String get imageSend_floodNote => '泛洪路由：范围内的每个中继器都会转发每个数据包，因此频道繁忙的时间会比这更长。';

  @override
  String get imageSend_parityTitle => '添加恢复数据包';

  @override
  String get imageSend_paritySubtitle =>
      '额外发送一个数据包。群组消息没有送达确认，因此即使丢失一个数据包，接收方也能重建图片。';

  @override
  String get imageSend_send => '发送';

  @override
  String get imageSend_cancel => '取消';

  @override
  String get imageSend_encodeFailed => '无法编码此图片。';

  @override
  String get imageSend_codecDownloading => '图片模型仍在下载中。';

  @override
  String get imageSend_codecUnavailable => '此设备无法发送图片。';

  @override
  String get imageSend_codecDisabled => '图片消息在设置中已关闭。';

  @override
  String get imageSend_deviceUnsupported =>
      '此无线电无法发送图片数据包。请连接运行伴侣固件 13 或更高版本的设备。';

  @override
  String get imageSend_directMessagesUnsupported =>
      '图片作为群组数据传输，因此只能发送到频道，而不能直接发送给个人。';

  @override
  String get imageSend_tooLarge => '该图片编码后的数据包数量超过了 Mesh 格式允许的上限。';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '个数据包',
      one: '个数据包',
    );
    return '图片已作为 $count $_temp0发送。';
  }

  @override
  String imageSend_sendFailed(String error) {
    return '无法发送图片：$error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return '正在发送图片 — 第 $sent 个数据包，共 $total 个';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return '节点 $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received/$total 个数据包';
  }

  @override
  String get receivedImage_queued => '等待解码';

  @override
  String get receivedImage_tapToDecode => '点击解码';

  @override
  String get receivedImage_decoding => '正在重建… 约 1 秒';

  @override
  String receivedImage_incomplete(int received, int total) {
    return '图片不完整 — 已收到 $received/$total 个数据包';
  }

  @override
  String get receivedImage_corrupt => '无法重建图片';

  @override
  String get receivedImage_decoderMissing => '收到图片 — 图片解码已关闭';

  @override
  String get receivedImage_evicted => '图片已不再存储';

  @override
  String get receivedImage_retry => '再试一次';

  @override
  String get receivedImage_decodeAgain => '重新解码';

  @override
  String get receivedImage_openSettings => '去设置';

  @override
  String get receivedImage_tapToProcess => '点击处理';

  @override
  String get receivedImage_save => '保存图片';

  @override
  String receivedImage_shareCaption(int bytes) {
    return '由 $bytes 字节经 AI 重建；细节为生成内容，并非传输而来。';
  }

  @override
  String get receivedImage_syntheticBadge => 'AI 重建';

  @override
  String get receivedImage_packetInfo => '数据包信息';

  @override
  String get receivedImage_parityRecovered => '已通过恢复数据包重建了一个数据包。';

  @override
  String receivedImage_decodeTime(int ms) {
    return '在 $ms 毫秒内重建';
  }

  @override
  String get receivedImage_saveFailed => '无法保存图片';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '个数据包',
      one: '个数据包',
    );
    return '$bytes 字节 · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds 秒';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes 分 $seconds 秒';
  }

  @override
  String chat_longMessageRetryNote(int count) {
    return '超过158字节：最多发送 $count 次';
  }

  @override
  String get reviewMode_dialogTitle => '进入审核模式？';

  @override
  String get reviewMode_dialogBody => '审核模式会连接到模拟设备，其中包含示例联系人、频道和消息。无需真实设备。';

  @override
  String get reviewMode_confirm => '进入';

  @override
  String get reviewMode_cancel => '取消';

  @override
  String get reviewMode_banner => '审核模式 — 模拟数据';

  @override
  String get reviewMode_sendTest => '发送测试消息';

  @override
  String get reviewMode_testSent => '测试消息即将送达。';

  @override
  String get reviewMode_exit => '退出';

  @override
  String reviewMode_connectFailed(String error) {
    return '无法启动审核模式：$error';
  }

  @override
  String get channels_waitForSync => '频道仍在从电台加载。请在同步完成后重试。';

  @override
  String channels_nameTooLong(int maxBytes) {
    return '名称过长（最多 $maxBytes 字节）。';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field：请输入值';
  }

  @override
  String get repeater_floodMaxAdvert => '广播泛洪最大跳数';

  @override
  String get repeater_floodMaxAdvertHelper =>
      '广播（advert）泛洪可传输的最大跳数 (0-64，默认 8)';

  @override
  String get repeater_floodMaxUnscoped => '无区域泛洪最大跳数';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      '未指定区域的泛洪最大跳数 (0-64，默认 64)。较低的值（如 3）可将无区域流量限制在本地。';

  @override
  String get repeater_floodMaxUnscopedUnset => '与泛洪最大跳数相同';

  @override
  String get repeater_rxDelay => '接收延迟';

  @override
  String get repeater_rxDelayHelper =>
      '转发前先暂缓处理以弱信号收到的泛洪包，让强信号路径优先，从而减少重复发送 (0-20，0 为关闭)。';

  @override
  String get repeater_cad => '信道活动检测';

  @override
  String get repeater_cadHelper => '发射前先监听是否有活动，信道繁忙时等待。与干扰阈值配合使用。';

  @override
  String get repeater_adcMultiplier => '电池电压校准';

  @override
  String get repeater_adcMultiplierHelper => '电池电压读数的倍数 (0-10)。0 表示使用开发板默认值。';

  @override
  String get repeater_boardSupportNote => '并非所有开发板都支持此功能。不支持的开发板会拒绝该更改。';

  @override
  String get repeater_extraSf => '额外扩频因子';

  @override
  String get repeater_extraSfHelper =>
      '同时监听最多 3 个额外的扩频因子（SF），用逗号分隔（例如 9,10）。留空则关闭。';

  @override
  String get repeater_lr2021Only =>
      '仅适用于配备 LR2021 无线电的转发节点。其他转发节点没有此设置，会拒绝该更改。';

  @override
  String get losMapDetailTooltip => '地图细节';

  @override
  String get losUnitsTooltip => '单位';

  @override
  String get losDistance => '距离';

  @override
  String get losClearance => '净空';

  @override
  String get losBlockedBy => '阻挡物';

  @override
  String get losObstruction => '障碍物';

  @override
  String losDistanceFromA(String distance) {
    return '距 A $distance';
  }

  @override
  String get losWorstBadge => '最严重';

  @override
  String losBlockedAmount(String amount) {
    return '阻挡 $amount';
  }

  @override
  String get losFromA => '自 A';

  @override
  String get losFromB => '自 B';

  @override
  String get losElevation => '海拔';

  @override
  String get losCenterOnMap => '居中显示';

  @override
  String get losStatusClear => '畅通';

  @override
  String get losStatusMarginal => '临界';

  @override
  String get losStatusBlocked => '受阻';

  @override
  String get losStatusCheckingShort => '检查中';

  @override
  String get losStatusNoResult => '无结果';

  @override
  String get losSelectedPill => '已选';

  @override
  String get gif_tapToLoad => '点按加载 GIF';

  @override
  String get gif_loadFailedRetry => '无法加载 GIF\n点按重试';

  @override
  String get qr_cameraPermissionDenied => '相机权限被拒绝。\n请在设置中启用相机访问。';

  @override
  String get qr_cameraUnsupported => '此设备不支持相机。';

  @override
  String get qr_cameraUnavailableTitle => '相机不可用';

  @override
  String get qr_cameraUnavailableDesktop =>
      '在 Windows 和 Linux 上，应用无法使用相机。请改为从图片中扫描二维码。';

  @override
  String qr_cameraStartFailed(String details) {
    return '无法启动相机。\n$details';
  }

  @override
  String get qr_flash => '闪光灯';

  @override
  String get qr_switchCamera => '切换相机';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return '无法下载图片模型：$error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => '隐藏:离开地图前保持隐藏。';

  @override
  String get map_markerRemoveHint => '移除:在从筛选菜单中恢复之前保持隐藏。';

  @override
  String get map_markerRemoved => '标记已移除';

  @override
  String get map_restoreRemovedMarkers => '恢复已移除的标记';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '已移除 $count 个';
  }

  @override
  String map_markersRestored(int count) {
    return '已恢复 $count 个标记';
  }

  @override
  String get map_setLocationConfirmTitle => '设为你的位置?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return '你的节点将广播此位置:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => '设置位置';

  @override
  String get map_locationSetSuccess => '节点位置已更新';

  @override
  String get map_locationSetFailed => '设备未确认新位置。请重试。';

  @override
  String map_poiClusterTitle(int count) {
    return '此处有 $count 个标记';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count 个共享标记。点按以查看列表。';
  }

  @override
  String map_youWithMarkers(int count) {
    return '你和 $count 个标记';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return '共享标记:$label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name,$type,$status';
  }

  @override
  String get map_requestLocation => '更新位置';

  @override
  String get map_locationUpdated => '位置已更新';

  @override
  String map_locationNotShared(String name) {
    return '$name 回复中未包含位置';
  }

  @override
  String map_locationRequestFailed(String name) {
    return '$name 没有回复';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return '缩放 $zoom';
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
    return '下载已取消。已缓存 $count 个图块。';
  }

  @override
  String get mapCache_tooManyTilesTitle => '区域过大';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return '此区域需要 $count 个图块,超过 $max 的上限。请选择更小的区域或降低最大缩放级别。';
  }

  @override
  String get chat_clearChatConfirm => '这将从此设备上清除此对话中的所有消息,且无法撤销。';

  @override
  String get channels_clearChatConfirm => '这将从此设备上清除此频道中的所有消息(包括已接收的图片),且无法撤销。';

  @override
  String get channels_timeNow => '刚刚';

  @override
  String channels_timeMinutes(int minutes) {
    return '$minutes分钟';
  }

  @override
  String channels_timeHours(int hours) {
    return '$hours小时';
  }

  @override
  String channels_timeDays(int days) {
    return '$days天';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => '未知';

  @override
  String get pathMap_noSelfGpsFix => '本地节点没有 GPS 定位';

  @override
  String pathTrace_sendFailed(String error) {
    return '无法发送路径追踪:$error';
  }

  @override
  String get losErrorNoInternet => '海拔数据需要网络连接';

  @override
  String get losResultStale => '结果已过期:天线高度已更改';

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
  String get telemetry_loading => '正在加载遥测数据…';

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
  String get settings_notConnectedError => '未连接到电台。请连接后重试。';

  @override
  String get settings_requiresConnection => '请连接电台后使用';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'TX 功率无效($min 至 $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => '联系人设置已保存';

  @override
  String get settings_locationClearHelper => '将两个字段都留空即可移除你的位置。';

  @override
  String get settings_locationCleared => '位置已移除';

  @override
  String get settings_regionFetchDiscovering => '正在查找附近的中继器…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return '正在询问第 $current/$total 个中继器…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      '目前还没有已知的中继器。请将中继器添加为联系人,或等待其广播后重试。';

  @override
  String get settings_regionFetchNoneResponded => '附近没有中继器响应。请靠近中继器后重试。';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => '路由';

  @override
  String get appSettings_resetRoutingToDefault => '将路由设置重置为默认值';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle => '将本部分的路由设置恢复为默认值';

  @override
  String get appSettings_routingResetToDefault => '路由设置已重置为默认值';

  @override
  String get appSettings_imageMessagesSection => '图片消息';

  @override
  String get appSettings_showApiKey => '显示 API 密钥';

  @override
  String get appSettings_hideApiKey => '隐藏 API 密钥';

  @override
  String get translation_defaultModelName => '模型';

  @override
  String translation_downloadProgressBytes(String fileName, String current) {
    return '$fileName:$current MB';
  }

  @override
  String translation_downloadProgressTotal(
    String fileName,
    String current,
    String total,
    String percent,
  ) {
    return '$fileName:$current / $total MB($percent%)';
  }

  @override
  String translation_downloadedModelDetails(String size, String source) {
    return '$size MB • $source';
  }

  @override
  String get repeater_radioDisconnected => '电台已断开连接';

  @override
  String get repeater_radioDisconnectedHint => '请重新连接电台以发送命令、刷新或保存更改。';

  @override
  String get repeater_cliSend => '发送命令';

  @override
  String get repeater_cliCopyTranscript => '复制记录';

  @override
  String get repeater_cliShareTranscript => '分享记录';

  @override
  String get repeater_cliTranscriptCopied => '记录已复制';

  @override
  String get repeater_cliClearHistoryConfirm => '清除命令历史?此操作无法撤销。';

  @override
  String get repeater_cliSearchCommands => '搜索命令';

  @override
  String get repeater_cliNoMatchingCommands => '没有匹配的命令';

  @override
  String get debugLog_clearConfirm => '清除所有日志条目?此操作无法撤销。';

  @override
  String get repeater_unsavedChangesTitle => '未保存的更改';

  @override
  String get repeater_unsavedChangesMessage => '你有尚未保存到中继器的更改。';

  @override
  String get repeater_discardChanges => '放弃';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action:命令已发送。中继器不会回复此命令。';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting:$value 无效';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return '私钥必须恰好为 $length 个十六进制字符';
  }

  @override
  String get contacts_advertFailed => '无法发送广播';

  @override
  String get contacts_manageGroups => '管理分组';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return '密钥前缀 $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID:$id…';
  }

  @override
  String get tcpConnectedToHeader => '已连接到';

  @override
  String get usbChooseSerialPort => '选择串口';

  @override
  String neighbors_durationSeconds(String seconds) {
    return '$seconds秒';
  }

  @override
  String neighbors_durationMinutes(int minutes, String seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours小时$minutes分';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '$days天 $hours小时';
  }

  @override
  String get networkMap_settingsSection => '网络地图';

  @override
  String get networkMap_uploadTitle => '分享我的电台收到的信息';

  @override
  String get networkMap_uploadExplanation =>
      '开启后，当您的电台已连接时，应用会把电台收到的数据包的简要信息发送到 MeshCore Open 网络地图，让大家看到有哪些转发节点以及它们如何相连。发送内容包括每个数据包的类型、路由、跳数、信号强度和大小，以及转发节点自身广播中的名称和大致位置。绝不会发送消息内容、谁在和谁通信、频道名称、您的联系人或您的精确位置：位置会取整到约 2 公里，且应用每天都会使用新的随机 ID。';

  @override
  String get networkMap_whatWeCollect => '我们收集的内容';

  @override
  String get networkMap_promptTitle => '要帮助建设网络地图吗？';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open 可以把您的电台收到的信息分享到公开的网络地图 map.meshcoreopen.org，让大家看到有哪些转发节点以及它们如何相连。\n\n绝不会发送消息内容、谁在和谁通信、频道名称、您的联系人或您的精确位置。位置会取整到约 2 公里。';

  @override
  String get networkMap_promptSettingsHint => '您可以随时在 设置 → 应用设置 → 网络地图 中更改。';

  @override
  String get networkMap_promptAccept => '分享';

  @override
  String get networkMap_promptDecline => '不用了';

  @override
  String get networkMap_statusOff => '已关闭。不会发送任何内容。';

  @override
  String get networkMap_statusWaiting => '已开启。正在等待电台连接。';

  @override
  String get networkMap_statusNothingSent => '已开启。尚未发送任何内容。';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return '上次发送 $time。今天 $count 个数据包。';
  }

  @override
  String get networkMap_sourceLocal => '本地';

  @override
  String get networkMap_sourceOnline => '在线';

  @override
  String get networkMap_sourceBoth => '两者';

  @override
  String get networkMap_sourceLocalHint => '你的无线电听到的节点';

  @override
  String get networkMap_sourceOnlineHint => '来自在线网络地图的中继器';

  @override
  String get networkMap_sourceBothHint => '你的无线电节点加上在线网络地图';

  @override
  String get networkMap_zoomInHint => '放大以查看在线网络地图';

  @override
  String get networkMap_loadFailed => '无法加载在线网络地图';

  @override
  String get networkMap_inYourContacts => '在您的联系人中';

  @override
  String get networkMap_status => '状态';

  @override
  String get networkMap_statusActive => '最近一小时内活跃';

  @override
  String get networkMap_statusRecent => '最近一天内收到过';

  @override
  String get networkMap_statusStale => '近期未收到';

  @override
  String get networkMap_confirmed => '已确认';

  @override
  String get networkMap_singleSource => '单一来源，尚未确认';

  @override
  String get networkMap_reports => '报告';

  @override
  String get networkMap_locationEstimated => '大致位置，根据接收到它的节点估算';

  @override
  String get networkMap_locationAdvertised => '大致位置，来自其自身广播';

  @override
  String get networkMap_heardByRadio => '您的电台收到过';

  @override
  String get networkMap_inYourArea => '在您所在区域';

  @override
  String get networkMap_farAway => '距离太远，无法管理。';

  @override
  String get networkMap_addToContacts => '添加到联系人';

  @override
  String get networkMap_manage => '管理';

  @override
  String get networkMap_addedToContacts => '已添加到联系人';

  @override
  String get networkMap_addFailed => '无法添加到联系人';

  @override
  String get networkMap_unnamed => '未命名转发节点';

  @override
  String get holidayGreeting_halloween =>
      '万圣节快乐|萬聖節快樂|万圣夜快乐|萬聖夜快樂|不给糖就捣蛋|不給糖就搗蛋';

  @override
  String get holidayGreeting_thanksgiving => '感恩节快乐|感恩節快樂|感恩节愉快|感恩節愉快';

  @override
  String get holidayGreeting_christmas =>
      '圣诞快乐|聖誕快樂|圣诞节快乐|聖誕節快樂|圣诞节愉快|聖誕節愉快|圣诞愉快|聖誕愉快';

  @override
  String get holidayGreeting_newYear => '新年快乐|新年快樂|元旦快乐|元旦快樂|新年好|新年愉快';

  @override
  String get chat_loadOlderMessages => '加载更早的消息';

  @override
  String get messageFilter_title => '消息过滤';

  @override
  String get messageFilter_settingsSubtitle => '隐藏垃圾消息和重复消息';

  @override
  String get messageFilter_enabled => '过滤消息';

  @override
  String get messageFilter_filteringSection => '过滤';

  @override
  String get messageFilter_enabledSubtitle => '适用于所有频道，除非在频道菜单中关闭';

  @override
  String get messageFilter_info => '隐藏频道中的垃圾消息和重复消息。仅在应用内运行，不会影响你的伴侣设备。';

  @override
  String get messageFilter_displayTitle => '已过滤的消息';

  @override
  String get messageFilter_displayHide => '完全隐藏';

  @override
  String get messageFilter_displayHideSubtitle => '隐藏已过滤的消息，不显示占位提示';

  @override
  String get messageFilter_rulesSection => '你的规则';

  @override
  String messageFilter_rulesCount(int count) {
    return '规则（$count）';
  }

  @override
  String get messageFilter_rulesTitle => '规则';

  @override
  String get messageFilter_rulesHint => '按词语、短语或发送者名称隐藏消息';

  @override
  String get messageFilter_rulesEmptyTitle => '还没有规则';

  @override
  String get messageFilter_rulesEmpty => '添加一个词语、短语或发送者名称，即可隐藏匹配的消息';

  @override
  String get messageFilter_addRule => '添加规则';

  @override
  String get messageFilter_editRule => '编辑规则';

  @override
  String get messageFilter_rulePattern => '词语、短语或名称';

  @override
  String get messageFilter_rulePatternHint => '例如 meshos';

  @override
  String get messageFilter_ruleWhere => '查找范围';

  @override
  String get messageFilter_ruleFieldText => '消息内容';

  @override
  String get messageFilter_ruleFieldSender => '发送者名称';

  @override
  String get messageFilter_ruleFieldBoth => '两者';

  @override
  String get messageFilter_ruleMatch => '匹配方式';

  @override
  String get messageFilter_ruleMatchContains => '包含';

  @override
  String get messageFilter_ruleMatchWholeWord => '完整词语';

  @override
  String get messageFilter_ruleMatchExact => '完全相同';

  @override
  String get messageFilter_ruleDeleted => '规则已删除';

  @override
  String get messageFilter_ruleSaved => '规则已保存';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已删除 $count 条规则',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => '删除规则？';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要从消息过滤中删除 $count 条规则吗？',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已开启 $count 条规则',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已关闭 $count 条规则',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => '搜索规则';

  @override
  String get messageFilter_rulesNoResults => '没有匹配的规则';

  @override
  String get messageFilter_selectRules => '选择规则';

  @override
  String get messageFilter_turnOn => '开启';

  @override
  String get messageFilter_turnOff => '关闭';

  @override
  String get messageFilter_automaticSection => '自动';

  @override
  String get messageFilter_duplicates => '重复消息';

  @override
  String get messageFilter_duplicatesSubtitle => '同一人再次发送，或 3 人及以上发送相同内容';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return '视为重复的发送次数：$count';
  }

  @override
  String get messageFilter_repeatSendsHint => '同一人，每次发送都在上一次后 10 分钟内';

  @override
  String get messageFilter_repeatedCharacters => '重复字符';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      '同一字符的长串重复，例如“aaaaaaaaaaaaaaaaaaaa”';

  @override
  String get messageFilter_futureTimestamps => '未来时间的消息';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      '发送时间超前 5 分钟以上的消息。无线电时钟不准的人也会被隐藏。';

  @override
  String get messageFilter_learning => '从垃圾消息举报中学习';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return '已标记垃圾消息 $spam 条，非垃圾消息 $notSpam 条';
  }

  @override
  String get messageFilter_resetLearning => '重置学习';

  @override
  String get messageFilter_resetLearningSubtitle =>
      '清除从你标记为垃圾消息的内容和最近消息中学到的所有内容';

  @override
  String get messageFilter_resetLearningNothing => '尚未学习任何内容';

  @override
  String get messageFilter_resetLearningConfirm => '要忘记过滤器学到的所有内容吗？你的规则会保留。';

  @override
  String messageFilter_filteredMessages(int count) {
    return '已过滤的消息（$count）';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      '所有频道中最近已过滤消息的列表（最多 200 条）';

  @override
  String get messageFilter_filteredMessagesEmpty => '没有已过滤的消息';

  @override
  String get messageFilter_ghostSingle => '已隐藏的消息 · 点击查看';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条已隐藏的消息 · 点击查看',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded => '正在显示已隐藏的消息 · 点击隐藏';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在显示 $count 条已隐藏的消息 · 点击隐藏',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return '已过滤：匹配“$pattern”';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return '已过滤：发送者“$pattern”';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters => '已过滤：重复字符';

  @override
  String get messageFilter_reasonDuplicate => '已过滤：重复消息';

  @override
  String get messageFilter_reasonCrossSenderDuplicate => '已过滤：多个发送者发送的相同消息';

  @override
  String get messageFilter_reasonFutureTimestamp => '已过滤：发送时间在未来';

  @override
  String get messageFilter_reasonLearned => '已过滤：与你标记为垃圾消息的内容相似';

  @override
  String get messageFilter_reasonManual => '已过滤：你已将此消息标记为垃圾消息';

  @override
  String get messageFilter_notSpam => '非垃圾消息';

  @override
  String get messageFilter_hideAgain => '隐藏';

  @override
  String get messageFilter_markSpam => '标记为垃圾消息';

  @override
  String get messageFilter_markedSpam => '已标记为垃圾消息';

  @override
  String get messageFilter_markedNotSpam => '已标记为非垃圾消息';

  @override
  String get messageFilter_filterSender => '过滤此发送者';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return '要隐藏来自“$name”的所有消息吗？';
  }

  @override
  String get messageFilter_filterLikeThis => '过滤类似的消息…';

  @override
  String get messageFilter_channelToggle => '过滤此频道中的消息';

  @override
  String get messageFilter_ghostIconTooltip => '已被你的消息过滤隐藏';

  @override
  String appBar_offlineSubtitle(String name) {
    return '离线 · $name';
  }

  @override
  String get appBar_offline => '离线';

  @override
  String get appBar_reconnecting => '正在重新连接…';

  @override
  String get connectSheet_title => '连接无线电';

  @override
  String connectSheet_reconnect(String name) {
    return '重新连接到 $name';
  }

  @override
  String get connectSheet_chooseRadio => '选择无线电';

  @override
  String get connectSheet_chooseRadioSubtitle => '蓝牙、USB 或 TCP';

  @override
  String get connectSheet_stopReconnecting => '停止重新连接';

  @override
  String connectSheet_reconnectFailed(String name) {
    return '无法连接到 $name。请确保其已开机且在附近。';
  }

  @override
  String get chat_composerOffline => '连接到无线电后才能发送消息';

  @override
  String get modelDownload_notDownloaded => '未下载';

  @override
  String get modelDownload_downloading => '正在下载';

  @override
  String get modelDownload_active => '当前使用';

  @override
  String get modelDownload_failed => '下载失败';

  @override
  String get modelDownload_incomplete => '不完整';

  @override
  String get modelDownload_verifying => '正在校验下载';

  @override
  String get modelDownload_useModel => '使用此模型';

  @override
  String modelDownload_removeFailed(String error) {
    return '无法移除模型：$error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => '压缩';

  @override
  String chatCompression_label(String mode) {
    return '压缩：$mode';
  }

  @override
  String get chatCompression_off => '关闭';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle => '适用于你在此聊天中发送的消息。保存在本机。';

  @override
  String get chatCompression_offDescription => '不压缩。按输入内容原样发送，所有应用都能读取，但不节省字节。';

  @override
  String get chatCompression_smazDescription =>
      '针对短文本的无损压缩。接收方的应用必须支持 SMAZ，否则其他应用会显示无法阅读的“s:…”文本。仅在能缩小消息时才会使用，因此并非每条消息都会被压缩。';

  @override
  String get chatCompression_cyr2latDescription =>
      '非无损。会把部分西里尔字母替换为外形相似的拉丁字母（А→A、З→3）以节省字节。无需解码，在任何应用中都能阅读，但实际字符会改变，包括你在此发送的消息。复制、搜索和技术性文本可能受到影响。效果取决于所选配置。';

  @override
  String get chatCompression_profile => 'Cyr2Lat 配置';

  @override
  String get chatCompression_noStorageId => '此频道从无线电同步完成之前，无法更改压缩设置。';

  @override
  String get chatCompression_saveFailed => '无法保存压缩设置。当前显示的是已保存的设置。';

  @override
  String get messageMeta_smazCompressed => '已 SMAZ 压缩';

  @override
  String get addContact_title => '添加联系人';

  @override
  String get addContact_infoBanner => '如果你知道想联系对象的公钥，无需等待对方广播，即可手动添加。';

  @override
  String get addContact_contactType => '联系人类型';

  @override
  String get addContact_name => '名称';

  @override
  String get addContact_nameRequired => '请输入名称';

  @override
  String get addContact_publicKeyHex => '公钥（十六进制）';

  @override
  String get addContact_publicKeyRequired => '请输入公钥';

  @override
  String get addContact_publicKeyInvalid => '公钥必须为 64 个十六进制字符（32 字节）';

  @override
  String get addContact_clipboardKeyLoaded => '已填入公钥。请选择联系人类型、输入名称，然后点按保存。';

  @override
  String get addContact_fromDiscovered => '从已发现的联系人添加';

  @override
  String get addContact_saveFailed => '添加联系人失败。';

  @override
  String get coordinateMap_title => '位置';

  @override
  String get coordinate_copyLocation => '复制位置';

  @override
  String get coordinate_openInMaps => '在地图中打开';

  @override
  String get coordinate_copied => '位置已复制';

  @override
  String get chess_menuGames => '国际象棋对局';

  @override
  String chess_menuGamesCount(int count) {
    return '国际象棋对局 ($count)';
  }

  @override
  String get chess_sheetTitle => '国际象棋';

  @override
  String get chess_sectionNewGame => '新对局';

  @override
  String get chess_sectionYourGames => '我的对局';

  @override
  String get chess_sectionInvites => '公开邀请';

  @override
  String get chess_sectionLive => '进行中的对局';

  @override
  String get chess_sectionFinished => '已结束';

  @override
  String get chess_newChallenge => '挑战某人';

  @override
  String get chess_newChallengeSubtitle => '从此频道最近发言的人中选择';

  @override
  String get chess_newOpenInvite => '发布公开邀请';

  @override
  String get chess_newOpenInviteSubtitle => '此频道中的任何人都可以接受';

  @override
  String get chess_emptyTitle => '还没有对局';

  @override
  String get chess_emptySubtitle => '挑战某人或发布公开邀请。频道中的任何人都可以观战。';

  @override
  String chess_vs(String white, String black) {
    return '$white 对 $black';
  }

  @override
  String get chess_unknownPlayer => '未知';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter 向 $target 发起了挑战';
  }

  @override
  String get chess_rowYourOpenInvite => '你的公开邀请';

  @override
  String chess_rowYourChallenge(String name) {
    return '你向 $name 发起了挑战';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return '与 $name 的对局';
  }

  @override
  String get chess_rowStarting => '等待对局开始';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return '第 $number 步 · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name 正在寻找对手';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name 向你发起了挑战';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return '每步用时: $deadline';
  }

  @override
  String get chess_accept => '接受';

  @override
  String get chess_decline => '拒绝';

  @override
  String get chess_remove => '移除';

  @override
  String get chess_cancelInvite => '取消邀请';

  @override
  String get chess_cancelInviteTitle => '取消此邀请？';

  @override
  String get chess_sendFailed => '无法发送。请检查无线电连接。';

  @override
  String chess_challengeSent(String name) {
    return '已向 $name 发送挑战';
  }

  @override
  String get chess_inviteSent => '公开邀请已发布';

  @override
  String get chess_pickOpponent => '选择挑战对象';

  @override
  String get chess_noRecentSenders => '此频道最近没有人发言。';

  @override
  String get chess_deadlineLabel => '每步用时';

  @override
  String get chess_deadlineNone => '不限时';

  @override
  String get chess_deadline15m => '15 分钟';

  @override
  String get chess_deadline1h => '1 小时';

  @override
  String get chess_deadline6h => '6 小时';

  @override
  String get chess_deadline1d => '1 天';

  @override
  String get chess_deadline3d => '3 天';

  @override
  String get chess_colourLabel => '你的颜色';

  @override
  String get chess_colourRandom => '随机';

  @override
  String get chess_colourWhite => '白方';

  @override
  String get chess_colourBlack => '黑方';

  @override
  String get chess_sendChallenge => '发送挑战';

  @override
  String get chess_postInvite => '发布邀请';

  @override
  String get chess_gameGone => '此对局已不可用。';

  @override
  String chess_playerYou(String name) {
    return '$name (你)';
  }

  @override
  String get chess_toMoveChip => '该走棋';

  @override
  String get chess_statusYourMove => '轮到你了';

  @override
  String chess_statusWaiting(String name) {
    return '等待 $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '轮到 $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '本步剩余 $time';
  }

  @override
  String get chess_statusOverdue => '本步用时已到';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name 提议和棋';
  }

  @override
  String get chess_statusUnknownPosition => '下一步走棋后将显示棋盘。';

  @override
  String get chess_statusUnverified => '尚未确认对局双方。请求更新以进行确认。';

  @override
  String get chess_statusPlayersUnchecked => '对局双方未确认：这部手机没有收到邀请。';

  @override
  String get chess_statusMoveUnconfirmed => '你的这一步可能没有发出。请点按“请求更新”重新发送。';

  @override
  String get chess_actionResign => '认输';

  @override
  String get chess_actionOfferDraw => '提议和棋';

  @override
  String get chess_actionAcceptDraw => '接受和棋';

  @override
  String get chess_actionClaimTimeout => '超时判胜';

  @override
  String get chess_actionNudge => '请求更新';

  @override
  String get chess_actionNudgeTooltip => '请对局双方重新发送最新一步';

  @override
  String get chess_resignConfirmTitle => '认输并结束此对局？';

  @override
  String get chess_resignConfirmBody => '对手将获胜。';

  @override
  String get chess_movesTitle => '棋谱';

  @override
  String get chess_noMovesYet => '还没有走棋';

  @override
  String get chess_movesMissed => '(缺失)';

  @override
  String get chess_promoteTitle => '升变为';

  @override
  String get chess_pieceQueen => '后';

  @override
  String get chess_pieceRook => '车';

  @override
  String get chess_pieceBishop => '象';

  @override
  String get chess_pieceKnight => '马';

  @override
  String get chess_pieceKing => '王';

  @override
  String get chess_piecePawn => '兵';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square：白$piece';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square：黑$piece';
  }

  @override
  String get chess_resultDraw => '和棋';

  @override
  String chess_resultWon(String name) {
    return '$name 获胜';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => '将死';

  @override
  String get chess_endResignation => '认输';

  @override
  String get chess_endTimeout => '超时';

  @override
  String get chess_endDrawAgreed => '协议和棋';

  @override
  String get chess_endStalemate => '逼和';

  @override
  String get chess_endInsufficient => '子力不足无法将死';

  @override
  String get chess_endFiftyMoves => '五十步规则';

  @override
  String get chess_endRepetition => '重复局面';

  @override
  String get chess_endCancelled => '邀请已取消';

  @override
  String get chess_endDeclined => '挑战已被拒绝';

  @override
  String get chess_endExpired => '邀请已过期';

  @override
  String get chess_endTaken => '已被其他人抢先接受';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours 小时 $minutes 分钟';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days 天 $hours 小时';
  }

  @override
  String get chess_notificationSender => '国际象棋';

  @override
  String chess_notifyChallenge(String name) {
    return '$name 向你发起了对局挑战';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name 接受了你的对局';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name 接受了你的对局。你执白，轮到你走棋。';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name 拒绝了你的挑战';
  }

  @override
  String get chess_notifyTaken => '其他人已抢先接受该对局';

  @override
  String get chess_notifyGameStartedYourMove => '对局已开始。你执白，轮到你走棋。';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name 走了 $move。轮到你了。';
  }

  @override
  String chess_notifyGameOver(String name) {
    return '你与 $name 的对局已结束';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name 认输了。你获胜。';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name 提议和棋';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name 接受了和棋';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name 申请超时判胜';
  }

  @override
  String get messageUrlImageLoadFailed => '无法加载图片';

  @override
  String get repeater_accessRegionsTitle => '访问与区域';

  @override
  String get repeater_aclAdd => '添加伴侣设备';

  @override
  String get repeater_aclAddAction => '添加伴侣设备';

  @override
  String get repeater_aclEmpty => 'ACL 中没有伴侣设备';

  @override
  String get repeater_aclInvalidPubkey => '请输入完整的公钥（64 位十六进制字符）';

  @override
  String repeater_aclLoadFailed(String error) {
    return '无法加载 ACL：$error';
  }

  @override
  String get repeater_aclLoadHint => '点按刷新，从中继器加载 ACL';

  @override
  String get repeater_aclManualAdd => '添加';

  @override
  String get repeater_aclManualEntry => '公钥';

  @override
  String get repeater_aclManualEntryHelper => '完整的十六进制公钥（64 个字符）';

  @override
  String get repeater_aclNoCompanionsFound => '未找到伴侣设备';

  @override
  String get repeater_aclRefresh => '刷新 ACL';

  @override
  String repeater_aclRemoveAction(String name) {
    return '移除 $name';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return '要将 $name 从 ACL 中移除吗？';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => '从 ACL 中移除';

  @override
  String get repeater_aclRemoveTooltip => '从 ACL 中移除';

  @override
  String get repeater_aclRole => '角色';

  @override
  String get repeater_aclRoleAdmin => '管理员';

  @override
  String get repeater_aclRoleGuest => '访客';

  @override
  String get repeater_aclRoleReadOnly => '只读';

  @override
  String get repeater_aclRoleReadWrite => '读写';

  @override
  String get repeater_aclScreenTitle => '访问控制列表';

  @override
  String get repeater_aclSearch => '搜索伴侣设备';

  @override
  String get repeater_aclTileSubtitle => '允许登录此中继器的伴侣设备';

  @override
  String get repeater_aclTitle => '访问控制';

  @override
  String get repeater_aclUnknownNode => '未知节点';

  @override
  String get repeater_cliCommandCopied => '命令已复制';

  @override
  String get repeater_cliResendCommand => '重新发送命令';

  @override
  String get repeater_regionsAdd => '添加区域';

  @override
  String get repeater_regionsAddAction => '添加区域';

  @override
  String repeater_regionsChildOf(String parent) {
    return '$parent 的子区域';
  }

  @override
  String get repeater_regionsDefault => '默认区域';

  @override
  String get repeater_regionsDefaultHelper => '用于此中继器自身流量的范围';

  @override
  String get repeater_regionsDefaultNone => '无';

  @override
  String get repeater_regionsEmpty => '尚未定义区域';

  @override
  String get repeater_regionsFloodAllowed => '允许泛洪';

  @override
  String get repeater_regionsFloodAllowTooltip => '允许泛洪';

  @override
  String get repeater_regionsFloodDenied => '禁止泛洪';

  @override
  String get repeater_regionsFloodDenyTooltip => '禁止泛洪';

  @override
  String get repeater_regionsHasChildren => '它有子区域。请先删除子区域';

  @override
  String get repeater_regionsHome => '所属区域';

  @override
  String get repeater_regionsHomeHelper => '此中继器在区域树中的位置';

  @override
  String repeater_regionsLoadFailed(String error) {
    return '无法加载区域：$error';
  }

  @override
  String get repeater_regionsLoadHint => '点按刷新，从中继器加载区域';

  @override
  String get repeater_regionsParent => '上级区域';

  @override
  String get repeater_regionsParentHelper => '可选。将新区域放在现有区域之下';

  @override
  String get repeater_regionsRefresh => '刷新区域';

  @override
  String repeater_regionsRemoveAction(String name) {
    return '移除 $name';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return '要从中继器中移除 $name 吗？';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => '移除区域';

  @override
  String get repeater_regionsRemoveTooltip => '移除区域';

  @override
  String get repeater_regionsScreenTitle => '中继器区域';

  @override
  String get repeater_regionsTileSubtitle => '此中继器的泛洪区域和所属区域';

  @override
  String get repeater_regionsTitle => '区域';

  @override
  String get repeater_regionsWildcard => '不限范围 (*)';

  @override
  String get repeater_startOta => '开始OTA';

  @override
  String get repeater_startOtaConfirm => '这会将转发节点置于OTA模式。是否继续?';

  @override
  String get repeater_startOtaSubtitle => '这会将转发节点置于OTA模式';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return '上次连接：$time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => '上次连接：刚才';

  @override
  String get deviceInfo_storage => '存储';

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
  String get deviceInfo_device => '设备';

  @override
  String get deviceInfo_model => '型号';

  @override
  String get deviceInfo_buildDate => '构建日期';

  @override
  String get deviceInfo_runningSince => '启动时间';

  @override
  String get deviceInfo_radioClock => '无线电时钟';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '慢 $duration';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '快 $duration';
  }

  @override
  String get deviceInfo_clockInSync => '已同步';

  @override
  String get deviceInfo_connection => '连接';

  @override
  String get deviceInfo_link => '连接方式';

  @override
  String get deviceInfo_connectedSince => '连接时间';

  @override
  String get deviceInfo_lastConnected => '上次连接';

  @override
  String get deviceInfo_signal => '信号';

  @override
  String get deviceInfo_signalUpdated => '每10秒更新一次';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => '蓝牙 PIN';

  @override
  String get deviceInfo_pinFixed => '固定';

  @override
  String get deviceInfo_pinNotFixed => '未固定';

  @override
  String get deviceInfo_pinNotFixedHint => '随机或 123456';

  @override
  String get deviceInfo_reportPinNotFixed => '未固定（随机或默认）';

  @override
  String get deviceInfo_locationSet => '已设置';

  @override
  String get deviceInfo_locationNotSet => '未设置';

  @override
  String get deviceInfo_showPin => '显示 PIN';

  @override
  String get deviceInfo_hidePin => '隐藏 PIN';

  @override
  String get deviceInfo_frequency => '频率';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'TX 功率';

  @override
  String get deviceInfo_hashSize => '哈希大小';

  @override
  String get deviceInfo_repeat => '中继';

  @override
  String get deviceInfo_on => '开启';

  @override
  String get deviceInfo_off => '关闭';

  @override
  String get deviceInfo_airtimeDescription => '无线电启动以来的总计';

  @override
  String get deviceInfo_privacy => '隐私';

  @override
  String get deviceInfo_transmit => '发射';

  @override
  String get deviceInfo_receive => '接收';

  @override
  String get deviceInfo_telemetryDescription => '来自你的无线电，打开或刷新页面时更新';

  @override
  String get deviceInfo_asText => '纯文本';

  @override
  String get deviceInfo_viewAsText => '以纯文本查看';

  @override
  String get deviceInfo_copied => '设备信息已复制';

  @override
  String get deviceInfo_saved => '设备信息已保存';

  @override
  String get deviceInfo_reportGenerated => '生成时间';

  @override
  String get deviceInfo_protocolVersion => '协议版本';

  @override
  String get deviceInfo_customVars => '自定义变量';

  @override
  String get deviceInfo_maxTxPower => '最大 TX 功率';

  @override
  String get deviceInfo_noiseFloor => '底噪';

  @override
  String get deviceInfo_lastRssi => '上次 RSSI';

  @override
  String get deviceInfo_lastSnr => '上次 SNR';

  @override
  String deviceInfo_db(String db) {
    return '$db dB';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '$days天$hours小时';
  }

  @override
  String deviceInfo_durationHours(int hours, int minutes) {
    return '$hours小时$minutes分';
  }

  @override
  String deviceInfo_durationMinutes(int minutes, int seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String deviceInfo_durationSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String deviceInfo_forDays(int days, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days 天',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 小时',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days 天',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 小时',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String deviceInfo_forSeconds(int seconds) {
    return '$seconds 秒';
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
  String get deviceInfo_app => '应用';

  @override
  String get shareContact_title => '分享联系人';

  @override
  String get shareContact_scanHint => '扫描以添加此联系人';

  @override
  String get shareContact_copyKey => '复制公钥';

  @override
  String get shareContact_shareFailed => '无法分享联系人';

  @override
  String get shareContact_info => '要与某人直接聊天，双方的联系人中都必须有对方。';

  @override
  String chat_joinHashtagTitle(String tag) {
    return '加入 #$tag？';
  }

  @override
  String get chat_joinHashtagPublicBody => '这将添加一个公开标签频道。任何人都可以加入。';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return '这将为$community添加一个社区标签频道。只有该社区的成员可以加入。';
  }

  @override
  String get chat_joinHashtagAction => '加入';

  @override
  String chat_joinHashtagFailed(String tag) {
    return '无法加入 #$tag';
  }

  @override
  String get mention_suggestions => '提及建议';

  @override
  String get mention_recent => '最近';

  @override
  String get repeater_deviceInfoSubtitle => '固件和运营者信息';

  @override
  String get repeaterInfo_operatorInfo => '运营者信息';

  @override
  String get repeaterInfo_firmwareCopied => '固件版本已复制';

  @override
  String repeaterInfo_basedOn(String version) {
    return '基于 MeshCore $version';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return '构建 $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied => '运营者信息已复制';

  @override
  String get repeaterInfo_ownerInfoFailed => '转发节点无响应';

  @override
  String get repeaterInfo_needsFirmware =>
      '此转发节点的固件不提供版本或运营者信息。需要 v1.12 或更高版本。';

  @override
  String get repeaterInfo_adminDetails => '管理员详情';

  @override
  String get repeaterInfo_adminDetailsDescription => '仅在点按时请求';

  @override
  String get repeaterInfo_tapToLoad => '点按加载';

  @override
  String get repeaterInfo_lastReset => '上次复位';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return '关机：$reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => '此固件不支持';

  @override
  String get repeaterInfo_notOnBoard => '此开发板不支持';

  @override
  String get repeaterInfo_power => '电源';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB：$state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return '太阳能：$state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return '外部电源：$state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return '充电：$state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item：无响应';
  }

  @override
  String get common_yes => '是';

  @override
  String get common_no => '否';

  @override
  String get repeaterInfo_operatorInfoNotSet => '未设置';

  @override
  String get mcoimg_drawAction => '绘制图片 (MCOimg)';

  @override
  String get mcoimg_received => '已收到图片';

  @override
  String get mcoimg_cannotSend => 'MCOimg 无法放入单个数据包';

  @override
  String get mcoimg_saved => '图片已保存';

  @override
  String get mcoimg_startTitle => '发送绘图';

  @override
  String get mcoimg_drawNew => '绘制新的 MCOimg';

  @override
  String get mcoimg_drawShapes => '用形状和文字绘制';

  @override
  String get mcoimg_importPicture => '导入图片';

  @override
  String get mcoimg_couldNotReadImage => '无法读取该图片';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version (${bytes}B)';
  }

  @override
  String get mcoimg_importTitle => '导入图片';

  @override
  String get mcoimg_size => '大小';

  @override
  String get mcoimg_palette => '调色板';

  @override
  String get mcoimg_paletteMonochrome => '单色';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => '抖动';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return '为放入单个数据包，使用 $profile，$width × $height';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget 字节 · 1 个数据包';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget 字节 · 1 个数据包 · 放不下';
  }

  @override
  String get mcoimg_useInEditor => '在编辑器中使用';

  @override
  String get mcoimg_transportChannelData => '频道数据';

  @override
  String get mcoimg_transportChannelText => '频道文本';

  @override
  String get mcoimg_transportDirectMessage => '私信';

  @override
  String get mcoimg_sendTitle => '发送 MCOimg';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget 字节';
  }

  @override
  String get mcoimg_airtime => '空中时间';

  @override
  String get mcoimg_airtimeUnknown => '未知';

  @override
  String get mcoimg_conversionWarning => '此编码会转换绘图，颜色或可编辑性可能改变。';

  @override
  String get mcoimg_doesNotFit => '放不下';

  @override
  String get mcoimg_saveAsPng => '保存为 PNG';

  @override
  String get mcoimg_copyPayload => '复制载荷';

  @override
  String get mcoimg_payloadCopied => '图片载荷已复制';

  @override
  String get mcoimg_unsupportedFormat => '不支持的图片格式';

  @override
  String get mcoimg_decodeFailed => '无法显示此图片';

  @override
  String get mcoimg_editorTitle => '绘制 MCOimg';

  @override
  String get mcoimg_textTitle => '文字';

  @override
  String get mcoimg_textHint => '要绘制的文字';

  @override
  String get mcoimg_canvasSize => '画布大小';

  @override
  String get mcoimg_previewAndSend => '预览并发送';

  @override
  String get mcoimg_toolPencil => '铅笔';

  @override
  String get mcoimg_toolEraser => '橡皮擦';

  @override
  String get mcoimg_toolFill => '填充';

  @override
  String get mcoimg_toolPickColor => '取色';

  @override
  String get mcoimg_toolDot => '点';

  @override
  String get mcoimg_toolLine => '直线';

  @override
  String get mcoimg_toolRectangle => '矩形';

  @override
  String get mcoimg_toolEllipse => '椭圆';

  @override
  String get mcoimg_redo => '重做';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '超出 $bytes 字节';
  }

  @override
  String get mcoimg_airtimeOnePacket => '预计空中时间（1 个数据包，此电台）';

  @override
  String get mcoimg_encoding => '正在编码…';

  @override
  String get mcoimg_compressingFurther => '正在寻找更小的编码。你现在也可以发送。';

  @override
  String get mcoimg_senderNameUnknown => '获知电台名称后才能发送。';

  @override
  String get mcoimg_radioDisconnected => '请连接电台以发送此图片。';

  @override
  String get mcoimg_previewFailed => '此编码无法正确还原，因此无法发送。';

  @override
  String get mcoimg_encodeFailed => '无法对此绘图编码。请减少颜色或文字。';

  @override
  String get mcoimg_flattenToV3 => '合并为 v3（不可编辑，文字变为像素）';

  @override
  String get mcoimg_flattenWarning => '线条、形状和文字会变成像素，接收方无法编辑。';

  @override
  String get mcoimg_keepEditing => '继续编辑';

  @override
  String get mcoimg_sendFailed => '图片未发送。你的绘图已保留。';

  @override
  String get mcoimg_sendUnconfirmed => '电台未确认，图片可能没有发出。你的绘图已保留。';

  @override
  String get mcoimg_sendNoLongerFits => '图片已无法放入单个数据包。你的绘图已保留。';

  @override
  String get mcoimg_sendConnectionChanged => '连接已改变。请检查预览后重新发送。';

  @override
  String get mcoimg_imagePreview => '图片';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => '原始文本';

  @override
  String get mcoimg_sendFailedRow => '未发送';

  @override
  String get mcoimg_sendUnconfirmedRow => '未确认';

  @override
  String get mcoimg_toolSelect => '选择并移动';

  @override
  String get mcoimg_toolPan => '移动视图';

  @override
  String get mcoimg_toolPath => '折线';

  @override
  String get mcoimg_toolWave => '曲线';

  @override
  String get mcoimg_strokeColor => '线条颜色';

  @override
  String get mcoimg_fillColor => '填充颜色';

  @override
  String get mcoimg_noFill => '无填充';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return '线宽 $width';
  }

  @override
  String get mcoimg_thinner => '线条变细';

  @override
  String get mcoimg_thicker => '线条变粗';

  @override
  String get mcoimg_closedShape => '闭合形状';

  @override
  String get mcoimg_finishPath => '完成折线';

  @override
  String get mcoimg_layers => '图层';

  @override
  String get mcoimg_pixelLayer => '像素图层';

  @override
  String mcoimg_layerText(String text) {
    return '文字：$text';
  }

  @override
  String get mcoimg_layerGroup => '组';

  @override
  String get mcoimg_bringForward => '上移一层';

  @override
  String get mcoimg_sendBackward => '下移一层';

  @override
  String get mcoimg_showLayer => '显示图层';

  @override
  String get mcoimg_hideLayer => '隐藏图层';

  @override
  String get mcoimg_hiddenNotSent => '隐藏的图层会保留在此处，但不会被发送。';

  @override
  String get mcoimg_applyStyle => '使用当前颜色和线宽';

  @override
  String get mcoimg_editText => '编辑文字';

  @override
  String get mcoimg_deeperCurve => '加大弯曲';

  @override
  String get mcoimg_shallowerCurve => '减小弯曲';

  @override
  String get mcoimg_flipCurve => '翻转曲线';

  @override
  String get mcoimg_zoomIn => '放大';

  @override
  String get mcoimg_zoomOut => '缩小';

  @override
  String get mcoimg_fitToView => '适应视图';

  @override
  String get mcoimg_pixelGrid => '像素网格';

  @override
  String get mcoimg_customSize => '自定义大小';

  @override
  String get mcoimg_width => '宽度';

  @override
  String get mcoimg_height => '高度';

  @override
  String get mcoimg_sizeRange => '1 到 256';

  @override
  String get mcoimg_apply => '应用';

  @override
  String get mcoimg_pixelPresets => '像素绘图';

  @override
  String get mcoimg_vectorPresets => '形状和文字';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return '灰度 $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return '宽色域 $colors';
  }

  @override
  String get mcoimg_paletteCurrent => '当前调色板';

  @override
  String get mcoimg_paletteRemapNote => '已绘制的颜色会变为新调色板中最接近的颜色。';

  @override
  String get mcoimg_customColor => '自定义颜色';

  @override
  String get mcoimg_customColorRequested => '所选颜色';

  @override
  String get mcoimg_customColorNearest => '调色板中最接近的颜色';

  @override
  String get mcoimg_red => '红';

  @override
  String get mcoimg_green => '绿';

  @override
  String get mcoimg_blue => '蓝';

  @override
  String get mcoimg_useColor => '使用此颜色';

  @override
  String mcoimg_colorSwatch(String hex) {
    return '颜色 $hex';
  }

  @override
  String get mcoimg_transparent => '透明';

  @override
  String get mcoimg_clearTitle => '清空画布？';

  @override
  String get mcoimg_clearMessage => '你绘制的所有内容都将被清除。';

  @override
  String get mcoimg_discardTitle => '放弃此绘图？';

  @override
  String get mcoimg_discardMessage => '对此绘图的更改将会丢失。';

  @override
  String get mcoimg_discard => '放弃';

  @override
  String get mcoimg_tooManyColors => '此绘图已使用 64 种颜色。请选择已使用的颜色。';

  @override
  String get mcoimg_noTransparentColor => '此调色板的所有颜色都已在图片中使用，没有可用作透明的颜色。';

  @override
  String get mcoimg_transparencyDropped => '此调色板没有多余颜色用于透明，因此透明部分现在变为白色。';

  @override
  String get mcoimg_textUnsupported => '此文字包含无法发送的字符。';

  @override
  String mcoimg_fontSize(int size) {
    return '文字大小 $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => '文本框延伸到右边缘';

  @override
  String mcoimg_textBoxWidth(int width) {
    return '文本框宽度 $width';
  }

  @override
  String get mcoimg_alignLeft => '左对齐';

  @override
  String get mcoimg_alignCenter => '居中';

  @override
  String get mcoimg_alignRight => '右对齐';

  @override
  String get mcoimg_sizePending => '正在测量大小…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget 字节 · 可以放下';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget 字节 · 超出 $over';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return '绘图画布，$width × $height';
  }

  @override
  String get mcoimg_moreOptions => '更多选项';

  @override
  String get mcoimg_textSheetTitle => '文字';

  @override
  String get mcoimg_importTooLarge => '该图片过大，无法导入';

  @override
  String get mcoimg_importCrop => '裁剪';

  @override
  String get mcoimg_cropAspectOriginal => '原始比例';

  @override
  String get mcoimg_cropAspectSquare => '正方形';

  @override
  String get mcoimg_cropAspectFree => '自由';

  @override
  String get mcoimg_cropReset => '重置裁剪';

  @override
  String get mcoimg_cropAreaLabel => '裁剪区域。拖动可移动，拖动角可调整大小。';

  @override
  String get mcoimg_importPreview => '预览';

  @override
  String get mcoimg_importOriginal => '原图';

  @override
  String get mcoimg_importResult => '发送效果';

  @override
  String get mcoimg_importQuality => '大小和颜色';

  @override
  String get mcoimg_scaling => '缩放方式';

  @override
  String get mcoimg_scalingPixelArt => '像素画';

  @override
  String get mcoimg_scalingPhoto => '照片';

  @override
  String get mcoimg_scalingHelp => '像素画保留清晰边缘和准确颜色。照片会混合相邻像素，使明暗更平滑。';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count 色';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count 级灰度';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count 色（扩展色集）';
  }

  @override
  String get mcoimg_paletteExact => '此调色板包含图片中的所有颜色。';

  @override
  String get mcoimg_transparency => '透明度';

  @override
  String get mcoimg_transparencyHelp =>
      'MCOimg 的像素要么完全透明，要么不透明。半透明像素会变为透明，或与背景色混合。';

  @override
  String get mcoimg_transparencyKeep => '保持透明';

  @override
  String get mcoimg_transparencyFill => '填充背景';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return '不透明度低于 $percent% 时变透明';
  }

  @override
  String get mcoimg_backgroundColor => '背景颜色';

  @override
  String get mcoimg_colorWhite => '白色';

  @override
  String get mcoimg_colorLightGray => '浅灰色';

  @override
  String get mcoimg_colorDarkGray => '深灰色';

  @override
  String get mcoimg_colorBlack => '黑色';

  @override
  String get mcoimg_colorRed => '红色';

  @override
  String get mcoimg_colorGreen => '绿色';

  @override
  String get mcoimg_colorBlue => '蓝色';

  @override
  String get mcoimg_colorYellow => '黄色';

  @override
  String get mcoimg_bytesLabel => '字节';

  @override
  String get mcoimg_format => '格式';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => '正在更新预览…';

  @override
  String get mcoimg_tryHarder => '深入尝试';

  @override
  String get mcoimg_tryHarderHelp => '花更长时间寻找更小的编码，可能需要一些时间。';

  @override
  String get mcoimg_tryingHarder => '正在深入尝试…';

  @override
  String get mcoimg_tooBigTitle => '太大，无法直接发送';

  @override
  String mcoimg_tooBigBody(int over) {
    return '超出单个数据包上限 $over 字节。你仍可在编辑器中打开并简化，或选择更小的尺寸或调色板。';
  }

  @override
  String get mcoimg_sendAsPhoto => '改为以照片发送';

  @override
  String get mcoimg_optimizeToFit => '优化以放入';

  @override
  String get mcoimg_optimizeToFitHelp =>
      '此绘图无法放入单个数据包。请选择一个能放下的版本。在你选择之前不会有任何改变。';

  @override
  String get mcoimg_optimizeToFitCurrent => '当前';

  @override
  String get mcoimg_fitExactPalette => '相同颜色，更小的调色板';

  @override
  String mcoimg_fitPalette(String palette) {
    return '减少颜色：$palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return '缩小：$width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height，$palette';
  }

  @override
  String get mcoimg_fitNone => '没有能放下的更小版本。请简化绘图或减少颜色。';

  @override
  String get mcoimg_fitSearching => '正在寻找能放下的版本…';

  @override
  String get mcoimg_useThisVersion => '使用此版本';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes 字节';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name 与 $opponent 开始了一盘国际象棋';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name 走了 $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name 认输了';
  }

  @override
  String get chess_noticeWatch => '观战';

  @override
  String get appSettings_gameNotices => '频道中的对局提示';

  @override
  String get appSettings_gameNoticesSubtitle =>
      '在频道聊天中显示国际象棋对局。可以在某个频道的菜单里单独隐藏。隐藏不会中断对局。';

  @override
  String get channels_gameNotices => '对局提示';

  @override
  String get channels_gameNoticesShown => '在此频道显示';

  @override
  String get channels_gameNoticesHidden => '在此频道隐藏';

  @override
  String get channels_gameNoticesDefault => '使用应用默认设置';

  @override
  String get chess_moveConfirmTitle => '走这一步？';

  @override
  String chess_moveConfirmBody(String move) {
    return '确定要走 $move 吗？';
  }

  @override
  String get chess_moveConfirmPlay => '走棋';

  @override
  String get companionCli_title => 'Companion 命令行';

  @override
  String get companionCli_noReply => '未收到回复。';

  @override
  String get companionCli_requiresFirmware => '需要固件 v1.18+（版本代码 14+）';

  @override
  String get settings_companionCliSubtitle => '在此无线电上运行命令';

  @override
  String get settings_contactsAndPrivacy => '联系人与隐私';

  @override
  String appSettings_chatTextSize(int percent) {
    return '聊天文字大小：$percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle => '也可以在聊天中用两指缩放';

  @override
  String get appSettings_chatTextSizeSample => '您的消息将显示成这样。';

  @override
  String get appSettings_chatTextSizeReset => '恢复默认大小';

  @override
  String get chat_messagePrivately => '私信';

  @override
  String chat_senderNotHeard(String name) {
    return '尚未收到 $name 的广播，暂时无法私信。';
  }

  @override
  String get chat_addSenderTitle => '添加到联系人？';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name 不在您的联系人中。要添加并发送私信吗？';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return '哪一个 $name？';
  }

  @override
  String get chat_pickSenderSubtitle => '有多个节点使用此名称';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return '联系人已满（$count/$max）';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return '选择一个联系人，用 $name 替换';
  }

  @override
  String get chat_contactsFullNoRoom => '联系人已满，且全部是收藏。请先删除一个。';

  @override
  String get chat_leastRecentlyActive => '最久未活动';

  @override
  String get chat_replaceContactTitle => '替换联系人？';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return '从无线电联系人中删除 $oldName 并添加 $newName？与 $oldName 的聊天记录会保留。';
  }

  @override
  String get chat_replaceContactConfirm => '替换';

  @override
  String get shareChannel_title => '分享频道';

  @override
  String get shareChannel_scanHint => '扫描此二维码加入频道';

  @override
  String get shareChannel_warning => '任何拿到此二维码的人都能在此频道中阅读和发言。请只分享给您信任的人。';

  @override
  String get shareChannel_copyLink => '复制链接';

  @override
  String get shareChannel_linkCopied => '频道链接已复制';

  @override
  String get shareChannel_shareFailed => '无法分享频道';

  @override
  String channelSender_options(String name) {
    return '$name 的选项';
  }

  @override
  String get scanner_noRadiosTitle => '未找到无线电';

  @override
  String get scanner_checkRadioOn => '无线电开机了吗？在附近吗？';

  @override
  String get scanner_checkNotInUse => '它是否已连接到其他手机或应用？请先在那里断开。';

  @override
  String get scanner_checkBluetoothAllowed => '蓝牙是否已开启，并允许此应用使用？';

  @override
  String get scanner_scanFailedTitle => '扫描失败';

  @override
  String get scanner_scanFailedMessage => '请关闭蓝牙再重新打开，然后点按“扫描”。';

  @override
  String get scanner_locationOffMessage =>
      '此版本的 Android 需要借助位置信息才能查找蓝牙设备。请开启“位置信息”，然后点按“扫描”。';

  @override
  String get scanner_notAllowedTitle => '此应用无权使用蓝牙';

  @override
  String get scanner_notAllowedMessage => '打开设备设置，允许此应用使用蓝牙，然后再次点按“扫描”。';

  @override
  String get scanner_notAllowedAndroidMessage =>
      '打开 Android 设置，依次进入“应用”、本应用、“权限”。允许“附近的设备”（Android 11 及更早版本请允许“位置信息”），然后再次点按“扫描”。';

  @override
  String get login_passwordRejected => '密码不正确，请检查后重试。';

  @override
  String get login_noAnswer =>
      '没有回应。对方可能已关机或超出范围，也可能是密码错误：密码错误时常常没有回复。请检查密码，或在此更改路由后重试。';

  @override
  String get login_notSent => '无法发送登录请求。请确认无线电仍已连接，然后重试。';

  @override
  String get login_usingSavedPassword => '正在使用已保存的密码登录…';

  @override
  String get snrIndicator_about => '此图标显示您的无线电接收附近转发节点的情况。格数越多，信号越强。';

  @override
  String get snrIndicator_noneHeard =>
      '您的无线电还没有直接收到任何转发节点。收到后，这里会显示信号，点按即可查看列表。';

  @override
  String get contacts_showOnMap => '在地图上显示';

  @override
  String get contacts_myCode => '我的二维码';

  @override
  String get nav_chats => '聊天';

  @override
  String get chats_search => '搜索聊天和消息';

  @override
  String get chats_filterPeople => '个人';

  @override
  String get chats_noUnread => '没有未读内容';

  @override
  String get chats_noPeople => '还没有与个人的消息';

  @override
  String get chats_noPeopleHint => '选择一个联系人发消息，对话会显示在这里。';

  @override
  String get chats_empty => '还没有聊天';

  @override
  String get chats_emptyHint => '点按 + 给别人发消息或添加频道。对话会显示在这里。';

  @override
  String get chats_new => '新建聊天或频道';

  @override
  String get chats_messageContact => '给联系人发消息';

  @override
  String get chats_noContactsHint => '请先添加联系人，然后就能给对方发消息。';

  @override
  String get chats_manageChannels => '管理频道';

  @override
  String get chats_pin => '置顶';

  @override
  String get chats_unpin => '取消置顶';

  @override
  String get chats_pinned => '已置顶';

  @override
  String get chats_markAllReadConfirm => '将所有聊天和频道标为已读？此操作无法撤销。';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name：$message';
  }

  @override
  String get chats_messages => '消息';

  @override
  String get chats_nothingFound => '未找到任何内容';

  @override
  String chats_showAll(int count) {
    return '显示全部（$count）';
  }

  @override
  String chats_moreMatches(int count) {
    return '显示最新的 $count 条消息。输入更多内容以缩小搜索范围。';
  }

  @override
  String get radioStats_dotHint => '顶栏中的圆点会在电台发送或接收时闪烁。';

  @override
  String get pathTrace_notAvailableHint => '路径上的某个节点可能超出范围或已关机。';

  @override
  String get settingsSearch_hint => '搜索设置';

  @override
  String get settingsSearch_noResults => '没有匹配的设置';

  @override
  String get settingsSearch_wordsNodeName => '我的名字, 用户名, 昵称, 改名, 名称';

  @override
  String get settingsSearch_wordsRadio => 'LoRa, 预设, 通信距离, 频率, 频段';

  @override
  String get settingsSearch_wordsTxPower => '发射功率, 信号强度, 传输距离, 信号弱, 发送功率';

  @override
  String get settingsSearch_wordsLocation => '定位, GPS, 坐标, 我在哪, 经纬度';

  @override
  String get settingsSearch_wordsShareLocation => '分享我的位置, 隐藏位置, 定位, 追踪, 隐私';

  @override
  String get settingsSearch_wordsTelemetry => '传感器, 温度, 电池, 电量, 湿度';

  @override
  String get settingsSearch_wordsAutoAdd => '自动加人, 新联系人, 加好友, 自动保存, 好友';

  @override
  String get settingsSearch_wordsTheme => '深色模式, 夜间模式, 浅色模式, 外观, 黑色背景';

  @override
  String get settingsSearch_wordsColorTheme => '颜色, 色彩, 风格, 背景, 外观';

  @override
  String get settingsSearch_wordsTextSize => '字体大小, 字号, 放大字体, 大字, 缩放';

  @override
  String get settingsSearch_wordsLanguage => '切换语言, 中文, 英文, 修改语言';

  @override
  String get settingsSearch_wordsNotifications => '提醒, 声音, 静音, 消息提示, 免打扰';

  @override
  String get settingsSearch_wordsImages => '图片, 照片, 相机, 拍照, 发图';

  @override
  String get settingsSearch_wordsBattery => '电量百分比, 电量不准, 充电, 剩余电量, 电芯';

  @override
  String get settingsSearch_wordsUnits => '公里, 英里, 距离, 米, 英尺';

  @override
  String get settingsSearch_wordsOfflineMap => '下载地图, 保存地图, 没有网络, 断网, 无网';

  @override
  String get settingsSearch_wordsMapType => '卫星图, 地图样式, 地图类型, 地形图, 图层';

  @override
  String get settingsSearch_wordsFilter => '垃圾信息, 屏蔽, 拉黑, 隐藏消息, 屏蔽词';

  @override
  String get settingsSearch_wordsTranslation => '翻译消息, 外语, 译文, 英文';

  @override
  String get settingsSearch_wordsBackup => '保存数据, 换手机, 数据迁移, 导入, 导出';

  @override
  String get settingsSearch_wordsReboot => '重新启动, 复位, 死机, 卡住, 没反应';

  @override
  String get settingsSearch_wordsDelete => '移除, 清空, 清除, 抹掉, 重置';

  @override
  String get settingsSearch_wordsClock => '时钟, 时间不对, 日期, 校时, 对时';

  @override
  String get settingsSearch_wordsLogs => '报告问题, 故障排除, 诊断, 错误, 反馈';

  @override
  String get settingsSearch_wordsAbout => '版本号, 许可证, 帮助, 软件信息';

  @override
  String get radioStats_noRepeaters => '最近 30 分钟内没有';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString 个数据包',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => '听到的中继器';

  @override
  String get repeatersHeard_info => '最近 30 分钟内无线电听到的中继器（广播、泛洪数据包和扫描应答）';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '中继器（$countString）';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return '排序：$order';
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
      other: '共 $totalString 个数据包中的 $countString 个',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first 或 $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first 或另外 $count 个',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => '哪一个？';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return '这些联系人共用 ID $id，应用无法判断无线电听到的是哪一个';
  }

  @override
  String get repeatersHeard_identifyTitle => '识别中继器';

  @override
  String get repeatersHeard_identifyDescription =>
      '请求范围内的中继器自报身份，以列出安静的中继器并区分共用的 ID';

  @override
  String get repeatersHeard_identifySend => '发送请求';

  @override
  String get repeatersHeard_identifySent => '请求已发送。应答可能需要几秒钟才能到达。';

  @override
  String get repeatersHeard_sortPackets => '数据包';

  @override
  String get repeatersHeard_sortLastHeard => '最后听到';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => '听到的数据包';

  @override
  String packetsHeard_description(int count) {
    return '最新的在前。应用保留最近 $count 个';
  }

  @override
  String get packetsHeard_empty => '无线电听到的数据包会显示在这里';

  @override
  String get packetsHeard_noMatches => '没有符合筛选条件的数据包';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新增 $count',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '显示 $count 个新数据包',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => '数据包';

  @override
  String packetsHeard_listTitle(int count) {
    return '数据包（$count）';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return '数据包（$shown/$total）';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return '$minutes 分钟内';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return '$duration内';
  }

  @override
  String get packetsHeard_duplicates => '重复';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '占 $totalString 的 $percent%';
  }

  @override
  String get packetsHeard_duplicatesHint => '只显示听到多次的数据包';

  @override
  String get packetsHeard_averageHops => '平均跳数';

  @override
  String packetsHeard_maxHops(int count) {
    return '最多 $count';
  }

  @override
  String get packetsHeard_perMinute => '每分钟';

  @override
  String get packetsHeard_average => '平均';

  @override
  String get packetsHeard_types => '类型';

  @override
  String get packetsHeard_tapToFilter => '点按筛选';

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
  String get packetsHeard_clearFilter => '清除筛选';

  @override
  String get packetsHeard_typeAdvert => '广播';

  @override
  String get packetsHeard_typeChannelMessage => '频道消息';

  @override
  String get packetsHeard_typeChannelData => '频道数据';

  @override
  String get packetsHeard_typeDirectMessage => '私信';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => '路径';

  @override
  String get packetsHeard_typeTrace => '追踪';

  @override
  String get packetsHeard_typeRequest => '请求';

  @override
  String get packetsHeard_typeResponse => '响应';

  @override
  String get packetsHeard_typeAnonRequest => '匿名请求';

  @override
  String get packetsHeard_typeControl => '控制';

  @override
  String get packetsHeard_typeMultipart => '多段';

  @override
  String get packetsHeard_typeRaw => '原始';

  @override
  String packetsHeard_typeOther(int number) {
    return '类型 $number';
  }

  @override
  String get packetsHeard_typeUnreadable => '无法读取';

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
    return '$seconds秒';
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
    return '第 $number 次听到，共 $total 次';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return '重复 $number';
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
  String get packetsHeard_via => '经';

  @override
  String packetsHeard_moreHops(int count) {
    return '还有 $count 个';
  }

  @override
  String get packetsHeard_markYours => '你的';

  @override
  String get packetsHeard_markYourScan => '你的扫描';

  @override
  String get packetsHeard_markNew => '新';

  @override
  String get packetsHeard_markBadSignature => '签名无效';

  @override
  String get packetsHeard_otherChannel => '其他频道';

  @override
  String packetsHeard_channelHash(String hash) {
    return '频道 $hash';
  }

  @override
  String get packetsHeard_encrypted => '已加密';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return '来自 $sender 的图片 · 第 $part/$total 部分';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return '来自 $sender 的图片 · 修复部分';
  }

  @override
  String get packetsHeard_picture => '图片';

  @override
  String packetsHeard_dataType(String type) {
    return '数据类型 $type';
  }

  @override
  String get packetsHeard_confirmsYours => '确认你的消息';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 部分',
    );
    return '还有 $_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '跳',
    );
    return '$done/$total $_temp0';
  }

  @override
  String get packetsHeard_traceDone => '完成';

  @override
  String get packetsHeard_discoverRequest => '发现请求';

  @override
  String get packetsHeard_discoverAnswer => '发现应答';

  @override
  String packetsHeard_tag(String tag) {
    return '标签 $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return '以 $snr 听到你';
  }

  @override
  String get packetsHeard_time => '时间';

  @override
  String get packetsHeard_path => '路径';

  @override
  String get packetsHeard_pathZeroHop => '直接从发送方听到';

  @override
  String get packetsHeard_route => '路由';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '跳',
    );
    return '还剩 $count $_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return '地区 $name';
  }

  @override
  String get packetsHeard_regionUnknown => '未知地区';

  @override
  String get packetsHeard_regionNowhere => '不转发';

  @override
  String get packetsHeard_allRegions => '所有地区';

  @override
  String get packetsHeard_signal => '信号';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => '首次听到';

  @override
  String get packetsHeard_sentAt => '发送时间';

  @override
  String get packetsHeard_compression => '压缩';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => '哈希';

  @override
  String get packetsHeard_key => '密钥';

  @override
  String get packetsHeard_name => '名称';

  @override
  String get packetsHeard_location => '位置';

  @override
  String get packetsHeard_locationNotShared => '未分享';

  @override
  String get packetsHeard_signedAt => '签名时间';

  @override
  String get packetsHeard_snrPerHop => '每跳 SNR';

  @override
  String get packetsHeard_bytes => '字节';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '字节',
    );
    return '$count $_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return '空中时间约 $ms 毫秒';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return '空中时间约 $seconds 秒';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': '头部',
      'transportCodes': '传输代码',
      'pathLength': '路径长度',
      'path': '路径',
      'snrs': 'SNR',
      'destination': '目标',
      'source': '来源',
      'senderKey': '发送方密钥',
      'mac': 'MAC',
      'encrypted': '加密数据',
      'channelHash': '频道哈希',
      'publicKey': '公钥',
      'timestamp': '时间戳',
      'signature': '签名',
      'flags': '标志',
      'location': '位置',
      'features': '功能',
      'name': '名称',
      'ackCode': 'ACK 代码',
      'multipart': '分段',
      'tag': '标签',
      'authCode': '认证代码',
      'traceFlags': '标志',
      'traceRoute': '路由',
      'controlType': '子类型',
      'typeFilter': '类型筛选',
      'since': '起始时间',
      'snr': 'SNR',
      'key': '密钥',
      'other': '数据',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': '传输泛洪',
      'flood': '泛洪',
      'direct': '直连',
      'other': '传输直连',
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
      other: '字节',
    );
    return '$count x $width $_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    return '$width 字节 ID';
  }

  @override
  String get packetsHeard_decrypted => '已解密';

  @override
  String get packetsHeard_signatureValid => '与密钥匹配';

  @override
  String get packetsHeard_sinceAny => '任何时间';

  @override
  String get packetsHeard_copyAll => '全部复制';

  @override
  String packetsHeard_copyValue(String name) {
    return '复制$name';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return '$name已复制';
  }

  @override
  String get packetsHeard_bytesCopied => '数据包字节已复制';

  @override
  String get packetsHeard_openContact => '打开联系人';

  @override
  String get packetsHeard_viewPath => '查看路径';

  @override
  String get radioStats_sectionRepeaters => '收到的中继器';

  @override
  String get radioStats_settingsSummary => '信号、数据包、中继器和空中时间';

  @override
  String get radioStats_noReply => '尚未收到无线电的回复。无线电统计需要 v1.11 或更高版本的伴侣固件';

  @override
  String radioStats_signalDescription(String span) {
    return '$span的底噪和无线电听到的数据包';
  }

  @override
  String radioStats_signalChart(String span) {
    return '$span的底噪和数据包 RSSI';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return '底噪 $min 至 $max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return '数据包 RSSI $min 至 $max dBm';
  }

  @override
  String get radioStats_legendNoise => '底噪';

  @override
  String get radioStats_legendPackets => '数据包 RSSI';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String get radioStats_axisNow => '现在';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => '每分钟数据包数';

  @override
  String get radioStats_axisSecondsPerMinute => '每分钟空中时间（秒）';

  @override
  String get radioStats_sectionPackets => '最近的数据包';

  @override
  String radioStats_packetsDescription(String span) {
    return '$span无线电听到的数据包';
  }

  @override
  String get radioStats_lastPacket => '上个数据包';

  @override
  String radioStats_secondsAgo(int seconds) {
    return '$seconds秒前';
  }

  @override
  String get radioStats_heard => '听到';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes 分钟';
  }

  @override
  String radioStats_packetsChart(String span) {
    return '$span每分钟听到的数据包';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return '单分钟最多：$count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return '最近 $minutes 分钟内没有';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return '$span无线电听到的中继器';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '还有 $countString 个';
  }

  @override
  String get radioStats_timeOnAir => '空中时间';

  @override
  String radioStats_averageOver(int minutes) {
    return '$minutes 分钟平均值';
  }

  @override
  String get radioStats_averageSinceStart => '启动以来平均值';

  @override
  String radioStats_airtimeDescription(String span) {
    return '$span无线电发送和接收所用的时间';
  }

  @override
  String get radioStats_sectionSinceStart => '启动以来的空中时间';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return '无线电 $duration前启动以来的总计';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return '最近 $minutes 分钟';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return '最近 $seconds 秒';
  }

  @override
  String get radioStats_accuracyNote => '此页面打开时数据最详细（每 1 秒读取一次，后台为每 30 秒）';

  @override
  String radioStats_airtimeChart(String span) {
    return '$span每分钟的空中时间（秒）';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return '发送 $tx 秒，接收 $rx 秒';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return '底噪 ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packets 个数据包',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => '请求';

  @override
  String telemetry_intervalValue(int seconds) {
    return '$seconds秒';
  }

  @override
  String get telemetry_shorterInterval => '缩短间隔';

  @override
  String get telemetry_longerInterval => '延长间隔';

  @override
  String get telemetry_fewerRequests => '减少请求次数';

  @override
  String get telemetry_moreRequests => '增加请求次数';

  @override
  String telemetry_valueRange(int min, int max) {
    return '请输入 $min 到 $max 之间的数字';
  }

  @override
  String get telemetry_start => '开始';

  @override
  String get telemetry_stop => '停止';

  @override
  String telemetry_autoProgress(int current, int total) {
    return '第 $current/$total 次请求';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return '$seconds秒后发送下一次';
  }

  @override
  String get telemetry_autoWaiting => '正在等待…';

  @override
  String get telemetry_autoNoReply => '上一次请求无回复';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次请求',
      one: '1 次请求',
    );
    return '每 $seconds秒，$_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return '更新于 $time';
  }

  @override
  String get telemetry_history => '历史记录';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '自 $time 起 $count 条回复',
      one: '自 $time 起 1 条回复',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo => '收到第二条回复后才显示图表';

  @override
  String get telemetry_moreRepliesHint => '收到第二条回复后才显示图表。开始自动刷新或手动刷新以收集更多回复。';

  @override
  String get telemetry_noReplyTitle => '无回复';

  @override
  String get telemetry_rememberReplies => '保存回复';

  @override
  String telemetry_rememberDescription(int count) {
    return '最近 $count 条回复，含 GPS';
  }

  @override
  String get telemetry_nothingSaved => '尚未保存任何回复';

  @override
  String telemetry_savedSince(int count, String date) {
    return '已保存 $count 条，自 $date 起';
  }

  @override
  String get telemetry_clearSaved => '清除已保存的回复';

  @override
  String get telemetry_clearSavedTitle => '清除已保存的回复？';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这将删除该节点的 $count 条已保存回复。',
      one: '这将删除该节点的 1 条已保存回复。',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle => '停止保存回复？';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '关闭后将删除该节点的 $count 条已保存回复。',
      one: '关闭后将删除该节点的 1 条已保存回复。',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => '关闭';

  @override
  String get telemetry_rangeVisit => '本次访问';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => '全部';

  @override
  String get telemetry_table => '表格';

  @override
  String get telemetry_charts => '图表';

  @override
  String get telemetry_joinDots => '连点成线';

  @override
  String telemetry_min(String value) {
    return '最小 $value';
  }

  @override
  String telemetry_avg(String value) {
    return '平均 $value';
  }

  @override
  String telemetry_max(String value) {
    return '最大 $value';
  }

  @override
  String get telemetry_visitsNote => '虚线表示新的一次访问。';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个位置',
      one: '1 个位置',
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
    return '$label：$count 条回复，范围 $min 至 $max，最新 $latest';
  }

  @override
  String get backupRestore_telemetryHistory => '遥测历史记录';
}
