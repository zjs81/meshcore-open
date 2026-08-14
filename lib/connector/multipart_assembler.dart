import 'dart:async';

import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/utils/message_split.dart';

/// Default no-op "are you done?" handshake used when a caller (e.g. unit
/// tests) doesn't supply a real [MultiPartAssembler.sendReadyRequest].
Future<void> _defaultSendReadyRequest(String senderPubKey, String msgId) async {}

/// Buffers incoming multi-part messages and reassembles them once every part
/// arrives, requests missing parts from the sender, and exposes a short-lived
/// cache of recently sent parts so this device can honour re-requests.
///
/// Wire format (set by [splitMessageForMeshCore]): each part ends with
/// ` [<index>/<total> #<hh>]`. The assembler keys inbound buffers by
/// `(senderPubKey, msgId)` so interleaved multi-part messages in a busy
/// conversation are grouped correctly.
///
/// **Late / re-requested (`MCREQ`) parts.** A buffer is kept open for
/// [messageWindow] (10 minutes) measured from when the *first* part arrived.
/// This is much longer than [gapTimeout], so a part that the receiver had to
/// fetch via `MCREQ` (which can take many seconds for a slow/relayed mesh)
/// always lands in the *same* logical message and is folded into the original
/// bubble instead of becoming an orphaned standalone bubble that re-requests
/// all the already-received parts. Buffers are only swept once the window
/// expires, so a correct-but-late reassembly is always possible.
class MultiPartAssembler {
  /// Called when a multi-part message is fully reassembled. The connector
  /// should treat [message] exactly like a normal inbound message (store,
  /// notify, push, etc.). [template] is the first part's `Message` (carrying
  /// sender, timestamp, direction, etc.); [mergedBody] is the suffix-stripped
  /// concatenation of all parts; [partStatuses] reflects the real per-part
  /// state (received = green, mid-MCREQ = amber, still missing = gray).
  final void Function(
    Message template,
    String mergedBody,
    List<PartStatus> partStatuses,
  ) onComplete;

  /// Called when a multi-part message has a gap that could not be filled
  /// within [gapTimeout]. [received] of [total] parts arrived. The connector
  /// should render a partial bubble (with the "N/M parts" info) and then the
  /// assembler will have already fired any re-request(s). [partStatuses]
  /// reflects the real per-part state.
  final void Function(
    Message template,
    String mergedBody,
    int received,
    int total,
    List<PartStatus> partStatuses,
  ) onPartial;

  /// Sends a hidden re-request `MR:<msgId>:<index>` back to the sender.
  final Future<void> Function(String senderPubKey, String msgId, int index)
      sendPartRequest;

  /// Sends the "are you done?" handshake `MA:<msgId>` to the sender (in
  /// place of an MR) when the receiver's gap timer fires. The sender replies
  /// with an `ME` beacon if it has finished, which then triggers the real
  /// part re-requests. No part requests are made until ME is seen.
  final Future<void> Function(String senderPubKey, String msgId) sendReadyRequest;

  /// How long to wait for a missing part before giving up and emitting a
  /// partial message (and firing a single re-request shortly after arrival).
  /// Default is long (60s) so that on a slow/relayed mesh the sender's
  /// `MCEND` beacon — which is queued right after the parts — arrives BEFORE
  /// this timer fires, instead of us racing to request parts that are still
  /// in flight.
  final Duration gapTimeout;

  /// How long to wait for a single re-requested part to arrive after its
  /// MCREQ has been ACKed, before we consider retrying. Once an MCREQ is
  /// ACKed we do NOT re-send it (just wait for the part), so this is the
  /// patience window for a part that was requested but hasn't shown up yet.
  final Duration requestTimeout;

  /// How long the receiver waits after the sender's end-of-message beacon
  /// (`ME:<id>`) before requesting any still-missing parts. The beacon
  /// means "I've finished sending", so once it's seen the receiver waits this
  /// window (giving any in-flight parts time to land) and then requests only
  /// the parts that are *genuinely* still missing. Long enough to cover slow
  /// relayed delivery.
  final Duration mcendWait;

