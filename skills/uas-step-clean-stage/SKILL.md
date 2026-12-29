---
name: uas-step-clean-stage
description: "Run and troubleshoot the `clean-stage` step in uas-build: Delete intermediate stage/ files while keeping state, manifest, and .img files."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Step Clean Stage

Run and troubleshoot the `clean-stage` step in uas-build: Delete intermediate stage/ files while keeping state, manifest, and .img files.

## Source of Truth

- `scripts/uas-build`
- `docs/One-By-One-Build.md`

## When to Use

Use during low-storage incremental builds at the `clean-stage` stage.

## Procedure

1. Run `./scripts/uas-build --api 34 --out out --resume --prune-after-step --step clean-stage`.
2. Check `out/build.state` to confirm the step status was recorded.

## Verification

Verify exit code 0 and expected output inside `out/`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
