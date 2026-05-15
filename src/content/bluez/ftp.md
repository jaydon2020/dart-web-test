---
title: "File Transfer Profile (FTP)"
description: >-
  Verification notes for browsing and transferring files over Bluetooth OBEX in
  the AGL Bluetooth integration project.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-109
revision: Draft
---

FTP supports browsing folders and transferring files over OBEX.
The first project pass should decide whether this profile is required,
optional, or out of scope for the target AGL image.

## Verification focus

- Whether the target image exposes or consumes FTP over OBEX.
- Folder listing and navigation behavior.
- File download and upload behavior.
- Permission prompts and storage destination rules.
- Cancellation and error handling for missing files or denied access.

## Suggested tools

- `obexctl`
- `btmon`
- Peer phone or workstation with FTP support
- File-system inspection on the target image

## Record checklist

| Field | Notes |
| --- | --- |
| Scope decision | Required, optional, compatibility-only, or out of scope. |
| Peer device | Device and application used for browsing or transfer. |
| File operation | List, get, put, delete, or cancel. |
| Expected result | Operation succeeds or fails with the expected error. |
| Observed result | Actual OBEX and file-system state. |
| Logs | Attach `obexctl`, file listing, and `btmon` trace. |

## Open notes

If FTP is out of scope, keep a short rationale here so future readers know the
decision was intentional.
