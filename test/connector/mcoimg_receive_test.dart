import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/games/game_packet.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v3_codec.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/models/message_filter.dart';
import 'package:meshcore_open/review_mode/review_frames.dart';
import 'package:meshcore_open/review_mode/review_radio.dart';
import 'package:meshcore_open/services/image_chunk_transport.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_incoming.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/services/message_filter/message_filter_service.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _waitFor(bool Function() condition, {int seconds = 8}) async {
  final end = DateTime.now().add(Duration(seconds: seconds));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for condition');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// Builds a RESP_CODE_CHANNEL_DATA_RECV frame carrying [appPayload] under
/// [dataType] on [channelIndex].
Uint8List _channelDataFrame({
  required int dataType,
  required Uint8List appPayload,
  int channelIndex = 0,
  int pathLen = outPathUnknown,
}) {
  return Uint8List.fromList([
    respCodeChannelDataRecv,
    40, // snr
    0,
    0,
    channelIndex,
    pathLen,
    dataType & 0xFF,
    (dataType >> 8) & 0xFF,
    appPayload.length,
    ...appPayload,
  ]);
}

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';

Uint8List _v3AppPayload({String sender = 'Zach'}) {
  return encodeMcoimgAppPayload(
    senderName: sender,
    version: McoimgVersion.v3,
    body: MCOImageV3Codec.bodyFromText(_coffeeV3),
  );
}

/// `[nameLen][name][subtypeVersion][body]` without codec validation.
Uint8List _rawEnvelope(String sender, int subtypeVersion, List<int> body) {
  final name = sender.codeUnits;
  return Uint8List.fromList([name.length, ...name, subtypeVersion, ...body]);
}

/// Review radio whose offline queue is [queue], so tests control exactly what
/// each CMD_SYNC_NEXT_MESSAGE returns, and which counts those requests.
class _QueueRadio extends ReviewRadio {
  _QueueRadio({this.afterHandle})
    : super(
        scheduledMessageInterval: const Duration(hours: 1),
        ackDelay: const Duration(milliseconds: 50),
        replyDelay: const Duration(hours: 1),
      );

  final void Function(_QueueRadio radio, Uint8List frame)? afterHandle;
  final List<Uint8List> queue = [];
  int syncRequests = 0;

  @override
  void handle(Uint8List frame) {
    if (frame.isNotEmpty && frame[0] == cmdSyncNextMessage) {
      syncRequests++;
      emitForTest(
        queue.isEmpty ? ReviewFrames.noMoreMessages() : queue.removeAt(0),
      );
      return;
    }
    super.handle(frame);
    afterHandle?.call(this, frame);
  }
}

late MeshCoreConnector _connector;
late MessageFilterService _filter;
final List<McoimgIncomingChannelData> _received = [];
final Set<String> _seenBodies = {};
final List<String> _clearedChannels = [];

Future<_QueueRadio> _connect([_QueueRadio? radio]) async {
  final r = radio ?? _QueueRadio();
  _connector.reviewRadioFactoryForTest = () => r;
  await _connector.connectReview();
  addTearDown(_connector.disconnect);
  await _waitFor(() => _connector.channelMapConfirmed);
  await _waitFor(() => !_connector.isSyncingQueuedMessages);
  return r;
}

