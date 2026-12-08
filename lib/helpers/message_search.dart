import '../utils/fuzzy_search.dart';

/// One searchable message, independent of DM or channel model.
class ChatSearchEntry {
  final String id;
  final String sender;
  final String text;
  final String? translatedText;
  final DateTime time;

  /// Whether [sender] is part of the searchable text (channels only).
  final bool matchSender;

  const ChatSearchEntry({
    required this.id,
    required this.sender,
    required this.text,
    required this.time,
    this.translatedText,
    this.matchSender = false,
  });
}

String normalizeSearchQuery(String query) => query.trim().toLowerCase();

bool _textMatches(String value, String query) {
  return fuzzyMatch(value, query, loosest: FuzzyRank.substring) != null;
}

bool searchEntryMatches(ChatSearchEntry entry, String query) {
  if (query.trim().isEmpty) return false;
  if (_textMatches(entry.text, query)) return true;
  final translated = entry.translatedText;
  if (translated != null && _textMatches(translated, query)) return true;
  return entry.matchSender && _textMatches(entry.sender, query);
}

/// Matches for [query], newest first. [entries] must be oldest first.
List<ChatSearchEntry> searchEntries(
  List<ChatSearchEntry> entries,
  String query,
) {
  if (normalizeSearchQuery(query).isEmpty) return const [];
  return [
    for (final entry in entries.reversed)
      if (searchEntryMatches(entry, query)) entry,
  ];
}
