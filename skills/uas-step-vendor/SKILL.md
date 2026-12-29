---
name: uas-step-vendor
description: "Run and troubleshoot the `vendor` step in uas-build: Stage vendor overlay (hosthals.xml, hostaidls.conf, uas.prop, pc.xml, file_contexts)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Step Vendor

Run and troubleshoot the `vendor` step in uas-build: Stage vendor overlay (hosthals.xml, hostaidls.conf, uas.prop, pc.xml, file_contexts).

## Source of Truth

- `scripts/uas-build`
- `docs/One-By-One-Build.md`

## When to Use

Use during low-storage incremental builds at the `vendor` stage.

## Procedure

1. Run `./scripts/uas-build --api 34 --out out --resume --prune-after-step --step vendor`.
2. Check `out/build.state` to confirm the step status was recorded.

## Verification

Verify exit code 0 and expected output inside `out/`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
