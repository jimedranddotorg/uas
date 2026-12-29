---
name: uas-api-34
description: "Configure and stage UAS builds for API 34 (Android 14 UpsideDownCake, AIDL, lineage-21.0)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Tiers"
  repo: "jimedranddotorg/uas"
---

# Uas Api 34

Configure and stage UAS builds for API 34 (Android 14 UpsideDownCake, AIDL, lineage-21.0).

## Source of Truth

- `api-34/compat.conf`
- `api-34/Android.bp`

## When to Use

Use when targeting Android 14 UpsideDownCake (32+64-bit, `Android.bp`).

## Procedure

1. Inspect `api-34/compat.conf` and `api-34/Android.bp`.
2. Run `./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --dry-run`.
3. Stage one step at a time if disk space is limited.

## Verification

Run `./scripts/uas-build --api 34 --dry-run` and `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
