---
name: uas-flavor-microg-stage
description: "Stage `microg` flavor metadata into a Jimdroid-compatible bundle."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Flavors & Debloat"
  repo: "jimedranddotorg/uas"
---

# Uas Flavor Microg Stage

Stage `microg` flavor metadata into a Jimdroid-compatible bundle.

## Source of Truth

- `flavors/microg/flavor.conf`
- `scripts/uas-build`

## When to Use

Use when verifying `microg` metadata inside `jimdroid-image.toml` and `system.img`.

## Procedure

1. Run `./scripts/uas-build --api 34 --flavor microg --out out-microg --min-free-gb 0 --step all`.

## Verification

Confirm `flavor = "microg"` appears in `out-microg/jimdroid-image.toml`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
