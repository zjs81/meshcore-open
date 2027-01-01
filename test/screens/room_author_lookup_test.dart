import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/screens/chat_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ble_debug_log_service.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/services/image_codec_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/received_image_store.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/timeout_prediction_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

Uint8List _contactFrame(
  int code,
  Uint8List key,
  String name, {
  int type = advTypeChat,
}) {
  final data = ByteData(1 + 32 + 3 + 64 + 32 + 4 + 12);
  final bytes = data.buffer.asUint8List();
  bytes[0] = code;
  bytes.setRange(1, 33, key);
  bytes[33] = type;
  bytes[35] = 0xFF;
  bytes.setRange(100, 100 + name.length, name.codeUnits);
  data.setUint32(132, 1700000000, Endian.little);
  return bytes;
}

Uint8List _keyWithPrefix(List<int> prefix4, {int tailByte = 0x55}) {
  final key = Uint8List(pubKeySize)..fillRange(0, pubKeySize, tailByte);
  key.setRange(0, 4, prefix4);
  return key;
}

/// Real [MeshCoreConnector] that lets tests supply arbitrary [Message] objects
/// (including malformed < 4-byte `fourByteRoomContactKey` values) while still
/// exercising the real contact storage and [findContactBy4BytePrefix] index.
class _RoomMessagesConnector extends MeshCoreConnector {
  final Map<String, List<Message>> testMessages = {};

  @override
  List<Message> getMessages(Contact contact) =>
      testMessages[contact.publicKeyHex] ?? super.getMessages(contact);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync(
    'room_author_lookup_test',
  );
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  setUp(() {
    final view =
        TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    view.physicalSize = const Size(400, 900);
    view.devicePixelRatio = 1.0;
  });

  tearDown(
    () => TestWidgetsFlutterBinding.instance.platformDispatcher.views.first
        .reset(),
  );

