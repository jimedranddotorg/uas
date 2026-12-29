---
name: uas-min-free-gb-check
description: "Configure disk-space preflight thresholds with --min-free-gb."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "One-By-One Build"
  repo: "jimedranddotorg/uas"
---

# Uas Min Free Gb Check

Configure disk-space preflight thresholds with --min-free-gb.

## Source of Truth

- `scripts/uas-build`

## When to Use

Use on external drives or CI runners.

## Procedure

1. Run `./scripts/uas-build --min-free-gb 10 --step preflight`.

## Verification

Verify reported free GiB matches `df -h`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
