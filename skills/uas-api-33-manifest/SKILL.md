---
name: uas-api-33-manifest
description: "Emit a validated jimdroid-image.toml manifest for API 33 (Android 13 Tiramisu)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Manifests"
  repo: "jimedranddotorg/uas"
---

# Uas Api 33 Manifest

Emit a validated jimdroid-image.toml manifest for API 33 (Android 13 Tiramisu).

## Source of Truth

- `api-33/compat.conf`
- `scripts/uas-build`

## When to Use

Use when publishing or testing Jimdroid manifests for API 33.

## Procedure

1. Run `./scripts/uas-build --api 33 --flavor vanilla-foss --target pc --out out-api33 --emit-manifest`.
2. Verify `api_level`, `version`, and SHA-256 fields.

## Verification

Confirm `out-api33/jimdroid-image.toml` exists and passes `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
