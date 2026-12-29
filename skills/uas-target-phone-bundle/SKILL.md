---
name: uas-target-phone-bundle
description: "Generate a complete overlay bundle and manifest for the `phone` target (480x800)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Phone Bundle

Generate a complete overlay bundle and manifest for the `phone` target (480x800).

## Source of Truth

- `targets/phone/target.conf`
- `scripts/uas-build`

## When to Use

Use when preparing `phone` overlay images for Jimdroid.

## Procedure

1. Run `./scripts/uas-build --api 34 --target phone --out out-phone --min-free-gb 0 --step all`.

## Verification

Confirm `form_factor = "phone"` in `out-phone/jimdroid-image.toml`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
