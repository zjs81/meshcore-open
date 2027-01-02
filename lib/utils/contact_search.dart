import '../models/contact.dart';
import 'fuzzy_search.dart';

export 'contact_filter_types.dart';

/// How closely a contact matches a search query. Earlier ranks sort first.
///
/// Name ranks follow [FuzzyRank]. A public-key / hop-hash prefix is last,
/// and only when the name does not match.
enum ContactQueryRank {
  exact,
  prefix,
  wordStart,
  substring,
  subsequence,
  typo,
  keyPrefix,
}

/// Rank for [query], or null when [name] does not match.
///
/// Name-only half of [rankContactQuery], for a label that is not itself a
/// contact (for example the "my contact" alias on the share sheet).
ContactQueryRank? rankNameQuery(String name, String query) {
  if (query.trim().isEmpty) return ContactQueryRank.exact;
  final match = _nameMatch(name, query);
  if (match == null) return null;
  return ContactQueryRank.values[match.rank.index];
}

ContactQueryRank? rankContactQuery(Contact contact, String query) {
  if (query.trim().isEmpty) return ContactQueryRank.exact;
  final customName = contact.customName;
  final byName = _betterRank(
    rankNameQuery(contact.name, query),
    customName == null ? null : rankNameQuery(customName, query),
  );
  if (byName != null) return byName;
  if (_publicKeyPrefixMatches(contact, query.trim().toLowerCase())) {
    return ContactQueryRank.keyPrefix;
  }
  return null;
}

ContactQueryRank? _betterRank(ContactQueryRank? a, ContactQueryRank? b) {
  if (a == null || b == null) return a ?? b;
  return a.index <= b.index ? a : b;
}

/// Whether [name], any [aliases], or [publicKeyHex] matches [query] with the
/// same order as [rankContactQuery].
ContactQueryRank? rankLabeledKeyQuery({
  required String name,
  required String publicKeyHex,
  required String query,
  List<String> aliases = const [],
}) {
  if (query.trim().isEmpty) return ContactQueryRank.exact;
  ContactQueryRank? best = rankNameQuery(name, query);
  for (final alias in aliases) {
    best = _betterRank(best, rankNameQuery(alias, query));
  }
  if (best != null) return best;
  final hexPrefix = _extractHexPrefix(query.trim().toLowerCase());
  if (hexPrefix != null && publicKeyHex.toLowerCase().startsWith(hexPrefix)) {
    return ContactQueryRank.keyPrefix;
  }
  return null;
}

bool matchesContactQuery(Contact contact, String query) {
  return rankContactQuery(contact, query) != null;
}

bool matchesDiscoveryContactQuery(Contact contact, String query) {
  return matchesContactQuery(contact, query);
}

/// Sorts better name matches first, then key matches.
///
/// [tieBreak] orders contacts that share a rank. With an empty query every
/// contact shares the top rank, so [tieBreak] is the whole order.
int compareContactQueryRank(
  Contact a,
  Contact b,
  String query, [
  int Function(Contact a, Contact b)? tieBreak,
]) {
  final left = rankContactQuery(a, query);
  final right = rankContactQuery(b, query);
  final byRank = (left?.index ?? ContactQueryRank.values.length).compareTo(
    right?.index ?? ContactQueryRank.values.length,
  );
  if (byRank != 0) return byRank;
  return tieBreak?.call(a, b) ??
      a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase());
}

/// Hex queries stay literal (`0x6060` is not the name `6060`), and they skip
/// subsequence and typo matches so a key prefix is not buried under noisy names.
FuzzyMatch? _nameMatch(String name, String query) {
  final trimmed = query.trim();
  final hex = _extractHexPrefix(trimmed.toLowerCase());
  return fuzzyMatch(
    name,
    trimmed,
    loosest: hex != null ? FuzzyRank.substring : FuzzyRank.typo,
    typos: hex == null,
  );
}

bool _publicKeyPrefixMatches(Contact contact, String normalizedQuery) {
  final hexPrefix = _extractHexPrefix(normalizedQuery);
  if (hexPrefix == null || contact.publicKey.isEmpty) return false;
  return contact.publicKeyHex.toLowerCase().startsWith(hexPrefix);
}

String? _extractHexPrefix(String query) {
  var cleaned = query;
  if (cleaned.startsWith('<')) {
    cleaned = cleaned.substring(1).replaceAll(">", "");
  }
  if (cleaned.startsWith('0x')) {
    cleaned = cleaned.substring(2);
  }
  cleaned = cleaned.replaceAll(' ', '');
  if (cleaned.length < 2) return null;
  if (!RegExp(r'^[0-9a-f]+$').hasMatch(cleaned)) return null;
  return cleaned;
}
