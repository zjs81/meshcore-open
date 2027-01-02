import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/contact_message_event.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/utils/app_logger.dart';

/// Lifecycle of the WebSocket event server, mirrored on the MCP server's
/// status enum so the settings UI can show a live indicator.
enum WsServerStatus { stopped, starting, running, error }

/// A lightweight, bidirectional event bridge over a plain WebSocket.
///
/// The meshcore app is inherently event-driven (packets arrive, adverts bubble
/// up, nodes change), but MCP is request/response and the webhook is one-way.
/// This service exposes that firehose as a persistent socket so an interface
/// application can *subscribe* to live events and *push* commands back — the
/// reactive primitive MCP+webhook can't provide.
///
/// It binds loopback only (127.0.0.1) so it is not exposed to the LAN.
///
/// Events pushed TO clients (JSON, one object per frame):
///   { "type": "packet", "code": &lt;int&gt;, "hex": "&lt;frame bytes as hex&gt;" }
///   { "type": "advert", "hex": "..." }
///   { "type": "channel_message", "hex": "..." }
///   { "type": "contact_message", "text": "...", "pubKeyHex": "..." }
///   { "type": "contacts", "contacts": [ {pubKeyHex, name, type, ...} ] }
///   { "type": "channels", "channels": [ {index, name, unreadCount, scope, ...} ] }
///   { "type": "channel_messages", "channelIndex": &lt;int&gt;,
///       "messages": [ {text, timestamp, isOutgoing, status, senderName, senderKeyHex} ] }
///   { "type": "channel_region", "channelIndex": &lt;int&gt;, "scope": "..." }
///   { "type": "state", "reason": "contacts|messages|..." }
///
/// Commands accepted FROM clients (JSON):
///   { "cmd": "send_channel_message", "channelIndex": &lt;int&gt;, "text": "...",
///     "scope": "..."? }            // optional scope = flood scope for this send only
///   { "cmd": "send_contact_message", "pubKeyHex": "...", "text": "..." }
///   { "cmd": "request_contacts" }
///   { "cmd": "request_channels" }
///   { "cmd": "request_contact_messages", "pubKeyHex": "..." }
///   { "cmd": "request_channel_messages", "channelIndex": &lt;int&gt; }
///   { "cmd": "request_channel_region", "channelIndex": &lt;int&gt; }
///   { "cmd": "set_channel_region", "channelIndex": &lt;int&gt;, "scope": "..." }
///   { "cmd": "ping" }
///
/// The "scope" field maps to the MeshCore firmware flood scope (CMD_SET_FLOOD_SCOPE):
/// a channel (or a one-off send) can be restricted to a region so the radio only
/// floods within that scope. `set_channel_region` persists the channel's scope;
/// a `scope` on `send_channel_message` overrides it for a single transmission
/// without changing the stored value.
///
/// Server replies with an "ack" (or "error") event.
class WebSocketEventService extends ChangeNotifier {
  static const String host = '127.0.0.1';
  static const int defaultPort = 8081;

  final MeshCoreConnector connector;

  HttpServer? _server;
  final Set<WebSocket> _clients = {};
  int? _port;
  String? _apiKey;

  WsServerStatus _status = WsServerStatus.stopped;
  String? _errorMessage;

  StreamSubscription<Uint8List>? _frameSub;
  StreamSubscription<ContactMessageEvent>? _msgSub;
  VoidCallback? _connectorListener;

  WebSocketEventService(this.connector);

  int? get port => _port;
  bool get isRunning => _server != null;
  WsServerStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String? get apiKey => _apiKey;

