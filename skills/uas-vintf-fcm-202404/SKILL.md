---
name: uas-vintf-fcm-202404
description: "Align API 35 (LineageOS 22.0) with VINTF FCM level 202404."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "VINTF & Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Vintf Fcm 202404

Align API 35 (LineageOS 22.0) with VINTF FCM level 202404.

## Source of Truth

- `api-35/compat.conf`
- `COMPATIBILITY.md`

## When to Use

Use when verifying Android 15 interface compatibility.

## Procedure

1. Check `VINTF_FCM_LEVEL=202404` in `api-35/compat.conf`.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
