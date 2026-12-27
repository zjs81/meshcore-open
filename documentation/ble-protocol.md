# BLE Protocol & Data Layer

This is a technical reference for the communication protocol and data architecture.

## Transport Layer

The app supports three transports, all sharing the same command/response protocol:

| Transport | Method | Implementation |
|---|---|---|
| Bluetooth LE | Nordic UART Service (NUS) GATT | `flutter_blue_plus` |
| USB Serial | Packet-framed serial | `MeshCoreUsbManager` |
| TCP | Packet-framed socket | `MeshCoreTcpConnector` |

### BLE (Nordic UART Service)

- **Service UUID**: `6e400001-b5a3-f393-e0a9-e50e24dcca9e`
- **RX Characteristic** (write to device): `6e400002-b5a3-f393-e0a9-e50e24dcca9e`
- **TX Characteristic** (notify from device): `6e400003-b5a3-f393-e0a9-e50e24dcca9e`

Raw `Uint8List` payloads are written directly to the RX characteristic. Writes use "write without response" if supported, falling back to "write with response".

### USB and TCP Framing

Both use a lightweight packet framing codec:

```
TX (host → device):  [0x3C][len_lo][len_hi][payload...]
RX (device → host):  [0x3E][len_lo][len_hi][payload...]
```

- Frame start: `0x3C` (`<`) for outgoing, `0x3E` (`>`) for incoming
- Length: 2-byte little-endian, payload only
- Max payload: 172 bytes TX (outgoing), 176 bytes RX (incoming, accounting for 4-byte region transport codes)
- TCP: `tcpNoDelay: true` (Nagle disabled), writes serialized to prevent interleaving

## Connection State Machine

```
enum MeshCoreConnectionState {
  disconnected,
  scanning,
  connecting,
  connected,
  disconnecting,
}
```

## BLE Connection Lifecycle

1. **Scan** for devices advertising the NUS service UUID; names are not discovery filters
2. **Connect** with 15-second timeout (6 seconds on Linux)
3. **Request MTU** 185 bytes (skipped on web and Linux)
4. **Discover services** and locate NUS
5. **Enable TX notifications** (up to 3 attempts on native, one on web)
6. **Subscribe** to TX characteristic for incoming frames
7. **Initial sync**: device info query, time sync, channel sync

## Auto-Reconnect (BLE Only)

On unexpected disconnection, auto-reconnect with exponential backoff:
- Delays: 1s, 2s, 4s, 8s, 16s, 30s, 30s...
- Resets on successful connection
- Disabled for manual disconnects
- Not available for USB or TCP

## Web Bluetooth

The web build uses the same lifecycle through `flutter_blue_plus_web`, with these differences:

