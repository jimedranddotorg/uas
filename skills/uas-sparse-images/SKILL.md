---
name: uas-sparse-images
description: "Emit Android sparse images (*.sparse.img) via img2simg."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Image Output"
  repo: "jimedranddotorg/uas"
---

# Uas Sparse Images

Emit Android sparse images (*.sparse.img) via img2simg.

## Source of Truth

- `scripts/uas-build`

## When to Use

Use when fastboot-style or compact sparse images are needed.

## Procedure

1. Run `./scripts/uas-build --api 34 --sparse --min-free-gb 0 --step images`.

## Verification

Confirm `system.sparse.img` and `vendor.sparse.img` are generated.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
