---
name: uas-api-37-manifest
description: "Emit a validated jimdroid-image.toml manifest for API 37 (Android 17 CinnamonBun)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Manifests"
  repo: "jimedranddotorg/uas"
---

# Uas Api 37 Manifest

Emit a validated jimdroid-image.toml manifest for API 37 (Android 17 CinnamonBun).

## Source of Truth

- `api-37/compat.conf`
- `scripts/uas-build`

## When to Use

Use when publishing or testing Jimdroid manifests for API 37.

## Procedure

1. Run `./scripts/uas-build --api 37 --flavor vanilla-foss --target pc --out out-api37 --emit-manifest`.
2. Verify `api_level`, `version`, and SHA-256 fields.

## Verification

Confirm `out-api37/jimdroid-image.toml` exists and passes `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
