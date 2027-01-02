# Repeater Management

## Overview

Repeater Management provides tools for administering MeshCore repeater and room server nodes. It includes device info, device status monitoring, CLI access, telemetry reading, neighbor discovery, and remote configuration.

## How to Access

From the Contacts screen:
1. Long-press a **Repeater** or **Room** contact
2. Select "Manage Repeater" or "Room Management"
3. Enter the admin password in the login dialog
4. Navigate to the Repeater Hub Screen

### Login Dialog

- Password field with show/hide toggle. It accepts up to 20 characters so longer passwords from a password manager can be pasted, but MeshCore firmware only uses the first 15 characters of a login password (and stores only 15 when a password is set), so the first 15 must match
- "Save password" checkbox (persists for future logins). If a saved password exists, it is pre-filled and the checkbox is pre-checked, and the login starts by itself when the dialog opens with a radio connected. It shows "Logging in with your saved password…"; **Cancel** goes back to the form with the password filled in, so you can use another one, and so does a failed login. It is sent only once each time the dialog opens, without retries
- Saved passwords are stored as plain text in the app's preferences on the device (the browser's local storage on web). They are included in App Settings backups and can be included in the device's own backups
- Routing mode selector and "Manage Paths" link are available directly in the dialog under **Advanced** (configure routing before login)
- After you tap **Login**, auto-retries up to 5 times on timeout, showing progress ("Attempt 2 of 5"). A wrong password (explicit failure response) stops immediately — only timeouts trigger retries
- A failed login says which: the password was not accepted, nothing answered, or the login could not be sent. Repeater firmware sends no reply to a wrong password, so "No answer" mentions the password too. It also shows the routing mode and **Manage Paths** right under the message
- CLI commands to a repeater are matched to their reply by a short prefix. A reply that arrives late for an earlier attempt still completes the command, and no further attempts are sent
- If clock sync on login is on for this repeater, a `clock sync` command is sent automatically on successful login. The repeater's choice is Default, On, or Off. Default follows **Sync repeater clock on login** in App Settings → Repeaters and Rooms, which is off unless you turn it on

---

## Repeater Hub Screen

The central management screen showing:

- **Header card**: Repeater name, short public key, path label, GPS coordinates (if known)
- **Battery chemistry selector**: NMC / LiFePO4 / LiPo (saved per repeater)
- **Management tool cards** (full-width cards with chevron arrows, not a grid). Title dynamically shows "Repeater Management" or "Room Management" (admin) or "Repeater Guest" / "Room Guest" (guest) based on contact type and login result:

| Card | Destination | Visibility |
|---|---|---|
| Device Info | Repeater Device Info Screen | All users on repeaters; admins on rooms |
| Status | Repeater Status Screen | All users |
| Telemetry | Telemetry Screen | All users |
| Neighbors | Neighbors Screen | All users |
| CLI | Repeater CLI Screen | Admin only |
| Settings | Repeater Settings Screen | Admin only |

The battery chemistry selector and CLI/Settings cards are hidden from guest users. Rooms share their firmware and operator info only with admins, so the Device Info card is hidden from room guests.

---

## Repeater Device Info

### What the User Sees

