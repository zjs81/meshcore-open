# Companion Radio Statistics

These statistics describe the radio connected to the app. They are separate from a remote repeater’s status and do not measure every link in a mesh path.

## Open the screen

Use Settings → Radio stats, or a radio-stats shortcut where shown. The companion must report firmware version code **8+**. On unsupported firmware the Settings tile is disabled and its subtitle shows the firmware requirement; an unsupported or disconnected radio shows an explanatory state instead of statistics.

In the Chats, Contacts, Channels and Map app bars the shortcut is the round dot that blinks with radio traffic. It is left out when the title has less than 220 dp. A note at the top of the statistics page says what the blinking dot means.

The signal icon beside it shows how well the radio hears nearby repeaters. Tap it for the list. Before any repeater has been heard directly, a tap explains what the icon means.

## Read the measurements

| Measurement | Meaning |
|---|---|
| Noise floor (dBm) | Radio’s reported background noise level |
| Last RSSI (dBm) | Strength of the last received signal |
| Last SNR (dB) | Signal-to-noise ratio of the last reception |
| TX / RX airtime | Reported accumulated transmit/receive airtime |
| Recent noise chart | Up to 120 received samples while viewing the screen |

The screen requests one-second polling while open. Closing it restores the 30-second interval, or stops stats polling entirely if nothing else is holding it. The chart is a recent view, not a persistent measurement log. Use last-reception metrics together with route and delivery observations rather than interpreting one sample as a complete coverage survey.

