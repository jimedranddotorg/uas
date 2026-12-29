---
name: uas-api-35-manifest
description: "Emit a validated jimdroid-image.toml manifest for API 35 (Android 15 VanillaIceCream)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Manifests"
  repo: "jimedranddotorg/uas"
---

# Uas Api 35 Manifest

Emit a validated jimdroid-image.toml manifest for API 35 (Android 15 VanillaIceCream).

## Source of Truth

- `api-35/compat.conf`
- `scripts/uas-build`

## When to Use

Use when publishing or testing Jimdroid manifests for API 35.

## Procedure

1. Run `./scripts/uas-build --api 35 --flavor vanilla-foss --target pc --out out-api35 --emit-manifest`.
2. Verify `api_level`, `version`, and SHA-256 fields.

## Verification

Confirm `out-api35/jimdroid-image.toml` exists and passes `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
