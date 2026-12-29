---
name: uas-flavor-vanilla-foss-stage
description: "Stage `vanilla-foss` flavor metadata into a Jimdroid-compatible bundle."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Flavors & Debloat"
  repo: "jimedranddotorg/uas"
---

# Uas Flavor Vanilla Foss Stage

Stage `vanilla-foss` flavor metadata into a Jimdroid-compatible bundle.

## Source of Truth

- `flavors/vanilla-foss/flavor.conf`
- `scripts/uas-build`

## When to Use

Use when verifying `vanilla-foss` metadata inside `jimdroid-image.toml` and `system.img`.

## Procedure

1. Run `./scripts/uas-build --api 34 --flavor vanilla-foss --out out-vanilla-foss --min-free-gb 0 --step all`.

## Verification

Confirm `flavor = "vanilla-foss"` appears in `out-vanilla-foss/jimdroid-image.toml`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
