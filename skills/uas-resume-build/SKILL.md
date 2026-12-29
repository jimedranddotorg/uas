---
name: uas-resume-build
description: "Resume multi-step builds while preserving the rolling version string."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Resume Build

Resume multi-step builds while preserving the rolling version string.

## Source of Truth

- `scripts/uas-build`
- `docs/Rolling-Release.md`

## When to Use

Use across separate sessions or after freeing disk space.

## Procedure

1. Always pass `--resume` with the same `--out` directory.

## Verification

Check `VERSION=` stays unchanged in `out/build.state`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
