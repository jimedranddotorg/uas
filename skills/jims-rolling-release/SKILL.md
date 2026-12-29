---
name: jims-rolling-release
description: "Adopt Jim's Rolling Release Policy (yymmdd-<6commitcode> or <tier>-yymmdd-<6commitcode> UTC date + short Git hash) for any software project, build system, CI pipeline, or package recipe."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Quality & Policy"
  repo: "jimedranddotorg/uas"
---

# Jim's Rolling Release Policy

A simple, predictable rolling release versioning scheme for **any** software project that ships continuously instead of maintaining fake semantic major/minor bumps.

## Version Format

Use the UTC build date plus the 6-character short Git commit hash:

```text
yymmdd-<6commitcode>
```

For multi-tier or multi-target projects (such as UAS), prefix the tier:

```text
<tier>-yymmdd-<6commitcode>
```

Examples:
- General software: `261229-943662`
- Tiered builds (UAS): `api34-261229-8f8e68`, `api37-261229-e2401c`
- Outside a Git checkout: fall back to `nogit0`

For package managers that disallow hyphens in `Version` (RPM `Version:`, Arch `pkgver`), convert `-` to `.`.

## Source of Truth

- `docs/Rolling-Release.md`
- `scripts/uas-build`
- `AGENTS.md`

## When to Use

Use when setting up versioning, release tags, build metadata, CI artifacts, or distro package recipes for any project following Jim's Rolling Release Policy.

## Procedure

1. **Generate the version automatically from Git and UTC date** — never hardcode version numbers by hand:
   ```bash
   BUILD_DATE="$(date -u +%y%m%d)"
   GIT_HASH="$(git rev-parse --short=6 HEAD 2>/dev/null || echo nogit0)"
   VERSION="${BUILD_DATE}-${GIT_HASH}"
   # Or with a tier prefix:
   # VERSION="api${API}-${BUILD_DATE}-${GIT_HASH}"
   ```
2. **Keep multi-step builds pinned:** Save `VERSION=...` in a state file (e.g. `out/build.state`) and reuse it when resuming later so every artifact matches.
3. **Tag releases consistently:** Use the exact rolling string for Git tags and release titles.
4. **Pair with Little Meat Proxy (LMP) honesty:** Every tagged build should pass automated checks (such as `./scripts/uas-check` or `ctest`) and state clearly what works today versus what is pending.

## Verification

1. Confirm the generated version matches `^[0-9]{6}-[0-9a-f]{6}$` (or `^api[0-9]+-[0-9]{6}-[0-9a-f]{6}$` for UAS).
2. Confirm manifests and `--resume` runs preserve the same version string.

## Notes

- Always use **UTC** (`date -u`), not local timezone.
- Keep `vanilla-foss` as the default flavor for UAS and avoid fake `1.0.0` labels on rolling snapshots.
