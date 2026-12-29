---
name: uas-target-phone
description: "Configure the `phone` form-factor preset (480x800, 280 dpi)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Phone

Configure the `phone` form-factor preset (480x800, 280 dpi).

## Source of Truth

- `targets/phone/target.conf`
- `docs/Form-Factors.md`

## When to Use

Use when building or tuning UAS images for `phone` devices.

## Procedure

1. Inspect `targets/phone/target.conf`.
2. Run `./scripts/uas-build --target phone --dry-run`.

## Verification

Run `./scripts/uas-check` to confirm target keys.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
