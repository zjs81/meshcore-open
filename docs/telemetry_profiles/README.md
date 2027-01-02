# Telemetry label profiles

A label profile renames Cayenne LPP telemetry for one kind of node, so
"Channel 111 · Digital Input 2" reads "LTE · Modem: Running". It is display
only: parsing never changes.

- Schema: [telemetry-label-profile.schema.json](telemetry-label-profile.schema.json)
  (JSON Schema 2020-12).
- No profile is built into the app. Profiles are added by importing JSON
  (Open file or Paste JSON in the telemetry label sheet).
- Example: [rak-lte-repeater.profile.json](rak-lte-repeater.profile.json) for the
  MeshCore RAK LTE Repeater firmware. Import it on the phone to use it.
- Check a profile: `npm install --no-save ajv && node validate.mjs` in this
  folder validates every `*.profile.json` here against the schema and tests
  the example firmware regexes.

## Fields

| Field | Effect |
|---|---|
| `channels[]` | a label for one fixed `channel` + `lppType` (the value key from `CayenneLpp.parseByChannel`, e.g. `digitalInput`) |
| `sensorRules[]` (v2) | a label set for a sensor whose channel floats: claims every channel in `channelRange` whose values include all `requireTypes` |
| `group` | replaces the "Channel N" header; entries with the same group share one card. In a rule, `{channel}` is replaced by the channel number |
| `name` | replaces the type label ("Digital Input") |
| `unit` | suffix after the number |
| `valueWords` | integer value to text ("2" to "Running") |
| `scale` | `raw * multiply + offset`, rounded to `decimals` |
| `format` | `duration` (seconds as "1 h 5 m", two largest units) or `boolean` (0 = No) |
| `hide` | hides the field |
| `note` | not shown inline: the info button beside the value shows it |
| `match.firmwareVersionRegex` | auto-applies the profile when the node's `ver` reply matches |

A label with none of `unit`, `valueWords`, `scale` or `format` keeps the app's
own value text (battery %, °C/°F, etc.) and only changes the name and group.

Explicit `channels` entries win over `sensorRules` for the same channel and type.
When a type repeats in one channel, `lppType` matches its first value; the
second keeps the app's label ("Temperature 2").
Rules are tried in order; the first whose range and types fit claims the channel.

## Versions

- `schemaVersion: 1`: `channels` only (at least one).
- `schemaVersion: 2`: adds `sensorRules`; `channels` may be empty if there is
  at least one rule. `sensorRules` under version 1 is an error.

Every version 1 file is a valid profile as-is; the app reads both versions and
there is nothing to migrate. Export writes the version the profile was loaded
with.

## How a contact gets a profile

1. After an admin login to a repeater the app sends `ver` once per app session
   and caches the reply for that contact.
2. With no manual choice, the first profile whose `firmwareVersionRegex`
   matches the cached reply is used, in import order.
3. The telemetry screen's label button lets you pick a profile or "None" for
   that contact, or go back to automatic. Profiles can be imported from and
   exported to JSON there; importing a profile with an `id` that is
   already there replaces it.
