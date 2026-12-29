---
name: uas-vintf-fcm-202504
description: "Align API 36 (LineageOS 23.0) with VINTF FCM level 202504."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "VINTF & Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Vintf Fcm 202504

Align API 36 (LineageOS 23.0) with VINTF FCM level 202504.

## Source of Truth

- `api-36/compat.conf`
- `COMPATIBILITY.md`

## When to Use

Use when verifying Android 16 interface compatibility.

## Procedure

1. Check `VINTF_FCM_LEVEL=202504` in `api-36/compat.conf`.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
