# Connection and Feature Troubleshooting

## BLE radio not found

Confirm that Bluetooth is enabled, the app has Bluetooth permissions, and the radio is running companion firmware advertising the Nordic UART Service UUID. Custom names are supported. Stop other clients that may already hold the connection, bring the radio closer, and scan again. Older Android systems may require location permission for BLE scanning; the app does not use phone GPS for node locations.

On Linux, check that BlueZ is running and the adapter is enabled. Pairing may fall back to `bluetoothctl`; complete the system pairing prompt when requested. Include the pairing error and app log in a bug report.

## USB connection fails

Use a data-capable cable and a supported companion serial firmware. Close terminal programs or other apps using the port. On Linux, check port ownership and the serial-access group required by your distribution. For missing devices, check drivers and OS enumeration. For permission denied, busy, or detached errors, fix the reported cause and refresh the port list.

In the browser, **Choose serial port** always opens the browser's port picker. "Failed to open the selected USB device" means the browser could not open the port: another tab or app may be using it (close it and try again), or on Linux your user may lack serial port access. "USB permission was denied" means the browser blocked the request, for example in a page embedded without serial access. If tapping **Choose serial port** opens no picker, check that serial ports are allowed for the site in the browser's site settings. Closing the picker shows no error.

## Browser connection fails

Use Chrome, Edge or another Chromium browser for Bluetooth and USB, or Firefox on a computer for USB only, over HTTPS (or an appropriate local development secure context). If Connect a radio says "This browser can't connect to a radio", the browser offers neither Web Bluetooth nor Web Serial (Safari, the iOS browsers, Firefox on Android, in-app browsers, plain HTTP other than localhost). Allow device access through the browser’s Bluetooth or serial port chooser. Web Bluetooth is on by default in Chrome on Windows, macOS, ChromeOS and Android and in Edge on Windows and macOS. On Linux and in Brave, turn on the browser's Web Bluetooth flag (in Brave: `brave://flags/#brave-web-bluetooth-api`). If the Bluetooth tab says Bluetooth isn't available in this browser or on this device, a flag or a policy switches the browser's Web Bluetooth off, or the computer has no Bluetooth adapter. A browser without Web Bluetooth shows only the USB tab: Firefox, and Chrome and Brave on Linux until Web Bluetooth is turned on in the browser's flags. After a page reload, tap **Scan** and pick the radio again. Pairing (the PIN prompt) is shown by the system or the browser. If the radio was paired with this computer before and the app says there is no answer from the radio, the old pairing may no longer match: remove the radio from the system's Bluetooth settings, then tap **Scan**, pick it and pair again. A first connection that fails is not retried automatically; tap the radio or **Scan** to try again. If the link drops and the app shows **Connect** instead of reconnecting, the browser may have forgotten the radio (Chrome on macOS does so about 3 minutes after the radio was picked): tap **Scan** and pick it again. TCP is not supported on web. Native model inference is unavailable on web.

## Text shows as boxes in the browser

