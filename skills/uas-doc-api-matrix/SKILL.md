---
name: uas-doc-api-matrix
description: "Maintain docs/API-Matrix.md alongside COMPATIBILITY.md."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Documentation"
  repo: "jimedranddotorg/uas"
---

# Uas Doc Api Matrix

Maintain docs/API-Matrix.md alongside COMPATIBILITY.md.

## Source of Truth

- `docs/API-Matrix.md`
- `COMPATIBILITY.md`

## When to Use

Use when adding an API tier or changing upstream branches.

## Procedure

1. Update both files together so tables stay in sync.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
