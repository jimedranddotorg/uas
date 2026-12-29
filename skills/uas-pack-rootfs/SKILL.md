---
name: uas-pack-rootfs
description: "Pack full compiled AOSP system and vendor rootfs trees into ext4 images."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Image Output"
  repo: "jimedranddotorg/uas"
---

# Uas Pack Rootfs

Pack full compiled AOSP system and vendor rootfs trees into ext4 images.

## Source of Truth

- `scripts/uas-build`
- `docs/Troubleshooting.md`

## When to Use

Use after compiling real Android rootfs directories.

## Procedure

1. Pass `--system-dir <dir> --vendor-dir <dir> --step images`.

## Verification

Confirm `IMAGE_KIND=rootfs` in `build.state` and `e2fsck -fn` passes.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
