# AGL Bluetooth Integration Docs

This repository builds Jaydon's GSoC 2026 documentation site for Automotive
Grade Linux Bluetooth Integration.

The site is intentionally static so it can be deployed to GitHub Pages.
It includes a standalone home page, a dark docs view with sidenav, weekly
journal pages, BlueZ profile notes, and local client-side search generated at
build time.

## Commands

```bash
dart pub get
dart run journey_site serve
dart run journey_site build --site-url https://example.github.io/example --base-path /example/
dart run journey_site check-all
```

## Content

Markdown pages live in `src/content`.
Weekly updates live under `src/content/journal`.
The BlueZ verification page lives at `src/content/bluez.md`.

Journal pages use this front matter:

```yaml
---
title: "Week 00: Community bonding"
description: "Planning notes before coding starts."
publishDate: 2026-05-15
week: "00"
layout: journal
---
```

