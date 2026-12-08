import '../../connector/meshcore_connector.dart';
import '../../models/channel.dart';
import '../../models/contact.dart';
import '../../models/mcoimg/mcoimg_encoding_candidate.dart';
import 'mcoimg_message_store.dart';
import 'mcoimg_transport.dart';

/// Thrown when a candidate does not fit its transport budget.
class McoimgOversizeException implements Exception {
  final McoimgEncodingCandidate candidate;

  const McoimgOversizeException(this.candidate);

  @override
  String toString() =>
      'MCOimg does not fit: ${candidate.onTransportSize} / '
      '${candidate.budget} bytes';
}

/// Final send boundary. Re-validates [McoimgEncodingCandidate.fits] before
/// touching the radio, then emits exactly ONE application datagram or text
/// message through the existing connector. It never fragments, adds parity or
/// silently falls back to a second transport after an ambiguous result.
class McoimgSendService {
  McoimgSendService({required this.connector, this.store});

  final MeshCoreConnector connector;
  final McoimgMessageStore? store;

  /// Sends a binary channel image as a single GRP_DATA packet.
  Future<bool> sendBinaryChannel({
    required McoimgEncodingCandidate candidate,
    required Channel channel,
  }) async {
    if (candidate.transport.isText) {
      throw ArgumentError('Candidate is not a binary-channel candidate');
    }
    if (!candidate.fits) throw McoimgOversizeException(candidate);
    final payload = candidate.appPayload;
    if (payload == null) {
      throw StateError('Binary candidate has no application payload');
    }
    final sent = await connector.sendMcoimgChannelData(
      channelIndex: channel.index,
      payload: payload,
    );
    if (sent) {
      final rowId = store
          ?.addOutgoing(
            channelId: channel.storageId ?? 'slot:${channel.index}',
            channelIndex: channel.index,
            senderName: connector.selfName ?? '',
            payload: payload,
            version: candidate.version,
            status: McoimgMessageStatus.pending,
          )
          ?.rowId;
      if (rowId != null) {
        store?.markOutgoingStatus(rowId, McoimgMessageStatus.sent);
      }
    }
    return sent;
  }

  /// Sends a text image token on a channel (binary fallback).
  Future<void> sendTextChannel({
    required McoimgEncodingCandidate candidate,
    required Channel channel,
  }) async {
    if (!candidate.fits) throw McoimgOversizeException(candidate);
    final token = candidate.textToken;
    if (token == null) {
      throw StateError('Text candidate has no token');
    }
    await connector.sendChannelMessage(channel, token);
  }

  /// Sends a text image token as a direct message.
  Future<void> sendTextDirect({
    required McoimgEncodingCandidate candidate,
    required Contact contact,
  }) async {
    if (!candidate.fits) throw McoimgOversizeException(candidate);
    final token = candidate.textToken;
    if (token == null) {
      throw StateError('Text candidate has no token');
    }
    await connector.sendMessage(contact, token);
  }
}
