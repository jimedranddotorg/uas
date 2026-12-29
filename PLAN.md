# UAS Plan

This document tracks what is ready in `jimedranddotorg/uas` today and what comes next.

## Done Now

- Full API tier directory layout from **API 20 (Android 4.4 KitKat)** to **API 37 (Android 17)** with `Android.mk` (20–27), `Android.bp` (29–37), and structured `compat.conf` metadata.
- Clean-room `hal/` compatibility metadata grounded in `android_hardware_waydroid`, `android_vendor_waydroid`, `waydroid-atv/android_hardware_interfaces` (VINTF FCM levels `7`/`8`/`202404`/`202504`/`202604`, plus optional `tv` and `automotive` HALs), and `waydroid-nvidia-0.4.0`.
- Minimal stability-first profile (`profiles/minimal-core.conf`) and bloat removal list (`profiles/exclude-bloat.list`).
- Expanded flavors (`vanilla-foss`, `microg`, `gapps-ready`) and seven form-factor targets (`pc`, `phone`, `tablet`, `tv`, `automotive`, `wear`, `xr`).
- One-by-one, low-storage staging and image-packaging workflow in `scripts/uas-build` (`preflight`, `sync-minimal`, `hal`, `vendor`, `system`, `flavor`, `images`, `manifest`, `bundle`, `clean-stage`) with `mke2fs`/`e2fsck` ext4 `system.img` & `vendor.img` output (overlay or `--system-dir`/`--vendor-dir` rootfs), optional `--sparse` output via `img2simg`, disk checks, `--resume`, `--prune-after-step`, and SHA-256 manifest emission.
- Automated config, workflow, and doc-link verification via `scripts/uas-check`.
- Humanized documentation hub and GitHub Pages workflow (`.github/workflows/pages.yml`).

## Next Milestones

1. **Verified shallow sync recipes:** Test `sync-minimal` end-to-end against pinned LineageOS 20 (API 33) and LineageOS 21 (API 34) trees and record exact peak disk numbers.
2. **Legacy API bring-up:** Validate minimal bootable roots for API 20 (KitKat) and API 25 (Nougat) with Minder and legacy `/dev/binder` 32-bit compatibility.
3. **Host-side prebuilt component builds:** Add optional per-component recipes (like Mesa Venus, `minigbm`, and `hwcomposer.waydroid`) so contributors can rebuild just one binary without a full 150+ GiB tree.
4. **Published rolling bundles:** Sign and publish `system.img` + `vendor.img` + `jimdroid-image.toml` releases once CI storage and build runners are ready.
5. **Direct Jimdroid OTA channel:** Wire `jimdroid` provider OTA discovery directly to verified UAS releases.
