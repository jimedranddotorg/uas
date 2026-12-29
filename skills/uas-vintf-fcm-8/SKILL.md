---
name: uas-vintf-fcm-8
description: "Align API 34 (LineageOS 21.0) with VINTF FCM level 8."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "VINTF & Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Vintf Fcm 8

Align API 34 (LineageOS 21.0) with VINTF FCM level 8.

## Source of Truth

- `api-34/compat.conf`
- `COMPATIBILITY.md`

## When to Use

Use when verifying Android 14 interface compatibility.

## Procedure

1. Check `VINTF_FCM_LEVEL=8` in `api-34/compat.conf`.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
