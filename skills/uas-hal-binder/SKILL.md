---
name: uas-hal-binder
description: "Configure the UAS binder HAL spec: Minder, binderfs, and legacy /dev/binder transport metadata."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Binder

Configure the UAS binder HAL spec: Minder, binderfs, and legacy /dev/binder transport metadata.

## Source of Truth

- `hal/binder/hal.conf`
- `hal/binder/README.md`
- `docs/HAL-Compatibility.md`

## When to Use

Use when updating or validating the `binder` HAL metadata across API tiers.

## Procedure

1. Inspect `hal/binder/hal.conf` and `hal/binder/README.md`.
2. Ensure interface names match real upstream files in `android_hardware_waydroid` or `waydroid-atv`.

## Verification

Run `./scripts/uas-check` to confirm all HAL config files exist.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
