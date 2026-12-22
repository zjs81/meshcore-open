import 'dart:convert';
import 'dart:math';

/// Multi-part message splitting for MeshCore.
///
/// Long messages are split into DM-sized chunks so the radio firmware does not
/// drop/truncate them. Each part carries a suffix of the form:
///
///     ` [<index>/<total> #<hh>]`
///
/// where `<hh>` is a 2-hex-char (1 byte) message id. The id lets the receiver
/// correlate the parts of a single logical message even when several
/// multi-part messages are interleaved in the same conversation (e.g. a reply
/// arriving mid-send). With a 256-value space and a short reuse window
/// (~10 minutes) collisions are effectively impossible for normal traffic.

/// Bytes available for a single DM text payload (UTF-8). Matches the gateway's
/// `MESCORE_DM_MSG_LIMIT` and leaves headroom under [maxTextPayloadBytes].
const int dmMessagePartLimit = 156;

const String _multipartControlPrefix = 'MR:';

final RegExp _partSuffixRegex = RegExp(r' \[(\d+)/(\d+) #([0-9a-fA-F]{2})\]$');
// Backward-compatible variant: legacy parts without a message id.
final RegExp _partSuffixRegexNoId = RegExp(r' \[(\d+)/(\d+)\]$');

/// Upper bound on part counts accepted on the wire (sender and receiver).
const int maxMultipartTotal = 64;

/// Parses a part suffix ` [i/n #hh]` (or the legacy ` [i/n]` without an id).
/// Returns `(index, total, msgIdHex)` where `msgIdHex` is `''` when the suffix
/// carried no id; or `null` if [text] does not end with a valid part suffix.
({int index, int total, String msgId})? parsePartSuffix(String text) {
  final m = _partSuffixRegex.firstMatch(text) ??
      _partSuffixRegexNoId.firstMatch(text);
  if (m == null) return null;
  final index = int.tryParse(m.group(1)!);
  final total = int.tryParse(m.group(2)!);
  final msgId = m.groupCount >= 3 ? m.group(3)!.toLowerCase() : '';
  if (index == null || total == null || total < 2 || index < 1) return null;
  // A peer controls `total` — clamp to the supported limit and validate the
  // index so a crafted suffix (` [1/100000000 #ab]`) can't blow up memory.
  if (total > maxMultipartTotal || index > total) return null;
  return (index: index, total: total, msgId: msgId);
}

/// Strips a trailing part suffix from a part's text (leaving the body).
String stripPartSuffix(String text) =>
    text.replaceFirst(RegExp(r' \[(\d+)/(\d+)( #([0-9a-fA-F]{2}))?\]$'), '');

/// Returns true if [text] looks like a hidden multi-part re-request
/// (`MR:<id>:<index>`). Verbatim (never SMAZ-encoded) and never rendered.
bool isMultipartControl(String text) {
  if (text.startsWith(_multipartControlPrefix)) {
    return _validControlBody(text); // MR:id:idx (3 parts)
  }
  return false;
}

bool _validControlBody(String text) {
  final parts = text.split(':');
  if (parts.length != 3) return false;
  final id = parts[1];
  final idx = parts[2];
  return id.length == 2 &&
      int.tryParse(id, radix: 16) != null &&
      int.tryParse(idx) != null;
}

/// Builds the control message sent back to request a missing part.
String buildPartRequest(String msgId, int missingIndex) =>
    '$_multipartControlPrefix$msgId:$missingIndex';

/// Generates a random single-byte message id as a 2-char lowercase hex string.
String generateMessageId([Random? rng]) {
  final r = rng ?? Random();
  return r.nextInt(256).toRadixString(16).padLeft(2, '0');
}

/// Result of [splitMessageForMeshCore].
class SplitResult {
  final List<String> parts;
  final String msgId;

  const SplitResult({required this.parts, required this.msgId});
}

