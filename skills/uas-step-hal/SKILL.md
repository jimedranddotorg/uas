---
name: uas-step-hal
description: "Run and troubleshoot the `hal` step in uas-build: Stage API-tier HAL metadata and Android.mk/Android.bp descriptors."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Step Hal

Run and troubleshoot the `hal` step in uas-build: Stage API-tier HAL metadata and Android.mk/Android.bp descriptors.

## Source of Truth

- `scripts/uas-build`
- `docs/One-By-One-Build.md`

## When to Use

Use during low-storage incremental builds at the `hal` stage.

## Procedure

1. Run `./scripts/uas-build --api 34 --out out --resume --prune-after-step --step hal`.
2. Check `out/build.state` to confirm the step status was recorded.

## Verification

Verify exit code 0 and expected output inside `out/`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
