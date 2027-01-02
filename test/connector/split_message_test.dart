import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/smaz.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/chat_compression_mode.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/mesh_event.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/models/message_filter.dart';
import 'package:meshcore_open/models/message_reply.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/review_mode/review_script.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/message_filter/message_filter_service.dart';
import 'package:meshcore_open/services/message_fragments.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/notification_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _slot = 2;
const _notifications = MethodChannel(
  'dexterous.com/flutter/local_notifications',
);

String _long(String start) =>
    '$start The river is high this morning and the lower trail is under '
    'water, so take the ridge path from the north car park and meet us at the '
    'old bridge at half past ten. Bring food for the day, a warm coat and the '
    'spare battery, because the weather is going to change.';

class _NoopNotificationsPlatform extends FlutterLocalNotificationsPlatform {}

/// Records text sends and can refuse direct ones.
class _Radio extends ReviewRadio {
  _Radio()
    : super(
        scheduledMessageInterval: const Duration(hours: 1),
        ackDelay: const Duration(milliseconds: 50),
        replyDelay: const Duration(hours: 1),
      );

  final List<String> direct = [];
  final List<String> channel = [];
  int? refuseDirectFrom;
  void Function()? onDirect;

  static String _text(Uint8List frame, int start) =>
      utf8.decode(frame.sublist(start).where((b) => b != 0).toList());

  @override
  void handle(Uint8List frame) {
    if (frame[0] == cmdSendChannelTxtMsg) channel.add(_text(frame, 7));
    if (frame[0] == cmdSendTxtMsg) {
      onDirect?.call();
      direct.add(_text(frame, 13));
      final refuseFrom = refuseDirectFrom;
      if (refuseFrom != null && direct.length >= refuseFrom) {
        emitForTest(ReviewFrames.err());
        return;
      }
    }
    super.handle(frame);
  }
}

