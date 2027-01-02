# Offline Mode

When no radio is connected, the app keeps showing the last radio you connected to, read-only.

## What you see

- **Launch.** If a radio has connected before, the app opens on Chats instead of Connect a radio. With no remembered radio it opens on Connect a radio, as before.
- **Contacts, channels, messages, unread counts and the map** show that radio's saved data. Chats open, scroll, search and jump as usual.
- **App bar.** The battery and signal indicators are replaced by a **Connect** button (icon only on narrow screens). The subtitle reads "Offline · *radio name*". While the app is connecting, or a dropped link will be retried, a "Reconnecting…" chip shows instead; tapping it opens the same sheet.
- **Message box.** Each chat replaces the message box with "Connect to a radio to send messages" and a Connect button, which turns into the same "Reconnecting…" chip while the app is connecting or a dropped link will be retried. Text you typed before the link dropped is kept and comes back when the radio reconnects.

## Connecting

The Connect button and the overflow menu's **Connect** entry (it replaces **Disconnect** while offline) open a sheet with:

- **Reconnect to *name*.** For a Bluetooth or TCP radio. It connects directly, without Connect a radio. Not offered on web, where the radio has to be picked again after a page reload.
- **Choose a radio.** Opens Connect a radio on the tab of the last radio's connection type (Bluetooth, USB or TCP), else on Bluetooth. When that tab is missing (USB in a browser without Web Serial, Bluetooth in one without Web Bluetooth), it opens on the first tab there is, or on the page saying the browser can't connect a radio when there is none.
- **Stop reconnecting.** Shown while an automatic reconnect is pending.

After a connection made from Connect a radio or review mode, the app shows Chats as its only screen. Reconnecting from the sheet keeps you on the screen you were on.

**Disconnect** asks for confirmation and then leaves you on the same screen, offline. The app no longer returns to Connect a radio when a radio disconnects.

## What is available offline

Available: reading, scrolling, opening chats, sharing a channel's code, search (in one chat or in all of them) and jump, pinning channels, copy, message details and paths, path maps, translating a message for reading, notification mode, marking chats read, chat background, text size, channel region labels, contact groups, Device Info (what the app remembers about the last radio) and Share Contact, Delete All Telemetry History in Settings (the replies saved for the radio whose data is shown), Repeaters Heard and Packets Heard when they were open as the radio disconnected (what was kept until then, on Repeaters Heard for up to 30 minutes; login is off, and the Scan for nearby nodes menu item and the Identify Repeaters button stay but are disabled), app settings, message filter settings, themes and language.

Unavailable (shown disabled or hidden):

- Sending: messages, reactions, replies, resend, GIFs, images, location and contact sharing, map pins.
- Channels: add, edit, delete, join or leave a community, pull to refresh.
- Contacts: add (clipboard, QR, discovered), remove, favourite, share, adverts, path trace, forget path, discovered-contact import/export and delete.
- Repeaters and rooms: login and management. Tapping a room opens its saved chat without a login, read-only.
- Telemetry: requests, and opening it from the contact actions, Settings, Device Info or Radio Stats. A Telemetry page that is already open, or opened from a Repeater hub that is, still shows the newest reply (this visit's, or else the newest saved one) and History ([Telemetry](repeater-management.md#telemetry)).
- Region fetching, radio settings and other radio commands in Settings.
- Radio Stats: the page shows only the disconnected banner; its history shows again on the next connection to the same radio.
- Changing stored history: clear chat, delete messages, bulk delete, mark spam / not spam (also in the Filtered Messages list).

Routing overrides in the routing sheet can still be chosen offline; they are saved on the phone and used on the next send ("Path saved locally").

## Notes

- Notification taps open the saved chat even while offline.
- Only one radio is remembered: the last one that completed a connection. Review mode never replaces it, and the remembered radio's data is shown again when a review session ends.
- Connecting to a different radio replaces the shown data with that radio's.
- The remembered radio is stored in the app-wide preference `last_radio`.
- USB radios cannot be reconnected from the sheet; use **Choose a radio**.
