---
title: "Audio/Video Remote Control Profile (AVRCP)"
description: >-
  Verification notes for Bluetooth media control and metadata behavior through
  BlueZ.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-105
revision: Draft
---

AVRCP provides media control behavior such as play, pause, next, previous, and
track metadata.
It is usually tested with A2DP because users expect media audio and media
control to work together.

## Verification focus

- Media player object discovery over BlueZ D-Bus.
- Play, pause, next, previous, and stop commands.
- Metadata updates for title, artist, album, duration, and position.
- Volume or absolute-volume behavior when available.
- Recovery when the media player changes on the phone.

## Suggested tools

- `bluetoothctl`
- `btmon`
- BlueZ media D-Bus objects
- Phone media player with known tracks

## Record checklist

| Field | Notes |
| --- | --- |
| Peer device | Phone and media application under test. |
| Commands | Controls sent from AGL or from the peer device. |
| Metadata | Track fields expected and observed. |
| Expected result | Control action and metadata update appear correctly. |
| Observed result | Actual D-Bus player state and UI behavior. |
| Logs | Attach `btmon`, D-Bus state, and media-service logs. |

## Open notes

Keep AVRCP notes paired with the matching A2DP run when the same defect affects
both media control and media audio.
