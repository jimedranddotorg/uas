---
name: uas-profile-minimal-core
description: "Tune the minimal-core profile keeping stability-first Android packages."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Flavors & Debloat"
  repo: "jimedranddotorg/uas"
---

# Uas Profile Minimal Core

Tune the minimal-core profile keeping stability-first Android packages.

## Source of Truth

- `profiles/minimal-core.conf`
- `profiles/README.md`

## When to Use

Use when deciding which core packages stay in UAS images.

## Procedure

1. Edit `profiles/minimal-core.conf` carefully.
2. Re-run `./scripts/uas-build --step system`.

## Verification

Inspect generated `out/stage/system/uas-packages.mk`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
