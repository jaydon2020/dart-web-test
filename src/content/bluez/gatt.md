---
title: "Generic Attribute Profile (GATT)"
description: >-
  Verification notes for BLE service discovery, characteristic access, and
  notification behavior through BlueZ.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-102
revision: Draft
---

GATT defines the service and characteristic model used by Bluetooth Low Energy
devices.
In this project, GATT tests prove that AGL can discover services, inspect
characteristics, and handle reads, writes, and notifications predictably.

## Verification focus

- Primary service discovery after pairing or direct connection.
- Characteristic read and write behavior for supported properties.
- Notification and indication subscription behavior.
- D-Bus object lifecycle when the peripheral disconnects.
- Error handling for unavailable services or permission-gated attributes.

## Suggested tools

- `bluetoothctl`
- `btmon`
- D-Bus inspection with `busctl` or `gdbus`
- BLE peripheral or phone test application

## Record checklist

| Field | Notes |
| --- | --- |
| Peer device | BLE device name, firmware, and exposed services. |
| Services | UUIDs discovered through BlueZ. |
| Characteristics | Read, write, notify, or indicate properties tested. |
| Expected result | Values and events match the peripheral specification. |
| Observed result | D-Bus state and command output. |
| Logs | Attach command transcript and HCI trace. |

## Open notes

Keep a separate list of services that are project-specific so generic GATT
behavior does not get mixed with application protocol testing.
