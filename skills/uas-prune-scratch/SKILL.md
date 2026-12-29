---
name: uas-prune-scratch
description: "Minimize peak disk usage with --prune-after-step and clean-stage."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Prune Scratch

Minimize peak disk usage with --prune-after-step and clean-stage.

## Source of Truth

- `scripts/uas-build`
- `docs/One-By-One-Build.md`

## When to Use

Use on laptops with tight SSD space.

## Procedure

1. Pass `--prune-after-step` during each step.
2. Finish with `--step clean-stage`.

## Verification

Confirm `out/stage/` is removed.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
