import 'dart:async';

import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/utils/message_split.dart';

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

  /// How long to wait for a missing part before giving up and emitting a
  /// partial message (and firing a single re-request shortly after arrival).
  /// The receiver already knows the total part count from each part's
  /// ` [i/n #hh]` suffix, so no end-of-message beacon is needed: when this
  /// timer fires the receiver simply starts requesting whatever is still
  /// missing. Default is long (2 minutes) so on a slow/relayed mesh we don't
  /// race to request parts that are still in flight.
  final Duration gapTimeout;

  /// How long to wait for a single re-requested part to arrive after its
  /// MCREQ has been ACKed, before we consider retrying. Once an MCREQ is
  /// ACKed we do NOT re-send it (just wait for the part), so this is the
  /// patience window for a part that was requested but hasn't shown up yet.
  final Duration requestTimeout;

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
    this.gapTimeout = const Duration(minutes: 2),
    this.requestTimeout = const Duration(seconds: 90),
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

  /// Drops ALL assembler state — inbound buffers (with their timers) and the
  /// outbound part cache. Called when the connector switches to a different
  /// radio session so timers from the old session can't commit old messages
  /// under the new session's storage scope.
  void resetSession() {
    for (final b in _inbound.values) {
      b.timer?.cancel();
      b.requestTimer?.cancel();
    }
    _inbound.clear();
    _outbound.clear();
    _inflightRequests.clear();
  }

  /// Feed an inbound part. [message] is the parsed `Message` for this part
  /// (its `.text` still contains the suffix). Returns `true` if the part was
  /// consumed by the assembler (i.e. the connector should NOT render it as a
  /// standalone message), or `false` if it was not a multi-part message and
  /// should be handled normally.
  bool handleInbound(Message message) {
    final parsed = parsePartSuffix(message.text);
    if (parsed == null) return false; // Not a part — caller handles normally.

    final key = _key(message.senderKeyHex, parsed.msgId);
    var buffer = _inbound.putIfAbsent(
      key,
      () => _InboundBuffer(template: message, total: parsed.total),
    );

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
    // Replace the buffer with a FRESH one — reusing the old instance would
    // keep the previous message's template (id/total/creation time), so the
    // reassembled callback would overwrite the old bubble instead of making
    // a new one.
    if (buffer.complete) {
      buffer.timer?.cancel();
      buffer.requestTimer?.cancel();
      buffer = _InboundBuffer(template: message, total: parsed.total);
      _inbound[key] = buffer;
    }

    buffer.parts[parsed.index] = body;
    buffer.received = buffer.parts.length;
    // The part arrived, so any outstanding re-request for it is satisfied.
    _inflightRequests.remove('${parsed.msgId}:${parsed.index}'); // legacy key
    _inflightRequests.remove(
        '${message.senderKeyHex}:${parsed.msgId}:${parsed.index}');
    buffer.requestedIndices.remove(parsed.index);
    buffer.ackedRequestIndices.remove(parsed.index);
    buffer.requestAttempts.remove(parsed.index);
    buffer.exhaustedIndices.remove(parsed.index);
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
      _inflightRequests.remove('${parsed.msgId}:${parsed.index}'); // legacy key
    _inflightRequests.remove(
        '${message.senderKeyHex}:${parsed.msgId}:${parsed.index}');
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

    // Arm the re-request pump: after [gapTimeout] whatever is still missing
    // is requested directly (the receiver knows the total from the suffix).
    _startRequesting(message.senderKeyHex, parsed.msgId, parsed.total);
    _ensureSweep();
    return true; // consumed; completion handled above / on late arrival
  }

  /// Called by the connector when it receives a `MR:<msgId>:<index>`
  /// control message. If we still have that part cached, the connector is
  /// expected to resend it (this method returns the cached part text, or
  /// null). [senderPubKey] identifies who asked.
  String? takeOutboundPart(
    String recipientKeyHex,
    String msgId,
    int index,
  ) {
    final entry = _outbound['$recipientKeyHex:$msgId'];
    if (entry == null) return null;
    return entry.parts[index];
  }

  /// Records an outbound part so the RECIPIENT ([recipientKeyHex]) can later
  /// re-request it. Cache entries are scoped by recipient + 1-byte id: ids
  /// collide between conversations, and a cached part must only ever be
  /// re-sent to the peer it was originally addressed to. [fullPartText] must
  /// include the ` [x/y #hh]` suffix.
  void recordOutbound(
    String recipientKeyHex,
    String msgId,
    List<String> fullPartTexts,
  ) {
    _outbound['$recipientKeyHex:$msgId'] = _OutboundEntry(
      parts: {
        for (var i = 0; i < fullPartTexts.length; i++) i + 1: fullPartTexts[i],
      },
      sentAt: DateTime.now(),
    );
    _ensureSweep();
  }

  /// True if we still have the parts for [msgId] cached for [recipientKeyHex]
  /// — i.e. we sent this multi-part message and can honour their `MR`
  /// re-request.
  bool hasOutbound(String recipientKeyHex, String msgId) =>
      _outbound.containsKey('$recipientKeyHex:$msgId');

  /// Max MCREQs we send for any single missing index before giving up on it
  /// (and moving on to other gaps).
  static const int _maxRequestsPerIndex = 2;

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
      if (!have.contains(i) && !buffer.exhaustedIndices.contains(i)) {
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

    final reqKey = '$senderPubKey:$msgId:$idx';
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
      // Bounded retries: after N failed attempts, give up on THIS index and
      // advance the serial queue to other gaps instead of retrying it forever.
      final attempts = (buffer.requestAttempts[idx] ?? 0) + 1;
      buffer.requestAttempts[idx] = attempts;
      if (attempts >= _maxRequestsPerIndex) {
        buffer.exhaustedIndices.add(idx);
      }
      _pumpRequestQueue(senderPubKey, msgId, total);
    });

    // Fire the single MCREQ and wait for the part to arrive (the completer is
    // completed from handleInbound when that part shows up). On send failure we
    // advance immediately so we don't block.
    unawaited(
      sendPartRequest(senderPubKey, msgId, idx)
          .then((_) {
            // The retry-service future resolves when the MCREQ is ENQUEUED,
            // not when it is ACKed — so we deliberately do NOT mark it acked
            // here (that would suppress the bounded retry if the queue takes
            // longer than [requestTimeout] to drain). The part's arrival
            // (_pumpRequestQueue / handleInbound) clears the flags and
            // advances the queue; the requestTimer bounds the wait.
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

  /// Gap-timer entry point: whatever is still missing after [gapTimeout] is
  /// requested directly via the serial MCREQ queue. No handshake needed — the
  /// receiver knows the total part count from each part's suffix, so a gap
  /// alone is enough to know a re-request is warranted.
  void _startRequesting(String senderPubKey, String msgId, int total) {
    final buffer = _inbound[_key(senderPubKey, msgId)];
    if (buffer == null || buffer.complete) return;
    buffer.timer?.cancel();
    buffer.timer = Timer(gapTimeout, () {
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

  /// How many times we have re-requested each index. After
  /// [_maxRequestsPerIndex] tries we give up on that index and let the serial
  /// queue advance to other gaps, instead of retrying the same dead part
  /// forever (a late part is still accepted whenever it does arrive).
  final Map<int, int> requestAttempts = {};
  final Set<int> exhaustedIndices = {};

  /// Indexes whose MCREQ has been SENT and link-ACKed but whose part has not
  /// yet arrived. While an index is in this set we MUST NOT re-send its MCREQ
  /// — the request is already in flight on the mesh and the part will (almost
  /// always) arrive. Only if the part never shows up within [requestTimeout]
  /// do we clear this flag and allow exactly one retry.
  final Set<int> ackedRequestIndices = {};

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
