---
name: uas-arch-arm
description: "Plan UAS builds for 32-bit ARM (arm) targets."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Architectures"
  repo: "jimedranddotorg/uas"
---

# Uas Arch Arm

Plan UAS builds for 32-bit ARM (arm) targets.

## Source of Truth

- `scripts/uas-build`

## When to Use

Use for legacy 32-bit ARM boards or KitKat nostalgia.

## Procedure

1. Run `./scripts/uas-build --api 20 --arch arm --dry-run`.

## Verification

Confirm `arch = "arm"` in emitted manifest.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
