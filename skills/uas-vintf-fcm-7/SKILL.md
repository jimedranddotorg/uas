---
name: uas-vintf-fcm-7
description: "Align API 33 (LineageOS 20.0) with VINTF FCM level 7."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "VINTF & Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Vintf Fcm 7

Align API 33 (LineageOS 20.0) with VINTF FCM level 7.

## Source of Truth

- `api-33/compat.conf`
- `COMPATIBILITY.md`

## When to Use

Use when verifying Android 13 interface compatibility.

## Procedure

1. Check `VINTF_FCM_LEVEL=7` in `api-33/compat.conf`.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