  /// Starts the WebSocket server. Always binds to loopback (never exposed to
  /// the LAN); every client must present the API key — either as a
  /// `?key=<apiKey>` query parameter or an `Authorization: Bearer <apiKey>`
  /// header — or its upgrade request is rejected with 401. Safe to call once
  /// at startup; a bind failure is reported via the return value rather than
  /// thrown.
  Future<int?> start({int port = defaultPort, required String apiKey}) async {
    if (_server != null) return _port;
    _status = WsServerStatus.starting;
    _errorMessage = null;
    notifyListeners();
    try {
      _apiKey = apiKey;
      _server = await HttpServer.bind(host, port);
      _port = _server!.port;
      _server!.listen(_onRequest);
      _frameSub = connector.receivedFrames.listen(_onFrame);
      _msgSub = connector.contactMessageAdded.listen(_onContactMessage);
      _connectorListener = () {
        _broadcast({'type': 'state', 'reason': 'change'});
        _emitContacts();
        _emitChannels();
      };
      connector.addListener(_connectorListener!);
      _status = WsServerStatus.running;
      notifyListeners();
      appLogger.info('WebSocketEventService listening on ws://$host:$_port',
          tag: 'WS');
      return _port;
    } catch (e, st) {
      appLogger.error('WebSocketEventService failed to start: $e\n$st',
          tag: 'WS');
      _errorMessage = '$e';
      await stop();
      _status = WsServerStatus.error;
      notifyListeners();
      return null;
    }
  }

  /// Handles an incoming HTTP request: only websocket upgrades carrying the
  /// correct API key are upgraded; everything else gets a bare 401/404.
  void _onRequest(HttpRequest request) async {
    if (!WebSocketTransformer.isUpgradeRequest(request)) {
      request.response.statusCode = HttpStatus.notFound;
      await request.response.close();
      return;
    }
    final presented =
        request.uri.queryParameters['key'] ??
        _bearerToken(request.headers.value(HttpHeaders.authorizationHeader));
    if (_apiKey == null ||
        _apiKey!.isEmpty ||
        presented == null ||
        presented != _apiKey) {
      appLogger.error(
          'WS connection rejected: bad or missing API key from '
          '${request.connectionInfo?.remoteAddress}', tag: 'WS');
      request.response.statusCode = HttpStatus.unauthorized;
      await request.response.close();
      return;
    }
    final socket = await WebSocketTransformer.upgrade(request);
    _onClient(socket);
  }

  String? _bearerToken(String? header) {
    if (header == null) return null;
    final m = RegExp(r'^Bearer\s+(.+)$', caseSensitive: false)
        .firstMatch(header.trim());
    return m?.group(1)?.trim();
  }

  Future<void> stop() async {
    _frameSub?.cancel();
    _frameSub = null;
    _msgSub?.cancel();
    _msgSub = null;
    if (_connectorListener != null) {
      connector.removeListener(_connectorListener!);
      _connectorListener = null;
    }
    for (final c in _clients.toList()) {
      await c.close();
    }
    _clients.clear();
    await _server?.close(force: true);
    _server = null;
    _port = null;
    _apiKey = null;
    _status = WsServerStatus.stopped;
    notifyListeners();
  }

  void _onClient(WebSocket socket) {
    _clients.add(socket);
    socket.done.then((_) => _clients.remove(socket));
    socket.listen(
      (data) => _onCommand(socket, data),
      onDone: () => _clients.remove(socket),
      onError: (_) => _clients.remove(socket),
    );
    // Send the current roster after the socket is in its message-handling
    // state, so the frames aren't dropped before the client can read them.
    // A freshly-connected interface app thus gets contacts + channels without
    // waiting for the next change.
    _send(socket, _contactsPayload());
    _send(socket, _channelsPayload());
  }

  void _onFrame(Uint8List frame) {
    if (frame.isEmpty) return;
    final code = frame[0];
    if (code == respCodeChannelInfo || code == respCodePrivateKey) {
      return;
    }
    final hex = _toHex(frame);
    final type = switch (code) {
      respCodeChannelMsgRecv || respCodeChannelMsgRecvV3 => 'channel_message',
      pushCodeNewAdvert => 'advert',
      _ => 'packet',
    };
    _broadcast({'type': type, 'code': code, 'hex': hex});
  }

  /// Broadcast a parsed contact DM. Sourced from the connector's own message
  /// pipeline (the same one the app UI uses) so the text is correct for every
  /// firmware frame variant — we don't re-decode raw frames here.
  ///
  /// Only INBOUND (received) messages are forwarded. The host's own outbound
  /// moves are echoed back by MeshCore and would otherwise arrive as a fake
  /// "opponent" move; the interface app already knows its own moves, so we drop
  /// them here. `dir` is included so the client can defend against echoes too.
  void _onContactMessage(ContactMessageEvent ev) {
    if (ev.message.isOutgoing) return; // never re-broadcast our own sends
    final text = ev.message.text;
    if (text.isEmpty) return;
    _broadcast({
      'type': 'contact_message',
      'text': text,
      'pubKeyHex': ev.contactPublicKeyHex,
      'dir': 'in',
    });
  }