The thermometer action opens telemetry for your own companion radio. For remote measurements, see [repeater management](repeater-management.md#repeater-status) and [path tracing](map-and-location.md#path-trace-map).

## Repeaters Heard

Every repeater your radio heard in the last 30 minutes (its adverts, the flood packets it passed on, and its answers to a nearby node scan), under a Repeaters label with their count ("Repeaters (5)"): most packets first, or the last heard first, from the Sort button at the right of the label (under it at large text). Each card shows the name, its ID and when it was last heard, the average SNR of its packets, and its share: its packets out of all the packets the listed repeaters passed on, as a percentage (whole from 10%, one decimal under it, "<0.1%" under 0.1%, and "99.7%" rather than "100%" when other repeaters passed a few on) and as "20 of 50". Tap one to log in (Repeater Login, or Room Server Login for a room server); one that is only in Discovered Contacts is added to the radio first, and if that fails the page says so and opens no login. When the card names several contacts ("Hilltop or Ridge"), a sheet lists them (with the start of each key and when each was last seen) to pick the one to log in to. A repeater known only by its ID can't be opened, and nothing opens while the radio is offline. The menu at the top holds **Scan for nearby nodes**, which opens Nearby nodes, the same scan as on Discovered Contacts (one discovery request to the nodes in direct range; disabled while offline and on firmware without the scan, before v1.10), and **Packets Heard**. Under the list (or the empty message), **Identify Repeaters** has a **Send Request** button that sends the same request without opening the scan, then says the answers can take a few seconds. Each repeater that answers is listed (see below), and answers help name repeaters that share an ID. The button then waits 30 seconds before it can send again, also when the page is closed and opened again. Offline the button is disabled (the banner says why); on firmware without the scan it is disabled and the section says which firmware it needs (v1.10 or newer), once the radio has said its firmware version.

Where the list comes from (only a scan you start sends anything over LoRa):

- In a flood packet the last path hash is the repeater that sent that copy to your radio, and the packet's SNR shows how well your radio heard it. Direct packets don't name it (each repeater removes itself from the path), so only flood packets count, besides the repeaters' own adverts and scan answers (next point).
- A repeater's or room server's own advert heard with no path counts by its full key, and so does its answer to a nearby node scan (Scan for nearby nodes, Send Request or Discovered Contacts), once per scan, as both come straight from it. A relayed advert counts once, for the repeater it came through.
- One repeater shows up as `A3` in packets with 1-byte hashes and `A37F` with 2-byte ones; a shorter ID joins the one wider ID that starts with it, and a full key from an advert or a scan answer joins both. An ID that matches several wider ones stays on its own line, as two repeaters can share a short hash. A repeater heard only by its advert or scan answer shows as much of its key as the widest ID in the list (your radio's path hash size when there is none).
- When several contacts match an ID and your radio heard just one of them directly (its own advert with no path, or an answer to a nearby node scan: Scan for nearby nodes, Send Request or Discovered Contacts) in the last 2 hours, that one is named (not for an ID kept on its own line because several wider ones start with it). Otherwise the card names them, favourites first, then by name ("Hilltop or Ridge", or "Hilltop or 2 more" for three or more), the same way on every page.
- Names come from repeater and room contacts on the radio and in Discovered Contacts. The list stays while offline and is cleared when another radio connects.

The app bar signal icon of the main tabs shows the same repeaters, named the same way. It shows the best one, by the average SNR of its packets (the latest packet only breaks a tie), with that average, how many repeaters were heard, its ID and when it was last heard; as packets arrive it redraws at most every 5 seconds, and at once when a new repeater is heard. Its dialog lists them all in that order: tap one for its node sheet (the same pick-one sheet first when it names several contacts), or, for a repeater known only by its ID, a sheet with that ID, its last SNR and when it was last heard. The top 3 also rate saved paths in the routing sheet, by the repeater each path starts with.

## Packets Heard

Packets the radio heard on this connection (offline: all that is kept), newest first, from the last 500 the app keeps for the BLE debug log. The menu at the top holds **Scan for nearby nodes** (as on Repeaters Heard, disabled while offline and on firmware without the scan) and **Repeaters Heard**. Each packet is marked with the connection it came in on, so a clock change doesn't hide any; a new connection, or another radio, starts its own set, and copies are counted per connection.

At the top, tiles show how many packets were heard in how many minutes, and the average per minute. Both use the time from the first to the last packet of each connection, at least a minute, so the time between connections doesn't count; from an hour up it reads "in 2h 28m". **Duplicates** counts the same packet heard again through other repeaters (as MeshCore calls them), with their share of every packet heard ("17% of 23"). **Avg Hops** is the average over flood packets, with the most any came through ("max 7"); direct packets carry only the hops still to go, so they don't count. Under the tiles, a bar shows the packet types heard, with a legend: GRP channel message, DAT channel data, ADV advert, DM direct message, ACK, MULTI multipart, PTH path, REQ request, RSP response, ANON anonymous request, TRC trace, CTL control, RAW, T12 for a type this app doesn't know, BAD for a packet it can't read.

Tap a type to show only its packets, or the Duplicates tile to show only packets heard more than once. Tap it again, or Clear Filter by the list's header ("Packets (6 of 16)" while a filter is on), to show them all. When a filter leaves nothing to show, the list says no packets match it, and the filter stays on until you clear it. With no packets, the page says what will appear there.

New packets show at the top as they arrive. While a card is open, the page stays as it is: new packets, later copies, the tiles and the type bar wait, and a chip with an up arrow floats at the top of the list, wherever it is scrolled, counting the packets heard meanwhile that the list would show with its filter ("3 new"). Tap it to show them: the list scrolls to the top, then they appear there, the card stays open, and from then on new packets show as they arrive until you open a card again. Closing the card shows them too, and so does a filter that hides every open card, a cleared log or a new connection.

Each packet is a card: the time (with the date when it isn't today), the type and the SNR on the first line (a long type name wraps); then what it carries; then the route, the region and the RSSI, with the copy mark ("1/3") at the end of that line for a packet heard more than once. Hops are shown by ID only, never by contact name. A flood packet shows its hop count ("0 hops" when heard straight from the sender) and the IDs of the repeaters it came through, all of them up to 3, else the first and last; the last one (the repeater that passed it to you) is highlighted. A direct packet shows "Direct", how many repeaters it still has to pass ("2 hops to go", "0 hops to go" on its last hop) and their IDs, the next one first (each repeater removes itself); a trace counts the hops left on its route. An advert or control packet sent direct with no path (a zero-hop send, as for a scan answer) shows "0 hops". A region flood shows the region's name when it is one the app knows, else "Unknown region": the transport code is worked out from the region's key and the packet, so it names no region by itself (the Bytes view still shows the codes). Codes 0, 0 mean the sender asked repeaters not to pass it on ("Not passed on").

| Packet | Second line |
|---|---|
| Channel message on your channel | The channel, then the sender and the whole message (decrypted with your channel key); only the message when it has no "name:" in front |
| Channel data on your channel | The channel, then which part of a picture and the sender's ID ("part 3 of 8"), or the data type and size |
| Channel message or data on another channel | The channel's 1-byte hash and the size of the encrypted part |
| Advert | The node's type and key ID, then its own name in brackets (it is signed): "Repeater 7C11A0F3 (Ridge 868)" |
| Direct message, request, response, path | Sender and destination IDs ("You" for yours) and the encrypted size |
| Anonymous request | The sender's key ID and the destination ID, then a lock and the encrypted size |
| ACK, multipart | "Confirms your message" when it does, the ACK code; for multipart, how many parts follow |
| Trace | The route's IDs with the SNR each repeater heard it with so far, and how far it got |
| Control | A node scan: the node types it asks for and its tag; an answer: the node's type and key ID, its name in brackets when a contact or discovered node has that key (the answer carries a full key or an 8-byte prefix, so it matches one node), and for your scan the SNR it heard you at |
| Raw, unknown type, unreadable | The first bytes and the size; a packet too short or broken to read, or one firmware drops (a payload version above 1, a reserved path mode or a path over 64 bytes), is kept as Unreadable |

Marks come before the content. **Yours** is on your own packets heard back after a repeater passed them on: a channel message sent under your name, your advert, a message, request, response or path sent from your 1-byte hash, a picture part with your key's prefix, or a trace this app sent. **Your Scan** is on answers to a nearby node scan this app sent, and **New** on an advert from a node not in your contacts. Offline these marks use the last connected radio. **Bad Signature** is on an advert whose signature doesn't match its key (the app ignores those). It is checked over what today's firmware signs: the key, the time and the first 32 bytes after the signature; an advert too short for a signature is left unchecked, as firmware drops it. After the marks, a channel message sent SMAZ compressed shows the compress icon (as in the chats; screen readers say "SMAZ compressed"). A 1-byte hash shows as You (and makes a packet Yours) only when no other node the app knows starts with the same byte; otherwise it shows the ID. An anonymous request carries the sender's whole key, so it is matched exactly.

Copies of a packet (same packet hash) stay together: the first copy heard is the full card with a copy mark ("1/3"), and each later copy is a small one-line card on top of it ("#2 · +1s via 7C", read by screen readers as "Duplicate 2"), with its signal on the right, newest on top, linked to it by a line. Packets heard in the meantime stay above the group. When the first copy is no longer kept, the oldest one left leads the group with its real number ("2/3").

Tap a card to open it in place. A later copy first shows what it carries. Then come the time, the full path (every ID in order, ending with You for a flood packet, with a copy button), the route and region, and the signal (SNR and RSSI). A later copy shows when and through which repeater the first copy was heard, while that copy is kept. A channel message shows the time on the sender's clock and, when it was sent SMAZ compressed, Compression. The node's name shows where it is certain: an advert's own, or for a scan answer or an anonymous request, the contact or discovered node with that key. An advert shows its full key, location and signing time; a scan answer or an anonymous request shows its key, and a trace the SNR at each hop. Last comes the packet hash, computed as firmware does, so it matches the radio's. A copy button names what it copies ("Copy Path").

**Bytes** shows the size and, when the radio's LoRa settings are known, the estimated airtime. It opens every byte, coloured by field, then a table of the fields, each with what it means (such as "48 bytes · decrypted · SMAZ compressed" for a compressed message) and a copy button, then Copy All. Open Chat opens the channel of a decrypted message, Open Contact the contact of an advert, and View Path draws a flood path on the map by ID; it sends nothing over the radio.

The radio pushes only packets it received cleanly and up to 173 bytes, only while the app is connected, and not the packets it sends.
