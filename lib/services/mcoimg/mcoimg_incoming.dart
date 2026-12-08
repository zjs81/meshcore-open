import 'mcoimg_transport.dart';

/// A parsed MCOimg channel-data frame delivered by the connector.
///
/// The envelope sender name is a claimed display name, not a public-key
/// authenticated identity.
class McoimgIncomingChannelData {
  final int channelIndex;

  /// Canonical channel identity for the slot, if the slot map is known.
  final String? channelId;

  /// Raw signal-to-noise value reported by the radio for this frame.
  final int? snrRaw;

  /// Packed path-length byte from the frame: 0xFF for a direct/known path,
  /// otherwise hash width (top 2 bits) and flood hop count (low 6 bits).
  final int? pathLenByte;

  final String senderName;
  final McoimgEnvelope envelope;
  final DateTime receivedAt;

  const McoimgIncomingChannelData({
    required this.channelIndex,
    required this.channelId,
    required this.snrRaw,
    this.pathLenByte,
    required this.senderName,
    required this.envelope,
    required this.receivedAt,
  });

  McoimgVersion? get version => envelope.imageVersion;
}
