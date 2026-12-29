---
name: uas-step-system
description: "Run and troubleshoot the `system` step in uas-build: Stage minimal-core package plan and uas-packages.mk."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Step System

Run and troubleshoot the `system` step in uas-build: Stage minimal-core package plan and uas-packages.mk.

## Source of Truth

- `scripts/uas-build`
- `docs/One-By-One-Build.md`

## When to Use

Use during low-storage incremental builds at the `system` stage.

## Procedure

1. Run `./scripts/uas-build --api 34 --out out --resume --prune-after-step --step system`.
2. Check `out/build.state` to confirm the step status was recorded.

## Verification

Verify exit code 0 and expected output inside `out/`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
