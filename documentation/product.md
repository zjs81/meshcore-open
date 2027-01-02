# Product Reference

Who MeshCore Open is for and what it must keep true. Read it before you design something new; [design.md](design.md) then says how to build it. Everything here comes from the guides in this folder, the README and the code. Change it in the same pull request when one of them changes.

## Platform

Android, iOS, Linux, Windows, macOS and web, from one Flutter code base with Material widgets. The [platform table](../README.md#platform-support) says what works where.

## Users

- **People who write over the mesh.** They send direct messages and talk on channels, often outdoors and without internet. Many users are older, so text must be readable first ([design.md](design.md#1-principles)).
- **People who look after repeaters and rooms.** They read status, telemetry and neighbors, change settings and use the CLI, sometimes for a node that is hard to reach on foot.
- **People who explore the network.** They look at maps, paths, line of sight and radio statistics.

One person can be all three. Writing messages is the first tab, so it comes first when two needs compete for space.

## Purpose

An open-source client for MeshCore companion radios over Bluetooth, USB and TCP. It works when:

- a message can be written, sent and followed without knowing how the mesh works,
- the state of a message is what the radio reported; "failed" only means that no confirmation arrived in time,
- chats, contacts and channels of the last radio stay readable when none is connected ([offline mode](offline-mode.md)),
- radio messaging needs no internet ([what does](README.md#what-needs-internet)).

## Constraints

- **Airtime is shared and slow.** Everybody nearby uses the same channel, and a message holds at most 160 bytes. A feature that sends says so, and nothing sends often or in the background without the user's choice.
- **The radio is the source of truth** for contacts, channels and radio settings. A change counts as saved once the radio has confirmed it.
- **Radios, firmware versions and platforms differ.** A feature that is missing says why instead of failing.
- **Older radios and other apps stay compatible.** Protocol changes are described in [ble-protocol.md](ble-protocol.md).
- **Privacy:** translation, image decoding and the message filter run on the device. Uploads to the network map are opt-in. See the [privacy policy](../docs/PRIVACY_POLICY.md).
- **19 languages.** A text has to work when it is twice as long.

## Words

Use the words that are already in the app: radio (the device you connect to), contact, channel, room, repeater, hop, path, region, advert. Explain a technical value in one short sentence where it can be changed. The CLI, logs and packet lists may be technical.

## Principles

1. Show what is known and say when something isn't. "Sent" and "delivered" are different things.
2. Ask before something is deleted or a node could become unreachable.
3. Keep the main screens usable offline and read-only.
4. Put rare and technical things one level deeper, don't remove them.
5. Nothing is understood from colour alone, and nothing clips at a large text size.

## Not decided

- How far the app should go for people who have never used MeshCore.
- Which features should stay out.
