---
name: uas-profile-exclude-bloat
description: "Audit or update profiles/exclude-bloat.list to cut unused stock AOSP bloat."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Flavors & Debloat"
  repo: "jimedranddotorg/uas"
---

# Uas Profile Exclude Bloat

Audit or update profiles/exclude-bloat.list to cut unused stock AOSP bloat.

## Source of Truth

- `profiles/exclude-bloat.list`
- `profiles/README.md`

## When to Use

Use to reduce download size, build disk usage, or runtime overhead.

## Procedure

1. Add or remove package/repo entries in `profiles/exclude-bloat.list`.
2. Re-run `--step sync-minimal` and `--step system`.

## Verification

Check `out/stage/local_manifests/uas-minimal.xml`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
