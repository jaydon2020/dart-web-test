---
title: "Advanced Audio Distribution Profile (A2DP)"
description: >-
  Verification notes for Bluetooth media audio streaming with BlueZ and the AGL
  audio stack.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-104
revision: Draft
---

A2DP carries high-quality media audio between a source and a sink.
For AGL, it is the core Bluetooth profile behind music playback and audio
stream routing.

## Verification focus

- Device pairing and connection as the intended source or sink role.
- Audio endpoint registration from the active audio service.
- Codec negotiation and transport state changes.
- Playback start, pause, resume, and disconnect recovery.
- Routing behavior through PipeWire or the configured AGL audio stack.

## Suggested tools

- `bluetoothctl`
- `btmon`
- PipeWire, WirePlumber, or AGL audio service tools
- Phone or Bluetooth audio test source

## Record checklist

| Field | Notes |
| --- | --- |
| Peer device | Phone, media player, headset, or speaker model. |
| Role | Source, sink, or both if supported. |
| Codec | SBC, AAC, aptX, LDAC, or other negotiated codec if visible. |
| Expected result | Stable media audio on the expected output path. |
| Observed result | Actual transport state, route, and audible behavior. |
| Logs | Attach `btmon`, audio-service logs, and command transcript. |

## Open notes

Record any audio glitch separately from Bluetooth connection failures so the
handoff between BlueZ and the audio stack stays clear.
