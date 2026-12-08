import 'package:flutter/foundation.dart';

/// How closely [fuzzyMatch] matched a candidate. Earlier ranks sort first.
enum FuzzyRank { exact, prefix, wordStart, substring, subsequence, typo }

/// A successful fuzzy match. [score] is a tightness hint inside [rank]
/// (lower is tighter). Sorting uses [rank] and then the caller's own order.
@immutable
class FuzzyMatch {
  final FuzzyRank rank;
  final int score;

  const FuzzyMatch(this.rank, this.score);
}

/// Whether [candidate] matches [query].
///
/// Both sides are lowercased, stripped of diacritics, and compared without
/// separators or punctuation, so `zrepeater`, `z repeater` and `Z_Repeater`
/// all match `z-repeater`. Matching then prefers, in order: the whole name,
/// a prefix, a word start or initials (`bgbro` in `BigBrother` is a
/// subsequence; `bb` and `bibr` are initials), a contiguous substring, a
/// bounded subsequence, and finally one typo when [typos] is set.
///
/// A blank [query] does not match. Callers that should show every row check
/// the query themselves and keep their existing order.
///
/// [loosest] drops weaker ranks. Long text should stop at
/// [FuzzyRank.substring] so a short query does not match almost everything.
FuzzyMatch? fuzzyMatch(
  String candidate,
  String query, {
  FuzzyRank loosest = FuzzyRank.subsequence,
  bool typos = false,
}) {
  if (query.trim().isEmpty) return null;
  final q = _normOf(query);
  final c = _normOf(candidate);
  if (q.runes.isEmpty || c.runes.isEmpty) return null;
  return _matchNorm(c, q, loosest: loosest, typos: typos);
}

/// Best match among [fields], or null when none match.
FuzzyMatch? fuzzyBest(
  Iterable<String> fields,
  String query, {
  FuzzyRank loosest = FuzzyRank.subsequence,
  bool typos = false,
}) {
  FuzzyMatch? best;
  for (final field in fields) {
    final match = fuzzyMatch(field, query, loosest: loosest, typos: typos);
    if (match == null) continue;
    if (best == null ||
        match.rank.index < best.rank.index ||
        (match.rank.index == best.rank.index && match.score < best.score)) {
      best = match;
    }
  }
  return best;
}

/// Rank order only. A null match sorts after every match. Ties are 0 so the
/// caller can keep its existing order.
int compareFuzzyMatches(FuzzyMatch? a, FuzzyMatch? b) {
  return (a?.rank.index ?? 99).compareTo(b?.rank.index ?? 99);
}

/// Filters to matches and sorts by rank. Equal ranks keep [items] order,
/// after [tieBreak] when that is not zero.
List<T> rankByFuzzy<T>(
  List<T> items,
  FuzzyMatch? Function(T item) match, {
  int Function(T a, T b)? tieBreak,
}) {
  final scored = <(int, FuzzyMatch, T)>[];
  for (var i = 0; i < items.length; i++) {
    final found = match(items[i]);
    if (found != null) scored.add((i, found, items[i]));
  }
  scored.sort((a, b) {
    final byRank = a.$2.rank.index.compareTo(b.$2.rank.index);
    if (byRank != 0) return byRank;
    final tie = tieBreak?.call(a.$3, b.$3) ?? 0;
    if (tie != 0) return tie;
    return a.$1.compareTo(b.$1);
  });
  return [for (final row in scored) row.$3];
}

/// UTF-16 ranges in [text] that cover each contiguous collapsed occurrence
/// of [query], including separators that sit between the matched characters.
/// Empty when [query] is blank or not a contiguous match (`zrepeater` covers
/// the whole of `z-repeater`).
List<({int start, int end})> fuzzyCoveredRanges(String text, String query) {
  final q = _normOf(query);
  final t = _normOf(text);
  if (q.runes.isEmpty || t.runes.isEmpty) return const [];
  if (t.runes.length < q.runes.length) return const [];
  final ranges = <({int start, int end})>[];
  var from = 0;
  while (from <= t.runes.length - q.runes.length) {
    final at = _indexOf(t.runes, q.runes, from);
    if (at < 0) break;
    ranges.add((start: t.starts[at], end: t.ends[at + q.runes.length - 1]));
    from = at + q.runes.length;
  }
  return ranges;
}

