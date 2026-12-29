---
name: uas-hal-wifi
description: "Configure the UAS wifi HAL spec: jimdroid0 Ethernet bridge, mac80211_hwsim, and host PHY borrowing."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "HAL Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Hal Wifi

Configure the UAS wifi HAL spec: jimdroid0 Ethernet bridge, mac80211_hwsim, and host PHY borrowing.

## Source of Truth

- `hal/wifi/hal.conf`
- `hal/wifi/README.md`
- `docs/HAL-Compatibility.md`

## When to Use

Use when updating or validating the `wifi` HAL metadata across API tiers.

## Procedure

1. Inspect `hal/wifi/hal.conf` and `hal/wifi/README.md`.
2. Ensure interface names match real upstream files in `android_hardware_waydroid` or `waydroid-atv`.

## Verification

Run `./scripts/uas-check` to confirm all HAL config files exist.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
