# Jaydon's GSoC 2026 Journey

This repository builds a compact Jaspr Content site for documenting
Jaydon's Google Summer of Code 2026 journey.

The site is intentionally static so it can be deployed to GitHub Pages.
It includes a docs-style sidenav, weekly journal pages, and local
client-side search generated at build time.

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

Journal pages use this front matter:

```yaml
---
title: "Week 00: Community bonding"
description: "Planning notes before coding starts."
publishDate: 2026-05-14
week: "00"
layout: journal
---
```
