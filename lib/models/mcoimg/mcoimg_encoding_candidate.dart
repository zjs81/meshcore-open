import 'dart:typed_data';

import '../../services/mcoimg/mcoimg_transport.dart';
import 'mcoimg_message.dart';

/// Connection state an MCOimg candidate is measured against: the transport,
/// the sender name that goes on the wire, the budgets and the radio/route
/// details used for the airtime estimate. Two equal contexts give the same
/// candidates, so the preview rebuilds only when this changes.
class McoimgSendContext {
  final McoimgTransportKind transport;
  final bool connected;

  /// Radio name, or null while it is unknown.
  final String? senderName;

  /// Text budget for [transport] (channel or DM text); unused for binary.
  final int textBudgetBytes;

  /// Binary channel app-payload limit.
  final int binaryLimit;

  final int? spreadingFactor;
  final int? bandwidthHz;
  final int? codingRate;

  /// Whether the flood carries region transport codes.
  final bool scoped;

  /// Path bytes on a direct DM route.
  final int pathBytes;

  const McoimgSendContext({
    required this.transport,
    required this.connected,
    required this.senderName,
    required this.textBudgetBytes,
    this.binaryLimit = mcoimgEffectiveChannelDataLimit,
    this.spreadingFactor,
    this.bandwidthHz,
    this.codingRate,
    this.scoped = false,
    this.pathBytes = 0,
  });

  bool get senderKnown => senderName != null && senderName!.isNotEmpty;

  /// Binary sends put the name on the wire, so they wait until it is known.
  bool get canSend => connected && (!transport.isBinary || senderKnown);

  @override
  bool operator ==(Object other) =>
      other is McoimgSendContext &&
      other.transport == transport &&
      other.connected == connected &&
      other.senderName == senderName &&
      other.textBudgetBytes == textBudgetBytes &&
      other.binaryLimit == binaryLimit &&
      other.spreadingFactor == spreadingFactor &&
      other.bandwidthHz == bandwidthHz &&
      other.codingRate == codingRate &&
      other.scoped == scoped &&
      other.pathBytes == pathBytes;

  @override
  int get hashCode => Object.hash(
    transport,
    connected,
    senderName,
    textBudgetBytes,
    binaryLimit,
    spreadingFactor,
    bandwidthHz,
    codingRate,
    scoped,
    pathBytes,
  );
}

/// One concrete, encodable MCOimg representation for a chosen transport.
///
/// A candidate is self-contained: it carries the exact bytes it will put on the
/// wire ([appPayload] for binary, [textToken] for text), the budget it was
/// measured against, and the receiver preview produced by decoding those exact
/// bytes. The codec service never sends; the send service re-validates the
/// size against the current connection before sending.
class McoimgEncodingCandidate {
  final McoimgVersion version;
  final McoimgTransportKind transport;

  /// Canonical body (nonce included), before envelope/base91 framing.
  final Uint8List body;

  /// `subtypeVersion | body` for binary transport (what the chat stores; the
  /// sender-name prefix is added at send time), or null for text transport.
  final Uint8List? appPayload;

  /// Exact text token (`im3:`/`im4:` + Base91 body), or null for binary.
  final String? textToken;

  /// Bytes this candidate costs on the selected transport: the full app
  /// payload (sender-name prefix included) for binary, UTF-8 token length for
  /// text.
  final int onTransportSize;

  /// Budget the transport offers for this payload.
  final int budget;

  /// Estimated local one-packet airtime, null when radio params are unknown.
  final Duration? airtime;

  /// Estimated on-air bytes of the single packet.
  final int wireBytes;

  /// Receiver preview produced by decoding exactly [body].
  final McoimgDecodeResult preview;

  /// Whether conversion preserved the intended raster pixels or vector
  /// document semantics.
  final bool equivalent;

  /// A v3 raster made by flattening lines, shapes and text into pixels. Only
  /// sent when the user picks it explicitly.
  final bool flattened;

  const McoimgEncodingCandidate({
    required this.version,
    required this.transport,
    required this.body,
    required this.appPayload,
    required this.textToken,
    required this.onTransportSize,
    required this.budget,
    required this.airtime,
    required this.wireBytes,
    required this.preview,
    this.equivalent = true,
    this.flattened = false,
  });

  bool get fits => onTransportSize <= budget;

  int get overage => onTransportSize > budget ? onTransportSize - budget : 0;

  /// The exact bytes decode back to an image.
  bool get previewDecodes => preview.isRenderable;

  /// Fits one packet and passed the decode round trip.
  bool get canSend => fits && previewDecodes;
}
