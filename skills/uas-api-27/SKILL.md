---
name: uas-api-27
description: "Configure and stage UAS builds for API 27 (Android 8.1 Oreo, HIDL, lineage-15.1)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Tiers"
  repo: "jimedranddotorg/uas"
---

# Uas Api 27

Configure and stage UAS builds for API 27 (Android 8.1 Oreo, HIDL, lineage-15.1).

## Source of Truth

- `api-27/compat.conf`
- `api-27/Android.mk`

## When to Use

Use when targeting Android 8.1 Oreo (32+64-bit, `Android.mk + Android.bp`).

## Procedure

1. Inspect `api-27/compat.conf` and `api-27/Android.mk`.
2. Run `./scripts/uas-build --api 27 --flavor vanilla-foss --target pc --dry-run`.
3. Stage one step at a time if disk space is limited.

## Verification

Run `./scripts/uas-build --api 27 --dry-run` and `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
