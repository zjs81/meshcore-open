import 'package:meshcore_open/utils/message_split.dart';

/// A folded run of one or more consecutive part-messages that belong to the
/// same logical message, merged into a single rendered body.
class FoldedMessage<T> {
  final T representative;
  final String mergedText;
  final int partCount;

  /// Every message that was folded into this run (including the
  /// representative), in order. Callers that must preserve per-part verdicts
  /// (e.g. spam filtering) inspect this instead of only the representative.
  final List<T> parts;

  const FoldedMessage({
    required this.representative,
    required this.mergedText,
    required this.partCount,
    this.parts = const [],
  });
}

/// Folds a list of messages into render items. Consecutive messages that are
/// parts of the same multi-part message (same sender direction, same total,
/// AND same `msgId` from the ` [x/y #hh]` suffix) are merged into a single
/// [FoldedMessage] whose [mergedText] is the concatenation of each part with
/// its suffix stripped.
///
/// Parts are correlated by `msgId` (a 2-hex-char message id), not just the
/// `[x/y]` counters, so interleaved multi-part messages in a busy conversation
/// are grouped correctly.
///
/// [getDirection] returns `true` for outgoing, `false` for incoming — parts of
/// a single logical message always share a direction. [getText] returns the
/// raw message text. [buildMerged] reconstructs a display message object from
/// the first message in the run with [mergedText] substituted and [partCount]
/// set to the number of merged parts (1 when not merged).
List<FoldedMessage<T>> foldPartMessages<T>({
  required List<T> messages,
  required bool Function(T) getDirection,
  required String Function(T) getText,
  required T Function(T first, String mergedText, int partCount) buildMerged,
  int Function(T)? getPartCount,

  /// Extra grouping key (e.g. the sender's identity). Parts of one logical
  /// message always share it; two different senders never merge even when
  /// their direction, total, and msgId collide.
  String Function(T)? getGroupKey,
}) {
  final result = <FoldedMessage<T>>[];
  var i = 0;
  while (i < messages.length) {
    final current = messages[i];
    final suffix = parsePartSuffix(getText(current));
    if (suffix == null) {
      result.add(
        FoldedMessage<T>(
          representative: current,
          mergedText: getText(current),
          // Preserve an existing multi-part count (e.g. set on a reassembled
          // bubble); don't collapse it to 1.
          partCount: getPartCount?.call(current) ?? 1,
        ),
      );
      i++;
      continue;
    }

    // Gather a maximal run of consecutive part-messages with the same
    // direction, group key (sender), total, and msgId.
    final direction = getDirection(current);
    final total = suffix.total;
    final msgId = suffix.msgId;
    final groupKey = getGroupKey?.call(current);
    final run = <T>[current];
    var j = i + 1;
    while (j < messages.length) {
      final next = messages[j];
      if (getDirection(next) != direction) break;
      if (groupKey != null && getGroupKey?.call(next) != groupKey) break;
      final nextSuffix = parsePartSuffix(getText(next));
      if (nextSuffix == null ||
          nextSuffix.total != total ||
          nextSuffix.msgId != msgId) {
        break;
      }
      run.add(next);
      j++;
    }

    // Only merge if the run covers every part 1..total in order. Otherwise
    // leave each part as its own bubble (don't guess at missing pieces).
    final indices = run.map((m) => parsePartSuffix(getText(m))!.index).toList();
    final contiguous = _isContiguous(indices, total);

    if (contiguous && run.length == total) {
      final buffer = StringBuffer();
      for (var k = 0; k < run.length; k++) {
        //if (k > 0) buffer.write('\n\n');
        buffer.write(stripPartSuffix(getText(run[k])));
      }
      result.add(
        FoldedMessage<T>(
          representative: buildMerged(run.first, buffer.toString(), run.length),
          mergedText: buffer.toString(),
          partCount: run.length,
        ),
      );
      i = j;
    } else {
      // Not a complete contiguous set — emit each part individually so the
      // user still sees the text (with its suffix intact).
      for (final m in run) {
        result.add(
          FoldedMessage<T>(
            representative: m,
            mergedText: getText(m),
            partCount: 1,
          ),
        );
      }
      i = j;
    }
  }
  return result;
}

bool _isContiguous(List<int> indices, int total) {
  if (indices.isEmpty) return false;
  if (indices.first != 1) return false;
  for (var k = 1; k < indices.length; k++) {
    if (indices[k] != indices[k - 1] + 1) return false;
  }
  return indices.last == total;
}