  void _onCommand(WebSocket socket, dynamic data) {
    try {
      final msg = jsonDecode(data as String) as Map<String, dynamic>;
      final cmd = msg['cmd'] as String?;
      if ((cmd == 'send_channel_message' || cmd == 'send_contact_message') &&
          !connector.isConnected) {
        _send(socket, {
          'type': 'error',
          'cmd': cmd,
          'reason': 'radio_not_connected',
        });
        return;
      }
      switch (cmd) {
        case 'ping':
          _send(socket, {'type': 'ack', 'cmd': 'ping'});
        case 'request_contacts':
          _send(socket, _contactsPayload());
        case 'request_channels':
          _send(socket, _channelsPayload());
        case 'request_contact_messages':
          _handleRequestContactMessages(socket, msg);
        case 'request_channel_messages':
          _handleRequestChannelMessages(socket, msg);
        case 'request_channel_region':
          _handleRequestChannelRegion(socket, msg);
        case 'set_channel_region':
          _handleSetChannelRegion(socket, msg);
        case 'send_channel_message':
          _handleSendChannel(socket, msg);
        case 'send_contact_message':
          _handleSendContact(socket, msg);
        default:
          _send(socket,
              {'type': 'error', 'cmd': cmd, 'reason': 'unknown_cmd'});
      }
    } catch (e) {
      _send(socket, {'type': 'error', 'reason': 'bad_json', 'detail': '$e'});
    }
  }

  void _handleSendChannel(WebSocket socket, Map<String, dynamic> msg) {
    final index = msg['channelIndex'];
    final text = msg['text'] as String?;
    if (index is! int || text == null || text.isEmpty) {
      _send(socket, {'type': 'error', 'cmd': 'send_channel_message',
        'reason': 'bad_args'});
      return;
    }
    final channel = connector.channels
        .where((c) => c.index == index)
        .firstOrNull;
    if (channel == null) {
      _send(socket, {'type': 'error', 'cmd': 'send_channel_message',
        'reason': 'no_such_channel'});
      return;
    }
    // An optional 'scope' sets the flood scope for just this transmission
    // (the channel's stored region is left untouched).
    final scope = msg['scope'] as String?;
    unawaited(connector
        .sendChannelMessage(channel, text, region: scope)
        .then((_) => _send(socket,
            {'type': 'ack', 'cmd': 'send_channel_message'})));
  }

  void _handleSetChannelRegion(WebSocket socket, Map<String, dynamic> msg) {
    final index = msg['channelIndex'];
    final scope = msg['scope'] as String?;
    if (index is! int || scope == null) {
      _send(socket, {'type': 'error', 'cmd': 'set_channel_region',
        'reason': 'bad_args'});
      return;
    }
    final channel = connector.channels
        .where((c) => c.index == index)
        .firstOrNull;
    if (channel == null) {
      _send(socket, {'type': 'error', 'cmd': 'set_channel_region',
        'reason': 'no_such_channel'});
      return;
    }
    unawaited(connector.setChannelRegion(index, scope).then(
      (_) => _send(socket, {'type': 'ack', 'cmd': 'set_channel_region'}),
    ));
  }

  void _handleRequestChannelRegion(WebSocket socket, Map<String, dynamic> msg) {
    final index = msg['channelIndex'];
    if (index is! int) {
      _send(socket, {'type': 'error', 'cmd': 'request_channel_region',
        'reason': 'bad_args'});
      return;
    }
    final channel = connector.channels
        .where((c) => c.index == index)
        .firstOrNull;
    if (channel == null) {
      _send(socket, {'type': 'error', 'cmd': 'request_channel_region',
        'reason': 'no_such_channel'});
      return;
    }
    _send(socket, {
      'type': 'channel_region',
      'channelIndex': index,
      'scope': connector.getChannelRegion(index),
    });
  }

