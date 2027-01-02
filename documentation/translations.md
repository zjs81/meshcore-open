# Translations

The app comes in 19 languages, with Portuguese for Brazil and for Portugal. Most texts were translated by machine and have not been read by a native speaker. If something reads odd in your language, you can fix it here. You don't need to be able to program.

## Fix a text on GitHub

1. Open [`lib/l10n`](https://github.com/zjs81/meshcore-open/tree/dev/lib/l10n) and choose your language's file, such as `app_de.arb` for German. Leave the `.dart` files alone: they are made from the `.arb` files.
2. Click the pencil and search for the text. GitHub offers to make your own copy of the project first; accept that.
3. Change only the part after the colon:

   ```json
   "common_cancel": "Abbrechen",
   ```

4. Click **Commit changes** and then **Propose changes**. As the target, choose the `dev` branch. Say in the description which language you speak and what was wrong.

Not sure which file or text it is? [Open an issue](https://github.com/zjs81/meshcore-open/issues/new) with a screenshot and your suggestion.

`app_en.arb` has the English text and, for some keys, a `description` of where it appears.

## Keep the placeholders

Names in braces are filled in by the app. Keep them exactly as they are, but put them where your language needs them:

```json
"channels_channelDeleteFailed": "Kanal {name} konnte nicht gelöscht werden"
```

## Texts that depend on a number

```json
"pathMap_hopCount": "{count, plural, =1{1 skok} few{{count} skoki} many{{count} skoków} other{{count} skoku}}"
```

Each part is the text for some numbers. Translate what is inside the inner braces, and keep `{count, plural,` and names such as `few`.

- Languages need different parts. German has `one` and `other`, Polish also `few` and `many`, Slovenian `two` and `few`, Japanese only `other`. The [Unicode table](https://www.unicode.org/cldr/charts/latest/supplemental/language_plural_rules.html) lists them all.
- `one` is not always 1. In Russian it also stands for 21 and 31, in French for 0. Write `{count}` there, not a fixed 1. `=1` means the same as `one` here.
- `=0` is for a text of its own when there are none.

`test/l10n/arb_consistency_test.dart` checks placeholders and number forms of every language. If you got one wrong, the test names the text.

## Words and tone

- Radio terms stay in English in every language: Flood, Zero Hop, hop, SNR, RSSI, LoRa, advert, repeater names and CLI commands. Where your language already uses its own word for one of them, keep to that word everywhere.
- Keep it short. Buttons and tabs have little room, and many people use large text.
- The description under a setting has no full stop at the end.
- Write in normal case. The app sets capitals itself where the design needs them.
- Use one form of address in the whole language:

| Language | Address |
|---|---|
| German | "du" and "dein", lower case, never "Sie". Where no address is needed, use none: "QR-Code scannen" |
| French | formal ("vous") |
| Dutch | informal ("je") |

For other languages nothing is decided yet. Spanish, for example, mixes "tú" and "usted". If you speak one of them, suggest a form in an issue before you change many texts.

## With the project on your computer

After a change in an `.arb` file, make the Dart files again and commit both:

```sh
flutter gen-l10n
flutter test test/l10n
```

A new text goes into `app_en.arb` first and then into all other files. `untranslated.json` lists what is missing. `tools/translate.py` can fill gaps with a local model through [Ollama](https://ollama.com):

```sh
python3 tools/translate.py --in lib/l10n/app_en.arb --l10n-dir lib/l10n --missing-only
```

Read what it writes before you commit it. It is often wrong with radio terms and number forms.

## Add a language

1. Copy `app_en.arb` to `app_<code>.arb`, set `@@locale` to the code and translate the texts. Leave out the `@` entries.
2. Run `flutter gen-l10n`.
3. Add the language, by its own name, to `appLanguages` in `lib/widgets/language_picker_sheet.dart`.
4. Add it to the lists in `README.md`, [Settings](settings.md) and [Additional Features](additional-features.md).
5. Look at the app in that language with large text on a small phone.

A right-to-left language such as Arabic needs more than texts, because no screen has been checked that way. Open an issue first.
