import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/helpers/mention_autocomplete.dart';
import 'package:meshcore_open/helpers/path_helper.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/storage/contact_name_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/utils/contact_search.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition, {int seconds = 8}) async {
  final end = DateTime.now().add(Duration(seconds: seconds));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 25));
  }
}

class _RecordingReviewRadio extends ReviewRadio {
  final List<Uint8List> sent = [];

  _RecordingReviewRadio()
    : super(scheduledMessageInterval: const Duration(hours: 1));

  @override
  void handle(Uint8List frame) {
    sent.add(Uint8List.fromList(frame));
    super.handle(frame);
  }
}

Contact _contact(String name, int firstByte, {int type = 2}) => Contact(
  publicKey: Uint8List.fromList([firstByte, ...List.filled(31, 7)]),
  name: name,
  type: type,
  pathLength: 0,
  path: Uint8List(0),
  lastSeen: DateTime.fromMillisecondsSinceEpoch(0),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  tearDown(() => Contact.customNames = const {});

  test('a custom name stays in the app and outlives the contact', () async {
    final connector = MeshCoreConnector();
    addTearDown(connector.dispose);
    final radio = _RecordingReviewRadio();
    connector.reviewRadioFactoryForTest = () => radio;
    await connector.connectReview();
    addTearDown(() => connector.disconnect(manual: true));
    Contact maya() => connector.contacts.firstWhere((c) => c.name == 'Maya');
    await _waitFor(
      () =>
          connector.hasLoadedContacts &&
          !connector.isLoadingContacts &&
          connector.contacts.any((c) => c.name == 'Maya'),
    );
    final before = maya();
    final keyHex = before.publicKeyHex;

    await connector.setContactCustomName(keyHex, '  Boss  ');
    expect(maya().displayName, 'Boss');
    expect(maya().name, 'Maya');
    // Rows and sort order are cached per instance.
    expect(identical(maya(), before), isFalse);

    await connector.refreshContactsFromRadio();
    expect(maya().displayName, 'Boss');

    await connector.setContactFlags(maya(), isFavorite: true);
    await connector.removeContact(maya());
    expect(
      connector.discoveredContacts
          .firstWhere((c) => c.publicKeyHex == keyHex)
          .displayName,
      'Boss',
    );
    await connector.importDiscoveredContact(
      connector.discoveredContacts.firstWhere((c) => c.publicKeyHex == keyHex),
    );
    expect(maya().displayName, 'Boss');

    // The radio saw the contact's own name and never the custom one.
    final sent = radio.sent
        .map((f) => utf8.decode(f, allowMalformed: true))
        .toList();
    expect(sent.any((f) => f.contains('Maya')), isTrue);
    expect(sent.any((f) => f.contains('Boss')), isFalse);
    expect(connector.exportDiscoveredContactsJson(), isNot(contains('Boss')));

    // Stored per radio.
    final store = ContactNameStore()
      ..setPublicKeyHex = connector.selfPublicKeyHex;
    expect(store.load(), {keyHex: 'Boss'});
    expect(
      (ContactNameStore()..setPublicKeyHex = 'ffffffffffff').load(),
      isEmpty,
    );

    await connector.setContactCustomName(keyHex, ' ');
    expect(maya().displayName, 'Maya');
    expect(store.load(), isEmpty);
  });

  test('the store ignores unreadable data', () async {
    final store = ContactNameStore()..setPublicKeyHex = 'aabbccddeeff';
    await PrefsManager.instance.setString(store.keyFor, 'nonsense');
    expect(store.load(), isEmpty);
    await PrefsManager.instance.setString(
      store.keyFor,
      jsonEncode({'aa': 'Ann', 'bb': 3, 'cc': ''}),
    );
    expect(store.load(), {'aa': 'Ann'});
  });

  test('search finds both names and sorts by the shown one', () {
    final a = _contact('node-91', 1);
    final b = _contact('Beacon', 2);
    Contact.customNames = {a.publicKeyHex: 'Peter'};
    expect(matchesContactQuery(a, 'peter'), isTrue);
    expect(matchesContactQuery(a, 'node-91'), isTrue);
    expect(rankContactQuery(a, 'peter'), ContactQueryRank.exact);
    expect(matchesContactQuery(b, 'peter'), isFalse);
    expect(compareContactQueryRank(a, b, ''), greaterThan(0));
  });

  test('route labels show the custom name', () {
    final a = _contact('node-91', 0x91);
    Contact.customNames = {a.publicKeyHex: 'Hilltop'};
    expect(PathHelper.resolvePathNames([0x91], [a], 1), 'Hilltop');
    expect(PathHelper.hopName(0x91, [a]), 'Hilltop');
  });

  test('a mention is found by the custom name but inserts the real one', () {
    final a = _contact('node-91', 1, type: 1);
    final twin1 = _contact('Twin', 2, type: 1);
    final twin2 = _contact('Twin', 3, type: 1);
    final contacts = [a, twin1, twin2];
    Contact.customNames = {
      a.publicKeyHex: 'Peter',
      twin1.publicKeyHex: 'Left twin',
    };
    final candidates = buildMentionCandidates(
      preferred: const [],
      others: [for (final c in contacts) c.name],
      customNames: customNamesByMention(contacts),
    );
    final found = rankMentionCandidates(candidates, 'peter').single;
    expect(found.name, 'node-91');
    expect(found.customName, 'Peter');
    expect(rankMentionCandidates(candidates, 'left'), isEmpty);
  });
}
