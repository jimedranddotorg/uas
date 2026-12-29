---
name: uas-api-37-overlay-images
description: "Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 37."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Image Output"
  repo: "jimedranddotorg/uas"
---

# Uas Api 37 Overlay Images

Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 37.

## Source of Truth

- `api-37/compat.conf`
- `scripts/uas-build`

## When to Use

Use when producing quick inspectable ext4 overlay images for API 37.

## Procedure

1. Run `./scripts/uas-build --api 37 --out out-api37 --min-free-gb 0 --step images`.
2. Optionally pass `--sparse` to also emit Android sparse images.

## Verification

Confirm `system.img` and `vendor.img` pass `e2fsck -fn`.

## Notes

Overlay images contain staged UAS configs, not a full compiled AOSP userspace.
