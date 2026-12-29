---
name: uas-api-29-manifest
description: "Emit a validated jimdroid-image.toml manifest for API 29 (Android 10 Q)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "API Manifests"
  repo: "jimedranddotorg/uas"
---

# Uas Api 29 Manifest

Emit a validated jimdroid-image.toml manifest for API 29 (Android 10 Q).

## Source of Truth

- `api-29/compat.conf`
- `scripts/uas-build`

## When to Use

Use when publishing or testing Jimdroid manifests for API 29.

## Procedure

1. Run `./scripts/uas-build --api 29 --flavor vanilla-foss --target pc --out out-api29 --emit-manifest`.
2. Verify `api_level`, `version`, and SHA-256 fields.

## Verification

Confirm `out-api29/jimdroid-image.toml` exists and passes `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
