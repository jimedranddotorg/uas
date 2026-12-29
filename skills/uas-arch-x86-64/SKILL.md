---
name: uas-arch-x86-64
description: "Plan UAS builds for 64-bit x86_64 targets (default)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Architectures"
  repo: "jimedranddotorg/uas"
---

# Uas Arch X86 64

Plan UAS builds for 64-bit x86_64 targets (default).

## Source of Truth

- `scripts/uas-build`

## When to Use

Use for standard desktop/server Linux builds.

## Procedure

1. Run `./scripts/uas-build --api 34 --arch x86_64 --dry-run`.

## Verification

Confirm `arch = "x86_64"` in emitted manifest.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
