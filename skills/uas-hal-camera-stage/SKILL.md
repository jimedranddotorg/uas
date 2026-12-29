---
name: uas-hal-camera-stage
description: "Stage and verify the camera HAL config inside out/stage/hal/."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Camera Stage

Stage and verify the camera HAL config inside out/stage/hal/.

## Source of Truth

- `hal/camera/hal.conf`
- `scripts/uas-build`

## When to Use

Use when checking whether `camera` is staged for the chosen target.

## Procedure

1. Run `./scripts/uas-build --api 34 --target pc --out out --step hal`.
2. Check `out/stage/hal/camera/hal.conf`.

## Verification

Confirm `out/stage/hal/camera/hal.conf` matches `hal/camera/hal.conf`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
