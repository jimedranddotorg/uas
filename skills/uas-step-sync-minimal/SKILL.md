---
name: uas-step-sync-minimal
description: "Run and troubleshoot the `sync-minimal` step in uas-build: Generate shallow clone-depth=1 uas-minimal.xml with bloat removed."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Step Sync Minimal

Run and troubleshoot the `sync-minimal` step in uas-build: Generate shallow clone-depth=1 uas-minimal.xml with bloat removed.

## Source of Truth

- `scripts/uas-build`
- `docs/One-By-One-Build.md`

## When to Use

Use during low-storage incremental builds at the `sync-minimal` stage.

## Procedure

1. Run `./scripts/uas-build --api 34 --out out --resume --prune-after-step --step sync-minimal`.
2. Check `out/build.state` to confirm the step status was recorded.

## Verification

Verify exit code 0 and expected output inside `out/`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
