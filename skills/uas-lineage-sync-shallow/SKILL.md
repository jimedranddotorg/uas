---
name: uas-lineage-sync-shallow
description: "Connect a shallow LineageOS tree via --src and uas-minimal.xml."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Lineage Sync Shallow

Connect a shallow LineageOS tree via --src and uas-minimal.xml.

## Source of Truth

- `docs/One-By-One-Build.md`
- `scripts/uas-build`

## When to Use

Use when syncing a real source tree with limited storage.

## Procedure

1. Generate `uas-minimal.xml` with `--step sync-minimal`.
2. Run `repo sync --current-branch --no-clone-bundle --no-tags -j4`.

## Verification

Verify `repo` skips excluded bloat repos.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
