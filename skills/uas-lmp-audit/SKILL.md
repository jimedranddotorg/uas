---
name: uas-lmp-audit
description: "Enforce Little Meat Proxy (LMP) honesty rules in UAS."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Quality & Policy"
  repo: "jimedranddotorg/uas"
---

# Uas Lmp Audit

Enforce Little Meat Proxy (LMP) honesty rules in UAS.

## Source of Truth

- `AGENTS.md`
- `CONTRIBUTING.md`

## When to Use

Use when reviewing LLM-assisted UAS changes.

## Procedure

1. Confirm overlay vs rootfs image claims are honest.
2. Confirm HAL names match real reference repos.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