/// Splits [text] into DM-sized chunks (UTF-8 safe), each with a ` [i/n #hh]`
/// suffix when more than one part is needed.
///
/// Mirrors the gateway's `split_message_for_meshcore_with_suffix` so chat
/// messages composed in the app behave identically to agent replies routed
/// through the Hermes gateway.
///
/// If [text] already fits within [limit], it is returned unchanged as a single
/// part with no suffix (and [msgId] is meaningless).
SplitResult splitMessageForMeshCore(
  String text, {
  int limit = dmMessagePartLimit,
  String? msgId,
}) {
  if (text.isEmpty) return SplitResult(parts: [''], msgId: msgId ?? '00');

  final textBytes = utf8.encode(text);
  // Leaves room for " [1/99 #ff]" suffix (max 11 bytes) — but we size the
  // suffix dynamically per message, so reserve generously and trim later.
  if (textBytes.length <= limit) {
    return SplitResult(parts: [text], msgId: msgId ?? '00');
  }

  final id = (msgId ?? generateMessageId()).toLowerCase();

  // First estimate of the part count (worst case: ~1 char per part).
  var maxParts = max(2, (textBytes.length ~/ (limit - 11)) + 2);
  const splitChars = {' ', ',', '.', '/', '?', '!'};
  var chunks = <String>[];

  while (true) {
    final suffixExample = ' [$maxParts/$maxParts #$id]';
    final suffixBytes = utf8.encode(suffixExample).length;
    chunks = <String>[];
    // Walk RUNE boundaries: indexes into [rb] are code-unit offsets that never
    // split a surrogate pair (a chunk ending mid-emoji would be re-encoded by
    // the receiver as replacement characters).
    final rb = <int>[0];
    var ci = 0;
    for (final r in text.runes) {
      ci += r > 0xFFFF ? 2 : 1; // surrogate pair = 2 UTF-16 code units
      rb.add(ci);
    }
    var bi = 0; // boundary index (rune counter)
    final textLen = text.length;

    while (rb[bi] < textLen) {
      var end = bi; // rune index of last rune in candidate
      int? lastGood; // rune index AFTER the last split char that fit
      while (end + 1 < rb.length && rb[end + 1] <= textLen) {
        final candidate = text.substring(rb[bi], rb[end + 1]);
        if (utf8.encode(candidate).length + suffixBytes > limit) break;
        if (splitChars.contains(text[rb[end]])) lastGood = end + 1;
        end++;
      }
      // Exclusive rune indexes must stay <= rb.length - 1 (rb's last entry
      // IS the end-of-text offset).
      final endX = end + 1 <= rb.length - 1 ? end + 1 : rb.length - 1;
      if (end == bi) {
        // Single rune too big — force split on a rune boundary.
        var i = bi + 1;
        while (i < rb.length &&
            utf8.encode(text.substring(rb[bi], rb[i])).length + suffixBytes <=
                limit) {
          i++;
        }
        chunks.add(text.substring(
            rb[bi], rb[min(max(i, bi + 1), rb.length - 1)]));
        bi = min(max(i, bi + 1), rb.length - 1);
      } else if (lastGood != null && lastGood > bi) {
        chunks.add(text.substring(rb[bi], rb[lastGood]));
        bi = lastGood;
      } else {
        chunks.add(text.substring(rb[bi], rb[endX]));
        bi = endX;
      }
    }

    if (chunks.length == 1) {
      return SplitResult(parts: [text], msgId: id);
    }
    // Converged only when the count stops changing — reserving space for the
    // new count's digit-width can itself change the count, so keep looping
    // until stable (otherwise the trim below would DELETE original text).
    if (chunks.length == maxParts) break;
    maxParts = chunks.length;
  }

  // Attach suffixes. Trim a part if part+suffix exceeds the limit (rare).
  final total = chunks.length;
  final withSuffix = <String>[];
  for (var i = 0; i < total; i++) {
    final suffix = ' [${i + 1}/$total #$id]';
    var chunk = chunks[i];
    while (utf8.encode(chunk + suffix).length > limit && chunk.isNotEmpty) {
      // Trim back to a rune boundary.
      chunk = chunk.substring(0, chunk.length - 1);
    }
    withSuffix.add(chunk + suffix);
  }
  return SplitResult(parts: withSuffix, msgId: id);
}
