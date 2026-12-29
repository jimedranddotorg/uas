---
name: uas-flavor-gapps-ready-stage
description: "Stage `gapps-ready` flavor metadata into a Jimdroid-compatible bundle."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Flavors & Debloat"
  repo: "jimedranddotorg/uas"
---

# Uas Flavor Gapps Ready Stage

Stage `gapps-ready` flavor metadata into a Jimdroid-compatible bundle.

## Source of Truth

- `flavors/gapps-ready/flavor.conf`
- `scripts/uas-build`

## When to Use

Use when verifying `gapps-ready` metadata inside `jimdroid-image.toml` and `system.img`.

## Procedure

1. Run `./scripts/uas-build --api 34 --flavor gapps-ready --out out-gapps-ready --min-free-gb 0 --step all`.

## Verification

Confirm `flavor = "gapps-ready"` appears in `out-gapps-ready/jimdroid-image.toml`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
