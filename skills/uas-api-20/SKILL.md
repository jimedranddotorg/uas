---
name: uas-api-20
description: "Configure and stage UAS builds for API 20 (Android 4.4W KitKat, HAL1, custom-aosp-4.4)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Tiers"
  repo: "jimedranddotorg/uas"
---

# Uas Api 20

Configure and stage UAS builds for API 20 (Android 4.4W KitKat, HAL1, custom-aosp-4.4).

## Source of Truth

- `api-20/compat.conf`
- `api-20/Android.mk`

## When to Use

Use when targeting Android 4.4W KitKat (32-bit, `Android.mk`).

## Procedure

1. Inspect `api-20/compat.conf` and `api-20/Android.mk`.
2. Run `./scripts/uas-build --api 20 --flavor vanilla-foss --target pc --dry-run`.
3. Stage one step at a time if disk space is limited.

## Verification

Run `./scripts/uas-build --api 20 --dry-run` and `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
