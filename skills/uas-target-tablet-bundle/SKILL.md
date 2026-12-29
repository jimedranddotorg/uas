---
name: uas-target-tablet-bundle
description: "Generate a complete overlay bundle and manifest for the `tablet` target (1280x800)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Tablet Bundle

Generate a complete overlay bundle and manifest for the `tablet` target (1280x800).

## Source of Truth

- `targets/tablet/target.conf`
- `scripts/uas-build`

## When to Use

Use when preparing `tablet` overlay images for Jimdroid.

## Procedure

1. Run `./scripts/uas-build --api 34 --target tablet --out out-tablet --min-free-gb 0 --step all`.

## Verification

Confirm `form_factor = "tablet"` in `out-tablet/jimdroid-image.toml`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
