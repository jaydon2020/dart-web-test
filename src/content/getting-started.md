---
title: "Getting started"
description: >-
  A short setup path for collecting Bluetooth state from an Automotive Grade
  Linux target.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-010
revision: Draft
---

## Setup checklist

- Boot the target image and confirm the Bluetooth controller is visible.
- Start the Bluetooth service and check that the adapter is powered.
- Keep `btmon` running during profile tests.
- Pair a phone, headset, keyboard, or test peripheral depending on the profile.
- Capture the command, result, log excerpt, and follow-up decision.

## Useful commands

```bash
bluetoothctl show
bluetoothctl devices
bluetoothctl info <device-address>
btmon
```

## Documentation habit

Each test note should record the target image, hardware, profile, peer device,
commands, expected result, actual result, and the next action.

