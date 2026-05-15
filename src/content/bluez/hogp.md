---
title: "Human Interface Device over GATT Profile (HOGP)"
description: >-
  Verification notes for Bluetooth Low Energy input devices that expose HID
  behavior through GATT.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-103
revision: Draft
---

HOGP lets Bluetooth Low Energy keyboards, remotes, buttons, and similar input
devices expose HID reports through GATT.
For AGL, this page tracks whether those devices can pair and generate usable
input events.

## Verification focus

- Pairing and bonding with a BLE HID device.
- HID service and report characteristic discovery.
- Input events reaching the expected Linux input device.
- Reconnect behavior after suspend, service restart, or reboot.
- Latency or dropped input during repeated button and key tests.

## Suggested tools

- `bluetoothctl`
- `btmon`
- `evtest` or another Linux input-event viewer
- BlueZ D-Bus device and GATT objects

## Record checklist

| Field | Notes |
| --- | --- |
| Peer device | Keyboard, remote, controller, or button device. |
| Input path | Linux input node or AGL service receiving the event. |
| Test action | Key press, button press, pointer movement, or wake event. |
| Expected result | Input event appears with the expected code and timing. |
| Observed result | Actual event stream and BlueZ state. |
| Logs | Attach `btmon`, input-event output, and service logs. |

## Open notes

Separate HOGP test results from classic HID results because their pairing and
transport paths are different.