The web app loads its rendering engine and all its fonts from its own server, including the fallback fonts for emoji and scripts such as Chinese, Japanese, Korean, Arabic or Thai. If a self-hosted build skipped `dart run scripts/web_fallback_fonts.dart`, the fonts are missing from `build/web/fallback-fonts/`: these characters show as boxes (with the app in Chinese, Japanese or Korean, most of the interface does too), and the app does not fall back to `fonts.gstatic.com`. Run the script, then build again (see [Web (self-host)](../README.md#web-self-host)).

## Old messages missing in the browser

The web app keeps messages in the browser's storage, which holds about 5 million characters per site and also holds contacts, settings and chat backgrounds. To leave room for new messages, contacts and settings, the app removes the oldest messages across all chats once the saved data passes its limit. A removed message can still show until the app is reloaded.

## Web app opens an older version

The web app keeps a copy of itself in the browser. When its server does not answer within 5 seconds, the connection fails (as it does when a Wi-Fi login page answers instead) or the server reports an error, the app opens from that copy, which is the last version that finished downloading in the background. A version that finished while a page opened from the copy was still open is used from the next time the app opens after that page has closed. It loads from the server again the next time the page is opened or reloaded with a working connection. The browser can delete the copy: Safari after 7 days without a visit for sites not added to the Home Screen, and any browser short of storage. Fallback fonts work offline once the app has used them. Map tiles, which the web app does not save, and link previews need internet access. A self-hosted build has no copy if `dart run scripts/web_offline_manifest.dart` was skipped (see [Web (self-host)](../README.md#web-self-host)).

## Unexpected disconnect

BLE and TCP retry an unexpected disconnect with exponential backoff; manual disconnects do not trigger reconnect. USB requires reconnecting from the USB tab of **Connect a radio**. If a TCP companion still drops in the background on Android, allow background activity (App Settings → Notifications → **Background Activity**) and check the phone's Wi-Fi power-saving settings. When a connection is lost, the app stays on the current screen, read-only. If reconnect continues to fail, check power, firmware, adapter state, and competing clients.

## Feature unavailable or no data

Companion stats require firmware code 8+, and image channel data requires code 11+. Image inference also needs an enabled, complete model bundle and adequate memory. A missing incoming region label can mean unknown or unavailable metadata, not an unscoped message. See [images](image-messages.md), [regions](regions.md), and [radio stats](radio-statistics.md).

## Linux AppImage build or launch fails

Linux Release builds package an x86_64 AppImage automatically. Missing
packaging dependencies, failed downloads or checksum mismatches fail the build;
see [Linux AppImage prerequisites](../README.md#linux-appimage). A checksum
mismatch must not be bypassed: remove the named corrupted cache file and retry.
Tools are pinned in `scripts/appimage-tools.json`; cached tools can be reused
offline, but dependency downloads and first-time container setup still need
network access. Use `MESHCORE_BUILD_APPIMAGE=0 flutter build linux --release`
for a bundle-only build, including unsupported architectures/build hosts.

ARM64 AppImages are built on a native GitHub `ubuntu-24.04-arm` runner using
the pinned Flutter source revision. An x64 host cannot use Flutter's Linux
cross-build option to produce ARM64; build locally on an ARM64 Linux host or
use the CI artifact. The CI smoke test checks AArch64 ELF files and launches
under emulation on an ARM64 runner, but does not replace Raspberry Pi 5
graphics, BLE, USB or inference hardware testing.

For a Nix build or a host with glibc newer than the pinned Ubuntu baseline,
verify that your user can access Podman or Docker without interactive
privilege escalation. The image is rebuilt in Ubuntu, not made from the
host-linked executable. The regular native bundle remains available if
packaging fails. Custom targets, obfuscation and split-debug-info are not
supported by the container rebuild.

The initial compatibility baseline is Ubuntu 24.04. The host must provide
compatible glibc, graphics drivers, and X11/XWayland; Bluetooth still requires
BlueZ and USB still requires device permissions. If FUSE mounting is
unavailable, try the image's `--appimage-extract-and-run` option, or extract
with `--appimage-extract` and launch `squashfs-root/AppRun`. On NixOS, the
distribution's `appimage-run` support may be required. Include
`appimage-audit.txt` and `appimage-tools.json` from the Release output directory
when reporting packaging failures. Never include private message/model data.

## Useful bug-report details

Include app version, OS/device, radio board and firmware version, transport, reproduction steps, expected behavior, and the exact error. Where relevant, include entries from the **Companion Debug Log** in Settings (frame traffic for BLE, TCP, and USB) or the **App Debug Log**. The App Debug Log only records after you enable App Settings → Debug → **App Debug Logging**. Inspect logs before sharing: they can contain message content, identifiers, and location data.

Run the relevant automated tests when reporting a source/build failure. Submit reports to the [project issue tracker](https://github.com/zjs81/meshcore-open/issues).
