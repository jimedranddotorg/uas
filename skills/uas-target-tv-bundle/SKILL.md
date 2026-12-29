---
name: uas-target-tv-bundle
description: "Generate a complete overlay bundle and manifest for the `tv` target (1920x1080)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Tv Bundle

Generate a complete overlay bundle and manifest for the `tv` target (1920x1080).

## Source of Truth

- `targets/tv/target.conf`
- `scripts/uas-build`

## When to Use

Use when preparing `tv` overlay images for Jimdroid.

## Procedure

1. Run `./scripts/uas-build --api 34 --target tv --out out-tv --min-free-gb 0 --step all`.

## Verification

Confirm `form_factor = "tv"` in `out-tv/jimdroid-image.toml`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
