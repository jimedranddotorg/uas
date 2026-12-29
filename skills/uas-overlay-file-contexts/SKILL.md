---
name: uas-overlay-file-contexts
description: "Maintain SELinux file_contexts for /odm_extra, /vendor_extra, /run, /var, /tmp."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Vendor Overlay"
  repo: "jimedranddotorg/uas"
---

# Uas Overlay File Contexts

Maintain SELinux file_contexts for /odm_extra, /vendor_extra, /run, /var, /tmp.

## Source of Truth

- `hal/vendor-overlay/file_contexts`
- `docs/HAL-Compatibility.md`

## When to Use

Use when editing or auditing `hal/vendor-overlay/file_contexts`.

## Procedure

1. Review `hal/vendor-overlay/file_contexts` against `android_vendor_waydroid`.
2. Stage vendor overlay with `./scripts/uas-build --step vendor`.

## Verification

Confirm `file_contexts` appears inside `out/stage/vendor/` and `vendor.img`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
