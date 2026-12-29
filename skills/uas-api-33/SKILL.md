---
name: uas-api-33
description: "Configure and stage UAS builds for API 33 (Android 13 Tiramisu, AIDL, lineage-20.0)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Tiers"
  repo: "jimedranddotorg/uas"
---

# Uas Api 33

Configure and stage UAS builds for API 33 (Android 13 Tiramisu, AIDL, lineage-20.0).

## Source of Truth

- `api-33/compat.conf`
- `api-33/Android.bp`

## When to Use

Use when targeting Android 13 Tiramisu (32+64-bit, `Android.bp`).

## Procedure

1. Inspect `api-33/compat.conf` and `api-33/Android.bp`.
2. Run `./scripts/uas-build --api 33 --flavor vanilla-foss --target pc --dry-run`.
3. Stage one step at a time if disk space is limited.

## Verification

Run `./scripts/uas-build --api 33 --dry-run` and `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
