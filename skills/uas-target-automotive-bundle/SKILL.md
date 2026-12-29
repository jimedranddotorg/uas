---
name: uas-target-automotive-bundle
description: "Generate a complete overlay bundle and manifest for the `automotive` target (1280x720)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Automotive Bundle

Generate a complete overlay bundle and manifest for the `automotive` target (1280x720).

## Source of Truth

- `targets/automotive/target.conf`
- `scripts/uas-build`

## When to Use

Use when preparing `automotive` overlay images for Jimdroid.

## Procedure

1. Run `./scripts/uas-build --api 34 --target automotive --out out-automotive --min-free-gb 0 --step all`.

## Verification

Confirm `form_factor = "automotive"` in `out-automotive/jimdroid-image.toml`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
