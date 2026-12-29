---
name: uas-hal-tv
description: "Configure the UAS tv HAL spec: Optional TV AIDL/HIDL HALs from waydroid-atv/android_hardware_interfaces."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Tv

Configure the UAS tv HAL spec: Optional TV AIDL/HIDL HALs from waydroid-atv/android_hardware_interfaces.

## Source of Truth

- `hal/tv/hal.conf`
- `hal/tv/README.md`
- `docs/HAL-Compatibility.md`

## When to Use

Use when updating or validating the `tv` HAL metadata across API tiers.

## Procedure

1. Inspect `hal/tv/hal.conf` and `hal/tv/README.md`.
2. Ensure interface names match real upstream files in `android_hardware_waydroid` or `waydroid-atv`.

## Verification

Run `./scripts/uas-check` to confirm all HAL config files exist.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
