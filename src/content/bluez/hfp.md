---
title: "Hands-Free Profile (HFP)"
description: >-
  Verification notes for hands-free calling, call state, and Bluetooth voice
  audio routing in AGL.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-106
revision: Draft
---

HFP supports hands-free calling behavior between the vehicle system and a phone.
For AGL, it is the main profile for call setup, call status, microphone input,
speaker output, and wideband speech when supported.

## Verification focus

- Phone pairing and HFP service connection.
- Incoming, outgoing, active, held, and ended call states.
- Microphone capture and speaker route through the audio stack.
- Caller identity and signal or battery indicators if exposed.
- Recovery after call hangup, phone disconnect, or Bluetooth restart.

## Suggested tools

- `bluetoothctl`
- `btmon`
- `ofono` or the selected telephony service
- PipeWire or AGL audio service logs

## Record checklist

| Field | Notes |
| --- | --- |
| Peer device | Phone model, OS version, and carrier state if relevant. |
| Call scenario | Incoming, outgoing, answer, reject, hold, or hangup. |
| Audio path | Microphone source and speaker sink used by AGL. |
| Expected result | Correct call state and bidirectional voice audio. |
| Observed result | Actual telephony state and audio behavior. |
| Logs | Attach `btmon`, telephony logs, and audio logs. |

## Open notes

Document whether the target image uses HFP Audio Gateway behavior, Hands-Free
Unit behavior, or both.