  /// How long the receiver waits after sending the "are you done?" handshake
  /// (`MCRDY`) — and getting an ACK but NO `MCEND` reply — before sending the
  /// handshake a SECOND and final time. If the second handshake also yields no
  /// MCEND, the receiver falls back to requesting missing parts anyway (so a
  /// non-beacon sender still works). This is effectively a 2-minute patience
  /// window for a sender that is still transmitting when we first asked.
  final Duration extraWait;

  /// How long an inbound buffer stays open (keyed by sender+msgId), measured
  /// from the first part's arrival. Late parts — including those fetched via
  /// `MCREQ` re-requests — that arrive within this window are folded into the
  /// SAME logical message rather than spawning a fresh standalone bubble.
  /// 10 minutes comfortably exceeds normal mesh round-trips for a re-request.
  final Duration messageWindow;

  /// How long a sent part stays in the outbound cache so re-requests can be
  /// honoured.
  final Duration outboundTtl;

  MultiPartAssembler({
    required this.onComplete,
    required this.onPartial,
    required this.sendPartRequest,
    this.sendReadyRequest = _defaultSendReadyRequest,
    this.gapTimeout = const Duration(minutes: 2),
    this.requestTimeout = const Duration(seconds: 90),
    this.mcendWait = const Duration(seconds: 90),
    this.extraWait = const Duration(minutes: 2),
    this.messageWindow = const Duration(minutes: 10),
    this.outboundTtl = const Duration(minutes: 10),
  });

  // (senderPubKey + ':' + msgId) -> buffered parts.
  final Map<String, _InboundBuffer> _inbound = {};
  final Map<String, _OutboundEntry> _outbound = {};

  /// Parts for which a re-request (MCREQ) is currently in flight, keyed by
  /// `msgId:index`. Prevents the same missing part from being requested twice
  /// (e.g. a gap timer firing while an earlier request is still outstanding).
  final Set<String> _inflightRequests = {};

  /// (senderPubKey + ':' + msgId) keys for which the sender's `MCEND` beacon
  /// has been seen. Stamped onto the buffer when the first part arrives, so a
  /// beacon that precedes all parts still enables the MCEND-aware wait.
  final Set<String> _mcendSeen = {};

  Timer? _sweepTimer;

  void _ensureSweep() {
    _sweepTimer ??= Timer.periodic(const Duration(minutes: 1), (_) => _sweep());
  }

  void _sweep() {
    final now = DateTime.now();
    // Buffers live for [messageWindow] from the first part's arrival, not just
    // 2x gapTimeout. This keeps a slow MCREQ re-request able to complete the
    // same logical message instead of being orphaned into its own bubble.
    _inbound.removeWhere((_, b) => now.difference(b.created) > messageWindow);
    final expired = _outbound.entries
        .where((e) => now.difference(e.value.sentAt) > outboundTtl)
        .map((e) => e.key)
        .toList();
    for (final k in expired) {
      _outbound.remove(k);
    }
  }

  String _key(String senderPubKey, String msgId) => '$senderPubKey:$msgId';

