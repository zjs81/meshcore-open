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

- The binary channel budget is the maximum channel app payload (spec: **165
  bytes**) minus the ULEB128 sender-name length, the UTF-8 sender-name bytes and
  the one subtype byte. The live budget uses the smaller of that spec value and
  the radio's verified effective limit.
- Text budgets come from the shared protocol helpers for channel text and direct
  messages. Base91 length depends on the encoded bits, so fit is always judged on
  the final string length, never an expansion ratio.
- The editor and send preview show the exact on-transport bytes, a one-packet
  count and an estimated **local one-packet airtime** (unknown when the radio
  settings are not known). Oversize images cannot be sent; the preview says
  "Does not fit" rather than implying a multi-packet send.

### Creating and sending

1. In a chat, tap **+** and choose **Draw image (MCOimg)**.
2. Draw on the canvas (pencil, eraser, fill, eyedropper, dot, line, rectangle,
   ellipse, text) or **Import a picture**. Import offers size, palette and
   dithering controls with a decode-accurate preview and exact byte cost.
3. Choose **Preview & send**. The app automatically picks the smallest valid
   equivalent encoding for the transport: binary channel data when the radio
   supports it (firmware code 11+), otherwise `im3:`/`im4:` text — and in direct
   messages always text. For pure raster drawings it compares v3 and v4 and
   prefers v3 on a tie; drawings that contain vector figures or text are sent as
   v4 so they stay editable.
4. The preview lists the format, transport, bytes used, packet count and
   estimated airtime. Send emits exactly one channel datagram or one text
   message.

### Receiving and viewing

Binary MCOimg images are decoded from the `0x0120` envelope and shown as typed
channel messages; text images are recognised from their stored `im3:`/`im4:`
token. Both render as a scaled thumbnail with a transparency checkerboard, offer
full-screen viewing, and let you copy the payload. Raster images sample
nearest-neighbour; vector documents are drawn with the specified geometry and
clipping.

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
