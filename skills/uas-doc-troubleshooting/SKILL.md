---
name: uas-doc-troubleshooting
description: "Maintain UAS troubleshooting guidance for disk, repo, and image issues."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Documentation"
  repo: "jimedranddotorg/uas"
---

# Uas Doc Troubleshooting

Maintain UAS troubleshooting guidance for disk, repo, and image issues.

## Source of Truth

- `docs/Troubleshooting.md`

## When to Use

Use when resolving common builder issues.

## Procedure

1. Add concise symptom + fix entries.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
