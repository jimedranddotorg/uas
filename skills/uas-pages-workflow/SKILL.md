---
name: uas-pages-workflow
description: "Maintain the GitHub Pages Jekyll deployment workflow for UAS."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Documentation"
  repo: "jimedranddotorg/uas"
---

# Uas Pages Workflow

Maintain the GitHub Pages Jekyll deployment workflow for UAS.

## Source of Truth

- `.github/workflows/pages.yml`

## When to Use

Use when adding docs or adjusting Pages config.

## Procedure

1. Update `.github/workflows/pages.yml`.

## Verification

Check Pages run status with `gh run list`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
