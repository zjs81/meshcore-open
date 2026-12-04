import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/screens/channels_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/services/image_codec_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/network_map/network_map_upload_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/received_image_store.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/timeout_prediction_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/channel_store.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));
final _radioKey = Uint8List.fromList(List<int>.generate(32, (i) => 0xA0 + i));
final _radioHex = pubKeyToHex(_radioKey);

Uint8List _psk(int seed) =>
    Uint8List.fromList(List<int>.generate(16, (i) => seed + i));

/// Saves an offline radio whose channels have these unread counts.
Future<void> _seed(Map<String, int> unread) async {
  final store = ChannelStore()..setPublicKeyHex = _radioHex;
  final channels = <Channel>[];
  for (final (slot, entry) in unread.entries.indexed) {
    channels.add(
      Channel(
        index: slot,
        name: entry.key,
        psk: _psk(slot * 16),
        unreadCount: entry.value,
      ),
    );
  }
  await store.saveChannels(channels);
  await store.saveSlotChannelIds({
    for (final c in channels) c.index: c.storageId!,
  });
  await LastRadioStore().save(
    LastRadio(
      publicKeyHex: _radioHex,
      name: 'Base',
      transport: LastRadio.transportBle,
      bleRemoteId: 'AA:BB:CC:DD:EE:FF',
      savedAt: DateTime.fromMillisecondsSinceEpoch(1700000000000),
    ),
  );
}

/// Connected, with or without a finished channel sync.
class _ConnectedConnector extends MeshCoreConnector {
  _ConnectedConnector({required this.synced});

  final bool synced;

  @override
  bool get isConnected => true;

  @override
  bool get hasLoadedChannels => synced;

  @override
  Future<void> getChannels({int? maxChannels, bool force = false}) async {}
}

Future<MeshCoreConnector> _pumpChannels(
  WidgetTester tester, {
  MeshCoreConnector? connector,
}) async {
  connector ??= MeshCoreConnector();
  addTearDown(connector.dispose);
  await tester.runAsync(connector.restoreLastRadio);
  final storage = StorageService();
  final settings = AppSettingsService();
  await tester.runAsync(() async {
    await settings.loadSettings();
    // Connected tests would otherwise get the network map prompt.
    await settings.setNetworkMapPromptShown(true);
  });
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: connector),
        ChangeNotifierProvider.value(value: MessageRetryService()),
        ChangeNotifierProvider.value(value: PathHistoryService(storage)),
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: BleDebugLogService()),
        ChangeNotifierProvider.value(value: AppDebugLogService()),
        ChangeNotifierProvider.value(value: ChatTextScaleService()),
        ChangeNotifierProvider.value(value: TranslationService(settings)),
        ChangeNotifierProvider.value(value: UiViewStateService()),
        Provider.value(value: storage),
        ChangeNotifierProvider.value(
          value: MapTileCacheService(appSettingsService: settings),
        ),
        ChangeNotifierProvider.value(value: TimeoutPredictionService(storage)),
        ChangeNotifierProvider.value(value: ImageCodecService(settings)),
        ChangeNotifierProvider.value(value: ReceivedImageStore()),
        ChangeNotifierProvider.value(
          value: NetworkMapUploadService(
            connector: connector,
            settings: settings,
          ),
        ),
      ],
      child: MaterialApp(
        theme: MeshTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ChannelsScreen(),
      ),
    ),
  );
  await _settle(tester);
  return connector;
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _openMenu(WidgetTester tester) async {
  await tester.tap(find.byTooltip(_l10n.contacts_moreOptions));
  await _settle(tester);
}

PopupMenuItem<Object?> _menuItem(String label) =>
    find
            .ancestor(
              of: find.text(label),
              matching: find.byWidgetPredicate((w) => w is PopupMenuItem),
            )
            .evaluate()
            .single
            .widget
        as PopupMenuItem<Object?>;