  void _handleSendContact(WebSocket socket, Map<String, dynamic> msg) {
    final pubKeyHex = msg['pubKeyHex'] as String?;
    final text = msg['text'] as String?;
    if (pubKeyHex == null || text == null || text.isEmpty) {
      _send(socket, {'type': 'error', 'cmd': 'send_contact_message',
        'reason': 'bad_args'});
      return;
    }
    final contact = connector.allContactsUnfiltered
        .where((c) => c.publicKeyHex == pubKeyHex)
        .firstOrNull;
    if (contact == null) {
      _send(socket, {'type': 'error', 'cmd': 'send_contact_message',
        'reason': 'no_such_contact'});
      return;
    }
    unawaited(connector.sendMessage(contact, text).then(
      (_) => _send(socket, {'type': 'ack', 'cmd': 'send_contact_message'}),
    ));
  }

  void _handleRequestContactMessages(WebSocket socket, Map<String, dynamic> msg) {
    final pubKeyHex = msg['pubKeyHex'] as String?;
    if (pubKeyHex == null || pubKeyHex.isEmpty) {
      _send(socket, {'type': 'error', 'cmd': 'request_contact_messages',
        'reason': 'bad_args'});
      return;
    }
    final contact = connector.allContactsUnfiltered
        .where((c) => c.publicKeyHex == pubKeyHex)
        .firstOrNull;
    if (contact == null) {
      _send(socket, {'type': 'error', 'cmd': 'request_contact_messages',
        'reason': 'no_such_contact'});
      return;
    }
    _send(socket, _contactMessagesPayload(contact));
  }

  void _handleRequestChannelMessages(WebSocket socket, Map<String, dynamic> msg) {
    final index = msg['channelIndex'];
    if (index is! int) {
      _send(socket, {'type': 'error', 'cmd': 'request_channel_messages',
        'reason': 'bad_args'});
      return;
    }
    final channel = connector.channels
        .where((c) => c.index == index)
        .firstOrNull;
    if (channel == null) {
      _send(socket, {'type': 'error', 'cmd': 'request_channel_messages',
        'reason': 'no_such_channel'});
      return;
    }
    _send(socket, _channelMessagesPayload(channel));
  }

  Map<String, dynamic> _contactMessagesPayload(Contact contact) => {
        'type': 'contact_messages',
        'pubKeyHex': contact.publicKeyHex,
        'messages': connector.getMessages(contact).map((m) => {
              'text': m.text,
              'timestamp': m.timestamp.toIso8601String(),
              'isOutgoing': m.isOutgoing,
              'status': m.status.name,
              'messageId': m.messageId,
              'senderKeyHex': pubKeyToHex(m.senderKey),
            }).toList(),
      };

  Map<String, dynamic> _channelMessagesPayload(Channel channel) => {
        'type': 'channel_messages',
        'channelIndex': channel.index,
        'messages': connector.getChannelMessages(channel).map((m) => {
              'text': m.text,
              'timestamp': m.timestamp.toIso8601String(),
              'isOutgoing': m.isOutgoing,
              'status': m.status.name,
              'senderName': m.senderName,
              'senderKeyHex':
                  m.senderKey != null ? pubKeyToHex(m.senderKey!) : null,
            }).toList(),
      };

  Map<String, dynamic> _contactsPayload() => {
        'type': 'contacts',
        'contacts': connector.allContactsUnfiltered.map((c) => {
              'pubKeyHex': c.publicKeyHex,
              'name': c.name,
              'type': c.typeLabelRaw,
              'pathLength': c.pathLength,
              'isActive': c.isActive,
              'lastSeen': c.lastSeen.toIso8601String(),
              'lastMessageAt': c.lastMessageAt.toIso8601String(),
            }).toList(),
      };

  Map<String, dynamic> _channelsPayload() => {
        'type': 'channels',
        'channels': connector.channels.map((ch) => {
              'index': ch.index,
              'name': ch.name,
              'unreadCount': ch.unreadCount,
              'isPublic': ch.isPublicChannel,
              'isHashtag': ch.isHashtagChannel,
              'scope': connector.getChannelRegion(ch.index),
            }).toList(),
      };

  void _emitContacts() => _broadcast(_contactsPayload());
  void _emitChannels() => _broadcast(_channelsPayload());

  void _broadcast(Map<String, dynamic> event) {
    if (_clients.isEmpty) return;
    final json = jsonEncode(event);
    for (final c in _clients) {
      c.add(json);
    }
  }

  void _send(WebSocket socket, Map<String, dynamic> event) {
    socket.add(jsonEncode(event));
  }

  String _toHex(Uint8List bytes) =>
      bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
