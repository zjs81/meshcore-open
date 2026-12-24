import 'package:flutter/services.dart';

import '../models/contact.dart';
import '../utils/fuzzy_search.dart';

/// One nickname the composer can insert as `@[name]`.
class MentionCandidate {
  final String name;

  /// Lower values sort first when fuzzy ranks tie. Recent senders and the
  /// open DM use 0; the rest of the contact list uses 1.
  final int priority;

  /// Short label under the name, such as "Recent". Null shows the name only.
  final String? subtitle;

  /// The name the user gave this contact in the app. Shown and searched, but
  /// [name] is what gets inserted: others only know that one.
  final String? customName;

  const MentionCandidate({
    required this.name,
    this.priority = 1,
    this.subtitle,
    this.customName,
  });
}

/// The `@query` token under the caret.
class ActiveMention {
  final int start;
  final int end;
  final String query;

  const ActiveMention({
    required this.start,
    required this.end,
    required this.query,
  });
}

/// The `@query` at [value]'s caret, when `@` starts a word and the caret is
/// still inside that token. A space, newline, bracket, or a non-collapsed
/// selection dismisses it.
ActiveMention? activeMentionOf(TextEditingValue value) {
  if (!value.selection.isCollapsed) return null;
  final caret = value.selection.extentOffset;
  return activeMentionIn(value.text, caret);
}

ActiveMention? activeMentionIn(String text, int caret) {
  if (caret < 0 || caret > text.length) return null;
  var i = caret - 1;
  final limit = caret - 64;
  while (i >= 0 && i >= limit) {
    final unit = text.codeUnitAt(i);
    if (unit == 0x40) {
      if (i == 0 || _isBoundary(text.codeUnitAt(i - 1))) {
        return ActiveMention(
          start: i,
          end: caret,
          query: text.substring(i + 1, caret),
        );
      }
      return null;
    }
    if (_isBoundary(unit) || unit == 0x5B || unit == 0x5D) return null;
    i--;
  }
  return null;
}

bool _isBoundary(int unit) {
  return unit == 0x20 ||
      unit == 0x09 ||
      unit == 0x0A ||
      unit == 0x0D ||
      unit == 0xA0;
}

/// MeshCore mention token, with a trailing space so typing can continue.
String mentionToken(String name) => '@[$name] ';

/// Replaces the active `@query` with [mentionToken] of [name].
TextEditingValue applyMention(
  TextEditingValue value,
  ActiveMention mention,
  String name,
) {
  final token = mentionToken(name);
  final text = value.text.replaceRange(mention.start, mention.end, token);
  return TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: mention.start + token.length),
  );
}

/// Custom names of [contacts] by lower-case node name, for
/// [buildMentionCandidates]. A node name used by more than one contact is left
/// out, since a mention does not say which of them is meant.
Map<String, String> customNamesByMention(List<Contact> contacts) {
  if (Contact.customNames.isEmpty) return const {};
  final byName = <String, List<Contact>>{};
  for (final contact in contacts) {
    (byName[contact.name.trim().toLowerCase()] ??= []).add(contact);
  }
  return {
    for (final MapEntry(:key, :value) in byName.entries)
      if (value.length == 1 && value.single.customName != null)
        key: value.single.customName!,
  };
}

/// [preferred] first (recent senders, or the open DM), then [others].
/// Names are trimmed, de-duplicated case-insensitively, and names that cannot
/// round-trip through `@[name]` are dropped. [excludeName] is the local node.
List<MentionCandidate> buildMentionCandidates({
  required Iterable<String> preferred,
  required Iterable<String> others,
  String? excludeName,
  String? preferredSubtitle,
  Map<String, String> customNames = const {},
}) {
  final seen = <String>{};
  final excluded = excludeName?.trim().toLowerCase();
  final out = <MentionCandidate>[];

  void add(String raw, int priority, String? subtitle) {
    final name = raw.trim();
    if (name.isEmpty || name.contains(']') || name.contains('\n')) return;
    final key = name.toLowerCase();
    if (excluded != null && excluded.isNotEmpty && key == excluded) return;
    if (!seen.add(key)) return;
    out.add(
      MentionCandidate(
        name: name,
        priority: priority,
        subtitle: subtitle,
        customName: customNames[key],
      ),
    );
  }

  for (final name in preferred) {
    add(name, 0, preferredSubtitle);
  }
  for (final name in others) {
    add(name, 1, null);
  }
  return out;
}

/// Fuzzy-ranked suggestions, at most [limit]. An empty [query] keeps
/// [candidates] order (recent senders, then contacts) and still caps the list.
List<MentionCandidate> rankMentionCandidates(
  List<MentionCandidate> candidates,
  String query, {
  int limit = 8,
}) {
  final List<MentionCandidate> ranked;
  if (query.trim().isEmpty) {
    ranked = candidates;
  } else {
    ranked = rankByFuzzy(candidates, (candidate) {
      final byName = _mentionMatch(candidate.name, query);
      final customName = candidate.customName;
      if (customName == null) return byName;
      final byCustom = _mentionMatch(customName, query);
      if (byName == null || byCustom == null) return byName ?? byCustom;
      return byCustom.rank.index < byName.rank.index ? byCustom : byName;
    }, tieBreak: (a, b) => a.priority.compareTo(b.priority));
  }
  if (ranked.length <= limit) return ranked;
  return ranked.sublist(0, limit);
}

FuzzyMatch? _mentionMatch(String name, String query) =>
    fuzzyMatch(name, query, typos: true, loosest: FuzzyRank.typo);
