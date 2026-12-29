---
name: uas-check-suite
description: "Run the full UAS config, image, manifest, and Markdown link validator."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Quality & Policy"
  repo: "jimedranddotorg/uas"
---

# Uas Check Suite

Run the full UAS config, image, manifest, and Markdown link validator.

## Source of Truth

- `scripts/uas-check`

## When to Use

Use before every commit or PR in UAS.

## Procedure

1. Run `./scripts/uas-check`.

## Verification

Confirm `UAS check passed` with 0 failures.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
