# Settings

## How to Access

- From the Device Screen: tap the tune/sliders icon in the app bar
- From Chats, Contacts, Channels or Map: overflow menu (three-dot) → Settings

Settings opens while disconnected too; rows that need the radio are disabled or show what the app remembers.

## Search Settings

The search field at the top of Settings finds settings on this screen and on Radio Settings, Location, Contact Settings, Privacy, App Settings and Message Filter.

- It matches titles, descriptions, section names and everyday words, so "font size" finds **Chat text size** and "dark mode" finds **Theme**. Small misspellings work when nothing matches exactly.
- Each result shows where the setting is. Tapping it opens that page, scrolls to the setting and outlines it for a moment. If the setting is hidden until a switch is on, the switch is shown instead.
- Actions such as **Reboot Device** and **Delete All Contacts** are only shown in the list, not run.
- Settings that need the radio are listed but disabled while disconnected.
- Going back returns to the results. The clear button, or going back again, returns to the full list.

## Settings Screen Layout

The settings screen is a scrollable list of cards:

1. [Device Info](#device-info)
2. [Node Settings](#node-settings)
3. [Location](#location)
4. [Contacts & Privacy](#contacts--privacy)
5. [App Settings](#app-settings) (link to sub-screen)
6. [Actions](#actions)
7. [Backup & Restore and Export Data](#backup--restore-and-export-data)
8. [Debug](#debug)
9. [About](#about)

Every entry opens its own page. Settings stored on the radio (Node Name, Radio Settings, Location, Contact Settings, Privacy) are sent only when you tap **Save**, which appears once something changes. Leaving with unsaved changes asks to discard or save. While disconnected, the page stays open with a banner and Save is disabled. A failed save keeps your edits.

---

## Device Info

A row with the radio's name, a Connected / Disconnected chip and a chip for the link (Bluetooth, USB or TCP). While disconnected it shows the last radio's name and when it was last connected ("Last connected 1d ago"). Tap it to open the Device Info page.

### Device Info page

Read-only information about the radio. Values the app doesn't know are hidden (the Battery tile shows `—`); while disconnected the page shows a banner and only what the app remembers. The radio's model, firmware and build date are saved with the remembered radio, so they show offline too.

| Section | Shows |
|---|---|
| Header | Name, status and link chips (tap them to open Node Name while connected), "Last connected" while disconnected, and the public key; tap the key to open Share Contact |
| Status | Battery (% and voltage; alert icon at 15% or below; tap to open Telemetry), noise floor (tap to open Radio Stats; unknown until the radio has measured it), contacts and channels (used / max; tap to switch to that tab, which replaces the page history, so Back does not return), radio uptime (tap to reboot the radio), how long the link has been connected |
| Device | Model, firmware, build date, storage (used / total), radio clock (how far ahead or behind the phone, and its time; tap to sync it) |
| Connection | Link and its address (on iOS and macOS, Bluetooth shows an ID from the system instead), connected since (the time, and how long under it) or last connected; on Bluetooth, the signal (updated every 10 s; not shown on Windows and Linux) and the Bluetooth PIN |
| Telemetry | Temperatures, humidity and pressure the radio reports, and a row to Telemetry |
| Radio Settings | Frequency, bandwidth, spreading factor, coding rate, TX power, hash size, repeat, and a row to Radio Settings |
| Airtime | Transmit and receive time since the radio started, and a row to Radio Stats |
| Privacy | Multi-ACKs, advert location, location, and a row to Privacy Settings |
| As Text | **View as Text** opens everything as plain text with Copy and Save |

The page asks the radio for its uptime, clock, radio stats and telemetry when it opens. The refresh button asks again for everything on the page. Uptime and noise floor need companion firmware v1.11 or newer, which added stats. Times move on every second; the signal, noise floor and airtime are read every 10 s. While another page or the background hides the page, it stops updating; when you come back, it asks the radio again as when it opens.

Tapping the radio clock does the same as **Sync Time**, then reads the clock back. The radio only moves its clock forward, so a clock that is ahead stays ahead. Tapping uptime does the same as **Reboot Device**, after you confirm.

**View as Text** makes the text once, when it opens, and starts with the radio's name, public key and when it was made. It follows the page's sections and adds what else the app knows about the radio without asking it: protocol version, when the radio started, custom variables, max TX power, the radio default region, last RSSI and SNR, whether a location is set (never the coordinates), telemetry permissions, whether the Bluetooth PIN is fixed (never the PIN), contacts by type, discovered contacts, auto-add settings, and the app version and platform. **Copy** copies it; **Save** saves it as a .txt file (a save dialog on desktop, a download on web, the share sheet on phones).

The Bluetooth PIN is hidden until you tap the eye icon, and again each time the page asks the radio; it is never included in the text, which only says whether it is fixed. The radio sends the PIN it has saved: a saved PIN is shown as **Fixed**; without one the radio uses a random PIN shown on its screen, or its default (usually 123456), shown as **Not fixed**.

### Share Contact

Your contact as a QR code that MeshCore can scan, with the public key, **Copy Key** and **Share** (shares the contact link; on Linux, and on web without the Web Share API, it opens an email draft instead). It works while disconnected.

---

## Node Settings

These settings are sent directly to the connected device firmware.

### Node Name
Name field with a byte counter (`x / 31`). Special characters and emojis take more than one byte. A longer name can be typed, but the counter turns red, the field says how many bytes it is over, and Save stays disabled. **Message length** updates as you type:
- **Channel messages**: 158 bytes minus the name, which is sent as `Name: ` with each message (127 with a 31-byte name)
- **Direct messages**: 156 bytes, independent of the name

### Radio Settings
Opens a page pre-populated with the radio's current settings.

**Parameters**, in two cards:
- **Presets**: Australia (four variants), Czech Republic, EU 433MHz, EU/UK (Long Range, Medium Range, Narrow), India, New Zealand (two variants), Portugal 433 and 869, Russian city presets, Slovakia, Switzerland, USA Arizona, USA Philly, USA Sacramento-Foothills, USA Southern California, USA/Canada and Vietnam. Selecting one fills in frequency, bandwidth, SF, CR and TX power. Shows **Custom** when the values match no preset
- **Frequency** (MHz): 150-2500 MHz
- **Bandwidth**: 7.8 / 10.4 / 15.6 / 20.8 / 31.25 / 41.7 / 62.5 / 125 / 250 / 500 kHz
- **Spreading Factor**: SF5-SF12
- **Coding Rate**: 4/5, 4/6, 4/7, 4/8
- **TX Power** (dBm): -9 up to the radio's maximum (22 dBm if it doesn't report one)
- **ID hash size**: 1, 2 or 3 bytes per node ID hash in the paths of flood packets this radio sends. Only shown when the firmware supports it

**Off-Grid Repeat Mode** (only shown when the firmware reports it): lets this radio repeat packets, for places without repeater coverage. It only works on the off-grid frequencies the radio reports (433.000, 869.495 or 918.000 MHz by default), so turning it on moves the frequency to the nearest one and likely disconnects you from the wider mesh. Nodes that talk to each other need the same frequency, bandwidth and SF; only CR can differ. Turning it off reverts to the previous frequency; if you can't reach the mesh afterwards, check the preset and parameters. Save is blocked with a warning on any other frequency.

**Save** sends the settings and checks that the radio reports them back; if not, a snackbar says so and the edits stay.

### Regions

Open region management to add/fetch names and select a default flood scope. Channel chat can override it; clearing an override inherits the default. See [Regions](regions.md), including message labels and temporary reply-region choices.

### Radio Stats
Opens Radio Stats for the connected radio: signal (last SNR, last RSSI, noise floor and a chart of up to 3 minutes), recent packets with a row to Packets Heard, the repeaters seen with a row to Repeaters Heard, airtime, and airtime since the radio started. Only enabled when the connected radio reports version code 8 or newer: firmware v1.11 or newer, and v1.10, which reports the same code but has no stats (the page then says so). See the [radio-statistics guide](radio-statistics.md).

---

## Location

### Location
The location is shown on the map, used when you share your location, and sent in adverts when Advert Location is on (Privacy).

- **Latitude** / **Longitude** (decimal, 6 places). One empty field keeps the radio's value for that axis; both empty clears the location. Validation: ±90 / ±180
- **Pick on map**: full-screen map with a centre pin; **Use this location** fills both fields
- With GPS hardware (`gps` custom variable): **Enable GPS** keeps the location updated from the radio's GPS; **Update interval** (60-86399 s, default 900)

**Save** validates all fields, then sends the GPS switch (if changed), the interval and the coordinates.

---

## Contacts & Privacy

### Contact Settings
- **Auto-add contacts**: users, repeaters, room servers and sensors. Newly heard nodes of the enabled types are added to the radio's contacts; others can be added later from Discovered Contacts
- **Contact List Limits**:
  - **Overwrite oldest** (radio): when the radio's contact list is full, the oldest non-favorited contact is replaced
  - **Hop limit** (radio): dropdown with No limit (default), 1 (direct only) and 2-64. The radio only auto-adds contacts heard in fewer hops than this; contacts beyond it still appear in Discovered Contacts. Only shown when the firmware reports the setting
  - **Limit discovered contacts** (app, not the radio; saved with the rest): keeps up to 500 discovered contacts, removing the ones heard longest ago. When off, there's no limit

### Privacy
- **Advert Location**: include the node's location in adverts. When on, **Auto Zero-Hop Advert On GPS Update** (app setting) expands below it
- **Multi-ACKs**: the radio sends 2 acknowledgments (ACKs) instead of 1 when the ACK goes back over a direct path. Messages received by flood, or with no known route back, still get one. More reliable, more airtime
- **Telemetry**: an info box explains that per-contact permissions are in each chat's Contact Settings; then the Base, Location and Environment modes (Deny All / Allow by Contact / Allow All)

---

## App Settings

A dedicated sub-screen for app-level preferences (nothing here is sent to the device). All settings persist locally via SharedPreferences.

### Appearance
- **Theme**: System / Light / Dark, the brightness of the standard MeshCore theme. While a custom, preset, or holiday theme is active, no option is selected; tapping one returns to the standard theme
- **Color theme**: Opens the Themes screen: the standard MeshCore theme, built-in presets, holiday themes, and your own themes (create, edit, share codes, `.jsonl` import/export). See [Themes](themes.md)
- **Chat text size**: slider from 80% to 180% with a sample message that changes as you drag. It is the same setting as pinching with two fingers in a chat. **Reset to default size** returns to 100%
- **Automatic holiday themes** (on by default, toggled on the Themes screen as **Switch automatically**): Shows the Halloween, Thanksgiving, Christmas, or New Year's theme from 17 days before each holiday through the day itself, then restores your own theme. Picking any theme or Light/Dark keeps your choice for the rest of that holiday; turn the toggle off to stop it entirely. See [Automatic holiday themes](themes.md#automatic-holiday-themes)
- **Holiday message animations** (on by default): Plays a short animation when a holiday greeting arrives in or is sent from an open chat. See [Holiday message animations](themes.md#holiday-message-animations)
- **Language**: System default or one of 19 languages, each listed by its own name whatever language the app is in (English, French, Spanish, German, Polish, Slovenian, Portuguese, Italian, Chinese, Swedish, Dutch, Slovak, Czech, Bulgarian, Russian, Ukrainian, Hungarian, Japanese, Korean). System default uses the first of the system's preferred languages the app supports, or English when it supports none (on iOS and macOS, a device region set to Portugal picks Portuguese (Portugal) instead)

### Notifications
- **Master enable/disable**: Requests OS permission when enabling. On web it asks the browser; when the browser has blocked the site, the row says to allow notifications in the browser settings instead. A browser without the Notification API or service workers does not show this section. See [Notifications on web](notifications.md#web)
- **Message notifications**: New direct message alerts
- **Channel message notifications**: New channel message alerts
- **Advertisement notifications**: New node discovery alerts

Individual channels can be muted from the **Notifications** item in the channel chat menu, the channel list, or the channel notification. Replying from notifications, watches, and Android Auto is described in [Notifications](notifications.md).

### App Lock

Android 9 and later and iOS only. Off by default.

Newer systems can lock any app themselves and then hide its notifications too. There, the app points to the system's lock instead of offering its own:

- **iOS 18 and later**: touch and hold the app icon on the Home Screen and choose to require Face ID, Touch ID or your passcode
- **Android 17 QPR2 and later**, if the device has an app lock: the row opens the system's app lock settings

If you turned on the app's own lock before such an update, it stays on until you turn it off. Everywhere else you get:

- **Lock MeshCore Open**: asks for your fingerprint, face or device code when you open the app. The device needs a screen lock. Turning it on asks once, so you cannot lock yourself out
- **Lock After**: how long you may leave the app before it locks: immediately, 1 minute (default), 5 minutes, 15 minutes or 1 hour. After you close the app, for example by swiping it away, and after a restart it is always locked

The lock covers the app's pages and hides them in the list of recent apps. On Android 12 and older this also blocks screenshots in the app. The radio stays connected, messages keep arriving and notifications still show what they show otherwise. The lock does not encrypt stored messages or keys. If you remove the device's screen lock, the app opens without asking.

### Messaging
- **Jump to Oldest Unread**: When opening a chat, scrolls to the oldest unread message instead of the newest
- **Enable Message Tracing**: Shows path trace overlays and extra metadata on messages
- **Region next to hop count** (default off): Shows a channel message's region chip on the same line as its hop count instead of below it
- **Compression indicator** (default off): Shows an icon on direct and channel messages that were compressed with SMAZ

### Routing
What happens when a message is sent. Each slider shows its selected number in the title. Turning a switch on reveals its extra controls with the same animation.

- **Clear Path on Max Retry**: Erases the stored routing path after every send attempt fails
- **Direct attempts** (0–15, default 4): How many times to try a known route. Available whether or not auto route rotation is on
- **Flood attempts** (0–10, default 1): How many times to flood. Floods use more airtime. With rotation on, these run after the direct attempts. With it off, they apply only when the contact's path is already Flood
- **Auto Route Rotation**: Lets the app choose each direct attempt's route from the routes that have worked for that contact (see [Auto route selection](routing-paths.md#auto-route-selection)). Off keeps the contact's current path for every attempt
- **Resend channel messages until they travel far enough** (default off): If your channel message isn't heard coming back through enough repeaters, it's sent again. Uses more airtime. When on, it shows:
  - Required hops (1–8, default 2)
  - Resend up to (1–5 times, default 1)
  - **Also count different nearby repeaters** (default off): Treats the message as sent once that many *different* first-hop repeaters have repeated it, even if you can't hear it travel further. Useful where only nearby repeaters are audible. See [Channels](channels.md#channel-auto-resend)
- **Reset routing settings to defaults**: Restores every control in this section (the toggles, the attempt limits, and the stored route-weight constants) to the factory defaults

If both direct and flood attempts are 0, the message is still sent once on the current path. A saved `max_message_retries` value from an older version becomes that many attempts minus one direct, plus one flood, which keeps the old "last attempt floods" behaviour for the previous default of 5 (4 direct + 1 flood).

### Repeaters and Rooms
- **Sync repeater clock on login** (off by default): After a successful repeater login, send `clock sync`. Off is the previous default: a repeater only synced when its own switch was on. Each repeater can override this with Default, On, or Off. Default follows this switch. A saved per-repeater on or off stays an override
- **Focus the password field** (off by default): On keeps the previous login dialog: the cursor goes into an empty password field (room login still skips this on a phone). Off waits until you tap the field, so the keyboard does not cover the dialog
- **Login attempts** (1–10, default 5): How many times to try logging in to a repeater or room server. Telemetry fetches are sent once and have no retry setting
- **Auto-fetch Repeater Settings** (off by default): Requests every setting when a repeater's settings screen opens. Each setting is a separate request over LoRa, so this is slow and uses airtime; when off, use Refresh All or the per-setting refresh buttons. See [Repeater Settings](repeater-management.md#repeater-settings)
- **Reset repeater and room settings to defaults**: Restores the controls in this section. Choices saved on individual repeaters are left alone

### Battery
- **Battery Chemistry**: NMC / LiFePO4 / LiPo / LiPo HV / LiPo (discharge curve) (per device, used to calibrate percentage from voltage). The first four map voltage to percentage on a straight line; LiPo (discharge curve) follows a typical single-cell LiPo discharge table, so mid-range readings are not overstated
- **Full Charge Reference** (per device, shown while connected): Use current reading stores the voltage the radio reports as 100%. Take it right after a full charge with the charger unplugged; many boards read a full cell a few percent low. Readings are then scaled so that value counts as full, for any chemistry. Clear asks for confirmation, since a new reference needs another full charge. While charging, readings above the reference show 100%

### Map Display
- **Show Repeaters**: Toggle repeater markers on map
- **Show Chat Nodes**: Toggle chat node markers
- **Show Other Nodes**: Toggle room/sensor markers
- **Time Filter**: All time / Last 1h / Last 6h / Last 24h / Last week
- **Units**: Metric / Imperial
- **Raster Tile Source**: Sets the MAP theme and with that from where to get the map tile data:
  - OpenStreetMap (Auto/Standard/Dark) is provided by the free OpenStreetMap tile server. (Can only be used for live view or already cached.)
  - Stamen Terrain / AlidadeSmooth Dark / Outdoors / OSM Bright are [StadiaMaps.com raster tile maps](https://stadiamaps.com/products/maps/interactive-basemaps/) for which you can choose an Hosted Endpoint (Worldwide / Europe hosted) and have to provide the API key to your subscription. (You can cache these maps for offline Map usage.)
  There will be no account provided by meshcore-open. You will have to get you own subscription. Check [current Stadia Maps plans and terms](https://stadiamaps.com/pricing/) for quotas and offline-use permissions.
- **Offline Map Cache**: Navigate to tile download screen

### Translation
Not shown on web. Controls on-device message translation powered by a locally-downloaded ML model. Turn on **Enable translation** first; the translation options and model rows then appear:
- **Auto-translate incoming messages**: Automatically translates incoming messages for chat/channel display and notifications
- **Translate before sending**: Sets the default state of the composer's translate icon (on means messages are translated before sending)
- **Target language**: Language to translate into (searchable list; defaults to the app language)
- **Models**: The same model rows used for the image codec. Each preset is one row with its name, size once known, and status (not downloaded, downloading with progress, ready, or couldn't download). The model in use is marked Active; tap another ready row to switch. Download, cancel, and remove are the row's action. A manual model URL under the list downloads a custom GGUF file into the same list.

### IPFS Provider Configuration

Open **App Settings → IPFS provider configuration** to configure IPFS uploads and previews:

- **Public IPFS gateway**: Select Filebase (the default), Pinata, a custom gateway, or deactivate it. This gateway lets the app load bare IPFS content IDs in image links.
- **Upload provider**: Select Pinata, Filebase, a custom provider, or deactivate uploads. Presets fill in the provider’s upload endpoint and upload gateway; custom setups can edit both.
- **API key**: Enter the credential required by the selected provider. The value is masked in the settings dialog. Pinata and Filebase presets require provider credentials.

For a self-hosted Kubo node, choose **Custom (Kubo)** and configure its RPC upload endpoint and HTTP gateway. The preset defaults use `http://127.0.0.1:5001/api/v0/add` and `http://127.0.0.1:8080/ipfs/`; replace these with addresses reachable from the device running MeshCore Open. Do not expose Kubo’s unauthenticated RPC API to the public internet.

When an **upload gateway** is configured, uploaded content is added to the draft as an HTTP(S) gateway URL in the form `http://gateway/ipfs/CID`. If it is blank, the app uses `ipfs://CID`. The public gateway setting is separate and is used to retrieve bare IPFS content IDs in incoming links.

Save the settings before sharing. The upload action is shown in the chat composer only when an upload endpoint is configured. Provider accounts, credentials, limits, and terms are managed by the provider, not MeshCore Open. See [sharing images via IPFS](additional-features.md#share-an-image-via-ipfs) for the chat workflow.

### Image Messages

The image message controls are at the end of App Settings → Image messages, below the image link settings, and are not shown on web ([why](image-messages.md#not-in-the-web-app)). Turn on **Enable image messages** first; **Process images automatically** and the image model row then appear. That row is the same model list used for translation: name, size, status (not downloaded, downloading with progress, ready, or couldn't download), and one action (download, cancel, or remove). A finished install is marked Active. Automatic processing reconstructs every image as it arrives and uses about 2 GB of memory for a second each time; leave it off to reconstruct with a tap. See [Image Messages](image-messages.md) for firmware, native-runtime, storage, and memory requirements.

### Cyrillic-to-Latin (Cyr2Lat)
Controls character substitution profiles used to render Cyrillic text in Latin characters. A dropdown selects the active profile; Add, Edit, and Delete buttons manage the profile list (the last remaining profile cannot be deleted). Each profile stores a JSON character map. The active profile is the default; each chat can pick its own in its **Compression** strip (see [Compression](additional-features.md#compression-smaz-and-cyr2lat)).

### Debug
- **App Debug Logging**: Enable the in-app debug log

---

### Message Filter

On the Settings screen, below App Settings, **Message Filter** opens a page to hide spam and repeated channel messages: a master switch, a Hide Completely switch, the Filtered Messages list, a row to your own rules (on their own page), automatic checks, and learning. See [Message Filter](message-filter.md).

## Actions

One-tap device operations. While an action waits for the radio, its row shows a spinner and the app bar a progress bar. Sync Time doesn't wait for a reply, so it shows only the bar. Delete All Contacts fills the bar as each contact is removed. Each action ends with a short message.

| Action | Description |
|---|---|
| Sync Time | Sends the phone's time to the radio |
| Refresh Contacts | Re-requests the full contact list |
| Reboot Device | Confirmation dialog → reboots the device; a message confirms the command was sent (shown in warning color). The row is disabled, without the warning color, while the radio is offline |
| Delete All Paths | Confirmation dialog → clears the app's path history for all contacts, not the paths stored on the radio (shown in error color) |
| Delete All Telemetry History | Confirmation dialog → empties the telemetry replies saved for every node of this radio ([Remember Replies](repeater-management.md#history)); nodes that remember replies go on doing so. Works offline (shown in error color) |
| Delete All Contacts | Confirmation dialog warns that every contact is removed from the radio and its chat history and saved telemetry are deleted → removes every contact stored on the radio, and the app's messages and other local state for each (shown in error color). The row is disabled, without the error color, while the radio is offline. A message reports how many contacts were removed |

---

## Backup & Restore and Export Data

The **Backup & Restore** card links to the **Create Backup**, **Restore Backup** and **Export Data** pages.

Both backup pages open without a radio and show a banner while it is disconnected; backing up or restoring anything outside the App Settings group then fails with a message. On both pages, the button at the end of the password field shows or hides the password.

### Create Backup

A password protects the backup file. Leave the password blank to create an unprotected file. Backups may contain your radio's private key, channel keys, messages and saved repeater and room passwords (part of App Settings), so store them carefully.

Choose individual items to include, or tap **Select All** to include everything. Location settings include the saved coordinates, GPS enable state and interval, contact discovery options, and privacy/adverts settings. **Telemetry History** (in the Contacts group) holds the telemetry replies saved with Remember Replies on a node's History page. The private-key option is off by default because it changes the radio's identity when restored. Some radios do not allow identity backup or restore, and the app will let you know if this feature is unavailable.

Model settings are backed up, but model files are not. Received image files and cached map tiles are not included.

### Restore Backup

A note at the top explains that restored items replace what is in the app and on your radio, and that most items need a connected radio.

Tap **Choose File** and pick a backup; the row then shows the file name. Only items found in the selected file are listed, and **Select All** ticks all of them. An encrypted backup shows a password field; the items are listed once the password is right, and a hint asks you to check the password or choose a supported file while a typed password does not work. A file that is not a supported backup is not opened, and a message says so. While a typed password is being checked, the field shows a spinner and **Restore Selected** waits. Backups from the official MeshCore app are supported; those files do not include app preferences, groups, filters, or message history, so those items are not listed.

A radio connection is required to restore radio settings and contact or channel lists. Restoring contacts or channels replaces the selected list on the radio, then reloads it from the device. If you also restore the radio identity, reconnect afterward to reload its data. Message history and groups are restored in the app.

**Restore Selected** always asks for confirmation first, since restored items replace the current ones and this can't be undone. The private-key option is off by default. Select it only when you intend to restore that identity; with it selected, the confirmation warns that the radio's identity will change instead. After restoring, the app offers to download selected models that are missing (not on web, which has no model support). Download progress appears in that prompt, and closing it cancels an active download.

### Export Data

Two sections:

- **Messages**: **Bookmarks** saves your bookmarked messages as a Markdown file
- **Contact locations**: saves contacts with a known location as a GPX file for map apps: **Repeaters and Rooms**, **Users / Companions**, or **All contacts**

Each saves the file like the app's other exports: the share sheet on phones, a save dialog on desktop, and a download on web. A snackbar reports success, nothing to export, or an error. Closing the share sheet or save dialog shows nothing.

---

## Debug

Two log viewers accessible via list tiles:

### BLE Debug Log
Two views (togglable via segmented button):
- **Frames view**: Direction icon, description, hex preview, timestamp per frame. Long-press to copy hex.
- **Raw Log RX view**: Decoded LoRa packets with route type, payload type, path, and summary.
- Copy-all and Clear buttons in the app bar.

### App Debug Log
Structured log entries (Info / Warning / Error), with tag, message, and timestamp.
- Must be enabled first in App Settings → Debug
- Copy-all and Clear buttons

---

## About

Opened from **About the App** in Settings. App icon, name, version and description; **Source code** (GitHub), **License** (MIT) and **Open-source licenses** (third-party libraries); **Credits**: **Contributors** (the GitHub contributors page) and the Open-Meteo credit; the legal notice. The version comes from the installed app and the notice uses the current year, so neither needs updating by hand.
