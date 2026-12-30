# RFC: Phased Decomposition of `MeshCoreConnector`

> **Status:** Draft RFC — Design Proposal Only (no `lib/` code changes)  
> **Target base branch:** `dev`  
> **Scope:** Architectural plan for incrementally decomposing [`lib/connector/meshcore_connector.dart`](../lib/connector/meshcore_connector.dart)  
> **Contributor policy:** Filed as a design discussion before implementation per [CONTRIBUTING.md](../CONTRIBUTING.md)

## Table of Contents

1. [Problem Statement](#1-problem-statement)
2. [Current Architecture & Quantitative Breakdown](#2-current-architecture--quantitative-breakdown)
3. [Proposed Target Decomposition](#3-proposed-target-decomposition)
4. [Phased Incremental Rollout Plan](#4-phased-incremental-rollout-plan)
5. [Risks, Testing & Hardware Verification Plan](#5-risks-testing--hardware-verification-plan)
6. [Open Questions for Maintainers](#6-open-questions-for-maintainers)

---

## 1. Problem Statement

[`MeshCoreConnector`](../lib/connector/meshcore_connector.dart) is the central runtime hub of MeshCore Open: it manages four transports (BLE, USB Serial, TCP, and Review Mode), decodes and dispatches firmware frames, synchronizes contacts/channels/queued messages, owns in-memory state and persistence bindings across 14 stores, runs airtime/timeout/routing heuristics, integrates filtering/translation/image pipelines, and acts as a single `ChangeNotifier` watched by the UI.

At **11,885 lines** (~427 KB), **79 imports**, and **819 class-level member declarations**, the single-class structure now creates four compounding engineering problems:

1. **Maintenance & lifecycle drift:** State declarations (L233–L665) sit thousands of lines away from their handlers and teardown logic (`dispose()` at L11373–L11403). Four of the class's nine `Timer`s (`_selfInfoRetryTimer`, `_contactSyncWatchdog`, `_queueSyncTimeout`, `_channelSyncTimeout`) are not cancelled in `dispose()`, and several domain-local fields (`_companionCliChain`, `_telemetryFixesDuringSync`, `_lastShowLinkImagesByDefault`, `_compressionWrites`, `_channelHopChecks`, `_ownImageEchoes`) have accumulated inline across the file.
2. **Merge-conflict bottleneck:** Because almost every transport, sync, messaging, contact, channel, or RF-packet fix lands in `meshcore_connector.dart`, unrelated branches collide constantly. At the time of writing, multiple active bugfix and performance branches (including PRs `#834`, `#836`, `#838`, `#839`, `#842`, and `#843`) simultaneously modify this single file.
3. **Testability friction:** `146` test files reference `MeshCoreConnector` or `lib/connector/` (`39` under `test/connector/`). Unit-testing isolated logic currently requires instantiating the full connector (along with its 14 stores and transport managers) and relying on `@visibleForTesting` hooks (`handleFrameForTest`, `reviewRadioFactoryForTest`, `channelSyncTimeoutMs`), while widget tests such as [`test/screens/map_rebuild_scope_test.dart`](../test/screens/map_rebuild_scope_test.dart) must subclass `MeshCoreConnector` directly just to stub a handful of getters.
4. **Coarse `notifyListeners()` rebuild blast radius:** `MeshCoreConnector` has **137 domain `notifyListeners()` call sites** across **116 methods**. Although `notifyListeners()` is overridden (L11367–L11372) to coalesce calls through `markNotifyDirty()` on a 50 ms debounce timer (`_notifyListenersDebounce`), every flush still notifies **every** full-connector observer—currently **17 `Consumer<MeshCoreConnector>`** sites (12 files), **38 `context.watch<MeshCoreConnector>()`** sites (30 files), and **8 direct `.addListener(...)`** callers. High-frequency background events (advert packets, contact sync progress, battery/stats polls, image chunk echoes) wake unrelated screens (`MapScreen`, `ChatsScreen`, `ContactsScreen`, `ChatScreen`, `ChannelChatScreen`), which already required dedicated rebuild-regression tests in [`test/screens/list_scroll_perf_test.dart`](../test/screens/list_scroll_perf_test.dart) and [`test/screens/map_rebuild_scope_test.dart`](../test/screens/map_rebuild_scope_test.dart).

This RFC proposes a **strictly incremental, facade-preserving decomposition** into cohesive sub-coordinators and stores so that:
- Active connector bugfix/performance PRs can land cleanly first without rebase churn.
- Every implementation PR is small, independently reviewable, and testable on `dev`.
- Existing screens do not require a flag-day rewrite.

---

## 2. Current Architecture & Quantitative Breakdown

### 2.1 Existing Extractions in `lib/connector/`

The codebase has already begun extracting narrow responsibilities out of `meshcore_connector.dart`. These sibling files establish useful precedents for naming, ownership, and testability:

| File | Lines | Responsibility |
|---|---:|---|
| [`lib/connector/meshcore_connector.dart`](../lib/connector/meshcore_connector.dart) | 11,885 | Monolithic connector, state, sync, messaging, RF decode, `ChangeNotifier` |
| [`lib/connector/meshcore_protocol.dart`](../lib/connector/meshcore_protocol.dart) | 1,305 | Wire command/response/push codes, frame builders, binary parsers |
| [`lib/connector/pending_command_replies.dart`](../lib/connector/pending_command_replies.dart) | 246 | FIFO command-reply tracker with timeout tombstones (`PendingCommandReplies`) |
| [`lib/connector/raw_packet.dart`](../lib/connector/raw_packet.dart) | 112 | `RawPacket` parser, variable-width path hash decoding, SHA-256 packet hash |
| [`lib/connector/meshcore_connector_usb.dart`](../lib/connector/meshcore_connector_usb.dart) | 79 | `MeshCoreUsbManager` wrapping `UsbSerialService` |
| [`lib/connector/meshcore_connector_tcp.dart`](../lib/connector/meshcore_connector_tcp.dart) | 70 | `MeshCoreTcpConnector` wrapping `TcpTransportService` |
| [`lib/connector/meshcore_uuids.dart`](../lib/connector/meshcore_uuids.dart) | 20 | Nordic UART Service UUIDs and reference device-name prefixes |

Outside `lib/connector/`, the connector already delegates to several well-scoped collaborators that point toward the target architecture:
- **Scoped listenables (precedent):** `ValueNotifier<CompanionRadioStats?> radioStatsNotifier` (L327) and `HeardRepeaters heardRepeaters` ([`lib/models/heard_repeaters.dart`](../lib/models/heard_repeaters.dart), already a standalone `ChangeNotifier`).
- **Domain services:** [`MessageRetryService`](../lib/services/message_retry_service.dart), [`PathHistoryService`](../lib/services/path_history_service.dart), [`RepeaterCommandService`](../lib/services/repeater_command_service.dart), [`CoalescedWrites`](../lib/utils/coalesced_writes.dart), `RadioStatsHistory` ([`lib/models/radio_stats_history.dart`](../lib/models/radio_stats_history.dart)), `ImageChunkTransport`, `McoimgMessageStore`, `MessageFilterService`, `TranslationService`, and `LinuxBlePairingService`.

### 2.2 Domain Breakdown of `meshcore_connector.dart`

Grouping all 819 class-level members (L233–L11833) plus top-level declarations (L1–L232, L11834–L11885) by primary responsibility:

| Responsibility Group | Approx. Lines | Members | `notifyListeners()` Sites | Key Line Ranges & State / Storage Ownership |
|---|---:|---:|---:|---|
| **Imports & Top-Level Types** | 284 | 13 top-level | 0 | L1–L232, L11834–L11885 (`DirectRepeater`, `MeshCoreConnectionState`, `MeshCoreTransportType`, `RadioNotConnectedException`, `WebBluetoothConnectException`, `RepeaterBatterySnapshot`, `MeshCoreRadioStateSnapshot`, `_DmFragment`, `ChannelPacketRead`, `_ParsedText`, `_RepeaterAckContext`) |
| **Field & Constant Declarations** | 436 | 272 | 0 | L233–L665 (plus 7 inline fields scattered in L977–L6599) |
| **1. Transport, Connection, Frame I/O & Session Scope** | 2,735 | 97 | 17 | Scan & Linux system devices (L3328–L3564); USB/TCP/Review/BLE connect & Linux pairing (L3565–L4647); handshake, reconnect backoff, disconnect, `sendFrame` (L4648–L5146); `_handleFrame` switchboard & OK/ERR handling (L7804–L8072, L10035–L10050); disconnect/offline state, `_bindStorageScope`, `LastRadioStore` (L10945–L11246); `initialize` (L2663–L2762); `_setState`, debounce, `dispose` (L11320–L11403) |
| **2. Channels, Regions, Filtering & Image Transport** | 2,777 | 145 | 33 | Channel messages, search, message-filter integration (L1501–L1880); channel regions, default flood scope, compression/URL-image settings, channel pagination (L1960–L2068, L2388–L2662, L2813–L2841); `sendChannelMessage`, hop-shortfall resend, AEIC/MCOimg send & echo repair, `_runScopedChannelSend` (L6166–L6775); sequential channel sync, slot↔ID map, channel delete/order (L7325–L7803, L10115–L10243); channel data/message ingest, decryption, repeat dedup, reactions (L9514–L9854, L10509–L10944). Owns `ChannelStore`, `ChannelMessageStore`, `ChannelOrderStore`, `ChannelSettingsStore`, `ChannelRegionStore`, `RegionStore`, `ChannelPinStore`, `ChannelStorageMigration`. |
| **3. Direct Messaging, Offline Queue, Unread & Text Pipelines** | 2,393 | 114 | 46 | Bookmarks, DM deletion/resend, windowed DM pagination & search (L1185–L1500); unread counts, active chat, notification replies (L1900–L1959, L2069–L2387, L10244–L10345); radio-quiet backoff, DM fragments, retry callbacks, translation (L2842–L3199); `sendMessage` (L5709–L5810); FIFO `SYNC_NEXT_MESSAGE` queue, unknown-sender & deferred buffers (L5626–L5666, L7118–L7213, L8352–L8427); airtime & timeout physics (L8569–L8661); DM ingest, reply targets, outbound SMAZ/Cyr2Lat prep, sent/ACK/reactions (L8992–L9513, L9951–L10086, L10346–L10502). Owns `MessageStore`, `BookmarkStore`, `UnreadStore`, `MessageFragments`, `NotificationService`. |
| **4. Contacts, Discovery, Adverts & Routing Paths** | 2,091 | 114 | 30 | Contact getters & discovered import/export (L708–L806, L2763–L2812); auto-route selection & path history recording (L3200–L3327); contact sync & watchdog, QR card add, path/flags/override mutations, bulk delete, nearby-node discovery, discovered import (L5518–L5708, L5811–L6165, L6776–L7110); advert/contact/delete frame handlers, last-message timestamps (L8662–L8991); advert signature verification, heard neighbours, `RouteContext`, discovery eviction (L11442–L11805). Owns `ContactStore`, `ContactAddedAtStore`, `ContactSettingsStore`, `ContactDiscoveryStore`. |
| **5. Device Info, Radio Config, Telemetry/Stats & Repeater Hooks** | 1,026 | 74 | 10 | Device/radio getters, repeater login clocks & battery/telemetry snapshots (L841–L1184); battery/GPS/radio-stats polling, RSSI, key export/import, radio params, path hash mode, device info refresh (L5147–L5470); node name/location, custom vars, self-advert, reboot, companion CLI chain, telemetry mode (L7111–L7324); `SELF_INFO`, `DEVICE_INFO`, stats, battery/low-battery threshold alerts, manual-add check, custom vars, login success, repeater ACK tracking (L8095–L8338, L8428–L8568, L10087–L10114, L11256–L11319). Owns `radioStatsNotifier`, `radioStatsHistory`. |
| **6. Raw RF Packet & `LOG_RX_DATA` Pipeline** | 140 | 3 | 1 | `_handleLogRxData` (L9855–L9950), `_parseRawPacket` (L10503–L10508), `_handleRxData` (L11404–L11441). Feeds `HeardRepeaters`, `RadioStatsHistory`, advert verification, image echoes, and channel-message path/region attribution. |
| **Total** | **11,885** | **819 + 13** | **137** | Plus `super.notifyListeners()` flush at L11358 and `notifyListeners()` override at L11367–L11372 |

### 2.3 Lifecycle, Concurrency & Storage Inventory

- **9 `Timer`s:** `_notifyListenersTimer`, `_selfInfoRetryTimer`, `_reconnectTimer`, `_batteryPollTimer`, `_gpsLocationPollTimer`, `_radioStatsPollTimer`, `_contactSyncWatchdog`, `_queueSyncTimeout`, `_channelSyncTimeout`. Four (`_selfInfoRetryTimer`, `_contactSyncWatchdog`, `_queueSyncTimeout`, `_channelSyncTimeout`) are currently omitted from `dispose()`.
- **7 `StreamSubscription`s:** `_usbFrameSubscription`, `_reviewFrameSubscription`, `_scanSubscription`, `_isScanningSubscription`, `_connectionSubscription`, `_notifySubscription`, `_notificationReplySubscription`.
- **2 broadcast `StreamController`s:** `_receivedFramesController` (`Uint8List`) and `_contactsFullController` (`void`).
- **1 `Completer`:** `_channelSyncCompleter`.
- **5 async serialization chains:** `_pathOpLock`, `_channelScopedSendLock`, `_channelStorageReady`, `_companionCliChain`, `_compressionWrites`.
- **6 generation counters:** `_bleConnectGeneration`, `_tcpConnectGeneration`, `_reviewConnectGeneration`, `_messageHistoryGeneration`, `_channelSessionGeneration`, `_offlineLoadGeneration`.
- **14 store fields + 4 storage helpers:** `ChannelMessageStore`, `MessageStore`, `BookmarkStore`, `ChannelOrderStore`, `ChannelSettingsStore`, `ChannelRegionStore`, `ContactSettingsStore`, `ContactStore`, `ContactAddedAtStore`, `ContactDiscoveryStore`, `ChannelStore`, `UnreadStore`, `LastRadioStore`, injected `ReceivedImageStore`, plus `RegionStore`, `ChannelPinStore`, `HistoryArchive`, `ChannelStorageMigration`, and `CoalescedWrites`. All per-radio stores are re-scoped together in `_bindStorageScope(keyHex)` (L11049–L11070) using the first 10 hex characters of the radio public key.
- **12 service bindings:** `LinuxBlePairingService`, `NotificationService` (owned) plus 10 services injected via `initialize(...)` from [`lib/main.dart`](../lib/main.dart).

### 2.4 UI & Service Subscription Profile

Across `lib/`, **103 files** reference `MeshCoreConnector`:

| Access Pattern | Occurrences | Files | Rebuild Impact |
|---|---:|---:|---|
| `Consumer<MeshCoreConnector>` | 17 | 12 | Rebuilds subtree on **every** connector flush |
| `context.watch<MeshCoreConnector>()` | 38 | 30 | Rebuilds entire widget on **every** connector flush |
| `context.select<MeshCoreConnector, T>` | 10 | 9 | Rebuilds only when selected value changes (still evaluates selector on every flush) |
| `Selector<MeshCoreConnector, T>` | 3 | 3 | Rebuilds only when selected value changes |
| `context.read<MeshCoreConnector>()` | 182 | 47 | Imperative calls only (no rebuild) |
| `Provider.of<MeshCoreConnector>(..., listen: false)` | 48 | 13 | Imperative calls only (`0` occurrences with `listen: true`) |
| Direct `.addListener(...)` | 8 | 8 | Imperative listeners (screens, chess link, network map upload, radio actions) |
| `receivedFrames.listen(...)` | 19 | 18 | Raw frame listeners (repeater screens, trace/telemetry/neighbors, chess link, network map) |

Notice an important existing architectural split: **repeater management, trace, neighbors, and telemetry workflows already live mostly outside `MeshCoreConnector`** (in `lib/screens/repeater_*`, `lib/screens/path_trace_map.dart`, `lib/screens/neighbors_screen.dart`, `lib/screens/telemetry_screen.dart`, and [`RepeaterCommandService`](../lib/services/repeater_command_service.dart)), communicating via `sendFrame(...)` and `receivedFrames.listen(...)`. Only a small sliver of repeater state (`_repeaterLoginClocks`, `_repeaterLogins`, `_repeaterBatterySnapshots`, `_pendingRepeaterAcks`) resides in `MeshCoreConnector`.

---

## 3. Proposed Target Decomposition

### 3.1 Design Principles

1. **Thin facade during migration:** `MeshCoreConnector` remains the single `ChangeNotifier` registered in [`lib/main.dart`](../lib/main.dart) throughout Phases 1–8, delegating properties and commands to extracted sub-coordinators. Existing `Consumer<MeshCoreConnector>`, `context.watch<MeshCoreConnector>()`, `receivedFrames.listen(...)`, and offline-mode flows ([`documentation/offline-mode.md`](offline-mode.md)) keep working with zero flag-day UI rewrites.
2. **Strict acyclic dependency graph (DAG):** Sub-coordinators must never hold a back-reference to `MeshCoreConnector` or form mutual cycles. Cross-coordinator communication happens via explicit constructor-injected read interfaces, typed callbacks, or event streams owned by lower layers.
3. **Co-located lifecycle ownership:** Every `Timer`, `StreamSubscription`, `StreamController`, `Completer`, and async lock lives inside the single coordinator responsible for that workflow and is deterministically cancelled in that coordinator's `dispose()`.
4. **Scoped listenables modeled on existing precedent:** Following the pattern already used by `radioStatsNotifier` (`ValueNotifier`) and `heardRepeaters` (`ChangeNotifier`), each extracted store/coordinator owns a narrow `ChangeNotifier` (or `ValueNotifier` for scalar slices). During migration, the facade subscribes to sub-coordinators and forwards notifications into `markNotifyDirty()`; hot screens can opt into narrow subscriptions incrementally.
5. **No premature abstractions:** Per [`AGENTS.md`](../AGENTS.md), avoid speculative plugin/interface hierarchies where only one concrete implementation exists; introduce minimal interfaces only where needed to break cycles or decouple unit tests from real BLE/USB/TCP/SQLite I/O.

### 3.2 Target Sub-Coordinators & Responsibilities

| Module | Owns State / Lifecycle | Does NOT Own |
|---|---|---|
| **`TransportSessionController`** | BLE scan/connect/Linux pairing/Web Bluetooth, `MeshCoreUsbManager`, `MeshCoreTcpConnector`, `ReviewRadio`, `MeshCoreConnectionState`, reconnect timers & generation counters, `sendFrame()`, `PendingCommandReplies`, `receivedFrames` broadcast stream | Domain parsing, contacts/channels/messages, persistence |
| **`FrameRouter`** | Central frame-code switchboard (currently `_handleFrame`), frame logging to `BleDebugLogService`, dispatching decoded frames to registered domain handlers | Mutable UI state or transport mechanics |
| **`StorageScopeCoordinator`** | `_bindStorageScope(keyHex)`, `LastRadioStore`, `_offlineScopeKeyHex`, `_offlineLoadGeneration`, `_loadOfflineState`, `CoalescedWrites` flush coordination, radio-switch reset choreography | Domain business rules for individual entities |
| **`DeviceStateStore`** *(ChangeNotifier)* | `SELF_INFO` & `DEVICE_INFO` state, radio params (`freq`/`bw`/`sf`/`cr`/`txPower`, `clientRepeat`, `allowedRepeatFreqRanges`), custom vars, battery/storage & low-battery alert streaks, `_batteryPollTimer`, `_gpsLocationPollTimer`, `_radioStatsPollTimer`, `radioStatsNotifier`, `radioStatsHistory`, companion CLI chain, lightweight repeater session hooks (`repeaterLoginClocks`, `repeaterBatterySnapshots`, `_pendingRepeaterAcks`) | Contact lists, channels, message histories |
| **`ContactDirectoryStore`** *(ChangeNotifier)* | `_contacts` + O(1) pubkey index, contact sync state machine & `_contactSyncWatchdog`, `_contactsFullController`, `_discoveredContacts` + cap/eviction/JSON import-export, `_pathOpLock` & path overrides, heard neighbours & `RouteContext`, nearby-node discovery (`discoverNearbyNodes`), `ContactStore`, `ContactAddedAtStore`, `ContactSettingsStore`, `ContactDiscoveryStore` | DM message payloads, channel state |
| **`ChannelDirectoryStore`** *(ChangeNotifier)* | `_channels`, sequential channel sync & `_channelSyncTimeout` / `_channelSyncCompleter`, slot↔`Channel.storageId` mapping & `_channelFramesAwaitingMap`, channel order, regions & radio default flood scope, `_channelScopedSendLock`, per-channel/contact compression & URL-image settings, `ChannelStore`, `ChannelOrderStore`, `ChannelSettingsStore`, `ChannelRegionStore`, `ChannelPinStore`, `ChannelStorageMigration` | Individual channel message ingest/filtering |
| **`RfPacketPipeline`** *(pure/stateless decoder + handler)* | `PUSH_CODE_LOG_RX_DATA` handling (`_handleRxData`, `_handleLogRxData`), `RawPacket` routing, Ed25519 advert verification (`verifyAdvertSignature`), channel packet AES decryption (`readChannelPacket`), transport-region resolution, forwarding to `HeardRepeaters`, `ContactDirectoryStore`, and `ChannelMessageCoordinator` | Persistence or UI notification timers |
| **`ChannelMessageCoordinator`** *(ChangeNotifier)* | `_channelMessages`, windowed pagination & search, `ChannelMessageStore`, channel message ingest & repeat/echo dedup, hop-shortfall auto-resend (`_resendUntilMinHops`), `MessageFilterService` hooks, channel reactions, AEIC image chunk echo/repair & MCOimg dispatch callbacks | Direct messages, contact sync |
| **`DirectMessageCoordinator`** *(ChangeNotifier)* | `_conversations`, windowed pagination & search, `MessageStore`, `BookmarkStore`, FIFO offline queue sync (`SYNC_NEXT_MESSAGE`, `_queueSyncTimeout`, unknown-sender & deferred buffers), DM two-packet fragments (`MessageFragments`), retry/ACK/timeout physics, radio-quiet backoff, translations, DM reactions | Channel message lists, channel sync |
| **`UnreadCoordinator`** *(ChangeNotifier)* | `UnreadStore`, active contact/channel tracking, per-contact/per-channel unread counts & cached totals, app badge sync, `NotificationService` & `NotificationReply` routing | Frame decoding or transport I/O |

### 3.3 Dependency Direction (Strictly Acyclic)

```mermaid
flowchart TD
    UI["Screens / Widgets / Services"]
    Facade["MeshCoreConnector (Thin Facade)"]

    subgraph Coordinators["Domain Stores & Coordinators"]
        Dev["DeviceStateStore"]
        Contacts["ContactDirectoryStore"]
        Channels["ChannelDirectoryStore"]
        RF["RfPacketPipeline"]
        ChanMsg["ChannelMessageCoordinator"]
        DM["DirectMessageCoordinator"]
        Unread["UnreadCoordinator"]
    end

    subgraph Core["Session, Routing & Persistence Core"]
        Router["FrameRouter"]
        Scope["StorageScopeCoordinator"]
        Transport["TransportSessionController"]
    end

    UI --> Facade
    UI -. "optional narrow subscriptions (Phase 9)" .-> Coordinators

    Facade --> Coordinators
    Facade --> Core

    ChanMsg --> Channels
    ChanMsg --> Unread
    DM --> Contacts
    DM --> Unread
    RF --> Contacts
    RF --> Channels
    RF --> ChanMsg

    Contacts --> Scope
    Channels --> Scope
    ChanMsg --> Scope
    DM --> Scope
    Unread --> Scope

    Router --> Dev
    Router --> Contacts
    Router --> Channels
    Router --> RF
    Router --> ChanMsg
    Router --> DM

    Dev --> Transport
    Contacts --> Transport
    Channels --> Transport
    ChanMsg --> Transport
    DM --> Transport
    Router --> Transport
```

**Cycle-prevention rules:**
- `TransportSessionController` depends only on transport services (`flutter_blue_plus`, `MeshCoreUsbManager`, `MeshCoreTcpConnector`, `ReviewRadio`, `LinuxBlePairingService`), `PendingCommandReplies`, and logging. It never imports domain stores.
- `FrameRouter` receives inbound frames from `TransportSessionController` and fans out to domain handlers; domain coordinators send outbound frames directly through a minimal `FrameSender` interface (`sendFrame`, `isConnected`, `activeTransport`) implemented by `TransportSessionController`.
- `DirectMessageCoordinator` reads contact metadata via a narrow read-only view of `ContactDirectoryStore` (and emits "last message at" updates via callback), never pulling in `ChannelMessageCoordinator`.
- `UnreadCoordinator` sits beneath `DirectMessageCoordinator` and `ChannelMessageCoordinator` as a leaf state store (with a callback for `NotificationReply` dispatch routed through the facade or message coordinators).
- **Initial sync ordering** (`SELF_INFO` → `DEVICE_INFO` → channels → contacts → queued messages) is owned in one explicit `InitialSyncOrchestrator` helper (or inside `MeshCoreConnector` facade) rather than spread across boolean flags (`_pendingInitialChannelSync`, `_pendingInitialContactsSync`, `_pendingInitialQueuedMessageSync`, `_deferQueuedContactMessagesUntilContacts`) scattered across 4,000 lines.

### 3.4 Proposed File Layout

Two options are evaluated in [Section 6](#6-open-questions-for-maintainers); the default recommendation keeps `lib/connector/` flat or lightly grouped (matching existing `meshcore_connector_usb.dart`, `meshcore_connector_tcp.dart`, `pending_command_replies.dart`, `raw_packet.dart`):

```text
lib/connector/
├── meshcore_connector.dart          # Thin facade (~350–500 lines)
├── meshcore_connector_types.dart    # Public enums, exceptions, snapshots, typedefs
├── meshcore_protocol.dart           # Existing wire protocol constants/builders
├── meshcore_uuids.dart              # Existing NUS UUIDs
├── pending_command_replies.dart     # Existing FIFO command-reply tracker
├── raw_packet.dart                  # Existing RawPacket parser
├── meshcore_connector_usb.dart      # Existing USB transport adapter
├── meshcore_connector_tcp.dart      # Existing TCP transport adapter
├── transport_session_controller.dart
├── frame_router.dart
├── storage_scope_coordinator.dart
├── device_state_store.dart
├── contact_directory_store.dart
├── channel_directory_store.dart
├── rf_packet_pipeline.dart
├── channel_message_coordinator.dart
├── direct_message_coordinator.dart
└── unread_coordinator.dart
```

---

## 4. Phased Incremental Rollout Plan

### Prerequisite Gate (Before Phase 1 Code Begins)

1. **Active connector branches land on `dev` first:** PRs `#834`, `#836`, `#838`, `#839`, `#842`, and `#843` (all currently touching `lib/connector/meshcore_connector.dart`) should be merged or resolved before Phase 1 starts so refactoring does not create painful rebases for in-flight bugfixes and performance improvements.
2. **Maintainer sign-off:** Maintainers approve the target boundaries, phased sequence, and [Open Questions](#6-open-questions-for-maintainers).

### Phased PR Sequence

Each phase is designed as **one tightly scoped, independently reviewable PR targeting `dev`** that keeps the full test suite (`flutter test`, `flutter analyze --fatal-infos --fatal-warnings`, `dart format --output=none --set-exit-if-changed .`) green and leaves all existing UI callers unbroken:

| Phase | PR Scope & Extracted Module(s) | Approx. Lines Moved | Risk | Depends On | Primary Verification |
|---|---|---:|---|---|---|
| **Phase 0** | **Gate & characterization:** Merge active connector PRs; fill any missing unit tests around `dispose()` timer cleanup, storage scope switching, and initial sync ordering. | 0 (tests only) | Low | Maintainer sign-off | `flutter test` |
| **Phase 1** | **Pure types & stateless RF/crypto/physics helpers:** Extract `meshcore_connector_types.dart`, pure channel packet decryption (`readChannelPacket`), transport-region resolver, airtime/timeout physics (`_estimateAirtimeMs`, `_physicsMinTimeout`, `_physicsMaxTimeout`, `calculateTimeout`), and `RfPacketPipeline` pure decode helpers. Re-export public types from `meshcore_connector.dart` to avoid touching 103 import sites. | ~650 | **Very Low** | Phase 0 | Unit tests (pure Dart; zero hardware dependency) |
| **Phase 2** | **Device state, telemetry & radio stats (`DeviceStateStore`):** Extract `SELF_INFO`/`DEVICE_INFO` state, radio params, custom vars, battery/storage & low-battery alert logic, battery/GPS/radio-stats poll timers, `radioStatsNotifier`, `radioStatsHistory`, companion CLI chain, and repeater login/battery/ACK snapshots. Fix timer cancellation in `dispose()`. | ~1,050 | **Low** | Phase 1 | Unit tests (`radio_stats_feed_test.dart`, `telemetry_location_test.dart`, `repeater_login_test.dart`, `device_info_screen_test.dart`) + radio sanity check |
| **Phase 3** | **Storage scope & offline restoration (`StorageScopeCoordinator`):** Centralize `_bindStorageScope`, `LastRadioStore`, `_offlineScopeKeyHex`, `_offlineLoadGeneration`, `_loadOfflineState`, and `CoalescedWrites` lifecycle so subsequent stores receive a clean scope hook rather than duplicating radio-switch reset logic. | ~350 | **Low–Med** | Phase 2 | Unit/widget tests (`offline_state_test.dart`, `offline_mode_test.dart`, `history_store_test.dart`, `backup_service_test.dart`) |
| **Phase 4** | **Contacts, discovery & routing (`ContactDirectoryStore`):** Extract contact list + O(1) index, contact sync state machine & `_contactSyncWatchdog`, discovered contacts (cap, eviction, JSON import/export), path overrides & `_pathOpLock`, `RouteContext` / heard neighbours, advert verification handler, and `discoverNearbyNodes`. | ~2,100 | **Medium** | Phase 3 | Unit tests (`node_discover_test.dart`, `remove_contact_test.dart`, `discovered_contacts_import_test.dart`, `list_scroll_perf_test.dart`) + real radio contact sync test |
| **Phase 5** | **Channels, regions & per-chat settings (`ChannelDirectoryStore`):** Extract channel list, sequential channel sync (`_channelSyncTimeout`, `_channelSyncCompleter`), slot↔`Channel.storageId` mapping & `_channelFramesAwaitingMap`, channel order, regions & radio default flood scopes, `_channelScopedSendLock`, and SMAZ/Cyr2Lat/URL-image settings. | ~1,300 | **Medium** | Phase 3 | Unit tests (`hashtag_channel_join_test.dart`, `channel_notification_controls_test.dart`, `region_management_screen_test.dart`) + radio channel sync & scoped-flood test |
| **Phase 6** | **Channel messaging, filtering & image hooks (`ChannelMessageCoordinator`):** Extract `_channelMessages`, pagination/search, repeat/echo dedup, hop-shortfall auto-resend, `MessageFilterService` integration, channel reactions, and AEIC/MCOimg channel data hooks. | ~1,500 | **Medium** | Phases 1, 5 | Unit tests (`message_filter_ingest_test.dart`, `image_echo_test.dart`, `mcoimg_receive_test.dart`, `web_image_receive_test.dart`, `channel_send_failure_test.dart`) + live channel/image test |
| **Phase 7** | **Direct messages, offline queue & unread (`DirectMessageCoordinator` + `UnreadCoordinator`):** Extract `_conversations`, DM pagination/search, FIFO `SYNC_NEXT_MESSAGE` queue & unknown-sender/deferred buffers, DM two-packet fragments, retry/ACK wiring, bookmarks, translations, unread counts, and notification reply handling. | ~2,400 | **Med–High** | Phases 3, 4 | Unit tests (`direct_reply_test.dart`, `split_message_test.dart`, `history_pagination_test.dart`, `notification_mute_test.dart`, `retry_and_protocol_test.dart`) + live DM/offline-queue/Android-reply test |
| **Phase 8** | **Transport & frame dispatch (`TransportSessionController` + `FrameRouter`):** Extract BLE/Linux/Web Bluetooth, USB, TCP, Review radio, reconnect backoff, `sendFrame()`, and `_handleFrame` dispatch table, leaving `MeshCoreConnector` as a thin ~350–500 line facade + initial-sync orchestrator. | ~2,200 | **High** | Phases 2–7 | Full connector test suite (`web_bluetooth_test.dart`, `tcp_auto_reconnect_test.dart`, `usb_flow_test.dart`, `tcp_flow_test.dart`, `review_mode_*`) + **mandatory hardware matrix** |
| **Phase 9** *(Optional)* | **Opt-in narrow UI subscriptions:** Migrate highest-churn screens (`MapScreen`, `ChatsScreen`, `ContactsScreen`, `ChannelsScreen`, `ChatScreen`, `ChannelChatScreen`, `AppBar`) to subscribe to scoped sub-notifiers (or `context.select` on sub-stores) and verify measurable build-count reductions. | UI-only | **Low** | Phases 4–8 | `list_scroll_perf_test.dart`, `map_rebuild_scope_test.dart`, Flutter `--profile` DevTools run per [`performance-profiling.md`](performance-profiling.md) |

**Why this ordering?**
- **Lowest risk first:** Phases 1–3 move pure helpers, device stats, and storage scope with minimal cross-domain coupling, immediately proving out the delegation pattern and shrinking the file by ~2,000 lines before touching complex sync state machines.
- **Transport last (Phase 8):** BLE (including Linux BlueZ pairing and Web Bluetooth), USB serial, and TCP reconnect logic are the most platform-sensitive and hardest to test without physical hardware. Isolating all domain handlers *first* makes Phase 8 a clean transport extraction rather than a simultaneous transport + domain rewrite.

---

## 5. Risks, Testing & Hardware Verification Plan

### 5.1 Key Risks & Mitigations

| Risk | Failure Mode | Mitigation |
|---|---|---|
| **Sync ordering regressions** | Initial sync relies on strict ordering: `SELF_INFO` → `DEVICE_INFO` → channel slot map confirmed → contacts synced → queued messages drained (and unknown-sender / pre-map channel frames replayed). Splitting coordinators could break handoff timing. | Keep initial-sync orchestration explicit in one place; add deterministic frame-sequence unit tests using `ReviewRadio` / fake `FrameSender` before Phase 4. |
| **Radio-switch & offline-load races** | Switching radios or triggering `restoreLastRadio()` while an async load is in flight could mix per-radio store scopes. | Extract `StorageScopeCoordinator` (Phase 3) with a single monotonic generation token checked after every async gap, mirroring existing `_offlineLoadGeneration` and `_messageHistoryGeneration`. |
| **Notification storm or dropped UI updates** | Forwarding sub-coordinator notifications through the facade could either double-notify or miss an update if a listener isn't wired. | Keep the existing 50 ms coalesced `markNotifyDirty()` on the facade during Phases 1–8; assert notification counts in `list_scroll_perf_test.dart` and `map_rebuild_scope_test.dart`. |
| **Timer / subscription leaks on `dispose()`** | Moving timers across classes risks orphaned periodic timers in tests or app teardown. | Require every coordinator to implement `dispose()` and add a unit test per extracted coordinator verifying clean disposal with no pending timers. |
| **Test breakage across 146 test files** | Existing widget tests subclass `MeshCoreConnector` or call `@visibleForTesting` helpers (`handleFrameForTest`, `reviewRadioFactoryForTest`). | Preserve public getters/methods and existing `@visibleForTesting` entry points on the `MeshCoreConnector` facade throughout Phases 1–8; avoid breaking re-exported types from `meshcore_connector.dart`. |
| **Circular imports** | Domain coordinators tempting direct imports of sibling coordinators or `MeshCoreConnector`. | Enforce acyclic imports in code review (and optionally a lightweight `test/connector/connector_architecture_test.dart` import-graph check). |

### 5.2 Unit & Widget Test Seams Unlocked

As each phase lands, new unit-test seams open up without requiring a full `MeshCoreConnector` or `PrefsManager` bootstrap:
- **Phase 1:** Pure Dart unit tests for `RfPacketPipeline` (channel decryption, transport-region matching, malformed packets) and airtime/timeout physics.
- **Phase 2:** `DeviceStateStore` unit tests with fake `FrameSender` and fake clock covering low-battery debounce streaks, polling start/stop, radio stats history, and clean `dispose()`.
- **Phase 4–5:** Isolated `ContactDirectoryStore` and `ChannelDirectoryStore` tests covering stall watchdogs, slot-swap storage migration, contact eviction at `maxDiscoveredContacts`, and path lock serialization.
- **Phase 6–7:** Isolated `ChannelMessageCoordinator` and `DirectMessageCoordinator` tests covering offline FIFO queue timeouts, unknown-sender replay, two-packet DM fragments, hop-shortfall resends, and filter verdicts without booting BLE/USB/TCP.
- **Phase 8:** `TransportSessionController` tests using mock transport adapters for reconnect backoff, connect-generation superseding, and teardown races.
- **Phase 9:** Widget rebuild-count assertions extending [`test/screens/list_scroll_perf_test.dart`](../test/screens/list_scroll_perf_test.dart) and [`test/screens/map_rebuild_scope_test.dart`](../test/screens/map_rebuild_scope_test.dart) to prove that unrelated domain updates trigger `0` rebuilds on unaffected screens.

### 5.3 Hardware & Platform Verification Plan

Per [CONTRIBUTING.md](../CONTRIBUTING.md), automated CI builds and unit tests **do not prove BLE/USB/TCP/radio interoperability**. Every PR must explicitly document what platforms/hardware were tested and what remains untested:

| Phase | Automated Checks (Required on Every PR) | Real Hardware / Platform Verification Required |
|---|---|---|
| **Phase 1** | `dart format`, `flutter analyze --fatal-infos --fatal-warnings`, `flutter test` | None required (pure Dart helpers, no I/O changes) |
| **Phases 2–3** | Automated CI + `offline_state_test`, `radio_stats_feed_test` | Smoke test with 1 real companion radio (connect, `SELF_INFO`, battery/stats polling, disconnect → offline read-only mode → reconnect) |
| **Phases 4–7** | Automated CI + domain & screen tests | Live MeshCore companion radio over BLE or USB: full & incremental contact sync, channel sync with multiple slots, region-scoped channel send, DM send/ACK/retry, offline queued-message drain after reconnect, advert & image reception |
| **Phase 8** | Automated CI + transport/reconnect tests | **Full transport matrix before merge:** BLE on Android, iOS, Linux (BlueZ pairing + disconnect/reconnect), macOS, and Web Bluetooth; USB Serial on desktop + Web Serial; TCP socket connect + drop/auto-reconnect; Review Mode smoke test |
| **Phase 9** | Automated CI + `list_scroll_perf_test`, `map_rebuild_scope_test` | `flutter run --profile` DevTools frame-time check on a physical phone with a populated radio (contacts + channels + incoming traffic) per [`documentation/performance-profiling.md`](performance-profiling.md#long-chat-contact-and-channel-lists) |

---

## 6. Open Questions for Maintainers

Maintainer feedback on these decisions is needed before Phase 1 code begins:

1. **Facade permanence vs. `MultiProvider` exposure:** Should `MeshCoreConnector` remain the sole `Provider` entry point (exposing sub-stores as getters such as `connector.contacts`, `connector.channels`, `connector.device` alongside compatibility forwarding getters), or should sub-stores eventually be registered directly in `MultiProvider` in [`lib/main.dart`](../lib/main.dart)?
   - *Recommendation:* Keep `MeshCoreConnector` as the single `MultiProvider` root through Phases 1–8 and expose sub-coordinators as typed getters (`connector.deviceState`, `connector.contactDirectory`, etc.) so screens can opt into `ListenableBuilder` / scoped `ChangeNotifierProvider.value` without bloating `main.dart`'s constructor signature prematurely.
2. **Scoped notification mechanism:** For Phase 9 narrow rebuilds, do maintainers prefer:
   - (a) Sub-`ChangeNotifier` stores (matching existing `HeardRepeaters`),
   - (b) `ValueNotifier` slices for hot scalars/lists (matching existing `radioStatsNotifier`), or
   - (c) Keeping `ChangeNotifier` on `MeshCoreConnector` only and standardizing on `context.select` / `Selector` in screens?
   - *Recommendation:* Sub-`ChangeNotifier` stores for cohesive domains + `ValueNotifier` for high-frequency scalars (`radioStatsNotifier`, sync progress, connection state), eliminating selector evaluation overhead on every unrelated flush.
3. **File layout under `lib/connector/`:** Flat files under `lib/connector/` (matching existing `meshcore_connector_usb.dart`, `meshcore_connector_tcp.dart`, `pending_command_replies.dart`, `raw_packet.dart`) vs. subdirectories (e.g., `lib/connector/transport/`, `lib/connector/state/`)?
   - *Recommendation:* Flat under `lib/connector/` initially to keep imports simple and consistent with existing sibling files; revisit subdirectories only if the directory exceeds ~20 files.
4. **Raw `receivedFrames` broadcast stream:** 18 files (mostly repeater, trace, telemetry, and neighbors screens) listen directly to `connector.receivedFrames`. Should `receivedFrames` remain the permanent extension point for request/response workflows, or should `FrameRouter` also expose typed push streams in the future?
   - *Recommendation:* Keep `receivedFrames` unchanged as a stable public contract; typed streams are unnecessary unless a concrete consumer needs them in 3+ places (`AGENTS.md`).
5. **Service wiring (`initialize(...)` vs. constructor injection):** `MeshCoreConnector.initialize(...)` currently injects 10 services and 4 image callbacks after construction in `lib/main.dart`. Should extracted coordinators take their required dependencies via constructor parameters (wired in `MeshCoreConnector.initialize(...)` or directly in `main.dart`)?
   - *Recommendation:* Constructor injection on each extracted coordinator (keeping `MeshCoreConnector.initialize(...)` intact during migration so `main.dart` and existing tests do not churn).
6. **Sequencing relative to active PRs:** Are there any other in-flight branches or planned firmware-protocol features targeting `lib/connector/meshcore_connector.dart` beyond PRs `#834`, `#836`, `#838`, `#839`, `#842`, and `#843` that Phase 1 should wait for?
