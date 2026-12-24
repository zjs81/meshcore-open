# Scanner & Connection

## Connect a Radio

**Connect a radio** is the app's home screen until a radio has connected once. After that the app opens on Chats with the last radio's saved data ([offline mode](offline-mode.md)).

### How to Access

- Opens automatically when the app starts and no radio is remembered
- From the main screens: **Connect** (app bar or overflow menu) → **Choose a radio**. It opens on the tab of the last radio's connection type, else on Bluetooth, or on the first tab there is when that tab is missing
- Disconnecting no longer returns here; the main screens stay open, read-only

### What the User Sees

**App Bar**: Centered title "Connect a radio" with **Bluetooth**, **USB** and **TCP** tabs below it. Tap a tab or swipe between them. There is no USB tab on iOS or in a browser without Web Serial, no Bluetooth tab in a browser without Web Bluetooth, and no TCP tab on web; a browser with neither shows no tabs (see [Web browsers](#web-browsers)). The tabs stay put while a connection is being made, because leaving a tab cancels its connection.

**Status Chip**: Under the tabs, the same on every tab:

| State | Text | Color |
|---|---|---|
| Disconnected | "Not connected" | Grey |
| Scanning (Bluetooth) | "Scanning for devices..." | Blue |
| Connecting | "Connecting..." | Orange |
| Connected | "Connected to \<device name, USB port or TCP endpoint\>" | Green |
| Disconnecting | "Disconnecting..." | Orange |

**Need a new node? card** (bottom of the page): Shown only when the remote `_banner.meshcoreopen.org` record turns it on, and not on a screen too short for it (under 480 dp, such as a landscape phone). Tapping it opens the shop link. **Close** hides it on every tab until you leave the page; it shows again the next time you open it.

## Bluetooth Tab

**Bluetooth-Off Warning Banner** (conditional): Appears when the Bluetooth adapter is off (never on web, where the browser does not report it), showing a `bluetooth_disabled` icon, a warning message, and on Android, an "Enable Bluetooth" button.

**Device List**: When no devices are found, shows a large Bluetooth icon with a prompt: "Searching for MeshCore devices..." while scanning, or "Tap Scan to find MeshCore devices" when no scan has run or you stopped it. A scan that finishes without a radio shows "No radios found" and what to check: the radio is on and close, it is not connected to another phone or app, and Bluetooth is on and allowed. A scan that fails says so, and names the missing Bluetooth permission, or Location being off on Android 11 and older, when that is the cause. Scan stays available. When devices are found, shows a scrollable list of `DeviceTile` rows.

**Scan Button** (bottom right): Toggles BLE scanning on/off; shows a stop icon when scanning. **Disabled** (greyed out, not tappable) when Bluetooth is off. Leaving the tab stops a scan, so the other tabs can connect straight away. On web, Scan opens the browser's chooser instead (see [Bluetooth on web](#bluetooth-on-web)).

### Device Tile

Each discovered device is displayed as a list tile showing:
- **Signal strength icon** (color-coded by RSSI):
  - Green: >= -60 dBm (excellent)
  - Light green: -60 to -70 dBm (good)
  - Amber: -70 to -80 dBm (fair)
  - Orange: -80 to -90 dBm (weak)
  - Red: < -90 dBm (poor)
- **RSSI value** in dBm (e.g., "-72 dBm"). Signal strength is not shown on web, where the browser gives no reading
- **Device name**: the node name for the radio you last connected to over Bluetooth, else the Bluetooth name the radio advertises (falls back to "Unknown Device")
- **Advertised name**, below the node name, only when it differs by more than a prefix such as `MeshCore-`
- **Device ID** (BLE MAC address on Android; a system-assigned UUID on iOS/macOS; not shown on web, where the browser only gives an opaque per-site id)
- The whole row is tappable to connect; a progress ring replaces the signal while connecting

Note: The weak (-80 to -90 dBm) and poor (< -90 dBm) tiers share the same icon shape and are only differentiated by color (orange vs. red).

A radio's Bluetooth name is `MeshCore-` followed by its node name, unless a separate Bluetooth name was set on it. A new radio's node name is 8 hex characters from its public key, so it appears as, for example, `MeshCore-1A2B3C4D`. After you rename a node, the radio keeps advertising the old name until it restarts.

### How Scanning Works

- Filters for devices advertising the Nordic UART Service UUID (so community forks with non-standard names are still found). Known name prefixes used by stock firmware builds for reference: `MeshCore-`, `Whisper-`, `WisCore-`, `Seeed`, `Lilygo`, `HT-`, `LowMesh_MC_`, `NRF52`
- Uses low-latency scan mode on Android
- Scans for 10 seconds then auto-stops
- On iOS and macOS apps, waits for BLE adapter initialization before starting
- If Bluetooth is turned off during a scan, scanning stops immediately

### Connecting to a Device

Tap a device row:
1. The connector stops scanning and transitions to "connecting"
2. Connects to the device with a 15-second timeout (6 seconds on Linux)
3. Requests MTU 185 bytes for optimal throughput (not on web and Linux)
4. Discovers BLE services and locates the Nordic UART Service
5. Subscribes to TX notifications for receiving data
6. On success, automatically navigates to the Chats screen
7. On failure, shows a red error snackbar

### Web Browsers

A tab shows only for what the browser has, not for its name, as iOS has no USB tab. A tab whose feature the browser has but cannot use right now says so instead of offering Scan:

| Browser has | Connect a radio shows |
|---|---|
| Web Bluetooth and Web Serial (Chrome, Edge) | Bluetooth and USB tabs |
| Web Serial only (Firefox on a computer; Chrome and Brave on Linux until Web Bluetooth is turned on in the browser's flags) | The USB tab only |
| Both, with Web Bluetooth switched off or no Bluetooth adapter (Brave on Windows, macOS and Android while its Web Bluetooth flag is off) | Bluetooth and USB tabs. The Bluetooth tab says "Bluetooth isn't available in this browser or on this device. Connect over USB instead.", with no Scan button |
| Web Bluetooth only | The Bluetooth tab only |
| Neither (Safari, the iOS browsers, Firefox on Android, in-app browsers, pages over plain HTTP other than localhost) | No tabs. The page says "This browser can't connect to a radio" and what to use instead. Review mode still works |

Firefox on a computer has Web Serial since version 151. The first time a page asks for a port, Firefox asks to install a site permission add-on.

### Bluetooth on Web

Web Bluetooth works in Chrome on Windows, macOS, ChromeOS and Android and in Edge on Windows and macOS. On Linux and in Brave it needs a browser flag. Firefox and Safari do not offer it.

- **Scan** opens the browser's chooser, which lists radios advertising the Nordic UART Service. The radio you pick connects at once, with no 10-second scan. Closing the chooser does nothing. If the connection fails, the app does not try again by itself; the radio stays in the list and can be tapped to try again. If the browser has forgotten the radio by then, it leaves the list and the snackbar says to tap Scan and pick it again.
- If the radio does not answer within 15 seconds, the snackbar says so and lists what to check: the radio is on, in range and not connected to another device. A radio that was paired with this device before may need to be removed from the system's Bluetooth settings and paired again.
- Scan shows once the browser has said that Bluetooth works. If the browser has Web Bluetooth but cannot use it (a flag switches it off, or there is no adapter), the tab says "Bluetooth isn't available in this browser or on this device. Connect over USB instead." instead, or that the browser can't connect to a radio when it has no Web Serial either (see [Web browsers](#web-browsers)). Chooser errors show the usual connection failed snackbar.
- Pairing (the PIN prompt) is shown by the system or the browser. If you cancel it, or it is still open after 60 seconds, the snackbar says that pairing didn't finish, and the app does not try again by itself.
- After a page reload the radio has to be picked again in the chooser, so **Reconnect to *name*** is not offered on web.
- When the link is lost, the app reconnects on its own while the page stays open and the browser still knows the radio. Chrome on macOS forgets a radio about 3 minutes after it was picked, once the link is down. The app then stops reconnecting and shows **Connect**: tap **Scan** and pick the radio again (see [Web Bluetooth](ble-protocol.md#web-bluetooth)).

---

## USB Tab

### What the User Sees

- A list of detected USB serial ports, in the same rows as Bluetooth devices:
  - Friendly display name
  - Raw port name (only shown when it differs from the display name)
  - A progress ring on the port being connected
- On web: a **Choose serial port** button always opens the browser's port picker, even when ports are already allowed; ports you already allowed are listed below it, and tapping one connects to that port

### Key Interactions

- On desktop (Windows, Linux, macOS): ports are polled every 2 seconds for hot-plug detection (polling pauses while connecting/connected); with nothing plugged in, the list says a radio shows up by itself
- On web: the list of allowed ports is read again every 2 seconds, as on desktop, so there is no **Refresh**. A radio the browser no longer lists is picked again with **Choose serial port**
- On Android: tap **Refresh** to look for ports again
- Tap a port row to connect
- On successful connection, navigates to the Chats screen
- On connection failure, the port list automatically refreshes
- Platform-specific error messages for common USB failures (permission denied, device missing, device detached, device busy, driver missing, port invalid, timeout, and more)
- On web, closing the browser's port picker shows nothing. A port the browser cannot open (for example one another tab is using) shows "Failed to open the selected USB device"; a request the browser blocks, such as in a page embedded without serial access, shows "USB permission was denied". If the browser blocks serial ports for the site, the picker does not open and nothing is shown
- On web, in Chromium browsers, the link survives the serial errors a port recovers from (buffer overrun, framing, parity, break); any other read error, and unplugging the radio, still ends it

---

## TCP Tab

### What the User Sees

- **Endpoint** text field
- **Port** text field
- **Connect** button
- **Saved connections**, once you have connected to a radio over TCP, last used first

### Key Interactions

- Last-used endpoint and port are pre-populated from saved settings
- On short screens, the tabs and the status chip hide while the keyboard is open
- Tap Connect to validate inputs and connect
  - Endpoint must not be empty
  - Port must be a number between 1 and 65535
  - Validation errors are shown under the fields
- The Connect button shows a spinner and "Connecting..." label while in progress
- On success, navigates to the Chats screen and saves the endpoint and port to settings
- Once the radio has answered, the endpoint is also added to **Saved connections**. Tap a row to connect to it. Its ⋮ menu has **Edit** (an optional name, endpoint and port) and **Remove**, which can be undone from the message that follows. The list is the same for all radios and is part of the App Settings in a [backup](settings.md#create-backup)
- On connection, the status chip shows the active TCP endpoint (e.g., "Connected to 192.168.1.1:5000")
- Error messages for timeout, unsupported platform, and connection failures

### Automatic Reconnect

- If an established TCP link drops without you disconnecting (for example Wi-Fi power saving while the app is in the background), the app reconnects to the same host and port automatically, using the same exponential backoff as BLE. The background service keeps running while it retries.
- Only a link that completed its handshake is reconnected; a first connection to a wrong address is not retried. A manual disconnect, or connecting over BLE or USB, cancels it.
- The socket uses TCP keepalive (probes after 30 seconds of silence, every 10 seconds, 3 tries), so a dead link is noticed in about a minute instead of the system default of hours.
- USB is not reconnected automatically: losing a USB link usually means the cable was unplugged.
