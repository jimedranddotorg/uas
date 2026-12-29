---
name: uas-api-35
description: "Configure and stage UAS builds for API 35 (Android 15 VanillaIceCream, AIDL, lineage-22.0)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Tiers"
  repo: "jimedranddotorg/uas"
---

# Uas Api 35

Configure and stage UAS builds for API 35 (Android 15 VanillaIceCream, AIDL, lineage-22.0).

## Source of Truth

- `api-35/compat.conf`
- `api-35/Android.bp`

## When to Use

Use when targeting Android 15 VanillaIceCream (64-bit, `Android.bp`).

## Procedure

1. Inspect `api-35/compat.conf` and `api-35/Android.bp`.
2. Run `./scripts/uas-build --api 35 --flavor vanilla-foss --target pc --dry-run`.
3. Stage one step at a time if disk space is limited.

## Verification

Run `./scripts/uas-build --api 35 --dry-run` and `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
