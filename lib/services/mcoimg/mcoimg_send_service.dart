import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import '../../connector/meshcore_connector.dart';
import '../../models/channel.dart';
import '../../models/contact.dart';
import '../../models/mcoimg/mcoimg_encoding_candidate.dart';
import 'mcoimg_codec_service.dart';
import 'mcoimg_message_store.dart';
import 'mcoimg_transport.dart';

/// Why the send service refused to transmit. Nothing went on air.
enum McoimgSendRefusal {
  /// The radio is not connected.
  disconnected,

  /// The radio name is not known yet, so the binary envelope can't be built.
  senderNameUnknown,

  /// The transport the candidate was built for is no longer the one in use.
  transportChanged,

  /// The image does not fit one packet with the current connection.
  doesNotFit,

  /// The connector reported it did not send (e.g. it disconnected first).
  notSent,
}

/// Thrown by [McoimgSendService] when it refuses to send. Nothing was sent.
class McoimgSendRefusedException implements Exception {
  final McoimgSendRefusal reason;

  const McoimgSendRefusedException(this.reason);

  @override
  String toString() => 'MCOimg not sent: ${reason.name}';
}

/// How many fresh nonces to try when the first one makes a text token one
/// byte too long.
const int mcoimgNonceAttempts = 8;

/// The [McoimgSendContext] for an image on [channel] with the connector's
/// current state. While disconnected the transport stays [whenDisconnected]
/// (binary otherwise), so the preview keeps its layout until the radio is back.
McoimgSendContext mcoimgChannelSendContext(
  MeshCoreConnector connector,
  Channel channel, {
  McoimgTransportKind? whenDisconnected,
}) {
  final connected = connector.isConnected;
  final transport = connected
      ? (connector.supportsChannelData
            ? McoimgTransportKind.channelBinary
            : McoimgTransportKind.channelText)
      : (whenDisconnected ?? McoimgTransportKind.channelBinary);
  final scoped =
      connector.getEffectiveChannelRegion(channel.index).isNotEmpty ||
      connector.channelUsesRadioDefaultScope(channel.index);
  return McoimgSendContext(
    transport: transport,
    connected: connected,
    senderName: connector.selfName,
    textBudgetBytes: mcoimgTextBudget(
      selfName: connector.selfName,
    ).budgetFor(McoimgTransportKind.channelText),
    spreadingFactor: connector.currentSf,
    bandwidthHz: connector.currentBwHz,
    codingRate: connector.currentCr,
    scoped: scoped,
  );
}

/// The [McoimgSendContext] for an image sent to [contact].
McoimgSendContext mcoimgDirectSendContext(
  MeshCoreConnector connector,
  Contact contact,
) {
  final pathBytes = contact.pathBytesForDisplay.length;
  final flood = contact.pathOverride == null
      ? contact.pathLength < 0
      : pathBytes == 0;
  return McoimgSendContext(
    transport: McoimgTransportKind.directText,
    connected: connector.isConnected,
    senderName: connector.selfName,
    textBudgetBytes: mcoimgTextBudget(
      selfName: connector.selfName,
    ).budgetFor(McoimgTransportKind.directText),
    spreadingFactor: connector.currentSf,
    bandwidthHz: connector.currentBwHz,
    codingRate: connector.currentCr,
    scoped: flood && connector.defaultFloodScopeKey != null,
    pathBytes: flood ? 0 : pathBytes,
  );
}

/// Final send boundary. Re-measures the image against the connector's
/// CURRENT state (connection, transport, sender name, budget), gives it a
/// fresh nonce, and emits exactly ONE application datagram or text message
/// through the existing connector. It never fragments, adds parity or falls
/// back to a second transport after an ambiguous result.
///
/// Refusals throw [McoimgSendRefusedException]; connector errors (command
/// ERR, timeout) propagate unchanged.
class McoimgSendService {
  McoimgSendService({required this.connector, this.store, math.Random? random})
    : _random = random ?? math.Random.secure();

  final MeshCoreConnector connector;
  final McoimgMessageStore? store;
  final math.Random _random;

  static const McoimgCodecService _codec = McoimgCodecService();

  /// Sends a binary channel image as a single GRP_DATA packet.
  Future<void> sendBinaryChannel({
    required McoimgEncodingCandidate candidate,
    required Channel channel,
  }) {
    if (!candidate.transport.isBinary) {
      throw const McoimgSendRefusedException(
        McoimgSendRefusal.transportChanged,
      );
    }
    return sendBinaryChannelBody(
      version: candidate.version,
      body: candidate.body,
      channel: channel,
    );
  }

