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

  final String senderName;
  final McoimgEnvelope envelope;
  final DateTime receivedAt;

  const McoimgIncomingChannelData({
    required this.channelIndex,
    required this.channelId,
    required this.snrRaw,
    required this.senderName,
    required this.envelope,
    required this.receivedAt,
  });

  McoimgVersion? get version => envelope.imageVersion;
}
