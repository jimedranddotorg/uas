---
name: uas-arch-x86
description: "Plan UAS builds for 32-bit x86 targets."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Architectures"
  repo: "jimedranddotorg/uas"
---

# Uas Arch X86

Plan UAS builds for 32-bit x86 targets.

## Source of Truth

- `scripts/uas-build`

## When to Use

Use for legacy x86 Linux or 32-bit compat testing.

## Procedure

1. Run `./scripts/uas-build --api 25 --arch x86 --dry-run`.

## Verification

Confirm `arch = "x86"` in emitted manifest.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