  /// Sends [body] (e.g. a stored image being retried) as one GRP_DATA packet
  /// with a fresh nonce. Records a pending chat row first and marks it sent or
  /// failed afterwards.
  Future<void> sendBinaryChannelBody({
    required McoimgVersion version,
    required Uint8List body,
    required Channel channel,
  }) async {
    if (!connector.isConnected) {
      throw const McoimgSendRefusedException(McoimgSendRefusal.disconnected);
    }
    if (!connector.supportsChannelData) {
      throw const McoimgSendRefusedException(
        McoimgSendRefusal.transportChanged,
      );
    }
    final senderName = connector.selfName;
    if (senderName == null || senderName.isEmpty) {
      throw const McoimgSendRefusedException(
        McoimgSendRefusal.senderNameUnknown,
      );
    }
    final budget = McoimgCodecService.binaryBudgetFor(senderName);
    if (body.isEmpty || !budget.fits(body.length)) {
      throw const McoimgSendRefusedException(McoimgSendRefusal.doesNotFit);
    }
    // The nonce does not change the length, so one fresh nonce is enough. It
    // always differs from the body's current one, so a resend never has the
    // same bytes (and chat row) as the image it replaces.
    final fresh = _freshBody(version, body, channel.storageId);
    final Uint8List wire;
    try {
      wire = encodeMcoimgAppPayload(
        senderName: senderName,
        version: version,
        body: fresh,
      );
    } on FormatException {
      throw const McoimgSendRefusedException(McoimgSendRefusal.doesNotFit);
    }
    if (wire.length > budget.limit) {
      throw const McoimgSendRefusedException(McoimgSendRefusal.doesNotFit);
    }

    final channelId = channel.storageId;
    final rowId = channelId == null
        ? null
        : store
              ?.addOutgoing(
                channelId: channelId,
                channelIndex: channel.index,
                senderName: senderName,
                payload: Uint8List.fromList([version.subtypeVersion, ...fresh]),
                version: version,
                status: McoimgMessageStatus.pending,
              )
              ?.rowId;
    bool sent;
    try {
      sent = await connector.sendMcoimgChannelData(
        channelIndex: channel.index,
        payload: wire,
      );
    } catch (error) {
      if (rowId != null) {
        store?.markOutgoingStatus(
          rowId,
          error is TimeoutException
              ? McoimgMessageStatus.unconfirmed
              : McoimgMessageStatus.failed,
        );
      }
      rethrow;
    }
    if (rowId != null) {
      store?.markOutgoingStatus(
        rowId,
        sent ? McoimgMessageStatus.sent : McoimgMessageStatus.failed,
      );
    }
    if (!sent) {
      throw const McoimgSendRefusedException(McoimgSendRefusal.notSent);
    }
  }

  /// [body] with a new nonce that differs from its current one and from
  /// every nonce this image was sent with on the channel within the echo
  /// window, so receivers don't drop a deliberate resend as a repeater echo.
  /// After a bounded number of draws it settles for any nonce other than the
  /// current one; the local row is recorded either way.
  Uint8List _freshBody(
    McoimgVersion version,
    Uint8List body,
    String? channelId,
  ) {
    Uint8List draw() {
      var nonce = _random.nextInt(255);
      if (nonce >= body[0]) nonce++;
      return McoimgCodecService.withNonce(body, nonce);
    }

    var fresh = draw();
    final recorded = store;
    if (recorded == null || channelId == null) return fresh;
    for (var attempt = 0; attempt < 32; attempt++) {
      final stored = Uint8List.fromList([version.subtypeVersion, ...fresh]);
      if (!recorded.hasRecentImage(channelId: channelId, payload: stored)) {
        break;
      }
      fresh = draw();
    }
    return fresh;
  }

  /// Sends a text image token on a channel (binary fallback).
  Future<void> sendTextChannel({
    required McoimgEncodingCandidate candidate,
    required Channel channel,
  }) async {
    _requireConnected();
    if (candidate.transport != McoimgTransportKind.channelText ||
        connector.supportsChannelData) {
      throw const McoimgSendRefusedException(
        McoimgSendRefusal.transportChanged,
      );
    }
    final token = _freshToken(
      candidate,
      mcoimgTextBudget(
        selfName: connector.selfName,
      ).budgetFor(McoimgTransportKind.channelText),
    );
    await connector.sendChannelMessage(channel, token);
  }

  /// Sends a text image token as a direct message.
  Future<void> sendTextDirect({
    required McoimgEncodingCandidate candidate,
    required Contact contact,
  }) async {
    _requireConnected();
    if (candidate.transport != McoimgTransportKind.directText) {
      throw const McoimgSendRefusedException(
        McoimgSendRefusal.transportChanged,
      );
    }
    final token = _freshToken(
      candidate,
      mcoimgTextBudget(
        selfName: connector.selfName,
      ).budgetFor(McoimgTransportKind.directText),
    );
    await connector.sendMessage(contact, token);
  }

  void _requireConnected() {
    if (!connector.isConnected) {
      throw const McoimgSendRefusedException(McoimgSendRefusal.disconnected);
    }
  }

  /// A token for [candidate] with a fresh nonce that fits [budget]. Base91
  /// length can change with the nonce, so a few nonces are tried before
  /// refusing.
  String _freshToken(McoimgEncodingCandidate candidate, int budget) {
    if (candidate.body.isEmpty) {
      throw const McoimgSendRefusedException(McoimgSendRefusal.doesNotFit);
    }
    for (var attempt = 0; attempt < mcoimgNonceAttempts; attempt++) {
      final body = McoimgCodecService.withNonce(
        candidate.body,
        _random.nextInt(256),
      );
      final token = _codec.textTokenFor(candidate.version, body);
      if (mcoimgTextTokenBytes(token) <= budget) return token;
    }
    throw const McoimgSendRefusedException(McoimgSendRefusal.doesNotFit);
  }
}
