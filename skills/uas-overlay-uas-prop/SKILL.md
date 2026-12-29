---
name: uas-overlay-uas-prop
description: "Maintain default uas.prop values (SetupWizard disabled, sRGB=1, ADB=5505)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Vendor Overlay"
  repo: "jimedranddotorg/uas"
---

# Uas Overlay Uas Prop

Maintain default uas.prop values (SetupWizard disabled, sRGB=1, ADB=5505).

## Source of Truth

- `hal/vendor-overlay/uas.prop`
- `docs/HAL-Compatibility.md`

## When to Use

Use when editing or auditing `hal/vendor-overlay/uas.prop`.

## Procedure

1. Review `hal/vendor-overlay/uas.prop` against `android_vendor_waydroid`.
2. Stage vendor overlay with `./scripts/uas-build --step vendor`.

## Verification

Confirm `uas.prop` appears inside `out/stage/vendor/` and `vendor.img`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
