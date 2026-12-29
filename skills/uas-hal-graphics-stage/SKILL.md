---
name: uas-hal-graphics-stage
description: "Stage and verify the graphics HAL config inside out/stage/hal/."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Graphics Stage

Stage and verify the graphics HAL config inside out/stage/hal/.

## Source of Truth

- `hal/graphics/hal.conf`
- `scripts/uas-build`

## When to Use

Use when checking whether `graphics` is staged for the chosen target.

## Procedure

1. Run `./scripts/uas-build --api 34 --target pc --out out --step hal`.
2. Check `out/stage/hal/graphics/hal.conf`.

## Verification

Confirm `out/stage/hal/graphics/hal.conf` matches `hal/graphics/hal.conf`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