Future<void> _waitFor(bool Function() condition) async {
  final end = DateTime.now().add(const Duration(seconds: 25));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// Long enough for a coalesced message notification to be shown.
Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 1000));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final shown = <String>[];
  late MeshCoreConnector connector;
  late MessageFilterService filter;
  late _Radio radio;
  var clock = DateTime.now().millisecondsSinceEpoch ~/ 1000;

  Contact contact(String name) =>
      connector.contacts.firstWhere((c) => c.name == name);
  Channel channel() => connector.channels.firstWhere((c) => c.index == _slot);
  List<ChannelMessage> channelTexts(String needle) => connector
      .getChannelMessages(channel())
      .where((m) => m.text.contains(needle))
      .toList();

  void hearChannel(String text, int at, {String sender = 'Sam', int hop = 1}) =>
      connector.handleFrameForTest(
        ReviewFrames.channelMessage(
          channelIndex: _slot,
          sender: sender,
          message: text,
          timestampSecs: at,
          path: Uint8List.fromList([hop]),
        ),
      );
  void hearDirect(String text, int at) => connector.handleFrameForTest(
    ReviewFrames.contactMessage(
      senderPublicKey: contact('Sam').publicKey,
      text: text,
      timestampSecs: at,
    ),
  );
  List<String> packetsFor(String text) =>
      MessageFragments.split(Smaz.encodeIfSmaller(text), 127)!;

  // The notification reply stream can only be listened to once, so the tests
  // share one connected radio.
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_notifications, (call) async {
          if (call.method == 'initialize' ||
              call.method == 'areNotificationsEnabled' ||
              call.method == 'requestNotificationsPermission') {
            return true;
          }
          if (call.method == 'show' &&
              '${(call.arguments as Map)['payload']}'.contains(
                RegExp('^(channel|message):'),
              )) {
            shown.add((call.arguments as Map)['body'] as String);
          }
          return null;
        });
    NotificationService().resetForTest();
    await NotificationService().initialize();
    filter = MessageFilterService();
    await filter.load();
    await filter.addRule(
      FilterRule(id: MessageFilterService.newRuleId(), pattern: 'meshos'),
    );
    connector = MeshCoreConnector();
    final retryService = MessageRetryService();
    connector.initialize(
      retryService: retryService,
      pathHistoryService: PathHistoryService(StorageService()),
      appSettingsService: AppSettingsService(),
      messageFilterService: filter,
    );
    connector.reviewRadioFactoryForTest = () => radio = _Radio();
    await connector.connectReview();
    await _waitFor(
      () => connector.channelMapConfirmed && connector.contacts.isNotEmpty,
    );
    await _settle();
    addTearDown(() async {
      await connector.disconnect();
      connector.dispose();
      retryService.dispose();
      filter.dispose();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(_notifications, null);
      FlutterLocalNotificationsPlatform.instance = _NoopNotificationsPlatform();
      debugDefaultTargetPlatformOverride = null;
      NotificationService().resetForTest();
    });
  });

  setUp(() {
    shown.clear();
    radio
      ..direct.clear()
      ..channel.clear()
      ..refuseDirectFrom = null
      ..onDirect = null;
    clock += 100;
  });

  group('receiving on a channel', () {
    test('both halves become one message, counted and notified once', () async {
      final text = _long('Morning plan.');
      final packets = packetsFor(text);
      final unread = channel().unreadCount;
      hearChannel(packets[0], clock);
      expect(channelTexts(packets[0]), hasLength(1));
      hearChannel(packets[0], clock, hop: 2);
      hearChannel(packets[1], clock);
      // Echoes of either half, over other paths.
      hearChannel(packets[1], clock, hop: 3);
      hearChannel(packets[0], clock, hop: 4);
      await _settle();

      expect(channelTexts(packets[0]), isEmpty);
      expect(channelTexts(packets[1]), isEmpty);
      final message = channelTexts('Morning plan.').single;
      expect(message.text, text);
      expect(message.isSmazCompressed, isTrue);
      expect(message.repeatCount, 2);
      expect(channel().unreadCount, unread + 1);
      expect(shown.single, contains(text));
      expect(shown.single, isNot(contains('1:s:')));
    });

    test('a lone "2:" text shows at once and is replaced by its match '
        'without counting or notifying again', () async {
      final text = _long('Out of order.');
      final packets = packetsFor(text);
      final unread = channel().unreadCount;
      hearChannel(packets[1], clock);
      await _settle();
      expect(channelTexts(packets[1]), hasLength(1));
      expect(shown.single, contains(packets[1]));
      hearChannel(packets[0], clock);
      await _settle();
      expect(channelTexts(packets[1]), isEmpty);
      expect(channelTexts('Out of order.').single.text, text);
      expect(channel().unreadCount, unread + 1);
      expect(shown, hasLength(1));
    });

    test('ordinary "2:30" text is a normal message', () async {
      final unread = channel().unreadCount;
      hearChannel('2:30 works for me', clock);
      await _settle();
      expect(channelTexts('2:30 works for me'), hasLength(1));
      expect(channel().unreadCount, unread + 1);
      expect(shown.single, contains('2:30 works for me'));
    });

    test('halves from different senders stay apart', () async {
      final packets = packetsFor(_long('Two people.'));
      hearChannel(packets[0], clock);
      hearChannel(packets[1], clock, sender: 'Maya');
      await _settle();
      expect(channelTexts('Two people.'), isEmpty);
      expect(channelTexts(packets[0]), hasLength(1));
      expect(channelTexts(packets[1]), hasLength(1));
    });

    test('the filter judges the whole text', () async {
      final text = _long('Try meshos now.');
      final packets = packetsFor(text);
      final unread = channel().unreadCount;
      hearChannel(packets[0], clock);
      hearChannel(packets[1], clock);
      await _settle();
      expect(channelTexts('Try meshos now.').single.isFiltered, isTrue);
      expect(channel().unreadCount, unread);
      expect(shown, isEmpty);
    });
  });

  test('a direct message in two halves is one message', () async {
    final sam = contact('Sam');
    final text = _long('For you.');
    final packets = MessageFragments.split(Smaz.encodeIfSmaller(text), 156)!;
    final before = connector.getMessages(sam).length;
    final unread = connector.getUnreadCountForContact(sam);
    hearDirect(packets[0], clock);
    hearDirect(packets[1], clock + 3);
    hearDirect(packets[1], clock + 3);
    await _settle();
    expect(connector.getMessages(sam), hasLength(before + 1));
    expect(connector.getMessages(sam).last.text, text);
    expect(connector.getUnreadCountForContact(sam), unread + 1);
    expect(shown.single, contains(text));
    expect(shown.single, isNot(contains('1:s:')));
  });

  test('a first half received again after a lost ACK leaves no half behind, '
      'even with another message in between', () async {
    final sam = contact('Sam');
    await connector.setContactCompressionMode(
      sam.publicKeyHex,
      ChatCompressionMode.off,
    );
    final text = _long('Twice.');
    final packets = MessageFragments.split(Smaz.encodeIfSmaller(text), 156)!;
    final before = connector.getMessages(sam).length;
    hearDirect(packets[0], clock);
    await connector.sendMessage(sam, 'On my way');
    hearDirect(packets[0], clock);
    hearDirect(packets[1], clock + 9);
    expect(
      connector.getMessages(sam).map((m) => m.text),
      isNot(contains(packets[0])),
    );
    expect(connector.getMessages(sam), hasLength(before + 2));
    // The connector is shared, so the next test starts with nothing in flight.
    await _waitFor(
      () => connector
          .getMessages(sam)
          .any(
            (m) => m.text == 'On my way' && m.status == MessageStatus.delivered,
          ),
    );
  });

  test('event listeners get the whole text once, never its unreadable '
      'start', () async {
    final events = <MeshEvent>[];
    final subscription = connector.meshEvents.listen(events.add);
    addTearDown(subscription.cancel);
    final onChannel = _long('Heard by listeners.');
    final direct = _long('Sent to listeners.');
    for (final packet in packetsFor(onChannel)) {
      hearChannel(packet, clock);
      hearChannel(packet, clock, hop: 2);
    }
    for (final packet in packetsFor(direct)) {
      hearDirect(packet, clock);
      hearDirect(packet, clock);
    }
    await _settle();
    expect(events.whereType<ChannelTextEvent>().map((e) => e.text), [
      onChannel,
    ]);
    expect(events.whereType<DirectTextEvent>().map((e) => e.text), [direct]);
  });

  group('sending a direct message', () {
    test('one bubble is delivered once both packets are', () async {
      final maya = contact('Maya');
      await connector.setContactCompressionMode(
        maya.publicKeyHex,
        ChatCompressionMode.smaz,
      );
      final before = connector.getMessages(maya).length;
      final text = _long('Hello Maya.');
      final statuses = <MessageStatus>[];
      radio.onDirect = () =>
          statuses.add(connector.getMessages(maya).last.status);
      await connector.sendMessage(maya, text);
      await _waitFor(
        () =>
            connector.getMessages(maya).last.status == MessageStatus.delivered,
      );
      expect(
        radio.direct,
        MessageFragments.split(Smaz.encodeIfSmaller(text), 156),
      );
      expect(statuses, [MessageStatus.pending, MessageStatus.sent]);
      expect(connector.getMessages(maya), hasLength(before + 1));
      expect(connector.getMessages(maya).last.text, text);

      await connector.flushPendingWrites();
      final store = MessageStore()
        ..setPublicKeyHex = ReviewRadio.selfPublicKeyHex;
      final saved = (await store.loadMessages(maya.publicKeyHex)).last;
      expect(saved.text, text);
      expect(saved.status, MessageStatus.delivered);
    });

    test('a long reply keeps what it answers, sent and received', () async {
      final sam = contact('Sam');
      await connector.setContactCompressionMode(
        sam.publicKeyHex,
        ChatCompressionMode.smaz,
      );
      const answered = MessageReply(
        messageId: 'answered',
        senderName: 'Sam',
        text: 'Which path?',
      );
      final sent = _long('Going now.');
      await connector.sendMessage(
        sam,
        '${answered.wirePrefix}$sent',
        replyTo: answered,
      );
      await _waitFor(
        () => connector.getMessages(sam).last.status == MessageStatus.delivered,
      );
      final mine = connector.getMessages(sam).last;
      expect(radio.direct, hasLength(2));
      expect(mine.replyTo?.messageId, 'answered');
      expect(mine.bodyText, sent);

      final answer = _long('Fine by me.');
      for (final packet in packetsFor('@[${connector.selfName}] $answer')) {
        hearDirect(packet, clock);
      }
      final theirs = connector.getMessages(sam).last;
      expect(theirs.isOutgoing, isFalse);
      expect(theirs.replyTo?.messageId, mine.messageId);
      expect(theirs.bodyText, answer);
    });

    test('it fails when the second packet does, and a failed first packet '
        'keeps the second off the air', () async {
      final jordan = contact('Jordan');
      await connector.setContactCompressionMode(
        jordan.publicKeyHex,
        ChatCompressionMode.smaz,
      );
      MessageStatus last() => connector.getMessages(jordan).last.status;

      radio.refuseDirectFrom = 2;
      await connector.sendMessage(jordan, _long('First.'));
      await _waitFor(() => last() == MessageStatus.failed);
      expect(radio.direct, hasLength(2));

      radio
        ..direct.clear()
        ..refuseDirectFrom = 1;
      await connector.sendMessage(jordan, _long('Second.'));
      await _waitFor(() => last() == MessageStatus.failed);
      await _settle();
      expect(radio.direct, hasLength(1));

      // Retry sends the whole message again.
      radio
        ..direct.clear()
        ..refuseDirectFrom = null;
      final count = connector.getMessages(jordan).length;
      await connector.resendMessage(jordan, connector.getMessages(jordan).last);
      await _waitFor(() => last() == MessageStatus.delivered);
      expect(radio.direct, hasLength(2));
      expect(connector.getMessages(jordan), hasLength(count));
    });

    test('with compression off, in a room, or over two packets, nothing '
        'is split', () async {
      final off = contact('Ranger Pat');
      final room = contact('Trailhead Room');
      expect(connector.maxContactPayloadBytes(off), maxContactMessageBytes());
      await connector.setContactCompressionMode(
        room.publicKeyHex,
        ChatCompressionMode.smaz,
      );
      expect(connector.maxContactPayloadBytes(room), maxContactMessageBytes());
      await connector.sendMessage(off, 'x' * 161);
      await connector.sendMessage(
        contact('Maya'),
        List.generate(400, (i) => i.toRadixString(36)).join(),
      );
      await _settle();
      expect(radio.direct, isEmpty);
    });
  });

  test('a channel message goes out once in two packets, and their echoes '
      'are repeats of it', () async {
    final text = _long('To the channel.');
    expect(
      connector.maxChannelPayloadBytes(_slot),
      maxChannelMessageBytes(connector.selfName),
    );
    await connector.setChannelCompressionMode(_slot, ChatCompressionMode.smaz);
    await connector.sendChannelMessage(channel(), text);
    expect(
      radio.channel,
      MessageFragments.split(
        Smaz.encodeIfSmaller(text),
        maxChannelMessageBytes(connector.selfName),
      ),
    );
    final sent = channelTexts('To the channel.').single;
    expect(sent.status, ChannelMessageStatus.sent);

    final count = connector.getChannelMessages(channel()).length;
    final sentAt = sent.timestamp.millisecondsSinceEpoch ~/ 1000;
    for (final packet in radio.channel.toList()) {
      hearChannel(packet, sentAt, sender: ReviewScript.selfName);
    }
    await _settle();
    expect(connector.getChannelMessages(channel()), hasLength(count));
    expect(channelTexts('To the channel.').single.repeatCount, 2);

    await connector.sendChannelMessage(
      channel(),
      List.generate(400, (i) => i.toRadixString(36)).join(),
    );
    expect(connector.getChannelMessages(channel()), hasLength(count));
    expect(radio.channel, hasLength(2));
  });
}
