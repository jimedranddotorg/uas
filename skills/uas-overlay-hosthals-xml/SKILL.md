---
name: uas-overlay-hosthals-xml
description: "Maintain hosthals.xml HIDL host passthrough allowlist."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Vendor Overlay"
  repo: "jimedranddotorg/uas"
---

# Uas Overlay Hosthals Xml

Maintain hosthals.xml HIDL host passthrough allowlist.

## Source of Truth

- `hal/vendor-overlay/hosthals.xml`
- `docs/HAL-Compatibility.md`

## When to Use

Use when editing or auditing `hal/vendor-overlay/hosthals.xml`.

## Procedure

1. Review `hal/vendor-overlay/hosthals.xml` against `android_vendor_waydroid`.
2. Stage vendor overlay with `./scripts/uas-build --step vendor`.

## Verification

Confirm `hosthals.xml` appears inside `out/stage/vendor/` and `vendor.img`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
