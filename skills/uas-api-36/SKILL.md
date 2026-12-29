---
name: uas-api-36
description: "Configure and stage UAS builds for API 36 (Android 16 Baklava, AIDL, lineage-23.0)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Tiers"
  repo: "jimedranddotorg/uas"
---

# Uas Api 36

Configure and stage UAS builds for API 36 (Android 16 Baklava, AIDL, lineage-23.0).

## Source of Truth

- `api-36/compat.conf`
- `api-36/Android.bp`

## When to Use

Use when targeting Android 16 Baklava (64-bit, `Android.bp`).

## Procedure

1. Inspect `api-36/compat.conf` and `api-36/Android.bp`.
2. Run `./scripts/uas-build --api 36 --flavor vanilla-foss --target pc --dry-run`.
3. Stage one step at a time if disk space is limited.

## Verification

Run `./scripts/uas-build --api 36 --dry-run` and `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
