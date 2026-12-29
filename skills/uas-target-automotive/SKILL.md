---
name: uas-target-automotive
description: "Configure the `automotive` form-factor preset (1280x720, 160 dpi)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Automotive

Configure the `automotive` form-factor preset (1280x720, 160 dpi).

## Source of Truth

- `targets/automotive/target.conf`
- `docs/Form-Factors.md`

## When to Use

Use when building or tuning UAS images for `automotive` devices.

## Procedure

1. Inspect `targets/automotive/target.conf`.
2. Run `./scripts/uas-build --target automotive --dry-run`.

## Verification

Run `./scripts/uas-check` to confirm target keys.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
