---
name: uas-api-37
description: "Configure and stage UAS builds for API 37 (Android 17 CinnamonBun, AIDL, lineage-24.0)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Tiers"
  repo: "jimedranddotorg/uas"
---

# Uas Api 37

Configure and stage UAS builds for API 37 (Android 17 CinnamonBun, AIDL, lineage-24.0).

## Source of Truth

- `api-37/compat.conf`
- `api-37/Android.bp`

## When to Use

Use when targeting Android 17 CinnamonBun (64-bit, `Android.bp`).

## Procedure

1. Inspect `api-37/compat.conf` and `api-37/Android.bp`.
2. Run `./scripts/uas-build --api 37 --flavor vanilla-foss --target pc --dry-run`.
3. Stage one step at a time if disk space is limited.

## Verification

Run `./scripts/uas-build --api 37 --dry-run` and `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
