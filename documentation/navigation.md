# Navigation

## App Flow

The app follows this general flow:

```
Launch → Connect a radio → [Connect via BLE/USB/TCP] → Channels Screen
Launch (a radio connected before) → Channels Screen (offline until connected)
```

After connecting, the three main screens (Contacts, Channels, Map) are accessible via a persistent bottom navigation bar called the **QuickSwitchBar**.

## Quick Switch Bar

The QuickSwitchBar is a Material 3 `NavigationBar` with a frosted-glass visual treatment (blur backdrop, transparent theme, rounded corners). It appears at the bottom of all three main screens.

| Index | Icon | Label | Screen |
|---|---|---|---|
| 0 | People | Contacts | ContactsScreen |
| 1 | Tag | Channels | ChannelsScreen |
| 2 | Map | Map | MapScreen |

Tapping a tab replaces the current screen with a subtle fade + slight horizontal nudge transition (220ms forward, 200ms reverse). The back button is suppressed on all three main screens — navigation between them is flat, not stacked. All icons use outline variants (`people_outline`, `tag`, `map_outlined`) following Material 3 conventions.

## Disconnection

- The disconnect entry in the overflow menu of each main screen shows a confirmation dialog, then leaves you on the same screen, offline. While offline the entry reads **Connect** and opens the connect sheet.
- If the radio disconnects unexpectedly, the screens stay where they are and become read-only; see [offline mode](offline-mode.md).

## Theme and Locale

- **Theme mode** is user-configurable in App Settings (System / Light / Dark) — not locked to system
- **Language** can be overridden to one of 18 supported languages, or follow the system locale
- On web, every browser gets the same screens; Connect a radio has a tab only for what the browser offers, and none when it offers neither (see [Web browsers](scanner-and-connection.md#web-browsers))

## Full Navigation Graph

```
ConnectScreen (root when no radio is remembered; otherwise pushed from the connect sheet,
               on the tab of the last radio's connection type)
  ├─ [Bluetooth tab: BLE connect] → ChannelsScreen as the only route
  ├─ [USB tab: USB connect] → ChannelsScreen as the only route
  └─ [TCP tab: TCP connect] → ChannelsScreen as the only route

ContactsScreen (selected=0)
  ├─ [quick-switch 1] → pushReplacement → ChannelsScreen
  ├─ [quick-switch 2] → pushReplacement → MapScreen
  ├─ [tap contact] → push → ChatScreen
  ├─ [FAB / overflow > Add Contact] → push → AddContactScreen
  ├─ [overflow > Settings] → push → SettingsScreen
  └─ [overflow > Discovered] → push → DiscoveryScreen

ChannelsScreen (selected=1)
  ├─ [quick-switch 0] → pushReplacement → ContactsScreen
  ├─ [quick-switch 2] → pushReplacement → MapScreen
  ├─ [tap channel] → push → ChannelChatScreen
  └─ [overflow > Settings] → push → SettingsScreen

MapScreen (selected=2)
  ├─ [quick-switch 0] → pushReplacement → ContactsScreen
  ├─ [quick-switch 1] → pushReplacement → ChannelsScreen
  ├─ [radar menu item] → enters in-map path trace mode (push → PathTraceMapScreen after path is built)
  ├─ [Path trace by hashes] → push → ManualPathTraceScreen → push → PathTraceMapScreen
  ├─ [terrain menu item] → push → LineOfSightMapScreen
  └─ [long-press] → share marker sheet

Settings (push from any main screen)
  ├─ [Device Info] → push → DeviceInfoScreen
  │     ├─ [name and chips, connected] → push → NodeNameScreen
  │     ├─ [key row] → push → ShareContactScreen
  │     ├─ [Battery tile, Telemetry row] → push → TelemetryScreen
  │     ├─ [Noise Floor tile, Radio Stats row] → push → CompanionRadioStatsScreen
  │     │     ├─ [thermometer action, connected] → push → TelemetryScreen
  │     │     ├─ [Packets Heard row] → push → PacketsHeardScreen
  │     │     │     ├─ [menu > Scan for nearby nodes, connected] → Nearby nodes scan sheet
  │     │     │     ├─ [menu > Repeaters Heard] → push → RepeatersHeardScreen
  │     │     │     ├─ [open card > Open Chat] → push → ChannelChatScreen
  │     │     │     ├─ [open card > Open Contact] → node sheet
  │     │     │     └─ [open card > View Path] → push → ChannelMessagePathMapScreen
  │     │     └─ [Repeaters Seen list, Repeaters Heard row] → push → RepeatersHeardScreen
  │     │           ├─ [repeater card] → Repeater Login / Room Server Login dialog (a sheet to pick one first when the card names several contacts)
  │     │           ├─ [menu > Scan for nearby nodes, connected] → Nearby nodes scan sheet
  │     │           └─ [menu > Packets Heard] → push → PacketsHeardScreen
  │     ├─ [Contacts / Channels tile] → replace stack → ContactsScreen / ChannelsScreen
  │     ├─ [Radio Settings row] → push → RadioSettingsScreen
  │     ├─ [Privacy Settings row] → push → PrivacySettingsScreen
  │     └─ [View as Text] → push → device info text page
  └─ [App Settings] → push → AppSettingsScreen
        └─ [Offline Map Cache] → push → MapCacheScreen
```

A connection made from any tab or from review mode replaces the whole stack with ChannelsScreen (`navigateToMainAfterConnect`). Leaving the Bluetooth tab cancels a Bluetooth connection in progress, leaving the USB tab a USB one, and leaving the TCP tab only a connection started from it (the tabs are locked while connecting); a pending automatic reconnect is left alone.

## Additional settings destinations

Settings → Regions opens [region management](regions.md). Settings → Radio Stats opens [companion statistics](radio-statistics.md), including self-telemetry access, Packets Heard and Repeaters Heard. Settings → Telemetry opens telemetry for your own radio directly. App Settings contains image model setup and translation model controls. Contact QR scanning is available from Contacts; community QR scanning is available from Channels.
