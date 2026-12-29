---
name: uas-image-size-tuning
description: "Override automatic ext4 image sizing with --image-size-mb."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Image Output"
  repo: "jimedranddotorg/uas"
---

# Uas Image Size Tuning

Override automatic ext4 image sizing with --image-size-mb.

## Source of Truth

- `scripts/uas-build`

## When to Use

Use when targeting a fixed partition size.

## Procedure

1. Run `./scripts/uas-build --image-size-mb 64 --min-free-gb 0 --step images`.

## Verification

Confirm file size matches requested MiB.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
