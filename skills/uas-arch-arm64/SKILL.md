---
name: uas-arch-arm64
description: "Plan UAS builds for 64-bit ARM (arm64) targets."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Architectures"
  repo: "jimedranddotorg/uas"
---

# Uas Arch Arm64

Plan UAS builds for 64-bit ARM (arm64) targets.

## Source of Truth

- `scripts/uas-build`

## When to Use

Use for ARM Linux laptops, SBCs, and servers.

## Procedure

1. Run `./scripts/uas-build --api 34 --arch arm64 --dry-run`.

## Verification

Confirm `arch = "arm64"` in emitted manifest.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
