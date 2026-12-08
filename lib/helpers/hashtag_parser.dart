import 'package:flutter_linkify/flutter_linkify.dart';

/// A `#tag` found in message text.
class HashtagMatch {
  final String tag;
  final String raw;
  final int start;
  final int end;

  const HashtagMatch({
    required this.tag,
    required this.raw,
    required this.start,
    required this.end,
  });
}

/// Linkify element for a hashtag token. [tag] is the name without `#`.
class HashtagElement extends LinkifyElement {
  final String tag;

  HashtagElement(this.tag, String raw) : super(raw);

  @override
  bool operator ==(Object other) => equals(other);

  @override
  int get hashCode => Object.hash(text, originText, tag);

  @override
  bool equals(other) =>
      other is HashtagElement && super.equals(other) && other.tag == tag;

  @override
  String toString() => "HashtagElement: '$text' ($tag)";
}

/// Finds hashtag tokens in plain message text.
///
/// A token is `#` plus a name the add-channel field can store: a letter or
/// number, then letters, numbers, `_` or `-`. A bare `#` is ignored, and
/// trailing punctuation stays outside the token. A `#` inside a URL, or glued
/// to a word (`C#`, `foo#bar`, `##tag`), is not a token.
class HashtagParser {
  HashtagParser._();

  /// Schemes and bare hosts that [UrlLinkifier] may leave as plain text,
  /// including a `#fragment`.
  static final RegExp urlLike = RegExp(
    r'(?:[a-zA-Z][a-zA-Z0-9+.-]*://|www\.|geo:|(?:[a-zA-Z0-9-]+\.)+[a-zA-Z]{2,}[/?#])[^\s]*',
    caseSensitive: false,
  );

  /// `#` not preceded by a letter, number, `_` or another `#`.
  static final RegExp token = RegExp(
    r'(?<![\p{L}\p{N}_#])#([\p{L}\p{N}][\p{L}\p{N}_-]*)',
    unicode: true,
  );

  static List<HashtagMatch> parse(String text) {
    if (text.isEmpty) return const [];
    final blocked = <({int start, int end})>[
      for (final match in urlLike.allMatches(text))
        (start: match.start, end: match.end),
    ];
    final matches = <HashtagMatch>[];
    for (final match in token.allMatches(text)) {
      if (_overlaps(match.start, match.end, blocked)) continue;
      final tag = match.group(1)!;
      matches.add(
        HashtagMatch(
          tag: tag,
          raw: match.group(0)!,
          start: match.start,
          end: match.end,
        ),
      );
    }
    return matches;
  }

  static bool _overlaps(
    int start,
    int end,
    List<({int start, int end})> ranges,
  ) {
    for (final range in ranges) {
      if (start < range.end && end > range.start) return true;
    }
    return false;
  }
}

/// Splits plain-text runs into hashtag and text elements.
///
/// Runs after URL linkification, so a `#fragment` already consumed as part of
/// a URL is left alone. A fragment left glued to the front of the following
/// text (no space after the URL) is left alone too.
class HashtagLinkifier extends Linkifier {
  const HashtagLinkifier();

  @override
  List<LinkifyElement> parse(
    List<LinkifyElement> elements,
    LinkifyOptions options,
  ) {
    final result = <LinkifyElement>[];
    for (final element in elements) {
      if (element is! TextElement) {
        result.add(element);
        continue;
      }
      // A URL or email element never includes the trailing space, so a
      // hashtag that starts this run is a fragment glued to that link.
      final gluedToUrl = result.isNotEmpty && result.last is LinkableElement;
      result.addAll(_split(element.text, skipLeading: gluedToUrl));
    }
    return result;
  }

  static List<LinkifyElement> _split(String text, {required bool skipLeading}) {
    final matches = HashtagParser.parse(text);
    if (matches.isEmpty) return [TextElement(text)];
    final elements = <LinkifyElement>[];
    var cursor = 0;
    for (final match in matches) {
      if (skipLeading && match.start == 0) {
        continue;
      }
      if (match.start > cursor) {
        elements.add(TextElement(text.substring(cursor, match.start)));
      }
      elements.add(HashtagElement(match.tag, match.raw));
      cursor = match.end;
    }
    if (elements.isEmpty) return [TextElement(text)];
    if (cursor < text.length) {
      elements.add(TextElement(text.substring(cursor)));
    }
    return elements;
  }
}
