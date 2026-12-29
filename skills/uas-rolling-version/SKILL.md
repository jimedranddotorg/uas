---
name: uas-rolling-version
description: "Maintain rolling release format api<N>-yymmdd-<6commitcode>."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Quality & Policy"
  repo: "jimedranddotorg/uas"
---

# Uas Rolling Version

Maintain rolling release format api<N>-yymmdd-<6commitcode>.

## Source of Truth

- `docs/Rolling-Release.md`
- `scripts/uas-build`

## When to Use

Use when publishing releases or debugging `build.state`.

## Procedure

1. Check `VERSION=` format matches `^api[0-9]+-[0-9]{6}-[a-z0-9]{6}$`.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
