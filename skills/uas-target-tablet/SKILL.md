---
name: uas-target-tablet
description: "Configure the `tablet` form-factor preset (1280x800, 160 dpi)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Tablet

Configure the `tablet` form-factor preset (1280x800, 160 dpi).

## Source of Truth

- `targets/tablet/target.conf`
- `docs/Form-Factors.md`

## When to Use

Use when building or tuning UAS images for `tablet` devices.

## Procedure

1. Inspect `targets/tablet/target.conf`.
2. Run `./scripts/uas-build --target tablet --dry-run`.

## Verification

Run `./scripts/uas-check` to confirm target keys.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
