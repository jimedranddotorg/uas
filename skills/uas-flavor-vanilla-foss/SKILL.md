---
name: uas-flavor-vanilla-foss
description: "Configure the `vanilla-foss` UAS flavor: Default 100% FOSS flavor with F-Droid and F-Droid Privileged Extension."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Flavors & Debloat"
  repo: "jimedranddotorg/uas"
---

# Uas Flavor Vanilla Foss

Configure the `vanilla-foss` UAS flavor: Default 100% FOSS flavor with F-Droid and F-Droid Privileged Extension.

## Source of Truth

- `flavors/vanilla-foss/flavor.conf`
- `docs/Flavors-and-Debloat.md`

## When to Use

Use when selecting or customizing the `vanilla-foss` image flavor.

## Procedure

1. Inspect `flavors/vanilla-foss/flavor.conf`.
2. Run `./scripts/uas-build --flavor vanilla-foss --dry-run`.

## Verification

Run `./scripts/uas-check` to verify flavor keys.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
