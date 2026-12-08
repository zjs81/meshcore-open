import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gpx/gpx.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/message_url_image_helper.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/bookmarked_message.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/screens/export_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/utils/bookmark_markdown_export.dart';
import 'package:meshcore_open/utils/gpx_export.dart';
import 'package:meshcore_open/utils/platform_info.dart';

// The Export page: which contacts each GPX option picks and what the file
// holds, how GPX is saved on web and phones, and bookmarks round-tripping into
// the Markdown export. Uses the review-mode radio's sample contacts and
// messages.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final tempDir = Directory.systemTemp.createTempSync('export_test');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  late AppSettingsService settings;
  late MeshCoreConnector connector;

  // Created here, outside any test's fake time, so its futures always run.
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    settings = AppSettingsService();
    await settings.loadSettings();
    connector = MeshCoreConnector()
      ..initialize(
        retryService: MessageRetryService(),
        pathHistoryService: PathHistoryService(StorageService()),
        appSettingsService: settings,
        translationService: TranslationService(settings),
      )
      ..reviewRadioFactoryForTest = () => ReviewRadio(
        scheduledMessageInterval: const Duration(hours: 1),
        ackDelay: const Duration(milliseconds: 50),
        replyDelay: const Duration(hours: 1),
      );
    await connector.connectReview();
    final end = DateTime.now().add(const Duration(seconds: 8));
    // Self info arrives before the contact list. Under a busy test run the
    // list is still empty when this returns, and the GPX assertions see no
    // waypoints.
    while ((connector.selfName == null ||
            !connector.allContacts.any((c) => c.name == 'Hilltop Repeater')) &&
        DateTime.now().isBefore(end)) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
  });

  Set<String> names(Iterable<ContactExport> contacts) =>
      contacts.map((c) => c.name).toSet();

  test('GPX: repeaters and rooms, users / companions, all contacts', () async {
    final located = connector.allContacts
        .where((c) => c.latitude != null && c.longitude != null)
        .toList();
    Set<String> expected(bool Function(int type) keep) =>
        located.where((c) => keep(c.type)).map((c) => c.name.trim()).toSet();

    final repeaters = GpxExport(connector)..addRepeaters();
    expect(
      names(repeaters.contacts),
      expected((t) => t == advTypeRepeater || t == advTypeRoom),
    );
    expect(
      names(repeaters.contacts),
      containsAll(['Hilltop Repeater', 'Trailhead Room']),
    );

    final users = GpxExport(connector)..addContacts();
    expect(names(users.contacts), expected((t) => t == advTypeChat));
    expect(names(users.contacts), contains('Maya'));
    expect(names(users.contacts), isNot(contains('Hilltop Repeater')));

    final all = GpxExport(connector)..addAll();
    expect(names(all.contacts), expected((_) => true));
    expect(
      all.contacts.length,
      repeaters.contacts.length + users.contacts.length,
    );

    // One waypoint per contact with its name, position, type, public key and
    // meshcore:// link.
    final xml = all.buildGpx('All contacts', 'Locations');
    final gpx = GpxReader().fromString(xml);
    expect(gpx.metadata?.name, 'All contacts');
    expect(gpx.wpts, hasLength(located.length));
    for (final c in located) {
      final wpt = gpx.wpts.singleWhere((w) => w.name == c.name.trim());
      expect(wpt.lat, closeTo(c.latitude!, 1e-9));
      expect(wpt.lon, closeTo(c.longitude!, 1e-9));
      expect(
        wpt.desc,
        'Type: ${c.typeLabelRaw}\nPublic Key: ${c.publicKeyHex}',
      );
      if (c.rawPacket != null) expect(xml, contains('meshcore://'));
    }

    // Nothing selected: "no contacts", and no file is written.
    expect(
      await GpxExport(connector).exportGPX('n', 'd', 'f', 't', 's'),
      gpxExportNoContacts,
    );
  });

  test(
    'GPX on web: nothing to export says so, otherwise downloads the file',
    () async {
      PlatformInfo.debugIsWebOverride = true;
      final previous = Directory.current;
      final downloads = tempDir.createTempSync('downloads');
      // On the VM, XFile.saveTo writes the download into the current folder.
      Directory.current = downloads;
      addTearDown(() {
        Directory.current = previous;
        PlatformInfo.debugIsWebOverride = null;
      });

      expect(
        await GpxExport(connector).exportGPX('n', 'd', 'f', 't', 's'),
        gpxExportNoContacts,
      );

      final repeaters = GpxExport(connector)..addRepeaters();
      expect(
        await repeaters.exportGPX('n', 'd', 'meshcore_repeaters_', 't', 's'),
        gpxExportSuccess,
      );
      final file = downloads.listSync().whereType<File>().single;
      expect(file.path, contains('meshcore_repeaters_'));
      expect(file.path, endsWith('.gpx'));
      expect(
        GpxReader().fromString(file.readAsStringSync()).wpts,
        hasLength(repeaters.contacts.length),
      );
    },
  );

  testWidgets('GPX on phones: share sheet with text and subject; dismissing it '
      'is no error, a failed share is', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    PlatformInfo.debugIsDesktopOverride = false;
    final shares = <Map>[];
    var fail = false;
    const share = MethodChannel('dev.fluttercommunity.plus/share');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(share, (call) async {
      shares.add(call.arguments as Map);
      if (fail) throw PlatformException(code: 'share_failed');
      return '';
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(share, null);
      PlatformInfo.debugIsDesktopOverride = null;
    });

    await tester.pumpWidget(
      ChangeNotifierProvider<MeshCoreConnector>.value(
        value: connector,
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: ExportScreen(),
        ),
      ),
    );
    // The file is written in real time, the rest runs in test time. A few
    // more rounds after the sheet closes let any snackbar show.
    Future<void> export([String? row]) async {
      final before = shares.length;
      await tester.tap(find.text(row ?? l10n.settings_gpxExportRepeaters));
      for (var i = 0, after = 0; i < 200 && after < 5; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 20));
        if (shares.length > before) after++;
      }
    }

    await export();
    final args = shares.single;
    expect(args['text'], l10n.settings_gpxExportShareText);
    expect(args['subject'], l10n.settings_gpxExportShareSubject);
    final path = (args['paths'] as List).single as String;
    expect(path, contains('meshcore_repeaters_'));
    expect(path, endsWith('.gpx'));
    expect(args['mimeTypes'], ['application/gpx+xml']);
    expect(find.text(l10n.settings_gpxExportError), findsNothing);
    expect(find.text(l10n.settings_gpxExportSuccess), findsNothing);

    // Each file is named after the row that made it.
    for (final row in [
      l10n.settings_gpxExportRepeaters,
      l10n.settings_gpxExportContacts,
      l10n.settings_gpxExportAll,
    ]) {
      await export(row);
      final file = File((shares.last['paths'] as List).single as String);
      expect(
        GpxReader().fromString(file.readAsStringSync()).metadata?.name,
        row,
      );
    }

    fail = true;
    await export();
    expect(shares, hasLength(5));
    expect(find.text(l10n.settings_gpxExportError), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Bookmarks: a failed save shows only the error message', (
    tester,
  ) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    PlatformInfo.debugIsDesktopOverride = true;
    const selector = MethodChannel('plugins.flutter.io/file_selector');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    // A folder that does not exist, so writing the file fails.
    messenger.setMockMethodCallHandler(
      selector,
      (call) async => '${tempDir.path}/missing/bookmarks.md',
    );
    addTearDown(() {
      messenger.setMockMethodCallHandler(selector, null);
      PlatformInfo.debugIsDesktopOverride = null;
    });
    final contact = connector.contacts.firstWhere(
      (c) => connector.getMessages(c).any((m) => m.text.isNotEmpty),
    );
    final bookmark = BookmarkedMessage.fromContact(
      message: connector
          .getMessages(contact)
          .firstWhere((m) => m.text.isNotEmpty),
      contactKey: contact.publicKeyHex,
      contactName: contact.name,
      senderName: contact.name,
    );
    await tester.runAsync(
      () => connector.setBookmarkedMessage(bookmark, isBookmarked: true),
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: connector),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: ExportScreen(),
        ),
      ),
    );
    await tester.tap(find.text(l10n.settings_exportBookmarks));
    final error = find.textContaining(l10n.settings_gpxExportError);
    for (var i = 0; i < 200 && error.evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 20));
    }
    expect(find.text(l10n.settings_gpxExportError), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(
      () => connector.setBookmarkedMessage(bookmark, isBookmarked: false),
    );
  });

  test('Bookmarks: a bookmarked message is found and exported', () async {
    final previous = MessageUrlImageHelper.loadLinkImages.value;
    MessageUrlImageHelper.loadLinkImages.value = false;
    addTearDown(() => MessageUrlImageHelper.loadLinkImages.value = previous);

    final contact = connector.contacts.firstWhere(
      (c) => connector.getMessages(c).any((m) => m.text.isNotEmpty),
    );
    final message = connector
        .getMessages(contact)
        .firstWhere((m) => m.text.isNotEmpty);
    final bookmark = BookmarkedMessage.fromContact(
      message: message,
      contactKey: contact.publicKeyHex,
      contactName: contact.name,
      senderName: contact.name,
    );

    await connector.setBookmarkedMessage(bookmark, isBookmarked: true);
    final saved = await connector.loadBookmarkedMessages();
    expect(saved.map((b) => b.messageId), contains(message.messageId));

    final markdown = await buildBookmarksMarkdown(
      saved,
      publicGateway: '',
      exportedAt: DateTime(2026, 11, 23),
    );
    expect(markdown, contains(contact.name));
    expect(markdown, contains(message.text));

    await connector.setBookmarkedMessage(bookmark, isBookmarked: false);
    final after = await connector.loadBookmarkedMessages();
    expect(after.map((b) => b.messageId), isNot(contains(message.messageId)));
  });
}
