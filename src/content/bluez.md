---
title: "Verify functionality of BlueZ stack"
description: >-
  Profile-oriented verification notes for the BlueZ Bluetooth stack in the AGL
  Bluetooth integration project.
layout: journey
section: Guide
updated: 2026-05-15
docId: AGL-BT-100
revision: Draft
---

In the Automotive Grade Linux Bluetooth integration project, BlueZ behavior is
verified through sample tools, D-Bus state, profile-specific peer devices, and
controller traces.
The first pass focuses on whether each profile can be discovered, connected,
exercised, and explained clearly.

| Sample tool or service | Profiles exercised |
| --- | --- |
| `bluetoothctl` | [GAP](/bluez/gap/), [GATT](/bluez/gatt/), pairing, discovery, adapter state |
| `btmon` | HCI traces for every profile test |
| `obexctl` | [OPP](/bluez/opp/), [FTP](/bluez/ftp/), [PBAP](/bluez/pbap/), [MAP](/bluez/map/) |
| `ofono` or telephony service | [HFP](/bluez/hfp/), [HSP](/bluez/hsp/) |
| PipeWire or audio service | [A2DP](/bluez/a2dp/), [AVRCP](/bluez/avrcp/) |
| HID input tools | [HID](/bluez/hid/), [HOGP](/bluez/hogp/) |

## Bluetooth profiles in the BlueZ stack

Use this section as the project checklist.
Each profile entry should eventually include the test device, command flow,
expected result, observed result, and log references.

<div class="profile-link-grid">
  <a class="profile-link-card" href="/bluez/gap/">
    <span>GAP</span>
    <strong>Generic Access Profile</strong>
    <small>Discovery, pairing, bonding, and reconnect behavior.</small>
  </a>
  <a class="profile-link-card" href="/bluez/gatt/">
    <span>GATT</span>
    <strong>Generic Attribute Profile</strong>
    <small>BLE services, characteristics, reads, writes, and notifications.</small>
  </a>
  <a class="profile-link-card" href="/bluez/hogp/">
    <span>HOGP</span>
    <strong>Human Interface Device over GATT Profile</strong>
    <small>BLE keyboards, remotes, buttons, and input reports.</small>
  </a>
  <a class="profile-link-card" href="/bluez/a2dp/">
    <span>A2DP</span>
    <strong>Advanced Audio Distribution Profile</strong>
    <small>Media audio streaming and audio transport state.</small>
  </a>
  <a class="profile-link-card" href="/bluez/avrcp/">
    <span>AVRCP</span>
    <strong>Audio/Video Remote Control Profile</strong>
    <small>Media controls, metadata, and player state.</small>
  </a>
  <a class="profile-link-card" href="/bluez/hfp/">
    <span>HFP</span>
    <strong>Hands-Free Profile</strong>
    <small>Hands-free calling, voice audio, and call state.</small>
  </a>
  <a class="profile-link-card" href="/bluez/hsp/">
    <span>HSP</span>
    <strong>Headset Profile</strong>
    <small>Classic headset compatibility and voice routing.</small>
  </a>
  <a class="profile-link-card" href="/bluez/opp/">
    <span>OPP</span>
    <strong>Object Push Profile</strong>
    <small>Small object transfer through OBEX.</small>
  </a>
  <a class="profile-link-card" href="/bluez/ftp/">
    <span>FTP</span>
    <strong>File Transfer Profile</strong>
    <small>OBEX folder browsing and file transfer scope.</small>
  </a>
  <a class="profile-link-card" href="/bluez/pbap/">
    <span>PBAP</span>
    <strong>Phone Book Access Profile</strong>
    <small>Contacts, call history, and phone permission behavior.</small>
  </a>
  <a class="profile-link-card" href="/bluez/map/">
    <span>MAP</span>
    <strong>Message Access Profile</strong>
    <small>Message listing, retrieval, notification, and privacy.</small>
  </a>
  <a class="profile-link-card" href="/bluez/pan/">
    <span>PAN</span>
    <strong>Personal Area Networking Profile</strong>
    <small>IP networking and tethering-style Bluetooth behavior.</small>
  </a>
  <a class="profile-link-card" href="/bluez/hid/">
    <span>HID</span>
    <strong>Human Interface Device Profile</strong>
    <small>Classic keyboards, pointing devices, and controllers.</small>
  </a>
  <a class="profile-link-card" href="/bluez/did/">
    <span>DID</span>
    <strong>Device ID Profile</strong>
    <small>Vendor, product, version, and diagnostic identity data.</small>
  </a>
</div>

## Verification record template

| Field | Value |
| --- | --- |
| Profile | |
| Peer device | |
| AGL image | |
| Commands | |
| Expected result | |
| Actual result | |
| Logs | |
| Follow-up | |
