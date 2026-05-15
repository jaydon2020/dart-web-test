---
title: "Personal Area Networking Profile (PAN)"
description: >-
  Verification notes for IP networking over Bluetooth in the AGL Bluetooth
  integration project.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-112
revision: Draft
---

PAN provides IP networking over Bluetooth.
For AGL, this profile can validate tethering-style behavior or local
Bluetooth-network use cases if they are part of the target image.

## Verification focus

- Whether the image supports PAN user, group ad-hoc network, or network access
  point roles.
- Network interface creation and teardown.
- IP address assignment, routing, and DNS behavior.
- Connectivity tests to the peer and beyond the peer if tethering is enabled.
- Recovery after disconnect, suspend, or Bluetooth service restart.

## Suggested tools

- `bluetoothctl`
- `btmon`
- `ip`, `ping`, and route inspection tools
- Peer phone or workstation with PAN support

## Record checklist

| Field | Notes |
| --- | --- |
| Role | PANU, GN, NAP, or unsupported. |
| Peer device | Phone or workstation network role. |
| Interface | Network interface created on AGL. |
| Expected result | Interface comes up and reaches the expected network. |
| Observed result | Actual address, route, and connectivity behavior. |
| Logs | Attach `btmon`, network state, and service logs. |

## Open notes

State clearly whether PAN is a required feature or a compatibility check for
the GSoC project.
