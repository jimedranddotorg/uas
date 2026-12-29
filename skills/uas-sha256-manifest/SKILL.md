---
name: uas-sha256-manifest
description: "Compute and verify SHA-256 digests recorded in jimdroid-image.toml."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Image Output"
  repo: "jimedranddotorg/uas"
---

# Uas Sha256 Manifest

Compute and verify SHA-256 digests recorded in jimdroid-image.toml.

## Source of Truth

- `scripts/uas-build`

## When to Use

Use after generating or replacing `.img` files.

## Procedure

1. Run `./scripts/uas-build --out out --resume --step manifest`.

## Verification

Compare `sha256sum out/system.img` with `system_sha256`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
