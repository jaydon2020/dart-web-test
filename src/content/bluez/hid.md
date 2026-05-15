---
title: "Human Interface Device Profile (HID)"
description: >-
  Verification notes for classic Bluetooth keyboards, pointing devices, and
  controllers in the AGL Bluetooth integration project.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-113
revision: Draft
---

HID supports classic Bluetooth input devices such as keyboards, pointing
devices, game controllers, and simple remotes.
This page keeps classic HID test results separate from BLE HOGP results.

## Verification focus

- Pairing, bonding, and reconnect with classic HID devices.
- Linux input device creation and removal.
- Key, pointer, button, or controller event mapping.
- Wake, suspend, and reconnect behavior if supported.
- Behavior when both HID and HOGP variants of a device are available.

## Suggested tools

- `bluetoothctl`
- `btmon`
- `evtest` or another Linux input-event viewer
- Input service or compositor logs

## Record checklist

| Field | Notes |
| --- | --- |
| Peer device | Keyboard, mouse, controller, or remote model. |
| Input node | Linux input path or service receiving events. |
| Test action | Key, pointer, button, or controller input. |
| Expected result | Input event appears with the expected code. |
| Observed result | Actual event stream and BlueZ state. |
| Logs | Attach input output, `btmon`, and service logs. |

## Open notes

Record any keymap differences because they can look like Bluetooth defects when
the connection path is actually healthy.
