---
name: uas-hal-graphics
description: "Configure the UAS graphics HAL spec: gralloc.gbm, hwcomposer.waydroid, and TID:<task># window naming."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Graphics

Configure the UAS graphics HAL spec: gralloc.gbm, hwcomposer.waydroid, and TID:<task># window naming.

## Source of Truth

- `hal/graphics/hal.conf`
- `hal/graphics/README.md`
- `docs/HAL-Compatibility.md`

## When to Use

Use when updating or validating the `graphics` HAL metadata across API tiers.

## Procedure

1. Inspect `hal/graphics/hal.conf` and `hal/graphics/README.md`.
2. Ensure interface names match real upstream files in `android_hardware_waydroid` or `waydroid-atv`.

## Verification

Run `./scripts/uas-check` to confirm all HAL config files exist.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
