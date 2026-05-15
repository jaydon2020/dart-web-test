---
title: "Message Access Profile (MAP)"
description: >-
  Verification notes for Bluetooth message listing, notification, and content
  access from a paired phone.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-111
revision: Draft
---

MAP provides access to message listings and message content from a paired
device.
For AGL, this profile should be handled carefully because message access
involves user privacy and phone-side permission prompts.

## Verification focus

- Phone permission prompt and user consent behavior.
- Folder listing for inbox, sent, deleted, or other message stores.
- Message listing, message retrieval, and notification registration.
- Behavior when permissions are denied or revoked.
- Redaction rules for public project notes and traces.

## Suggested tools

- `obexctl`
- `bluetoothctl`
- `btmon`
- Phone with a controlled test message set

## Record checklist

| Field | Notes |
| --- | --- |
| Peer phone | Model, OS version, and messaging application. |
| Permission state | Accepted, denied, revoked, or not prompted. |
| Operation | List folders, list messages, retrieve message, or notify. |
| Expected result | Only authorized message data is visible. |
| Observed result | Actual OBEX output and BlueZ state. |
| Logs | Attach sanitized OBEX transcript and HCI trace. |

## Open notes

Use synthetic messages for tests whenever possible, and sanitize message bodies
before adding results to the public journey site.
