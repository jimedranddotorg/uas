---
name: uas-api-25-manifest
description: "Emit a validated jimdroid-image.toml manifest for API 25 (Android 7.1.2 Nougat)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Manifests"
  repo: "jimedranddotorg/uas"
---

# Uas Api 25 Manifest

Emit a validated jimdroid-image.toml manifest for API 25 (Android 7.1.2 Nougat).

## Source of Truth

- `api-25/compat.conf`
- `scripts/uas-build`

## When to Use

Use when publishing or testing Jimdroid manifests for API 25.

## Procedure

1. Run `./scripts/uas-build --api 25 --flavor vanilla-foss --target pc --out out-api25 --emit-manifest`.
2. Verify `api_level`, `version`, and SHA-256 fields.

## Verification

Confirm `out-api25/jimdroid-image.toml` exists and passes `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
