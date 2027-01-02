// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open';

  @override
  String get nav_contacts => '連絡先';

  @override
  String get nav_channels => 'チャンネル';

  @override
  String get nav_map => '地図';

  @override
  String get common_cancel => 'キャンセル';

  @override
  String get common_ok => 'OK';

  @override
  String get common_connect => '接続';

  @override
  String get common_unknownDevice => '不明なデバイス';

  @override
  String get common_save => '保存';

  @override
  String get common_delete => '削除';

  @override
  String get common_deleteAll => 'すべて削除';

  @override
  String get common_close => '閉じる';

  @override
  String get common_done => '完了';

  @override
  String get common_edit => '編集';

  @override
  String get common_add => '追加';

  @override
  String get common_settings => '設定';

  @override
  String get common_disconnect => '切断';

  @override
  String get common_connected => '接続済み';

  @override
  String get common_disconnected => '切断済み';

  @override
  String get common_create => '作成';

  @override
  String get common_continue => '続行';

  @override
  String get common_share => '共有';

  @override
  String get common_copy => 'コピー';

  @override
  String get common_retry => '再試行';

  @override
  String get common_hide => '隠す';

  @override
  String get common_remove => '削除';

  @override
  String get common_undo => '元に戻す';

  @override
  String get messageStatus_sent => '送信';

  @override
  String get messageStatus_delivered => '配達';

  @override
  String get messageStatus_pending => '送信';

  @override
  String get messageStatus_failed => '送信できませんでした';

  @override
  String get messageStatus_repeated => '何度も聞いた';

  @override
  String get messageStatus_failedChannel => 'ラジオはこのメッセージを送信できませんでした。';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'まだ十分に多くのリピータから確認できていません。$maxResends 回中 $resends 回再送信しました。';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return '送信しましたが、$required 個中 $hops 個のリピータからのみ返答を確認できました。ラジオが受信できる範囲より先まで届いている可能性があります。';
  }

  @override
  String get messageStatus_sentChannel =>
      '送信しました。チャンネルは配信を確認しないため、ラジオが送信したのみを意味します。';

  @override
  String get messageStatus_sentDirect => '送信しました。連絡先の確認を待っています。';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回',
      one: '1 回',
    );
    return '$_temp0 聞かれました。近くのリピータが転送しました。';
  }

  @override
  String get urlImage_enable => 'URL画像を有効にする';

  @override
  String get urlImage_possible => 'URL画像の可能性があります。設定で有効にしてください。';

  @override
  String get urlImage_disabledInAppSettings => 'アプリ設定でオフになっています';

  @override
  String get common_reboot => '再起動';

  @override
  String get common_loading => '読み込み中...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => '自動更新';

  @override
  String get common_interval => '間隔';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpHostLabel => '接続先';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'ポート';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpErrorHostRequired => '接続先は必須です。';

  @override
  String get tcpErrorPortInvalid => 'ポート番号は1から65535の範囲で指定してください。';

  @override
  String get tcpErrorUnsupported => 'このプラットフォームでは、TCP 転送はサポートされていません。';

  @override
  String get tcpErrorTimedOut => 'TCP 接続がタイムアウトしました。';

  @override
  String tcpConnectionFailed(String error) {
    return 'TCP接続に失敗しました：$error';
  }

  @override
  String get usbScreenSubtitle => '検出されたシリアルデバイスを選択して、MeshCore ノードに直接接続します。';

  @override
  String get usbScreenStatus => 'USB デバイスを選択してください';

  @override
  String get usbScreenNote =>
      'USB シリアルは、対応する Android デバイスとデスクトップ プラットフォームで利用できます。';

  @override
  String get usbScreenEmptyState => 'USB デバイスが見つかりません。接続してから再度更新してください。';

  @override
  String get usbScreenEmptyStateAuto => 'USB デバイスが見つかりません。接続するとここに表示されます。';

  @override
  String get usbErrorPermissionDenied => 'USBへのアクセス許可が拒否されました。';

  @override
  String get usbErrorDeviceMissing => '選択されたUSBデバイスは、もう利用できません。';

  @override
  String get usbErrorInvalidPort => '有効なUSBデバイスを選択してください。';

  @override
  String get usbErrorBusy => '別の USB 接続要求がすでに進行中です。';

  @override
  String get usbErrorNotConnected => 'USBデバイスは接続されていません。';

  @override
  String get usbErrorOpenFailed => '選択したUSBデバイスを開くことができません。';

  @override
  String get usbErrorConnectFailed => '選択したUSBデバイスへの接続に失敗しました。';

  @override
  String get usbErrorUnsupported => 'このプラットフォームでは、USBシリアル通信はサポートされていません。';

  @override
  String get usbErrorAlreadyActive => 'USB 接続はすでにアクティブです。';

  @override
  String get usbErrorNoDeviceSelected => 'USBデバイスは選択されていません。';

  @override
  String get usbErrorPortClosed => 'USB 接続は開かれていません。';

  @override
  String get usbErrorConnectTimedOut =>
      '接続がタイムアウトしました。デバイスにUSBコンパニオンファームウェアがインストールされていることを確認してください。';

  @override
  String get usbFallbackDeviceName => 'ウェブシリアルデバイス';

  @override
  String get usbStatus_searching => 'USBデバイスを検索中...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB接続に失敗しました：$error';
  }

  @override
  String get scanner_scanning => 'デバイスをスキャン中...';

  @override
  String get scanner_connecting => '接続中...';

  @override
  String get scanner_disconnecting => '切断...';

  @override
  String get scanner_notConnected => '接続されていない';

  @override
  String scanner_connectedTo(String deviceName) {
    return '$deviceName に接続済み';
  }

  @override
  String get scanner_searchingDevices => 'MeshCore デバイスを検索中...';

  @override
  String get scanner_tapToScan => 'MeshCore デバイスを見つけるには、「スキャン」をタップしてください。';

  @override
  String scanner_connectionFailed(String error) {
    return '接続に失敗しました：$error';
  }

  @override
  String get scanner_stop => '停止';

  @override
  String get scanner_scan => 'スキャン';

  @override
  String get scanner_bluetoothOff => 'Bluetooth はオフです';

  @override
  String get scanner_bluetoothOffMessage => 'Bluetooth を有効にしてデバイスを検索してください。';

  @override
  String get scanner_browserCannotConnect => 'このブラウザでは無線機に接続できません';

  @override
  String get scanner_browserCannotConnectMessage =>
      'パソコンの Chrome または Edge、あるいは Android の Chrome で、このページを HTTPS で開いてください。または MeshCore Open アプリをご利用ください。';

  @override
  String get scanner_enableBluetooth => 'Bluetooth を有効にする';

  @override
  String get scanner_getNodeTitle => '新しいノードが必要ですか?';

  @override
  String get scanner_getNodeBody =>
      '財布サイズで MeshCore が動作。デュアルバンドGPS、防水、バッテリー5日間。';

  @override
  String get scanner_getNodeAction => 'こちらで入手';

  @override
  String get scanner_getNodeDisclosure =>
      'アフィリエイトリンク: 購入のたびに MeshCore Open を応援できます。';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'このブラウザまたはこのデバイスでは Bluetooth を利用できません。代わりに USB で接続してください。';

  @override
  String get scanner_webNoAnswer =>
      '無線機から応答がありません。電源が入っていて、通信範囲内にあり、他のデバイスに接続されていないことを確認してください。以前にこのデバイスとペアリングしたことがある場合は、システムの Bluetooth 設定から削除してもう一度お試しください。';

  @override
  String get scanner_webPairingFailed =>
      'ペアリングが完了しませんでした。もう一度お試しください。システムから求められたら、無線機の PIN を入力してください。';

  @override
  String get scanner_webPickAgain =>
      'ブラウザが無線機を見失いました。「スキャン」をタップして、もう一度選択してください。';

  @override
  String get device_quickSwitch => 'クイックスイッチ';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => '設定';

  @override
  String get settings_deviceInfo => 'デバイス情報';

  @override
  String get settings_appSettings => 'アプリ設定';

  @override
  String get settings_appSettingsSubtitle => '通知、メッセージング、および地図の表示設定';

  @override
  String get settings_exportData => 'データのエクスポート';

  @override
  String get settings_exportSubtitle => 'ブックマークと連絡先の位置情報';

  @override
  String get backupRestore_title => 'バックアップと復元';

  @override
  String get backupRestore_backupSubtitle => 'アプリのデータと無線設定をファイルに保存';

  @override
  String get backupRestore_restoreTitle => 'バックアップを復元';

  @override
  String get backupRestore_restoreSubtitle => 'アプリのデータと無線設定をファイルから読み込み';

  @override
  String get backupRestore_backupWarning =>
      'バックアップには、無線機の秘密鍵、チャンネルキー、メッセージ履歴、保存したパスワード、APIキーが含まれる場合があります。ファイルは安全な場所に保管してください。';

  @override
  String get backupRestore_passwordOptional =>
      '任意：パスワードを設定するとファイルが暗号化されます。設定しない場合、ファイルは暗号化されずに保存されます。';

  @override
  String get backupRestore_importUnavailable =>
      'パスワードを確認するか、対応しているバックアップファイルを選択してください。';

  @override
  String get backupRestore_unsupportedFile => 'このファイルは対応しているバックアップではありません。';

  @override
  String get backupRestore_restoreInfo =>
      '復元した項目で、アプリと無線機の内容が置き換えられます。ほとんどの項目は無線機の接続が必要です。';

  @override
  String get backupRestore_fileHeader => 'バックアップファイル';

  @override
  String get backupRestore_chooseFile => 'ファイルを開く';

  @override
  String get backupRestore_chooseFileHint => 'タップしてバックアップファイルを開きます';

  @override
  String get backupRestore_deviceName => 'デバイス名';

  @override
  String get backupRestore_privateKey => '秘密鍵（機密）';

  @override
  String get backupRestore_publicKey => '公開鍵';

  @override
  String get backupRestore_radioSettings => '無線設定';

  @override
  String get backupRestore_regions => 'リージョン';

  @override
  String get backupRestore_location => '位置情報';

  @override
  String get backupRestore_contactSettings => '連絡先設定';

  @override
  String get backupRestore_privacySettings => 'プライバシー設定';

  @override
  String get backupRestore_contactsData => '連絡先';

  @override
  String get backupRestore_perContactSettings => '連絡先ごとの設定';

  @override
  String get backupRestore_contactGroups => '連絡先グループ';

  @override
  String get backupRestore_contactHistory => '連絡先の履歴';

  @override
  String get backupRestore_channelsData => 'チャンネル';

  @override
  String get backupRestore_channelFilters => 'メッセージフィルター設定';

  @override
  String get backupRestore_channelSettings => 'チャンネル設定';

  @override
  String get backupRestore_communities => 'コミュニティ';

  @override
  String get backupRestore_channelHistory => 'チャンネルの履歴';

  @override
  String get backupRestore_appSettings => 'アプリ設定';

  @override
  String get backupRestore_ipfsKey => 'IPFS APIキー（機密）';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps APIキー（機密）';

  @override
  String get backupRestore_contacts => '連絡先';

  @override
  String get backupRestore_discoveredContacts => '検出された連絡先';

  @override
  String get backupRestore_bookmarks => 'ブックマーク';

  @override
  String get backupRestore_messages => 'メッセージ';

  @override
  String get backupRestore_itemsHeader => '項目';

  @override
  String get backupRestore_selectAll => 'すべて選択';

  @override
  String get backupRestore_channels => 'チャンネル';

  @override
  String get backupRestore_backup => 'バックアップを作成';

  @override
  String get backupRestore_restore => '選択項目を復元';

  @override
  String get backupRestore_backupComplete => 'バックアップファイルを作成しました。';

  @override
  String get backupRestore_restoreComplete =>
      '復元が完了しました。無線機のIDを復元した場合は再接続してください。';

  @override
  String get backupRestore_missingModelsTitle => 'モデル未ダウンロード';

  @override
  String get backupRestore_missingModelsMessage =>
      '復元された設定で選択されているモデルが、このデバイスにありません。今すぐダウンロードしますか？';

  @override
  String get backupRestore_downloadModels => 'モデルをダウンロード';

  @override
  String get backupRestore_downloading => 'ダウンロード中…';

  @override
  String get backupRestore_cancelDownload => 'ダウンロードをキャンセル';

  @override
  String backupRestore_failed(String error) {
    return 'バックアップ操作に失敗しました: $error';
  }

  @override
  String get backupRestore_fileTooLarge => 'バックアップファイルが100 MBの上限を超えています。';

  @override
  String get backupRestore_replaceIdentityTitle => '無線機のIDを置き換えますか？';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'これにより、接続中の無線機の秘密鍵が置き換えられ、IDが変わります。意図している場合のみ続行してください。';

  @override
  String get backupRestore_confirmRestoreTitle => '選択した項目を復元しますか？';

  @override
  String get backupRestore_confirmRestoreMessage =>
      '選択した項目で、アプリと無線機の現在の内容が置き換えられます。この操作は元に戻せません。';

  @override
  String get settings_nodeSettings => 'ノード設定';

  @override
  String get settings_nodeName => 'ノード名';

  @override
  String get settings_nodeNameNotSet => '設定されていない';

  @override
  String get settings_nodeNameHint => 'ノード名を入力してください';

  @override
  String get nodeName_info =>
      '名前に使う1バイトごとに、チャンネルメッセージに使える容量が1バイト減ります。漢字・かな・絵文字は1文字で複数バイトを使います。';

  @override
  String get nodeName_messageLength => 'メッセージの長さ';

  @override
  String get nodeName_channelMessages => 'チャンネルメッセージ';

  @override
  String get nodeName_channelMessagesSubtitle => '名前の分だけ減ります';

  @override
  String get nodeName_directMessages => 'ダイレクトメッセージ';

  @override
  String get nodeName_directMessagesSubtitle => '名前の影響を受けません';

  @override
  String nodeName_bytesAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count バイト使用可能',
    );
    return '$_temp0';
  }

  @override
  String nodeName_bytesOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '上限を $count バイト超えています',
    );
    return '$_temp0';
  }

  @override
  String get settings_nodeNameUpdated => '名前を更新しました';

  @override
  String get settings_radioSettings => 'ラジオ設定';

  @override
  String get settings_radioSettingsSubtitle => '周波数、電力、スプレッドファクター';

  @override
  String get settings_unsavedChangesMessage => 'ラジオに保存されていない変更があります。';

  @override
  String get settings_radioSettingsUpdated => 'ラジオの設定が更新されました';

  @override
  String get settings_radioSettingsNotApplied => 'ラジオがこれらの設定を適用しませんでした';

  @override
  String get settings_pathHashModeNotApplied =>
      'ラジオ設定は適用されましたが、ラジオが新しい経路ハッシュサイズを確認しませんでした';

  @override
  String get settings_regionSettings => '地域';

  @override
  String get settings_regionSettingsSubtitle => '保存された領域の管理';

  @override
  String get settings_regionEmptyExplanation =>
      '地域を設定すると、フラッドメッセージはその地域内のリピータだけが転送します。近くのリピータから取得するか、名前を指定して追加してください。';

  @override
  String get settings_regionFetchFromRepeaters => 'リピータから取得';

  @override
  String get settings_regionDefault => '既定の地域';

  @override
  String get settings_regionDefaultSubtitle => '地域が設定されていないチャンネルで使用されます';

  @override
  String get settings_regionDefaultNone => 'なし';

  @override
  String settings_regionUseRadioDefault(String region) {
    return '無線機の既定（$region）';
  }

  @override
  String get settings_regionNoRegion => '地域なし（スコープなし）';

  @override
  String get settings_regionRadioDefault => '無線機の既定の地域';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      '無線機に保存されます。地域を指定せずに送るフラッドは、このアプリや無線機に接続した他のアプリからでも、この地域を使います。';

  @override
  String get settings_regionRadioDefaultUpdated => '無線機の既定の地域を更新しました';

  @override
  String get settings_regionRadioDefaultFailed => '無線機の既定の地域を更新できませんでした';

  @override
  String get settings_regionManagement_screenTitle => '地域管理';

  @override
  String get settings_regionNameHint => '地域名を入力してください';

  @override
  String get settings_regionAddRegion => '地域を追加';

  @override
  String get settings_regionFetchRegions => 'リピーターからのフェッチ地域';

  @override
  String get settings_regionFetchRegionsFail => '地域は見つかりませんでした';

  @override
  String get settings_regionFetchRegionsAlreadyExists => 'この地域はすでに追加されています。';

  @override
  String get settings_regionName => '地域名';

  @override
  String get settings_regionDeleted => '地域が削除されました';

  @override
  String get settings_deleteRegion => '地域を削除';

  @override
  String settings_deleteRegionConfirm(String region) {
    return '$region を地域リストから削除しますか？';
  }

  @override
  String get settings_location => '場所';

  @override
  String get settings_locationSubtitle => 'GPS 座標';

  @override
  String get location_coordinates => '座標';

  @override
  String get location_coordinatesDescription =>
      'ノードの位置です。地図に表示され、位置情報を共有するときに使われます。プライバシー設定で「アドバート位置」を有効にすると、アドバートにも含まれます。';

  @override
  String get location_pickOnMap => '地図で選択';

  @override
  String get locationPicker_hint => '地図をドラッグするか、タップしてピンを置いてください。';

  @override
  String get locationPicker_useLocation => 'この場所を使用';

  @override
  String get settings_locationUpdated => '場所とGPS設定が更新されました';

  @override
  String get settings_locationBothRequired => '緯度と経度をそれぞれ入力してください。';

  @override
  String get settings_locationInvalid => '無効な緯度または経度。';

  @override
  String get settings_locationGPSEnable => 'GPS を有効にする';

  @override
  String get settings_locationGPSEnableSubtitle => 'ラジオの GPS で位置情報を最新に保ちます。';

  @override
  String get settings_locationIntervalSec => '更新間隔（秒）';

  @override
  String get settings_locationIntervalHelper => '60～86399秒';

  @override
  String get settings_locationIntervalInvalid =>
      '間隔は少なくとも60秒で、86400秒未満でなければなりません。';

  @override
  String get settings_latitude => '緯度';

  @override
  String get settings_longitude => '経度';

  @override
  String get settings_contactSettings => '連絡先設定';

  @override
  String get settings_contactSettingsSubtitle => '連絡先の追加方法に関する設定';

  @override
  String get settings_privacyMode => 'プライバシーモード';

  @override
  String get settings_privacyModeSubtitle => 'アドバートに名前や位置を表示しない';

  @override
  String get settings_privacyModeToggle =>
      'プライバシーモードを有効にすると、アドバートに表示される名前と位置を非表示にします。';

  @override
  String get settings_privacyModeEnabled => 'プライバシーモードが有効になっています';

  @override
  String get settings_privacyModeDisabled => 'プライバシーモードは無効です';

  @override
  String get settings_privacy => 'プライバシー設定';

  @override
  String get settings_privacySubtitle => '共有する情報の内容を管理する';

  @override
  String get settings_privacySettingsDescription =>
      '自分のデバイスが他の人に共有する情報を選択してください。';

  @override
  String get settings_denyAll => 'すべてを否定';

  @override
  String get settings_allowByContact => '連絡先を明示するオプション';

  @override
  String get settings_allowAll => 'すべて許可';

  @override
  String get settings_telemetryBaseMode => 'テレメトリ基本モード';

  @override
  String get settings_telemetryLocationMode => 'テレメトリ位置特定モード';

  @override
  String get settings_telemetryEnvironmentMode => 'テレメトリ環境モード';

  @override
  String get settings_telemetryPerContactHint =>
      '特定の連絡先に許可するには、そのチャットを開いてメニューから「連絡先設定」を選択してください。';

  @override
  String get settings_advertLocation => 'アドバート位置';

  @override
  String get settings_advertLocationSubtitle => 'アドバートに位置情報を含めてください。';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate => 'GPS更新時にゼロホップアドバートを自動送信';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'GPS位置が変化したときにゼロホップアドバートを送信します（アドバートへの位置情報の含有が必要）。';

  @override
  String get settings_multiAck => 'マルチ ACK';

  @override
  String get settings_multiAckSubtitle =>
      '確認応答（ACK）を直接経路で返送する場合は、1 つではなく 2 つ送信します。より確実ですが、通信時間を多く使います。';

  @override
  String get settings_telemetryModeUpdated => 'テレメトリモードが更新されました';

  @override
  String get settings_actions => '操作';

  @override
  String get settings_deleteAllPaths => 'すべての経路を削除';

  @override
  String get settings_deleteAllPathsSubtitle => 'すべての連絡先について、アプリの経路履歴を消去します';

  @override
  String get settings_allPathsDeleted => '経路を削除しました';

  @override
  String get settings_deleteAllTelemetry => 'すべてのテレメトリー履歴を削除';

  @override
  String get settings_deleteAllTelemetrySubtitle =>
      'すべてのノードの保存されたテレメトリー応答を削除します';

  @override
  String get settings_allTelemetryDeleted => 'テレメトリー履歴を削除しました';

  @override
  String get settings_deleteAllContacts => 'すべての連絡先を削除';

  @override
  String get settings_deleteAllContactsSubtitle => 'ラジオに保存されているすべての連絡先を削除します';

  @override
  String get settings_deleteAllContactsConfirm =>
      'すべての連絡先がラジオから削除され、チャット履歴とテレメトリーも削除され、元に戻せません。';

  @override
  String settings_deleteAllContactsProgress(int done, int total) {
    return '$total 件中 $done 件を削除しています';
  }

  @override
  String settings_allContactsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '連絡先 $count 件を削除しました',
    );
    return '$_temp0';
  }

  @override
  String get settings_contactsRefreshed => '連絡先を更新しました';

  @override
  String get settings_rebootSent => '再起動を送信しました。ラジオとの接続が切れます。';

  @override
  String get settings_sendAdvertisement => 'アドバートを送信';

  @override
  String get settings_sendAdvertisementSubtitle => '現在の存在を送信します';

  @override
  String get settings_advertisementSent => 'アドバートを送信しました';

  @override
  String get settings_syncTime => '時刻を同期';

  @override
  String get settings_syncTimeSubtitle => 'デバイスの時刻をスマートフォンに合わせます';

  @override
  String get settings_timeSent => '時刻をラジオに送信しました';

  @override
  String get settings_radioNoReply => 'ラジオから応答がありません';

  @override
  String get settings_refreshContacts => '連絡先を更新';

  @override
  String get settings_refreshContactsSubtitle => 'デバイスから連絡先リストを再読み込みします';

  @override
  String get settings_rebootDevice => 'デバイスを再起動';

  @override
  String get settings_rebootDeviceSubtitle => 'MeshCore デバイスを再起動します';

  @override
  String get settings_rebootDeviceConfirm =>
      '本当にデバイスを再起動したいですか？ その場合、接続が切断されます。';

  @override
  String get settings_debug => 'デバッグ';

  @override
  String get settings_companionDebugLog => '同伴デバッグログ';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB 関連のコマンド、応答、および生のデータ';

  @override
  String get settings_appDebugLog => 'アプリのデバッグログ';

  @override
  String get settings_appDebugLogSubtitle => 'アプリケーションのデバッグメッセージ';

  @override
  String get settings_about => '概要';

  @override
  String get settings_aboutTheApp => 'アプリについて';

  @override
  String settings_aboutLegalese(String year) {
    return '$year MeshCore オープンソースプロジェクト';
  }

  @override
  String get settings_aboutDescription =>
      'MeshCore LoRa メッシュネットワークデバイス向けのオープンソース Flutter クライアント。';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS 標高データ：Open-Meteo (CC BY 4.0)';

  @override
  String get about_project => 'プロジェクト';

  @override
  String get about_sourceCode => 'ソースコード';

  @override
  String get about_license => 'ライセンス';

  @override
  String get about_openSourceLicenses => 'オープンソースライセンス';

  @override
  String get about_credits => 'クレジット';

  @override
  String get about_contributors => 'コントリビューター';

  @override
  String get settings_infoName => '名前';

  @override
  String get settings_infoStatus => 'ステータス';

  @override
  String get settings_infoBattery => 'バッテリー';

  @override
  String get settings_infoPublicKey => '公開鍵';

  @override
  String get settings_publicKeyCopied => '公開鍵がコピーされました';

  @override
  String get settings_infoFirmware => 'ファームウェア';

  @override
  String get settings_presets => 'プリセット';

  @override
  String get settings_radioParameters => 'パラメータ';

  @override
  String get settings_presetCustom => 'カスタム';

  @override
  String get settings_frequency => '周波数 (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0 MHz';

  @override
  String get settings_frequencyInvalid => '無効な周波数 (150-2500 MHz)';

  @override
  String get settings_bandwidth => '帯域幅';

  @override
  String get settings_spreadingFactor => '伝播係数';

  @override
  String get settings_codingRate => 'コーディング速度';

  @override
  String get settings_txPower => 'TX 信号電力 (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min～$max dBm';
  }

  @override
  String get settings_txPowerInvalid => '無効な送信電力 (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'オフグリッド中継モード';

  @override
  String get settings_clientRepeatDescription =>
      'このデバイスでパケットを中継できるようにします。リピータのカバー範囲外での使用を想定しています。\n\nこのモードでは限られた周波数のみを使用します。ON にすると、より広いメッシュから切断される可能性が高くなります。通信するすべてのノードで、周波数、帯域幅、伝播係数（SF）を同じにする必要があります。コーディング速度（CR）だけは異なっていても構いません。';

  @override
  String get settings_clientRepeatSwitch => '中継モード';

  @override
  String get settings_clientRepeatNote =>
      '注：OFF にすると、以前の周波数に戻ります。その後メッシュに接続できない場合は、プリセット/パラメータを確認してください。';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'オフグリッド中継用に周波数を $freq MHz に設定';
  }

  @override
  String get settings_clientRepeatFreqWarning =>
      'オフグリッド中継には 433、869、または 918 MHz の周波数が必要です。';

  @override
  String settings_error(String message) {
    return 'エラー: $message';
  }

  @override
  String get appSettings_title => 'アプリ設定';

  @override
  String get appSettings_appearance => '外観';

  @override
  String get appSettings_theme => 'テーマ';

  @override
  String get appSettings_themeSystem => 'システム設定';

  @override
  String get appSettings_themeLight => 'ライト';

  @override
  String get appSettings_themeDark => 'ダーク';

  @override
  String get appSettings_colorTheme => 'カラーテーマ';

  @override
  String get appSettings_holidayAnimations => '祝日メッセージのアニメーション';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      '祝日のあいさつが届くと、コウモリ、七面鳥、サンタ、花火が表示されます';

  @override
  String get themes_title => 'テーマ';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle => '標準の色。ライト/ダークの設定に合わせます';

  @override
  String get themes_builtIn => '標準のテーマ';

  @override
  String get themes_holidays => '祝日';

  @override
  String get themes_holidayAutoSwitch => '自動で切り替える';

  @override
  String get themes_holidayAutoSwitchSubtitle => '各祝日の17日前から当日まで、その祝日のテーマを使います';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return '$holidayのテーマを自動で使っています。祝日が終わると、元のテーマに戻ります。';
  }

  @override
  String get themes_holidayAutoAppliedTag => '自動で使用中';

  @override
  String get themes_myThemes => 'マイテーマ';

  @override
  String get themes_myThemesEmpty => '背景とアクセントカラーを選んで、自分だけのテーマを作りましょう。';

  @override
  String get themes_create => 'テーマを作成';

  @override
  String get themes_import => 'テーマを読み込む';

  @override
  String get themes_importHint => 'テーマコードを貼り付けてください';

  @override
  String get themes_importInvalid => 'テーマコードが正しくありません';

  @override
  String themes_imported(String name) {
    return 'テーマ「$name」を追加しました';
  }

  @override
  String get themes_customize => 'コピーして編集';

  @override
  String get themes_copyCode => 'テーマコードをコピー';

  @override
  String get themes_codeCopied => 'テーマコードをコピーしました';

  @override
  String themes_deleteConfirm(String name) {
    return 'テーマ「$name」を削除しますか?';
  }

  @override
  String themes_copyName(String name) {
    return '$nameのコピー';
  }

  @override
  String get themes_newTitle => '新しいテーマ';

  @override
  String get themes_editTitle => 'テーマを編集';

  @override
  String get themes_name => '名前';

  @override
  String get themes_nameRequired => 'テーマの名前を入力してください';

  @override
  String get themes_background => '背景';

  @override
  String get themes_backgroundHelp => '背景が暗いと、ダークテーマになります';

  @override
  String get themes_accent => 'アクセント';

  @override
  String get themes_accentHelp => 'ボタン、強調表示、自分のチャットの吹き出しに使います';

  @override
  String get themes_hexColor => '16進数カラー';

  @override
  String get themes_preview => 'プレビュー';

  @override
  String get themes_previewIncoming => '今夜、メッシュにいる人はいますか?';

  @override
  String get themes_previewOutgoing => 'はっきり聞こえます!';

  @override
  String get themes_previewSwitch => '通知';

  @override
  String get themes_lowContrast => 'この背景ではアクセントが見えにくいです';

  @override
  String get themes_saveAndUse => '保存して使う';

  @override
  String get themes_icons => 'アイコン';

  @override
  String get themes_iconsHelp => 'アイコンをタップすると、ほかのアイコンや自分の画像に変更できます';

  @override
  String get themes_iconChanged => '変更済み';

  @override
  String get themes_iconSend => '送信ボタン';

  @override
  String get themes_iconRepeater => 'リピータ';

  @override
  String get themes_iconRoom => 'ルームサーバー';

  @override
  String get themes_iconSensor => 'センサー';

  @override
  String get themes_mapMarkers => '地図のマーカー';

  @override
  String get themes_mapMarkersHelp => '地図上のノードと自分のマーカーを変更します';

  @override
  String get themes_iconUsePicture => '画像を使う';

  @override
  String get themes_iconReset => '標準のアイコンに戻す';

  @override
  String get themes_iconPictureFailed => 'その画像は使えませんでした';

  @override
  String get themes_exportFile => 'ファイルに書き出す';

  @override
  String get themes_exportAll => 'マイテーマを書き出す';

  @override
  String get themes_importFile => 'ファイルから読み込む';

  @override
  String get themes_pasteCode => 'テーマコードを貼り付け';

  @override
  String get themes_exportFailed => 'テーマを書き出せませんでした';

  @override
  String themes_importFileResult(int count) {
    return '$count件のテーマを読み込みました';
  }

  @override
  String get themes_importFileNone => 'そのファイルにテーマが見つかりません';

  @override
  String get chatBackground_title => 'チャットの背景';

  @override
  String get chatBackground_thisChatOnly => 'このチャットだけ';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'テーマ「$name」が、すべてのチャットの背景を指定しています。この背景を使うには、テーマ側でその設定をオフにしてください。';
  }

  @override
  String get chatBackground_none => 'なし';

  @override
  String get chatBackground_picture => '画像';

  @override
  String get chatBackground_choosePicture => '画像を選ぶ';

  @override
  String get chatBackground_pictureFailed => 'その画像は使えませんでした';

  @override
  String get chatBackground_fade => '薄さ';

  @override
  String get themes_chatBackground => 'チャットの背景';

  @override
  String get themes_chatBackgroundHelp => '個別の背景がないチャットに表示されます';

  @override
  String get themes_chatBackgroundEverywhere => 'すべてのチャットで使う';

  @override
  String get themes_chatBackgroundEverywhereHelp => 'チャットごとに設定した背景も置き換えます';

  @override
  String get appSettings_language => '言語';

  @override
  String get appSettings_languageSystem => 'システム設定';

  @override
  String get appSettings_languageEn => '英語';

  @override
  String get appSettings_languageFr => 'フランス語';

  @override
  String get appSettings_languageEs => 'スペイン語';

  @override
  String get appSettings_languageDe => 'ドイツ語';

  @override
  String get appSettings_languagePl => 'ポーランド語';

  @override
  String get appSettings_languageSl => 'スロベニア語';

  @override
  String get appSettings_languagePt => 'ポルトガル語（ブラジル）';

  @override
  String get appSettings_languagePtPt => 'ポルトガル語（ポルトガル）';

  @override
  String get appSettings_languageIt => 'イタリア語';

  @override
  String get appSettings_languageZh => '中国語';

  @override
  String get appSettings_languageSv => 'スウェーデン語';

  @override
  String get appSettings_languageNl => 'オランダ語';

  @override
  String get appSettings_languageSk => 'スロバキア語';

  @override
  String get appSettings_languageBg => 'ブルガリア語';

  @override
  String get appSettings_languageRu => 'ロシア語';

  @override
  String get appSettings_languageUk => 'ウクライナ語';

  @override
  String get appSettings_languageCs => 'チェコ語';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1バイト';

  @override
  String get repeater_pathHashModeOption1 => '1〜2バイト';

  @override
  String get repeater_pathHashModeOption2 => '2〜3バイト';

  @override
  String get repeater_pathHashModeOption3 => '3〜4バイト';

  @override
  String get settings_pathHashModeHelper =>
      'このラジオが送信するフラッドパケットの経路に記録される、各ノード ID のサイズ：\n\n- 1 バイト：256 通りの ID、最大 64 ホップ。\"ab\"。\n- 2 バイト：6.5 万通りの ID、最大 32 ホップ。\"ab12\"。\n- 3 バイト：1,600 万通りの ID、最大 21 ホップ。\"ab12cd\"。\n\nID が大きいほど衝突は減りますが、v1.14 より古いファームウェアのリピータは 2 バイトまたは 3 バイトの ID を使うパケットを破棄します。';

  @override
  String settings_requiresFirmware(String version) {
    return 'ファームウェア $version 以降が必要です';
  }

  @override
  String get appSettings_channelMinHops => '十分遠くまで届くまでチャンネルメッセージを再送信';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'メッセージが十分な数のリピータから返ってこない場合は、再送信します。放送時間が長くなります。';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return '必要なホップ数：$count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回',
      one: '1 回',
    );
    return '$_temp0まで再送信';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters => '近くの別のリピータも数える';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '近くの異なるリピータ $count 台',
      one: '近くのリピータ 1 台',
    );
    return '$_temp0が再送したら、それ以上先に届くのが聞こえなくても送信済みとみなします。';
  }

  @override
  String get appSettings_enableMessageTracing => 'メッセージ追跡を有効にする';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'メッセージの詳細な経路とタイミングのメタデータを表示します';

  @override
  String get appSettings_regionOnHopsLine => 'ホップ数の横に地域を表示';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'チャンネルメッセージの地域を、ホップ数の下ではなく同じ行に表示します。';

  @override
  String get appSettings_showCompressionIndicator => '圧縮インジケーター';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'SMAZで圧縮されたメッセージにアイコンを表示します。';

  @override
  String get appSettings_notifications => '通知';

  @override
  String get appSettings_enableNotifications => '通知を有効にする';

  @override
  String get appSettings_enableNotificationsSubtitle => 'メッセージやアドバートの通知を受け取ります';

  @override
  String get appSettings_notificationPermissionDenied => '通知の許可が拒否されました';

  @override
  String get appSettings_notificationsBlockedBrowser =>
      'このブラウザでブロックされています。ブラウザの設定でこのサイトの通知を許可してください';

  @override
  String get notificationHint_title => '新しいメッセージの通知を受け取る';

  @override
  String get notificationHint_body => 'ブラウザが通知の許可を求めます';

  @override
  String get notificationHint_turnOn => 'オンにする';

  @override
  String get appSettings_notificationsEnabled => '通知機能が有効になっています';

  @override
  String get appSettings_notificationsDisabled => '通知が無効化されています';

  @override
  String get appSettings_messageNotifications => 'メッセージ通知';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      '新しいメッセージを受信した際に、通知を表示する';

  @override
  String get appSettings_batteryOptimization => 'バックグラウンド動作';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'バッテリー設定で MeshCore Open を「最適化しない」に設定すると、バックグラウンドでもメッセージを受信し続けられます';

  @override
  String get appSettings_channelMessageNotifications => 'チャネルメッセージの通知';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'チャンネルからのメッセージを受信した際に、通知を表示する';

  @override
  String get appSettings_advertisementNotifications => 'アドバート通知';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      '新しいノードが発見された場合に通知を表示する';

  @override
  String get appLock_title => 'アプリロック';

  @override
  String get appLock_enable => 'MeshCore Open をロック';

  @override
  String get appLock_enableSubtitle => 'アプリを開くときに指紋、顔、または端末のパスコードを求めます';

  @override
  String get appLock_delay => 'ロックするまでの時間';

  @override
  String get appLock_immediately => 'すぐに';

  @override
  String appLock_afterMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分',
      one: '1分',
    );
    return '$_temp0';
  }

  @override
  String appLock_afterHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間',
      one: '1時間',
    );
    return '$_temp0';
  }

  @override
  String get appLock_unlock => 'ロック解除';

  @override
  String get appLock_reason => 'MeshCore Open のロックを解除';

  @override
  String get appLock_tooManyAttempts => '試行回数が多すぎます。後でもう一度お試しください。';

  @override
  String get appLock_noScreenLock => '先にこの端末で画面ロックを設定してください。';

  @override
  String get appLock_systemAndroid => 'デバイス自体でアプリをロックできます。設定を開く';

  @override
  String get appLock_systemIos =>
      'ホーム画面でアプリのアイコンを長押しし、Face ID、Touch ID、またはパスコードを必要とする項目を選びます。通知のプレビューも非表示になります。';

  @override
  String get appSettings_messaging => 'メッセージング';

  @override
  String get appSettings_clearPathOnMaxRetry => '最大再試行時に経路を消去';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'すべての送信が失敗したら、連絡先の保存済み経路をリセットします';

  @override
  String get appSettings_pathsWillBeCleared => 'すべての送信が失敗すると経路を消去します';

  @override
  String get appSettings_pathsWillNotBeCleared => '経路は自動では消去されません';

  @override
  String get appSettings_autoRouteRotation => '自動経路切り替え';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      '直接の試行ごとに別の既知の経路を試します。その後の試行は Flood です。オフのときは連絡先の現在の経路を使います。';

  @override
  String get appSettings_autoRouteRotationEnabled => '自動経路切り替えが有効です';

  @override
  String get appSettings_autoRouteRotationDisabled => '自動経路切り替えは無効です';

  @override
  String get appSettings_maxMessageRetries => '最大メッセージ再試行回数';

  @override
  String get appSettings_maxMessageRetriesSubtitle => 'メッセージを失敗として扱うまでの再試行回数';

  @override
  String appSettings_directRetries(int count) {
    return '直接の試行: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      '既知の経路を試す回数です。自動経路切り替えがオフでも設定できます。';

  @override
  String appSettings_floodRetries(int count) {
    return 'Flood の試行: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Flood する回数です。Flood は通信時間を多く使います。切り替えがオンのとき、直接の試行の後に行います。';

  @override
  String appSettings_loginAttempts(int count) {
    return 'ログイン試行: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'リピータまたはルームサーバーへのログインをあきらめるまでの回数です。';

  @override
  String get appSettings_repeatersAndRooms => 'リピーターとルーム';

  @override
  String get appSettings_clockSyncAfterLogin => 'ログイン時にリピーターの時刻を同期';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'リピーターへのログインに成功すると clock sync を送ります。各リピーターは「既定」「オン」「オフ」を選べます。';

  @override
  String get appSettings_loginPasswordAutofocus => 'パスワード欄にフォーカス';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'リピーターまたはルームのログインを開いたとき、パスワードが空ならその欄にカーソルを置きます。オフでは欄をタップするまで画面全体が見えます。';

  @override
  String get appSettings_resetRepeaterRoomSettings => 'リピーターとルームの設定をリセット';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'このセクションの設定を戻します。各リピーターに保存した選択はそのままです。';

  @override
  String get appSettings_repeaterRoomSettingsReset => 'リピーターとルームの設定をリセットしました';

  @override
  String get appSettings_ipfsImageLinks => 'IPFSプロバイダー設定';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'URL画像（またはファイル）のアップロードにIPFSプロバイダーを、受信にデフォルトゲートウェイを使用します';

  @override
  String get appSettings_loadLinkImages => 'リンクの画像を読み込む';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'メッセージ内のリンクの画像を表示します。画像を読み込むと、ホスト先のサイトにIPアドレスが共有されます。';

  @override
  String get appSettings_showLinkImagesByDefault => 'すべてのチャットでリンク画像を既定で表示';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'チャットごとにオフにしていない限り、すべてのチャットでリンク画像を読み込みます。すべてのチャットで画像ホストにIPアドレスが共有されます。';

  @override
  String get appSettings_publicIpfsGateway => '公開ゲートウェイ';

  @override
  String get appSettings_ipfsGatewayDeactivated => '無効';

  @override
  String get appSettings_ipfsGatewayCustom => 'カスタム（Kubo）';

  @override
  String get appSettings_uploadIpfsProvider => 'アップロードプロバイダー';

  @override
  String get appSettings_uploadIpfsGateway => 'アップロードゲートウェイ';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      '画像やファイルをURLリンクとして共有するためのゲートウェイです。空欄の場合は ipfs: 形式を使用しますが、他のクライアントでは開けない場合があります。';

  @override
  String get appSettings_uploadIpfsEndpoint => 'アップロードエンドポイント';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'ファイルのアップロードに使用するAPIエンドポイント';

  @override
  String get appSettings_uploadIpfsApiKey => 'アップロードAPIキー';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      '公開ゲートウェイは ipfs: 形式の画像をダウンロードします。アップロードゲートウェイは、アップロードしたURL画像やファイルの共有リンクの生成に使用されます。';

  @override
  String get appSettings_battery => 'バッテリー';

  @override
  String get appSettings_batteryChemistry => 'バッテリー種別';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return '$deviceName ごとに設定';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst => '選択するにはデバイスに接続してください';

  @override
  String get appSettings_batteryNmc => '18650型 NMC (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3.0-4.2V)';

  @override
  String get appSettings_batteryLipoHv => 'リポバッテリー HV（3.0〜4.35V）';

  @override
  String get appSettings_batteryLipoCurve => 'LiPo（放電カーブ）';

  @override
  String get appSettings_batteryFullReference => '満充電の基準値';

  @override
  String get appSettings_batteryFullReferenceUnset => '未設定のため、測定値をそのまま使用します';

  @override
  String appSettings_batteryFullReferenceValue(int millivolts) {
    return '$millivolts mV を100%とします';
  }

  @override
  String get appSettings_batteryFullReferenceSet => '現在の測定値を使用';

  @override
  String get appSettings_batteryFullReferenceClearTitle => '満充電の基準値をクリア';

  @override
  String get appSettings_batteryFullReferenceClearConfirm =>
      '基準値をクリアしますか？新しい基準値は満充電の直後にしか取得できません。';

  @override
  String get appSettings_mapDisplay => '地図表示';

  @override
  String get appSettings_showRepeaters => 'リピータを表示';

  @override
  String get appSettings_showRepeatersSubtitle => '地図上にリピータノードを表示する';

  @override
  String get appSettings_showChatNodes => 'チャットノードを表示';

  @override
  String get appSettings_showChatNodesSubtitle => '地図上にチャットノードを表示する';

  @override
  String get appSettings_showOtherNodes => 'その他のノードを表示';

  @override
  String get appSettings_showOtherNodesSubtitle => '地図上に、他のノードの種類を表示する';

  @override
  String get appSettings_showOnlineLinks => 'オンライン地図の接続を表示';

  @override
  String get appSettings_showOnlineLinksSubtitle => 'オンライン地図にあるノード間の接続線を表示する';

  @override
  String get appSettings_useOnlineMapForPaths => '経路にオンラインマップを使う';

  @override
  String get appSettings_useOnlineMapForPathsSubtitle =>
      'メッセージの経路を復元するとき、オンラインマップのリピータ位置を使います';

  @override
  String get appSettings_timeFilter => '時間フィルター';

  @override
  String get appSettings_timeFilterShowAll => 'すべてのノードを表示';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return '過去 $hours 時間以内に発見されたノードを表示';
  }

  @override
  String get appSettings_mapTimeFilter => '地図の時間フィルター';

  @override
  String get appSettings_showNodesDiscoveredWithin => '次の期間内に発見されたノードを表示:';

  @override
  String get appSettings_allTime => '全期間';

  @override
  String get appSettings_lastHour => '過去1時間';

  @override
  String get appSettings_last6Hours => '過去6時間';

  @override
  String get appSettings_last24Hours => '過去24時間';

  @override
  String get appSettings_lastWeek => '過去1週間';

  @override
  String get appSettings_rasterTileSource => 'ラスタタイルのソース';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia エンドポイント';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API キー';

  @override
  String get appSettings_stadiaApiKeyRequired => 'Stadia Maps の利用に必要です';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return '設定済み: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Stadia Maps の API キーを入力してください。このアプリはラスタタイルの取得に使用します。';

  @override
  String get appSettings_offlineMapCache => 'オフライン地図キャッシュ';

  @override
  String get appSettings_unitsTitle => '単位';

  @override
  String get appSettings_unitsMetric => 'メートル法 (m / km)';

  @override
  String get appSettings_unitsImperial => 'ヤード・ポンド法 (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'エリアが選択されていません';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'エリア選択中（ズーム $minZoom-$maxZoom）';
  }

  @override
  String get appSettings_debugCard => 'デバッグ';

  @override
  String get appSettings_appDebugLogging => 'アプリのデバッグログ';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'トラブルシューティング用にアプリのデバッグメッセージを記録します';

  @override
  String get appSettings_appDebugLoggingEnabled => 'アプリのデバッグログは有効です';

  @override
  String get appSettings_appDebugLoggingDisabled => 'アプリのデバッグログは無効です';

  @override
  String get contacts_title => '連絡先';

  @override
  String get contacts_noContacts => 'まだ連絡先はありません';

  @override
  String get contacts_contactsWillAppear => 'デバイスがアドバートを送信すると連絡先が表示されます';

  @override
  String get contacts_unread => '未読';

  @override
  String get contacts_searchContactsNoNumber => '連絡先を検索...';

  @override
  String contacts_searchContacts(int number, String str) {
    return '連絡先を検索... $number 件の $str';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'お気に入りを検索... $number 件の $str';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'ユーザーを検索... $number 件の $str';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'リピータを検索... $number 件の $str';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'ルームサーバーを検索... $number 件の $str';
  }

  @override
  String get contacts_noUnreadContacts => '未読の連絡先はありません';

  @override
  String get contacts_noContactsFound => '連絡先またはグループは見つかりませんでした。';

  @override
  String get contacts_storageFull =>
      'ノードの連絡先ストレージが満杯です。連絡先を削除するまで、新しいノードを追加できません。';

  @override
  String get contacts_deleteContact => '連絡先を削除';

  @override
  String contacts_removeConfirm(String contactName) {
    return '$contactName を連絡先から削除しますか？';
  }

  @override
  String get contacts_removeFromContacts => '連絡先から削除';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName は発見された連絡先に移動します。チャット履歴とテレメトリーは削除されます。';
  }

  @override
  String get contacts_keepChatHistory => 'チャット履歴を保持';

  @override
  String get contacts_remove => '削除';

  @override
  String get contacts_removeAutoAddNote =>
      'このタイプの連絡先はラジオが自動追加するため、次回アドバートを送信すると再び追加されます。削除したままにするには、連絡先設定で自動追加をオフにしてください。';

  @override
  String get contacts_removeFailed => 'ラジオが削除を確認しませんでした。連絡先は削除されていません。';

  @override
  String contacts_discoveredNearby(int count) {
    return '近くで発見された連絡先（$count）';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'ラジオが受信したものの、まだ追加していないノードは「発見された連絡先」に表示されます';

  @override
  String get contacts_manageRepeater => 'リピータの管理';

  @override
  String get contacts_manageRoom => 'ルームサーバーを管理';

  @override
  String get contacts_roomLogin => 'ルームサーバーログイン';

  @override
  String get contacts_openChat => 'チャットを開く';

  @override
  String get contacts_editGroup => 'グループを編集';

  @override
  String get contacts_deleteGroup => 'グループを削除';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return '$groupName を削除しますか？';
  }

  @override
  String get contacts_newGroup => '新しいグループ';

  @override
  String get contacts_moreOptions => 'さらに多くの選択肢';

  @override
  String get contacts_searchOpen => '連絡先を検索する';

  @override
  String get contacts_searchClose => '検索を終了';

  @override
  String get contacts_groupName => 'グループ名';

  @override
  String get contacts_groupNameRequired => 'グループ名が必須です';

  @override
  String get contacts_groupNameReserved => 'このグループ名は予約済みです';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'グループ「$name」はすでに存在します';
  }

  @override
  String get contacts_filterContacts => '連絡先をフィルタ...';

  @override
  String get contacts_noContactsMatchFilter => '条件に一致する連絡先はありません';

  @override
  String get contacts_noMembers => 'メンバーなし';

  @override
  String contacts_groupCurrentMembers(int count) {
    return '現在のメンバー（$count）';
  }

  @override
  String get contacts_groupAddContacts => '連絡先を追加';

  @override
  String contacts_groupRemoveMember(String name) {
    return '$nameをグループから削除';
  }

  @override
  String contacts_groupAddMember(String name) {
    return '$nameをグループに追加';
  }

  @override
  String get contacts_lastSeenNow => '最近';

  @override
  String get contacts_lastSeenNever => '未受信';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '約 $minutes 分前';
  }

  @override
  String get contacts_lastSeenHourAgo => '約 1 時間前';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '約 $hours 時間前';
  }

  @override
  String get contacts_lastSeenDayAgo => '約 1 日前';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '約 $days 日前';
  }

  @override
  String get contact_info => '連絡先';

  @override
  String get contact_settings => '連絡設定';

  @override
  String get contact_telemetry => 'テレメトリー';

  @override
  String get contact_lastSeen => '最後に確認された場所';

  @override
  String get contact_clearChat => 'チャットのクリア';

  @override
  String get contact_teleBase => 'テレメトリ基地';

  @override
  String get contact_teleBaseSubtitle => 'バッテリー残量と基本的なテレメトリーの共有を許可する';

  @override
  String get contact_teleLoc => 'テレメトリの場所';

  @override
  String get contact_teleLocSubtitle => '位置情報共有を許可する';

  @override
  String get contact_teleEnv => 'テレメトリ環境';

  @override
  String get contact_teleEnvSubtitle => '環境センサーのデータを共有することを許可する';

  @override
  String get channels_title => 'チャンネル';

  @override
  String get channels_noChannelsConfigured => '設定されたチャンネルがありません';

  @override
  String get channels_addPublicChannel => '公開チャンネルを追加';

  @override
  String get channels_searchChannels => 'チャンネルを検索...';

  @override
  String get channels_noChannelsFound => 'チャンネルが見つかりませんでした';

  @override
  String channels_channelIndex(int index) {
    return 'チャンネル $index';
  }

  @override
  String get channels_public => '公開';

  @override
  String channels_via(String path) {
    return '経由: $path';
  }

  @override
  String get channels_private => '非公開';

  @override
  String get channels_hashtag => 'ハッシュタグ';

  @override
  String get channels_addSectionJoin => '既存のチャンネルに参加';

  @override
  String get channels_addSectionCreate => '新規作成';

  @override
  String get channels_dragToReorder => 'ドラッグして並べ替え';

  @override
  String get channels_editChannel => 'チャンネルを編集';

  @override
  String get channels_notificationSettings => '通知設定';

  @override
  String get channels_notifyAll => 'すべてのメッセージ';

  @override
  String get channels_notifyMentionsOnly => 'メンションのみ';

  @override
  String get channels_notifyNone => 'ミュート';

  @override
  String channels_notificationModeTooltip(String mode) {
    return '通知：$mode';
  }

  @override
  String get channels_muteChannel => 'チャンネルをミュート';

  @override
  String get channels_unmuteChannel => 'チャンネルのミュートを解除';

  @override
  String get channels_markRead => '既読にする';

  @override
  String get channels_markedRead => 'チャンネルを既読にしました';

  @override
  String get channels_markAllRead => 'すべて既読にする';

  @override
  String get channels_markAllReadConfirm =>
      'すべてのチャンネルを既読にしますか？ これは取り消すことができません。';

  @override
  String get channels_deleteChannel => 'チャンネルを削除';

  @override
  String channels_deleteChannelConfirm(String name) {
    return '$name を削除しますか？ これは取り消すことができません。';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'チャンネル「$name」の削除に失敗しました。';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'チャンネル「$name」が削除されました';
  }

  @override
  String get channels_addChannel => 'チャンネルを追加';

  @override
  String get channels_channelIndexLabel => 'チャンネルインデックス';

  @override
  String get channels_channelName => 'チャンネル名';

  @override
  String get channels_usePublicChannel => 'パブリックチャンネルを使用する';

  @override
  String get channels_standardPublicPsk => '公開用の標準 PSK';

  @override
  String get channels_pskHex => 'PSK（16 進数）';

  @override
  String get channels_generateRandomPsk => 'ランダムな PSK を生成';

  @override
  String get channels_enterChannelName => 'チャンネル名を入力してください';

  @override
  String get channels_pskMustBe32Hex => 'PSKは32桁の16進数で構成されている必要があります。';

  @override
  String channels_channelAdded(String name) {
    return 'チャンネル「$name」を追加しました';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'チャンネル $index の編集';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat 設定';

  @override
  String get channels_cyr2latSettingsSubheading => '置換リスト';

  @override
  String get channels_cyr2latSettingsDscr => '文字置換の JSON 設定を編集します';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON 置換マップ';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return '無効な JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'チャンネル「$name」が更新されました';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat プロファイルを追加';

  @override
  String get settings_cyr2latProfileName => 'プロファイル名';

  @override
  String get settings_cyr2latProfileNameEmpty => 'プロファイル名は空にできません';

  @override
  String get settings_cyr2latProfileAdded => 'プロファイルを追加しました';

  @override
  String get settings_cyr2latProfileUpdated => 'プロファイルを更新しました';

  @override
  String get settings_cyr2latProfileEdit => 'Cyr2Lat プロファイルを編集';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat プロファイルを削除';

  @override
  String get settings_cyr2latProfileDeleted => 'プロファイルを削除しました';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'プロファイル「$name」を削除しますか？';
  }

  @override
  String get channels_publicChannelAdded => '公開チャンネルを追加しました';

  @override
  String get channels_noFreeSlots => 'すべてのチャンネルスロットが使用中です';

  @override
  String get channels_sortBy => '並び替え';

  @override
  String get channels_sortManual => '手動';

  @override
  String get channels_sortAZ => 'AからZ';

  @override
  String get channels_sortLatestMessages => '最新のメッセージ';

  @override
  String get channels_sortUnread => '未読';

  @override
  String get channels_createPrivateChannel => 'プライベートチャンネルを作成する';

  @override
  String get channels_createPrivateChannelDesc => '秘密鍵で保護されます。';

  @override
  String get channels_joinPrivateChannel => 'プライベートチャンネルに参加する';

  @override
  String get channels_joinPrivateChannelDesc => '秘密鍵を手動で入力します。';

  @override
  String get channels_joinPublicChannel => '公開チャンネルに参加する';

  @override
  String get channels_joinPublicChannelDesc => '誰でもこのチャンネルに参加できます。';

  @override
  String get channels_joinHashtagChannel => 'ハッシュタグチャンネルに参加する';

  @override
  String get channels_joinHashtagChannelDesc => '誰でもハッシュタグチャンネルに参加できます。';

  @override
  String get channels_scanQrCode => 'QRコードをスキャンする';

  @override
  String get channels_scanQrCodeComingSoon => '近日公開';

  @override
  String get channels_scanQrCodeDesc => 'QRコードからチャンネルまたはコミュニティに参加します。';

  @override
  String get channels_scanQrInstructions => 'チャンネルまたはコミュニティのQRコードにカメラを向けてください';

  @override
  String get channels_invalidQrCode => 'MeshCoreのチャンネルまたはコミュニティのQRコードではありません';

  @override
  String get channels_qrAddFailed => 'チャンネルの追加またはコミュニティへの参加に失敗しました';

  @override
  String get channels_joinChannelTitle => 'チャンネルに参加';

  @override
  String channels_joinChannelConfirm(String name) {
    return '「$name」をラジオに追加しますか？';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '「$name」はすでにラジオにあります';
  }

  @override
  String get channels_enterHashtag => 'ハッシュタグを入力してください';

  @override
  String get channels_hashtagHint => '例：#チーム';

  @override
  String channels_regionSetTo(String region) {
    return '地域：$region';
  }

  @override
  String get channels_regionNotSet => '地域：なし';

  @override
  String get channels_regionSelect_Title => '地域を選択する';

  @override
  String get channels_clearRegion => 'クリアな地域';

  @override
  String get channels_regionDefaultSuffix => '（デフォルト）';

  @override
  String get channels_regionRadioDefaultSuffix => '（無線機の既定）';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'この無線機は、地域なしのフラッドを既定の地域で送信します：$region。';
  }

  @override
  String get channels_regionSelectExplanation =>
      'このチャンネルのフラッドメッセージは、選択した地域内のリピータだけが転送します。';

  @override
  String get channels_regionEmpty => 'まだ地域がありません。';

  @override
  String get channels_manageRegions => '地域を管理';

  @override
  String get chat_noMessages => 'まだメッセージは届いていません';

  @override
  String get chatSearch_tooltip => 'メッセージを検索';

  @override
  String get chatSearch_hint => 'メッセージを検索';

  @override
  String get chatSearch_close => '検索を閉じる';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の結果',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => '一致するメッセージはありません';

  @override
  String get chatSearch_noResultsHint => '別の単語を試すか、スペルを確認してください';

  @override
  String get chatSearch_jumpFailed => 'チャット内でそのメッセージが見つかりませんでした';

  @override
  String get chat_sendMessage => 'メッセージを送信する';

  @override
  String chat_sendMessageTo(String contactName) {
    return '$contactName へのメッセージを送信する';
  }

  @override
  String get chat_sendMessageToStart => '開始するためにメッセージを送信してください';

  @override
  String get chat_originalMessageNotFound => '元のメッセージが見つかりませんでした';

  @override
  String chat_replyingTo(String name) {
    return '$name への返信';
  }

  @override
  String chat_replyTo(String name) {
    return '$nameへの返信';
  }

  @override
  String get chat_location => '場所';

  @override
  String get chat_typeMessage => 'メッセージを入力してください…';

  @override
  String get chat_futureTimestampWarning =>
      'このメッセージの時刻は未来です。送信者の時計がずれている可能性があります。届いた順に表示しています。';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'メッセージが長すぎます（$maxBytes バイトを超えています）';
  }

  @override
  String get chat_messageCopied => 'メッセージがコピーされました';

  @override
  String get chat_messageDeleted => 'メッセージは削除されました';

  @override
  String get chat_bookmark => 'ブックマーク';

  @override
  String get chat_removeBookmark => 'ブックマークを削除';

  @override
  String get chat_showBookmarks => 'ブックマークを表示';

  @override
  String get bookmarks_title => 'ブックマーク';

  @override
  String get bookmarks_empty => 'ブックマークしたメッセージはありません';

  @override
  String get bookmarks_channel => 'チャンネル';

  @override
  String get bookmarks_contact => '連絡先';

  @override
  String get bookmarks_remove => 'ブックマークを削除';

  @override
  String get bookmarks_removeConfirmTitle => 'ブックマークを削除';

  @override
  String get bookmarks_removeConfirmMessage => 'このメッセージをブックマークから削除しますか？';

  @override
  String get bookmarks_removeSelectedConfirmTitle => 'ブックマークを削除';

  @override
  String bookmarks_removeSelectedConfirmMessage(int count) {
    return '$count 件のメッセージをブックマークから削除しますか？';
  }

  @override
  String get chat_selectMessages => 'メッセージを選択';

  @override
  String chat_selectedCount(int count) {
    return '$count 件を選択中';
  }

  @override
  String get chat_selectAll => 'すべて選択';

  @override
  String get chat_clearSelection => '選択を解除';

  @override
  String get chat_deleteSelectedTitle => 'メッセージを削除しますか？';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'この端末からメッセージ $count 件を削除しますか？',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'メッセージ $count 件を削除しました',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'メッセージ $count 件をスパムとしてマークしました',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'メッセージ $count 件をスパムではないとマークしました',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'メッセージを再試行中';

  @override
  String chat_retryCount(int current, int max) {
    return '$current/$max 回目';
  }

  @override
  String get chat_selectSendAction => '送信アクションを選択';

  @override
  String get chat_sendGif => 'GIF を送信';

  @override
  String get chat_shareMyLocation => '自分の位置情報を共有';

  @override
  String get chat_noRadioLocation => '無線機に位置情報が設定されていません';

  @override
  String get chat_removeGif => 'GIFを削除';

  @override
  String get chat_cancelReply => '返信を取り消す';

  @override
  String get chat_sendImageLora => '無線で低解像度画像を送信';

  @override
  String get chat_sendImageIpfs => 'IPFSで画像またはファイルを送信';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'IPFSアップロードに失敗しました：$error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      '先にアプリ設定でIPFSアップロードプロバイダーを設定してください。';

  @override
  String get chat_ipfsSelectedFileEmpty => '選択したファイルは空です。';

  @override
  String get chat_ipfsEndpointInvalid =>
      'IPFSアップロードエンドポイントは http:// または https:// で始まる完全なアドレスにしてください。アプリ設定で確認してください。';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'PinataにはAPIキーまたはJWTが必要です。アプリ設定で追加してください。';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'FilebaseにはAPIトークンが必要です。アプリ設定で追加してください。';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Kuboのアップロードエンドポイントは /api/v0/add で終わる必要があります。アプリ設定で確認してください。';

  @override
  String get chat_ipfsLinkNoRoom =>
      '画像リンクを入れる余裕がありません。メッセージを短くしてからもう一度お試しください。';

  @override
  String get chat_ipfsLinkOverLimit =>
      '画像リンクを追加しましたが、メッセージが長すぎます。送信前に短くしてください。';

  @override
  String get chat_imagePickFailed => 'その画像を開けませんでした';

  @override
  String get chat_receivedGif => 'GIFを受け取りました';

  @override
  String get chat_reply => '返信';

  @override
  String get chat_resend => '再送信';

  @override
  String get chat_resendSelectedTitle => 'メッセージを再送しますか？';

  @override
  String chat_resendSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '選択した送信済みメッセージ $count 件をこの連絡先に再送しますか？',
      one: '選択した送信済みメッセージ 1 件をこの連絡先に再送しますか？',
    );
    return '$_temp0';
  }

  @override
  String get chat_addReaction => 'リアクションを追加';

  @override
  String get chat_me => '私';

  @override
  String get reaction_report => '絵文字リアクション';

  @override
  String get emojiCategorySmileys => '顔文字';

  @override
  String get emojiCategoryGestures => 'ジェスチャー';

  @override
  String get emojiCategoryHearts => 'ハート';

  @override
  String get emojiCategoryObjects => '物';

  @override
  String get gifPicker_title => 'GIF を選択';

  @override
  String get gifPicker_searchHint => 'GIF を検索...';

  @override
  String get gifPicker_poweredBy => 'GIPHY 提供';

  @override
  String get gifPicker_noGifsFound => 'GIF が見つかりませんでした';

  @override
  String get gifPicker_failedLoad => 'GIF の読み込みに失敗しました';

  @override
  String get gifPicker_failedSearch => 'GIF の検索に失敗しました';

  @override
  String get gifPicker_noInternet => 'インターネット接続がありません';

  @override
  String get debugLog_appTitle => 'アプリのデバッグログ';

  @override
  String get debugLog_bleTitle => 'BLE デバッグログ';

  @override
  String get debugLog_copyLog => 'ログをコピー';

  @override
  String get debugLog_clearLog => 'ログをクリア';

  @override
  String get debugLog_copied => 'デバッグログをコピーしました';

  @override
  String get debugLog_bleCopied => 'BLE ログをコピーしました';

  @override
  String get debugLog_noEntries => 'まだデバッグログはありません';

  @override
  String get debugLog_enableInSettings => '設定でアプリのデバッグログを有効にしてください';

  @override
  String get debugLog_frames => 'フレーム';

  @override
  String get debugLog_rawLogRx => '生の Log-RX';

  @override
  String get debugLog_noBleActivity => 'まだ BLE アクティビティはありません';

  @override
  String debugFrame_length(int count) {
    return 'フレーム長: $count バイト';
  }

  @override
  String debugFrame_command(String value) {
    return 'コマンド: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'テキストメッセージフレーム:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- 宛先公開鍵: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- タイムスタンプ: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- フラグ: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- テキストの種類: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'プレーン';

  @override
  String debugFrame_text(String text) {
    return '- テキスト: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => '16 進ダンプ:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ホップ',
      one: 'ホップ',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => '経路を削除';

  @override
  String get chat_noPathHistoryYet => 'まだ経路履歴はありません。\n経路を見つけるにはメッセージを送信してください。';

  @override
  String get chat_pathCleared => '経路をクリアしました。次のメッセージで再探索します。';

  @override
  String get chat_fullPath => '完全な経路';

  @override
  String get routing_title => '経路設定';

  @override
  String get routing_modeAuto => '自動';

  @override
  String get routing_modeFlood => 'フラッド';

  @override
  String get routing_modeManual => '手動';

  @override
  String get routing_modeDirect => '直接';

  @override
  String get routing_modeAutoHint => '既知の最良経路を自動で選び、経路がないときはフラッドします。';

  @override
  String get routing_modeFloodHint =>
      'すべてのリピータを通じてブロードキャストします。最も信頼性は高いですが、空中時間を多く使います。';

  @override
  String get routing_modeManualHint => '常に、設定した正確な経路を使います。';

  @override
  String get routing_modeDirectHint =>
      '中継ホップなしで、常にこの連絡先へ直接送信します。相手が電波の届く範囲にいるときに使います。';

  @override
  String get routing_currentRoute => '現在の経路';

  @override
  String get routing_directNoHops => '直接 - 中継ホップなし';

  @override
  String get routing_noPathYet => 'まだ経路はありません。次のメッセージは経路が見つかるまでフラッドされます。';

  @override
  String get routing_floodBroadcast => 'すべてのリピータにブロードキャスト';

  @override
  String get routing_editPath => '経路を編集';

  @override
  String get routing_forgetPath => '経路を忘れる';

  @override
  String get routing_knownPaths => '既知の経路';

  @override
  String get routing_knownPathsHint => '経路をタップして切り替えます。';

  @override
  String get routing_inUse => '使用中';

  @override
  String get routing_qualityStrong => '強い最初のホップ';

  @override
  String get routing_qualityGood => '良好な最初のホップ';

  @override
  String get routing_qualityFair => 'まずまずの最初のホップ';

  @override
  String get routing_qualityWorked => '配信済み';

  @override
  String get routing_qualityFlood => 'フラッドで受信';

  @override
  String get routing_qualityUntested => '未検証';

  @override
  String routing_lastWorked(String when) {
    return '$when に確認';
  }

  @override
  String get routing_neverWorked => '未確認';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes 件配信済み、$failures 件失敗';
  }

  @override
  String get routing_floodDelivery => 'フラッド配送';

  @override
  String get pathEditor_title => '経路を作成';

  @override
  String pathEditor_hopCounter(int count) {
    return '64 ホップ中 $count';
  }

  @override
  String get pathEditor_noHops =>
      'まだホップはありません。下のリピータをタップして順番に追加するか、ホップなしで保存して直接送信します。';

  @override
  String get pathEditor_addHops => '順番にホップを追加';

  @override
  String get pathEditor_searchRepeaters => 'リピータを検索';

  @override
  String get pathEditor_advancedHex => '詳細: 生の 16 進経路';

  @override
  String get pathEditor_hexLabel => '16 進接頭辞';

  @override
  String pathEditor_hexHelper(int count) {
    return 'ホップごとに 16 進数 $count 文字をカンマ区切りで入力します';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return '無効: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => '最大 64 ホップ';

  @override
  String get pathEditor_usePath => 'この経路を使用';

  @override
  String get pathEditor_removeHop => 'ホップを削除';

  @override
  String get pathEditor_unknownHop => '不明なリピータ';

  @override
  String get chat_pathSavedLocally => 'ローカルに保存しました。同期するには接続してください。';

  @override
  String get chat_pathDeviceConfirmed => 'デバイスで確認済み';

  @override
  String get chat_pathDeviceNotConfirmed => 'デバイスではまだ確認されていません';

  @override
  String get chat_type => '種類';

  @override
  String get chat_path => '道';

  @override
  String get chat_viewPathOnMap => '地図で経路を表示';

  @override
  String get chat_publicKey => '公開鍵';

  @override
  String get chat_floodForced => 'フラッド（強制）';

  @override
  String get chat_directForced => 'ダイレクト（強制）';

  @override
  String chat_hopsForced(int count) {
    return '$count ホップ（強制）';
  }

  @override
  String get chat_floodAuto => 'フラッド (自動)';

  @override
  String get chat_direct => '直接';

  @override
  String get chat_poiShared => '共有された POI';

  @override
  String get contactShare_headerOutgoing => '連絡先を共有しました';

  @override
  String get contactShare_headerIncoming => '連絡先を共有';

  @override
  String get contactShare_add => '連絡先を追加';

  @override
  String get contactShare_adding => '連絡先を追加中...';

  @override
  String get contactShare_saved => '登録済み';

  @override
  String get contactShare_addAgain => 'もう一度追加';

  @override
  String get contactShare_isYou => 'これはあなたです';

  @override
  String get contactShare_shareAction => '連絡先を共有';

  @override
  String get contactShare_pickerTitle => '連絡先を共有';

  @override
  String get contactShare_myContact => '自分の連絡先';

  @override
  String get contactShare_searchHint => '連絡先を検索';

  @override
  String get contactShare_noContacts => '連絡先が見つかりません';

  @override
  String contactShare_preview(String name) {
    return '共有された連絡先: $name';
  }

  @override
  String contactShare_notification(String name) {
    return '連絡先を共有: $name';
  }

  @override
  String chat_unread(int count) {
    return '未読: $count';
  }

  @override
  String get chat_markAsUnread => '未読としてマークする';

  @override
  String get chat_newMessages => '新しいメッセージ';

  @override
  String get chat_today => '今日';

  @override
  String get chat_yesterday => '昨日';

  @override
  String get chat_openLink => 'リンクを開きますか？';

  @override
  String get chat_openLinkConfirmation => 'このリンクをブラウザで開きますか？';

  @override
  String get chat_open => '開く';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'リンクを開けませんでした: $url';
  }

  @override
  String get chat_invalidLink => '無効なリンク形式';

  @override
  String get map_title => 'ノードマップ';

  @override
  String get map_searchHint => 'ノード名またはIDで検索';

  @override
  String get map_activity => 'アクティビティ';

  @override
  String get map_online => 'オンライン';

  @override
  String get map_recent => '最近';

  @override
  String get map_stale => '古い';

  @override
  String get map_visible => '表示中';

  @override
  String get map_hidden => '非表示';

  @override
  String get map_centerOnNode => 'ノードを中央に表示';

  @override
  String get map_centerOnMe => '現在地を中心に表示';

  @override
  String get map_details => '詳細';

  @override
  String map_contactRemoved(String name) {
    return '$name を連絡先から削除しました';
  }

  @override
  String get map_noGps => 'GPS なし';

  @override
  String get map_noResults => '一致するノードなし';

  @override
  String get map_lineOfSight => '見通し';

  @override
  String get map_losScreenTitle => '見通し';

  @override
  String get map_noNodesWithLocation => '位置情報を持つノードはありません';

  @override
  String get map_noNodesLocationHint =>
      '最近の位置情報を持つノードがありません。時間フィルターを広げるか、設定で現在地を設定してください。';

  @override
  String get map_nodesNeedGps => 'ノードを地図に表示するには GPS 座標の共有が必要です';

  @override
  String map_nodesCount(int count) {
    return 'ノード: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'ピン: $count';
  }

  @override
  String get map_chat => 'チャット';

  @override
  String get map_repeater => 'リピータ';

  @override
  String get map_room => '部屋';

  @override
  String get map_sensor => 'センサー';

  @override
  String get map_pinDm => 'ピン（DM）';

  @override
  String get map_pinPrivate => 'ピン（非公開）';

  @override
  String get map_pinPublic => 'ピン（公開）';

  @override
  String get map_lastSeen => '最後に確認';

  @override
  String get map_from => '送信元';

  @override
  String get map_source => '出典';

  @override
  String get map_flags => 'フラグ';

  @override
  String get map_type => '種類';

  @override
  String get map_path => '経路';

  @override
  String get map_location => '位置';

  @override
  String get map_estLocation => '推定位置';

  @override
  String get map_publicKey => '公開鍵';

  @override
  String get map_publicKeyPrefixHint => 'e.g. ab12';

  @override
  String get map_shareMarkerHere => 'ここにマーカーを共有';

  @override
  String get map_setAsMyLocation => '現在地として設定';

  @override
  String get map_pinLabel => 'ピンラベル';

  @override
  String get map_label => 'ラベル';

  @override
  String get map_labelUpdateHint =>
      '以前と同じラベルを使うと、MeshCore Open の受信者側でマーカーが更新されます。';

  @override
  String get map_pointOfInterest => '興味地点';

  @override
  String get map_sendToContact => '連絡先へ送信';

  @override
  String get map_sendToChannel => 'チャンネルへ送信';

  @override
  String get map_noChannelsAvailable => '利用可能なチャンネルはありません';

  @override
  String get map_publicLocationShare => '公開位置情報の共有';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return '$channelLabel で位置情報を共有しようとしています。このチャンネルは公開されており、PSK を持つ誰でも閲覧できます。';
  }

  @override
  String get map_connectToShareMarkers => 'マーカーを共有するにはデバイスに接続してください';

  @override
  String get map_filterNodes => 'ノードを絞り込む';

  @override
  String get map_nodeTypes => 'ノードの種類';

  @override
  String get map_chatNodes => 'チャットノード';

  @override
  String get map_repeaters => 'リピータ';

  @override
  String get map_otherNodes => 'その他のノード';

  @override
  String get map_showOnlineLinks => 'オンライン地図の接続を表示';

  @override
  String get map_showOverlaps => 'リピータキーの重複';

  @override
  String get map_keyPrefix => 'キー接頭辞';

  @override
  String get map_filterByKeyPrefix => 'キー接頭辞で絞り込む';

  @override
  String get map_publicKeyPrefix => '公開鍵のプレフィックス';

  @override
  String get map_markers => 'マーカー';

  @override
  String get map_showSharedMarkers => '共有のマーカーを表示する';

  @override
  String get map_showGuessedLocations => '推測されたノードの位置を表示する';

  @override
  String get map_clusterNodes => '近くのノードをグループ化';

  @override
  String get map_groupChip => 'グループ';

  @override
  String get map_clusterNodesSubtitle => '縮小表示時に、近くのノードを番号付きの 1 つの円にまとめて表示します';

  @override
  String get map_showDiscoveryContacts => 'Discovery 連絡先を表示';

  @override
  String get map_guessedLocation => '推測された場所';

  @override
  String get map_lastSeenTime => '最後に確認された時間';

  @override
  String get map_sharedPin => '共有ピン';

  @override
  String get map_sharedAt => '共有済み';

  @override
  String get map_joinRoom => '部屋に参加する';

  @override
  String get map_manageRepeater => 'リピータの管理';

  @override
  String get map_manageServer => 'サーバーを管理';

  @override
  String get map_tapToAdd => 'ノードをタップして経路に追加します。';

  @override
  String get map_runTrace => '経路トレースを実行';

  @override
  String get map_runTraceWithReturnPath => '元の経路に戻る。';

  @override
  String get map_removeLast => '最後を削除';

  @override
  String get map_pathTraceCancelled => '経路トレースはキャンセルされました';

  @override
  String get map_pathTraceAddMoreHint =>
      'ノードをタップしてホップを追加し、トレースの戻り方を選んでから「経路トレースを実行」をタップします。';

  @override
  String get map_pathTraceModeRoundTrip => '往復';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'トレースはこれらのホップを経由して送信され、同じ経路で戻ってきます。';

  @override
  String get map_pathTraceModeAsEntered => '入力どおり';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'トレースはこれらのホップをそのとおりにたどります。自分へ戻るホップは自分で追加してください。';

  @override
  String get map_pathTraceViewLast => '前回の結果を表示';

  @override
  String get manualTrace_menuItem => 'ハッシュで経路追跡';

  @override
  String get manualTrace_inputLabel => 'リピーターのハッシュ';

  @override
  String manualTrace_helper(String example) {
    return '例: $example。カンマまたはスペースで区切ってください。';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'ホップ ($count)';
  }

  @override
  String get manualTrace_unknownNode => '不明なノード';

  @override
  String get manualTrace_enterHashes => 'ハッシュを入力';

  @override
  String get manualTrace_run => '経路トレースを実行';

  @override
  String get manualTrace_notConnected => 'トレースを実行するには無線機に接続してください';

  @override
  String get manualTrace_errorInvalidHex => '16進数の文字(0-9、A-F)のみ使用できます';

  @override
  String get manualTrace_errorOddLength =>
      '各ハッシュはホップのサイズに合わせて、16進数の文字数が偶数である必要があります';

  @override
  String get manualTrace_errorMixedWidths => 'すべてのハッシュは同じ長さにしてください';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'ハッシュは1、2、3バイト(16進数で2、4、6文字)にしてください';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return '経路が長すぎます(最大 $max バイト)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      '1回のリクエストでトレースできるホップ数を超えています。ホップを減らすか、「入力どおり」を選んでください。';

  @override
  String get mapCache_title => 'オフライン用地図キャッシュ';

  @override
  String get mapCache_selectAreaFirst => '最初にキャッシュする領域を選択してください';

  @override
  String get mapCache_noTilesToDownload => 'この地域にはダウンロードできるタイルは存在しません。';

  @override
  String get mapCache_downloadTilesTitle => 'タイルをダウンロードする';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'オフラインでの使用のために、$count個のタイルをダウンロードしますか？';
  }

  @override
  String get mapCache_downloadAction => 'ダウンロード';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count 枚のタイルをキャッシュしました';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded 枚をキャッシュ済み（$failed 件失敗）';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'オフラインキャッシュをクリアする';

  @override
  String get mapCache_clearOfflineCachePrompt => 'キャッシュされた地図のタイルをすべて削除しますか？';

  @override
  String get mapCache_offlineCacheCleared => 'オフラインキャッシュをクリア';

  @override
  String get mapCache_noAreaSelected => '選択されたエリアはありません';

  @override
  String get mapCache_cacheArea => 'キャッシュエリア';

  @override
  String get mapCache_useCurrentView => '現在表示されている内容を保持する';

  @override
  String get mapCache_zoomRange => 'ズーム範囲';

  @override
  String mapCache_estimatedTiles(int count) {
    return '推定されるタイル数: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'ダウンロード済み $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'タイルをダウンロードする';

  @override
  String get mapCache_clearCacheButton => 'キャッシュをクリアする';

  @override
  String mapCache_failedDownloads(int count) {
    return '失敗したダウンロード: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'キャッシュ済みタイル';

  @override
  String get mapCache_cachedTileSummaryLabel => 'キャッシュ済みタイルの概要';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return '$source ではオフラインの一括ダウンロードは無効です。';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'このアプリの設定では、$source のオフライン一括ダウンロードは無効です。';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'ソース: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'ソースのキャッシュ済みタイル: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return '選択したエリア/ズームのキャッシュ済み: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'キャッシュサイズ（概算）: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return '北 $north、南 $south、東 $east、西 $west';
  }

  @override
  String get time_justNow => 'まさに今';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes分前';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours時間前';
  }

  @override
  String time_daysAgo(int days) {
    return '$days日前';
  }

  @override
  String get time_hour => '1時間';

  @override
  String get time_hours => '時間';

  @override
  String get time_day => '一日';

  @override
  String get time_days => '日';

  @override
  String get time_week => '1週間';

  @override
  String get time_weeks => '週';

  @override
  String get time_month => '月';

  @override
  String get time_months => '月';

  @override
  String get time_minutes => '分';

  @override
  String get time_allTime => '全期間';

  @override
  String get dialog_disconnect => '切断する';

  @override
  String get dialog_disconnectConfirm => '本当にこのデバイスとの接続を解除したいですか？';

  @override
  String get login_repeaterLogin => '再ログイン';

  @override
  String get login_roomLogin => 'ルームサーバーへのログイン';

  @override
  String get login_password => 'パスワード';

  @override
  String get login_enterPassword => 'パスワードを入力してください';

  @override
  String get login_showPassword => 'パスワードを表示';

  @override
  String get login_hidePassword => 'パスワードを非表示';

  @override
  String get login_savePassword => 'パスワードを保存する';

  @override
  String get login_savePasswordSubtitle => 'パスワードはこのデバイスに保存されます';

  @override
  String get login_repeaterDescription =>
      '設定やステータスにアクセスするために、リピータのパスワードを入力してください。';

  @override
  String get login_roomDescription => '設定やステータスへのアクセスには、部屋のパスワードを入力してください。';

  @override
  String get login_advanced => '高度な';

  @override
  String get login_routing => '経路設定';

  @override
  String get login_routingMode => 'ルーティングモード';

  @override
  String get login_autoUseSavedPath => '自動 (保存されたパスを使用)';

  @override
  String get login_forceFloodMode => '強制的にフラッドモードを起動';

  @override
  String get login_managePaths => 'パスの管理';

  @override
  String get login_login => 'ログイン';

  @override
  String login_attempt(int current, int max) {
    return '試行回数：$current/$max';
  }

  @override
  String login_failed(String error) {
    return 'ログインに失敗しました：$error';
  }

  @override
  String get login_failedMessage =>
      'ログインに失敗しました。パスワードが間違っているか、または接続が確立されていません。';

  @override
  String get common_reload => '再読み込み';

  @override
  String get common_clear => 'クリア';

  @override
  String get common_reset => 'リセット';

  @override
  String get common_clearSearch => '検索をクリア';

  @override
  String get path_currentPathLabel => '現在の経路';

  @override
  String get path_noRepeatersFound => '繰り返し機能やルームサーバーは見つかりませんでした。';

  @override
  String get repeater_management => 'リピータ管理';

  @override
  String get room_management => 'ルームサーバーの管理';

  @override
  String get repeater_guest => 'リピータに関する情報';

  @override
  String get room_guest => 'ルームサーバーに関する情報';

  @override
  String get repeater_managementTools => '管理ツール';

  @override
  String get repeater_guestTools => 'ゲスト向けツール';

  @override
  String get repeater_roleAdmin => '管理者';

  @override
  String get repeater_roleGuest => 'ゲスト';

  @override
  String get repeater_status => 'ステータス';

  @override
  String get repeater_statusSubtitle => 'リピータの状態、統計情報、および隣接するネットワークの情報を表示する';

  @override
  String get repeater_telemetry => 'テレメトリー';

  @override
  String get repeater_telemetrySubtitle => 'センサーおよびシステムの状態に関するテレメトリの表示';

  @override
  String get repeater_cli => 'CLI（コマンドラインインターフェース）';

  @override
  String get repeater_cliSubtitle => 'リピータへのコマンドを送信する';

  @override
  String get repeater_neighbors => '近隣住民';

  @override
  String get repeater_neighborsSubtitle => 'ゼロホップの隣接ノードを表示する。';

  @override
  String get repeater_settings => '設定';

  @override
  String get repeater_settingsSubtitle => 'リピータのパラメータを設定する';

  @override
  String get repeater_clockSyncAfterLogin => 'ログイン後に時刻を同期';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      '「既定」はアプリ設定の「リピーターとルーム」に従います。「オン」と「オフ」はこのリピーターだけです。';

  @override
  String get repeater_clockSyncDefault => '既定';

  @override
  String get repeater_clockSyncOn => 'オン';

  @override
  String get repeater_clockSyncOff => 'オフ';

  @override
  String get repeater_statusTitle => '再送ステータス';

  @override
  String get repeater_routingMode => 'ルーティングモード';

  @override
  String get repeater_refresh => 'リフレッシュ';

  @override
  String get repeater_statusRequestTimeout => 'ステータス情報の取得に失敗しました。';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'ステータス読み込みエラー: $error';
  }

  @override
  String get repeater_systemInformation => 'システム情報';

  @override
  String get repeater_battery => 'バッテリー';

  @override
  String get repeater_clockAtLogin => 'ログイン時の時刻表示';

  @override
  String get repeater_uptime => '稼働時間';

  @override
  String get repeater_queueLength => '待ち行列の長さ';

  @override
  String get repeater_debugFlags => 'デバッグフラグ';

  @override
  String get repeater_radioStatistics => 'ラジオに関する統計';

  @override
  String get repeater_lastRssi => '最後のRSSI';

  @override
  String get repeater_lastSnr => '最後のSNR';

  @override
  String get repeater_noiseFloor => 'ノイズレベル';

  @override
  String get repeater_txAirtime => 'TX 送信時間';

  @override
  String get repeater_rxAirtime => 'RX 受信時間';

  @override
  String get repeater_chanUtil => 'チャンネルの利用状況';

  @override
  String get repeater_packetStatistics => 'パケット統計';

  @override
  String get repeater_sent => '送信済み';

  @override
  String get repeater_received => '受信済み';

  @override
  String get repeater_duplicates => '重複';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days日 $hours時間 $minutes分 $seconds秒';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '$hours時間 $minutes分 $seconds秒';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return '合計: $total, フラッド: $flood, 直接: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return '合計: $total, フラッド: $flood, 直接: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'フラッド: $flood, 直接: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return '合計: $total';
  }

  @override
  String get repeater_settingsTitle => 'リピータ設定';

  @override
  String get repeater_basicSettings => '基本設定';

  @override
  String get repeater_repeaterName => 'リピータ名';

  @override
  String get repeater_repeaterNameHelper => 'このリピータの名前';

  @override
  String get repeater_adminPassword => '管理者パスワード';

  @override
  String get repeater_adminPasswordHelper => '完全アクセス権のパスワード';

  @override
  String get repeater_guestPassword => 'ゲスト用のパスワード';

  @override
  String get repeater_guestPasswordHelper => '読み取り専用アクセス用のパスワード';

  @override
  String get repeater_radioSettings => 'ラジオ設定';

  @override
  String get repeater_frequencyMhz => '周波数 (MHz)';

  @override
  String get repeater_frequencyHelper => '300～2500 MHz';

  @override
  String get repeater_txPower => 'TXパワー';

  @override
  String get repeater_txPowerHelper => '-30～-10 dBm';

  @override
  String get repeater_bandwidth => '帯域幅';

  @override
  String get repeater_spreadingFactor => '伝播係数';

  @override
  String get repeater_codingRate => 'コーディング速度';

  @override
  String get repeater_locationSettings => '場所設定';

  @override
  String get repeater_latitude => '緯度';

  @override
  String get repeater_latitudeHelper => '度分表記（例：37.7749）';

  @override
  String get repeater_longitude => '経度';

  @override
  String get repeater_longitudeHelper => '度分表記（例：-122.4194）';

  @override
  String get repeater_features => '特徴';

  @override
  String get repeater_packetForwarding => 'パケット転送';

  @override
  String get repeater_packetForwardingSubtitle => 'リピータがパケットを転送できるように設定する';

  @override
  String get repeater_guestAccess => 'ゲストへのアクセス';

  @override
  String get repeater_guestAccessSubtitle => 'ゲストへの読み取り専用アクセスを許可する';

  @override
  String get repeater_privacyMode => 'プライバシーモード';

  @override
  String get repeater_privacyModeSubtitle => 'アドバートに名前/場所を記載しない';

  @override
  String get repeater_advertisementSettings => 'アドバート設定';

  @override
  String get repeater_localAdvertInterval => '地域アドバート掲載期間';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes 分';
  }

  @override
  String get repeater_floodAdvertInterval => 'フラッドに関するアドバートの表示間隔';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours 時間';
  }

  @override
  String get repeater_encryptedAdvertInterval => '暗号化されたアドバート表示間';

  @override
  String get repeater_dangerZone => '危険区域';

  @override
  String get repeater_rebootRepeater => 'リピータを再起動する';

  @override
  String get repeater_rebootRepeaterSubtitle => 'リピータデバイスを再起動する';

  @override
  String get repeater_rebootRepeaterConfirm => '本当にこのリピータを再起動したいですか？';

  @override
  String get repeater_regenerateIdentityKey => 'IDキーの再生成';

  @override
  String get repeater_regenerateIdentityKeySubtitle => '新しい公開鍵/秘密鍵のペアを生成する';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'これにより、リピータには新しい識別情報が割り当てられます。続行しますか？';

  @override
  String get repeater_eraseFileSystem => 'ファイルシステムを削除する';

  @override
  String get repeater_eraseFileSystemSubtitle => 'リピータファイルシステムをフォーマットする';

  @override
  String get repeater_eraseFileSystemConfirm =>
      '警告：この操作により、リピータ内のすべてのデータが消去されます。この操作は元に戻すことができません！';

  @override
  String get repeater_eraseSerialOnly => 'Erase機能は、シリアルコンソール経由でのみ利用可能です。';

  @override
  String repeater_commandSent(String command) {
    return '送信されたコマンド: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'コマンド送信エラー：$error';
  }

  @override
  String get repeater_confirm => '確認';

  @override
  String get repeater_settingsSaved => '設定が正常に保存されました';

  @override
  String get repeater_rxGain => 'RX ゲインの向上';

  @override
  String get repeater_rxGainHelper => 'より高い感度、より大きな電流（SX1262/SX1268のみ）';

  @override
  String get repeater_multiAcks => '複数のACK（応答）';

  @override
  String get repeater_multiAcksSubtitle => '複数の経路でメッセージを送信することで、より確実な配信を実現する。';

  @override
  String get repeater_networkHealth => 'ネットワークの状態';

  @override
  String get repeater_loopDetect => 'ループ検出';

  @override
  String get repeater_loopDetectHelper => 'ルーティングループを検知する';

  @override
  String get repeater_loopDetectOff => 'オフ';

  @override
  String get repeater_loopDetectMinimal => '最小限の';

  @override
  String get repeater_loopDetectModerate => '適度な';

  @override
  String get repeater_loopDetectStrict => '厳格な';

  @override
  String get repeater_dutyCycle => '動作サイクル';

  @override
  String get repeater_dutyCycleHelper => '最大の使用時間割合';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => '事業者の情報';

  @override
  String get repeater_ownerInfoHelper => 'このリピータに関する公開メタデータ';

  @override
  String get repeater_floodMax => '最大ホップ数';

  @override
  String get repeater_floodMaxHelper => 'フラッドパケットが移動できる最大ホップ数 (0-64)';

  @override
  String get repeater_advancedSettings => '高度な';

  @override
  String get repeater_advancedSettingsSubtitle => '経験豊富なオペレーター向けの調整ノブ';

  @override
  String get repeater_pathHashMode => 'ID ハッシュサイズ';

  @override
  String get repeater_pathHashModeHelper =>
      'このリピータのIDをフローパス/ループ検出タグにエンコードするために使用されるバイト数。 0=1バイト (256個のID、最大64ホップ)、1=2バイト (65,000個のID、最大32ホップ)、2=3バイト (160万個のID、最大21ホップ)。 v1.13およびそれ以前のファームウェアでは、マルチバイトパスがサポートされていません。 v1.14以降のバージョンでは、一度ネットワークが起動されると、パスが一度だけ検出されます。';

  @override
  String get repeater_keySettings => 'アイデンティティキーの変更';

  @override
  String get repeater_keySettingsSubtitle => '公開鍵/秘密鍵を変更する';

  @override
  String get repeater_prvKey => 'プライベートキー';

  @override
  String get repeater_prvKeyHelper => 'リピーター用の新しいプライベートキー。128文字の16進文字列です。';

  @override
  String get repeater_generatePrvKey => 'ランダムな鍵ペアを生成する';

  @override
  String get repeater_stopGeneratingPrvKey => 'キーペアの検索を中断';

  @override
  String get repeater_pubKey => '公開鍵';

  @override
  String get repeater_pubKeyHelper => 'これは生成された秘密鍵に対応する公開鍵です。直接設定することはできません。';

  @override
  String get repeater_pubKeyPrefix => '希望する接頭辞';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'これらの16進数で始まる公開鍵を見つけてください。予想される試行回数: $tries。';
  }

  @override
  String get repeater_txDelay => 'フロイド・TXでの遅延';

  @override
  String get repeater_txDelayHelper =>
      'フラッド時の交通量に対応するための再送信間隔を、パケットの通信時間を掛けた値（0～2、デフォルト0.5）で設定します。値を大きくすると衝突が減りますが、通信速度が遅くなります。';

  @override
  String get repeater_directTxDelay => '直接的なTX遅延';

  @override
  String get repeater_directTxDelayHelper =>
      '直接（フラッドではない）トラフィックに対する再送信間隔を、パケットの空中時間（0～2、デフォルト0.3）の倍数として設定する。';

  @override
  String get repeater_intThresh => '干渉閾値';

  @override
  String get repeater_intThreshHelper =>
      'ラジオのノイズレベルを基準とする閾値を設定し、このレベルを超えるノイズを抑制します。 0 を設定すると、ノイズの多い帯域で RX エラーが発生した場合のみ、この値を上げることができます。';

  @override
  String get repeater_agcResetInterval => 'AGCのリセット間隔';

  @override
  String get repeater_agcResetIntervalHelper =>
      'ラジオの自動ゲイン制御をリセットする頻度について：ゲインが固定状態になった場合に、回復するために、何度リセットするかを設定します。4の倍数でリセットする場合、0を設定すると、定期的なリセットは停止します。';

  @override
  String get repeater_actionsTitle => '操作';

  @override
  String get repeater_sendAdvert => 'フラッドアドバートを送信';

  @override
  String get repeater_sendAdvertSubtitle => 'ネットワーク全体にフラッドアドバートをブロードキャストします';

  @override
  String get repeater_sendAdvertZeroHop => 'ゼロホップアドバートを送信';

  @override
  String get repeater_sendAdvertZeroHopSubtitle => '1 ホップアドバートを送信します（リピータなし）';

  @override
  String get repeater_clockSync => '時刻を同期';

  @override
  String get repeater_clockSyncSubtitle => 'スマートフォンの時刻をデバイスに設定します';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action が成功しました';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action の実行に失敗しました: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      '設定を保存しました — リピータを再起動して適用してください';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return '設定の一部でエラーが発生しました：$failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return '設定の保存に失敗しました：$error';
  }

  @override
  String get repeater_refreshRadioSettings => 'ラジオ設定をリセットする';

  @override
  String get repeater_refreshPrivacyMode => 'プライバシーモードをリセットする';

  @override
  String get repeater_refreshAll => 'すべて更新';

  @override
  String get repeater_settingsNotLoaded => 'このリピータからまだ設定を読み込んでいません。';

  @override
  String get repeater_settingsLoadIncomplete =>
      '一部の設定を読み込めませんでした。更新ボタンから再試行してください。';

  @override
  String repeater_refreshed(String label) {
    return '$label が更新されました';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return '$label の更新に失敗しました';
  }

  @override
  String get repeater_cliTitle => 'リピータ CLI';

  @override
  String get repeater_debugNextCommand => '次のコマンドのデバッグ';

  @override
  String get repeater_commandHelp => 'コマンドヘルプ';

  @override
  String get repeater_clearHistory => '履歴をクリア';

  @override
  String get repeater_noCommandsSent => 'まだコマンドは送信されていません';

  @override
  String get repeater_typeCommandOrUseQuick =>
      '以下のコマンドを入力するか、クイックコマンドを使用してください。';

  @override
  String get repeater_enterCommandHint => 'コマンドを入力してください...';

  @override
  String get repeater_previousCommand => '直前の指示';

  @override
  String get repeater_nextCommand => '次の指示';

  @override
  String get repeater_enterCommandFirst => 'まず、コマンドを入力してください。';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI コマンドフレーム';

  @override
  String repeater_cliCommandError(String error) {
    return 'エラー：$error';
  }

  @override
  String get repeater_cliQuickGetName => '名前を取得する';

  @override
  String get repeater_cliQuickGetRadio => 'ラジオを聴く';

  @override
  String get repeater_cliQuickGetTx => 'TX を取得';

  @override
  String get repeater_cliQuickNeighbors => '近隣';

  @override
  String get repeater_cliQuickVersion => 'バージョン';

  @override
  String get repeater_cliQuickAdvertise => 'アドバート送信';

  @override
  String get repeater_cliQuickClock => '時刻';

  @override
  String get repeater_cliQuickClockSync => '時刻同期';

  @override
  String get repeater_cliQuickDiscovery => '近隣を発見する';

  @override
  String get repeater_cliHelpAdvert => 'アドバートパケットを送信します';

  @override
  String get repeater_cliHelpReboot =>
      'デバイスを再起動します。(注：通常は「タイムアウト」が表示されますが、これは正常です)';

  @override
  String get repeater_cliHelpClock => '各デバイスの時計で現在の時刻を表示します。';

  @override
  String get repeater_cliHelpPassword => 'デバイス用の新しい管理者パスワードを設定します。';

  @override
  String get repeater_cliHelpVersion => 'デバイスのバージョンとファームウェアのビルド日を表示します。';

  @override
  String get repeater_cliHelpClearStats => 'さまざまな統計カウンターをゼロにリセットする。';

  @override
  String get repeater_cliHelpSetAf => '空き時間係数を設定します。';

  @override
  String get repeater_cliHelpSetTx => 'LoRaの送信電力をdBmで設定します。（設定変更後、再起動が必要です）';

  @override
  String get repeater_cliHelpSetRepeat => 'このノードに対するリピータの役割を有効化または無効化します。';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '（ルームサーバー設定）「オン」に設定した場合、空白のパスワードでのログインは可能ですが、ルームへの投稿はできません。（閲覧のみ）';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'インバウンドフラッドパケットの最大ホップ数を設定します（最大値を超えた場合、パケットは転送されません）。';

  @override
  String get repeater_cliHelpSetIntThresh =>
      '干渉閾値を設定します（dB単位）。デフォルト値は14です。0に設定すると、チャンネル間の干渉を検出する機能を無効にします。';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'オートゲインコントローラーのリセット間隔を設定します。 0 に設定すると無効化されます。';

  @override
  String get repeater_cliHelpSetMultiAcks => '「ダブルACK」機能の有効化または無効化を可能にします。';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'ローカル（ホップなし）のアドバートパケットを送信する間隔を分単位で設定します。 0 に設定すると、機能を無効にします。';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'フラッドアドバートの送信間隔を時間単位で設定します。0に設定すると、送信を停止します。';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'ゲストのパスワードを設定/更新します。（繰り返し利用の場合、ゲストのログインは「統計情報を取得」のリクエストを送信できます）';

  @override
  String get repeater_cliHelpSetName => 'アドバートの名前を設定します。';

  @override
  String get repeater_cliHelpSetLat => 'アドバート表示の地図の緯度を設定します。（度分秒表記）';

  @override
  String get repeater_cliHelpSetLon => 'アドバート表示の地図の経度を設定します。（度数、分）';

  @override
  String get repeater_cliHelpSetRadio =>
      '完全に新しいラジオパラメータを設定し、設定として保存します。適用するには、「再起動」コマンドが必要です。';

  @override
  String get repeater_cliHelpSetRxDelay =>
      '（実験用）遅延時間を設定するためのベース（1以上の値に設定する必要）受信パケットに対して、信号強度/スコアに基づいてわずかな遅延を適用します。 0に設定すると無効化されます。';

  @override
  String get repeater_cliHelpSetTxDelay =>
      '時間経過に応じた「フラッドモード」パケットの送信遅延を設定します。この遅延は、ランダムなスロットシステムと組み合わせて使用され、パケットの衝突を減らすことを目的としています。';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'txdelayと同様ですが、ダイレクトモードのパケット転送にランダムな遅延を適用する場合に使用します。';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'ブリッジを有効化/無効化';

  @override
  String get repeater_cliHelpSetBridgeDelay => 'パケットを再送信する前に、遅延を設定する。';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      '橋が受信したパケットを再送信するか、送信したパケットを再送信するかどうかを選択してください。';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'RS232 橋渡しに使用するシリアルリンクのボーレートを設定する。';

  @override
  String get repeater_cliHelpSetBridgeSecret => 'ESPNow 橋の秘密設定';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      '特定のボードでのみサポートされている、報告されるバッテリー電圧を調整するためのカスタムファクタを設定できます。';

  @override
  String get repeater_cliHelpTempRadio =>
      '指定された時間（分単位）に対して、一時的にラジオパラメータを設定し、その後元のラジオパラメータに戻します。（設定を保存しません）。';

  @override
  String get repeater_cliHelpSetPerm =>
      'ACL を変更します。「permissions」が 0 の場合、対応するエントリ（pubkey のプレフィックスで識別）を削除します。pubkey-hex が有効な長さで、かつ ACL に現在存在しない場合に、新しいエントリを追加します。pubkey のプレフィックスと一致するエントリを更新します。権限ビットはファームウェアの役割によって異なり、下位 2 ビットは以下のとおりです：0 (ゲスト)、1 (読み取り専用)、2 (読み書き)、3 (管理者)';

  @override
  String get repeater_cliHelpGetBridgeType => 'ブリッジ機能なし、RS232、ESPNow';

  @override
  String get repeater_cliHelpLogStart => 'パケットのログ記録を開始し、ファイルシステムに保存する。';

  @override
  String get repeater_cliHelpLogStop => 'ファイルシステムへのパケットログの記録を停止する。';

  @override
  String get repeater_cliHelpLogErase => 'ファイルシステムからパケットログを削除する。';

  @override
  String get repeater_cliHelpNeighbors =>
      'ゼロホップアドバートを通じて受信した他のリピータノードの一覧を表示します。各行は、IDプレフィックス（16進数）、タイムスタンプ、SNR（シグナル強度）の情報を4つ含みます。';

  @override
  String get repeater_cliHelpNeighborRemove =>
      '隣接リストから、最初に一致するエントリ（pubkeyプレフィックス（16進数）で特定）を削除します。';

  @override
  String get repeater_cliHelpRegion =>
      '（特定のシリーズのみ）定義されたすべての地域と、現在のフラッド許可状況を一覧表示します。';

  @override
  String get repeater_cliHelpRegionLoad =>
      '注：これは特殊な複数コマンドの呼び出しです。その後の各コマンドは、地域名であり（スペースを使用して親階層を示し、少なくとも1つのスペースが必要です）、空行/コマンドで終了します。';

  @override
  String get repeater_cliHelpRegionGet =>
      '指定された名前のプレフィックスを持つ地域を検索します（または、グローバルな範囲の場合は「*」）。結果として、「region-name (parent-name) \'F\'」と返答します。';

  @override
  String get repeater_cliHelpRegionPut => '指定された名前で、領域の定義を追加または更新します。';

  @override
  String get repeater_cliHelpRegionRemove =>
      '指定された名前を持つ領域の定義を削除します。(正確に一致している必要があり、子領域は存在してはなりません)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      '指定された領域に対して、「フラッド」アクセス許可を設定します。 (グローバル/従来のスコープには「*」を使用)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      '指定された領域における「FLOOD」権限を削除します。（注：現時点では、グローバル/従来の範囲での使用は推奨されません！）';

  @override
  String get repeater_cliHelpRegionHome =>
      '現在の「ホーム」地域に返信します。（まだ適用されていない、将来利用を予定）';

  @override
  String get repeater_cliHelpRegionHomeSet => '「ホーム」地域を設定します。';

  @override
  String get repeater_cliHelpRegionSave => '領域リスト/マップをストレージに保存する。';

  @override
  String get repeater_cliHelpGps =>
      'GPSの状態を表示します。GPSがオフの場合、「オフ」と表示します。オンの場合、「オン」、「ステータス」、「位置情報」、「衛星数」と表示します。';

  @override
  String get repeater_cliHelpGpsOnOff => 'GPS の電源状態を切り替えます。';

  @override
  String get repeater_cliHelpGpsSync => 'ノードの時刻をGPSクロックと同期する。';

  @override
  String get repeater_cliHelpGpsSetLoc => 'ノードの位置をGPS座標に設定し、設定を保存する。';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'ノードのアドバート設定における場所情報の指定:\n- none: アドバートに場所情報を含まない\n- share: GPS位置情報を共有 (SensorManagerから取得)\n- prefs: プリファレンスに保存された場所情報をアドバートする';

  @override
  String get repeater_cliHelpGpsAdvertSet => '場所に関するアドバート設定を行います。';

  @override
  String get repeater_commandsListTitle => 'コマンド一覧';

  @override
  String get repeater_commandsListNote =>
      '注：さまざまな「set ...」コマンドには、「get ...」コマンドも存在します。';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => '無効な周波数 (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9～30 dBm';

  @override
  String get repeater_recvErrors => '受信エラー';

  @override
  String get room_postsStored => '投稿';

  @override
  String get room_postsPushed => 'プッシュされた投稿';

  @override
  String get repeater_cliRegionLoadActive =>
      '地域読み込みモード：1行に1つの地域名を送信し、親の下にスペースでインデントします（フラッドを許可する場合は名前の後にFを追加）。各行に返信はありません。空行を送信して終了し、その後「region save」を送信すると結果が保存されます。';

  @override
  String get repeater_cliRegionLoadHint => '地域行、または空欄で終了';

  @override
  String get repeater_cliRegionLoadEnd => '（地域読み込み終了）';

  @override
  String get repeater_cliHelpRegionDef =>
      '1つのコマンドで地域のチェーンを定義します。各名前は直前の名前の下に追加されます。「name,parent」を指定すると、その名前を追加した後、指定した親の下に続けます。地域リストを返信します。';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      '地域スコープを持たないフラッドパケットを転送する際の最大ホップ数を設定します(0-64)。';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'フラッドアドバートを転送する際の最大ホップ数を設定します(0-64)。';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      '地域スコープのないフラッドパケットの最大ホップ数を表示します。';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert => 'フラッドアドバートの最大ホップ数を表示します。';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'LoRaフロントエンドモジュールのRXゲイン（LNA）の有効/無効を切り替えます。対応していない基板は「Error: unsupported」と返信します。';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'LoRaフロントエンドモジュールのTXゲイン（PA）の有効/無効を切り替えます。対応していない基板は「Error: unsupported」と返信します。';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'LoRaフロントエンドモジュールのRXゲインが有効になっているかどうかを表示します。';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'LoRaフロントエンドモジュールのTXゲインが有効になっているかどうかを表示します。';

  @override
  String get repeater_bridgeNote =>
      'RS232またはESP-NOWのブリッジ機能を備えたファームウェアでのみ利用可能です。';

  @override
  String get repeater_general => '一般的な';

  @override
  String get repeater_settingsCategory => '設定';

  @override
  String get repeater_bridge => '橋';

  @override
  String get repeater_logging => 'ログ記録';

  @override
  String get repeater_neighborsRepeaterOnly => '近隣住民（リピータのみ）';

  @override
  String get repeater_regionManagementRepeaterOnly => '地域管理（ブロードキャスト用のみ）';

  @override
  String get repeater_regionNote => '地域レベルでの管理のため、地域定義と権限の管理を行うための機能が導入されました。';

  @override
  String get repeater_gpsManagement => 'GPS管理';

  @override
  String get repeater_gpsNote => 'GPSコマンドは、位置情報に関連するタスクを管理するために導入されました。';

  @override
  String get repeater_getCategory => '価値を取得する';

  @override
  String get repeater_powerMgmt => '電力管理';

  @override
  String get repeater_sensors => 'センサー';

  @override
  String get repeater_cliHelpPowerOff => 'デバイスをシャットダウンします。（応答は期待されていません）';

  @override
  String get repeater_cliHelpClkReboot => '時計を既知の基準時点にリセットし、デバイスを再起動します。';

  @override
  String get repeater_cliHelpAdvertZeroHop => '近隣のデバイスのみに、ゼロホップのアドバートを送信します。';

  @override
  String get repeater_cliHelpStartOta =>
      'サポートされているボードに対して、無線でファームウェアのアップデートを開始します。';

  @override
  String get repeater_cliHelpTime =>
      'デバイスのクロックを、指定されたUnixエポックの秒数に設定します。クロックは逆方向に進むことはできません。';

  @override
  String get repeater_cliHelpBoard => '製造元の名前/ハードウェア識別子を表示します。';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      '近隣のノードに対して、ノードの探索リクエストを送信します。（リピータ機能のみ）';

  @override
  String get repeater_cliHelpPowersaving => '省電力モードがオンになっているかどうかを表示します。';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      '省電力モード（対応している場合）を有効または無効にします。';

  @override
  String get repeater_cliHelpErase =>
      '（シリアルモードのみ）デバイスのファイルシステムをフォーマットします。すべての設定と連絡先を消去します。';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      '送信可能な最大デューティサイクルをパーセントで設定します（1〜100）。内部で、空き時間の要素を調整します。';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '（シリアル番号のみ）デバイスのプライベートキーを置き換えます。適用には再起動が必要です。新しいパブリックキーを生成します。';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '（SX126xのみ）高電流での使用時に、感度を向上させるために、増幅されたRXのゲインを切り替えることができます。';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'アドバートに記載されている所有者連絡先情報を設定します。改行には\'|\'を使用してください。';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'パスハッシュモードを設定します。 0 = 従来のモード、1 = 標準モード、2 = 厳格モード。ルーティングパスのマッチング方法に影響します。';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'ルーティングループ検出の感度を設定します：オフ、最小、中程度、または厳格。';

  @override
  String get repeater_cliHelpSetFreq =>
      '（シリアル設定のみ）特定の周波数のみを素早く設定できます。再起動が必要です。「ラジオ設定」を使用すると、ラジオのすべてのパラメータを設定できます。';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '（ESPNowブリッジのみ）ブリッジで使用するWi-Fiチャンネル（1～14）を設定します。';

  @override
  String get repeater_cliHelpGetName => '設定されたノードの名前を表示します。';

  @override
  String get repeater_cliHelpGetRole => 'ファームウェアの役割（リピータ、ルームサーバーなど）を表示します。';

  @override
  String get repeater_cliHelpGetPublicKey => 'デバイスの公開鍵を表示します。';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '（シリアル番号のみ）デバイスのプライベートキーを表示します。機密情報として扱ってください。';

  @override
  String get repeater_cliHelpGetRepeat => 'パケット転送（リピータ機能）が有効になっているかどうかを表示します。';

  @override
  String get repeater_cliHelpGetTx => '現在のTX（送信）電力のdBm値を表示します。';

  @override
  String get repeater_cliHelpGetFreq => '設定された無線周波数をMHzで表示します。';

  @override
  String get repeater_cliHelpGetRadio =>
      '以下のすべての無線パラメータを表示: 周波数、帯域幅、スプレッドファクター、符号化レート。';

  @override
  String get repeater_cliHelpGetRadioRxGain => '(SX126xのみ) RX の増幅ゲインの状態を表示します。';

  @override
  String get repeater_cliHelpGetAf => '現在の空き時間係数を表示します。';

  @override
  String get repeater_cliHelpGetDutyCycle => '現在の許可されたデューティサイクルをパーセントで表示します。';

  @override
  String get repeater_cliHelpGetIntThresh => 'チャンネル干渉の閾値をdBで表示します。';

  @override
  String get repeater_cliHelpGetAgcResetInterval => 'AGCのリセット間隔を秒単位で表示します。';

  @override
  String get repeater_cliHelpGetMultiAcks => 'ダブルACKモードが有効 (1) か無効 (0) かを示す。';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'ゲストによる読み取り専用アクセスが許可されているかどうかを示す。';

  @override
  String get repeater_cliHelpGetAdvertInterval => 'ローカルアドバートの時間を分単位で表示します。';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'フラッドに関するアドバートの放送時間を時間単位で表示します。';

  @override
  String get repeater_cliHelpGetGuestPassword => '設定されたゲストパスワードを表示します。';

  @override
  String get repeater_cliHelpGetLat => '設定された緯度を表示します。';

  @override
  String get repeater_cliHelpGetLon => '設定された経度を表示します。';

  @override
  String get repeater_cliHelpGetRxDelay => 'rxdelay の基本値を表示します。';

  @override
  String get repeater_cliHelpGetTxDelay => 'フラッドモードにおける送信遅延の要因を示します。';

  @override
  String get repeater_cliHelpGetDirectTxDelay => 'ダイレクトモードの遅延要素を示します。';

  @override
  String get repeater_cliHelpGetFloodMax => 'フラッドパケットの最大ホップ数を表示します。';

  @override
  String get repeater_cliHelpGetOwnerInfo => '所有者の連絡先情報を表示します。';

  @override
  String get repeater_cliHelpGetPathHashMode => 'パスハッシュモード（0/1/2）を表示します。';

  @override
  String get repeater_cliHelpGetLoopDetect => 'ループ検出の感度を示す。';

  @override
  String get repeater_cliHelpGetAcl => '（シリアルのみ）リピータ上のアクセス制御設定を一覧表示します。';

  @override
  String get repeater_cliHelpGetBridgeEnabled => '橋が有効になっているかどうかを表示します。';

  @override
  String get repeater_cliHelpGetBridgeDelay => '橋の遅延時間をミリ秒（ms）で表示します。';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'RX または TX パケットを橋渡ししているかどうかを示す。';

  @override
  String get repeater_cliHelpGetBridgeBaud => '（RS232 橋渡し機能のみ）橋渡しのボーレートを表示します。';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '（ESPNowブリッジのみ）ブリッジで使用しているWi-Fiチャンネルを表示します。';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '（ESPNowブリッジのみ）ブリッジで共有されている秘密鍵を表示します。';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '（NRF52のみ）ブートローダーのバージョンを表示します。';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'ADC（アナログ-デジタル変換）のマルチプライヤー（バッテリー電圧のスケーリング）を表示します。';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      '取締役会が電力管理機能をサポートしているかどうかを報告します。';

  @override
  String get repeater_cliHelpGetPwrMgtSource => '現在の電源（外部電源またはバッテリー）を表示します。';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      '最新のリセットおよびシャットダウンの理由を表示します。';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv => '起動時のバッテリー電圧をmVで表示します。';

  @override
  String get repeater_cliHelpSensorGet => 'キーを使用して、カスタムセンサーの設定を読み取る。';

  @override
  String get repeater_cliHelpSensorSet => 'カスタムセンサーの設定を作成する。';

  @override
  String get repeater_cliHelpSensorList =>
      'カスタムセンサーの設定をすべてリスト表示し、オプションで指定できる開始インデックスからページ分割して表示します。';

  @override
  String get repeater_cliHelpRegionDefault => '現在のデフォルトの地域範囲を表示します。';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'デフォルトの地域範囲を設定します。「<null>」を使用すると、設定をリセットできます。';

  @override
  String get repeater_cliHelpRegionListAllowed => 'フラッド時の通行が許可されている地域の一覧';

  @override
  String get repeater_cliHelpRegionListDenied => 'フラッドによる交通を遮断している地域の一覧';

  @override
  String get repeater_cliHelpStatsPackets => '（シリアルのみ）パケットレベルの統計情報を表示します。';

  @override
  String get repeater_cliHelpStatsRadio => '（シリーズのみ）ラジオの統計情報を表示します。';

  @override
  String get repeater_cliHelpStatsCore => '（シリアルのみ）主要なファームウェアの統計情報を表示します。';

  @override
  String get telemetry_receivedData => '受信したテレメトリーデータ';

  @override
  String get telemetry_requestTimeout => 'テレメトリの要求タイムアウトしました。';

  @override
  String get telemetry_noData => 'テレメトリデータは利用できません。';

  @override
  String get telemetryProfile_title => 'テレメトリーのラベル';

  @override
  String telemetryProfile_activeLabel(String name) {
    return 'ラベル: $name';
  }

  @override
  String telemetryProfile_firmware(String version) {
    return 'ファームウェア: $version';
  }

  @override
  String get telemetryProfile_firmwareUnknown =>
      'ファームウェアはまだ読み取られていません。管理者ログイン後に読み取ります。';

  @override
  String get telemetryProfile_automatic => '自動';

  @override
  String telemetryProfile_automaticMatched(String name) {
    return 'このファームウェアに一致: $name';
  }

  @override
  String get telemetryProfile_automaticNoMatch => 'このファームウェアに一致するプロファイルはありません';

  @override
  String get telemetryProfile_none => 'なし';

  @override
  String get telemetryProfile_noneSubtitle => '通常のチャンネルラベル';

  @override
  String get telemetryProfile_empty =>
      'ラベルのプロファイルはまだありません。ファイルを開くか JSON を貼り付けてください';

  @override
  String get telemetryProfile_importFile => 'ファイルを開く';

  @override
  String telemetryProfile_importFailed(String error) {
    return '読み込めませんでした: $error';
  }

  @override
  String get telemetryProfile_exportFile => 'ファイルを保存';

  @override
  String telemetryProfile_saved(String file) {
    return '$file を保存しました';
  }

  @override
  String telemetryProfile_saveFailed(String error) {
    return '保存できませんでした: $error';
  }

  @override
  String get telemetryProfile_import => 'JSON を貼り付け';

  @override
  String get telemetryProfile_importHint =>
      'テレメトリーのラベルプロファイル (JSON) を貼り付けてください';

  @override
  String telemetryProfile_imported(String name) {
    return '$name を読み込みました';
  }

  @override
  String get telemetryProfile_export => 'JSON をコピー';

  @override
  String telemetryProfile_exported(String name) {
    return '$name を JSON としてコピーしました';
  }

  @override
  String get telemetryProfile_importedTag => '読み込み済み';

  @override
  String get telemetryProfile_remove => '読み込んだプロファイルを削除';

  @override
  String telemetry_powerReportedDiffers(String power, String reported) {
    return '$power（センサーの送信値 $reported W）';
  }

  @override
  String telemetry_channelTitle(int channel) {
    return 'チャンネル $channel';
  }

  @override
  String get telemetry_batteryLabel => 'バッテリー';

  @override
  String get telemetry_voltageLabel => '電圧';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU の温度';

  @override
  String get telemetry_temperatureLabel => '温度';

  @override
  String get telemetry_currentLabel => '現在';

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
    return '$celsius℃ / $fahrenheit°F';
  }

  @override
  String get telemetry_digitalInputLabel => 'デジタル入力';

  @override
  String get telemetry_digitalOutputLabel => 'デジタル出力';

  @override
  String get telemetry_analogInputLabel => 'アナログ入力';

  @override
  String get telemetry_analogOutputLabel => 'アナログ出力';

  @override
  String get telemetry_genericLabel => '汎用センサー';

  @override
  String get telemetry_luminosityLabel => '照度';

  @override
  String get telemetry_presenceLabel => '在室';

  @override
  String get telemetry_humidityLabel => '湿度';

  @override
  String get telemetry_accelerometerLabel => '加速度計';

  @override
  String get telemetry_pressureLabel => '気圧';

  @override
  String get telemetry_altitudeLabel => '高度';

  @override
  String get telemetry_frequencyLabel => '周波数';

  @override
  String get telemetry_percentageLabel => 'パーセント';

  @override
  String get telemetry_concentrationLabel => '濃度';

  @override
  String get telemetry_powerLabel => '電力';

  @override
  String get telemetry_distanceLabel => '距離';

  @override
  String get telemetry_energyLabel => 'エネルギー';

  @override
  String get telemetry_directionLabel => '方向';

  @override
  String get telemetry_timeLabel => '時刻';

  @override
  String get telemetry_gyrometerLabel => 'ジャイロメーター';

  @override
  String get telemetry_colourLabel => '色';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'スイッチ';

  @override
  String get telemetry_polylineLabel => 'ポリライン';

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
  String get telemetry_error => 'データを取得できません';

  @override
  String get neighbors_receivedData => '近隣住民のデータを受信';

  @override
  String get neighbors_requestTimedOut => '近隣住民からの要望：時間制限を設けてください。';

  @override
  String neighbors_errorLoading(String error) {
    return '近隣情報の読み込みに失敗: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => '近隣のリピータ';

  @override
  String get neighbors_noData => '近隣のデータは利用できません。';

  @override
  String neighbors_unknownContact(String pubkey) {
    return '不明な $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return '聞いたのは、$time くらい前です';
  }

  @override
  String get neighbors_tabList => 'リスト';

  @override
  String get neighbors_tabMap => '地図';

  @override
  String get neighbors_discoverTooltip => '探索リクエストを送信';

  @override
  String get neighbors_discoverySent => 'リピータに探索リクエストを送信しました。';

  @override
  String neighbors_discoveryFailed(String error) {
    return '探索に失敗しました: $error';
  }

  @override
  String get neighbors_eraseTooltip => 'すべての近隣を消去';

  @override
  String get neighbors_eraseConfirm =>
      'リピータからすべての近隣を削除します。アドバートを受信すると再び表示されます。';

  @override
  String get neighbors_erased => 'すべての近隣を消去しました。';

  @override
  String neighbors_eraseFailed(String error) {
    return '近隣の消去に失敗しました: $error';
  }

  @override
  String neighbors_fetchedOfTotal(int fetched, int total) {
    return '$total 件中 $fetched 件を取得';
  }

  @override
  String get neighbors_retryRemaining => '残りを再試行';

  @override
  String get neighbors_mapNoNeighborLocations => '地図に表示できる位置情報を持つ近隣がありません。';

  @override
  String neighbors_mapHiddenWithoutLocation(int count) {
    return '位置情報のない近隣 $count 件を非表示にしています。';
  }

  @override
  String get channelPath_title => 'パケットパス';

  @override
  String get channelPath_viewMap => '地図を表示する';

  @override
  String get channelPath_otherObservedPaths => '観察されたその他の経路';

  @override
  String get channelPath_repeaterHops => 'リピータホップ';

  @override
  String get channelPath_noHopDetails => 'このパッケージに関する詳細な情報は提供されていません。';

  @override
  String get channelPath_tooLongForRoute => 'このメッセージは長すぎたため、無線機は経路を報告できませんでした。';

  @override
  String get channelPath_loadingOnlineMap => 'オンラインマップからリピータの位置を読み込み中...';

  @override
  String get channelPath_messageDetails => 'メッセージの詳細';

  @override
  String get channelPath_senderLabel => '送信者';

  @override
  String get channelPath_timeLabel => '時間';

  @override
  String get channelPath_repeatsLabel => 'リピータ';

  @override
  String channelPath_pathLabel(int index) {
    return '$index 番目の経路';
  }

  @override
  String get channelPath_observedLabel => '観察';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return '観察された経路 $index • $hops';
  }

  @override
  String get channelPath_noLocationData => '場所に関するデータはありません';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => '不明';

  @override
  String get channelPath_floodPath => 'フラッド';

  @override
  String get channelPath_directPath => '直接';

  @override
  String channelPath_observedZeroOf(int total) {
    return '$total個のホップ';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed/$total ホップ';
  }

  @override
  String get channelPath_mapTitle => '経路図';

  @override
  String get channelPath_noRepeaterLocations => 'この経路にリピータの位置情報はありません。';

  @override
  String channelPath_primaryPath(int index) {
    return '$index番目の経路（主要経路）';
  }

  @override
  String get channelPath_pathLabelTitle => '道';

  @override
  String get channelPath_observedPathHeader => '観察された経路';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable => 'このパッケージに関する詳細な配送情報は利用できません。';

  @override
  String get channelPath_unknownRepeater => '不明な増幅機';

  @override
  String get community_title => 'コミュニティ';

  @override
  String get community_create => 'コミュニティを作成';

  @override
  String get community_createDesc => '新しいコミュニティを作成して QR コードで共有します。';

  @override
  String get community_join => '参加';

  @override
  String get community_joinTitle => 'コミュニティに参加';

  @override
  String community_joinConfirmation(String name) {
    return '$name のコミュニティに参加しますか？';
  }

  @override
  String get community_scanQr => 'コミュニティの QR コードをスキャン';

  @override
  String get community_scanInstructions => 'カメラをコミュニティの QR コードに向けてください';

  @override
  String get community_showQr => 'QR コードを表示';

  @override
  String get community_publicChannel => '公開チャンネル';

  @override
  String get community_hashtagChannel => 'コミュニティ用ハッシュタグ';

  @override
  String get community_name => 'コミュニティ名';

  @override
  String get community_enterName => 'コミュニティ名を入力してください';

  @override
  String community_created(String name) {
    return 'コミュニティ「$name」を作成しました';
  }

  @override
  String community_joined(String name) {
    return '$name のコミュニティに参加しました';
  }

  @override
  String get community_qrTitle => 'コミュニティ共有';

  @override
  String community_qrInstructions(String name) {
    return 'この QR コードをスキャンして $name に参加してください。';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'コミュニティのハッシュタグチャンネルには、コミュニティのメンバーだけが参加できます。';

  @override
  String get community_invalidQrCode => '無効なコミュニティQRコード';

  @override
  String get community_alreadyMember => 'すでにメンバーです';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'あなたはすでに $name のメンバーです。';
  }

  @override
  String get community_addPublicChannel => '公開チャンネルを追加';

  @override
  String get community_addPublicChannelHint => 'このコミュニティの公開チャンネルを自動で追加します';

  @override
  String get community_noCommunities => 'まだコミュニティはありません';

  @override
  String get community_scanOrCreate => 'QR コードをスキャンするか、コミュニティを作成して始めてください。';

  @override
  String get community_manageCommunities => 'コミュニティを管理';

  @override
  String get community_delete => 'コミュニティを離脱';

  @override
  String community_deleteConfirm(String name) {
    return '$name から離脱しますか？';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'これにより、$count のチャンネルとそのメッセージも削除されます。';
  }

  @override
  String community_deleted(String name) {
    return 'コミュニティ「$name」から離脱しました';
  }

  @override
  String get community_regenerateSecret => '秘密鍵を再生成';

  @override
  String community_regenerateSecretConfirm(String name) {
    return '$name の秘密鍵を再生成しますか？ 継続して通信するには、すべてのメンバーが新しい QR コードをスキャンする必要があります。';
  }

  @override
  String get community_regenerate => '再生成';

  @override
  String community_secretRegenerated(String name) {
    return '$name の秘密鍵を再生成しました';
  }

  @override
  String get community_updateSecret => '秘密鍵を更新';

  @override
  String community_secretUpdated(String name) {
    return '$name の秘密設定を更新しました';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return '新しい QR コードをスキャンして $name の秘密設定を更新してください。';
  }

  @override
  String get community_addHashtagChannel => 'ハッシュタグチャンネルを追加';

  @override
  String get community_addHashtagChannelDesc => 'このコミュニティ用のハッシュタグチャンネルを追加します';

  @override
  String get community_selectCommunity => 'コミュニティを選択';

  @override
  String get community_regularHashtag => '通常のハッシュタグ';

  @override
  String get community_regularHashtagDesc => '公開ハッシュタグ（誰でも参加可能）';

  @override
  String get community_communityHashtag => 'コミュニティ用ハッシュタグ';

  @override
  String get community_communityHashtagDesc => 'コミュニティメンバーのみ利用できます';

  @override
  String community_forCommunity(String name) {
    return '$name 向け';
  }

  @override
  String get listFilter_tooltip => 'フィルタリングと並べ替え';

  @override
  String get listFilter_sortBy => '並び替え';

  @override
  String get listFilter_latestMessages => '最新のメッセージ';

  @override
  String get listFilter_heardRecently => '最近、聞いた';

  @override
  String get listFilter_az => 'AからZ';

  @override
  String get listFilter_filters => 'フィルター';

  @override
  String get listFilter_all => 'すべて';

  @override
  String get listFilter_favorites => 'お気に入り';

  @override
  String get listFilter_addToFavorites => 'お気に入りに追加';

  @override
  String get listFilter_removeFromFavorites => 'お気に入りから削除';

  @override
  String get listFilter_users => '利用者';

  @override
  String get listFilter_repeaters => 'リピータ';

  @override
  String get listFilter_roomServers => 'ルーム用サーバー';

  @override
  String get listFilter_unreadOnly => '未読のみ';

  @override
  String get listFilter_newGroup => '新しいグループ';

  @override
  String get pathTrace_you => 'あなた';

  @override
  String get pathTrace_failed => 'パスの追跡に失敗しました。';

  @override
  String get pathTrace_notAvailable => 'パスの追跡機能は利用できません。';

  @override
  String get pathTrace_refreshTooltip => 'パスの追跡をリフレッシュする。';

  @override
  String get pathTrace_someHopsNoLocation => 'ホップの1つまたは複数について、場所が特定されていません。';

  @override
  String get pathTrace_clearTooltip => '明確な道筋。';

  @override
  String get losSelectStartEnd => 'LOS の開始ノードと終了ノードを選択してください。';

  @override
  String losRunFailed(String error) {
    return '視界確認に失敗: $error';
  }

  @override
  String get losClearAllPoints => 'すべての項目をクリア';

  @override
  String get losRunToViewElevationProfile => 'LOS（レーザー測距）を使用して、標高プロファイルを表示する';

  @override
  String get losMenuTitle => 'LOS メニュー';

  @override
  String get losMenuSubtitle => '特定の場所をタップするか、地図を長押ししてカスタムポイントを作成する。';

  @override
  String get losShowDisplayNodes => '表示ノードを表示する';

  @override
  String get losCustomPoints => 'カスタマイズ可能なポイント';

  @override
  String losCustomPointLabel(int index) {
    return 'カスタマイズ $index';
  }

  @override
  String get losPointA => 'ポイントA';

  @override
  String get losPointB => 'ポイントB';

  @override
  String losAntennaA(String value, String unit) {
    return 'アンテナ A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'アンテナ B: $value $unit';
  }

  @override
  String get losRun => 'LOS（レーティングシステム）を使用する';

  @override
  String get losNoElevationData => '標高データは含まれていません';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit、LOS クリア、最小クリアランス $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit、$obstruction $heightUnit で遮断';
  }

  @override
  String get losStatusChecking => 'LOS：確認中…';

  @override
  String get losStatusNoData => 'LOS: データの欠如';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total クリア、$blocked 遮断、$unknown 不明';
  }

  @override
  String get losErrorElevationUnavailable =>
      'あるサンプルまたは複数のサンプルについて、標高データが利用できません。';

  @override
  String get losErrorInvalidInput => 'LOS（レーダー）計算に必要な、無効な点/標高データ。';

  @override
  String get losRenameCustomPoint => 'カスタムポイントの名前を変更する';

  @override
  String get losPointName => '項目名';

  @override
  String get losShowPanelTooltip => 'LOSパネルを表示する';

  @override
  String get losHidePanelTooltip => 'LOSパネルを隠す';

  @override
  String get losElevationAttribution => '標高データ：Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'ラジオ・ホライゾン';

  @override
  String get losLegendLosBeam => 'LOS ビーミング';

  @override
  String get losLegendTerrain => '地形';

  @override
  String get losBlockedSpotsTitle => '利用できない場所';

  @override
  String get losBlockedSpotsHint => '地図上で、特定された場所を強調するために、該当する場所をタップしてください。';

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
  String get losSelectedObstructionTitle => '選択された障害';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return '$obstruction によって $heightUnit の高さで、A地点から $distanceFromA、B地点から $distanceFromB ($distanceUnit) の距離で塞がれています。';
  }

  @override
  String get losFrequencyLabel => '周波数';

  @override
  String get losFrequencyInfoTooltip => '計算の詳細を見る';

  @override
  String get losFrequencyDialogTitle => 'ラジオによる水平線計算';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'k=$baselineK ( $baselineFreq MHz) から開始し、現在の $frequencyMHz MHz の帯域に対して k の値を調整します。これにより、曲面状の無線通信範囲の限界が定義されます。';
  }

  @override
  String get contacts_pathTrace => '経路追跡';

  @override
  String get contacts_ping => 'パング';

  @override
  String get contacts_repeaterPathTrace => 'リピータまでの経路を追跡する';

  @override
  String get contacts_repeaterPing => 'リピータにPING';

  @override
  String get contacts_roomPathTrace => '部屋のサーバーへの経路を追跡する';

  @override
  String get contacts_roomPing => 'ピンルーム用サーバー';

  @override
  String get contacts_chatTraceRoute => '経路の追跡ルート';

  @override
  String contacts_pathTraceTo(String name) {
    return '$name への経路を追跡する';
  }

  @override
  String get contacts_clipboardEmpty => 'クリップボードは空です。';

  @override
  String get contacts_clipboardReadFailed =>
      'クリップボードを読み取れませんでした。ブラウザでクリップボードへのアクセスを許可して、もう一度お試しください。';

  @override
  String get contacts_invalidAdvertFormat => '無効な連絡先情報';

  @override
  String get contacts_contactImported => '連絡先が登録されました。';

  @override
  String get contacts_contactImportFailed => '連絡先のインポートに失敗しました。';

  @override
  String get discoveredContacts_export => '発見済みの連絡先をエクスポート';

  @override
  String get discoveredContacts_import => '発見済みの連絡先をインポート';

  @override
  String discoveredContacts_exported(String path) {
    return '発見済みの連絡先を $path にエクスポートしました。';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return '発見済みの連絡先のエクスポートに失敗しました: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count 件の発見済み連絡先をインポートしました。';
  }

  @override
  String get discoveredContacts_importNoContacts => 'インポートファイルに連絡先が見つかりませんでした。';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'インポート: $imported 件、スキップ（既知）: $skipped 件、読み取れないエントリ: $invalid 件。';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'このファイルは発見済み連絡先のエクスポートではありません。';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'インポートファイルが大きすぎます（最大 $maxMb MB）。';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return '発見済みの連絡先のインポートに失敗しました: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'ゼロホップアドバート';

  @override
  String get contacts_floodAdvert => 'フラッドアドバート';

  @override
  String get contacts_copyAdvertToClipboard => 'アドバートをクリップボードにコピー';

  @override
  String get contacts_addContactFromClipboard => 'クリップボードから連絡先を追加する';

  @override
  String get contacts_scanQrCode => 'QRコードをスキャン';

  @override
  String get contacts_scanQrInstructions => 'カメラを MeshCore の連絡先 QR コードに向けてください';

  @override
  String get contacts_qrFromGallery => 'ギャラリーからQRをスキャン';

  @override
  String get contacts_noQrCodeFound => '選択した画像にQRコードが見つかりませんでした。';

  @override
  String get contacts_qrGalleryFailed => 'ギャラリーを開けませんでした。';

  @override
  String get contacts_ShareContact => '連絡先をクリップボードにコピー';

  @override
  String get contacts_ShareContactZeroHop => 'アドバートを通じて連絡先を共有する';

  @override
  String get contacts_zeroHopContactAdvertSent => 'アドバートを通じて連絡先を得た。';

  @override
  String get contacts_zeroHopContactAdvertFailed => '連絡を送信できませんでした。';

  @override
  String get contacts_contactAdvertCopied => 'アドバートがクリップボードにコピーされました。';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'アドバートのコピーがクリップボードにコピーできませんでした。';

  @override
  String get notification_activityTitle => 'メッシュコアの活動';

  @override
  String get notification_lowBatteryTitle => 'バッテリー残量低下';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceNameのバッテリー残量は$percent%です';
  }

  @override
  String notification_messagesCount(int count) {
    return '$count 件のメッセージ';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'チャンネルメッセージ',
      one: 'チャンネルメッセージ',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新しいノード',
      one: '新しいノード',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return '新たに $contactType が発見されました';
  }

  @override
  String get notification_receivedNewMessage => '新しいメッセージを受信';

  @override
  String get notification_sharedLocation => '位置情報を共有しました';

  @override
  String notification_sharedLocationNamed(String label) {
    return '位置情報を共有しました：$label';
  }

  @override
  String notification_reacted(String emoji) {
    return '$emojiでリアクションしました';
  }

  @override
  String get notification_sentGif => 'GIFを送信しました';

  @override
  String get notification_sentImage => '画像を送信しました';

  @override
  String get notification_actionReply => '返信';

  @override
  String get notification_actionMarkRead => '既読にする';

  @override
  String get notification_actionMuteChannel => 'チャンネルをミュート';

  @override
  String get notification_replyHint => 'メッセージ';

  @override
  String get notification_you => '自分';

  @override
  String get notification_replyFailedTitle => '返信を送信できませんでした';

  @override
  String get notification_replyNotConnected =>
      'ラジオに接続されていません。MeshCore Open で再接続してから、もう一度返信を送信してください。';

  @override
  String get notification_replyTooLong =>
      '返信が長すぎて通知から送信できません。MeshCore Open から送信してください。';

  @override
  String get notification_replyUnavailable => 'この会話は接続中のラジオにありません。';

  @override
  String get notification_replySendFailed =>
      '返信が送信されていない可能性があります。MeshCore Open で確認してから再試行してください。';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open が起動していません。起動してから、もう一度返信を送信してください。';

  @override
  String get export_messagesTitle => 'メッセージ';

  @override
  String get export_messagesDescription =>
      'ブックマークしたメッセージをMarkdownファイルとして保存します。';

  @override
  String get export_locationsTitle => '連絡先の位置情報';

  @override
  String get export_locationsDescription =>
      '位置情報が分かっている連絡先を、地図アプリ用のGPXファイルとして保存します。';

  @override
  String get settings_exportBookmarks => 'ブックマーク';

  @override
  String get settings_exportBookmarksSuccess => 'ブックマークをエクスポートしました。';

  @override
  String get settings_exportBookmarksNoBookmarks => 'エクスポートするブックマークがありません。';

  @override
  String get settings_gpxExportRepeaters => 'リピータとルーム';

  @override
  String get settings_gpxExportContacts => 'ユーザー / コンパニオン';

  @override
  String get settings_gpxExportAll => 'すべての連絡先';

  @override
  String get settings_gpxExportSuccess => 'GPXファイルの正常なエクスポートが完了しました。';

  @override
  String get settings_gpxExportNoContacts => 'エクスポートする連絡先は存在しません。';

  @override
  String get settings_gpxExportError => 'エクスポート時にエラーが発生しました。';

  @override
  String get settings_gpxExportRepeatersRoom => 'リピータ/ルームサーバーの位置情報';

  @override
  String get settings_gpxExportChat => '関連施設';

  @override
  String get settings_gpxExportAllContacts => 'すべての連絡先場所';

  @override
  String get settings_gpxExportShareText => 'meshcore-openからエクスポートされた地図データ';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open GPX形式の地図データのエクスポート';

  @override
  String get snrIndicator_lastSeen => '最後に確認された場所';

  @override
  String get snrIndicator_unknownRepeater => '不明なリピータ';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'このリピータはまだ連絡先にありません。ラジオがアドバートを受信すると、名前、場所、オプションが表示されます。';

  @override
  String get contactsSettings_title => '連絡先設定';

  @override
  String get contactsSettings_autoAddTitle => '連絡先の自動追加';

  @override
  String get contactsSettings_autoAddDescription =>
      '新たに受信したこれらの種類のノードをラジオの連絡先に追加します。その他は後で「連絡先が見つかった」から追加できます。';

  @override
  String get contactsSettings_otherTitle => '連絡先リストの上限';

  @override
  String get contactsSettings_autoAddUsersTitle => 'ユーザー';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'リピータ';

  @override
  String get contactsSettings_autoAddRoomServersTitle => 'ルームサーバー';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'センサー';

  @override
  String get contactsSettings_overwriteOldestTitle => '最も古い連絡先を上書き';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'ラジオの連絡先リストが満杯になったら、お気に入り以外で最も古い連絡先を置き換えます。';

  @override
  String get contactsSettings_hopLimit => 'ホップ数の上限';

  @override
  String contactsSettings_hopLimitOption(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: '$hops',
      one: '1（直接のみ）',
      zero: '制限なし',
    );
    return '$_temp0';
  }

  @override
  String get contactsSettings_hopLimitSubtitle =>
      'ラジオはこの値より少ないホップ数の連絡先のみ自動追加します。「連絡先が見つかった」にはすべて保存されます。';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle => '発見された連絡先を制限';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'アプリは「連絡先が見つかった」リストを $limit 件に制限します。上限に達すると古い連絡先から削除されます。オフにすると上限はなくなります。';
  }

  @override
  String get discoveredContacts_Title => '連絡先が見つかった';

  @override
  String get discoveredContacts_noMatching => '一致する連絡先が見つかりませんでした';

  @override
  String get discoveredContacts_searchHint => '発見された連絡先を検索する';

  @override
  String get discoveredContacts_contactAdded => '連絡先を追加';

  @override
  String get discoveredContacts_addContact => '連絡先を追加';

  @override
  String get discoveredContacts_copyContact => '連絡先をクリップボードにコピー';

  @override
  String get discoveredContacts_deleteContact => '発見された連絡先を削除';

  @override
  String get discoveredContacts_deleteContactAll => '発見されたすべての連絡先を削除';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      '本当に、見つけたすべての連絡先を削除してもよろしいですか？';

  @override
  String get discoveredContacts_scan => '近くのノードをスキャン';

  @override
  String get discoveredContacts_scanTitle => '近くのノード';

  @override
  String get discoveredContacts_scanExplanation =>
      '直接電波が届く範囲のノードに応答を求めます。リピータとセンサーが応答します。ルームサーバーやコンパニオンは通常応答しません。';

  @override
  String get discoveredContacts_scanning => 'スキャン中…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のノードが見つかりました',
      one: '1 件のノードが見つかりました',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      '応答したノードはありません。リピータは応答頻度を制限しているため、1 分ほど待ってからもう一度お試しください。';

  @override
  String get discoveredContacts_scanAgain => 'もう一度スキャン';

  @override
  String get discoveredContacts_scanFailed => 'スキャン要求を送信できませんでした。';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return '信号 $snr dB ・ 相手の受信 $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'すでに連絡先にあります';

  @override
  String get discoveredContacts_scanNameLater => '次のアドバートの後に名前が表示されます';

  @override
  String get chat_sendCooldown => '再度送信する前に、しばらくお待ちください。';

  @override
  String get appSettings_jumpToOldestUnread => '最も古い未読のメッセージへ移動';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      '未読メッセージがあるチャットを開く際、「最新のメッセージ」ではなく、最初に未読のメッセージまでスクロールしてください。';

  @override
  String get appSettings_autoFetchRepeaterSettings => 'リピータの設定を自動取得';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'リピータの設定を開いたときに、すべての設定を要求します。各設定はLoRa経由の個別のリクエストになるため、時間がかかり、通信時間(エアタイム)を消費します。オフの場合は、「すべて更新」をタップするか、各セクションを個別に更新してください。';

  @override
  String get appSettings_languageHu => 'ハンガリー語';

  @override
  String get appSettings_languageJa => '日本語';

  @override
  String get appSettings_languageKo => '韓国語';

  @override
  String get radioStats_tooltip => 'ラジオおよびメッシュに関する統計';

  @override
  String get radioStats_screenTitle => 'ラジオの統計';

  @override
  String get radioStats_sectionSignal => '信号';

  @override
  String get radioStats_sectionAirtime => '放送時間';

  @override
  String get radioStats_firmwareTooOld =>
      'ラジオの統計機能を使用するには、v1.11またはそれ以降のファームウェアが必要です。';

  @override
  String get radioStats_waiting => 'データ待ち…';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'ノイズレベル: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'ラジオの統計情報を取得中…';

  @override
  String get radioStats_settingsTile => 'ラジオの統計';

  @override
  String get translation_title => '翻訳';

  @override
  String get imageMessages_enableTitle => '画像メッセージを有効にする';

  @override
  String get imageMessages_enableSubtitle =>
      'メッシュ経由で画像を送信します。画像モデルを一度だけダウンロードする必要があります。';

  @override
  String get imageMessages_modelSectionTitle => '画像モデル';

  @override
  String get imageMessages_downloadModel => 'ダウンロード';

  @override
  String get imageMessages_cancelDownload => 'キャンセル';

  @override
  String get imageMessages_removeModel => 'モデルを削除';

  @override
  String get imageMessages_modelReady => '準備完了';

  @override
  String get imageMessages_modelNotPublished =>
      'まだ公開されていません — このビルドではダウンロードできません。';

  @override
  String get imageMessages_downloadFailed => '画像モデルがダウンロードできませんでした。';

  @override
  String get imageMessages_autoProcessTitle => '画像を自動的に処理する';

  @override
  String get imageMessages_autoProcessSubtitle =>
      '画像が届き次第すぐに復元します。毎回1秒ほど約2GBのメモリを使います。オフにすると、タップしたときに復元します。';

  @override
  String get translation_enableTitle => '翻訳機能を有効にする';

  @override
  String get translation_enableSubtitle => '受信メッセージを翻訳し、送信前に翻訳を適用できるようにする。';

  @override
  String get translation_composerTitle => '送信する前に翻訳する';

  @override
  String get translation_composerSubtitle => '作曲家翻訳アイコンのデフォルト状態を制御する。';

  @override
  String get translation_autoIncomingTitle => 'メッセージを自動翻訳';

  @override
  String get translation_autoIncomingSubtitle =>
      '通知やチャット、チャンネルのメッセージを自動的に翻訳します。';

  @override
  String get translation_translateMessage => 'メッセージを翻訳';

  @override
  String get translation_targetLanguage => '翻訳対象言語';

  @override
  String get translation_useAppLanguage => 'アプリの言語設定';

  @override
  String get translation_downloadedModelLabel => 'ダウンロードしたモデル';

  @override
  String get translation_presetModelLabel => 'あらかじめ設定されたHugging Faceモデル';

  @override
  String get translation_manualUrlLabel => 'マニュアルモデルのURL';

  @override
  String get translation_downloadModel => 'モデルのダウンロード';

  @override
  String get translation_downloading => 'ダウンロード中...';

  @override
  String get translation_working => '業務中…';

  @override
  String get translation_stop => '停止';

  @override
  String get translation_mergingChunks => 'ダウンロードしたファイルを最終ファイルに結合中...';

  @override
  String get translation_downloadedModels => 'ダウンロードされたモデル';

  @override
  String get translation_deleteModel => 'モデルを削除';

  @override
  String get translation_modelDownloaded => '翻訳モデルのダウンロードが完了しました。';

  @override
  String get translation_downloadStopped => 'ダウンロードが中断されました。';

  @override
  String translation_downloadFailed(String error) {
    return 'ダウンロードに失敗しました：$error';
  }

  @override
  String get translation_enterUrlFirst => 'まず、モデルのURLを入力してください。';

  @override
  String get scanner_linuxPairingShowPin => 'PINを表示';

  @override
  String get scanner_linuxPairingHidePin => 'PINを非表示';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth ペアリング PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return '$deviceNameのPINを入力してください（なしの場合は空欄のまま）。';
  }

  @override
  String get translation_messageTranslation => 'メッセージの翻訳';

  @override
  String get translation_translateBeforeSending => '送信する前に翻訳する';

  @override
  String get translation_composerEnabledHint => 'メッセージは送信前に翻訳されます。';

  @override
  String get translation_composerDisabledHint => '元のタイプされた言語でメッセージを送信してください。';

  @override
  String translation_translateTo(String language) {
    return '$language への翻訳';
  }

  @override
  String get translation_translationOptions => '翻訳の選択肢';

  @override
  String get translation_systemLanguage => 'システム言語';

  @override
  String get background_serviceTitle => 'MeshCore 実行中';

  @override
  String get background_serviceText => 'ラジオとの接続を維持中';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name を削除しました';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return '削除に失敗しました: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'チャンネルの更新に失敗しました: $error';
  }

  @override
  String get contact_typeChat => 'チャット';

  @override
  String get contact_typeRepeater => 'リピータ';

  @override
  String get contact_typeRoom => 'ルーム';

  @override
  String get contact_typeSensor => 'センサー';

  @override
  String get contact_typeUnknown => '不明';

  @override
  String get map_zoomIn => 'ズームイン';

  @override
  String get map_zoomOut => 'ズームアウト';

  @override
  String get map_centerMap => '地図を中央に移動';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPSによる確認';

  @override
  String get pathTrace_legendInferred => '推測される位置';

  @override
  String get pathMap_viewSingle => '単独表示';

  @override
  String get pathMap_viewCombined => '統合表示';

  @override
  String get pathMap_play => '再生';

  @override
  String get pathMap_pause => '一時停止';

  @override
  String get pathMap_replay => 'リプレイ';

  @override
  String get pathMap_stepBack => '前のホップ';

  @override
  String get pathMap_stepForward => '次のホップ';

  @override
  String get pathMap_animationOn => 'パケットアニメーションを表示';

  @override
  String get pathMap_animationOff => 'パケットアニメーションを非表示';

  @override
  String pathMap_hopOf(int current, int total) {
    return '$current/$total ホップ目';
  }

  @override
  String pathMap_observedPaths(int count) {
    return '観測された経路: $count';
  }

  @override
  String get pathMap_primary => '主要';

  @override
  String pathMap_alternate(int index) {
    return '代替 $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ホップ',
      one: '1 ホップ',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => '共有セグメント';

  @override
  String get pathMap_legendEstimated => '概算のセグメント';

  @override
  String pathMap_sharedNodeCount(int count) {
    return '$count 経路で使用されています';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count つのホップに位置情報がありません - 表示中の経路は一部です',
      one: '1 つのホップに位置情報がありません - 表示中の経路は一部です',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'すべて表示';

  @override
  String get pathMap_hidePath => '経路を非表示';

  @override
  String get pathMap_showPath => '経路を表示';

  @override
  String get pathMap_collapsePanel => 'パネルを折りたたむ';

  @override
  String get pathMap_expandPanel => 'パネルを展開';

  @override
  String get pathMap_expandHopList => 'ホップ一覧を広げる';

  @override
  String get pathMap_showMap => '地図を表示';

  @override
  String get pathMap_noLocation => '位置情報なし';

  @override
  String get pathMap_followPacket => 'パケットを追跡';

  @override
  String get pathMap_unfollowPacket => 'パケットの追跡を解除';

  @override
  String get imageSend_title => '画像を送信';

  @override
  String get imageSend_cropNote => '512 × 512にリサイズ · 縦横比は保持されません';

  @override
  String imageSend_lossyNote(int bytes) {
    return '約 $bytes バイトに圧縮されます。受信側のモデルが復元するため、細部は異なります。';
  }

  @override
  String get imageSend_viewOriginal => 'オリジナル';

  @override
  String get imageSend_viewReconstruction => '受信者の表示';

  @override
  String get imageSend_reconstructionUnavailable => 'このデバイスでは復元結果をプレビューできません。';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回中継',
      one: '1回中継',
      zero: 'リピータの受信なし',
    );
    return 'パケット$number：$_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回中継',
      one: '1回中継',
      zero: 'リピータの受信なし',
    );
    return '復元パケット：$_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'プレビューを準備中…';

  @override
  String get imageSend_tryAnother => '別のバージョンを試す';

  @override
  String get imageSend_versionsHint =>
      '各バージョンは少しずつ異なる方法で復元されます。写真に最も近いものを選んでください。';

  @override
  String imageSend_versionLabel(int number) {
    return 'バージョン$number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countパケット',
      one: '1パケット',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      '画像モデルがまだダウンロードされていません。設定でダウンロードすると画像を送信できます。';

  @override
  String get imageSend_originalSize => 'オリジナル';

  @override
  String get imageSend_onAirSize => '送信サイズ';

  @override
  String get imageSend_quality => '品質';

  @override
  String get imageSend_qualityStandard => '標準';

  @override
  String get imageSend_qualityHigh => '高';

  @override
  String get imageSend_packetsLabel => 'パケット';

  @override
  String get imageSend_airtimeLabel => '送信時間';

  @override
  String get imageSend_sizeLabel => 'ペイロード';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'パケット',
      one: 'パケット',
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
  String get imageSend_radioUnknownTitle => 'ラジオの設定が不明です';

  @override
  String get imageSend_radioUnknownBody => '送信時間を計算できるように、デバイスに接続してください。';

  @override
  String get imageSend_longSendTitle => '長時間の送信';

  @override
  String imageSend_longSendBody(String duration) {
    return '約$durationの間、チャンネルを占有します。';
  }

  @override
  String get imageSend_floodNote =>
      'フラッドルーティング：範囲内のすべてのリピータが各パケットを再送信するため、チャンネルはこれより長く使用中になります。';

  @override
  String get imageSend_parityTitle => '復元パケットを追加';

  @override
  String get imageSend_paritySubtitle =>
      'パケットを1つ追加します。グループメッセージは受信確認がないため、パケットが1つ失われても受信側で画像を復元できます。';

  @override
  String get imageSend_send => '送信';

  @override
  String get imageSend_cancel => 'キャンセル';

  @override
  String get imageSend_encodeFailed => 'この画像はエンコードできませんでした。';

  @override
  String get imageSend_codecDownloading => '画像モデルはまだダウンロード中です。';

  @override
  String get imageSend_codecUnavailable => 'このデバイスでは画像送信が利用できません。';

  @override
  String get imageSend_codecDisabled => '設定で画像メッセージはオフになっています。';

  @override
  String get imageSend_deviceUnsupported =>
      'このラジオは画像パケットを送信できません。コンパニオン ファームウェア 13 以降を実行しているデバイスを接続してください。';

  @override
  String get imageSend_directMessagesUnsupported =>
      '画像はグループデータとして送られるため、ダイレクトメッセージではなく、チャンネルにのみ送信できます。';

  @override
  String get imageSend_tooLarge => 'その画像は、メッシュ形式が許容するよりも多くのパケットにエンコードされています。';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'パケット',
      one: 'パケット',
    );
    return '$count $_temp0として画像を送信しました。';
  }

  @override
  String imageSend_sendFailed(String error) {
    return '画像を送信できませんでした：$error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return '画像を送信中 — パケット $sent/$total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'ノード $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$total パケット中 $received パケット';
  }

  @override
  String get receivedImage_queued => 'デコード待ち';

  @override
  String get receivedImage_tapToDecode => 'タップしてデコード';

  @override
  String get receivedImage_decoding => '復元中… 約1秒';

  @override
  String receivedImage_incomplete(int received, int total) {
    return '画像が不完全です — $total パケット中 $received パケットが到着しました';
  }

  @override
  String get receivedImage_corrupt => '画像を復元できませんでした';

  @override
  String get receivedImage_decoderMissing => '画像を受信しました — 画像のデコードはオフです';

  @override
  String get receivedImage_evicted => '画像はもう保存されていません';

  @override
  String get receivedImage_retry => '再試行';

  @override
  String get receivedImage_decodeAgain => '再デコード';

  @override
  String get receivedImage_openSettings => '設定する';

  @override
  String get receivedImage_tapToProcess => '処理するにはタップしてください';

  @override
  String get receivedImage_save => '画像を保存';

  @override
  String receivedImage_shareCaption(int bytes) {
    return '$bytes バイトから AI で復元。細部は送信されたものではなく、生成されたものです。';
  }

  @override
  String get receivedImage_syntheticBadge => 'AIで復元';

  @override
  String get receivedImage_packetInfo => 'パケット情報';

  @override
  String get receivedImage_parityRecovered => '復元パケットからパケットを1つ復元しました。';

  @override
  String receivedImage_decodeTime(int ms) {
    return '$ms ミリ秒で復元';
  }

  @override
  String get receivedImage_saveFailed => '画像を保存できませんでした';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'パケット',
      one: 'パケット',
    );
    return '$bytes バイト・$packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds秒';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes分 $seconds秒';
  }

  @override
  String chat_longMessageRetryNote(int count) {
    return '158バイトを超える場合：最大 $count 回まで送信されます';
  }

  @override
  String get reviewMode_dialogTitle => 'レビューモードに入りますか？';

  @override
  String get reviewMode_dialogBody =>
      'レビューモードでは、サンプルの連絡先、チャンネル、メッセージを備えたシミュレートされたデバイスに接続します。実際のデバイスは不要です。';

  @override
  String get reviewMode_confirm => '開始';

  @override
  String get reviewMode_cancel => 'キャンセル';

  @override
  String get reviewMode_banner => 'レビューモード — シミュレーションデータ';

  @override
  String get reviewMode_sendTest => 'テストメッセージを送信';

  @override
  String get reviewMode_testSent => 'まもなくテストメッセージが届きます。';

  @override
  String get reviewMode_exit => '終了';

  @override
  String reviewMode_connectFailed(String error) {
    return 'レビューモードを開始できませんでした: $error';
  }

  @override
  String get channels_waitForSync =>
      'チャンネルは無線機からまだ読み込み中です。同期が完了してからもう一度お試しください。';

  @override
  String channels_nameTooLong(int maxBytes) {
    return '名前が長すぎます（最大 $maxBytes バイト）。';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field：値を入力してください';
  }

  @override
  String get repeater_floodMaxAdvert => 'アドバートのフラッド最大ホップ数';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'フラッドされるアドバートが通過できる最大ホップ数（0-64、デフォルト 8）';

  @override
  String get repeater_floodMaxUnscoped => 'スコープなしのフラッド最大ホップ数';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'リージョンスコープのないフラッドの最大ホップ数（0-64、デフォルト 64）。3 などの低い値にすると、スコープなしのトラフィックをローカルに留められます。';

  @override
  String get repeater_floodMaxUnscopedUnset => 'フラッド最大と同じ';

  @override
  String get repeater_rxDelay => '受信遅延';

  @override
  String get repeater_rxDelayHelper =>
      '弱い信号で受信したフラッドパケットを転送前に保留し、強い信号の経路を優先させて重複送信を減らします（0-20、0 で無効）。';

  @override
  String get repeater_cad => 'チャンネルアクティビティ検出';

  @override
  String get repeater_cadHelper =>
      '送信前に通信の有無を確認し、チャンネルがビジー状態の間は待機します。干渉閾値と併せて機能します。';

  @override
  String get repeater_adcMultiplier => 'バッテリー電圧の補正';

  @override
  String get repeater_adcMultiplierHelper =>
      'バッテリー電圧の読み取り値に掛ける係数（0-10）。0 の場合はボードのデフォルト値を使用します。';

  @override
  String get repeater_boardSupportNote =>
      'すべてのボードが対応しているわけではありません。非対応のボードは変更を拒否します。';

  @override
  String get repeater_extraSf => '追加の伝播係数';

  @override
  String get repeater_extraSfHelper =>
      '同時に受信待ちする追加の伝播係数を最大 3 つまで、カンマ区切りで指定します（例: 9,10）。空欄にすると無効になります。';

  @override
  String get repeater_lr2021Only =>
      'LR2021 無線を搭載したリピータ専用です。他のリピータにはこの設定がなく、変更は拒否されます。';

  @override
  String get losMapDetailTooltip => '地図の詳細';

  @override
  String get losUnitsTooltip => '単位';

  @override
  String get losDistance => '距離';

  @override
  String get losClearance => 'クリアランス';

  @override
  String get losBlockedBy => '遮蔽物';

  @override
  String get losObstruction => '障害物';

  @override
  String losDistanceFromA(String distance) {
    return 'A から $distance';
  }

  @override
  String get losWorstBadge => '最悪';

  @override
  String losBlockedAmount(String amount) {
    return '遮断量 $amount';
  }

  @override
  String get losFromA => 'A から';

  @override
  String get losFromB => 'B から';

  @override
  String get losElevation => '標高';

  @override
  String get losCenterOnMap => '地図の中心に表示';

  @override
  String get losStatusClear => 'クリア';

  @override
  String get losStatusMarginal => '境界';

  @override
  String get losStatusBlocked => '遮断';

  @override
  String get losStatusCheckingShort => '確認中';

  @override
  String get losStatusNoResult => '結果なし';

  @override
  String get losSelectedPill => '選択中';

  @override
  String get gif_tapToLoad => 'タップして GIF を読み込む';

  @override
  String get gif_loadFailedRetry => 'GIF を読み込めません\nタップして再試行';

  @override
  String get qr_cameraPermissionDenied =>
      'カメラの権限が拒否されました。\n設定でカメラへのアクセスを有効にしてください。';

  @override
  String get qr_cameraUnsupported => 'この端末ではカメラがサポートされていません。';

  @override
  String get qr_cameraUnavailableTitle => 'カメラを利用できません';

  @override
  String get qr_cameraUnavailableDesktop =>
      'WindowsとLinuxではアプリからカメラを使用できません。代わりに画像からQRコードをスキャンしてください。';

  @override
  String qr_cameraStartFailed(String details) {
    return 'カメラを起動できませんでした。\n$details';
  }

  @override
  String get qr_flash => 'フラッシュ';

  @override
  String get qr_switchCamera => 'カメラを切り替え';

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return '画像モデルをダウンロードできませんでした：$error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => '非表示:マップを離れるまで非表示になります。';

  @override
  String get map_markerRemoveHint => '削除:フィルターメニューから復元するまで非表示のままです。';

  @override
  String get map_markerRemoved => 'マーカーを削除しました';

  @override
  String get map_restoreRemovedMarkers => '削除したマーカーを復元';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count件削除済み';
  }

  @override
  String map_markersRestored(int count) {
    return '$count件のマーカーを復元しました';
  }

  @override
  String get map_setLocationConfirmTitle => 'この位置を自分の位置に設定しますか?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'ノードは次の位置をアドバートします:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => '位置を設定';

  @override
  String get map_locationSetSuccess => 'ノードの位置を更新しました';

  @override
  String get map_locationSetFailed => 'デバイスが新しい位置を確認しませんでした。もう一度お試しください。';

  @override
  String map_poiClusterTitle(int count) {
    return 'ここに$count件のマーカー';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '共有マーカー$count件。タップして一覧を表示します。';
  }

  @override
  String map_youWithMarkers(int count) {
    return '自分と$count件のマーカー';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return '共有マーカー: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name、$type、$status';
  }

  @override
  String get map_requestLocation => '位置情報を更新';

  @override
  String get map_locationUpdated => '位置情報を更新しました';

  @override
  String map_locationNotShared(String name) {
    return '$name は位置情報なしで応答しました';
  }

  @override
  String map_locationRequestFailed(String name) {
    return '$name から応答がありません';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return 'ズーム $zoom';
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
    return 'ダウンロードをキャンセルしました。$count枚のタイルをキャッシュしました。';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'エリアが大きすぎます';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'このエリアには$count枚のタイルが必要で、上限の$max枚を超えています。より小さいエリアを選ぶか、最大ズームを下げてください。';
  }

  @override
  String get chat_clearChatConfirm => 'この会話のすべてのメッセージをこのデバイスから消去します。元に戻せません。';

  @override
  String get channels_clearChatConfirm =>
      'このチャンネルのすべてのメッセージを、受信した画像も含めてこのデバイスから消去します。元に戻せません。';

  @override
  String get channels_timeNow => '今';

  @override
  String channels_timeMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String channels_timeHours(int hours) {
    return '$hours時間';
  }

  @override
  String channels_timeDays(int days) {
    return '$days日';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => '不明';

  @override
  String get pathMap_noSelfGpsFix => 'ローカルノードにGPS測位がありません';

  @override
  String pathTrace_sendFailed(String error) {
    return 'パストレースを送信できませんでした: $error';
  }

  @override
  String get losErrorNoInternet => '標高データにはインターネット接続が必要です';

  @override
  String get losResultStale => '古い結果: アンテナ高が変更されました';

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
  String get telemetry_loading => 'テレメトリを読み込み中…';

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
  String get settings_notConnectedError => '無線機に接続されていません。接続してからもう一度お試しください。';

  @override
  String get settings_requiresConnection => '使用するには無線機に接続してください';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'TX出力が無効です($min~$max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => '連絡先設定を保存しました';

  @override
  String get settings_locationClearHelper => '位置情報を削除するには、両方の欄を空にしてください。';

  @override
  String get settings_locationCleared => '位置情報を削除しました';

  @override
  String get settings_regionFetchDiscovering => '近くのリピータを検索中…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'リピータ $current/$total に問い合わせ中…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      '既知のリピータがまだありません。リピータを連絡先に追加するか、アドバートを待ってからもう一度お試しください。';

  @override
  String get settings_regionFetchNoneResponded =>
      '近くのリピータから応答がありませんでした。リピータに近づいてもう一度お試しください。';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'ルーティング';

  @override
  String get appSettings_resetRoutingToDefault => 'ルーティング設定をデフォルトにリセット';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'このセクションの経路設定を初期値に戻します';

  @override
  String get appSettings_routingResetToDefault => 'ルーティング設定がデフォルトにリセットされました';

  @override
  String get appSettings_imageMessagesSection => '画像メッセージ';

  @override
  String get appSettings_showApiKey => 'APIキーを表示';

  @override
  String get appSettings_hideApiKey => 'APIキーを非表示';

  @override
  String get translation_defaultModelName => 'モデル';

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
    return '$fileName: $current / $total MB($percent%)';
  }

  @override
  String translation_downloadedModelDetails(String size, String source) {
    return '$size MB • $source';
  }

  @override
  String get repeater_radioDisconnected => '無線機が切断されました';

  @override
  String get repeater_radioDisconnectedHint =>
      'コマンドの送信、更新、変更の保存を行うには、無線機に再接続してください。';

  @override
  String get repeater_cliSend => 'コマンドを送信';

  @override
  String get repeater_cliCopyTranscript => '履歴をコピー';

  @override
  String get repeater_cliShareTranscript => '履歴を共有';

  @override
  String get repeater_cliTranscriptCopied => '履歴をコピーしました';

  @override
  String get repeater_cliClearHistoryConfirm => 'コマンド履歴を消去しますか?元に戻せません。';

  @override
  String get repeater_cliSearchCommands => 'コマンドを検索';

  @override
  String get repeater_cliNoMatchingCommands => '一致するコマンドがありません';

  @override
  String get debugLog_clearConfirm => 'すべてのログを消去しますか?元に戻せません。';

  @override
  String get repeater_unsavedChangesTitle => '未保存の変更';

  @override
  String get repeater_unsavedChangesMessage => 'リピータに保存されていない変更があります。';

  @override
  String get repeater_discardChanges => '破棄';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: コマンドを送信しました。リピータはこのコマンドに応答しません。';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $valueは無効です';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return '秘密鍵は16進数でちょうど$length文字である必要があります';
  }

  @override
  String get contacts_advertFailed => 'アドバートを送信できませんでした';

  @override
  String get contacts_manageGroups => 'グループを管理';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'キープレフィックス $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpConnectedToHeader => '接続先';

  @override
  String get usbChooseSerialPort => 'シリアルポートを選択';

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
    return '$hours時間$minutes分';
  }

  @override
  String neighbors_durationDays(int days, int hours) {
    return '$days日 $hours時間';
  }

  @override
  String get networkMap_settingsSection => 'ネットワークマップ';

  @override
  String get networkMap_uploadTitle => 'ラジオが受信した情報を共有';

  @override
  String get networkMap_uploadExplanation =>
      'オンにしてラジオが接続されている間、ラジオが受信したパケットの概要をアプリが MeshCore Open のネットワークマップに送信します。これにより、どんなリピータがあり、どうつながっているかを誰でも見られます。送信するのは、各パケットの種類、経路、ホップ数、信号強度、サイズと、リピータ自身のアドバートに含まれる名前とおおよその位置です。メッセージの本文、誰が誰と話しているか、チャンネル名、連絡先、正確な位置は送信しません。位置は約2km単位に丸められ、アプリのIDは毎日ランダムに新しくなります。';

  @override
  String get networkMap_whatWeCollect => '収集する情報';

  @override
  String get networkMap_promptTitle => 'ネットワークマップの作成にご協力いただけますか?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open は、ラジオが受信した情報を map.meshcoreopen.org の公開ネットワークマップと共有できます。これにより、どんなリピータがあり、どうつながっているかを誰でも見られます。\n\nメッセージの本文、誰が誰と話しているか、チャンネル名、連絡先、正確な位置は送信しません。位置は約2km単位に丸められます。';

  @override
  String get networkMap_promptSettingsHint =>
      'この設定はいつでも「設定」→「アプリ設定」→「ネットワークマップ」で変更できます。';

  @override
  String get networkMap_promptAccept => '共有する';

  @override
  String get networkMap_promptDecline => 'いいえ、結構です';

  @override
  String get networkMap_statusOff => 'オフ。何も送信されません。';

  @override
  String get networkMap_statusWaiting => 'オン。ラジオの接続を待っています。';

  @override
  String get networkMap_statusNothingSent => 'オン。まだ何も送信されていません。';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return '最終送信: $time。今日は$countパケット。';
  }

  @override
  String get networkMap_sourceLocal => 'ローカル';

  @override
  String get networkMap_sourceOnline => 'オンライン';

  @override
  String get networkMap_sourceBoth => '両方';

  @override
  String get networkMap_sourceLocalHint => 'ラジオが受信したノード';

  @override
  String get networkMap_sourceOnlineHint => 'オンラインネットワークマップのリピータ';

  @override
  String get networkMap_sourceBothHint => 'ラジオのノードとオンラインネットワークマップ';

  @override
  String get networkMap_zoomInHint => 'ズームインするとオンラインのネットワークマップが表示されます';

  @override
  String get networkMap_loadFailed => 'オンラインのネットワークマップを読み込めませんでした';

  @override
  String get networkMap_inYourContacts => '連絡先にあります';

  @override
  String get networkMap_status => 'ステータス';

  @override
  String get networkMap_statusActive => '直近1時間にアクティブ';

  @override
  String get networkMap_statusRecent => '直近1日以内に受信';

  @override
  String get networkMap_statusStale => '最近受信されていません';

  @override
  String get networkMap_confirmed => '確認済み';

  @override
  String get networkMap_singleSource => '情報源が1つのみで、未確認';

  @override
  String get networkMap_reports => 'レポート';

  @override
  String get networkMap_locationEstimated => 'おおよその位置(受信したノードから推定)';

  @override
  String get networkMap_locationAdvertised => 'おおよその位置(自身のアドバートより)';

  @override
  String get networkMap_heardByRadio => 'ラジオが受信';

  @override
  String get networkMap_inYourArea => 'お近く';

  @override
  String get networkMap_farAway => '遠すぎます。管理はできません。';

  @override
  String get networkMap_addToContacts => '連絡先に追加';

  @override
  String get networkMap_manage => '管理';

  @override
  String get networkMap_addedToContacts => '連絡先に追加しました';

  @override
  String get networkMap_addFailed => '連絡先に追加できませんでした';

  @override
  String get networkMap_unnamed => '名前のないリピータ';

  @override
  String get holidayGreeting_halloween =>
      'ハッピーハロウィン|ハッピーハロウィーン|ハッピーハロウィン|ハピハロ|トリックオアトリート|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'ハッピーサンクスギビング|ハッピー・サンクスギビング|感謝祭おめでとう|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'メリークリスマス|メリー・クリスマス|メリクリ|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'あけましておめでとう|明けましておめでとう|あけおめ|アケオメ|ハッピーニューイヤー|ハッピー・ニューイヤー|謹賀新年|Happy New Year';

  @override
  String get chat_loadOlderMessages => '以前のメッセージを読み込む';

  @override
  String get messageFilter_title => 'メッセージフィルター';

  @override
  String get messageFilter_settingsSubtitle => 'スパムや繰り返しのメッセージを隠す';

  @override
  String get messageFilter_enabled => 'メッセージをフィルターする';

  @override
  String get messageFilter_filteringSection => 'フィルタリング';

  @override
  String get messageFilter_enabledSubtitle =>
      'チャンネルのメニューでオフにしない限り、すべてのチャンネルに適用されます';

  @override
  String get messageFilter_info =>
      'チャンネル内のスパムや繰り返しのメッセージを隠します。アプリ内だけで動作し、コンパニオンラジオには影響しません。';

  @override
  String get messageFilter_displayTitle => 'フィルターされたメッセージ';

  @override
  String get messageFilter_displayHide => '完全に隠す';

  @override
  String get messageFilter_displayHideSubtitle =>
      '代わりの表示を出さずに、フィルターされたメッセージを隠します';

  @override
  String get messageFilter_rulesSection => 'あなたのルール';

  @override
  String messageFilter_rulesCount(int count) {
    return 'ルール ($count)';
  }

  @override
  String get messageFilter_rulesTitle => 'ルール';

  @override
  String get messageFilter_rulesHint => '単語、フレーズ、送信者名でメッセージを隠します';

  @override
  String get messageFilter_rulesEmptyTitle => 'ルールはまだありません';

  @override
  String get messageFilter_rulesEmpty => '単語、フレーズ、送信者名を追加すると、一致するメッセージを隠せます';

  @override
  String get messageFilter_addRule => 'ルールを追加';

  @override
  String get messageFilter_editRule => 'ルールを編集';

  @override
  String get messageFilter_rulePattern => '単語、フレーズ、名前';

  @override
  String get messageFilter_rulePatternHint => '例: meshos';

  @override
  String get messageFilter_ruleWhere => '対象';

  @override
  String get messageFilter_ruleFieldText => 'メッセージ本文';

  @override
  String get messageFilter_ruleFieldSender => '送信者名';

  @override
  String get messageFilter_ruleFieldBoth => '両方';

  @override
  String get messageFilter_ruleMatch => '一致の条件';

  @override
  String get messageFilter_ruleMatchContains => '含む';

  @override
  String get messageFilter_ruleMatchWholeWord => '単語全体';

  @override
  String get messageFilter_ruleMatchExact => '完全一致';

  @override
  String get messageFilter_ruleDeleted => 'ルールを削除しました';

  @override
  String get messageFilter_ruleSaved => 'ルールを保存しました';

  @override
  String messageFilter_rulesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ルール $count 件を削除しました',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_deleteRulesTitle => 'ルールを削除しますか？';

  @override
  String messageFilter_deleteRulesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'メッセージフィルターからルール $count 件を削除しますか？',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ルール $count 件をオンにしました',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_rulesTurnedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ルール $count 件をオフにしました',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_searchRules => 'ルールを検索';

  @override
  String get messageFilter_rulesNoResults => '一致するルールはありません';

  @override
  String get messageFilter_selectRules => 'ルールを選択';

  @override
  String get messageFilter_turnOn => 'オンにする';

  @override
  String get messageFilter_turnOff => 'オフにする';

  @override
  String get messageFilter_automaticSection => '自動';

  @override
  String get messageFilter_duplicates => '繰り返しのメッセージ';

  @override
  String get messageFilter_duplicatesSubtitle => '同じ人による再送信、または3人以上からの同じメッセージ';

  @override
  String messageFilter_repeatSendsCount(int count) {
    return '繰り返しと見なす送信回数：$count';
  }

  @override
  String get messageFilter_repeatSendsHint => '同じ人で、各送信が前回から10分以内';

  @override
  String get messageFilter_repeatedCharacters => '繰り返しの文字';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      '同じ文字の長い連続（例：「aaaaaaaaaaaaaaaaaaaa」）';

  @override
  String get messageFilter_futureTimestamps => '未来の日時のメッセージ';

  @override
  String get messageFilter_futureTimestampsSubtitle =>
      '5分以上先の時刻で送られたものです。無線機の時計がずれている人も非表示になります。';

  @override
  String get messageFilter_learning => 'スパム報告から学習';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'スパム $spam 件、スパムではない $notSpam 件をマーク済み';
  }

  @override
  String get messageFilter_resetLearning => '学習をリセット';

  @override
  String get messageFilter_resetLearningSubtitle =>
      'スパムにしたメッセージや最近のメッセージから学習した内容をすべて忘れます';

  @override
  String get messageFilter_resetLearningNothing => 'まだ何も学習していません';

  @override
  String get messageFilter_resetLearningConfirm =>
      'フィルターが学習した内容をすべて忘れますか？ ルールはそのまま残ります。';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'フィルターされたメッセージ ($count)';
  }

  @override
  String get messageFilter_filteredMessagesSubtitle =>
      '全チャンネルで最近フィルターされたメッセージの一覧（最大 200 件）';

  @override
  String get messageFilter_filteredMessagesEmpty => 'フィルターされたメッセージはありません';

  @override
  String get messageFilter_ghostSingle => '隠したメッセージ · タップで表示';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '隠したメッセージ $count 件 · タップで表示',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded => '隠したメッセージを表示中 · タップで隠す';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '隠したメッセージ $count 件を表示中 · タップで隠す',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'フィルター: 「$pattern」に一致';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'フィルター: 送信者「$pattern」';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters => 'フィルター: 繰り返しの文字';

  @override
  String get messageFilter_reasonDuplicate => 'フィルター: 繰り返しのメッセージ';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'フィルター: 複数の送信者から同じメッセージ';

  @override
  String get messageFilter_reasonFutureTimestamp => '非表示: 未来の時刻で送信されました';

  @override
  String get messageFilter_reasonLearned => 'フィルター: スパムにしたメッセージに似ています';

  @override
  String get messageFilter_reasonManual => 'フィルター: あなたがスパムにしました';

  @override
  String get messageFilter_notSpam => 'スパムではない';

  @override
  String get messageFilter_hideAgain => '隠す';

  @override
  String get messageFilter_markSpam => 'スパムにする';

  @override
  String get messageFilter_markedSpam => 'スパムとしてマークしました';

  @override
  String get messageFilter_markedNotSpam => 'スパムではないとマークしました';

  @override
  String get messageFilter_filterSender => 'この送信者をフィルター';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return '「$name」からのメッセージをすべて隠しますか？';
  }

  @override
  String get messageFilter_filterLikeThis => 'このようなメッセージをフィルター…';

  @override
  String get messageFilter_channelToggle => 'このチャンネルでメッセージをフィルター';

  @override
  String get messageFilter_ghostIconTooltip => 'メッセージフィルターで隠されました';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'オフライン · $name';
  }

  @override
  String get appBar_offline => 'オフライン';

  @override
  String get appBar_reconnecting => '再接続中…';

  @override
  String get connectSheet_title => '無線機に接続';

  @override
  String connectSheet_reconnect(String name) {
    return '$name に再接続';
  }

  @override
  String get connectSheet_chooseRadio => '無線機を選択';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth、USB、またはTCP';

  @override
  String get connectSheet_stopReconnecting => '再接続を停止';

  @override
  String connectSheet_reconnectFailed(String name) {
    return '$name に接続できませんでした。電源が入っていて近くにあることを確認してください。';
  }

  @override
  String get chat_composerOffline => 'メッセージを送信するには無線機に接続してください';

  @override
  String get modelDownload_notDownloaded => '未ダウンロード';

  @override
  String get modelDownload_downloading => 'ダウンロード中';

  @override
  String get modelDownload_active => '使用中';

  @override
  String get modelDownload_failed => 'ダウンロードできませんでした';

  @override
  String get modelDownload_incomplete => '未完了';

  @override
  String get modelDownload_verifying => 'ダウンロードを確認しています';

  @override
  String get modelDownload_useModel => 'このモデルを使う';

  @override
  String modelDownload_removeFailed(String error) {
    return 'モデルを削除できませんでした: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => '圧縮';

  @override
  String chatCompression_label(String mode) {
    return '圧縮：$mode';
  }

  @override
  String get chatCompression_off => 'オフ';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_sheetSubtitle =>
      'このチャットで送信するメッセージに適用されます。このスマートフォンに保存されます。';

  @override
  String get chatCompression_offDescription =>
      '圧縮しません。入力したとおりに送信され、どのアプリでも読めます。バイト数は節約できません。';

  @override
  String get chatCompression_smazDescription =>
      '短いテキスト向けの可逆圧縮です。受信側のアプリがSMAZに対応している必要があり、非対応のアプリでは読めない「s:…」の文字列が表示されます。メッセージが小さくなる場合のみ使用されるため、すべてのメッセージが圧縮されるわけではありません。';

  @override
  String get chatCompression_cyr2latDescription =>
      '可逆ではありません。一部のキリル文字を似たラテン文字（А→A、З→3）に置き換えてバイト数を節約します。デコード不要でどのアプリでも読めますが、ここで送信した自分のメッセージを含め、実際の文字が変わります。コピー、検索、技術的なテキストに影響する場合があります。結果は選択したプロファイルによって異なります。';

  @override
  String get chatCompression_profile => 'Cyr2Latプロファイル';

  @override
  String get chatCompression_noStorageId =>
      'このチャンネルがラジオから同期されるまで、圧縮設定は変更できません。';

  @override
  String get chatCompression_saveFailed => '圧縮設定を保存できませんでした。保存済みの設定を表示しています。';

  @override
  String get messageMeta_smazCompressed => 'SMAZ圧縮済み';

  @override
  String get addContact_title => '連絡先を追加';

  @override
  String get addContact_infoBanner =>
      '連絡したい相手の公開鍵がわかっている場合は、相手のアドバートを待たずに手動で追加できます。';

  @override
  String get addContact_contactType => '連絡先の種類';

  @override
  String get addContact_name => '名前';

  @override
  String get addContact_nameRequired => '名前を入力してください';

  @override
  String get addContact_publicKeyHex => '公開鍵（16進数）';

  @override
  String get addContact_publicKeyRequired => '公開鍵を入力してください';

  @override
  String get addContact_publicKeyInvalid => '公開鍵は16進数64文字（32バイト）である必要があります';

  @override
  String get addContact_clipboardKeyLoaded =>
      '公開鍵を入力しました。連絡先の種類を選び、名前を入力して、保存をタップしてください。';

  @override
  String get addContact_fromDiscovered => '発見された連絡先から追加';

  @override
  String get addContact_saveFailed => '連絡先を追加できませんでした。';

  @override
  String get coordinateMap_title => '位置情報';

  @override
  String get coordinate_copyLocation => '位置情報をコピー';

  @override
  String get coordinate_openInMaps => 'マップで開く';

  @override
  String get coordinate_copied => '位置情報をコピーしました';

  @override
  String get chess_menuGames => 'チェスの対局';

  @override
  String chess_menuGamesCount(int count) {
    return 'チェスの対局 ($count)';
  }

  @override
  String get chess_sheetTitle => 'チェス';

  @override
  String get chess_sectionNewGame => '新しい対局';

  @override
  String get chess_sectionYourGames => 'あなたの対局';

  @override
  String get chess_sectionInvites => '募集中の対局';

  @override
  String get chess_sectionLive => '進行中の対局';

  @override
  String get chess_sectionFinished => '終了した対局';

  @override
  String get chess_newChallenge => '誰かに挑戦する';

  @override
  String get chess_newChallengeSubtitle => 'このチャンネルで最近発言した人から選ぶ';

  @override
  String get chess_newOpenInvite => '対戦相手を募集する';

  @override
  String get chess_newOpenInviteSubtitle => 'このチャンネルの誰でも参加できます';

  @override
  String get chess_emptyTitle => '対局はまだありません';

  @override
  String get chess_emptySubtitle => '誰かに挑戦するか、対戦相手を募集しましょう。チャンネルの誰でも観戦できます。';

  @override
  String chess_vs(String white, String black) {
    return '$white 対 $black';
  }

  @override
  String get chess_unknownPlayer => '不明';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter が $target に挑戦しました';
  }

  @override
  String get chess_rowYourOpenInvite => 'あなたの募集';

  @override
  String chess_rowYourChallenge(String name) {
    return '$name に挑戦しました';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return '$name との対局';
  }

  @override
  String get chess_rowStarting => '対局の開始を待っています';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return '$number 手目 · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name が対戦相手を探しています';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name から挑戦されました';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return '1手の持ち時間: $deadline';
  }

  @override
  String get chess_accept => '承諾';

  @override
  String get chess_decline => '辞退';

  @override
  String get chess_remove => '削除';

  @override
  String get chess_cancelInvite => '募集を取り消す';

  @override
  String get chess_cancelInviteTitle => 'この募集を取り消しますか？';

  @override
  String get chess_sendFailed => '送信できませんでした。ラジオの接続を確認してください。';

  @override
  String chess_challengeSent(String name) {
    return '$name に挑戦を送信しました';
  }

  @override
  String get chess_inviteSent => '対戦相手の募集を投稿しました';

  @override
  String get chess_pickOpponent => '挑戦する相手';

  @override
  String get chess_noRecentSenders => 'このチャンネルで最近発言した人はいません。';

  @override
  String get chess_deadlineLabel => '1手の持ち時間';

  @override
  String get chess_deadlineNone => '無制限';

  @override
  String get chess_deadline15m => '15分';

  @override
  String get chess_deadline1h => '1時間';

  @override
  String get chess_deadline6h => '6時間';

  @override
  String get chess_deadline1d => '1日';

  @override
  String get chess_deadline3d => '3日';

  @override
  String get chess_colourLabel => 'あなたの色';

  @override
  String get chess_colourRandom => 'ランダム';

  @override
  String get chess_colourWhite => '白';

  @override
  String get chess_colourBlack => '黒';

  @override
  String get chess_sendChallenge => '挑戦を送る';

  @override
  String get chess_postInvite => '募集を投稿';

  @override
  String get chess_gameGone => 'この対局はもう利用できません。';

  @override
  String chess_playerYou(String name) {
    return '$name (あなた)';
  }

  @override
  String get chess_toMoveChip => '手番';

  @override
  String get chess_statusYourMove => 'あなたの手番です';

  @override
  String chess_statusWaiting(String name) {
    return '$name を待っています';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name の手番';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'この手の残り時間 $time';
  }

  @override
  String get chess_statusOverdue => 'この手の持ち時間が切れました';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name が引き分けを提案しています';
  }

  @override
  String get chess_statusUnknownPosition => '盤面は次の手で表示されます。';

  @override
  String get chess_statusUnverified => '対局者がまだ確認されていません。更新を依頼して確認してください。';

  @override
  String get chess_statusPlayersUnchecked =>
      '対局者の確認ができていません: この端末は募集を受信していません。';

  @override
  String get chess_statusMoveUnconfirmed =>
      'あなたの手が送信されていない可能性があります。「更新を依頼」をタップして再送してください。';

  @override
  String get chess_actionResign => '投了';

  @override
  String get chess_actionOfferDraw => '引き分けを提案';

  @override
  String get chess_actionAcceptDraw => '引き分けを承諾';

  @override
  String get chess_actionClaimTimeout => '時間切れによる勝ちを申請';

  @override
  String get chess_actionNudge => '更新を依頼';

  @override
  String get chess_actionNudgeTooltip => '対局者に最新の手の再送を依頼します';

  @override
  String get chess_resignConfirmTitle => 'この対局を投了しますか？';

  @override
  String get chess_resignConfirmBody => '相手の勝ちになります。';

  @override
  String get chess_movesTitle => '棋譜';

  @override
  String get chess_noMovesYet => 'まだ手がありません';

  @override
  String get chess_movesMissed => '(未受信)';

  @override
  String get chess_promoteTitle => 'プロモーション';

  @override
  String get chess_pieceQueen => 'クイーン';

  @override
  String get chess_pieceRook => 'ルーク';

  @override
  String get chess_pieceBishop => 'ビショップ';

  @override
  String get chess_pieceKnight => 'ナイト';

  @override
  String get chess_pieceKing => 'キング';

  @override
  String get chess_piecePawn => 'ポーン';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: 白の$piece';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: 黒の$piece';
  }

  @override
  String get chess_resultDraw => '引き分け';

  @override
  String chess_resultWon(String name) {
    return '$name の勝ち';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'チェックメイト';

  @override
  String get chess_endResignation => '投了';

  @override
  String get chess_endTimeout => '時間切れ';

  @override
  String get chess_endDrawAgreed => '合意による引き分け';

  @override
  String get chess_endStalemate => 'ステイルメイト';

  @override
  String get chess_endInsufficient => 'チェックメイトに必要な駒が不足';

  @override
  String get chess_endFiftyMoves => '50手ルール';

  @override
  String get chess_endRepetition => '同一局面の繰り返し';

  @override
  String get chess_endCancelled => '募集は取り消されました';

  @override
  String get chess_endDeclined => '挑戦は辞退されました';

  @override
  String get chess_endExpired => '募集の期限が切れました';

  @override
  String get chess_endTaken => '他の人が先に承諾しました';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes 分';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours 時間 $minutes 分';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days 日 $hours 時間';
  }

  @override
  String get chess_notificationSender => 'チェス';

  @override
  String chess_notifyChallenge(String name) {
    return '$name から対局を挑まれました';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name が対局を承諾しました';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name が対局を承諾しました。あなたが白で、先手です。';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name が挑戦を辞退しました';
  }

  @override
  String get chess_notifyTaken => '他の人が先にその対局を承諾しました';

  @override
  String get chess_notifyGameStartedYourMove => '対局が始まりました。あなたが白で、先手です。';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name が $move を指しました。あなたの手番です。';
  }

  @override
  String chess_notifyGameOver(String name) {
    return '$name との対局が終了しました';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name が投了しました。あなたの勝ちです。';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name が引き分けを提案しています';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name が引き分けを承諾しました';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name が時間切れによる勝ちを申請しました';
  }

  @override
  String get messageUrlImageLoadFailed => '画像を読み込めません';

  @override
  String get repeater_accessRegionsTitle => 'アクセスと地域';

  @override
  String get repeater_aclAdd => 'コンパニオンを追加';

  @override
  String get repeater_aclAddAction => 'コンパニオンを追加';

  @override
  String get repeater_aclEmpty => 'ACL にコンパニオンがありません';

  @override
  String get repeater_aclInvalidPubkey => '公開鍵を完全に入力してください（16進数64文字）';

  @override
  String repeater_aclLoadFailed(String error) {
    return 'ACL を読み込めませんでした: $error';
  }

  @override
  String get repeater_aclLoadHint => '更新をタップして、リピータから ACL を読み込みます';

  @override
  String get repeater_aclManualAdd => '追加';

  @override
  String get repeater_aclManualEntry => '公開鍵';

  @override
  String get repeater_aclManualEntryHelper => '16進数の完全な公開鍵（64文字）';

  @override
  String get repeater_aclNoCompanionsFound => 'コンパニオンが見つかりません';

  @override
  String get repeater_aclRefresh => 'ACL を更新';

  @override
  String repeater_aclRemoveAction(String name) {
    return '$name を削除';
  }

  @override
  String repeater_aclRemoveConfirmMessage(String name) {
    return '$name を ACL から削除しますか？';
  }

  @override
  String get repeater_aclRemoveConfirmTitle => 'ACL から削除';

  @override
  String get repeater_aclRemoveTooltip => 'ACL から削除';

  @override
  String get repeater_aclRole => '役割';

  @override
  String get repeater_aclRoleAdmin => '管理者';

  @override
  String get repeater_aclRoleGuest => 'ゲスト';

  @override
  String get repeater_aclRoleReadOnly => '読み取り専用';

  @override
  String get repeater_aclRoleReadWrite => '読み書き';

  @override
  String get repeater_aclScreenTitle => 'アクセス制御リスト';

  @override
  String get repeater_aclSearch => 'コンパニオンを検索';

  @override
  String get repeater_aclTileSubtitle => 'このリピータにログインできるコンパニオン';

  @override
  String get repeater_aclTitle => 'アクセス制御';

  @override
  String get repeater_aclUnknownNode => '不明なノード';

  @override
  String get repeater_cliCommandCopied => 'コマンドをコピーしました';

  @override
  String get repeater_cliResendCommand => 'コマンドを再送';

  @override
  String get repeater_regionsAdd => '地域を追加';

  @override
  String get repeater_regionsAddAction => '地域を追加';

  @override
  String repeater_regionsChildOf(String parent) {
    return '$parent の下位リージョン';
  }

  @override
  String get repeater_regionsDefault => '既定の地域';

  @override
  String get repeater_regionsDefaultHelper => 'このリピータ自身の通信に使う範囲';

  @override
  String get repeater_regionsDefaultNone => 'なし';

  @override
  String get repeater_regionsEmpty => '地域が定義されていません';

  @override
  String get repeater_regionsFloodAllowed => 'フラッディング許可';

  @override
  String get repeater_regionsFloodAllowTooltip => 'フラッディングを許可';

  @override
  String get repeater_regionsFloodDenied => 'フラッディング拒否';

  @override
  String get repeater_regionsFloodDenyTooltip => 'フラッディングを拒否';

  @override
  String get repeater_regionsHasChildren => '下位リージョンがあります。先にそれらを削除してください';

  @override
  String get repeater_regionsHome => 'ホーム地域';

  @override
  String get repeater_regionsHomeHelper => '地域ツリー内でこのリピータが属する位置';

  @override
  String repeater_regionsLoadFailed(String error) {
    return '地域を読み込めませんでした: $error';
  }

  @override
  String get repeater_regionsLoadHint => '更新をタップして、リピータから地域を読み込みます';

  @override
  String get repeater_regionsParent => '親リージョン';

  @override
  String get repeater_regionsParentHelper => '省略可。新しいリージョンを既存のリージョンの下に置きます';

  @override
  String get repeater_regionsRefresh => '地域を更新';

  @override
  String repeater_regionsRemoveAction(String name) {
    return '$name を削除';
  }

  @override
  String repeater_regionsRemoveConfirmMessage(String name) {
    return '$name をリピータから削除しますか？';
  }

  @override
  String get repeater_regionsRemoveConfirmTitle => '地域を削除';

  @override
  String get repeater_regionsRemoveTooltip => '地域を削除';

  @override
  String get repeater_regionsScreenTitle => 'リピータの地域';

  @override
  String get repeater_regionsTileSubtitle => 'このリピータのフラッド地域とホーム地域';

  @override
  String get repeater_regionsTitle => '地域';

  @override
  String get repeater_regionsWildcard => '範囲なし (*)';

  @override
  String get repeater_startOta => 'OTA開始';

  @override
  String get repeater_startOtaConfirm => 'リピーターがOTAモードになります。続行しますか？';

  @override
  String get repeater_startOtaSubtitle => 'リピーターがOTAモードになります';

  @override
  String deviceInfo_lastConnectedAgo(String time) {
    return '最終接続: $time';
  }

  @override
  String get deviceInfo_lastConnectedJustNow => '最終接続: たった今';

  @override
  String get deviceInfo_storage => 'ストレージ';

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
  String get deviceInfo_device => 'デバイス';

  @override
  String get deviceInfo_model => 'モデル';

  @override
  String get deviceInfo_buildDate => 'ビルド日';

  @override
  String get deviceInfo_runningSince => '起動日時';

  @override
  String get deviceInfo_radioClock => '無線機の時刻';

  @override
  String deviceInfo_clockBehind(String duration) {
    return '$duration遅れ';
  }

  @override
  String deviceInfo_clockAhead(String duration) {
    return '$duration進み';
  }

  @override
  String get deviceInfo_clockInSync => '同期済み';

  @override
  String get deviceInfo_connection => '接続';

  @override
  String get deviceInfo_link => '接続方式';

  @override
  String get deviceInfo_connectedSince => '接続開始';

  @override
  String get deviceInfo_lastConnected => '最終接続';

  @override
  String get deviceInfo_signal => '信号';

  @override
  String get deviceInfo_signalUpdated => '10秒ごとに更新';

  @override
  String deviceInfo_dbm(int dbm) {
    return '$dbm dBm';
  }

  @override
  String get deviceInfo_blePin => 'Bluetooth PIN';

  @override
  String get deviceInfo_pinFixed => '固定';

  @override
  String get deviceInfo_pinNotFixed => '固定なし';

  @override
  String get deviceInfo_pinNotFixedHint => 'ランダムまたは123456';

  @override
  String get deviceInfo_reportPinNotFixed => '固定なし（ランダムまたはデフォルト）';

  @override
  String get deviceInfo_locationSet => '設定済み';

  @override
  String get deviceInfo_locationNotSet => '未設定';

  @override
  String get deviceInfo_showPin => 'PINを表示';

  @override
  String get deviceInfo_hidePin => 'PINを非表示';

  @override
  String get deviceInfo_frequency => '周波数';

  @override
  String deviceInfo_khz(String khz) {
    return '$khz kHz';
  }

  @override
  String get deviceInfo_txPower => 'TX 信号電力';

  @override
  String get deviceInfo_hashSize => 'ハッシュサイズ';

  @override
  String get deviceInfo_repeat => '中継';

  @override
  String get deviceInfo_on => 'オン';

  @override
  String get deviceInfo_off => 'オフ';

  @override
  String get deviceInfo_airtimeDescription => '無線機の起動以降の合計';

  @override
  String get deviceInfo_privacy => 'プライバシー';

  @override
  String get deviceInfo_transmit => '送信';

  @override
  String get deviceInfo_receive => '受信';

  @override
  String get deviceInfo_telemetryDescription =>
      '自分の無線機から取得、ページを開いたときや再読み込みしたときに更新';

  @override
  String get deviceInfo_asText => 'テキスト形式';

  @override
  String get deviceInfo_viewAsText => 'テキストで表示';

  @override
  String get deviceInfo_copied => 'デバイス情報をコピーしました';

  @override
  String get deviceInfo_saved => 'デバイス情報を保存しました';

  @override
  String get deviceInfo_reportGenerated => '作成日時';

  @override
  String get deviceInfo_protocolVersion => 'プロトコルバージョン';

  @override
  String get deviceInfo_customVars => 'カスタム変数';

  @override
  String get deviceInfo_maxTxPower => '最大 TX 信号電力';

  @override
  String get deviceInfo_noiseFloor => 'ノイズレベル';

  @override
  String get deviceInfo_lastRssi => '最後のRSSI';

  @override
  String get deviceInfo_lastSnr => '最後のSNR';

  @override
  String deviceInfo_db(String db) {
    return '$db dB';
  }

  @override
  String deviceInfo_durationDays(int days, int hours) {
    return '$days日$hours時間';
  }

  @override
  String deviceInfo_durationHours(int hours, int minutes) {
    return '$hours時間$minutes分';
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
      other: '$days日',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
    );
    return '$_temp0$_temp1';
  }

  @override
  String deviceInfo_forDaysOnly(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
    );
    return '$_temp0';
  }

  @override
  String deviceInfo_forMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String deviceInfo_forSeconds(int seconds) {
    return '$seconds秒';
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
  String get deviceInfo_app => 'アプリ';

  @override
  String get shareContact_title => '連絡先を共有';

  @override
  String get shareContact_scanHint => 'スキャンしてこの連絡先を追加';

  @override
  String get shareContact_copyKey => '鍵をコピー';

  @override
  String get shareContact_shareFailed => '連絡先を共有できませんでした';

  @override
  String get shareContact_info =>
      '相手と直接チャットするには、相手の連絡先にあなたが、あなたの連絡先に相手が登録されている必要があります。';

  @override
  String chat_joinHashtagTitle(String tag) {
    return '#$tag に参加しますか？';
  }

  @override
  String get chat_joinHashtagPublicBody => '公開ハッシュタグチャンネルを追加します。誰でも参加できます。';

  @override
  String chat_joinHashtagCommunityBody(String community) {
    return '$community のコミュニティ用ハッシュタグチャンネルを追加します。参加できるのはそのコミュニティのメンバーだけです。';
  }

  @override
  String get chat_joinHashtagAction => '参加';

  @override
  String chat_joinHashtagFailed(String tag) {
    return '#$tag に参加できませんでした';
  }

  @override
  String get mention_suggestions => 'メンション候補';

  @override
  String get mention_recent => '最近';

  @override
  String get repeater_deviceInfoSubtitle => 'ファームウェアと運営者情報';

  @override
  String get repeaterInfo_operatorInfo => '運営者情報';

  @override
  String get repeaterInfo_firmwareCopied => 'ファームウェアのバージョンをコピーしました';

  @override
  String repeaterInfo_basedOn(String version) {
    return 'MeshCore $version がベース';
  }

  @override
  String repeaterInfo_buildId(String id) {
    return 'ビルド $id';
  }

  @override
  String get repeaterInfo_operatorInfoCopied => '運営者情報をコピーしました';

  @override
  String get repeaterInfo_ownerInfoFailed => 'リピータから応答がありません';

  @override
  String get repeaterInfo_needsFirmware =>
      'このリピータのファームウェアはバージョンや運営者情報を提供しません。v1.12 以降が必要です。';

  @override
  String get repeaterInfo_adminDetails => '管理者向けの詳細';

  @override
  String get repeaterInfo_adminDetailsDescription => 'タップした項目のみ取得します';

  @override
  String get repeaterInfo_tapToLoad => 'タップして読み込む';

  @override
  String get repeaterInfo_lastReset => '前回のリセット';

  @override
  String repeaterInfo_shutdownReason(String reason) {
    return 'シャットダウン: $reason';
  }

  @override
  String get repeaterInfo_notOnFirmware => 'このファームウェアでは非対応';

  @override
  String get repeaterInfo_notOnBoard => 'このボードでは利用不可';

  @override
  String get repeaterInfo_power => '電源';

  @override
  String repeaterInfo_powerUsb(String state) {
    return 'USB: $state';
  }

  @override
  String repeaterInfo_powerSolar(String state) {
    return 'ソーラー: $state';
  }

  @override
  String repeaterInfo_powerExternal(String state) {
    return '外部電源: $state';
  }

  @override
  String repeaterInfo_powerCharger(String state) {
    return '充電: $state';
  }

  @override
  String repeaterInfo_noReply(String item) {
    return '$item: 応答なし';
  }

  @override
  String get common_yes => 'はい';

  @override
  String get common_no => 'いいえ';

  @override
  String get repeaterInfo_operatorInfoNotSet => '未設定';

  @override
  String get mcoimg_drawAction => '画像を描く (MCOimg)';

  @override
  String get mcoimg_received => '画像を受信しました';

  @override
  String get mcoimg_cannotSend => 'MCOimg が1パケットに収まりません';

  @override
  String get mcoimg_saved => '画像を保存しました';

  @override
  String get mcoimg_startTitle => '絵を送る';

  @override
  String get mcoimg_drawNew => '新しい MCOimg を描く';

  @override
  String get mcoimg_drawShapes => '図形と文字で描く';

  @override
  String get mcoimg_importPicture => '写真を取り込む';

  @override
  String get mcoimg_couldNotReadImage => 'その画像を読み込めませんでした';

  @override
  String mcoimg_versionSizeChoice(String version, int bytes) {
    return '$version (${bytes}B)';
  }

  @override
  String get mcoimg_importTitle => '画像を取り込む';

  @override
  String get mcoimg_size => 'サイズ';

  @override
  String get mcoimg_palette => 'パレット';

  @override
  String get mcoimg_paletteMonochrome => 'モノクロ';

  @override
  String mcoimg_paletteMaster(int colors) {
    return 'Master $colors';
  }

  @override
  String get mcoimg_dither => 'ディザ';

  @override
  String mcoimg_dimensions(int width, int height) {
    return '$width × $height';
  }

  @override
  String mcoimg_usingProfileToFit(String profile, int width, int height) {
    return '1パケットに収めるため $profile、$width × $height を使用';
  }

  @override
  String mcoimg_encodingSummary(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget バイト · 1パケット';
  }

  @override
  String mcoimg_encodingSummaryDoesNotFit(
    String version,
    String transport,
    int bytes,
    int budget,
  ) {
    return '$version · $transport\n$bytes / $budget バイト · 1パケット · 収まりません';
  }

  @override
  String get mcoimg_useInEditor => 'エディタで使う';

  @override
  String get mcoimg_transportChannelData => 'チャンネルデータ';

  @override
  String get mcoimg_transportChannelText => 'チャンネルテキスト';

  @override
  String get mcoimg_transportDirectMessage => 'ダイレクトメッセージ';

  @override
  String get mcoimg_sendTitle => 'MCOimg を送信';

  @override
  String mcoimg_formatLabel(String version) {
    return 'MCOimg $version';
  }

  @override
  String mcoimg_bytesUsed(int bytes, int budget) {
    return '$bytes / $budget バイト';
  }

  @override
  String get mcoimg_airtime => '送信時間';

  @override
  String get mcoimg_airtimeUnknown => '不明';

  @override
  String get mcoimg_conversionWarning => 'この形式では絵が変換されます。色や編集の可否が変わることがあります。';

  @override
  String get mcoimg_doesNotFit => '収まりません';

  @override
  String get mcoimg_saveAsPng => 'PNG で保存';

  @override
  String get mcoimg_copyPayload => 'ペイロードをコピー';

  @override
  String get mcoimg_payloadCopied => '画像ペイロードをコピーしました';

  @override
  String get mcoimg_unsupportedFormat => '未対応の画像形式';

  @override
  String get mcoimg_decodeFailed => 'この画像を表示できません';

  @override
  String get mcoimg_editorTitle => 'MCOimg を描く';

  @override
  String get mcoimg_textTitle => '文字';

  @override
  String get mcoimg_textHint => '描く文字';

  @override
  String get mcoimg_canvasSize => 'キャンバスサイズ';

  @override
  String get mcoimg_previewAndSend => 'プレビューと送信';

  @override
  String get mcoimg_toolPencil => '鉛筆';

  @override
  String get mcoimg_toolEraser => '消しゴム';

  @override
  String get mcoimg_toolFill => '塗りつぶし';

  @override
  String get mcoimg_toolPickColor => '色を選ぶ';

  @override
  String get mcoimg_toolDot => '点';

  @override
  String get mcoimg_toolLine => '線';

  @override
  String get mcoimg_toolRectangle => '四角形';

  @override
  String get mcoimg_toolEllipse => '楕円';

  @override
  String get mcoimg_redo => 'やり直し';

  @override
  String mcoimg_bytesOver(int bytes) {
    return '$bytes バイト超過';
  }

  @override
  String get mcoimg_airtimeOnePacket => '推定送信時間（1パケット、この無線機）';

  @override
  String get mcoimg_encoding => 'エンコード中…';

  @override
  String get mcoimg_compressingFurther => 'より小さいエンコードを探しています。今すぐ送信することもできます。';

  @override
  String get mcoimg_senderNameUnknown => '無線機の名前が分かると送信できます。';

  @override
  String get mcoimg_radioDisconnected => 'この画像を送るには無線機に接続してください。';

  @override
  String get mcoimg_previewFailed => 'このエンコードは正しく復元できなかったため、送信できません。';

  @override
  String get mcoimg_encodeFailed => 'この絵をエンコードできません。色数や文字を減らしてください。';

  @override
  String get mcoimg_flattenToV3 => 'v3 に平坦化（編集不可、文字はピクセルになります）';

  @override
  String get mcoimg_flattenWarning => '線、図形、文字はピクセルになり、受信側では編集できません。';

  @override
  String get mcoimg_keepEditing => '編集を続ける';

  @override
  String get mcoimg_sendFailed => '画像は送信されませんでした。絵はそのまま残っています。';

  @override
  String get mcoimg_sendUnconfirmed =>
      '無線機から確認がなかったため、送信されていない可能性があります。絵はそのまま残っています。';

  @override
  String get mcoimg_sendNoLongerFits => '画像が1パケットに収まらなくなりました。絵はそのまま残っています。';

  @override
  String get mcoimg_sendConnectionChanged =>
      '接続が変わりました。プレビューを確認して、もう一度送信してください。';

  @override
  String get mcoimg_imagePreview => '画像';

  @override
  String mcoimg_snr(String snr) {
    return 'SNR $snr dB';
  }

  @override
  String get mcoimg_unsupportedTokenText => '元のテキスト';

  @override
  String get mcoimg_sendFailedRow => '未送信';

  @override
  String get mcoimg_sendUnconfirmedRow => '未確認';

  @override
  String get mcoimg_toolSelect => '選択して移動';

  @override
  String get mcoimg_toolPan => '表示を移動';

  @override
  String get mcoimg_toolPath => 'パス';

  @override
  String get mcoimg_toolWave => '曲線';

  @override
  String get mcoimg_strokeColor => '線の色';

  @override
  String get mcoimg_fillColor => '塗りの色';

  @override
  String get mcoimg_noFill => '塗りなし';

  @override
  String mcoimg_strokeWidthValue(int width) {
    return '線の太さ $width';
  }

  @override
  String get mcoimg_thinner => '線を細く';

  @override
  String get mcoimg_thicker => '線を太く';

  @override
  String get mcoimg_closedShape => '閉じた図形';

  @override
  String get mcoimg_finishPath => 'パスを完了';

  @override
  String get mcoimg_layers => 'レイヤー';

  @override
  String get mcoimg_pixelLayer => 'ピクセルレイヤー';

  @override
  String mcoimg_layerText(String text) {
    return '文字: $text';
  }

  @override
  String get mcoimg_layerGroup => 'グループ';

  @override
  String get mcoimg_bringForward => '前面へ';

  @override
  String get mcoimg_sendBackward => '背面へ';

  @override
  String get mcoimg_showLayer => 'レイヤーを表示';

  @override
  String get mcoimg_hideLayer => 'レイヤーを非表示';

  @override
  String get mcoimg_hiddenNotSent => '非表示のレイヤーはここに残りますが、送信されません。';

  @override
  String get mcoimg_applyStyle => '現在の色と太さを使う';

  @override
  String get mcoimg_editText => '文字を編集';

  @override
  String get mcoimg_deeperCurve => 'カーブを深く';

  @override
  String get mcoimg_shallowerCurve => 'カーブを浅く';

  @override
  String get mcoimg_flipCurve => 'カーブを反転';

  @override
  String get mcoimg_zoomIn => '拡大';

  @override
  String get mcoimg_zoomOut => '縮小';

  @override
  String get mcoimg_fitToView => '全体を表示';

  @override
  String get mcoimg_pixelGrid => 'ピクセルグリッド';

  @override
  String get mcoimg_customSize => 'カスタムサイズ';

  @override
  String get mcoimg_width => '幅';

  @override
  String get mcoimg_height => '高さ';

  @override
  String get mcoimg_sizeRange => '1〜256';

  @override
  String get mcoimg_apply => '適用';

  @override
  String get mcoimg_pixelPresets => 'ピクセル描画';

  @override
  String get mcoimg_vectorPresets => '図形と文字';

  @override
  String mcoimg_paletteGrayscale(int colors) {
    return 'グレースケール $colors';
  }

  @override
  String mcoimg_paletteDynamic(int colors) {
    return '広範囲 $colors';
  }

  @override
  String get mcoimg_paletteCurrent => '現在のパレット';

  @override
  String get mcoimg_paletteRemapNote => '描いた色は、新しいパレットの最も近い色に変わります。';

  @override
  String get mcoimg_customColor => 'カスタムカラー';

  @override
  String get mcoimg_customColorRequested => '指定した色';

  @override
  String get mcoimg_customColorNearest => 'パレット内の最も近い色';

  @override
  String get mcoimg_red => '赤';

  @override
  String get mcoimg_green => '緑';

  @override
  String get mcoimg_blue => '青';

  @override
  String get mcoimg_useColor => 'この色を使う';

  @override
  String mcoimg_colorSwatch(String hex) {
    return '色 $hex';
  }

  @override
  String get mcoimg_transparent => '透明';

  @override
  String get mcoimg_clearTitle => 'キャンバスを消去しますか？';

  @override
  String get mcoimg_clearMessage => '描いた内容がすべて消えます。';

  @override
  String get mcoimg_discardTitle => 'この絵を破棄しますか？';

  @override
  String get mcoimg_discardMessage => 'この絵への変更は失われます。';

  @override
  String get mcoimg_discard => '破棄';

  @override
  String get mcoimg_tooManyColors => 'この絵はすでに64色を使っています。すでに使っている色を選んでください。';

  @override
  String get mcoimg_noTransparentColor =>
      'このパレットのすべての色が画像に使われているため、透明用に空いている色がありません。';

  @override
  String get mcoimg_transparencyDropped =>
      'このパレットには透明用の空き色がないため、透けていた部分は白になりました。';

  @override
  String get mcoimg_textUnsupported => 'このテキストには送信できない文字が含まれています。';

  @override
  String mcoimg_fontSize(int size) {
    return '文字サイズ $size';
  }

  @override
  String get mcoimg_textBoxFullWidth => 'ボックスを右端まで広げる';

  @override
  String mcoimg_textBoxWidth(int width) {
    return 'ボックス幅 $width';
  }

  @override
  String get mcoimg_alignLeft => '左';

  @override
  String get mcoimg_alignCenter => '中央';

  @override
  String get mcoimg_alignRight => '右';

  @override
  String get mcoimg_sizePending => 'サイズを測定中…';

  @override
  String mcoimg_sizeFits(String version, int bytes, int budget) {
    return 'MCOimg $version · $bytes / $budget バイト · 収まります';
  }

  @override
  String mcoimg_sizeOver(String version, int bytes, int budget, int over) {
    return 'MCOimg $version · $bytes / $budget バイト · $over 超過';
  }

  @override
  String mcoimg_canvasLabel(int width, int height) {
    return '描画キャンバス、$width × $height';
  }

  @override
  String get mcoimg_moreOptions => 'その他のオプション';

  @override
  String get mcoimg_textSheetTitle => '文字';

  @override
  String get mcoimg_importTooLarge => 'その画像は大きすぎて取り込めません';

  @override
  String get mcoimg_importCrop => '切り抜き';

  @override
  String get mcoimg_cropAspectOriginal => '元の比率';

  @override
  String get mcoimg_cropAspectSquare => '正方形';

  @override
  String get mcoimg_cropAspectFree => '自由';

  @override
  String get mcoimg_cropReset => '切り抜きをリセット';

  @override
  String get mcoimg_cropAreaLabel => '切り抜き範囲。ドラッグで移動、角をドラッグでサイズ変更できます。';

  @override
  String get mcoimg_importPreview => 'プレビュー';

  @override
  String get mcoimg_importOriginal => '元の画像';

  @override
  String get mcoimg_importResult => '送信時の見え方';

  @override
  String get mcoimg_importQuality => 'サイズと色';

  @override
  String get mcoimg_scaling => '拡大縮小';

  @override
  String get mcoimg_scalingPixelArt => 'ドット絵';

  @override
  String get mcoimg_scalingPhoto => '写真';

  @override
  String get mcoimg_scalingHelp =>
      'ドット絵ははっきりした輪郭と正確な色を保ちます。写真は隣り合うピクセルを混ぜて、なめらかな濃淡にします。';

  @override
  String mcoimg_paletteColors(int count) {
    return '$count 色';
  }

  @override
  String mcoimg_paletteGrays(int count) {
    return '$count 階調のグレー';
  }

  @override
  String mcoimg_paletteExtended(int count) {
    return '$count 色（拡張セット）';
  }

  @override
  String get mcoimg_paletteExact => 'このパレットには画像のすべての色が含まれています。';

  @override
  String get mcoimg_transparency => '透明度';

  @override
  String get mcoimg_transparencyHelp =>
      'MCOimg のピクセルは、完全に透明か不透明のどちらかです。半透明のピクセルは、透明になるか、背景色と混ぜられます。';

  @override
  String get mcoimg_transparencyKeep => '透明のままにする';

  @override
  String get mcoimg_transparencyFill => '背景を塗る';

  @override
  String mcoimg_transparencyThreshold(int percent) {
    return '不透明度 $percent% 未満を透明にする';
  }

  @override
  String get mcoimg_backgroundColor => '背景色';

  @override
  String get mcoimg_colorWhite => '白';

  @override
  String get mcoimg_colorLightGray => 'ライトグレー';

  @override
  String get mcoimg_colorDarkGray => 'ダークグレー';

  @override
  String get mcoimg_colorBlack => '黒';

  @override
  String get mcoimg_colorRed => '赤';

  @override
  String get mcoimg_colorGreen => '緑';

  @override
  String get mcoimg_colorBlue => '青';

  @override
  String get mcoimg_colorYellow => '黄';

  @override
  String get mcoimg_bytesLabel => 'バイト';

  @override
  String get mcoimg_format => '形式';

  @override
  String mcoimg_formatValue(String version, String transport) {
    return 'MCOimg $version · $transport';
  }

  @override
  String get mcoimg_updatingPreview => 'プレビューを更新中…';

  @override
  String get mcoimg_tryHarder => 'もっと探す';

  @override
  String get mcoimg_tryHarderHelp => 'より小さいエンコードを時間をかけて探します。しばらくかかることがあります。';

  @override
  String get mcoimg_tryingHarder => '探索中…';

  @override
  String get mcoimg_tooBigTitle => 'そのままでは大きすぎて送れません';

  @override
  String mcoimg_tooBigBody(int over) {
    return '1パケットの上限を $over バイト超えています。エディタで開いて簡単にするか、より小さいサイズやパレットを選んでください。';
  }

  @override
  String get mcoimg_sendAsPhoto => '代わりに写真として送る';

  @override
  String get mcoimg_optimizeToFit => '収まるように最適化';

  @override
  String get mcoimg_optimizeToFitHelp =>
      'この絵は1パケットに収まりません。収まる版を選んでください。選ぶまでは何も変わりません。';

  @override
  String get mcoimg_optimizeToFitCurrent => '現在';

  @override
  String get mcoimg_fitExactPalette => '同じ色で、小さいパレット';

  @override
  String mcoimg_fitPalette(String palette) {
    return '色数を減らす: $palette';
  }

  @override
  String mcoimg_fitSize(int width, int height) {
    return '小さくする: $width × $height';
  }

  @override
  String mcoimg_fitSizeAndPalette(int width, int height, String palette) {
    return '$width × $height、$palette';
  }

  @override
  String get mcoimg_fitNone => '収まる小さい版がありません。絵を簡単にするか、色数を減らしてください。';

  @override
  String get mcoimg_fitSearching => '収まる版を探しています…';

  @override
  String get mcoimg_useThisVersion => 'この版を使う';

  @override
  String mcoimg_sizeBody(String version, int bytes) {
    return 'MCOimg $version · $bytes バイト';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$nameが$opponentとチェスを始めました';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$nameが$moveを指しました';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$nameが投了しました';
  }

  @override
  String get chess_noticeWatch => '観戦';

  @override
  String get appSettings_gameNotices => 'チャンネルの対局表示';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'チャンネルのチャットにチェスの対局を表示します。チャンネルのメニューから個別に隠せます。隠しても対局は続きます。';

  @override
  String get channels_gameNotices => '対局の表示';

  @override
  String get channels_gameNoticesShown => 'このチャンネルでは表示';

  @override
  String get channels_gameNoticesHidden => 'このチャンネルでは非表示';

  @override
  String get channels_gameNoticesDefault => 'アプリの初期設定に従う';

  @override
  String get chess_moveConfirmTitle => 'この手を指しますか？';

  @override
  String chess_moveConfirmBody(String move) {
    return '$move を指してよろしいですか？';
  }

  @override
  String get chess_moveConfirmPlay => '指す';

  @override
  String get companionCli_title => 'コンパニオン CLI';

  @override
  String get companionCli_noReply => '応答がありません。';

  @override
  String get companionCli_requiresFirmware =>
      'ファームウェア v1.18+ (ver code 14+) が必要です';

  @override
  String get settings_companionCliSubtitle => 'このコンパニオン無線機でコマンドを実行します';

  @override
  String get settings_contactsAndPrivacy => '連絡先とプライバシー';

  @override
  String appSettings_chatTextSize(int percent) {
    return 'チャットの文字サイズ: $percent%';
  }

  @override
  String get appSettings_chatTextSizeSubtitle => 'チャット画面で2本指でピンチしても変えられます';

  @override
  String get appSettings_chatTextSizeSample => 'メッセージはこのように表示されます。';

  @override
  String get appSettings_chatTextSizeReset => '標準のサイズに戻す';

  @override
  String get chat_messagePrivately => '個別にメッセージ';

  @override
  String chat_senderNotHeard(String name) {
    return '$name のアドバートをまだ受信していないため、個別メッセージを送れません。';
  }

  @override
  String get chat_addSenderTitle => '連絡先に追加しますか？';

  @override
  String chat_addSenderToMessage(String name) {
    return '$name は連絡先にありません。追加して個別メッセージを送りますか？';
  }

  @override
  String chat_pickSenderTitle(String name) {
    return 'どの $name ですか？';
  }

  @override
  String get chat_pickSenderSubtitle => 'この名前のノードが複数あります';

  @override
  String chat_contactsFullTitle(int count, int max) {
    return '連絡先がいっぱいです ($count/$max)';
  }

  @override
  String chat_contactsFullSubtitle(String name) {
    return '$name と入れ替える連絡先を選んでください';
  }

  @override
  String get chat_contactsFullNoRoom => '連絡先がいっぱいで、すべてお気に入りです。先にどれかを削除してください。';

  @override
  String get chat_leastRecentlyActive => '最も長く使われていない';

  @override
  String get chat_replaceContactTitle => '連絡先を入れ替えますか？';

  @override
  String chat_replaceContactMessage(String oldName, String newName) {
    return '無線機の連絡先から $oldName を削除して $newName を追加しますか？$oldName とのチャット履歴は残ります。';
  }

  @override
  String get chat_replaceContactConfirm => '入れ替える';

  @override
  String get shareChannel_title => 'チャンネルを共有';

  @override
  String get shareChannel_scanHint => 'このコードをスキャンしてチャンネルに参加';

  @override
  String get shareChannel_warning =>
      'このコードを持つ人は誰でもこのチャンネルを読み書きできます。信頼できる人にだけ共有してください。';

  @override
  String get shareChannel_copyLink => 'リンクをコピー';

  @override
  String get shareChannel_linkCopied => 'チャンネルのリンクをコピーしました';

  @override
  String get shareChannel_shareFailed => 'チャンネルを共有できませんでした';

  @override
  String channelSender_options(String name) {
    return '$name の操作';
  }

  @override
  String get scanner_noRadiosTitle => '無線機が見つかりません';

  @override
  String get scanner_checkRadioOn => '無線機の電源は入っていて、近くにありますか？';

  @override
  String get scanner_checkNotInUse => '別の電話やアプリに接続されていませんか？先にそちらで切断してください。';

  @override
  String get scanner_checkBluetoothAllowed =>
      'Bluetooth はオンで、このアプリの使用は許可されていますか？';

  @override
  String get scanner_scanFailedTitle => 'スキャンできませんでした';

  @override
  String get scanner_scanFailedMessage =>
      'Bluetooth をいったんオフにしてからオンにし、「スキャン」をタップしてください。';

  @override
  String get scanner_locationOffMessage =>
      'このバージョンの Android では、Bluetooth デバイスを見つけるために位置情報が必要です。位置情報をオンにしてから、「スキャン」をタップしてください。';

  @override
  String get scanner_notAllowedTitle => 'このアプリは Bluetooth の使用を許可されていません';

  @override
  String get scanner_notAllowedMessage =>
      '端末の設定を開き、このアプリに Bluetooth を許可してから、もう一度「スキャン」をタップしてください。';

  @override
  String get scanner_notAllowedAndroidMessage =>
      'Android の設定を開き、「アプリ」→このアプリ→「権限」の順に進みます。「付近のデバイス」を許可し（Android 11 以前は「位置情報」を許可）、もう一度「スキャン」をタップしてください。';

  @override
  String get login_passwordRejected => 'パスワードが受け付けられませんでした。確認してもう一度お試しください。';

  @override
  String get login_noAnswer =>
      '応答がありません。電源が切れているか圏外、またはパスワードが違う可能性があります（違うと応答がないことがよくあります）。パスワードを確認するか、ここで経路設定を変えてもう一度お試しください。';

  @override
  String get login_notSent => 'ログインを送信できませんでした。無線機が接続されたままか確認して、もう一度お試しください。';

  @override
  String get login_usingSavedPassword => '保存したパスワードでログインしています…';

  @override
  String get snrIndicator_about =>
      'このアイコンは、無線機が近くのリピータをどれだけよく受信できるかを示します。バーが多いほど信号が強いです。';

  @override
  String get snrIndicator_noneHeard =>
      '無線機はまだリピータを直接受信していません。受信すると、ここに信号が表示され、タップして一覧を見られます。';

  @override
  String get contacts_showOnMap => '地図で表示';

  @override
  String get contacts_myCode => '自分のコード';

  @override
  String get nav_chats => 'チャット';

  @override
  String get chats_search => 'チャットとメッセージを検索';

  @override
  String get chats_filterPeople => '個人';

  @override
  String get chats_noUnread => '未読はありません';

  @override
  String get chats_noPeople => '個人とのメッセージはまだありません';

  @override
  String get chats_noPeopleHint => '連絡先を選んでメッセージを送ってください。会話はここに表示されます。';

  @override
  String get chats_empty => 'チャットはまだありません';

  @override
  String get chats_emptyHint =>
      '「+」をタップしてメッセージを送るか、チャンネルを追加してください。会話はここに表示されます。';

  @override
  String get chats_new => '新しいチャット・チャンネル';

  @override
  String get chats_messageContact => '連絡先にメッセージ';

  @override
  String get chats_noContactsHint => '先に連絡先を追加すると、メッセージを送れます。';

  @override
  String get chats_manageChannels => 'チャンネル管理';

  @override
  String get chats_pin => '上に固定';

  @override
  String get chats_unpin => '固定を解除';

  @override
  String get chats_pinned => '固定';

  @override
  String get chats_markAllReadConfirm => 'すべてのチャットとチャンネルを既読にしますか？元に戻せません。';

  @override
  String chats_previewFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get chats_messages => 'メッセージ';

  @override
  String get chats_nothingFound => '見つかりません';

  @override
  String chats_showAll(int count) {
    return 'すべて表示 ($count)';
  }

  @override
  String chats_moreMatches(int count) {
    return '最新の $count 件を表示しています。さらに入力して絞り込んでください。';
  }

  @override
  String get radioStats_dotHint => '上部バーの点は、無線機が送受信している間、点滅します。';

  @override
  String get pathTrace_notAvailableHint => '経路上のノードが通信圏外か、電源が切れている可能性があります。';

  @override
  String get settingsSearch_hint => '設定を検索';

  @override
  String get settingsSearch_noResults => '一致する設定はありません';

  @override
  String get settingsSearch_wordsNodeName => '自分の名前, ユーザー名, ニックネーム, 名前変更, 表示名';

  @override
  String get settingsSearch_wordsRadio => 'LoRa, 周波数, 通信距離, プリセット, 電波';

  @override
  String get settingsSearch_wordsTxPower => '送信出力, 電波の強さ, 通信距離, 送信強度';

  @override
  String get settingsSearch_wordsLocation => '現在地, GPS, 座標, 自分の居場所, ロケーション';

  @override
  String get settingsSearch_wordsShareLocation => '現在地を共有, 位置を隠す, 居場所, 追跡, GPS';

  @override
  String get settingsSearch_wordsTelemetry => 'センサー, 温度, 気温, 電池, バッテリー';

  @override
  String get settingsSearch_wordsAutoAdd => '友達追加, 新しい連絡先, 自動登録, 人を追加';

  @override
  String get settingsSearch_wordsTheme => 'ダークモード, 夜間モード, ライトモード, 外観, 見た目';

  @override
  String get settingsSearch_wordsColorTheme => '色, 配色, スタイル, 背景, デザイン';

  @override
  String get settingsSearch_wordsTextSize => 'フォントサイズ, 文字を大きく, 大きい文字, 拡大, ズーム';

  @override
  String get settingsSearch_wordsLanguage => '言語変更, 日本語, 英語, 切り替え';

  @override
  String get settingsSearch_wordsNotifications =>
      'お知らせ, アラート, 音, サウンド, ミュート, 消音';

  @override
  String get settingsSearch_wordsImages => '写真, 画像, 絵, カメラ, フォト';

  @override
  String get settingsSearch_wordsBattery => '電池残量, バッテリー残量がおかしい, パーセント, 充電';

  @override
  String get settingsSearch_wordsUnits => 'キロメートル, マイル, 距離, メートル, フィート';

  @override
  String get settingsSearch_wordsOfflineMap =>
      '地図をダウンロード, 地図を保存, ネットなし, 圏外, オフラインマップ';

  @override
  String get settingsSearch_wordsMapType => '衛星写真, 航空写真, 地図の種類, 地図のスタイル, 地形図';

  @override
  String get settingsSearch_wordsFilter => 'スパム, ブロック, 非表示, 迷惑メッセージ, NGワード';

  @override
  String get settingsSearch_wordsTranslation => '訳す, 通訳, 外国語, 英語を日本語に';

  @override
  String get settingsSearch_wordsBackup =>
      'データ保存, 引き継ぎ, 機種変更, インポート, エクスポート, 移行';

  @override
  String get settingsSearch_wordsReboot => '再起動, リセット, フリーズ, 反応しない, 固まった';

  @override
  String get settingsSearch_wordsDelete => '消去, 消す, クリア, 初期化, リセット';

  @override
  String get settingsSearch_wordsClock => '時計, 時間がずれている, 日付, 時間合わせ';

  @override
  String get settingsSearch_wordsLogs => '不具合の報告, トラブル, 診断, エラー, バグ';

  @override
  String get settingsSearch_wordsAbout => 'バージョン, ライセンス, ヘルプ, 情報';

  @override
  String get radioStats_noRepeaters => '直近30分間はなし';

  @override
  String radioStats_packetCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringパケット',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_title => '受信したリピータ';

  @override
  String get repeatersHeard_info =>
      '直近30分間にラジオが受信したリピータ（アドバート、フラッドパケット、スキャン応答）';

  @override
  String repeatersHeard_listTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'リピータ（$countString）';
  }

  @override
  String repeatersHeard_sortButton(String order) {
    return '並び替え: $order';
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
      other: '$totalStringパケット中$countString',
    );
    return '$_temp0';
  }

  @override
  String repeatersHeard_twoNames(String first, String second) {
    return '$first または $second';
  }

  @override
  String repeatersHeard_moreNames(String first, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$first または他$count件',
    );
    return '$_temp0';
  }

  @override
  String get repeatersHeard_chooserTitle => 'どれですか?';

  @override
  String repeatersHeard_chooserInfo(String id) {
    return 'これらの連絡先は ID $id を共有しているため、ラジオがどれを受信したかアプリでは判別できません';
  }

  @override
  String get repeatersHeard_identifyTitle => 'リピータを識別';

  @override
  String get repeatersHeard_identifyDescription =>
      '範囲内のリピータに名乗るよう要求します。静かなリピータも一覧に表示され、共有 ID の名前も特定できます';

  @override
  String get repeatersHeard_identifySend => '要求を送信';

  @override
  String get repeatersHeard_identifySent => '要求を送信しました。応答が届くまで数秒かかることがあります。';

  @override
  String get repeatersHeard_sortPackets => 'パケット';

  @override
  String get repeatersHeard_sortLastHeard => '最終受信';

  @override
  String repeatersHeard_shareBelow(String percent) {
    return '<$percent';
  }

  @override
  String get packetsHeard_title => '受信パケット';

  @override
  String packetsHeard_description(int count) {
    return '新しい順。アプリは最新$count件を保持します';
  }

  @override
  String get packetsHeard_empty => 'ラジオが受信したパケットがここに表示されます';

  @override
  String get packetsHeard_noMatches => 'フィルターに一致するパケットはありません';

  @override
  String packetsHeard_newPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新着$count',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_showNewPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新しいパケット$count件を表示',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_packets => 'パケット';

  @override
  String packetsHeard_listTitle(int count) {
    return 'パケット（$count）';
  }

  @override
  String packetsHeard_listTitleFiltered(int shown, int total) {
    return 'パケット（$shown/$total）';
  }

  @override
  String packetsHeard_inMinutes(int minutes) {
    return '$minutes分間';
  }

  @override
  String packetsHeard_inDuration(String duration) {
    return '$duration間';
  }

  @override
  String get packetsHeard_duplicates => '重複';

  @override
  String packetsHeard_duplicateShare(int percent, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$totalString件中$percent%';
  }

  @override
  String get packetsHeard_duplicatesHint => '複数回受信したパケットのみ表示';

  @override
  String get packetsHeard_averageHops => '平均ホップ数';

  @override
  String packetsHeard_maxHops(int count) {
    return '最大 $count';
  }

  @override
  String get packetsHeard_perMinute => '1分あたり';

  @override
  String get packetsHeard_average => '平均';

  @override
  String get packetsHeard_types => '種類';

  @override
  String get packetsHeard_tapToFilter => 'タップで絞り込み';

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
  String get packetsHeard_clearFilter => 'フィルターを解除';

  @override
  String get packetsHeard_typeAdvert => 'アドバート';

  @override
  String get packetsHeard_typeChannelMessage => 'チャンネルメッセージ';

  @override
  String get packetsHeard_typeChannelData => 'チャンネルデータ';

  @override
  String get packetsHeard_typeDirectMessage => 'ダイレクトメッセージ';

  @override
  String get packetsHeard_typeAck => 'ACK';

  @override
  String get packetsHeard_typePath => '経路';

  @override
  String get packetsHeard_typeTrace => 'トレース';

  @override
  String get packetsHeard_typeRequest => '要求';

  @override
  String get packetsHeard_typeResponse => '応答';

  @override
  String get packetsHeard_typeAnonRequest => '匿名要求';

  @override
  String get packetsHeard_typeControl => '制御';

  @override
  String get packetsHeard_typeMultipart => 'マルチパート';

  @override
  String get packetsHeard_typeRaw => '生データ';

  @override
  String packetsHeard_typeOther(int number) {
    return 'タイプ $number';
  }

  @override
  String get packetsHeard_typeUnreadable => '読み取り不可';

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
    return '$total回中$number回目の受信';
  }

  @override
  String packetsHeard_duplicateNumber(int number) {
    return '重複 $number';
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
  String get packetsHeard_via => '経由';

  @override
  String packetsHeard_moreHops(int count) {
    return '他$count個';
  }

  @override
  String get packetsHeard_markYours => '自分';

  @override
  String get packetsHeard_markYourScan => '自分のスキャン';

  @override
  String get packetsHeard_markNew => '新規';

  @override
  String get packetsHeard_markBadSignature => '署名不正';

  @override
  String get packetsHeard_otherChannel => '他のチャンネル';

  @override
  String packetsHeard_channelHash(String hash) {
    return 'チャンネル $hash';
  }

  @override
  String get packetsHeard_encrypted => '暗号化';

  @override
  String packetsHeard_picturePart(String sender, int part, int total) {
    return '$sender からの画像 · パート $part/$total';
  }

  @override
  String packetsHeard_pictureRepairPart(String sender) {
    return '$sender からの画像 · 修復パート';
  }

  @override
  String get packetsHeard_picture => '画像';

  @override
  String packetsHeard_dataType(String type) {
    return 'データ種別 $type';
  }

  @override
  String get packetsHeard_confirmsYours => '自分のメッセージの確認';

  @override
  String packetsHeard_moreParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$countパート',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_traceProgress(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done/$totalホップ',
    );
    return '$_temp0';
  }

  @override
  String get packetsHeard_traceDone => '完了';

  @override
  String get packetsHeard_discoverRequest => '探索要求';

  @override
  String get packetsHeard_discoverAnswer => '探索応答';

  @override
  String packetsHeard_tag(String tag) {
    return 'タグ $tag';
  }

  @override
  String packetsHeard_heardYouAt(String snr) {
    return '$snr で自分を受信';
  }

  @override
  String get packetsHeard_time => '時刻';

  @override
  String get packetsHeard_path => '経路';

  @override
  String get packetsHeard_pathZeroHop => '送信者から直接受信';

  @override
  String get packetsHeard_route => 'ルート';

  @override
  String packetsHeard_hopsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$countホップ',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_regionNamed(String name) {
    return '地域 $name';
  }

  @override
  String get packetsHeard_regionUnknown => '不明な地域';

  @override
  String get packetsHeard_regionNowhere => '転送されない';

  @override
  String get packetsHeard_allRegions => '全地域';

  @override
  String get packetsHeard_signal => '信号';

  @override
  String packetsHeard_signalValue(String snr, int rssi) {
    return 'SNR ${snr}dB · RSSI ${rssi}dBm';
  }

  @override
  String get packetsHeard_firstHeard => '初回受信';

  @override
  String get packetsHeard_sentAt => '送信時刻';

  @override
  String get packetsHeard_compression => '圧縮';

  @override
  String get packetsHeard_smaz => 'SMAZ';

  @override
  String get packetsHeard_hash => 'ハッシュ';

  @override
  String get packetsHeard_key => '鍵';

  @override
  String get packetsHeard_name => '名前';

  @override
  String get packetsHeard_location => '位置';

  @override
  String get packetsHeard_locationNotShared => '共有なし';

  @override
  String get packetsHeard_signedAt => '署名時刻';

  @override
  String get packetsHeard_snrPerHop => 'ホップごとの SNR';

  @override
  String get packetsHeard_bytes => 'バイト';

  @override
  String packetsHeard_sizeBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countバイト',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_airtimeMs(int ms) {
    return '放送時間 約 $ms ms';
  }

  @override
  String packetsHeard_airtimeSeconds(String seconds) {
    return '放送時間 約 $seconds 秒';
  }

  @override
  String packetsHeard_field(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'header': 'ヘッダー',
      'transportCodes': 'トランスポートコード',
      'pathLength': '経路長',
      'path': '経路',
      'snrs': 'SNR',
      'destination': '宛先',
      'source': '送信元',
      'senderKey': '送信者の鍵',
      'mac': 'MAC',
      'encrypted': '暗号化データ',
      'channelHash': 'チャンネルハッシュ',
      'publicKey': '公開鍵',
      'timestamp': 'タイムスタンプ',
      'signature': '署名',
      'flags': 'フラグ',
      'location': '位置',
      'features': '機能',
      'name': '名前',
      'ackCode': 'ACK コード',
      'multipart': 'パート',
      'tag': 'タグ',
      'authCode': '認証コード',
      'traceFlags': 'フラグ',
      'traceRoute': 'ルート',
      'controlType': 'サブタイプ',
      'typeFilter': '種類フィルター',
      'since': '以降',
      'snr': 'SNR',
      'key': '鍵',
      'other': 'データ',
    });
    return '$_temp0';
  }

  @override
  String packetsHeard_routeType(String route) {
    String _temp0 = intl.Intl.selectLogic(route, {
      'transportFlood': 'トランスポートフラッド',
      'flood': 'フラッド',
      'direct': '直接',
      'other': 'トランスポート直接',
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
      other: '$count x $widthバイト',
    );
    return '$_temp0';
  }

  @override
  String packetsHeard_idBytes(int width) {
    return '$widthバイト ID';
  }

  @override
  String get packetsHeard_decrypted => '復号済み';

  @override
  String get packetsHeard_signatureValid => '鍵と一致';

  @override
  String get packetsHeard_sinceAny => '全期間';

  @override
  String get packetsHeard_copyAll => 'すべてコピー';

  @override
  String packetsHeard_copyValue(String name) {
    return '$nameをコピー';
  }

  @override
  String packetsHeard_valueCopied(String name) {
    return '$nameをコピーしました';
  }

  @override
  String get packetsHeard_bytesCopied => 'パケットのバイトをコピーしました';

  @override
  String get packetsHeard_openContact => '連絡先を開く';

  @override
  String get packetsHeard_viewPath => '経路を表示';

  @override
  String get radioStats_sectionRepeaters => '検出されたリピータ';

  @override
  String get radioStats_settingsSummary => '信号、パケット、リピータ、放送時間';

  @override
  String get radioStats_noReply =>
      'ラジオからまだ応答がありません。ラジオの統計にはコンパニオンファームウェア v1.11 以降が必要です';

  @override
  String radioStats_signalDescription(String span) {
    return 'ノイズレベルとラジオが受信したパケット（$span）';
  }

  @override
  String radioStats_signalChart(String span) {
    return 'ノイズレベルとパケット RSSI（$span）';
  }

  @override
  String radioStats_noiseRange(int min, int max) {
    return 'ノイズレベル $min～$max dBm';
  }

  @override
  String radioStats_rssiRange(int min, int max) {
    return 'パケット RSSI $min～$max dBm';
  }

  @override
  String get radioStats_legendNoise => 'ノイズレベル';

  @override
  String get radioStats_legendPackets => 'パケット RSSI';

  @override
  String radioStats_axisMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String radioStats_axisSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String get radioStats_axisNow => '現在';

  @override
  String get radioStats_axisDbm => 'dBm';

  @override
  String get radioStats_axisPacketsPerMinute => '1分あたりのパケット数';

  @override
  String get radioStats_axisSecondsPerMinute => '1分あたりの放送時間（秒）';

  @override
  String get radioStats_sectionPackets => '最近のパケット';

  @override
  String radioStats_packetsDescription(String span) {
    return 'ラジオが受信したパケット（$span）';
  }

  @override
  String get radioStats_lastPacket => '最終パケット';

  @override
  String radioStats_secondsAgo(int seconds) {
    return '$seconds秒前';
  }

  @override
  String get radioStats_heard => '受信';

  @override
  String radioStats_perMinutes(int minutes) {
    return '/ $minutes分';
  }

  @override
  String radioStats_packetsChart(String span) {
    return '1分ごとの受信パケット数（$span）';
  }

  @override
  String radioStats_mostInMinute(int count) {
    return '1分間の最大: $count';
  }

  @override
  String radioStats_noRepeatersIn(int minutes) {
    return '直近$minutes分間はなし';
  }

  @override
  String radioStats_repeatersDescription(String span) {
    return 'ラジオが受信したリピータ（$span）';
  }

  @override
  String radioStats_moreRepeaters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString件';
  }

  @override
  String get radioStats_timeOnAir => '放送時間';

  @override
  String radioStats_averageOver(int minutes) {
    return '$minutes分間の平均';
  }

  @override
  String get radioStats_averageSinceStart => '起動以降の平均';

  @override
  String radioStats_airtimeDescription(String span) {
    return 'ラジオが送受信に費やした時間（$span）';
  }

  @override
  String get radioStats_sectionSinceStart => '起動以降の放送時間';

  @override
  String radioStats_sinceStartDescription(String duration) {
    return '$duration前のラジオ起動以降の合計';
  }

  @override
  String radioStats_lastMinutes(int minutes) {
    return '直近$minutes分';
  }

  @override
  String radioStats_lastSeconds(int seconds) {
    return '直近$seconds秒';
  }

  @override
  String get radioStats_accuracyNote =>
      'この画面を開いている間はデータが最も詳細になります（バックグラウンドの30秒ごとではなく1秒ごとに読み取り）';

  @override
  String radioStats_airtimeChart(String span) {
    return '1分ごとの放送秒数（$span）';
  }

  @override
  String radioStats_airtimeTotals(int tx, int rx) {
    return '送信 $tx秒、受信 $rx秒';
  }

  @override
  String packetsHeard_noiseFloor(int dbm) {
    return 'ノイズレベル ${dbm}dBm';
  }

  @override
  String chat_byteCountPackets(int used, int max, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '$packetsパケット',
    );
    return '$used / $max · $_temp0';
  }

  @override
  String telemetry_repeatedLabel(String label, int number) {
    return '$label $number';
  }

  @override
  String get telemetry_requests => 'リクエスト';

  @override
  String telemetry_intervalValue(int seconds) {
    return '$seconds秒';
  }

  @override
  String get telemetry_shorterInterval => '間隔を短く';

  @override
  String get telemetry_longerInterval => '間隔を長く';

  @override
  String get telemetry_fewerRequests => 'リクエストを減らす';

  @override
  String get telemetry_moreRequests => 'リクエストを増やす';

  @override
  String telemetry_valueRange(int min, int max) {
    return '$min～$max の数値を入力してください';
  }

  @override
  String get telemetry_start => '開始';

  @override
  String get telemetry_stop => '停止';

  @override
  String telemetry_autoProgress(int current, int total) {
    return 'リクエスト $current/$total';
  }

  @override
  String telemetry_autoNext(int seconds) {
    return '次まで $seconds秒';
  }

  @override
  String get telemetry_autoWaiting => '待機中…';

  @override
  String get telemetry_autoNoReply => '最後のリクエストに応答がありません';

  @override
  String telemetry_autoSummary(int seconds, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回',
      one: '1 回',
    );
    return '$seconds秒ごとに$_temp0';
  }

  @override
  String telemetry_updated(String time) {
    return '更新: $time';
  }

  @override
  String get telemetry_history => '履歴';

  @override
  String telemetry_historySubtitle(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time 以降の応答 $count 件',
      one: '$time 以降の応答 1 件',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_chartsNeedTwo => 'グラフは 2 件目の応答から表示されます';

  @override
  String get telemetry_moreRepliesHint =>
      'グラフは 2 件目の応答から表示されます。自動更新を開始するか、更新して応答を集めてください。';

  @override
  String get telemetry_noReplyTitle => '応答なし';

  @override
  String get telemetry_rememberReplies => '応答を保存';

  @override
  String telemetry_rememberDescription(int count) {
    return '最新 $count 件の応答 (GPS を含む)';
  }

  @override
  String get telemetry_nothingSaved => 'まだ保存されていません';

  @override
  String telemetry_savedSince(int count, String date) {
    return '$count 件保存済み ($date 以降)';
  }

  @override
  String get telemetry_clearSaved => '保存された応答をクリア';

  @override
  String get telemetry_clearSavedTitle => '保存された応答をクリアしますか？';

  @override
  String telemetry_clearSavedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このノードの保存された応答 $count 件を削除します。',
      one: 'このノードの保存された応答 1 件を削除します。',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_stopRememberingTitle => '応答の保存をやめますか？';

  @override
  String telemetry_stopRememberingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'オフにすると、このノードの保存された応答 $count 件が削除されます。',
      one: 'オフにすると、このノードの保存された応答 1 件が削除されます。',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_turnOff => 'オフにする';

  @override
  String get telemetry_rangeVisit => '今回';

  @override
  String telemetry_rangeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String get telemetry_rangeAll => 'すべて';

  @override
  String get telemetry_table => '表';

  @override
  String get telemetry_charts => 'グラフ';

  @override
  String get telemetry_joinDots => '点を線で結ぶ';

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
  String get telemetry_visitsNote => '破線は、ページを新たに開いた位置を示します。';

  @override
  String telemetry_positions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '位置 $count 件',
      one: '位置 1 件',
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
    return '$label: 応答 $count 件、$min～$max、最新 $latest';
  }

  @override
  String get backupRestore_telemetryHistory => 'テレメトリーの履歴';
}
