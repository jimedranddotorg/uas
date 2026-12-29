---
name: uas-verify-ext4
description: "Verify generated system.img and vendor.img with e2fsck and debugfs."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Image Output"
  repo: "jimedranddotorg/uas"
---

# Uas Verify Ext4

Verify generated system.img and vendor.img with e2fsck and debugfs.

## Source of Truth

- `scripts/uas-build`
- `scripts/uas-check`

## When to Use

Use when auditing image filesystem health and contents.

## Procedure

1. Run `/sbin/e2fsck -fn out/system.img`.
2. Inspect `/etc/uas` with `/sbin/debugfs`.

## Verification

Confirm clean filesystem check with exit code 0.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
