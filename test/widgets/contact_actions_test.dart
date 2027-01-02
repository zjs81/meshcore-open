import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/screens/add_contact_screen.dart';
import 'package:meshcore_open/screens/chat_screen.dart';
import 'package:meshcore_open/screens/contacts_screen.dart';
import 'package:meshcore_open/screens/map_screen.dart';
import 'package:meshcore_open/screens/path_trace_map.dart';
import 'package:meshcore_open/screens/share_contact_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/services/map_tile_cache_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/utils/contact_filter_types.dart';
import 'package:meshcore_open/widgets/contact_actions.dart';
import 'package:meshcore_open/widgets/node_info_sheet.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

class _Connector extends MeshCoreConnector {
  final _frames = StreamController<Uint8List>.broadcast();
  final sent = <Uint8List>[];
  List<Contact> nodes = [];
  bool connected = true;

  @override
  bool get isConnected => connected;

  @override
  List<Contact> get contacts => List.unmodifiable(nodes);

  @override
  List<Contact> get allContacts => contacts;

  @override
  Uint8List? get selfPublicKey => Uint8List.fromList(List.filled(32, 0xEE));

  @override
  String get selfPublicKeyHex => pubKeyToHex(selfPublicKey!);

  @override
  bool get hasLoadedContacts => true;

  @override
  bool get isLoadingContacts => false;

  @override
  Stream<Uint8List> get receivedFrames => _frames.stream;

  @override
  Future<void> getChannels({int? maxChannels, bool force = false}) async {}

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    sent.add(data);
    if (data[0] == cmdExportContact) {
      _frames.add(
        Uint8List.fromList([respCodeExportContact, ...List.filled(98, 0xAB)]),
      );
    }
  }
}

