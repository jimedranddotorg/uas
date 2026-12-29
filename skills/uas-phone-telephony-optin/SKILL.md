---
name: uas-phone-telephony-optin
description: "Keep optional telephony packages when building the phone target."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Form Factors"
  repo: "jimedranddotorg/uas"
---

# Uas Phone Telephony Optin

Keep optional telephony packages when building the phone target.

## Source of Truth

- `targets/phone/target.conf`
- `profiles/exclude-bloat.list`

## When to Use

Use when building a phone image that needs dialer/SMS UI.

## Procedure

1. Review `KEEP_OPTIONAL_GROUPS=telephony` in `targets/phone/target.conf`.

## Verification

Stage `--target phone --step system` and inspect `uas-packages.mk`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
