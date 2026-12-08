import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mention_autocomplete.dart';

void main() {
  test('an @ at a word start is the active mention', () {
    final value = TextEditingValue(
      text: 'hello @big',
      selection: const TextSelection.collapsed(offset: 10),
    );
    final mention = activeMentionOf(value);
    expect(mention?.start, 6);
    expect(mention?.query, 'big');
  });

  test('a selection, a space, or a mid-word @ dismisses it', () {
    expect(activeMentionIn('hello @big bro', 14), isNull);
    expect(activeMentionIn('mail@maya', 9), isNull);
    expect(
      activeMentionOf(
        const TextEditingValue(
          text: '@maya',
          selection: TextSelection(baseOffset: 0, extentOffset: 3),
        ),
      ),
      isNull,
    );
  });

  test('applyMention writes @[Name] and leaves the caret after it', () {
    const value = TextEditingValue(
      text: 'see @zrep',
      selection: TextSelection.collapsed(offset: 9),
    );
    final mention = activeMentionOf(value)!;
    final next = applyMention(value, mention, 'z-repeater');
    expect(next.text, 'see @[z-repeater] ');
    expect(next.selection.extentOffset, next.text.length);
    expect(mentionToken('Ranger 🌲 Pat'), '@[Ranger 🌲 Pat] ');
  });

  test('candidates prefer recent names, drop self, and de-duplicate', () {
    final candidates = buildMentionCandidates(
      preferred: [' Maya ', 'Maya', 'Self'],
      others: ['z-repeater', 'maya', 'Bad]Name', 'Big Brother'],
      excludeName: 'Self',
      preferredSubtitle: 'Recent',
    );
    expect(candidates.map((c) => c.name), [
      'Maya',
      'z-repeater',
      'Big Brother',
    ]);
    expect(candidates.first.subtitle, 'Recent');
    expect(candidates.first.priority, 0);
    expect(candidates.last.priority, 1);
  });

  test('ranking is fuzzy and keeps recent names ahead of equal matches', () {
    final candidates = buildMentionCandidates(
      preferred: ['Zig Repeater'],
      others: ['z-repeater', 'Big Brother', 'North Repeater'],
    );
    expect(rankMentionCandidates(candidates, 'zrepeater').map((c) => c.name), [
      'z-repeater',
    ]);
    expect(rankMentionCandidates(candidates, 'repeater').map((c) => c.name), [
      'Zig Repeater',
      'z-repeater',
      'North Repeater',
    ]);
    expect(rankMentionCandidates(candidates, 'bgbro').map((c) => c.name), [
      'Big Brother',
    ]);
    expect(rankMentionCandidates(candidates, '').length, 4);
  });
}
