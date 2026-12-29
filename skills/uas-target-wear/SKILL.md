---
name: uas-target-wear
description: "Configure the `wear` form-factor preset (600x600, 320 dpi)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Wear

Configure the `wear` form-factor preset (600x600, 320 dpi).

## Source of Truth

- `targets/wear/target.conf`
- `docs/Form-Factors.md`

## When to Use

Use when building or tuning UAS images for `wear` devices.

## Procedure

1. Inspect `targets/wear/target.conf`.
2. Run `./scripts/uas-build --target wear --dry-run`.

## Verification

Run `./scripts/uas-check` to confirm target keys.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
