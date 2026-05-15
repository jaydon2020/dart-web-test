---
title: "Headset Profile (HSP)"
description: >-
  Verification notes for classic Bluetooth headset compatibility in the AGL
  Bluetooth integration project.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-107
revision: Draft
---

HSP is an older headset-oriented profile.
It can still be useful as a compatibility reference for simple voice devices
even when HFP is the preferred automotive calling path.

## Verification focus

- Pairing and connection with a headset that exposes HSP.
- Audio gateway and headset role expectations for the target image.
- Speaker and microphone route availability.
- Button event behavior if the headset exposes a control button.
- Fallback behavior when a device supports both HSP and HFP.

## Suggested tools

- `bluetoothctl`
- `btmon`
- Telephony or audio routing service logs
- A known HSP-capable headset

## Record checklist

| Field | Notes |
| --- | --- |
| Peer device | Headset model and supported profiles. |
| Preferred profile | HSP, HFP, or automatic fallback behavior. |
| Audio path | Capture and playback route used by AGL. |
| Expected result | Headset connects and voice audio is routed correctly. |
| Observed result | Actual profile, route, and headset behavior. |
| Logs | Attach `btmon` and audio-service logs. |

## Open notes

Mark this profile as compatibility-focused if the GSoC project scope prefers
HFP for production call behavior.
