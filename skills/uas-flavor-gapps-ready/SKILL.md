---
name: uas-flavor-gapps-ready
description: "Configure the `gapps-ready` UAS flavor: Hooks-only flavor for user-supplied GApps (no proprietary binaries bundled)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Flavors & Debloat"
  repo: "jimedranddotorg/uas"
---

# Uas Flavor Gapps Ready

Configure the `gapps-ready` UAS flavor: Hooks-only flavor for user-supplied GApps (no proprietary binaries bundled).

## Source of Truth

- `flavors/gapps-ready/flavor.conf`
- `docs/Flavors-and-Debloat.md`

## When to Use

Use when selecting or customizing the `gapps-ready` image flavor.

## Procedure

1. Inspect `flavors/gapps-ready/flavor.conf`.
2. Run `./scripts/uas-build --flavor gapps-ready --dry-run`.

## Verification

Run `./scripts/uas-check` to verify flavor keys.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