class _Norm {
  final List<int> runes;
  final List<int> starts;
  final List<int> ends;
  final List<int> wordStarts;

  const _Norm(this.runes, this.starts, this.ends, this.wordStarts);
}

final _normCache = <String, _Norm>{};
final _letterOrNumber = RegExp(r'\p{L}|\p{N}', unicode: true);

enum _Kind { keep, skip, split }

_Norm _normOf(String input) {
  final hit = _normCache[input];
  if (hit != null) return hit;
  if (_normCache.length > 2048) _normCache.clear();
  final norm = _normalize(input);
  _normCache[input] = norm;
  return norm;
}

_Norm _normalize(String input) {
  final runes = <int>[];
  final starts = <int>[];
  final ends = <int>[];
  final wordStarts = <int>[];
  var prevWord = false;
  var prevLower = false;
  var prevUpper = false;
  var i = 0;
  while (i < input.length) {
    final start = i;
    final rune = _readRune(input, i);
    final next = i + (rune > 0xFFFF ? 2 : 1);
    final kind = _kind(rune);
    if (kind == _Kind.skip) {
      i = next;
      continue;
    }
    if (kind == _Kind.split) {
      prevWord = false;
      prevLower = false;
      prevUpper = false;
      i = next;
      continue;
    }
    final upper = _isUpper(rune);
    final lower = _isLower(rune);
    var boundary = !prevWord;
    if (prevWord && upper && prevLower) boundary = true;
    if (prevWord && prevUpper && upper && _nextKeptIsLower(input, next)) {
      boundary = true;
    }
    final folded = _fold(rune);
    var foldedIndex = 0;
    for (final fr in folded.runes) {
      if (boundary && foldedIndex == 0) wordStarts.add(runes.length);
      boundary = false;
      runes.add(fr);
      starts.add(start);
      ends.add(next);
      foldedIndex++;
    }
    prevWord = true;
    prevLower = lower;
    prevUpper = upper;
    i = next;
  }
  return _Norm(runes, starts, ends, wordStarts);
}

int _readRune(String input, int index) {
  final cu = input.codeUnitAt(index);
  if (cu >= 0xD800 && cu <= 0xDBFF && index + 1 < input.length) {
    final next = input.codeUnitAt(index + 1);
    if (next >= 0xDC00 && next <= 0xDFFF) {
      return 0x10000 + ((cu - 0xD800) << 10) + (next - 0xDC00);
    }
  }
  return cu;
}

bool _nextKeptIsLower(String input, int index) {
  var i = index;
  while (i < input.length) {
    final rune = _readRune(input, i);
    i += rune > 0xFFFF ? 2 : 1;
    switch (_kind(rune)) {
      case _Kind.skip:
        continue;
      case _Kind.split:
        return false;
      case _Kind.keep:
        return _isLower(rune);
    }
  }
  return false;
}

_Kind _kind(int rune) {
  if ((rune >= 0x0300 && rune <= 0x036F) ||
      (rune >= 0x1AB0 && rune <= 0x1AFF) ||
      (rune >= 0x20D0 && rune <= 0x20FF && rune != 0x20E3)) {
    return _Kind.skip;
  }
  if (_isEmoji(rune)) return _Kind.keep;
  if (rune < 128) {
    final alnum =
        (rune >= 0x30 && rune <= 0x39) ||
        (rune >= 0x41 && rune <= 0x5A) ||
        (rune >= 0x61 && rune <= 0x7A);
    return alnum ? _Kind.keep : _Kind.split;
  }
  // fromCharCode only covers the BMP. Supplementary letters such as 𠮷
  // (U+20BB7) are real name characters and must stay searchable.
  final text = rune > 0xFFFF
      ? String.fromCharCodes([rune])
      : String.fromCharCode(rune);
  if (_letterOrNumber.hasMatch(text)) return _Kind.keep;
  return _Kind.split;
}

