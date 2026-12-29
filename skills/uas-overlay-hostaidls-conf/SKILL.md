---
name: uas-overlay-hostaidls-conf
description: "Maintain hostaidls.conf AIDL host passthrough allowlist."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Vendor Overlay"
  repo: "jimedranddotorg/uas"
---

# Uas Overlay Hostaidls Conf

Maintain hostaidls.conf AIDL host passthrough allowlist.

## Source of Truth

- `hal/vendor-overlay/hostaidls.conf`
- `docs/HAL-Compatibility.md`

## When to Use

Use when editing or auditing `hal/vendor-overlay/hostaidls.conf`.

## Procedure

1. Review `hal/vendor-overlay/hostaidls.conf` against `android_vendor_waydroid`.
2. Stage vendor overlay with `./scripts/uas-build --step vendor`.

## Verification

Confirm `hostaidls.conf` appears inside `out/stage/vendor/` and `vendor.img`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
