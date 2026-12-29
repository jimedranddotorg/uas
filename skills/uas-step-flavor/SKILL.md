---
name: uas-step-flavor
description: "Run and troubleshoot the `flavor` step in uas-build: Stage selected flavor metadata (vanilla-foss, microg, or gapps-ready)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Step Flavor

Run and troubleshoot the `flavor` step in uas-build: Stage selected flavor metadata (vanilla-foss, microg, or gapps-ready).

## Source of Truth

- `scripts/uas-build`
- `docs/One-By-One-Build.md`

## When to Use

Use during low-storage incremental builds at the `flavor` stage.

## Procedure

1. Run `./scripts/uas-build --api 34 --out out --resume --prune-after-step --step flavor`.
2. Check `out/build.state` to confirm the step status was recorded.

## Verification

Verify exit code 0 and expected output inside `out/`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