  /// Feed an inbound part. [message] is the parsed `Message` for this part
  /// (its `.text` still contains the suffix). Returns `true` if the part was
  /// consumed by the assembler (i.e. the connector should NOT render it as a
  /// standalone message), or `false` if it was not a multi-part message and
  /// should be handled normally.
  bool handleInbound(Message message) {
    final parsed = parsePartSuffix(message.text);
    if (parsed == null) return false; // Not a part — caller handles normally.

    final key = _key(message.senderKeyHex, parsed.msgId);
    final buffer = _inbound.putIfAbsent(key, () {
      final b = _InboundBuffer(template: message, total: parsed.total);
      // If the sender's MCEND beacon was seen before this first part
      // arrived, record it so the MCEND-aware wait applies.
      if (_mcendSeen.contains(key)) b.mcendReceivedAt = DateTime.now();
      return b;
    });

    // Reject parts that arrive outside the message window of the FIRST part.
    // This prevents a stale/duplicated part from a *previous* logical message
    // (which may reuse the same 1-byte msgId) from resurrecting an orphaned
    // buffer. Within the window we always fold into the same logical message.
    if (DateTime.now().difference(buffer.created) > messageWindow) {
      return true; // consumed (ignored); caller must not render it standalone.
    }

    final body = stripPartSuffix(message.text);

    // Drop duplicate parts: if this index is already buffered with the same
    // body, the sender likely re-transmitted it because it didn't hear the
    // ACK. Consume it without touching the buffer or timer (this is exactly
    // what prevents a late final part from spawning a phantom bubble after
    // the message already completed).
    if (buffer.parts.containsKey(parsed.index) &&
        buffer.parts[parsed.index] == body) {
      return true; // consumed (duplicate); do not re-process.
    }

    // A part arrived on a COMPLETED buffer with a DIFFERENT body than what we
    // stored: that's a new message that happened to reuse the 1-byte msgId.
    // Reset the buffer so it's treated as a fresh message.
    if (buffer.complete) {
      buffer.parts.clear();
      buffer.complete = false;
      buffer.partialEmitted = false;
      buffer.timer?.cancel();
      buffer.requestTimer?.cancel();
      buffer.activeRequestIndex = null;
      buffer.activeRequestCompleter = null;
      buffer.received = 0;
      buffer.requestedIndices.clear();
      buffer.ackedRequestIndices.clear();
    }

    buffer.parts[parsed.index] = body;
    buffer.received = buffer.parts.length;
    // The part arrived, so any outstanding re-request for it is satisfied.
    _inflightRequests.remove('${parsed.msgId}:${parsed.index}');
    buffer.requestedIndices.remove(parsed.index);
    buffer.ackedRequestIndices.remove(parsed.index);
    // If this was the part the serial re-request queue was waiting on,
    // complete its completer so the queue advances to the next missing part.
    if (buffer.activeRequestIndex == parsed.index) {
      buffer.activeRequestIndex = null;
      final c = buffer.activeRequestCompleter;
      buffer.activeRequestCompleter = null;
      buffer.requestTimer?.cancel();
      c?.complete();
    }

    // Re-check completion on EVERY inbound part — including late parts that
    // arrive after a partial bubble was already emitted (e.g. parts fetched
    // via an MCREQ re-request). Previously completion was only tested on the
    // first arrival, so a late part that *should* complete the message was
    // buffered but never re-committed, leaving the orphaned partial bubble.
    if (buffer.parts.length == parsed.total &&
        _indicesComplete(buffer.parts.keys, parsed.total)) {
      buffer.timer?.cancel();
      // A re-request queue may have been running — cancel it; the message is
      // complete so no further MCREQs are needed.
      buffer.requestTimer?.cancel();
      buffer.activeRequestIndex = null;
      buffer.activeRequestCompleter?.complete();
      buffer.activeRequestCompleter = null;
      _inflightRequests.remove('${parsed.msgId}:${parsed.index}');
      // KEEP the buffer (mark complete) instead of removing it: a late
      // duplicate final part would otherwise create a fresh phantom buffer
      // that re-requests the already-received parts. The sweep removes it
      // once messageWindow expires.
      buffer.complete = true;
      final merged = _mergeInOrder(buffer.parts, parsed.total);
      // Pass the STABLE template (first part's Message) — NOT the current
      // frame's `message`. Each inbound part is a separate Message with its
      // own messageId, so using `message` here would make the connector key
      // the bubble under a different id on part 2 and spawn a duplicate bubble
      // instead of replacing the original. buffer.template is constant for the
      // whole logical message.
      onComplete(buffer.template, merged, _partStatuses(buffer, parsed.total));
      return true;
    }

    // Not yet complete. Show the partial bubble IMMEDIATELY and re-emit it on
    // every arrival so the receiver watches the message stream in (text
    // received so far + a "\n\nMissing [Part #i]\n\n" placeholder for each gap).
    // The gap timer only governs the re-request: when part 1 of N arrives the
    // remaining parts are "missing" only because they haven't been delivered
    // yet (ordered delivery lands them within milliseconds), so firing MCREQ
    // immediately would spam the sender for parts already on the wire. The
    // timer fires MCREQ for whatever is *still* absent after the grace period.
    //
    // Re-requests are SERIAL: we ask for the lowest missing part, wait for it
    // to arrive (or time out), then ask for the next. This avoids flooding a
    // slow/relayed mesh with many parallel MCREQs. The buffer is KEPT (not
    // removed) so a late re-requested part can still complete it — and the
    // window is long enough (messageWindow) to actually receive it.
    final rendered = _renderPartial(buffer.parts, parsed.total);
    // Stable template (first part's Message) so the connector keys the bubble
    // under the same messageId across all parts — otherwise part 2 would
    // create a duplicate bubble instead of updating the original.
    onPartial(buffer.template, rendered, buffer.parts.length, parsed.total,
        _partStatuses(buffer, parsed.total));
    buffer.partialEmitted = true;

    // Arm the re-request pump. If the sender's MCEND beacon has already
    // arrived we wait [mcendWait]; otherwise [gapTimeout] — the blind grace
    // period for a sender that doesn't emit beacons.
    _startRequesting(message.senderKeyHex, parsed.msgId, parsed.total);
    _ensureSweep();
    return true; // consumed; completion handled above / on late arrival
  }

