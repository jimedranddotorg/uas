---
name: uas-hal-automotive
description: "Configure the UAS automotive HAL spec: Optional Automotive AIDL/HIDL HALs from waydroid-atv/android_hardware_interfaces."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Automotive

Configure the UAS automotive HAL spec: Optional Automotive AIDL/HIDL HALs from waydroid-atv/android_hardware_interfaces.

## Source of Truth

- `hal/automotive/hal.conf`
- `hal/automotive/README.md`
- `docs/HAL-Compatibility.md`

## When to Use

Use when updating or validating the `automotive` HAL metadata across API tiers.

## Procedure

1. Inspect `hal/automotive/hal.conf` and `hal/automotive/README.md`.
2. Ensure interface names match real upstream files in `android_hardware_waydroid` or `waydroid-atv`.

## Verification

Run `./scripts/uas-check` to confirm all HAL config files exist.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
