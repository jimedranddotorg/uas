---
name: uas-binder-minder-modes
description: "Maintain Binder, binderfs, and Minder mode guidance across API 20-37."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Binder & Minder"
  repo: "jimedranddotorg/uas"
---

# Uas Binder Minder Modes

Maintain Binder, binderfs, and Minder mode guidance across API 20-37.

## Source of Truth

- `docs/Binder-and-Minder.md`
- `hal/binder/hal.conf`

## When to Use

Use when updating IPC transport rules.

## Procedure

1. Update `docs/Binder-and-Minder.md` and affected `compat.conf` files.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
