# Contacts

## Overview

The Contacts screen is the primary hub for managing mesh nodes your radio has a relationship with. A "contact" is any node whose cryptographic advertisement has been received — it can be a chat user, repeater, room server, or sensor.

## How to Access

- QuickSwitchBar tab 1 (middle) from the Chats or Map screens ([Chats](navigation.md#chats) is shown first after connecting)
- Back navigation from Chat or Settings screens

## Contact Types

| Type | Avatar Color | Icon | Description |
|---|---|---|---|
| Chat | Blue | Initials / emoji | Another user's mesh radio |
| Repeater | Amber | Cell tower | A mesh repeater/relay node |
| Room | Magenta | Meeting room | A room server for group chat |
| Sensor | Teal | Sensors | A sensor device |

## Contact List

Each contact is displayed as a list tile showing:

- **Avatar**: Color-coded circle with type icon (or first emoji of the contact's name if it starts with one)
- **Name**: Contact name on its own line, wrapping to a second line if it's long
- **Favorite star**: Amber star icon after the name if favorited
- **Location pin**: Grey pin icon after the name if the contact has GPS coordinates
- **Key prefix**: The contact's routing hash (public-key prefix) in a small badge, for matching against hops in paths
- **Path label**: "Direct", "N hops", or "Flood" (with forced variants if a path override is active)
- **Last seen**: Relative time at the end of the second line ("recently", "~ 5 min.", "~ 2 hours", "~ 3 days"). It shows whichever is most recent: the last advertisement or telemetry location update, or for chat contacts the last message
- **Unread badge**: Red pill with count at the right edge (if unread messages exist)
- **Manage button**: Shield icon at the right edge for repeaters and rooms

The **Discovered nearby** row at the top of the list opens the Discovery screen and scrolls with the list.

Pull-to-refresh re-fetches the full contact list from the device. Telemetry locations survive the refresh until the node sends a newer advert.

## Search and Filter

A toolbar at the top provides:

**Search**: Matches a contact's name or [custom name](#custom-names), or a public-key hex prefix when the name does not. Names ignore case, accents and separators, so `zrepeater`, `z repeater` and `Z_Repeater` all find `z-repeater`. Initials (`bb` for Big Brother) and a single typo match too. Exact and prefix hits come first, then a word start, a substring, a looser match, and finally a key prefix. Within a group the selected sort still applies. Debounced at 300ms.

**Sort options**:
- Latest Messages (by most recent message)
- Heard Recently (by last seen / last message)
- A–Z (alphabetical, the default)

Favorites come first in every sort.

**Filter options**:
- All, Favorites, Users, Repeaters, Room Servers, Unread Only

## Custom Names

Long-press a contact (or a discovered node) and choose **Custom name** to give it a name of your own, for example when a node advertises itself with a cryptic number. In a chat it is also in **Contact Info**.

- The custom name is shown wherever the app shows the contact: lists, chat titles, room posts, notifications, the map, routes and path traces, neighbours, and repeater screens. Search finds both names.
- The original name stays visible in the long-press menu, in Contact Info, on the map details sheet, and on the repeater's Device Info page. **Use original name** in the dialog, or saving an empty name, removes the custom one.
- It is stored in the app for the connected radio only and is never sent. Mentions, shared contacts, copied adverts, exports and the radio's own contact list keep the original name. The mention list finds a contact by its custom name but inserts the original one, because that is the name others know.
- Names in channel messages are not replaced: a channel message carries only text, so it does not prove which node wrote it.
- It survives a contact refresh, a new advert with another name, and removing and adding the contact again. Backups include it under **Per-Contact Settings**.

## Contact Groups

Groups are a client-side organizational feature for grouping contacts.

- **Create a group**: Tap the group dropdown → "+" icon → enter name → add members → Save
- **Edit a group**: Group dropdown → pencil icon next to the group
- **Delete a group**: Group dropdown → trash icon next to the group
- **Filter by group**: Select a group from the dropdown to show only its members

Groups are stored per radio identity (scoped by public key).

The group editor lists **Current members (N)** first, each with a remove button. Below it, **Add contacts** has a search field and lists only contacts that are not members yet; tap a row or its add button to add it. Changes apply when you tap Save. Removing a member only changes the group; the contact stays on the radio.

**Validation rules**: Group names cannot be empty, cannot be "all" (reserved, case-insensitive), and must be unique (case-insensitive). Creating a new group automatically selects it as the active filter.

## Tap Actions

| Contact Type | Action on Tap |
|---|---|
| Chat / Sensor | Opens ChatScreen for direct messaging |
| Repeater | Shows password login dialog → opens RepeaterHubScreen |
| Room | Shows password login dialog → opens ChatScreen for room chat |

## Contact Actions

Long-press or right-click a contact to open its actions. The same list, with the same names and order, is in the chat's **⋮** menu and in the map's node **Details** sheet; each place leaves out what makes no sense there (Open Chat inside the chat, Contact Info and Show on map in the map's Details).

| Action | Availability | Description |
|---|---|---|
| Open Chat | Chat, sensor | Opens the chat |
| Join Room | Rooms | Login dialog → room chat |
| Manage Repeater | Repeaters | Login dialog → RepeaterHubScreen |
| Room Server Management | Rooms | Login dialog → RepeaterHubScreen (management mode) |
| Contact Info | All types | Type, path, location, last seen and public key |
| Show on map | Contacts with a location | Opens the map centred on the contact |
| Routing | Saved contacts | Opens the routing sheet |
| Path Trace | Repeaters and rooms; chat/sensor only with a known path | Opens PathTraceMapScreen. With no known hops, a repeater or room is traced directly (a ping) |
| Telemetry | Saved contacts | Opens the Telemetry screen. A repeater or room may only answer after you have logged in to it |
| Add/Remove Favorite | Saved contacts | Toggles the favorite flag |
| Custom name | Saved contacts | Names the contact in this app only; see [Custom Names](#custom-names) |
| Copy contact to Clipboard | Saved contacts | Requests advert from device → copies `meshcore://<hex>` URI to clipboard |
| Share contact by advert | Saved contacts | Broadcasts the contact's advertisement one hop |
| Remove from contacts | Saved contacts | Confirmation dialog → removes from device and deletes its chat history and [saved telemetry replies](repeater-management.md#saved-replies-and-storage), unless **Keep chat history** is chosen. If auto-add is on for that type, the radio adds it back the next time it advertises; the dialog warns about this |

Without a radio, only Open Chat, Contact Info, Show on map, Routing and Custom name stay enabled. Nodes that were heard but not added have no saved-contact actions.

## App Bar Menus

The Contacts screen has a single **three-dot overflow menu** (`⋮`) in the app bar:

- Add Contact — opens the Add Contact page
- My code — shows your own QR code for others to scan (works offline for the last radio)
- Discovered Contacts — opens the DiscoveryScreen
- Bookmarks — opens the Bookmarks screen showing all saved messages
- *(divider)*
- Zero-Hop Advert — broadcasts your advertisement to immediately adjacent nodes
- Flood Advert — broadcasts across the full mesh network
- Copy Advert to Clipboard — copies your `meshcore://<hex>` URI for sharing externally
- *(divider)*
- Disconnect — disconnects from the device
- Settings — opens the Settings screen

A **floating action button** (person-add icon) also opens the Add Contact page.

## Adding Contacts

### Automatic (Passive)
When the radio hears an advertisement, the contact appears automatically if auto-add is enabled for that type (configurable in Settings → Contact Settings).

### Add Contact Page (Manual, Clipboard, Discovered, QR)
Open **Add Contact** from the Contacts overflow menu or the person-add floating action button.

- **Manual entry**: Pick the **Contact Type** (Chat, Repeater, Room, or Sensor), enter a **Name**, paste or enter the 64-character hex **Public Key** (leading/trailing whitespace and an optional `0x` prefix are handled automatically), and tap the checkmark (`✓`) to save.
- **Add Contact from Clipboard**: Imports `meshcore://` contact URIs and `<PUBKEY:TYPE:NAME>` chat share tokens directly, or detects a bare 64-hex-char public key and fills the Public Key field so you can pick the type, enter a name, and save.
  On web, if the browser refuses clipboard access, a message asks you to allow it in the browser and try again.
- **Add from Discovered Contacts**: Opens the Discovered Contacts screen.
- **Scan QR Code**: Opens the QR scanner.
- **My code**: Shows your own QR code, so the other person can add you.

### Import from Discovered Contacts
Overflow menu → "Discovered Contacts". Shows nodes heard passively that haven't been added yet. Tap to immediately import (no confirmation dialog), or long-press for more options (Copy URI, Delete). The Discovery screen has its own search bar, type filters (Users, Repeaters, Rooms), and sort options (Last Seen, A-Z). Its overflow menu has **Export discovered contacts**, **Import discovered contacts**, and "Delete All".

### Scan for Nearby Nodes

On the Discovered Contacts screen, tap the radar icon (**Scan for nearby nodes**; on Repeaters Heard and Packets Heard, from Radio Stats, it is in the menu at the top) to ask nodes within direct radio range to identify themselves, instead of waiting for their next advert. The radar icon appears only while connected to firmware with version code 8 or newer (v1.10); in those menus the item is disabled otherwise.

- Repeaters and sensors answer. Room servers and companions usually don't.
- Results appear live for about 12 seconds, sorted by signal. Each shows the node type, signal strength, how well the node heard you ("they heard us at … dB"), and either **Already in contacts** or an add button.
- A node you haven't heard an advert from yet is added with a placeholder name; its real name appears after its next advert.
- Repeaters limit how often they reply. If nothing answers, wait a minute and tap **Scan again**.
- Repeaters that answer are also listed on Repeaters Heard, and answers help it name repeaters that share an ID.

### Export and Import Discovered Contacts

Use the Discovered Contacts overflow menu to move the list of heard-but-not-added nodes between devices or radios.

- **Export discovered contacts** writes `meshcore_discovered_contacts.json`. On desktop a save dialog opens; on mobile the OS share sheet opens. The file holds each node's public key, name, type, flags, GPS position, timestamps, and its last advert packet. It contains no private keys and no routing paths (a path is only valid from the radio that learned it). On web the file downloads.
- **Import discovered contacts** opens a file picker for a `.json` export (up to 2 MB) and requires a connected radio; imports go to that radio's discovered list. Nodes already in your contact list or discovered list, duplicates within the file, and your own node are skipped. Entries that can't be read (for example a public key that isn't 32 bytes) are skipped individually instead of failing the whole file. Imported nodes get no routing path, and future timestamps are clamped to now. When discovered-contact eviction is on, the list is trimmed back to its limit afterwards. A snackbar reports how many were imported, skipped, and unreadable, or that the file isn't a discovered-contacts export.
- Imported nodes go into the discovered list of the radio you're connected to. When eviction of discovered contacts is on, the list is trimmed back to the 500 most recently seen nodes the next time it loads.

### Import from a QR Code

Choose **Scan QR Code** from the Add Contact page. Allow camera access and scan a compatible contact QR code, or use **Scan QR from Gallery** (the picture button in the app bar) to import a QR code from a saved picture. Contact QR import is separate from community QR scanning; use Channels for community codes.

How each platform reads QR codes:

| Platform | Camera | Saved picture |
|---|---|---|
| Android | Yes | Scanner plugin (ML Kit) |
| iOS, macOS | Yes | Scanner plugin (Apple Vision) |
| Web | Yes, where the browser allows camera access | Read in the app (zxing2) |
| Windows, Linux | No: the scanner says the camera is not available and offers **Scan QR from Gallery** | Read in the app (zxing2) |

The scanner plugin has no camera or picture reader on Windows and Linux, and no picture reader on web, so those platforms decode the picture's pixels with the zxing2 package. Large photos are scaled down to 1600 pixels on the longest side first.

The flash button shows only for a camera with a flash, so not on web, on Macs or with most front cameras.

## Contact Sharing Format

Contacts are shared using the `meshcore://` URI scheme:
```
meshcore://<hex-encoded-advertisement-packet>
```
This contains the node's public key and metadata. Paste it into another MeshCore app to import.