Channel _channelAt(int slot) =>
    _connector.channels.firstWhere((c) => c.index == slot);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    _filter = MessageFilterService();
    await _filter.load();
    await _filter.addRule(
      FilterRule(
        id: MessageFilterService.newRuleId(),
        pattern: 'Blocked',
        field: FilterRuleField.sender,
        match: FilterRuleMatch.exact,
      ),
    );
    _connector = MeshCoreConnector();
    final retryService = MessageRetryService();
    _connector.initialize(
      retryService: retryService,
      pathHistoryService: PathHistoryService(StorageService()),
      messageFilterService: _filter,
      // Stands in for McoimgMessageStore.addIncoming: new unless the same
      // body was already seen on this channel.
      onMcoimgChannelData: (data) {
        _received.add(data);
        return _seenBodies.add(
          '${data.channelId}:${data.envelope.body.join(',')}',
        );
      },
      onChannelStorageCleared: (channelId) async =>
          _clearedChannels.add(channelId),
    );
    addTearDown(() {
      _connector.dispose();
      retryService.dispose();
      _filter.dispose();
    });
  });

  setUp(() {
    _received.clear();
    _seenBodies.clear();
    _clearedChannels.clear();
  });

  test(
    'response 27 with dataType 0x0120 dispatches to the MCOimg handler',
    () async {
      await _connect();
      _connector.handleFrameForTest(
        _channelDataFrame(
          dataType: mcoimgAppDataType,
          appPayload: _v3AppPayload(),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(_received, hasLength(1));
      expect(_received.single.senderName, 'Zach');
      expect(_received.single.version, McoimgVersion.v3);
      expect(
        const McoimgCodecService().decodeChannelEnvelope(
          _received.single.envelope,
        ),
        isA<McoimgRasterResult>(),
      );
    },
  );

  test('the frame path-length byte and SNR reach the image', () async {
    await _connect();
    _connector.handleFrameForTest(
      _channelDataFrame(
        dataType: mcoimgAppDataType,
        appPayload: _v3AppPayload(),
        pathLen: 0x42, // 2-byte hashes, 2 hops
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(_received.single.pathLenByte, 0x42);
    expect(_received.single.snrRaw, 40);
  });

  test('a non-image subtype in 0x0120 is not delivered as MCOimg', () async {
    await _connect();
    // MCMP subtype 0x20, body any bytes.
    final payload = Uint8List.fromList([4, 0x5A, 0x61, 0x63, 0x68, 0x20, 1]);
    _connector.handleFrameForTest(
      _channelDataFrame(dataType: mcoimgAppDataType, appPayload: payload),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(_received, isEmpty);
  });

  test('an unknown image version is delivered so it can be shown as '
      'unsupported', () async {
    await _connect();
    _connector.handleFrameForTest(
      _channelDataFrame(
        dataType: mcoimgAppDataType,
        appPayload: _rawEnvelope('Zach', 0x19, [1, 2, 3]),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(_received, hasLength(1));
    expect(
      _received.single.envelope.dispatch,
      McoimgChannelDispatch.unsupportedImageVersion,
    );
  });

  test('AEIC dataType is not delivered to the MCOimg handler', () async {
    await _connect();
    final payload = Uint8List.fromList([4, 0x5A, 0x61, 0x63, 0x68, 0x13, 1]);
    _connector.handleFrameForTest(
      _channelDataFrame(dataType: dataTypeAeicImage, appPayload: payload),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(_received, isEmpty);
  });

  test('decode of the delivered envelope yields a 16x16 raster', () {
    final envelope = decodeMcoimgEnvelope(_v3AppPayload())!;
    final result = const McoimgCodecService().decodeChannelEnvelope(envelope);
    expect(result, isA<McoimgRasterResult>());
    final raster = result as McoimgRasterResult;
    expect(raster.image.width, 16);
    expect(raster.image.height, 16);
  });

  group('unread and filtering', () {
    test(
      'a new binary image counts as unread once; its echo does not',
      () async {
        await _connect();
        final channel = _channelAt(2);
        final before = channel.unreadCount;
        final frame = _channelDataFrame(
          dataType: mcoimgAppDataType,
          appPayload: _v3AppPayload(sender: 'Ann'),
          channelIndex: 2,
        );
        _connector.handleFrameForTest(frame);
        _connector.handleFrameForTest(frame);
        await Future<void>.delayed(const Duration(milliseconds: 50));
        expect(_received, hasLength(2));
        expect(channel.unreadCount, before + 1);
        // No synthetic text message enters the channel history.
        expect(
          _connector
              .getChannelMessages(channel)
              .where((m) => m.senderName == 'Ann'),
          isEmpty,
        );
      },
    );

    test('a sender rule on the claimed name hides the image from unread '
        'counts', () async {
      await _connect();
      final channel = _channelAt(2);
      final before = channel.unreadCount;
      _connector.handleFrameForTest(
        _channelDataFrame(
          dataType: mcoimgAppDataType,
          appPayload: _v3AppPayload(sender: 'Blocked'),
          channelIndex: 2,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(_received, hasLength(1));
      expect(channel.unreadCount, before);
      expect(_connector.isMcoimgImageHidden(2, 'Blocked'), isTrue);
      expect(_connector.isMcoimgImageHidden(2, 'Ann'), isFalse);
    });
  });

  test('clearing a channel chat also clears its binary images', () async {
    await _connect();
    final channel = _channelAt(2);
    expect(channel.storageId, isNotNull);
    _connector.clearMessagesForChannel(2);
    await pumpEventQueue();
    expect(_clearedChannels, [channel.storageId]);
  });

  group('queued-message sync', () {
    test('response 27 advances the queue exactly once per frame, whatever '
        'it carries', () async {
      final radio = await _connect();
      final frames = <Uint8List>[
        // Valid MCOimg.
        _channelDataFrame(
          dataType: mcoimgAppDataType,
          appPayload: _v3AppPayload(sender: 'Queued'),
          channelIndex: 1,
        ),
        // Malformed MCOimg v3 body.
        _channelDataFrame(
          dataType: mcoimgAppDataType,
          appPayload: _rawEnvelope('Bad', 0x13, [0xFF, 0x00, 0x7A]),
          channelIndex: 1,
        ),
        // Malformed envelope (name length past the end).
        _channelDataFrame(
          dataType: mcoimgAppDataType,
          appPayload: Uint8List.fromList([40, 0x41]),
          channelIndex: 1,
        ),
        // Unknown 0x0120 subtype.
        _channelDataFrame(
          dataType: mcoimgAppDataType,
          appPayload: _rawEnvelope('Sub', 0x20, [1, 2]),
          channelIndex: 1,
        ),
        // Unknown image version.
        _channelDataFrame(
          dataType: mcoimgAppDataType,
          appPayload: _rawEnvelope('Future', 0x17, [1, 2]),
          channelIndex: 1,
        ),
        // AEIC with image messages disabled.
        _channelDataFrame(
          dataType: dataTypeAeicImage,
          appPayload: Uint8List.fromList([1, 2, 3, 4]),
          channelIndex: 1,
        ),
        // Chess / game packets.
        _channelDataFrame(
          dataType: meshcoreOpenDataType,
          appPayload: Uint8List.fromList([1, 2, 3]),
          channelIndex: 1,
        ),
        // Some other application.
        _channelDataFrame(
          dataType: 0x7777,
          appPayload: Uint8List.fromList([9]),
          channelIndex: 1,
        ),
      ];
      radio.queue.addAll(frames);
      final before = radio.syncRequests;
      radio.emitForTest(ReviewFrames.msgWaiting());
      await _waitFor(
        () => radio.queue.isEmpty && !_connector.isSyncingQueuedMessages,
      );
      // Anything still in flight (a double advance, or a timeout retry).
      await Future<void>.delayed(const Duration(milliseconds: 200));
      // One request per queued frame, plus the one answered "no more".
      expect(radio.syncRequests - before, frames.length + 1);
      // Image subtypes reach the store, which drops the malformed body.
      expect(_received.map((d) => d.senderName), ['Queued', 'Bad', 'Future']);
    });

    test('a frame that arrives before the slot map is delivered once, after '
        'the map', () async {
      final radio = _QueueRadio(
        afterHandle: (radio, frame) {
          if (frame[0] == cmdAppStart) {
            radio.emitForTest(
              _channelDataFrame(
                dataType: mcoimgAppDataType,
                appPayload: _v3AppPayload(sender: 'Early'),
                channelIndex: 1,
              ),
            );
          }
        },
      );
      await _connect(radio);
      await _waitFor(() => _received.isNotEmpty);
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(_received.map((d) => d.senderName), ['Early']);
      expect(_received.single.channelId, _connector.channelIdForSlot(1));
    });
  });
}
