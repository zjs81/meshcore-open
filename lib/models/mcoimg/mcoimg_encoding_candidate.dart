import 'dart:typed_data';

import '../../services/mcoimg/mcoimg_transport.dart';
import 'mcoimg_message.dart';

/// One concrete, encodable MCOimg representation for a chosen transport.
///
/// A candidate is self-contained: it carries the exact bytes it will put on the
/// wire ([appPayload] for binary, [textToken] for text), the budget it was
/// measured against, and the receiver preview produced by decoding those exact
/// bytes. The codec service never sends; the send service re-validates [fits]
/// at its boundary.
class McoimgEncodingCandidate {
  final McoimgVersion version;
  final McoimgTransportKind transport;

  /// Canonical body (nonce included), before envelope/base91 framing.
  final Uint8List body;

  /// Application payload for binary transport (`subtypeVersion | body`), or
  /// null for text transport.
  final Uint8List? appPayload;

  /// Exact text token (`im3:`/`im4:` + Base91 body), or null for binary.
  final String? textToken;

  /// Bytes this candidate costs on the selected transport, excluding the
  /// companion command framing: app payload length for binary, UTF-8 token
  /// length for text.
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
  });

  bool get fits => onTransportSize <= budget;

  int get overage => onTransportSize > budget ? onTransportSize - budget : 0;

  String get transportLabel => switch (transport) {
    McoimgTransportKind.channelBinary => 'Channel data',
    McoimgTransportKind.channelText => 'Channel text',
    McoimgTransportKind.directText => 'Direct message',
  };
}
