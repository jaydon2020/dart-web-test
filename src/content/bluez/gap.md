---
title: "Generic Access Profile (GAP)"
description: >-
  Verification notes for discovery, pairing, bonding, and connection behavior
  in the AGL Bluetooth integration project.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-101
revision: Draft
---

GAP is the base profile that makes Bluetooth devices visible to each other.
For AGL, it is the entry point for adapter setup, device discovery, pairing,
bonding, trust, and reconnect behavior.

## Verification focus

- Adapter power, discoverable, pairable, and alias state.
- Scan start and stop behavior from the system UI or `bluetoothctl`.
- Pairing flows for just works, PIN, passkey, and confirmation prompts.
- Bond persistence after Bluetooth service restart and system reboot.
- Reconnect behavior for trusted devices.

## Suggested tools

- `bluetoothctl`
- `btmon`
- BlueZ D-Bus adapter and device objects

## Record checklist

| Field | Notes |
| --- | --- |
| Peer device | Phone, headset, keyboard, or test peripheral model. |
| Adapter state | Powered, discoverable, pairable, and current alias. |
| Pairing method | Just works, PIN, passkey, confirmation, or numeric compare. |
| Expected result | Device is paired, bonded, trusted, and visible in BlueZ state. |
| Observed result | Actual state from `bluetoothctl info` and D-Bus properties. |
| Logs | Attach `btmon` trace and Bluetooth service logs. |

## Open notes

Track whether AGL exposes every required pairing prompt clearly enough for an
in-vehicle user flow.