  /// Called by the connector when it receives a `MR:<msgId>:<index>`
  /// control message. If we still have that part cached, the connector is
  /// expected to resend it (this method returns the cached part text, or
  /// null). [senderPubKey] identifies who asked.
  String? takeOutboundPart(String msgId, int index) {
    final entry = _outbound[msgId];
    if (entry == null) return null;
    return entry.parts[index];
  }

  /// Records an outbound part so it can be re-sent if the recipient later
  /// requests it. [fullPartText] must include the ` [x/y #hh]` suffix.
  void recordOutbound(String msgId, List<String> fullPartTexts) {
    _outbound[msgId] = _OutboundEntry(
      parts: {
        for (var i = 0; i < fullPartTexts.length; i++) i + 1: fullPartTexts[i],
      },
      sentAt: DateTime.now(),
    );
    _ensureSweep();
  }

  /// True if we still have the parts for [msgId] cached — i.e. we sent this
  /// multi-part message and can confirm completion to a receiver's MCRDY
  /// handshake (by replying with an MCEND beacon).
  bool hasOutbound(String msgId) => _outbound.containsKey(msgId);

  /// Serial re-request driver. Requests the lowest missing part (one MCREQ in
  /// flight at a time for this message), waits for it to arrive, then advances
  /// to the next missing part. If nothing is missing it is a no-op. If a
  /// request is already in flight it returns immediately (re-entrancy guard).
  void _pumpRequestQueue(String senderPubKey, String msgId, int total) {
    final key = _key(senderPubKey, msgId);
    final buffer = _inbound[key];
    if (buffer == null) return;
    if (buffer.activeRequestIndex != null) return; // one in flight already

    final have = buffer.parts.keys.toSet();
    int? next;
    for (var i = 1; i <= total; i++) {
      if (!have.contains(i)) {
        next = i;
        break;
      }
    }
    if (next == null) return; // nothing missing — nothing to request
    final int idx = next; // non-nullable capture for use inside async closures

    // Already asked for this index and still waiting on it: don't re-send the
    // SAME MCREQ again (e.g. right after its ACK). The serial queue waits for
    // the part to arrive; it is only re-requested once [requestTimeout] elapses
    // (see the requestTimer below), which re-adds it to requestedIndices.
    if (buffer.requestedIndices.contains(idx)) return;
    // The MCREQ for this index has already been sent and link-ACKed but the
    // part hasn't arrived yet. Do NOT re-send it — the request is in flight
    // and the part will (in the normal case) arrive. Only the [requestTimeout]
    // handler clears this flag to allow one retry.
    if (buffer.ackedRequestIndices.contains(idx)) return;

    final reqKey = '$msgId:$idx';
    // Serialised: only one outstanding MCREQ per message. The _inflightRequests
    // set additionally guards against a duplicate request for the same index
    // from a concurrent code path.
    if (_inflightRequests.contains(reqKey)) return;
    _inflightRequests.add(reqKey);
    buffer.activeRequestIndex = idx;
    buffer.requestedIndices.add(idx);
    // Re-emit the partial bubble with the updated per-part status (the part
    // just queued for re-request flips to amber/rerequested). Without this the
    // receiver's part row would only update on the next actual part arrival —
    // the same "doesn't update like the sending side" gap. The sender already
    // re-colours a part the moment it sends/ACKs it; the receiver should too.
    onPartial(
      buffer.template,
      _renderPartial(buffer.parts, total),
      buffer.parts.length,
      total,
      _partStatuses(buffer, total),
    );
    // The gap timer also drives re-requests; once the serial queue owns
    // re-requesting we cancel it so we don't get duplicate MCREQs for the same
    // part (the gap timer would otherwise re-fire and re-send on every arrival).
    buffer.timer?.cancel();

    final completer = Completer<void>();
    buffer.activeRequestCompleter = completer;

    // Move on to the next gap if this part doesn't arrive in time, rather
    // than stalling the whole queue on one dead part. On expiry we clear the
    // requested AND acked flags so THIS index becomes eligible for exactly one
    // retry (we don't loop forever re-sending the same MCREQ).
    buffer.requestTimer?.cancel();
    buffer.requestTimer = Timer(requestTimeout, () {
      _inflightRequests.remove(reqKey);
      if (buffer.activeRequestIndex == idx) buffer.activeRequestIndex = null;
      buffer.activeRequestCompleter = null;
      buffer.requestedIndices.remove(idx);
      buffer.ackedRequestIndices.remove(idx);
      _pumpRequestQueue(senderPubKey, msgId, total);
    });

    // Fire the single MCREQ and wait for the part to arrive (the completer is
    // completed from handleInbound when that part shows up). On send failure we
    // advance immediately so we don't block.
    unawaited(
      sendPartRequest(senderPubKey, msgId, idx)
          .then((_) {
            // MCREQ link-ACKed. Mark it so we do NOT re-send the same MCREQ while
            // we're just waiting for the requested part to arrive — that's exactly
            // the duplicate-MCREQ bug. The part's arrival (_pumpRequestQueue /
            // handleInbound) clears the ack flag and advances the queue.
            buffer.ackedRequestIndices.add(idx);
          })
          .catchError((_) {
            _inflightRequests.remove(reqKey);
            if (buffer.activeRequestIndex == idx) {
              buffer.activeRequestIndex = null;
            }
            buffer.activeRequestCompleter = null;
            buffer.requestedIndices.remove(idx);
            buffer.ackedRequestIndices.remove(idx);
            buffer.requestTimer?.cancel();
            _pumpRequestQueue(senderPubKey, msgId, total);
          }),
    );

    unawaited(
      completer.future.then((_) {
        _inflightRequests.remove(reqKey);
        if (buffer.activeRequestIndex == idx) buffer.activeRequestIndex = null;
        buffer.activeRequestCompleter = null;
        buffer.requestedIndices.remove(idx);
        buffer.ackedRequestIndices.remove(idx);
        buffer.requestTimer?.cancel();
        // This part arrived (or the message completed) — advance to the next
        // missing part. If the message is now complete, handleInbound's
        // completion branch already removed the buffer, so _pumpRequestQueue
        // becomes a no-op.
        _pumpRequestQueue(senderPubKey, msgId, total);
      }),
    );
  }