- **Scan** is the browser's chooser (`requestDevice`), filtered by the NUS service UUID. It returns the one radio the user picked, which connects at once. The device id is an opaque per-site id, and after a page reload the radio has to be picked again.
- **No MTU request.** The operating system negotiates the MTU.
- **Pairing** is done by the operating system or the browser when the radio asks for it. Notifications are enabled once. If that fails, or the browser has not finished within 60 seconds (time to type a PIN), the connect fails, the scanner shows a pairing message, and no automatic retry follows, even during a reconnect: a retry would reopen a pairing prompt the user just closed.
- **Connect timeout.** On some systems the browser never times out `gatt.connect()`, so the app gives up after 15 seconds. The app then disconnects through the browser directly, which cancels the pending connect (Chrome 140 and later on macOS, Linux and ChromeOS, Chrome 152 and later on Windows and Android). Older browsers keep that connect pending; until it ends, Scan waits, and a Bluetooth tab opened meanwhile shows no Scan.
- **Retries.** Auto-reconnect runs only for a link that was up and got lost. A connect the user started that fails or times out ends idle, with no further attempt, also when it was started while a reconnect was pending; after no answer within 15 seconds the scanner says what to check. The user tries again by tapping the radio or with Scan.
- **Link loss.** Since flutter_blue_plus 2.3.17 ([#1352](https://github.com/chipweinberger/flutter_blue_plus/issues/1352)), the web plugin reports a dropped link as a disconnect. A write that fails with "GATT Server is disconnected" before that report arrives also ends the link at once. Either one starts the usual auto-reconnect, which works while the page stays open and the browser still knows the radio.
- **A radio the browser forgot.** Once the link is down, Chrome on macOS drops a radio it has not heard advertise for 3 minutes. The browser listens for advertising only while its chooser is open, so that is about 3 minutes after the radio was picked. `gatt.connect()` then fails at once with "Bluetooth Device is no longer in range" until the chooser finds the radio again. The app stops the auto-reconnect at that error and removes the radio from the list. If the error follows a tap on the radio, the scanner says to tap Scan and pick it again. If Chrome drops the radio while a reconnect attempt is in progress, the page's Web Bluetooth stops answering and the app keeps trying until the page is reloaded. A Bluetooth tab opened meanwhile shows no Scan.

## Protocol Constants

| Constant | Value | Description |
|---|---|---|
| Max frame size (TX) | 172 bytes | Outgoing BLE/USB/TCP payload limit (`maxFrameSize`) |
| Max frame size (RX) | 176 bytes | Incoming payload limit (`maxRxFrameSize`, +4 bytes for region transport codes) |
| Public key size | 32 bytes | Ed25519 public key |
| Max path size | 64 bytes | Maximum path data |
| Max name size | 32 bytes | Maximum node name |
| Max text payload | 160 bytes | Firmware `MAX_TEXT_LEN` |
| App protocol version | 4 | Sent in device query |
| Contact frame size | 148 bytes | Fixed-size contact record |

## Command Codes (App → Device)

| Code | Name | Description |
|------|------|-------------|
| 1 | CMD_APP_START | Announce app connection |
| 2 | CMD_SEND_TXT_MSG | Send direct text message |
| 3 | CMD_SEND_CHANNEL_TXT_MSG | Send channel text message |
| 4 | CMD_GET_CONTACTS | Request contact list |
| 5 | CMD_GET_DEVICE_TIME | Query device clock |
| 6 | CMD_SET_DEVICE_TIME | Set device clock |
| 7 | CMD_SEND_SELF_ADVERT | Broadcast own advertisement |
| 8 | CMD_SET_ADVERT_NAME | Set node name |
| 9 | CMD_ADD_UPDATE_CONTACT | Add or update a contact |
| 10 | CMD_SYNC_NEXT_MESSAGE | Request next queued message |
| 11 | CMD_SET_RADIO_PARAMS | Set radio parameters |
| 12 | CMD_SET_RADIO_TX_POWER | Set TX power |
| 13 | CMD_RESET_PATH | Reset contact path |
| 14 | CMD_SET_ADVERT_LATLON | Set advertised location: `[14][lat int32 LE][lon int32 LE]` (× 1e-6 degrees; `cmdSetAdvertLatLon` in the app) |
| 15 | CMD_REMOVE_CONTACT | Remove a contact |
| 16 | CMD_SHARE_CONTACT | Share contact to mesh |
| 17 | CMD_EXPORT_CONTACT | Export contact as bytes |
| 18 | CMD_IMPORT_CONTACT | Import contact from bytes |
| 19 | CMD_REBOOT | Reboot device |
| 20 | CMD_GET_BATT_AND_STORAGE | Query battery and storage |
| 22 | CMD_DEVICE_QUERY | Query device info |
| 23 | CMD_EXPORT_PRIVATE_KEY | Export node private key: `[23]` (replies with `RESP_CODE_PRIVATE_KEY`, or `RESP_CODE_DISABLED` if disabled by firmware) |
| 24 | CMD_IMPORT_PRIVATE_KEY | Import node private key: `[24][private_key 64]` (replies with `RESP_CODE_OK`, `RESP_CODE_ERR`, or `RESP_CODE_DISABLED`) |
| 26 | CMD_SEND_LOGIN | Login to repeater/room |
| 27 | CMD_SEND_STATUS_REQ | Request repeater status |
| 30 | CMD_GET_CONTACT_BY_KEY | Get contact by public key |
| 31 | CMD_GET_CHANNEL | Get channel definition |
| 32 | CMD_SET_CHANNEL | Set channel name and PSK |
| 36 | CMD_SEND_TRACE_PATH | Request path trace |
| 38 | CMD_SET_OTHER_PARAMS | Set misc parameters |
| 39 | CMD_SEND_TELEMETRY_REQ | Request sensor telemetry |
| 40 | CMD_GET_CUSTOM_VAR | Get custom variables |
| 41 | CMD_SET_CUSTOM_VAR | Set a custom variable |
| 50 | CMD_SEND_BINARY_REQ | Send binary request: `[50][pubkey 32][req type][...]`. Types the app sends: 0x03 telemetry, 0x05 access list, 0x06 neighbours, 0x07 owner info (repeater firmware level 2+, v1.12+; reply text "version\nname\nowner info") |
| 54 | CMD_SET_FLOOD_SCOPE_KEY | Set flood routing scope (v8+; `cmdSetFloodScope` in the app). `[54,0,key16]` sets, `[54,0]` clears the override (radio default scope then applies), `[54,1]` sends unscoped (firmware code 12+) |
| 55 | CMD_SEND_CONTROL_DATA | Send control data (e.g. zero-hop discovery, v8+) |
| 56 | CMD_GET_STATS | Request companion radio stats |
| 57 | CMD_SEND_ANON_REQ | Send anonymous request |
| 58 | CMD_SET_AUTO_ADD_CONFIG | Set auto-add configuration |
| 59 | CMD_GET_AUTO_ADD_CONFIG | Get auto-add configuration |
| 60 | CMD_GET_ALLOWED_REPEAT_FREQ | Query allowed client-repeat frequency ranges: `[60]` (firmware code 9+; replies with `RESP_CODE_ALLOWED_REPEAT_FREQ`) |
| 61 | CMD_SET_PATH_HASH_MODE | Set path hash width (bytes per hop) |
| 62 | CMD_SEND_CHANNEL_DATA | Send GRP_DATA image chunks (firmware code 11+) |
| 63 | CMD_SET_DEFAULT_FLOOD_SCOPE | Store the radio's default flood scope: `[63][name 31, NUL padded][key 16]`, or `[63]` to clear (firmware code 11+) |
| 64 | CMD_GET_DEFAULT_FLOOD_SCOPE | Read the radio's default flood scope (firmware code 11+) |
| 66 | CMD_RUN_CLI_COMMAND | Run a local CLI command: `[66][UTF-8 command bytes]` (firmware code 14+) |

## Response / Push Codes (Device → App)

| Code | Name | Description |
|------|------|-------------|
| 0 | RESP_CODE_OK | Generic success |
| 1 | RESP_CODE_ERR | Generic error |
| 2 | RESP_CODE_CONTACTS_START | Contact list begins |
| 3 | RESP_CODE_CONTACT | Single contact data |
| 4 | RESP_CODE_END_OF_CONTACTS | Contact list complete |
| 5 | RESP_CODE_SELF_INFO | Device self-info response |
| 6 | RESP_CODE_SENT | Message transmitted; carries `[1]=is_flood, [2–5]=ack_hash, [6–9]=estimated_timeout_ms` |
| 7 | RESP_CODE_CONTACT_MSG_RECV | Incoming direct message (v2) |
| 8 | RESP_CODE_CHANNEL_MSG_RECV | Incoming channel message (v2) |
| 9 | RESP_CODE_CURR_TIME | Current device time |
| 10 | RESP_CODE_NO_MORE_MESSAGES | No more queued messages |
| 11 | RESP_CODE_EXPORT_CONTACT | Exported contact data |
| 12 | RESP_CODE_BATT_AND_STORAGE | Battery mV (uint16 LE) + storage used/total (uint32 LE each) |
| 13 | RESP_CODE_DEVICE_INFO | Firmware info |
| 14 | RESP_CODE_PRIVATE_KEY | Exported node private key: `[14][private_key 64]` (65 bytes) |
| 15 | RESP_CODE_DISABLED | Feature disabled by firmware (e.g. private-key export/import) |
| 16 | RESP_CODE_CONTACT_MSG_RECV_V3 | Incoming direct message (v3) |
| 17 | RESP_CODE_CHANNEL_MSG_RECV_V3 | Incoming channel message (v3) |
| 18 | RESP_CODE_CHANNEL_INFO | Channel definition |
| 21 | RESP_CODE_CUSTOM_VARS | Custom variables |
| 24 | RESP_CODE_STATS | Companion radio stats |
| 25 | RESP_CODE_AUTO_ADD_CONFIG | Auto-add flags |
| 26 | RESP_CODE_ALLOWED_REPEAT_FREQ | Allowed client-repeat frequency ranges: `[26][low_khz uint32 LE][high_khz uint32 LE]...` |
| 27 | RESP_CODE_CHANNEL_DATA_RECV | Received GRP_DATA image chunk |
| 28 | RESP_CODE_DEFAULT_FLOOD_SCOPE | `[28][name 31][key 16]`, or `[28]` alone when no default is set |
| 29 | RESP_CODE_CLI_REPLY | Local CLI output as UTF-8 bytes after the response code (optionally NUL-terminated) |
| 0x80 | PUSH_CODE_ADVERT | Known contact re-seen |
| 0x81 | PUSH_CODE_PATH_UPDATED | Better path found; carries the 32-byte public key of the updated contact |
| 0x82 | PUSH_CODE_SEND_CONFIRMED | Delivery ACK from remote; carries ACK hash (4 bytes) + trip time (4 bytes) |
| 0x83 | PUSH_CODE_MSG_WAITING | Offline messages queued |
| 0x85 | PUSH_CODE_LOGIN_SUCCESS | Repeater/room login succeeded: `[0x85][admin][prefix 6][clock 4][ACL permissions][firmware level]` (ACL permissions from companion v1.7.3, firmware level from v1.9.0; older companions send a shorter frame) |
| 0x86 | PUSH_CODE_LOGIN_FAIL | Repeater/room login failed |
| 0x87 | PUSH_CODE_STATUS_RESPONSE | Repeater status response |
| 0x88 | PUSH_CODE_LOG_RX_DATA | Radio RX data with SNR (int8, units 1/4 dB), RSSI, and raw radio packet |
| 0x89 | PUSH_CODE_TRACE_DATA | Path trace result |
| 0x8A | PUSH_CODE_NEW_ADVERT | New node discovered |
| 0x8B | PUSH_CODE_TELEMETRY_RESPONSE | Sensor telemetry data |
| 0x8C | PUSH_CODE_BINARY_RESPONSE | Binary data response |
| 0x8E | PUSH_CODE_CONTROL_DATA | Control data push (e.g. zero-hop discovery response) |
| 0x8F | PUSH_CODE_CONTACT_DELETED | Firmware deleted a contact from radio storage: `[0x8F][pub_key 32]` |
| 0x90 | PUSH_CODE_CONTACTS_FULL | Radio contact storage is full; new contact not stored: `[0x90]` |

## Data Models

### Contact
32-byte public key (primary identity), name, type (chat/repeater/room/sensor), flags, path data, GPS coordinates, last-seen timestamp. Parsed from 148-byte firmware frames with this layout:

```
[0]     = resp_code
[1–32]  = public key (32 bytes)
[33]    = type (1=chat, 2=repeater, 3=room, 4=sensor)
[34]    = flags (bit 0 = favorite)
[35]    = path_length
[36–99] = path (64 bytes)
[100–131] = name (32 bytes, null-padded)
[132–135] = timestamp (uint32 LE)
[136–139] = latitude (int32 LE, × 1e-6 degrees)
[140–143] = longitude (int32 LE, × 1e-6 degrees)
[144–147] = last_modified (uint32 LE)
```

### Message (Direct)
Sender key, text, timestamp, outgoing flag, status (pending/sent/delivered/failed), message ID (UUID), retry count, ACK hash, trip time, path data, reactions.

### Channel Message
Sender name, text, timestamp, status (pending/sent/failed), repeater hops, path variants, channel index, reactions, reply threading fields, and nullable `region`. Outgoing messages snapshot the send region; incoming region names are resolved from raw transport-flood metadata when possible. See [regions](regions.md).

### Channel
Index (0 through the firmware-reported channel limit minus one), name, 16-byte PSK, unread count. PSK derivation methods for hashtag (SHA-256) and community (HMAC-SHA256) channels.

### Community
UUID, name, 32-byte secret, hashtag channel list. Shared via QR code.

## Persistence

On native platforms, direct message, channel message, and route histories use indexed SQLite rows (`history_v1.db`; see [local history storage](performance-profiling.md#local-history-storage)); web builds keep them in `SharedPreferences`. Contact metadata and preferences use `SharedPreferences` (JSON-serialized). Model bundles, received image bitstreams/reconstructions, and map caches use files. Region metadata is persisted with channel messages; older records without it load with a null region.

Per-channel data is keyed by a channel ID, not the radio slot: `<channelId>` is the first 8 bytes of SHA-256(`"meshcore-channel:"` + PSK) as 16 hex characters, so a reused slot starts clean and a re-added channel gets its history back. Each channel sync saves the slot-to-ID map (`channel_slot_ids_<pubKey10>`) and reloads any slot whose channel changed since the last connection; queued channel messages are not fetched until that map is confirmed. Older slot-keyed data is moved once per radio (`channel_storage_v2_<pubKey10>`) using the cached channel list; slots with no cached PSK keep their old keys unread.

| Data | Storage Key Pattern | Scope |
|---|---|---|
| Contacts | `contacts<pubKey10>` | Per device identity |
| Messages | `messages_<pubKey10><contactKey>` | Per device + contact |
| Channel Messages | `channel_messages_<pubKey10>_<channelId>` | Per device + channel |
| Channels | `channels<pubKey10>` | Per device identity |
| Channel Order | `channel_order_<pubKey10>` (list of channel IDs) | Per device identity |
| Channel Slot Map | `channel_slot_ids_<pubKey10>` | Per device identity |
| Channel Settings | `channel_{smaz,cyr2lat,url_images}_<pubKey10>_<channelId>`, `channel_cyr2lat_<pubKey10>_profile_<channelId>` | Per device + channel |
| Contact Groups | `contact_groups<pubKey10>` | Per device identity |
| Communities | `communities_v1<pubKey10>` | Per device identity |
| Unread Counts | `contact_unread_count<pubKey10>` | Per device identity |
| Discovered Contacts | `discovered_contacts<pubKey10>` | Per device identity (legacy global `discovered_contacts` is migrated on first load) |
| App Settings | `app_settings` | Global |
| Path History | `path_history_<contactKey>` | Per contact |
| Region Names | `regions` | Global |
| Channel Region | `channel_region_<pubKey10>_<channelId>` | Per device + channel |
| Default Region | `default_region_<pubKey10>` | Per device identity |

## Auto-Add Configuration Bitmask

Used by `CMD_SET_AUTO_ADD_CONFIG` (58) and `RESP_CODE_AUTO_ADD_CONFIG` (25):

| Bit | Flag | Description |
|-----|------|-------------|
| 0 | 0x01 | Overwrite oldest contact when list is full |
| 1 | 0x02 | Auto-add chat users |
| 2 | 0x04 | Auto-add repeaters |
| 3 | 0x08 | Auto-add room servers |
| 4 | 0x10 | Auto-add sensors |

## Radio Packet Payload Types

Seen inside `PUSH_CODE_LOG_RX_DATA` raw packets:

| Code | Type |
|------|------|
| 0x00 | REQ (request) |
| 0x01 | RESPONSE |
| 0x02 | TXTMSG (text message) |
| 0x03 | ACK |
| 0x04 | ADVERT |
| 0x05 | GRPTXT (group/channel text) |
| 0x06 | GRPDATA (group data) |
| 0x07 | ANONREQ (anonymous request) |
| 0x08 | PATH |
| 0x09 | TRACE |
| 0x0A | MULTIPART |
| 0x0B | CONTROL |
| 0x0F | RAW_CUSTOM |

## State Management

Uses Flutter `Provider` with `ChangeNotifier`. The central state holder is `MeshCoreConnector`, which owns all in-memory collections and fires debounced (50ms) `notifyListeners()` to update the UI. In-memory conversations are windowed to 200 messages per contact; older messages remain on disk and are loaded on demand.

### Data Flow

1. Raw frames arrive over BLE/USB/TCP
2. First byte is parsed as response/push code
3. Appropriate model factory (`fromFrame()`) parses the data
4. In-memory collections are updated
5. Storage stores are persisted (async)
6. `notifyListeners()` triggers UI rebuilds
7. Screens read current state via getters

## CLI and application payloads

Remote repeater CLI commands use the text-message command with `txtTypeCliData`, addressed to the repeater's public-key prefix:

```text
[CMD_SEND_TXT_MSG=2][txt_type=1][attempt][timestamp uint32 LE][public-key prefix x6][UTF-8 command][0]
```

See `buildSendCliCommandFrame()` (takes the repeater public key) in [meshcore_protocol.dart](../lib/connector/meshcore_protocol.dart). The companion's local CLI command (`CMD_RUN_CLI_COMMAND`, 66) is not used by the app. Companion reboot uses `buildRebootFrame()`; remote repeater reboot is a CLI command.

Reactions use `r:<four-hex message hash>:<two-hex emoji index>`. Channel, direct and room replies use `@[senderName] text`; location pins use `m:<lat>,<lon>|<label>|...`. These are application conventions and require compatible clients for special rendering.

## Regions and image data

Transport-routed raw packets include four transport-code bytes before packed path metadata. For transport floods, the app matches the first two code bytes against locally known region candidates using HMAC-SHA256 over `[payloadType][payload]`. Region scope keys are the first 16 bytes of SHA256 of `#<region>`. The radio's default flood scope is also a candidate, matched on the key the radio reports (it may have been set by another client). The name itself is not carried as plain text. Unknown or ambiguous matches remain null; see [regions](regions.md).

Image chunks use `CMD_SEND_CHANNEL_DATA` (62), `RESP_CODE_CHANNEL_DATA_RECV` (27), and application data type `0xAE1C`. The framing, capacities, metadata byte, and XOR recovery algorithm are defined in [image_chunk_transport.dart](../lib/services/image_chunk_transport.dart), which is the source of truth. See [image messages](image-messages.md) for user requirements and limitations.

Chess games use the same command and response with data type `0x0100`, which is registered to MeshCore Open in the firmware's `docs/number_allocations.md`. The high nibble of the first payload byte names the app feature (`1` = chess v1), so other games can share the data type. The packet layouts are in [chess_packets.dart](../lib/games/chess/chess_packets.dart) and [games](games.md#how-moves-are-sent).