bool _isEmoji(int rune) {
  return rune == 0x200D ||
      rune == 0x20E3 ||
      rune == 0xFE0F ||
      rune == 0xFE0E ||
      (rune >= 0x1F1E6 && rune <= 0x1F1FF) ||
      (rune >= 0x1F300 && rune <= 0x1FAFF) ||
      (rune >= 0x2600 && rune <= 0x27BF) ||
      (rune >= 0x2300 && rune <= 0x23FF) ||
      (rune >= 0x2B00 && rune <= 0x2BFF);
}

bool _isUpper(int rune) {
  if (rune >= 0x41 && rune <= 0x5A) return true;
  if (rune < 128 || rune > 0xFFFF) return false;
  final text = String.fromCharCode(rune);
  return text.toUpperCase() == text && text.toLowerCase() != text;
}

bool _isLower(int rune) {
  if (rune >= 0x61 && rune <= 0x7A) return true;
  if (rune < 128 || rune > 0xFFFF) return false;
  final text = String.fromCharCode(rune);
  return text.toLowerCase() == text && text.toUpperCase() != text;
}

String _fold(int rune) {
  if (rune >= 0x41 && rune <= 0x5A) return String.fromCharCode(rune + 0x20);
  if (rune < 128) return String.fromCharCode(rune);
  final mapped = _latinFold[rune];
  if (mapped != null) return mapped;
  if (rune > 0xFFFF) return String.fromCharCodes([rune]);
  return String.fromCharCode(rune).toLowerCase();
}

FuzzyMatch? _matchNorm(
  _Norm candidate,
  _Norm query, {
  required FuzzyRank loosest,
  required bool typos,
}) {
  final c = candidate.runes;
  final q = query.runes;
  if (_equal(c, q)) return const FuzzyMatch(FuzzyRank.exact, 0);
  if (loosest.index < FuzzyRank.prefix.index) return null;
  if (_startsWith(c, q)) {
    return FuzzyMatch(FuzzyRank.prefix, c.length - q.length);
  }
  if (loosest.index >= FuzzyRank.wordStart.index) {
    final word = _wordStart(candidate, q);
    if (word != null) return word;
  }
  if (loosest.index >= FuzzyRank.substring.index) {
    final at = _indexOf(c, q, 0);
    if (at >= 0) return FuzzyMatch(FuzzyRank.substring, at);
  }
  if (loosest.index >= FuzzyRank.subsequence.index &&
      q.length >= 2 &&
      q.length <= 64) {
    final gaps = _subsequence(c, q);
    if (gaps != null) return FuzzyMatch(FuzzyRank.subsequence, gaps);
  }
  if (typos &&
      loosest.index >= FuzzyRank.typo.index &&
      q.length >= 4 &&
      q.length <= 64 &&
      _typo(candidate, q)) {
    return const FuzzyMatch(FuzzyRank.typo, 1);
  }
  return null;
}

FuzzyMatch? _wordStart(_Norm candidate, List<int> query) {
  final runes = candidate.runes;
  var best = 1 << 30;
  for (final start in candidate.wordStarts) {
    if (start == 0) continue;
    if (_startsWithAt(runes, start, query) && start < best) best = start;
  }
  if (best != 1 << 30) return FuzzyMatch(FuzzyRank.wordStart, best);
  if (query.length >= 2 && query.length <= 32 && _initials(candidate, query)) {
    return const FuzzyMatch(FuzzyRank.wordStart, 1000);
  }
  return null;
}

