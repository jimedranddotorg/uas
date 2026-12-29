---
name: uas-hal-audio
description: "Configure the UAS audio HAL spec: PipeWire-first audio HAL (PulseAudio fallback, audio.primary.waydroid)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Audio

Configure the UAS audio HAL spec: PipeWire-first audio HAL (PulseAudio fallback, audio.primary.waydroid).

## Source of Truth

- `hal/audio/hal.conf`
- `hal/audio/README.md`
- `docs/HAL-Compatibility.md`

## When to Use

Use when updating or validating the `audio` HAL metadata across API tiers.

## Procedure

1. Inspect `hal/audio/hal.conf` and `hal/audio/README.md`.
2. Ensure interface names match real upstream files in `android_hardware_waydroid` or `waydroid-atv`.

## Verification

Run `./scripts/uas-check` to confirm all HAL config files exist.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
