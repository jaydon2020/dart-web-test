# AGENTS.md

This repository contains Jaydon's GSoC 2026 Automotive Grade Linux Bluetooth
Integration documentation site.
It is a static Jaspr Content site with a small Dart CLI wrapper.

## Project structure

- `src/content/`: Markdown pages for the site.
- `src/content/journal/`: Weekly GSoC journal entries.
- `src/data/`: Site metadata.
- `site/`: Jaspr and Jaspr Content implementation.
- `tool/journey_site/`: CLI for serving, building, and checking the site.

## Common commands

```bash
dart pub get
dart run journey_site serve
dart run journey_site build --site-url https://example.github.io/example --base-path /example/
dart run journey_site check-all
```

## Content guidelines

Use semantic line breaks in Markdown and keep lines near 80 characters.
Prefer short weekly updates with clear headings, dates, and links to work.

## Coding guidelines

Follow Effective Dart and the existing local style.

