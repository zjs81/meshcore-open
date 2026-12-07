# App Name and Icon

Contributor reference: every file that holds the name users see ("MeshCore Open") or the app icon. When the name or logo changes, update all of them in the same change. `test/app_name_and_icon_test.dart` fails when a platform shows a different name, when the macOS test host or scheme no longer matches the `.app` name, when the macOS or Windows copyright no longer matches `LICENSE`, or when the macOS or Windows icon is still Flutter's template icon.

## Shown name

| Platform | File | Where it shows |
|---|---|---|
| Android | `android/app/src/main/AndroidManifest.xml` (`android:label`) | Launcher, app info, notifications |
| iOS | `ios/Runner/Info.plist` (`CFBundleDisplayName`, `CFBundleName`) | Home screen, permission prompts, notifications |
| macOS | `macos/Runner/Configs/AppInfo.xcconfig` (`PRODUCT_NAME`) | `.app` file name (Finder, Launchpad, Spotlight, Dock), menu bar, app menu items, About panel, window title, app switcher, notifications, permission prompts |
| macOS | `macos/Runner.xcodeproj/project.pbxproj` (`TEST_HOST`, product reference), `macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme` (`BuildableName`) | Xcode test host and scheme, must match `PRODUCT_NAME` |
| Windows | `windows/runner/main.cpp` (`window.Create`) | Window title, taskbar |
| Windows | `windows/runner/Runner.rc` (`FileDescription`) | File properties, Task Manager |
| Windows | `lib/services/notification_service.dart` (`appName`) | Notifications |
| Linux | `linux/runner/my_application.cc` (header bar and window title) | Window title |
| Linux | `scripts/appimage/com.meshcore.meshcore_open.desktop` (`Name`) | Launcher, for the AppImage |
| Web | `web/index.html` (`<title>`, `apple-mobile-web-app-title`) | Browser tab before start, iOS home screen |
| Web | `web/manifest.json` (`name`, `short_name`) | Installed web app |
| All | `lib/main.dart` (`MaterialApp` `title`) | Android recent apps, browser tab |
| All | `lib/l10n/app_*.arb` (`appTitle`) | About page and other screens |
| Store | `metadata/en-US/title.txt` | Store listing (fastlane metadata) |
| Store | `metadata/en-US/images/featureGraphic.png` | Store banner with the logo and the name, made by hand |

On macOS, `PRODUCT_NAME` is the only source: `Info.plist` sets `CFBundleName` to `$(PRODUCT_NAME)`, and `macos/Runner/Base.lproj/MainMenu.xib` keeps Flutter's `APP_NAME` placeholder, which Flutter replaces at launch in the app menu items and the window title with `CFBundleDisplayName`, or `CFBundleName` when there is none. Keep `CFBundleDisplayName` out of `Info.plist`, or set it to `$(PRODUCT_NAME)` too. The `.app` file and its executable are both named `MeshCore Open`. People who installed an older build by dragging `meshcore_open.app` into Applications keep that copy next to the new one until they delete it; settings and data stay, because they follow the bundle id.

Linux notifications show `meshcore_open`, because the notifications plugin takes the name from the `pubspec.yaml` package name. Changing it means renaming the Dart package, which is the maintainer's decision.

The macOS `PRODUCT_COPYRIGHT` and the Windows `LegalCopyright` name the copyright holder in `LICENSE`.

## Identifiers that stay the same

These look like names but identify the app, its data or its files. Changing one makes the stores treat it as a new app, loses saved data or breaks builds, packaging or old backups.

