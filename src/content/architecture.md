---
title: "Architecture"
description: >-
  Working map of the Bluetooth integration layers from application behavior to
  BlueZ and the controller.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-020
revision: Draft
---

## Integration layers

The project treats Bluetooth as a stack of observable layers.
Application behavior sits above profile services, BlueZ exposes those services
over D-Bus, and the controller traffic can be inspected with monitoring tools.

## Working model

| Layer | Responsibility | Notes to collect |
| --- | --- | --- |
| AGL application | User-facing pairing, media, phone, and data flows | UI state and service calls |
| Middleware | Audio, telephony, and data service integration | Service ownership and routing |
| BlueZ | Adapter, device, profile, and GATT management | D-Bus state and profile events |
| Kernel/controller | HCI transport and Bluetooth controller behavior | `btmon` traces and errors |

## Open questions

- Which profiles are required for the target AGL demo?
- Which services own media routing and hands-free behavior?
- What logs are needed to make failures reproducible?

