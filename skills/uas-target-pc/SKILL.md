---
name: uas-target-pc
description: "Configure the `pc` form-factor preset (1280x720, 160 dpi)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Pc

Configure the `pc` form-factor preset (1280x720, 160 dpi).

## Source of Truth

- `targets/pc/target.conf`
- `docs/Form-Factors.md`

## When to Use

Use when building or tuning UAS images for `pc` devices.

## Procedure

1. Inspect `targets/pc/target.conf`.
2. Run `./scripts/uas-build --target pc --dry-run`.

## Verification

Run `./scripts/uas-check` to confirm target keys.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
