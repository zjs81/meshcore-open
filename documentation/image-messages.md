# Image Messages

MeshCore Open can send a highly compressed image as channel GRP_DATA packets. Unlike a GIF reference or URL preview, the compressed image bytes travel over the mesh. A compatible recipient reconstructs them locally using the image model.

Image messages are not available in the web app ([why](#not-in-the-web-app)).

## Requirements and setup

- Companion firmware version code **11 or later** (identified in the connector as v1.15.0) for the current channel-data layout.
- A native runtime with a working ONNX backend. A native build made without ONNX Runtime has none (see below).
- The image model bundle installed through App Settings → Image messages, and Enable image messages turned on.
- Enough storage for the roughly 1 GB bundle and enough available memory for reconstruction, which can peak above 2 GB. Actual latency and memory usage depend on hardware.

Downloads use the configured Hugging Face model bundle, support resume, and verify file checksums. App Settings shows that bundle as one model row — name, size, and status — the same row used for translation models. Download the model while internet is available. Once installed, encoding and reconstruction run locally; photos are not uploaded for inference. Compatible recipients need the same supported codec/model format.

### Builds without ONNX Runtime

`scripts/onnx.sh off` builds the app with a pure-Dart stub in place of `flutter_onnxruntime`, so no platform downloads or bundles ORT ([how to build](../README.md#building-without-onnx-runtime)). In that build image messages are unavailable: the image action and Settings explain that the build has no ONNX Runtime, the model cannot be downloaded, and received images cannot be reconstructed. `scripts/onnx.sh on` restores the default build. The app detects the stub because its `OnnxRuntime()` constructor throws (`imageCodecRuntimeAvailable` in [image_codec_backend.dart](../lib/services/image_codec_backend.dart)).

### Not in the web app

The web app hides the image message switch and model in App Settings and the image action in channel chats, and it ignores image packets it receives, as the apps do with the switch off. The image model is a download of about 1 GB, and reconstructing an image needs about 2.2 to 2.4 GiB of memory, more than browsers handle well. This may be checked again later.

## Send an image

1. Open channel chat, tap **+** beside the composer, and choose **Send low-res image over radio**.
2. Pick a photo from your gallery.
3. Wait for the preview. The sheet shows **What recipients see**: the photo encoded and then decoded on your device, which is the picture recipients reconstruct. Switch to **Original** to compare.
4. If the reconstruction got something wrong, tap **Try another version**. Each version encodes the whole photo with a tiny, invisible change of framing, and the model reconstructs each one a little differently. Tap the version you want to send; the packet count and time on air follow your choice. Up to six versions can be made, one at a time.
5. Review transmitted bytes, packet count, and estimated send duration. Estimates use the current radio settings and are unavailable if those settings are unknown.
6. Choose whether to include a recovery packet, then send. The chat shows per-packet progress, and your own copy of the image shows the version you chose.

After sending, your image shows how many times repeaters were heard passing it on, like a channel message (Packet info lists each packet). If repeaters passed on some packets but not others, the missing ones are sent once more automatically.

On a device that cannot decode, the sheet shows the original photo with a note instead, and versions are not offered. Each new version costs one encode and one decode, so it can take a few seconds on older phones.

The current build ships one quality/model setting: **ft32**, with a 512×512 codec reconstruction and metadata used to restore a supported aspect ratio. Reserved rate/resolution codes are not additional selectable quality options.

The result is a lossy, AI-reconstructed image and can differ materially from the original. It is labeled accordingly. Send confirmation describes companion acceptance of packets, not end-to-end proof that every recipient reconstructed the image.

## Receive, reconstruct, and save

Chunks are reassembled into an image entry in channel chat. A partially received stream is retained for up to 60 seconds before expiry. An optional XOR parity packet can recover **one missing data chunk**, provided the parity and other required chunks arrive; it does not guarantee delivery.

With Process images automatically enabled, complete images are queued for local reconstruction. Automatic decoding runs only while the app is in the foreground, one image at a time, with at most 3 images queued; when more arrive, the newest 3 are kept and the rest wait for a tap. Otherwise, tap an image entry to process it. Download/enable the model if prompted. A failed reconstruction can be retried; missing chunks and inference errors are different failures.

Tap a reconstructed image to inspect it. Long-press or right-click its chat bubble (or click **More options** beside it with a mouse) for Copy (copies sender, timestamp, byte/packet summary, and the AI-reconstruction caption when decoded), Packet info, Delete, and Save (available once decoded). Copying raw image pixels to the clipboard is not supported—use Save image to export or share the PNG with its provenance caption—and AEIC images cannot be re-sent by pasting text into the composer because they travel as binary `GRP_DATA` chunks. Deletion is local. Encoded streams and reconstructed images are persisted in application storage, capped at 200 images, 64 MB, and 30 days, plus a limit of 400 image entries (including ones waiting to be decoded and your own sent images once their data has expired). When the cap is reached, the oldest reconstructed images are evicted first and show "Image no longer stored"; they can be decoded again while their small encoded stream remains. Past 30 days the stream is removed too.

## Other image features

[GIFs and URL image previews](additional-features.md#url-image-previews) transmit references and fetch image content over the internet. They do not use this mesh image transport.

## Implementation reference

[image_chunk_transport.dart](../lib/services/image_chunk_transport.dart) defines the wire layout, capacities, metadata, and recovery algorithm. The current transport uses command 62, response 27, and data type `0xAE1C`. See the [protocol reference](ble-protocol.md#regions-and-image-data) and [fixture regeneration guide](../tools/aeic/README.md).

## MCOimg (v3 raster and v4 vector/text)

MCOimg is a second, independent image format for icons, pixel art, diagrams,
annotations and simple illustrations. It is **not** an AI reconstruction: MCOimg
v3 is a lossless indexed raster and MCOimg v4 is an editable vector/mixed
document. It needs no model download, no ONNX runtime and no network, so it is
available in the web app too. AEIC (above) remains the choice for photographs;
the app never silently switches between AEIC and MCOimg.

### Wire format

- **Binary channels:** one `GRP_DATA` packet (`0x06`) through companion command
  `62` / response `27`, app data type `0x0120`, MCOimg content subtype `0x01`,
  format version nibble `0x03` (v3) or `0x04` (v4). The app payload is
  `senderNameLen(uleb128) | senderName(utf8) | subtypeVersion(1) | body`.
- **Text fallback and direct messages:** a standalone whole-message token,
  `im3:` + Base91(`0x13 | v3Body`) or `im4:` + Base91(`v4Body`). Text images
  travel as ordinary channel or direct messages with the usual delivery, ACK and
  routing behaviour.

A message is only treated as an image when the **entire** message is a valid
token. Captions, links, extra words, surrounding whitespace or invalid Base91
leave the message as ordinary text. The encoded text is opaque: it is never
re-compressed (SMAZ), transliterated (Cyr2Lat), translated or linkified, and the
same rule applies to every retry of one logical send.

### Single-packet budgeting

MCOimg sends **exactly one application packet per image**: no fragmentation, no
parity packet and no separate marker message. (A single application packet is
not a single physical transmission — existing DM retries and repeater
forwarding still apply, and no image-specific retries are added.)

- The binary channel budget is **163 bytes** of channel app payload, minus the
  ULEB128 sender-name length, the UTF-8 sender-name bytes and the one subtype
  byte. The spec and newer firmware (`MAX_GROUP_DATA_LENGTH`) allow 165, but
  v1.15 companion radios (172-byte frames) refuse to send, and silently drop
  on receive, channel data over 163 bytes, so the app stays at 163 for every
  radio. Until the radio
  name is known the budget assumes a 31-byte name (as channel text does) and
  binary Send stays disabled; an empty name is never sent.
- Text budgets come from the shared protocol helpers for channel text and direct
  messages. Base91 length depends on the encoded bits, so fit is always judged on
  the final string length, never an expansion ratio.
- The airtime is a **local one-packet estimate** for this radio's settings
  (unknown when they are not known). It counts the whole packet: header and
  path length (2 bytes), region transport codes on a scoped flood (4), path
  bytes on a direct DM route, the channel hash (1) or DM destination and source
  hashes (2), the MAC (2) and the encrypted plaintext padded to 16-byte blocks.
  The plaintext is `dataType(2) | length(1) | app payload` for binary images,
  `timestamp(4) | flags(1) | "name: " | token` for channel text and
  `timestamp(4) | flags(1) | token` for DMs.
- Oversize images cannot be sent: the preview shows the bytes over the budget
  and "Does not fit" instead of a packet count.

### Creating and sending

1. In a chat, tap **+** and choose **Draw image (MCOimg)**.
2. Draw on the canvas (see [Editor](#editor)) or **Import a picture**. The
   import refuses files over 40 MB and checks the size a picture declares
   before decoding it: large JPEGs are decoded at a reduced scale, other
   formats over about 16 million pixels are refused. Only the first frame of
   an animation is used, and JPEG orientation is applied. The import screen
   offers:
   - **Crop**: drag the rectangle or its corners; the shape is locked to the
     picture's (Original), Square, or Free.
   - **Size and colors**: the longest side (8–256), every reference palette
     by name, **Pixel art** scaling (nearest pixel, exact colors) or
     **Photo** scaling (area average), and optional dithering. A picture with
     64 colors or fewer starts as pixel art, in the smallest palette that
     holds every one of its colors exactly, when there is one; other pictures
     start as photos at 64 pixels.
   - **Transparency**, for pictures with see-through pixels: MCOimg pixels are
     either fully transparent or solid, so partly see-through pixels become
     transparent below the chosen opacity, or everything is blended onto a
     background color. Opaque pixels never use the transparent color.
   - **Preview**: the cropped original beside the decoded result, with its
     size, palette, version, transport, bytes and estimated one-packet
     airtime. The preview updates in the background a moment after each
     change.

   The import keeps the chosen palette and size when they fit. When they
   don't, it tries the same colors in a smaller palette, then fewer colors or
   a smaller size, picks the closest-looking result that fits, and says which
   it used. **Try harder** searches with stronger compression until you cancel
   it. If nothing fits, the preview shows how many bytes over it is; **Use in
   editor** still takes the picture into the editor to simplify, and in
   channels **Send as a photo instead** switches to the photo sender.
3. Choose **Preview & send**. The preview encodes in the background and picks
   the smallest valid equivalent encoding for the transport: binary channel
   data when the radio supports it (firmware code 11+), otherwise `im3:`/`im4:`
   text — and in direct messages always text. Pure raster drawings get v3 and
   v4, preferring v3 on a tie. Drawings with lines, shapes or text are sent as
   v4 so they stay editable; **Flatten to v3** turns them into pixels and is
   only used when picked.
4. The preview lists the format, transport, bytes used, packet count and
   estimated airtime. The quick (Normal) encoding can be sent as soon as it
   shows. On phones and desktop a stronger (High) encoding keeps running in the
   background and replaces it if it is smaller before you send; it can take a
   long time and is stopped when the preview closes. The preview re-encodes
   when the radio name, connection or transport changes, and Send stays
   disabled while encoding, while the image does not fit, or if the encoded
   bytes don't decode back. An image that does not fit offers **Optimize to fit**,
   which returns to the editor with the smaller version.
5. Send re-checks the size against the current connection, gives the image a
   fresh nonce and emits exactly one channel datagram or one text message.
   **Keep editing**, a refused send or a radio error returns to the editor
   with the drawing kept; a snackbar says what happened. Nothing is resent
   automatically. A binary channel image shows as pending in the chat and is
   marked sent or failed when the radio answers; a failed one offers
   **Retry**, which sends the same image again with a fresh nonce. Leaving the
   editor with changes asks before discarding the drawing.

### Editor

A new drawing starts at 16 × 16 pixels in the Master 16 palette; the 128 × 128
preset suits shapes and text. **Canvas size** offers 8–256 presets and any
width × height from 1 to 256; existing pixels are resampled and shapes scale
with the canvas. **Palette** lists every reference palette by name with its
colors; switching moves pixels and shapes to the nearest colors of the new
palette. An imported picture keeps its original, so size and palette changes
re-quantise from it until you paint on the pixels.

- **Pixel tools:** pencil (a fast stroke leaves no gaps, a tap paints one
  pixel), eraser, fill bucket (exact color match) and eyedropper (picks the
  color shown: a shape on top, else the pixel). The eraser makes pixels
  transparent: the first erase reserves one unused palette color as the
  transparent color and removes the canvas background, so v3 and v4 show the
  same see-through pixels. If every palette color is already in the picture,
  the eraser says so.
- **Shape tools:** dot, line, rectangle, ellipse (drag its box), path (tap the
  corners, then **Finish path** or Enter) and curve (a quadratic curve whose
  depth can be changed or flipped once selected). New shapes use the line
  color, fill color (or no fill), line width and **Closed shape** option.
- **Text:** tap to place a text box; set the text, size, alignment and box
  width. Text is checked with the MCOtxt encoder as you type. Tap existing
  text with the text tool, or select it, to edit it. Glyphs are not sent, so
  other apps may draw the letters differently.
- **Select and move:** tap a shape to select it, drag to move it, and use the
  bar under the canvas to recolor it (pick a swatch), change its width, hide,
  reorder or delete it. **Layers** (a sheet on phones, a side panel on wide
  screens) lists the pixel layer and every shape top first; the pixel layer
  can sit above or below any shape. Hidden layers stay editable but are not
  sent.
- **Custom color** mixes any RGB color and shows the nearest palette color
  it maps to. Drawings with shapes or text may use at most 64 colors (the v4
  limit); the editor refuses a 65th.
- Every gesture or action is one undo step. Pinch, the scroll wheel or the
  zoom buttons zoom; two fingers, the middle or right mouse button or the
  **Move view** tool pan; **Fit to view** resets. The pixel grid can be turned
  off in the menu. **Clear** and leaving with changes ask first.
- Keyboard: Ctrl+Z undo, Ctrl+Shift+Z or Ctrl+Y redo, Delete removes the
  selection, Enter finishes a path, Esc deselects, 0 fits the view, + and −
  zoom, and one key per tool (V select, H move view, B pencil, E eraser,
  G fill, I eyedropper, D dot, L line, R rectangle, O ellipse, P path,
  C curve, T text).
- Under the canvas the editor shows the drawing's encoded size, measured in
  the background a quarter second after each change: for example
  `MCOimg v3 · 48 / 160 bytes · fits` or `… · 12 over` for the chat's
  transport, or only the body size when opened without one. When the drawing
  does not fit, **Optimize to fit** offers a smaller version as one undoable
  change.

### Receiving and viewing

Binary MCOimg images are decoded from the `0x0120` envelope and shown in the
channel with the sender, time, hop count and SNR; text images are recognised
from their stored `im3:`/`im4:` token, in channels and direct messages alike.
Only a message that is exactly one token and decodes fully counts as an image;
anything else, including a malformed token, stays ordinary text. A token or
binary image in a format this version can't draw (an unknown version or codec
feature) shows "Unsupported image format", with the original text kept for
text images.

Thumbnails keep the picture's shape over a transparency checkerboard. Tap one
to open it full screen, where you can pinch or scroll to zoom. Images can be
saved as PNG (a save dialog on desktop, the share sheet elsewhere) and copied
as their standard `im3:`/`im4:` text, also for binary images, so other MCOimg
clients can paste them. A v4 image sent as a reply shows "Reply to <name>".
Raster images sample nearest-neighbour; vector documents are drawn with the
specified geometry and clipping. Each image is decoded once and cached; saved
history decodes in the background.

Received images follow channel text: they count as unread, notify as "Image
received" (never the encoded text), respect mute and mentions-only, and show as
"Image" in the channel list preview and count when sorting channels by latest
message. The
message filter treats images as images, not words: text rules, repeat
detection and learned spam never hide them, but a sender rule hides images
from that sender name. Image tokens are never translated.

Your own binary images appear in the chat at once with their local send
status; a send that fails stays in the chat marked "Not sent" with a Retry
button. Binary images are saved per radio with the channel's history:
channel-history backups include them, and deleting the channel removes them.

The envelope sender name is a claimed display name, not a public-key
authenticated identity, and is not matched to a contact by name. Received
binary data is untrusted: the decoder applies size and work limits and a
malformed or unsupported stream shows a placeholder instead of crashing. V4 is
experimental; its reference implementations may change incompatibly, and text
figures and antialiasing can look different across compatible clients.

### Provenance and limitations

The v3/v4 codecs and the MCOtxt runtime are vendored from an MIT-licensed
upstream fork at a pinned revision; see
[third_party/mcoimg/NOTICE.md](../third_party/mcoimg/NOTICE.md). MCOtxt language
tables for EN, RU, UK, BE, DE, FR and IT are bundled and work offline. The
effective `GRP_DATA` capacity on real firmware, the MCOtxt table hashes, and
cross-client appearance must be verified on hardware; this document does not
claim untested interoperability.
