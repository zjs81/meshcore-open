import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/storage/history_archive.dart';
import 'package:meshcore_open/storage/history_store_stub.dart' as web;
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

String _history(List<int> times, {String text = 'hello'}) => jsonEncode([
  for (final time in times) {'text': '$text $time', 'receivedAt': time},
]);

List<int> _times(String key) => [
  for (final entry in jsonDecode(PrefsManager.instance.getString(key)!))
    entry['receivedAt'] as int,
];

int _storedLength() {
  final prefs = PrefsManager.instance;
  return prefs.getKeys().fold(
    0,
    (total, key) => total + key.length + '${prefs.get(key)}'.length,
  );
}

Future<void> _usePrefs(Map<String, Object> values) async {
  SharedPreferences.setMockInitialValues(values);
  PrefsManager.reset();
  await PrefsManager.initialize();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(PrefsManager.reset);

  test('removes the oldest messages across chats past the limit', () async {
    await _usePrefs({
      'messages_aaaaaaaaaabob': _history([1, 4, 7, 10]),
      'channel_messages_aaaaaaaaaa_public': _history([2, 5, 8, 11]),
      'messages_bbbbbbbbbbold': _history([0, 3]),
      'path_history_aaaaaaaaaabob': '{"recent_paths":[]}',
      'theme': 'dark',
    });
    final before = _storedLength();

    await HistoryArchive.trimOldest(
      web.WebHistoryStore(limit: before - 1, target: before - 130),
    );

    final prefs = PrefsManager.instance;
    expect(_times('messages_bbbbbbbbbbold'), isEmpty);
    expect(_times('messages_aaaaaaaaaabob'), [4, 7, 10]);
    expect(_times('channel_messages_aaaaaaaaaa_public'), [5, 8, 11]);
    expect(prefs.getString('path_history_aaaaaaaaaabob'), isNotNull);
    expect(prefs.getString('theme'), 'dark');
    expect(_storedLength(), lessThanOrEqualTo(before - 130));
  });

  test('a message saved without receivedAt is aged by its timestamp', () async {
    final older = jsonEncode([
      {'text': 'old record', 'timestamp': 5},
    ]);
    await _usePrefs({
      'messages_aaaaaaaaaaold': older,
      'messages_aaaaaaaaaabob': _history([1, 9]),
    });
    final before = _storedLength();

    await HistoryArchive.trimOldest(
      web.WebHistoryStore(limit: before - 1, target: before - 1),
    );

    expect(PrefsManager.instance.getString('messages_aaaaaaaaaaold'), older);
    expect(_times('messages_aaaaaaaaaabob'), [9]);
  });

  test('leaves storage under the limit untouched', () async {
    final history = _history([1, 2, 3]);
    await _usePrefs({'messages_aaaaaaaaaabob': history});

    await HistoryArchive.trimOldest(
      web.WebHistoryStore(limit: _storedLength(), target: 0),
    );

    expect(PrefsManager.instance.getString('messages_aaaaaaaaaabob'), history);
  });

  test('keeps unreadable histories while trimming the others', () async {
    await _usePrefs({
      'messages_aaaaaaaaaabob': 'not json',
      'messages_aaaaaaaaaaann': _history([1, 2, 3]),
    });
    final before = _storedLength();

    await HistoryArchive.trimOldest(
      web.WebHistoryStore(limit: before - 1, target: before - 1),
    );

    final prefs = PrefsManager.instance;
    expect(prefs.getString('messages_aaaaaaaaaabob'), 'not json');
    expect(_times('messages_aaaaaaaaaaann'), [2, 3]);
  });

  test('trims histories past the web storage limit', () async {
    final text = 'x' * 700;
    await _usePrefs({
      for (var chat = 0; chat < 6; chat++)
        'messages_aaaaaaaaaa$chat': _history([
          for (var i = 0; i < 1000; i++) i * 6 + chat,
        ], text: text),
    });
    expect(_storedLength(), greaterThan(web.webStorageLimit));

    final store = await web.createHistoryStore();
    await HistoryArchive.trimOldest(store);

    expect(store, isA<web.WebHistoryStore>());
    expect(_storedLength(), lessThanOrEqualTo(web.webStorageTarget));
    expect(_storedLength(), greaterThan(web.webStorageTarget - 1000));
    expect(_times('messages_aaaaaaaaaa5').last, 5999);
  });
}