bool _initials(_Norm candidate, List<int> query) {
  final runes = candidate.runes;
  final starts = candidate.wordStarts;
  if (starts.isEmpty || query.isEmpty) return false;
  var steps = 0;

  bool search(int qi, int si, int firstLen) {
    if (++steps > 2000) return false;
    if (qi == query.length) return true;
    for (var s = si; s < starts.length; s++) {
      final pos = starts[s];
      if (runes[pos] != query[qi]) continue;
      final end = s + 1 < starts.length ? starts[s + 1] : runes.length;
      var take = 1;
      while (pos + take < end &&
          qi + take < query.length &&
          runes[pos + take] == query[qi + take]) {
        take++;
      }
      // A later word cannot contribute more than the first word did, so
      // `zrepeater` is not the initial of Zig plus the whole of Repeater.
      final maxTake = firstLen == 0 || take < firstLen ? take : firstLen;
      for (var n = 1; n <= maxTake; n++) {
        if (search(qi + n, s + 1, firstLen == 0 ? n : firstLen)) return true;
      }
    }
    return false;
  }

  return search(0, 0, 0);
}

int? _subsequence(List<int> haystack, List<int> needle) {
  var hi = 0;
  var gaps = 0;
  var prev = -1;
  var first = -1;
  for (final rune in needle) {
    while (hi < haystack.length && haystack[hi] != rune) {
      hi++;
    }
    if (hi >= haystack.length) return null;
    if (prev >= 0) {
      final gap = hi - prev - 1;
      // Skipping more than one character jumps to an unrelated hit
      // (`zrepeater` must not match `Zig Repeater`).
      if (gap > 1) return null;
      gaps += gap;
    } else {
      first = hi;
    }
    prev = hi;
    hi++;
  }
  // One skipped character per two query characters. Tighter than a raw
  // subsequence, so a two-letter query does not hit every name that
  // happens to contain those letters somewhere.
  if (gaps > needle.length ~/ 2) return null;
  if (prev - first + 1 > needle.length * 3) return null;
  return gaps;
}

bool _typo(_Norm candidate, List<int> query) {
  // One edit against the whole name only. Matching a single word lets
  // `zrepeater` typo-hit every name that contains `repeater`.
  final runes = candidate.runes;
  return (runes.length - query.length).abs() <= 1 && _oneEdit(runes, query);
}

bool _oneEdit(List<int> a, List<int> b) {
  final delta = a.length - b.length;
  if (delta.abs() > 1) return false;
  if (delta == 0) {
    var diffs = 0;
    var first = -1;
    for (var i = 0; i < a.length; i++) {
      if (a[i] == b[i]) continue;
      if (diffs == 1) {
        if (i == first + 1 && a[first] == b[i] && a[i] == b[first]) {
          for (var j = i + 1; j < a.length; j++) {
            if (a[j] != b[j]) return false;
          }
          return true;
        }
        return false;
      }
      diffs = 1;
      first = i;
    }
    return diffs == 1;
  }
  final longer = delta > 0 ? a : b;
  final shorter = delta > 0 ? b : a;
  var i = 0;
  var j = 0;
  var skipped = 0;
  while (i < longer.length && j < shorter.length) {
    if (longer[i] == shorter[j]) {
      i++;
      j++;
    } else {
      skipped++;
      if (skipped > 1) return false;
      i++;
    }
  }
  return true;
}

