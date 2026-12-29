---
name: uas-api-30-manifest
description: "Emit a validated jimdroid-image.toml manifest for API 30 (Android 11 R)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Manifests"
  repo: "jimedranddotorg/uas"
---

# Uas Api 30 Manifest

Emit a validated jimdroid-image.toml manifest for API 30 (Android 11 R).

## Source of Truth

- `api-30/compat.conf`
- `scripts/uas-build`

## When to Use

Use when publishing or testing Jimdroid manifests for API 30.

## Procedure

1. Run `./scripts/uas-build --api 30 --flavor vanilla-foss --target pc --out out-api30 --emit-manifest`.
2. Verify `api_level`, `version`, and SHA-256 fields.

## Verification

Confirm `out-api30/jimdroid-image.toml` exists and passes `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
