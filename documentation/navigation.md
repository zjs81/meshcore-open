# Navigation

## App Flow

The app follows this general flow:

```
Launch → Connect a radio → [Connect via BLE/USB/TCP] → Chats Screen
Launch (a radio connected before) → Chats Screen (offline until connected)
```

After connecting, the three main screens (Chats, Contacts, Map) are accessible via a persistent bottom navigation bar called the **QuickSwitchBar**.

## Quick Switch Bar

The QuickSwitchBar is a Material 3 `NavigationBar` with a frosted-glass visual treatment (blur backdrop, transparent theme, rounded corners). It appears at the bottom of all three main screens.

| Index | Icon | Label | Screen |
|---|---|---|---|
| 0 | Speech bubbles | Chats | ChatsScreen |
| 1 | People | Contacts | ContactsScreen |
| 2 | Map | Map | MapScreen |

Tapping a tab replaces the current screen with a subtle fade + slight horizontal nudge transition (220ms forward, 200ms reverse). The back button is suppressed on all three main screens — navigation between them is flat, not stacked. All icons use outline variants (`forum_outlined`, `people_outline`, `map_outlined`) following Material 3 conventions. The Chats badge is the number of unread messages in all direct, room and channel chats; the other tabs have none. Tab switches from every screen go through `switchMainTab` (`lib/utils/main_navigation.dart`), which leaves the chosen screen as the only route, so nothing stays behind it when the map was opened on top of another screen.

## Chats

Chats (`lib/chats/`) is the first screen after connecting. It lists every conversation in one place: people and rooms you have messages with, and all channels. Repeaters are never listed; open them from Contacts or the map.

- **Row**: picture or channel icon, name, one line of the newest message (with the sender in channels and rooms, "You" for your own), when it arrived, and the unread count. Messages hidden by the [message filter](message-filter.md) are not shown. GIFs, images, locations, shared contacts and reactions are named instead of shown as codes.
- **Order**: pinned chats first, then newest message first. [Favourite contacts](contacts.md) that have messages are pinned. Pin a channel from its long-press sheet, which scrolls the list to the top so the pinned chat is in view; pins are stored per radio. The order does not change while your finger is on the list. While contacts or channels sync, the chats already listed stay in place until the radio has sent its list.
- **Chips**: All, Unread, People (which includes rooms) and Channels.
- **Search**: finds chats and contacts by name, then messages in every chat, newest first. A result shows the same time as its message in the chat. Tap a message to open its chat at that message. At most 300 messages are listed; type more to narrow them down. The history is read again when a chat is added or removed and when you return from a chat.
- **+**: message a contact, add a channel, or add a contact. A channel added from here opens at once.
- **Long-press**: a contact opens the same actions as in [Contacts](contacts.md); a channel opens the same actions as in [Channels](channels.md#channel-actions-long-press--right-click), plus **Pin to top**. The channel sheet is headed by the channel's name.
- **Overflow menu**: Manage channels (sorting, communities, adding, editing and deleting; see [Channels](channels.md)), Bookmarks, Mark All as Read, Connect or Disconnect, Settings.

**Mark All as Read** clears the unread counts and notifications of all direct, room and channel chats after a confirmation, and cannot be undone. It includes messages from contacts the radio has since removed. Nothing is sent to the radio.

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
  ├─ [Bluetooth tab: BLE connect] → ChatsScreen as the only route
  ├─ [USB tab: USB connect] → ChatsScreen as the only route
  └─ [TCP tab: TCP connect] → ChatsScreen as the only route

ChatsScreen (selected=0)
  ├─ [quick-switch 1] → replace stack → ContactsScreen
  ├─ [quick-switch 2] → replace stack → MapScreen
  ├─ [tap person or room] → push → ChatScreen (a room asks for its login first)
  ├─ [tap channel] → push → ChannelChatScreen
  ├─ [tap found message] → push → ChatScreen / ChannelChatScreen at that message
  ├─ [overflow > Manage channels] → push → ChannelsScreen
  └─ [overflow > Settings] → push → SettingsScreen

ContactsScreen (selected=1)
  ├─ [quick-switch 0] → replace stack → ChatsScreen
  ├─ [quick-switch 2] → replace stack → MapScreen
  ├─ [tap contact] → push → ChatScreen
  ├─ [FAB / overflow > Add Contact] → push → AddContactScreen
  ├─ [overflow > Settings] → push → SettingsScreen
  └─ [overflow > Discovered] → push → DiscoveryScreen

ChannelsScreen (a page with a back button)
  ├─ [tap channel] → push → ChannelChatScreen
  └─ [overflow > Settings] → push → SettingsScreen

MapScreen (selected=2)
  ├─ [quick-switch 0] → replace stack → ChatsScreen
  ├─ [quick-switch 1] → replace stack → ContactsScreen
  ├─ [radar menu item] → enters in-map path trace mode (push → PathTraceMapScreen after path is built)
  ├─ [Path trace by hashes] → push → ManualPathTraceScreen → push → PathTraceMapScreen
  ├─ [terrain menu item] → push → LineOfSightMapScreen
  └─ [long-press] → share marker sheet

Settings (push from any main screen)
  ├─ [Device Info] → push → DeviceInfoScreen
  │     ├─ [name and chips, connected] → push → NodeNameScreen
  │     ├─ [key row] → push → ShareContactScreen
  │     ├─ [Battery tile, Telemetry row] → push → TelemetryScreen
  │     │     ├─ [History row] → push → TelemetryHistoryScreen
  │     │     │     └─ [coordinates row under the map] → push → NodeLocationScreen
  │     │     └─ [GPS row above a map] → push → NodeLocationScreen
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
  │     ├─ [Contacts tile] → replace stack → ContactsScreen
  │     ├─ [Channels tile] → push → ChannelsScreen
  │     ├─ [Bluetooth PIN row] → push → BluetoothPinScreen
  │     ├─ [Radio Settings row] → push → RadioSettingsScreen
  │     ├─ [Privacy Settings row] → push → PrivacySettingsScreen
  │     └─ [View as Text] → push → device info text page
  └─ [App Settings] → push → AppSettingsScreen
        └─ [Offline Map Cache] → push → MapCacheScreen
```

A connection made from any tab or from review mode replaces the whole stack with ChatsScreen (`navigateToMainAfterConnect`). Leaving the Bluetooth tab cancels a Bluetooth connection in progress, leaving the USB tab a USB one, and leaving the TCP tab only a connection started from it (the tabs are locked while connecting); a pending automatic reconnect is left alone.

## Additional settings destinations

Settings → Regions opens [region management](regions.md). Settings → Radio Stats opens [companion statistics](radio-statistics.md), including self-telemetry access, Packets Heard and Repeaters Heard. Settings → Telemetry opens telemetry for your own radio directly. App Settings contains image model setup and translation model controls. Contact QR scanning is available from Contacts; community QR scanning is available from the Add Channel sheet in Chats or Channels.
