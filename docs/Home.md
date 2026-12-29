# UAS Documentation

Welcome to the **Universal Android Subsystem (`jimedranddotorg/uas`)** docs.

UAS is the companion image builder and compatibility layer for **Jimdroid**. It helps you prepare clean, minimal Android images from **API 20 (Android 4.4 KitKat)** through **API 37 (Android 17)** without dragging along hundreds of gigabytes of phone bloat you don't need.

UAS uses a dual-friendly **Apache-2.0 / GPL-2.0-or-later** license and rolling release versioning (`api<N>-yymmdd-<6commitcode>`).

## Getting Started

- [Quickstart](Quickstart.md) — validate your checkout, run a dry run, and emit your first `jimdroid-image.toml`.
- [One-By-One Build Guide](One-By-One-Build.md) — build and stage components one step at a time when disk space is tight.
- [Rolling Release Policy](Rolling-Release.md) — version strings and our Little Meat Proxy (LMP) quality standard.

## Compatibility & Profiles

- [API Matrix (20–37+)](API-Matrix.md) — every supported Android version, HAL generation, build system, and storage estimate.
- [HAL Compatibility](HAL-Compatibility.md) — graphics, audio, camera, Wi-Fi, and vendor overlay modules.
- [Flavors & Debloat](Flavors-and-Debloat.md) — `vanilla-foss`, `microg`, `gapps-ready`, and the `minimal-core` trim list.
- [Form Factors](Form-Factors.md) — `pc`, `phone`, `tablet`, `tv`, `automotive`, `wear`, and `xr` presets.

## Platform & Debugging

- [Binder & Minder](Binder-and-Minder.md) — how UAS supports Minder, kernel `binderfs`, and legacy `/dev/binder`.
- [NVIDIA & GPU Modes](NVIDIA-and-GPU.md) — `nvidia-prolapse`, `glibc-shim`, `venus`, and automatic software fallback.
- [Troubleshooting](Troubleshooting.md) — disk warnings, missing `repo`, manifest validation, and common gotchas.

## Honest Status Note

Today, UAS manages API compatibility configs, debloat lists, vendor overlays, minimal shallow manifests, step-by-step staging, and `jimdroid-image.toml` generation. Compiling final `system.img` and `vendor.img` binaries still requires connecting a synced AOSP or LineageOS source tree via `--src <dir>`.

Spot something unclear or outdated? Open an issue or pull request—clear guides make life easier for everyone.
