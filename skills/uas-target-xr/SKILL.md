---
name: uas-target-xr
description: "Configure the `xr` form-factor preset (1280x720, 240 dpi)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Target Xr

Configure the `xr` form-factor preset (1280x720, 240 dpi).

## Source of Truth

- `targets/xr/target.conf`
- `docs/Form-Factors.md`

## When to Use

Use when building or tuning UAS images for `xr` devices.

## Procedure

1. Inspect `targets/xr/target.conf`.
2. Run `./scripts/uas-build --target xr --dry-run`.

## Verification

Run `./scripts/uas-check` to confirm target keys.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
