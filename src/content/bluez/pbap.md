---
title: "Phone Book Access Profile (PBAP)"
description: >-
  Verification notes for phone book and call history access from a paired phone
  through BlueZ and OBEX.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-110
revision: Draft
---

PBAP allows an automotive system to access contacts and call history from a
paired phone.
This profile matters for caller identity, contact browsing, and voice-call
workflows.

## Verification focus

- Phone authorization prompts for contact and call-history access.
- Phone book listing and vCard retrieval.
- Incoming, outgoing, and missed call history access if supported.
- Incremental sync or repeated pull behavior.
- Privacy behavior when permissions are revoked on the phone.

## Suggested tools

- `obexctl`
- `bluetoothctl`
- `btmon`
- Phone with known contacts and call history

## Record checklist

| Field | Notes |
| --- | --- |
| Peer phone | Model, OS version, and permission state. |
| Data set | Contacts, incoming calls, outgoing calls, or missed calls. |
| Expected result | Expected entries and fields are retrievable. |
| Observed result | Actual vCard or phone book output. |
| Privacy state | Permission accepted, denied, or revoked. |
| Logs | Attach OBEX transcript and HCI trace. |

## Open notes

Avoid storing real contact details in public logs; anonymize names and numbers
before publishing weekly notes.