ListTile _sheetRow(WidgetTester tester, String label) => tester.widget(
  find.ancestor(of: find.text(label), matching: find.byType(ListTile)),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('channels_mark_read');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  testWidgets('Mark as read clears one channel and Undo adds its count '
      'back', (tester) async {
    await _seed({'Alpha': 3, 'Bravo': 2});
    final connector = await _pumpChannels(tester);

    await tester.longPress(find.text('Alpha'));
    await _settle(tester);
    await tester.tap(find.text(_l10n.channels_markRead));
    await _settle(tester);

    expect(connector.getUnreadCountForChannelIndex(0), 0);
    expect(connector.getUnreadCountForChannelIndex(1), 2);
    expect(find.text(_l10n.channels_markedRead), findsOneWidget);

    // A message that arrives before Undo stays unread.
    connector.setChannelUnreadCount(0, 1);
    await tester.tap(find.text(_l10n.common_undo));
    await _settle(tester);

    expect(connector.getUnreadCountForChannelIndex(0), 4);
    expect(connector.getTotalChannelsUnreadCount(), 6);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Mark as read is disabled for a channel with nothing unread', (
    tester,
  ) async {
    await _seed({'Alpha': 3, 'Bravo': 0});
    await _pumpChannels(tester);

    await tester.longPress(find.text('Bravo'));
    await _settle(tester);
    expect(_sheetRow(tester, _l10n.channels_markRead).enabled, isFalse);
    await tester.tapAt(const Offset(10, 10));
    await _settle(tester);

    await tester.longPress(find.text('Alpha'));
    await _settle(tester);
    expect(_sheetRow(tester, _l10n.channels_markRead).enabled, isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Mark All as Read asks first, then clears every channel', (
    tester,
  ) async {
    await _seed({'Alpha': 3, 'Bravo': 2, 'Charlie': 0});
    final connector = await _pumpChannels(tester);

    await _openMenu(tester);
    await tester.tap(find.text(_l10n.channels_markAllRead));
    await _settle(tester);
    expect(find.text(_l10n.channels_markAllReadConfirm), findsOneWidget);
    await tester.tap(find.text(_l10n.common_cancel));
    await _settle(tester);
    expect(connector.getTotalChannelsUnreadCount(), 5);

    await _openMenu(tester);
    await tester.tap(find.text(_l10n.channels_markAllRead));
    await _settle(tester);
    await tester.tap(find.text(_l10n.channels_markRead));
    await _settle(tester);

    expect(connector.getUnreadCountForChannelIndex(0), 0);
    expect(connector.getUnreadCountForChannelIndex(1), 0);
    expect(connector.getTotalChannelsUnreadCount(), 0);
    await tester.pumpWidget(const SizedBox());
  });

  for (final synced in [false, true]) {
    testWidgets('Mark All as Read while connected '
        '${synced ? 'clears every channel' : 'waits for the channel sync'}', (
      tester,
    ) async {
      await _seed({'Alpha': 3, 'Bravo': 2});
      final connector = await _pumpChannels(
        tester,
        connector: _ConnectedConnector(synced: synced),
      );

      await _openMenu(tester);
      await tester.tap(find.text(_l10n.channels_markAllRead));
      await _settle(tester);
      await tester.tap(find.text(_l10n.channels_markRead));
      await _settle(tester);

      expect(
        find.text(_l10n.channels_waitForSync),
        synced ? findsNothing : findsOneWidget,
      );
      expect(connector.getTotalChannelsUnreadCount(), synced ? 0 : 5);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('Mark All as Read is disabled when nothing is unread', (
    tester,
  ) async {
    await _seed({'Alpha': 0, 'Bravo': 0});
    await _pumpChannels(tester);

    await _openMenu(tester);
    expect(_menuItem(_l10n.channels_markAllRead).enabled, isFalse);
    await tester.pumpWidget(const SizedBox());
  });
}
