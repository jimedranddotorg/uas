---
name: uas-hal-tv-stage
description: "Stage and verify the tv HAL config inside out/stage/hal/."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Tv Stage

Stage and verify the tv HAL config inside out/stage/hal/.

## Source of Truth

- `hal/tv/hal.conf`
- `scripts/uas-build`

## When to Use

Use when checking whether `tv` is staged for the chosen target.

## Procedure

1. Run `./scripts/uas-build --api 34 --target tv --out out --step hal`.
2. Check `out/stage/hal/tv/hal.conf`.

## Verification

Confirm `out/stage/hal/tv/hal.conf` matches `hal/tv/hal.conf`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
