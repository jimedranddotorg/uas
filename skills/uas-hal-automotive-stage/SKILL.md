---
name: uas-hal-automotive-stage
description: "Stage and verify the automotive HAL config inside out/stage/hal/."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Automotive Stage

Stage and verify the automotive HAL config inside out/stage/hal/.

## Source of Truth

- `hal/automotive/hal.conf`
- `scripts/uas-build`

## When to Use

Use when checking whether `automotive` is staged for the chosen target.

## Procedure

1. Run `./scripts/uas-build --api 34 --target automotive --out out --step hal`.
2. Check `out/stage/hal/automotive/hal.conf`.

## Verification

Confirm `out/stage/hal/automotive/hal.conf` matches `hal/automotive/hal.conf`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