  Future<void> pumpRoomChat(
    WidgetTester tester,
    _RoomMessagesConnector connector,
    Contact room,
  ) async {
    final storage = StorageService();
    final settings = AppSettingsService();
    await tester.runAsync(() => settings.loadSettings());
    final translation = TranslationService(settings);
    final providers = <SingleChildWidget>[
      ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
      ChangeNotifierProvider(create: (_) => MessageRetryService()),
      ChangeNotifierProvider(create: (_) => PathHistoryService(storage)),
      ChangeNotifierProvider.value(value: settings),
      ChangeNotifierProvider(create: (_) => BleDebugLogService()),
      ChangeNotifierProvider(create: (_) => AppDebugLogService()),
      ChangeNotifierProvider(create: (_) => ChatTextScaleService()),
      ChangeNotifierProvider.value(value: translation),
      ChangeNotifierProvider(create: (_) => UiViewStateService()),
      Provider.value(value: storage),
      ChangeNotifierProvider(
        create: (_) => MapTileCacheService(appSettingsService: settings),
      ),
      ChangeNotifierProvider(create: (_) => TimeoutPredictionService(storage)),
      ChangeNotifierProvider(create: (_) => ImageCodecService(settings)),
      ChangeNotifierProvider(create: (_) => ReceivedImageStore()),
    ];

    await tester.pumpWidget(
      MultiProvider(
        providers: providers,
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
          home: ChatScreen(contact: room),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('room chat resolves saved over discovered, tolerates malformed '
      'short 4-byte keys, and updates when contacts change', (tester) async {
    final connector = _RoomMessagesConnector();
    addTearDown(connector.dispose);

    final roomKey = _keyWithPrefix([0x90, 0x91, 0x92, 0x93], tailByte: 0x99);
    connector.handleFrameForTest(
      _contactFrame(respCodeContact, roomKey, 'MeshRoom', type: advTypeRoom),
    );
    final room = connector.contacts.single;

    final savedPrefix = Uint8List.fromList([0xAA, 0xBB, 0xCC, 0xDD]);
    final discoveredPrefix = Uint8List.fromList([0x11, 0x22, 0x33, 0x44]);
    final latePrefix = Uint8List.fromList([0x55, 0x66, 0x77, 0x88]);

    // Both discovered and saved exist for savedPrefix -> saved must win.
    connector.handleFrameForTest(
      _contactFrame(
        pushCodeNewAdvert,
        _keyWithPrefix(savedPrefix, tailByte: 0x01),
        'DiscoveredAlice',
      ),
    );
    connector.handleFrameForTest(
      _contactFrame(
        respCodeContact,
        _keyWithPrefix(savedPrefix, tailByte: 0x02),
        'SavedAlice',
      ),
    );
    // Only discovered exists for discoveredPrefix.
    connector.handleFrameForTest(
      _contactFrame(
        pushCodeNewAdvert,
        _keyWithPrefix(discoveredPrefix, tailByte: 0x03),
        'DiscoveredBob',
      ),
    );

    final baseTime = DateTime(2026, 1, 1, 12);
    connector.testMessages[room.publicKeyHex] = [
      Message(
        senderKey: room.publicKey,
        text: 'from saved',
        timestamp: baseTime,
        isOutgoing: false,
        fourByteRoomContactKey: savedPrefix,
      ),
      Message(
        senderKey: room.publicKey,
        text: 'from discovered',
        timestamp: baseTime.add(const Duration(seconds: 1)),
        isOutgoing: false,
        fourByteRoomContactKey: discoveredPrefix,
      ),
      Message(
        senderKey: room.publicKey,
        text: 'from late arrival',
        timestamp: baseTime.add(const Duration(seconds: 2)),
        isOutgoing: false,
        fourByteRoomContactKey: latePrefix,
      ),
      // Malformed < 4 byte keys must render cleanly without RangeError.
      Message(
        senderKey: room.publicKey,
        text: 'short 1 byte',
        timestamp: baseTime.add(const Duration(seconds: 3)),
        isOutgoing: false,
        fourByteRoomContactKey: Uint8List.fromList([0xDE]),
      ),
      Message(
        senderKey: room.publicKey,
        text: 'short 2 bytes',
        timestamp: baseTime.add(const Duration(seconds: 4)),
        isOutgoing: false,
        fourByteRoomContactKey: Uint8List.fromList([0xDE, 0xAD]),
      ),
      Message(
        senderKey: room.publicKey,
        text: 'short 3 bytes',
        timestamp: baseTime.add(const Duration(seconds: 5)),
        isOutgoing: false,
        fourByteRoomContactKey: Uint8List.fromList([0xDE, 0xAD, 0xBE]),
      ),
      Message(
        senderKey: room.publicKey,
        text: 'empty key',
        timestamp: baseTime.add(const Duration(seconds: 6)),
        isOutgoing: false,
        fourByteRoomContactKey: Uint8List(0),
      ),
    ];

    await pumpRoomChat(tester, connector, room);

    expect(tester.takeException(), isNull);
    expect(find.text('SavedAlice [AABBCCDD]'), findsOneWidget);
    expect(find.text('DiscoveredBob [11223344]'), findsOneWidget);
    expect(find.text('[55667788]'), findsOneWidget);
    expect(find.text('[DE]'), findsOneWidget);
    expect(find.text('[DEAD]'), findsOneWidget);
    expect(find.text('[DEADBE]'), findsOneWidget);
    expect(find.text('[]'), findsOneWidget);

    // Discovered contact arrives later -> screen resolves its name.
    connector.handleFrameForTest(
      _contactFrame(
        pushCodeNewAdvert,
        _keyWithPrefix(latePrefix, tailByte: 0x04),
        'LateDiscovered',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('LateDiscovered [55667788]'), findsOneWidget);

    // Saved contact arrives for the same prefix -> overrides discovered name.
    connector.handleFrameForTest(
      _contactFrame(
        respCodeContact,
        _keyWithPrefix(latePrefix, tailByte: 0x04),
        'LateSaved',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('LateSaved [55667788]'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  });
}
