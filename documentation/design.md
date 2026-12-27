# UI Design Reference

How MeshCore Open's interface is built today, and the rules to follow when adding or changing UI. Every value below comes from the code it cites. If you change one of those sources, or settle on a new pattern, update this page in the same change.

The source of truth is `lib/theme/mesh_theme.dart` (theme), `lib/widgets/mesh_ui.dart` (shared widgets), `lib/widgets/settings_reveal.dart` (reveal-on-enable and settings sliders), `lib/widgets/mesh_nav_tile.dart` (settings rows) and `lib/widgets/unsaved_changes_guard.dart` (Save and the leave warning on pages that save to a radio). Where the code disagrees with this page, fix one of them; do not copy the inconsistency.

## 1. Principles

- **Readable first.** Many users are older. Use the sizes in [Typography](#3-typography) as minimums, keep text and icons high-contrast, and never use colour as the only signal.
- **Theme and shared widgets, not ad-hoc values.** Take colours from `Theme.of(context).colorScheme` (or the theme extensions), text styles from `Theme.of(context).textTheme`, radii from `MeshRadii`, and build rows, cards, menus and sheets from the shared widgets in section 5.
- **Every label must survive a long translation.** The app ships 20 locales (19 languages). Text wraps or scales; it never clips or breaks mid-word.
- **Respect the system text size.** The app does not clamp the system text scale (only `ReviewModeBanner` uses `MediaQuery.withClampedTextScaling`). Layouts must grow, wrap or scroll at large scales.
- **Material only.** No Cupertino widgets (`AGENTS.md`).

## 2. Colour and theme

`lib/main.dart` applies `MeshTheme.light()`, `MeshTheme.dark()`, or `MeshTheme.fromCustom(customTheme)` for custom, preset and holiday themes. All three go through `MeshTheme._build`, so component themes are identical; only the `ColorScheme` and three extensions change.

| Need | Use |
|---|---|
| Page background | `scheme.surface` (scaffold default) |
| Card / sheet / dialog / menu surface | `scheme.surfaceContainerLow` (cards, sheets, dialogs), `surfaceContainerHigh` (popup menus, snackbars, input fill) |
| Primary text | `scheme.onSurface` |
| Secondary text, icons, subtitles | `scheme.onSurfaceVariant` (the default `iconTheme` colour) |
| Borders and dividers | `scheme.outlineVariant` (card borders, dividers); `scheme.outline` (stronger: outlined buttons, input border) |
| Accent, selection, primary actions | `scheme.primary` / `onPrimary` |
| Destructive or error | `scheme.error`; banners use `errorContainer` / `onErrorContainer` |
| Warning | `scheme.tertiary` (amber), or `MeshPalette.warn` |
| Good / bad signal | `MeshTheme.snrColor(snr, blocked:)`; `MeshPalette.signal`, `.warn`, `.alert` for status ramps (e.g. battery in `repeater_status_screen.dart`) |
| Own chat bubbles | `MeshBubbleTheme.of(context)` |
| Map overlays and markers | `MapPalette`, `MeshMapTheme.of(context)`; line-of-sight charts use `LosPalette` |
| Floating map chrome (zoom buttons, panels, toggles) | `ColorScheme` roles like a card: `surfaceContainerLow`, `outlineVariant`, `onSurface`. On desktop, overlays at the top of a path map start at `pathMapTopOverlayInset()` (`path_map_scaffold.dart`) so they clear the zoom buttons |
| Coloured text or icon on a tinted background | pass it through `readableAccent(color, background, minContrast:)` (`mesh_ui.dart`), 4.5 for text, 3 for icons |

Rules:

- Do not use `MeshPalette.ink*`, `bg*` or `line*` directly in normal screens. They are the dark-theme values and are wrong in the light theme and in custom themes. Use the matching `ColorScheme` role.
- Do not use raw `Colors.red`, `Colors.grey[600]` and so on for UI chrome.
- Status colours (`error`, `tertiary`, `secondary`) are copied from the stock scheme of the same brightness in `fromCustom`, so they keep their meaning in custom themes.
- A disabled destructive or warning control drops its `error` / `tertiary` colour and shows only the normal disabled look: pass `null` as the colour of `MeshMenuItemRow`, the icon or the `ListTile` text, and leave out `MeshNavTile`'s `titleColor` / `iconColor` while `onTap` is null. Examples: Clear chat and Delete channel while offline, Discovered Contacts Delete all, Reboot and Delete All Contacts in Settings while offline, Reset Learning with nothing learned.
- `StatusChip` shows how to colour a status: the label keeps `onSurface`, and only the dot or icon carries the colour.
- List rows read the theme with their own context. In a `ListView.builder`, `ListView.separated` or `GridView.builder` item builder, the builder's `context` belongs to the list: do not pass it to code that reads `Theme.of`, `context.l10n` or `MediaQuery`. Make the row its own widget or wrap it in a `Builder`. Otherwise Flutter can skip the rows after a light/dark or language switch, and they keep the old colours or text.

Custom, preset and holiday themes (colours, icons, map markers, chat backgrounds) are described in [themes.md](themes.md). Use `ThemedIcon(ThemeIconSlot.…)` for the icons a theme can replace (tabs, send, settings, node avatars).

## 3. Typography

Fonts (`MeshFonts`): `Inter` (sans, the default), `JetBrains Mono` (mono), each with system fallbacks. `MeshTheme.display()` (serif) exists but is not used.

The text theme is the Material 3 2021 type scale (`Typography.material2021`) with Inter and `onSurface` colour applied in `MeshTheme._build`. Sizes are Flutter's defaults:

| Style | Size / weight | Used for |
|---|---|---|
| `titleLarge` | 22 / 400 | Rare large headings |
| `titleMedium` | 16 / 500 | Sheet titles (`BottomSheetHeader`, w700), empty-state titles (`EmptyState`, w600) |
| `titleSmall` | 14 / 500 | Sub-headings inside cards, banner titles (`RadioDisconnectedBanner`, w700) |
| `bodyLarge` | 16 / 400 | Body text; **settings tile titles at w600** (`meshTileTitleStyle`) |
| `bodyMedium` | 14 / 400 | Default `Text`; tile subtitles in `onSurfaceVariant` |
| `bodySmall` | 12 / 400 | Sheet subtitles, captions |
| `labelMedium` | 12 / 500 | Bottom navigation labels (`QuickSwitchBar`) |
| `labelSmall` | 11 / 500 | Avoid for anything the user must read |

Component text set explicitly in `MeshTheme._build`:

| Component | Style |
|---|---|
| App bar title | 20, w600, letter-spacing -0.2 |
| Filled / elevated button | 14, w600 |
| Segmented button | 13, w600 |
| Tab bar | 13.5, w700 selected, w500 unselected |
| Chip label | 12.5, w600 |
| Snackbar content | 16 |
| Tooltip | 12 |
| Slider value label | mono 12 |

Which style to use:

| Text | Style |
|---|---|
| Screen title | App bar default (20/w600); don't override |
| Section header above a card | `SectionHeader` (upper-cased `MeshTheme.accentLabel`, 13, w700, letter-spacing 0.6, `onSurfaceVariant`; a long label wraps; a `trailing` widget gets at most 60% of the width, so the label keeps room to wrap by words) |
| Settings / list row title | `meshTileTitleStyle(theme)` = `bodyLarge` w600. Inside `MeshSettingsTileTheme`, stock `ListTile`/`SwitchListTile`/`CheckboxListTile` titles get it automatically |
| Row subtitle | `bodyMedium`, `onSurfaceVariant` (stock `ListTile` default; `MeshNavTile` sets it) |
| Body copy, dialog content | `bodyMedium` / `bodyLarge` |
| Numbers, units, keys, hashes, CLI output, counts | `MeshTheme.mono(...)` (tabular figures). `StatTile` values are mono 20/w600 with a mono 12 unit |
| Timestamps, meta text | 12 minimum (`bodySmall` or `fontSize: 12`) |
| Chat message body | 14 × chat text scale (`chat_screen.dart` `bodyFontSize`) |

Minimum sizes: no hard-coded `fontSize` below 12 exists in `lib/screens` or `lib/widgets`; keep it that way. `MeshTheme.accentLabel()` defaults to 11, so always pass `fontSize:` (12 or more). Prefer a `textTheme` style over a literal `fontSize`.

**Chat text scale.** `ChatTextScaleService` (0.8–1.8, pinch in `chat_zoom_wrapper.dart`, slider with a live sample in `chat_text_size_setting.dart`) multiplies chat text only. It stacks with the system scale. Read it with `context.select<ChatTextScaleService, double>((s) => s.scale)`.

## 4. Spacing, shape and sizing

| Thing | Value | Source |
|---|---|---|
| Screen side padding | 16 | `MeshCard.margin`, `SectionHeader.padding`, `MeshNavTile.padding` |
| Card | margin 16 horizontal / 4 vertical, padding 14, radius `MeshRadii.md` (14), 1px `outlineVariant` border, `surfaceContainerLow` fill, no elevation | `MeshCard` |
| Card holding tiles | `MeshCard(padding: EdgeInsets.zero)`, rows separated by `Divider(height: 1, indent: 16)` | `app_settings_screen.dart`, `settings_screen.dart` |
| Nested items in a card list | One `MeshCard` per item, child cards indented 16px per level (at most 4 levels) right after their parent, with a "Child of" line in `bodyMedium` `onSurfaceVariant` so the nesting isn't shown by position alone | `repeater_regions_screen.dart` |
| Section header | padding 16, 20, 16, 8 (LTRB) | `SectionHeader` |
| Settings row | padding 16 / 12, 24px icon, 16 gap, chevron 24 | `MeshNavTile` |
| Switch row | `SwitchListTile`, `contentPadding` 16 / 4, `secondary` icon size 24 | `app_settings_screen.dart` |
| Slider row | `SettingsValueSlider` (`ListTile`), `contentPadding` 16 / 4, `leading` icon size 24, 16 gap | `settings_reveal.dart` |
| Popup menu row | 20px icon, 12 gap | `MeshMenuItemRow` |
| Banner | padding 16 / 12, 24px icon, 12 gap | `RadioDisconnectedBanner` |
| Sheet header | padding 20, 8, 8, 4 (LTRB), 36×4 drag handle | `BottomSheetHeader` |
| Radii | `MeshRadii.xs` 6, `sm` 10, `md` 14 (cards, inputs, menus, snackbars, list tiles), `lg` 18 (sheets, dialogs), `xl` 24, `pill` 999 (buttons, chips, FAB) | `MeshRadii` |
| Default icon size | 22 | `iconTheme` |
| Avatar | 40; initials from letters and digits only (`avatarInitials`), else a person icon. Pass a hop's hex prefix, not a "(AB) Name" label | `AvatarCircle` |
| List bottom padding under a FAB | 88 | `channels_screen.dart` |

Every settings row — including sliders, selectors, child rows revealed inside `SettingsReveal`, and model rows in `ModelDownloadList` — uses a vertically centred 24px leading icon with a 16px gap (`MeshNavTile`, `SwitchListTile.secondary`, or `ListTile.leading`) so titles align vertically across a card.

Icon sizes in use: 24 for tile and banner icons, 20 for menu icons and small action buttons, 18 for inline refresh icons and spinners. Keep tappable icons at 20 or more.

**Tap targets.** Keep Flutter's 48×48 minimum (the default `materialTapTargetSize` and `IconButton` size). Don't shrink with `VisualDensity.compact`, `MaterialTapTargetSize.shrinkWrap` or small `BoxConstraints` unless the control sits inside a larger tappable row.

## 5. Components

| Need | Use | Notes |
|---|---|---|
| Group of related content | `MeshCard` | `onTap`/`onLongPress` give ink feedback; long-press adds a selection haptic |
| Label above a group | `SectionHeader(label, trailing:)` | Upper-cases for you; pass the normal-case l10n string |
| Settings navigation row | `MeshNavTile` | `onTap: null` dims it to 50 % and reports it as disabled; use `subtitle` to say why. `iconSlot` shows a themeable icon (e.g. node types, as in the contact list) |
| Settings switch | `SwitchListTile` inside `MeshSettingsTileTheme` | Wrap the settings screen body once in `MeshSettingsTileTheme` |
| Choosing several items | `CheckboxListTile` rows in `SectionHeader` + `MeshCard(padding: EdgeInsets.zero)` groups, split by `Divider(height: 1, indent: 16)` | 24px `secondary` icon, trailing checkbox, `contentPadding` 16 / 4, like a switch row. List only the items that apply rather than disabled ones. A long list starts with a tristate "Select All" row (`Icons.select_all`) in its own card: it ticks every listed item, or clears them once all are ticked, and shows a dash when only some are. `BackupItemList` (Create Backup, Restore Backup) |
| Switch that reveals more controls | `SettingsReveal` | 200ms height ease, `surfaceContainerHighest`, 16px start indent. See [Reveal on enable](#reveal-on-enable) |
| Settings slider | `SettingsValueSlider` | Requires a 24px `icon` (`ListTile.leading`). The title includes the selected number, so it stays visible. The drag bubble repeats it; pass `valueLabel` when the number has a unit (`120%`) |
| Read-only value in a settings row | 24px `onSurfaceVariant` icon, title (`meshTileTitleStyle`), the value on its own line in `MeshTheme.mono` 15 w500 `onSurface`, subtitle `bodyMedium` `onSurfaceVariant` | Same value style as the Device Info cells; not `StatTile`, which is for status screens (Node Name message length) |
| Read-only details page | `DeviceInfoScreen` (`screens/device_info_screen.dart`) | A header `MeshCard(padding: EdgeInsets.zero)` with the name (mono 20, the `StatTile` value size), status line and `StatusChip`s centred, then a key row (mono key, ellipsized, chevron 24; opens Share Contact). A refresh button in the app bar asks again for everything, disabled while it runs ([Progress bars](#progress-bars) rule 7). Then a `SectionHeader` and a grid of `StatTile`s, then sections of label-over-value cells: label `bodyMedium` `onSurfaceVariant`, value `MeshTheme.mono` 15 w500, optional `bodySmall` line under it, rows split by `Divider(height: 1)`. Both grids use two columns, and one when (width - 32) / text scale is under 240; a half-width item left alone on its row spans it, and the two items of a row are as tall as the taller one. Unknown values are left out rather than shown as `—`; only the Battery tile stays, showing `—`, and the Noise Floor tile while the radio has not measured it (it reports 0). The key row uses a 20px key icon with a 12px gap, a cell's line under its value is mono 12 only for the link address, and rows are split by full-width dividers. Each tile and each cell's text is one screen reader unit (`MergeSemantics`); the PIN cell's eye button stays separate. The header rows and cells are `DetailLinkRow`, `DetailCell` and `DetailCard` (`widgets/detail_card.dart`). The repeater Device Info page (`screens/repeater_device_info_screen.dart`) uses them too: a type line under the name, role and path chips, a location row under the key row (opens the Location page), and the routing mode button before refresh, as on the other repeater tools. Its refresh asks again only for what the page asked on its own (firmware and operator info); values an admin asks for are asked again from their own cells |
| Tile or cell that runs an action or opens a page | `StatTile(onTap:, hint:, busy:)`, or a `DetailCell` with `onTap` and `hint`: a 20px `onSurfaceVariant` chevron ends the label row (tile) or the cell, like the Settings row for the same action; the hint names the action or page when the label doesn't. A tile that toggles a filter takes `selected:` and has no chevron (see Filter by a summary). While the action waits for the radio, `busy` swaps the chevron for the 18px spinner ([Progress bars](#progress-bars) rule 7) | On Device Info, Uptime reboots and Radio Clock syncs the time through the same code as Settings (`utils/radio_actions.dart`); Battery opens Telemetry; Noise Floor opens Radio Stats; Contacts switches to its tab, as the bottom bar does; Channels opens the Manage channels page (`ChannelsScreen`). Exception: the Device Info header's name and chips open Node Name (while connected) with no chevron, which would push the centred block off centre; the button hint names the page. A value asked for only on a tap shows "Tap to load" in body text (`placeholder: true`) until then, and "Loading..." beside the spinner while it is asked; once loaded, `tapIcon: Icons.refresh` asks again for that value alone. A note the node gave instead of a value ("Not available on this board", "Not set") keeps the placeholder style and isn't asked again (repeater Device Info, Admin Details) |
| Copy one value | A copy `IconButton` (`Icons.content_copy`, tooltip `common_copy`) as the cell's `trailing`, the same shape as the PIN cell's eye button; a snackbar names what was copied | Repeater Device Info: Firmware, Operator Info. Where a card has several copy buttons (Packets Heard details and byte fields), each tooltip names what it copies ("Copy Path", "Copy Hash") |
| A point on a map | Location page (`NodeLocationScreen`): `CoordinateMapScreen(details:)`, the live map (pan, zoom and centre buttons), with the details instead of the floating coordinates label and the app bar actions. The details follow Share Contact: name and type centred, a Coordinates section, then Copy and Open in maps. They sit under the map, at most half the space under the app bar (they scroll beyond that); when that space is under 400 (a phone turned sideways) they go beside the map, up to 360 wide, so the map keeps room for its zoom and centre buttons | Opened from the repeater Device Info location row |
| Sort above a list | `SectionHeader(label, trailing: SortFilterMenu(child:))` (Repeaters Heard) | The label shows the count ("Repeaters (5)", as other headings with counts); the trailing label reads "Sort: Packets" in `labelLarge` `primary` with pill-shaped ink, followed by a 24 px `arrow_drop_down` that lines up with the cards' chevrons (end padding 12); at least 48 px tall (the header's padding drops to 4 / 0 beside it, so the label sits where a plain header puts it), at most 60% of the header's width (screen width - 32) beside the label, and the text wraps. The menu is the usual "Sort by" list with a check on the current order. While `StatTileGrid.twoColumnsFor` is false (large text) it goes on its own line under the label, end-aligned. Hidden while the list is empty. A clear-filter button has the same look (Packets Heard: "Clear Filter" with a 20 px `close` icon in `primary`, pill ink, 48 px tall, the icon lined up with the cards' chevrons: end padding 12), but sits beside a column with the `SectionHeader` (label and description, normal spacing), centred on the label line, so nothing moves when a filter turns on; at large text it goes under them, end-aligned. The label then reads "Packets (6 of 16)" instead of "Packets (16)" |
| Link to the page behind a section | `Divider(height: 1)` + `MeshNavTile(icon:, title:)` as the last row of the section's card, no subtitle; when the section has no card of its own, the row gets its own `MeshCard(padding: EdgeInsets.zero)` | Title is the target page's name (Telemetry, Radio Settings, Radio Stats, Privacy Settings on Device Info; Packets Heard and Repeaters Heard on Radio Stats) |
| Settings row that opens a status page | 24px `onSurfaceVariant` icon and 16px gap like `MeshNavTile` (`Icons.router_outlined`), mono name, a status line when needed, `StatusChip`s, chevron (`DeviceInfoSettingsRow`) | Shares its name, line and chips with the page header, so both read the same; the row keeps them left-aligned, the header centres them |
| Settings choice from a long list | `ListTile` with a 24px `leading` icon, title and subtitle, and a `DropdownButtonFormField` under the subtitle | Same row shape as `SettingsValueSlider`; no label or helper inside the field (Hop limit in Contact Settings) |
| Settings saved to a radio | `SaveToRadioPage(title:, hasChanges:, onSave:, children:)` | See [Settings pages](#settings-pages). A custom scaffold uses `UnsavedChangesGuard` + `SaveChangesAction` |
| Section explanation | `SectionHeader(label, description:)` | One or two short sentences in `bodyMedium` `onSurfaceVariant` under the label, for a note that belongs to one section (Node Name, Location) |
| Option that needs a longer explanation | `MeshCard(padding: EdgeInsets.zero)`: explanation text, `Divider(height: 1, indent: 16, endIndent: 16)`, the switch row, divider, optional note | Text in `bodyMedium` `onSurfaceVariant`, padding 16 / 14, so it reads like tile subtitles. The dividers are inset on both sides to match the text (Off-Grid Repeat Mode) |
| Note at the top of a page or section | `MeshInfoCard(text)` | Info icon and `bodyMedium` text in a `MeshCard`; one or two short sentences (Add Contact, Privacy, Radio Stats). A note about what to do after the page's main action goes at the end instead (Share Contact, for chat contacts only) |
| Text field with a byte limit | `TextField` with `x / max` as `suffixIcon` (Node Name) | Count always visible. Input past the limit is allowed: the count turns `error`, `errorText` says how far over, and Save is disabled. Don't block input silently |
| Choosing a point on a map | `LocationPickerScreen(initial:)` | Page with a fixed centre pin; returns the `LatLng` to the form |
| Choosing a file | `MeshNavTile` with `Icons.file_open_outlined` in a `MeshCard(padding: EdgeInsets.zero)` | The subtitle shows the chosen file name, or a short hint before one is chosen. Fields that depend on the file follow in the same card after `Divider(height: 1, indent: 16)`, in `Padding(all: 14)` (Restore Backup). A file the page can't use is not taken: a snackbar says why, and the page keeps what it showed |
| Saving a file | `saveTextFile` (`utils/file_save.dart`) | Download on web, save dialog on desktop, share sheet on phones. `null` means cancelled and shows nothing; the caller shows its own snackbar (Export Data, Create Backup, Device Info, Discovered Contacts, Themes) |
| Password or key field | `TextField` with a show/hide `IconButton` as `suffixIcon` | `Icons.visibility_outlined` / `Icons.visibility_off_outlined` with a Show / Hide tooltip; `autocorrect` and `enableSuggestions` off. `BackupPasswordField` (Create Backup, Restore Backup), the IPFS API key in App Settings. While a typed value is being checked, an 18px spinner sits before the show/hide button (Restore Backup) |
| Pick one of several contacts, then open it | `showHeardRepeaterChooser` (`screens/repeaters_heard_screen.dart`): `showMeshSheet` returning the contact, `BottomSheetHeader` with a short reason as the subtitle, one `MeshNavTile` per contact (node type icon in its contact colour, through `readableAccent` (3:1), name, start of the key and last seen) | No selected state, so not `MeshSheetOption`: the sheet closes on a tap and the caller opens what a single contact would (login on Repeaters Heard, node sheet from the app bar signal dialog) |
| Radio-style choice in a sheet | `MeshSheetOption` | Used by the language picker (languages by their own names, never translated), map time filter and compression page. Optional `subtitle` explains the option; `onTap: null` disables it. Selected rows show a filled radio icon **and** a bold title, with `selected` semantics |
| Per-chat setting | Overflow-menu item `[icon] Label: value` that opens a dedicated page (`ChatCompressionScreen` in `screens/chat_compression_screen.dart`) | Same `Label: value` pattern as the channel `Notifications: ...` item. Page: centred `AdaptiveAppBarTitle`, `SectionHeader` with a one-sentence description, a `MeshCard(padding: EdgeInsets.zero)` of `MeshSheetOption` rows split by `Divider(height: 1, indent: 16)`, short notes per option, a `MeshInfoCard` when the choice is locked, an error `MeshCard` when a save fails, and a spinner in the app bar while saving. Shows the saved value only. One shared page for DM and channel chats; parents pass state and async callbacks |
| Choosing between images | Selectable thumbnail tiles in a centred `Wrap` | Image send versions (`_versionTile` in `image_send_preview_sheet.dart`). `InkWell` with `MeshRadii.sm`; selected tile gets a 3px `primary` border **and** a `primary` check badge (never colour alone); caption under the tile in `bodySmall`, w600 when selected; figures such as packet counts in `MeshTheme.mono` 12; wrap the tile in `Semantics(button: true, selected:, label:)` |
| One list of conversations | `ConversationTile` (`lib/chats/`): picture or `ChannelAvatar`, name, one-line preview, time, `UnreadBadge`; a pin icon marks pinned rows | Used by Chats. `ChoiceChip` filters are the first list item, so they scroll away. Hold the row order while a pointer is down on a list that sorts itself live, and return the same row widget while its data is unchanged |
| Editing a set of members | Current items first, then a searchable add list | Group editor (`contact_group_editor_dialog.dart`). Wrapping upper-case section label with the count ("Current members (N)"); each member row has a trailing `IconButton` remove (`error` colour, tooltip names the item); the add list excludes current members, and tapping the row or its `primary` add button adds it |
| Popup menu row | **always** `PopupMenuItem(child: MeshMenuItemRow(icon:, label:))` | Relies on `MeshTheme.popupMenuTheme` (`surfaceContainerHigh`, `MeshRadii.md`); `MeshMenuItemRow` gives a 20px icon slot, 12px gap, and 2-line wrap + ellipsis (`leading:` for `ThemedIcon`, no icon keeps the 20px slot). Main views share `mainOverflowTrailingItems` (`widgets/connect_sheet.dart`) |
| Segmented button label | **always** `ButtonSegment(label: MeshSegmentLabel(text))` | Shrinks to 12 (before system scale), then wraps at word boundaries onto 2 centred lines; never breaks a word |
| Alternatives on one page | `TabBar` (icon and label per tab) in `AppBar.bottom` with a `TabBarView` | Connect a radio (`connect_screen.dart`). A tab that needs its own FAB is its own `Scaffold` inside its own `ScaffoldMessenger`, so its snackbars lift its FAB. Labels shrink to fit (`FittedBox`) rather than fade. While an action runs that leaving the tab would cancel, lock the tabs: `ExcludeFocus` and `IgnorePointer` at 50 % opacity, and `NeverScrollableScrollPhysics`. When the keyboard leaves under 400 dp, drop the tab bar and the header so a form keeps room |
| Status | `StatusChip` | Mono label, coloured dot or icon. `pulse` steps the dot about 10 times a second; don't add an animation that runs on every frame (such as a spinner) to a state that lasts, because each frame redraws the whole window |
| On-device model | `ModelDownloadList` | Name, size, status, selection and one action. See [Model downloads](#model-downloads). |
| Metric | `StatTile` | Label wraps to 2 lines; value wraps |
| Grid of metrics | `StatTileGrid` (`widgets/stat_tile_grid.dart`) | Two `StatTile`s a row, one when `StatTileGrid.twoColumnsFor(context)` is false ((width - 32) / text scale under 240); a last odd tile spans. A value not known yet shows `—` (on Radio Stats, Last SNR and Last RSSI while the RSSI reads 0 or more, as before the radio hears a packet); an icon coloured by the value (Last SNR) goes through `readableAccent(minContrast: 3)` against the tile. Device Info, Radio Stats |
| Chart in a section | `RadioStatsChartCard` (`widgets/radio_stats_charts.dart`) | A `MeshCard` with the chart, one semantics label that sums it up, then the legend (`RadioStatsLegendItem`, with two series or more), or "Waiting for data" 8 below it while there is none (not repeated in the label); it optionally ends with the link row (`tail`, see Link to the page behind a section), the chart then in `Padding(all: 14)` so it doesn't move. Axis text mono 12 in `onSurfaceVariant`, scaled with the text size; the unit of the values ("dBm", "seconds on air per minute") above the left axis, wrapping to two lines at most; grid `outlineVariant`; time labels 30min / 15min / now (the middle one is dropped unless it clears the other two); while the history is short the span steps through 6, 10 and 20 minutes before 30 (Signal: 30 s, 1 and 2 minutes before 3, with a middle label of 90s), points placed by time with a dot per packet, and bars are at most 16 px wide; the parts of a stacked bar keep a 2 px gap taken from every part in proportion, so a stack is as tall as a single bar of the same total; a stack at most twice as tall as its gaps drops them, so its parts touch. No reference lines over the bars: a line with no axis of its own reads as a value on the left axis, so averages go in a tile. First series `primary`, second `tertiary` (amber against the stock blue is the pair colour-blind users tell apart best; in a chart it marks a series, not a warning), or `secondary` when tertiary is within 30° of primary's hue; one value axis per chart; missing data is a gap, never joined across. Radio Stats |
| Short ranked list in a section | Name and count over a bar, in one `MeshCard(padding: EdgeInsets.zero)` (Repeaters Seen on Radio Stats, `repeaters()` in `screens/companion_radio_stats_screen.dart`) | At most 5 rows, most first: the name in `bodyLarge` (an unknown item also shows its ID in mono), the count on the right in `MeshTheme.mono` 15 w700, then a 6 px rounded bar in `primary` on `surfaceContainerHighest`, its length against the first row's count. "+N more" in `bodySmall` `onSurfaceVariant` when there are more, a short note when there are none (centred `bodyMedium` `onSurfaceVariant`, like the charts' Waiting for data); padding 16 / 14. The list is one button (hint: the page name) that opens the full page, and the card ends with the link row to it (see Link to the page behind a section); rows do nothing on their own |
| Items ranked by a count, with a strength | Repeaters Heard cards (`_RepeaterCard` in `screens/repeaters_heard_screen.dart`) | A card per item: name, ID and last heard, `SignalBars` with the SNR (the bars carry the strength, so no coloured edge); on the right the share as the big mono number (whole from 10%, one decimal under it, "<0.1%" under 0.1%, and one decimal up to 99.9% when short of all, so it never reads "100%") with "20 of 50" under it (under the details, side by side, at large text); a bar for the share (out of 100%) across the whole card. Most first, or the last heard first from a sort button in the list's `SectionHeader` (see Sort above a list); the app bar's menu (`PopupMenuButton` of `MeshMenuItemRow`s) holds Scan for nearby nodes and Packets Heard, and Packets Heard's the scan and Repeaters Heard; the scan item is `PopupMenuItem(enabled: false)` offline and on firmware without the scan. Identify Repeaters sits under the list (see Buttons), always shown: its button is disabled offline (the banner says why) and on firmware without the scan, where the section's description ends with `settings_requiresFirmware('v1.10')`. A card that opens nothing has no chevron but keeps its width, so the numbers line up. A card that names several contacts opens a sheet to pick one (see Pick one of several contacts). Padding 12 / 10 / 12 / 12, name `meshTileTitleStyle`, share mono 20 w600, "20 of 50" `bodySmall` `onSurfaceVariant`, an 8 px bar (radius 4) in `primary` on `surfaceContainerHighest`. Offline the list stays under the banner, with no chevrons and no taps |
| Card that opens in place | `_PacketCard` and `_Details` (`screens/packets_heard_screen.dart`) | A bordered card (radius `md`, `outlineVariant`) whose top part (lines 1-3) is one button with an expanded state; a 20px `expand_more` / `expand_less` is pinned bottom-right and the last line keeps room for it. Line 1 keeps the time (with a short date when not today) and the signal (bars, 4 px, SNR) together; the type name wraps under itself, or goes under them when not even its longest word fits (measured with disposed `TextPainter`s); at large text line 1 is a `Wrap`. Line 3 is a `Wrap` (spacing 8) of the route (its own `Wrap`, spacing 4), the region and the RSSI, so a part that wraps starts flush, followed by the copy mark at its end, bottom-aligned just before the chevron. Open, the card turns `surfaceContainerHigh` and grows in place; a tap anywhere on it closes it, its own buttons (copy, the folded Bytes row, actions) take their own taps. Details are key and value lines in `bodyMedium` (keys `onSurfaceVariant`, IDs and bytes mono 12), stacked under each other at large text, a copy `IconButton` (20px) after a value that can be copied, then `TextButton.icon` actions. Type names are coloured by family, through `readableAccent` against the card: channel traffic `primary`, adverts `secondary`, traffic between two nodes `tertiary`, the rest `onSurfaceVariant`. In a theme whose `secondary` or `tertiary` is close to `primary` two families can look alike; the type is always named in text, so colour never carries it alone. Empty: `EmptyState(icon:, title:)` under the header, with no count; when a filter hides every card, `EmptyState(icon: Icons.search_off, title:)` under the header, which keeps its count and Clear Filter |
| Marks and labels in a line of text | `_Pill` (`screens/packets_heard_screen.dart`) | 12 w600 on a pill: a mark ("Yours", "New", "Bad Signature") tinted with its colour at 14% and a 50% border, the text through `readableAccent` against the tint over the card's own fill (`surfaceContainerHigh` when open); neutral ones (a channel name, radius `xs`) with an `outlineVariant` border and `onSurfaceVariant` text. The copy mark ("1/3", mono) is `primary` for the first copy heard and neutral for the others. An info pill can hold a 14px icon instead of its text (the compress icon for a SMAZ-compressed message), neutral, with the text as its screen reader label. Inside `Text.rich` as a `WidgetSpan` under `MediaQuery.withNoTextScaling`, as `Text.rich` already scales widget spans with the text. Screen readers: the `›` between IDs reads as a pause, the lock as "encrypted", SNRs with their unit |
| IDs of a route | `_Hop` (`screens/packets_heard_screen.dart`) | Mono 12 w600 chip on `surfaceContainerHighest`, radius `xs`, `outlineVariant` border; the repeater that passed a flood packet to you in `primary` (border at 60%). Hops are IDs only, never contact names. Three or fewer show all; more show the first and last with "…" between (read as "N more"). "via" stays with its ID chip (one `Row`) |
| Later copies of an item | `_CopyLink` (`screens/packets_heard_screen.dart`) | A compact card (at least 48 tall, inset 44) stacked on top of the first copy, newest on top, joined to it by a 2px `outline` line at x 28; every card in the stack keeps the list's 8 px gap. Its row is one line, `Row(Expanded(Row[Flexible(label), via, ID]), signal, chevron)`, so the chevron stays at the right edge: a short mono label ("#2 · +1s", `semanticsLabel` "Duplicate 2 · +1s") that ellipsizes first, then "via" and the ID chip, or the route word for a direct copy. At large text it is a `Wrap` of the label, via and ID, and the signal, so nothing is cut |
| Filter by a summary | `StatTile(selected:)` and a type bar card (`_TypeCard` in `screens/packets_heard_screen.dart`) | The tile is a toggle: no chevron, `primary` tint and border while on, `selected` for screen readers. The card: a 12px stacked bar of `Expanded` segments (2px gaps, radius 6) over a legend of 48px tall items (8px swatch, mono 12 code and count), each its own button with a selected state; while one is picked the others' swatches and bar segments fade to 35% (their text turns `onSurfaceVariant`), the picked one's code is bold and underlined, with `decorationColor` set to the text colour (the dark theme's text styles carry `surface` as the line colour, so an underline without it doesn't show). The bar is tappable too, but hidden from screen readers (the legend is the accessible way). The list's header then shows the clear button (see Sort above a list). Packets Heard |
| Bytes by field | `_Bytes` (`screens/packets_heard_screen.dart`) | Folded behind a 48px row: "Bytes" (not flexing), size and airtime in mono 12 (`Expanded`, end-aligned), and a chevron lined up with the card's own. Open: an offset hex dump in mono 12 on `surface` (8, 4 or 2 bytes a line, as many as fit, measured with a disposed `TextPainter`), each byte in its field's colour (`ColorScheme` roles through `readableAccent`, readable on both the dump's `surface` and the table's `surfaceContainerLow`; bytes that can't be read, such as the MAC, encrypted data and the signature, in `outline` so they stand apart), hidden from screen readers; then a table of the fields (4px swatch, name, first bytes, what they mean, a copy button) and Copy All |
| List that updates while it is read | Packets Heard (`screens/packets_heard_screen.dart`) | With no card open, new items show at the top as they come, also while scrolled. While a card is open (one of the cards shown), the page is frozen: the items, the tiles and the type bar. An `ActionChip` floats at the top of the list's viewport (a `Stack` over the scroll view, centred, 8 px below its top edge), so it moves no content and shows wherever the list is scrolled. It counts what came meanwhile and the list would show, through the same type or Duplicates filter and link ("3 new"; screen readers: "Show 3 new packets") after an 18 px `arrow_upward`, in the CLI quick command style: label and arrow `primary`, an opaque fill of `primary` at 12% over `surface`, border `primary` at 50%, elevation 3 so it reads as floating, `MaterialTapTargetSize.padded` for a 48 px tap target. Tapping it scrolls the list to the top (animated, 300 ms) with the items as they were, then shows them, so nothing on screen jumps before the scroll, and keeps the card open; from then on the list stays live until a card is opened again. Closing the last open card, or a filter that hides it, shows them too. One plain `CustomScrollView`, the primary scroll view, so a status bar tap scrolls to the top |
| Signal | `SignalBars`, `MeshTheme.snrColor` | |
| Route kind | `RouteChip` | Direct / hop count / Flood |
| Count badge | `Badge` on nav icons (`QuickSwitchBar`, caps at 99+), `UnreadBadge` in lists (alert red, mono 12) | |
| Empty list | `EmptyState(icon:, title:, subtitle:, action:)` | Scrolls rather than overflowing at large text |
| Inline error with retry | `ErrorRetryCard(message:, onRetry:, retryLabel:)` | Pass `retryLabel: context.l10n.common_retry` |
| Radio offline on a screen that needs the companion radio | `RadioDisconnectedBanner` | Renders nothing while connected. `errorContainer` / `onErrorContainer`. Goes at the top, flush under the app bar; on a list page it is the list's first child (list padding without a top inset), and a top `MeshInfoCard` follows after `SizedBox(height: 8)`. Used by repeater screens, `SaveToRadioPage`, Create Backup and Restore Backup; Repeaters Heard keeps its list under it; on Radio Stats it is all the page shows while offline |
| Card the user can close | `GetNodeBanner` (bottom of Connect a radio), `NotificationHintCard` (top of the Chats and Contacts lists, web only) | Close `IconButton` (`common_close` tooltip) at the end of the title row; closing hides it with `RevealOnEnable` (`GetNodeBanner` until the page closes, `NotificationHintCard` for good, saved in a global preference). At most 40 % of the screen height, scrolling inside at large text; hidden on screens under 480 dp tall (a landscape phone) |
| Progress bar | `MeshProgressBar`; `MeshProgressAppBarBottom` as an app bar `bottom`; `SyncProgressAppBarBottom` for the app syncs, with `busy: true` while a screen action goes to the radio (Settings actions) (`widgets/sync_progress_overlay.dart`) | See [Progress bars](#progress-bars) |
| Toast message | `showDismissibleSnackBar(context, content: Text(...))` | Tap to dismiss, replaces the current snackbar, safe after an async gap. Returns its controller, or null when nothing was shown |
| Undo after a change | `showDismissibleSnackBar` with `action: SnackBarAction(label: l10n.common_undo, ...)` and the default duration | Map marker removal, Discovery add, Message Filter rules (add, edit, delete, bulk delete, bulk turn on/off). Undo reverses the change; deleted rules go back to their places. A switch the user can flip back needs no snackbar. A change no existing call can reverse (deleting messages, Not spam with its learning) is applied only when the snackbar closes without Undo, or when the page closes or the app is hidden, which also close the snackbar; until then its rows leave the list (Filtered Messages). Deleting messages or selected rules still confirms first, as in chats and Bookmarks |
| Selecting several items | App bar `Icons.checklist` button (tooltip names the items) or a long-press starts selection; it stays on at 0 selected | App bar: `Icons.close` leading (`chat_clearSelection`), `chat_selectedCount` title, `Icons.select_all` (`chat_selectAll`, selects the visible rows, so only the matches while searching), then the bulk actions. Rows: 28px `Icons.check_circle` (`primary`) or `Icons.radio_button_unchecked` (`onSurfaceVariant`), a `primary` 16 % tint and `Semantics(selected:)`; a tap toggles the row, and row controls are hidden or disabled. Back leaves selection first (`PopScope`), the FAB hides, and a bulk action ends selection (Filtered Messages, Rules) |
| Actions on a contact | `contactActions` (`widgets/contact_actions.dart`): one list, one order, one name per action | Show it with `showContactActionsSheet` (long-press), `ContactActionTiles` (inside another sheet) or `contactActionMenuItems` (⋮ menu). Pass `omit:` for what makes no sense there; screen-only items go after the shared ones, destructive items last. Add a new contact action to the list, not to one screen |
| Right-click | The long-press callback, in desktop apps and desktop browsers with a mouse or trackpad as the main pointer only (`PlatformInfo.usesDesktopInput`): `MeshCard.onSecondaryTap`, or `onSecondaryTapUp` on the row's `GestureDetector` | Wrap the widget that handles it in `RightClickMenuArea` (`MeshCard` and `MessageBubbleFrame` already do), so a desktop browser opens only the app menu there; text fields and empty space keep the browser's menu. A pointer-down handler inside it can call `RightClickMenuArea.keepBrowserMenu()` for one right-click (selected message text does, so the browser's Copy works). Open the menu on release, not on press: selectable text takes focus when the button goes up, so a sheet opened earlier loses it and Escape does not close it. A map with `MapOptions.onSecondaryTap` adds `const RightClickMenuArea(behavior: HitTestBehavior.translucent, child: SizedBox.expand())` as its last layer. A scale `GestureDetector` around right-click targets leaves out the mouse (`supportedDevices`): it takes a right-click that moves 2 px |
| Tap a sender's picture or name | `ChannelSenderTapArea` around the message row, `ChannelSenderName` around the name, `showChannelSenderSheet` (`widgets/channel_sender_sheet.dart`) | Channel text and MCOimg messages. The picture is small, so a 48×48 target is laid over it without moving anything; long press and swipe still reach the bubble. Off while selecting messages |
| Message hover actions | `MessageHoverActions` (`widgets/message_hover_actions.dart`) around a chat bubble (channel text, channel image, direct and room rows) | Reply (`chat_reply`, `Icons.reply`) and More options (`contacts_moreOptions`, `Icons.more_vert`); keep them as `IconButton`s: 40×40 (mouse only, touch never shows them, so 40×40 rather than the 48×48 tap target), 20 icon in `onSurfaceVariant`, `surfaceContainerHigh` fill, 1px `outlineVariant` border, 4 apart and 4 from the bubble on its free side, Reply nearest. Aligned with the bubble's top for channel text, its bottom for channel images, direct and room rows. Shown while a mouse or hovering pen is over the bubble or its buttons, on every platform; touch hovers (a browser sends one after a tap) and the hovers a pen tap brings are ignored. They fade in over 150 ms (at once with `MediaQuery.disableAnimations`) and hide at once. Per message, the bubble is laid out first: both buttons if 88 fits beside it, More only if 44 fits, else none; with `usesDesktopInput` the bubble is laid out 44 narrower than the row to keep More. Hidden ones are empty boxes in place, so nothing moves on hover and they take no taps. Reply only where the sheet offers it (channel, direct and room text, connected). Hidden while a drag moves past the touch slop and while selecting. Never Tab stops (`ExcludeFocus`). Screen readers (desktop apps and all browsers, `usesDesktopInput \|\| isWeb`) read them after the message, also while hidden; they show while one has accessibility focus (the desktop apps never report `accessibleNavigation`) and while `MediaQuery.accessibleNavigation` is on. The phone apps exclude them (`ExcludeSemantics`), so their semantics stay as they were. Inside `RightClickMenuArea` |
| Reply quote (direct, room) | `MessageReplyQuote` at the top of the bubble, `MessageReplyContent` inside `ChatComposerQuote` (`widgets/message_reply_quote.dart`), `SwipeToReply` around incoming rows (`widgets/swipe_to_reply.dart`) | Opaque `surfaceContainerHighest` with a 4px start bar and name in `readableAccent(primary)`, 13 × chat text scale, at least 48 tall; tapping it goes to the original and highlights it. Structured text (GIF, place, contact, drawing) shows a thumbnail or label, never the raw payload. The channel screen still has its own copies of the quote and the swipe |
| List item entrance | `ListEntrance(index:)` | Optional. Plays only for rows built while the list is at rest at the top; rows scrolled into view appear at once |

**Buttons.** Theme shapes are all pill-shaped. In use:

- `FilledButton` / `FilledButton.icon`: the primary action of a dialog, sheet, empty state or form (e.g. "Add public channel" in `EmptyState`, Save in the discard dialog in `repeater_settings_screen.dart`). One per view.
- A page longer than a screen pins its one `FilledButton` (the page's main action; a section's own button stays in its section, as Identify Repeaters) in `Scaffold.bottomNavigationBar`, wrapped in the same `SafeArea(top: false, minimum: EdgeInsets.fromLTRB(16, 8, 16, 16))` as `usb_screen.dart` (Create Backup, Restore Backup).
- `FilledButton.tonal`: a secondary action that still needs weight (rare).
- `OutlinedButton(.icon)`: secondary actions next to a filled one.
- Buttons under a page's content: a centred `Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 8)` with 18px icons, the secondary `OutlinedButton.icon` first and the `FilledButton.icon` last (Share Contact: Copy Key, Share; Device Info As Text: Copy, Save; Location: Copy, Open in maps). One action on its own goes centred under a `SectionHeader` with a description, as a `FilledButton.icon` (Repeaters Heard: Identify Repeaters, Send Request, disabled for 30 seconds after a send to keep LoRa traffic low).
- `TextButton`: Cancel and low-emphasis actions in dialogs; inline actions in cards.
- Destructive confirm: destructive or data-removing actions (such as clearing a chat, deleting a channel or contact, or removing single or bulk bookmarks) always prompt with a confirmation `AlertDialog` pairing a `Cancel` `TextButton` with an error-styled destructive action: `FilledButton` with `backgroundColor: scheme.error`, `foregroundColor: scheme.onError` (`showConfirmClearDialog` in `widgets/confirm_clear_dialog.dart`), or a `TextButton` with `foregroundColor: scheme.error` when it is not the primary action (as in `confirmClearChat` and `confirmRemoveBookmarks`). Use `showConfirmClearDialog(confirmLabel:)` for any confirm dialog; `warning: true` makes the button `scheme.tertiary` for disruptive, non-destructive actions (Reboot in Settings). Removing an app-only item that an Undo snackbar puts back (one Message Filter rule from its row, a map marker) skips the dialog; deleting messages or selected rules still confirms (see Undo after a change).
- Dialog action order: Cancel first, primary last.
- Avoid `ElevatedButton` in new code.

**FAB.** One per screen, for the main "add" action (`chats_screen.dart`, `contacts_screen.dart`, `channels_screen.dart`) or primary action (`FloatingActionButton.extended` in `themes_screen.dart`, `scanner_screen.dart`). Always give it a `tooltip` or a label.

**IconButton.** Always set `tooltip:` with a localized string. It is the accessible name.

**Chat composer.** Direct and channel chats share `ChatComposer` (`widgets/chat_composer.dart`); change it there, not per screen.

- Panel: no divider; `scheme.surface` without a chat background, transparent over one (the screens pass the composer as `ChatBackdrop.footer`, and `ChatBackdrop.hasBackgroundOf` tells it a background is drawn). Margins 12 on the sides, 8 above and below.
- Bubble: radius `kComposerBubbleRadius` (20), no outline, `surfaceContainerHigh` fill, or the incoming-bubble colour (`MessageBubbleColors`, `surfaceContainerLow`) over a background. One line is 48 tall; the field grows to `kComposerMaxLines` (5), fewer when large text and the keyboard leave little room, then scrolls. Buttons stay bottom-aligned.
- Inside the bubble: a reply quote at the top (`ChatComposerQuote`: 4px leading bar in `primary`, title, one-line content, ✕), the field or the GIF preview, the translate button on the right, and the byte counter bottom-right only past 70 % of the limit (`ByteCountedTextField(counterOnlyNearLimit: true)`). Where a message may take two packets (`packetBytes` below `maxBytes`), it shows from 70 % of one packet and adds the count: `180 / 301 · 2 packets`.
- One round button beside the bubble, 44 drawn in a 48 touch target: `+` (the action menu) while the field is empty, Send in `primary` once there is text. The swap fades and scales for 150 ms, instantly when `MediaQuery.disableAnimations` is set.
- Offline, `OfflineComposerBar` uses the same panel, bubble and height, with Connect in place of the round button (below the bubble on narrow or large-text layouts). `ConnectButton` itself shows the "Reconnecting…" chip (spinner and label, or the spinner alone in a narrow app bar, on a `surfaceContainerHigh` pill, readable over a chat background) while a connect or an automatic reconnect is under way, in the app bar and in this bar alike.
- Full-width strips that are not part of the draft (image send progress) go in `header`, above the bubble.
- Keys: the field keeps `TextInputAction.send` (the soft keyboard's Send key). Hardware keyboards on web, the desktop apps and iOS run that action on Enter and also on Shift+Enter, so `onSubmitted` adds a new line instead while `HardwareKeyboard.instance.isShiftPressed`.

### Reveal on enable

A switch that uncovers more controls (such as **Enable image messages** and **Enable translation**) uses `SettingsReveal` (`lib/widgets/settings_reveal.dart`). The block's height eases over 200ms (`RevealOnEnable.duration`, `Curves.easeInOut`, aligned to the top). While the switch is off the extra controls are not in the tree, so they are not announced. The panel uses `surfaceContainerHighest` and a 16px start indent. Because the panel already sits on `surfaceContainerHighest`, controls and inset notices inside it must contrast against `surfaceContainerHighest` as well as `surfaceContainerLow` (`MeshTheme`'s slider inactive track and value indicator step away from `surfaceContainerHighest`, and inset notice boxes inside `SettingsReveal`, such as `ImageCodecModelsSection`'s unavailable-platform notice, use `surfaceContainerLow` with an `outlineVariant` border).

The same animation without the tint is `RevealOnEnable`. Use it when the revealed control is not a settings sub-panel: the Bluetooth-off banner on the scanner and the node banner on Connect a radio.

Do not add a second duration, and do not reveal the controls with a plain `if` that pops them in. A block that swaps between two bodies keeps `AnimatedSize` but uses `RevealOnEnable.duration` and `RevealOnEnable.curve`.

Sliders that belong to a setting use `SettingsValueSlider` with a 24px `icon` (`ListTile.leading`) so the title and slider line up with adjacent rows. Put the selected number in the title (a localized string with the count). The slider's drag label repeats that number; it is not the only place the value appears. Screen readers read that number as the slider's value (`semanticFormatterCallback`), not a percentage of the range.

Any other `Slider` or `RangeSlider` sets `semanticFormatterCallback` to the value text it shows, so screen readers do not read a percentage of the range. With `divisions` set, Flutter calls the formatter with the thumb's position (the value rounded to the nearest step from `min`, not the value itself) and with one step either side for the increase and decrease actions. When the value can fall between steps (Line of Sight antenna heights, chat background Fade), work out the thumb's position the same way and return the real value's text when the argument matches it, otherwise the argument's text.

### Model downloads

Image models, translation models, and the restore prompt that fetches missing models all use `ModelDownloadList` (`lib/widgets/model_download_list.dart`). Do not add a second download form (a dropdown of presets, a separate filename row, or a one-off progress bar).

One model is one row inside the existing `MeshCard` (or `SettingsReveal`), rows separated by `Divider(height: 1, indent: 16)`, with leading icon, text column, and trailing action(s) vertically centred (`padding: 16, 12, 4, 12` when an action is present so the icon aligns with `MeshNavTile`'s 16px trailing inset):

| Part | What it shows |
|---|---|
| Leading icon | 24px icon, 16px gap: `Icons.memory_outlined` (`onSurfaceVariant`) when not downloaded, 24px `CircularProgressIndicator` (`primary`) while downloading, `Icons.check_circle` (`primary`) when active, `Icons.check_circle_outline` (`onSurfaceVariant`) when ready, `Icons.error_outline` (`error`) on failure. Never repeat the trailing download icon on the left. |
| Title | Friendly name, `meshTileTitleStyle` (`bodyLarge` w600). It wraps. Never a raw filename or URL. |
| Subtitle | Size via the `mapCache_size*` strings when known, then the status: Not downloaded, Downloading, Ready, or Couldn't download. The model in use also says Active. An install that stopped part-way says Incomplete. The words stay `onSurfaceVariant` (Active is w600). |
| Progress | While downloading, a `LinearProgressIndicator` (indeterminate when the total is unknown, or while chunks are merged or the file is verified) and a mono 12 caption of bytes and percent. |
| Action | One `IconButton` (48×48 touch target) with a localized tooltip: Download, Cancel, or Remove model. An install that already has files but is not ready shows both Download and Remove. Tap a Ready row to select it when more than one model can be active. A row the user cannot use is dimmed to 50 %, same as a disabled `MeshNavTile`. |
| Manual URL | When the feature accepts one (translation), put a single text field under the list. Its download control is the same Download icon. The file joins this list. |

A dialog that offers several missing models (backup restore) uses the same rows for name, size, status and progress, and keeps its own confirm button.

### Chess board

`ChessBoardView` (`lib/games/chess/ui/chess_board.dart`) is board content, not chrome, so its squares keep the same classic colours in every theme (`ChessBoardPalette`). Both have strong contrast with the white and black piece vectors (`chess_vectors_flutter`).

- Last move: both squares get a translucent yellow wash. Check: a red radial glow behind the king. Selected piece: a 3px `primary` border.
- Legal targets: a dark dot on an empty square and a dark ring around a capturable piece, so they differ in shape and not only colour.
- Rank and file labels sit in the corners of the edge squares, in the opposite square colour, at 12–14px.
- The board fills the width (up to 560) and the page scrolls, so it fits a 320dp phone at 2.0× text.
- Choosing a legal square asks first, with an `AlertDialog`: title "Play this move?", body naming the squares (`e2–e4`, or `e7–e8 (Queen)` after the promotion sheet). Cancel does not call `onMove`. Confirm is a `FilledButton`.
- Pieces are a layer above the squares (`AnimatedPositioned`, 250ms, `Curves.easeInOut`). A move slides the piece from its square to the next; a capture fades the taken piece over the same time; castling slides the rook; en passant fades the passed pawn; a promotion arrives as the new piece. The first placement, and a position that is not one move on from the one on screen, snap into place. `MediaQuery.disableAnimations` snaps too. The piece layer ignores pointers and semantics, so taps and screen-reader labels stay on the squares.

The channel's games list is a `showMeshSheet` with a `DraggableScrollableSheet`, the same layout as the Add channel sheet. Starting a game closes it and opens a second sheet, so sheets are never stacked.

A chess event in the channel chat is not a message bubble. The start row is a centred pill (`surfaceContainerHigh`, `outlineVariant`, radius 20) with a small knight. The live card is `surfaceContainerLow` with an `outlineVariant` border, or a 2px `primary` border when it is your move, a knight in a circle, the sentence in `meshTileTitleStyle`, the players as the subtitle, and a `FilledButton` (**Your move**) or `FilledButton.tonal` (**Watch**) under the text so a 320dp phone does not overflow. Tapping the row or the button opens the board.

### Drawing canvas (MCOimg editor)

`McoimgEditorScreen` (`lib/screens/mcoimg_editor_screen.dart`) with its parts in `lib/widgets/mcoimg/`: `McoimgCanvas`, `McoimgToolBar`, `McoimgStyleBar`, `McoimgSwatchRow`, `McoimgLayersPanel` and the palette sheets in `mcoimg_palette_picker.dart`.

- The artwork keeps its own colours in every theme; everything around it uses `ColorScheme` roles. The page behind the canvas is `surfaceContainer`, the transparency checkerboard `surfaceContainerLowest` / `surfaceContainerHighest`, the pixel grid `outlineVariant`, the canvas frame `outline`, and the selection box and path corners `primary` over an `onPrimary` halo so they show on any artwork.
- Shape previews are drawn by the same `McoimgVectorPainter` as the saved figure, so what you drag is what you get.
- Tool buttons, style buttons, swatches and layer actions are 48×48 with a tooltip and a semantics label (tools also name their hotkey); the selected tool uses `IconButton.isSelected`, a selected swatch a 3px `primary` ring **and** a check mark. Swatches announce their hex value.
- Phones: canvas on top, then the size readout, the selection bar (when something is selected), the tool row, the style row (wraps at large text) and one swatch row; the tool and swatch rows scroll sideways. Layers open in a `showMeshSheet`. From 840 wide the layers panel sits beside the canvas (340 wide).
- The controls under the canvas scroll vertically in at most 60% of the height, so the canvas always keeps at least 40% (landscape phones, large text). When the canvas is short the zoom buttons sit in a row.
- Input: one finger, the mouse or a stylus draws with the current tool. Two fingers, a trackpad pinch or swipe, the middle or right mouse button, or the Move-view tool zoom and pan. On desktop, Ctrl/Cmd + scroll zooms by the scroll amount and plain scroll pans; the canvas takes these scroll events so the page behind it doesn't move. Inside a scrolling dialog, a drag that starts on a draggable control (the import crop box and its handles) moves the control, not the list.
- Zoom buttons float in the canvas corner like map chrome (`surfaceContainerLow`, `outlineVariant` border).
- The size readout is `MeshTheme.mono` 13 with an icon: `primary` check when it fits, `error` when over, an hourglass while measuring. The words say fits or over, so colour is never the only signal.
- Choices (palette, canvas size, text, custom colour, layers) are sheets with `BottomSheetHeader`; Clear and leaving with unsaved changes are `AlertDialog`s with an `error` action.

### Progress bars

A thin bar at the top of a screen or list shows that something is running. Bars inside content (model downloads, image send progress) are not covered here.

1. 4px.
2. Theme colours: don't set a colour or track. The theme's `progressIndicatorTheme` (`primary` on `surfaceContainerHigh`) applies, so the bar follows light, dark and custom themes.
3. Use the shared widgets: `MeshProgressAppBarBottom` as an app bar `bottom` for the screen's own task (Refresh all in `repeater_settings_screen.dart`, the chess game), `SyncProgressAppBarBottom` for the app syncs (contacts, channels, queued messages), and `MeshProgressBar` at the top of content (chat search results, the line-of-sight map).
4. Fill (`value`) when the progress is known; move (`value: null`) when it isn't.
5. Keep the height while idle (`active: false`), so the content doesn't jump.
6. One bar at a time: when a screen's own task and an app sync overlap, the same bar shows one of them, never two stacked bars.
7. Radio actions: when the user starts an action that goes to the radio, the screen's top bar moves; while the app waits for the radio's reply, a control in the page also shows the 18×18 spinner (see [States](#9-states)). App bar buttons (Save, refresh, Fetch regions) are only disabled while they wait: the bar right below them shows the wait. Sync Time and the Device Info refresh don't wait, so they show only the bar. Auto-refresh that the user turns on in a screen (Telemetry) moves the bar for each request. Other background traffic (message sync, ACKs, the app's own polling) doesn't; messages keep their own delivery status.
8. Minimum time: once shown, the bar stays for at least 500 ms, then fades out over 300 ms, so a quick task is still seen. `MeshProgressBar` does this for every bar; controls and spinners follow the task itself. A screen keeps the flag that drives its bar set until a frame has drawn it (`WidgetsBinding.instance.endOfFrame`), so a reply that comes back within one frame still shows the bar (Save pages, Sync Time, Telemetry, Regions default, Create Backup, Restore Backup, Device Info, repeater Device Info).

## 6. Sheets, dialogs and pages

What the code does:

| Container | Call | Used for | Examples |
|---|---|---|---|
| Bottom sheet | `showMeshSheet` + `BottomSheetHeader` (28 calls in 17 files) | Choosing from a list, an item's actions, quick tools tied to the current screen | Language picker, notification mode, add contact/channel options, emoji and GIF pickers, node info, share contact, image actions |
| Draggable sheet | `showModalBottomSheet` + `DraggableScrollableSheet` | Tall, scrollable panels that need a drag size | `ContactRoutingSheet` (`routing_sheet.dart`), image send preview |
| Dialog | `showDialog` + `AlertDialog` | Confirming an action, a short input (one to three fields) outside settings, a short message | Disconnect (`showDisconnectDialog`), clear (`showConfirmClearDialog`), unsaved changes, rename point |
| Page | `Navigator.push(MaterialPageRoute(...))` | Every settings entry, and anything with sections, many fields, its own save, or that the user stays in | App Settings, Node Name, Radio Settings, Location, Contact Settings, Privacy, About, Repeater Settings, Themes, Theme editor, Message Filter, Region management |

Page transitions come from the theme: iOS slides pages in and lets the user swipe back from the left edge (`CupertinoPageTransitionsBuilder`); every other platform, and the web on any device, uses `FadeForwardsPageTransitionsBuilder`. Push `MaterialPageRoute`, not `PageRouteBuilder`, which has no swipe back. `buildQuickSwitchRoute` (Chats/Contacts/Map, through `switchMainTab`) is the exception. `PopScope(canPop: false)` also turns the swipe off. A drawing surface that reaches the left edge claims its touches, as the MCOimg editor canvas does.

Rules for new UI:

1. **Settings → page.** A row in Settings, App Settings or a repeater screen that opens settings opens a page, even for a single field. See [Settings pages](#settings-pages).
2. **Confirmation or a single short input → dialog.** Title, one sentence, Cancel + one action. Destructive or data-removing actions (clearing a chat, deleting a channel/contact, or removing single/bulk bookmarks) always use this `AlertDialog` pattern (`Cancel` + `scheme.error` destructive action button), unless an Undo snackbar puts an app-only item back (one Message Filter rule from its row, a map marker); deleting messages or selected rules still confirms. Inside settings, dialogs only confirm actions (Reboot, Delete all paths, Delete all contacts, unsaved changes).
3. **Pick one of several options, or act on one item → sheet.** Use `showMeshSheet` and start the content with `BottomSheetHeader(title:, subtitle:)`. It handles the keyboard and navigation-bar insets. Use raw `showModalBottomSheet` only when you need `DraggableScrollableSheet`.
4. **Forms with sections, live remote values, or anything that needs Save/Discard → page.** Guard unsaved changes with `UnsavedChangesGuard` (built into `SaveToRadioPage`).
5. Never stack a dialog on a sheet on a dialog. Close the sheet first, or move the flow to a page.

**Sheet layout.** `showMeshSheet` is the sheet: safe area on the top and sides, and the keyboard or navigation-bar inset on the bottom. Start the content with `BottomSheetHeader`. That widget is the handle and the title row (padding 20, 8, 8, 4 and a 36×4 handle, section 4). Do not add space above it, draw a second handle, or size the sheet with a fraction inside an `Align`; that leaves an empty band over the handle. The status-bar inset stays outside the sheet.

The manual path editor (`path_editor_sheet.dart`) uses that layout. The hop list and the hex path field stay pinned under the header, including while the keyboard is open. When the band under the header is shorter than the search field, as on a landscape phone with the keyboard open, those blocks and the repeater list scroll together instead of overflowing.

### Settings pages

Every settings entry opens its own page, even for one field. On a settings page, dialogs only confirm actions and sheets only pick a value. A visual chooser (**Pick on map** in Location) is its own page that returns a value to the form.

Layout follows App Settings: `SectionHeader` + `MeshCard` groups, an optional `MeshInfoCard` at the top, and `SettingsReveal` for sub-options that only apply while a switch is on. Text fields and dropdowns use the theme's input style; don't set a border per field.

A list that can grow long gets its own page, so it does not push the other settings down: a `MeshNavTile` titled `Label (N)` opens a page with the items in one `MeshCard`, a `FloatingActionButton.extended` to add, and `EmptyState` when there are none (Message Filter → Rules).

| Stored | Saved | Examples |
|---|---|---|
| Only in the app | On each change; no Save button | App Settings, Message Filter, Themes |
| On a radio | Only on Save | Node Name, Radio Settings, Location, Contact Settings, Privacy, Repeater Settings |

Pages that save to a radio use `SaveToRadioPage` (`lib/widgets/unsaved_changes_guard.dart`). It adds `MeshSettingsTileTheme`, `RadioDisconnectedBanner`, the app bar Save (disabled, with a moving `MeshProgressAppBarBottom`, while saving), the leave warning, the connection check and the error snackbar.

- Show every setting the page saves, filled with the radio's last reported value.
- Save appears when a field differs from the saved value and hides when it's changed back. It's disabled offline, while saving, or while a field is invalid (`canSave`).
- Leaving with unsaved edits asks Cancel, Discard or Save; Save closes the page only on success.
- After saving, the page stays open and a snackbar confirms. A failed save keeps the edits.
- Validate all fields before sending anything.

## 7. Node search

Text search goes through `lib/utils/fuzzy_search.dart`. It lowercases, strips accents, and ignores separators, so `zrepeater` matches `z-repeater`. Ranks are exact, prefix, word start or initials, contiguous substring, a tight subsequence, then one typo. Equal ranks keep the list's existing order.

Contact, repeater, room and user search use `lib/utils/contact_search.dart` on top of that helper. Sort with `compareContactQueryRank`. A public-key / hop-hash prefix ranks last, and only when the name does not match; a hex-looking query (`0x6060`, at least two hex digits) does not use subsequence or typo matches. Use `rankLabeledKeyQuery` for a label that is not itself a contact, such as "my contact" on the share sheet. Do not filter with a separate name `contains`.

Settings search (`lib/settings_search/`) has its own order on the same helper: title, hidden everyday words (`settingsSearch_words…` strings), description, section, and misspellings only when nothing else matches. When you add, rename or remove a settings row, update `settings_search_index.dart`; `test/settings_search/` fails until they agree. `SettingsRowFinder` scrolls to a row by its title and outlines it.

That is the Chats search and contact picker, the Contacts list and its group member picker, Discovery, Map node search ("Search node name or ID"), Map "send to contact", Share contact, the repeater ACL picker, a repeater's Neighbors list, and the Build Path repeater and room list. The same helper, stopping at a contiguous substring so a short query stays quiet, filters channel names, chat and bookmark message search, filtered-message search, message-filter rules, repeater CLI command help, and the translation language pickers. The path-trace hex field is parsed as hops, not searched. The map key-prefix setting is a filter, not a ranked search.

## 8. App bars

- Title: a plain localized string, ellipsized on one line.
  - Settings and every page opened from it: a centred plain title, `AdaptiveAppBarTitle` with `centerTitle: true`.
  - Main tabs (Chats, Contacts, Map), Channels and the screens that already use it: `AppBarTitle`, which adds the connected node name as a subtitle and battery, SNR and radio-stats indicators when there is room (the stats dot needs 220 of title width, SNR 110, battery 80). They take at most 60 % of the title width on wider bars, and the SNR text shortens first. The SNR indicator and the stats dot are 48px tap targets with a tooltip. An indicator with no data yet stays tappable and explains itself. It fills the bar's width, so it stays left-aligned; keep it that way.
  - Chats keep their own left-aligned title (see below).
- Centre the title (`centerTitle: true`, `AGENTS.md`); 31 screens set it explicitly because the theme default is `false`. Chat screens (`chat_screen.dart`, `channel_chat_screen.dart`) deliberately use `centerTitle: false` for their two-line name + route title.
- Actions: at most two icon buttons plus the overflow (`Icons.more_vert`) menu, for example `RadioStatsIconButton`, search, ⋮ in `chat_screen.dart`. Put everything else in the overflow menu. The map node card follows the same rule: center and close, plus a ⋮ menu (`contacts_moreOptions`) whose **Remove from contacts** row uses `MeshMenuItemRow` in `scheme.error`, and drops that colour while the item is disabled offline. The same action is also a compact `TextButton.icon` (`Icons.delete_outline`, `scheme.error`) right-aligned under **Details**; its disabled colour is the overlay muted text.
- Overflow menus:
  - Order: screen-specific items first, then a `PopupMenuDivider` separating the trailing app-level section — Connect/Disconnect (`connectionMenuItem`) immediately followed by Settings (`settingsMenuItem`) — and destructive items last if a screen has any. Omit the divider when no items precede the app-level section (for example, `MapScreen` while building a path trace). Main views use `mainOverflowTrailingItems(screenContext, menuContext, hasPrecedingItems:)` in `lib/widgets/connect_sheet.dart` so they stay in sync.
  - Visual & interaction rules: rely on `MeshTheme`'s `popupMenuTheme` (`surfaceContainerHigh`, `MeshRadii.md` border radius, and consistent `menuPadding`, margins, item padding, and elevation), separate sections with `PopupMenuDivider`, build every row with `MeshMenuItemRow` (20px icon slot, 12px gap, 2-line wrap + ellipsis), use `context.l10n.contacts_moreOptions` as the button `tooltip` on main views, and capture the screen `context` (not the `itemBuilder`'s `menuContext`) for `onTap` callbacks since menus pop before `onTap` runs. Destructive items use `MeshMenuItemRow(color: scheme.error)` so both icon and label turn red (Clear chat in `chat_screen.dart`; Clear / Delete channel in `channel_chat_screen.dart`).
- Search: tapping search swaps the title for the field and hides all actions (`actions: _searching ? null : [...]`) and the FAB (Rules). The leading back arrow and the system back gesture close the search (`PopScope(canPop: !_searching)`) instead of leaving the screen.
- Long operations: show progress as the app bar `bottom` with the shared bar (see [Progress bars](#progress-bars)).

## 9. States

| State | How to show it |
|---|---|
| Loading, nothing to show yet | `Center(child: CircularProgressIndicator())`, only until the first data arrives; then show partial data (`channels_screen.dart`). |
| Web page loading, before Flutter starts | `web/index.html` shows the app icon and a short progress bar on the page background, light or dark from the browser's colour scheme, with no text. Its colours are copies of the stock light and dark `surface`, `primary` and `surfaceContainerHigh` in `MeshTheme`, as are the `theme-color` meta tags and the manifest's `background_color` and `theme_color` (dark `surface`); update them when those change. The `theme-color` tags stay after start, so the browser bar, or the installed app's title bar, follows the browser's light or dark setting, not the app theme. Flutter's first frame covers the loading screen. |
| Loading in place | Swap the control's icon for an 18×18 `CircularProgressIndicator(strokeWidth: 2)` and disable it (`_buildRefreshButton` in `repeater_settings_screen.dart`). An app bar button above a top bar is only disabled ([Progress bars](#progress-bars) rule 7). A settings row that runs a radio command keeps its chevron and uses `MeshNavTile(busy: true)` while it waits: the chevron becomes the spinner and taps are ignored, with `SyncProgressAppBarBottom(busy: true)` in the app bar (Settings actions). |
| Background sync | `SyncProgressAppBarBottom`. |
| Waiting for the radio | The screen's top bar, moving, and the control's 18×18 spinner; an app bar button is only disabled. See [Progress bars](#progress-bars). |
| Empty | `EmptyState` with an icon, a short title, and an action when there is an obvious next step. Use a separate "no results" state (`Icons.search_off`) when a search or filter hides everything. |
| Bluetooth scan ended without a radio | `ScanOutcomeState` (`widgets/scan_outcome_state.dart`): an `EmptyState` titled with the result and one icon + `bodyLarge` line per thing to check, start-aligned. The Scan FAB stays. |
| Login failed or running by itself | `LoginProblemMessage` above the password field, with `LoginRoutingControls` under it when nothing answered. A saved password is tried once on open behind `SavedPasswordLoginProgress`; Cancel returns to the form (`widgets/login_dialog_parts.dart`). |
| Error | A snackbar for a failed action. `ErrorRetryCard` for a failed load the user can retry. Never show raw exception text alone. |
| Companion radio disconnected | Main and chat screens stay open, read-only ([offline mode](offline-mode.md)). Decide with `isRadioReadOnly(connector)` / `context.radioReadOnly` (`lib/utils/radio_guard.dart`): disable menu items (`PopupMenuItem(enabled: false)`, drop destructive colors) and buttons, hide FABs, and call `ensureRadioConnected(context)` as the safety net in handlers. The chat composer shows `OfflineComposerBar` in the same bubble and margins. Repeater screens and the Settings pages that save to the radio stay open with `RadioDisconnectedBanner` at the top and disable radio-dependent actions, including Save. Create Backup and Restore Backup also stay open and show it; a backup or restore of anything outside the App Settings group then fails with a message. Settings rows that need the radio pass `onTap: null` and show `settings_requiresConnection` as the subtitle (`settings_screen.dart`). |
| Feature unsupported by firmware | Disabled row with a subtitle that says why (`settings_requiresFirmware('v1.11')`). A remote value the node's firmware doesn't know (it answers "Unknown command", or "??: key" for a `get`) shows "Not on this firmware" in the cell, in the placeholder style, and can't be tapped again (repeater Device Info). |
| Blocked by a browser or OS permission | Keep the switch enabled; the subtitle says where to allow it, and a tap shows the same text in a snackbar instead of asking (`NotificationsSettingsSection` on web). |
| Camera missing on the platform | `EmptyState` in place of the camera view, with the picture action as its button (`QrScannerWidget` on Windows and Linux). |
| Feature the browser cannot use at all | Hide it and every control that only sets it up, with the same check: in a browser that cannot show notifications (`NotificationService().isSupported`), the Notifications section in App Settings, the channel long-press **Notification settings** row, the channel chat menu item and the channels list mode icon. When it is only blocked, keep them (row above). |
| Way to connect unsupported by the platform or browser | Decide by feature, not by browser name. A way to connect that the platform or browser does not have gets no tab, as iOS has no USB tab: on web the USB tab needs Web Serial and the Bluetooth tab needs Web Bluetooth. When it is there but cannot be used (a browser flag or policy, no adapter), keep the tab and say so instead of offering an action that fails: the Bluetooth tab shows an `EmptyState` and no Scan (`scanner_screen.dart`), and Scan appears only once the browser has said that Bluetooth works. Until then the tab shows no Scan, no empty-state text and no spinner: the answer normally comes within a frame. With Bluetooth off, the tab shows the off banner and a disabled Scan. When no way to connect is left, Connect a radio shows no tabs, only an `EmptyState` saying the browser can't connect to a radio (`connect_screen.dart`). No separate screen. |
| Remote value not fetched yet | See below. |

**Unknown remote values.** A value that lives on a remote node (repeater settings, status) must not look like a real value until it has been fetched or set. `repeater_settings_screen.dart` does this:

- `_known(key)` is true once the value was fetched (`_loadedKeys`) or edited by the user (`_dirtyKeys`).
- Unknown values display as an em dash `—` (sliders' value label, and every `StatTile` value in `repeater_status_screen.dart`); `common_notAvailable` is the localized form.
- `_dimIfUnknown` fades the control to 60 % opacity. It stays usable; changing it makes the value known.
- Unknown switches show off, unknown dropdowns show no selection, and unknown text fields stay empty.
- While nothing is loaded, a card at the top explains this (`repeater_settings_screen.dart`, `repeater_settingsNotLoaded`) with a Refresh all button. Each setting also has its own refresh button.

Follow the same pattern for any new remote-value screen. Exception: the read-only Device Info page leaves unknown values out (see the "Read-only details page" row), as it has nothing to edit. The repeater Device Info page shows "Tap to load" for values it asks for only on a tap (see the "Tile or cell that runs an action or opens a page" row).

## 10. Text and localization

- All user-facing strings go through `context.l10n` (`lib/l10n/l10n.dart`). Add keys to `lib/l10n/app_en.arb` first. No string literals in widgets, including fallbacks.
- Keep strings short: labels are a few words, subtitles one sentence.
- Settings row titles use Title Case in English ("Radio Stats", "About the App"; short words like "the", "and", "of" stay lowercase unless first). Other locales follow their own capitalization. Row descriptions (subtitles) have no trailing full stop in any locale. The main Settings page follows this; apply it to new and changed settings rows.
- Keep established radio terms in English in every locale: Flood, Zero Hop, hop, SNR, RSSI, LoRa, advert, repeater names and CLI commands.
- Never put text in a fixed-width box (`SizedBox(width: 80, child: Text(...))`). Use `Expanded`/`Flexible`, or let a `Row` wrap into a `Column`/`Wrap` when space runs out.
- Labels must wrap or scale, never clip and never break mid-word:
  - Menus: `MeshMenuItemRow` (2 lines, then ellipsis).
  - Segmented buttons: `MeshSegmentLabel`.
  - Tile titles and subtitles: let them wrap. Set `maxLines` only on lists where height matters, and add `overflow: TextOverflow.ellipsis` with it.
  - Do not use `TextOverflow.clip` or `softWrap: false` on translated text.
- Upper-casing is done in code (`SectionHeader`, `StatTile`, `RouteChip`); keep the ARB strings in normal case.
- Test with a long locale (German, Portuguese) and a large system font (at least 1.3×, ideally 2.0×) on a narrow phone (320dp). `test/screens/small_screen_layout_test.dart` checks many screens at 320×568 at 1.0, 1.3 and 2.0× in English; add new screens to it.

## 11. Checklist for a UI change

- [ ] Colours from `colorScheme` or theme extensions; no raw `Colors.*` or `MeshPalette.ink/bg/line` in chrome.
- [ ] Text styles from `textTheme` or `MeshTheme.mono`; nothing below 12.
- [ ] Settings rows use `MeshNavTile` / `SwitchListTile` inside `MeshSettingsTileTheme`; cards are `MeshCard` with a `SectionHeader`.
- [ ] A switch that reveals more controls uses `SettingsReveal`. A settings slider uses `SettingsValueSlider` so the selected value stays in the title; any other `Slider` or `RangeSlider` sets `semanticFormatterCallback`.
- [ ] Overflow menus rely on `MeshTheme.popupMenuTheme`, use `MeshMenuItemRow`, have a localized `tooltip`, place screen-specific items above a `PopupMenuDivider` followed by Connect/Disconnect and Settings (omitting any leading divider when empty), and place destructive items last in `scheme.error`; segmented buttons use `MeshSegmentLabel`.
- [ ] Every `IconButton` and FAB has a localized `tooltip`.
- [ ] Tap targets at least 48×48.
- [ ] Right container: page for every settings entry and for forms, dialog for confirm/short input, `showMeshSheet` + `BottomSheetHeader` for choices and item actions. No gap above the sheet handle.
- [ ] Settings stored on a radio use `SaveToRadioPage` and save only on Save; settings stored in the app apply immediately.
- [ ] Contact, repeater, room and user search uses `compareContactQueryRank` (fuzzy name ranks, then a hop hash). Other text filters use `fuzzyMatch`.
- [ ] Loading, empty, error, offline and unknown-value states handled.
- [ ] Top progress bars use the shared widgets (4px, theme colours); see [Progress bars](#progress-bars).
- [ ] All strings in `app_en.arb`; checked in German or Portuguese at 1.3× and 2.0× on a narrow screen.
- [ ] Settings row titles in Title Case (English); descriptions without a trailing full stop.
- [ ] Light, dark and one custom theme checked, including a light/dark switch while the page is open (list rows: see [Colour and theme](#2-colour-and-theme)).
- [ ] This page updated if you introduced or changed a pattern.

## 12. Known inconsistencies

The current code does not yet follow this page everywhere:

- **App bar centring.** `MeshTheme._build` sets `centerTitle: false`, so screens opt in. The main tabs and chats are left-aligned on purpose (see [App bars](#8-app-bars)).
- **Disconnect icon-only error tint.** In overflow menus, Disconnect tints only the icon (`iconColor`), while Clear chat / Delete tint icon and label (`color`).
- **Selection in chats and Bookmarks.** Chats and Bookmarks start selection from a message, end it when nothing is selected; the channel chat keeps Select all in its ⋮ menu, and direct chats and Bookmarks have none (see Selecting several items).
- **Menu rows not using `MeshMenuItemRow`.** `channel_chat_screen.dart` bulk-select menu (Select all / Copy) puts a `ListTile` inside `PopupMenuItem`. `widgets/list_filter_widget.dart` and the group menu in `contacts_screen.dart` use plain `Text` items, which is acceptable for icon-less lists but does not limit wrapping.
- **Tile titles without `MeshSettingsTileTheme`.** Themes (`SwitchListTile`) does not wrap its body in it, so its titles are not semibold like the other settings rows.
- **Bars inside content.** The map cache download bar (`map_cache_screen.dart`) uses a fixed `MeshPalette.blue`.
- **Radio waits not shown yet** ([Progress bars](#progress-bars) rule 7). Repeater Settings: Save shows no top bar. Repeater Status, Neighbours (refresh, discovery and erase), Access Control List and Repeater Regions: the app bar buttons show a spinner and no top bar. Outside Settings: Add Contact's app bar Save shows a spinner and no top bar; removing or favouriting a contact, adding one from Discovered Contacts or the network map, Set as my location, the routing sheet's path check, map Request location, path trace, QR imports and the node scan sheet. Some controls use 20-28px spinners instead of 18px.
- **`ErrorRetryCard`** is used only by the repeater Device Info page, and its fallback label is the hard-coded English `'Retry'` (`mesh_ui.dart`; pass `retryLabel`); other screens show load errors in their own ways.
- **Fixed-width label boxes.** `chat_screen.dart` `_buildInfoRow` (80px), `line_of_sight_map_screen.dart` endpoint label (54px, `fontSize: 12`), `channel_message_path_screen.dart` (72px, upper-cased `accentLabel` at its 11px default).
- **11px text.** `MeshTheme.accentLabel()` without `fontSize` gives 11px in `channel_message_path_screen.dart`. The type scale's `labelSmall` (11) is used in `list_filter_widget.dart` section titles.
- **Hard-coded colours.** `AppBarTitle` subtitle uses `Colors.grey[600]` at a literal 14 instead of `onSurfaceVariant`; `telemetry_location_map.dart` uses raw `Colors.*`. `MeshPalette.ink/bg/line` still appear directly in a few screen/widget files: map marker overlays (node name labels and shared-count badges in `path_map_scaffold.dart`, the hop badge on avatars in `channel_message_path_screen.dart`) and the `channels_screen.dart` and `channel_chat_screen.dart` community dots with an 8px icon. The path map chrome (`PathMapBottomPanel`, `PathMapDesktopControls`, `PathViewModeToggle` and the panel contents in `path_map_ui.dart` and both path map screens) uses `ColorScheme` roles: `surfaceContainerLow` background, `outlineVariant` border and dividers, `onSurface`/`onSurfaceVariant` text and icons, `primary` for active toggles and `tertiary` for warnings.
- **Literal sizes instead of the theme.** About 300 literal `fontSize:` values in `lib/screens` and `lib/widgets` (most 12–14), e.g. `EmptyState` subtitle at 13.5; and 36 `BorderRadius.circular(<number>)` calls (8 and 12 most common) instead of `MeshRadii`.
- **Navigation bar theme.** `navigationBarTheme` colours selected labels `onPrimary`, which is white-on-white in light mode; `QuickSwitchBar` overrides it. Any other `NavigationBar` would inherit the problem.
- **Two badge styles.** `QuickSwitchBar` uses Material `Badge` capped at 99+; `UnreadBadge` caps at 9999+.
- **Sheets without `showMeshSheet`.** Besides the draggable sheets, `chat_background.dart`, `map_screen.dart`, `theme_editor_screen.dart`, `repeater_cli_screen.dart`, `message_translation_button.dart` and `path_map_ui.dart` call `showModalBottomSheet` directly, so they skip the shared inset handling and most skip `BottomSheetHeader`.
- **Repeater Settings guard.** `repeater_settings_screen.dart` has its own unsaved-changes dialog instead of `UnsavedChangesGuard`.
- **Settings in dialogs.** App Settings still opens IPFS image links (`_IpfsImageLinksDialog`) and the raster tile source and endpoint as dialogs in `app_settings_screen.dart`, and the per-contact settings in `chat_screen.dart` are a dialog although they behave like a form. The Message Filter rule editor (`widgets/filter_rule_dialog.dart`, shared with channel chats) is a dialog too.
- **Dialog buttons.** `showDisconnectDialog` (`utils/dialog_utils.dart`) uses two `TextButton`s with no emphasis; `showConfirmClearDialog` uses a red `FilledButton`.
- **Snackbars.** A few places still call `ScaffoldMessenger.showSnackBar` directly (`discovery_screen.dart`, `app_settings_screen.dart`, `region_management_screen.dart`, `helpers/image_send_flow.dart`) and so miss tap-to-dismiss and replace-instead-of-queue.
- **Small tap targets.** 40px buttons in `chat_screen.dart`, `channel_chat_screen.dart`, `reaction_chips.dart`, `snr_indicator.dart`, `path_map_ui.dart`; 44px in `routing_sheet.dart`.
- **Unknown placeholders.** Repeater and companion stats screens use `—`; `line_of_sight_map_screen.dart` uses `--`.
- **Missing tooltip.** The Contacts FAB (`contacts_screen.dart`) has no tooltip; about 18 of 111 `IconButton`s have no tooltip nearby.
- **Stale doc comments.** `SectionHeader` is described as "mono" but uses the sans `accentLabel`; the `StatusChip` comment sits above `meshContrastRatio`.
