---
name: uas-target-wear-bundle
description: "Generate a complete overlay bundle and manifest for the `wear` target (600x600)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Wear Bundle

Generate a complete overlay bundle and manifest for the `wear` target (600x600).

## Source of Truth

- `targets/wear/target.conf`
- `scripts/uas-build`

## When to Use

Use when preparing `wear` overlay images for Jimdroid.

## Procedure

1. Run `./scripts/uas-build --api 34 --target wear --out out-wear --min-free-gb 0 --step all`.

## Verification

Confirm `form_factor = "wear"` in `out-wear/jimdroid-image.toml`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
