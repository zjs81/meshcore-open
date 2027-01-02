// Longer than _waitFor, whose message says what did not happen.
@Timeout(Duration(minutes: 3))
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Address of a companion that runs the real MeshCore firmware, set by
/// scripts/test_real_firmware.sh.
final _endpoint = Platform.environment['MESHCORE_TEST_NODE'];

Future<void> _waitFor(String what, bool Function() condition) async {
  final end = DateTime.now().add(const Duration(seconds: 60));
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for $what');
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
}

/// The network of test/firmware/network.json: the app is connected to Alice,
/// Bob is another companion and Relay a repeater.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group(
    'real firmware',
    skip: _endpoint == null ? 'needs scripts/test_real_firmware.sh' : null,
    () {
      late MeshCoreConnector connector;

      Contact? contact(String name) =>
          connector.contacts.where((c) => c.name == name).firstOrNull;

      Future<void> connect() {
        final address = Uri.parse('tcp://${_endpoint!}');
        return connector.connectTcp(host: address.host, port: address.port);
      }

      setUpAll(() async {
        SharedPreferences.setMockInitialValues({});
        PrefsManager.reset();
        await PrefsManager.initialize();
        connector = MeshCoreConnector();
        final retryService = MessageRetryService();
        connector.initialize(
          retryService: retryService,
          pathHistoryService: PathHistoryService(StorageService()),
        );
        await connect();
        addTearDown(() async {
          await connector.disconnect();
          connector.dispose();
          retryService.dispose();
        });
      });

      test('connects and reads the node', () async {
        await _waitFor('channels', () => connector.channelMapConfirmed);
        expect(connector.isConnected, isTrue);
        expect(connector.selfName, 'Alice');
        expect(connector.selfPublicKeyHex, hasLength(64));
        expect(connector.firmwareVersionString, isNotEmpty);
        expect(connector.channels.where((c) => !c.isEmpty), isNotEmpty);
      });

      test('learns the other nodes from their adverts', () async {
        await _waitFor('the advert of Bob', () => contact('Bob') != null);
        await _waitFor('the advert of Relay', () => contact('Relay') != null);
        expect(contact('Bob')!.type, advTypeChat);
        expect(contact('Relay')!.type, advTypeRepeater);
      });

      test('a direct message is confirmed by the other node', () async {
        await _waitFor('the advert of Bob', () => contact('Bob') != null);
        final bob = contact('Bob')!;
        // Bob can only read and confirm messages of nodes he knows.
        await connector.sendSelfAdvert();
        await connector.sendMessage(bob, 'Hello Bob, grüße 👋');
        await _waitFor(
          'the ACK',
          () =>
              connector.getMessages(bob).last.status == MessageStatus.delivered,
        );
      });

      test('receives a channel message', () async {
        final public = connector.channels.firstWhere((c) => !c.isEmpty);
        await _waitFor(
          'the message of Bob',
          () => connector
              .getChannelMessages(public)
              .any((m) => m.senderName == 'Bob' && m.text == 'hello from Bob'),
        );
      });

      test('logs in to the repeater', () async {
        await _waitFor('the advert of Relay', () => contact('Relay') != null);
        final relay = contact('Relay')!;
        final replies = <int>[];
        final subscription = connector.receivedFrames.listen(
          (frame) => replies.add(frame[0]),
        );
        addTearDown(subscription.cancel);
        // The password of a repeater that has just been flashed.
        await connector.sendFrame(
          buildSendLoginFrame(relay.publicKey, 'password'),
        );
        await _waitFor(
          'the login',
          () => replies.contains(pushCodeLoginSuccess),
        );
      });

      test('keeps contacts and messages after reconnecting', () async {
        await _waitFor('the advert of Bob', () => contact('Bob') != null);
        final bob = contact('Bob')!;
        final before = connector.getMessages(bob).map((m) => m.text).toList();
        await connector.disconnect();
        expect(connector.isConnected, isFalse);
        await connect();
        await _waitFor('channels', () => connector.channelMapConfirmed);
        await _waitFor('the contacts', () => contact('Bob') != null);
        // The stored messages load after the contact is there.
        await _waitFor(
          'the messages',
          () => connector.getMessages(bob).length >= before.length,
        );
        expect(connector.getMessages(bob).map((m) => m.text), before);
        expect(before, isNotEmpty);
      });
    },
  );
}
