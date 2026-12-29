# UAS Compatibility Matrix

This table summarizes every Android API tier supported by **UAS** for **Jimdroid**. Storage numbers are honest estimates—actual usage varies by architecture and how many packages you keep.

| API | Android | Codename | Upstream Base | HAL Gen | Build System | Multilib | Binder Modes | NVIDIA Modes | Est. Full Tree | Est. One-By-One |
|-----|---------|----------|---------------|---------|--------------|----------|--------------|--------------|----------------|-----------------|
| 20 | 4.4W | KitKat | `custom-aosp-4.4` | HAL1 | `Android.mk` | 32 | `minder`, `legacy` | `software` | ~90 GiB | ~22 GiB |
| 25 | 7.1.2 | Nougat | `lineage-14.1` | HAL1 | `Android.mk` | 32+64 | `minder`, `legacy` | `software` | ~110 GiB | ~25 GiB |
| 27 | 8.1 | Oreo | `lineage-15.1` | HIDL (early) | `Android.mk` + `Android.bp` | 32+64 | `minder`, `binderfs`, `legacy` | `software` | ~120 GiB | ~28 GiB |
| 29 | 10 | Q | `lineage-17.1` | HIDL | `Android.bp` | 32+64 | `minder`, `binderfs`, `legacy` | `software` | ~130 GiB | ~32 GiB |
| 30 | 11 | R | `lineage-18.1` | HIDL (early AIDL) | `Android.bp` | 32+64 | `minder`, `binderfs`, `legacy` | `software` | ~140 GiB | ~35 GiB |
| 33 | 13 | Tiramisu | `lineage-20.0` | AIDL (FCM `7`) | `Android.bp` | 32+64 | `minder`, `binderfs`, `legacy` | `nvidia-prolapse`, `glibc-shim`, `venus`, `software` | ~150 GiB | ~40 GiB |
| 34 | 14 | UpsideDownCake | `lineage-21.0` | AIDL (FCM `8`) | `Android.bp` | 32+64 | `minder`, `binderfs`, `legacy` | `nvidia-prolapse`, `glibc-shim`, `venus`, `software` | ~160 GiB | ~42 GiB |
| 35 | 15 | VanillaIceCream | `lineage-22.0` | AIDL (FCM `202404`) | `Android.bp` | 64 | `minder`, `binderfs`, `legacy` | `venus`, `software` | ~175 GiB | ~45 GiB |
| 36 | 16 | Baklava | `lineage-23.0-dev` | AIDL (FCM `202504`) | `Android.bp` | 64 | `minder`, `binderfs` | `venus`, `software` | ~185 GiB | ~48 GiB |
| 37 | 17 | CinnamonBun | `aosp-android17-dev` | AIDL (FCM `202604`) | `Android.bp` | 64 | `minder`, `binderfs` | `venus`, `software` | ~195 GiB | ~50 GiB |

> Note: `waydroid-atv/android_hardware_interfaces/compatibility_matrices/` also includes `compatibility_matrix.202704.xml` as a forward-looking matrix for future Android releases.

## Reference Hardware Modules

Our `hal/` specs are aligned with the real modules found in `android_hardware_waydroid` and `android_vendor_waydroid`:

- `audio.primary.waydroid` (PipeWire/PulseAudio bridged)
- `gralloc.gbm` and `hwcomposer.waydroid` (Wayland extension protocols `vendor.waydroid.{display,window,task,clipboard}`)
- `gatekeeper.waydroid` and `memtrack.waydroid`
- `android.hardware.health@2.0-service.waydroid`
- `android.hardware.light@2.0-service.waydroid`
- `android.hardware.power@1.0-service.waydroid`
- `android.hardware.sensors@1.0-service.waydroid`
- `android.hardware.vibrator@1.0-service.waydroid`

## Shared Vendor Overlay Contract

- `hosthals.xml` — HIDL host passthrough allowlist
- `hostaidls.conf` — AIDL host passthrough allowlist
- `pc.xml` — `android.hardware.type.pc` feature flag (enabled for `pc` target)
- `file_contexts` — container extra mount points (`/odm_extra`, `/vendor_extra`, `/mnt_extra`, `/run`, `/var`, `/tmp`)
- `uas.prop` — `ro.setupwizard.mode=DISABLED`, `debug.sf.treat_170m_as_sRGB=1`, and `service.adb.tcp.port=5505`

## Notes for Low-Storage Builders

Full AOSP/LineageOS checkouts include Git history, unused device trees, telephony stacks, and optional apps. Using `--profile minimal-core` with `uas-build --step` keeps the workspace much smaller. See [docs/One-By-One-Build.md](docs/One-By-One-Build.md) for the exact step sequence.