  /// Renders the partial message body, inserting a placeholder for each part
  /// that has not yet been received so the bubble shows the real shape of the
  /// message with its gaps marked. When every part is present this is
  /// identical to [_mergeInOrder] (no placeholders, byte-identical merge).
  String _renderPartial(Map<int, String> parts, int total) {
    final buf = StringBuffer();
    for (var i = 1; i <= total; i++) {
      final p = parts[i];
      if (p == null) {
        buf.write('\n\nMissing [Part #$i]\n\n');
      } else {
        buf.write(p);
      }
    }
    return buf.toString();
  }

  String _mergeInOrder(Map<int, String> parts, int total) {
    // Concatenate part bodies with NO separator: the splitter already keeps
    // each chunk an exact substring of the original, so joining them back
    // yields a byte-identical reconstruction (1:1 transfer).
    final buf = StringBuffer();
    for (var i = 1; i <= total; i++) {
      final p = parts[i];
      if (p == null) {
        continue;
      }
      buf.write(p);
    }
    return buf.toString();
  }

  /// Builds the per-part status vector for an inbound (receiving-side) message
  /// from the buffer's real state: parts we have are [delivered] (green),
  /// parts a live MCREQ is awaiting are [rerequested] (amber), everything else
  /// still missing is [pending] (gray). This is what lets the receiver's part
  /// row reflect reality instead of being stamped all-green.
  List<PartStatus> _partStatuses(_InboundBuffer buffer, int total) {
    final have = buffer.parts.keys.toSet();
    return [
      for (var i = 1; i <= total; i++)
        if (have.contains(i))
          PartStatus.delivered
        else if (buffer.requestedIndices.contains(i) ||
            buffer.ackedRequestIndices.contains(i) ||
            buffer.activeRequestIndex == i)
          PartStatus.rerequested
        else
          PartStatus.pending,
    ];
  }

