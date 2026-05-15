---
title: "Device ID Profile (DID)"
description: >-
  Verification notes for Bluetooth device identification data used for
  diagnostics and compatibility checks.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-114
revision: Draft
---

DID exposes identifying information about a Bluetooth device, such as vendor,
product, version, and source fields.
It is useful for diagnostics, compatibility notes, and deciding whether
device-specific behavior is expected.

## Verification focus

- DID record visibility after pairing or service discovery.
- Vendor, product, version, and source values.
- Consistency between BlueZ state, SDP records, and peer documentation.
- Behavior when the peer does not expose DID data.
- Whether the AGL UI or service layer needs this information.

## Suggested tools

- `bluetoothctl`
- `btmon`
- BlueZ D-Bus device properties
- SDP inspection tools when available

## Record checklist

| Field | Notes |
| --- | --- |
| Peer device | Device model and firmware version. |
| DID fields | Vendor, product, version, and source values. |
| Expected result | Identification data matches the peer documentation. |
| Observed result | Actual BlueZ and SDP values. |
| Consumer | Service or UI that uses the identification data. |
| Logs | Attach command output and relevant trace snippets. |

## Open notes

If DID is absent, record whether the rest of the profile behavior still works
without device-identification metadata.
