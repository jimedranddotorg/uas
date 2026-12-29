# Universal Android Subsystem (UAS)

Building Android images for Linux containers shouldn't require 200+ GiB of disk space just to run a bunch of phone features you will never use.

**UAS (`jimedranddotorg/uas`)** is the companion image builder and compatibility layer for **Jimdroid**. It covers **Android API 20 (4.4 KitKat)** through **API 37 (17)** across `arm`, `arm64`, `x86`, and `x86_64`, trims out stock bloat that desktop and container users don't need, and gives you a **one-by-one low-storage build mode** so you can stage, build, and clean up one piece at a time.

## What It Gives You

- **API 20 to API 37+ under one roof:**
  - `Android.mk` overlays for legacy tiers (API 20, 25, 27).
  - Soong `Android.bp` overlays for modern tiers (API 29, 30, 33, 34, 35, 36, 37).
  - Covers **HAL1** (API 20–25), **Treble HIDL** (API 26–30), and **AIDL** (API 31+).
- **Minimal, stability-first images:** Keeps the big functions Jimdroid needs—graphics, audio, input, camera, Wi-Fi/Ethernet, Minder/binderfs, `adbd` on port `5505`, WebView, and Settings—and drops unused bloat like SetupWizard, carrier/telephony apps (unless requested), NFC, print spoolers, and sample wallpapers.
- **One-by-one low-storage workflow:** Run `uas-build` step by step (`preflight`, `sync-minimal`, `hal`, `vendor`, `system`, `flavor`, `images`, `manifest`, `bundle`, `clean-stage`) with shallow (`clone-depth=1`) manifests, disk-space checks, `--resume`, and `--prune-after-step`.
- **Three clear flavors:**
  - `vanilla-foss` (default) — F-Droid + F-Droid Privileged Extension, 100% FOSS.
  - `microg` — FOSS core plus microG compatibility services.
  - `gapps-ready` — hooks only (you supply your own GApps packages; UAS never redistributes them).
- **Seven form-factor targets:** `pc` (primary), `phone`, `tablet`, `tv`, `automotive`, `wear` (`600x600`), and `xr` (`1280x720`).
- **Unified Jimdroid bundle:** Outputs `jimdroid-image.toml` matching Jimdroid's `ImageManifestCodec`, ready to sit next to `system.img` and `vendor.img`.

## Quick Start

You can inspect your build matrix, test the one-by-one workflow, and run the checks right away without downloading gigabytes of AOSP source:

```bash
git clone https://github.com/jimedranddotorg/uas.git
cd uas
chmod +x scripts/uas-build scripts/uas-check

./scripts/uas-check
./scripts/uas-build --list-steps
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --dry-run
```

Want to generate a ready-to-use `jimdroid-image.toml` manifest?

```bash
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --emit-manifest --out out
```

To walk through the low-storage step-by-step staging flow, see [docs/One-By-One-Build.md](docs/One-By-One-Build.md).

## Documentation

- [Documentation Home](docs/Home.md) — full index of guides.
- [Quickstart](docs/Quickstart.md) — first run, checks, and reading `build.state`.
- [One-By-One Build Guide](docs/One-By-One-Build.md) — how limited-storage builds work step by step.
- [Compatibility Matrix](COMPATIBILITY.md) — detailed API 20–37+, HAL, binder, and storage table.
- [Project Plan](PLAN.md) — what exists today and what comes next.
- [Contributing](CONTRIBUTING.md) — how to add API tiers, HAL configs, or targets.
- [Agent & Quality Rules](AGENTS.md) — Little Meat Proxy (LMP) and zero-slop standards.

## Current Status (Honest Snapshot)

Today, UAS provides the complete compatibility matrix (`api-20`..`api-37` with VINTF FCM levels verified against `waydroid-atv/android_hardware_interfaces`), debloat profiles (`profiles/`), HAL metadata and clean-room vendor overlay templates (`hal/`, including optional `tv` and `automotive` HAL specs), flavor and form-factor configs (`flavors/`, `targets/`), the one-by-one `scripts/uas-build` helper, and `scripts/uas-check`.

**What `images` generates today:** Running `./scripts/uas-build --step images` (or `--step all`) now produces real, `e2fsck`-verified ext4 `system.img` and `vendor.img` files (plus optional `--sparse` images via `img2simg`) with SHA-256 checksums recorded in `jimdroid-image.toml`.

- When you pass `--system-dir <dir>` and `--vendor-dir <dir>` pointing to compiled Android rootfs trees, it packs **full rootfs images** (`IMAGE_KIND=rootfs`).
- Without compiled trees, it packs **UAS overlay images** (`IMAGE_KIND=uas-overlay`) containing the staged configs (`uas.prop`, `hosthals.xml`, `hostaidls.conf`, `file_contexts`, `pc.xml`, `uas-packages.mk`, flavor and HAL metadata). Overlay images are **not** a full compiled AOSP userspace (`init`, `zygote`, `surfaceflinger`).

## Versioning & License

- **Rolling release format:** `api<N>-yymmdd-<6commitcode>` (for example, `api34-261229-7141be`).
- **License:** Dual-friendly **Apache-2.0 / GPL-2.0-or-later** so overlays work cleanly alongside both AOSP/LineageOS trees and Jimdroid.

Have a suggestion or ran into a sharp edge on an older Android tier? Open an issue or pull request—clear feedback helps keep UAS lean and reliable.
