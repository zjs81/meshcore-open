import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/storage/draft_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _radio = 'aabbccddeeff00112233';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  ChatDraft open(
    TextEditingController controller, {
    String chat = 'contact:1',
    String radio = _radio,
  }) =>
      ChatDraft(store: DraftStore(radio), chatId: chat, controller: controller);

  testWidgets('comes back when the chat is opened again', (tester) async {
    final first = TextEditingController();
    final draft = open(first);
    first.text = 'See you at the ';
    draft.dispose();
    first.dispose();

    final second = TextEditingController();
    final again = open(second);
    expect(second.text, 'See you at the ');
    expect(second.selection.baseOffset, second.text.length);
    again.dispose();

    final otherChat = TextEditingController();
    open(otherChat, chat: 'channel:1').dispose();
    expect(otherChat.text, isEmpty);
    final otherRadio = TextEditingController();
    open(otherRadio, radio: '99887766554433221100').dispose();
    expect(otherRadio.text, isEmpty);
  });

  testWidgets('is saved while typing, before the chat is left', (tester) async {
    final controller = TextEditingController();
    final draft = open(controller);
    controller.text = 'hello';
    expect(const DraftStore(_radio).read('contact:1'), isEmpty);
    await tester.pump(ChatDraft.saveDelay);
    expect(const DraftStore(_radio).read('contact:1'), 'hello');
    draft.dispose();
  });

  testWidgets('is gone as soon as the message is sent', (tester) async {
    final controller = TextEditingController();
    final draft = open(controller);
    controller.text = 'hello';
    await tester.pump(ChatDraft.saveDelay);
    controller.clear();
    await tester.pump();
    expect(const DraftStore(_radio).read('contact:1'), isEmpty);
    expect(PrefsManager.instance.getKeys(), isEmpty);
    draft.dispose();
  });

  test('without a radio nothing is kept', () async {
    await const DraftStore('').write('contact:1', 'hello');
    expect(const DraftStore('').read('contact:1'), isEmpty);
    expect(PrefsManager.instance.getKeys(), isEmpty);
  });

  test('unreadable drafts do not break the chat', () async {
    await PrefsManager.instance.setString(
      '${DraftStore.keyPrefix}${_radio.substring(0, 10)}',
      '{broken',
    );
    expect(const DraftStore(_radio).read('contact:1'), isEmpty);
  });
}
