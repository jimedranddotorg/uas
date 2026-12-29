---
name: uas-step-manifest
description: "Run and troubleshoot the `manifest` step in uas-build: Compute SHA-256 checksums and emit jimdroid-image.toml."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Step Manifest

Run and troubleshoot the `manifest` step in uas-build: Compute SHA-256 checksums and emit jimdroid-image.toml.

## Source of Truth

- `scripts/uas-build`
- `docs/One-By-One-Build.md`

## When to Use

Use during low-storage incremental builds at the `manifest` stage.

## Procedure

1. Run `./scripts/uas-build --api 34 --out out --resume --prune-after-step --step manifest`.
2. Check `out/build.state` to confirm the step status was recorded.

## Verification

Verify exit code 0 and expected output inside `out/`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