| Identifier | Value | Used for |
|---|---|---|
| `pubspec.yaml` `name` | `meshcore_open` | Dart package name in every `package:` import |
| Android `namespace`, `applicationId` (`android/app/build.gradle.kts`) | `com.meshcore.meshcore_open` | Play Store identity, updates, Kotlin package |
| iOS `PRODUCT_BUNDLE_IDENTIFIER` (`ios/Runner.xcodeproj/project.pbxproj`) | `com.monitormx.meshcoreopen` | App Store identity, app data |
| macOS `PRODUCT_BUNDLE_IDENTIFIER` (`macos/Runner/Configs/AppInfo.xcconfig`) | `com.meshcore.meshcoreOpen` | Sandbox container with the saved data |
| Windows and Linux `BINARY_NAME` (`windows/CMakeLists.txt`, `linux/CMakeLists.txt`) | `meshcore_open` | Executable name, AppImage `Exec` |
| Windows CMake `project` (`windows/CMakeLists.txt`) | `meshcore_open` | Build project name |
| `Runner.rc` `InternalName`, `OriginalFilename` | `meshcore_open`, `meshcore_open.exe` | Must match the executable |
| `Runner.rc` `CompanyName`, `ProductName` | `com.meshcore`, `meshcore_open` | Windows app data folder (`%APPDATA%\com.meshcore\meshcore_open`: settings, history database, images); changing either moves it and the app starts empty |
| Linux `APPLICATION_ID` (`linux/CMakeLists.txt`) | `com.meshcore.meshcore_open` | Matches the `.desktop` file and icon names, so desktops find the icon |
| Windows `appUserModelId`, `guid` (`notification_service.dart`) | `org.meshcore.open.app`, ... | Notification identity |
| App name sent to the radio (`buildAppStartFrame` in `lib/connector/meshcore_protocol.dart`) | `MeshCoreOpen` | `CMD_APP_START` |
| Backup formats (`lib/services/backup_service.dart`) | `meshcore-open-backup`, `meshcore-open-encrypted-backup` | Restoring older backup files |
| Method channel names | `meshcore_open/...` | Dart to native calls |
| AppImage file names | `meshcore-open-*.AppImage` | Release assets |

## Icon

| Platform | Files | Made from |
|---|---|---|
| Android | `android/app/src/main/res/mipmap-*/ic_launcher.png` | `mesh-icon.png` |
| Android | `android/app/src/main/res/drawable-*/ic_launcher_foreground.png`, background colour in `values/colors.xml` | `assets/icons/ic_foreground.png` (adaptive icon) |
| Android | `android/app/src/main/res/drawable/ic_stat_notification.xml` | Not generated: white on transparent vector |
| iOS | `ios/Runner/Assets.xcassets/AppIcon.appiconset/` | `assets/icons/ic_foreground.png` |
| macOS | `macos/Runner/Assets.xcassets/AppIcon.appiconset/` | `mesh-icon-macos.png` |
| Windows | `windows/runner/resources/app_icon.ico` (256 px) | `mesh-icon.png` |
| Linux | AppImage icon, installed by `scripts/build_appimage.sh` | `mesh-icon.png` |
| Linux | Window icon on X11, loaded by `linux/runner/my_application.cc` | `assets/images/mesh-icon.png` in the bundle |
| Web | `web/favicon.png`, `web/icons/Icon-192.png`, `web/icons/Icon-512.png` | `mesh-icon.png` |
| Web | `web/icons/Icon-maskable-192.png`, `web/icons/Icon-maskable-512.png` (also the Apple touch icon) | `assets/icons/ic_foreground.png` |
| In app | `assets/images/mesh-icon.png` (About page, community QR code) | Copy of `mesh-icon.png` |
| Store | `metadata/en-US/images/icon.png` (512 px) | `mesh-icon.png` |
| Store | `metadata/en-US/images/featureGraphic.png` | Made by hand, see Shown name |

iOS fills transparent pixels in (`remove_alpha_ios`) and rounds the corners itself, so its icon uses the full-bleed `ic_foreground.png`. `mesh-icon.png` has a transparent margin and would show as a smaller logo on a square.

`mesh-icon-macos.png` is `assets/icons/ic_foreground.png` in Apple's macOS icon layout: a 1024 px canvas with an 824 px rounded square (corner radius 185.4 px, 100 px margin) and a shadow of black at 30%, 20 px blur, 10 px down. Recent macOS versions put an icon that does not fill this shape inside a grey rounded square.

Windows and Linux notifications have no icon set: `WindowsInitializationSettings` has no `iconPath` and `LinuxInitializationSettings` no `defaultIcon` in `lib/services/notification_service.dart`.

Android, iOS, macOS and Windows icons come from `flutter_launcher_icons` (config in `pubspec.yaml`). From the repository root:

```bash
dart run flutter_launcher_icons
```

This rewrites the icons and the `Contents.json` files of all four platforms. Commit only the icon images of the platforms whose source image changed, and keep the existing `Contents.json` files. The web, Linux, in-app and store icons are copied or resized by hand.
