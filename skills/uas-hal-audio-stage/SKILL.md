---
name: uas-hal-audio-stage
description: "Stage and verify the audio HAL config inside out/stage/hal/."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Audio Stage

Stage and verify the audio HAL config inside out/stage/hal/.

## Source of Truth

- `hal/audio/hal.conf`
- `scripts/uas-build`

## When to Use

Use when checking whether `audio` is staged for the chosen target.

## Procedure

1. Run `./scripts/uas-build --api 34 --target pc --out out --step hal`.
2. Check `out/stage/hal/audio/hal.conf`.

## Verification

Confirm `out/stage/hal/audio/hal.conf` matches `hal/audio/hal.conf`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