  bool _indicesComplete(Iterable<int> indices, int total) {
    final set = indices.toSet();
    for (var i = 1; i <= total; i++) {
      if (!set.contains(i)) {
        return false;
      }
    }
    return true;
  }

  /// Handles the sender's end-of-message beacon (`ME:<id>`). This is the
  /// authoritative "I've finished sending" signal: the receiver now starts the
  /// REAL part re-request process (serial, ack-gated MCREQ for whatever is
  /// still missing). Until MCEND is seen the receiver only sends the MCRDY
  /// handshake — it never requests parts.
  ///
  /// If the beacon arrives before any part (the receiver missed them all), we
  /// just record that the beacon was seen; [handleInbound] will stamp the
  /// buffer when the first part eventually arrives.
  void handleEndBeacon(String senderPubKey, String msgId) {
    final key = _key(senderPubKey, msgId);
    _mcendSeen.add(key);
    final buffer = _inbound[key];
    if (buffer == null) return; // first part not seen yet
    if (buffer.mcendReceivedAt != null) return; // already handling
    buffer.mcendReceivedAt = DateTime.now();
    if (buffer.complete) return;
    // Cancel any pending handshake timer; the real work starts now.
    buffer.timer?.cancel();
    _pumpRequestQueue(senderPubKey, msgId, buffer.total);
  }

  /// Gap-timer entry point. Per design: the gap timer does NOT request parts —
  /// it sends the "are you done?" handshake (MCRDY) and waits for an MCEND
  /// reply. Only once MCEND is seen do we begin requesting missing parts.
  void _startRequesting(String senderPubKey, String msgId, int total) {
    final buffer = _inbound[_key(senderPubKey, msgId)];
    if (buffer == null) return;
    buffer.timer?.cancel();
    if (buffer.mcendReceivedAt != null) {
      // MCEND already seen (e.g. beacon arrived before the first part): start
      // the real part re-request process now.
      _startPartRequests(senderPubKey, msgId, total);
      return;
    }
    buffer.timer = Timer(gapTimeout, () {
      _sendHandshake(senderPubKey, msgId, total);
    });
  }
  /// Sends the MCRDY handshake once (the first time) or, if we already sent it
  /// once and got an ACK but no MCEND, sends it a SECOND and final time after
  /// [extraWait]. If even the second handshake yields no MCEND, the receiver
  /// STOPS — it never falls back to requesting parts on its own. A missing
  /// part can only be requested after the sender's MCEND beacon is seen; if
  /// the sender never sends one, the message is left incomplete rather than
  /// guessing.
  void _sendHandshake(String senderPubKey, String msgId, int total) {
    final key = _key(senderPubKey, msgId);
    final buffer = _inbound[key];
    if (buffer == null || buffer.mcendReceivedAt != null) return;

    if (buffer.handshakeCount == 0) {
      // First handshake. Send MCRDY; on ACK, wait [extraWait] then send once
      // more (the sender may still have been transmitting). On send failure we
      // simply give up — no part requests are made without an MCEND.
      buffer.handshakeCount = 1;
      unawaited(
        sendReadyRequest(senderPubKey, msgId).then((_) {
          // ACK received. Schedule the second (and final) handshake.
          buffer.timer?.cancel();
          buffer.timer = Timer(extraWait, () {
            _sendHandshake(senderPubKey, msgId, total);
          });
        }),
      );
    } else {
      // Second (final) handshake. Whether or not it is ACKed, and whether or
      // not MCEND arrives, the receiver does NOT request parts on its own.
      buffer.handshakeCount = 2;
      unawaited(sendReadyRequest(senderPubKey, msgId));
    }
  }