Contact _contact(
  String name,
  int seed, {
  int type = advTypeChat,
  bool favorite = false,
  bool located = true,
  bool active = true,
}) => Contact(
  publicKey: Uint8List.fromList(List.filled(32, seed)),
  name: name,
  type: type,
  flags: favorite ? contactFlagFavorite : 0,
  pathLength: 1,
  path: Uint8List.fromList([0x22]),
  latitude: located ? 45.5 : null,
  longitude: located ? -122.7 : null,
  // Later seeds were heard more recently.
  lastSeen: DateTime.fromMillisecondsSinceEpoch(1700000000000 + seed * 1000),
  isActive: active,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Connector connector;
  late UiViewStateService viewState;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    connector = _Connector();
    viewState = UiViewStateService();
  });

  tearDown(() => connector.dispose());

  Future<void> pump(WidgetTester tester, Widget home) async {
    final settings = AppSettingsService();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider.value(value: viewState),
          ChangeNotifierProvider.value(value: ChatTextScaleService()),
          ChangeNotifierProvider.value(value: TranslationService(settings)),
          ChangeNotifierProvider.value(
            value: PathHistoryService(StorageService()),
          ),
          ChangeNotifierProvider.value(
            value: MapTileCacheService(appSettingsService: settings),
          ),
        ],
        child: MaterialApp(
          theme: MeshTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: home,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Widget opener(void Function(BuildContext context) onTap) => Scaffold(
    body: Builder(
      builder: (context) => TextButton(
        onPressed: () => onTap(context),
        child: const Text('open'),
      ),
    ),
  );

  List<String> sheetLabels(WidgetTester tester) => [
    for (final tile in tester.widgetList<ListTile>(
      find.descendant(
        of: find.byType(ContactActionTiles),
        matching: find.byType(ListTile),
      ),
    ))
      (tile.title! as Text).data!,
  ];

  final common = [
    _l10n.contacts_showOnMap,
    _l10n.routing_title,
    _l10n.contacts_pathTrace,
    _l10n.contact_telemetry,
    _l10n.listFilter_addToFavorites,
    _l10n.contacts_customName,
    _l10n.contacts_ShareContact,
    _l10n.contacts_ShareContactZeroHop,
    _l10n.contacts_removeFromContacts,
  ];
  final opening = {
    advTypeChat: [_l10n.contacts_openChat],
    advTypeRepeater: [_l10n.contacts_manageRepeater],
    advTypeRoom: [_l10n.map_joinRoom, _l10n.room_management],
  };

  for (final MapEntry(key: type, value: first) in opening.entries) {
    testWidgets('type $type has the same actions in every place', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(400, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final contact = _contact('Node', 1, type: type);
      connector.nodes = [contact];

      await pump(
        tester,
        opener((context) => showContactActionsSheet(context, contact)),
      );
      await tester.tap(find.text('open'));
      await settle(tester);
      expect(sheetLabels(tester), [...first, _l10n.contact_info, ...common]);

      await tester.pumpWidget(const SizedBox());
      await pump(
        tester,
        opener((context) => showNodeInfoSheet(context, contact)),
      );
      await tester.tap(find.text('open'));
      await settle(tester);
      // The sheet shows the info itself.
      expect(sheetLabels(tester), [...first, ...common]);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('chat menu: shared actions, chat-only ones, then destructive', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final contact = _contact('Amy', 1);
    connector.nodes = [contact];
    await pump(tester, ChatScreen(contact: contact));
    await tester.tap(find.byIcon(Icons.more_vert));
    await settle(tester);

    final labels = [
      _l10n.contact_info,
      ...common.take(common.length - 1),
      _l10n.contact_settings,
      _l10n.bookmarks_title,
      _l10n.chatBackground_title,
      _l10n.contact_clearChat,
      _l10n.contacts_removeFromContacts,
    ];
    expect(find.text(_l10n.contacts_openChat), findsNothing);
    final tops = [
      for (final label in labels) tester.getTopLeft(find.text(label)).dy,
    ];
    expect(tops, [...tops]..sort());
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the trace page is named after the contact', (tester) async {
    final contact = _contact('Ridge', 1, type: advTypeRepeater);
    connector.nodes = [contact];
    await pump(
      tester,
      opener((context) => showContactActionsSheet(context, contact)),
    );
    await tester.tap(find.text('open'));
    await settle(tester);
    await tester.ensureVisible(find.text(_l10n.contacts_pathTrace));
    await settle(tester);
    await tester.tap(find.text(_l10n.contacts_pathTrace));
    await settle(tester);
    expect(
      tester.widget<PathTraceMapScreen>(find.byType(PathTraceMapScreen)).title,
      _l10n.contacts_pathTraceTo('Ridge'),
    );
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 2));
  });

  testWidgets('offline only reading actions stay enabled', (tester) async {
    connector.connected = false;
    final contact = _contact('Room', 1, type: advTypeRoom);
    late Map<ContactActionId, bool> enabled;
    await pump(
      tester,
      opener((context) {
        enabled = {
          for (final a in contactActions(context, contact)) a.id: a.enabled,
        };
      }),
    );
    await tester.tap(find.text('open'));
    expect(
      {
        for (final e in enabled.entries)
          if (e.value) e.key,
      },
      {
        ContactActionId.info,
        ContactActionId.showOnMap,
        ContactActionId.routing,
        ContactActionId.customName,
      },
    );
    expect(enabled, hasLength(ContactActionId.values.length));
  });

  testWidgets('a node that was only heard has no saved-contact actions', (
    tester,
  ) async {
    final contact = _contact('Heard', 1, active: false, located: false);
    late List<ContactActionId> ids;
    await pump(
      tester,
      opener((context) {
        ids = [for (final a in contactActions(context, contact)) a.id];
      }),
    );
    await tester.tap(find.text('open'));
    expect(ids, [
      ContactActionId.open,
      ContactActionId.info,
      ContactActionId.pathTrace,
    ]);
  });

  testWidgets('Show on map opens the map centred on the contact', (
    tester,
  ) async {
    final contact = _contact('Amy', 1);
    await pump(
      tester,
      opener((context) => showContactActionsSheet(context, contact)),
    );
    await tester.tap(find.text('open'));
    await settle(tester);
    await tester.tap(find.text(_l10n.contacts_showOnMap));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    final map = tester.widget<MapScreen>(find.byType(MapScreen));
    expect(map.highlightPosition, const LatLng(45.5, -122.7));
    expect(map.highlightLabel, 'Amy');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('copy puts the advert link on the clipboard', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final contact = _contact('Amy', 1);
    await pump(
      tester,
      opener((context) => copyContactAdvert(context, contact.publicKey)),
    );
    await tester.tap(find.text('open'));
    await settle(tester);
    expect(connector.sent.single, buildExportContactFrame(contact.publicKey));
    expect(copied?.toLowerCase(), 'meshcore://${'ab' * 98}');
    expect(find.text(_l10n.contacts_contactAdvertCopied), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('contacts sort by name by default, favourites first in every '
      'sort', (tester) async {
    expect(viewState.contactsSortOption, ContactSortOption.name);
    connector.nodes = [
      _contact('Cara', 1),
      _contact('Zoe', 2, favorite: true),
      _contact('Bob', 4),
      _contact('Amy', 3),
    ];
    await pump(tester, const ContactsScreen());
    List<String> order() {
      final names = ['Cara', 'Zoe', 'Bob', 'Amy'];
      double top(String name) => tester
          .getTopLeft(find.textContaining(name, findRichText: true).first)
          .dy;
      return names..sort((a, b) => top(a).compareTo(top(b)));
    }

    expect(order(), ['Zoe', 'Amy', 'Bob', 'Cara']);
    viewState.setContactsSortOption(ContactSortOption.lastSeen);
    await settle(tester);
    expect(order(), ['Zoe', 'Bob', 'Amy', 'Cara']);
    viewState.setContactsSortOption(ContactSortOption.recentMessages);
    await settle(tester);
    expect(order().first, 'Zoe');
    await tester.pumpWidget(const SizedBox());
  });

  test('a saved contacts sort is kept', () async {
    await PrefsManager.instance.setString(
      'ui_contacts_sort_option',
      ContactSortOption.lastSeen.name,
    );
    await viewState.initialize();
    expect(viewState.contactsSortOption, ContactSortOption.lastSeen);
  });

  testWidgets('the last row scrolls clear of the add button', (tester) async {
    connector.nodes = [
      for (var i = 1; i < 30; i++)
        _contact(
          'Node ${i.toString().padLeft(2, '0')}',
          i,
          type: advTypeRepeater,
        ),
    ];
    await pump(tester, const ContactsScreen());
    final position = tester
        .state<ScrollableState>(
          find.descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          ),
        )
        .position;
    // The extent is an estimate until the last rows are laid out.
    for (var i = 0; i < 5; i++) {
      position.jumpTo(position.maxScrollExtent);
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(position.pixels, position.maxScrollExtent);
    final manage = find.byIcon(Icons.admin_panel_settings_outlined).last;
    final button = find.ancestor(of: manage, matching: find.byType(IconButton));
    expect(find.textContaining('Node 29', findRichText: true), findsOneWidget);
    expect(
      tester.getRect(button).bottom,
      lessThanOrEqualTo(
        tester.getRect(find.byType(FloatingActionButton)).top - 8,
      ),
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Add Contact opens my own code', (tester) async {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pump(tester, const AddContactScreen());
    await tester.tap(find.text(_l10n.contacts_myCode));
    await settle(tester);
    final page = tester.widget<ShareContactScreen>(
      find.byType(ShareContactScreen),
    );
    expect(page.publicKeyHex.toLowerCase(), 'ee' * 32);
    await tester.pumpWidget(const SizedBox());
  });
}