- **Header card**: name, node type, role chip (Admin or Guest) and path chip. Under it, the public key row opens Share Contact (QR code for the repeater, Copy Key, Share), and the location row (when the repeater's location is known) opens the Location page: the map, ready to pan and zoom, with the name, the coordinates, Copy and Open in maps under it
- **Device**: Firmware and Operator Info, each with a copy button. Operator Info is left out when the repeater has none
- **Admin Details** (admins only): Model, Build Date, Last Reset (with the shutdown reason on nRF52 boards) and Power (USB, solar, external power and charging, Yes or No as the board reports them; USB or solar is left out when the board can't detect it, a board that can't detect external power or charging reports No, and the battery is on Status). Each value says "Tap to load" until tapped

### Key Interactions

- Repeaters on firmware v1.12 or newer (firmware level 2 in the login reply) are asked for their firmware and operator info once per login (`REQ_TYPE_GET_OWNER_INFO`, any login). Once the page has shown them, opening it again in the same login sends nothing. Refresh in the app bar asks again. Older repeaters are never asked: guests see that they need v1.12 or newer, and admins get Firmware and Operator Info as taps, as on rooms
- Admin values are fetched only when tapped, one CLI command per tap: `board`, `ver`, `get pwrmgt.bootreason` and `power` (v1.18+). A loaded value shows a refresh icon; tapping it asks again for that value alone. Firmware that doesn't know a command shows "Not on this firmware"; boards that can't tell the reset reason show "Not available on this board"
- Rooms have no owner info request, so for room admins Firmware and Operator Info are taps too (`ver`, `get owner.info`); one `ver` reply fills Firmware and Build Date
- Admin values can't be tapped while the firmware and operator info request is out, so the radio's send confirmations for the two can't be mixed up. When a room or older repeater has no operator info, the cell shows "Not set"
- Values are kept until the next login. No reply: an error card with Retry while nothing is shown yet, otherwise a snackbar (a failed refresh or admin value keeps what is already shown; a value not loaded yet goes back to "Tap to load")

---

## Repeater Status

### What the User Sees

Three information cards:

**System Information**:
- Battery percentage and voltage (e.g. "85% / 3.95V"), using the battery chemistry set in the hub screen
- Clock at login time
- Uptime (days/hours/minutes/seconds)
- Queue length
- Debug flags (error event count)

**Radio Statistics**:
- Last RSSI and SNR
- Noise floor
- TX airtime and RX airtime

**Packet Statistics**:
- Packets sent and received, each broken down by flood vs. direct
- Duplicates, broken down by flood vs. direct
- Channel utilization (% of uptime used by TX + RX)

### Key Interactions
- Auto-queries the repeater on open; shows a loading spinner until data arrives
- On timeout: red snackbar error. On success: data appears in-place (no extra snackbar)
- Pull-to-refresh or refresh button in the app bar to re-query
- Routing mode popup and path management dialog in app bar (these controls appear on **all** management sub-screens, not just Status)
- Accepts both binary `RESP_CODE_STATUS_RESPONSE` frames and legacy JSON text responses

---

## Repeater CLI

A terminal-style interface for sending commands directly to the repeater.

### What the User Sees

- **Quick-command bar** (horizontal scroll): Shortcut buttons for 9 common commands (advert, get name, get radio, get tx, discover.neighbors, neighbors, ver, clock, clock sync)
- **Command history list**: Sent commands in primary color, responses in secondary color
- **Input bar**: Up/down history arrows, monospace text field with `> ` prefix, send button

### Key Interactions

- Type a command and press send (or Enter on desktop)
- Up/down arrows navigate through command history
- Quick-command buttons populate and send common commands
- Overflow menu (three-dot icon): "Debug next command" option shows raw frame debug info for the next typed command (shows error snackbar if input field is empty)
- Overflow menu: **Copy transcript** copies the command history as plain text, each command (prefixed by `> `) followed by its reply. **Share transcript** shares the same text with the repeater name in the subject. On Linux, and on web without the Web Share API, Share opens an email draft instead. Both are disabled while the history is empty
- Help icon: Opens a scrollable reference of all known CLI commands. Tapping any command populates the input field immediately
- Clear icon: Wipes the command/response history
- Commands and responses are kept only while the screen is open. They are not part of the saved messages or a backup
- Failed/timed-out commands are automatically retried once

### Available CLI Commands

The in-app help reference (help icon) documents all known commands. Categories:

**General**: `advert`, `advert.zerohop`, `reboot`, `clock`, `clock sync`, `password`, `ver`, `clear stats`, `erase`, `poweroff`, `shutdown`, `clkreboot`, `start ota`, `time`, `board`, `discover.neighbors`, `powersaving`, `stats-packets`, `stats-radio`, `stats-core`

**Get**: `get name`, `get role`, `get public.key`, `get prv.key`, `get repeat`, `get tx`, `get freq`, `get radio`, `get radio.rxgain`, `get af`, `get dutycycle`, `get int.thresh`, `get agc.reset.interval`, `get multi.acks`, `get allow.read.only`, `get advert.interval`, `get flood.advert.interval`, `get guest.password`, `get lat`, `get lon`, `get rxdelay`, `get txdelay`, `get direct.txdelay`, `get flood.max`, `get owner.info`, `get path.hash.mode`, `get loop.detect`, `get acl`, `get bridge.*`, `get adc.multiplier`, `get bootloader.ver`

**Set**: `set name`, `set af`, `set tx`, `set repeat`, `set allow.read.only`, `set flood.max`, `set int.thresh`, `set agc.reset.interval`, `set multi.acks`, `set advert.interval`, `set flood.advert.interval`, `set guest.password`, `set lat`, `set lon`, `set freq`, `set radio`, `set rxdelay`, `set txdelay`, `set direct.txdelay`, `set radio.rxgain`, `set dutycycle`, `set loop.detect`, `set path.hash.mode`, `set owner.info`, `set prv.key`, `set bridge.*`, `set adc.multiplier`, `tempradio`, `setperm`

**Bridge**: `get bridge.type`

**Logging**: `log start`, `log stop`, `log erase`

**Neighbors**: `neighbors`, `neighbor.remove`

**Power Management**: `get pwrmgt.support`, `get pwrmgt.source`, `get pwrmgt.bootreason`, `get pwrmgt.bootmv`

**Sensors**: `sensor get {key}`, `sensor set {key} {value}`, `sensor list [start]`

**GPS Management**: `gps`, `gps {on|off}`, `gps sync`, `gps setloc`, `gps advert`, `gps advert {none|share|prefs}`

**Region Management**: `region`, `region load`, `region get`, `region put`, `region remove`, `region allowf`, `region denyf`, `region home`, `region save`, `region default`, `region list allowed`, `region list denied`

---

## Telemetry

Opened from Settings, Device Info (Battery tile and Telemetry row) and the Radio Stats app bar for your own radio, from the Repeater hub, and from the [contact actions](contacts.md#contact-actions) of every saved contact (long-press or right-click in Contacts and Chats, the chat's **⋮** menu, the map's node **Details**).

### What the User Sees

- **Header card**, the same on Telemetry and History: a row with the node's name, its type and the time of the last reply, then one **Autorefresh** row with the saved settings ("Every 20s, 10 requests") and an arrow. A tap on the row opens, under it, Interval and Requests, each with - and + buttons, and **Start**; another tap closes them. They are closed each time Telemetry opens, and History shows them as Telemetry left them. A tap on a number opens a field for any value (10-300 s, 1-10 requests; saved per node). Interval steps are 10, 15, 20, 30, 45, 60, 90, 120, 180, 240 and 300 s. While it runs, the row's icon turns, in the accent colour (it only changes colour when animations are turned off), and the row shows "Request 3 of 10 · Next in 14s" (or "Waiting…"); opened, Interval and Requests stay in view but greyed, since they can't change during a run, with a bar for the requests that have ended, and **Stop** in place of Start. When an autorefresh request gets no reply, a line under the row says so ("No reply to the last request"), with the section open or closed, until the next reply or the next run. At large text the arrow moves under the text.
- **History** row.
- **One section per channel**, one row per value: the label, then the value in mono at the end of the row (under the label when the two don't fit one line). A channel-1 voltage is the battery (percent and volts). A channel-1 temperature is "MCU Temperature" only when it is the channel's one temperature and only the battery and GPS sit beside it; boards whose own channel-1 sensors add another value there (T1000-E, Wio-E5, MeshTracker X1) keep the plain "Temperature". The label is a guess: a board sensor that reports a temperature alone on channel 1 can't be told from the MCU's, and shows as "MCU Temperature" too. A type that repeats in one channel keeps every value: "Temperature", "Temperature 2".
- **Label profiles**: the label button in the app bar opens the label sheet (Automatic, None or an imported profile for this contact; import from a file or pasted JSON, copy or save the active one). A profile renames values, changes their text and units, hides some and groups them into its own cards; a chip "Labels: <name>" above the History row shows the active one and opens the sheet. A profile's note opens from the info button beside its value. A profile that hides a GPS value hides its map too, and History's Location section leaves that value out. When a type repeats in one channel, a profile labels its first value; the second keeps "Temperature 2". History uses the profile's names and leaves out the values it hides; its charts keep the app's own numbers. Example profiles: `docs/telemetry_profiles/`.
- **Power**: where a channel also carries voltage and current, power is shown as V×I ("412 mW" under 1 W), with the sensor's whole-watt value only when it can't be that reading rounded down; History charts it the same way. Voltage shows 0.01 V and current 0.001 A.
- **Location**: a GPS row shows latitude, longitude and altitude. Each one with a valid position opens the Location page (Copy, Open in maps) and has, under it in the same card, a 200 dp map with the other nodes, the filter button at the top left and zoom and centre at the top right, as on the other maps.
- Under the History row, where the values go: before the first reply, a spinner; no reply, "No reply" with the reason (timed out, or not sent) and Retry. With [saved replies](#history), the newest one shows straight away, until a reply arrives.
- Offline: the disconnected banner, no request on open (the newest saved reply shows, if any, else "No telemetry data available."), and refresh and Start are disabled. History opens as usual. The ways in from the contact actions, Settings, Device Info and Radio Stats are disabled or hidden; the card in a Repeater hub that is already open still works.

### History

- **Remember Replies** (off by default, per node and per radio): keeps the last 100 replies from the node on this device, GPS positions included. Its subtitle says so while it is off ("Last 100 replies, with GPS"), and how many are saved and since when while it is on ("32 saved, since Dec 18"). Turning it on also saves the replies already received on this visit; turning it off asks first and deletes the saved replies. Under it, while it is on, **Clear Saved Replies** is a link row in the normal colours with only its bin icon in red; it asks first, with a red Clear button, and keeps remembering.
- With saved replies from earlier visits, chips choose how far back to go: **This Visit**, **3 Days**, **7 Days** or **All**. It starts on All while this visit has fewer than 2 replies. Replies more than 10 minutes apart are different visits: a dashed line marks the change and no line joins them. "Temperature" and "Temperature 2" are named by their place in the channel, so a reply whose channel carries a different number of readings of that type than the newest one (a sensor that didn't answer) is left out of those charts, and their Min, Avg and Max, rather than joining two sensors. The x axis counts replies, not time.
- One section per heading of the Telemetry page (a channel, or a group of a label profile), so the same value on two channels can be told apart. Each heading has a **Table** / **Charts** button for that section.
- **Charts**: one per value that is a single number that rises and falls, in the unit shown on the page: temperature, humidity, pressure, altitude, voltage, current, power, energy, light, distance, frequency, percentage, concentration and analog values. Each chart card has the value's name and its newest value at the top, and Min, Avg and Max under the chart.
- **Table**: every reply, newest first, with one column per reading of the section, under day headings when the replies span more than today. The time column and the column names stay in view while the values scroll, with a scrollbar under the rows when the columns are wider than the screen; past about 320 dp the rows scroll inside the table, and at either end the page takes over. Values with no chart are here only: on/off values (switch, presence, digital input and output), direction (it wraps at 360°), values with several numbers (accelerometer, gyrometer, colour, GPS), time, and generic, which the app can't interpret. A section with nothing to chart, and every section while there are fewer than 2 replies, is a table.
- **Location**: one GPS source, the newest GPS value with a valid position that the label profile doesn't hide. Its newest fix is on the map, with a dot at each earlier position that differs from it. With at least one, a **Join the Dots** switch under the map, with the number of positions, draws a line through the earlier positions in order; it is off at first, and the choice is kept for the whole app. A node that stayed in one place shows only its marker.
- With fewer than 2 replies, a note explains that charts start with the second reply.

### Key Interactions
- Asks on open; pull to refresh and the refresh button ask again while connected and Autorefresh isn't running. The button is also disabled while a request is out
- The top bar moves for every request, autorefresh included
- Autorefresh starts the next request only after the reply or the timeout, and stops when Telemetry closes; History opens on top of it, so a run goes on while moving between the two
- Opening History sends nothing; refresh and Autorefresh work there as on Telemetry
- Temperature, altitude and distance follow the metric/imperial setting, charts included
- Battery readings are stored for the repeater's battery snapshot; a GPS fix updates the node on the map

### Saved replies and storage
- Saved replies are filed per radio (the first 10 hex characters of the connected radio's key, or offline of the radio whose data is shown) and per node; after a switch to another radio, that radio's saved replies show. Each is kept as its time and the raw Cayenne LPP bytes, which the app reads each time it loads them. About 250 bytes per reply at most.
- Native apps keep them in the history database with the message and route histories. **Web** keeps them in browser storage (preferences), which shares about 5 MB with everything else; the automatic trim there removes only old messages, never saved telemetry ([local history storage](performance-profiling.md#local-history-storage)).
- Backups include them as **Telemetry History** (Contacts group), restored into the selected radio's scope. Review mode clears them with the rest of the simulated radio's data.
- Removing a contact deletes its saved replies with its chat history (and keeps them when the chat history is kept). **Delete All Telemetry History** in Settings empties the saved replies of every node of the radio whose data is shown; nodes that remember replies go on doing so.

---

## Neighbors

### What the User Sees

A card titled "Repeater's Neighbors - N" listing each neighbor as:
- Repeater name (or hex key prefix if unknown)
- Time since last heard
- SNR quality icon with color coding and label

### Key Interactions
- Loads all neighbors on open, a page at a time. Each page is tried up to three times, and a late reply still counts
- Search by name or hex key prefix; closest matches come first
- The Map tab draws a line to each neighbor with a location, in the colour of its SNR. Tap a neighbor to highlight its line and see its distance, SNR and when it was last heard
- Matches public key prefixes against known contacts to show names
- Pull-to-refresh

---

## Repeater Settings

### What the User Sees

Most settings are declared once in `repeaterSettingSpecs` (`lib/models/repeater_setting_spec.dart`): the CLI key, section, input type (toggle, slider, number, choice or text), range, step and labels. The screen builds each control, its refresh button (`get <key>`) and its save command (`set <key> <value>`) from that list, so a new setting only needs a new entry. The radio parameters, passwords and identity keys are hand-built.

**1. Basic Settings**
- Name (`set name`)
- Admin password field (write-only; always sent when non-empty)
- Guest password field (write-only; always sent when non-empty)

**2. Radio Settings**
- Frequency (MHz), bandwidth, spreading factor (SF5–SF12) and coding rate (4/5–4/8), sent together as `set radio freq,bw,sf,cr`. The firmware only accepts `set freq` over serial, so when the radio hasn't been fetched all four must be filled in before saving
- TX power (−9 to 30 dBm; `set tx`)
- Boosted RX gain toggle (`set radio.rxgain`)

**3. Location Settings**
- Latitude and longitude (`set lat`, `set lon`)

**4. Features**
- Packet forwarding toggle (`set repeat`)
- Guest access toggle (`set allow.read.only`)
- Multi-ACKs toggle (`set multi.acks`)
- Clock sync after login (Default / On / Off; local app setting only, not sent to repeater). Default follows App Settings → Repeaters and Rooms

**5. Network Health**
- Loop detection dropdown (off / minimal / moderate / strict; `set loop.detect`)
- Duty cycle slider (1–100%; `set dutycycle`)
- Receive delay (0–20; `set rxdelay`)

**6. Advertisement Settings**
- Local advert interval slider (60–240 minutes) with enable/disable toggle
- Flood advert interval slider (3–168 hours) with enable/disable toggle
- Flood max hops slider (0–64; `set flood.max`)
- Advert flood max hops slider (0–64, default 8; `set flood.max.advert`)
- Unscoped flood max hops slider (0–64, default 64; `set flood.max.unscoped`). The firmware reports 255 while it is unset and follows `flood.max`; the screen shows that as "Same as flood max"

**7. Operator Info**
- Multi-line text field for operator contact info (`set owner.info`); newlines sent as `|`

**8. Actions** (one-tap, no save needed)
- Send Advertisement (`advert`)
- Send Zero-Hop Advertisement (`advert.zerohop`)
- Clock Sync (`clock sync`)

**9. Advanced** (collapsed by default)
- Path hash mode dropdown (0–2; `set path.hash.mode`)
- TX delay and direct TX delay (0–2; `set txdelay`, `set direct.txdelay`)
- Interference threshold (0–255; `set int.thresh`)
- Channel activity detection toggle (`set cad`)
- AGC reset interval slider (0–1020 s in multiples of 4; `set agc.reset.interval`)
- Battery voltage calibration (0–10, 0 = board default; `set adc.multiplier`). Not every board supports it; the screen notes this
- Extra spreading factors (up to 3, comma separated; `set extra.sf`). Only LR2021 builds have this setting; the screen notes this. Its `get` reply has no `> ` prefix

**10. Change Identity Keys** (collapsed by default)
- Private key field (`set prv.key`, reboot to apply), with a generator that can search for a chosen public-key prefix

**Danger Zone** (red-styled card)
- Reboot repeater (sends `reboot` with confirmation dialog)
- Erase filesystem (serial-only; shown disabled with an explanation — no command is sent over the air)

### Key Interactions
- **Settings are not fetched on open by default.** Each `get` is a separate LoRa round trip, so fetching everything is slow and uses airtime. Turn on **Auto-fetch repeater settings** in App Settings → Repeaters and Rooms to fetch everything when the screen opens; otherwise use **Refresh all** or the per-setting refresh buttons. Name and location are pre-filled from cached contact data
- Every control can be edited before its value has been fetched. Unfetched values show as "—" (or off) until fetched or edited, and only edited settings are sent on save
- Save button in app bar appears when any change is detected; failed commands keep those settings dirty for retry, and a saved value counts as the repeater's current value
- Settings are sent sequentially with 200ms delays between commands; firmware responses are checked and partial failures are reported in a snackbar
- Some changes (e.g. radio parameters) require a reboot; the firmware response triggers an orange "reboot needed" snackbar
- Advertisement interval sliders reset to their minimum when re-enabled (local: 60 min, flood: 3 hours)

## Region configuration and companion statistics

Repeater Settings → **Regions** lists the regions on the repeater. Child regions are indented below their parent and show "Child of" with its name. The nesting comes from the `region` command, whose reply the firmware cuts at about 160 characters; on a repeater with many regions, those past the cut are listed without their parent.

**Add region** takes a name and an optional **Parent region**, picked from the regions already on the repeater:

- With no parent (the default), the app sends `region put <name>` and the region goes at the top level.
- With a parent, it sends `region put <name> <parent>`, for example `region put us-tx us`.

Flooding is allowed for a new region. Adding a name that already exists moves that region to the chosen parent and allows flooding for it. A region that has child regions can't be removed until they are removed; the app says so if you try.

Repeater region commands configure the relay’s forwarding policy. The app’s [region list and channel selector](regions.md) choose scopes for outgoing channel floods; adding a name locally does not configure a repeater. [Companion radio statistics](radio-statistics.md) describe your paired radio rather than the remote repeater shown here.