bool _equal(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

bool _startsWith(List<int> haystack, List<int> needle) {
  return _startsWithAt(haystack, 0, needle);
}

bool _startsWithAt(List<int> haystack, int offset, List<int> needle) {
  if (offset < 0 || haystack.length - offset < needle.length) return false;
  for (var i = 0; i < needle.length; i++) {
    if (haystack[offset + i] != needle[i]) return false;
  }
  return true;
}

int _indexOf(List<int> haystack, List<int> needle, int start) {
  if (needle.isEmpty || haystack.length - start < needle.length) return -1;
  final last = haystack.length - needle.length;
  for (var i = start; i <= last; i++) {
    var found = true;
    for (var j = 0; j < needle.length; j++) {
      if (haystack[i + j] != needle[j]) {
        found = false;
        break;
      }
    }
    if (found) return i;
  }
  return -1;
}

const _latinFold = <int, String>{
  0x00C0: 'a',
  0x00C1: 'a',
  0x00C2: 'a',
  0x00C3: 'a',
  0x00C4: 'a',
  0x00C5: 'a',
  0x00C6: 'ae',
  0x00C7: 'c',
  0x00C8: 'e',
  0x00C9: 'e',
  0x00CA: 'e',
  0x00CB: 'e',
  0x00CC: 'i',
  0x00CD: 'i',
  0x00CE: 'i',
  0x00CF: 'i',
  0x00D0: 'd',
  0x00D1: 'n',
  0x00D2: 'o',
  0x00D3: 'o',
  0x00D4: 'o',
  0x00D5: 'o',
  0x00D6: 'o',
  0x00D8: 'o',
  0x00D9: 'u',
  0x00DA: 'u',
  0x00DB: 'u',
  0x00DC: 'u',
  0x00DD: 'y',
  0x00DE: 'th',
  0x00DF: 'ss',
  0x00E0: 'a',
  0x00E1: 'a',
  0x00E2: 'a',
  0x00E3: 'a',
  0x00E4: 'a',
  0x00E5: 'a',
  0x00E6: 'ae',
  0x00E7: 'c',
  0x00E8: 'e',
  0x00E9: 'e',
  0x00EA: 'e',
  0x00EB: 'e',
  0x00EC: 'i',
  0x00ED: 'i',
  0x00EE: 'i',
  0x00EF: 'i',
  0x00F0: 'd',
  0x00F1: 'n',
  0x00F2: 'o',
  0x00F3: 'o',
  0x00F4: 'o',
  0x00F5: 'o',
  0x00F6: 'o',
  0x00F8: 'o',
  0x00F9: 'u',
  0x00FA: 'u',
  0x00FB: 'u',
  0x00FC: 'u',
  0x00FD: 'y',
  0x00FE: 'th',
  0x00FF: 'y',
  0x0100: 'a',
  0x0101: 'a',
  0x0102: 'a',
  0x0103: 'a',
  0x0104: 'a',
  0x0105: 'a',
  0x0106: 'c',
  0x0107: 'c',
  0x0108: 'c',
  0x0109: 'c',
  0x010A: 'c',
  0x010B: 'c',
  0x010C: 'c',
  0x010D: 'c',
  0x010E: 'd',
  0x010F: 'd',
  0x0110: 'd',
  0x0111: 'd',
  0x0112: 'e',
  0x0113: 'e',
  0x0114: 'e',
  0x0115: 'e',
  0x0116: 'e',
  0x0117: 'e',
  0x0118: 'e',
  0x0119: 'e',
  0x011A: 'e',
  0x011B: 'e',
  0x011C: 'g',
  0x011D: 'g',
  0x011E: 'g',
  0x011F: 'g',
  0x0120: 'g',
  0x0121: 'g',
  0x0122: 'g',
  0x0123: 'g',
  0x0124: 'h',
  0x0125: 'h',
  0x0126: 'h',
  0x0127: 'h',
  0x0128: 'i',
  0x0129: 'i',
  0x012A: 'i',
  0x012B: 'i',
  0x012C: 'i',
  0x012D: 'i',
  0x012E: 'i',
  0x012F: 'i',
  0x0130: 'i',
  0x0131: 'i',
  0x0134: 'j',
  0x0135: 'j',
  0x0136: 'k',
  0x0137: 'k',
  0x0139: 'l',
  0x013A: 'l',
  0x013B: 'l',
  0x013C: 'l',
  0x013D: 'l',
  0x013E: 'l',
  0x0141: 'l',
  0x0142: 'l',
  0x0143: 'n',
  0x0144: 'n',
  0x0145: 'n',
  0x0146: 'n',
  0x0147: 'n',
  0x0148: 'n',
  0x014A: 'n',
  0x014B: 'n',
  0x014C: 'o',
  0x014D: 'o',
  0x014E: 'o',
  0x014F: 'o',
  0x0150: 'o',
  0x0151: 'o',
  0x0152: 'oe',
  0x0153: 'oe',
  0x0154: 'r',
  0x0155: 'r',
  0x0156: 'r',
  0x0157: 'r',
  0x0158: 'r',
  0x0159: 'r',
  0x015A: 's',
  0x015B: 's',
  0x015C: 's',
  0x015D: 's',
  0x015E: 's',
  0x015F: 's',
  0x0160: 's',
  0x0161: 's',
  0x0162: 't',
  0x0163: 't',
  0x0164: 't',
  0x0165: 't',
  0x0166: 't',
  0x0167: 't',
  0x0168: 'u',
  0x0169: 'u',
  0x016A: 'u',
  0x016B: 'u',
  0x016C: 'u',
  0x016D: 'u',
  0x016E: 'u',
  0x016F: 'u',
  0x0170: 'u',
  0x0171: 'u',
  0x0172: 'u',
  0x0173: 'u',
  0x0174: 'w',
  0x0175: 'w',
  0x0176: 'y',
  0x0177: 'y',
  0x0178: 'y',
  0x0179: 'z',
  0x017A: 'z',
  0x017B: 'z',
  0x017C: 'z',
  0x017D: 'z',
  0x017E: 'z',
  0x01A0: 'o',
  0x01A1: 'o',
  0x01AF: 'u',
  0x01B0: 'u',
  0x01CD: 'a',
  0x01CE: 'a',
  0x01CF: 'i',
  0x01D0: 'i',
  0x01D1: 'o',
  0x01D2: 'o',
  0x01D3: 'u',
  0x01D4: 'u',
  0x01D5: 'u',
  0x01D6: 'u',
  0x01D7: 'u',
  0x01D8: 'u',
  0x01D9: 'u',
  0x01DA: 'u',
  0x01DB: 'u',
  0x01DC: 'u',
  0x01DE: 'a',
  0x01DF: 'a',
  0x01E0: 'a',
  0x01E1: 'a',
  0x01E2: 'æ',
  0x01E3: 'æ',
  0x01E6: 'g',
  0x01E7: 'g',
  0x01E8: 'k',
  0x01E9: 'k',
  0x01EA: 'o',
  0x01EB: 'o',
  0x01EC: 'o',
  0x01ED: 'o',
  0x01EE: 'ʒ',
  0x01EF: 'ʒ',
  0x01F0: 'j',
  0x01F4: 'g',
  0x01F5: 'g',
  0x01F8: 'n',
  0x01F9: 'n',
  0x01FA: 'a',
  0x01FB: 'a',
  0x01FC: 'æ',
  0x01FD: 'æ',
  0x01FE: 'ø',
  0x01FF: 'ø',
  0x0200: 'a',
  0x0201: 'a',
  0x0202: 'a',
  0x0203: 'a',
  0x0204: 'e',
  0x0205: 'e',
  0x0206: 'e',
  0x0207: 'e',
  0x0208: 'i',
  0x0209: 'i',
  0x020A: 'i',
  0x020B: 'i',
  0x020C: 'o',
  0x020D: 'o',
  0x020E: 'o',
  0x020F: 'o',
  0x0210: 'r',
  0x0211: 'r',
  0x0212: 'r',
  0x0213: 'r',
  0x0214: 'u',
  0x0215: 'u',
  0x0216: 'u',
  0x0217: 'u',
  0x0218: 's',
  0x0219: 's',
  0x021A: 't',
  0x021B: 't',
  0x021E: 'h',
  0x021F: 'h',
  0x0226: 'a',
  0x0227: 'a',
  0x0228: 'e',
  0x0229: 'e',
  0x022A: 'o',
  0x022B: 'o',
  0x022C: 'o',
  0x022D: 'o',
  0x022E: 'o',
  0x022F: 'o',
  0x0230: 'o',
  0x0231: 'o',
  0x0232: 'y',
  0x0233: 'y',
};
