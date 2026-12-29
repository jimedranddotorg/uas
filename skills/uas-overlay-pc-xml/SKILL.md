---
name: uas-overlay-pc-xml
description: "Manage pc.xml android.hardware.type.pc desktop feature flag."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Vendor Overlay"
  repo: "jimedranddotorg/uas"
---

# Uas Overlay Pc Xml

Manage pc.xml android.hardware.type.pc desktop feature flag.

## Source of Truth

- `hal/vendor-overlay/pc.xml`
- `docs/HAL-Compatibility.md`

## When to Use

Use when editing or auditing `hal/vendor-overlay/pc.xml`.

## Procedure

1. Review `hal/vendor-overlay/pc.xml` against `android_vendor_waydroid`.
2. Stage vendor overlay with `./scripts/uas-build --step vendor`.

## Verification

Confirm `pc.xml` appears inside `out/stage/vendor/` and `vendor.img`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
