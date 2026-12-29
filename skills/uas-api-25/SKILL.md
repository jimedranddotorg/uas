---
name: uas-api-25
description: "Configure and stage UAS builds for API 25 (Android 7.1.2 Nougat, HAL1, lineage-14.1)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Tiers"
  repo: "jimedranddotorg/uas"
---

# Uas Api 25

Configure and stage UAS builds for API 25 (Android 7.1.2 Nougat, HAL1, lineage-14.1).

## Source of Truth

- `api-25/compat.conf`
- `api-25/Android.mk`

## When to Use

Use when targeting Android 7.1.2 Nougat (32+64-bit, `Android.mk`).

## Procedure

1. Inspect `api-25/compat.conf` and `api-25/Android.mk`.
2. Run `./scripts/uas-build --api 25 --flavor vanilla-foss --target pc --dry-run`.
3. Stage one step at a time if disk space is limited.

## Verification

Run `./scripts/uas-build --api 25 --dry-run` and `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
