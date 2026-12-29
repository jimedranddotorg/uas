---
name: uas-target-tv
description: "Configure the `tv` form-factor preset (1920x1080, 240 dpi)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Tv

Configure the `tv` form-factor preset (1920x1080, 240 dpi).

## Source of Truth

- `targets/tv/target.conf`
- `docs/Form-Factors.md`

## When to Use

Use when building or tuning UAS images for `tv` devices.

## Procedure

1. Inspect `targets/tv/target.conf`.
2. Run `./scripts/uas-build --target tv --dry-run`.

## Verification

Run `./scripts/uas-check` to confirm target keys.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
