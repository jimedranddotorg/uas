---
name: uas-vintf-fcm-202604
description: "Align API 37 (LineageOS 24.0) with VINTF FCM level 202604."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "VINTF & Compatibility"
  repo: "jimedranddotorg/uas"
---

# Uas Vintf Fcm 202604

Align API 37 (LineageOS 24.0) with VINTF FCM level 202604.

## Source of Truth

- `api-37/compat.conf`
- `COMPATIBILITY.md`

## When to Use

Use when verifying Android 17 interface compatibility.

## Procedure

1. Check `VINTF_FCM_LEVEL=202604` in `api-37/compat.conf`.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
