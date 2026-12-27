# Channels

## Overview

Channels are broadcast group-chat spaces secured by a 16-byte pre-shared key (PSK). Devices using the same channel PSK can decrypt matching channel traffic; channel indices are local device slots and need not match between peers. Unlike direct messages, channel messages are broadcast to the entire mesh.

The number of active channels is determined by the firmware (default 40); the device reports its actual limit at login.

## How to Access

Channel chats are in the [Chats](navigation.md#chats) list, together with direct and room chats. The Channels page described below is for managing them: open it from Chats → overflow menu (⋮) → **Manage channels**, or from the Channels tile in Device Info.

## Channel Types

| Type | Icon | Color | Description |
|---|---|---|---|
| Public | Globe | Green | Fixed well-known PSK; any device can join |
| Hashtag | Hash tag | Blue | PSK derived from the hashtag name via SHA-256; discoverable by convention |
| Private | Lock | Blue | Random PSK; requires out-of-band sharing of the 32-hex key |
| Community | Groups/Tag | Magenta | PSK derived via HMAC-SHA256 from a community's shared secret |

## Channels List Screen

### What the User Sees

- **Search bar** with live text filtering (300ms debounce)
- **Sort/filter button**
- **Scrollable list of channel cards**, each showing:
  - Type icon with color coding (magenta badge overlay for community channels)
  - Channel name (or "Channel N" if unnamed)
  - Unread badge (if messages are unread)
  - Drag handle (when manual sort is active)
- **"+" FAB** to add a new channel
- **Overflow menu**: Bookmarks, Manage Communities, Mark All as Read, Connect or Disconnect, Settings

If no channels exist, an empty state with an "Add Public Channel" shortcut is shown. If a search produces no results, a separate "no results" empty state with a search-off icon is shown.

Pull-to-refresh (swipe down) forces a re-fetch of channels from the device firmware.

**Mark All as Read** clears the unread count and notification of every channel after a confirmation, and cannot be undone. It is disabled while no channel has unread messages, and while connected, until the channel sync from the radio finishes, a snackbar asks you to wait instead. Like opening a chat, it only changes the app; nothing is sent to the radio or over the mesh.

### Sorting Options

- **Manual** (default): Drag-and-drop reordering, persisted (drag handles are hidden when a search query is active)
- **A–Z**: Alphabetical
- **Latest messages**: Most recent first
- **Unread**: Most unread first

## Adding a Channel

Tap the "+" FAB to open a dialog with six options:

1. **Create Private Channel** — Enter a name (max 31 bytes of UTF-8, so fewer characters for accented letters, Cyrillic, or emoji); a random PSK is generated. The message that confirms it has a **Share** button that opens [Share channel](#sharing-a-channel)
2. **Join Private Channel** — Enter a name and a 32-hex PSK (non-hex characters like spaces and dashes are silently stripped, so pasted keys with formatting are accepted)
3. **Join Public Channel** — One tap; uses the well-known public PSK (only shown if no public channel exists)
4. **Join Hashtag Channel** — Enter a hashtag name; PSK is derived from the name. If communities exist, choose between regular hashtag (SHA-256) or community hashtag (HMAC)
5. **Scan a QR Code** — Opens the QR scanner to join a community, or to add a channel from an official MeshCore channel QR code (`meshcore://channel/add?name=…&secret=…`, as shared by the official app and community sites)
6. **Create Community** — Enter a name; generates a random 32-byte secret; optionally adds a community public channel; shows QR code for sharing

Name limits count the `#` and any community prefix, so the name stored on the radio matches what you typed and others derive the same key. Adding a channel is blocked until the channel list has finished syncing from the radio (a snackbar says the channels are still loading), and the free slot is picked when you confirm, so an existing channel is never overwritten.

## Channel Actions (Long-Press / Right-Click)

| Action | Description |
|---|---|
| Pin to top / Unpin | Only in Chats: keeps the channel above the other chats. Stored per radio, included in backups |
| Mark as read | Clears the channel's unread count and notification; a snackbar offers **Undo**, which brings the count back. Disabled while the channel has no unread messages |
| Edit | Change name, PSK (with a dice icon to generate a random PSK), or "Enable URL images" toggle (previews image links; requires internet). Compression is chosen inside the channel chat (see below) |
| Share channel | Opens [Share channel](#sharing-a-channel). Not shown for Public or for community channels |
| Notification settings | Choose all messages, mentions only or muted for this channel. Hidden on web in a browser that cannot show notifications; see [Notifications on web](notifications.md#web) |
| Delete | Remove the channel from the device and delete its messages, settings, region and images (confirmation required) |

Channel history and settings belong to the channel's key, not its slot on the radio. A slot reused for another channel (here or in another app) starts empty, editing a channel's PSK starts a fresh history, and adding a channel again with its old PSK brings its history back.

## Sharing a Channel

**Share channel** shows the channel's QR code with **Copy link** and **Share**. The code is the official `meshcore://channel/add?name=…&secret=…` link, so this app (**Scan a QR Code**) and the official app can read it. It holds the channel's key: anyone with the code can read and write in the channel, and the page says so.

Open it from a long-press in the channel list, the channel chat's overflow menu (⋮), or the **Share** button shown right after creating a private channel. It works offline. Community channels are shared through their community instead (see [Sharing a Community](#sharing-a-community)).

## Channel Chat

Tap a channel card to open the channel chat screen.

### App Bar

- Type icon: globe for public channels, tag (#) for all other channel types
- Channel name
- Subtitle: channel type and effective region when set, with `(default)` when inherited. The type is left out when it only repeats the name (the Public channel)
- Tap the title or landscape icon to select a region; see [Regions](regions.md)
- Overflow menu (⋮) → **Notifications**: choose all messages, mentions only or muted for this channel. The row shows the current mode. Hidden on web in a browser that cannot show notifications; see [Notifications on web](notifications.md#web)
- Overflow menu (⋮) → **Edit channel** and **Delete channel**: the same sheet and confirmation as a long-press in the channel list
- Overflow menu (⋮) → **Share channel**: the channel's QR code and link; see [Sharing a Channel](#sharing-a-channel)
- Overflow menu (⋮) → **Bookmarks**: opens the **Bookmarks** screen scoped to this channel, with a split pill at the top to switch between **All** and `#channel` (plus in-screen search, copy, and single or bulk removal with confirmation).
- Overflow menu (⋮) → **Chat background**: a color or picture, with a fade slider, behind this channel only. See [Chat backgrounds](themes.md#chat-backgrounds). Holiday greetings in new messages play a short animation, as in [direct chat](chat-and-messaging.md#message-list)

### Compression

The top-right menu has the same Compression item as [direct chats](chat-and-messaging.md#compression); it shows and changes this channel's compression: Off, SMAZ or Cyr2Lat. It is stored with the channel's key, so every slot holding that channel shares it, and it can be changed offline. Until the channel has synced from the radio the choices are disabled and the page says why. See [Compression](additional-features.md#compression-smaz-and-cyr2lat).

### Message Display

- Reverse-scrolling list (newest at bottom)
- **Incoming messages**: Colored avatar with sender's initial (or first emoji if name starts with one; color is deterministic from sender name hash), sender name in primary color, message bubble
- **Outgoing messages**: Primary container color bubble with a small status icon: pending (clock), sent (checkmark), or failed (red error circle)
- Automatic older-message loading on scroll-to-top
- Long-press a message and choose **Bookmark** (or choose **Select messages** and tap the bookmark button in the selection bar to bookmark several messages at once) to mark it with a yellow icon; removing a bookmark prompts for confirmation. Bookmarks are stored separately from channel history and remain available after a channel is deleted.
- Jump-to-bottom button when scrolled up
- **Pinch-to-zoom**: Two-finger zoom (0.8x–1.8x) and double-tap to reset text size
- **Message tracing mode** (when enabled in App Settings): Each bubble additionally shows path prefix bytes (`via XX,YY,...`), a timestamp, and a repeat count icon

Messages also show a region label when known, independently of message tracing. By default the region chip sits below the hop count; turn on **Region next to hop count** in App Settings → Messaging to show both on one line. The [message-region guide](regions.md#regions-displayed-on-messages) explains why some incoming messages have no label.

### Message Types in Chat

- **Plain text** with linkified URLs, tappable hashtags, and interactive decimal GPS coordinates (tap a coordinate to open the **Location** map, long-press for **Copy location** / **Open in maps**; see [Inline GPS Coordinates](chat-and-messaging.md#inline-gps-coordinates))
- **Hashtags**: a `#name` in a message is styled as a link. Tap it to open that channel when it is already on the radio, or confirm **Join #name?** and the app adds it with the same key as **Join a Hashtag Channel**. In a community channel the new channel is a community hashtag for that community. In any other channel, and in a direct message, it is a public hashtag. A bare `#`, a `#` glued to a word, trailing punctuation, and a `#` inside a URL are not links. The radio must be connected; a full channel list uses the same "all slots are in use" message as Add Channel.
- **GIFs** (`g:{gifId}`) rendered inline via Giphy CDN
- **Location pins** (`m:{lat},{lon}|{label}|`) shown as tappable location cards
- **Mesh images** sent as GRP_DATA chunks and reconstructed locally ([setup and limitations](image-messages.md))
- **URL image previews** when enabled per channel; content is fetched over the internet
- **Reactions** displayed as emoji pills below target messages

### Message Filter

The app bar overflow menu (⋮) has **Filter messages in this channel** (shown while the master switch is on) to turn the [message filter](message-filter.md) on or off for just this channel. Hidden messages do not count as unread, notify, or appear in the channel list preview.

### Replies

Direct and room chats have replies too; see [Replies](chat-and-messaging.md#replies).

- **Mobile**: Swipe an **incoming** message left to trigger reply (with haptic feedback). You cannot swipe your own outgoing messages. Swipe reply is not available in the desktop apps.
- **Desktop browser**: Drag an incoming message left with the mouse from the sender name, timestamp row or avatar to reply; a drag over the message text selects it.
- **All platforms**: Long-press → "Reply"
- **With a mouse, trackpad or hovering pen** (any platform): point at a message, incoming or your own, and click the **Reply** button beside it. Hidden while offline, on image messages and when there is no room beside the bubble; see [buttons beside a message](chat-and-messaging.md#buttons-beside-a-message)
- Reply banner appears above the input bar with the quoted message (tap X to cancel)
- A known original region is selected for the reply by default. Tap the region chip to cross it out and use the channel’s effective region instead. This temporary choice does not change channel settings; see [reply regions](regions.md#reply-using-the-original-region).
- Sent replies are prefixed `@[{senderName}] {text}`
- Typing `@` in the composer suggests nicknames (recent senders in this channel, then contacts) and inserts the same `@[Name] ` token. See [Mentions](chat-and-messaging.md#input-bar).
- Received replies show a bordered quote block inside the bubble; tapping scrolls to the original. Reply previews render GIF thumbnails and location pin icons, not just text.

### Message Path Viewing

- **All platforms**: Long-press a message bubble (or right-click it in a desktop app or desktop browser, or click **More options** beside it with a mouse) then "Path"
- Opens the Channel Message Path Screen (see [Additional Features](additional-features.md))

### Channel Auto-Resend

With **Resend channel messages until they travel far enough** on (App Settings → Routing), the app waits after each channel send and checks how far the message was heard repeated. If no repeat reached the required hop count, it sends the message again, up to the configured number of times. A message sent in [two packets](chat-and-messaging.md#two-packet-messages) is never resent this way.

Where your radio only hears nearby repeaters, turn on **Also count different nearby repeaters**: the message then also counts as sent once the required number of *different* first-hop repeaters have repeated it, across all attempts. Your own radio's echo and zero-hop echoes don't count.

### Sender Actions

Tap the sender's picture or name on an incoming message to open a small sheet with **Message privately** and, when the sender was heard advertising but is not a contact, **Add Contact**. They are the same actions as in the message menu below.

### Context Actions (Long-Press / Right-Click)

| Action | Availability | Description |
|---|---|---|
| Reply | All messages | Triggers reply mode |
| Message privately | Incoming messages with a sender name | Opens a direct chat with the sender. Channel messages carry only the sender's name, so the app matches it against your contacts, or against nodes heard advertising when the sender isn't a contact yet (you're asked to add them first). If several nodes share the name, you pick one. If no advert from that name has been heard, the sender can't be messaged |
| Add to contacts | Incoming messages whose sender was heard advertising but isn't a contact | Adds the sender to the radio's contacts. When the contact list is full, you choose a contact to replace (least recently active listed first, favorites excluded); its chat history is kept |
| Path | All messages | Opens message path view |
| Add Reaction | Incoming messages only | Opens emoji picker (cannot react to your own messages) |
| Mark as spam / Filter this sender / Filter messages like this… | Incoming messages (when filtering is on for the channel) | Hides spam; see [Message filter](message-filter.md) |
| Copy | All messages | Copies text to clipboard |
| Mark as Unread | Incoming messages only | Marks this message and all subsequent incoming messages as unread |
| Delete | All messages | Removes locally (not from mesh) |

Long-pressing directly on a detected GPS coordinate opens the coordinate action sheet (**Copy location** and **Open in maps**) instead of this message menu; long-press non-coordinate text in the message (or right-click in a desktop app or desktop browser) for channel message actions.

## Communities

Communities are a layer above channels that provide a private namespace.

### What is a Community?

A community has a name and a 32-byte random secret. Channel PSKs are derived from this secret:
- **Public channel**: `HMAC-SHA256(secret, "channel:v1:__public__")[:16]`
- **Hashtag channel**: `HMAC-SHA256(secret, "channel:v1:{hashtag}")[:16]`

Outsiders who don't know the secret cannot discover or join community channels.

### Sharing a Community

Communities are shared via QR codes containing a JSON payload:
```json
{"v": 1, "type": "meshcore_community", "name": "...", "k": "<base64url-secret>"}
```

### Managing Communities

From the channels screen overflow menu → "Manage Communities". Opens a draggable scrollable sheet (resizable 30–90% of screen height):

- Each community shows its name and a short community ID (first 8 hex characters)
- With no communities yet, the sheet has **Scan a QR Code** and **Create Community** buttons (disabled while the radio is offline)
- **Tap a community** to directly show its QR code for sharing
- **Popup menu** per community:
  - **Show QR** — displays the QR code for sharing with new members
  - **Leave Community** — removes the community locally and deletes all associated device channels (confirmation dialog warns how many channels will be removed)

## How Channels Differ from Direct Messages

| Aspect | Channels | Direct Messages |
|---|---|---|
| Addressing | Broadcast to all nodes with matching PSK | Point-to-point to a specific contact |
| Encryption | Shared PSK (symmetric) | Contact's public key (asymmetric) |
| Sender identity | Plain text prefix in payload | Verified via public key |
| Replies | Supported (swipe or long-press) | Not supported |
| Retry mechanism | No automatic retry | Exponential backoff with path rotation |
