---
name: uas-api-20-manifest
description: "Emit a validated jimdroid-image.toml manifest for API 20 (Android 4.4W KitKat)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Manifests"
  repo: "jimedranddotorg/uas"
---

# Uas Api 20 Manifest

Emit a validated jimdroid-image.toml manifest for API 20 (Android 4.4W KitKat).

## Source of Truth

- `api-20/compat.conf`
- `scripts/uas-build`

## When to Use

Use when publishing or testing Jimdroid manifests for API 20.

## Procedure

1. Run `./scripts/uas-build --api 20 --flavor vanilla-foss --target pc --out out-api20 --emit-manifest`.
2. Verify `api_level`, `version`, and SHA-256 fields.

## Verification

Confirm `out-api20/jimdroid-image.toml` exists and passes `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
