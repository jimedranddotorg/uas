---
name: uas-target-xr-bundle
description: "Generate a complete overlay bundle and manifest for the `xr` target (1280x720)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Xr Bundle

Generate a complete overlay bundle and manifest for the `xr` target (1280x720).

## Source of Truth

- `targets/xr/target.conf`
- `scripts/uas-build`

## When to Use

Use when preparing `xr` overlay images for Jimdroid.

## Procedure

1. Run `./scripts/uas-build --api 34 --target xr --out out-xr --min-free-gb 0 --step all`.

## Verification

Confirm `form_factor = "xr"` in `out-xr/jimdroid-image.toml`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