  /// Begins the real part re-request process (the serial, ack-gated MCREQ
  /// queue). Used once MCEND is seen, or as a fallback when handshakes fail /
  /// bring no MCEND.
  void _startPartRequests(String senderPubKey, String msgId, int total) {
    final buffer = _inbound[_key(senderPubKey, msgId)];
    if (buffer == null || buffer.complete) return;
    buffer.mcendReceivedAt ??= DateTime.now();
    // Small affordance so any last in-flight parts land before we re-request.
    buffer.timer?.cancel();
    buffer.timer = Timer(mcendWait, () {
      _pumpRequestQueue(senderPubKey, msgId, total);
    });
  }

  void dispose() {
    for (final b in _inbound.values) {
      b.timer?.cancel();
      b.requestTimer?.cancel();
      b.activeRequestCompleter?.complete();
    }
    _inbound.clear();
    _sweepTimer?.cancel();
    _sweepTimer = null;
  }
}

class _InboundBuffer {
  final Message template;
  final int total;
  final Map<int, String> parts = {};
  int received = 0;
  Timer? timer;
  bool partialEmitted = false;
  final DateTime created = DateTime.now();

  /// Serial re-request state. [activeRequestIndex] is the single part index a
  /// MCREQ is currently in flight for (one at a time per message).
  /// [activeRequestCompleter] is completed when that part arrives so the queue
  /// advances. [requestTimer] bounds how long we wait for it before moving on.
  int? activeRequestIndex;
  Completer<void>? activeRequestCompleter;
  Timer? requestTimer;

  /// Indexes we have already sent an MCREQ for and are still waiting on. An
  /// index is only re-requested after [requestTimeout] elapses (see
  /// [_pumpRequestQueue]), which prevents re-sending the SAME part over and
  /// over the moment its MCREQ is ACKed — we wait for the part to arrive.
  final Set<int> requestedIndices = {};

  /// Indexes whose MCREQ has been SENT and link-ACKed but whose part has not
  /// yet arrived. While an index is in this set we MUST NOT re-send its MCREQ
  /// — the request is already in flight on the mesh and the part will (almost
  /// always) arrive. Only if the part never shows up within [requestTimeout]
  /// do we clear this flag and allow exactly one retry.
  final Set<int> ackedRequestIndices = {};

  /// When the sender's `ME:<id>` beacon arrived (the sender finished
  /// sending). Until then the receiver only sends the "are you done?"
  /// handshake (MCRDY); it does NOT request missing parts. After the beacon
  /// the receiver starts the real (serial, ack-gated) MCREQ process.
  DateTime? mcendReceivedAt;

  /// How many times the receiver has sent the MCRDY handshake for this
  /// message. 0 = not yet; 1 = first handshake sent (ACKed, no MCEND yet);
  /// >=2 = second/final handshake sent. Used to enforce the "send it once,
  /// wait, send once more, then give up and request parts anyway" rule.
  int handshakeCount = 0;

  /// True once every part has arrived. The buffer is KEPT after completion
  /// (not removed) so a late duplicate part (the sender re-transmits when it
  /// misses the ACK) is consumed by the duplicate check instead of spawning a
  /// fresh phantom bubble that re-requests already-received parts. A
  /// non-duplicate part arriving on a completed buffer means a new message
  /// reused the 1-byte msgId — the buffer is reset for it.
  bool complete = false;

  _InboundBuffer({required this.template, required this.total});
}

class _OutboundEntry {
  final Map<int, String> parts;
  final DateTime sentAt;
  _OutboundEntry({required this.parts, required this.sentAt});
}
