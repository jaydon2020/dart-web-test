---
title: "Object Push Profile (OPP)"
description: >-
  Verification notes for sending and receiving small objects over Bluetooth
  OBEX in AGL.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-108
revision: Draft
---

OPP transfers small objects such as contact cards, calendar items, and files
over OBEX.
For AGL, it is useful for validating basic object exchange behavior without
mixing in phone book or message semantics.

## Verification focus

- OBEX service availability and authorization prompts.
- Sending an object from AGL to a peer device.
- Receiving an object from a peer device into the expected directory.
- File naming, MIME type, size, and cancellation behavior.
- Permission and privacy behavior for incoming transfers.

## Suggested tools

- `obexctl`
- `bluetoothctl`
- `btmon`
- Phone or workstation with OBEX support

## Record checklist

| Field | Notes |
| --- | --- |
| Peer device | Device used as sender or receiver. |
| Object type | vCard, image, text file, or another payload. |
| Direction | AGL to peer, peer to AGL, or both. |
| Expected result | Transfer completes and object is stored correctly. |
| Observed result | Actual transfer state and file result. |
| Logs | Attach `obexctl` transcript and `btmon` trace. |

## Open notes

Record the user-facing authorization flow because object transfer can expose
private data.
