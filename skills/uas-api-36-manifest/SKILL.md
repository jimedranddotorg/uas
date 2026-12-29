---
name: uas-api-36-manifest
description: "Emit a validated jimdroid-image.toml manifest for API 36 (Android 16 Baklava)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Manifests"
  repo: "jimedranddotorg/uas"
---

# Uas Api 36 Manifest

Emit a validated jimdroid-image.toml manifest for API 36 (Android 16 Baklava).

## Source of Truth

- `api-36/compat.conf`
- `scripts/uas-build`

## When to Use

Use when publishing or testing Jimdroid manifests for API 36.

## Procedure

1. Run `./scripts/uas-build --api 36 --flavor vanilla-foss --target pc --out out-api36 --emit-manifest`.
2. Verify `api_level`, `version`, and SHA-256 fields.

## Verification

Confirm `out-api36/jimdroid-image.toml` exists and passes `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
