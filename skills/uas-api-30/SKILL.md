---
name: uas-api-30
description: "Configure and stage UAS builds for API 30 (Android 11 R, HIDL, lineage-18.1)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Tiers"
  repo: "jimedranddotorg/uas"
---

# Uas Api 30

Configure and stage UAS builds for API 30 (Android 11 R, HIDL, lineage-18.1).

## Source of Truth

- `api-30/compat.conf`
- `api-30/Android.bp`

## When to Use

Use when targeting Android 11 R (32+64-bit, `Android.bp`).

## Procedure

1. Inspect `api-30/compat.conf` and `api-30/Android.bp`.
2. Run `./scripts/uas-build --api 30 --flavor vanilla-foss --target pc --dry-run`.
3. Stage one step at a time if disk space is limited.

## Verification

Run `./scripts/uas-build --api 30 --dry-run` and `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
