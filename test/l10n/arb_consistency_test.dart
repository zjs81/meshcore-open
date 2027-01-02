import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

/// Checks the texts of every language against the English template, so a
/// translation can be fixed in the ARB file without knowing plural rules.
void main() {
  final arbs = {
    for (final file in Directory('lib/l10n').listSync().whereType<File>())
      if (RegExp(r'app_(\w+)\.arb$').firstMatch(file.path) case final match?)
        match[1]!: _texts(file),
  };
  final english = arbs['en']!;

  /// Only ever called with a number that the fixed text fits.
  const fixedNumberIsFine = {
    'chat_resendSelectedConfirm', // At least one message is selected.
    'contactsSettings_hopLimitOption', // See hopLimitLabel.
  };

  for (final MapEntry(key: locale, value: texts) in arbs.entries) {
    final categories = _categories(locale);

    test('$locale has the keys and placeholders of the template', () {
      expect(english.keys.toSet().difference(texts.keys.toSet()), isEmpty);
      for (final MapEntry(:key, :value) in texts.entries) {
        // Removed from the app, not yet from the translations.
        if (!english.containsKey(key)) continue;
        expect(
          _Message(value).placeholders,
          _Message(english[key]!).placeholders,
          reason: '$locale $key: $value',
        );
      }
    });

    test('$locale has every plural form its numbers need', () {
      for (final MapEntry(:key, :value) in texts.entries) {
        // English has one text for all numbers, as it is the same for 1.
        final template = _Message(english[key] ?? '').plurals;
        if (!template.any((plural) => plural.forms.containsKey('one'))) {
          continue;
        }
        for (final plural in _Message(value).plurals) {
          final other = plural.forms['other'];
          expect(other, isNotNull, reason: '$locale $key: $value');
          // Without a word there is nothing to inflect.
          if (!_hasWord(other!)) continue;
          expect(
            categories.keys.toSet().difference(plural.forms.keys.toSet()),
            isEmpty,
            reason: '$locale $key lacks these forms: $value',
          );
        }
      }
    });

    test('$locale shows the number in every form that covers several', () {
      for (final MapEntry(:key, :value) in texts.entries) {
        if (fixedNumberIsFine.contains(key)) continue;
        for (final plural in _Message(value).plurals) {
          final number = '{${plural.variable}}';
          if (!plural.forms['other']!.contains(number)) continue;
          for (final MapEntry(key: form, value: text) in plural.forms.entries) {
            final numbers = {...?categories[form]};
            // A form of its own takes zero away from the others.
            if (plural.forms.containsKey('zero')) numbers.remove(0);
            if (numbers.length < 2) continue;
            expect(
              text,
              contains(number),
              reason:
                  '$locale $key uses "$form" for ${numbers.take(4)}: $value',
            );
          }
        }
      }
    });
  }
}

Map<String, String> _texts(File file) {
  final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  return {
    for (final MapEntry(:key, :value) in json.entries)
      if (!key.startsWith('@') && value is String) key: value,
  };
}

/// The whole numbers each plural form stands for in [locale], from the same
/// rules the app uses. `other` is left out, as every text has it.
Map<String, Set<int>> _categories(String locale) {
  final numbers = <String, Set<int>>{};
  for (var n = 0; n <= 200; n++) {
    final form = Intl.pluralLogic(
      n,
      locale: locale,
      one: 'one',
      two: 'two',
      few: 'few',
      many: 'many',
      other: 'other',
      useExplicitNumberCases: false,
    );
    if (form != 'other') (numbers[form] ??= {}).add(n);
  }
  return numbers;
}

bool _hasWord(String text) => RegExp(
  r'\p{L}',
  unicode: true,
).hasMatch(text.replaceAll(RegExp(r'\{\w+\}'), ''));

class _Plural {
  final String variable;

  /// By the names the generated code uses, so `=1` and `one` are the same.
  final Map<String, String> forms;
  _Plural(this.variable, this.forms);
}

class _Message {
  final placeholders = <String>{};
  final plurals = <_Plural>[];

  _Message(String text) {
    _read(text);
  }

  void _read(String text) {
    var at = 0;
    while ((at = text.indexOf('{', at)) != -1) {
      final end = _closing(text, at);
      final inner = text.substring(at + 1, end);
      final plural = RegExp(r'^\s*(\w+)\s*,\s*plural\s*,').firstMatch(inner);
      if (plural == null) {
        placeholders.add(inner.split(',').first.trim());
      } else {
        placeholders.add(plural[1]!);
        plurals.add(_Plural(plural[1]!, _forms(inner.substring(plural.end))));
      }
      at = end + 1;
    }
  }

  Map<String, String> _forms(String text) {
    const names = {'=0': 'zero', '=1': 'one', '=2': 'two'};
    final forms = <String, String>{};
    var at = 0;
    for (;;) {
      final open = text.indexOf('{', at);
      if (open == -1) return forms;
      final end = _closing(text, open);
      final name = text.substring(at, open).trim();
      final form = text.substring(open + 1, end);
      forms[names[name] ?? name] = form;
      _read(form);
      at = end + 1;
    }
  }

  static int _closing(String text, int open) {
    var depth = 0;
    for (var i = open; i < text.length; i++) {
      if (text[i] == '{') depth++;
      if (text[i] == '}' && --depth == 0) return i;
    }
    throw FormatException('Unclosed brace', text, open);
  }
}
