---
name: uas-api-29
description: "Configure and stage UAS builds for API 29 (Android 10 Q, HIDL, lineage-17.1)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Tiers"
  repo: "jimedranddotorg/uas"
---

# Uas Api 29

Configure and stage UAS builds for API 29 (Android 10 Q, HIDL, lineage-17.1).

## Source of Truth

- `api-29/compat.conf`
- `api-29/Android.bp`

## When to Use

Use when targeting Android 10 Q (32+64-bit, `Android.bp`).

## Procedure

1. Inspect `api-29/compat.conf` and `api-29/Android.bp`.
2. Run `./scripts/uas-build --api 29 --flavor vanilla-foss --target pc --dry-run`.
3. Stage one step at a time if disk space is limited.

## Verification

Run `./scripts/uas-build --api 29 --dry-run` and `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
