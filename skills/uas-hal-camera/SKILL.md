---
name: uas-hal-camera
description: "Configure the UAS camera HAL spec: V4L2/PipeWire camera passthrough with virtual camera fallback."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Camera

Configure the UAS camera HAL spec: V4L2/PipeWire camera passthrough with virtual camera fallback.

## Source of Truth

- `hal/camera/hal.conf`
- `hal/camera/README.md`
- `docs/HAL-Compatibility.md`

## When to Use

Use when updating or validating the `camera` HAL metadata across API tiers.

## Procedure

1. Inspect `hal/camera/hal.conf` and `hal/camera/README.md`.
2. Ensure interface names match real upstream files in `android_hardware_waydroid` or `waydroid-atv`.

## Verification

Run `./scripts/uas-check` to confirm all HAL config files exist.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
