---
name: uas-api-34-manifest
description: "Emit a validated jimdroid-image.toml manifest for API 34 (Android 14 UpsideDownCake)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Manifests"
  repo: "jimedranddotorg/uas"
---

# Uas Api 34 Manifest

Emit a validated jimdroid-image.toml manifest for API 34 (Android 14 UpsideDownCake).

## Source of Truth

- `api-34/compat.conf`
- `scripts/uas-build`

## When to Use

Use when publishing or testing Jimdroid manifests for API 34.

## Procedure

1. Run `./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --out out-api34 --emit-manifest`.
2. Verify `api_level`, `version`, and SHA-256 fields.

## Verification

Confirm `out-api34/jimdroid-image.toml` exists and passes `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
