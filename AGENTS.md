# AGENTS.md — UAS (Universal Android Subsystem)

These rules apply to anyone—human or automated—contributing inside the UAS repository. Read them before editing configs, scripts, or docs.

## 1. Little Meat Proxy (LMP) Policy

Human critical thinking stays in the loop at all times:

- Verify HAL names, properties, and manifest paths against real upstream references before writing them down.
- Never claim a script compiles real Android images when it only prepares manifests, overlays, or staging directories.
- Keep commits small, readable, and tested with `./scripts/uas-check`.

## 2. Zero AI Slop

- No fake C/C++ HAL stubs that pretend to work or fail to build inside Soong/Make.
- No bloated marketing prose or filler images.
- Keep things simple: trim unnecessary AOSP features rather than piling on unused options.

## 3. Compatibility Rules

- Maintain both `Android.mk` (API 20–27) and `Android.bp` (API 28+).
- Keep `compat.conf` up to date for every `api-*` directory.
- Default flavor stays `vanilla-foss` with F-Droid and F-Droid Privileged Extension.
- Never bundle proprietary GApps binaries (`gapps-ready` holds hooks only).
- Ensure generated `jimdroid-image.toml` files stay compatible with Jimdroid's `ImageManifestCodec` (`api_level >= 20`).

## 4. Storage & Low-Spec Respect

- Prefer shallow (`clone-depth=1`) manifests and debloated package lists (`profiles/exclude-bloat.list`).
- Preserve the one-by-one step workflow in `scripts/uas-build` (`--step`, `--resume`, `--prune-after-step`, `clean-stage`).

## 5. Rolling Release Format

Use `api<N>-yymmdd-<6commitcode>` (for example, `api34-261229-7141be`).

## 6. License

Dual-friendly **Apache-2.0 / GPL-2.0-or-later** for clean compatibility with both AOSP/LineageOS trees and Jimdroid.
