---
name: uas-api-27-manifest
description: "Emit a validated jimdroid-image.toml manifest for API 27 (Android 8.1 Oreo)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Manifests"
  repo: "jimedranddotorg/uas"
---

# Uas Api 27 Manifest

Emit a validated jimdroid-image.toml manifest for API 27 (Android 8.1 Oreo).

## Source of Truth

- `api-27/compat.conf`
- `scripts/uas-build`

## When to Use

Use when publishing or testing Jimdroid manifests for API 27.

## Procedure

1. Run `./scripts/uas-build --api 27 --flavor vanilla-foss --target pc --out out-api27 --emit-manifest`.
2. Verify `api_level`, `version`, and SHA-256 fields.

## Verification

Confirm `out-api27/jimdroid-image.toml` exists and passes `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
