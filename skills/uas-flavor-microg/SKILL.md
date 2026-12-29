---
name: uas-flavor-microg
description: "Configure the `microg` UAS flavor: FOSS core plus microG compatibility services (signature spoofing required)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Flavors & Debloat"
  repo: "jimedranddotorg/uas"
---

# Uas Flavor Microg

Configure the `microg` UAS flavor: FOSS core plus microG compatibility services (signature spoofing required).

## Source of Truth

- `flavors/microg/flavor.conf`
- `docs/Flavors-and-Debloat.md`

## When to Use

Use when selecting or customizing the `microg` image flavor.

## Procedure

1. Inspect `flavors/microg/flavor.conf`.
2. Run `./scripts/uas-build --flavor microg --dry-run`.

## Verification

Run `./scripts/uas-check` to verify flavor keys.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
