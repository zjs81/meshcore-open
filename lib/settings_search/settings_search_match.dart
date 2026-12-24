import '../utils/fuzzy_search.dart';
import 'settings_search_index.dart';

final _spaces = RegExp(r'\s+');
final _keywordSeparators = RegExp(r'[,،、，]');

/// Settings matching [query], best first.
///
/// Every word must match somewhere: the title counts most, then the everyday
/// words in [SettingsSearchEntry.keywords], then the description and section.
/// Only when nothing matches are misspellings allowed ("langage"), and after
/// that settings matching some of the words ("turn off notifications").
List<SettingsSearchEntry> searchSettings(
  List<SettingsSearchEntry> entries,
  String query,
) {
  final words = query.trim().split(_spaces).where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return const [];

  List<SettingsSearchEntry> pass(int? Function(SettingsSearchEntry) score) {
    final scored = <(int, int, SettingsSearchEntry)>[];
    for (final (i, entry) in entries.indexed) {
      final value = score(entry);
      if (value != null) scored.add((value, i, entry));
    }
    scored.sort(
      (a, b) => a.$1 != b.$1 ? a.$1.compareTo(b.$1) : a.$2.compareTo(b.$2),
    );
    return [for (final row in scored) row.$3];
  }

  int? allWords(
    SettingsSearchEntry entry,
    int? Function(SettingsSearchEntry, String) wordScore,
  ) {
    var total = 0;
    for (final word in words) {
      final score = wordScore(entry, word);
      if (score == null) return null;
      total += score;
    }
    // The phrase as typed in the title beats the same words spread around.
    final phrase = fuzzyMatch(entry.title, query, loosest: FuzzyRank.substring);
    return phrase == null ? total + 10 : phrase.rank.index;
  }

  final close = pass((entry) => allWords(entry, _wordScore));
  if (close.isNotEmpty) return close;
  final misspelled = pass((entry) => allWords(entry, _looseWordScore));
  if (misspelled.isNotEmpty) return misspelled;
  if (words.length == 1) return const [];
  return pass((entry) {
    var matched = 0;
    var total = 0;
    for (final word in words) {
      // Short words ("off", "my") would match far too much on their own.
      final score = word.length < 4 ? null : _wordScore(entry, word);
      if (score == null) continue;
      matched++;
      total += score;
    }
    return matched == 0 ? null : total - matched * 100;
  });
}

int? _wordScore(SettingsSearchEntry entry, String word) {
  // One Latin letter only matches the start of a word.
  final loosest = word.length == 1 && word.codeUnitAt(0) < 0x250
      ? FuzzyRank.wordStart
      : FuzzyRank.substring;
  final title = fuzzyMatch(entry.title, word, loosest: loosest);
  if (title != null) return title.rank.index;
  bool contains(String? text) {
    if (text == null) return false;
    return fuzzyCoveredRanges(text, word).isNotEmpty;
  }

  if (word.length == 1 && loosest == FuzzyRank.wordStart) return null;
  if (contains(entry.keywords)) return 5;
  if (contains(entry.description)) return 7;
  if (contains(entry.section)) return 8;
  return null;
}

int? _looseWordScore(SettingsSearchEntry entry, String word) {
  final exact = _wordScore(entry, word);
  if (exact != null) return exact;
  if (word.length < 3) return null;
  // Typos are only tolerated against a whole field, so offer single words too.
  final phrases = [entry.title, ...?entry.keywords?.split(_keywordSeparators)];
  final fields = [
    for (final phrase in phrases) ...[phrase, ...phrase.split(_spaces)],
  ];
  final match = fuzzyBest(fields, word, loosest: FuzzyRank.typo, typos: true);
  return match == null ? null : 10 + match.rank.index;
}
