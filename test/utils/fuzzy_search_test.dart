import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/utils/fuzzy_search.dart';

FuzzyRank? _rank(String candidate, String query, {bool typos = false}) {
  return fuzzyMatch(
    candidate,
    query,
    typos: typos,
    loosest: typos ? FuzzyRank.typo : FuzzyRank.subsequence,
  )?.rank;
}

void main() {
  test('separator-insensitive exact match for z-repeater', () {
    const name = 'z-repeater';
    for (final query in [
      'zrepeater',
      'z repeater',
      'Z_Repeater',
      'z.repeater',
    ]) {
      expect(_rank(name, query), FuzzyRank.exact, reason: query);
      expect(_rank(query, name), FuzzyRank.exact, reason: query);
    }
  });

  test('ranks exact above prefix, word start, substring, then subsequence', () {
    final names = [
      'BigBrother',
      'Big Repeater',
      'The Big One',
      'z-repeater',
      'Repeater North',
    ];
    final ranked = rankByFuzzy(names, (name) {
      return fuzzyMatch(name, 'big', typos: true, loosest: FuzzyRank.typo);
    });
    expect(ranked, ['BigBrother', 'Big Repeater', 'The Big One']);
    expect(_rank('Big Repeater', 'big'), FuzzyRank.prefix);
    expect(_rank('The Big One', 'big'), FuzzyRank.wordStart);
    expect(_rank('Amber', 'big'), isNull);
  });

  test('bgbro matches BigBrother as a subsequence and bb as initials', () {
    expect(_rank('BigBrother', 'bgbro'), FuzzyRank.subsequence);
    expect(_rank('Big Brother', 'bgbro'), FuzzyRank.subsequence);
    expect(_rank('BigBrother', 'bb'), FuzzyRank.wordStart);
    expect(_rank('BigBrother', 'bibr'), FuzzyRank.wordStart);
    expect(_rank('BigBrother', 'brother'), FuzzyRank.wordStart);
  });

  test('word starts outrank a later substring', () {
    expect(_rank('z-repeater', 'repeater'), FuzzyRank.wordStart);
    expect(_rank('My Acre Site', 'acre'), FuzzyRank.wordStart);
    expect(_rank('100acreage', 'acre'), FuzzyRank.substring);
    expect(_rank('tracker', 'ack'), FuzzyRank.substring);
  });

  test('diacritics and case fold', () {
    expect(_rank('Café Repeater', 'cafe'), FuzzyRank.prefix);
    expect(_rank('Zürich', 'zurich'), FuzzyRank.exact);
    expect(_rank('Straße', 'strasse'), FuzzyRank.exact);
    expect(_rank('Łódź Node', 'lodz'), FuzzyRank.prefix);
    expect(_rank('Иван', 'иван'), FuzzyRank.exact);
    // Supplementary-plane letters stay searchable (𠮷 is U+20BB7).
    expect(_rank('𠮷田', '𠮷'), FuzzyRank.prefix);
    expect(_rank('𠮷田', '𠮷田'), FuzzyRank.exact);
    expect(
      fuzzyMatch('node 𠮷田', '𠮷', loosest: FuzzyRank.substring)?.rank,
      FuzzyRank.wordStart,
    );
  });

  test('emoji and spaces stay matchable', () {
    expect(_rank('Bob 😀', '😀'), FuzzyRank.wordStart);
    expect(_rank('🔥 Repeater', 'repeater'), FuzzyRank.wordStart);
    expect(_rank('Bob 😀', 'bob'), FuzzyRank.prefix);
    expect(fuzzyCoveredRanges('ping z-repeater today', 'zrepeater'), [
      (start: 5, end: 15),
    ]);
  });

  test('a single wrong character can still match when typos are on', () {
    expect(_rank('z-repeater', 'zrepater', typos: true), isNotNull);
    expect(_rank('z-repeater', 'zxrepeater', typos: true), FuzzyRank.typo);
    expect(_rank('z-repeater', 'qqqqqq', typos: true), isNull);
    expect(_rank('z-repeater', 'zrepater'), isNotNull);
    expect(
      fuzzyMatch(
        'hello there',
        'helo',
        typos: false,
        loosest: FuzzyRank.substring,
      ),
      isNull,
    );
  });

  test('blank and punctuation-only queries do not match', () {
    expect(fuzzyMatch('z-repeater', ''), isNull);
    expect(fuzzyMatch('z-repeater', '   '), isNull);
    expect(fuzzyMatch('z-repeater', '---'), isNull);
  });

  test('ties keep the original order', () {
    final names = ['North Repeater', 'South Repeater', 'Repeater'];
    final ranked = rankByFuzzy(names, (name) => fuzzyMatch(name, 'repeater'));
    expect(ranked, ['Repeater', 'North Repeater', 'South Repeater']);
    final tied = rankByFuzzy(['cab', 'lab', 'nope'], (name) {
      return fuzzyMatch(name, 'ab');
    });
    expect(tied, ['cab', 'lab']);
  });

  test('best field wins', () {
    final match = fuzzyBest(['nothing', 'z-repeater'], 'zrepeater');
    expect(match?.rank, FuzzyRank.exact);
    expect(fuzzyBest(['nope', 'no'], 'zzz'), isNull);
  });

  test('hundreds of names stay fast across keystrokes', () {
    final names = [
      for (var i = 0; i < 400; i++) 'Node $i repeater-${i % 17}',
      'z-repeater',
    ];
    final watch = Stopwatch()..start();
    for (var pass = 0; pass < 30; pass++) {
      final hits = [
        for (final name in names)
          if (fuzzyMatch(name, 'zrepeater', typos: true) != null) name,
      ];
      expect(hits, ['z-repeater']);
    }
    watch.stop();
    expect(watch.elapsedMilliseconds, lessThan(800));
  });
}
